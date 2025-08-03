FROM golang:1.22-alpine
WORKDIR /app
COPY . .
RUN go mod init example.com/grpcdemo &&         go get google.golang.org/grpc &&         go get google.golang.org/protobuf &&         go build -o server .
EXPOSE 50051
CMD ["./server"]
