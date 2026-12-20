# Presentation script

Germany's energy consumption, 2027 to 2036. Sustainable Systems Modelling, oral on 23 December 2026.

Speakers: Mohamed Khalil Brik (Khalil) and Afomia Mulugeta (Afomia). Slide numbers follow `slides/main.pdf`.

Use this to rehearse. Say it in your own words on the day, and make sure each of you can explain every slide, not only your own.

## The four scenarios

| | Constant use per person | Use per person falls 2% a year |
|---|---|---|
| **No migration** | Scenario 0 | Scenario 1 |
| **Migration, 669 thousand a year** | Scenario 2 | Scenario 3 |

## Who presents what

| Part | Speaker | Slides | Content | Words | Time |
|---|---|---|---|---|---|
| 1 | Khalil | 1 to 7 | Title, question, brief, data, starting point, model overview, rates | 625 | 4:48 |
| 2 | Afomia | 8 to 11 | Matrix A, migration, output equation, responses | 313 | 2:24 |
| 3 | Khalil | 12 to 16 | Stability in eight steps: baseline and alternative matrices, polynomial, roots, poles, classification | 513 | 3:57 |
| 4 | Afomia | 17 to 25 | Validation, structural properties, transfer function, four scenarios, realism of 2%, sensitivity, sustainability, conclusions | 740 | 5:42 |
| | | | **Khalil total / Afomia total** | | **8:45 / 8:06** |

Times assume a calm 130 words a minute. Three handovers, each with one sentence that names the next speaker.

---

## Part 1. Khalil, slides 1 to 7

### Slide 1. Title

Good afternoon. I am Mohamed Khalil Brik, and this is Afomia Mulugeta. Our project models Germany's energy consumption from 2027 to 2036. We first predict the population with an age-class model, and then we turn people into energy.

### Slide 2. How much energy will Germany use from 2027 to 2036?

Our question is: how much final energy will Germany use each year from 2027 to 2036? Two things drive the answer: how many people live in Germany, and how much energy each person uses. So we compare four scenarios with two switches. Migration is on or off, and the energy per person either stays at its 2025 level, about 2,108 kilograms of oil equivalent, or falls by 2% a year because of efficiency policies. Scenario 0, with no migration and constant use, is our baseline. Scenarios 0 and 1 have no migration, scenarios 2 and 3 have migration. Scenarios 1 and 3 have the efficiency policy.

We answer it in three steps. First we predict the people, with an age-class model where migration is the external input. Then we turn people into energy. Finally we compare the four scenarios: their energy, their stability and their sensitivity.

We chose Germany because the data are detailed by single year of age, fertility is low, and migration changes a lot from year to year, so it is a real external input.

### Slide 3. The brief, step by step

This slide follows the brief. First the age-class model with migration as input. Then its natural and forced responses, the stability of the natural system, a check against data, and the structural properties. We finish with the four scenarios and what they mean for sustainability.

### Slide 4. Eurostat data for Germany

All data come from Eurostat. Population is a stock, counted on the first of January. Births, deaths and migration are flows during the year. So one step of the model goes from one January to the next, as the timeline shows.

We estimate the rates on 2015 to 2019, before COVID and before the census break. The migration profile comes from 2020 to 2024, by age reached during the year, which is the age on the next first of January. We only add up single ages, so nobody is counted twice.

### Slide 5. Starting point

This is our initial state, x of zero: 83.58 million people on 1 January 2025, by age and sex.

On the right is the population history. The two dashed lines are census breaks. From 2023 the counts follow the 2022 census, which found about 1.4 million fewer people. This matters later, when we validate the model.

### Slide 6. System overview

Here is the whole model on one slide. The state has ten entries: five age classes for women and five for men. Each year, survivors stay in their class or move up to the next one, with rates g. Women aged 15 to 49 have babies, who enter the first class as girls and boys. Net migration enters every class, through the profile B times the number of migrants u.

So the model is: x of k plus one equals A x of k plus B u of k. The matrix A contains survival, ageing and births.

### Slide 7. Rates from deaths, births and person-years

To build A we need rates, estimated on 2015 to 2019. For survival, we divide deaths by person-years, the average of two January populations. This gives a death rate m, and survival is e to the minus m. We use the exponential because m is a rate, not a probability: with a constant risk, survival over one year is e to the minus m.

For births, we divide the births in each class by the women in that class. Only two classes have babies: 15 to 24 and 25 to 49. 48.7% of the babies are girls, and newborns live half a year on average before the first of January.

