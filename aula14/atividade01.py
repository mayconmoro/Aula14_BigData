# Importação de bibliotecas

# Operating System
import os 
os.system('cls')

# Pandas
import pandas as pd 

# Numpy
import numpy as np 

# Atividade 01
# O gerente da empresa Móveis Show solicitou um levantamento para compreender melhor o comportamento dos valores obtidos com a venda dos produtos, 
# considerando o total arrecadado das vendas de cada item.
# •	Faixa dos menores valores de venda;
# •	Qual valor representa o padrão central das vendas;
# •	A partir de que faixa estão os produtos com maior representatividade financeira.
# Essas informações auxiliam na comparação do desempenho financeiro dos produtos e apoiam decisões relacionadas ao planejamento comercial.

# Criação e visualização do dataframe
df_moveis = pd.read_csv('planilha_moveis.csv')

# Criação da coluna Faturamento Total
df_moveis ['Faturamento Total'] = (
    df_moveis['Vendidos']
    * df_moveis['Preco']
).round(2)

# Visualização com a nova coluna
#print(df_moveis.head(10))

# Seleção da coluna Faturamento Total
array_faturamento = np.array(df_moveis['Faturamento Total'])

# Calculando as medidas de posição do Faturamento Total
quartil_fat1 = np.quantile(array_faturamento, 0.25).round(2)
quartil_fat2 = np.quantile(array_faturamento, 0.50).round(2)
quartil_fat3 = np.quantile(array_faturamento, 0.75).round(2)

# Informações solicitadas com base no Faturamento
print('\nFaixa dos menores valores de venda:')
print(f'As vendas com os menores valores faturados são inferiores a R$ {quartil_fat1:.2f} e representam os 25% menores.')
print(75*'-')

print('\nValor que representa o padrão central das vendas:')
print(f'O faturamento total do período tem um padrão central de R$ {quartil_fat2:.2f}.')
print(75*'-')

print('\nProdutos com maior representatividade financeira da empresa:')
print(f'Os produtos com maior representatividade financeira estão com faturamento acima de R$ {quartil_fat3:.2f}.')
print(75*'-')
