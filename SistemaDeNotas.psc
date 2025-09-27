Funcion EsReal <- ValidarReal ( Input )
	Definir EsReal Como Logico;
	Definir Indice Como Entero;
	Definir Auxiliar Como Caracter;
	
	EsReal = Verdadero;
	
	Para Indice <- 1 Hasta Longitud(Input) Con Paso 1 Hacer
		Auxiliar = Subcadena(Input, Longitud(Input) - Indice, Longitud(Input) - Indice);
		Si Auxiliar <> "0" Y Auxiliar <> "1" Y Auxiliar <> "2" Y Auxiliar <> "3" Y Auxiliar <> "4" Y Auxiliar <> "5" Y Auxiliar <> "6" Y Auxiliar <> "7" Y Auxiliar <> "8" Y Auxiliar <> "9" Y Auxiliar <> "." Y Auxiliar <> "-" Entonces
			EsReal = Falso;
			Indice = Longitud(Input) + 1;
		Fin Si
	Fin Para
Fin Funcion

Funcion EsEntero <- ValidarEntero ( Input )
	Definir EsEntero Como Logico;
	Definir Indice Como Entero;
	Definir Auxiliar Como Caracter;
	
	EsEntero = Verdadero;
	
	Para Indice <- 1 Hasta Longitud(Input) Con Paso 1 Hacer
		Auxiliar = Subcadena(Input, Longitud(Input) - Indice, Longitud(Input) - Indice);
		Si Auxiliar <> "0" Y Auxiliar <> "1" Y Auxiliar <> "2" Y Auxiliar <> "3" Y Auxiliar <> "4" Y Auxiliar <> "5" Y Auxiliar <> "6" Y Auxiliar <> "7" Y Auxiliar <> "8" Y Auxiliar <> "9" Y Auxiliar <> "-" Entonces
			EsEntero = Falso;
			Indice = Longitud(Input) + 1;
		Fin Si
	Fin Para
Fin Funcion

Algoritmo SistemaDeNotas
	Definir Notas, Promedio, Auxiliar Como Real;
	Definir Input Como Caracter;
	Definir NumeroAsignaturas, Indice Como Entero;
	Definir Aprobado, Perfecto, Bandera Como Logico;
	
	Escribir "SISTEMA DE NOTAS";
	Escribir "Programa para calcular el promedio de N asignatuas y determinar el estado académico";
	Escribir "Pasos:";
	Escribir "1. Defina el número de asignaturas a promediar. Ingrese un número entero; ejemplo: 3";
	Escribir "2. Introduzca una por una las notas. Ingrese un número real a la vez, ejemplo: 3.0";
	
	Bandera = Falso;
	
	Mientras !Bandera Hacer
		Escribir "Ingrese el número de asignaturas:";
		Leer Input;
		Si ValidarEntero(Input) = Verdadero Entonces
			Si ConvertirANumero(Input) >= 1 Entonces
				NumeroAsignaturas = ConvertirANumero(Input);
				Bandera = Verdadero;
			SiNo
				Escribir "Error: el valor ingresado no puede ser negativo";
			FinSi
		SiNo
			Escribir "Error: el valor ingresado no es un número entero";
			Escribir "Vuelva a intentarlo";
		Fin Si
	Fin Mientras
	
	Dimensionar Notas[NumeroAsignaturas];
	
	Escribir "Ingrese las notas de las asignaturas:";
	
	Para Indice <- 0 Hasta NumeroAsignaturas - 1 Con Paso 1 Hacer
		Bandera = Falso;
		
		Mientras !Bandera Hacer
			Escribir "Asignatura No. ", Indice + 1, ":";
			Leer  Input;
			
			Si ValidarReal(Input) = Verdadero Entonces
				Si ConvertirANumero(Input) >= 0.0 Y ConvertirANumero(Input) <= 5.0 Entonces
					Notas[Indice] = ConvertirANumero(Input);
					Bandera = Verdadero;
				SiNo
					Escribir "Error: el valor ingresado no es valido, no puede ser inferior a 0.0 o superior a 5.0";
					Escribir "Vuelva a intentarlo";
				FinSi
			SiNo
				Escribir "Error: el valor ingresado no es un número real";
				Escribir "Vuelva a intentarlo";
			FinSi
		Fin Mientras
	Fin Para
	
	Bandera = Falso;
	
	Auxiliar = 0.0;
	
	Para Indice <- 0 Hasta NumeroAsignaturas - 1 Con Paso 1 Hacer
		Auxiliar = Auxiliar + Notas[Indice];
	FinPara
	
	Promedio = Auxiliar / NumeroAsignaturas;
	
	Aprobado = Promedio >= 3.0;
	Perfecto = Promedio == 5.0;
	
	Escribir "Promedio: ", redon(Promedio * 100) / 100;
	
	Si Perfecto Entonces
		Escribir "¡Excelente! Promedio perfecto";
	SiNo
		Si Aprobado Entonces
			Escribir "Estado: Aprobado";
		SiNo
			Escribir "Estado: Reprobado";
		FinSi
	FinSi
	
	Escribir "Notas ingresadas:";
	
	Para Indice <- 0 Hasta NumeroAsignaturas - 1 Con Paso 1 Hacer
		Aprobado = Notas[Indice] >= 3.0;
		
		Si Aprobado Entonces
			Escribir "Asignatura No. ", Indice + 1, " = ", Notas[Indice], " - Aprobada";
		SiNo
			Escribir "Asignatura No. ", Indice + 1, " = ", Notas[Indice], " - Reprobada";
		FinSi
	FinPara
FinAlgoritmo
