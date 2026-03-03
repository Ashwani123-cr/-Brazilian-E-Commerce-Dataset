flowchart TD

A[Raw Brazilian E-Commerce Dataset - Kaggle] --> B[SQL Data Cleaning]

B --> C[Feature Engineering & Customer-Level Aggregation]
C --> D[customer_features.csv (Cleaned Dataset)]

D --> E[RFM Segmentation Analysis]
E --> F[High-Value Customer Label Creation]

F --> G[Machine Learning Modeling in R]
G --> H[Baseline Logistic Regression]
H --> I[Improved Model (Scaling + Feature Engineering)]

I --> J[Model Evaluation<br/>AUC | Accuracy | Precision | Recall | F1]

J --> K[Prediction & Probability Export]

K --> L[Final Dataset for Visualization]

L --> M[Tableau Dashboard Development]
M --> N[KPI Section | Behavioral Scatter | Confusion Matrix | Distribution Analysis]
