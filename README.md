# 🩺 Análise Preditiva de Diabetes com Machine Learning em R

Este projeto apresenta uma análise exploratória de dados (EDA) e o desenvolvimento de modelos de classificação supervisonada em **R** para prever a ocorrência de diabetes com base em indicadores clínicos e demográficos.

## 🎯 Objetivo
Construir e comparar diferentes algoritmos de *Machine Learning* capazes de identificar padrões clínicos associados ao diagnóstico positivo de diabetes, culminando na geração de um relatório técnico automatizado em PDF via **R Markdown**.

## 📊 Metodologia e Etapas do Projeto
1. **Tratamento e Limpeza de Dados:**
   - Conversão da variável alvo (`Outcome`) para fator binário (`0` = Negativo, `1` = Positivo).
   - Identificação e filtragem de *outliers* na variável `Insulin` (mantendo registros `<= 250`).
   - Padronização de escala (`center` e `scale`) para otimizar algoritmos baseados em distância.
2. **Análise Exploratória (EDA):**
   - Visualização da distribuição das variáveis clínicas (`Pregnancies`, `Age`, `BMI` e `Insulin`) por meio de histogramas e boxplots comparativos.
3. **Modelagem e Avaliação:**
   - Divisão estratificada dos dados em **70% para treino** e **30% para teste**.
   - Treinamento e ajuste de hiperparâmetros de três algoritmos utilizando o pacote `caret`:
     - **KNN (*K-Nearest Neighbors*)**
     - **Naive Bayes**
     - **SVM (*Support Vector Machine* com kernel Radial)**
   - Avaliação no conjunto de teste via Matriz de Confusão e simulação de predição em novos registros.

## 🛠️ Tecnologias e Pacotes Utilizados
- **Linguagem:** R
- **Relatórios:** R Markdown (`knitr` / LaTeX)
- **Manipulação e Visualização:** `dplyr`, `graphics`
- **Machine Learning:** `caret`, `caTools`, `e1071`, `naivebayes`, `kernlab`

## 🚀 Como Executar o Projeto
1. Clone este repositório ou baixe os arquivos para sua máquina local.
2. Certifique-se de que o arquivo de dados `diabetes.csv` esteja no diretório configurado no script.
3. Instale as dependências no console do R:
   ```r
   install.packages(c("dplyr", "caTools", "caret", "e1071", "naivebayes", "kernlab", "rmarkdown"))
   ```
4. Abra o arquivo `.Rmd` no RStudio e clique em **Knit** para gerar o relatório final em PDF.
