// Verify the floor used in Clock.md by first descent on every odd start.
#include <cstdint>
#include <iostream>
#include <limits>

int main() {
    using Word = std::uint64_t;
    constexpr Word limit = Word(1) << 26;
    constexpr Word largest_odd_input = (std::numeric_limits<Word>::max() - 1) / 3;
    unsigned max_steps = 0;
    for (Word start = 3; start < limit; start += 2) {
        Word x = start;
        unsigned steps = 0;
        while (x >= start) {
            if (++steps > 10000) return 1;
            if (x % 2) {
                if (x > largest_odd_input) return 2;
                x = 3 * x + 1;
            }
            x /= 2;
        }
        if (steps > max_steps) max_steps = steps;
    }
    std::cout << "First descent below " << limit << ", odd starts " << limit / 2 - 1
              << ", longest " << max_steps << '\n';
}
