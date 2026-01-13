const input = document.getElementById("search");
const typeSelect = document.getElementById("type");
const idInput = document.getElementById("search_id");
const btn = document.getElementById("go");
const list = document.getElementById("suggestions");

input.addEventListener("keyup", () => {
    if (input.value.length === 0) {
        list.innerHTML = "";
        return;
    }

    fetch("autocomplete.php?term=" + encodeURIComponent(input.value))
        .then(res => res.json())
        .then(data => {
            list.innerHTML = "";
            const total = data.starts.length + data.contains.length;

            if (total === 0) {
                list.innerHTML = `<li class="no-result">Aucun résultat</li>`;
                return;
            }

            data.starts.forEach(p => {
                list.innerHTML += `<li><a href="element.php?id=${p.id}">${p.nom}</a></li>`;
            });

            if (data.starts.length && data.contains.length)
                list.innerHTML += `<li class="separator">────────</li>`;

            data.contains.forEach(p => {
                list.innerHTML += `<li><a href="element.php?id=${p.id}">${p.nom}</a></li>`;
            });
        });
});

btn.addEventListener("click", () => {
    const type = typeSelect.value;
    const id = idInput.value;
    const name = input.value;

    let url = "recherche.php?";

    if (name) url += "search=" + encodeURIComponent(name) + "&";
    if (type) url += "type=" + encodeURIComponent(type) + "&";
    if (id) url += "id=" + encodeURIComponent(id);

    window.location = url;
});


