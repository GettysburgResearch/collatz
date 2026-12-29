# Entropy transported through real affine errors

**Explore · PROPOSED, written proof.** This yields a
[uniform Fourier gap](Gap.md) through a fixed margin from
the bottom, also with polynomial twists and a small amount
of side information. No rate of convergence to Haar measure
at that margin is claimed. Logs and entropies are binary.
Use $e(t)=\exp(2\pi i t)$ and let $[x]_m$ denote least
nonnegative residue.

## 1. Real sequence lemma

Let $u_0,\ldots,u_{N-1}$ be real numbers. Put $n=\log N$.
Fix $C,\eta>0$ and an integer $d\ge0$. Take an integer $K\le C n$
and assume for a uniform date $i$ that
$$
                   H([\lfloor u_i\rfloor]_{2^K})\ge\eta n.      \tag{1}
$$
Assume at all but at most $N^{1-\eta}$ transitions
$$
                2^{a_i}u_{i+1}=3^{b_i}u_i+\epsilon_i,\qquad
     a_i\in\{1,2\},\quad b_i\in\{0,1\},\quad
                           |\epsilon_i|\le 2^{-L}.              \tag{2}
$$
The inputs need not be independent. For a real polynomial
$P$ of degree at most $d$, arbitrary labels $S_i$ and a
real-valued function $G$ of the labels set
$$
 Y_i=\big\lfloor 2^L\{u_i+P(i)+G(S_i)\}\big\rfloor .
$$
There are $c,c'>0$ and $L_0$ depending only on $C,\eta,d$
such that for sufficiently large $N$ and integers
$L_0\le L\le c n$,
$$
                    H(Y_i\mid S_i)\ge c'L-H(S_i).               \tag{3}
$$

In particular if $H(S_i)$ is at most a fixed constant, take
a sufficiently large **fixed** $L$ in (2). Then for some
fixed $\delta>0$,
$$
      \left|\frac1N\sum_i e(u_i+P(i)+G(S_i))\right|\le1-\delta .  \tag{4}
$$
Indeed take $c'L-H(S_i)>3$. If the modulus tends to one,
outside $o(N)$ dates the phases are within $2^{-L-2}$ of
one common point on the circle, by the mean square distance
from a suitable unit complex number. Thus $Y_i$ takes two
values or fewer except with probability $o(1)$ and
$H(Y_i)\le1+o(1)$, a contradiction. The same proof allows
$H(S_i)\le c'L/2$ with $L$ large and fixed.

## 2. Encoding by spaced observations

Set $h=\lfloor L/10\rfloor$ and $m=\lceil K/h\rceil$.
For each sampled start $i$ record $(Y,S)$ at $i+jh$ for
$0\le j\le m$, reducing date indices cyclically. The joint
entropy cost is at most
$$
                         (m+1)(H(Y_i\mid S_i)+H(S_i)).
$$
Flag starts crossing the end or including a bad transition
in the next $mh$ steps. This costs at most one bit and the
flagged fraction is $O(mh(N^{-1}+N^{-\eta}))=o(1)$. At these
starts record the integer residue from (1) directly,
at total expected additional cost $o(n)$.

For a remaining start, provide $P(i+jh)$ modulo one to
accuracy $2^{-L}$ for all $j$. This costs
$O_d(L+\log(n+1))$ bits **in total**. Indeed expand as a
polynomial in $j$, reduce each coefficient modulo one and
quantize to a mesh at most
$2^{-L}/((d+1)(m+1)^d)$. Subtract these phases and the
known label phases from the recorded observations. We now
have numbers $f_j$ approximating $u_{i+jh}$ modulo one
to $2^{1-L}$, say representatives in $[0,1)$.
Write $u_{i+jh}=z_j+f_j+r_j$ with $z_j\in\mathbb Z$
and $|r_j|\le 2^{1-L}$. We can additionally record the
bounded difference $\lfloor u_i\rfloor-z_0$ at constant cost.

On each length-$h$ block give the two sums
$A=\sum a_i,\ B=\sum b_i$. This costs at most
$2m\log(2h+1)+O(1)$ bits altogether by counting lists.
By (2) the real iterates satisfy
$$
        |2^A u_{i+(j+1)h}-3^B u_{i+jh}|\le h\,12^h 2^{-L}.
$$
Indeed each error is multiplied by a power of two from the
preceding steps and a power of three from the following ones.
It follows that $2^A z_{j+1}-3^B z_j$ is the unique nearest
integer to $3^B f_j-2^A f_{j+1}$ for sufficiently large $L$,
since $(h\,12^h+2(3^h+4^h))2^{-L}<1/2$.
These integer relations determine $z_0$ modulo
$2^{\sum A}$, by composing and inverting the odd factor.
Since $\sum A\ge mh\ge K$, the residue in (1) is recovered.

We have proved
$$
 \eta n\le (m+1)(H(Y_i\mid S_i)+H(S_i))
   +O_d(L+\log(n+1))+2m\log(2h+1)+o(n).
$$
First take $c$ small so that the term linear in $L$ is
at most $\eta n/8$, then $L_0$ large so that the block
totals cost at most $\eta n/4$. The remaining logarithmic
and negligible terms are absorbed for large $N$. As
$m+1\ll_C n/L$ this proves (3).

The use of a single integer residue in (1) is important.
It permits very large or even negative trajectories, but
it must be justified separately for any application. For
instance a string of all odd shortcut departures from
$2^{N+1}-1$ cannot give the desired uncertainty about
low physical bits.
