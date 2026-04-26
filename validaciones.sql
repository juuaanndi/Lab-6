-- ==========================================================
-- LLAVE 1: fn_cernidor
-- ==========================================================

CREATE FUNCTION fn_cernidor(p_id INT)
RETURNS BOOLEAN
DETERMINISTIC
BEGIN
    DECLARE v_es_primo BOOLEAN DEFAULT TRUE;
    DECLARE v_divisor INT DEFAULT 2;

    IF p_id < 2 THEN
        SET v_es_primo = FALSE;
    ELSE
        WHILE v_divisor <= SQRT(p_id) DO
            IF p_id % v_divisor = 0 THEN
                SET v_es_primo = FALSE;
            END IF;
            SET v_divisor = v_divisor + 1;
        END WHILE;
    END IF;

    RETURN v_es_primo;
END;

-- ==========================================================
-- LLAVE 2: fn_reloj_arena
-- ==========================================================

CREATE FUNCTION fn_reloj_arena(p_fecha DATE, p_meses INT)
RETURNS VARCHAR(10)
DETERMINISTIC
BEGIN
    DECLARE v_fecha_actual DATE;
    DECLARE v_fecha_vencimiento DATE;

    SET v_fecha_actual = CURDATE();
    SET v_fecha_vencimiento = DATE_ADD(p_fecha, INTERVAL p_meses MONTH);

    IF v_fecha_vencimiento > v_fecha_actual THEN
        RETURN 'Fresco';
    ELSE
        RETURN 'Expirado';
    END IF;
END;