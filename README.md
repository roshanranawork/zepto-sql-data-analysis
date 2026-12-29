# Zepto Product Data Analysis with SQL

A portfolio project by **Roshan**. I use SQL to explore, clean and analyse product listings from Zepto, a quick-commerce grocery app, and answer business questions on pricing, discounts, stock and inventory.

## Project files

| File | What it contains |
|---|---|
| `SQL-analysis-by-Roshan.sql` | Data exploration, cleaning and 8 business questions |
| `Analysis_Done_By_SQl.csv` | Cleaned product data, with prices in rupees |

## Dataset

3,731 rows, 14 category labels, 1,680 distinct product names. Each row is a product listing (SKU).

| Column | Meaning |
|---|---|
| `sku_id` | Listing ID |
| `category` | Product category |
| `name` | Product name |
| `mrp` | Maximum retail price (₹) |
| `discountpercent` | Discount on MRP (%) |
| `availablequantity` | Units in stock |
| `discountedsellingprice` | Price after discount (₹) |
| `weightingms` | Weight in grams |
| `outofstock` | True if the item is out of stock |
| `quantity` | Pack quantity (unit varies by product) |

## Workflow

1. **Exploration:** row count, sample rows, NULL check, distinct categories, stock status, repeated product names.
2. **Cleaning:** removed rows with an MRP of 0 and converted prices from paise to rupees.
3. **Analysis:** answered the business questions below.

## Business questions and findings

| # | Business question | SQL concepts | Finding |
|---|---|---|---|
| 1 | Which 10 products offer the highest discount? | `DISTINCT`, `ORDER BY`, `LIMIT` | The top discount is 51% (Dukes Waffy wafers), followed by several products at 50% |
| 2 | Which high-MRP (above ₹300) products are out of stock? | `WHERE`, `AND` | 4 products, led by Patanjali Cow's Ghee (₹565) |
| 3 | What is the potential revenue of the available stock in each category? | `SUM`, `GROUP BY` | Munchies and Cooking Essentials are highest, at ₹3,37,369 each |
| 4 | Which products have an MRP of ₹500 or more and a discount below 10%? | Multiple filters, multi-column sort | 39 results, many of them edible oils |
| 5 | Which 5 categories have the highest average discount? | `AVG`, `ROUND`, `GROUP BY` | Fruits & Vegetables (15.46%), then Meats, Fish & Eggs (11.03%) |
| 6 | Which products of 100 g or more cost the least per gram? | Calculated column, `ROUND` | Onion (3 kg pack) and Aashirvaad Iodised Salt are about ₹0.019 per gram |
| 7 | How do products split into Low, Medium and Bulk weight groups? | `CASE WHEN` | Low (under 1 kg): 1,613. Medium (1 kg to under 5 kg): 147. Bulk (5 kg and above): 22 |
| 8 | What is the total inventory weight in each category? | `SUM` of an expression, `GROUP BY` | Munchies and Cooking Essentials are heaviest, at about 1,405 kg each |

## SQL core concepts used

- **Filtering:** `WHERE`, `AND`, `OR`, `IS NULL`
- **Aggregation:** `COUNT`, `SUM`, `AVG`, `GROUP BY`, `HAVING`
- **Sorting and limiting:** `ORDER BY`, `LIMIT`, `DISTINCT`
- **Transformation:** arithmetic expressions, `ROUND`, `CASE WHEN`, column aliases
- **Data cleaning:** `DELETE`, `UPDATE`

## Data limitations

- **Some categories hold identical product lists:** Munchies and Cooking Essentials; Personal Care and Paan Corner; Packaged Food, Ice Cream & Desserts and Chocolates & Candies; Beverages and Dairy, Bread & Batter. Category results (Q3, Q5, Q8) repeat for these groups, and adding categories together counts products more than once.
- **Revenue is an estimate:** it is selling price × units in stock, not actual sales.
- **Some weights look doubtful:** for example, Vicks Cough Drops is listed at 1,160 g for ₹20, which makes it appear first in Q6.

## How to run

These steps use PostgreSQL.

1. Create the table:

```sql
CREATE TABLE zepto (
    sku_id                 INTEGER PRIMARY KEY,
    category               VARCHAR(120),
    name                   VARCHAR(200),
    mrp                    NUMERIC(8,2),
    discountpercent        NUMERIC(5,2),
    availablequantity      INTEGER,
    discountedsellingprice NUMERIC(8,2),
    weightingms            INTEGER,
    outofstock             BOOLEAN,
    quantity               INTEGER
);
```

2. Load the data from `psql`:

```
\copy zepto FROM 'Analysis_Done_By_SQl.csv' WITH (FORMAT csv, HEADER true, ENCODING 'WIN1252')
```

3. Run the queries in `SQL-analysis-by-Roshan.sql`.

> **Note:** the CSV is already cleaned. Skip the `UPDATE` statement, or prices will be divided by 100 a second time.
