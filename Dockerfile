FROM scratch
COPY prepared.txt /prepared.txt
COPY dist/ /app/
USER 65534
