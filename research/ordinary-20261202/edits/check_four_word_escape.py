"""Check the complete signed transition table and arbitrary positive switches."""

from fractions import Fraction
import random


WORDS = {
    -5: ("110", 0),
    -25: ("11101110001", 1),
    -37: ("11011100011", 2),
    -41: ("11100011110", 0),
}
EXPONENTS = (-1, 0, 1)


def require(ok, reason):
    if not ok:
        raise ValueError(reason)


def phi(j, x):
    return ((Fraction(x)-10)/3, x-9, 3*x-25)[j]


def trace(x, ticks):
    x = Fraction(x)
    bits = []
    for _ in range(ticks):
        require(x.denominator % 2 == 1, "nonintegral binary reference")
        odd = x.numerator % 2
        bits.append(str(odd))
        x = (3*x+1)/2 if odd else x/2
    return x, "".join(bits)


def source(schedule, h):
    bits = "110" + "".join(WORDS[c][0] for c in schedule)
    # Add one input bit if the current shortcut parity needs to flip.
    raw_source = native = 0
    scale = 1
    for i, b in enumerate(bits):
        if native % 2 != int(b):
            native += scale
            raw_source += 2**i
        if native % 2:
            native = (3*native+1)//2
            scale *= 3
        else:
            native //= 2
    modulus = 2**len(bits)
    residue = ((3**h-raw_source)*pow(modulus,-1,3**(h+1))) % 3**(h+1)
    return raw_source + modulus*(residue + 3**(h+1))


def replay(schedule, h):
    M = source(schedule, h)
    x, initialized = trace(M, 3)
    z, _ = trace((M-9)//2, 2)
    require(M % (3**(h+1)) == 3**h and initialized == "110" and z == phi(0,x),
            "bad positive initialization")
    j = 0
    for c in schedule:
        word, out = WORDS[c]
        x, w = trace(x, len(word))
        z, u = trace(z, len(word))
        require(w == word and z == phi(out,x), "failed positive relation")
        require(u.count("1")-w.count("1") == EXPONENTS[out]-EXPONENTS[j],
                "incorrect cumulative-grade update")
        j = out


def run():
    for c,(word,out) in WORDS.items():
        end, check = trace(c, len(word))
        require(end == c and check == word, "wrong native word")
        for j in range(3):
            end, check = trace(phi(j,c),len(word))
            require(end == phi(out,c), "wrong signed comparison")
            require(check.count("1")+EXPONENTS[j] == word.count("1")+EXPONENTS[out],
                    "wrong signed grade")
    rng = random.Random(5122026)
    cases = [[a,b] for a in WORDS for b in WORDS]
    cases += [[rng.choice(tuple(WORDS)) for _ in range(k)]
              for k in (10, 45, 90) for _ in range(4)]
    for i, word in enumerate(cases):
        replay(word, 1+i%7)
    for x in (13,16,10,11,9):
        require(any(trace(x,n)[0] == 1 for n in range(30)), "bad terminating endpoint")
    print(f"12 signed relations and {len(cases)} CRT-built ordinary schedules verified.")


if __name__ == "__main__":
    run()
