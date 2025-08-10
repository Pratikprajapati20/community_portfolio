#Base image (OS)

FROM node:18-alpine

#set work dir for app	

WORKDIR /app

#copy code from host to container

COPY . .

#code build and install 

RUN npm install && npm run build

#Expose the running port number

EXPOSE 3000

#Keep runing app / Serve the app

CMD ["npm", "run", "dev"]
