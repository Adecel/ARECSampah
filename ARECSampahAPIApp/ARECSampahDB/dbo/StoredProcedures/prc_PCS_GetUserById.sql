CREATE PROCEDURE [dbo].[prc_PCS_GetUserById]
(
	@UserId INT,
	@BrancheId INT = NULL
)
AS
BEGIN
	SET NOCOUNT ON;
	SELECT 
		[U].[UserId],
		[U].[UserTypeId],
		[UT].[Code] AS [UserTypeCode],
		[UT].[Description] AS [UserTypeDescription],
		[U].[UserStatusId],
		[US].[Code] AS [UserStatusCode],
		[US].[Description] AS [UserStatusDescription],
		[U].[UserName],
		[U].[Email],
		[U].[CreatedDate],
		[U].[LastModifiedDate],
		[U].[CreatedBy],
		[U].[LastModifiedBy]
	FROM 
		[dbo].[tUser] [U]
	INNER JOIN 
		[dbo].[tUserType] [UT] ON [U].[UserTypeId] = [UT].[UserTypeId]
	INNER JOIN 
		[dbo].[tUserStatus] [US] ON [U].[UserStatusId] = [US].[UserStatusId]
	WHERE [U].[IsDeleted] = 0 
	AND [U].[UserId] = @UserId
	AND (@BrancheId IS NULL OR [U].[BrancheId] = @BrancheId)	
END;
