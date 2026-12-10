FROM node:24
COPY . .
RUN npm install
RUN npm run build
EXPOSE 5173
CMD ["npm", "start"]
