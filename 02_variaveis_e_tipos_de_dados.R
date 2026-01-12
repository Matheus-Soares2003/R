
# Atribuição de Variáveis -------------------------------------------------

x = 10 # Jeito não recomendado no R
y <- 5 # Jeito recomendado
print(x)
print(y)

# Operações com variaveis -------------------------------------------------

num1 <- 18
num2 <- 22

soma <- num1 + num2
print(soma)

# Tipos de Dados ----------------------------------------------------------

# Numeric
decimal <- 2.5
inteiro <- 4
inteiro_explicito <- 4L #isso deixa claro que o tipo de dado é integer

class(decimal) # A funçao class devolve o tipo de dado da variavel (nesse caso numeric)
class(inteiro)
class(inteiro_explicito)

# Character
texto <- "Esse é meu texto"
class(texto)

# Logical (booleano)
verdadeiro <- TRUE
falso <- FALSE
class(verdadeiro)

# DESAFIO -----------------------------------------------------------------

valor_inicial <- 150
recebido <- 1000
gastos <- 200

saldo_final <- valor_inicial + recebido - gastos

print(saldo_final)



