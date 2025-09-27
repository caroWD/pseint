Funcion NumeroReal <- ConvetirNumeroReal ( Mensaje )
	Definir Bandera Como Logico;
	Definir Entrada Como Caracter;
	Definir NumeroReal Como Real;
	
	Bandera <- Falso;
	
	Mientras !Bandera Hacer
		Escribir Mensaje;
		Leer Entrada;
		Si ValidarNumeroReal(Entrada) = Verdadero Entonces
			NumeroReal = ConvertirANumero(Entrada);
			Si NumeroReal > 0 Entonces
				Bandera = Verdadero;
			SiNo
				Escribir "Error: el valor ingresado no puede ser negativo ni cero";
				Escribir "Vuelva a intentarlo";
			FinSi
		SiNo
			Escribir "Error: el valor ingresado no es un número real";
			Escribir "Vuelva a intentarlo";
		Fin Si
	Fin Mientras
Fin Funcion

Funcion EsEntero <- ValidarNumeroReal ( Entrada )
	Definir EsEntero Como Logico;
	Definir Indice Como Entero;
	Definir Auxiliar Como Caracter;
	
	EsEntero = Verdadero;
	
	Para Indice <- 1 Hasta Longitud(Entrada) Con Paso 1 Hacer
		Auxiliar = Subcadena(Entrada, Longitud(Entrada) - Indice, Longitud(Entrada) - Indice);
		Si Auxiliar <> "0" Y Auxiliar <> "1" Y Auxiliar <> "2" Y Auxiliar <> "3" Y Auxiliar <> "4" Y Auxiliar <> "5" Y Auxiliar <> "6" Y Auxiliar <> "7" Y Auxiliar <> "8" Y Auxiliar <> "9" Y Auxiliar <> "." Entonces
			EsEntero = Falso;
			Indice = Longitud(Entrada) + 1;
		Fin Si
	Fin Para
Fin Funcion

Algoritmo CalcularDistanciaParadaVehiculo
	// Calcular la distancia de parada de un vehículo
	// E: Velocidad inicial, coeficiente de fricción y gravedad
	// P: Calcular (velocidad²) / (2 * ? * g)
	// S: Distancia de frenado
	
	Escribir "* PROGRAMA ------------------------------------- *";
	Escribir "* Calcular la distancia de parada de un vehículo *";
	Escribir "* ---------------------------------------------- *";
	Escribir "Instrucciones:";
	Escribir "1. Defina la velocidad inicial con un número real positivo (ej. 50)";
	Escribir "2. Defina el coeficiente de fricción con un número real positivo (ej. 51.5)";
	Escribir "3. Defina la gravedad con un número real positivo (ej. 23.5)";
	Escribir "* ---------------------------------------------- *";
	
	Definir VelocidadInicial, CoeficienteFriccion, Gravedad, DistanciaFrenado Como Real;
	
	VelocidadInicial <- ConvetirNumeroReal("Ingrese la velocidad inicial (ej. 50):");
	
	CoeficienteFriccion <- ConvetirNumeroReal("Ingrese el coeficiente de fricción (ej. 50):");
	
	Gravedad <- ConvetirNumeroReal("Ingrese la gravedad (ej. 50):");
	
	DistanciaFrenado <- VelocidadInicial ^ 2 / (2 * CoeficienteFriccion * Gravedad);
	
	Escribir "* SALIDA --------------------------------------- *";
	Escribir "La distancia de frenado es: ", DistanciaFrenado;
FinAlgoritmo
