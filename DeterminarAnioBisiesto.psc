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

Algoritmo DeterminarAnioBisiesto
	// Determinar si un año es bisiesto
	// E: Un año (número entero)
	// P: Verificar divisibilidad: divisible entre 4 pero no entre 100, o divisible entre 400
	// S: 'Bisiesto' o 'No bisiesto'
	
	Escribir "* PROGRAMA ----------------------- *";
	Escribir "* Determinar si un año es bisiesto *";
	Escribir "* -------------------------------- *";
	Escribir "Instrucciones:";
	Escribir "1. Defina el año a evaluar con un número real positivo (ej. 2002)";
	Escribir "* -------------------------------- *";
	
	Definir Anio Como Entero;
	Definir Bandera Como Logico;
	
	Anio <- ConvetirNumeroEntero("Ingrese el año a evaluar (ej. 2002):");
	
	Si Anio MOD 4 = 0 Y Anio MOD 100 <> 0 O Anio MOD 400 = 0 Entonces
		Bandera <- Verdadero;
	SiNo
		Bandera <- Falso;
	FinSi
	
	Escribir "* Salida ------------------------- *";
	
	Si Bandera = Verdadero Entonces
		Escribir "El año ingresado es bisiesto";
	SiNo
		Escribir "El año ingresado no es bisiesto";
	FinSi
FinAlgoritmo
