<?php
// Conexion y funciones comunes. Los datos de acceso van en configuracion.php.
ob_start();
session_start();
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);

set_exception_handler(function ($error) {
    error_log((string)$error);
    http_response_code(500);
    echo 'No se pudo completar la operacion. Revise los datos y la conexion a la base.';
});

if (!is_file(__DIR__.'/configuracion.php')) {
    exit('Falta configuracion.php. Copie configuracion.ejemplo.php con ese nombre y ponga sus datos.');
}
$config = require __DIR__.'/configuracion.php';
$link = new mysqli($config['servidor'], $config['usuario'], $config['clave'], $config['base']);
$link->set_charset('utf8mb4');

function consulta($sql, $datos = []) {
    global $link;
    $orden = $link->prepare($sql);
    $orden->execute($datos);
    $resultado = $orden->get_result();
    return $resultado === false ? true : $resultado;
}

function filas($resultado) {
    return $resultado->num_rows;
}

function fila($resultado) {
    return $resultado->fetch_array();
}

// Escapa un valor antes de mostrarlo en la pagina.
function e($valor) {
    return htmlspecialchars((string)$valor, ENT_QUOTES, 'UTF-8');
}

function fecha($valor) {
    $f = DateTime::createFromFormat('!Y-m-d', (string)$valor);
    return $f && $f->format('Y-m-d') === $valor ? $valor : null;
}

function numero($valor) {
    return is_numeric($valor) ? $valor : null;
}

function exigir_administrador() {
    if (empty($_SESSION['administrador'])) {
        header('location:index.php');
        exit;
    }
}

// Borra por codigo. Devuelve cuantos borro; no borra los que tienen facturas.
function borrar_codigos($tabla, $codigos) {
    if (!in_array($tabla, ['cliente', 'producto', 'vendedores'], true)) return 0;
    $borrados = 0;
    foreach ($codigos as $codigo) {
        try {
            consulta("delete from $tabla where codigo=?", [$codigo]);
            $borrados++;
        } catch (mysqli_sql_exception $error) {
            echo '<script>alert("No se puede eliminar: tiene facturas asociadas");</script>';
        }
    }
    return $borrados;
}

// Guarda solo imagenes reales y con un nombre generado.
function guardar_foto($campo, $carpeta) {
    if (($_FILES[$campo]['error'] ?? UPLOAD_ERR_NO_FILE) !== UPLOAD_ERR_OK) return '';
    $tipos = [IMAGETYPE_JPEG => 'jpg', IMAGETYPE_PNG => 'png', IMAGETYPE_GIF => 'gif'];
    $datos = @getimagesize($_FILES[$campo]['tmp_name']);
    if (!$datos || !isset($tipos[$datos[2]])) {
        echo '<script>alert("La foto debe ser JPG, PNG o GIF");</script>';
        return '';
    }
    $destino = $carpeta.time().'-'.bin2hex(random_bytes(4)).'.'.$tipos[$datos[2]];
    return move_uploaded_file($_FILES[$campo]['tmp_name'], $destino) ? $destino : '';
}
