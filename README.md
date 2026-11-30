# Am I Nima — Tradução PT-BR

Tradução não oficial, feita por fã, de **Am I Nima** (HO! Games) para português do Brasil. Cobre o **jogo completo** (pasta `completo/`) e a **demo** (pasta `traducao/`).

- **Falas e narração**: ~10.300 linhas do roteiro Ink no jogo completo e ~1.100 na demo. São traduzidas direto nos assets do jogo, junto com os pensamentos que você arrasta para dizer.
- **Palavras, menus, tutorial e descrições de objetos**: traduzidos na tela via [XUnity.AutoTranslator](https://github.com/bbepis/XUnity.AutoTranslator), só com dicionário, sem tradutor online. Os nomes internos das palavras continuam em inglês, então as combinações do jogo não quebram.

Este repositório **não contém arquivos do jogo**. O `patch.py` lê o texto original da sua cópia instalada.

## Instalar — Linux / Steam Deck

Precisa de [`uv`](https://docs.astral.sh/uv/). Com o jogo **fechado**:

```bash
git clone https://github.com/LuizOttario/am-i-nima-ptbr
cd am-i-nima-ptbr
./install.sh
```

Sem argumento, o script instala no jogo completo, ou na demo se o completo não estiver instalado. Para outra pasta, passe o caminho: `./install.sh "/caminho/Am I Nima"`. Se o nome da pasta terminar em `Demo`, ele usa a tradução da demo.

## Instalar — Windows

Use `completo` para o jogo completo e `traducao` para a demo.

1. Extraia o [BepInEx 5 x64](https://github.com/BepInEx/BepInEx/releases/tag/v5.4.23.6) e o [XUnity.AutoTranslator-BepInEx](https://github.com/bbepis/XUnity.AutoTranslator/releases/tag/v5.6.3.1) na pasta do jogo.
2. Copie `AutoTranslatorConfig.ini` para `BepInEx/config/`.
3. Copie `completo/AmINima_ptBR.txt` e `completo/AmINima_resizer.txt` para `BepInEx/Translation/pt/Text/`.
   No jogo completo, copie também `plugin/AmINima.BuscaPtBr.dll` para `BepInEx/plugins/` e, em `BepInEx/config/BepInEx.cfg`, deixe `HideManagerGameObject = true` (se o arquivo não existir, crie com `[Chainloader]` e essa linha).
4. Faça backup de `Am I Nima_Data/data.unity3d` (ex.: `data.unity3d.orig`) e rode:
   ```
   pip install UnityPy numpy TypeTreeGeneratorAPI fonttools
   python patch.py "Am I Nima_Data/data.unity3d.orig" "Am I Nima_Data/data.unity3d" completo
   ```

## Desinstalar

Verifique a integridade dos arquivos na Steam. Depois apague a pasta `BepInEx` e o `winhttp.dll` da pasta do jogo.

## Estrutura

`completo/` (jogo completo) e `traducao/` (demo) têm os mesmos arquivos:

- `falas/*.txt` — falas no formato `ID|texto`. Os IDs seguem a ordem do roteiro do jogo, e as tags (`{voice a=1}`, `<i>` etc.) precisam ficar iguais às do original.
- `escolhas.txt` — pensamentos que você arrasta para falar (`ID|texto`).
- `AmINima_ptBR.txt` — `Original=Tradução` para palavras e interface.
- `AmINima_resizer.txt` — encolhe a fonte das caixas onde o texto em PT não cabe.
- `completo/origem.json` — hash do texto em inglês de cada fala/escolha traduzida, para casar a tradução com versões novas do jogo.

`fonte.py` desenha as letras acentuadas (ã, é, ç…) nas fontes do jogo que não têm acentos: a "Nima" (texto da mente, traço de pincel; fica no pacote de fontes do Addressables, cujo CRC é zerado no catálogo) e a pixelada NotJamScrawl9, no mesmo estilo das outras letras.

`plugin/` tem um plugin BepInEx (código e DLL compilada) que faz a busca da biblioteca aceitar o nome em português, sem acentos, e traduz o nome de quem fala (MÃE, VOCÊ) na tabela de localização do jogo.

`patch.py` confere se a tradução bate com a versão do jogo e aplica.

**Quando o jogo atualiza, a Steam troca os arquivos e o jogo voltaria para o inglês.** No Linux, o `install.sh` deixa um serviço do systemd (`am-i-nima-ptbr-*.path`) que percebe a atualização e reaplica a tradução sozinho, com um aviso na área de trabalho. Falas que não mudaram continuam traduzidas; só as novas ou alteradas ficam em inglês, listadas em `Am I Nima_Data/ptbr_faltando.txt`. No Windows, apague os arquivos `.orig` (`Am I Nima_Data/data.unity3d.orig`, `StreamingAssets/aa/catalog.json.orig` e o `.bundle.orig` em `StreamingAssets/aa/StandaloneWindows64`), porque são da versão antiga, e rode a instalação de novo. Se aparecer o `ptbr_faltando.txt` (ou, na demo, o `patch.py` reclamar que a quantidade de falas mudou), a tradução precisa ser atualizada para a nova versão.

Achou algo em inglês ou um erro? Abra uma issue.
Am I Nima é © HO! Games. Projeto de fã, sem afiliação.
