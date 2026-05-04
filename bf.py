def bf(vertices, edges, source):
    dist = [float('inf')] * vertices
    dist[source] = 0

    for _ in range(vertices - 1):
        for u, v, w in edges:
            if dist[u] != float('inf') and dist[u] + w < dist[v]:
                dist[v] = dist[u] + w
        
    for u, v, w in edges:
        if dist[u] != float('inf') and dist[u] + w < dist[v]:
            print("Infinite")
            return

    print("Distance : ")
    for i in range(vertices):
        print(i, "->", dist[i])

edges = [
    (0, 1, -1),
    (0, 2, 2),
    (1, 2, 1),
    (1, 3, 5),
    (3, 2, -4)
]

bf(4, edges, 0)
