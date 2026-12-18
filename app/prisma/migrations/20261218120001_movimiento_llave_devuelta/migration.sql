-- Movimiento de llave: casilla opcional «llave devuelta» (issue #253, bitácora del puesto).
-- NULL = no se indicó (todos los movimientos anteriores y los que se guardan sin tocar la casilla); 1 = devuelta; 0 = no devuelta.
-- Solo agrega una columna opcional: no cambia ni borra datos existentes.
ALTER TABLE `e_movimiento_llave`
    ADD COLUMN `llave_devuelta` BOOLEAN NULL;
