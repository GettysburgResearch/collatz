# A signed current at a single number of odd departures

**PROPOSED written theorem.** We obtain a limit, including its constant,
on *every* sequence of single grades separated from the central window
and below the stated slope. A symmetric two-grade version works as close
to the center as any divergent number of steps. A different single
grade isolates escape. The value required to exclude failure is open.

Use the shortcut map \(T(2u)=u,\ T(2u+1)=3u+2\) on positive integers,
\(q_n(x)=\#\{0\le i<n:T^ix\text{ odd}\}\) and
\(a_n(x)=2(T^nx\bmod2)-1\). Define the finite signed sum
\[
 J_n(k)=\sum_{\substack{1\le x\le2^n\\q_n(x)=k}}\frac{a_n(x)}x,
 \qquad
 \nu=\log2-\tfrac12\log3,\quad
 \rho=\frac{\log2}{\log(10/3)},\quad \alpha=\frac{\log2}{\log3}.
\]
Thus the count omits the terminal bit and its sign is positive for odd.
Let \(d_E,d_\infty\) be the logarithmic densities of the sets E of starts
never visiting one and of the escaping starts, respectively. The proof
below gives existence. Put \(c_n=\sum_{T^n x=4}1/x\).

## Results

* For any integers \(k_n\) with \((k_n-n/2)/\sqrt n\to+\infty\)
  and \(\limsup k_n/n\le\rho\),
  \[
       \boxed{\displaystyle
        \lim_n J_n(k_n)=2\nu d_E=2(\nu-\lim_n c_n).}              \tag{1}
  \]
  In particular \(n=112m^2,\ k=63m^2\) works. The unsigned sum
  on the same grade can have large contributions from late finite
  arrivals. In this signed sum the two signs keep their **net**
  contribution bounded. Even \(\liminf J_n(k_n)\le0\) on an
  unbounded subsequence suffices for full convergence.
* For any integers \(k_n\) with \(k_n-n/2\to+\infty\) and the
  same upper slope condition,
  \[
       \boxed{\displaystyle
        \lim_n[J_n(k_n)+J_n(n-k_n)]=2\nu d_E.}                   \tag{2}
  \]
  This includes two grades at distance \(\lceil\log\log n\rceil\)
  from the center for even n. Each grade by itself has the uniform
  binomial correction in (8) below.
* At the coefficient threshold,
  \[
       \boxed{\displaystyle
        \lim_n J_n(\lceil\alpha n\rceil)=2\nu d_\infty.}          \tag{3}
  \]
  Each nonstandard rational odd frequency below \(\alpha\) has a
  separate two-sided limit test in §5.
* Both \(\sup_k|J_n(k)|\) and the total variation
  \(\sum_k|J_n(k+1)-J_n(k)|\) are bounded uniformly in n.
  Between \(n/2+\omega(\sqrt n)\) and \(\rho n+o(n)\)
  that total variation tends to zero. The argument does not assume
  limiting odd frequencies on escaping paths.

**Relation to prior arguments.**
[PR229, One bit](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/ONEBIT.md)
takes all grades together and obtains a positive lower limit from a failure.
[PR230, Renewal](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/noether/RENEWAL.md)
and [Ray](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/noether/RAY.md)
analyze single unsigned grades and use a fair continuation of the clock.
[PR230, Four](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/pressure/FOUR.md)
gives the limit at 4. Here the terminal sign turns each contribution to
the renewal into an **exact first difference** of a binomial tail, so the
entire sum over earlier dates telescopes, even for nonperiodic ordinary
inputs. The only non-elementary input used in this proof is
[Tao, Proposition 7.3](https://arxiv.org/pdf/1909.03562v7), through
[the companion note](TAO.md), which also explains which previous
arguments are being specialized. All asymptotic claims are written
mathematics. The finite experiment is separate.

## 1. Exact identity

Write
\[
 \pi_n(k)=2^{-n}\binom nk,\quad p_n(k)=\sum_{j\ge k}\pi_n(j),
 \qquad b(x)=\frac{3\mathbf1_{x\equiv2\ (3)}}{2x-1}-\frac1{2x}.
\]
Use zero binomial mass outside \([0,n]\). Let \(L_n(k)\) have the
same summand as \(J_n(k)\) but sum over all positive integers in
increasing order. Then
\[
 \begin{split}
 |J_n(k)-L_n(k)|&\le\pi_n(k),\\
 L_n(k)&=(\log2)\pi_n(k)+
       2\sum_{x\ge1} b(x)\big(\mathbf1_{q_n(x)\ge k}-p_n(k)\big).
 \end{split}                                                       \tag{4}
\]

Indeed, adding \(2^n\) preserves the first n bits and flips the terminal
parity by adding \(3^{q_n}\) to the endpoint. For each residue in the
first half-period the tail is alternating, with error at most \(2^{-n}\)
on keeping its first term. The parity bijection gives exactly
\(\binom nk\) such representatives. Each sum with b and a fixed
finite parity test converges in increasing order by coprimality of the
binary period and three, since
\(b(x)=(3\mathbf1_{x\equiv2\ (3)}-1)/(2x)+O(x^{-2})\).

Split the initial bit in \(L_{j+1}\). The even inputs give half of
\(L_j(k)\), the odd inputs map increasingly onto \(x\equiv2\pmod3\)
and give \(L_j(k-1)/2\) plus the b correction. These two sums
converge separately by the same half-period flip. Thus
\[
 L_{j+1}(k)=\tfrac12[L_j(k)+L_j(k-1)]
       +\sum_x b(x)a_j(x)\mathbf1_{q_j(x)=k-1}.
\]
Now \(L_0(k)=\mathbf1_{k=0}\log2\). Iterate to date n. The multiplier of
\(b(x)\) is
\[
         \sum_{j<n}a_j(x)\pi_{n-1-j}(k-1-q_j(x)).
\]
Define \(F_j=p_{n-j}(k-q_j(x))\). Averaging the next step with a fair
bit would leave \(F_j\) unchanged. Taking the actual step gives
\[
 2(F_{j+1}-F_j)=a_j(x)\pi_{n-1-j}(k-1-q_j(x)).
\]
Summing this identity gives (4). Only finitely many series have been
combined at each n.

## 2. Uniform tail estimate

For \(A>0\) we have
\[
 \sup_{n\ge0,\,|g|\le1}\left|\sum_{x>X} b(x)g(q_n(x))\right|
                        \ll_A (1+\log X)^{-A}.                     \tag{5}
\]
The same estimate holds on any finite subinterval of the tail. Indeed,
on an octave \((Y,2Y]\), if \(n\ge\lfloor\log_2 Y/4\rfloor\),
apply [TAO (1)](TAO.md) to every subinterval, with power \(A+2\).
For lengths below \(\sqrt Y\) the trivial bound also suffices. Otherwise
the test \((3\mathbf1_{x\equiv2\ (3)}-1)g(q_n(x))\) has period
\(3\cdot2^n\), mean zero and interval sums \(O(2^n)\). Partial
summation within the octave and summation over octaves prove (5).

Two further uses of this argument will be helpful.

1. Any bounded invariant test \(f(Tx)=f(x)\) can be read from the endpoint
   at the date floor in that octave, giving the same bound with f.
2. Let \(G_n=\{x:T^nx\in\{1,2\}\}\). Membership can be read from
   the endpoint if n is above the date floor. For n smaller, on large
   octaves it is impossible since \(T^n x\ge x/2^n\).
   Thus (5) holds for these indicators as well.

In particular
\(\mu_n(k)=\sum_{q_n(x)=k}b(x)\) is a signed array with uniformly bounded
sum norm. Its part with \(x>X\) has sum norm at most the right side of
(5), by choosing all the signs at once. Taking adjacent differences in
(4) now proves the stated total variation and supremum bounds. The
truncation error has sum norm at most one.

## 3. Interpreting the limiting signed mass

For invariant C write \(B(C)=\sum_{x\in C} b(x)\), with the indicated
ordering. We recall the short argument of PR229 for
\[
                    B(C)=\nu d(C),                                \tag{6}
\]
where \(d(C)\) is logarithmic density. It also proves existence.
With \(H_C(Z)=\sum_{x\le Z,x\in C}1/x\), the exact identity
\[
      2\sum_{x\le3Y,x\in C}b(x)=2H_C(2Y)-H_C(Y)-H_C(3Y)
\]
holds for positive integer Y by changing the odd inputs to their images
and using \(\mathbf1_C(2x)=\mathbf1_C(x)\).
It holds to \(O(1/Y)\) for real \(Y\ge1\).
Average at \(Y=e^u\) over \(0\le u\le U\). The average on the left
tends to \(2 B(C)\) by §2. For fixed \(a>0\),
\[
 \int_0^U (H_C(a e^u)-H_C(e^u))\,du
             =(\log a)H_C(e^U)+O_a(1)
\]
by cancellation and the bounded reciprocal mass on a fixed ratio.
This gives (6). In particular \(\sum b=\nu\). If C is nonempty,
it contains a unit y modulo three with \(y\ge3\). An odd departure
gives a unit and iterated inverse doubling can make it large.
All starts reaching y belong to C, so [TAO (2)](TAO.md) gives
\(d(C)>0\).

For completeness, \(b(x)=\sum_{Ty=x}1/y-1/x\), so
\[
 \sum_{x\in G_n} b(x)=H(G_{n+1})-H(G_n)=c_n
\]
with H the finite reciprocal sum. The only new entrance to the standard
pair is from 4. The sets \(G_n\) increase to the standard basin.
The uniform tail estimate in §2 allows passage to the limit,
giving \(\lim c_n=\nu(1-d_E)\). The same proof yields summability of
\(|c_{n+1}-c_n|\) by testing arbitrary finite sets of entrance dates.
On each large octave there is no entrance up to the date floor, so
membership in any such set is a test of the state then.

## 4. An entire interval of grades

For fixed x reaching one, \(q_n(x)=n/2+O_x(1)\).
Otherwise the forward orbit is eventually in an additional cycle or
all states are distinct and tend to infinity. A cycle outside the pair
has limiting odd fraction strictly above \(\rho\), since at every
odd departure the numerator multiplier is at most \(10/3\), with
strict inequality at some such departure. Indeed 3 maps to 5.
Every positive cycle has odd fraction strictly below \(\alpha\)
by the strictly positive additive correction over the lap.

On a simple infinite trajectory,
\[
       q_n(x)\log3-n\log2=\log(T^n x/x)+O_x(1)\longrightarrow+\infty.
                                                                    \tag{7}
\]
Here the logarithmic correction is bounded by a constant times the sum
of the reciprocals along the trajectory. To check convergence directly,
in \([2^l,2^{l+1})\) all states have distinct l-step images. If
\(q_l\le3l/5\) those images are at most
\(2\cdot3^{3l/5}+(3/2)^l\) by the affine formula. The other inputs
number at most \(3^l2^{-3l/5}\), by summing \(2^{q_l}\) over a
complete binary period. All three exponential bases are below two,
so the octaves give a summable upper bound. This is the
[reviewed orbitwise argument](../../integrated/orbitwise-boundaries/README.md).

For \(k_n-n/2\to+\infty\) with \(\limsup k_n/n\le\rho\)
we have \(\mathbf1_{q_n(x)\ge k_n}\to\mathbf1_E(x)\) for every
fixed x. First truncate (4) at a fixed X by (5), pass to the limit
on the finite set, and let X tend to infinity using (6). Uniformly
in the sequential sense,
\[
         J_n(k_n)=2\nu(d_E-p_n(k_n))+o(1).                         \tag{8}
\]
This gives (1). For \(n-k_n\) the fixed-x indicator instead tends
to one and \(p_n(n-k_n)=1-p_n(k_n)+\pi_n(k_n)\).
Since \(\sup_k\pi_n(k)\to0\), adding gives (2). The same reasoning at
\(\lceil\alpha n\rceil\) uses (7) and the cycle bound to give (3).
On any interval as in the variation assertion, no fixed x has grade
inside the interval eventually. Its \(\mu_n\)-mass in sum norm tends
to zero by (5), and the binomial mass there and on the adjacent grades
also tends to zero. The adjacent-difference proof in §2 then gives
vanishing variation.

## 5. Separating cycle frequencies

Let \(1/2<r<\alpha\) be rational and \(h_n\to\infty\),
\(h_n=o(n)\). Write \(k_n^\pm=\lfloor rn\pm h_n\rfloor\).
Both currents have limits. The plus limit is twice \(\nu\) times
the logarithmic density of escapes together with all orbits ending
in cycles of frequency **strictly above** r. The minus limit includes
frequency r as well. Indeed on each eventually periodic trajectory
of frequency s one has \(q_n=sn+O_x(1)\). The truncation argument of
§4 thus applies separately. In particular
\[
 \lim_n[J_n(k_n^-)-J_n(k_n^+)]=2\nu\,
       d(\text{orbits ending in cycles of odd fraction }r).
\]
The right side is strictly positive if such a cycle exists.
The statistic groups different cycles with the same frequency.

## What is missing

The formulas supply the height of the signed plateau in terms of
unknown densities. They do not prove the required upper bound on
that height. For example it suffices to prove
\(\liminf J_{112m^2}(63m^2)\le0\), or the corresponding bound on
the symmetric pair in (2). A uniform \(O(1)\) bound, available
above for *every* grade, still allows a strictly positive plateau.

[The exact checks](check_current.py) use only small finite periods.
