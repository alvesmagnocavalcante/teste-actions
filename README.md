# Mini projeto de GitHub Actions com Docker

Cada push na branch `master` dispara [`.github/workflows/deploy.yml`](.github/workflows/deploy.yml). O workflow baixa o código, executa `docker compose up --build -d` nesta máquina e confirma que a página responde em `http://localhost:8000/`. Edite o texto em `index.html` para observar uma atualização.

## 1. Testar localmente

Tenha Docker com o plugin Compose instalado e execute:

```bash
docker compose up --build -d
curl http://localhost:8000/
docker compose down
```

## 2. Conectar o repositório ao GitHub

Crie um repositório **privado** no GitHub e configure-o como remoto deste projeto. Faça o primeiro commit e push para `master`. Por exemplo, substituindo `SEU_USUARIO` pelo seu usuário:

```bash
git add .
git commit -m "Criar exemplo de deploy com GitHub Actions"
git remote add origin git@github.com:SEU_USUARIO/gitactions-docker.git
git push -u origin master
```

O primeiro push vai deixar o job aguardando até que o runner seja configurado.

## 3. Instalar o runner nesta máquina

No repositório do GitHub, abra **Settings → Actions → Runners → New self-hosted runner**, escolha **Linux** e siga os comandos exibidos para baixar e registrar o runner. Execute o runner nesta mesma máquina onde o Docker está instalado. O token mostrado pelo GitHub expira, então use os comandos gerados naquele momento.

O usuário do runner precisa conseguir executar `docker compose version` e `docker ps` sem `sudo`. Inicie o runner com `./run.sh` na pasta de instalação. Para mantê-lo ativo após reinicializações, siga a opção de serviço mostrada na documentação do runner.

Quando o runner aparecer como **Idle**, o job pendente poderá executar. Verifique a aba **Actions** do repositório e acesse `http://localhost:8000/` nesta máquina.

## 4. Observar uma atualização

Altere o título ou o parágrafo em `index.html` e envie a mudança:

```bash
git add index.html
git commit -m "Atualizar mensagem"
git push
```

Ao terminar o workflow, recarregue `http://localhost:8000/`. O GitHub executa o workflow no runner local. A linha `docker compose ... up --build -d` reconstrói a imagem e recria o contêiner com o código do push.

O runner precisa estar ligado para receber os jobs. Como ele executa comandos nesta máquina e tem acesso ao Docker, use este exemplo em um repositório privado e controle quem pode enviar código à branch `master`.

[Documentação para adicionar um runner self-hosted](https://docs.github.com/en/actions/how-tos/manage-runners/self-hosted-runners/add-runners)
