-- LLAVE 5: fn_escultor
-- ==========================================================

CREATE FUNCTION fn_escultor(p_nombre TEXT, p_factor DECIMAL(3,2))
RETURNS TEXT
DETERMINISTIC
BEGIN
    DECLARE v_resultado TEXT;

    IF p_factor > 1.00 THEN
        SET v_resultado = CONCAT(UPPER(p_nombre), '_PREMIUM');
    ELSE
        SET v_resultado = CONCAT(LOWER(p_nombre), '_regular');
    END IF;

    RETURN v_resultado;
END;

-- LLAVE 6: fn_notario
-- ==========================================================

CREATE FUNCTION fn_notario(p_texto TEXT)
RETURNS TEXT
NOT DETERMINISTIC MODIFIES SQL DATA
BEGIN
    DECLARE v_usuario VARCHAR(100);
    DECLARE v_mensaje TEXT;

    SET v_usuario = CURRENT_USER();
    SET v_mensaje = CONCAT('Pipeline procesó: ', p_texto);

    INSERT INTO logs_hashy (nombre_funcion, mensaje_accion, usuario_db)
    VALUES ('fn_notario', v_mensaje, v_usuario);

    RETURN p_texto;
END;

-- LLAVE 7: fn_gran_sello
-- ==========================================================

CREATE FUNCTION fn_gran_sello(p_texto TEXT)
RETURNS VARCHAR(255)
DETERMINISTIC
BEGIN
    DECLARE v_hash VARCHAR(255);

    SET v_hash = MD5(p_texto);

    RETURN v_hash;
END;
