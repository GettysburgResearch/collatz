# Twin sampling with a prescribed high shift

**PROPOSED deduction using a source-qualified input.** We use
[Lichtman's Theorem 1 and its irreducible-pair consequence][L]
directly. The same-row argument and notation are from
[PR 238, ROWS][R]. We will need a cross-row estimate. The high
coefficients of the shift may be chosen adversarially. In particular
the two rows need have no coefficient in common below the leading one.
The cross term needs **phases**, since magnitudes alone do not
determine the row dependence of a product.

## 1. The shift estimate

Fix an odd prime power $q=p^a>(600ep)^2$. Use monic degree n
polynomials over $\mathbb F_q$, with uniform probability. Write
$F=H+g$ where $g$ lies in $V=\mathbb F_q[T]_{<m}$ and $T^m\mid H$.
Assume $100\log_q(2n)\le m=o(n)$. Write $w(F)=n1_{\rm irreducible}(F)$.
For $0\ne h$ of degree less than n, the input is
$$
 R(h)=\mathbb E_F w(F)w(F+h)=
 \prod_{P\mid h}\frac1{1-|P|^{-1}}
 \prod_{P\nmid h}\left(1-\frac1{(|P|-1)^2}\right)+O_q(q^{-cn}) .
                                                               \tag{1}
$$
Here $P$ runs through monic irreducibles, $|P|=q^{\deg P}$, and
$0<c<1/2$. In particular $R(h)\gg_q 1$ uniformly for large n.

Fix **any** $D$ of degree less than n divisible by $T^m$, including
zero, and any function $|f(H)|\le1$, which can depend on D. Then
$$
 \boxed{\quad\mathbb E_{z\in V}\left|\mathbb E_F
 (f(H)-\mathbb E f)w(F)w(F+D+z)\right|^2\ll_q q^{-m/5}.\quad}     \tag{2}
$$
For any label $A(H,H+D)$ with at most $q^{m/10}$ possible values,
the distribution of A conditional on $F,F+D+z$ both irreducible
is within $q^{-m/40}$ in total variation of the unconditioned law
for all but $O_q(q^{-m/40})$ of the **proportion** of z. The label
must be fixed before z is drawn. We can discard $D+z=0$.

## 2. Controlling the phases

Use normalized Fourier transforms. For an additive character $\chi$
of V put $C_\chi(H)=\mathbb E_g w(H+g)\overline{\chi(g)}$ and
$b_\chi=\mathbb E_H|C_\chi(H)|^2$. The Fourier coefficient in z
of the inner expectation in (2) equals
$$
       \mathbb E_H(f(H)-\mathbb Ef)\overline{C_\chi(H)}C_\chi(H+D).
                                                               \tag{3}
$$
In particular it has modulus at most $2b_\chi$ as $H\mapsto H+D$
is a permutation. Also $\sum b_\chi=n\mathbb E w\le n$.

Here are details of the needed estimates with a larger cutoff than
in ROWS. Set $B=\lfloor m/4\rfloor$, $E=(n+m+1)q^{-(m-B)}+q^{-cn}$.
A small character factors through a squarefree modulus of degree
at most B. Its primitive conductor l is the product of the local
factors on which it is nontrivial. The quotient character
$\chi_l$ on $\mathbb F_q[T]/l$ is well-defined by the Chinese
remainder theorem since $2B\le m$. Include conductor one.

For clarity, (1) at nonzero shifts **in V** gives, as in ROWS (4),
$$
 b_\chi=C\sum_{\deg d<m,\ \chi|_{(d)\cap V}=1}
             \frac{a(d)}{|d|}+O_q((n+m+1)q^{-m}+q^{-cn}),
$$
where $C=\prod_P(1-(|P|-1)^{-2})$ and
$a(d)=\mu^2(d)\prod_{P\mid d}(|P|-2)^{-1}$ for monic d.
Expand the singular series and insert zero in the sum over each
subgroup of multiples. This costs $O_q((m+1)q^{-m})$ by
$\sum_{\deg d\le m}a(d)\ll_q m+1$ from the Euler product.
Restoring the actual zero shift costs at most $nq^{-m}$.
The tail from degree t on in the sum with denominator $|d|$
is $O_q((t+1)q^{-t})$. Thus
$$
 \begin{split}
  b_\chi &\ll_q (m+1)q^{-B}+E\quad(\text{not small}),\\
  b_\chi &=\varphi(l)^{-2}+O_q(E)\quad(\text{small}).
 \end{split}
$$
For the second line, through degrees $<m-B$ the subgroup
condition is $l\mid d$ by simultaneous reduction modulo l and d.
The relative Euler factor forcing $P\mid d$ is $(|P|-1)^{-2}$.

For squarefree d of degree $\le B$ compare
$$
 A_H(r)=|d|\mathbb E_g w(H+g)1_{H+g\equiv r\bmod d},
 \qquad U(r)=|d|1_{(r,d)=1}/\varphi(d).
$$
Both vanish on nonunits. Their Fourier coefficients at a character
of the quotient with primitive conductor l are respectively
$\overline{\chi_l(H)}C_\chi(H)$ and $\mu(l)/\varphi(l)$, by local
summation. Thus Parseval and the support give
$$
 \mathbb E_{H,r}|A_H(r)-U(r)|^2
 =\sum_{\chi\bmod d}b_\chi-\frac{|d|}{\varphi(d)}(2\mathbb E w-1)
 \ll_q |d|E .
$$
Indeed $\mathbb E w=1+O(q^{-n/2})$ and the main term of the sum
is $\sum_{l\mid d}1/\varphi(l)=|d|/\varphi(d)$.
Summing over d bounds
$$
 \Delta=\sum_{\chi\ {\rm small}}\mathbb E_H
   |C_\chi(H)-\chi_l(H)\mu(l)/\varphi(l)|^2\ll_q q^{2B} E .       \tag{4}
$$
Every small character is counted at least once.

In (3) the two model terms multiply to $\chi_l(D)/\varphi(l)^2$
after conjugating the first. This is independent of H so its
contribution vanishes. Subtract that product in two steps and
use Cauchy–Schwarz in H and then in the characters. The sum of
absolute values of (3) over small characters is
$O(\sqrt{\Delta(n+\Delta)})$, since the summed second moment
of the model is at most $2(n+\Delta)$. For the other characters
the sum of squares is at most $4n\sup_{\chi\ {\rm not\ small}}b_\chi$,
or zero for an empty set. Squaring the first bound and using
Parseval proves (2), since $n\le q^{m/100}$ and $m=o(n)$.

Finally take f to be independent uniform signs on the label set
and average (2) over the signs. This bounds the mean **sum of
squares** of the label discrepancies before normalization by
$O_q(q^{-m/5})$. Cauchy–Schwarz and (1) give mean total variation
$O_q(q^{-m/20})$ away from the possible zero shift. Markov proves
the assertion. No equidistribution has been assumed inside a
particular row, or for a particular remaining low shift.

[L]: https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf
[R]: https://github.com/GettysburgResearch/collatz/blob/d4f224b796a26201b66205dec829a3035c2a140e/research/dual-trace-20261213/twins/ROWS.md

## Finite checks

[Coset.lean](Coset.lean) proves the unnormalized identity (3)
and phase subtraction over a commutative ring. They passed
Lean 4.36.0 with warnings as errors. The two printed theorems
use propext, Classical.choice and Quot.sound. Neither the sieve
nor the analytic estimates have been formalized.
[check_coset.py](check_coset.py) checks the identity for the
actual prime indicators in degrees 3 through 6 over the three
element field, with m equal to two, using a signed weight from
the landing clock. The 1,080 high-shift and character choices
passed, including 13,456 ordered prime pairs at degree six.
The small field is outside the hypothesis of (1).
