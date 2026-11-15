# Do Londoners Prefer Dark Clothes?

A Creative Coding project for **IN1007 Programming in Java** at City St George's, University of London, inspired by *Dear Data* by Giorgia Lupi and Stefanie Posavec.

## The Question

Having lived in London for many years, the impression is that most people wear dark clothes. But is this actually true, and does it change with weather or time of day? I will measure clothing choices of **Dark** vs **Bright**.

## Methods

### Rules

To keep data consistent, the following rules are fixed for the entire project:

**Colours** are discriminated via eyeball, along a pseudo-HSV system: considered **Dark** if value is eyeball-judged to be ≤ 60% along the **Value** axis, else considered **Bright**. For simplicity, **Hue** is not taken into consideration.

**Light Conditions** describe the outdoor light at the time of observation:
- **Daylight**: the sun is up
- **Twilight**: dawn or dusk
- **Night**: after dark

**Weather** uses a fixed set of words:
- **Clear**: the sun shines through, even if there are clouds. During night, this means no precipitation
- **Overcast**: cloud cover with no sun getting through. Not applicable during night
- **Rain**: it is raining

### Observations

Observations will be made on fellow commuters on transit to and from university, or any other location travelled to. For **GDPR** compliance and to respect privacy, only the **outermost layer** (coats/jackets/tops/etc.) will be recorded: no photos or anything else that could identify an individual.

Upon being seated, the clothing colour of all present and observable commuters is recorded, to avoid bias towards eye-catching patterns, colours or designs. Passengers entering are counted, passengers leaving are not, to prevent accidental double-counting.

Individuals with no choice in clothing, e.g. students in uniform, bus drivers, police officers and uniformed staff such as shopworkers, are not counted if their outermost layer is part of their uniform.

#### Example Tally Table

Date:
Time:
Light Conditions:
Weather:

| Dark | Bright |
|---|---|
| Tally marks go here | Tally marks go here |

### Order of Operations

1. Tally observations by hand on phone with stylus
2. Tabulate into `DearData100/data/data.csv`, one dated row per journey containing the light conditions, weather, and totals of **Dark** and **Bright**
3. Commit data to repo

#### Example Digital Table

| Date | Time | Light Conditions | Weather | Dark Count | Bright Count |
|---|---|---|---|---|---|
| 2026-10-12 | 08:45 | Daylight | Overcast | 28 | 13 |
| 2026-10-13 | 18:00 | Twilight | Rain | 26 | 17 |

Dates are `YYYY-MM-DD` and times are 24-hour `HH:MM`.

## Files

- `DearData100/` - the Processing sketch
- `DearData100/data/data.csv` - the collected observations (Processing loads data from the sketch's own `data` folder)

## Progress

Target: at least 100 individual data points, a data point being a single tally mark.

As of 23 Oct 2026: **318 observations across 12 journeys**.

As of November: Some time before November, it became quicker/more convenient to type the numbers rather than draw tally marks. Data has been collected in this way so far.

## Use of AI

Claude (Anthropic) was deployed as an advisor to explain concepts, teach new syntax, and review code and methodology. All code is written and understood by me, unless otherwise disclosed as AI-generated. 
- 24 scribbles for data visualisation were drawn manually by hand on a single file, Claude was then deployed to separate them into 24 equally sized images, and alter the lines to be more readable when resized
- Claude suggested parameterising Day Class values via a boxSize variable, I expanded the parameterisation to parameterise boxSize, and most other measurements needed for the calendar layout, to be based off canvas width
- New Syntax Claude taught: Table, tint(), import java.time.*, LocalDate, frameCount, this.