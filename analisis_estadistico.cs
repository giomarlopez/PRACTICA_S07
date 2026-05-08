class Program
{
    static void Main()
    {
        int n, aprobados = 0;
        double nota, suma = 0, prom;
        double mayor = -1, menor = 21;

        Console.WriteLine("¿Cuantas notas desea ingresar?");
        n = int.Parse(Console.ReadLine());

        for (int i = 1; i <= n; i++)
        {
            nota = LeerNota("Ingrese nota:");

            suma += nota;

            if (nota > mayor)
                mayor = nota;

            if (nota < menor)
                menor = nota;

            if (EsAprobado(nota))
                aprobados++;

            Console.WriteLine("Clasificacion: " + ClasificarNota(nota));
        }

        prom = CalcularPromedio(suma, n);

        MostrarEstadisticas(prom, mayor, menor, aprobados, n);
    }

    static double LeerNota(string mensaje)
    {
        double nota;

        do
        {
            Console.WriteLine(mensaje);
            nota = double.Parse(Console.ReadLine());

            if (nota < 0 || nota > 20)
            {
                Console.WriteLine("Nota invalida. Debe estar entre 0 y 20.");
            }

        } while (nota < 0 || nota > 20);

        return nota;
    }

    static bool EsAprobado(double nota)
    {
        return nota >= 11;
    }

    static string ClasificarNota(double nota)
    {
        if (nota >= 18)
            return "Excelente";
        else if (nota >= 14)
            return "Bueno";
        else if (nota >= 11)
            return "Aprobado";
        else
            return "Desaprobado";
    }

    static double CalcularPromedio(double suma, int n)
    {
        return suma / n;
    }

    static void MostrarEstadisticas(
        double prom,
        double mayor,
        double menor,
        int aprobados,
        int total)
    {
        Console.WriteLine("========== RESUMEN ==========");
        Console.WriteLine("Promedio: " + prom);
        Console.WriteLine("Mayor nota: " + mayor);
        Console.WriteLine("Menor nota: " + menor);
        Console.WriteLine("Aprobados: " + aprobados);
        Console.WriteLine("Desaprobados: " + (total - aprobados));
    }
}