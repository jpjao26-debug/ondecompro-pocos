# OndeCompro em Poços de Caldas

App pessoal (sem fins comerciais) que compara os preços do San Michel, do Supervale e do Vila Sul.
Link: https://jpjao26-debug.github.io/ondecompro-pocos/

## Como funciona (tudo na nuvem, sem usar o PC)

- O robô roda sozinho no GitHub, todos os dias, e publica o app.
- **Para ver se deu certo:** https://github.com/jpjao26-debug/ondecompro-pocos/actions

## O que tem nesta pasta

| Arquivo / pasta | Para que serve |
|---|---|
| `enviar_mudancas.bat` | Manda para o GitHub as mudanças que o Claude deixou na pasta. |
| `coletor/` | O robô (Python). |
| `site/` | O app. |
| `dados/` | Histórico de preços. |
| `nuvem/robo.yml` | Os horários e passos do robô no GitHub. |

## Se algo der errado

- Em **Actions**, abra a última execução e veja o passo que ficou vermelho.
- Para rodar na hora: **Actions → Robô de preços → Run workflow**.
