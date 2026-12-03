# Excel Audit | Why did target achievement show 3,964.72%?

**Tools:** Excel · PivotTable · Data Model · DAX
**Skills:** Aggregation logic · checking numbers · root-cause analysis · business interpretation

---

## TL;DR

| Calculation | Result | Correct? |
|---|---:|:---:|
| Sum of individual achievement percentages (PivotTable default) | **3,964.72%** | ❌ |
| Total sales ÷ total target (DAX measure) | **178.6%** | ✅ |

**Sales came in at 178.6% of target, which is 78.6% above target.** The dashboard was overstating
performance by more than 20 times because of how the Grand Total was calculated.

---

## 1. Business question

> *"Across the whole business, how did total sales compare with the total target?"*

A manager reading a dashboard looks at the **Grand Total** first. If that number is wrong,
every decision made from it is wrong too.

## 2. The problem

While practising Excel dashboards, I saw that the PivotTable Grand Total showed
**3,964.72%** target achievement. No business beats its target by almost 40 times, so I treated
this as a calculation error, not a result.

## 3. Root cause

The dataset had a pre-calculated **achievement % column** on each row. The PivotTable
**summed** that column, so the Grand Total became the *sum of every row's percentage*.

**You can't add percentages that have different denominators.** A row-level percentage
only makes sense for that row. At the total level, achievement has to be recalculated
from the underlying totals.

### Illustrative example (not the project data)

| Rep | Sales | Target | Achievement % |
|---|---:|---:|---:|
| A | 120 | 100 | 120% |
| B | 90 | 100 | 90% |
| C | 300 | 200 | 150% |
| **Sum of % (wrong)** | | | **360%** |
| **Total ÷ Total (correct)** | **510** | **400** | **127.5%** |

Averaging the percentages (120% + 90% + 150%) / 3 = 120% is **also wrong**, because it gives a
small target the same weight as a large one.

## 4. The fix

I loaded the data into the **Excel Data Model** and replaced the summed column with a DAX
measure that recalculates achievement at whatever level the PivotTable is showing:

```dax
Target Achievement % :=
DIVIDE ( SUM ( Sales[Sales] ), SUM ( Sales[Target] ) )
```

Why this works:

- `SUM ( Sales[Sales] )` and `SUM ( Sales[Target] )` are worked out **for the current filter
  context**, whether that's one row, one region or the Grand Total.
- `DIVIDE` handles a zero or blank target safely and returns blank instead of an error.
- The measure is formatted as a **percentage**, so no extra column is needed.

## 5. Result

| Metric | Before | After |
|---|---:|---:|
| Grand Total target achievement | 3,964.72% | **178.6%** |

**Interpretation:** total sales reached **178.6% of target**, so the business beat its
target by **78.6%**. That's still strong performance, but it's believable and can be defended
in front of a manager.

## 6. What I learned

- **Never trust a Grand Total without checking it.** If a number looks too good, it usually is.
- **Ratios have to be recalculated at every level.** Summing or averaging percentages hides the
  denominators.
- **Measures beat calculated columns for KPIs**, because they respond to filters correctly.
- The same rule applies in **SQL** (`SUM(sales) / SUM(target)`, not `SUM(sales / target)`) and in
  **Power BI**.

---

[← Back to portfolio](../../README.md)
