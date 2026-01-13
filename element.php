<?php
include 'db.php';
$id = $_GET['id'] ?? 0;

$stmt = $pdo->prepare("SELECT * FROM pokemon WHERE id=?");
$stmt->execute([$id]);
$p = $stmt->fetch();
?>
<h1><?= $p['nom'] ?></h1>
<p>Type 1 : <?= $p['type1'] ?></p>
<p>Type 2 : <?= $p['type2'] ?></p>
<p><?= $p['description'] ?></p>