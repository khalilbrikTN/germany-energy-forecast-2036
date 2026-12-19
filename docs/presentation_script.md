# Presentation script

Germany's energy consumption, 2027 to 2036. Sustainable Systems Modelling, oral on 23 December 2026.

Speakers: Mohamed Khalil Brik (Khalil) and Afomia Mulugeta (Afomia). Slide numbers follow `slides/main.pdf`.

Use this to rehearse. Say it in your own words on the day, and make sure each of you can explain every slide, not only your own.

## Who presents what

| Part | Speaker | Slides | Content | Words | Time |
|---|---|---|---|---|---|
| 1 | Khalil | 1 to 7 | Title, question, brief, data, starting point, model overview, rates | 588 | 4:31 |
| 2 | Afomia | 8 to 13 | Matrix A, one column, conservation, migration, output equation, responses | 501 | 3:51 |
| 3 | Khalil | 14 to 17 | Characteristic polynomial, stability, equilibrium, validation | 446 | 3:26 |
| 4 | Afomia | 18 to 25 | Structural properties, transfer function, scenarios, sustainability, conclusions | 576 | 4:26 |
| | | | **Khalil total / Afomia total** | | **7:57 / 8:17** |

Times assume a calm 130 words a minute. Three handovers, each with one sentence that names the next speaker.

---

## Part 1. Khalil, slides 1 to 7

### Slide 1. Title

Good afternoon. I am Mohamed Khalil Brik, and this is Afomia Mulugeta. Our project models Germany's energy consumption from 2027 to 2036. We first predict the population with an age-class model, and then we turn people into energy.

### Slide 2. How much energy will Germany use from 2027 to 2036?

Our question is: how much final energy will Germany use each year from 2027 to 2036? We compare two scenarios. In scenario 1, each person keeps using what they used in 2025, about 2,108 kilograms of oil equivalent. In scenario 2, efficiency policies cut the use per person by 2% a year.

Energy is the number of people times the energy per person, so most of the work is predicting the people.

Here is the answer first. We start from 83.58 million people. Migration adds 7.86 million by 2036. Energy reaches 186 Mtoe with constant use, and 149 with the policy. Over ten years that saves 223 Mtoe.

We chose Germany because the data are detailed by single year of age, fertility is low, and migration changes a lot from year to year, so it is a real external input.

### Slide 3. The brief, step by step

This slide follows the brief. First the age-class model with migration as input. Then its natural and forced responses, the stability of the natural system, a check against data, and the structural properties. We finish with the two energy scenarios and what they mean for sustainability.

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

## Part 2. Afomia, slides 8 to 13

### Slide 8. The matrix A

Thank you. Here are the rates in one matrix. The top right block is zero, because in the model men do not produce births. So A is block lower triangular.

Each block T has the survivors who stay on the diagonal, d equals s times one minus one over w, and the survivors who move up just below it, g equals s over w. The blocks L and H add the newborn girls and boys in the first row.

### Slide 9. Reading one column

Let us follow one woman aged 25 to 49 for one year. She survives with probability 0.9993. The class is 25 years wide, so 24 out of 25 survivors stay: that gives 0.959. One out of 25 moves to the class 50 to 64: 0.040. She also has babies: 0.025 girls and 0.027 boys a year.

The column adds up to 1.051. That is more than one, because births add people. For women over 65 the sum is 0.958, because deaths remove people.

One assumption: moving up with one over w assumes that ages are spread evenly inside the class.

### Slide 10. Population is not conserved

So is the population conserved? On the left is a closed system: two energy stores that exchange energy with no loss. Each column sums to one, so the total stays at 100 kilowatt hours. Its eigenvalues are 1 and 0.7: stable, but not asymptotically stable.

On the right are the column sums of our A. They are not one. Births push some above one, deaths push others below. So the population changes every year, and migration changes it further.

### Slide 11. Net migration is the external input

Migration is our external input. The bars show net migration, immigration minus emigration. Our baseline is the 2020 to 2024 mean: 669 thousand people a year. This mean is high because of 2022, the war in Ukraine, with 1.52 million. Without 2022 it would be 456 thousand.

The vector B is the age and sex profile, mostly people of working age. One entry is negative: men over 65 leave on net, about 2,400 a year.

A constant u is our most uncertain assumption, so we test it later.

### Slide 12. Energy is the output

Energy is the output of the system. Yearly energy is the energy per person, e zero, times the average of two January populations. Substituting the state equation gives the matrices C and D. D is not zero, because this year's migrants are already in the next January population.

Note that e zero covers all sectors: industry, transport, households and services. And this is an output equation, not an energy balance: there is no energy stock in the model.

### Slide 13. Natural and forced responses

Here is the first result. The population is the sum of two parts: the natural response, with no migration, and the forced response, driven only by migration.

Without migration, the population falls to 80.25 million in 2036, because fertility is too low. With migration, it rises to 88.11 million. The gap is 7.86 million. That is more than eleven years of migrants, because migrants also have children here.

Khalil will now explain why the natural response falls.

---

## Part 3. Khalil, slides 14 to 17

### Slide 14. The characteristic polynomial and its roots

