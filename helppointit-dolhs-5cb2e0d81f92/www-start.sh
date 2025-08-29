#!/bin/bash
#ansible-playbook -i inventories/prod/prod.yml ./playbooks/digitalocean/create_droplet.yml
# Waiting for digital ocean host.
sleep 60 

#lab01
ansible -i ./inventories/prod/prod.yml mojkomputer -m file -a "path=~/done mode='0644' state=touch"
ansible -i ./inventories/prod/prod.yml mojkomputer -m lineinfile -a "path=~/done state=present line=no"
ansible-playbook -i ./inventories/prod/prod.yml ./playbooks/lab01.yml --limit "client-digitalocean"

#lab02
#ansible-playbook -i ./inventories/dev/dev.yml ./playbooks/lab02.yml --limit "server1,server2"

#lab03
#ansible-playbook -i ./inventories/dev/dev.yml ./playbooks/lab03.yml --limit "server2,server1"