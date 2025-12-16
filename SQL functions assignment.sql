CREATE TABLE Student_Performance (
	student_id INT PRIMARY KEY,
	name VARCHAR(50),
	course VARCHAR(30),
	score INT,
	attendance INT,
	mentor VARCHAR (50),
	join_date DATE,
	city VARCHAR(50)
  
  INSERT INTO Student_Performance (student_id,name,course,score,attendance,mentor,join_date,city)
	VALUES (101, 'Aarav Mehta','DataScience',88,92,'Dr.Sharma','2023-06-12','Mumbai'),
  			(102, 'riya singh','DataScience',76,85,'Dr.Sharma','202
            3-07-01','delhi'),
  			(103, 'kabir khanna','python',91,96,'ms. nair','2023-06-20','Mumbai'),
  			(104, 'tanvi patel','sql',84,89,'mr.iyer','2023-05-30','bengaluru'),
  			(105, 'ayesha khan','python',67,81,'ms. nair','2023-07-10','hyderabad'),
  			(106, 'dev sharma','sql',73,78,'mr. iyer','2023-05-28','pune'),
  			(107, 'arjun verma','tableau',95,98,'ms. kapoor','2023-06-15','delhi'),
  			(108, 'meera pillai','tableau', 82,87,'ms. kapoor','2023-06-18','kochi'),
  			(109, 'nikhil rao','DataScience',79,82,'Dr.Sharma','2023-07-05','Mumbai'),
  			(110, 'priya desai','sql',92,94,'mr. iyer','2023-05-27','bengaluru'),
  			(111, 'siddharth jain','python',85,90,'Dr.Sharma','2023-07-02','Mumbai'),
  			(112, 'sneha kulkarni','tableau',74,83,'ms. kapoor','2023-06-10','Mumbai'),
  			(113, 'rohan gupta','sql',89,91,'mr. iyer','2023-05-25','delhi'),
  			(114, 'ishita joshi','DataScience',93,97,'Dr.Sharma','2023-06-25','bengaluru'),
 		    (115, 'yuvraj rao','python',71,84,'Dr.Sharma','2023-07-12','Mumbai');

-- Q 1}
select name,score, rank() over (order by score desc) as student_rank
from student_performance
order by student_rank;

-- Q 2}
select name,score, lag(score, 1) over (order by score asc)
from student_performance
group by name
order by score;

-- Q 3}
SELECT student_id, UPPER(name) AS uppercase_name,
    course,
    score,
     TO_CHAR(join_date, 'Month') AS join_month
FROM  Student Performance
ORDER BY  student_id;

-- Q 4}
SELECT
    name,  attendance AS current_attendance,
    LEAD(attendance, 1) OVER (ORDER BY attendance ASC) AS next_student_attendance
FROM  Student_Performance
ORDER BY  urrent_attendance ASC;

-- Q 5}
SELECT
    student_id,    UPPER(name) AS student_name,
    course,
    score,
    NTILE(4) OVER (ORDER BY score DESC) AS performance_group
FROM   Student_Performance
ORDER BY  performance_group,
    score DESC;
    
-- Q 6}
SELECT
    student_id,
    UPPER(name) AS student_name,
    course,
    attendance,
    ROW_NUMBER() OVER (PARTITION BY course
        ORDER BY attendance DESC
    ) AS attendance_rank_in_course
FROM   Student_Performance
ORDER BY    course,
    attendance_rank_in_course;

-- Q 7}
SELECT student_id,
    name,
    join_date,
    DATEDIFF(join_date, '2025-12-16') AS enrollment_duration_days
FROM  Student_Performance
ORDER BY  enrollment_duration_days DESC;

-- Q 8}
SELECT  student_id,
    name,
    join_date,
    TO_CHAR(join_date, 'Month YYYY') AS formatted_join_date
FROM   Student_Performance
ORDER BY  join_date;

-- Q 9}
SELECT student_id, name, course, score, mentor,  join_date,  CASE
   WHEN LOWER(city) = 'mumbai' THEN 'MUM'
   ELSE city
   END AS display_city
FROM  Student_Performance
ORDER BY  student_id;

-- Q 10}
SELECT DISTINCT
    course,
    FIRST_VALUE(score) OVER (
        PARTITION BY course
        ORDER BY score DESC
    ) AS highest_score_in_course
FROM
    Student_Performance
ORDER BY
    course;