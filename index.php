<?php include 'db.php'; ?>
<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>PokéSearch</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>
    <header>
        <input type="text" id="search" placeholder="Rechercher par nom...">

        <select id="type">
            <option value="">-- Type --</option>
            <option value="Feu">Feu</option>
            <option value="Eau">Eau</option>
            <option value="Plante">Plante</option>
            <option value="Électrik">Électrik</option>
            <option value="Poison">Poison</option>
            <option value="Insecte">Insecte</option>
            <option value="Sol">Sol</option>
            <option value="Vol">Vol</option>
            <option value="Fée">Fée</option>
            <option value="Normal">Normal</option>
            <option value="Psy">Psy</option>
        </select>

        <input type="number" id="search_id" placeholder="ID">

        <button id="go">Rechercher</button>

        <ul id="suggestions"></ul>
    </header>

    <h1 style="text-align:center;">PokéSearch</h1>

    <script src="autocomplete.js"></script>
</body>

</html>