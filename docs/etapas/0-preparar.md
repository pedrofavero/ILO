# Etapa 0 — preparar o repositório

Tarefa: preparar o repositório sem mudar o comportamento do watch face de exemplo.

1. Descubra o SDK ativo: leia current-sdk.cfg na pasta de configuração do
   Connect IQ (macOS: ~/Library/Application Support/Garmin/ConnectIQ;
   Windows: %APPDATA%\Garmin\ConnectIQ; Linux: ~/.Garmin/ConnectIQ).
   Rode monkeyc -v a partir de <sdk>/bin e informe a versão.
2. Localize a documentação local da API e o arquivo bin/api.mir do SDK.
   Grave os caminhos em docs/SDK_PATHS.md. Eles são a referência para
   qualquer símbolo Toybox.
3. Crie tools/build.sh, tools/run.sh e tools/test.sh (e equivalentes .ps1 se
   o sistema for Windows):
   - build: monkeyc -f monkey.jungle -d <device> -o bin/<device>.prg
     -y "$CIQ_KEY" -l 3 -w
   - build sem argumento: compila todos os devices do manifest e imprime uma
     tabela device -> OK/ERRO
   - run: abre o simulador (connectiq) se preciso e roda
     monkeydo bin/<device>.prg <device>
   - test: compila com -t e roda monkeydo com -t
   A chave vem da variável de ambiente CIQ_KEY. Nunca escreva o caminho da
   chave em arquivo versionado.
4. Confira que design/ contém LEIA-ME.md, dados/, garmin/ e png/. Leia o
   LEIA-ME.md e escreva docs/SPEC.md com: Produto, Layout, Desenhos (formato
   dos traços), Fases do pinguim, Cores, Always-on. O layout está em
   docs/etapas/M1-tela.md. Onde nada disser, marque a seção como "a definir"
   em vez de inventar.
5. Preencha a lista de devices do CLAUDE.md a partir do manifest.xml.
6. Garanta um .gitignore com bin/, *.der e *.pem.
7. Rode o build de todos os devices e mostre a tabela.

Não crie código de produto nesta etapa.

Aceite: a tabela de build mostra OK para todos os devices e docs/SDK_PATHS.md
aponta para arquivos que existem.
