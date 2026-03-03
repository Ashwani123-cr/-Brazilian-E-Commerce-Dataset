data<- read.csv("customer_feature.csv")
str(data)

# Model might treat it like regression
#Interpretation becomes messy

#R correctly understands it is classification
#simple predictive model of repeat buyer


#target in r
data$high_value_customer <- ifelse(data$value_segment == "High Value", 1, 0)
data$high_value_customer <- as.factor(data$high_value_customer)

#remove uncessary column
data <- data[, !(names(data) %in% 
                   c("customer_unique_id",
                     "first_purchase_date",
                     "last_purchase_date",
                     "value_segment"))]

#train and test
set.seed(123)

train_index <- sample(1:nrow(data), 0.8 * nrow(data))

train <- data[train_index, ]
test  <- data[-train_index, ]

#train simple logistic model 1 aic-470240
model_value <- glm(high_value_customer ~ total_orders +
                     total_spent +
                     avg_order_value +
                     tenure_days +
                     recency_days +
                     order_frequency,
                   data = train,
                   family = "binomial")

summary(model_value)
#AREA UNDER THE GRAPH

library(pROC)

prob_value <- predict(model_value, test, type="response")
roc_value  <- roc(test$high_value_customer, prob_value)
auc(roc_value)

#plot of graph

plot.roc(roc_value,
         col = "blue",
         lwd = 3,
         print.auc = TRUE,
         print.auc.cex = 1.2,
         main = "ROC Curve - High Value Customer Model")

abline(a = 0, b = 1, lty = 2, col = "red")

# getting all metrics
prob <- predict(model_value, test, type="response")

pred <- ifelse(prob > 0.5, 1, 0)
pred <- as.factor(pred)

cm <- table(Predicted = pred,
            Actual = test$high_value_customer)

cm


#multiplying by 100 to get percentage 
accuracy  <- sum(diag(cm)) / sum(cm) 
precision <- cm[2,2] / sum(cm[2,])   
recall    <- cm[2,2] / sum(cm[,2])   
f1_score  <- 2 * (precision * recall) / (precision + recall)

accuracy *100
precision *100
recall *100
f1_score



#SECOND MODEL
#scale traning data less aic more fitted-205247
num_cols <- c("total_orders",
              "total_spent",
              "avg_order_value",
              "tenure_days",
              "recency_days",
              "order_frequency")



train_scaled <- train
test_scaled  <- test

train_scaled[, num_cols] <- scale(train[, num_cols])
test_scaled[, num_cols]  <- scale(test[, num_cols])


# train the model 
model_scaled <- glm(high_value_customer ~ total_spent *
                           tenure_days +
                           recency_days +
                           avg_order_value +
                           order_frequency,
                         data = train_scaled,
                         family = "binomial")
summary(model_scaled)

#AREA UNDER THE GRAPH
prob_scaled <- predict(model_scaled, test_scaled, type="response")

library(pROC)
roc_scaled <- roc(test_scaled$high_value_customer, prob_scaled)
auc(roc_scaled)

#plot of graph
plot.roc(roc_scaled,
         col = "blue",
         lwd = 3,
         print.auc = TRUE,
         print.auc.cex = 1.2,
         main = "ROC Curve - High Value Customer Model")

abline(a = 0, b = 1, lty = 2, col = "red")




#gettig the all mertices

prob2 <- predict(model_scaled, test_scaled, type="response")

pred <- ifelse(prob2 > 0.5, 1, 0)
pred <- as.factor(pred)

cm <- table(Predicted = pred,
            Actual = test_scaled$high_value_customer)

cm


#multiplying by 100 to get percentage 
accuracy  <- sum(diag(cm)) / sum(cm) 
precision <- cm[2,2] / sum(cm[2,])   
recall    <- cm[2,2] / sum(cm[,2])   
f1_score  <- 2 * (precision * recall) / (precision + recall)

accuracy *100
precision*100
recall*100
f1_score

#export file
final_export <- test_scaled

final_export$probability <- prob2
final_export$prediction  <- ifelse(prob2 > 0.5, 1, 0)

write.csv(final_export, 
          "high_value_customer_predictions.csv", 
          row.names = FALSE)




