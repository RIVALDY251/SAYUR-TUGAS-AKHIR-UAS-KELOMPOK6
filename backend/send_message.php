<?php
// send_message.php
require 'db.php';

$input = json_decode(file_get_contents('php://input'), true);
$sender_id = $input['sender_id'] ?? null;
$receiver_id = $input['receiver_id'] ?? null;
$message = $input['message'] ?? '';

if (!$sender_id || !$receiver_id || trim($message) === '') {
    echo json_encode(['status' => 'error', 'message' => 'Data pengirim/penerima/pesan tidak lengkap']);
    exit;
}

try {
    $stmt = $pdo->prepare('INSERT INTO messages (sender_id, receiver_id, message) VALUES (?, ?, ?)');
    $stmt->execute([$sender_id, $receiver_id, $message]);
    echo json_encode(['status' => 'ok', 'message' => 'Pesan terkirim']);
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(['status' => 'error', 'message' => 'Gagal mengirim pesan', 'detail' => $e->getMessage()]);
}
?>
