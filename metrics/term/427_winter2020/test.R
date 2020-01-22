library(tidyverse)
library(ggthemes)
library(schrute)
library(circlize)
library(RColorBrewer)

data(theoffice)

df <- theoffice %>%
    group_by(character, season) %>%
    summarize(mcount = sum(str_count(text, "Michael"))) %>%
    arrange(-mcount) %>%
    ungroup() %>%
    group_by(character) %>%
    mutate(totm = sum(mcount)) %>%
    ungroup() %>%
    filter(totm > 8)
    

ggplot(df) +
    geom_bar(aes(x=reorder(character, totm), y=mcount, fill=season),
             stat="identity") +
    coord_flip() +
    theme_few()


## Circle chart
n <- 12
main_chars <- theoffice %>%
    group_by(character) %>%
    summarize(word_count = sum(sapply(strsplit(text, " "), length))) %>%
    arrange(-word_count) %>%
    filter(word_count >= word_count[n]) %>%
    pull(character) 
main_chars <- sample(main_chars, n)

mat <- matrix(rep(0, n*n), nrow=n)
rownames(mat) <- main_chars
colnames(mat) <- main_chars

mentions <- function(speaker, reference){
    a <- theoffice %>%
        filter(character==speaker) %>%
        summarize(count = sum(str_count(text, reference))) %>%
        pull(count)
    return(a)
}
    
for (i in 1:n){
    for (j in 1:n){
        speaker <- main_chars[i]
        reference <- main_chars[j]
        mat[i,j] <- mentions(speaker, reference)
    }
}

pal <- brewer.pal(n, "Paired")

chordDiagram(mat, transparency=.3, grid.col = pal)
title("Number of Times Office Characters Refer to Other Characters")
circos.clear()

png("~/Documents/office.png", width=800, height=800)
chordDiagram(mat, transparency=.3, grid.col = pal)
title("Number of Times Office Characters Refer to Other Characters")
circos.clear()
dev.off()

