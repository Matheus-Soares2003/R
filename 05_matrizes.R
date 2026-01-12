
# Criação de Matrizes -----------------------------------------------------

matriz <- matrix(1:9, nrow = 3, byrow = TRUE)

# Como nomear matrizes ----------------------------------------------------

vendas_joao <- c(15, 12, 25, 32, 60)
vendas_maria <- c(16, 18, 25, 22, 72)
vendas_ana <- c(18, 17, 22, 35, 80)
vendas <- c(vendas_joao, vendas_maria, vendas_ana)

vendedores <- c("João", "Maria", "Ana")
dias <- c("Seg", "Ter", "Qua", "Qui", "Sex")

matriz_vendas <- matrix(vendas, nrow = 3, byrow = TRUE, dimnames = list(vendedores, dias))

# Acessando elementos de uma matriz ---------------------------------------

matriz_vendas["João", "Sex"]
matriz_vendas[3, 1]

#Acessar recortes de uma matriz
matriz_vendas[1:3, 1:2] #Linhas 1 ate 3 e colunas de 1 até 2

# Manipulação de matrizes -------------------------------------------------

# Adicionar linhas
vendas_henrique <- c(14, 12, 24, 17, 68)
matriz_vendas <- rbind(matriz_vendas, "Henrique" = vendas_henrique)

# Adicionar Colunas
total_vendas <- rowSums(matriz_vendas)
media_vendas <- rowMeans(matriz_vendas)

matriz_vendas <- cbind(matriz_vendas, "Total" = total_vendas, "Média" = media_vendas)

# Resumo estatísitico
summary(matriz_vendas)

# Desafio -----------------------------------------------------------------

# Os quatro grandes times do RJ disputaram 11 rodadas na fase de liga do Campeonato
# Carioca 2025. Durante essa fase cada time marcou uma quantidade específica de gols.
# Seu desafio é: Criar uma matriz 4x11 com os gols de cada time por rodadada e 
# nomear corretamente as linhas e as colunas
# Após criar a matriz responda qual time marcou o maior número de gols nessa faze do carioca

rodadas <-paste("Rdd", 1:11)
gols <- c(
  1, 1, 1, 5, 2, 2, 5, 0, 1, 2, 5, # Flamengo
  0, 0, 1, 3, 0, 1, 1, 2, 0, 2, 3, # Fluminense
  1, 0, 1, 2, 4, 1, 2, 1, 0, 0, 1, # Vasco
  1, 2,1, 1, 2, 2, 1, 0, 0, 1, 0 # Botafogo
)

times <- c("Flamengo", "Fluminense", "Vasco", "Botafogo")
matriz_rodadas <- matrix(gols, nrow = 4, ncol = 11, byrow = TRUE, dimnames = list(times, rodadas))
total_gols <- rowSums(matriz_rodadas)

cat("O time que fez mais gols foi o", names(which.max(total_gols)))
