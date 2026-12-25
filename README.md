# Brave Origin para Windows (via Políticas Corporativas)

Este pacote aplica as políticas oficiais do Brave e do Chromium no Registro do Windows (`HKLM\SOFTWARE\Policies\BraveSoftware\Brave`) para deixar o Brave padrão limpo e equivalente ao **Brave Origin** — removendo IA, cripto, VPN, notícias, Tor, extras e telemetria, mantendo o **Brave Shields** intacto.

As configurações sobrevivem às atualizações do navegador.

---

## Conteúdo do pacote

- `brave-origin.ps1` — Script PowerShell para aplicar ou reverter as políticas.
- `brave-origin.reg` — Arquivo de registro para aplicar com duplo clique (sem usar terminal).
- `brave-origin-reverter.reg` — Arquivo de registro para desfazer todas as alterações com duplo clique.
- `README.md` — Este guia de uso.

---

## Como aplicar

Extraia todos os arquivos do `.zip` para uma pasta antes de executar e escolha **um** dos dois métodos abaixo.

### Método 1 — Duplo clique (mais rápido)

1. Dê duplo clique no arquivo **`brave-origin.reg`**.
2. Confirme o aviso de controle de conta (Administrador) e clique em **Sim** para adicionar as chaves ao Registro.
3. Reinicie o Brave (ou digite `brave://restart` na barra de endereços).

### Método 2 — PowerShell

1. Abra o menu Iniciar, procure por **PowerShell**, clique com o botão direito e escolha **Executar como Administrador**.
2. Navegue até a pasta onde extraiu os arquivos:
   ```powershell
   cd "C:\caminho\para\a\pasta"
   ```
3. Libere a execução apenas para a sessão atual e execute o script:
   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   .\brave-origin.ps1
   ```
4. Reinicie o Brave (`brave://restart`).

---

## Como conferir se funcionou

1. Abra o Brave e acesse **`brave://policy`** na barra de endereços.
2. As **20 políticas** devem aparecer listadas com o status **OK**.

> **Nota:** É normal passar a ver o aviso *"Gerenciado pela sua organização"* nas configurações do navegador. Esse é o comportamento padrão do Chromium sempre que políticas locais estão configuradas no Registro do Windows.

---

## Ajustes visuais opcionais (no próprio navegador)

- **Nova Aba:** clique em **Personalizar** (canto inferior direito) para ocultar imagens patrocinadas e widgets que não usa.
- **Brave Shields:** em **Configurações → Shields**, defina **Bloquear rastreadores e anúncios** como **Agressivo**.

---

## Como reverter tudo

Escolha um dos métodos abaixo e reinicie o Brave (`brave://restart`):

- **Duplo clique:** execute **`brave-origin-reverter.reg`** e confirme.
- **PowerShell (como Administrador):**
  ```powershell
  .\brave-origin.ps1 -Revert
  ```
