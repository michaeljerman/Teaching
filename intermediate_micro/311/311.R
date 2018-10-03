library(ggplot2)

df <- data.frame(x = seq(.1,10,.1))
df$atc  <- df$x + 2 + 9/df$x
df$mc  <- 2*df$x + 2
df$supplyx <- ifelse(df$mc < df$atc, NA, df$x)
df$supply <- 2*df$supplyx + 2

p <- ggplot(df) + geom_line(aes(x = x, y=atc)) +
    geom_line(aes(x = x, y=mc)) +
    geom_line(aes(x=supplyx, y=supply),
              color="blue", alpha=.5, lwd=3) +
    geom_line(data=data.frame(x=c(0,0), y=c(0, 8)),
              aes(x=x, y=y), alpha=.5, lwd=4, color="blue") +
    geom_line(data=data.frame(x=c(0, 3), y=c(8,8)),
               aes(x=x, y=y), color="blue", linetype="dashed") +
    ylim(0,15) +
    geom_vline(xintercept=0, lwd=2) +
    geom_hline(yintercept=0, lwd=2) +
    ylab("cost, price") + xlab("y") +
    geom_text(x=6.5, y=14, label="MC") +
    geom_text(x=7.5, y=10, label="ATC") +
    geom_text(x=5, y=3, label="Supply") +
    geom_segment(aes(x=4.5, xend=0.2, y=3, yend=4), 
                 arrow = arrow(length = unit(0.3, "cm"))) +
    geom_segment(aes(x=5, xend=4.2, y=3.5, yend=10), 
                 arrow = arrow(length = unit(0.3, "cm")))

ggsave("Homework/hw4_2.png", p, width=4, height=4)

dflr <- data.frame(x=seq(0, 100), plr = 8)
p2 <- ggplot(dflr) + geom_line(aes(x=x, y=plr)) +
    geom_vline(xintercept=0, lwd=2) +
    geom_hline(yintercept=0, lwd=2) +    
    geom_segment(aes(x=10, xend=70, y=12, yend=4),
                 color="blue") +
    geom_segment(aes(x=10, xend=70, y=4, yend=12),
                 color="red") +
    geom_segment(aes(x=30, xend=90, y=12, yend=4),
                 color="blue", linetype="dashed") +
    geom_segment(aes(x=30, xend=90, y=4, yend=12),
                 color="red", linetype="dashed") +
    geom_point(data=data.frame(x=c(40, 50, 60), y=c(8, 9.35, 8)),
               aes(x=x, y=y), lwd=4) +
    geom_text(data=data.frame(x=c(40, 50, 60),
                              y=c(8+.5, 9.35+.5, 8+.5)),
              aes(x=x, y=y), label=c("A", "B", "C")) +
    geom_text(data=data.frame(x=c(12, 12, 30, 30),
                              y=c(3.5, 11, 3.5, 11)),
              aes(x=x, y=y),
              label=c("SRS", "D", "SRS1", "D1")) +
        ylab("cost, price") + xlab("y") 
p2
                               
ggsave("Homework/hw4_2iii.png", p2, width=4, height=4)
