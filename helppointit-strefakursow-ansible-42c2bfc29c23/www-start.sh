#!/bin/bash
ansible-playbook -i inventories/prod/prod.yml ./playbooks/digitalocean/create_droplet.yml
sleep 5
ansible-playbook -u root -i inventories/prod/prod.yml ./playbooks/management/defaults_users.yml --limit "www-digitalocean-strafa"
sleep 5
ansible-playbook -i inventories/prod/prod.yml ./playbooks/x86/docker/docker_and_compose.yml --limit "www-digitalocean-strafa"
sleep 5
ansible-playbook -i inventories/prod/prod.yml ./playbooks/digitalocean/wwwstart.yml --limit "www-digitalocean-strafa"
