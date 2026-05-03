# Development-BDD-

RottenPotatoes em Ruby on Rails com cenarios BDD implementados em Cucumber.

## Escopo da tarefa

- Sad path da busca TMDb: filme inexistente redireciona para a home com mensagem de erro.
- Cenario imperativo: criar dois filmes pela interface e ordenar por titulo.
- Cenario declarativo: preparar dois filmes por tabela e ordenar por titulo.

## Como executar

```bash
bundle install
bin/rails db:migrate
bundle exec cucumber --publish-quiet
```
