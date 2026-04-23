SELECT DISTINCT
    c1.course_id,
    c1.course_name,
    c1.price,
    c1.instructor_id
FROM courses c1
INNER JOIN courses c2 ON c1.price = c2.price
WHERE c2.instructor_id = 5;
-- Tìm tất cả khóa học có mức giá bằng với bất kỳ mức giá nào của giảng viên id = 5
SELECT 
    c.course_id, 
    c.course_name, 
    c.price, 
    c.instructor_id
FROM courses c
WHERE c.price IN (
    SELECT DISTINCT price 
    FROM courses 
    WHERE instructor_id = 5
);