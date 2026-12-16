# Feature recipes run (frec02, Claude, 2026-12-16)

Main file: FEATURE_RECIPES.md in this folder. Check queries and outputs: sql/.

Biggest findings:
- Browsing v4 is site level only (no category nodes); sessions_email and sessions_push are always NULL.
- daily_customer_category_activity_v1.deal_spend is 0 on every row: use the price proxy.
- campaign_sends_v6, campaign_send_history_v4, item_attributes_v1, item_price_state_weekly_v1, item_deal_share_v1, customer_geo_keys_v4, category_hierarchy_v2, campaign_labels_v2 do not exist as real tables.
- Walmart+ codes (inferred from order status): 1 and 2 paid, 3 trial, 4 former, 5 never.
- Item-level add-to-cart and search clicks exist for August 2026 only (cce_br_browse_event_v1).

DONE
GB billed: 356.37 (18 jobs)
Features: 132 rows; 115 possible (2 need a table built first), 7 masked (as-of unknown), 10 not possible; 20 not-possible items with unlock steps
