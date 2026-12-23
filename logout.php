<?php
require 'config/database.php';
require 'config/app.php';

if (logged_in()) {
    log_activity($pdo, 'LOGOUT', 'Pengguna keluar');
}

$_SESSION = [];
session_destroy();

header('Location: login.php');
exit;