Funcion NumeroReal <- ConvetirNumeroEntero ( Mensaje )
	Definir Bandera Como Logico;
	Definir Entrada Como Caracter;
	Definir NumeroReal Como Real;
	
	Bandera <- Falso;
	
	Mientras !Bandera Hacer
		Escribir Mensaje;
		Leer Entrada;
		Si ValidarNumeroEntero(Entrada) = Verdadero Entonces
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

Funcion EsEntero <- ValidarNumeroEntero ( Entrada )
	Definir EsEntero Como Logico;
	Definir Indice Como Entero;
	Definir Auxiliar Como Caracter;
	
	EsEntero = Verdadero;
	
	Para Indice <- 1 Hasta Longitud(Entrada) Con Paso 1 Hacer
		Auxiliar = Subcadena(Entrada, Longitud(Entrada) - Indice, Longitud(Entrada) - Indice);
		Si Auxiliar <> "0" Y Auxiliar <> "1" Y Auxiliar <> "2" Y Auxiliar <> "3" Y Auxiliar <> "4" Y Auxiliar <> "5" Y Auxiliar <> "6" Y Auxiliar <> "7" Y Auxiliar <> "8" Y Auxiliar <> "9" Entonces
			EsEntero = Falso;
			Indice = Longitud(Entrada) + 1;
		Fin Si
	Fin Para
Fin Funcion

Algoritmo CalcularTasaCrecimientoPoblacional
	// Calcular la tasa de crecimiento poblacional
	// E: Población inicial, población final y tiempo
	// P: Calcular [(final/inicial)^(1/tiempo) - 1] * 100
	// S: Tasa de crecimiento porcentual anual
	
	Escribir "* PROGRAMA ---------------------------------- *";
	Escribir "* Calcular la tasa de crecimiento poblacional *";
	Escribir "* ------------------------------------------- *";
	Escribir "Instrucciones:";
	Escribir "1. Defina la población inicial con un número entero positivo (ej. 33156000)";
	Escribir "2. Defina el año de la muestra inicial con un número entero positivo (ej. 1990)";
	Escribir "3. Defina la población final con un número entero positivo (ej. 53425635)";
	Escribir "4. Defina el año de la muestra final con un número entero positivo (ej. 53425635)";
	Escribir "* ------------------------------------------- *";
	
	Definir PoblacionInicial, AnioInicial, PoblacionFinal, AnioFinal, Anios Como Entero;
	Definir TasaCrecimiento Como Real;
	
	PoblacionInicial <- ConvetirNumeroEntero("Ingrese la población inicial (ej. 33156000):");
	
	AnioInicial <- ConvetirNumeroEntero("Ingrese el año de la muestra inical (ej. 1990):");
	
	PoblacionFinal <- ConvetirNumeroEntero("Ingrese la población final (ej. 53425635):");
	
	AnioFinal <- ConvetirNumeroEntero("Ingrese el año de la muestra final (ej. 2025):");
	
	TasaCrecimiento <- ((PoblacionFinal / PoblacionInicial) ^ (1 / (abs(AnioFinal - AnioInicial)))) * 100;
	
	Escribir "* SALIDA ------------------------------------- *";
	Escribir "La tasa de crecimiento poblacional es: ", TasaCrecimiento, "%";
FinAlgoritmo
