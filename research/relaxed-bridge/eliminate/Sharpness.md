# The exact one-edit cost at a long odd run

**Explore · PROPOSED, elementary proof.** We separate one from two
edits in the finite dyadic descent model of [Two](Two.md).
The obstruction concerns the number of odd inputs used by an ordinary
competitor. It does not give a lower bound on the number of violations
needed to reach 1 without a clock restriction.

Use the ordinary shortcut $T$ and its edited odd step
$x\mapsto (27x+13)/2$ from [Two](Two.md). Let $N=n+1$, where
$n\ge256$, and suppose $2^B3^A\mid N$ with $B\ge1$, $A\ge0$.
For $1\le t\le b\le B$, replace just shortcut $t$ by the edit.
Write $Y$ for the value after $b$ shortcuts, and $a$ for the number
of multiplications, counting three at the edit. Every unedited
departure through $B$ would be odd. Thus a single extra multiplication
at any initial raw even site, followed by ordinary moves, gives exactly
one of these edited words.

Let $\lambda=\sqrt8/3$ and write

$$
  \beta_t(d)=8\,2^{(t-1)/2}\lambda^d,\qquad
  d_t=\min\{d\ge0: t+d\text{ odd},\ \beta_t(d)<1\}.
$$

**Theorem.** Suppose $0<m<n$ and $T^L(m)=Y$ for any $L\ge0$.
If $p$ of those $L$ departures are odd then

$$
                    p-a\ge\min(A+1,d_t).
$$

If $A\ge d_t$ the minimum is exactly $d_t$ and only one $m$
attains it, for every choice of terminal date $b$ above.

For example $d_1=36$, since the relevant even indices 34 and 36
give $2^{54}>3^{34}$ and $2^{57}<3^{36}$ respectively.
If $2\cdot3^{36}$ divides $N$, the unique cheapest meeting at
$t=b=1$ uses

$$
       m=2^{57}N/3^{36}-5,\qquad L=58,\qquad p=39.
$$

The excess grows as $(\log 2)/(\log(9/8))$ times the delay $t$,
up to an absolute additive constant, when the ternary precision is
sufficient.

## Why two edits are necessary for a finite dyadic table

Consider any finite cover of the positive integers above 1 by
progressions $n=2^D k+r$. Require a fixed forward word on each class
using at most one edit, with endpoint $T^L(m)$ for an integer affine
$m=m(k)$ satisfying $0<m<n$. The ordinary comparison word can be
arbitrarily long, but is fixed on the class. Such a cover is impossible.
The same argument permits a fixed finite lower cutoff.

Indeed choose $n=2^B-1$ above the cutoff, with $B$ larger than all
forward clocks. Comparing slopes gives

$$
          2^{D-b}3^a = 2^{-L}3^p\cdot \mathrm{slope}(m),
$$

so $p\le a$. With an edit this contradicts the theorem already at
$A=0$. Without an edit the terminal value is $(3/2)^bN-1$ and $a=b$.
Undo the ordinary comparison word also from $-1$. Since $p\le b$
this is integral by the argument below. If its starting value is
$-M$, each reverse even move doubles the magnitude and each reverse
odd move sends $M$ to $(2M+1)/3\le M$. Hence $M\le 2^{L-p}$ and

$$
            m\ge2^{L-p}\big((3/2)^{b-p}N-1\big)\ge n.
$$

In particular the two edits in [Two](Two.md) are sharp in this
model. The theorem allows extra ternary information, unbounded
forward delays and fixed individual starts outside that model.

## Proof of the theorem

