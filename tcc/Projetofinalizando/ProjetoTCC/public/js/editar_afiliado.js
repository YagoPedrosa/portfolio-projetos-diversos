function getAffiliateDetails() {
    const params = new URLSearchParams(window.location.search);
    const affiliateKey = params.get('index'); // Obtém a chave do afiliado

    if (!affiliateKey) {
        console.error("Nenhuma chave de afiliado foi fornecida.");
        return;
    }

    const affiliateRef = firebase.database().ref(`afiliados/${affiliateKey}`);

    affiliateRef.once('value').then((snapshot) => {
        const affiliate = snapshot.val();
        if (affiliate) {
            document.getElementById('nomeCompleto').value = affiliate.nomeCompleto || '';
            document.getElementById('nomeMae').value = affiliate.nomeMae || '';
            document.getElementById('nacionalidade').value = affiliate.nacionalidade || '';
            document.getElementById('estadoCivil').value = affiliate.estadoCivil || '';
            document.getElementById('profissao').value = affiliate.profissao || '';
            document.getElementById('dataNascimento').value = affiliate.dataNascimento || '';
            document.getElementById('cpf').value = affiliate.cpf || '';
            document.getElementById('rg').value = affiliate.rg || '';
            document.getElementById('endereco').value = affiliate.endereco || '';
            document.getElementById('numero').value = affiliate.numero || '';
            document.getElementById('bairro').value = affiliate.bairro || '';
            document.getElementById('cidade').value = affiliate.cidade || '';
            document.getElementById('estado').value = affiliate.estado || '';
            document.getElementById('cep').value = affiliate.cep || '';
            document.getElementById('telefone').value = affiliate.telefone || '';
            document.getElementById('email').value = affiliate.email || '';

            // Preencher os meses pagos
            affiliate.pagamento.forEach(mes => {
                const checkbox = document.getElementById(mes.toLowerCase());
                if (checkbox) {
                    checkbox.checked = true;
                }
            });
        }
    }).catch((error) => {
        console.error("Erro ao buscar os detalhes do afiliado:", error);
    });
}

// Função para atualizar as informações do afiliado
function updateAffiliate(event) {
    event.preventDefault(); // Impede o envio padrão do formulário
    const params = new URLSearchParams(window.location.search);
    const affiliateKey = params.get('index'); // Obtém a chave do afiliado

    const updatedData = {
        nomeCompleto: document.getElementById('nomeCompleto').value,
        nomeMae: document.getElementById('nomeMae').value,
        nacionalidade: document.getElementById('nacionalidade').value,
        estadoCivil: document.getElementById('estadoCivil').value,
        profissao: document.getElementById('profissao').value,
        dataNascimento: document.getElementById('dataNascimento').value,
        cpf: document.getElementById('cpf').value,
        rg: document.getElementById('rg').value,
        endereco: document.getElementById('endereco').value,
        numero: document.getElementById('numero').value,
        bairro: document.getElementById('bairro').value,
        cidade: document.getElementById('cidade').value,
        estado: document.getElementById('estado').value,
        cep: document.getElementById('cep').value,
        telefone: document.getElementById('telefone').value,
        email: document.getElementById('email').value,
        pagamento: Array.from(document.querySelectorAll('input[name="meses"]:checked')).map(checkbox => checkbox.value)
    };

    const affiliateRef = firebase.database().ref(`afiliados/${affiliateKey}`);
    affiliateRef.update(updatedData).then(() => {
        alert("Afiliado atualizado com sucesso!");
        // Redirecionar ou carregar outra página
        window.location.href = "afiliados.html"; // Substitua pelo caminho desejado
    }).catch((error) => {
        console.error("Erro ao atualizar afiliado:", error);
    });
}

// Chama a função para preencher os detalhes ao carregar a página
window.onload = getAffiliateDetails;