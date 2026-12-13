# Fewer than a square root of the late low states for valuations 1 and 2

**PROPOSED, ineffective.** Use ordinary positive odd states
$2^{a_i}x_{i+1}=3x_i+1$ with integers $a_i\ge1$. Call
$\sum_i(a_i-2)_+$ the excess of a stretch. Put
$\gamma=\log_2 3$, $\eta=10^{-5}$ and for a real $H$ tending to infinity
$$
 l=\lceil(\log_2 H)/(3\gamma)\rceil+10,\qquad n=4l,\qquad N=500001 n.
$$
There are at most $H^{.499}$ distinct ordinary starts satisfying
$$
 x_n\le H,\qquad x_n\le 2^{\eta l}\min_{0\le i\le n}x_i,
 \qquad \sum_{i=0}^{n-1}(a_i-2)_+\le 10^{-6}l.                   \tag{1}
$$
There is **no upper bound** on earlier heights. Moreover there are at
most $H^{.499}$ distinct odd endpoints $\le H$ of *any* paths of
length $N$ with excess at most $10^{-6}l$.

This uses the classical rational Subspace Theorem and a finite
integer calculation in [check_binary.py](check_binary.py).
The argument modifies [BANDS](BANDS.md) by charging the largest
drop in each piece through a change of weights. The two weights
must give a strict gain at the same time as paying for the drop.
No irrationality measure is needed for (1).

## 1. The collision estimate

For a piece of $l$ valuations write $B_i=\sum_{j<i}a_j$ in local
indices and set
$$
 C=\sum_{i=0}^{l-1}3^{l-1-i}2^{B_i},\qquad
 d=\max_{0\le i\le l}(B_i-\gamma i).
$$
Fix the excess vector $((a_i-2)_+)_i$, of mass $e$, and also fix
$B_l$, a maximizing index $t$ and $B_t$. For every integer $D$,
the number of ordered quadruples of such pieces with
$C_1+C_2-C_3-C_4=D$ is at most
$$
  16\, 2^{2.37255 l +8 e-4\lambda_- (B_l-\gamma l)-d},
    \qquad \lambda_-=\log_2(1111/889).                         \tag{2}
$$

Take the letters independently, keeping the exceptional letters
$a_i>2$ fixed. Set $\Pr(a_i=2)=\pi$ on free letters, using
$\pi_+=1196/2000$ before $t$ and $\pi_-=1111/2000$ thereafter.
The negative binary log of a single letter probability is at most
$$
 h_\pi-\lambda_\pi(a_i-\gamma)+(a_i-2)_+,\quad
 h_\pi=-(\gamma-1)\log_2\pi-(2-\gamma)\log_2(1-\pi),\quad
 \lambda_\pi=\log_2\frac{\pi}{1-\pi}.
$$
There is equality for letters 1 and 2. For a fixed larger letter
use $\lambda_\pi<1$. Thus for each piece the total cost is at most
$$
    t h_+ +(l-t)h_- -\lambda_- (B_l-\gamma l)
                        -(\lambda_+-\lambda_-)d+e.               \tag{3}
$$

For each quadruple under consideration $C/2^{B_l}$ modulo $3^l$
is the sum
$$
       Y_l=\sum_{r=1}^l 3^{r-1}2^{-E_r}\pmod {3^l},
