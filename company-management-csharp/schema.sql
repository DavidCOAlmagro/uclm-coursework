-- Tables used by the app, based on our MySQL Workbench model.
-- The bonus columns are wider here, because the original ones stopped at 99.99.
CREATE DATABASE IF NOT EXISTS Company CHARACTER SET utf8mb4;
USE Company;

CREATE TABLE countries (
    idCountry   CHAR(3)       NOT NULL,
    couName     VARCHAR(120)  NOT NULL,
    couTaxBase  DECIMAL(4,2)  NOT NULL,   -- fraction: 0.21 is 21 %
    PRIMARY KEY (idCountry)
);

CREATE TABLE offices (
    idOffice           INT           NOT NULL AUTO_INCREMENT,
    offCountry         CHAR(3)       NOT NULL,
    offCity            VARCHAR(60)   NOT NULL,
    offAddress         VARCHAR(120)  NOT NULL,
    offThreeYearBonus  DECIMAL(11,2) NOT NULL,
    PRIMARY KEY (idOffice),
    FOREIGN KEY (offCountry) REFERENCES countries (idCountry)
);

CREATE TABLE employees (
    idEmployee  INT           NOT NULL AUTO_INCREMENT,
    empName     VARCHAR(120)  NOT NULL,
    empCountry  CHAR(3)       NOT NULL,
    empIBAN     VARCHAR(34)   NOT NULL,
    PRIMARY KEY (idEmployee),
    FOREIGN KEY (empCountry) REFERENCES countries (idCountry)
);

CREATE TABLE positions (
    idPosition     INT            NOT NULL AUTO_INCREMENT,
    posEmployee    INT            NOT NULL,
    posOffice      INT            NOT NULL,
    posName        VARCHAR(100)   NOT NULL,
    posYearSalary  DECIMAL(11,2)  NOT NULL,
    posStartDate   DATE           NOT NULL,
    posEndDate     DATE,                    -- empty while the person is still in the position
    PRIMARY KEY (idPosition),
    FOREIGN KEY (posEmployee) REFERENCES employees (idEmployee),
    FOREIGN KEY (posOffice) REFERENCES offices (idOffice)
);

CREATE TABLE monthlypayments (
    idMonthlyPayment  INT            NOT NULL AUTO_INCREMENT,
    payEmployee       INT            NOT NULL,
    payYear           INT            NOT NULL,
    payMonth          INT            NOT NULL,
    paySalaryGross    DECIMAL(11,2)  NOT NULL,
    paySalaryNet      DECIMAL(11,2)  NOT NULL,
    payBonusApplied   DECIMAL(11,2)  NOT NULL,
    PRIMARY KEY (idMonthlyPayment),
    FOREIGN KEY (payEmployee) REFERENCES employees (idEmployee)
);
