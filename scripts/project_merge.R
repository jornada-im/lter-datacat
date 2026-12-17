library(tidyverse)
library(EDIutils)
library(xml2)

setwd(dirname(rstudioapi::getActiveDocumentContext()$path))

query='q=scope:knb-lter-jrn&fl=packageid,title,doi&rows=400'
datasets <- search_data_packages(query)
project_grist <- 'https://api.getgrist.com/o/docs/api/docs/ckq4GBv5BoVPJoNPkKN5dv/download/csv?viewSection=23&tableId=Project&activeSortSpec=%5B%5D&filters=%5B%5D'
projects <- read_csv(project_grist)


dsid <- xml_find_all(datasets, '//packageid')
dsid <- xml_text(dsid)

df <- data.frame('package_id'=dsid)
df <- cbind(df, data.frame(str_split(dsid, '\\.', simplify=TRUE)))
colnames(df) <- c('package_id', 'scope','dataset_id','version')
df['project_id'] <- substr(df$dataset_id, 1, 6)
df['merge_id'] <- paste(df$scope, df$dataset_id, sep='.')

df2 <- merge(df, projects[,c('project_id', 'project_num','title','shortname')],
             all.x=T, by = 'project_id')

df2['search_column_1'] <- NA
library(stringr)
df2$search_column_1 <- paste('Study',
                             str_pad(as.character(df2$project_num),
                                     3, pad='0'))
shortn <- !is.na(df2$shortname)
df2$search_column_1[shortn] <- paste(df2$search_column_1[shortn],
                                       '-', df2$shortname[shortn])


write_csv(df2, '../dataset_search_columns.csv')
