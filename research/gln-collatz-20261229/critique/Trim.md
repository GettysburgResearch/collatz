# One observed ternary cylinder removes the inverse loss

**Explore · PROPOSED.** Start with [Torsion][t]. Keep only
observations whose ternary coordinate is $-1$ to one less digit
than the depth of the dyadic mesh. No gap word, ordinary
trajectory, or parity count is observed. If the detected family
is nonempty, the sum of squared Fourier coefficients of this
new array must **grow exponentially**, even after deleting an
arbitrary exponentially growing list of frequencies. This
sidesteps the inverse losses in [Inverse](Inverse.md) and
[Tail](Tail.md) by using an extra condition on the measured
site. It is a different test. An upper proving the required
cancellation is OPEN.

Inspiration for the choice of cylinder comes from [PR 237,
Maximum (4)][max]. The proof below uses the elementary size
bound on negative ancestors, with no use of that note's analytic
or computational results.

## 1. One sample and a finite group

Draw independent positive gaps $G_j$ with $\Pr(G_j=g)=2^{-g}$.
Write $s_i=\sum_{j\le i}G_j$, and independently draw $V$
with probability density $f(v)=v^{-2}$ on $[1,\infty)$, zero
elsewhere. Form
$$
 Z_m=\sum_{i=1}^m3^{i-1}2^{-s_i},\qquad
 X_m=Z_m+3^m2^{-s_m}V.
$$
Congruences of dyadic rationals use the inverse of two. Take
$d_m=(4/5)^m/8$ to detect all failing odd positive starts $D$,
or $d_m=1/(8m)$ to detect just the escaping odd starts.
Failure means never visiting 1 for the shortcut
$T(2u)=u$, $T(2u+1)=3u+2$. Escape means an unbounded orbit.
For either choice put $W=\sum_{v\in D}f(v)$.

For $l\ge2$, $n=l-1$, and odd $a$ modulo $2^l$, use
$$
 \begin{aligned}
 B_{l,N}(a)
 &=\sum_{m=l+1}^N p_{Nm}\frac{3^m}{d_m}
     \Pr\big\{\exists y\in a/2^l+\mathbb Z:\
       0<X_m-y<d_m,\\
 &\hspace{42mm} Z_m\equiv y\pmod{3^m},\quad
                 y\equiv-1\pmod{3^n}\big\},\\
 p_{Nm}&=\frac{2(N+1-m)}{N(N+1)}.
 \end{aligned}                                                     \tag{C24}
$$
Put zero at even residues and write $\widehat B_{l,N}(k)=
\sum_{a\bmod 2^l}B_{l,N}(a)e^{2\pi i ka/2^l}$. We keep the
normalization $3^m/d_m$ exactly as in Torsion. In particular
there is no normalization by the probability of the new cylinder.

Let $h=H_2(.63)<.9508$ in bits and choose any $0<\epsilon<1-h$.
One may delete **any** set $S_{l,N}$ of at most $2^{\epsilon l}$
frequencies modulo $2^l$, even adaptively. Then
$$
 \liminf_{l\to\infty}2^{-(1-h)l}
  \liminf_{N\to\infty}
    \sum_{k\notin S_{l,N}}|\widehat B_{l,N}(k)|^2
                        \ \ge\ W^2 .                             \tag{C25}
$$
If $D$ is empty the inner limit is zero for every fixed $l$.
For instance, with $\epsilon=.049$ one may delete zero and
all frequencies factoring through modulus $2^{\lfloor .049l\rfloor}$.
Thus for the first choice of width, even a subsequence giving
zero instead of the growing lower bound in (C25) would
suffice for ordinary Collatz.

## 2. The arithmetic of a retained site

Use the exterior-bit calculation of [Torsion (6)–(8)][t], whose
inner enumeration follows [Quarters (3)][q]. We first record
exactly what happens to that enumeration. After the innermost
one of the $l$ exterior bits, the formal input for the remaining
$n$ bits is $u/2$ with
$$
 u=\Omega(w)=
   \begin{cases}w& w\text{ odd},\\ 3w+1&w\text{ even},\end{cases}
