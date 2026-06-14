document.getElementById('loginForm').addEventListener('submit', function(event) {
    event.preventDefault(); // Previne o envio do formulário
    var email = document.getElementById('email').value;
    var password = document.getElementById('password').value;

    // Lógica de autenticação
    if (email === 'admin@123.com' && password === '1234') {
        localStorage.setItem('authenticated', 'true'); // Salva o token de autenticação
        window.location.href = '/index.html'; // Redireciona para a página inicial
    } else {
        alert('Usuário ou senha incorretos!');
    }
});