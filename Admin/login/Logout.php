<?php
require_once __DIR__ . '/../../includes/bootstrap.php';
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: ../../index.php');
    exit();
}
$csrf->assertValid($_POST['csrf_token'] ?? null);
$adminAuth->signOut();
header('Location: ../../index.php');
exit();
