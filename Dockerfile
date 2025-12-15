FROM apache/spark:4.0.1-scala2.13-java17-python3-r-ubuntu

USER root

ENV SPARK_HOME=/opt/spark
ENV PATH=$SPARK_HOME/bin:$PATH
ENV PYSPARK_PYTHON=python3

RUN apt-get update && \
    apt-get install -y python3-pip && \
    pip3 install numpy pandas scipy && \
    rm -rf /var/lib/apt/lists/*

USER 185

EXPOSE 7077 8080 8081

CMD if [ "$SPARK_MODE" = "master" ]; then \
      /opt/spark/sbin/start-master.sh -h spark-master && tail -f /opt/spark/logs/*master*.out; \
    else \
      /opt/spark/sbin/start-worker.sh spark://192.168.80.207:7077 && tail -f /opt/spark/logs/*worker*.out; \
    fi
