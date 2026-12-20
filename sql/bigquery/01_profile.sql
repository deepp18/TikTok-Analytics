
SELECT COUNT(*) AS events, COUNT(DISTINCT user_pseudo_id) AS users,
       MIN(event_date) AS first_day, MAX(event_date) AS last_day
FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`;

SELECT event_name, COUNT(*) AS events
FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
GROUP BY event_name ORDER BY events DESC;

SELECT traffic_source.source, traffic_source.medium, COUNT(DISTINCT user_pseudo_id) AS users
FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
GROUP BY 1, 2 ORDER BY users DESC LIMIT 20;
