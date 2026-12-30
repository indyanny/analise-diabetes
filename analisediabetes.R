
# ==============================================================================
# 1. CARREGAMENTO DE PACOTES E DADOS
# ==============================================================================
# Caso não tenha algum pacote instalado, rode a linha abaixo uma única vez:
# install.packages(c("dplyr", "caTools", "caret", "e1071", "naivebayes", "kernlab"))

library(dplyr)
library(caTools)
library(caret)
library(e1071)
library(naivebayes)
library(kernlab)

# Carregando a base de dados
diabetes <- read.csv(file = "C:/diabetes/diabetes.csv")

# Visualização inicial e verificação de valores ausentes (NA)
head(diabetes)
str(diabetes)
colSums(is.na(diabetes))


# ==============================================================================
# 2. PREPARAÇÃO DOS DADOS E TRATAMENTO DE OUTLIERS
# ==============================================================================
# Convertendo a variável alvo para fator (0 = Negativo, 1 = Positivo)
diabetes$Outcome <- as.factor(diabetes$Outcome)

# Análise da variável Insulin antes da filtragem
summary(diabetes$Insulin)

# Filtrando outliers (mantendo apenas registros com Insulin <= 250)
diabetes2 <- diabetes %>%
  filter(Insulin <= 250)

summary(diabetes2$Insulin)


# ==============================================================================
# 3. ANÁLISE EXPLORATÓRIA (GRÁFICOS)
# ==============================================================================
# Comparando os boxplots de Insulina antes e depois do filtro
par(mfrow = c(1, 2))
boxplot(diabetes$Insulin, main = "Insulina (Original)", col = "lightcoral")
boxplot(diabetes2$Insulin, main = "Insulina (Filtrada <= 250)", col = "lightblue")

# Histogramas das principais variáveis na base tratada
par(mfrow = c(1, 3))
hist(diabetes2$Pregnancies, main = "Gestações", xlab = "Quantidade", col = "steelblue")
hist(diabetes2$Age, main = "Idade", xlab = "Anos", col = "steelblue")
hist(diabetes2$BMI, main = "IMC (BMI)", xlab = "Índice", col = "steelblue")

# Restaura o layout padrão de 1 gráfico por tela
par(mfrow = c(1, 1))


# ==============================================================================
# 4. DIVISÃO DOS DADOS (TREINO E TESTE)
# ==============================================================================
set.seed(123)
# Divisão estratificada (70% treino, 30% teste) baseada na variável alvo Outcome
index <- sample.split(diabetes2$Outcome, SplitRatio = 0.70)

train <- subset(diabetes2, index == TRUE)
test  <- subset(diabetes2, index == FALSE)

dim(train)
dim(test)


# ==============================================================================
# 5. TREINAMENTO DOS MODELOS DE MACHINE LEARNING
# ==============================================================================

# --- Modelo 1: KNN (testando k de 1 a 20 com padronização) ---
modelo_knn <- train(
  Outcome ~ ., 
  data = train, 
  method = "knn",
  preProcess = c("center", "scale"),
  tuneGrid = expand.grid(k = c(1:20))
)
modelo_knn$bestTune
plot(modelo_knn, main = "Acurácia por número de vizinhos (KNN)")

# --- Modelo 2: Naive Bayes ---
modelo_nb <- train(
  Outcome ~ ., 
  data = train, 
  method = "naive_bayes"
)
modelo_nb$results

# --- Modelo 3: SVM Radial ---
set.seed(100)
modelo_svm <- train(
  Outcome ~ ., 
  data = train, 
  method = "svmRadialSigma",
  preProcess = c("center", "scale")
)
modelo_svm$bestTune


# ==============================================================================
# 6. COMPARAÇÃO E AVALIAÇÃO NO CONJUNTO DE TESTE
# ==============================================================================
# Tabela comparativa de acurácia no treino
comparacao <- data.frame(
  Modelo = c("KNN", "Naive Bayes", "SVM Radial"),
  Acuracia_Treino = c(
    max(modelo_knn$results$Accuracy),
    max(modelo_nb$results$Accuracy),
    max(modelo_svm$results$Accuracy)
  )
)
print(comparacao)

# Aplicando o modelo SVM nos dados inéditos de teste
predicoes <- predict(modelo_svm, test)

# Matriz de confusão e métricas detalhadas
confusionMatrix(predicoes, test$Outcome)


# ==============================================================================
# 7. PREDIÇÃO PARA UM NOVO PACIENTE E EXPORTAÇÃO
# ==============================================================================
novos.dados <- data.frame(
  Pregnancies = 3,
  Glucose = 111.50,
  BloodPressure = 70,
  SkinThickness = 20,
  Insulin = 47.49,
  BMI = 30.80,
  DiabetesPedigreeFunction = 0.34,
  Age = 28
)

previsao <- predict(modelo_svm, novos.dados)
resultado <- ifelse(previsao == 1, "Positivo", "Negativo")

print(paste("Resultado da predição:", resultado))

# Salvando as predições do conjunto de teste em CSV
write.csv(predicoes, "resultado.csv", row.names = FALSE)


