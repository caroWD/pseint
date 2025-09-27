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

Algoritmo DeterminarFrecuenciaOnda
	// Determinar la frecuencia de una onda
	// E: Velocidad de propagación y longitud de onda
	// P: Dividir velocidad entre longitud de onda
	// S: Frecuencia de la onda
	
	Escribir "* PROGRAMA --------------------------- *";
	Escribir "* Determinar la frecuencia de una onda *";
	Escribir "* ------------------------------------ *";
	Escribir "Instrucciones:";
	Escribir "1. Defina la velocidad de propagación con un número real positivo (ej. 538)";
	Escribir "2. Defina la longitud de onda con un número real positivo (ej. 51.5)";
	Escribir "* ------------------------------------ *";
	
	Definir VelocidadPropagacion, LongitudOnda, FrecuenciaOnda Como Real;
	
	VelocidadPropagacion <- ConvetirNumeroReal("Ingrese la velocidad de propagación (ej. 538):");
	
	LongitudOnda <- ConvetirNumeroReal("Ingrese la longitid de onda (ej. 51.5):");
	
	FrecuenciaOnda <- VelocidadPropagacion / LongitudOnda;
	
	Escribir "* SALIDA ----------------------------- *";
	Escribir "La frecuencia de la onda es: ", FrecuenciaOnda, "s";
FinAlgoritmo
