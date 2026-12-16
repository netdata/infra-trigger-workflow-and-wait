# ECR Public mirror: Docker Hub auth/rate limits failed action setup on hosted runners
FROM public.ecr.aws/docker/library/alpine:3.25.1

RUN apk update
RUN apk --no-cache add curl jq coreutils

COPY entrypoint.sh /entrypoint.sh

ENTRYPOINT ["sh", "/entrypoint.sh"]
