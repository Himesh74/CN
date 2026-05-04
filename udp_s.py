import socket
s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
s.bind(('localhost', 12355))

print("UDP server Listening !!")

while True:
        data, addr = s.recvfrom(1024)
        print("Data Received : ", data.decode())
        s.sendto(b"Working !!", addr)
        break
