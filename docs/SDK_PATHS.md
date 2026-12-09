# Caminhos do SDK

SDK ativo (lido de `current-sdk.cfg`): Connect IQ **9.3.1**
(`monkeyc -v` → `Connect IQ Compiler version: 9.3.1`).

Pasta de configuração: `~/Library/Application Support/Garmin/ConnectIQ`

| O quê | Caminho |
| --- | --- |
| SDK | `~/Library/Application Support/Garmin/ConnectIQ/Sdks/connectiq-sdk-mac-9.3.1-2026-12-07-7ab200325/` |
| api.mir | `<SDK>/bin/api.mir` |
| api.debug.xml | `<SDK>/bin/api.debug.xml` |
| Documentação (índice) | `<SDK>/doc/index.html` |
| Documentação Toybox | `<SDK>/doc/Toybox/` (um `<Módulo>.html` e uma pasta por módulo) |
| Lista de classes / métodos | `<SDK>/doc/class_list.html`, `<SDK>/doc/method_list.html` |
| Guia do programador | `<SDK>/doc/docs/` (Core_Topics, Reference_Guides, Monkey_C, Device_Reference) |
| Devices instalados | `~/Library/Application Support/Garmin/ConnectIQ/Devices/<device>/` (`compiler.json`, `simulator.json`) |

Os scripts em `tools/` acham o SDK sozinhos pelo `current-sdk.cfg`; para
forçar outro, defina `CIQ_SDK`. Ao trocar de SDK, atualize esta página.

## Chave de desenvolvedor

`tools/build.sh`, `run.sh` e `test.sh` usam `CIQ_KEY`; se ela não estiver
definida, usam `~/.garmin-keys/developer_key`. Se o arquivo não existir, o
script falha com mensagem e não compila. Nunca compile com chave
descartável. A chave não é versionada.
