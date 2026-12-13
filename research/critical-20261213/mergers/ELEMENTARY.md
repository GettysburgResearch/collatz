# The interval estimates with an elementary rotation input

The conclusions of [SHORT](SHORT.md) and [DENSE](DENSE.md)
hold without the curve-period theorem in CLOCK if the allowed
target range is reduced to
$$
       1\le y\le M^{1/1060},\qquad 3\nmid y,\qquad
       M=\lfloor\sqrt{\log X}\rfloor .
$$
This includes every fixed admissible y for sufficiently large X.
The lower bounds, the allowed relative lengths including
$\exp[-(\log M)^{1.005}]$, and the range of prescribed bits
are unchanged up to constants. The inputs of [TARGET](TARGET.md),
in particular the cited Syracuse mixing lemma, are still used.

## Rescaling the rotation estimate

Write $\gamma=\log_2 3$. Take $B$ nearest to $d\gamma$ in the
elementary [logarithm estimate from PR 241](https://github.com/GettysburgResearch/collatz/blob/5e44c772f02353a9682e7af53a12a54b722dcb2d/research/pointwise-20261213/sorted/LOG.md).
Its penultimate display gives $\|d\gamma\|\gg d^{-52}$ for
all $d\ge1$. For any Q consecutive indices and any shift, the
normalized interval discrepancy is therefore $O(Q^{-1/53})$.
Indeed the geometric sum at frequency d has absolute value at
most $1/(2\|d\gamma\|)$, so Erdős–Turán bounds the discrepancy by
$$
      O\left(T^{-1}+Q^{-1}\sum_{d\le T}d^{51}\right),
                       \qquad T=\lfloor Q^{1/53}\rfloor .
$$

Put $R=M^{1/53}$ and $\ell=\log R$. In [ROTATION](ROTATION.md)
sample the original **M** consecutive indices. Use R in place of M
in every size parameter, including $|I|\ge .001 R^{-.1}$,
$R^{.30}\le B\le\exp(\ell^{1.01})$, $k\le\ell^{.8}$,
$N=\lfloor R^{.1}\rfloor$ and the final error $\exp(-\ell^{.85})$.
Rename the old degree parameter to $R_*=(\log W)/\ell$
to avoid a collision of notation. The polynomial estimate in
ROTATION §1 applies unchanged. The discrepancy on our M samples
is now $O(R^{-1})$, sufficient for the low frequencies in §2.

For the larger frequencies the desired step size is $h=R^{-a}$
with $.30<a<.61$. Among $1\le q\le\lfloor M^{3/4}\rfloor$
find one with
$$
             \{q\gamma\}\in[h,h(1+R^{-.015})].
$$
Indeed the interval has length at least $R^{-.625}$, exceeding
the discrepancy $O(R^{-.75})$ on this list for large M.
This replaces the convergent-denominator argument. Averaging
the shifts $jq$ costs a normalized error at most
$2Nq/(M|I|)\ll R^{.2}M^{-1/4}$. The normalized boundary error
is $O((Nh+R^{-1})/|I|)=O(R^{-.1})$. These bounds suffice for
the remainder of §§2–3, including the power saving for
$B\le R^E$ and $k\le c_E\ell$ for each fixed E in DENSE.

## Keeping all M clocks

Keep $u=\log X$, $M=\lfloor\sqrt u\rfloor$ and the original
$\Delta$ in both interval proofs. In SHORT take $W=R^{.1}$
and $H_0=\lfloor\ell^{.8}\rfloor$, so $y\le R^{.05}$ and
$\log(W/y)\ge .05\ell$. Since $\log M=53\ell$ the restart
budget still has $b=O(\ell^{1.005})$, and the test frequencies
are at most $\exp(O(\ell^{1.005}))\le\exp(\ell^{1.01})$
eventually. For $B<R^{.30}$ the discrepancy part of the
continuous comparison costs $O((W+B)/R)$. All the remaining
restart estimates use $\ell$ in place of L. In DENSE take
$H_0=\lfloor K_0\sqrt\ell\rfloor$. There $V=O_A(R^{106A})$,
so the fixed-power variant applies with constants depending on A.

Each selected arc still contains $\asymp M/W$ actual dates,
since $R^{-1}=o(1/W)$. The first-arrival lift still ranges
over **M** consecutive m, with $a_m-2m=O(M)$ and
$\sqrt m\asymp M$. Thus the number of dates cancels the
factor $1/\sqrt m$ exactly as in SHORT §4. In particular
the change of rotation scale incurs no power loss in the
number of centers. All estimates are uniform over the initial
phase, the allowed y and the prescribed low bits.
