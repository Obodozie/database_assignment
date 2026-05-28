CREATE TABLE IF NOT EXISTS user_data (
    id BIGSERIA PRIMARY KEY,
    email_address VARCHAR (255) NOT NULL UNIQUE,
    join_date TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    dept_id BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

## A quiet description of my corrections:
1. "UserData" is incorrect as the corret convention for naming tables is snake_case, so I changed it to "user_data".
2. Also, the column names were wrongly written so I rewrote them. Column names are also snake case and should be descriptive of the data they hold. I changed "EmailAddress" to "email_address", "JoinDate" to "join_date", and "isActive" to "is_active", "deptID" to "dept_id".
3. I included a constraint for the email_address column to ensure that it is unique, preventing duplicate email addresses in the database.
4. I added a default value for the join_date column to automatically set it to the current