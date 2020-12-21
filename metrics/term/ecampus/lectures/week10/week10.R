library(wooldridge)
library(stargazer)

data(rdchem)

rdchem_2 <- rdchem[rdchem$sales < 30000, ]

ggplot() +
    geom_point(data=rdchem, aes(x=sales, y=rdintens), color="red") +
    geom_point(data=rdchem_2, aes(x=sales, y=rdintens), color="blue")

model1 <- lm(rdintens ~ sales + profmarg, data=rdchem)

model2 <- lm(rdintens ~ sales + profmarg, data=rdchem_2)

stargazer(model1, model2, type="text")
