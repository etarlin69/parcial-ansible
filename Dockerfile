FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt update && apt install -y openssh-server python3 sudo nginx
RUN useradd -ms /bin/bash ansible && echo 'ansible:ansible' | chpasswd && adduser ansible sudo
RUN mkdir /var/run/sshd
RUN sed -i 's/#*PasswordAuthentication .*/PasswordAuthentication yes/' /etc/ssh/sshd_config || true
EXPOSE 22 80
CMD ["/usr/sbin/sshd", "-D"]
