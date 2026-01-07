CREATE PROCEDURE sp_RegisterVisit
    @PatientID INT,
    @DoctorID INT,
    @DiseaseID INT,
    @VisitDate DATETIME,
    @Cost DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM Patients WHERE PatientID = @PatientID)
        BEGIN
            THROW 50001, 'Помилка: Пацієнта не знайдено.', 1;
        END

        INSERT INTO Visits (PatientID, DoctorID, DiseaseID, VisitDate, VisitCost, PaymentType)
        VALUES (@PatientID, @DoctorID, @DiseaseID, @VisitDate, @Cost, 'Card');
        SELECT SCOPE_IDENTITY() AS NewVisitID;
    END TRY
    BEGIN CATCH
        SELECT ERROR_MESSAGE() AS ErrorMessage;
    END CATCH
END;
GO
