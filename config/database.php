<?php

// La web y los comandos PHP comparten la misma hora de trabajo.
date_default_timezone_set('America/Lima');

function obtenerConexion(): PDO
{
    static $pdo = null; // Guarda siempre la variable
    if ($pdo !== null) {
        return $pdo;
    }

    $host = getenv('DB_HOST') ?: 'localhost';
    $puerto = getenv('DB_PORT') ?: '3306';
    $bd = getenv('DB_DATABASE') ?: (getenv('DB_NAME') ?: 'caja_chica');
    $usuario = getenv('DB_USERNAME') ?: (getenv('DB_USER') ?: 'root');
    $password = getenv('DB_PASSWORD') !== false ? getenv('DB_PASSWORD') : (getenv('DB_PASS') !== false ? getenv('DB_PASS') : '');

    $dsn = "mysql:host=$host;port=$puerto;dbname=$bd;charset=utf8mb4";

    try {
        $pdo = new PDO($dsn, $usuario, $password, [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::MYSQL_ATTR_INIT_COMMAND => "SET time_zone = '-05:00'",
        ]);
        return $pdo;
    } catch (PDOException $e) {
        error_log('[DB] Error de conexión a la base de datos: ' . $e->getMessage());
        http_response_code(500);
        $esLocal = (getenv('APP_ENV') ?: '') === 'local';
        die($esLocal
            ? 'Error de conexión a la base de datos: ' . htmlspecialchars($e->getMessage(), ENT_QUOTES, 'UTF-8')
            : 'No se pudo conectar con la base de datos. Intenta nuevamente más tarde.');
    }
}
