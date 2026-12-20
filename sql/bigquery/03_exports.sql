-- 03 · Two exports. Run each one, then "Save results → CSV (local file)" into data/processed/.

-- (A) → ga4_funnel.csv
SELECT session_date, device_category, channel, user_type,
       COUNT(*) AS sessions, SUM(view_item) AS view_item, SUM(add_to_cart) AS add_to_cart,
       SUM(checkout) AS checkout, SUM(purchase) AS purchases, ROUND(SUM(revenue_usd), 2) AS revenue_usd
FROM `YOUR_PROJECT.ga4_analysis.sessions`
GROUP BY 1, 2, 3, 4
ORDER BY 1;

-- (B) → ga4_funnel_summary.csv  (quick check you can also read directly in BigQuery)
SELECT device_category,
       COUNT(*) AS sessions,
       ROUND(SAFE_DIVIDE(SUM(add_to_cart), SUM(view_item)), 3) AS view_to_cart,
       ROUND(SAFE_DIVIDE(SUM(checkout), SUM(add_to_cart)), 3)  AS cart_to_checkout,
       ROUND(SAFE_DIVIDE(SUM(purchase), SUM(checkout)), 3)     AS checkout_to_purchase,
       ROUND(SAFE_DIVIDE(SUM(purchase), COUNT(*)), 4)          AS conversion_rate
FROM `YOUR_PROJECT.ga4_analysis.sessions`
GROUP BY device_category ORDER BY sessions DESC;
