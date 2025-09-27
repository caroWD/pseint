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

Algoritmo DeterminarEnergiaPotencialGravitacional
	// Determinar la energía potencial gravitacional
	// E: Masa, altura y gravedad
	// P: Calcular masa * gravedad * altura
	// S: Valor de la energía potencial
	
	Escribir "* PROGRAMA ------------------------------------ *";
	Escribir "* Determinar la energía potencial gravitacional *";
	Escribir "* --------------------------------------------- *";
	Escribir "Instrucciones:";
	Escribir "1. Defina la masa con un número real positivo (ej. 50)";
	Escribir "2. Defina la altura con un número real positivo (ej. 15.5)";
	Escribir "3. Defina la gravedad con un número real positivo (ej. 9.5)";
	Escribir "* --------------------------------------------- *";
	
	Definir Masa, Altura, Gravedad, EnergiaPotencial Como Real;
	
	Masa <- ConvetirNumeroReal("Ingrese la masa (ej. 50):");
	
	Altura <- ConvetirNumeroReal("Ingrese la altura (ej. 15.5):");
	
	Gravedad <- ConvetirNumeroReal("Ingrese la gravedad (ej. 9.5):");
	
	EnergiaPotencial <- Masa * Gravedad * Altura;
	
	Escribir "* SALIDA -------------------------------------- *";
	Escribir "La energía potencial es: ", EnergiaPotencial;
FinAlgoritmo
