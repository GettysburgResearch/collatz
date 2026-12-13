# Polynomial phase cancellation on the same sieve moduli

**PROPOSED written estimate.** This extends
[BILINEAR (1)](BILINEAR.md) and [SPLIT §1](SPLIT.md).
The consequence for primes with prescribed component labels
on their powers is in [SIEVED_POWERS](SIEVED_POWERS.md).
We use the elementary inverse estimates of
[POLYNOMIALS §2](POLYNOMIALS.md#2-two-elementary-inverse-estimates).

## 1. Statement

Use N as the large variable, $H=N^{1-\kappa+o(1)}$
and J of length at most H in $[cN,CN]$.
In BILINEAR (1) replace the linear phase by
$$
     R(v)=\sum_{j=1}^s\beta_j(v+w)^j,\qquad
       |w|\le C'N,\qquad w\in\mathbb Z,
$$
with fixed positive integer s, and assume
$$
   \max_j|\beta_j|\le N^{-\epsilon},\qquad
   \max_j N^j|\beta_j|\ge N^{A\kappa},
                       \qquad A=(s+3)^2.                          \tag{1}
$$
The same power saving $O(HN^{-b})$ holds for all
sufficiently small fixed $\kappa>0$ and each fixed
$\epsilon>0$, uniformly in the translate and frequencies.

* With unit weights inside the progressions take
  arbitrary squarefree moduli up to $N^\theta$,
  $\theta<1$, and the bounded per-prime residue lists
  of BILINEAR, including nonunit residues.
* With von Mangoldt or the prime indicator inside the
  progressions take the unit residue lists and all the
  moduli passing [SPLIT (3)](SPLIT.md) with any fixed
  positive slack. The same holds for the fixed products
  of large primes of [ROSSER §4](ROSSER.md).

A reflected input $v\mapsto w-v$ is included by changing
coefficient signs and the translate. As in BILINEAR,
outside coefficients bounded by $N^{o(1)}$ are harmless.

## 2. Progressions with an unrestricted factor

Suppose the power saving fails for some fixed
$\kappa,\epsilon$. Pass to a sequence with absolute
sum at least $H N^{-o(1)}$. Logarithmic partitions
and coefficients of size $N^{o(1)}$ are absorbed.
We first handle the unit weight and both Type I
terms of Vaughan's identity as in BILINEAR §3.
In all three cases one has sums of $e(R(v))$ on
progressions of step $d\le N^{1-\delta}$ for some
fixed $\delta>0$, intersected with subintervals of J.
Here d may include the short product u in that proof,
since the new step is the old modulus times u and the
multiplicity per step is $N^{o(1)}$. In Type I the
unit residues force coprimality as there.

For some dyadic $d\asymp D$, at least $DN^{-o(1)}$
distinct d therefore give a progression sum of size
$(H/D)N^{-o(1)}$ or greater. Indeed the trivial
bound per progression is $O(H/D)$. Write
$v=v_0+d t$, $0\le v_0<d$, so the integer t interval
has length $(H/D)N^{o(1)}$ and $|t|\ll N/D$.
By [POLYNOMIALS (4)](POLYNOMIALS.md), with length
ratio at most $N^{\kappa+o(1)}$, and pigeonholing
its common multiplier q, on as many steps up to
subpower factors we have
$$
   \left\| q d^j
       \sum_{i\ge j}\binom ij\beta_i(v_0+w)^{i-j}\right\|
            \le N^{s\kappa+o(1)}(D/N)^j,\quad 1\le j\le s,
                  \qquad 1\le q=N^{o(1)}.                        \tag{2}
$$
At $j=s$ apply [POLYNOMIALS (2)](POLYNOMIALS.md)
to $d^j$ on $[1,O(D)]$. The radius is a fixed
negative power of N or smaller for $\kappa$ small,
and the density is at least $N^{-o(1)}$.
This gives $\|q'\beta_s\|\le N^{s\kappa-s+o(1)}$
with $q'=N^{o(1)}$ positive. The distance is the
absolute value by (1). Thus
$|\beta_s|\le N^{s\kappa-s+o(1)}$.
Induct downwards. Each already bounded higher term
in (2) costs at most the right side in absolute
value up to subpowers since $|v_0+w|\ll N$.
The same argument yields
$|\beta_j|\le N^{s\kappa-j+o(1)}$ for every j.
This contradicts (1).

## 3. Bilinear sums

We use [BILINEAR §§4–5](BILINEAR.md) with its notation
$M,R_0$ for the two variable scales (here $R_0$ replaces
the letter R there). Thus $m\asymp M,\ l\asymp R_0$,
$MR_0\asymp N$ and $M\ge R_0\gg N^\delta$ for fixed
$\delta>0$. Use the splitting, supplied by SPLIT,
of the modulus into $a b$ with
$$
             a\le R_0 N^{-\tau},\qquad
                     ab^2\le M N^{-\tau}
$$
for some fixed $\tau>0$. Choose $\kappa$ sufficiently
small relative to $\tau,\delta,s$ throughout.
Localize $a\asymp A_0,\ b\asymp B_0$ dyadically.
After the same Cauchy–Schwarz, for
$g=(b,b')$, $l'=l+ah$ use
$$
     K=\frac H{A_0 M},\qquad
     Z_g=\frac{M g}{A_0 B_0^2},\qquad P=\frac{abb'}g .
$$
The variable m is in one progression of step P on
an interval of length $O(H/R_0)$, and the phase in
that sum is now
$$
                       R(ml)-R(ml').
$$
Use its trivial bound $O(Z_g N^{-\kappa+o(1)})$,
the scale of $Xg$ in BILINEAR (6). The quantities
$K$ and $Z_g N^{-\kappa}$ still exceed $N^{\tau/2}$
for large N.

The zero-difference and large-gcd counts in BILINEAR
§5 use only this trivial bound, so they apply here.
Consequently failure of a power saving gives, for
some $g=N^{o(1)}$, a fraction at least $N^{-o(1)}$
of the box
$$
   a\ll A_0,\quad u,u'\ll B_0/g,\quad
    l\ll R_0,\quad 1\le |h|\ll K,\qquad b=gu,\quad b'=gu',
                                                                    \tag{3}
$$
with some progression sum of absolute size at least
$Z_g N^{-\kappa-o(1)}$. All box coordinates other
than h are positive. To see the extraction, (7) of
BILINEAR normalizes the squared bound by $H^2$,
and the trivial contribution per g is at most
$N^{o(1)}/g$ after normalization. For any fixed
$\delta'>0$ the part $g>N^{\delta'}$ saves a
power by the congruence count there. One may thus
take a cutoff $N^{o(1)}$ by diagonalization, keeping
normalized size $N^{-o(1)}$. The multiplicities of
progressions for the same parameters are subpower.
This gives (3) and the claimed density by averaging.
One can take just one sign of h.

On such a progression put $m=m_0+P t$ with
$0\le m_0<P$. Then $|t|\ll Z_g$, and the number
of t is $Z_g N^{-\kappa+o(1)}$. Apply POLYNOMIALS
(4) to the phase in t, and pigeonhole its denominator
$q=N^{o(1)}$. Its jth coefficient before multiplication
by q is
$$
  P^j\sum_{i\ge j}\binom ij\beta_i
    \left[l^j(m_0l+w)^{i-j}
              -(l')^j(m_0l'+w)^{i-j}\right].
$$
After multiplication its distance to an integer
is at most $N^{s\kappa+o(1)}Z_g^{-j}$.

Suppose inductively that all $i>j$ have
$|\beta_i|\le N^{C_j\kappa-i+o(1)}$ where
$C_j=s+\sum_{i>j} i$ (summing through s).
This is empty at $j=s$. The terms of higher degree
are then bounded in absolute value after multiplication
by $N^{C_j\kappa+o(1)}Z_g^{-j}$ since
$|m_0l+w|+|m_0l'+w|\ll N$ and
$P R_0\asymp N/Z_g$. Thus on the indicated dense
set in (3),
$$
   \left\|q\beta_j P^j\big(l^j-(l+ah)^j\big)\right\|
                           \le N^{C_j\kappa+o(1)} Z_g^{-j}.       \tag{4}
$$
The right side is at most a fixed negative power
of N by the choice of $\kappa$. Holding the other
coordinates fixed, on at least $N^{-o(1)}$ of their
slices we still have density $N^{-o(1)}$ or greater
in $|h|$. Apply the general leading-coefficient case
of POLYNOMIALS (2) in $|h|$, then pigeonhole the
multiplier. Since K exceeds a fixed positive power
of N, this gives
$$
        \| q' \beta_j g^j a^{2j}u^j(u')^j\|
               \le N^{C_j\kappa+o(1)} (Z_g K)^{-j}
$$
on a proportion $N^{-o(1)}$ or more of $a,u,u'$,
with $q'=N^{o(1)}$ common. Here the leading
coefficient does not depend on l, so one can drop l.
Apply the homogeneous case of POLYNOMIALS (2)
successively in the three coordinates, each time
retaining dense slices and pigeonholing the new
multiplier, as in BILINEAR §2. This also works with
short sides by the single-hit observation there.
For some positive $q''=N^{o(1)}$, absorbing $g^j$,
$$
  \|q''\beta_j\|
     \le N^{C_j\kappa+o(1)}
                 \left(Z_g K A_0^2(B_0/g)^2\right)^{-j}
     =N^{(C_j+j)\kappa-j+o(1)},
$$
because the parenthesized expression is $H/g$.
As before the distance is an absolute value by (1).
This proves the inductive step. Finally
$s+\sum_{i=1}^s i<A$, contradicting (1).

This completes the two types for primes, with removal
of higher prime powers and logarithms as in BILINEAR.
For the ordered products of primes use directly the
bilinear argument after the separation of ordering
inequalities in ROSSER §4. It uses no additional
hypothesis on the two coefficient sequences.
