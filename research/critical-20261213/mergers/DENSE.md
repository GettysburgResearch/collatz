# Positive density at every fixed logarithmic saving

**Proposed strengthening of [SHORT](SHORT.md) on a shorter range
of scales.** Use the same definitions and inputs. For any fixed
$A\ge 1$ and
$$
                         (\log X)^{-A}\le\Delta\le 1
$$
the count in SHORT can be replaced by
$$
             \boxed{\quad
               \gg_A \frac{\Delta X}{2^r y}\exp(-K H^2/u).
             \quad}                                                \tag{1}
$$
Thus for fixed admissible $y$ and $H=O(\sqrt{\log X})$,
a positive fraction of **every** such interval has the specified
first-arrival blocks when $r=0$. The factor $2^{-r}$ holds for
any prescribed $r\le H$ low bits.

We use the same proof as SHORT, taking $\Delta=(\log X)^{-A}$
and **replacing**
$$
                  H_0\quad\text{by}\quad \lfloor K_0\sqrt L\rfloor
$$
for a large constant $K_0$ depending on A. In SHORT §1 the count
of eligible $w$ in (2) is now $\gg_A W/y$ by TARGET (3).
The lift in §4 then gives (1), provided a positive fraction of
the dates on each arc work. Below we replace §§2–3 to prove this.
The main point is to test entire families of possible states at
once. This avoids a logarithmic loss in the odd count error.

## 1. Uniform digits and simultaneous deviations

For any fixed $E>1$ the proof of [ROTATION](ROTATION.md)
also gives total variation $o(L^{-20})$ for
$$
             M^{.30}\le B\le M^E,\qquad k\le c_E L
$$
with a sufficiently small $c_E>0$. Indeed with $W$ in the
exponential sums of that proof between $M^{.29}$ and $M^{E+1}$,
the polynomial degree $d$ is bounded in terms of E. Thus
ROTATION §1 gives a power saving by the penultimate display
there. All errors in §2 also save a fixed power. Taking frequencies
through a sufficiently small power of M in §3 gives discrepancy
$O_E(M^{-\delta_E})$ for some $\delta_E>0$, choosing $c_E$
small enough to keep $B/2^k\ge M^{.29}$. Decrease $c_E$ once
more to sum over $2^k$ residues. For $B<M^{.30}$ we use the
continuous comparison proved in SHORT §2. Its error is
$O((W+B)M^{-1+o(1)}+2^k W/B)$.

Here is a maximal bound for a fair $k$-bit input $z$ and the
entire list
$$
          z'=3^h z+e,\qquad 0\le h\le P,\quad |e|\le 2^P,
                         \qquad P=\lceil 4\sqrt k\rceil.
$$
For sufficiently large k and $v\ge1$,
$$
    \Pr\left(\max_{z',\,0\le t\le k}|p_t(z')-t/2|>C v\sqrt k\right)
                   \le C\exp(-c v^2).                              \tag{2}
$$
Use the first $t_0=\lceil C_0 P\rceil$ steps with their trivial
deviation bound, choosing $C_0$ large in [BLOCK](BLOCK.md).
At times $t=2^l t_0<k$ the expected number of distinct formulas
is $O(1+P/\sqrt t)$ by BLOCK (3). Given the first t bits, each
formula has a fair parity continuation up to $n=\min(t,k-t)$
steps because it has odd slope on the unread integer. By the
maximal Hoeffding bound on the fair partial sums, the probability
that some formula has a continuation prefix of length $j\le n$
with deviation from $j/2$ exceeding
$v\sqrt{4t(1+\log(k/t))}$ is at most
$$
             O\left((1+P/\sqrt t)\exp[-8 v^2(1+\log(k/t))]\right)
$$
after averaging the union bound. The probability bound follows
also by applying Doob's inequality to the exponentials of the
centered partial sums. Sum the probabilities over these t.
The thresholds have sum $O(v\sqrt k)$ by geometric decay.
This proves (2).

We also need the errors $d'$ in
$$
               T^k(z')=3^{h+p_k(z')}2^{-k} z+d'.
