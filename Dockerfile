
FROM gcc:latest

WORKDIR /app

COPY . .

RUN g++ -std=c++17 -O2 \
    main.cpp navigation.cpp queue.cpp category.cpp time_limit.cpp \
    -o browser_server

EXPOSE 8080

CMD ["./browser_server"]
