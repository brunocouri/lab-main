# -*- mode: ruby -*-
# vi: set ft=ruby  :

Vagrant.configure("2") do |config|
  # Definindo a VM de laboratório
  config.vm.define "lab-main" do |machine|
    # Box Ubuntu 22.04 LTS
    machine.vm.box = "ubuntu/jammy64"
    machine.vm.hostname = "lab-main.local"
    
    # Rede privada
    machine.vm.network "private_network", ip: "10.20.20.100"

    # Configurações do VirtualBox
    machine.vm.provider "virtualbox" do |vb|
      vb.name = "lab-main"
      vb.memory = 2048
      vb.cpus = 2
    end

    # Provisionamento via script externo
    machine.vm.provision "shell", path: "provision.sh"
    machine.vm.provision "shell", inline: "hostnamectl set-hostname lab-main.local"
  end
end
