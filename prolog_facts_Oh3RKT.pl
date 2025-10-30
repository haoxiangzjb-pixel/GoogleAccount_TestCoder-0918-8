% Hechos sobre países y ciudades
pais(espana).
pais(francia).
pais(italia).
pais(alemania).
pais(reino_unido).

ciudad(madrid).
ciudad(barcelona).
ciudad(paris).
ciudad(roma).
ciudad(berlin).
ciudad(londres).

% Relación de capital
capital(madrid, espana).
capital(paris, francia).
capital(roma, italia).
capital(berlin, alemania).
capital(londres, reino_unido).

% Relación de ciudad perteneciente a país
en(madrid, espana).
en(barcelona, espana).
en(paris, francia).
en(roma, italia).
en(berlin, alemania).
en(londres, reino_unido).

% Algunas características
poblacion(madrid, 3200000).
poblacion(paris, 2200000).
poblacion(roma, 2800000).
poblacion(berlin, 3700000).
poblacion(londres, 9000000).

clima(mediterraneo, espana).
clima(mediterraneo, italia).
clima(oceeanico, francia).
clima(oceeanico, reino_unido).
clima(continental, alemania).