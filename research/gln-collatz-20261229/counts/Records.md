# The other clock, with a full residue period and an elementary lower

**Explore · PROPOSED.** [Raw](../geometry/Raw.md) gives the
two-adjacent-positions test at fixed odd depth, using a
supermartingale at record dates. We independently obtained
the records argument with a negative-binomial count of visits.
We give the change of cutoff that needs **no mixing estimate**
for the lower in ordinary weights, as in [Binary](Binary.md).

## 1. Finite words

On positive odd integers use $g(x)=v_2(3x+1)$,
$Sx=(3x+1)2^{-g(x)}$, $B_n(x)=\sum_{j<n}g(S^jx)$. Form
$$
 d_{r,n}(s)=\sum_{\substack{x\le2^{s+1},\ x\ {\rm odd}\\B_n(x)=s}}
          (\mathbf1_{x\equiv r\bmod3}-1/3)/x,\quad
 P_n=\sum_{s\le 8n/5}[d_{2,n}(s)+\tfrac12d_{1,n}(s-1)]_+ .
$$
The arrays are zero at negative s. For $n\ge1$ there is
one summand per composition of s into n positive parts. The
required shortcut parity word of length $s+1$ has ones at
the cumulative gap sums including zero and s, and zeros
elsewhere. It picks out exactly one representative by the
parity permutation.

If M is the least odd failure, then
$$
            \liminf_N N^{-1}\sum_{n<N} P_n>.003/M.             \tag{14}
$$
The only computation inputs are [Average §1](../geometry/Average.md)
and [check_records.py](check_records.py) in this directory.
If all starts succeed, then $P_n\to0$ using [Columns §2](../individual/Columns.md):
on contributing octaves $X\le2^{1+1.6n}$ the early marks
there determine $B_n$, and the size restriction in the sum is
handled as follows. For $x\le 2^n$ it is automatic. For larger
x in octave $[2^l,2^{l+1})$ it is exactly $s\ge l$ since
$x$ is odd. Thus the sum norm of the tail in the two trit
columns is uniformly small, and any fixed x eventually leaves
the cutoff because $B_n(x)=2n+O_x(1)$ under success.

## 2. The source recurrence

Use $m_n(s)$ for the same sum with weight $1/x$ and $f_n(s)$
with weight $1/x-1/(x+1/3)$. Put $Q(a)=2^{-a}$ for positive
a and zero otherwise. Let $L(2j+1)=3/2^{2j+1}$ for $j\ge0$
and zero elsewhere. Put $e_n(s)=d_{2,n}(s)+d_{1,n}(s-1)/2$.
Then, pointwise, with convolution in s,
$$
          m_{n+1}=Q*m_n+L*e_n+f_{n+1}+b_{n+1}.                 \tag{15}
$$
Indeed, set $y=Sx$, $a=g(x)$, $s=B_n(y)$, so the output index
is $s+a$. The weight $1/(x+1/3)=3\cdot2^{-a}/y$ requires
$y\equiv2\bmod3$ for odd a and $y\equiv1\bmod3$ for even a.
The source cutoff allows $y\le 3\cdot2^{s+1}+2^{-a}$.
Up to $2^{s+1}$ we get precisely the Q and L terms.
The extra two complete periods supply b, which is nonnegative
and has mass at output u at most
$$
       3\sum_{a\ge1} 2^{-a}\Pr(G_1+\cdots+G_n=u-a)
$$
with independent positive gaps of law Q. This uses the
composition count twice and $1/y\le2^{-s-1}$. It works also
at $n=0$ with the empty sum. All convolutions to a specified
output index involve finitely many terms.

Call positions $s\le1.6n$ at date n low. The low part of b
has summable mass over time by an exponential moment. The
low part of f has limiting upper mass at most $.037/M$ by
dominated convergence on successes and [Average (65)](../geometry/Average.md)
at exponent one. Low e contributes positive source mass at
most $2P_n$ since $\|L\|_1=2$.

## 3. Visits

Write $s_n=B_n(M)\le1.586n$ since every visited state is
at least M. To see that non-low sources are negligible for
these targets, use $z=7/8$, $c=1.78$ and
$\mathbb E z^G=z/(2-z)<.994 z^c$. An injection at date i
above $1.6i-2$ has probability at most
$$
  z^{.014 i-2}\big(.994 z^{c-1.586}\big)^{n-i}
$$
of reaching $s_n$. This also handles non-low e after L.
Only indices $\le1.586n$ can contribute, and each entry
before propagation is $O(1+n)$ by the harmonic cutoff and
summability of the kernels. Thus the total from these terms
and the initial mass is bounded over all dates.

Take the strict upper records of $cn-s_n$. Their count by
N is at least $(c-1.586)N/(c-1)$, since an increase is at
most $c-1$. At each record after a bounded initial part,
$m_n(s_n)\ge1/M$. After a first hit on the record set, any
hit j moves later has gained at most $\lfloor cj\rfloor$.
At a prescribed gain u the probability is
$2^{-u}\binom{u-1}{j-1}$. The ratio in u shows that the
maximum over the allowed range occurs at
$u_j=\min(\lfloor cj\rfloor,\max(j,2j-2))$.
Thus the expected number of hits is at most
$$
       1+\sum_{j\ge1} 2^{-u_j}\binom{u_j-1}{j-1}<5.7 .
$$
The script sums through 1,300 and uses the preceding moment
to bound the remaining tail by the sum of $.994^j$.
Applying this to every positive injection in (15), summing
over records and dividing by N gives
$$
 \liminf_N N^{-1}\sum_{n<N}P_n\ge
      \frac1{2M}\left(\frac{1.78-1.586}{.78\cdot5.7}-.037\right)
                >.003/M.
$$
This proves (14). Neither the real upper nor a cancellation
of the high-weight small odd representatives is established.
