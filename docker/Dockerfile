#base 이미지 선언
FROM rockylinux:8.9

# ps 설치
RUN dnf -y install procps-ng

#timezone 설정
RUN ln -sf /usr/share/zoneinfo/Asia/Seoul /etc/localtime && dnf install -y tzdata && dnf clean all
ENV TZ=Asia/Seoul

#경로 지정
WORKDIR /

#파일 이동
COPY ../elasticsearch-8.9.0-linux-x86_64.tar.gz /elasticsearch-8.9.0-linux-x86_64.tar.gz

#압축 해제
RUN tar -xvzf elasticsearch-8.9.0-linux-x86_64.tar.gz

#설정 이동
COPY jvm.options /elasticsearch-8.9.0/config/jvm.options
COPY elasticsearch.yml /elasticsearch-8.9.0/config/elasticsearch.yml
COPY entrypoint.sh /elasticsearch-8.9.0/entrypoint.sh

#권한 설정
RUN chmod 755 /elasticsearch-8.9.0/bin/*
RUN chmod 755 /elasticsearch-8.9.0/*.sh

#volume 구성을 위한 기본 복제
RUN mkdir /defaultfile

#기본 데이터 보존용 파일 복제
RUN cp -r /elasticsearch-8.9.0 /defaultfile/elasticsearch-8.9.0

RUN chown -R elastic:elastic /elasticsearch-8.9.0
RUN chown -R elastic:elastic /defaultfile

WORKDIR /elasticsearch

CMD ["sh", "-c", "set -e;ES_JAVA_OPTS=\"-Des.allow.root=true\" /elasticsearch-8.9.0/entrypoint.sh"]