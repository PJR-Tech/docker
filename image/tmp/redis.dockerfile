# This is the base OCI image used for this Dockerfile execution.
FROM sloopstash/amazon-linux-2:v1.1.1

# Install system packages and redis depencey package
RUN yum install tcl

# download Redis from offical repositary
 RUN wget http://download.redis.io/releases/redis-7.2.1.tar.gz -P /tmp

# Extract from zip file
tar xvzf /tmp/redis-7.2.1.tar.gz -C /tmp

# Compile Redis from source code.
WORKDIR /tmp/redis-7.2.1
RUN set -x \
  && make distclean \
  && make \
  && make install

