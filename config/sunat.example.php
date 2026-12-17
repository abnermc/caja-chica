<?php
// Credenciales OAuth2 de la API de Consulta Integrada de Comprobantes de Pago (SUNAT)
// indexadas por el RUC de cada empresa registrada en la tabla `empresa`.
// Copiar este archivo como `config/sunat.php` (ignorado por Git) y completar las claves reales.
return [
    'empresas' => [
        '20100000001' => [ // EMPRESA DEMO A
            'client_id'     => '',
            'client_secret' => '',
        ],
        '20100000002' => [ // EMPRESA DEMO B
            'client_id'     => '',
            'client_secret' => '',
        ],
    ],
];
