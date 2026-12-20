# Power BI: "Social-to-Sales Snapshot" (3 pages)

Load: `data/processed/ga4_funnel.csv`, `data/raw/hillstrom_email.csv`, `data/tiktok/tiktok_videos_collected.csv`, `data/tiktok/brands.csv`.
Put the data source and period in a footer on each page (they're different businesses).

## Measures
```DAX
Sessions = SUM(ga4_funnel[sessions])
Conversion Rate = DIVIDE(SUM(ga4_funnel[purchases]), [Sessions])
Cart to Checkout = DIVIDE(SUM(ga4_funnel[checkout]), SUM(ga4_funnel[add_to_cart]))
Email Visit Rate = AVERAGE(hillstrom_email[visit])
No-Email Visit Rate = CALCULATE([Email Visit Rate], hillstrom_email[segment] = "No E-Mail")
Visit Uplift (pts) = ([Email Visit Rate] - [No-Email Visit Rate]) * 100
Median Engagement = MEDIANX(tiktok_videos_collected,
    DIVIDE(tiktok_videos_collected[likes] + tiktok_videos_collected[comments] + tiktok_videos_collected[shares] + tiktok_videos_collected[saves], tiktok_videos_collected[views]))
```

## Pages
1. **TikTok content**: median engagement and share rate by content theme and by hook type (bar charts); table of the top 10 videos.
2. **Website funnel (GA4)**: funnel visual with device and channel slicers; weekly sessions and conversion lines.
3. **Email**: visit rate and spend by group (no email / mens / womens); uplift by customer group (bar chart).

Chart titles should state the finding ("Demo videos get 2× the shares"), not just the topic.
