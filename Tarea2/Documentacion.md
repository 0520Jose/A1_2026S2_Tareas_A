# Tarea 2 - Motor de Inferencia Lógico y API REST
**Universidad de San Carlos de Guatemala**      
**Facultad de Ingeniería - Escuela de Ciencias y Sistemas**    
**Curso:** Inteligencia Artificial 1 - Sección A    
José Emanuel Monzón Lémus
202300539

## Descripción General
Este proyecto implementa un motor de inferencia en Prolog para la gestión del inventario de un videojuego RPG. Utiliza un backend en Python con el framework Flask para exponer un endpoint API REST y un frontend en HTML con JavaScript para el consumo y renderizado de los datos.

## Flujo del Sistema y Explicación Técnica

### 1. Motor de Inferencia con Prolog
Se definieron hechos con aridad 1 items_principales/1 e items_secundarios/1 para almacenar listas de elementos. 

La regla principal de procesamiento unifica las siguientes variables utilizando los métodos nativos de listas:
* `append/3`: Concatena los ítems principales y secundarios en un inventario general.
* `member/2`: Valida lógicamente si el ítem consultado existe dentro de la lista concatenada.
* `length/2`: Determina la cantidad total de elementos.
* `reverse/2`: Invierte el orden del inventario general.
* `sort/2`: Ordena la lista y elimina los elementos duplicados.
* `msort/2`: Ordena la lista pero mantiene los duplicados.

Para la impresión en consola, se implementó el predicado mostrar_inventario/1, utilizando recursividad mediante la separación de la lista en Cabeza (H) y Cola (T). El caso base detiene la recursión al encontrar una lista vacía [].

### 2. Backend
Se construyó un servidor con Flask que expone una ruta GET (/api/inventario/<item>). Al recibir una petición, el backend utiliza PySwip para consultar el archivo .pl inyectando el parámetro ingresado. Las variables unificadas por Prolog son capturadas, formateadas a strings y devueltas al cliente en una estructura JSON. Se implementó la librería flask_cors para evitar bloqueos por políticas de mismo origen.

### 3. Frontend
La interfaz solamente permite la entrada de datos del usuario y utiliza la API fetch de JavaScript para realizar una petición asíncrona al backend. Una vez recibida la respuesta JSON exitosa, el DOM se actualiza dinámicamente mostrando el total de ítems y las diferentes variaciones de la lista procesada en Prolog.

## Evidencia Funcional

### Ejecución del Frontend (Consulta Exitosa)
![Frontend Web](imgs/captura_frontend.png)

### Ejecución del Backend (Impresión Recursiva)
![Backend Consola](imgs/captura_backend.png)