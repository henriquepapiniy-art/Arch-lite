# Arch-lite

ISO live baseada no Arch Linux, com XFCE, gerada pelo GitHub Actions a partir do perfil oficial `releng` do archiso.

## O que vem

- XFCE com login automático (usuário `arch`, sem senha, com `sudo`)
- NetworkManager, Firefox em português, Mousepad, áudio com PipeWire
- Teclado ABNT2, idioma pt_BR, fuso de São Paulo
- SSH desligado
- `archinstall` para instalar no disco (instala um Arch comum, não uma cópia desta live)

## Gerar e baixar

1. Qualquer mudança nos arquivos do build na `main` gera uma ISO nova. Também dá para rodar em **Actions → Gerar ISO → Run workflow**.
2. Quando terminar, baixe o `.iso` na aba **Releases**.
3. Grave em um pendrive (Ventoy ou Rufus; no Android, EtchDroid) e dê boot com o Secure Boot desativado.

## Personalizar

- `packages.extra`: pacotes a mais, um por linha (só dos repositórios oficiais, sem AUR)
- `overlay/`: arquivos copiados para dentro do sistema
- `build.sh`: serviços, nome da ISO e permissões
