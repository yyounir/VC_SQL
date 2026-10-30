# Create database
CREATE DATABASE myDB;

# Use database
USE mydb;

# Alter Database to READ ONLY
ALTER DATABASE myDB READ ONLY = 1;

# Drop Database (This wont work if set to READ ONLY)
DROP DATABASE myDB;

# Disable READ ONLY mode
ALTER DATABASE myDB READ ONLY = 0;