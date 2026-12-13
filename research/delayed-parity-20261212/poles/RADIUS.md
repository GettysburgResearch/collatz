# What continuation through one real point would imply

**PROPOSED written results.** Use the positive shortcut
$T(2u)=u$, $T(2u+1)=3u+2$ and the positive odd map S as
in [BOUNDARY](BOUNDARY.md). All logarithms here are natural.
We study a family of **positive** series using only the
marginal ternary distribution of the words. At any one
parameter $q>1$, holomorphic continuation through 1 would
give a uniform logarithmic bound for reaching a finite set
of cycles. In that case the radii for q just above one are
forced to follow an explicit function.

The continuation equivalence and the rate in §2 are
elementary. The explicit formula near one and the path laws
in §§3–5 assume the two-sided strict count of
[PRESSURE (1)–(4)](../renewal/PRESSURE.md), including its
research inputs. Neither continuation through one nor the
uniform delay bound is established here.

## 1. A trit series

For real $q>1$, take iid gaps with probabilities
$(2^q-1)2^{-qg}$, $g\ge1$. Let $s_j$ be their partial
sums and $Z_k=\sum_{j=1}^k3^{j-1}2^{-s_j}\bmod3^k$.
Define
$$
 U_k(q)=\left(\frac{3^q}{2^q-1}\right)^k
    \mathbb E_q\sum_{\substack{y>0\ \mathrm{odd}\\ y\equiv Z_k\ (3^k)}}
              y^{-q},\qquad
    \mathcal U_q(z)=\sum_{k\ge0}U_k(q)z^k ,
$$
where $Z_0=0\bmod 1$. Write $R(q)$ for the radius of convergence.
The reversal in BOUNDARY (5) gives
$$
 U_k(q)=\sum_{x>0\ \mathrm{odd}} H_k(x)^{-q},\qquad
 H_k(x)=x\exp t_k(x),\quad
 t_k(x)=\sum_{j<k}\log(1+1/(3S^j x)).
                                                                    \tag{1}
$$
Set
$$
 \Lambda=\liminf_{k\to\infty}\frac1k
                         \log\min_{x>0\ \mathrm{odd}} H_k(x) .
$$

**Dichotomy.** Either $R(q)=1$ for every $q>1$, or
$R(q)>1$ for every $q>1$. The second case is equivalent to
all the following together.

* No positive start escapes.
* There are finitely many positive cycles.
* The first entrance to the periodic states takes $O(1+\log x)$
  odd departures, uniformly over odd starts x.

Thus an extension of $\mathcal U_q$ through 1 for any one q is
equivalent to this second case, by Pringsheim's theorem and
nonnegative coefficients. These conditions still admit a
finite number of extra cycles. A logarithmic bound in odd
departures gives the same order for the number of shortcut
steps, since $T^t x=3^k2^{-t}x e^{t_k(x)}\ge1$ after k odd
steps ending at an odd state, and $t_k\le k\log(4/3)$.

With the additional input of PRESSURE, the second case forces
the exact law
$$
       \boxed{\displaystyle
         \log R(q)=g(q):=\log(2^q-1)-(q-1)\log 3
                         \quad(1<q<1+\delta) }                   \tag{2}
$$
for some $\delta>0$. In particular
$\lim_{q\downarrow1}\log R(q)/(q-1)$ is either zero or
$\log(4/3)$. Any positive lower bound on this ratio along
a subsequence would imply the second case.

## 2. The elementary comparison

The least height $m_k=\min_x H_k(x)$ exists by $H_k(x)\ge x$.
Using $H_k(x)\ge\max(x,m_k)$ gives
$$
       m_k^{-q}\le U_k(q)\ll_q m_k^{1-q},\qquad
       (q-1)\Lambda\le\log R(q)\le q\Lambda .
                                                                    \tag{3}
$$
Here $0\le\Lambda\le a=\log(4/3)$ by the trajectory of one.
In particular $\Lambda=\lim_{q\to\infty}q^{-1}\log R(q)$.

