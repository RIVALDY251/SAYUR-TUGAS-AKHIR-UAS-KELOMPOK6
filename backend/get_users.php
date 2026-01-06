<?php
// get_users.php
require 'db.php';

try {
    $stmt = $pdo->query('SELECT id, name, email, created_at FROM users ORDER BY name');
    $rows = $stmt->fetchAll();
    echo json_encode(['status' => 'ok', 'users' => $rows]);
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(['status' => 'error', 'message' => 'Gagal mengambil users', 'detail' => $e->getMessage()]);
}
?>
