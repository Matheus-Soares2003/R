
# Criacao de Vetores ------------------------------------------------------

vetor_num <- c(1, 2, 3, 4, 5) # Vetores só podem ser do mesmo tipo
seq_1 <- 1:100 # Isso cria uma sequencia numerica
seq_2 <- seq(0, 100, by = 10) # Isso também cria uma sequencia, mas tem mais parametros

vetor_char <- c("a", "b", "c", "d")

# Nomear Vetores ----------------------------------------------------------

vendas_joao <- c(15, 12, 25, 32, 60)
vendas_maria <- c(16, 18, 25, 22, 72)

names(vendas_joao) <- c("Seg", "Ter", "Qua", "Qui", "Sex")
names(vendas_maria) <- c("Seg", "Ter", "Qua", "Qui", "Sex")# Isso nomeia os elementos do vetor

# Operações com Vetores ---------------------------------------------------

vendas_diarias <- vendas_joao + vendas_maria
total_joao <- sum(vendas_joao)
total_maria <- sum(vendas_maria)

media_joao <- mean(vendas_joao)
media_maria <- mean(vendas_maria)

# Resumo estatístico
summary(vendas_joao)
summary(vendas_maria)

# Comparar vetores
vendas_joao > vendas_maria # Mostra em quais valores o joao vendeu mais

# Acessando elementos de um vetor -----------------------------------------

vendas_joao[1] # A primeira posição não é o 0
vendas_maria["Qui"] # Se tiver nomeado, pode acessar pelo nome

# Manipulacao de Vetores --------------------------------------------------

vendas_joao["Qua"] <- 35
vendas_joao["Sab"] <- 75 # Adiciona mais um elemento ao vetor

# Desafio -----------------------------------------------------------------

# Você trabalha em uma loja de eletronicos e precisa analisar o estoque de cinco
# produtos. Cada produto tem quantidade disponivel, e seu gerente pediu um relatório
# simples para avaliar quais produtos precisam de uma reposição de estoque. O minimo
# é de 15 unidades por produto

estoque <- c(12, 16, 28, 8, 18)
produtos <- c("Notebook", "Smartphone", "Tablet", "Fone de Ouvido", "Carregador")
names(estoque) <- produtos

limite_minimo <- 15

qtd_total <- sum(estoque)

produtos_reposicao <- estoque < limite_minimo
produtos_reposicao <- names(estoque[produtos_reposicao]) # Acessa as chaves que tem TRUE, retornando apenas os nomes dos produtos que precisam de reposição

cat("Os produtos que precisam de reposição são: ", paste(produtos_reposicao, collapse = ", "))
