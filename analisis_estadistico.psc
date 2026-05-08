Algoritmo analisis_estadistico
	Escribir "¿Cuantas notas desea ingresar?"
	Leer n
	suma <- 0
	aprobados <- 0
	mayor <- -1
	menor <- 21
	
	Para i <- 1 Hasta n Hacer
		
		nota <- LeerNota("Ingrese nota:")
		
		suma <- suma + nota
		
		Si nota > mayor Entonces
			mayor <- nota
		FinSi
		
		Si nota < menor Entonces
			menor <- nota
		FinSi
		
		Si EsAprobado(nota) Entonces
			aprobados <- aprobados + 1
		FinSi
		
		Escribir "Clasificacion: ", ClasificarNota(nota)
		
	FinPara
	
	prom <- CalcularPromedio(suma, n)
	
	MostrarEstadisticas(prom, mayor, menor, aprobados, n)
	
FinAlgoritmo
Funcion nota <- LeerNota(mensaje)
	
	Repetir
		
		Escribir mensaje
		Leer nota
		
		Si nota < 0 O nota > 20 Entonces
			Escribir "Nota invalida. Debe estar entre 0 y 20."
		FinSi
		
	Hasta Que nota >= 0 Y nota <= 20
	
FinFuncion

Funcion r <- EsAprobado(nota)
	
	Si nota >= 11 Entonces
		r <- Verdadero
	SiNo
		r <- Falso
	FinSi
	
FinFuncion

Funcion r <- ClasificarNota(nota)
	
	Si nota >= 18 Entonces
		r <- "Excelente"
	SiNo
		
		Si nota >= 14 Entonces
			r <- "Bueno"
		SiNo
			
			Si nota >= 11 Entonces
				r <- "Aprobado"
			SiNo
				r <- "Desaprobado"
			FinSi
			
		FinSi
		
	FinSi
	
FinFuncion

Funcion r <- CalcularPromedio(suma, n)
	
	r <- suma / n
	
FinFuncion


SubProceso MostrarEstadisticas(prom, mayor, menor, aprobados, total)
	
	Escribir "========== RESUMEN =========="
	Escribir "Promedio: ", prom
	Escribir "Mayor nota: ", mayor
	Escribir "Menor nota: ", menor
	Escribir "Aprobados: ", aprobados
	Escribir "Desaprobados: ", total - aprobados
	
FinSubProceso
