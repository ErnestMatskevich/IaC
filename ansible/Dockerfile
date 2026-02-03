FROM willhallonline/ansible:latest

COPY ansible/ansible_docker_id_rsa /root/.ssh/id_rsa

RUN chmod 600 /root/.ssh/id_rsa

COPY /timezone-server /timezone-server