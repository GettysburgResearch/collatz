# A lower bound at every incoming clock

**PROPOSED written theorem.** The heights needed in [Escape](ESCAPE.md) have a finite analog for typical survivors. A single lower bound for the smallest incoming launch would lose a factor equal to the path length when bounding a sum of reciprocals. Here the incoming starts grow at least as a power of their distance from the nearer end of the clock interval, with one random constant for **all** clocks. This power can be chosen arbitrarily large.

## 1. At the bit horizon

Write $N=r+m$, $0\le r\le m$, and take $0<X<2^N$ with first $r$ shortcut parities all one and the following $m$-letter word $w$ positive, that is, $S_i(w)=\lambda Q_i(w)-i>0$ for every nonempty prefix, starting the score anew. Here $\lambda=\log_2 3,\ p=1/\lambda$ and $H=h_2(p)$. There are $\asymp M_m=2^{Hm}(1+m)^{-3/2}$ such launches. Set
$$
     Y=T^N X,\quad A_0=(3/2)^r X,\qquad
     b_l(Y)=\min\{u>0:T^l u=Y\},\quad L_l=1+\min(l,m-l).
$$
In this note the subscript on $b_l$ denotes remaining time. Fix a positive integer $P$. There is $\epsilon_P>0$ so that for every real $D\ge2$, except for
$$
                     O_P(M_m D^{-\epsilon_P}+m^6 2^{0.8m})      \tag{1}
$$
launches in this population, one has
$$
        \boxed{\qquad b_l(Y)\ \ge\ A_0 L_l^P/D
                           \qquad(0\le l\le m).\qquad}            \tag{2}
$$
Constants are uniform in $r,m,D$. The $m^6 2^{0.8m}$ term is intentionally crude. The case $r=0$ is the ordinary positive-word law. The argument at this stage uses just parity arithmetic and the elementary ballot estimates of [the first note §2](Collatz-Mixing-After-Survival.md).

Taking $P=2$ shows that outside (1),
$$
        \sum_{l=0}^m b_l(Y)^{-1}\le 4D/A_0.                       \tag{3}
$$
In particular the same bound applies to the sum of reciprocals along **any one** path of length $m$ arriving at $Y$. No choice of consistent inverse branches realizing the individual minima is needed.

## 2. Typical heights on the source word

Use $\rho=(1-p)/p<1$ and $\gamma=-\log_2(\rho)/\lambda>0$. For a given terminal count of $w$ write $s=S(w)>0$. Recall the ballot bound for the independent Bernoulli-$p$ law:
$$
 \Pr_p(h+S_i\ge0\ (i\le j),\ h+S_j\in[a,a+1])
     \ll(1+h)(1+a)(1+j)^{-3/2}\qquad(h,a\ge0).                   \tag{4}
$$
The weight converting a length-$m$ word from this law to counting is $2^{Hm}2^{-\gamma s}$. Thus the number of positive words at a date $d$ with height in $[a,a+1)$ and the specified terminal score is
$$
 \ll 2^{Hm}2^{-\gamma s}(1+a)^2(1+s)
                        (1+d)^{-3/2}(1+m-d)^{-3/2}.              \tag{5}
$$
Apply (4) before and after the date. Summing over possible $s$ costs a bounded factor, since they have fixed spacing $\lambda$. Multiplying by $2^{-a}$ and summing over $a\ge0,d$ gives $\sum_w R(w)\ll M_m$ over positive words, by the intercept formula. In particular discard $R(w)>R_0=D^{\gamma/4}$ at cost $O(M_m D^{-\gamma/4})$.

For $L=1+\min(d,m-d)$ require
$$
    S_d(w)\ge C\log_2 L\qquad\text{whenever } L\ge D^\theta,       \tag{6}
$$
where $C$ will be large and $\theta>0$ small, both fixed in terms of $P$. By (5) the discarded number is
$$
    \ll_C M_m\sum_{L\ge D^\theta}(1+\log L)^3 L^{-3/2}
                   \ll_{C,\theta} M_m D^{-\theta/4}.
$$
The two ends of the interval are treated symmetrically. For later estimates write $a_L=C\log_2 L$ in this range, $a_L=0$ otherwise.

We may always discard $X<2^{0.8m}$ and all $Y$ reached from some $u<2^{0.8m}$ in at most $m$ steps within the second term of (1). Indeed there are $O(m2^{0.8m})$ such endpoints, and $O(N^2)$ possible launches per endpoint by the terminal count and the intercept bound for the positive full word. In particular on all paths considered below the log correction through any segment is at most one bit for large $m$.

## 3. Counting a violating path

We first exclude any start smaller than $A_0/D$ arriving in at most $m$ steps. If one exists, take the smallest such start over all these times. It stays at least at its own height through its arrival. Once these cases have been excluded, a violation of (2) at a specified $l$ comes from a path staying at least $A_0/D$ and starting below $A_0 L_l^P/D$. We handle both tests together. In the first take $h=1$, and in the second take $h=1+P\log_2 L_l$. For the arriving word $v$ of length $l$ we have
$$
       S_i(v)\ge-h \quad(i\le l),\qquad
       S(v)\ge s+\log_2 D-h,                                    \tag{7}
$$
since $Y\ge 2^s A_0$ and the log correction is at most one. In the first test the lower prefix bound follows from minimality. In the second it follows from the first test at **all shorter remaining lengths**.

