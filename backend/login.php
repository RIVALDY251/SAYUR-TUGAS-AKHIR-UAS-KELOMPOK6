<?php
// login.php
require 'db.php';

$input = json_decode(file_get_contents('php://input'), true);
$email = $input['email'] ?? '';
$password = $input['password'] ?? '';

if (empty($email) || empty($password)) {
    echo json_encode(['status' => 'error', 'message' => 'Email dan password diperlukan']);
    exit;
}

try {
    $stmt = $pdo->prepare('SELECT id, name, email, password_hash FROM users WHERE email = ?');
    $stmt->execute([$email]);
    $user = $stmt->fetch();
    if ($user && password_verify($password, $user['password_hash'])) {
        // simple session-based login
        session_start();
        $_SESSION['user_id'] = $user['id'];
        echo json_encode(['status' => 'ok', 'message' => 'Login berhasil', 'user' => ['id' => $user['id'], 'name' => $user['name'], 'email' => $user['email']]]);
    } else {
        echo json_encode(['status' => 'error', 'message' => 'Kredensial salah']);
    }
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(['status' => 'error', 'message' => 'Terjadi kesalahan', 'detail' => $e->getMessage()]);
}
?>
