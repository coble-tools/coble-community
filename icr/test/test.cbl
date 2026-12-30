#######################################
# COBLE:Reproducible environment, (c) ICR 2026
# coble build --recipe test.cbl --containers docker
#######################################
coble:
  - environment: test
channels:
  - bioconda
  - conda-forge

languages:
  - r-base=4.5.2
  - python=3.14

flags:
  - cran-repo: https://packagemanager.posit.co/cran/2026-04-01

conda:
  - pandas
