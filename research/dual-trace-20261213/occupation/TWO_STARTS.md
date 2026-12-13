# A local law for two starts with a fixed rational slope

**Proposed written theorem.** Let $T(2x)=x$, $T(2x+1)=3x+2$,
and let $Q_n$ count the odd departures in n steps. Write $p_n$
for the fair binomial law of order n. Fix any signed rational
$\alpha=a/d$ with a and d odd and $d>0$, satisfying
$\alpha\notin 3^{\mathbb Z}$. Let X be uniform modulo $2^n$.
For **every** integer e and **every** translation b modulo $2^n$,
set
$$
                         Y=\alpha 3^e X+b\pmod{2^n}.
$$
All fractions with odd denominators here and below are evaluated
in binary residues. Then
$$
 \boxed{\displaystyle
 d_{\rm TV}\big(\mathcal L(Q_n(X),Q_n(Y)),\ p_n\otimes p_n\big)
               \ll_\alpha \frac{\log(n+2)}{\sqrt{n+1}}+\frac{|e|}{n+1}.}             \tag{1}
$$
In particular e may depend on n with $|e|=o(n)$.
This compares the two exact integer counts. For example it applies
uniformly to X and $z-X$ for any z, with slope $-1$. The exclusion
of powers of three is necessary for uniformity over e and b. With
such a slope one can take $Y=X$. The implied constant is ineffective.

More generally one can retain any fixed number of **subsequent**
parities of both arms with the same error order and a constant
depending on their number. We give a quantitative version in §6.

