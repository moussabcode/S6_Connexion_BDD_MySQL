<?php

$host = '127.0.0.1';
$dbname = 'blog_n1';
$username = 'root';
$password = 'solicode';

try {
    $pdo = new pdo("mysql:host=$host;bdname=$dbname;charset=utf8mb4",$username,$password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE , PDO::ERRMODE_EXCEPTION);
    $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE , PDO::FETCH_ASSOC   );
} catch (PDOException $e) {
    die("ERREUR de connexion à la base de données : " . $e->getMessage());
}
?>