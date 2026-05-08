Algoritmo MaxDe3_ConvertirTemp_AreaRectangulo
	Escribir "ingrese 1er numero"
	Leer a
	Escribir "ingrese 2do numero"
	Leer b
	Escribir "ingrese 3er numero"
	Leer c
	
	Escribir MaxDe3(a, b, c)
	Escribir ConvertirTemp(c)
	Escribir AreaRectangulo(base, altura)

FinAlgoritmo
	Funcion r <- MaxDe3(a, b, c)
		r <- a
			Si b > r Entonces1
			r <- b
		FinSi
		
		Si c > r Entonces
			r <- c
		FinSi
	FinFuncion

	Funcion r <- ConvertirTemp(c)
		r <- c * 9 / 5 + 32
	FinFuncion

	Funcion r <- AreaRectangulo(base, altura)
		r <- base * altura
	FinFuncion