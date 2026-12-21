# First descent after the available input bits run out

**Proposed result.** Let $T(2x)=x,\ T(2x+1)=3x+2$. For an ordinary positive $n$-bit input put $\tau=\min\{j>0:T^j(X)<X\}$, with infinity allowed. Consider the following promise. All times here count shortcuts, and comparisons with real numbers have their ordinary meaning.

| Case | First strict descent | Height at $J=\lfloor1.18n\rfloor$ |
|---|---|---|
| Early | $1.08n<\tau<1.16n$ | $T^J(X)<2^{-n/200}X$ |
| Late | $1.22n<\tau<1.46n$ | $T^J(X)>2^{n/200}X$ |

For every sufficiently large $n$, the problem contains an inner-product matrix with exponentially many orthogonal rows on a cut between consecutive binary digits. In particular:

* Any real polynomial in the digits that merely has the correct strict **sign** on the promise needs degree $\Omega(n)$ and $2^{\Omega(n)}$ monomials. There is no margin condition.
* The problem requires $\Omega(n)$ classical or quantum bit queries, and $\Omega(n)$ randomized or entanglement-assisted quantum communication across that cut, with bounded error. One two-way sequential head with $S$ bits of workspace requires time $\Omega(n^2/(S+1))$.
* Independently of the communication argument, the same promise is NC¹-hard under nonuniform TC⁰ reductions. With the proposed [polynomial-width switch construction](../programs/PHYSICAL.md) it is **L-hard** under those reductions.

Here **both outcomes have finite first descent**, and every time through $1.08n$ is strictly above the launch. The decision by $J$ and even a coarse comparison of $T^J(X)$ to $X$ distinguish the cases. This answers a limitation of encoding the answer directly into the first $n$ parities. The construction still puts the information into the initial conditions. It does not require a predictor to follow the long path sequentially.

The arithmetic input is [CUT, sections 1–2](CUT.md), using the $p$-adic Subspace Theorem. Its role here is to supply **many continuations** at an input length that no longer lets us prescribe the continuation. The construction is nonuniform, with an ineffective asymptotic threshold.

## 1. Leave a surplus at the input horizon

Use $\lambda=\log_2 3$ and set
$$
 t=n-1,\quad h=\lfloor n/25\rfloor,\quad k=t-h,\quad
 L=\lfloor 23n/50\rfloor,\quad H=h+L,\quad
 S=\lceil (t+n/40)/\lambda\rceil .
$$
The cut is after the $k$ low digits. In this note $S$ in formulas for multipliers counts odd departures. A program occupies the next $h$ steps. Its setting prescribes one residue $a\bmod 2^h$ at the cut. For fixed $u$ in $[0,h]$ require the following.

1. The early setting has $u$ odd departures throughout the $h$ steps. The late setting has $u+e$ with $.018n\le e\le h$. The assignment may vary with the Boolean instance.
2. For both settings, every prefix of the program can be reached without falling below $X$. We verify this below for each implementation.

Put $s=S-u$ and $D=2\lfloor(1-10^{-5})H/2\rfloor$. Use the low words from CUT with $s$ odd departures in $k$ steps and a final Dyck block of length $D$. Thus their parities are
$$
       1^{s-D/2}0^{k-s-D/2}w .
$$
The two run lengths are positive since $.60n<s<.65n$, $k=.96n+O(1)$ and $D\le n/2$. Every positive prefix through the cut has multiplier greater than one, by the suffix argument of CUT and the final multiplier $3^s/2^k\ge 2^{n/40+h-\lambda u}$. Even at $u=h$ the exponent grows linearly, since $(\lambda-1)/25<1/40$.

Write $a_w$ for the low digits, $r_w=T^k(a_w)$. We have $2H\le\lambda s\le12H$ **provided** $u\le.015n$ for large $n$, which we require from here on and check in both applications. Indeed $\lambda s\ge1.025n-1-.015\lambda n>n$. By CUT with $H$ in place of its modulus exponent, all $r_w$ are distinct modulo $2^H$. There are at least
$$
             2^{H-10^{-5}H-O(\log n)}                              \tag{1}
$$
of them. A choice of $q\in[2^h,2^{h+1})$ gives $X=a_w+2^kq$ of exactly $n$ bits, with cut state $r_w+3^s q$. We will set this state congruent to $a\bmod 2^h$.

