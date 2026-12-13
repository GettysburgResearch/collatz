# Prescribing an affine numerator with logarithmically many bits

**PROPOSED elementary lemma.** Let $N$ be any positive integer
coprime to six. There is an integer
$$
                      m=(3/2+o(1))\log_2 N
$$
as $N\to\infty$, such that **every** residue modulo $N$ occurs as
$C_J$ for a word $J$ with $m$ ones and $m$ zeros and $T_J(0)=O(1)$.
Here $T_F(z)=(3^{p(F)}z+C_F)/2^{|F|}$ is the formal map in
[BOOST](BOOST.md), with chronological input bits and $p$ counting
ones. The bound on the constant term is absolute. In particular
the slope is at most one. Take $m=0$ for $N=1$.

A central binomial layer supplies many distinct small numerators.
Moving a few ones and zeros across this layer averages its
Fourier coefficients along powers of two and three. The average is
small for all characters of large order. A separate string of
swaps handles the remaining orders.

## 1. Many numerators in a bounded interval

Take the least even $n\ge\log_2 N$ for $N>1$. A positive constant
fraction of the words $F$ with $n/2$ ones and $n/2$ zeros have
$T_F(0)\le K$ for an absolute $K$. Indeed choose a uniform such
word. If $P_l$ counts ones in its last $l$ positions then
$$
           \mathbb E 3^{P_l/2}
                  \le ((1+\sqrt3)/2)^l .
$$
Expand the product of $1+(\sqrt3-1)b$ over the $l$ bits $b$.
Any specified $j$ positions are all ones with probability at most
$2^{-j}$ by sampling without replacement. Each additive contribution
$1/2$ to the forward iteration is multiplied by the slope of
its suffix. Subadditivity of the square root gives
$$
 \mathbb E\sqrt{T_F(0)}
    \le \frac1{\sqrt2}\sum_{l=0}^{n-1}
                 \left(\frac{1+\sqrt3}{2\sqrt2}\right)^l=O(1).
$$
Markov's inequality proves the claim.

Restrict to this set of words and choose uniformly within it.
Its size is $\gg 2^n/\sqrt n$ by the central binomial estimate.
The $C_F$ are distinct even modulo $2^n$, since for fixed weight
$C_F$ determines the unique initial residue $-C_F/3^{n/2}$ at
that modulus, hence the entire parity word. All lie in $[0,K2^n]$,
so each class modulo $N$ occurs at most $4K+1$ times. For
$$
      S(t)=\mathbb E \exp(2\pi i t C_F/N),\qquad t\in\mathbb Z/N,
$$
orthogonality now gives
$$
            \sum_t |S(t)|^2
         = N\sum_x \Pr(C_F\equiv x\bmod N)^2=O(\sqrt n).        \tag{1}
$$

## 2. Characters of large order

Let $s=\lceil n^{9/10}\rceil$ and consider words
$$
                    1^{2s-l} 0^j F 0^{s-j} 1^l 0^s ,
     \qquad 0\le j,l<s,
$$
with $j,l$ uniform, independent of one another and of $F$ above.
The counts balance. Just after $F$, the constant term is bounded
by $K+(\sqrt3/2)^n(3/2)^{2s}=O(1)$. It remains bounded at the
end since $2^{-s}(3/2)^l\le1$. The numerator is
$$
                  C(j,l)+2^{2s-l+j}3^l C_F
$$
for an integer $C(j,l)$ independent of $F$. The $s^2$ multipliers
are distinct by unique factorization and smaller than $2^{4s}$,
since $2s+j+(\log_2 3-1)l<4s$. Thus if $t$ has additive order
$D=N/\gcd(t,N)\ge 2^{4s}$, the resulting $s^2$ characters
$2^{2s-l+j}3^l t$ are distinct too. By Cauchy–Schwarz and (1)
the Fourier coefficient of this new numerator at $t$ has magnitude
at most
$$
     \frac1{s^2}\sum_{j,l=0}^{s-1}|S(2^{2s-l+j}3^l t)|
                  =O(n^{1/4}s^{-1})=O(n^{-13/20}).               \tag{2}
$$

## 3. Characters of small order

Use $M=\lceil n^{19/20}\rceil$ independent pairs, each equally
likely $10$ or $01$. The slope of each pair is $3/4$, its
constant term at most $1/2$. The whole word has constant term at
most two. Its Fourier coefficient at $t$ has magnitude
$$
          \prod_{j=0}^{M-1}|\cos(\pi x_j)|,
     \qquad x_j=t4^j3^{M-1-j}/N\pmod1 ,
$$
since changing pair $j$ adds $4^j3^{M-1-j}$ to the numerator.

Take $1<D<2^{4s}$ and centered representatives in
$[-1/2,1/2)$. Each $|x_j|\ge1/D$. In any $12s+1$ consecutive
positions at least one $|x_j|\ge1/8$. Otherwise the integers
$3x_{j+1}-4x_j$ all vanish there, forcing growth by
$(4/3)^{12s}\ge 2^{4s}>D$ from the first to the last. Thus the
product is at most
$$
         \cos(\pi/8)^{\lfloor M/(12s+1)\rfloor}
                         =\exp(-\Omega(n^{1/20})).                \tag{3}
$$

## 4. Concatenation

Concatenate two words from §1, one from §2 and one from §3,
independently. In $C_{AB}=3^{p(B)}C_A+2^{|A|}C_B$ both
multipliers are units modulo $N$ depending only on the counts.
Thus each Fourier coefficient factors with the arguments
multiplied by fixed units, preserving their orders. Over all
nonzero characters, the sum of absolute values of the products
of the first two factors is $O(\sqrt n)$ by (1) and Cauchy–Schwarz.
The remaining factors contribute uniformly at most $O(n^{-13/20})$
by (2) for large orders or (3) for small orders, since each
coefficient has magnitude at most one. The sum of absolute values
of nontrivial coefficients is therefore $o(1)$. Fourier inversion
gives strictly positive probability to **every** residue for all
sufficiently large $N$.

The concatenation has bounded constant term, all slopes at most
one, and $m=3n/2+2s+M$ ones and as many zeros. For any remaining
finite exceptions take $N-1$ pairs as in [BOOST §2](BOOST.md).
This gives the stated asymptotic and completes the proof.
