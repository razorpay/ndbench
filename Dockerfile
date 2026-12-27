FROM tomcat:latest@sha256:15840dc67c136328a4b979ae6161566197627b9ffd1a7277cfd958237e014854

COPY . .
RUN ls -ltra
COPY ndbench-web/build/libs/*.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080

CMD ["catalina.sh", "run"]


