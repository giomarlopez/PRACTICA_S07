Algoritmo MAXDE_3
		// MaxDe3
	Escribir "Ingrese tres numeros:"
	Leer a,b,c
	Escribir "El mayor es: ", MaxDe3(a,b,c)
	
	// Convertir temperatura
	Escribir "Ingrese grados Celsius:"
	Leer celsius
	Escribir "Fahrenheit = ", ConvTemp(celsius)
	
	// Area rectangulo
	Escribir "Ingrese base y altura:"
	Leer _base,altura
	Escribir "Area = ", AreaRect(_base,altura)

FinAlgoritmo

Funcion r <- MaxDe3(a,b,c)
	Si a >= b Y a >= c Entonces
		r <- a
	SiNo
		Si b >= a Y b >= c Entonces
			r <- b
		SiNo
			r <- c
		FinSi
	FinSi
FinFuncion

Funcion r <- ConvTemp(c)
	r <- (c * 9/5) + 32
FinFuncion

Funcion r <- AreaRect(b,h)
	r <- b * h
FinFuncion