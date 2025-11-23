#!/bin/bash
set -e

# Caminho das chaves (opcional se quiser acesso root por ssh)
KEY_PATH='/vagrant/files'

if [ -f "$KEY_PATH/key" ]; then
  mkdir -p /root/.ssh
  cp $KEY_PATH/key /root/.ssh/id_rsa
  cp $KEY_PATH/key.pub /root/.ssh/id_rsa.pub
  cp $KEY_PATH/key.pub /root/.ssh/authorized_keys
  chmod 400 /root/.ssh/id_rsa*
  cat /root/.ssh/id_rsa.pub >> /home/vagrant/.ssh/authorized_keys
fi

# Garantindo hosts básicos
HOSTS=$(head -n7 /etc/hosts)
echo -e "$HOSTS" > /etc/hosts
echo '10.20.20.100 lab-main.local' >> /etc/hosts

# Detectando distribuição
if [ -f /etc/os-release ]; then
    . /etc/os-release
    DISTRO=$ID
else
    echo "Não foi possível detectar a distribuição."
    exit 1
fi

# Instalação do Docker (apenas Ubuntu/Debian) via script de conveniência
if [[ "$DISTRO" == "ubuntu" || "$DISTRO" == "debian" ]]; then
    echo "[INFO] Instalando Docker via script de conveniência..."
    curl -fsSL https://get.docker.com | bash
    systemctl start docker
    systemctl enable docker
    usermod -aG docker vagrant
else
    echo "[ERRO] Esta box não é Ubuntu/Debian. Abortando."
    exit 1
fi

echo "✅ Provisionamento concluído!"
