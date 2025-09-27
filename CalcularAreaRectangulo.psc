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

Algoritmo CalcularAreaRectangulo
	// Calcular el área de un rectángulo
	// E: Base y altura
	// P: Multiplicar base por altura
	// S: Área del rectángulo
	
	Escribir "* PROGRAMA ------------------------ *";
	Escribir "* Calcular el área de un rectángulo *";
	Escribir "* --------------------------------- *";
	Escribir "Instrucciones:";
	Escribir "1. Defina la base del triángulo con un número real positivo (ej. 12.5)";
	Escribir "2. Defina la altura del triángulo con un número real positivo (ej. 17.5)";
	Escribir "* --------------------------------- *";
	
	Definir Base, Altura, Area Como Real;
	
	Base = ConvetirNumeroReal("Ingrese el valor de la base (ej. 12.5):");
	
	Altura = ConvetirNumeroReal("Ingrese el valor de la altura (ej. 17.5):");
	
	Area <- Base * Altura;
	
	Escribir "* SALIDA -------------------------- *";
	Escribir "El área del rectángulo es: ", Area;
FinAlgoritmo
