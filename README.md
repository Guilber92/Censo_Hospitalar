# 🏥 Análise de Censo Hospitalar (BI na Saúde)

## 📌 Sobre o Projeto
Projeto prático de Business Intelligence com foco em eficiência operacional na área da saúde. O objetivo principal foi analisar o Tempo Médio de Permanência (TMP) de pacientes por setor e sexo, identificando gargalos na liberação de direitos e potenciais reduções de custo.

## 🛠️ Ferramentas e Técnicas Utilizadas
* **Modelagem:** Estruturação em One Big Table (OBT) via DBeaver (SQLite) para otimização de consultas analíticas.
* **Engenharia de Dados (SQL):** Extração, JOINs, funções de agregação e tratamento de dados (utilizando a função `JULIANDAY`).
* **Visualização:** Python (Bibliotecas Pandas e Matplotlib).

## 📊 Principais Insights de Negócio
Após o cruzeiro e limpeza dos dados, a análise revelou que:
* Pacientes do sexo masculino apresentam um tempo de permanência **41% maior** na UTI Adulto em comparação às mulheres (8,5 dias contra 6,0 dias).
* **Ação Proposta:** Esses dados permitem que uma direção médica realize uma auditoria focada nos protocolos de alta da UTI masculina, venda liberar os direitos com mais rapidez sem comprometer a segurança clínica, reduzindo custos de diários extras.

## 📂 Estrutura dos Arquivos
* `analise_censo.sql`: Script de criação da base de dados e consultas analíticas.
* `visualizacao_censo.py`: Código Python para geração dos gráficos gerais.
* `dados_censo.csv`: Base de dados exportada para a construção do painel.
