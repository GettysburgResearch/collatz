"""Exact shape controls for WRAPPED section 3 and ARRIVAL, independent of n."""
from math import isqrt


def require(condition):
    if not condition:
        raise AssertionError("finite check failed")


def count_sums(length, q, prime):
    """Count all integer sum classes, without constructing a quadratic table."""
    cumulative = [0]
    for a in range(length):
        cumulative.append(cumulative[-1] + (a*q)//prime)
    light = total = pairs = 0
    for v in range(2*length-1):
        first, last = max(0, v+1-length), min(v, length-1)
        count = last-first+1
        # A wrap occurs when floor(vq/T)-floor(aq/T)-floor((v-a)q/T)=1.
        wraps = count*((v*q)//prime) - 2*(cumulative[last+1]-cumulative[first])
        require(0 <= wraps <= count)
        for amount in (wraps, count-wraps):
            total += amount > 0
            light += 0 < amount <= length//10**6
            pairs += amount
    require(pairs == length**2)
    return light, total


def check_shapes():
    prime = 2**31-1
    require(all(prime % k for k in range(2, isqrt(prime)+1)))
    length = 10**6
    for q in ((prime+1999)//2000, prime//1347, prime//1000):
        require(1000*q <= prime <= 2000*q)
        light, total = count_sums(length, q, prime)
        require(100*light < 22*length)
        print("q, light classes, total classes", q, light, total)


def check_arrivals():
    count = 0
    for start in range(1, 20000, 2):
        y = 3*start+1
        depth = (y & -y).bit_length()-1
        odd = y >> depth
        if odd == 1:
            continue
        require(odd % 3 != 0)
        values = [start]
        for _ in range(depth+1):
            x = values[-1]
            values.append((3*x+1)//2 if x % 2 else x//2)
        require(values[depth] == odd)
        require(all(e % odd == 0 for e in values[1:-1]))
        require((2*values[-1]-1) % odd == 0 and (3*start+1) % odd == 0)
        for side in range(2, depth+2):
            first = depth+1-(side-1)
            require(all(values[first+j] % odd == 0 for j in range(side-1)))
            require(values[first+side-1] % odd != 0)
            count += 1
    print("arrival planes", count)


if __name__ == "__main__":
    check_shapes()
    check_arrivals()