Thank you. For stability we switch off the input and look at A alone. Its modes are the roots of the characteristic polynomial, the determinant of lambda I minus A.

It has degree ten, but we do not solve it in one piece. Men give no births, so A is block triangular and the polynomial splits into a female part and a male part. The male block is triangular, so its roots are its diagonal entries. In the female block, women over 50 give no births, so they also give diagonal roots.

What is left is a cubic: the birth loop of women aged 0 to 49. Its roots are 0.9936 and a complex pair, 0.899 plus or minus 0.036 i.

We use the factored form on purpose. Solving the expanded degree-ten polynomial numerically gives roots that are off by up to 0.04.

### Slide 15. All roots inside the unit circle

All ten roots lie strictly inside the unit circle. In discrete time this means the natural system is asymptotically stable: every mode, lambda to the k, goes to zero.

The largest root is 0.9936, from the birth loop. The population loses 0.64% a year, with a time constant of about 155 years. The complex pair has modulus 0.9: a damped echo of large and small generations, which fades in about ten years.

The green squares are the energy modes under the policy: each root multiplied by 0.98. The people do not change, only their energy use.

### Slide 16. Stable, yet the population grows

So the system is stable, and yet with migration the population grows. There is no contradiction. Stability describes the free response. A constant input moves the equilibrium from zero to x star, I minus A inverse times B u: about 175 million people.

We start far below it, so the population rises. But it takes centuries to get there, so it is a mathematical value, not a forecast. Here, stable simply means: without migration, the population slowly goes to zero.

### Slide 17. Validation

Does the model work on real data? We fitted the rates on 2015 to 2019 and tested on 2020 to 2024. From each observed January, we predict the next one.

Over all five steps, constant migration looks worse than no migration: 301 thousand against 280 thousand. But look at the red band. In that step the census removed about 1.4 million people, in the same year that 1.52 million migrants arrived. The two effects cancel, so the model without migration is right by accident.

Without that step, migration clearly helps: 252 thousand against 329. With the actual migration of each year, the error falls to 127 thousand. So the structure works. The hard part is forecasting migration.

Afomia will now look at the structure of the system.

---

## Part 4. Afomia, slides 18 to 25

### Slide 18. Structural properties

Thank you. First, positivity. A, C and D are nonnegative, but one entry of B is negative, for men over 65. So strictly the system is not positive, although in practice the state stays positive.

Reachability and observability: in exact arithmetic both matrices have rank ten. On the computer they have rank eight, because the smallest singular values are below machine precision, as the plot shows. Controllability is the same as reachability, because A is invertible. And the system is not positively reachable: with nonnegative migration only, many age structures can never be reached.

In words: one migration input with a fixed profile cannot steer ten classes, and total energy cannot reveal the age structure.

### Slide 19. Transfer function

The transfer function links migration to energy, from a zero initial state. Imagine one more migrant every year, forever. In the long run, energy rises by G of one: 0.552 kilotonnes a year, the energy of about 262 people, because migrants stay and have children. G of one exists because A is stable, but the right plot shows it takes centuries to get there.

### Slide 20. Efficiency outweighs demography

Now the two energy scenarios. Both use the same population path. With constant use per person, energy rises from 178.5 Mtoe in 2027 to 186.1 in 2036. This growth comes only from the population. With a 2% cut per person per year, energy falls to 149.0.

Over the ten years we save 223 Mtoe, or 12.2%. The dotted line is constant use without migration, for comparison.

### Slide 21. Is 2% a year realistic?

From 2018 to 2025, Germany cut energy per person by 1.96% a year, close to 2%. But from 2010 to 2025 the pace was only 1.31%, and part of the recent fall came from the energy crisis and weak industry, not from policy. So 2% is possible, but ambitious.

In state-space terms, the policy multiplies every energy mode by 0.98. That is the green shift on the stability slide.

### Slide 22. Sensitivity

How much do our assumptions matter? Each cell is the energy in 2036 for one level of migration and one yearly cut. Going from no migration to one and a half times the baseline changes the result by 26 Mtoe. Going from no cut to 3% changes it by 53. So efficiency matters more than migration. Energy is linear in migration, while the cut compounds over eleven years.

### Slide 23. Sustainability

What does this mean for sustainability? Population growth alone adds 9.5 Mtoe by 2036. The policy removes 37, almost four times more. So energy can fall while the population grows: that is absolute decoupling. A cut of only 0.47% a year would be enough to keep energy at the 2025 level.

Three caveats. Less energy is not automatically less CO2: that depends on the fuel mix. Cheaper energy services can bring back part of the use: the rebound effect. And industry and transport make up most of the average per person.

### Slide 24. Conclusions

To conclude, three points. First, the natural system is stable: without migration, Germany shrinks to 80.25 million by 2036. Second, migration more than compensates, with a forced response of 7.86 million, but it is the most uncertain input. Third, a 2% yearly cut saves 223 Mtoe and turns rising energy into falling energy.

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
| Characteristic polynomial, eigenvalues, stability, equilibrium | Khalil |
| Validation and the census step | Khalil |
| Positivity, reachability, observability, transfer function | Afomia |
| Scenarios, 2% assumption, sensitivity, sustainability | Afomia |
