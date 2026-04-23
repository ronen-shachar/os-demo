FROM alpine
RUN apk update \
	&& apk add bash shadow util-linux python3 py3-pip fastfetch file \
	&& useradd -m demo && echo 'demo:demo' | chpasswd
SHELL ["/bin/bash", "-c"]
CMD ["bash"]
