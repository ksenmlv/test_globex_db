WITH SubdivisionHierarchy AS (
    -- нахождение подразделения сотрудника-1 с id 710253
    SELECT id, name, parent_id, 0 AS sub_level
    FROM subdivisions
    WHERE id = (SELECT subdivision_id FROM collaborators WHERE id = 710253)

    UNION ALL

    -- нахождение всех подчиненных подразделений
    SELECT s.id, s.name, s.parent_id, sh.sub_level + 1
    FROM subdivisions s
    INNER JOIN SubdivisionHierarchy sh ON s.parent_id = sh.id
)

SELECT c.id, c.name, s.name AS sub_name, s.id AS sub_id, sh.sub_level,
    COUNT(*) OVER (PARTITION BY s.id) AS colls_count
FROM collaborators c
INNER JOIN SubdivisionHierarchy sh ON c.subdivision_id = sh.id
INNER JOIN subdivisions s ON sh.id = s.id
WHERE c.age < 40
    AND s.id NOT IN (100055, 100059)
ORDER BY sh.sub_level;
