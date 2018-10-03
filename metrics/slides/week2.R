x <- rnorm(100)
xlim <- c(-max(abs(x)), max(abs(x)))


png("normal.png", height=400, width=600)
plotx <- seq(-4,4,length=100)
hx <- dnorm(plotx)
plot(plotx, hx, type="l", xlab="Sample mean",
     ylab="Probability")
abline(v=0, lty=2)
text(-0.15, 0.1, labels="True mean", srt=90)
dev.off()


png("samp1.png", height=400, width=600)
plotx <- seq(-4,4,length=100)
hx <- dnorm(plotx)
plot(plotx, hx, type="l", xlab="Sample mean",
     ylab="Probability")
par(new=T)
plot(x[1], 0, xlim=xlim, axes=F, ann=F, ylim=range(hx), color="blue")
abline(v=0, lty=2)
text(-0.15, 0.1, labels="True mean", srt=90)
dev.off()

png("samp1_1.png", height=400, width=600)
plotx <- seq(-4,4,length=100)
hx <- dnorm(plotx)
plot(plotx, hx, type="l", xlab="Sample mean",
     ylab="Probability")
par(new=T)
plot(x[1], 0, xlim=xlim, axes=F, ann=F, ylim=range(hx), color="blue")
abline(v=0, lty=2)
abline(v=x[1], lty=3)
abline(v=-x[1], lty=3)
text(-0.15, 0.1, labels="True mean", srt=90)
dev.off()

x2 <- rnorm(1000)
png("experiment1.png", height=400, width=600)
plot(x2, xlab="Experiment", ylab="Sample mean")
abline(h=0)
dev.off()

x3 <- x2
x3[abs(x2)<1.96] <- NA
png("experiment2.png", height=400, width=600)
plot(x2, xlab="Experiment", ylab="Sample mean")
abline(h=0)
abline(h=c(-1.96, 1.96), col="red", lty=2)
par(new=T)
plot(x3, axes=F, ann=F, col="red")
dev.off()



