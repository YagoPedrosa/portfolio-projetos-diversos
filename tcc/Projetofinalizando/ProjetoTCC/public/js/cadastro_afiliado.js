// Script para armazenar dados do afiliado no Firebase Realtime Database
document.getElementById('cadastroForm').addEventListener('submit', function(event) {
    event.preventDefault();

    // Capturar os dados do formulário
    const afiliado = {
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
        // Capturar os meses selecionados
        pagamento: Array.from(document.querySelectorAll('input[name="meses"]:checked')).map(el => el.value)
    };

    // Referência ao Firebase Database
    const database = firebase.database();

    // Criar uma nova chave única no caminho "afiliados" e salvar os dados do afiliado
    const newAffiliateRef = database.ref('afiliados').push();
    newAffiliateRef.set(afiliado)
        .then(() => {
            alert('Afiliado cadastrado com sucesso!');
            // Limpar o formulário
            document.getElementById('cadastroForm').reset();
        })
        .catch((error) => {
            console.error('Erro ao cadastrar afiliado: ', error);
        });
});
