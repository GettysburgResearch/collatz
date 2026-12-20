# Prescribe both integer endpoints of adjacent rational starts

**PROPOSED, source-qualified.** Use [Window](WINDOW.md), [Small shifts](SMALLSHIFTS.md), and [PR 239, Products §2][products] with their stated inputs. For the optional clock law use [PR 239, Flow][flow]. Write $D=3^n$. All asymptotic constants below are independent of n.

## 1. A lower bound for arbitrary pairs

Let $x=a/D$ with a sampled uniformly among integers coprime to six in $(0,8D)$. For **each** pair of distinct positive odd integers y,z, the number of such a with
$$
                    \{S^n x,S^n(x+2)\}=\{y,z\}
$$
is of order $3^n/\sqrt n$, allowing constants depending on the pair. This prescribes the **actual** landings, without taking even one more integer step. In particular the comparison includes 1 and any putative positive odd counterexample, with no size or growth restriction on the latter.

More precisely for any symmetric sets $A_n$ off the diagonal, using $K_n$ of Window,
$$
 \liminf_n\left(\sqrt n K_n(A_n)-
                 \frac{(\pi_*\otimes\pi_*)(A_n)}{2\sqrt{2\pi}}\right)\ge0 .    \tag{1}
$$
Compare [Rotation (2)](ROTATION.md), whose direct proof works for a separation by labels. Here A need not be a cut. The upper bound is [Window (1)](WINDOW.md), and the grid has $(8/3)3^n$ points. The positive mass of every prescribed odd integer under **the unit law** uses [Products §2][products]: under the unrestricted stationary mixture choose a first inverse gap g with $2^g y-1$ coprime to three. This event has positive mass by its inverse conditional probability and positivity of the real density at $(2^g y-1)/3$. It selects a unit numerator. Positivity under the unrestricted law alone would not in general justify conditioning.

**Proof of (1).** Use columns $0,2,\dots,2j$ at row zero for any fixed j. Interpolate each rotation by the at most four row steps of [Rotation](ROTATION.md), using rows 0 through 4 in the destination column. With all the five rows in this fixed collection, at most two distinct landings occur outside probability $o_j(1/\sqrt n)$ by [Ties §4](TIES.md) at the common halfway cut. Indeed the prefix comparison and fusion implication of Window §2 apply. On that event, if the two extremes belong to $A_n$, then some adjacent row link realizes exactly the same unordered pair. Thus, with $P_n$ as in Window,
$$
                P_n(2j)\le4j K_n(A_n)+o_j(1/\sqrt n).             \tag{2}
$$
Each address in the bound is uniform. The event of three or more landings admits a diagonal sequence $j=j(n)\to\infty$ so slowly that its probability is $o(1/\sqrt n)$ and $j=o(\sqrt n)$. Use (2) on this sequence and apply [Small shifts (1)](SMALLSHIFTS.md) at $r=2j$. This proves (1). No quantitative uniformity in the three-arm result is needed.

## 2. A prescribed separation of the halving clocks

Let L and L' count the halvings through n odd returns from x and $x+2$, respectively. For any fixed $0\le a_0<b_0<\infty$, in addition to the pair above one can require
$$
                   a_0\sqrt n<|L-L'|\le b_0\sqrt n .
$$
The order of the count is unchanged. The liminf lower bound for the **probability times** $\sqrt n$ is at least
$$
      \frac{\pi_*(y)\pi_*(z)}{\sqrt{2\pi}}
                 \left(e^{-a_0^2/8}-e^{-b_0^2/8}\right).
$$
Indeed decorate each landing at column i by its halving clock minus i. Fusion before the halfway cut preserves both coordinates. In the interpolation, $4X(u)+1$ has the same first odd return as $X(u)$ and takes exactly two extra halvings, precisely compensated by moving two columns. Thus (2) works for the decorated pair with the absolute difference test. Use [Small shifts (2)](SMALLSHIFTS.md) instead of its first assertion. The endpoints of the gap interval have measure zero. This even works for equal prescribed integer marks if the gap interval is bounded away from zero, with the lower constant divided by two in the equal case.

## 3. Arithmetic form and limitation

For odd-return gaps $g_i$ of x put $L_i=\sum_{h=1}^i g_h$, $L_0=0$, and
$$
                 C=\sum_{i=0}^{n-1}3^{n-1-i}2^{L_i}.
$$
Then $2^L S^n x=a+C$. Denote the second word by primes. In the orientation with landings $y,z$ one has
$$
              2^{L'}z-2^L y=C'-C+2\cdot3^n.
$$
The assertions allow exchanging y and z. These are identities with legal positive prefixes, not formal words only. Seeking to exclude the occurrence of a specific pair by these equations without using its later dynamics encounters (1). Conversely, a mechanism giving an ordinary merger from **one** suitable occurrence for each pair $1,z$ would suffice. An identity of the displayed kind does not itself give a merger.

[products]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/angle/PRODUCTS.md
[flow]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/flow/FLOW.md
