// Exact first-drop check for Raw.md. Standard C++17.
#include <cstdint>
#include <iostream>
#include <limits>

int main() {
    using U = std::uint64_t;
    unsigned longest = 0;
    for (U x = 3; x < (U(1) << 26); x += 2) {
        U y = x;
        unsigned t = 0;
        while (y >= x) {
            if (++t > 10000) return 1;
            if (y & 1) {
                if (y > (std::numeric_limits<U>::max()-1)/3) return 2;
                y = (3*y+1)/2;
            } else {
                y /= 2;
            }
        }
        if (t > longest) longest = t;
    }
    std::cout << "First drop checked below 2^26; longest segment " << longest << "\n";
}
