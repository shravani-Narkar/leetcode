SELECT Department, Employee, Salary
FROM (
    SELECT D.name AS Department, E.name AS Employee, E.salary AS Salary,
    DENSE_RANK() OVER (PARTITION BY E.departmentId ORDER BY salary DESC) rn
    FROM Employee AS E
    JOIN Department AS D 
    ON E.departmentId = D.id
) t
WHERE rn = 1;