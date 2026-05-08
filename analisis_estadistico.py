def leer_nota(mensaje):

    while True:

        nota = float(input(mensaje))

        if 0 <= nota <= 20:
            return nota
        else:
            print("Nota invalida. Debe estar entre 0 y 20.")


def es_aprobado(nota):

    return nota >= 11


def clasificar_nota(nota):

    if nota >= 18:
        return "Excelente"
    elif nota >= 14:
        return "Bueno"
    elif nota >= 11:
        return "Aprobado"
    else:
        return "Desaprobado"


def calcular_promedio(suma, n):

    return suma / n


def mostrar_estadisticas(
        prom,
        mayor,
        menor,
        aprobados,
        total):

    print("========== RESUMEN ==========")
    print("Promedio:", prom)
    print("Mayor nota:", mayor)
    print("Menor nota:", menor)
    print("Aprobados:", aprobados)
    print("Desaprobados:", total - aprobados)


# MAIN

n = int(input("¿Cuantas notas desea ingresar?: "))

suma = 0
aprobados = 0
mayor = -1
menor = 21

for i in range(n):

    nota = leer_nota("Ingrese nota: ")

    suma += nota

    if nota > mayor:
        mayor = nota

    if nota < menor:
        menor = nota

    if es_aprobado(nota):
        aprobados += 1

    print("Clasificacion:", clasificar_nota(nota))

prom = calcular_promedio(suma, n)

mostrar_estadisticas(
    prom,
    mayor,
    menor,
    aprobados,
    n
)