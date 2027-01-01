FROM ruby:4.0.10-alpine3.24@sha256:9d3416708d4f434a62bf265a865deab75d376cc1d260c71651c9fb8708dbb2e7
COPY Gemfile /root
COPY Gemfile.lock /root
COPY bin/git-pr-release-entrypoint /usr/local/bin/git-pr-release-entrypoint
RUN \
    apk --update add --no-cache git=2.54.1-r0 openssh-client-default=10.3_p1-r2 && \
    apk add --no-cache --virtual .build-deps build-base=0.5-r4 && \
    cd /root && \
    bundle config set --local frozen true && \
    bundle install && \
    apk del .build-deps && \
    chmod +x /usr/local/bin/git-pr-release-entrypoint && \
    mkdir -p /repo
WORKDIR /repo
ENTRYPOINT ["git-pr-release-entrypoint"]