$$
where $w$ is a true positive integer site at the end of the inner
experiment. The formal exterior bits act by
$L_e(z)=(3^e z+e)/2$, without parity conditions.
For any string $b$ of the remaining $n$ bits in application order
let $F_b(z)=(3^j z+C_b)/2^n$ be their composition, with
$j$ ones and $r=n-j$ zeros. The target is $y=F_b(u/2)$.

The test $y\equiv-1\bmod 3^n$ is equivalent to both conditions
$$
 x:=F_b^{-1}(-1)\in\mathbb Z,\qquad
                         u\equiv 2x\pmod{3^r}.                    \tag{C26}
$$
Indeed $2^{n+1}(y+1)=3^j u+2(C_b+2^n)$, so $3^j$ divides
$C_b+2^n$ if the test passes. Then $x=-(C_b+2^n)/3^j<0$
and the remaining congruence is exactly the second in (C26).
When $x$ is integral the formal bits are its genuine shortcut
parities. This follows one step at a time because one of
$z,3z+1$ is odd and only the even numerator can yield an integer
after all $n$ steps. Consequently $T^n x=-1$, and the ordinary
negative integer $x$ determines the word uniquely.

Reading backwards from $-1$, each even inverse doubles the
magnitude and an odd inverse $z\mapsto(2z-1)/3$ cannot increase
it. Thus
$$
                           1\le |x|\le2^r.                       \tag{C27}
$$
For fixed $u$ and $r$ there is at most one such $x$, by (C26)
and $2^r\le3^r$. Moreover if $0<r<r'$ both occur, the two
different $x$ are congruent modulo $3^r$, so
$3^r\le |x-x'|<2^{r'}$. The positive counts increase by a
factor greater than $\log_2 3$. There are at most
$$
             A_l=2+\frac{\log n}{\log(\log_2 3)}
$$
retained words including $r=0$. The word of all ones,
$x=-1,r=0$, **always** occurs. This is the saving over the
$2^n$ untrimmed exterior words.

The retained site has the additional description
$$
              D_y=\frac{2^l(y+1)}{3^n}=\frac{u-2x}{3^r},
                  \qquad a\equiv 3^n D_y\pmod{2^l}.              \tag{C28}
$$
The integer $D_y$ is positive and odd. Among the outputs
for this particular $u$ its largest value is $u+2$, from
the all-ones word, since $(u+2^{r+1})/3^r<u+2$ when $r>0$.
The Fourier proof only needs this word to be present. It
does not need to identify it from the sample.

## 3. Absolute mass and a positive submeasure

For clarity, write $S v=(3v+1)/2^{g(v)}$ with
$g(v)=v_2(3v+1)$ on positive odd integers and
$G_k(v)=\sum_{i<k}g(S^iv)$. The inner blocks are
$w=T^t v$ for $G_{k-1}(v)<t\le G_k(v)$, one occurrence per
date. The index $k$ here is the number of remaining inner
gaps after removing the $l$ exterior bits. Define
$$
 \kappa_N=\sum_{v\in D} f(v)\sum_{k=1}^N p_{Nk}
           \sum_{G_{k-1}(v)<t\le G_k(v)}\delta_{T^t v}
$$
on $\mathbb Z_2$. For fixed $l$, up to an error tending to
zero in sum norm as $N\to\infty$, $B_{l,N}$ is obtained by
taking each occurrence of $w$ in $\kappa_N$ and putting its
weight at **each** retained residue (C28), with multiplicities.

Here are details on applying that replacement with the extra
test. Fix an exterior word including its first bit, with $J$
ones in all. The original depth $m$ gives $k=m-J$.
The first bit has to disagree with $w$ to make the final
numerator odd. The normalizing factors in (C24) and the
probability $2^{-l}$ of the word give the inner probability
normalization at width $2^l d_m/3^J$. Eventually this width
is less than one. For $w=2^s S^k v$ with
$0\le s<g(S^{k-1}v)$ the inner integral is
$$
     \int_0^1 f\left(v+
           \frac{2^l d_m z}{3^J 2^s\lambda_k(v)}\right)dz,
                   \qquad \lambda_k(v)=3^k2^{-G_k(v)}.
