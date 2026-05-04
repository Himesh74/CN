import socket
s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)

s.sendto(b"Hello", ('localhost', 12355))
print(s.recvfrom(1024)[0].decode())
