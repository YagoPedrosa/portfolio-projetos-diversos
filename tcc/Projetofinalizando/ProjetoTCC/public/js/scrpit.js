// Função para alternar a visibilidade das opções de cada menu
function toggleMenu(buttonId, optionsId) {
    const button = document.getElementById(buttonId);
    const options = document.getElementById(optionsId);

    button.addEventListener('click', function (event) {
        event.preventDefault(); // Impede o comportamento padrão do link
        
        // Seleciona todos os submenus e os oculta
        const allOptions = document.querySelectorAll('.submenu'); // Supondo que você dê a todos os submenus a classe 'submenu'
        allOptions.forEach(option => {
            if (option !== options) {
                option.classList.add('hidden');
            }
        });

        // Alterna a classe 'hidden' do submenu atual
        options.classList.toggle('hidden'); 
        
        // Adiciona a classe ativa ao botão clicado e remove dos outros
        const navLinks = document.querySelectorAll('.nav-link');
        navLinks.forEach(link => {
            link.classList.remove('active');
        });
        button.classList.add('active');
    });
}

// Adicionando os eventos para cada menu
toggleMenu('cadastroAfiliadoLink', 'cadastroOptions');
toggleMenu('afiliadoLink', 'afiliadoOptions');
toggleMenu('documentosLink', 'documentosOptions');
toggleMenu('pagamentosLink', 'pagamentosOptions');
toggleMenu('configuracoesLink', 'configuracoesOptions');
toggleMenu('inicioLink','inicioOptions')

// Verifica a URL atual e ativa o link correspondente
document.addEventListener('DOMContentLoaded', function() {
    const currentUrl = window.location.pathname; // Obtém o caminho da URL atual

    // Mapeia as URLs aos IDs dos links
    const linkMap = {
        '/pages/cadastro_afiliado.html': 'cadastroAfiliadoLink',
        '/pages/afiliado.html': 'afiliadoLink',
        '/pages/documentos.html': 'documentosLink',
        '/pages/pagamentos.html': 'pagamentosLink',
        '/pages/configuracoes.html': 'configuracoesLink',
        '/index.html': 'inicioLink'
    };

    // Verifica se a URL atual está no mapeamento
    for (const [url, linkId] of Object.entries(linkMap)) {
        if (currentUrl.includes(url)) { // Verifica se a URL atual contém a URL do mapeamento
            const activeLink = document.getElementById(linkId);
            if (activeLink) {
                activeLink.classList.add('active'); // Adiciona a classe 'active' ao link correspondente
            }
            break; // Sai do loop após encontrar o link ativo
        }
    }

    // Verifica se o usuário está autenticado
    var authenticated = localStorage.getItem('authenticated');

    if (authenticated !== 'true') {
        // Redireciona para a página de login se não estiver autenticado
        window.location.href = '/pages/login.html';
    }
});
