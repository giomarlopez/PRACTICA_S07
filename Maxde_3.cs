 
 class Program
{
 static void Main()
    {
        double a, b, c, celsius, baseR, altura;

        // MaxDe3
        Console.WriteLine("Ingrese tres numeros:");

        a = double.Parse(Console.ReadLine());
        b = double.Parse(Console.ReadLine());
        c = double.Parse(Console.ReadLine());

        Console.WriteLine("El mayor es: " + MaxDe3(a, b, c));

        // Convertir temperatura
        Console.WriteLine("Ingrese grados Celsius:");
        celsius = double.Parse(Console.ReadLine());

        Console.WriteLine("Fahrenheit = " + ConvTemp(celsius));

        // Area rectangulo
        Console.WriteLine("Ingrese base:");
        baseR = double.Parse(Console.ReadLine());

        Console.WriteLine("Ingrese altura:");
        altura = double.Parse(Console.ReadLine());

        Console.WriteLine("Area = " + AreaRect(baseR, altura));
    }

    static double MaxDe3(double a, double b, double c)
    {
        if (a >= b && a >= c)
        {
            return a;
        }
        else if (b >= a && b >= c)
        {
             return b;
        }
         else
        {
             return c;
        }
        }

    static double ConvTemp(double c)
    {
        return (c * 9 / 5) + 32;
    }

    static double AreaRect(double b, double h)
    {
        return b * h;
    }
}