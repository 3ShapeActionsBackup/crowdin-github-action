FROM crowdin/cli:5.6.1@sha256:31c1d5173c4553b2cc46bf0e78e9fcf8f9949ebd29859572607361b72b0ddeef

RUN apk --no-cache upgrade openjdk17-jre openjdk17-jre-headless && \
    apk --no-cache add curl git git-lfs jq gnupg su-exec bash

COPY . .
COPY entrypoint.sh /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
