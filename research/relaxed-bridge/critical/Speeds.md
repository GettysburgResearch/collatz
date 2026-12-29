# Two exceptional observation speeds on a single binary expansion

**Explore · PROPOSED, source-qualified.** Combine the run bound
of [Prefixes](Prefixes.md), the almost sure component theorem
of [empirical prefixes](erase/Prefixes.md), and the simultaneous
clock theorem of [PrefixClocks](erase/PrefixClocks.md). These
are used with their respective analytic inputs. This is an
ordinary positive-integer result. We identify the coefficient
of a finite experiment without evaluating the escape density.

## 1. A uniform statement

Fix $u\in[1,2)$, and let $X_s=\lfloor2^s u\rfloor$.
Take the empirical distribution of the following **$m$ outputs**,
using one launch at each $s\in[m,2m)\cap\mathbb Z$:
$$
           Z_s=T^{N+\lfloor v(s-m)\rfloor} X_s,\qquad
                         N\ge10m,\qquad v\ge0 .
$$
Write $H_m(N,v)$ for the Shannon entropy in bits of that
histogram, counting equal integers together. All randomness
in the entropy calculation is the uniform choice of $s$,
with the real number fixed. Put
$$
     \rho=1-\tfrac12\log_2 3,\qquad
     d(v)=\min(1,|v-1|,|v-1/\rho|).
$$
Then for Lebesgue almost every $u$, with $e$ the natural
density of escaping launches,
$$
     \boxed{\displaystyle
        H_m(N,v)= e\log_2\big(\sqrt m+m\,d(v)\big)+o(\log m)}
                                                                     \tag{1}
$$
uniformly in integer $N\ge10m$ and real $v\ge0$.

For example, a common date gives coefficient $e$ while
one extra step per extra input bit gives $e/2$. The other
speed giving $e/2$ is the typical first-visit time per bit
$1/\rho$. At distance $m^{-b}$ from either exceptional
speed the coefficient is $e\max(1/2,1-b)$ for $b>0$.

For comparison [Output (1)](Output.md) gives coefficient
$e/2$ for the full ordinary octave at any sufficiently late
date. Here only $2m$ bits after the point are needed, for
the same $u$ throughout. Even the common-date conclusion
leaves the possibility $e>0$ open.

## 2. Typical launches and runs

Use one real number in the simultaneous full-measure sets
of the three inputs. We need two properties.

* For every $\epsilon>0$, choose finitely many positive
  targets $y$ and $C<\infty$ such that outside at most
  $\epsilon m$ indices for all large $m$, each launch has
  a target from this list with
  $$
           |\tau_y(X_s)-s/\rho|\le C\sqrt m.                    \tag{2}
  $$
  Indeed membership in the set of trajectories visiting
  $[1,K]$ is eventually invariant and its natural density
  tends to one. For the latter assertion use [PR 251,
  Flux (1),(3)][rec] and [Octaves (1)][oct] on an input
  octave, since the last record value has a tight law.
  The simultaneous prefix theorem gives the same frequency,
  also on $[m,2m)$ by subtraction. On the finite list apply
  PrefixClocks (1), whose tightness on $[1,2m]$ controls
  the exceptional tails in (2). Assign one qualifying target
  to each retained index. All its visits in (2) occur by the
  observation time because $2/\rho<10$.
  The empirical escaping frequency on $[m,2m)$ tends to $e$.
* The list $W_s=T^s X_s$ has at most $m^{1/2+o(1)}$ constant
  runs on this range. Indeed use the pair-run bound of
  Prefixes for $u-1$, since
  $T^s(2^s+x)=3^{Q_s(x)}+T^s x$.
  For each fixed $\eta>0$, a window of length $L$ with
  $1\le L\le m$ around **most** indices therefore intersects
  few runs.

More precisely discard $o(m)$ more indices so each
  remaining index has at most
  $$
                 O\big(m^\eta(1+L/\sqrt m)\big)                  \tag{3}
  $$
  runs within distance $L$ simultaneously for all $L$.
  For each dyadic $L$, sum the number of nearby changes over
  the $m$ possible centers. Each change costs at most $2L+1$
  centers. Markov's inequality, summation over dyadic scales,
  and rounding up prove (3).

## 3. Counting distinct values and repetitions

Restrict to good indices from §2 assigned to one fixed escaping
target $y$. Set $D=\sqrt m+m\,d(v)$. We claim the number of
distinct outputs is at most $O_C(m^{o(1)}D)$, and the
multiplicity of any one output is at most
$O_C(m^\eta m/D)$, uniformly in $v,N$.

For the first bound, (2) puts the exponents
$N+\lfloor v(s-m)\rfloor-\tau_y(X_s)$ along the orbit of $y$
in an interval of length $O_C(\sqrt m+m|v-1/\rho|)$.
Also on each constant run of $W_s$ we have
$$
            Z_s=T^{N+\lfloor v(s-m)\rfloor-s}W_s.
$$
The number of different exponents on a run of length $l$ is
at most $2+l|v-1|$. Add over runs and take the minimum of
the two bounds and $m$.

