<?php
require_once __DIR__ . '/../includes/bootstrap.php';
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    $csrf->assertValid($_POST['csrf_token'] ?? null);
    $userController->signOut();
    header('Location: ../index.php');
    exit();
}
$userController->signOut();
header('Location: ../index.php');
exit();
