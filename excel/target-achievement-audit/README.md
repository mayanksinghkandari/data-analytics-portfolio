# Excel Audit | Why did target achievement show 3,964.72%?

During my Excel dashboard practice, I noticed that the PivotTable Grand Total
showed 3,964.72% target achievement. I wanted to check how total sales
actually compared with the total target.

| Calculation | Result |
|---|---:|
| Sum of individual achievement percentages | 3,964.72% |
| Total sales divided by total target | 178.6% |

## What I changed

The PivotTable was adding percentages from individual rows. I replaced
that calculation with a DAX measure that divides total sales by total
target and displays the result as a percentage.

## What the result means

Sales reached 178.6% of the target, which means sales were 78.6% above target.
