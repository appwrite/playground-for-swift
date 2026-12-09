FROM swift:6.4.3@sha256:10df901a5bd38aaffcf9e321bf7370b7cba12dc1d7c4e878bc79f3b074b79ca7
WORKDIR /app
COPY Package.swift Package.swift
COPY Package.resolved Package.resolved
RUN swift package resolve
COPY . .
CMD swift run
