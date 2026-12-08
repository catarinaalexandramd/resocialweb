
const form = document.getElementById("taskForm");
const input = document.getElementById("taskInput");
const taskList = document.getElementById("taskList");
const taskCount = document.getElementById("taskCount");

function atualizarContador() {
    const tarefas = taskList.querySelectorAll("li");
    const pendentes = taskList.querySelectorAll(
        'li:not(.concluida)'
    ).length;

    taskCount.textContent =
        `${pendentes} tarefa(s) pendente(s) de ${tarefas.length}`;
}

function adicionarTarefa(texto) {
    const li = document.createElement("li");

    const checkbox = document.createElement("input");
    checkbox.type = "checkbox";
    checkbox.setAttribute("aria-label", "Concluir tarefa");

    const span = document.createElement("span");
    span.textContent = texto;

    const remover = document.createElement("button");
    remover.textContent = "Excluir";
    remover.className = "remover";
    remover.type = "button";

    checkbox.addEventListener("change", () => {
        li.classList.toggle("concluida", checkbox.checked);
        atualizarContador();
    });

    remover.addEventListener("click", () => {
        li.remove();
        atualizarContador();
    });

    li.append(checkbox, span, remover);
    taskList.appendChild(li);

    atualizarContador();
}

form.addEventListener("submit", (event) => {
    event.preventDefault();

    const texto = input.value.trim();

    if (!texto) return;

    adicionarTarefa(texto);
    input.value = "";
    input.focus();
});