Afomia will now put these rates into the matrix A.

---

## Part 2. Afomia, slides 8 to 11

### Slide 8. The matrix A

Thank you. Here are the rates in one matrix. The top right block is zero, because in the model men do not produce births. So A is block lower triangular.

Each block T has the survivors who stay on the diagonal, d equals s times one minus one over w, and the survivors who move up just below it, g equals s over w. The blocks L and H add the newborn girls and boys in the first row.

### Slide 9. Net migration is the external input

Migration is our external input. The bars show net migration, immigration minus emigration. In scenarios 2 and 3 we use the 2020 to 2024 mean: 669 thousand people a year. This mean is high because of 2022, the war in Ukraine, with 1.52 million. Without 2022 it would be 456 thousand.

The vector B is the age and sex profile, mostly people of working age. One entry is negative: men over 65 leave on net, about 2,400 a year.

### Slide 10. Energy is the output

Energy is the output of the system. Yearly energy is the energy per person, e zero, times the average of two January populations. Substituting the state equation gives the matrices C and D. D is not zero, because this year's migrants are already in the next January population.

Note that e zero covers all sectors: industry, transport, households and services. And this is an output equation, not an energy balance: there is no energy stock in the model.

### Slide 11. Natural and forced responses

Here is the first result. The population is the sum of two parts: the natural response, with no migration, and the forced response, driven only by migration.

Without migration, the population falls to 80.25 million in 2036, because fertility is too low. With migration, it rises to 88.11 million. The gap is 7.86 million. That is more than eleven years of migrants, because migrants also have children here.

Khalil will now explain why the natural response falls.

---

## Part 3. Khalil, slides 12 to 16

### Slide 12. Steps 1 and 2: baseline and alternative matrices

Thank you. For stability we follow the same steps for the four scenarios. Step one is the baseline matrix. Our baseline is scenario 0: no migration and constant use, so the system is x of k plus one equals A x of k, and the state matrix is A.

Step two is the alternative matrices. Efficiency multiplies the energy by 0.98 to the k. If we write z equals 0.98 to the k times x, then z follows 0.98 A. So scenarios 1 and 3 have the alternative matrix A1, equal to 0.98 A. Migration is different: it enters through B, as an input, so scenario 2 keeps the matrix A. Stability depends only on the state matrix, so we have two matrices to study: A and 0.98 A.

### Slide 13. Step 3: the characteristic polynomial

Step three is the characteristic polynomial, p A of z, the determinant of z I minus A. It has degree ten, but we do not solve it in one piece. Men give no births, so A is block triangular and the polynomial splits into a female part and a male part. The male block is triangular, so its roots are its diagonal entries. In the female block, women over 50 give no births, so they also give diagonal roots. What is left is a cubic: the birth loop of women aged 0 to 49.

For the alternative matrix, scaling the matrix by 0.98 scales every root by 0.98, so we get the same structure with a scaled cubic. We use the factored form on purpose: solving the expanded degree-ten polynomial numerically gives roots that are off by up to 0.04.

### Slide 14. Steps 4 and 5: roots and their absolute values

Steps four and five: the roots and their absolute values. Seven roots of A are diagonal entries, and the cubic gives the other three: 0.9936 and a complex pair. The roots of A1 are the same roots multiplied by 0.98. The largest absolute value is 0.9936 for A and 0.9737 for A1. That gives time constants of about 155 years and 37.5 years.

### Slide 15. Step 6: poles in the complex plane

Step six: the poles in the complex plane, against the unit circle. The dominant pole, 0.9936, comes from the birth loop: the population loses 0.64% a year. The complex pair has modulus 0.9: a damped echo of large and small generations, which fades in about ten years. The squares are the poles of 0.98 A: efficiency moves every pole towards the origin. No pole lies on or outside the unit circle.

### Slide 16. Steps 7 and 8: classify and interpret

Step seven: since every pole has absolute value below one, all four scenarios are asymptotically stable.

Step eight, the interpretation. In scenarios 0 and 1, without migration, the population slowly goes to zero, so stable here is not good news. In scenario 2, constant migration moves the equilibrium to x star, I minus A inverse B u: about 175 million people and 370 Mtoe, but it takes centuries to get there. In scenario 3 the input itself shrinks with 0.98 to the k, so energy goes to zero, but only on paper. The simulations in the plot agree with this classification.

Afomia will now check the model against real data.

---

## Part 4. Afomia, slides 17 to 25

### Slide 17. Validation

