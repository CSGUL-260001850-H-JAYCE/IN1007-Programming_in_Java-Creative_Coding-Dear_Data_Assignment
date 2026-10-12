# Do Londoners Prefer Dark Clothes?

A Creative Coding project for **IN1007 Programming in Java** at City St George's University of London, inspired by *Dear Data* by Giorgia Lupi and Stefanie Posavec.

## The Question

Having lived in London for many years, the impression is that most people wear dark clothes. But is this actually true, and does it change with weather or time of day? I will measure clothing choices of **Dark** vs **Bright**

## Methods

### Rules:

To keep data consistent, the following rules are fixed for the entire project:

**Colours** are discriminated via eyeball, along a pseudo-HSV system: considered **Dark** if value is eyeball-judged to be ≤ 60% along the **Value** axis, else considered **Bright.** For simplicity, **Hue** is not taken into consideration.

### Observations:

Observations will be made on fellow commuters on transit to and from university, or any other location travelled to. For **GDPR** compliance and to respect privacy, only **outermost layer** (coats/jackets/tops/etc) will be recorded - no photos or anything else that could identify an individual. 

Upon being seated, clothing colour of all present and observable commuters to be recorded, to avoid bias with eye-catching patterns, colours or designs. Passengers entering are counted, passengers leaving are not, to prevent accidental double-counting. 

Individuals with no choice in clothing, e.g. students in uniform, bus drivers, police officers, uniformed staff such as shopworkers, not to be counted if outermost layer is a component of their uniform.

#### Example Tally Table:
Date:
Time:
Weather:
| Dark | Bright |
|---|---|
| Tally marks go here | Tally marks go here |

### Order of Operations:

1. Tally observations by hand on phone with stylus
2. Tabulate into `data/data.csv`, one dated row per journey containing totals of **Dark** and **Bright**, and apparent weather conditions at time of observation
3. Commit data to repo

#### Example Digital Table:

| Date | Time | Light Conditions | Weather | Dark Count | Bright Count |
| 2026-10-12 | 8:45 | Daylight | Overcast | 28 | 13 |
| 2026-10-13 | 18:00 | Twilight | Rain | 26 | 17 |

## Files

- `DearData100/` - the Processing Sketch
- `data/data.csv` - the collected observations

## Progress

Target: at least 100 individual data points, data point defined as a single tally mark
