from flask import Flask, render_template, redirect, url_for,request
import mysql.connector

app = Flask(__name__)

# Configurações do banco de dados
bd_config = {
    'host': '127.0.0.1',
    'user': 'root',
    'password': 'escola',
    'database': 'cadastro_alunos',
    'ssl_disabled': True
}

#criação rota pagina principal(index)
@app.route("/")
def index():
    return render_template('index.html')

@app.route("/formulario")
def exibirFormulario():
    return render_template('cadastro.html')

@app.route("/alunos")
def tabela_alunos():
    try:
        conexaoIndex = mysql.connector.connect(**bd_config)
        curso_index = conexaoIndex.cursor(dictionary=True)

        # 1. Faz a contagem do total de alunos
        curso_index.execute("SELECT COUNT(nome) AS total FROM alunos")
        resultado_contagem = curso_index.fetchone()
        # Como usamos dictionary=True, pegamos o valor pela chave 'total'
        total_alunos = resultado_contagem['total'] if resultado_contagem else 0

        # 2. Busca a lista completa de alunos (o que você já fazia)
        curso_index.execute("SELECT * FROM alunos")
        lista_alunos = curso_index.fetchall()

        curso_index.close()
        conexaoIndex.close()

        # 3. Enviamos o total_alunos para o HTML usar
        return render_template('tabela.html', alunos=lista_alunos, total_alunos=total_alunos)

    except mysql.connector.Error as err:
        return f"Erro ao carregar a lista: {err}"



@app.route('/cadastrar', methods=['POST'])
def criarCadastro():
    try:
        # Recebe os dados do formulário
        nome = request.form['nome']
        sexo = request.form['sexo']
        idade = request.form['idade']
        turma = request.form['turma']
        materia = request.form['materia_favorita']
        transporte = request.form['meio_transporte']
        come = request.form['come_na_escola']

        # Conecta ao banco de dados
        conexao = mysql.connector.connect(**bd_config)
        curso = conexao.cursor()

        # Instrução SQL
        query = "INSERT INTO alunos (nome, sexo, idade, turma, materia_favorita, meio_transporte, come_na_escola) VALUES (%s, %s, %s, %s, %s, %s, %s)"

        # Executa a inserção dos dados
        curso.execute(query, (nome, sexo, idade, turma, materia, transporte, come))

        # CORREÇÃO AQUI: O commit deve ser feito na CONEXÃO, não no curso
        conexao.commit()  

        # Fecha o cursor e a conexão
        curso.close()
        conexao.close()

        return render_template('sucesso.html', nome_aluno=nome)
        
    except mysql.connector.Error as err:
        return f"Erro ao conectar ao banco de dados: {err}"
    
@app.route('/excluir/<nome>')
def excluir(nome):
    try:
        conexao = mysql.connector.connect(**bd_config)
        curso = conexao.cursor()

        curso.execute("DELETE FROM alunos WHERE nome = %s", (nome,))
        conexao.commit()
        curso.close()
        conexao.close()

        return redirect(url_for('tabela_alunos'))
    except mysql.connector.Error as err:
        return f"Erro ao carregar a lista: {err}"

if __name__ == '__main__':
    app.run(debug=True)