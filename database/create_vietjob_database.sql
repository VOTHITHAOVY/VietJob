USE [master];
GO

IF DB_ID(N'vietjob') IS NULL
BEGIN
    CREATE DATABASE [vietjob];
END;
GO
