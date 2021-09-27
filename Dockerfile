FROM          node
RUN           mkdir /app
RUN           useradd -d /app roboshop
RUN           chown roboshop:roboshop -R /app
USER          roboshop
WORKDIR       /app
COPY          package.json .
COPY          server.js .
RUN           npm install
CMD           ["node", "server.js"]