If any odd x escapes, its heights stay bounded by BOUNDARY §2,
so $\Lambda=0$. On an odd cycle P let
$$
    r_P=\frac1{|P|}\sum_{y\in P}\log(1+1/(3y)).
$$
Taking a fixed start on P gives $\Lambda\le r_P$.
Infinitely many disjoint cycles would have arbitrarily large
minima, and again $\Lambda=0$. For a start x first entering
a cycle after $\tau(x)$ odd steps, the simple path estimate
gives $\log H_{\tau(x)}(x)\le\log x+1000$. Indeed the shortcut
path through the first cyclic odd state is simple. In octave
l apply the BOUNDARY §2 count to the vertices at least l
steps before its end, and add at most l remaining vertices.
Summing $(4\cdot 2^{.99l}+l)/(3\cdot 2^l)$ over $l\ge0$
costs less than 1000. Thus if the uniform logarithmic delay
fails, $\Lambda=0$.

In the remaining case set
$$
             b=\min_P r_P,\qquad
             \Gamma=\limsup_{x\to\infty,\ x\ \mathrm{odd}}
                                \tau(x)/\log x .
$$
Then
$$
                     \Lambda=\min(b,1/\Gamma)                     \tag{4}
$$
with the convention $1/0=+\infty$. The preceding arguments
give the upper bounds. For the lower bound take $0<c<1/\Gamma$.
Uniformly $\log x\ge c\tau(x)-O_c(1)$, and
$t_k(x)\ge b(k-\tau(x))_+-O(1)$ by complete laps.
This proves (4) and the dichotomy.

For example, given an external verification that all starts
through X reach one, the inequality
$\log R(q)\ge q/(3X)$ would itself imply full convergence.
Indeed any extra cycle would have $r_P<1/(3X)$, contradicting
(3). This uses an exponential decay hypothesis on the trit
sum, stronger than known necessary conditions for convergence.

## 3. Separating the suffix

Let $\beta=.55$, $\gamma=\log_2 3$ and
$\kappa=1-H_2(\beta)>0$ in terms of entropy in bits. A root
segment from a positive z is one with $Q_i(z)\ge\beta i$
for every prefix, where $Q_i$ counts shortcut odd departures.
For $j\ge1$ restrict to odd z whose segment through j odd
steps ending at $S^j z$ is a root and put
$$
       V_j(q)=\sum_{z\ \mathrm{so\ restricted}}H_j(z)^{-q},
                   \qquad V_0(q)=\sum_{z\ge1}z^{-q}.
$$
For every $0<c<\Lambda$,
$$
      V_j(q)\ll_{q,c}\exp(-(q-1+\kappa)cj).                       \tag{5}
$$
Indeed on $[2^l,2^{l+1})$ test the first $\min(l,j)$ shortcut
bits. Their odd count must be at least $\beta\min(l,j)$.
The parity bijection and fair binomial bound leave at most
$2^{l-\kappa\min(l,j)}$ candidates. Each has height at
least a constant times $\max(2^l,e^{cj})$. Split the dyadic
sum at $l=cj/\log 2$ and $l=j$, in that order since $c<a$,
and sum three geometric series. This proves (5).

Cut the shortcut trajectory from an odd x through k odd steps,
ending at $S^kx$, at the **first maximum** of $\beta i-Q_i(x)$
including both endpoints. Write z for the cut state, t the
cut date, h the odd count to that date and $j=k-h$.
The prefix is a strict record in the sense of PRESSURE and
the suffix is a root. If the suffix is nonempty it starts
odd. In all cases
$$
                    H_k(x)=(2^t/3^h)H_j(z)
$$
with $H_0(z)=z$. Let $A_z(t,h)$ be PRESSURE's set of all
starts at a strict record of length t, grade h, ending at z,
including the empty path. Set
$$
          Q_h^*(q)=\sum_{t\ge h}(3^h/2^t)^q
                                            \sup_z\#A_z(t,h).
