# A short-window argument for the marked trit character bound

**Explore · PROPOSED.** This is a self-contained route to the primitive
character input of [PR 237, TAO §2 (4)][T]. The test comes from
Tao's paired-gap argument as explained there. The proof below studies
the first exit above a fixed power of two and does not assume a
large-deviation theorem from that source. This estimate concerns
random inverse words, with no assertion of randomness on any
fixed ordinary forward orbit.

Take independent gaps G with $\Pr(G=g)=2^{-g}$ for $g\ge1$.
Write $S_i=G_1+\cdots+G_i$ and
$$
 Z_n=\sum_{i=1}^n 3^{i-1}2^{-S_i},\qquad Q=3^{n+1}.
$$
Use modular inverses of two in the residues. For every $A>0$,
uniformly in integers $\xi$ prime to three and functions $|v|\le1$,
$$
        \left|\mathbb E\,v(S_n)\exp(2\pi i\xi Z_n/Q)\right|
                                      \ll_A n^{-A}.               \tag{1}
$$
In the exponential take any integer representative of $Z_n\bmod Q$.

## 1. Tests before the next pair is read

Group consecutive gaps into pairs, with an optional last singleton.
Use zero-based pair indices i. The totals $B_i=G_{2i+1}+G_{2i+2}$
are independent with $\Pr(B=b)=(b-1)2^{-b}$ for $b\ge2$, mean
four and an exponential tail. Before pair i put
$$
              m_i=n+1-2i,\qquad s_i=S_{2i}+2 .
$$
Call i white if the centered integer $k_i\equiv\xi 2^{-s_i}
\pmod{3^{m_i}}$ satisfies $|k_i|>\epsilon 3^{m_i}$, where
$\epsilon=1/100$. Otherwise call it black and give it the nonzero
integer colour
$$
                               a_i=2^{s_i} k_i .
$$
All tests are predictable from the past.

Given the totals, the splits are independent and uniform. At
$B_i=3$, the two choices change $Z_n$ by
$\pm 3^{2i}2^{-s_i}$. Their average gives an absolute Fourier factor
$|\cos(\pi k_i/3^{m_i})|$. The remaining factors have absolute value
at most one, including the mark, since $S_n$ is fixed after also
revealing any last gap. Thus the left side of (1) is bounded by
the expectation of $c^J$, where $c=\cos(\pi\epsilon)<1$ and J
counts white indices with $B_i=3$.

Let W count all white indices. With $p=\Pr(B_i=3)=1/4$ and
$u=1-p+pc$, the process $c^J u^{-W}$ through successive pairs
has expectation one, by predictability. Thus
$$
                     \mathbb E c^J\le\Pr(W<L)+u^L.               \tag{2}
$$
We will prove $\Pr(W<C\log n)\ll_{A,C}n^{-A}$ for every fixed C.

## 2. One interval with a fixed white budget

At the start of this interval take an arbitrary positive integer M,
$R=\lfloor M/2\rfloor$, $m_i=M-2i$ and
$s_i=s_0+\sum_{j<i} B_j$ with **any** nonnegative integer $s_0$.
Observe $0\le i<\lfloor0.95R\rfloor$. The estimate needed is
$$
        \sup_{s_0,\,3\nmid\xi}
        \Pr(\text{at most H white indices in the interval})=o(1)
                      \quad(R\longrightarrow\infty)               \tag{3}
$$
for every **fixed** integer $H\ge0$. A rate depending on H is
unnecessary.

We first reduce to boundedly many changes of colour. At a black
index i put $V=v_2(a_i)$ and $b_* =\max(2,V-s_i+1)$. If
$B_i<b_*$ and the next index is in the interval, then
$k_i/2^{B_i}$ is an integer of magnitude at most
$(9\epsilon/4)3^{m_{i+1}}$. It must be the next centered residue.
So a different black colour is impossible. On the other hand,
$B_i=b_*$ forces the next index white. Indeed, to divide $k_i$
by $2^{b_*}$ one adds $j3^{m_{i+1}}$ before dividing. The
fraction $j/2^{b_*}$ modulo one has distance at least $1/4$ from
zero, since $v_2(k_i)=V-s_i$ and $b_*-(V-s_i)\in\{1,2\}$.
The correction from $k_i$ is at most $9\epsilon/4$.

Call $B_i\ge b_*$ at such an index a trial, excluding the final
index. Given the past and occurrence of a trial, the probability
of equality is $(b_*-1)/(2b_*)\ge1/4$, and the overshoot
$B_i-b_*$ has tail bounded by $O((l+1)2^{-l})$ at l. These
conditional statements are valid also for successive trials.
One can first sample whether the threshold is reached and then
sample its conditional value. For any fixed $\eta>0$ we may thus
choose constants J and K so that, except with probability at most
$\eta$, having at most H whites entails at most J trials, each
of overshoot at most K. For instance the probability of J trials
with at most H equalities among the first J is bounded by
$\sum_{j\le H}\binom Jj(3/4)^{J-j}$, using the conditional
bound for each prescribed set of failures. Then use a union bound
on the overshoots of the first J.

A run means consecutive black indices with one fixed colour,
maximal inside the interval. We now have at most $L=J+H+1$ runs.
Except with probability $o(1)$, for all subintervals of this
interval,
$$
          |s_j-s_i-4(j-i)|\le\sqrt R\log R .                      \tag{4}
$$
This follows from the exponential moment near zero, using
$\mathbb E\exp(u(B-4))\le\exp(Cu^2)$ for small $|u|$, Markov's
inequality with $|u|$ a small multiple of $(\log R)/\sqrt R$,
and a union bound.

