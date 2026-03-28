CREATE PROCEDURE [dbo].[prc_PCS_Update_User]
(
    @UserId             INT = 0
    ,@UserTypeId         INT = NULL
    ,@UserStatusId       INT = NULL
    ,@BrancheId          INT = NULL
    ,@UserName           NVARCHAR(50)
    ,@Password           NVARCHAR(50)
    ,@Email              NVARCHAR(100) = NULL
    ,@CreatedBy          NVARCHAR(50)
)
AS
BEGIN
    SET NOCOUNT ON;

    IF @UserId = 0
    BEGIN
        INSERT INTO [dbo].[tUser] (
            [UserTypeId],
            [UserStatusId],
            [BrancheId],
            [UserName],
            [Password],
            [Email],
            [CreatedDate],
            [LastModifiedDate],
            [CreatedBy],
            [LastModifiedBy],
            [IsDeleted]
        )
        VALUES (
            @UserTypeId,
            @UserStatusId,
            @BrancheId,
            @UserName,
            @Password,
            @Email,
            GETDATE(),
            GETDATE(),
            @CreatedBy,
            @CreatedBy,
            0
        );

        SELECT SCOPE_IDENTITY() AS NewUserId;
    END
    ELSE
    BEGIN
        UPDATE [dbo].[tUser]
        SET
            [UserTypeId] = @UserTypeId,
            [UserStatusId] = @UserStatusId,
            [BrancheId] = @BrancheId,
            [UserName] = @UserName,
            [Password] = @Password,
            [Email] = @Email,
            [LastModifiedDate] = GETDATE(),
            [LastModifiedBy] = @CreatedBy
        WHERE
            [UserId] = @UserId;
    END
END

