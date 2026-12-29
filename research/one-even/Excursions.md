# A rare event that distinguishes cycles from escape

**Explore · PROPOSED, source-qualified.** The only external input
here is the all-pairs relaxed reachability result cited in
[Length](Length.md). The proof works with a random perturbation
of *one fixed launch*. No hypothesis on the density of an
exceptional basin is needed. In particular this gives tests for
arbitrarily sparse counterexamples. Neither test is proved to
have the fast-decay outcome.

## Two stopping rules

Begin at 1. At an odd number always apply $U(x)=3x+1$.
At an even number take $D(x)=x/2$ with probability $1-p$ and
$U$ with probability $p$, independently each time.
Time counts raw letters. Call a choice of $U$ at an even
number a slip. Consider either of the stopping rules

* **Return** at the first positive time the state is 1.
* **Repeat** at the first positive time the state has occurred
  before, including the initial state.

Let $\tau$ be that time. Take **any** integer $L=L(p)$ with
$L\to\infty$, $pL\to0$, for example $\lfloor p^{-1/2}\rfloor$.
Use $q(p)=\Pr(\tau>L)$. Then

| Stopping rule | $q(p)=O_A(p^A)$ for every fixed $A>0$ if and only if |
|---|---|
| Return | Every positive ordinary Collatz orbit reaches 1 |
| Repeat | Every positive ordinary Collatz orbit is eventually periodic |

In each remaining case there are **integers** $r,m\ge1$, independent
of $L$, such that
$$
                       q(p)\sim m p^r .                         \tag{1}
$$
The order is the least number of slips needed to enter a bad
ordinary orbit from 1. For Return, bad means never visiting 1.
For Repeat, bad means escaping to infinity. In particular these
are alternatives concerning the *ordinary deterministic map*.
When both orders are finite, the Return order is at most the
Repeat order.

The same tests can use finite rational experiments only. At
$p=1/k^2$, run for $k$ letters. Either the tail is smaller than
every inverse power of $k$ or it is asymptotic to $m/k^{2r}$.
The statement has no effective cutoff in $k$.

## Proof

In either case badness is invariant under one ordinary transition.
Every ordinary counterexample supplies a bad unit, by moving
forward through a multiplication if needed. Reach it from 1 by
the [all-pairs theorem][all]. Take an entry path stopping at its
first bad state, of minimum slip cost $r$ and then minimum length.
It cannot revisit a state, since cutting out the loop would
decrease length without increasing cost. Its last move is a slip.
Thus it is legal under both stopping conventions up to entry.
If there is no bad orbit set $r=\infty$.

For a fixed $j<r$ there is a **finite** bound on the number of
letters one can follow without stopping using at most $j$ slips.
Indeed with no slip one must stop by the ordinary cycle.
To add another slip, place it at an even state before the current
stop. There are only finitely many possible prefixes by induction.
From each new endpoint the deterministic tail stops in finite time,
since the new cost is still less than $r$. This is valid for Repeat
even if the earliest stopping state belongs to the prefix.

If $r=\infty$ the event requires at least $j+1$ slips among a
bounded number of initial trials for all large $L$. This costs
$O_j(p^{j+1})$, proving fast decay. If $r<\infty$, the same
argument gives a fixed finite set of possible prefixes ending
exactly at the $r$-th slip before or at stopping. Each has
probability $p^r(1-p)^d$ with $d$ its number of divisions.
Let $m$ count those entering bad states. The preceding paragraph
gives $m>0$. In the absence of more slips, each of these prefixes
survives forever. In the Repeat case all preceding states were
non-escaping and the escaping tail is simple. Every other prefix
either stops immediately or has bounded remaining life without
another slip. Thus, for all sufficiently large $L$,
$$
 q(p)=\sum_{\text{bad prefixes}}p^r(1-p)^d + O(p^r pL).
$$
This proves (1). In this proof one can replace the external input
by restricting the conclusion to orbits reachable from 1.

## Waiting time in a single noisy orbit

For Return there is also a limit with **no resets**. Let $W$
be the first time the process has been away from 1 for $L$
consecutive letters. When $r<\infty$,
$$
                      \frac{m p^r}{3} W
                     \ \Longrightarrow\ {\rm Exp}(1).            \tag{2}
$$
When $r=\infty$, for every $A>0$ the probability $W\le p^{-A}$
goes to zero faster than any power of $p$.

Indeed start independent excursions from 1 after each return.
Each trial ends after $\min(\tau,L)$ letters. Success has probability
$q(p)$ and a successful trial takes $L$ letters. The number of
failed trials is geometric on $\{0,1,\ldots\}$ and, given that
number, their lengths are independent with the failure law.
For large $L$ all failures have length at least 3 and their
conditional mean is $3+O(p L)$, since two ordinary even moves
give a return at time 3. Thus $q(p)$ times the total excess over
three letters per failure goes to zero in mean. Also $q(p)L=o(1)$.
The geometric limit gives (2). For $r=\infty$ use a union bound
over possible trial starts.

## Either sign and the use of the certificate

The same argument for Repeat works from $-1$ with the raw map
on negative integers. It detects an escaping negative orbit.
To see why the same reachability input suffices, first extend the
[pinned criterion](Length.md) to $x,y<0$. With the counts $a,b$
fixed, translate the endpoints to
$$
                      x+2^b C,\qquad y+3^a C
$$
with $C$ a sufficiently large multiple of 128. The window tests
are unchanged. Translate the resulting word back. The change at
every prefix with $i$ multiplications and $j$ divisions is
$3^i2^{b-j}C$, even before any next division. Thus the word is
legal and all intermediate states are negative by induction.
To reach $-w$ from $-n$ first apply $U$ repeatedly to reach
$-x$ with $x>w+3$. Choose $d$ inside the window for $-x$ by
putting $2^b/3^a$ inside the corresponding open subinterval of
$((x-5/2)/w,(x-1/2)/w)$. This is possible by irrationality
of $\log_2 3$, with $a\ge2,b\ge0$. This proves all-pairs
reachability on the negative side for unit destinations.

For Return replace the distinguished state by the union of
the three known negative cycles and allow the experiment to
start at any of their finitely many states, each with positive
probability. The same proof with this stopping set detects
any orbit missing all three. For a uniform initial choice
the coefficient is then the number of first bad prefixes
divided by the size of the set.

See [Counts](Counts.md) for a deterministic prescribed-count
test and [shadow.py](shadow.py) for finite checks.

[all]: https://github.com/Leeham06972452/relaxed-collatz-conjecture/blob/a6790f95a53b4ff213d022bc57b35788e68a719a/paper.tex