We use the elementary block estimate of
[ALL_POWERS §1](ALL_POWERS.md) and the rational two-variable
$S$-adic Subspace Theorem. The direction walk of
[PR214](https://github.com/GettysburgResearch/collatz/blob/504d29d399efa941a62006d1ea4635385ce6bb5f/research/astra-critical-rigidity-20261128/literature/INDEPENDENT_MULTIPLIER_PATHS.md)
and the common tape in
[JOINT §1](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/JOINT.md)
motivate the argument. We do not require their limit theorems.
Instead we estimate the signed distribution of parity agreement
at each date, conditionally on the two counts. A single extra
parity forces primitive characters and permits a direct comparison
of the two exceptional frequency sets.

## 1. Parity agreement and a discrete heat equation

Take X Haar on $\mathbb Z_2$ and $b\in\mathbb Z_2$. This gives
the same finite laws. Write $X_k=T^kX$, $Y_k=T^kY$, and
$$
      I_k=Q_k(X),\qquad J_k=Q_k(Y),\qquad g_k=e+J_k-I_k .
$$
Given the low k bits of X, the two counts are known, $X_k$
is fresh Haar and
$$
                    Y_k=\alpha 3^{g_k}X_k+D_k                       \tag{2}
$$
for a known $D_k\in\mathbb Z_2$. This follows by composing
the affine branches. Each next parity is fair individually.
They agree for even $D_k$ and disagree for odd $D_k$. In
particular $g_k$ is a martingale with increments bounded by one.

Define the law $P_k$ of $(I_k,J_k)$ and the signed measure
$$
  H_k(i,j)=\mathbb E\big[\mathbf1_{I_k=i,J_k=j}(-1)^{X_k+Y_k}\big].
$$
All measure norms in what follows are sums of absolute masses.
With $K=p_1\otimes p_1$ and
$L=(\delta_0-\delta_1)\otimes(\delta_0-\delta_1)/4$, the two
possible step distributions are $K\pm L$. Thus
$$
 P_n=K^{*n}+\sum_{k=0}^{n-1} H_k*L*K^{*(n-1-k)}.                    \tag{3}
$$
In particular
$$
                    \|L*K^{*m}\|_1\ll (m+1)^{-1}                    \tag{4}
$$
by unimodality and the maximum atom of $p_m$.

The main estimates below bound $\|H_k\|_1$ by
$O_\alpha((k+1)^{-1/2})$, uniformly in b for $k\ge 200(1+|e|)$. The resulting
harmonic sum in (3) proves (1).

## 2. Simultaneous exceptional frequencies at separated grades

Let $h\ge1$, $N=2^{h+1}$ and write
$$
 F_h(u)_i=\mathbb E\,\mathbf1_{Q_h(X)=i}(-1)^{X_h}e_0(uX/N),
 \qquad B_h(u)=\sum_i |F_h(u)_i|,\qquad
 e_0(v)=\exp(2\pi\mathrm i v).
$$
The change of symbol for the exponential avoids confusion with e.
For a word of length h and count i let $C_h$ be the integer
numerator $2^h X_h-3^i X$. Conditional on the word,
$X=-3^{-i} C_h+2^h3^{-i}X_h$ and $X_h$ is Haar. Hence $F_h$
vanishes at even u. At odd u it is exactly the count vector with
word phases $e_0(-3^{-i}u C_h/N)$.

**Separation bound.** For every fixed $B>4$ and $A>0$, if
$4h\le s\le Bh$ and u is odd, then
$$
               B_h(u) B_h(-\alpha 3^s u)\ll_{\alpha,B,A} h^{-A}.
                                                                    \tag{5}
$$
This step does not require $\alpha\notin3^{\mathbb Z}$.

To prove it, use [ALL_POWERS (2)–(3)](ALL_POWERS.md)
with a fixed moment parameter H chosen for second operator
norm $O(t^{-1/8})$ on ordinary rows. In a block of length t
with R remaining digits, **including the extra digit** in N,
the row at cumulative count l for frequency v is exceptional
only if
$$
      3^{j-l}v\equiv z\pmod{2^{t+R}},\qquad
      1\le 3^j\le 2H,\quad j\ge0,\qquad |z|\le 2H\,2^R .            \tag{6}
$$
With odd v every such z is odd. Use any fixed number m of
successive blocks of lengths comparable with h such that
$R<t/2$ on each. For instance successively leave the floor of
one fifth of the remaining letters, ending with a free suffix.
For large h this works with constants depending on m.
Only counts between 0 and h are relevant.

On each block at least one of the two frequencies in (5) has
**no** exceptional row, for all sufficiently large h. Indeed,
two witnesses in (6), one at each frequency, would give
$$
 d z_2\equiv -a3^q z_1\pmod{2^{t+R}},
 \qquad q=s+j_2-j_1-l_2+l_1\in[2h,(B+2)h].
$$
Put $x=d z_2$, $y=-a3^q z_1$. Use the coordinate forms at
infinity and 3 and the forms $X-Y,Y$ at 2. Their product of
absolute values is at most
$$
    C_{\alpha,H} 3^q 2^{2R}\,3^{-q}2^{-t-R}
             =C_{\alpha,H} 2^{R-t}.
$$
This is bounded by a fixed negative power of $\max(|x|,|y|)$
because $t\gg_m h$ and both coordinates are $\exp(O_B(h))$
up to fixed factors. Dividing out the common integer divisor
can only decrease the product by the product formula and
decreases the height. By
[Schlickewei's Subspace Theorem, Evertse notes, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf),
these pairs lie on finitely many rational lines. But x and y
are nonzero and $|x/y|\ll_{\alpha,H}2^R3^{-2h}\to0$.
This proves the exclusion.

For each frequency propagate the count vector starting from a
unit mass at zero, using the matrices of ALL_POWERS. All
matrices have second operator norm at most one. On each of the
m selected blocks the product of the two norms is at most
$C_m h^{-1/8}$. Converting the two final Euclidean norms to
first norms costs at most $h+1$. Taking $m>8(A+1)$ proves (5).

## 3. A window with a large initial grade difference

Let G be a sufficiently large integer. In the following window
lemma take
$$
                h=\lfloor G/16\rfloor,\qquad L_0=10 G,
                \qquad W_G=L_0+h .
$$
For initial level $G/2\le |e|\le 3G$, uniformly in b, we claim
$$
                   \|H_{W_G}\|_1\ll_{A,\alpha} G^{-A}
                                \qquad(A>0).                       \tag{7}
$$
If e is negative interchange the two arms. This changes
$\alpha$ to its reciprocal, b to another allowed translation
and e to its negative. Assume now $G/2\le e\le3G$.

In the first $L_0$ steps write i and j for the counts, C and
$C'$ for the numerators. Retain
$$
     |j-i|\le G/8,\qquad C,C'\le 2^{L_0}G^D
$$
for D a sufficiently large fixed constant depending on A.
The omitted probability is $O_{A}(G^{-A})$ by the individual
binomial tails and the uniform half moment of each normalized
numerator. For the latter, the normalized numerator evolves as
$R\mapsto(3^w R+w)/2$ for the next fair bit w, and
$\mathbb E\sqrt{3^w/2}<1$.

At a retained pair of counts put $s=e+j-i$ and $M=2^{h+1}$.
We have $4h\le s\le 100h$ for large G. Let $\mu_{ij}(r)$ be the
probability of these counts with the retention conditions and
$D_{L_0}\equiv r\bmod M$. This is a subprobability measure, with
no conditioning denominator. We have
$$
                   \max_r \mu_{ij}(r)\ll_\alpha G^{2D}/M .           \tag{8}
$$
In fact the offset condition gives
$$
         d C'-a3^s C\equiv 2^{L_0}d r-d3^j b
                                      \pmod{2^{L_0}M}.
$$
Use any representative on the right. As C varies in its retained
interval, $a3^s C$ must lie in intervals of length at most
$d 2^{L_0} G^D$ at period $2^{L_0}M$. Writing $U=|a|3^s$, we
have $M\le U\le2^{L_0}$. The number of possible C is therefore
$$
      \ll_\alpha (1+UG^D/M)(1+2^{L_0}G^D/U)
      \ll_\alpha 2^{L_0}G^{2D}/M .
$$
At fixed i each C determines the low $L_0$ input bits, of
probability $2^{-L_0}$, since $3^i X\equiv-C\bmod 2^{L_0}$.
This proves (8) for arbitrary translation b.

Given the low $L_0$ input bits, the new first arm is Haar and
the second has slope $\alpha 3^s$ and offset $D_{L_0}$. Fourier
inversion on $\mathbb Z/M$ for the last h steps shows that the
contribution at this prefix count pair to the norm in (7) is at most
$$
       \sum_{u\bmod M}
       |\widehat\mu_{ij}(u)|\,B_h(u)B_h(-\alpha3^s u),\qquad
       \widehat\mu_{ij}(u)=\sum_r\mu_{ij}(r)e_0(ur/M).
$$
Indeed fixing the suffix counts gives the product of the two
corresponding entries of F, up to signs of the frequencies.
Taking first norms removes those signs. The squared frequency
norm of $\widehat\mu_{ij}$ is $O_\alpha(G^{2D})$ by (8) and
Parseval. Also $\sum_u B_h(u)^2\le h+1$ by Parseval for the
individual counts followed by Cauchy–Schwarz. Thus the displayed
sum is at most
$$
 C_\alpha G^D
 \left( (h+1)\sup_{u\ {\rm odd}}
                           B_h(u) B_h(-\alpha3^s u)\right)^{1/2}.
$$
Here multiplication by the slope permutes the frequencies.
Equation (5) with sufficiently high power absorbs these factors
and the $O(G^2)$ prefix count pairs. This proves (7).

## 4. Localizing the signed measures

We need two bounds. First, for sufficiently large G, any
$k\ge T_0=100(1+|e|)$, and all b, set
$$
     \mathcal H_k(G)=\sum_{i,j:\ G\le |e+j-i|<2G}|H_k(i,j)|.
$$
Then
$$
 \mathcal H_k(G)\ll_{A,\alpha} G^{-A}
        \Pr\{|g_{(k-W_G)_+}|\le 14G\} .                             \tag{9}
$$
For $k\ge W_G$ condition on the history through $k-W_G$. Only
initial levels of magnitude at most $2G+W_G\le14G$ can reach
this band. At magnitude between $G/2$ and $3G$, apply (7).
Indeed restricting the output to the band is a restriction on
the final counts, hence costs nothing in first norm. Otherwise
entering the band needs a change at least $G/2$ and costs
$O(\exp(-cG))$ by the martingale bound. For $k<W_G$ the initial level
satisfies $|e|\le k/100<G/2$, so the same martingale
bound works. This proves (9).

Second, given any history, the expected number of visits to
$|g|\le G$ in the next r dates, including the current one, is
$$
                          O_\alpha(G\sqrt r)                        \tag{10}
$$
for $G,r\ge1$. For an integer level s let
$E(s)=v_2(\alpha 3^s-1)$, finite by the hypothesis on $\alpha$.
A visit lasts until the next disagreement. Conditional on the
entry history, the probability of at least u successive agreements
is at most $\min(1,2^{E(s)-u})$. Indeed agreement for u steps
is equivalent to equality of the two fresh starts modulo $2^u$
by the parity bijection. With (2) this is a linear congruence on a
Haar variable. Thus the mean duration, including the departure
step, is at most $E(s)+2$.

The successive nonzero increments of g are independent fair
signs. A disagreement is determined before the bit is exposed,
and the direction then uses that fresh bit. The duration bound
ensures that every such jump occurs almost surely. Among at most
r visits the expected number at a particular level is bounded
by $C\sqrt r$ by summing the largest atoms of the simple
symmetric walk. Charging each visit its full conditional mean
reduces (10) to $\sum_{|s|\le G}(E(s)+2)\ll_\alpha G$.
Each $E(s)\ll_\alpha G$ by the ordinary integer size of
$a3^s-d$ or $a-d3^{-s}$ according to the sign of s. For
$u\ge3$ the condition $E(s)\ge u$ forces a single residue
class modulo $2^{u-2}$, if there are any solutions at all,
by the order of three modulo $2^u$. Summing the bound
$1+2G/2^{u-2}$ over these layers proves (10).

## 5. A small-interval bound on the gap

We prove for all integers $n\ge T_0$, all $W\ge W_0$ and a
sufficiently large fixed $W_0$ that
$$
                 \Pr\{|g_n|\le W\}\le
                      M\frac{W}{\sqrt{n-T_0+1}} .                 \tag{11}
$$
Here M and $W_0$ depend only on $\alpha$. In this section M is
a constant in an induction, unrelated to the modulus in §3.
We give the details to avoid any dependence on a quantitative
central limit theorem.

Suppose (11) holds at all earlier dates from $T_0$ on. Assume
$M\ge1$ and take an integer $G_0$ sufficiently large for (9)
with $A=5$, to be fixed before $W_0\ge G_0$. For $T_0\le k<n$
write $H_k=H_k^{\rm near}+H_k^{\rm far}$ according as
$|e+j-i|<G_0$ or not. We have
$$
            \|H_k^{\rm far}\|_1
              \le C_\alpha M W_0 G_0^{-2}(k-T_0+1)^{-1/2}.         \tag{12}
$$
Indeed sum (9) for $G=2^jG_0$, $j\ge0$. For
$k-T_0\ge 2W_G$ the probability in (9) is at most
$C M(G+W_0)/\sqrt{k-T_0+1}$ by induction. The same bound holds
trivially when $k-T_0<2 W_G$, since $W_G\le11G$.
This proves (12) with room to spare.

For any $1\le r\le n-T_0$,
$$
  \sum_{k=n-r}^{n-1}\|H_k^{\rm near}\|_1
      \le C_\alpha G_0\sqrt r
            \cdot \frac{M(\sqrt r+W_0)}{\sqrt{n-T_0+1}} .           \tag{13}
$$
If $r\ge(n-T_0)/2$ this follows directly from (10).
Otherwise condition on the history at $n-r$. Even if a
visit is not immediate, after the first hit of the small band
the expected occupation is bounded by (10). It remains to
bound the probability of any hit. On
$|g_{n-r}|\le G_0+\sqrt r$ use (11). On
$$
   G_0+j\sqrt r<|g_{n-r}|\le G_0+(j+1)\sqrt r,\qquad j\ge1,
$$
the chance of a hit given the history is
$O(\exp(-c j^2))$ by the maximal martingale inequality.
Apply (11) to the outer radius enlarged to at least $W_0$
and sum over j. This gives the second factor of (13)
up to a fixed constant.

Take a fixed nonnegative smooth function $\psi$ supported on
$[-2,2]$ and at least one on $[-1,1]$. Test the expansion (3),
restarted at $T_0$, against $\psi((e+j-i)/W)$. The independent
part $P_{T_0}*K^{*(n-T_0)}$ costs at most
$C W/\sqrt{n-T_0+1}$ by the maximum atom bound. The test
applied after $L*K^{*(n-1-k)}$, as a function of the incoming
counts, has supremum bounded by
$$
               C\min\big(W^{-2},W(n-k)^{-3/2}\big).               \tag{14}
$$
In fact on functions of the gap L acts by a centered second
difference times $-1/4$. Put it either on the smooth function,
or on the gap distribution in $K^{*m}$, which is a translate of
$p_{2m}$. The latter second difference has supremum
$O((m+1)^{-3/2})$ by integration of
$4\sin^2(\pi u) |\cos(\pi u)|^{2m}$ over one period. The
test on the integer grid has first norm $O(W)$.

Write $N_0=n-T_0\ge1$. The sum of (14) over k is $O(1)$
by splitting at $n-k=W^2$. Including the further factor
$(k-T_0+1)^{-1/2}$ in that sum gives $O(1/\sqrt{N_0+1})$.
Indeed for $k-T_0\ge N_0/2$ this is immediate. On the earlier
dates (14) is $O(1/N_0)$, uniformly in W. By (12) the far
part thus costs at most
$C_\alpha M W_0 G_0^{-2}/\sqrt{N_0+1}$.

For the near part group $n-k$ dyadically in $(r/2,r]$ with
$r=1,2,4,\ldots$, truncating the last group at $N_0$.
Using (13) and (14), the cost is at most
$$
 \frac{C_\alpha M G_0}{\sqrt{N_0+1}}
 \sum_{r\ {\rm dyadic}}\min(W^{-2},W r^{-3/2})
                           (r+W_0\sqrt r)
         \ll_\alpha \frac{M G_0}{\sqrt{N_0+1}} .
$$
The sum is $O(1+W_0/W)$ by splitting at $W^2$.
Combining all contributions gives the bound
$$
    \frac{W}{\sqrt{N_0+1}}
           \left(C+C_\alpha M(G_0^{-2}+G_0/W_0)\right).
$$
Choose $G_0$ large, then $W_0$ large, so the coefficient of M
in parentheses is at most $1/2$, then take $M\ge2C$ and
$M\ge1$. The base at $n=T_0$ is automatic. This proves (11).

With the fixed choices above, (11) bounds the near part at a
single date by $O_\alpha((k-T_0+1)^{-1/2})$. Equation (12)
gives the same for the far part. For $n\ge 2T_0$ the first
$T_0$ terms of (3) cost $O(T_0/n)$ by (4) and
$\|H_k\|_1\le1$. The rest cost at most
$$
      C_\alpha\sum_{T_0\le k<n}
               \frac{1}{(n-k)\sqrt{k-T_0+1}}
            \ll_\alpha \frac{\log(n+2)}{\sqrt{n+1}} .
$$
For $n<2T_0$ use the trivial bound after increasing the constant.
This proves (1).

## 6. Further endpoint digits

Take X Haar and $b\in\mathbb Z_2$, or simply work modulo
$2^{n+m}$. Write $U_m$ for uniform probability on the m-bit
residues. If $n\ge 2 T_0$, then for every $A>0$ and integer
$G\ge C_{A,\alpha}(m+1)$ we have
$$
 \begin{split}
 &d_{\rm TV}\big(
  \mathcal L(I_n,J_n,X_n\bmod2^m,Y_n\bmod2^m),
                  P_n\otimes U_m\otimes U_m\big)\\
 &\hspace{34mm}\ll_{A,\alpha}
        \frac{G+4^m G^{-A}}{\sqrt{n+1}} .                           \tag{15}
 \end{split}
$$
Thus one may retain any fixed number of endpoint digits with
error $O_{m,\alpha}(1/\sqrt n)$ beyond (1). Even
$m\le B\log(n+2)$ for any fixed B costs at most
$O_{B,\epsilon,\alpha}(n^{-1/2+\epsilon})$ by taking
$G\asymp n^\epsilon$ and then choosing A. Each m-bit endpoint
is equivalent to the next m parities by the parity bijection.

To see this, in place of $H_n$ use the signed count measure with
weight
$$
                  e_0((\lambda X_n+\lambda' Y_n)/2^m)
$$
for a nonzero frequency pair modulo $2^m$. Divide out any common
power of two from the two frequencies and modulus, leaving a
modulus $2^b$ with $1\le b\le m$ and at least one odd frequency.
Here b is used locally for the number of digits. In the last h
steps in the proof of (7) take $N=2^{h+b}$. At suffix count i,
the transform for the first arm vanishes unless
$3^{-i}u+\lambda\equiv0\bmod 2^b$, using the divided frequency.
In the surviving case the entry is the same word-phase average
as in §2 at denominator N. The analogous assertion holds for
the other arm, and since at least one frequency is odd only odd
u contribute to the product.

On each dyadic band of size $G'\ge G$, use (7) with window
$W_{G'}$. The proof of (5) applies uniformly for sufficiently
small $b/h$ depending on its desired power. Indeed there are
only finitely many selected blocks, so $R<t/2$ still holds
after including b extra digits. The terminal frequency
conditions can only delete entries of the final count
vectors. The individual transforms still satisfy the same
Parseval estimate, since they are transforms of single-count
indicators times unit phases. In (8) the modulus becomes
$2^{h+b}$, still less than $|a|3^s$. Thus increasing the
constant in $G\ge C_{A,\alpha}(m+1)$ gives the same (9),
and the proof of (12) gives a bound
$O_{A,\alpha}(G^{-A}/\sqrt{n+1})$ for the norm outside the
small band, using any needed higher power there.

Fourier inversion for the pair of endpoint residues now costs
at most $4^m$ nonzero frequency terms in that region. Inside
$|g_n|<G$ simply charge the mass of the counts, bounded by (11).
This proves (15).

All these conclusions average over the input. In particular (1)
with a prescribed sum $X+Y=z$ yields no estimate of $Q_n(z)$.
