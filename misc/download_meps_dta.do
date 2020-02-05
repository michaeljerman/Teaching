clear

copy "https://www.meps.ahrq.gov/mepsweb/data_files/pufs/h105ssp.zip" "h105ssp.zip"
unzipfile "h105ssp.zip"
import sasxport5 "h105.ssp", clear
gen year = 2006
save meps2006

copy "https://www.meps.ahrq.gov/mepsweb/data_files/pufs/h113ssp.zip" "h113ssp.zip"
unzipfile "h113ssp.zip"
import sasxport5 "h113.ssp", clear
gen year = 2007
save meps2007

copy "https://www.meps.ahrq.gov/mepsweb/data_files/pufs/h121ssp.zip" "h121ssp.zip"
unzipfile "h121ssp.zip"
import sasxport5 "h121.ssp", clear
gen year = 2008
save meps2008