## 2. The extra digits are available statistically

At fixed $a$, call the extension of the cut state to $H$ bits good if the following $L$ steps **after** step $t$ have odd counts $Q'_j$ satisfying
$$
                      |Q'_j-j/2|\le n/300\quad(1\le j\le L).       \tag{2}
$$
As the upper $L$ digits of a lift of $a$ run through all possibilities, the state after the program runs through all residues modulo $2^L$. The slope on the upper digits is the odd number $3^{Q_h(a)}$. The parity bijection then gives every length-$L$ parity word once. The number of bad lifts is at most
$$
    2^L\,2L\exp(-2(n/300)^2/L)\le 2^{L-.000065 n}                \tag{3}
$$
for sufficiently large $n$, by the two-sided Hoeffding bound and a union over $j$. Here $2/(300^2\cdot .46\ln 2)>.000069$. There is no assumption of independence in the actual orbit after the input horizon.

For a good lift the base-two logarithm of the multiplier at $t+j$ is
$$
        B+\lambda e'-(1-\lambda/2)j+E_j,\qquad
        B=\lambda S-t\in[n/40,n/40+\lambda),\quad
        |E_j|\le \lambda n/300,                                  \tag{4}
$$
where $e'=0$ in the early case and $e'=e$ otherwise. All additive contributions are nonnegative and together at most $(3/2)^{t+L}<2^{.86n}$, negligible even compared with $2^{-n/200}X$.

For explicit checks use $1.5849<\lambda<1.5850$. Ignoring $O(1)$ rounding in the logarithms, the following bounds follow directly from (4). The entries are normalized by $n$.

| Date $t+j$ | Bound on the log multiplier divided by $n$ |
|---|---|
| Every $0\le j\le .08n+2$ | Early lower bound $.025-.20755\cdot .08-1.585/300>.003$ |
| $j=\lfloor .16n\rfloor$ | Early upper bound $.025-.20750\cdot .16+1.585/300<-.002$ |
| Every $0\le j\le .22n+2$ | Late lower bound $.025+1.5849\cdot .018-.20755\cdot .22-1.585/300>.002$ |
| $j=L$ | Late upper bound $.025+1.585\cdot .04-.20750\cdot .46+1.585/300<-.001$ |
| $t+j=J$ | Early upper bound below $-.007$ and late lower bound above $.010$ |

The additive correction and rounding preserve all claimed strict comparisons at large $n$. In the two implementations the program stays strictly above the start, which completes the proof of the promise for each good lift.

## 3. A separated encoding for inner product

