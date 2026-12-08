# Test 1

install.packages("qrcode")   # once
library(qrcode)

url <- "https://mq-stat1170.github.io/test/test1.html"
qr  <- qr_code(url, ecl = "M")     # M = medium error correction

# PNG, good for slides and iLearn
png("qr_normal_areas.png", width = 1000, height = 1000, res = 200)
plot(qr)
dev.off()

# SVG, stays sharp at any size (better for print)
generate_svg(qr, filename = "qr_normal_areas.svg", size = 400, show = FALSE)