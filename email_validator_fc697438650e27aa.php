<?php
/**
 * Valida un correo electrónico utilizando filtros de PHP.
 *
 * @param string $email El correo electrónico a validar.
 * @return bool true si el correo es válido, false en caso contrario.
 */
function validarEmail($email) {
    if (!is_string($email) || empty($email)) {
        return false;
    }
    
    return filter_var($email, FILTER_VALIDATE_EMAIL) !== false;
}

// Ejemplo de uso:
// $resultado = validarEmail("ejemplo@correo.com");
// var_dump($resultado);
?>
