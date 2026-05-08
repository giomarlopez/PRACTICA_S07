def es_par(n):
    return n % 2 == 0


def factorial(n):
    resultado = 1

    for i in range(1, n + 1):
        resultado *= i

    return resultado

# EsPar
n = int(input("Ingrese un numero: "))

if es_par(n):
    print("El numero es par")
else:
    print("El numero es impar")

# Factorial
num = int(input("Ingrese un numero para factorial: "))

print("Factorial =", factorial(num))
