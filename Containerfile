FROM quay.io/argoproj/argocd:v3.6.4@sha256:49f36ec5292e8009ef43e6404bdc123d59c0d52f992f9a6c9ec85e011a735121

# Switch to root for the ability to perform install
USER root

COPY --chmod=0755 install.sh /tmp/install.sh
COPY git.sh /tmp/git.sh

RUN /tmp/install.sh

# Switch back to non-root user
USER $ARGOCD_USER_ID
