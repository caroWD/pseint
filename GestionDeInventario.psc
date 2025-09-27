Funcion InicializarArreglo <- IniciarArreglo ( NuevaDimension, DatosAnteriores )
	Definir ArregloProductos Como Caracter;
	Definir Indice Como Entero;
	
	Dimensionar ArregloProductos[NuevaDimension];
	
	Para Indice <- 0 Hasta NuevaDimension - 1 Con Paso 1 Hacer
		ArregloProductos[Indice] = DatosAnteriores[Indice];
	FinPara
Fin Funcion

Funcion ArregloNuevo <- AgregarProductos ( NuevaDimension, DatosAnteriores, NuevoDato )
	Definir ArregloNuevo Como Caracter;
	Definir Indice Como Entero;
	
	Dimensionar ArregloNuevo[NuevaDimension];
	
	Para Indice <- 0 Hasta NuevaDimension - 2 Con Paso 1 Hacer
		ArregloNuevo[Indice] = DatosAnteriores[Indice];
	FinPara
	
	Arreglonuevo[NuevaDimension - 1] = NuevoDato;
Fin Funcion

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

Algoritmo GestionDeInventario
	Definir BaseProductos, Productos, EntradaDatos, productoBuscado Como Caracter;
	Definir BasePrecios, Precios, Total Como Real;
	Definir BaseUnidades, Unidades, NumOpcion, NumProductos, Indice Como Entero;
	Definir ProductoEncontrado, Bandera Como Logico;
	
	NumProductos = 5;
	
	Dimensionar BaseProductos[NumProductos], BasePrecios[NumProductos], BaseUnidades[NumProductos];
	
	BaseProductos[0] = "Cuaderno"; BasePrecios[0] = 2.50; BaseUnidades[0] = 30;
	BaseProductos[1] = "Lápiz"; BasePrecios[1] = 0.30; BaseUnidades[1] = 100;
	BaseProductos[2] = "Boligrafo azul"; BasePrecios[2] = 0.50; BaseUnidades[2] = 50;
	BaseProductos[3] = "Caja de colores"; BasePrecios[3] = 4.20; BaseUnidades[3] = 10;
	BaseProductos[4] = "Mochila"; BasePrecios[4] = 18.00; BaseUnidades[4] = 10;
	
	Dimensionar Productos[100];
	
	Productos = IniciarArreglo(NumProductos, BaseProductos);
	
	Para Indice <- 0 Hasta NumProductos - 1 Con Paso 1 Hacer
		Escribir Productos[indice];
	FinPara
	
	Bandera = Falso;
	
	Escribir "GESTIÓN DE INVENTARIO";
	Escribir "Programa para la gestión del inventario de una tienda de útiles escolares";
	
	Repetir
		Escribir "----- MENÚ INVENTARIO -----";
		Escribir "1. Agregar producto";
		Escribir "2. Actualizar existencia";
		Escribir "3. Buscar producto";
		Escribir "4. Listar productos";
		Escribir "5. Calcular valor total";
		Escribir "6. Salir";
		
		Escribir "Seleccione una opción:";
		
		Mientras !Bandera Hacer
			Leer EntradaDatos;
			
			Si ValidarEntero(EntradaDatos) Entonces
				NumOpcion = ConvertirANumero(EntradaDatos);
				
				Si NumOpcion >= 1 Y NumOpcion <= 6 Entonces
					Bandera = Verdadero;
				SiNo
					Escribir "Error: opción no válida";
					Escribir "Vuelva a intentarlo:";
				FinSi
				
			SiNo
				Escribir "Error: el valor ingresado no es un número entero";
				Escribir "Vuelva a intentarlo:";
			FinSi
		Fin Mientras
		
		Bandera = Falso;
		
		Segun NumOpcion Hacer
			1:
				NumProductos = NumProductos + 1;
				
				Escribir "Ingrese el nombre del producto:";
				
			2:
				Escribir "Hola";
			3:
				Escribir "Hola";
			De Otro Modo:
				Escribir "Hola";
		Fin Segun
	Mientras Que NumOpcion <> 6;
FinAlgoritmo
