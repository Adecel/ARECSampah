/*
Post-Deployment Script							
--------------------------------------------------------------------------------------
Seed initial data for tBranche, tUserStatus, tUserType, and tUser
--------------------------------------------------------------------------------------
*/

-- Insert Branche
IF NOT EXISTS (SELECT 1 FROM [dbo].[tBranche] WHERE [Code] = 'SPH')
BEGIN
    PRINT 'Inserting Branche: SPH';
    INSERT INTO [dbo].[tBranche] (
        [Code], [Description], [CreatedDate], [LastModifiedDate],
        [CreatedBy], [LastModifiedBy], [IsDeleted]
    )
    VALUES (
        'SPH', 'Sampah', GETDATE(), GETDATE(), 'system', 'system', 0
    );
END

-- Insert User Statuses
IF NOT EXISTS (SELECT 1 FROM [dbo].[tUserStatus] WHERE [Code] = 'ACTIVE')
BEGIN
    PRINT 'Inserting User Statuses';
    INSERT INTO [dbo].[tUserStatus] ([Code], [Description], [CreatedDate], [LastModifiedDate], [CreatedBy], [LastModifiedBy], [IsDeleted])
    VALUES 
        ('ACTIVE', 'Active', GETDATE(), GETDATE(), 'system', 'system', 0),
        ('PENDING', 'Pending', GETDATE(), GETDATE(), 'system', 'system', 0),
        ('SUSPENDED', 'Suspended', GETDATE(), GETDATE(), 'system', 'system', 0);
END

-- Insert User Types
IF NOT EXISTS (SELECT 1 FROM [dbo].[tUserType] WHERE [Code] = 'ADMIN')
BEGIN
    PRINT 'Inserting User Types';
    INSERT INTO [dbo].[tUserType] ([Code], [Description], [CreatedDate], [LastModifiedDate], [CreatedBy], [LastModifiedBy], [IsDeleted])
    VALUES
        ('ADMIN', 'Admin', GETDATE(), GETDATE(), 'system', 'system', 0),
        ('EMPLOYEE', 'Employee', GETDATE(), GETDATE(), 'system', 'system', 0),
        ('COLLECTOR', 'Collector', GETDATE(), GETDATE(), 'system', 'system', 0),
        ('DRIVER', 'Driver', GETDATE(), GETDATE(), 'system', 'system', 0);
END

-- Insert Users
DECLARE @BrancheId INT = (SELECT TOP 1 BrancheId FROM [dbo].[tBranche] WHERE [Code] = 'SPH');
DECLARE @ActiveStatusId INT = (SELECT TOP 1 UserStatusId FROM [dbo].[tUserStatus] WHERE [Code] = 'ACTIVE');
DECLARE @PendingStatusId INT = (SELECT TOP 1 UserStatusId FROM [dbo].[tUserStatus] WHERE [Code] = 'PENDING');
DECLARE @SuspendedStatusId INT = (SELECT TOP 1 UserStatusId FROM [dbo].[tUserStatus] WHERE [Code] = 'SUSPENDED');
DECLARE @AdminTypeId INT = (SELECT TOP 1 UserTypeId FROM [dbo].[tUserType] WHERE [Code] = 'ADMIN');
DECLARE @EmployeeTypeId INT = (SELECT TOP 1 UserTypeId FROM [dbo].[tUserType] WHERE [Code] = 'EMPLOYEE');
DECLARE @CollectorTypeId INT = (SELECT TOP 1 UserTypeId FROM [dbo].[tUserType] WHERE [Code] = 'COLLECTOR');

-- User 1 - Admin
IF NOT EXISTS (SELECT 1 FROM [dbo].[tUser] WHERE [UserName] = 'admin')
BEGIN
    PRINT 'Inserting user: admin';
    INSERT INTO [dbo].[tUser] (
        [UserTypeId], [UserStatusId], [BrancheId], [UserName], [Password], [Email],
        [CreatedDate], [LastModifiedDate], [CreatedBy], [LastModifiedBy], [IsDeleted]
    )
    VALUES (
        @AdminTypeId, @ActiveStatusId, @BrancheId, 'admin', 'admin123', 'admin@example.com',
        GETDATE(), GETDATE(), 'system', 'system', 0
    );
END

-- User 2 - Employee
IF NOT EXISTS (SELECT 1 FROM [dbo].[tUser] WHERE [UserName] = 'employee')
BEGIN
    PRINT 'Inserting user: employee';
    INSERT INTO [dbo].[tUser] (
        [UserTypeId], [UserStatusId], [BrancheId], [UserName], [Password], [Email],
        [CreatedDate], [LastModifiedDate], [CreatedBy], [LastModifiedBy], [IsDeleted]
    )
    VALUES (
        @EmployeeTypeId, @PendingStatusId, @BrancheId, 'employee', 'emp123', 'employee@example.com',
        GETDATE(), GETDATE(), 'system', 'system', 0
    );
END

-- User 3 - Collector
IF NOT EXISTS (SELECT 1 FROM [dbo].[tUser] WHERE [UserName] = 'collector')
BEGIN
    PRINT 'Inserting user: collector';
    INSERT INTO [dbo].[tUser] (
        [UserTypeId], [UserStatusId], [BrancheId], [UserName], [Password], [Email],
        [CreatedDate], [LastModifiedDate], [CreatedBy], [LastModifiedBy], [IsDeleted]
    )
    VALUES (
        @CollectorTypeId, @SuspendedStatusId, @BrancheId, 'collector', 'col123', 'collector@example.com',
        GETDATE(), GETDATE(), 'system', 'system', 0
    );
END
GO
