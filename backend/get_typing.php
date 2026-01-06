<?php
// get_typing.php?user_id=1&target_id=2  => returns whether user_id is typing towards target_id
require 'db.php';

$user_id = $_GET['user_id'] ?? null;
$target_id = $_GET['target_id'] ?? null;

if (!$user_id || !$target_id) {
    echo json_encode(['status' => 'error', 'message' => 'Parameter user_id dan target_id diperlukan']);
    exit;
}

try {
    $stmt = $pdo->prepare('SELECT is_typing, updated_at FROM typing_status WHERE user_id = ? AND target_id = ? LIMIT 1');
    $stmt->execute([$user_id, $target_id]);
    $row = $stmt->fetch();
    if ($row) {
        echo json_encode(['status' => 'ok', 'is_typing' => (int)$row['is_typing'], 'updated_at' => $row['updated_at']]);
    } else {
        echo json_encode(['status' => 'ok', 'is_typing' => 0]);
    }
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(['status' => 'error', 'message' => 'Gagal ambil typing', 'detail' => $e->getMessage()]);
}

?>
