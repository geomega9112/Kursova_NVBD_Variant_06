PolyclinicDB:
CREATE DATABASE PolyclinicDB;
GO
USE PolyclinicDB;
GO
CREATE TABLE Specializations (
    SpecializationID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE Diseases (
    DiseaseID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(200) NOT NULL UNIQUE
);
CREATE TABLE Medicines (
    MedicineID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(200) NOT NULL UNIQUE
);
CREATE TABLE Contraindications (
    DiseaseID INT FOREIGN KEY REFERENCES Diseases(DiseaseID),
    MedicineID INT FOREIGN KEY REFERENCES Medicines(MedicineID),
    PRIMARY KEY (DiseaseID, MedicineID) 
);
CREATE TABLE Doctors (
    DoctorID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL, 
    SpecializationID INT FOREIGN KEY REFERENCES Specializations(SpecializationID)
);
CREATE TABLE Patients (
    PatientID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Gender CHAR(1) CHECK (Gender IN ('M', 'F')),
    RegistrationDate DATE DEFAULT GETDATE() 
);
CREATE TABLE Visits (
    VisitID BIGINT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT NOT NULL FOREIGN KEY REFERENCES Patients(PatientID),
    DoctorID INT NOT NULL FOREIGN KEY REFERENCES Doctors(DoctorID),
    DiseaseID INT NOT NULL FOREIGN KEY REFERENCES Diseases(DiseaseID),
    VisitDate DATETIME NOT NULL,
    VisitCost MONEY NOT NULL CHECK (VisitCost>0),
    TreatmentResult NVARCHAR(50) CHECK (TreatmentResult IN ('Cured', 'In Progress', 'Referred', 'Chronic')),
    PaymentType NVARCHAR(50) NOT NULL
);
CREATE TABLE Prescriptions (
    PrescriptionID BIGINT IDENTITY(1,1) PRIMARY KEY,
    VisitID BIGINT NOT NULL FOREIGN KEY REFERENCES Visits(VisitID),
    MedicineID INT NOT NULL FOREIGN KEY REFERENCES Medicines(MedicineID),
    Dosage NVARCHAR(100) 
);
CREATE INDEX IX_Visits_Date ON Visits(VisitDate);
CREATE INDEX IX_Visits_Doctor ON Visits(DoctorID);
CREATE INDEX IX_Visits_Patient ON Visits(PatientID);
CREATE INDEX IX_Visits_Disease ON Visits(DiseaseID);
