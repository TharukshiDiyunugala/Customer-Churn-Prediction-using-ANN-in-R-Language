churn = read.csv(file = E:/customer churn prediction/customer churn prediction/Churn_Modelling.csv,header = TRUE)
churn = read.csv(file = "E:/customer churn prediction/customer churn prediction/Churn_Modelling.csv",header = TRUE)
churn
churn = churn[4:14]
churn
churn$Geography = as.numeric(factor(churn$Geography, levels = c('France','Spain','Germany'),labels = c(1,2,3)))
churn$Gender = as.numeric(factor(churn$Gender, levels = c('Female','Male'),labels = c(1,2)))
churn
library(caTools)
library(caTools)
install.packages("caTools")
library(caTools)
set.seed(123)
split = sample.split(churn$Exited, SplitRatio = 0.8)
training_set = subset(churn,split == TRUE)
testing_set = subset(churn,split == FALSE)
testing_set
training_set
training_set[-11] = scale(training_set[-11])
testing_set[-11] = scale(testing_set[-11])
library(h2o)
install.packages("h2o", repos = "https://h2o-release.s3.amazonaws.com/h2o/latest_stable_R")
library(h2o)
library(h2o)
install.packages("h2o", repos = "https://h2o-release.s3.amazonaws.com/h2o/latest_stable_R")
pkgbuild::find_rtools()
install.packages(c("RCurl", "jsonlite"))
install.packages("h2o", repos = "https://h2o-release.s3.amazonaws.com/h2o/latest_stable_R")
options(timeout = 600)
install.packages("h2o", repos = "https://h2o-release.s3.amazonaws.com/h2o/latest_stable_R")
library(h2o)
churn = churn[4:14]
churn = churn[4:13]
churn
h2o.init(nthreads = -1)
model = h20.deeplearning(y = 'Exited',training_frame = as.h2o(training_set), activation = 'Rectifier',hidden = c(6,6), epochs = 100, train_samples_per_iteration = -2)
model = h2o.deeplearning(y = 'Exited',training_frame = as.h2o(training_set), activation = 'Rectifier',hidden = c(6,6), epochs = 100, train_samples_per_iteration = -2)
testprediction = h2o.predict(model,newdata =  as.h2o(testing_set[-11]))
testprediction = (testprediction>0.5)
testprediction = as.vector(testprediction)
testprediction
testing_set
confusionmatrix = table(testing_set[,11],testprediction)
confusionmatrix
h2o.shutdown()