If i and j have the same black colour and $i<j$, then
$s_j-s_i\le\log_2 |k_i|\le M\log_2 3$. By (4) a run has length
at most $0.85R$ for large R. Since there are at most H whites and
at most L runs, there must be two runs of length at least
$\delta R$, say $\delta=1/(100L)$. In a run that long with
first index i, last index j and colour a, (4) gives
$$
     \frac{|a|}{2^{s_j}3^{m_j}}
       \le \epsilon\,2^{2(j-i)\log_2 3-(s_j-s_i)}\le 2^{-c_0 R}  \tag{5}
$$
for $c_0>0$ depending on $\delta$. We used $2\log_2 3<4$.

## 3. The first exit after a long run

Take a long run with a later long run. At the next index $t=j+1$
it must cross the ceiling $V=v_2(a)$. Otherwise (5) would make
the next residue black with the same colour. Thus the last step
was a trial, and
$$
                             s_t=V+p,\qquad 1\le p\le K+2.        \tag{6}
$$
Once crossed this ceiling cannot be revisited, since s increases.
In particular every later black colour is different from a.

The run starts, taken in order, are stopping times before the
next increment. We will use the estimates below for each of the
first L possible starting times i, conditioning on its history
and colour a. The first time after i with $s_t>V$ is also a
stopping time, whether or not the colour lasts that long. The
future increments after that crossing have their original joint
law. This allows us to make the next short-interval estimates
without a union over R possible exits.

Choose constants $\alpha_1<\dots<\alpha_L=1/100$ with
$\alpha_{r+1}=100\alpha_r$, and put
$l_r=\lfloor\alpha_r\log_2 R\rfloor$. Number the subsequent runs
starting at 1. Choose the first subsequent run r with length at
least $l_r$. Such a run exists because a later long run exists.
Its start $i'=t+d$ satisfies
$$
                  0\le d\le H+\sum_{w<r} l_w
                        \le H+(\alpha_r/99)\log_2 R .
$$
Except with probability $o(1)$ we have for this choice
$$
                     s_{i'}-V\le(\alpha_r/2)\log_2 R.             \tag{7}
$$
Indeed at the crossing the excess in (6) is bounded, and, for
each of the finitely many r, the sum of the next
$\lceil H+(\alpha_r/99)\log_2 R\rceil$ increments is at most
$(\alpha_r/3)\log_2 R$ with probability tending to one, by their
mean four. For this estimate the increments can be continued beyond
the observation interval. Apply the stopping-time argument for each
of the first L starts. We do not condition on the future run lengths.

Let $a'$ be the colour at $i'$. Its valuation is at least
$s_{i'}+2(l_r-1)$ by the length of that run. Both colours are
congruent to $\xi$ modulo $3^{m_{i'}}$. Hence
$$
                a'-a=2^V3^{m_{i'}} b
$$
for an **odd** integer b. By (5), $i'-j=O(\log R)$ and $s_j\le V$,
the contribution of a to $|b|$ is below one for large R. The
contribution of $a'$ is bounded using (7). We conclude
$$
 |b|\le 2R^{\alpha_r/2},\qquad
        3^{M-2i'} b\equiv-a/2^V\pmod{2^{2l_r-2}} .                \tag{8}
$$

For fixed b the possible $i'$ are in one congruence class modulo
$2^{2l_r-5}\gg R^{2\alpha_r}$. This follows by taking the quotient
of two solutions, since $v_2(9^k-1)=3+v_2(k)$ for $k\ge1$ by
factoring differences of squares. Also (4) and (6) restrict t to
an interval of length $O(\sqrt R\log R)$ about
$i+(V-s_i)/4$. All these restrictions depend only on the data
known at i and the bounded or enumerated parameters $p,r,b,d$.

For any fixed candidate t with $t-i\ge\delta R$ and any fixed p,
the conditional probability of (6) given the history at i is
$O_\delta(R^{-1/2})$. In fact for $h=t-i$ the sum of $2h$
geometric gaps has point probabilities
$\binom{u-1}{2h-1}2^{-u}$ at $u\ge2h$, bounded by the central
binomial estimate. Counting candidate t from (8), summing over
$O(\log R)$ choices of d, and using $i'=t+d$, gives for fixed r
an upper bound
$$
 O_{H,J,K}\left((\log R)R^{\alpha_r/2}
    (1+\sqrt R\log R\,R^{-2\alpha_r})R^{-1/2}\right)=o(1).
$$
This argument applies conditionally at each of the first L starts,
without conditioning on (4) or any future good event. Those events
were used only to restrict the candidate list on the event to be
bounded. Taking the finite union, then $\eta\downarrow0$, proves (3).

## 4. Return to the full length

Start with $M=n+1$ and use successive intervals as in §2, each
time replacing M by $M-2\lfloor0.95R\rfloor$. The new R is at
least $R/20$. Take $k=\lfloor(\log n)/(3\log20)\rfloor$ intervals.
Their R values tend uniformly to infinity, and all their tests use
complete pairs among the original gaps. The integer $s_0$ changes
from interval to interval but is known at the start of each. By (3)
the conditional probability of at most H whites on any one interval
is at most $p_n=o(1)$ for fixed H.

Given $C>0$, choose H so large that $W<C\log n$ implies at least
half the intervals have at most H whites for large n. The probability
is at most $2^k p_n^{\lfloor k/2\rfloor}$ by successive conditioning,
smaller than $n^{-A}$ for every fixed A eventually. Taking C large
enough in (2) proves (1).

[T]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAO.md
