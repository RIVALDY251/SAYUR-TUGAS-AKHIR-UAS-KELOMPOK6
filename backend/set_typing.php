<?php
// set_typing.php
require 'db.php';

$input = json_decode(file_get_contents('php://input'), true);
$user_id = $input['user_id'] ?? null;
$target_id = $input['target_id'] ?? null;
$is_typing = isset($input['is_typing']) ? (int)$input['is_typing'] : 0;

if (!$user_id || !$target_id) {
    echo json_encode(['status' => 'error', 'message' => 'Parameter user_id dan target_id diperlukan']);
    exit;
}

try {
    $stmt = $pdo->prepare('INSERT INTO typing_status (user_id, target_id, is_typing) VALUES (?, ?, ?) ON DUPLICATE KEY UPDATE is_typing = VALUES(is_typing), updated_at = CURRENT_TIMESTAMP');
    $stmt->execute([$user_id, $target_id, $is_typing]);
    echo json_encode(['status' => 'ok']);
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(['status' => 'error', 'message' => 'Gagal set typing', 'detail' => $e->getMessage()]);
}

?>
