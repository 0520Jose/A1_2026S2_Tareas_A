% 1. Definición de Hechos

% Hecho con al menos 4 ítems y al menos un duplicado
% Aridad: items_principales/1
items_principales([espada, escudo, pocion, espada]).

% Hecho con al menos 3 ítems distintos
% Aridad: items_secundarios/1
items_secundarios([mapa, antorcha, brujula]).


% 2. Regla de Recorrido Recursivo
% Aridad: mostrar_inventario/1
% Proposito: Imprimir el inventario en consola de forma recursiva

% Caso Base: Cuando la lista llega a estar vacia, la recursión termina
mostrar_inventario([]).

% Caso Recursivo: Se desestructura la lista en Cabeza (H) y Cola (T)
% Se procesa la Cabeza y se llama a la regla nuevamente con la Cola
mostrar_inventario([H|T]) :-
    write('- '), write(H), nl,  % write/1 y nl/0 permiten la salida en consola
    mostrar_inventario(T).


% 3. Regla Principal de Procesamiento
% Aridad: procesar_inventario/5
% Entradas: ItemBuscado
% Salidas unificadas: TotalItems, InventarioInvertido, InventarioUnico, InventarioOrdenado

procesar_inventario(ItemBuscado, TotalItems, InventarioInvertido, InventarioUnico, InventarioOrdenado) :-
    % Recuperamos las listas almacenadas en los hechos en variables
    items_principales(Principales),
    items_secundarios(Secundarios),
    
    % 1. append/3: Concatena Principales y Secundarios en la variable InventarioGeneral
    append(Principales, Secundarios, InventarioGeneral),
    
    % 2. member/2: Verifica que el ItemBuscado pertenezca al InventarioGeneral
    % Al ingresar un ítem, si no existe, la regla fallará devolviendo false
    member(ItemBuscado, InventarioGeneral),
    
    % 3. length/2: Calcula la longitud total del InventarioGeneral y unifica con TotalItems
    length(InventarioGeneral, TotalItems),
    
    % 4. reverse/2: Invierte la lista InventarioGeneral y unifica con InventarioInvertido
    reverse(InventarioGeneral, InventarioInvertido),
    
    % 5. sort/2: Ordena la lista y elimina los elementos duplicados, unifica con InventarioUnico
    sort(InventarioGeneral, InventarioUnico),
    
    % 6. msort/2: Ordena la lista conservando los elementos duplicados, unifica con InventarioOrdenado
    msort(InventarioGeneral, InventarioOrdenado),
    
    % 7. Ejecutamos el recorrido recursivo para imprimir en la consola del backend
    write('Cargando Inventario...'), nl,
    mostrar_inventario(InventarioGeneral).