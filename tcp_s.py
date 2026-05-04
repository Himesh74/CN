import socket
s = socket.socket()
s.bind(('127.1.1.0', 12366))
s.listen(1)

print("Server Started...")
c, addr = s.accept()

while True:
        data = c.recv(1024).decode()
        if not data or data == 'exit':
                break

        print("Client : ", data)

        reply = "Received : " + data
        c.send(reply.encode())

c.close()
