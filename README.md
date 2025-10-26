#### Buat setup

```
-- buat file Dockerfile
-- buat file main.go
-- buat .dockerignore

-- build image
docker build -t go-hello-1mb .
docker run -d -p 8080:8080 go-hello-1mb

-- periksa ukuran
docker images go-hello-1mb
```
