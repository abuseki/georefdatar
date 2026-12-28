## code to prepare `Taylor_McLennan__1995` datasets

# Composition of continental crust: Upper/Bulk/Lower CC
#
# Taylor, Stuart Ross / McLennan, Scott M.
# The geochemical evolution of the continental crust
# 1995-05
# Reviews of geophysics , Vol. 33, No. 2
# p. 241-265
#
# p248/Tab.3
#
# In the original article some elements where given in wt%, ppm and ppb.
# Here all values are in ppm. The conversion used:
# * ppm= wt% * 10000
# * ppm= ppb / 1000
#
# The source table has Se in ppm. This is taken as a misprint for ppb: Rudnick & Gao
# quote the same estimate as 0.05 ug/g.
#

CC__Taylor_McLennan__1995 <- read.csv("data-raw/CC__Taylor_McLennan__1995.csv")

# colnames used
ucc <- "Upper.Continental.Crust"
bcc <- "Bulk.Continental.Crust"
lcc <- "Lower.Continental.Crust"

# convert %wt to ppm
rows <- grep('wt. %', CC__Taylor_McLennan__1995$Element)
CC__Taylor_McLennan__1995[rows, ucc] <- CC__Taylor_McLennan__1995[rows, ucc]*1E4
CC__Taylor_McLennan__1995[rows, bcc] <- CC__Taylor_McLennan__1995[rows, bcc]*1E4
CC__Taylor_McLennan__1995[rows, lcc] <- CC__Taylor_McLennan__1995[rows, lcc]*1E4

# convert ppb to ppm
## sequence of 1st occurance of "ppb" in Element list till nrow
rows <- grep('ppb', CC__Taylor_McLennan__1995$Element)
CC__Taylor_McLennan__1995[rows, ucc] <- CC__Taylor_McLennan__1995[rows, ucc]/1E3
CC__Taylor_McLennan__1995[rows, bcc] <- CC__Taylor_McLennan__1995[rows, bcc]/1E3
CC__Taylor_McLennan__1995[rows, lcc] <- CC__Taylor_McLennan__1995[rows, lcc]/1E3

# clean element names: Use sub and replace everything behind ',' with nothing
CC__Taylor_McLennan__1995$Element <- sub(",.*", "", CC__Taylor_McLennan__1995$Element)

# separate reservoirs, drops NAs and make them wider
CC_Upper__Taylor_McLennan__1995 <- tidyr::pivot_wider(data = tidyr::drop_na(CC__Taylor_McLennan__1995[,c('Element', ucc)]), names_from = Element, values_from = dplyr::all_of(ucc))
CC_Bulk__Taylor_McLennan__1995 <- tidyr::pivot_wider(data = tidyr::drop_na(CC__Taylor_McLennan__1995[,c('Element', bcc)]), names_from = Element, values_from = dplyr::all_of(bcc))
CC_Lower__Taylor_McLennan__1995 <- tidyr::pivot_wider(data = tidyr::drop_na(CC__Taylor_McLennan__1995[,c('Element', lcc)]), names_from = Element, values_from = dplyr::all_of(lcc))

# finally save the data
usethis::use_data(CC_Upper__Taylor_McLennan__1995, overwrite = TRUE)
usethis::use_data(CC_Bulk__Taylor_McLennan__1995, overwrite = TRUE)
usethis::use_data(CC_Lower__Taylor_McLennan__1995, overwrite = TRUE)

# # for checking values
# writexl::write_xlsx(
#   dplyr::bind_rows(
#     cbind(res= "UCC", UpperCC__Taylor_McLennan__1995),
#     cbind(res= "BCC", BulkCC__Taylor_McLennan__1995),
#     cbind(res= "LCC", LowerCC__Taylor_McLennan__1995)
#   ),
#   '~/scratch/TaylorMcLennan1995.xlsx'
# )

