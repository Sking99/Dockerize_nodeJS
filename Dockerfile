FROM node

WORKDIR /Developer/NodeJS/app-from-github

RUN apt-get update && apt-get install -y git

RUN git clone https://github.com/Sking99/Dockerize_nodeJS.git .

ENV PORT=3000
# EXPOSE 3000

RUN npm ci

CMD ["npm", "start"]

# docker build -t app-from-github .     
# docker run -it --init -p 3001:3000 app-from-github:latest
# # docker run -it --init --publish 3001:3000 app-from-github:latest