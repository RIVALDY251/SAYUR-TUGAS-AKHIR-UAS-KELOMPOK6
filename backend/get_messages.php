<?php
// get_messages.php?user1=1&user2=2
require 'db.php';

$user1 = $_GET['user1'] ?? null;
$user2 = $_GET['user2'] ?? null;

if (!$user1 || !$user2) {
    echo json_encode(['status' => 'error', 'message' => 'Parameter user1 dan user2 diperlukan']);
    exit;
}

try {
    $stmt = $pdo->prepare('SELECT m.*, s.name as sender_name FROM messages m JOIN users s ON s.id = m.sender_id WHERE (sender_id = ? AND receiver_id = ?) OR (sender_id = ? AND receiver_id = ?) ORDER BY created_at ASC');
    $stmt->execute([$user1, $user2, $user2, $user1]);
    $rows = $stmt->fetchAll();
    echo json_encode(['status' => 'ok', 'messages' => $rows]);
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(['status' => 'error', 'message' => 'Gagal mengambil pesan', 'detail' => $e->getMessage()]);
}
?>
