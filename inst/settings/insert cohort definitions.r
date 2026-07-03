library(ROhdsiWebApi)

baseUrl <-"https://atlas.odysseusinc.com/WebAPI"

token <- 'Bearer eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJheW1hbl9oaWphenlAZXBhbS5jb20iLCJTZXNzaW9uLUlEIjoiMzAzNWRjN2QtNmZjYy00MjgzLTllNGEtYzIxYjZjZjY0MDRjIiwiZXhwIjoxNzkyMDgyNDQzfQ.U5Nukp0YEzXqs6vAD5LhN4vRndVHhod_z0dpu6j2BTVryIiAKFkYRCNgrkRN-hZxSp85zCHg7k__D36ODbbqgQ'
setAuthHeader(baseUrl = baseUrl, token)

# after inserting the cohorts
 
# Insert cohort definitions from ATLAS into package -----------------------
ROhdsiWebApi::insertCohortDefinitionSetInPackage(fileName = "inst/settings/CohortsToCreate.csv",
baseUrl = baseUrl ,
insertTableSql = TRUE,
insertCohortCreationR = TRUE,
generateStats = FALSE,
packageName = "ENLTNdiagnostics")