Thank you. Does the model work on real data? We fitted the rates on 2015 to 2019 and tested on 2020 to 2024. From each observed January, we predict the next one.

Over all five steps, constant migration looks worse than no migration: 301 thousand against 280 thousand. But look at the red band. In that step the census removed about 1.4 million people, in the same year that 1.52 million migrants arrived. The two effects cancel, so the model without migration is right by accident.

Without that step, migration clearly helps: 252 thousand against 329. With the actual migration of each year, the error falls to 127 thousand. So the structure works. The hard part is forecasting migration.

### Slide 18. Structural properties

Now the structure of the system. First, positivity. A, C and D are nonnegative, but one entry of B is negative, for men over 65. So strictly the system is not positive, although in practice the state stays positive.

Reachability and observability: in exact arithmetic both matrices have rank ten. On the computer they have rank eight, because the smallest singular values are below machine precision, as the plot shows. Controllability is the same as reachability, because A is invertible. And the system is not positively reachable: with nonnegative migration only, many age structures can never be reached.

In words: one migration input with a fixed profile cannot steer ten classes, and total energy cannot reveal the age structure.

### Slide 19. Transfer function

The transfer function links migration to energy, from a zero initial state. Imagine one more migrant every year, forever. In the long run, energy rises by G of one: 0.552 kilotonnes a year, the energy of about 262 people, because migrants stay and have children. G of one exists because A is stable, but the right plot shows it takes centuries to get there.

### Slide 20. The four scenarios

Now the energy in the four scenarios. Blue lines keep the use per person constant, green lines cut it by 2% a year. Solid lines have migration, dashed lines do not.

In 2036, scenario 0, with no migration and constant use, reaches 168.7 Mtoe. Scenario 2 adds migration and reaches 186.1. The efficiency policy brings these down to 135.1 in scenario 1 and 149.0 in scenario 3. Over the ten years the policy saves 223 Mtoe with migration and 208 without, about 12% in both cases. Both efficiency scenarios end below both constant-use ones.

### Slide 21. Is 2% a year realistic?

From 2018 to 2025, Germany cut energy per person by 1.96% a year, close to 2%. But from 2010 to 2025 the pace was only 1.31%, and part of the recent fall came from the energy crisis and weak industry, not from policy. So 2% is possible, but ambitious: it needs the recent pace for eleven more years.

### Slide 22. Sensitivity

How much do our assumptions matter? Each cell is the energy in 2036 for one level of migration and one yearly cut, and the four boxes are our four scenarios. Going from no migration to one and a half times the mean changes the result by 26 Mtoe. Going from no cut to 3% changes it by 53. So efficiency matters more than migration. Energy is linear in migration, while the cut compounds over eleven years.

### Slide 23. Sustainability

What does this mean for sustainability? Migration adds 17 Mtoe in 2036: scenario 2 against scenario 0. The policy removes 37: scenario 3 against scenario 2, about twice as much. So energy can fall while the population grows: that is absolute decoupling. A cut of only 0.47% a year would be enough to keep scenario 2 at the 2025 level.

Three caveats. Less energy is not automatically less CO2: that depends on the fuel mix. Cheaper energy services can bring back part of the use: the rebound effect. And industry and transport make up most of the average per person.

### Slide 24. Conclusions

To conclude, three points. First, the natural system is stable in all four scenarios: without migration, Germany shrinks to 80.25 million by 2036. Second, migration adds 7.86 million people and 17 Mtoe by 2036, but it is the most uncertain input. Third, a 2% yearly cut saves 223 Mtoe with migration and 208 without, and makes the energy modes faster.

The model has limits: fixed rates, the same energy for every age, and constant migration. The next steps are to split energy by sector and add the fuel mix to estimate CO2. This is a comparison of scenarios, not a prediction.

### Slide 25. Thank you

Thank you. We are happy to take your questions.

---

## Questions: who answers first

The person who presented the slide answers first. The other one adds if needed.

| Topic | First answer |
|---|---|
| Data, census break, choice of years, rates, exp(-m) | Khalil |
| Matrix A, one column, ageing with 1/w, conservation | Afomia |
| Migration input, B, the negative entry, the 2022 spike | Afomia |
| Output equation, C and D, what e0 contains | Afomia |
| Stability steps: matrices, p_A(z), roots, poles, classification, equilibrium | Khalil |
| Validation and the census step | Afomia |
| Positivity, reachability, observability, transfer function | Afomia |
| Four scenarios (energy), 2% assumption, sensitivity, sustainability | Afomia |
