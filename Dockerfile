FROM node:24-trixie

EXPOSE 9001

WORKDIR /money-saver

RUN apt-get update && apt-get install pwgen \
    && git config --global url.'https://github.com/'.insteadOf 'git@github.com:' \
    && git clone --recurse-submodules https://github.com/idenisovs/money-saver.git . \
    && cd backend \
    && npm run setup \
    && mkdir -p /var/databases \
    && cp ./finance.db /var/databases/money-saver.db

RUN printf '%s\n' \
    'NODE_ENV=production' \
    'TZ=UTC' \
    'PORT=9001' \
    'HOST=0.0.0.0' \
    'DATABASE=/var/databases/money-saver.db' \
    'LOGGING=info' \
    'MEMCACHED=false' \
    "MEMCACHED_KEY=$(openssl rand -base64 32 | tr -d '\n')" \
    "SESSION_KEY=$(openssl rand -base64 32 | tr -d '\n')" \
    > 'backend/target/.env'

COPY startup.sh /usr/local/bin/startup.sh

RUN chmod +x /usr/local/bin/startup.sh

CMD ["/usr/local/bin/startup.sh"]