FROM ubuntu:latest
LABEL authors="dainnguyen"

ENTRYPOINT ["top", "-b"]