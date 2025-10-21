CREATE DATABASE IF NOT EXISTS TechSolutions_SA;
USE TechSolutions_SA;

-- Tabla Departamentos
CREATE TABLE Departamentos (
    ID_Departamento INT PRIMARY KEY AUTO_INCREMENT,
    Nombre VARCHAR(100) NOT NULL,
    Ubicacion VARCHAR(100) NOT NULL,
    Gerente VARCHAR(100) NOT NULL
);

-- Tabla Cargo
CREATE TABLE Cargo (
    ID_Cargo INT PRIMARY KEY AUTO_INCREMENT,
    Posicion_Laboral VARCHAR(60) NOT NULL,
    ID_Departamento INT NOT NULL,
    FOREIGN KEY (ID_Departamento) REFERENCES Departamentos(ID_Departamento)
);

-- Tabla Empleados
CREATE TABLE Empleados (
    ID_Empleado INT PRIMARY KEY AUTO_INCREMENT,
    Nombre_Empleado VARCHAR(50) NOT NULL,
    Apellido_Empleado VARCHAR(50) NOT NULL,
    Correo_Electronico VARCHAR(90) NOT NULL,
    Telefono VARCHAR(20) NOT NULL,
    ID_Cargo INT NOT NULL,
    FOREIGN KEY (ID_Cargo) REFERENCES Cargo(ID_Cargo)
);

-- Tabla Proyectos
CREATE TABLE Proyectos (
    ID_Proyecto INT PRIMARY KEY AUTO_INCREMENT,
    Nombre_Proyecto VARCHAR(100) NOT NULL,
    Descripcion_Del_Proyecto TEXT NOT NULL,
    ID_Empleado INT NOT NULL,
    FOREIGN KEY (ID_Empleado) REFERENCES Empleados(ID_Empleado)
);

-- Tabla Salario_Fechas
CREATE TABLE Salario_Fechas (
    ID_Salario INT PRIMARY KEY AUTO_INCREMENT,
    Fecha DATETIME NOT NULL,
    ID_Empleado INT NOT NULL,
    Horas_Trabajadas INT NOT NULL,
    Horas_Extras INT,
    Desempeno VARCHAR(500),
    FOREIGN KEY (ID_Empleado) REFERENCES Empleados(ID_Empleado)
);
