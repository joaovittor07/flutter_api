<?php
// CORS headers para permitir requisições do Flutter Web
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');
header('Content-Type: application/json');

// Handle preflight requests
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

$filePath = 'logs.txt';
if (file_exists($filePath)) {
    $fileContents = file_get_contents($filePath);
    if (!empty($fileContents)) {
        $decodedData = json_decode(('['.$fileContents.']'), true);
        if ($decodedData !== null) {

            echo json_encode(array_reverse($decodedData));

        } else {
            echo 'Erro ao decodificar dados JSON';
        }
    } else {
        echo 'Arquivo vazio';
    }
} else {
    echo 'Arquivo não encontrado';
}
?>
