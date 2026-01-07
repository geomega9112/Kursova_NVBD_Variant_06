CREATE TRIGGER trg_Visits_Audit_Update
ON Visits
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF UPDATE(VisitCost)
    BEGIN
        INSERT INTO VisitsAudit (VisitID, OldCost, NewCost, ChangedBy)
        SELECT 
            i.VisitID, 
            d.VisitCost, 
            i.VisitCost, 
            SYSTEM_USER  
        FROM inserted i
        JOIN deleted d ON i.VisitID = d.VisitID
        WHERE i.VisitCost <> d.VisitCost; 
    END
END;
GO
