FROM tomcat:10.1-jdk17-temurin

COPY lib/mysql-connector-j-26.10.0/mysql-connector-j-26.10.0.jar /usr/local/tomcat/lib/

COPY src/ /tmp/src/

RUN mkdir -p /usr/local/tomcat/webapps/StudentManagementSystem/WEB-INF/classes && \
    find /tmp/src -name "*.java" > /tmp/sources.txt && \
    javac -cp "/usr/local/tomcat/lib/servlet-api.jar:/usr/local/tomcat/lib/mysql-connector-j-26.10.0.jar" \
    -d /usr/local/tomcat/webapps/StudentManagementSystem/WEB-INF/classes @/tmp/sources.txt

COPY web/ /usr/local/tomcat/webapps/StudentManagementSystem/

EXPOSE 8080

CMD ["catalina.sh", "run"]
