from flask import Flask, render_template, request
import pyodbc

app = Flask(__name__)

# Função para conectar ao banco de dados
def conectar_bd():
    try:
        conn_str = (
            r'DRIVER={Microsoft Access Driver (*.mdb, *.accdb)};'
            r'DBQ=E:\TCC\mediaAlunos\bdAlunos\alunos.accdb;'  # Ajuste o caminho conforme necessário
        )
        conn = pyodbc.connect(conn_str)
        return conn
    except pyodbc.Error as e:
        print("Erro ao conectar ao banco de dados:", e)
        return None

# Função para consultar o nome do aluno por ID
def consulta_aluno_por_id(aluno_id):
    conn = conectar_bd()
    if conn:
        try:
            cursor = conn.cursor()
            query = "SELECT nome_aluno FROM Alunos WHERE aluno_id = ?"
            cursor.execute(query, (aluno_id,))
            result = cursor.fetchone()
            return result[0] if result else None
        except pyodbc.Error as e:
            print("Erro ao executar a consulta:", e)
        finally:
            conn.close()

# Função para armazenar a média, telefone e CPF no banco de dados
def armazenar_media(aluno_id, media, telefone, cpf):
    conn = conectar_bd()
    if conn:
        try:
            cursor = conn.cursor()
            query = "UPDATE Alunos SET media = ?, telefone = ?, cpf = ? WHERE aluno_id = ?"
            cursor.execute(query, (media, telefone, cpf, aluno_id))
            conn.commit()
        except pyodbc.Error as e:
            print("Erro ao armazenar a média no banco de dados:", e)
        finally:
            conn.close()

# Função para consultar todos os alunos
def consulta_todos_alunos():
    conn = conectar_bd()
    if conn:
        try:
            cursor = conn.cursor()
            query = "SELECT aluno_id, nome_aluno, media, telefone, cpf FROM Alunos"
            cursor.execute(query)
            result = cursor.fetchall()
            return result
        except pyodbc.Error as e:
            print("Erro ao executar a consulta:", e)
        finally:
            conn.close()
    return []

# Rota principal da aplicação
@app.route('/', methods=['GET', 'POST'])
def index():
    nome_aluno = None
    media = None
    error = None
    telefone = None
    cpf = None
    alunos = consulta_todos_alunos()  # Consulta todos os alunos

    if request.method == 'POST':
        aluno_id = request.form['aluno_id']
        notas = []
        try:
            # Coletando as notas do formulário
            for i in range(1, 5):
                nota = float(request.form[f'nota_{i}'])
                notas.append(nota)

            # Cálculo da média
            media = sum(notas) / len(notas)

            telefone = request.form['telefone']
            cpf = request.form['cpf']

            # Armazenar média, telefone e CPF no banco de dados
            armazenar_media(aluno_id, media, telefone, cpf)
            nome_aluno = consulta_aluno_por_id(aluno_id)

        except ValueError:
            error = "Por favor, insira valores válidos para as notas."

        # Atualiza a lista de alunos após o POST
        alunos = consulta_todos_alunos()

    return render_template('index.html', nome_aluno=nome_aluno, media=media, telefone=telefone, cpf=cpf, error=error, alunos=alunos)

if __name__ == "__main__":
    app.run(debug=True)
