#include <string>
using namespace std;

struct Cache {
    int pos = 0;
    int next = 0;
    int prev = 0;
};

Cache lru[128];
Cache *pointer = lru;

size_t size = 0;

void evict() {

    if (size == 0) {
        return;
    }

    pointer[size].pos = (size + 1) % sizeof(lru) / sizeof(lru[0]);

    pointer[pointer[size].pos].next = 0;
    pointer[pointer[size].pos].prev = 0;

    size--;

    return;
}

void add(Cache &cache_node) {
    
    if (size == 0) {

       cache_node.pos = size;

       cache_node.next = size + 1;
       cache_node.prev = size;

       pointer[size] = cache_node;
       size++;
    }

    if (size + 1 > sizeof(lru) / sizeof(lru[0])) {
        
        evict();
        cache_node.pos = size;

        cache_node.next = size;
        cache_node.prev = pointer[size - 1].pos;

        pointer[size] = cache_node;

        size++;
    } 

    size++;
    cache_node.pos = size;

    cache_node.next = pointer[size + 1].pos;
    cache_node.prev = pointer[size - 1].pos;
    
    pointer[size] = cache_node;
};
