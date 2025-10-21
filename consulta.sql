CREATE DATABASE IF NOT EXISTS TechSolutions_SA,
USE TechSolutions_SA,

SELECT * FROM Empleados,
SELECT Nombre_Empleado, Apellido_Empleado, Correo_Electronico FROM Empleados,
WHERE d.ID_Departamento = 1 AND e.Nombre_Empleado LIKE '%a',
WHERE d.Nombre = 'Desarrollo de Software' OR d.Nombre = 'Marketing Digital',
WHERE Apellido_Empleado LIKE 'M%',
WHERE s.Fecha BETWEEN '2020-01-01' AND '2022-12-31',
WHERE s.Horas_Trabajadas > 160,
WHERE ID_Empleado < 10,
WHERE e.Apellido_Empleado LIKE 'G%' AND d.Nombre = 'Finanzas';
