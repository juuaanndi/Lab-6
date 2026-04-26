-- ==========================================================
-- LLAVE 3: fn_espia_tortuga
-- ==========================================================

CREATE FUNCTION fn_espia_tortuga(p_cat VARCHAR(100), p_prec DECIMAL(10,2))
RETURNS DECIMAL(3,2)
DETERMINISTIC READS SQL DATA
BEGIN
    DECLARE v_precio_mercado DECIMAL(10,2);
    DECLARE v_factor DECIMAL(3,2);

    SELECT precio_referencia INTO v_precio_mercado
    FROM mercado_negro
    WHERE categoria = p_cat;

    IF p_prec > v_precio_mercado THEN
        SET v_factor = 1.20;
    ELSE
        SET v_factor = 0.80;
    END IF;

    RETURN v_factor;
END;

-- ==========================================================
-- LLAVE 4: fn_purificador
-- ==========================================================

CREATE FUNCTION fn_purificador(p_nombre TEXT)
RETURNS TEXT
DETERMINISTIC
BEGIN
    DECLARE v_nombre_limpio TEXT;

    SET v_nombre_limpio = REGEXP_REPLACE(p_nombre, '[^a-zA-ZáéíóúÁÉÍÓÚñÑ]', '');
    SET v_nombre_limpio = TRIM(v_nombre_limpio);

    RETURN v_nombre_limpio;
END;