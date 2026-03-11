ARG POLYNOTE_VERSION=0.7.2
ARG SCALA_VERSION=2.12
FROM nam13092003/polynote-local

WORKDIR /opt

USER root

COPY spark-3.5.8-bin-hadoop3 /opt/spark

ENV SPARK_HOME="/opt/spark"
ENV HADOOP_HOME="/opt/hadoop-2.7.7"
ENV PATH="$PATH:$SPARK_HOME/bin:$SPARK_HOME/sbin"

# switch to non-root user
USER ${NB_USER}