using System;

public class Program
{
    public static void MostrarLinea(char caracter, int n)
    {
        for (int i = 0; i < n; i++)
        {
            Console.Write(caracter);
        }
        Console.WriteLine(); 
    }

    public static void Main(string[] args)
    {
        MostrarLinea('*', 10);
    }
}