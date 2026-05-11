#Build:
#run: docker build -t em .
FROM ubuntu:24.04

# COPY internal.pem /usr/local/share/ca-certificates.crt
COPY --from=ghcr.io/astral-sh/uv:0.9.5 /uv /uvx /usr/local/bin/
COPY startSSH.sh /usr/bin/startSSH.sh
# ADD https://netfree.link/dl/unix-ca.sh /home/netfree-unix-ca.sh
# RUN cat /home/netfree-unix-ca.sh | sh
# ENV NODE_EXTRA_CA_CERTS=/etc/ca-bundle.crt
# ENV REQUESTS_CA_BUNDLE=/etc/ca-bundle.crt
# ENV SSL_CERT_FILE=/etc/ca-bundle.crt

ENV TZ=TZ=Asia/Jerusalem
ENV UV_PYTHON_DOWNLOADS=0
ARG DEBIAN_FRONTEND=noninteractive
#for running godot inside docker
#RUN apt-get install -y libxcursor1 libxinerama1 libxi6 libgl1-mesa-glx  libxrandr2
RUN mkdir -p /root/.ssh ; \ 
	apt-get update ; apt upgrade -y ; \ 
	# update-ca-certificates export SSL_CERT_FILE=/usr/local/share/ca-certificates.crt 
	apt-get install -y ca-certificates redis-server net-tools git curl vim sudo  python3 python3-venv openssh-server openssh-client rsync \ 
	tcpdump gedit x11-apps wget gdb gdbserver iputils-ping nano apt-transport-https gnupg  ; \ 
	apt-get update ; apt upgrade -y 
RUN echo which python3: ; \ 
	which python3 ; \ 
	echo python3 --version ; \ 
	python3 --version ; \ 
	echo uv --version ; \ 
	uv --version ; \ 
	mkdir -p /workspace

# Custom packages install (GCSFuse + GCloud utils)
RUN echo 'Custom packages install (GCSFuse + GCloud utils)'  && \
	apt-get update && \
    apt-get install -y lsb-release && \
    curl -fsSL https://packages.cloud.google.com/apt/doc/apt-key.gpg | gpg --dearmor -o /usr/share/keyrings/cloud.google.gpg && \
    curl -fsSL https://packages.cloud.google.com/apt/doc/apt-key.gpg | gpg --dearmor -o /usr/share/keyrings/gcsfuse.gpg && \
    echo "deb [signed-by=/usr/share/keyrings/cloud.google.gpg] https://packages.cloud.google.com/apt cloud-sdk main" > /etc/apt/sources.list.d/google-cloud-sdk.list && \
    export GCSFUSE_REPO=gcsfuse-$(lsb_release -c -s) && \
    echo "deb [signed-by=/usr/share/keyrings/gcsfuse.gpg] http://packages.cloud.google.com/apt $GCSFUSE_REPO main" > /etc/apt/sources.list.d/gcsfuse.list && \
    apt-get update && \
	echo '/usr/share/keyrings/cloud.google.gpg:'  && \
	cat /usr/share/keyrings/cloud.google.gpg  && \
	echo '/usr/share/keyrings/gcsfuse.gpg:' && \
	cat /usr/share/keyrings/gcsfuse.gpg && \
	echo '/etc/apt/sources.list.d/google-cloud-sdk.list:' && \
	cat /etc/apt/sources.list.d/google-cloud-sdk.list && \
	echo "GCSFUSE_REPO: $GCSFUSE_REPO" && \
	echo '/etc/apt/sources.list.d/gcsfuse.list:' && \
	cat /etc/apt/sources.list.d/gcsfuse.list && \
	apt-get install -y google-cloud-cli gcsfuse && \
    rm -rf /var/lib/apt/lists/*

RUN chmod +x /usr/bin/startSSH.sh &&  mkdir -p /run/sshd

# ENV DISPLAY=host.docker.internal:0.0

# EXPOSE 8000

CMD ["/usr/bin/startSSH.sh"]



