################################################################################
#                                                                              #
#	Lennon Lab Growth Curve Analysis Example                                     #
#   Parameter Estimate Code                                                    #
#                                                                              #
################################################################################
#                                                                              #
#	Written by: M. Muscarella                                                    #
#	  Last update: 11/24/2015 by M. Muscarella & V. Kuo                          #
#                                                                              #
################################################################################

# Setup Work Environment
rm(list=ls())
#setwd("~/Github/Growth_Curves/test")

# Load Dependencies
source("Growth_rate/bin/modified_Gomp.R")

# Examples #

# 1. Synergy = F
##  The input here should be a csv or other deliminated file or an R object
## The data must have the following format: Header followed by whole or decimal numbers 
## Time  A1  A2  A3  ...
## 30    0.2 0.1 0.4 ...
Brentgrowthcurve <- read.csv("Growth_rate/data/Growth Rate 22.csv", row.names = 1)
head(Brentgrowthcurve, header = T)
growth.modGomp(input = Brentgrowthcurve, output.name = "22_test", 
               synergy = F, temp =F, smooth = T, trim = T)



Brentgrowthcurve <- read.csv("Growth_rate/data/Growth Rate 28.csv", row.names = 1)
head(Brentgrowthcurve, header = T)
growth.modGomp(input = Brentgrowthcurve, output.name = "28_test", 
               synergy = F, temp =F, smooth = T, trim = T)


