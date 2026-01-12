
# Funcoes Personalizadas --------------------------------------------------

dado <- 1:6 # Cria um array de 1 até 6
dados <- sample(dado, size = 2, replace = TRUE) # Usar ?sample para ver oq ela faz

jogar_dados <- function(dado = 1:6) {
  dados <- sample(dado, size = 2, replace = TRUE)
  print(dados)
}

jogar_dados()
jogar_dados(1:20) #Jogar 1 d20


# Desafio -----------------------------------------------------------------

# Você e seus amigos decidiram fazer um sorteio para ver quem vai pagar o almoço
# hoje! Cada um pegou um papel de 1 a 5. O seu número foi o 3. Faça o sorteio de
# uma forma que aumente sua chance de escapar

numeros <- 1:5

sorteia_numero <- function(nums){
  sorteio <- sample(numeros, 1, prob = c(5, 5, 1, 5, 5))
  print(sorteio)  
}

sorteia_numero(numeros)
