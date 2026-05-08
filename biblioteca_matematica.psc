Algoritmo biblioteca_matematica
	Escribir "ingrese un numero"
	Leer r	
	Escribir "el valor es: " EsPar(r)," y " Factorial(r)
FinAlgoritmo
	Funcion r <- EsPar(n)
		Si n MOD 2 = 0 Entonces
			r <- Verdadero
		Sino
			r <- Falso
		FinSi
	FinFuncion
	Funcion r <- Factorial(n)
		r <- 1
		Para i <- 1 Hasta n Hacer
			r <- r * i
		FinPara
	FinFuncion

