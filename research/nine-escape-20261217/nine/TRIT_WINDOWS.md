# Short intervals of trit frequencies after a binary dilation

**PROPOSED written theorem.** This is a ternary counterpart of
[Frequencies](../coordinator/FREQUENCIES.md). The input is the
[p-adic Subspace Theorem, Theorem 9.2 of Evertse's notes][st]
over the rationals in dimension two. It enters only in §2.
The uncertainty in the starting threshold for the estimates below
is therefore ineffective. For related problems compare [binary
entropy and character decay][entropy].

Use the geometric variables, clock $S_n$, offset $Z_n$ and
character $e$ of [Towers](TOWERS.md). Binary powers in ternary
frequencies and offsets are evaluated modulo $3^n$. For every
$\beta>0$ and $C>0$, all sufficiently small fixed $\epsilon>0$
give the following bound, uniformly in $h_0\in\mathbb Z$ and
integers $|K|\le Cn$:
$$
 \boxed{\displaystyle
 \sum_{a=0}^{B-1}\ \sup_{|w|\le1}
         \left|\mathbb E\,w(S_n)
           e\left(\frac{(h_0+2^K a)Z_n}{3^n}\right)\right|
                \ll_{\beta,C,\epsilon} B^\beta,\qquad
 B=\lfloor 3^{\epsilon n}\rfloor .}                              \tag{1}
$$
The supremum may be taken separately at each frequency. The same
bound holds with the integrand multiplied by
$\mathbf1_{E_n}\mathbf1_{Z_n\in I}$ for any real interval $I$,
including any endpoint conventions. Here
$$
        E_n=\{S_j\ge(7/4)j,\quad 1\le j\le n\}.
$$
This estimate allows **all** binary exponents of linear size,
including $K$ at or beyond the full clock. For instance if $s$ is
prescribed, $K=s$ permits testing the ordinary integer $2^s Z_n$
at total $S_n=s$. The shifted frequency interval need not be
centered at zero.

## 1. A paired representation

Use independent fair bits $e_i$ starting at $i=0$, with $S_j$
the date just after the $j$th one. Let $Q_i=\sum_{u<i}e_u$.
In the ternary character we may use
$$
                    Z_n=\sum_{i\ge0}e_i3^{Q_i}2^{-i-1}
                                    \pmod{3^n}.
$$
Take $N=\lfloor0.97n\rfloor$. Pair the first $2N$ bits at even
dates $i$ and write $g_i=e_i+e_{i+1}$. Except on a set of
probability $O(e^{-cn})$, the event
$$
        \mathcal G=\{|Q_i-i/2|\le0.001n
                       \text{ for all even }0\le i\le 2N\}
$$
holds, by the binomial tail and a union bound. On $\mathcal G$
one has $Q_{2N}<n$, so $S_n$ is fixed after conditioning on
the pair totals and all remaining bits. A mixed pair then contributes
one of two phases differing by
$$
      \theta_i(h)=\frac{d_i(h)}{3^{n-Q_i}}\in[-1/2,1/2),\qquad
      2^{i+2}d_i(h)\equiv h\pmod{3^{n-Q_i}},\qquad d_i(h)\in\mathbb Z .
$$
Use the same definition at $i=2N$. Off $\mathcal G$, set the
phase to zero when $Q_i\ge n$. For each $h$ the expression in
absolute values in (1) is bounded by
$$
       O(e^{-cn})+
             \mathbb E\,\mathbf1_{\mathcal G}
                       \prod_{i:\,g_i=1}|\cos(\pi\theta_i(h))|.    \tag{2}
$$

Mark the pair dates with $|\theta_i|\ge1/16$ and write $R$ for
their number. Marking is determined by the past, before $g_i$
is exposed. Given this past the pair is mixed with probability
$1/2$. Put $r=(1+\cos(\pi/16))/2<1$. The product of the factors
in (2) divided by $r^R$ has expectation at most one **without**
the event $\mathcal G$, by successive conditioning. Thus the cost
of $R\ge\delta n$ in (2) is at most $r^{\delta n}$. Choose
$\delta>0$ small in terms of $\beta$ as below and then $\epsilon$
small enough that both errors summed over $B$ frequencies are
$o(1)$.

## 2. Two choices of the block

Fix any path in $\mathcal G$. On the even pair dates let
$$
                    c_i=4\theta_{i+2}-3^{g_i}\theta_i .
$$
These are integers of absolute value at most six. Indeed the
congruences for the $d_i$ give integrality, and the absolute
value is at most $(4+9)/2$. The integer vanishes if both phases
have absolute value below $1/16$.

Use the following ranges of even dates, with endpoints rounded
inward.
$$
 \begin{array}{c|c}
     K\le1.8n &[1.90n,1.93n]\\
     K>1.8n   &[0.40n,0.60n]
 \end{array}
$$
For any even $s<t$ in the selected range with
$Q_t-Q_s\ge2\epsilon n$, the list
$$
                 (c_s,c_{s+2},\ldots,c_{t-2})                      \tag{3}
$$
determines $a$ in (1) for all sufficiently large $n$,
uniformly in all the choices.

To prove this, suppose two values $a,a'$ give the same list.
Write $\Delta=a-a'$ and
$D_i=d_i(h_0+2^K a)-d_i(h_0+2^K a')$. Iteration gives
$D_s=2^{t-s}D_t$, so
$$
  2^{t+2-K}D_t\equiv\Delta\pmod{3^{n-Q_s}},\qquad
             |D_t|\le3^{n-Q_t}.                                   \tag{4}
$$
If $\Delta\ne0$ then $D_t\ne0$ since
$3^{n-Q_s}>B$. Put $P=t+2-K$.

* In the first range $P\ge0.1n$. Take
  $x=2^P D_t$, $y=x-\Delta$. Then $y$ is divisible by
  $3^{n-Q_s}$ and $y/x\to1$ since $|\Delta|<B$.
* In the second range $-P\ge(n-Q_t)\log_2 3+0.07n$ for
  large $n$. This follows from $t\le0.60n$ and
  $Q_t\ge t/2-0.001n$. Take $x=2^{-P}\Delta$, $y=x-D_t$.
  Again $3^{n-Q_s}\mid y$ and $y/x\to1$.

In both cases $x,y$ are nonzero integers for large $n$,
of height at most $2^{(C+6)n}$. At infinity use the forms
$x,x-y$, and at two and three the forms $x,y$. With
$|p|_p=p^{-1}$ the product is at most
$$
  |x|\,|x-y|\,|xy|_2\,|xy|_3
       \le |\Delta D_t|3^{-(n-Q_s)}
       \le 3^{\epsilon n-(Q_t-Q_s)}\le 3^{-\epsilon n}.            \tag{5}
$$
This is bounded by a fixed negative power of the height. By the
cited theorem the solutions lie on finitely many rational lines
through zero. Since $y/x\to1$ uniformly only $y=x$ could persist,
impossible for either choice. This proves the asserted injection.
Using different ranges is important when $2^K$ is comparable to
the power multiplying the numerator in (4).

## 3. Count the sparse lists

Use disjoint complete blocks of even length
$L=2\lceil4\epsilon n\rceil$ starting at the first even date in
the chosen range. For $\epsilon$ sufficiently small their covered
length $D$ is at least $0.025n$. Their total increase in $Q$ is
at least $D/2-0.002n\ge0.4D$ on $\mathcal G$. Blocks with
$Q_t-Q_s<2\epsilon n$ contribute at most $D/4$ altogether.
Consequently the remaining blocks cover at least $0.15D$
dates in total and (3) is injective on each one.

For $R<\delta n$ at most $2\delta n+1$ of all the integers $c_i$
can be nonzero. Some injective block has at most $2000\delta l$
nonzero entries among its $l=L/2$ pairs for large $n$.
Put $u=2000\delta<1/2$. There are at most
$$
           2^{l(h_2(u)+u\log_2 12)}
$$
such lists by the binomial bound, with $h_2$ binary entropy.
Choose $\delta$ so that
$4(h_2(u)+u\log_2 12)<\beta\log_2 3$. The number of blocks
is bounded for fixed $\epsilon$. Summing over blocks proves a
bound $O(B^\beta)$ on the number of frequencies with
$R<\delta n$ on each path. Take the expectation in (2) to
obtain (1).

## 4. Conditioning and physical intervals

We can prescribe any first $d\le n/3$ gaps of total $u\le C'n$,
with arbitrary fixed $C'$. The bound (1) holds for the conditional
law, with the constant now depending also on $C'$. Indeed
$$
                        Z_n=Z_d+3^d2^{-u}Z'_{n-d}.
$$
The first term only introduces a phase of modulus one, the new
dilation is $K-u$, and the shift is multiplied by $2^{-u}$.
The interval parameter for the remaining gaps is
$\epsilon n/(n-d)\in[\epsilon,3\epsilon/2]$. The proof above
is uniform over this compact range on choosing $\epsilon$ small
enough, with $|K-u|/(n-d)$ bounded. This also permits
multiplication by a bounded function of the prescribed prefix.

For the assertion with real marks, take $d=\lfloor n/4\rfloor$
and use $E_d,\ Z_d\in I$ on the prefix. Discard $S_d>8d$,
of exponentially small probability. The probability of
$E_d\setminus E_n$ is exponentially small by the geometric
lower tail. On $E_n$ the real displacement $Z_n-Z_d$ is at
most $C_0 e^{-\gamma d}$ with
$\gamma=(7/4)\log 2-\log 3>0$, $C_0=(2^{7/4}-3)^{-1}$.
For each fixed $u=S_d$ different words have different integer
numerators $2^u Z_d$, as shown in [Transfer §1](TRANSFER.md).
A boundary interval of this size thus costs at most
$C_0 e^{-\gamma d}+2^{-u}$ at each total. Summing
$d\le u\le8d$ leaves an exponentially small error. All these
errors remain negligible after summing the $B$ frequencies for
small enough $\epsilon$.

Finally for any cyclic interval $J$ of at most
$3^{(1-\epsilon)n}$ consecutive residues, the same hypotheses
as in (1) give
$$
                \Pr(2^K Z_n\in J\bmod3^n)
                         \ll 3^{-(1-\beta)\epsilon n}.            \tag{6}
$$
Indeed center the Fejér kernel of order $\lfloor B/4\rfloor$ on
$J/3^n$. Its value there is $\gg B$ and its Fourier coefficients
are bounded by one with support in $(-B,B)$. Apply (1) twice.
The analogue conditional on the prescribed prefix follows too.
At a fixed clock $|s-2n|\le D_0\sqrt n$ the same argument with
$w=\mathbf1_{\{s\}}$ and Stirling costs only an extra factor
$O_{D_0}(\sqrt n)$ after conditioning.

## Boundary

[check_windows.py](check_windows.py) checks the paired ternary
phases, carry identities, both cases of (4) and (5), and the
frequency shift under a prefix. It does not test asymptotic
finiteness in the Subspace Theorem. Even (6) permits growth of
the rescaled probabilities on a sparse sequence of addresses.
It does not exclude a fixed escaping component.

[st]: https://pub.math.leidenuniv.nl/~evertsejh/dio17-9.pdf
[entropy]: https://rstation.ai/problems/collatz/papers/30
