# ElevateLabs-Task8
Pick reusable operations you need (e.g., give dept raise, get employee full name, count employees).  Write safe DROP IF EXISTS then CREATE PROCEDURE / CREATE FUNCTION.  Use DELIMITER in MySQL so procedure bodies containing ; work.  Test each procedure/function with CALL or SELECT.

🎯 Objective

To understand how to:

Create stored procedures using CREATE PROCEDURE

Create stored functions using CREATE FUNCTION

Use parameters (IN, OUT) to pass and return values

Apply conditional logic (IF / ELSE) inside routines

Execute procedures and functions to perform reusable operations

🛠 Tools Used

MySQL Workbench (recommended)

DB Browser for SQLite (Note: SQLite does not support stored procedures/functions; scripts provided use MySQL syntax)

SQL (MySQL-specific procedural extensions)

📂 Contents

This repository includes:

✔️ task8_procs_and_funcs.sql

A complete SQL script demonstrating:

1. Stored Functions

fn_full_name
Concatenates first and last name into a full name.

fn_salary_band
Categorizes a salary into Low / Medium / High / Unknown using conditional logic.

2. Stored Procedures

sp_give_dept_raise
Applies a percentage salary raise to all employees in a given department (uses IN & OUT parameters).

sp_find_employees
Returns a list of employees matching a name pattern (procedural resultset).

sp_delete_employee_safe
Safely deletes an employee using a transaction and returns status through an OUT parameter.

📝 Key Learning Outcomes

By completing this task, you will understand:

How to modularize SQL logic using procedures and functions

How to reuse business rules inside the database

How to control flow using IF, ELSEIF, and variables

How to pass parameters and retrieve results

When to use stored procedures vs. stored functions

How to test stored routines using CALL and SELECT