Take $d=\lfloor h/(2\cdot13\cdot59)\rfloor$, $m=13d$, $u=34m\le.015n$, and $p=h-59m\ge h/2$. Use [CUT §3](CUT.md#3-put-an-inner-product-across-the-cut) with its terminal anchor $-1$. For inner product one the last $p$ departures are even. For inner product zero they are odd, so $e=p\ge.018n$. Throughout the program every intermediate multiplier is at least $2^{B+p-25}$ inside a switch block and at least $2^B$ on the final tail, by the same block contraction as in CUT. The cut residue is $a=f(x)+g(y)\bmod2^h$ for the local input strings $x,y$.

First group (1) into fibers by $r_w\bmod2^h$. Discard fibers of size less than $2^{L-.000006 n}$. This loses at most $2^{H-.000006n}$ elements, negligible since $10^{-5}H\le.000005n$. There are at least $2^{h-.000005n-O(\log n)}$ surviving fibers. As in CUT average over $c\bmod2^h$ to retain at least $2^{d-.000005n-O(\log n)}$ rows for which $f(x)+c$ is a surviving fiber. Take Bob's high word
$$
                 q_y=2^h+(3^{-s}(g(y)-c)\bmod2^h).
$$
Within the chosen fiber for each $x$, and for each fixed $y$, the lifted cut residues $r_w+3^s q_y$ are distinct modulo $2^H$. By (3) at most $2^{L-.000065n}$ are bad for this $y$. The union over all $2^d$ columns is still smaller than the fiber, as $d<.000027n$. We can therefore choose **one** $w$ for this Alice row that works for every Bob column. After the choices, we may fix a spacer of $\lfloor d/4\rfloor$ top bits on the low side by pigeonholing, leaving at least $2^{d/2}$ rows for large $n$ since $d/n\to1/38350$.

These are genuine digit concatenations. The communication and sequential bounds follow from orthogonality as in [CUT §5](CUT.md#5-the-rank-and-communication-bounds). The sign strengthening is given in §5 below.

## 4. A single low word for an entire logspace reduction

For a source length $a_0$ choose $n$ polynomially large so $a_0\le.00002n$ and $m\le.001n$ for the length $m$ of the fixed middle program in [REDUCTION §3](../programs/REDUCTION.md#3-convert-the-answer-into-many-forced-parities). Set $p=h-m\ge32m$ for large lengths. The cut residue $a$ is that note's $Y_*$ with the present $p$. The early program has $u\le m$ odd departures, then $p$ halvings. The late one has at least $(p-2m)/2\ge.018n$ extra odds from the signed readout, even ignoring the exponent difference. Throughout the program even $h$ consecutive halvings would leave the multiplier at least $2^{B-\lambda u}>1$. The residue $a$ is computed from the source bits by the stated nonuniform TC⁰ operations.

For **each** candidate $w$ and every instance with residue $a$, choose
$$
              q=2^h+(3^{-s}(a-r_w)\bmod2^h).
$$
For fixed $a$ split candidates by $r_w\bmod2^h$, so $q$ is fixed within each class. By distinctness modulo $2^H$ and (3), at most $2^h 2^{L-.000065n}$ candidates fail for that instance. Summing over at most $2^{.00002n}$ instances leaves an exponentially small fraction of (1). One fixed $w$ therefore works for the **entire source length**. Its $a_w,r_w$ are polynomial advice. The remaining computation of $q$ and the digit concatenation take nonuniform TC⁰. The three finite rows and the NC¹ construction in [the starting note](../descent/Collatz_first_descent.md) give the corresponding result without the polynomial-width switch lemma, using the constant-width specialization of REDUCTION §2.

There is also a randomized way to choose that part of the advice. Uniform balanced words conditioned on the Dyck condition have exactly the desired distribution. Rejection sampling from uniform balanced words has expected $D/2+1$ trials, and the probability of choosing a word that fails on even one instance of the given length tends to zero exponentially. This is an existence and sampling statement, with no efficient certificate for success on all those instances.

## 5. A sign lower bound with no approximation hypothesis

Let $M$ be the remaining $R$ rows of the order-$P=2^d$ sign matrix of inner product. Retain a power of two many rows, losing at most a factor two. Repeat each row $P/R$ times. The resulting square matrix has spectral norm $P/\sqrt R$ by row orthogonality before repetition. [Forster's spectral bound](https://doi.org/10.1016/S0022-0000(02)00019-3) gives sign rank at least $\sqrt R$. Repeating rows of any strict-sign representation cannot increase its rank, so the same lower bound holds before repetition.

Each real monomial in the ordinary input bits restricts to rank one or zero. Thus a strict-sign polynomial must use at least $\sqrt R$ monomials, even after multilinearization. Since $\log R=\Omega(n)$ and the number of multilinear monomials of degree at most $a$ is $\sum_{j\le a}\binom nj$, its degree must be linear. The usual expected-sign argument also rules out sublinear bit queries with **any** pointwise success strictly above one half, including in the quantum query model with arbitrary input-independent operations.

The same argument applies to the rectangular matrix in CUT. It also applies to [the single parity bit](IP.md) by splitting the columns according to the two-bit message and summing four masked rank-one terms per monomial before using Forster on the full square inner-product matrix.

This degree bound concerns a single real polynomial in the input digits. It does not bound the depth of nested threshold circuits or establish sequential irreducibility of the trajectory.

## 6. Finite common-advice example

Run `python3 -B space/check_after.py`. On $n=38400$, $J=45312$, one common low word supports all four settings of a one-bit inner product. The high word in this test depends on both bits, as allowed by the common-advice construction. Direct first drops for $(0,0),(0,1),(1,0),(1,1)$ are respectively 48,475, 48,996, 48,605 and 43,035. The script verifies (2) at every tail date, verifies the height inequalities directly, and uses no orbit heuristic. It does not test a large polynomial-width compiler or certify the asymptotic separation theorem.
