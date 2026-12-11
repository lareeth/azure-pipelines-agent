FROM rockylinux/rockylinux:10

ARG TARGETARCH

RUN echo "tsflags=nodocs" >> /etc/dnf/dnf.conf

RUN dnf update -y && \
    dnf clean all && \
    rm -rf /var/cache/yum

RUN dnf install -y epel-release && \
	rpm --import https://packages.microsoft.com/rhel/10/prod/repodata/repomd.xml.key && \
    dnf install -y https://packages.microsoft.com/config/rhel/10/packages-microsoft-prod.rpm && \
	dnf install -y https://rpms.remirepo.net/enterprise/remi-release-10.rpm && \
    dnf clean all && \
    rm -rf /var/cache/yum

RUN dnf install -y \
        python3 \
		python3-pip \
        ca-certificates \
        wget \
        git \
        iputils \
        jq \
		openssl \
		glibc \
		gcc \
	azure-cli && \
    dnf clean all && \
    rm -rf /var/cache/yum

RUN dnf install -y \
		podman \
		podman-docker && \
    dnf clean all && \
    rm -rf /var/cache/yum

RUN dnf install -y --disablerepo=packages-microsoft-com-prod \
        dotnet-sdk-8.0 \
		dotnet-sdk-10.0 && \
    dnf clean all && \
    rm -rf /var/cache/yum

RUN curl -o /usr/bin/composer https://getcomposer.org/download/latest-stable/composer.phar && \
    chmod 0755 /usr/bin/composer

RUN dnf install -y \
		php83 \
		php83-php-curl \
		php83-php-bcmath \
		php83-php-xml \
		php83-php-zip \
		php83-php-mbstring \
		php83-php-pear \
		php83-php-json \
		php83-php-pdo \
		php83-php-pecl-xdebug \
		php83-php-gd \
		php83-php-imagick \
		php83-php-pgsql \
		php83-php-mysqlnd && \
    dnf clean all && \
    rm -rf /var/cache/yum

RUN dnf install -y \
		php84 \
		php84-php-curl \
		php84-php-bcmath \
		php84-php-xml \
		php84-php-zip \
		php84-php-mbstring \
		php84-php-pear \
		php84-php-json \
		php84-php-pdo \
		php84-php-pecl-xdebug \
		php84-php-gd \
		php84-php-imagick \
		php84-php-pgsql \
		php84-php-mysqlnd && \
    dnf clean all && \
    rm -rf /var/cache/yum

RUN curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/$TARGETARCH/kubectl" && \
	install kubectl /usr/bin/kubectl && \
	rm -rf kubectl

RUN curl -fsSL -o get_helm.sh https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 && \
	HELM_INSTALL_DIR=/usr/bin sh ./get_helm.sh && \
	rm -rf get_helm.sh

WORKDIR /azp

COPY ./start.sh .
RUN chmod +x start.sh

ENTRYPOINT [ "./start.sh" ]
