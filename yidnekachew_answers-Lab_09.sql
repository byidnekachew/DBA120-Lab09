SELECT * FROM dept
SELECT * FROM emp
SELECT * FROM salgrade;

-- Question 1.
SELECT e.ename, e.deptno, d.dname
    FROM emp e, dept d
    WHERE e.deptno = d.deptno;
 
-- 14 rows returned in 0.01 seconds

-- Question 2.
SELECT DISTINCT e.job, d.loc
    FROM emp e, dept d
    WHERE d.deptno = 30 AND d.deptno = e.deptno;
 
-- 3 rows returned in 0.01 seconds

-- Question 3.
SELECT e.ename, d.dname, d.loc
    FROM emp e, dept d
    WHERE e.comm > 0 AND d.deptno = e.deptno;
 
-- 3 rows returned in 0.01 seconds	

-- Question 4.
SELECT e.ename, d.dname
    FROM emp e, dept d
    WHERE e.ename LIKE '%A%' AND d.deptno = e.deptno;
 
-- 7 rows returned in 0.01 seconds	

-- Question 5.
SELECT e.ename, e.job, d.deptno, d.dname
    FROM emp e, dept d
    WHERE d.loc = 'DALLAS' AND d.deptno = e.deptno;

-- 5 rows returned in 0.02 seconds

-- Question 6.
SELECT e.ename AS Employee, e.empno AS Emp#, m.ename AS Manager, m.empno AS Mgr#
    FROM emp e, emp m
    WHERE e.mgr = m.empno;
 
-- 13 rows returned in 0.01 seconds

-- Question 7.
SELECT e.ename AS Employee, e.empno AS Emp#, m.ename AS Manager, m.empno AS Mgr#
    FROM emp e LEFT JOIN emp m
    ON e.mgr = m.empno;

-- 14 rows returned in 0.02 seconds

-- Question 8.
SELECT e.deptno AS Department, e.ename AS Employee, c.ename AS Collegue
    FROM emp e, emp c
    WHERE e.deptno = c.deptno AND e.ENAME != c.ENAME;

-- 56 rows returned in 0.01 seconds

-- Question 9.
SELECT e.ename, e.job, d.dname, e.salary, s.grade
    FROM emp e, dept d, salgrade s
    WHERE e.deptno = d.deptno AND e.salary BETWEEN s.losal AND s.hisal;

-- 14 rows returned in 0.01 seconds

-- Question 10.
SELECT e.ename, e.hiredate
    FROM emp e
    WHERE e.hiredate > '5/1/1981';

-- 9 rows returned in 0.01 seconds

-- Question 11.
SELECT e.ename AS Employee, e.hiredate AS "Emp Hired", m.ename AS Manager, m.hiredate AS "Mgr Hired"
    FROM emp e, emp m
    WHERE e.mgr = m.empno AND e.hiredate < m.hiredate;

--  6 rows returned in 0.01 seconds