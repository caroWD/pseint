Funcion EsEntero <- ValidarEntero ( Input )
	Definir EsEntero, Bandera Como Logico;
	Definir Indice Como Entero;
	Definir Auxiliar Como Caracter;
	EsEntero = Verdadero;
	Para Indice <- 1 Hasta Longitud(Input) Con Paso 1 Hacer
		Auxiliar = Subcadena(Input, Longitud(Input) - Indice, Longitud(Input) - Indice);
		Si Auxiliar <> "0" Y Auxiliar <> "1" Y Auxiliar <> "2" Y Auxiliar <> "3" Y Auxiliar <> "4" Y Auxiliar <> "5" Y Auxiliar <> "6" Y Auxiliar <> "7" Y Auxiliar <> "8" Y Auxiliar <> "9" Entonces
			EsEntero = Falso;
			Indice = Longitud(Input) + 1;
		Fin Si
	Fin Para
Fin Funcion

Algoritmo CalcularEdad
	Escribir "CALCULADORA DE EDAD";
	Escribir "Programa para calcular la edad a partir del año de nacimiento";
	Escribir "Nota: solo debes ingresar numeros enteros de cuatro (4) dígitos inferiores al año actual. Ejemplos: 1995 y 2005";
	Definir FechaNacimientoInput Como Caracter;
	Definir AnioActual, FechaNacimiento, Edad Como Entero;
	Definir Bandera, EsMayorEdad, EsEntero Como Logico;
	AnioActual = trunc(FechaActual() / 10000);
	Bandera = Falso;
	EsMayorEdad = Falso;
	Mientras Bandera = Falso Hacer
		Escribir "Ingresa tu año de nacimiento:";
		Leer FechaNacimientoInput;
		Si Longitud(FechaNacimientoInput) > 4 O Longitud(FechaNacimientoInput) < 4 Entonces
			Escribir "Error: el número ingresado tiene menos o más de cuatro (4) dígitos";
			Escribir "Vuelve a intentarlo";
		SiNo
			Si ValidarEntero(FechaNacimientoInput) = Verdadero Entonces
				FechaNacimiento = ConvertirANumero(FechaNacimientoInput);
				Si FechaNacimiento < AnioActual Entonces
					Bandera = Verdadero;
				SiNo
					Escribir "Error: el número ingresado no puede ser igual o mayor al año actual";
					Escribir "Vuelva a intentarlo";
				Fin Si
			SiNo
				Escribir "Error: el valor ingresado no es un número entero";
				Escribir "Vuelve a intentarlo";
			FinSi
		Fin Si
	Fin Mientras
	Bandera = Falso;
	Edad = AnioActual - FechaNacimiento;
	Si Edad >= 18 Entonces
		Escribir "Tienes ", Edad, " años de edad";
		Escribir "Eres mayor de edad";
	SiNo
		Si Edad = 1 Entonces
			Escribir "Tienes ", Edad, " año de edad";
			Escribir "Eres menor de edad";
		SiNo
			Escribir "Tienes ", Edad, " años de edad";
			Escribir "Eres menor de edad";
		Fin Si
	Fin Si
FinAlgoritmo
