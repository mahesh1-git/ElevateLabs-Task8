DROP FUNCTION IF EXISTS fn_full_name;
DELIMITER $$
CREATE FUNCTION fn_full_name(p_first VARCHAR(100), p_last VARCHAR(100))
RETURNS VARCHAR(255)
DETERMINISTIC
BEGIN
  RETURN CONCAT(TRIM(p_first), ' ', TRIM(p_last));
END $$
DELIMITER ;

-- Test
SELECT fn_full_name('Amit', 'Shah') AS full_name;


SELECT emp_id, fn_full_name(first_name, last_name) AS full_name, email FROM employee;


DROP FUNCTION IF EXISTS fn_salary_band;
DELIMITER $$
CREATE FUNCTION fn_salary_band(p_salary DECIMAL(10,2))
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
  DECLARE band VARCHAR(20);
  IF p_salary IS NULL THEN
    SET band = 'Unknown';
  ELSEIF p_salary < 30000 THEN
    SET band = 'Low';
  ELSEIF p_salary BETWEEN 30000 AND 59999.99 THEN
    SET band = 'Medium';
  ELSE
    SET band = 'High';
  END IF;
  RETURN band;
END $$
DELIMITER ;

-- Test
SELECT emp_id, salary, fn_salary_band(salary) AS salary_band FROM employee;

DROP PROCEDURE IF EXISTS sp_give_dept_raise;
DELIMITER $$
CREATE PROCEDURE sp_give_dept_raise(
  IN p_dept_name VARCHAR(100),
  IN p_percent DECIMAL(5,2),
  OUT p_rows_updated INT
)
BEGIN
  DECLARE v_dept_id INT;
  -- find dept_id
  SELECT dept_id INTO v_dept_id FROM department WHERE name = p_dept_name LIMIT 1;
  IF v_dept_id IS NULL THEN
    SET p_rows_updated = 0;
  ELSE
    UPDATE employee
    SET salary = ROUND(salary * (1 + p_percent/100), 2)
    WHERE dept_id = v_dept_id;
    SET p_rows_updated = ROW_COUNT();
  END IF;
END $$
DELIMITER ;

-- Test (example: give Engineering a 5% raise)
CALL sp_give_dept_raise('Engineering', 5, @affected_rows);
SELECT @affected_rows AS rows_updated;

-- Verify sample
SELECT emp_id, first_name, last_name, salary FROM employee WHERE dept_id = (SELECT dept_id FROM department WHERE name='Engineering' LIMIT 1);


DROP PROCEDURE IF EXISTS sp_find_employees;
DELIMITER $$
CREATE PROCEDURE sp_find_employees(IN p_name_pattern VARCHAR(100))
BEGIN
  SELECT emp_id, first_name, last_name, email, salary
  FROM employee
  WHERE CONCAT(first_name, ' ', last_name) LIKE p_name_pattern
  ORDER BY emp_id;
END $$
DELIMITER ;

-- Test: find names containing 'Vi%'
CALL sp_find_employees('%Vi%');

DROP PROCEDURE IF EXISTS sp_delete_employee_safe;
DELIMITER $$
CREATE PROCEDURE sp_delete_employee_safe(
  IN p_emp_id INT,
  OUT p_deleted TINYINT
)
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    -- On error, rollback and return 0
    ROLLBACK;
    SET p_deleted = 0;
  END;

  START TRANSACTION;
    DELETE FROM employee WHERE emp_id = p_emp_id;
    SET p_deleted = ROW_COUNT();
  COMMIT;
END $$
DELIMITER ;

-- Test (delete a non-critical emp_id example)
CALL sp_delete_employee_safe(999, @was_deleted);
SELECT @was_deleted AS rows_deleted;
