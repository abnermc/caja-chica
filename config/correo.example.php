<?php
// Copiar este archivo como `config/correo.php` (ignorado por Git) y completar las credenciales SMTP.
// Si `config/correo.php` no existe, el envío de correos queda desactivado sin interrumpir el sistema.
function obtenerConfiguracionCorreo(): array
{
    return [
        'activo'           => false,
        'host'             => 'smtp.example.com',
        'puerto'           => 587,
        'smtp_auth'        => true,
        'smtp_auto_tls'    => true,
        'seguridad'        => 'tls', // 'tls', 'ssl' o ''
        'usuario'          => 'notificaciones@example.com',
        'password'         => '',
        'remitente'        => 'notificaciones@example.com',
        'nombre_remitente' => 'T-RINDE Notificaciones',
        'reply_to'         => '',
    ];
}
