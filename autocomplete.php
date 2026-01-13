<?php
include 'db.php';
$term = $_GET['term'] ?? '';

$stmt1 = $pdo->prepare("SELECT * FROM pokemon WHERE nom LIKE ?");
$stmt1->execute([$term . '%']);

$stmt2 = $pdo->prepare("SELECT * FROM pokemon WHERE nom LIKE ? AND nom NOT LIKE ?");
$stmt2->execute(['%' . $term . '%', $term . '%']);

echo json_encode([
    'starts' => $stmt1->fetchAll(PDO::FETCH_ASSOC),
    'contains' => $stmt2->fetchAll(PDO::FETCH_ASSOC)
]);
