<?php
include 'db.php';

$search = $_GET['search'] ?? '';
$type = $_GET['type'] ?? '';
$id = $_GET['id'] ?? '';

$sql = "SELECT * FROM pokemon WHERE 1=1";
$params = [];

if ($search) {
    $sql .= " AND nom LIKE ?";
    $params[] = '%' . $search . '%';
}

if ($type) {
    $sql .= " AND (type1 = ? OR type2 = ?)";
    $params[] = $type;
    $params[] = $type;
}

if ($id) {
    $sql .= " AND id = ?";
    $params[] = $id;
}

$stmt = $pdo->prepare($sql);
$stmt->execute($params);
?>

<h2>Résultats</h2>
<ul>
    <?php foreach ($stmt as $p): ?>
        <li>
            <a href="element.php?id=<?= $p['id'] ?>">
                #<?= $p['id'] ?> - <?= $p['nom'] ?> (<?= $p['type1'] ?><?= $p['type2'] ? '/' . $p['type2'] : '' ?>)
            </a>
        </li>
    <?php endforeach; ?>
</ul>