$$
where $E_r$ is the total of the last $r$ letters. Thus the signed
sum of four copies of $Y_l$ has a fixed target. We bound this
probability in the unrestricted product law, with the same
prescribed positions and values of exceptional letters on all four
copies. The bound works for arbitrary unit coefficients. This
type of atom estimate is related to
[Lyapunov Weaver and Fourier Wren, §2](https://rstation.ai/problems/collatz/papers/110).

Read the letters backwards. For either constant bias separately
the checker supplies a positive array $V(j,r)$ of maximum at most
four times its minimum. The state records the four unit coefficients
after division by the first unit, reduced to
$(2^{j_1},\ldots,2^{j_4})$ modulo 27 with $j_1=0$ and $0\le j_i<18$,
and the similarly normalized target $r$ modulo 9. Indeed 2 has
order 18 modulo 27. For a lift $z\bmod27$ of $r$ and four new
letters $b=(b_1,\ldots,b_4)$, set $D_b=\sum_i2^{j_i-b_i}\bmod27$.
If $z\ne D_b\bmod3$ discard this term. Otherwise the new state is
$$
        j_i'=j_i+b_1-b_i\bmod18,\qquad
        r'=2^{b_1}(z-D_b)/3\bmod9 .
$$
This follows by peeling off the first digit of each $Y_l$,
dividing by 3, and normalizing the coefficients again. On a free
date the certificate checks, for **every** lift,
$$
   \sum_{b\ \mathrm{retained}}\Pr_\pi(b)V(j',r')
        \le R_\pi V(j,r),\qquad
       R_+=.3425,\quad R_-=.3404.                                \tag{4}
$$
The sum uses the four independent copies. The full coefficients
and target may be tracked in the 3-adic integers, so the test
works even at the last two digits. On a fixed exceptional date
the left side is at most $4V(j,r)\le16R_\pi V(j,r)$. Iterating
backwards in the word bounds the probability of hitting any
target by
$$
            16\cdot16^e R_+^t R_-^{l-t}.
$$
Indeed the survival indicator times the current weight contracts
in expectation by (4) at free dates. Each of the two constant-bias
stretches costs a factor of at most four to remove endpoint weights,
using the bound for the remaining stretch uniformly in its input.
Survival at all digits is exactly the required congruence. Combining
with four times (3) proves (2) since
$4h_\pi+\log_2 R_\pi<2.37255$ for either bias and
$\lambda_+-\lambda_->1/4$.

Run python -B check_binary.py with NumPy. It searches for weights
by rescaled iteration and tests (4) directly by integer arithmetic.
The state space has $18^3\cdot9$ entries. With weight cap 500000
the unnormalized sums are at most $500000\cdot2000^4<2^{63}$.
The log comparisons use integer powers. The check returned iterations
92 and 95 respectively for $\pi_-$ and $\pi_+$.

## 2. Applying the four pieces

Write $A_j=\sum_{k<j}a_k$ on the whole path, $K=A_n$ and
$h=\lfloor n\gamma-\log_2 H\rfloor-2=\gamma l+O(1)$.
We have $h>\gamma l$ and by positivity
$$
 x_0\le 2^K H/3^n\le 2^{K-h},\qquad
 K-A_u\ge(n-u)\gamma-\eta l\quad(0\le u\le n).                    \tag{5}
$$
Freeze the excess vector and the three data $B_l,t,B_t$ of (2)
in each of the four consecutive length-$l$ pieces. The latter
data have polynomially many choices in $l$. The vectors have
at most $\binom{n+\lfloor10^{-6}l\rfloor}{\lfloor10^{-6}l\rfloor}
\le 2^{.000024 l}$ choices by the standard binomial bound.

Fix this information. A word specifies the residue of $x_0$ modulo
$2^K$, hence at most one launch. For piece $i=0,1,2,3$ set
$u=il$, $v=u+l$, $m=K-A_u$. Its contribution to $x_0/2^K$ modulo
one is $(-3^{-v}C\bmod 2^m)/2^m$ by the affine recurrence.
Round each contribution down to a multiple of $2^{-h}$. By (5)
the four rounded residues in units $2^{-h}$ have at most six
possible sums modulo $2^h$. If $E_i$ counts pair-sum collisions
of these rounded values in piece $i$, the number of launches
is at most $6\prod_i E_i^{1/4}$ by finite Fourier inversion and
Hölder as in [BANDS §2](BANDS.md).

A collision on one piece gives
$$
 D=2^m z-3^v y,\qquad |D|\le 2l3^l 2^d,\qquad
 |y|<2^{m+1-h},                                                   \tag{6}
$$
with integers $z,y$. Indeed $y$ is the signed sum of the residue
numerators after subtracting a multiple of $2^m$. The two positive
and two negative rounding errors have net magnitude below two
units. The bound on $D$ follows from the definition of $d$.
For every piece the number of possible $D$ in (6) is at most
$2^{d+3\eta l}$ for sufficiently large $l$.

To see this, otherwise partition the $D$ range into
$\lceil2^{d+2\eta l}\rceil$ equal intervals and difference two
solutions with distinct $D$ in one interval. The new $D$ is
nonzero with $|D|\ll l3^l2^{-2\eta l}$, while
$|y|<2^{m+2-h}$. Neither $y$ nor $z$ vanishes since
$v\ge l$ and $m\ge\gamma l-\eta l$ by (5).
Use the rational Subspace Theorem on the pair
$(U,V)=(2^m z,3^v y)$ with $U-V,V$ at infinity and the coordinate
forms at 2 and 3. The product is at most
$$
        |Dy|2^{-m}\ll l2^{-2\eta l}.
$$
The vector height is unbounded and at most $2^{O(l)}$ since
$K\le2n+10^{-6}l$. The resulting finitely many rational lines
are impossible because $U/V\to1$ and $U\ne V$. This argument
works uniformly in the frozen data.

Thus (2) bounds $E_i$ with the factor $2^{d+3\eta l}$, cancelling
the largest-drop term. Combining costs over all four pieces and
using $K-n\gamma\ge-\eta l$, the binary logarithm of the number
of starts is at most
$$
 (2.37255+2\cdot10^{-6}+4\eta+.000024)l+O(\log l)
      \le 2.37263l+O(\log l).
$$
This proves the claim with room for any fixed power of $\log H$,
since $2.37263<.499\cdot3\gamma$.

## 3. Endpoints and consequences

From an endpoint $\le H$, move back at most $n$ dates to a state
smaller by a factor greater than $2^{\eta l}$ whenever this is
possible. The number of such moves is less than $500000$ because
$\log_2H<3\gamma l<5l$ and all states are positive integers.
There is still a preceding $n$-date window at termination. It
meets (1), so its endpoint has at most the proved number of choices.
Each supplies at most $N+1$ forward images. This logarithmic factor
is absorbed by the strict gap above. In particular the estimate
holds for late visits on a simple path and for the **whole union**
of cycles with valuations in $\{1,2\}$.

* On each sufficiently large such cycle with $p$ odd states, all
  but $o(p)$ of them exceed $p^{2.003}$ since $.499\cdot2.003<1$.
  Thus the spread relative to the harmonic mean is at least
  $p^{.003-o(1)}$ by [CLOCK](CLOCK.md).
* Applying [PERIOD_COUNT](PERIOD_COUNT.md) with $d=.499$ to this
  family gives at most $P^{.499+o(1)}$ cycles of odd period
  $\le P$, **including multiplicity**, and at most
  $P^{.499/1.499+o(1)}$ distinct odd periods.
* Along any simple path with all valuations 1 or 2, all but
  $o(M)$ of the first $M$ states exceed $M^{2.003}$. No
  irrationality estimate is needed for this conclusion.

The argument permits rare low troughs supplying a large part of
the reciprocal sum. It does not exclude cycles or escape even
for the binary alphabet.
