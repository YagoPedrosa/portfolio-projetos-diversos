<?php
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $nome = $_POST['nome'];
    $email = $_POST['email'];
    $telefone = $_POST['telefone'];
    $endereco = $_POST['endereco'];
    $documento = $_POST['documento'];
    $observacoes = $_POST['observacoes'];

    // Conectar ao banco de dados e inserir os dados do afiliado
    // Você pode ajustar as configurações de conexão com o banco de dados
    $conn = new mysqli('localhost', 'usuario', 'senha', 'banco_de_dados');

    if ($conn->connect_error) {
        die("Falha na conexão: " . $conn->connect_error);
    }

    $sql = "INSERT INTO afiliados (nome, email, telefone, endereco, documento, observacoes) VALUES ('$nome', '$email', '$telefone', '$endereco', '$documento', '$observacoes')";

    if ($conn->query($sql) === TRUE) {
        echo "Novo afiliado cadastrado com sucesso!";
    } else {
        echo "Erro: " . $sql . "<br>" . $conn->error;
    }

    $conn->close();
}
?>
