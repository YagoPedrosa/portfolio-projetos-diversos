// Inicializar Firebase
firebase.initializeApp(firebaseConfig);

// Função para obter a chave do afiliado da URL
function getAffiliateKey() {
    const params = new URLSearchParams(window.location.search);
    return params.get('index');
}

// Função para obter detalhes do afiliado
function getAffiliateDetails() {
    const affiliateKey = getAffiliateKey();
    console.log("Chave do afiliado:", affiliateKey); // Verifica se a chave está correta

    if (!affiliateKey) {
        console.error("Nenhuma chave de afiliado foi fornecida.");
        return;
    }

    const affiliateRef = firebase.database().ref(`afiliados/${affiliateKey}`);

    affiliateRef.once('value').then((snapshot) => {
        const affiliate = snapshot.val();
        console.log("Dados recebidos do Firebase:", affiliate); // Verifica se os dados estão sendo retornados corretamente

        if (affiliate) {
            // Preenche os detalhes do afiliado
            document.getElementById('affiliateNameDetail2').innerText = affiliate.nomeCompleto || 'N/A';
            document.getElementById('affiliateNameDetail').innerText = affiliate.nomeCompleto || 'N/A';
            document.getElementById('affiliateMotherDetail').innerText = affiliate.nomeMae || 'N/A';
            document.getElementById('affiliateNationalityDetail').innerText = affiliate.nacionalidade || 'N/A';
            document.getElementById('affiliateCivilStatusDetail').innerText = affiliate.estadoCivil || 'N/A';
            document.getElementById('affiliateProfessionDetail').innerText = affiliate.profissao || 'N/A';
            document.getElementById('affiliateBirthDateDetail').innerText = affiliate.dataNascimento || 'N/A';
            document.getElementById('affiliateCpfDetail').innerText = affiliate.cpf || 'N/A';
            document.getElementById('affiliateEmailDetail').innerText = affiliate.email || 'N/A';
            document.getElementById('addressDetail').innerText = affiliate.endereco || 'N/A';
            document.getElementById('addressNumberDetail').innerText = affiliate.numero || 'N/A';
            document.getElementById('addressNeighborhoodDetail').innerText = affiliate.bairro || 'N/A';
            document.getElementById('addressCityDetail').innerText = affiliate.cidade || 'N/A';
            document.getElementById('addressStateDetail').innerText = affiliate.estado || 'N/A';
            document.getElementById('addressCepDetail').innerText = affiliate.cep || 'N/A';

            // Preenche os meses pagos e não pagos
            displayPaidMonths(affiliate);
            displayUnpaidMonths(affiliate);
        } else {
            console.error("Afiliado não encontrado para a chave fornecida.");
        }
    }).catch((error) => {
        console.error("Erro ao buscar os detalhes do afiliado:", error);
    });
}

// Função para exibir os meses pagos
function displayPaidMonths(affiliate) {
    const payments = affiliate.pagamento || [];
    const mesesPagosList = document.getElementById('mesesPagosList');

    // Limpa a lista antes de adicionar novos itens
    mesesPagosList.innerHTML = '';

    payments.forEach((month) => {
        const listItem = document.createElement('li');
        listItem.innerText = month; // Adiciona o nome do mês
        mesesPagosList.appendChild(listItem); // Adiciona o item à lista
    });
}

// Função para exibir os meses não pagos
function displayUnpaidMonths(affiliate) {
    const allMonths = [
        "Janeiro", "Fevereiro", "Março", "Abril",
        "Maio", "Junho", "Julho", "Agosto",
        "Setembro", "Outubro", "Novembro", "Dezembro"
    ];
    const payments = affiliate.pagamento || [];
    const mesesNaoPagosList = document.getElementById('mesesNaoPagosList');

    // Limpa a lista antes de adicionar novos itens
    mesesNaoPagosList.innerHTML = '';

    // Encontra os meses não pagos
    const unpaidMonths = allMonths.filter(month => !payments.includes(month));

    unpaidMonths.forEach((month) => {
        const listItem = document.createElement('li');
        listItem.innerText = month; // Adiciona o nome do mês
        mesesNaoPagosList.appendChild(listItem); // Adiciona o item à lista
    });
}

function editAffiliate(affiliateKey) {
    if (!affiliateKey) return;
    window.location.href = `/pages/editar_afiliado.html?index=${affiliateKey}`;
}


// Chama a função ao abrir a página
window.onload = getAffiliateDetails;