$$
Their maximum absolute value exceeds $L^{10}$ with probability
$O(k/L^5)$, since the expected sum of $\sqrt{|d'|}$ over
distinct formulas is $O(k)$ by the recurrence of BLOCK §2.
Both this assertion and (2) are events on the initial k bits
and thus transfer with the stated total variation error.

## 2. Testing the possible counts in groups

Fix an arc $I_w$ as in SHORT §1. Use $b=O_A(L)$ from that
section, and take $F\ge 2$ large depending on A, followed by
$K_0$ sufficiently large depending on F and A. Plan advances
starting at $s=0$ until reaching or passing
$S=\lceil 2b+4F\sqrt L\rceil$. At each start $s<S$ put
$$
        D_s=\log_2(V/W)-(1-\gamma/2)s,\qquad
        k=\lfloor \epsilon_A D_s\rfloor
$$
and advance by k. Here $\epsilon_A>0$ is a sufficiently small
constant. By the definition of b we have
$K_0\sqrt L/32\le D_s\le C_A L$. The $D_s$ decrease
geometrically with ratios bounded away from zero and one in
terms of A, since the next one is $D_s-(1-\gamma/2)k$.
In particular there are $O_A(\log L)$ planned advances,
all of length $\gg_A\sqrt L$.

At each start partition the possible nonnegative counts
$$
                        |a-s/2|\le F\sqrt L
$$
into consecutive groups of at most $\lfloor\sqrt k\rfloor$
integers. With $a_0$ the first count in a group put
$$
         B_0=V3^{a_0}2^{-s},\qquad z=\lfloor B_0 2^{\theta_m}\rfloor.
$$
Then $\log_2(B_0/W)\ge D_s/2$ and $B_0\le M^{E_A}$ for a
constant $E_A$ independent of F and $K_0$, once $M$ is large.
Thus for a uniformly selected date on the arc the first k bits
of z have total variation $o(L^{-20})$ from uniform by §1,
choosing $\epsilon_A$ small enough for both ranges.

Test (2) and the maximum offset bound for each group, using
$$
                  v=C_1\sqrt{1+\log F+\log(L/k)}
$$
and $k\le L$ by our choice of $\epsilon_A$. There are
$O(1+F\sqrt{L/k})$ groups per advance. Taking $C_1$ sufficiently
large, depending on A, the total failure probability is less
than $1/2$. Indeed the combined exponential tails sum to
$O_A(F^{-2}\sum_s k/L)$ with an arbitrarily small implied
constant, and the offset and total variation errors contribute
$o(1)$. Also
$$
                    \sum_s C v\sqrt k
                    \ll_A (1+\sqrt{\log F})\sqrt L
                    < F\sqrt L/2                                  \tag{3}
$$
for F large enough after fixing $C_1$. The sum bound follows
by grouping k in dyadic intervals, each containing $O_A(1)$
lengths by geometric decrease. These choices are independent
of $K_0$.

## 3. Realizing the tests on the actual integer

For a successful date follow the candidate $v_m$ in SHORT.
At each planned start write $a=p_s(v_m)$ and
$$
             E_s=T^s(v_m)-R_m3^a2^{-s}.
$$
Initially $|E_0|\le1$. As long as $|E_s|\le 2L^{10}$ and
$|a-s/2|\le F\sqrt L$, the current integer belongs to the
tested family of its group. Indeed put $h=a-a_0\le\sqrt k$,
so the integer differs from $3^h z$ by at most
$2L^{10}+3^h\le 2^P$. Its parity deviations throughout the
advance therefore satisfy (2). Its new error at the end is
bounded by
$$
             |E_{s+k}|\le L^{10}+3^{h+p_k(T^s(v_m))}2^{-k}
                         \le 2L^{10},
$$
because $z$ differs by at most one from $B_0 2^{\theta_m}$
and $p_k\le k/2+C v\sqrt k$ with $v=o(\sqrt k)$.
Together with (3) this closes the induction, giving
$|p_t(v_m)-t/2|\le F\sqrt L$ at every date through S.

At any intermediate date the multiplier on every suffix of
the current advance is at most $2^{2\gamma C v\sqrt k}$ by
subtracting two prefix estimates. The additive term per step
is at most $1/2$, so the absolute error is bounded by
$(2L^{10}+k)2^{2\gamma C v\sqrt k}\le 2^{H_0/100}$
for sufficiently large $K_0$ by (3). The leading term stays
above $W$ through S since
$\log_2(V/W)-(1-\gamma/2)S-\gamma F\sqrt L>0$.
Hence all actual states stay above y, and b odd departures
are attained at a date $s$ with $|s-2b|\le2F\sqrt L$.
Now $i=i_0+2b-s\in[0,H_0/8]$ in SHORT (3). The same bound
$|T^s(v_m)-2^i w|\le 2^{H_0/4}$ and subsequent first-arrival
argument prove (1).
