# Spatial Analysis of Flood Vulnerability in the Texas Coastal Plains

## Project Description

This project examines flood vulnerability across the Texas Coastal
Plains and explores its relationship with impervious surfaces and urban
development. A Flood Vulnerability Index (FVI) was developed by
combining flood susceptibility, soil characteristics, and population
exposure. Flood susceptibility was represented using Height Above
Nearest Drainage (HAND), soil characteristics included surface clay
content and saturated hydraulic conductivity, and population exposure
was estimated using 2020 U.S. Census block population counts.

Fractional imperviousness data were used to assess patterns of urban
development and compare impervious surface coverage with the calculated
FVI. The analysis produced maps of flood vulnerability and
imperviousness, as well as a scatter plot examining the relationship
between the two variables. 

## Required Packages

The project uses both Python and R packages. 

### Python

The following Python packages are used for geospatial processing, raster
analysis, numerical operations, data handling, and plotting:

-   `geopandas`
-   `matplotlib`
-   `numpy`
-   `pandas`
-   `rasterio`

The Python standard-library module `gc` is also imported to help manage
memory. 

### R

The following R packages are used for accessing and processing soil and
spatial data:

-   `soilDB` -- access to soil data from federal soil databases
-   `terra`  -- raster data processing
-   `dplyr`  -- data manipulation
-   `sf`     -- handling vector spatial data

