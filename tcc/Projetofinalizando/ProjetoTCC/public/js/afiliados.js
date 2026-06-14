document.addEventListener('DOMContentLoaded', function () {
    const ul = document.getElementById('affiliatesList');
    const database = firebase.database();
    const affiliatesRef = database.ref('afiliados');

    // Carregar afiliados do Firebase Realtime Database
    affiliatesRef.on('value', function(snapshot) {
        ul.innerHTML = ''; // Limpa a lista antes de renderizar novos dados

        snapshot.forEach(function(childSnapshot) {
            const afiliado = childSnapshot.val();
            const li = document.createElement('li');
            li.innerHTML = `
                <strong>${afiliado.nomeCompleto}:</strong> E-mail: ${afiliado.email} | Data de Nascimento: ${afiliado.dataNascimento} | Telefone: ${afiliado.telefone}
                <button class="btn-ver-detalhes" onclick="viewDetails('${childSnapshot.key}')">Ver Detalhes</button>
                <button class="btn-editar" onclick="editAffiliate('${childSnapshot.key}')"><i class="fa-solid fa-user-pen"></i> Editar</button>
                <button class="btn-excluir" onclick="deleteAffiliate('${childSnapshot.key}')">Excluir</button>
            `;
            ul.appendChild(li);
        });
    });
});

function editAffiliate(key) {
    window.location.href = `/pages/editar_afiliado.html?index=${key}`;
}

// Função para visualizar detalhes do afiliado
function viewDetails(index) {
    window.location.href = `/pages/pagina_unica_afiliado.html?index=${index}`;
}

// Função para excluir um afiliado
function deleteAffiliate(key) {
    const affiliateRef = firebase.database().ref(`afiliados/${key}`);
    affiliateRef.remove()
        .then(() => {
            alert('Afiliado excluído com sucesso!');
            // A lista será atualizada automaticamente pelo listener
        })
        .catch((error) => {
            console.error('Erro ao excluir afiliado: ', error);
        });
}