The signed comparison uses the idea of
[PR 146, negative five](https://github.com/GettysburgResearch/collatz/blob/90dc571ae9d40848b1b48d8cdbe63cf1f8df4d14/research/upper-bit-mergers/NEGATIVE_FIVE_CHECKPOINT.md).
In its weight formula the exceptional argument printed as 8 must
be **7**. For example $S(5)=7$ below requires $4W(7)\ge200$.
We give the full calculation to avoid relying on the typo.

On positive magnitudes of negative iterates the map is
$S(2v)=v$, $S(2v+1)=3v+1$. Set $W(7)=50$ and $W(x)=x^2$
otherwise. For any trajectory ending on the cycle
$7\to10\to5\to7$ all magnitudes are at least 5 since
$\{1,2,3,4\}$ is forward invariant. On that trajectory

$$
           4W(Sx)\ge8^{x\bmod2}W(x).
$$

At even $x$ this follows by halving. The special odd cases 5 and 7
have equality and for $x\ge9$ the odd case follows from
$(3x-1)^2\ge8x^2$. Equality holds throughout the displayed cycle.

The word at $n$ is the signed word at $-1$ through date $b$, since
the initial difference is divisible by $2^b$. The edit changes $-1$
to $-7$. Set $l=b-t$, $c=S^l(7)$, and let $q$ count the odd inputs
in these $l$ steps. Thus

$$
   Y=3^a N/2^b-c,\quad a=t+2+q,\qquad
   \sqrt{W(c)}=5\sqrt2\,8^{q/2}/2^l.
$$

Put $d=p-a$. It remains to consider $d\le A$. The ordinary comparison
word from $m$ can be undone from both $Y$ and $-c$. Their difference
is divisible by $3^p$. An inverse halving doubles the difference,
and an inverse odd step multiplies it by $2/3$ while one factor of
three remains available. Every reverse step on the signed path is
therefore integral with the prescribed parity. If the signed start
is $-M$ we have $S^L(M)=c$ and

$$
       m+M=2^{L-b}3^{-d}N,\qquad
       2^L\ge M8^{p/2}/\sqrt{W(c)}.
$$

Combining these yields

$$
             m\ge M\left(\frac{\beta_t(d)N}{5}-1\right). \tag{1}
$$

If $M=5$ then necessarily $p-q$ is odd. The path from 5 must
first go to 7 and then follow $l$ more steps, up to complete
turns of the cycle. For $c=5$ this means $L$ can also be zero or
otherwise shorter by complete turns. Each turn changes the odd
count by two. Hence when $t+d$ is even, $M\ge7$ because 6 goes
to 3.

Suppose $d<d_t$. For $d\le0$ (1) already contradicts $m<n$.
For positive $d$ with $t+d$ even, $\beta_t(d-1)>1$, since the
odd-parity ratio is a power of two divided by $3^{d-1}$ and
cannot be 1. Therefore $m\ge7(\lambda N/5-1)>n$.

For positive $d$ with $t+d$ odd we have
$\beta_t(d)=2^{(t+5+3d)/2}/3^d>1$. The gap
$(\beta_t(d)-1)N$ is at least $2^t$, by $2^t3^d\mid N$.
At $t\ge2$ this is at least four, giving
$m\ge\beta_t(d)N-5\ge n$ by (1). At $t=1$ the ratio is at least
$2^{54}/3^{34}>1.08$, again sufficient because $N\ge257$.
This proves the lower bound.

Finally suppose $d=d_t\le A$, and put $2j+1=t+2+d$. The integer

$$
              m=2^{3j+1-t}N/3^d-5=\beta_t(d)N-5
$$

lies strictly between 0 and $n$, since $8/9<\beta_t(d)<1$
by minimality at the preceding same-parity index $d-2$.
The difference $m+5$ is divisible by $2^{3j+1}$.
The first $3j+1$ shortcuts at $m$ therefore reproduce the parities
of the signed orbit from $-5$ to $-7$, with $2j+1$ odd inputs.
The ordinary endpoint is $3^{t+2}N/2^t-7$, precisely the edited
value at $t$. Append the $l$ common steps to reach $Y$.

If another minimizer existed, (1) and $\beta_t(d)>8/9$ would
exclude $M\ge7$. Thus $M=5$. The orbit on the signed cycle fixes
the length uniquely given the terminal phase and the odd count.
The equation for $m+M$ now fixes $m$ itself.