$$
For fixed $l,v$ this tends uniformly over the allowed $s$
to $f(v)\mathbf1_{v\in D}$. This is the gap product argument
of [Quarters §3][q]. In the escape test, $1/(8m)$ still
dominates the exponential decay of $\lambda_k$ on every
cycle, and tends to zero on escape where $\lambda_k\to\infty$.
For the other width only the ordinary cycle decays faster
than $(4/5)^m$. On every eventually periodic orbit the gaps
are eventually bounded. The integrals are at most $v^{-2}$.
Averaging is justified by $G_k(v)\le\log_2 v+2k$ and the
summable majorant $O_l((1+\log v)/v^2)$. The trit test
multiplies the summands by zero or one and does not affect
the error bound. Replacing $p_{N,k+J}$ by $p_{Nk}$ costs
$O_l(N^{-2})$ per occurrence, extending the weights by zero
past $N$. The finitely many small initial dates omitted or
treated separately cost $o(1)$ after averaging. These facts
give the asserted replacement.

Along any subsequence take a further limit of $\kappa_N$
on the compact binary integers, say $\kappa$, of total mass
$K$. The odd mass is $W$ and the measure is $T$-invariant by
telescoping consecutive states in each block, as in Torsion
(7). In particular $K\ge W$. If $W>0$ the normalized odd
probability is at least $.63$ by the floor of 256 and the
gap product bound in [Tail §2](Tail.md). The empty case has
$K=0$.

No claim of continuity of the trit test on $\mathbb Z_2$ is
needed. From the word count and the guaranteed all-ones
summand, any further subsequential limit $B_l$ of the finite
array has
$$
     \|B_l\|_1\le K A_l,\qquad
     B_l\ge (u\mapsto 3^n(u+2))_*\pi_l \Omega_*\kappa .          \tag{C29}
$$
All quantities are nonnegative masses, and $\pi_l$ means
reduction modulo $2^l$. Only the guaranteed summand was
passed to the limit as a continuous function of the binary
residue. The trit-conditioned remainder can vary along the
subsequence.

## 4. Removing frequencies

For $W>0$ let $X\sim\kappa/K$. By invariance each of the first
$l$ parity bits has entropy at most $h$. Their joint entropy
is at most $hl$, and the parity map permutes the residue
classes. Applying $\Omega$ and then $u\mapsto3^n(u+2)$
cannot increase that entropy. A probability vector of entropy
at most $hl$ has sum of squares at least $2^{-hl}$ by Jensen.
Thus (C29) gives
$$
 \sum_{k\notin S}|\widehat B_l(k)|^2
 \ge 2^l\sum_a B_l(a)^2-|S|\|B_l\|_1^2
 \ge K^2\big(2^{(1-h)l}-2^{\epsilon l}A_l^2\big)
$$
for every allowed deletion by Parseval. At fixed $l$ one
can pass to a further subsequence where the deleted set is
fixed, even if it was chosen from the data. The bracket is
positive for all large $l$ and $K\ge W$. This proves (C25).
A useful upper must go beyond a bound by total mass, whose
trivial Parseval cost can be as large as $2^l K^2 A_l^2$.

[t]: https://github.com/GettysburgResearch/collatz/blob/bf01a2792f1f0bf771f190e1cf0d4162f955a7d9/research/gln-collatz-20261229/cutoff/Torsion.md
[q]: https://github.com/GettysburgResearch/collatz/blob/6d0db1bb1c3b8db2a51d13fdadf0c7678dc1c70c/research/gln-collatz-20261229/cutoff/Quarters.md
[max]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/MAXIMUM.md

## Bounded check

Run `python3 -B check_trim.py`. It checks (C26)–(C28) by direct
integer arithmetic on every exterior string of lengths 1 through
12 and all true-site inputs $1\le w\le64$. Of 524,160 pairs,
1,135 hit the ternary condition. The largest number of hits for
one $w,n$ was three. It also checks the rational power comparison
for $h<.9508$. The entropy and limit arguments are separate.
