# Arch Server

Arquivos só do modo servidor. Não ficam na ISO diretamente: o workflow copia esta pasta para `iso/airootfs/usr/share/arch-lite/servidor/` antes de gerar a ISO, e o `finalizar-instalacao` instala cada um no sistema.

- `sshd.conf`: sem login de root por SSH
- `jail.local`: bloqueia quem erra a senha do SSH várias vezes
- `logind.conf`: fechar a tampa não suspende
- `issue`: banner do login
