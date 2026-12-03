-- Reorder industries per marketing's requested priority (2026-12-03).
-- sort_order drives every industry list on the site: header dropdown,
-- footer, homepage, /industries, sitemap and the admin list.
UPDATE industries SET sort_order = CASE slug
  WHEN 'healthcare-staffing'       THEN 1
  WHEN 'manufacturing-staffing'    THEN 2
  WHEN 'finance-staffing'          THEN 3
  WHEN 'engineering-staffing'      THEN 4
  WHEN 'legal-staffing'            THEN 5
  WHEN 'logistics-staffing'        THEN 6
  WHEN 'it-staffing'               THEN 7
  WHEN 'administrative-staffing'   THEN 8
  WHEN 'sales-staffing'            THEN 9
  WHEN 'customer-service-staffing' THEN 10
  WHEN 'creative-design-staffing'  THEN 11
  WHEN 'hospitality-staffing'      THEN 12
  ELSE 100 + sort_order
END;

-- Check: should list all 12 in the new order, none at 100+.
SELECT sort_order, slug, name FROM industries ORDER BY sort_order;
