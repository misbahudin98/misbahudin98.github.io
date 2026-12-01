<?php
declare(strict_types=1);

header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store, no-cache, must-revalidate');

$jsonFile = __DIR__ . DIRECTORY_SEPARATOR . 'applications.json';

if (!file_exists($jsonFile)) {
    $initial = [
        'schema_version' => '1.0',
        'updated_at' => date('c'),
        'applications' => [],
    ];
    file_put_contents(
        $jsonFile,
        json_encode($initial, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES) . PHP_EOL,
        LOCK_EX
    );
}

$method = $_SERVER['REQUEST_METHOD'] ?? 'GET';

if ($method === 'GET') {
    $raw = file_get_contents($jsonFile);
    if ($raw === false) {
        http_response_code(500);
        echo json_encode(['ok' => false, 'error' => 'Gagal membaca applications.json']);
        exit;
    }
    echo $raw;
    exit;
}

if ($method === 'POST') {
    $remoteAddr = $_SERVER['REMOTE_ADDR'] ?? '';
    if (!in_array($remoteAddr, ['127.0.0.1', '::1'], true)) {
        http_response_code(403);
        echo json_encode(['ok' => false, 'error' => 'Akses tulis hanya diizinkan dari lingkungan lokal (localhost).']);
        exit;
    }

    $body = file_get_contents('php://input');
    if ($body === false || trim($body) === '') {
        http_response_code(400);
        echo json_encode(['ok' => false, 'error' => 'Payload JSON kosong.']);
        exit;
    }

    if (strlen($body) > 5 * 1024 * 1024) {
        http_response_code(413);
        echo json_encode(['ok' => false, 'error' => 'Ukuran payload JSON melebihi batas maksimal 5 MB.']);
        exit;
    }

    $decoded = json_decode($body, true);
    if (!is_array($decoded) || !isset($decoded['applications']) || !is_array($decoded['applications'])) {
        http_response_code(422);
        echo json_encode(['ok' => false, 'error' => 'Format wajib memuat array applications.']);
        exit;
    }

    $payload = [
        'schema_version' => (string) ($decoded['schema_version'] ?? '1.0'),
        'updated_at' => date('c'),
        'applications' => array_values($decoded['applications']),
    ];

    $encoded = json_encode($payload, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    if ($encoded === false) {
        http_response_code(500);
        echo json_encode(['ok' => false, 'error' => 'Gagal melakukan encode JSON.']);
        exit;
    }

    $content = $encoded . PHP_EOL;
    if (file_exists($jsonFile) && filesize($jsonFile) > 0) {
        $backupFile = __DIR__ . DIRECTORY_SEPARATOR . 'applications.backup.json';
        @copy($jsonFile, $backupFile);
    }

    $tmpFile = __DIR__ . DIRECTORY_SEPARATOR . 'applications.json.tmp';
    $written = file_put_contents($tmpFile, $content, LOCK_EX);
    if ($written === false || !@rename($tmpFile, $jsonFile)) {
        if (file_exists($tmpFile)) {
            @unlink($tmpFile);
        }
        $fallbackWritten = file_put_contents($jsonFile, $content, LOCK_EX);
        if ($fallbackWritten === false) {
            http_response_code(500);
            echo json_encode(['ok' => false, 'error' => 'Gagal menulis ke applications.json.']);
            exit;
        }
    }

    echo json_encode(['ok' => true, 'updated_at' => $payload['updated_at'], 'count' => count($payload['applications'])]);
    exit;
}

http_response_code(405);
echo json_encode(['ok' => false, 'error' => 'Metode HTTP tidak diizinkan.']);
