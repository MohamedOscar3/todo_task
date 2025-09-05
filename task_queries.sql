-- Query 1: Retrieve tasks for a specific user and stage (column)
-- This query filters tasks by both user ID and stage
-- Parameters: @userId, @stage
SELECT 
    t.id,
    t.title,
    t.description,
    t.stage,
    t.index,
    t.created_at,
    t.updated_at
FROM 
    tasks t
WHERE 
    t.user_id = @userId
    AND t.stage = @stage
ORDER BY 
    t.index ASC,
    t.created_at DESC;

-- Query 2: Count tasks in each stage (column)
-- This query provides a count of tasks grouped by stage
-- Useful for dashboard statistics
SELECT 
    t.stage,
    COUNT(t.id) AS task_count
FROM 
    tasks t
GROUP BY 
    t.stage
ORDER BY 
    CASE 
        WHEN t.stage = 'backlog' THEN 1
        WHEN t.stage = 'in_progress' THEN 2
        WHEN t.stage = 'review' THEN 3
        WHEN t.stage = 'completed' THEN 4
        ELSE 5
    END;

-- Query 3: List all tasks with related user info using JOINs
-- This comprehensive query joins tasks with users
-- Returns complete information about tasks and their relationships
SELECT 
    t.id AS task_id,
    t.title,
    t.description,
    t.stage,
    t.index,
    t.created_at,
    t.updated_at,
    u.id AS user_id,
    u.name AS user_name,
    u.email AS user_email
FROM 
    tasks t
INNER JOIN 
    users u ON t.user_id = u.id
ORDER BY 
    t.stage,
    t.index ASC,
    t.created_at DESC;
