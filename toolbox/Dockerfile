# CyberRange Toolbox
#
# One shared attacker/analysis image used by every lab in this repository.
# Build it once (~10 min, ~1.5 GB) and every lab reuses it:
#
#     docker build -t cyberrange/toolbox:latest ./toolbox
#
# Why a Kali base:
#   Several tools these labs need (gobuster, hashid, steghide, zsteg,
#   aircrack-ng) are packaged in Kali but not in Debian main. We install a
#   *targeted* package list rather than the `kali-linux-default` meta-package,
#   which keeps the image around 1.5 GB instead of 4 GB.

FROM kalilinux/kali-last-release

ENV DEBIAN_FRONTEND=noninteractive \
    LANG=C.UTF-8 \
    LC_ALL=C.UTF-8 \
    TERM=xterm-256color \
    PIP_BREAK_SYSTEM_PACKAGES=1

# Enable non-free repo for unrar and other tools not in main.
RUN sed -i 's/main$/main non-free non-free-firmware/' /etc/apt/sources.list \
 || sed -i 's/main$/main non-free non-free-firmware/' /etc/apt/sources.list.d/*.list 2>/dev/null || true

# wireshark-common asks whether dumpcap should be setuid. These labs analyse
# supplied captures and never need live capture, so answer "no" up front to
# keep the build non-interactive and the image unprivileged.
RUN echo "wireshark-common wireshark-common/install-setuid boolean false" \
      | debconf-set-selections \
 && apt-get update \
 && apt-get install -y --no-install-recommends \
        # --- shell & general ---
        bash \
        ca-certificates \
        curl \
        wget \
        git \
        vim \
        less \
        procps \
        iputils-ping \
        iproute2 \
        tar \
        zip \
        unzip \
        p7zip-full \
        unrar \
        zstd \
        xxd \
        jq \
        file \
        tree \
        # --- network / recon ---
        nmap \
        netcat-openbsd \
        dnsutils \
        gobuster \
        openssl \
        openssh-client \
        whois \
        socat \
        masscan \
        # --- web / HTTP ---
        sqlmap \
        nikto \
        dirb \
        httpie \
        # --- password / hash cracking ---
        hashcat \
        john \
        hydra \
        hashid \
        ocl-icd-libopencl1 \
        # --- forensics / stego / carving ---
        binutils \
        binwalk \
        foremost \
        sleuthkit \
        steghide \
        pngcheck \
        zbar-tools \
        libimage-exiftool-perl \
        poppler-utils \
        tcpdump \
        tshark \
        aircrack-ng \
        # --- languages / build ---
        python3 \
        python3-pip \
        python3-requests \
        ruby \
        ruby-dev \
        gcc \
        make \
        default-jre-headless \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/*

# zsteg (PNG/BMP steganalysis) ships as a gem, not a deb.
RUN gem install --no-document zsteg -v 0.2.13 \
 && rm -rf /root/.gem /var/lib/gems/*/cache

# A friendlier prompt, plus a helper alias set.
RUN printf '%s\n' \
      'export PS1="\[\e[36m\]toolbox\[\e[0m\]:\[\e[33m\]\w\[\e[0m\]\$ "' \
      'alias ll="ls -lah"' \
      'alias ports="ss -tlnp 2>/dev/null || netstat -tlnp"' \
      >> /root/.bashrc

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

WORKDIR /work
ENV DEBIAN_FRONTEND=
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["sleep", "infinity"]
