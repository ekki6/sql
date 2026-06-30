/*select COUNT(*) --student_name, gpa, school_lunch 
from students
where school_lunch = 'Yes' and gpa > 3.3;*/
--order by gpa DESC;

/*select grade_level, AVG(gpa) AS avg_gpa
FROM students
GROUP BY grade_level
HAVING AVG(gpa) < 3.3
ORDER BY grade_level;*/

/*SELECT DISTINCT gpa
FROM students
ORDER BY gpa DESC;*/

SELECT students.id, students.student_name,
       student_grades.class_name, student_grades.final_grade
FROM students LEFT JOIN student_grades
    ON students.id = student_grades.student_id
ORDER BY students.id;