Put $d=m-l$ and split $w=zu$ with $|z|=d$. Fix $d$, the total count of $w$, $z$ and $v$. Write $q_u$ for the fixed count of $u$ and $q_f$ for the count of the full word $1^r w$. We bound how many words $u$ can realize this comparison. The affine numerators, denoted by $\mathcal D$ to avoid confusion with the parameter $D$, give
$$
 3^{q_u}\mathcal D(1^r z)+2^{r+d}\mathcal D(u)
       \equiv 2^{r+d}\mathcal D(v)\pmod {3^{\min(q_f,q(v))}} .
$$
Thus differences of possible $R(u)=3^{-q_u}\mathcal D(u)$ are multiples of
$$
  3^{\min(q_f,q(v))-q_u}
     = 2^{S(z)+\min(\lambda r,S(v)-s)}
     \ge 2^{S(z)-h}.
$$
This remains true for a negative exponent, as a spacing in the rationals. Distinct words at fixed length and count have distinct numerators by the parity bijection. Since $0\le R(u)\le 2^{S(z)}R_0$, there are at most $1+R_0 2^h$ possibilities. Here the absolute count of the leading ones causes **no loss**.

The Bernoulli-$p$ probability of the suffix word satisfies
$$
      \Pr_p(w)=\Pr_p(z)\Pr_p(v)\rho^{(S(z)+S(v)-s)/\lambda}.
$$
After conversion to counting the multiplier is just $2^{Hm}2^{-\gamma(S(z)+S(v))}$. By (4), the sum of the weighted $z$ probabilities over positive prefixes with $S(z)\ge a_L$ is
$$
     \ll(1+d)^{-3/2}(1+a_L)2^{-\gamma a_L},
$$
interpreting the empty prefix as allowed. The weighted $v$ probabilities subject to (7) sum to at most
$$
  \ll(1+l)^{-3/2}(1+h)(1+s+\log D)
                          2^{-\gamma(s+\log_2 D-h)} .
$$
Use bins of unit length starting at $h+S(v)=s+\log_2 D$ in (4). This also covers $l=0$. Summing over the terminal counts of $w$, then multiplying by the spacing bound, gives for this $d$ at most
$$
 \ll_P
 2^{Hm}(1+d)^{-3/2}(1+l)^{-3/2}
 R_0 D^{-\gamma}(1+\log D)
 (1+h)(1+a_L)\,2^{(1+\gamma)h-\gamma a_L}.                      \tag{8}
$$
Choose $C$ with $\gamma C>(1+\gamma)P+2$. Where $L\ge D^\theta$, the last three factors starting with $(1+h)$ are uniformly bounded. Else they are $O_P((1+\log D) D^{\theta(1+\gamma)P})$ in the second test, and bounded in the first. Take $\theta(1+\gamma)P<\gamma/4$. The convolution in $d$ sums to $O((1+m)^{-3/2})$ by splitting at $m/2$. This proves (1) after absorbing logarithms and including the discarded cases of §2. The use of (6) is essential here. A worst-case bound with $S(z)$ merely positive could lose a factor growing with the horizon.

## 4. After imposing many leading zeros

Now fix $r\ge0$ and $P$. With $N=m+r$, restrict the population to $X<2^{N-b}$, for $0\le b\le\delta N$ and a sufficiently small fixed $\delta>0$. The population has order $2^{-b}M_m$, and for integers $2\le D\le N$ the fraction violating (2) is
$$
                     \ll_{r,P} D^{-\epsilon_P}+O_{r,P}(N^{-1/4}) . \tag{9}
$$
In fact in the first term the constant can be taken independent of fixed $r$ for all sufficiently large $m$ depending on $r$.

Here are details of the transfer. Among ordinary $G_N$ the forced initial run, all visible positive prefix tests on the following word, and the requirement that its pair starts in the hidden interval have height greater than two define a record event. It implies positivity throughout that following word. The missing positive words have a low pair start in the interior and cost $O_r(M_m N^{-1/2})$ by (5). Their containing event with the positive prefix test imposed only at visible dates is readable from the record. The same ballot bound applies after raising the initial height by two, since all its paths stay above $-2$ and the terminal score is still positive. Therefore by [Relative (1)](RELATIVE.md) the missing words inside the cell cost $O_r(2^{-b}M_m N^{-1/2})$ as well, taking the error exponent at least one. On the record event failure of (2) is exactly a test of the table of [Profile](PROFILE.md), since the thresholds are $(3/2)^r L_l^P/D$ times $X$ with polynomially bounded numerators and denominators. Apply Profile (2) with error exponent at least one, then (1) here. This proves (9), including the mass assertion. No estimate on a particular orbit follows.

For $r=0$ the result holds directly for uniform $G(N;N-b)$ by the negligible discrepancy between positivity and ordinary growth. In that case there is no need for the pair-start truncation, and the additive $N^{-1/4}$ in (9) can be replaced by any fixed inverse power on shrinking the allowed fraction. By (2) in [Ancestors](ANCESTORS.md) it holds also up to a constant factor for uniform $A(N;N-b)$ if one uses the cited bit-horizon lower bound. In particular the normalized sum $X\sum_{l\le N}1/b_l(Y)$ is tight under these laws, uniformly in the extension range.
