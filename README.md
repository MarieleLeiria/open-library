# README


This README documents the steps necessary to get the application up and running.

---

## Tecnologias

- Ruby: 4.0.1
- Rails: 8.1.2
- Banco de dados: SQLite3 
- Docker & Docker Compose para ambiente isolado

---

## Como rodar o projeto

O projeto está configurado para ser executado facilmente com Docker Compose. Siga os passos abaixo:

1. Certifique-se de ter **Docker** e **Docker Compose** instalados na sua máquina.
2. No terminal, navegue até a raiz do projeto.
3. Execute o comando:

```bash
docker compose up --build

acessar http://localhost:3000

para parar o container: docker compose down

Uso da Inteligência Artificial no Projeto



A inteligência artificial foi utilizada como ferramenta de apoio durante o desenvolvimento deste projeto, especialmente para:

Esclarecer dúvidas de lógica e arquitetura em Rails .

Sugerir padrões melhores de código, como estrutura de controllers, serviços de integração com API externa e como realizar os relacionamentos entre modelos.

Ajudar a identificar e depurar erros comuns, por exemplo:

Ajustes necessários para melhorar a performance tratando erros(ex.: problemas com books.user_id quando a coluna não existia).

Além de me ajudar a reconhecer padrões do framework.

Exemplos de correções baseadas em sugestões da IA

A IA inicialmente sugeriu utilizar métodos que acessavam diretamente uma coluna que não existia (books.user_id). Identifiquei que o relacionamento correto era baseado em tabelas auxiliares (user_books), e assim ajustei os models e controllers para refletir a estrutura de associação muitos‑para‑muitos.

Em outro momento, a forma como os parâmetros eram enviados pelo JavaScript para o backend estavam incompletas, fazendo com que campos essenciais como open_library_id chegassem como null. Com base nas respostas da IA, adicionei validações para garantir que os parâmetros necessários fossem enviados corretamente, além de aplicar valores padrão quando necessário (ex.: "Autor desconhecido").

Também utilizei outras fontes no desenvolvimento deste projeto:

[https://www.youtube.com/watch?v=MY-rQpJ_TTs&list=PLnV7i1DUV_zP6BV1xoy0TV5IkPcYtz6rx&index=4](https://www.youtube.com/watch?v=MY-rQpJ_TTs&list=PLnV7i1DUV_zP6BV1xoy0TV5IkPcYtz6rx&index=4)

[https://guiarails.com.br/active_record_basics.html](https://guiarails.com.br/active_record_basics.html)

[https://www.youtube.com/watch?v=v_Oah3XQFxw&t=38s](https://www.youtube.com/watch?v=v_Oah3XQFxw&t=38s)

Melhorias futuras:

- status: lendo / lido / quero ler
- associar livros ao usuário
- histórico de leitura

Deixo aqui meu agracimento à oportunidade que me foi concedida de participar deste processo seletivo.





