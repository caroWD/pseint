Funcion ListaCadena <- LimpiarLista ( ListaCadena )
	Definir PrimerItem, UltimoItem Como Caracter;
	
	PrimerItem <- Subcadena(ListaCadena, 0, 0);
	UltimoItem <- Subcadena(ListaCadena, Longitud(ListaCadena) - 1, Longitud(ListaCadena) - 1);
	
	Si PrimerItem = "," Entonces
		ListaCadena <- Subcadena(ListaCadena, 1, Longitud(ListaCadena) - 1);
	FinSi
	
	Si UltimoItem = "," Entonces
		ListaCadena <- Subcadena(ListaCadena, 0, Longitud(ListaCadena) - 2);
	FinSi
Fin Funcion

Funcion Contador <- ContarItemsLista ( ListaCadena )
	Definir Contador, Indice Como Entero;
	Definir Auxiliar Como Caracter;
	
	Contador = 1;
	
	Para Indice <- 0 Hasta Longitud(ListaCadena) - 1 Con Paso 1 Hacer
		Auxiliar = Subcadena(ListaCadena, Indice, Indice);
		Si Auxiliar = "," Entonces
			Contador = Contador + 1;
		FinSi
	FinPara
Fin Funcion

Funcion ListaCadena <- ManejarEntradaLista ( Mensaje )
	Definir Bandera Como Logico;
	Definir ListaCadena Como Caracter;
	
	Bandera <- Falso;
	
	Mientras !Bandera Hacer
		Escribir Mensaje;
		Leer ListaCadena;
		Si ValidarDatosLista(ListaCadena) = Verdadero Entonces
			Bandera = Verdadero;
		SiNo
			Escribir "Error: el valor ingresado no es un lista valida";
			Escribir "Vuelva a intentarlo";
		Fin Si
	Fin Mientras
Fin Funcion

Funcion EsValida <- ValidarDatosLista ( Entrada )
	Definir EsValida Como Logico;
	Definir Indice Como Entero;
	Definir Auxiliar Como Caracter;
	
	EsValida = Verdadero;
	
	Para Indice <- 1 Hasta Longitud(Entrada) Con Paso 1 Hacer
		Auxiliar = Subcadena(Entrada, Longitud(Entrada) - Indice, Longitud(Entrada) - Indice);
		Si Auxiliar <> "0" Y Auxiliar <> "1" Y Auxiliar <> "2" Y Auxiliar <> "3" Y Auxiliar <> "4" Y Auxiliar <> "5" Y Auxiliar <> "6" Y Auxiliar <> "7" Y Auxiliar <> "8" Y Auxiliar <> "9" Y Auxiliar <> "." Y Auxiliar <> "," Entonces
			EsValida = Falso;
			Indice = Longitud(Entrada) + 1;
		Fin Si
	Fin Para
Fin Funcion

Algoritmo OrdenarListaNumerosMenorMayor
	// Ordenar una lista de números de menor a mayor
	// E: Una lista de números
	// P: Aplicar un algoritmo de ordenamiento (ej. burbuja, selección, inserción, etc.)
	// S: La lista de números ordenada ascendentemente
	
	Escribir "* PROGRAMA ------------------------------------ *";
	Escribir "* Ordenar una lista de números de menor a mayor *";
	Escribir "* --------------------------------------------- *";
	Escribir "Instrucciones:";
	Escribir "1. Defina la lista de números enteros separados por una coma (,) y sin espacios en blanco (ej. 1,54,23.5,54,67,2,6)";
	Escribir "* --------------------------------------------- *";
	
	Definir ListaCadena, Auxiliar, Item Como Caracter;
	Definir Contador, I, J, Acomulador Como Entero;
	Definir Lista, Aux, Pos Como Real;
	
	ListaCadena <- ManejarEntradaLista("Ingrese el valor de la lista (ej. 1,54,23.5,54,67,2,6):");
	
	ListaCadena <- LimpiarLista(ListaCadena);
	
	Contador <- ContarItemsLista(ListaCadena);
	
	Dimension Lista[Contador];
	
	Item = "";
	Acomulador = 0;
	
	Para I <- 0 Hasta Contador - 1 Con Paso 1 Hacer
		J <- Acomulador;
		Mientras J < Longitud(ListaCadena) Hacer
			Auxiliar <- Subcadena(ListaCadena, J, J);
			Si Auxiliar <> "," Entonces
				Item = Concatenar(Item, Auxiliar);
				J <- J + 1;
			SiNo
				Acomulador <- J + 1;
				Lista[I] <- ConvertirANumero(Item);
				J <- Longitud(ListaCadena) + 2;
				Item = "";
			FinSi
			Si Auxiliar = Subcadena(ListaCadena, Longitud(ListaCadena) - 1, Longitud(ListaCadena) - 1) Entonces
				Lista[I] <- ConvertirANumero(Auxiliar);
			FinSi
		Fin Mientras
	FinPara
	
	Para I <- 0 Hasta Contador - 1 Con Paso 1 Hacer
		
		Pos <- I;
		
		Para J <- I + 1 Hasta Contador - 1 Con Paso 1 Hacer
			Si Lista[J] < Lista[I] Entonces
				Pos <- J;
			FinSi
		FinPara
		
		Aux <- Lista[I];
		Lista[I] <- Lista[Pos];
		Lista[Pos] <- Aux;
	FinPara
	
	ListaCadena = "";
	
	Para I <- 0 Hasta Contador - 1 Con Paso 1 Hacer
		Si I < Contador - 1 Entonces
			ListaCadena <- Concatenar(ListaCadena, (Concatenar(ConvertirATexto(Lista[I]), ",")));
		SiNo
			ListaCadena <- Concatenar(ListaCadena, ConvertirATexto(Lista[I]));
		FinSi
	FinPara
	
	Escribir "* SALIDA -------------------------------------- *";
	Escribir "Lista ordenada: ", ListaCadena;
FinAlgoritmo
