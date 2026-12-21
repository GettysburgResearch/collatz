# From a capped comparison to all four minima

Write $Y=E_n(y)$ and $q=Q_n(y)$. Assume $y$ is odd, $y\equiv5\bmod9$,
and that the following two tests hold.

1. No unit reaching $Y$ at time $n$ with count at most $q$ beats $y$.
2. $2^nY<3^q(y+3)$.

**Theorem.** The unrestricted minima at $Y$ at times $n,n+1,n+2,n+3$
are attained by $y,2y,4y,(8y-1)/3$, respectively. Moreover $q$ is the
maximum count of any unit reaching $Y$ at $n$ or $n+1$.

**Proof.** A same-count launch must belong to $[y,y+3)$ by (1), (2)
and $L_n(w)\le2^nY$. A launch with more odd steps would give an
**even** unit in the same interval. Run until the surplus count has
been spent and prepend the same number of even steps. The only even
integer in the interval is $y+1$, divisible by three. This proves the
count bound at $n$ and the first minimum. At $n+1$ an extra odd
step would need an immediate odd unit predecessor of $y$ or $y+2$.
Neither residue 5 nor 7 modulo 9 admits one.

Now apply [the update](CLOCK.md) at each date. At the first and
second updates the preceding count is bounded by $q$, so skips are
impossible, and the direct predecessor is unavailable. At the third
update the preceding count is at most $q+1$. A skip of size one
is incompatible with the direct predecessor, which exists at $4y$.
The minima at these dates imply all corresponding earlier comparisons
by persistence of strict loss.

[Lift.lean](Lift.lean) proves *promote* including the intermediate
count bounds (*maxOfShort*, *nextMax*). It requires neither a growth
assumption nor the population estimates below. The same proof with
an interval of length two gives uniqueness of the maximal-count unit
at the first date.

## Reproduction

Run `python3 -B synchronous/replay.py` from the parent directory.
First it checks 827 small instances of promotion by scanning capped
competitors in the inverse tree. Then it reconstructs the finite
families in [#252, Pairs §6](https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/PAIRS.md)
and checks the new offset inequality with 2 in place of 3 and **all
four** optima with the unrestricted algorithm. All 337 instances pass.
In the example $Y=201292591943$, a 26-bit first launch passes 47 steps.

| Clock | Unrestricted optimizer | Count |
|---:|---:|---:|
|47|62914559|37|
|48|125829118|37|
|49|251658236|37|
|50|167772157|38|
