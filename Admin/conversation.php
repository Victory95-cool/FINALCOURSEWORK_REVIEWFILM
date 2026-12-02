<?php
require 'login/Check.php';
require_once __DIR__ . '/../includes/bootstrap.php';
$database = Database::getConnection();

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['submit_reply'])) {
    $csrf->assertValid($_POST['csrf_token'] ?? null);
    $conv_id = $_POST['conversation_id'];
    $rev_id = $_POST['reviewer_id'];
    $subject = "Re: " . $_POST['subject'];
    $body = $_POST['reply_message'];

    $conversationModel->replyToConversation($database, $conv_id, 'admin', $rev_id, $subject, $body, $_SESSION['admin_id'] ?? null);

    header("Location: conversation.php?id=" . $conv_id . "&status=sent");
    exit();
}

$id = $_GET['id'] ?? null;

if (!$id) {
    header('Location: mailbox_reviewer.php');
    exit();
}

try {
    $messages = $conversationModel->getConversation($database, $id);
    $current_role = (strpos($_SERVER['PHP_SELF'], '/Admin/') !== false) ? 'admin' : 'reviewer';
    $conversationModel->markAsRead($database, $id, $current_role);

    if (!$messages) {
        throw new Exception("Conversation not found.");
    }

    $title = "Conversation Thread - View Messages";
    ob_start();
    include '../templates/admin_conversation.html.php';
    $output = ob_get_clean();
} catch (Exception $e) {
    $title = "Error";
    $output = "<p>" . $e->getMessage() . "</p>";
}

include '../templates/admin_layout.html.php';