$$
The decomposition gives
$$
                   U_k(q)\le\sum_{h+j=k}Q_h^*(q)V_j(q).           \tag{6}
$$
This retains the cost of the roots separately from all
the strict inverse counts.

## 4. Sharp exponential rate

Assume PRESSURE with $\beta=.55$. Let
$1<q$ satisfy $p=1-2^{-q}<.50332$. The tangent in PRESSURE
has coefficients $U_p=q$, $V_p=\log_2((1-p)/(3p))$.
Thus by its (1)
$$
        (3^h/2^t)^q\sup_z\#A_z(t,h)
                   \le \exp(-g(q)h+o(t)).
$$
For $t$ greater than a sufficiently large fixed multiple of
$h+1$, use instead $\#A_z(t,h)\le\binom th$ from the affine
word formula. This makes the tail exponentially smaller than
$e^{-g(q)h}$ by taking the multiple large. Hence
$$
                     Q_h^*(q)\le e^{-g(q)h+o(h)} .                 \tag{7}
$$
On imposing $|h/t-p|\ge\epsilon$ there is a fixed exponential
saving in h, by using the tangent corresponding to a nearby
$p'$ on the appropriate side of p. Indeed the tangent is for
the strictly concave function $H_2(v)-\gamma v$, and has
strictly smaller value on that separated side when moved a
small distance toward it.

The matching lower bound for $U_k(q)$ comes from strict
preimages of the fixed target 5 at $t=\lfloor k/p\rfloor$,
$h=k$. PRESSURE (3) gives
$2^{t(H_2(k/t)-\gamma k/t)+o(t)}$ such inputs. Passing to
their odd parts loses at most $t+1$ in count, retaining k
odd departures to 5. Each new height is at most
$5\cdot2^t/3^k$. It follows that
$$
                       U_k(q)\ge e^{-g(q)k-o(k)} .
$$

In fact (6)–(7) give the exact formula
$$
   \log R(q)=\min\left\{g(q),\ \liminf_{j\to\infty}
                                 \frac{-\log V_j(q)}j\right\},
                                                                    \tag{8}
$$
since $V_j(q)\le U_j(q)$ for positive j, and the upper
run on $U_k$ follows by the convolution. In particular when
$\Lambda>0$ we obtain (2), even
$U_k(q)=e^{-g(q)k+o(k)}$, whenever
$$
                 g(q)<(q-1+\kappa)\Lambda
                       \quad\text{and}\quad 1-2^{-q}<.50332.
$$
This holds near one since $g(1)=0$. If one assumes only the
upper count of PRESSURE, (5)–(7) and the lower bound of (3)
still give the improved lower bound
$\log R(q)\ge\min(g(q),(q-1+\kappa)\Lambda)$.

## 5. Paths supplying the rate

In this last strict range take an odd start with probability
proportional to $H_k(x)^{-q}$. With exponential concentration,
$$
   \frac{\log H_k(x)}{k}\to g'(q)
           =\frac{\log2}{p}-\log3,\qquad
   \frac{s_k(x)}k\to\frac1p,\qquad
   \frac{\log S^k x}k\to0 .
$$
The first claim follows by testing $U_k(q\pm d)/U_k(q)$
for a small fixed d on both sides and then using
differentiability of g. For the second, (5)–(7) show that
$j\ge\epsilon k$ costs an exponential factor, and so does
$|h/t-p|\ge\epsilon$ with $h\ge k/2$. The terminal root
has length at most $j/\beta$, proving the time limit.
The last limit follows from (1) and BOUNDARY (5).

The same three assertions hold under the corresponding
weighted gap and terminal law in §1 by the reversal. The
strict inequalities leave room to take $q\pm d$. Here
exponential concentration means a fixed exponential saving
for every fixed positive tolerance. These conclusions apply
in the indicated branch of the dichotomy, whose occurrence
is undecided.
