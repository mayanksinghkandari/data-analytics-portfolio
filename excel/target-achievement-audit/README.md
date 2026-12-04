# Excel audit: Why did target achievement show 3,964.72%?

**Tools:** Excel, PivotTables, Power Pivot, DAX  
**Business question:** How did total sales compare with the total target?

## Finding

The original PivotTable added up each row's sales-to-target percentage. The Grand Total should instead divide total sales by total target.

| Check | Verified result |
| --- | ---: |
| Total Sales | ₹64,292.00 |
| Total Target | ₹36,000.00 |
| Before: sum of individual percentages | 3,964.72% |
| After: total sales ÷ total target | **178.59%** |

Sales reached **178.59% of target**, or **78.59% above target**.

## The fix

I created the `Target Achievement %` measure in the `Sales` table in the Power Pivot Data Model:

```dax
Target Achievement % :=
DIVIDE(SUM(Sales[Sales]), SUM(Sales[Target]))
```

I replaced `Sum of Target Achievement` with the measure in the PivotTable and formatted it as a percentage with two decimals. I verified the Grand Total and spot-checked a date with multiple orders: on **20 March 2023**, ₹8,013 in sales divided by ₹4,000 in target gives **200.33%**, not **461.32%**.

## Evidence

- [Corrected Excel workbook](target-achievement-audit.xlsx)
- [Before: original PivotTable](images/before.png)
- [After: corrected PivotTable](images/after.png)

Open the `Target_Achievement_By_Date` sheet to see the PivotTable and `sales data table` to check the 20 underlying rows.

[Back to the portfolio](../../README.md)
