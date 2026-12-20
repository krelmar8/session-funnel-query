WITH steps(step, event_name, position) AS (
  VALUES ('start', 'session_start', 1),
         ('view', 'page_view', 2),
         ('purchase', 'purchase', 3)
),
session_steps AS (
  SELECT e.session_id, MIN(s.position) AS position
  FROM events e JOIN steps s USING (event_name)
  GROUP BY e.session_id, s.position
)
SELECT s.step, COUNT(DISTINCT x.session_id) AS sessions
FROM steps s LEFT JOIN session_steps x ON x.position >= s.position
GROUP BY s.position, s.step ORDER BY s.position;