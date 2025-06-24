#base 이미지 선언
FROM rockylinux:8.9

# ps 설치
RUN dnf -y install procps-ng
RUN dnf -y install sudo

#timezone 설정
RUN ln -sf /usr/share/zoneinfo/Asia/Seoul /etc/localtime && dnf install -y tzdata && dnf clean all
ENV TZ=Asia/Seoul

#경로 지정
WORKDIR /

#파일 이동
COPY ../elasticsearch-8.9.0-linux-x86_64.tar.gz /elasticsearch-8.9.0-linux-x86_64.tar.gz

#압축 해제
RUN tar -xvzf elasticsearch-8.9.0-linux-x86_64.tar.gz

#필요 없는 파일 제거
RUN rm elasticsearch-8.9.0-linux-x86_64.tar.gz

#설정 이동
COPY jvm.options /elasticsearch-8.9.0/config/jvm.options
COPY elasticsearch.yml /elasticsearch-8.9.0/config/elasticsearch.yml
COPY entrypoint.sh /elasticsearch-8.9.0/entrypoint.sh

#권한 설정
RUN chmod 755 /elasticsearch-8.9.0/bin/*
RUN chmod 755 /elasticsearch-8.9.0/*.sh

#volume 구성을 위한 기본 복제
RUN mkdir /defaultfile
RUN mkdir /defaultfile/elasticsearch-8.9.0

#기본 데이터 보존용 파일 복제
RUN cp -r /elasticsearch-8.9.0/config /defaultfile/elasticsearch-8.9.0/config

#기본 경로 재지정
WORKDIR /elasticsearch-8.9.0

#ES용 기본 사용자 계정 생성 및 권한 설정
RUN groupadd -r sudo || true
RUN useradd elastic
RUN usermod -aG sudo elastic && echo "elastic ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

RUN chown -R elastic:elastic /elasticsearch-8.9.0

USER elastic

#NORI TOKENIZER를 위한 플러그인 설치
RUN ./bin/elasticsearch-plugin install analysis-nori

# bashrc 설정 추가
RUN echo 'alias ll="ls -alF --color=auto"' >> /home/elastic/.bashrc

CMD ["sh", "-c", "set -e; /elasticsearch-8.9.0/entrypoint.sh"]