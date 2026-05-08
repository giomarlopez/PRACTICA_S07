
static void Main()
    {
        int n, num;
   
        // Par o impar
        Console.WriteLine("Ingrese un numero:");
            n = int.Parse(Console.ReadLine());

            if (EsPar(n))
            {
                Console.WriteLine("El numero es par");
            }
            else
            {
                Console.WriteLine("El numero es impar");
            }

        // Factorial
        Console.WriteLine("Ingrese un numero para factorial:");
            num = int.Parse(Console.ReadLine());

            Console.WriteLine("Factorial = " + Factorial(num));
     }    

        static bool EsPar(int n)
            {
                return n % 2 == 0;
            }

        static int Factorial(int n)
            {
                int resultado = 1;

                for (int i = 1; i <= n; i++)
                {
                    resultado *= i;
                }

                return resultado;
            }
