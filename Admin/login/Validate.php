<?php
session_start();

require_once __DIR__ . '/../../includes/bootstrap.php';
$database = Database::getConnection();

$identifierInput = $_POST['admin_user'] ?? '';
$csrf->assertValid($_POST['csrf_token'] ?? null);
$password = $_POST['admin_password'] ?? '';
$identifier = is_string($identifierInput) ? trim($identifierInput) : '';

if ($identifier === '' || !is_string($password) || $password === '') {
    header("Location: Login.php?error=empty");
    exit();
}

$admin = $adminModel->findByLogin($database, $identifier);

if ($admin && password_verify($password, $admin['password'])) {
    $adminAuth->signIn($admin);

    header("Location: ../admin_review.php");
    exit();
} else {
    header("Location: Login.php?error=invalid");
    exit();
}
