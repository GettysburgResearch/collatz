# Most individual shifts, with all tests chosen afterwards

**Proposed written theorem.** The high coefficient result of
[SYSTEMS](SYSTEMS.md) assumes nonparallel forms. Here we treat
parallel forms using [ALL_FREQUENCIES](ALL_FREQUENCIES.md) with its
specified inputs, including [Lichtman's polynomial twin theorem and method](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf).
The loss is an exceptional set of shifts. It could include every
shift of bounded degree.

Let $q=p^a$ be fixed with p odd, $\log_2 q\ge1440$ and
$\sqrt q>1200ep$. Let $V_j=\mathbb F_q[T]_{<j}$ and
$M_n=T^n+V_n$. Write $w(F)=n\mathbf1_{F\text{ irreducible}}$,
$w_h(F)=w(F+h)$, and $\mathfrak S(h)$ for the twin singular
series. Let $P_m$ average over translations by $V_m$.
Use probability norms on $M_n$ and counting norms on its dual.

There are $\eta,c,C>0$ depending only on q such that, apart
from at most $q^{(1-\eta)n}$ nonzero shifts $h\in V_n$, each
h satisfies **simultaneously for all** $1\le m\le n$
$$
  \boxed{\quad
   \|P_m(w w_h)-\mathfrak S(h)\|_2\ll_q n^C q^{-cm}.
         \quad}                                                     \tag{1}
$$
In particular, conditional on both polynomials being prime,
the joint law of coefficients m through $n-1$ of F has total
variation distance $O_q(n^Cq^{-cm})$ from uniform. Indeed
$P_m(w w_h)$ divided by the mean of $w w_h$ is its density, and
that mean is $\mathfrak S(h)+O_q(q^{-c' n})\gg_q1$ uniformly
by ALL_FREQUENCIES (2)–(3). The same exceptional set works for
all tests of these rows, even tests depending on h. This covers,
for example, all but an exponentially small fraction of the
monic irreducible shifts of degree $n-1$.

## 1. Averaging over the set of possible exceptions

Take $R=\lfloor\delta n\rfloor$ with a fixed positive $\delta$
allowed by ALL_FREQUENCIES (8). Write $\nu=\nu_R$ as in (6) there
and $g=w-\nu$. For every nonzero $s\in V_n$, (7) gives
$\|\widehat{g g_s}\|_\infty\ll_q q^{-b n}$ for some $b>0$,
using $\omega(s)=o(n)$ uniformly. The fourth norms of all three
functions grow at most polynomially by (10).

Let $A\subset V_n$ have density $\alpha\ge q^{-b n}$, reducing
b below one as necessary. For $B=w$ or $\nu$ we have
$$
 \mathbb E_{h\in A}\|P_m(g B_h)\|_2^2
   =\mathbb E_{s\in V_m,\,h\in A,\,F\in M_n}
               g(F)g(F+s)B(F+h)B(F+h+s).                           \tag{2}
$$
Indeed subtract the two independent translations in the square
and absorb one in F. The diagonal $s=0$ costs at most
$n^{O(1)}q^{-m}$ by Hölder. For each other s, take Fourier
series in F. By Cauchy–Schwarz and Parseval the absolute value
of the inner average over h and F is bounded by
$$
 \|\widehat{g g_s}\|_\infty\,
       \|B B_s\|_2\,\|\mathbf1_A/\alpha\|_2
      \ll_q n^{O(1)}q^{-b n/2}.
$$
The same bound on (2) applies to $P_m(\nu g_h)$ by translating
F and replacing A by $-A$. Since
$w w_h-\nu\nu_h=g w_h+\nu g_h$, the average squared error
after applying $P_m$ is at most
$C_1 n^{C_2}(q^{-m}+q^{-b n/2})$ for every such A.
The set where the squared error exceeds twice this bound
therefore has density less than $q^{-b n}$. Take the union
over m and decrease the exponent to obtain (1) for this
difference. All statements are asymptotic, with bounded n
absorbed by the implicit constants in (1).

## 2. The truncated divisor product on a short row

The Fourier support of $\nu\nu_h$ consists of finite additive
characters of squarefree conductors L of degree $e\le2R$.
They are distinct upon restriction to $V_n$ by CRT since
$4R\le n$. For nonzero h the constant coefficient equals
$\mathfrak S(h)+O_q(q^{-c' n})$. In fact it is the rectangle
of degrees at most R in each variable in ALL_FREQUENCIES (9)
with trivial character. On the bidisk of radii $q^{1/4}$ the
product has size $O_q(q^{C_q\omega(h)})$ by the proof there.
The omitted coefficients have sum of absolute values
$O_q(q^{C_q\omega(h)-R/4})$ by Cauchy.

For each frequency of conductor L the absolute value of its
coefficient is at most
$$
                  O_q\big(n\,3^{\omega(L)}/\varphi(L)\big).
$$
To see this, drop the two total degree bounds after retaining
only primes of degree at most R. At each prime outside L the
pair of local characters has trivial product, costing
$1+1/(|P|-1)$ in absolute weights. Their product is $O_q(R+1)$
by [SIEVE](SIEVE.md). At each prime of L at most two choices
have a trivial member, and at most $|P|-2$ choices have none.
Their combined cost is at most $3/(|P|-1)$.

Projection by $P_m$ kills every nonconstant frequency with
$e\le m$. For $e>m$ at most $q^{e-m}$ characters for each L
survive, by restriction to the m-dimensional subspace of the
residue ring. Using $\varphi(L)\ge q^e 2^{-\omega(L)}$, their
total squared contribution is
$$
 \ll_q n^2 q^{-m}\sum_{e\le2R}q^{-e}
          \sum_{\substack{\deg L=e\\L\ {\rm monic,\ squarefree}}}
                      36^{\omega(L)}
 \le O_q(n^2q^{-m})\prod_{\deg P\le2R}(1+36/|P|)
 \ll_q n^{O(1)}q^{-m}.
$$
This proves (1).

## 3. Joint ordinary futures, even for shifts of full available degree

Use the digit address X, the counted endpoint
$Y(x)=(Q_K(x),T^K x)$ for the shortcut map, and
$K=\lfloor c_q n/\log(2n)\rfloor$ from [README](README.md).
Here T acting on integers denotes the shortcut map. For any
nonexceptional h choose **any** list of d probes
$$
       H_i(F)=T^n+a_i(F-T^n)+B_i,\qquad
       a_i\in\mathbb F_q^\times,\quad B_i\in V_n.
$$
The total variation distance between the laws of
$(Y(X(H_i(F))))_{i=1}^d$ for uniform F and for uniform F
conditioned on F and $F+h$ prime is, for every fixed $A>0$,
$$
              O_{q,A}\left(\frac{d\log(2n)}{\sqrt n}+n^{-A}\right).
                                                                    \tag{3}
$$
The probes may depend on h. In particular choose F and $F+h$
and retain both entire futures from date K. Their unconditioned
reference law uses the **same** F for the two probes.

Choose $m=\lceil C_A\log(2n)\rceil$ so (1) gives high-row error
$O_{q,A}(n^{-A})$. Erase the m low coefficients of F to form
$F^\circ$. For each probe and fixed original low coefficients
the integer displacement in passing from $X(H_i(F))$ to
$X(H_i(F^\circ))$ is constant of absolute value less than
$q^m$. The counted meeting estimate quoted and pinned in README
bounds the bad fraction of binary residues modulo $2^K$ by
$O_q(\sqrt{(m+1)/K})$.

To apply this estimate condition on the original low coefficients.
Under the uniform law, $G=H_i(F)$ has fixed low coefficients
and uniform others. For the prime-pair law apply SIEVE (1) to
G with the two primality conditions still on F and $F+h$.
Indeed at each sieving prime other than T the forbidden residues
of G are the images of $0,-h$ under the affine bijection
$z\mapsto T^n+a_i(z-T^n)+B_i$ modulo that prime. Their counts
and all CRT counts are identical, and SIEVE (2) is uniform in
the residue. Thus each binary residue for G together with both
prime conditions has probability $\ll_q 2^{-K}\mathfrak S(h)/n^2$
given the original lows under the uniform law. Sum over the bad
residues, average over the lows, then divide by the unconditional
pair probability. For the uniform sample use SIEVE (2) at
modulus one. A union bound pays the first term of (3) in both
samples. On the erased inputs the whole vector is a function
of the high row, proving (3).

The argument gives no test for a single predetermined ordinary
starting point. Even with the exceptional shifts removed, (3)
controls a sampling distribution and permits rare exceptional
trajectories.
