
# O que são fatores? ------------------------------------------------------

# São estruturas de dados usadas para representar variáveis categóricas (Enums).

# Criação de fatores nominais ---------------------------------------------

generos <- c("masculino", "feminino", "feminino", "masculino", "feminino")
summary(generos)

generos_fator <- factor(generos)
summary(generos_fator)

# Criação de fatores ordinais ---------------------------------------------

avaliacao <- c("bom", "ruim", "medio", "medio", "bom")
summary(avaliacao)

avaliacao_fat <- factor(avaliacao, ordered = TRUE, levels = c("ruim", "medio", "bom"))
summary(avaliacao_fat)

# Desafio -----------------------------------------------------------------

# A equipe de atendimento ao cliente de uma empresa coletou 100 avaliações de clientes
# sobre a experiência com os serviços oferecidos. As respostas possíveis eram:
# Péssimo, Ruim, Regular, Bom, Excelente

set.seed(42)

niveis <- c("péssimo", "ruim", "regular", "bom", "excelente")

avaliacoes_clientes <- sample(
  niveis,
  size = 100,
  replace = TRUE
)

avaliacoes_clientes_fat <- factor(
  avaliacoes_clientes,
  ordered = TRUE,
  levels = niveis
)

summary(avaliacoes_clientes_fat)
texto <- "O nível de satisfação mais comum foi"

satisfacao_mais_comum <- names(which.max(summary(avaliacoes_clientes_fat)))

cat(texto, satisfacao_mais_comum)
