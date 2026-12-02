<?php
session_start();

require_once __DIR__ . '/../../includes/bootstrap.php';
$database = Database::getConnection();

$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!$csrf->isValid($_POST['csrf_token'] ?? null)) {
        $error = 'Invalid request token. Reload this sign-in page and try again.';
    } else {
    $identifierInput = $_POST['admin_user'] ?? '';
    $password = $_POST['admin_password'] ?? '';
    $identifier = is_string($identifierInput) ? trim($identifierInput) : '';

    $admin = $identifier !== '' ? $adminModel->findByLogin($database, $identifier) : false;

    if ($admin && is_string($password) && password_verify($password, $admin['password'])) {
        $adminAuth->signIn($admin);
        header("Location: ../admin_review.php");
        exit();
    } else {
        $error = "Invalid username/email or password";
    }
    }
}

include __DIR__ . '/../../templates/admin_login.html.php';
