import socket
s = socket.socket()
s.connect(('127.1.1.0', 12366))

while True:
        msg = input("Enter message : ")
        if(msg == 'exit'):
                break
        s.send(msg.encode())
        response = s.recv(1024).decode()
        print("Server : ", response)

s.close()
