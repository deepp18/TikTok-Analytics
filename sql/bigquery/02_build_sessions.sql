-- 02 · One row per session. Replace YOUR_PROJECT with your project ID, then Run.

CREATE OR REPLACE TABLE `YOUR_PROJECT.ga4_analysis.sessions` AS
WITH ev AS (
  SELECT
    user_pseudo_id,
    (SELECT value.int_value FROM UNNEST(event_params) WHERE key = 'ga_session_id')     AS ga_session_id,
    (SELECT value.int_value FROM UNNEST(event_params) WHERE key = 'ga_session_number') AS ga_session_number,
    PARSE_DATE('%Y%m%d', event_date) AS event_date,
    event_name,
    traffic_source.medium AS medium,
    device.category AS device_category,
    ecommerce.transaction_id,
    ecommerce.purchase_revenue_in_usd
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
)
SELECT
  CONCAT(user_pseudo_id, '-', CAST(ga_session_id AS STRING)) AS session_key,
  MIN(event_date) AS session_date,
  IF(MIN(ga_session_number) = 1, 'new', 'returning') AS user_type,
  ANY_VALUE(device_category) AS device_category,
  CASE
    WHEN ANY_VALUE(medium) = 'organic' THEN 'Organic Search'
    WHEN ANY_VALUE(medium) = 'referral' THEN 'Referral'
    WHEN ANY_VALUE(medium) = 'cpc' THEN 'Paid Search'
    WHEN ANY_VALUE(medium) = '(none)' THEN 'Direct'
    WHEN ANY_VALUE(medium) IN ('<Other>', '(data deleted)') THEN 'Obfuscated'
    ELSE 'Other'
  END AS channel,
  MAX(IF(event_name = 'view_item', 1, 0))      AS view_item,
  MAX(IF(event_name = 'add_to_cart', 1, 0))    AS add_to_cart,
  MAX(IF(event_name = 'begin_checkout', 1, 0)) AS checkout,
  MAX(IF(event_name = 'purchase', 1, 0))       AS purchase,
  SUM(IF(event_name = 'purchase', purchase_revenue_in_usd, 0)) AS revenue_usd
FROM ev
WHERE ga_session_id IS NOT NULL
GROUP BY session_key;

-- Check it worked
SELECT COUNT(*) AS sessions, SUM(purchase) AS purchases, ROUND(SUM(revenue_usd)) AS revenue
FROM `YOUR_PROJECT.ga4_analysis.sessions`;
