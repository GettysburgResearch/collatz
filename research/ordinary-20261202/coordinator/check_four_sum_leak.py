"""Construct eight true positive paths through a four-sum leak above 256/81."""

from fractions import Fraction as F

# Number of doubled labels among four positive and four negative columns.
COUNTS = [(int(x[0]), int(x[1])) for x in
          "02 10 44 01 01 04 01 44 04 44 00 03 44 03 44 03 00 03 02 44 02 44 02 04 44 01 44 01 04 14 00".split()]


PAST = [(int(x[0]), int(x[1])) for x in
        "00 40 42 20 44 01 44 30 01 44 01 44 30 01 44 01 44 30 30 31 10 44 02 44 20 10 44 02 44 20 30 32 30 44 03 44 10 30 44 03 44 10 30 40 20 44 40 44 01 01 44 40 44 30 00".split()]


def require(value, why):
    if not value:
        raise ArithmeticError(why)


def fractional(x):
    return x - x.numerator // x.denominator


def case(right, extra_past):
    start = -len(PAST)-extra_past
    length = right-start
    low, high = F(584962500721, 10**12), F(584962500722, 10**12)
    # These are consequences of the rational log bounds used by the existing rotation audit.
    import check_beyond_four as rotation
    require(low < rotation.four.LOG_LOW-1 < rotation.four.LOG_HIGH-1 < high, "rotation")
    v = F(1, 100000)
    tags, windings = [], []
    for t in range(start, right+1):
        alpha = (low+high)/2
        phi = fractional((t-4)*alpha+2*v)
        if -len(PAST) <= t < 0:
            counts = PAST[t+len(PAST)]
        elif 0 <= t < len(COUNTS):
            counts = COUNTS[t]
        else:
            counts = (0,0) if phi < F(1,2) else (4,4)
        tags.append([1+(j<c) for c in counts for j in range(4)])
        windings.append(1 + int(phi+alpha >= 1))
        if -len(PAST) <= t < len(COUNTS):
            # Check all sufficiently small v, including arbitrary 0<v<=1/10000.
            for a in (low, high):
                nominal = fractional((t-4)*a)
                require(nominal+F(2,10000)<1,"stable phase")
                if any(c<4 for c in counts) and t!=0:
                    require(nominal+F(2,10000)<3-4*a,"upper grade")
                if any(c>0 for c in counts) and t!=4:
                    require(nominal>F(1,10000),"lower grade")
                require(int(nominal+a>=1)==int(nominal+a+F(2,10000)>=1),
                        "winding interval")
    carry = 0
    for t in range(length):
        d = sum(tags[t][:4])-sum(tags[t][4:])
        for a,b in zip(tags[t],tags[t+1]):
            require(windings[t] == 2 or b>=a,"native parity")
        carry, remainder = divmod(3*carry+d, 2**windings[t])
        require(not remainder, "signed carry")
        date = start+t+1
        if date == 0:
            require(carry == 18, "central leak")
        if date <= -55 or date >= 30:
            require(carry == 0, "matching tail")

    # Determine final ray labels modulo 3^length from the eight native words.
    mod = 3**length
    residues = [0]*8
    for t in range(length):
        inv = pow(2**windings[t],-1,mod)
        residues = [((3*r+c)*inv)%mod for r,c in zip(residues,tags[t])]
    residues = [r+mod*((c-r)*pow(mod,-1,4)%4) for r,c in zip(residues,tags[-1])]
    modulus = 4*mod
    offsets = [r+modulus*2**(2*i) for i,r in enumerate(residues[:7])]
    offsets.append(sum(offsets[:4])-sum(offsets[4:]))
    require((offsets[-1]-residues[-1])%modulus==0 and len(set(offsets))==8, "terminal CRT")
    labels = [z+modulus*2**(4*length+30) for z in offsets]
    odd_sites = [z//c for z,c in zip(labels,tags[-1])]
    for t in range(length-1,-1,-1):
        before=[]
        for j,(z,c) in enumerate(zip(labels,tags[t])):
            prev,rem=divmod(2**windings[t]*z-c,3)
            x=prev//c
            require(not rem and prev>0 and prev%c==0 and x%2==1,"positive odd site")
            actual=3*x+1
            actual//=actual&-actual
            require(actual==z//tags[t+1][j],"true accelerated odd transition")
            odd_sites.append(x)
            before.append(prev)
        labels=before
        if t+start == 0:
            require(sum(labels[:4])-sum(labels[4:])==18, "physical leak")
    require(sum(labels[:4])==sum(labels[4:]), "initial physical equality")
    require(F(max(odd_sites),min(odd_sites)) < F(256,81)+F(1,10000), "true physical width")


if __name__ == "__main__":
    for depth, extra in ((30,0),(80,30),(200,80)):
        case(depth, extra)
    print("Eight true paths with matching sums on both sides at three horizons.")
