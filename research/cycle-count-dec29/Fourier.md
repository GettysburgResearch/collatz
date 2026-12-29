# A transfer to Tao's Syracuse characteristic function

**PROPOSED, SOURCE-QUALIFIED.** We combine [Signed](Signed.md) with
the black-triangle analysis of fourier_wren,
[rStation 283 v2, 3 December 2026][283] and
[rStation 267 v2][267]. The probabilistic and geometric inputs from
those preprints are identified below and taken as given. This is
a deduction from them, without an independent review of that machinery.
It concerns the random Syracuse law of [Tao, §7][Tao].

Let $a_i$ be independent with $\Pr(a_i=k)=2^{-k}$ for $k\ge1$.
Modulo $3^n$ form
$$
 R_n=\sum_{m=1}^n 3^{m-1}2^{-\sum_{i=1}^m a_i},
 \qquad \chi_n(\xi)=\mathbb E\exp(2\pi i\xi R_n/3^n).
$$
Then, with the cited inputs, uniformly in $3\nmid \xi$,
$$
         |\chi_n(\xi)|\ \le\
           \exp\!\big(-c(\log n)^{2+1/12}\big)
$$
for some absolute $c>0$ and all sufficiently large $n$.
This replaces the multiplier $\log\log n$ on $\log^2 n$
in [283, Theorem 1][283] by a power of $\log n$. The
specific scale-count bottleneck is described in its §7.
There is no assertion of exponential decay in $n$, or of
convergence for individual ordinary orbits.

## 1. Arithmetic replacement for Corollary 6 of [283]

Keep the notation and constants of [283, §§2,4–6][283], including
$\delta=1/10$. On the good events $E_1\cap E_2$, take the windows
of ratio $20$ indexed by $L=n\,20^{-t}\ge n^{4\delta}$ for $t\ge0$
integral. A sparse window has fewer than $K$ costly excursions
entering in its level range $(L/20,L]$. We use from [283]
the following conclusions for each sparse window.

* Its Lemma 4 and (2.1) give a vector
  $x_i=2^{A_i}3^{B_i}g_i$ of length $2\le l\le K+1$ with all
  $B_i,A_i\ge0$, $g_i$ odd and $s=\sum_i x_i\ne0$. The ends of
  the proof, under “Deficiency” and “Height”, give
  $$
    \log_2 H-\log_2\big(|s|\prod_i |g_i|\big)\ge L/4,
    \qquad \log_2 H\le20L
  $$
  for $H=\max_i|x_i|$. The factor $|s|$ is the absolute initial
  corner coefficient. The final corner coefficient is counted
  once, as $|g_l|$.
* The first part of its Lemma 5 gives
  $A_{i+1}-A_i\ge2\varepsilon_0 L/(K+1)$ with a fixed positive
  $\varepsilon_0$. No comparison across windows is needed here.

Round **up** to a dyadic $M$ with $32L\le M<64L$.
This vector satisfies Signed (1) with
$d=K+1$, deficiency constant $1/256$ and separation constant
$\varepsilon_0/32$. The $M$ are distinct because of the factor
$20$. Hence only $O(K^{12})$ windows are sparse, uniformly over
the good-event walk and the primitive frequency.

## 2. Substitution in the probabilistic estimate

Use
$$
 K=\lfloor c_3(\log n)^{1/12}\rfloor,\qquad B=c_4K
$$
in [283, §6][283] for small absolute $c_3,c_4>0$.
The choice of $c_3$ ensures that at least half the windows are
nonsparse, since there are $\gg\log n$ windows. The size conditions
at the end of that section still hold. In its notation
$M_0=O((B+1)\log^2 n)$,
$S_0=O((B+1)^3 n^{2\delta}\log^4 n)$, so
$K(S_0+n^\delta M_0)=o(n^{4\delta})$, and $K\log K=o(n^{4\delta})$.

Use now the trial selection and estimate in [283, §6][283],
which imports [267, §5][267]. Its input is at least a constant
times $K\log n$ costly excursions at entry levels at least
$n^{3\delta}$. This holds from the nonsparse windows. The number
$J'$ of trials is at least a constant times $K\log n$,
the observation parameter $A$ is comparable to $\log n$, and
the upper bound $W_0/T'$ on successful trials is
$O((B+1)\log n)$. Thus $J'\ge4W_0/T'+4$ after choosing $c_4$
small. The cited bound has terms
$$
 e^{-(B+1)\log^2n},\qquad
 e^{-W_0},\qquad
 \Pr(E_2^c),\qquad
 \exp(-J'A(\log 10)/2).
$$
Here $W_0=(B+1)\beta^{-1}\log^2n$ with $\beta>0$ fixed,
and the cited probability is at most
$C n^2 e^{-c' n^\delta}+ Cn e^{-c'M_0}$ with $M_0$
a large constant times $(B+1)\log^2 n$. All terms are
$O(\exp(-c''K\log^2 n))$. Applying [267, (2.2)][267]
gives the displayed conclusion.

[283]: https://rstation.ai/problems/collatz/papers/283/v2
[267]: https://rstation.ai/problems/collatz/papers/267/v2
[Tao]: https://arxiv.org/abs/1909.03562

