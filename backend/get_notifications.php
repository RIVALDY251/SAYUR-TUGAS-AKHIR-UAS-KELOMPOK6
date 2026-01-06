<?php
// get_notifications.php?user_id=1
require 'db.php';

$user_id = $_GET['user_id'] ?? null;
if (!$user_id) {
    echo json_encode(['status' => 'error', 'message' => 'Parameter user_id diperlukan']);
    exit;
}

try {
    $stmt = $pdo->prepare('SELECT id, title, body, is_read, created_at FROM notifications WHERE user_id = ? ORDER BY created_at DESC');
    $stmt->execute([$user_id]);
    $rows = $stmt->fetchAll();
    echo json_encode(['status' => 'ok', 'notifications' => $rows]);
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(['status' => 'error', 'message' => 'Gagal mengambil notifikasi', 'detail' => $e->getMessage()]);
}
?>
