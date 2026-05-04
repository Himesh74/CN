import heapq

def da(graph, start):
    n = len(graph)
    dist = [float('inf')] * n
    dist[start] = 0

    pq = [(0, 0)]

    while pq:
        d, u = heapq.heappop(pq)

        for v, w in graph[u]:
            if dist[u] + w < dist[v]:
                dist[v] = dist[u] + w
                heapq.heappush(pq, (dist[v], v))

    print("Distance : ")
    for i in range(n):
        print(i, "->", dist[i])

graph = {
    0: [(1, 2)],
    1: [(2, 5), (3, 9)],
    2: [(1, 4), (2, 3)],
    3: []
}

da(graph, 0)
