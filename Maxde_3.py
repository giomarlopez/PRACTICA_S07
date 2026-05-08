def max_de3(a, b, c):

    if a >= b and a >= c:
        return a
    elif b >= a and b >= c:
        return b
    else:
        return c


def conv_temp(c):
    return (c * 9 / 5) + 32


def area_rect(b, h):
    return b * h

# MaxDe3
print("Ingrese tres numeros:")

a = float(input())
b = float(input())
c = float(input())

print("El mayor es:", max_de3(a, b, c))


# Convertir temperatura
celsius = float(input("Ingrese grados Celsius: "))

print("Fahrenheit =", conv_temp(celsius))


# Area rectangulo
base = float(input("Ingrese base: "))
altura = float(input("Ingrese altura: "))

print("Area =", area_rect(base, altura))

