
--DENIS BRAYAN ZAMBRANO RAICU 
--1. Muestra las competiciones celebradas en Estados Unidos.

SELECT nombre, fecha_inicio, fecha_fin, codpais, ubicacion FROM competicion WHERE codpais = 'USA';

--2. Muestra los eventos(pruebas realizadas) en la competición del año 2023, junto con el nombre de la disciplina y el nombre de la competición. Ordémalos por la distancia de la disciplina.

SELECT c.nombre AS competicion, d.nombre AS disciplina, e.fecha
FROM eventos e
JOIN competicion c ON e.id_competicion = c.id
JOIN disciplinas d ON e.id_disciplina = d.id
WHERE YEAR(c.fecha_inicio) = 2023
ORDER BY d.distancia DESC;

--3.Cuántas atletas hay de cada país. Quédate sólo con los países que tienes dos atletas o más. Ordénalos por cantidad
SELECT pais, COUNT(*) AS total_atletas
FROM atletas
GROUP BY pais
HAVING COUNT(*) >= 2
ORDER BY total_atletas DESC;

--4.Muestra para cada carrera de los mundiales del 2023 el mejor tiempo y el peor tiempo

SELECT d.nombre AS disciplina, 
MIN(r.resultado) AS mejor_tiempo, 
MAX(r.resultado) AS peor_tiempo
FROM resultados r
JOIN eventos e ON r.id_evento = e.id
JOIN competicion c ON e.id_competicion = c.id
JOIN disciplinas d ON e.id_disciplina = d.id
WHERE c.nombre LIKE '%Mundial%' AND YEAR(c.fecha_inicio) = 2023
GROUP BY e.id, d.nombre;

5.Para cada atleta muestra su nombre y su apellido en una única columna, el tiempo obtenido. Descarta aquellos atletas que no tengan tiempo.


6. Mostrar los nombres de las carreras femeninas de menos de 600 metros.

SELECT nombre
FROM disciplinas
WHERE es_masculina = FALSE 
AND distancia < 600;

7. Mostrar todas las puntuaciones del atleta Noah Lies en todas las disciplinas
donde puede participar(masculinas). Mostrar null si no ha participado en una
disciplina. Mostrar los nombres, fechas, lugares y resultados