For the second bound, equality of outputs forces equality of
exponents along the orbit of $y$ by nonrepetition. Thus all
occurrences lie in a window of diameter at most
$$
               L=\min(m,(2C\sqrt m+2)/|v-1/\rho|),
$$
with infinite quotient at zero. Use (3) at one good occurrence,
rounding up the distance. Within each run the common state
$W_s$ also escapes, so exponents in the second display must
agree on the repetitions.

If $|v-1|\ge1/2$ this permits at most a constant number
of repetitions per run, and (3) gives the bound because
$1+L/\sqrt m\ll_C m/D$. If $|v-1|<1/2$ we have
$L=O_C(\sqrt m)$, so there are $O_C(m^\eta)$ runs. Each
permits at most
$O_C(1+\min(\sqrt m,1/|v-1|))=O_C(m/D)$ repetitions.
This proves both bounds.

## 4. Entropy

There are only finitely many target labels for fixed $\epsilon$.
If a good escaping label has empirical mass $p_y$, the
subprobability entropy for that label is between
$$
   p_y(\log_2 D-\eta\log_2 m-O_C(1))
      \quad\text{and}\quad
   p_y(\log_2 D+o(\log m))-p_y\log_2 p_y
$$
by the multiplicity and support bounds. The good nonescaping
labels have a fixed finite union of possible states, so their
total contribution is bounded. Mixing labels costs $O_\epsilon(1)$
bits. The bad indices cost at most
$(\epsilon+o(1))\log_2 m+O(1)$, and the sum of $p_y$ over the
good escaping labels differs from $e$ by at most
$\epsilon+o(1)$. Let $\epsilon,\eta$ decrease to zero.
This proves (1).

[rec]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/records/FLUX.md
[oct]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/records/OCTAVES.md

## 5. One empirical histogram also sees nontrivial cycles

At the common date $v=0$, let $\pi_{m,N}(z)$ be the
fraction of the $m$ observations equal to $z$. On the same
full-measure set, uniformly for $N\ge10m$,
$$
    \boxed{\displaystyle
         \sum_z\pi_{m,N}(z)^2
               \longrightarrow\sum_{C\ {\rm cyclic}} p_C^2/P_C.} \tag{4}
$$
As in [Output §6](Output.md), $p_C$ is natural component
density and $P_C$ the shortcut period. Thus the two statistics
on the same $m$ samples separate the following cases.

| Dynamics | $H_m(N,0)/\log_2 m$ in the limit | Collision limit |
|---|---:|---:|
| All reach 1 | $0$ | $1/2$ |
| Other cycle(s), no escape | $0$ | below $1/2$ |
| Escape, with or without other cycles | positive | below $1/2$ |

Indeed, on the escaping indices the largest empirical
atom tends to zero by §3 at $v=0$, summing over finitely
many targets with $\eta<1$ and then shrinking the omitted
fraction. Fix one cyclic component. Its empirical mass tends
to $p_C$, and all but $o(m)$ of its indices have reached
the cycle by date $N$, by PrefixClocks applied to a cycle
member and $2/\rho<10$.

On a constant run of $W_s$ the component is fixed and the
observations on its cycle form an initial subinterval, since
they are $T^{N-s}W_s$. The cycle phases in this subinterval
run consecutively in reverse order. The count of each phase
differs from its uniform share by at most one per run.
There are $o(m)$ runs. Thus each cycle state has empirical
mass tending to $p_C/P_C$. Truncating to finitely many
components by the simultaneous component law proves (4).

In fact, if the limits in (1) at $v=0$ after dividing
by $\log_2 m$ and in (4) are $e$ and $L$, respectively,
then
$$
         L\le (1-e)^2/2,\qquad
         L<(1-e)^2/2\ \Longleftrightarrow\
                            \text{some nontrivial cycle exists}. \tag{5}
$$
This separates the cycle question even in the presence of
escape. Indeed $\sum_{C\ {\rm cyclic}}p_C=1-e$ and every
period is at least two. If a second cycle exists then two
positive masses occur by component positivity, making
$\sum p_C^2<(\sum p_C)^2$. Otherwise only the two-cycle
contributes. The two limits here have no supplied effective
convergence rate. A finite sample cannot certify their values.

## 6. A finite replay

Run from this directory with Python 3.10 or later.

```sh
python3 -B experiment.py 64 --time 640 --speed 0 1
python3 -B experiment.py 64 --time 1200 --speed 0 1
```

At the common speed zero the default seed gives these values.

| Date | Distinct outputs | Outputs outside 1,2 | Collision probability |
|---:|---:|---:|---:|
| 640 | 6 | 4 | 451/1024 |
| 1200 | 2 | 0 | 1/2 |

The four apparent outliers in this example disappear by
the second observation. Estimating a limiting escape or
cycle mass from either row would be unjustified.
[check_experiment.py](check_experiment.py) replays both
with the ordinary shortcut, including every step after
arrival at 1. The main program skips complete turns on the
two-cycle. Its seed selects reproducible pseudorandom bits.
Use `--bits` with a fraction's binary digits to choose the
input explicitly. The theorem is an almost-everywhere
statement, with no claim for a specified seed.
