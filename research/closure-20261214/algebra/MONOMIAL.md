# Unbounded tables and rational functions on the increasing anchor edges

**Proposed elementary theorem.** The increasing edges of [ANCHORS](ANCHORS.md) have an expanding two-letter model. We classify all positive integer-valued rational functions giving a second trajectory by a table of identities, with no bound on the number of states, output delays or degrees. All accepted outputs eventually merge with the original trajectory on a positive infinite input. No accepted launch is smaller. We also exclude nonlinear rational functions from finite lists of relations observed on just **one** such orbit.

This uses the time adjustment of [DELAYS](../independent/DELAYS.md) and the single-orbit perspective of [RATIONAL](../independent/RATIONAL.md), which study a different alphabet with a disjoint companion. We give the complete argument for the variable-length language here.

## 1. Rules and precise claims

Write $T(x)=(3^e x+e)/2$, $e=x\bmod2$. In signed arguments parity has the same meaning. On positive w use
$$
 \begin{array}{c|c|c|c|c}
      &\text{domain}&\Phi(w)&\ell&\text{parities from }4w-1\\\hline
    I&w\equiv0\bmod 2&3w/2&1&1\\
    J&w\equiv7\bmod 8&(9w+1)/8&3&110 .
 \end{array}
$$
Thus $T^\ell(4w-1)=4\Phi(w)-1$. These are the runs of 1 and 110 in [SEPARATED](SEPARATED.md). Every finite input string has arbitrarily large realizations since each branch numerator has odd linear coefficient and each domain is one class modulo $2^\ell$. Along an infinite positive input the w values would grow at least by $(9/8)^n$ after n letters. Its string could not be ultimately periodic. Indeed a prefix of total length L specifies the input modulo $2^L$, so two positive inputs with identical infinite continuations must agree. Two equal tails on a single increasing path are impossible.

Consider any set of states labelled by nonconstant rational functions $f\in\mathbb Q(w)$, each giving positive integers for all sufficiently large positive integer w. For each state and each of $I,J$ require a successor labelled g and an integer $t\ge0$ such that
$$
                      T^t(f(w))=g(\Phi(w))                              \tag{1}
$$
on all sufficiently large integers in that letter's domain. Multiple states can have the same label. No common bound on t or any attribute of the table is imposed.

**Table theorem.** Exactly the following labels can occur in such a table. They are affine $f(w)=aw+b$ with $a,b\in\mathbb Z$, $a>0$. Write $n=v_2(a)$ and count q odd departures of the signed shortcut from b through n steps. Then
$$
 \boxed{\qquad
                 (3^q a/2^n,\ T^n b)\in\{(9,-1),(27,-1)\}.
       \qquad}                                                         \tag{2}
$$
For every such f one has $f(w)\ge4w-1$ at positive integer w. At all sufficiently late observations on an infinite positive input the output after the indicated time adjustment is $9w-1=T^2(4w-1)$. The total elapsed output time diverges.

**Single-orbit theorem.** Suppose only that $w_i$ is an infinite positive input, that y is positive, and
$$
                   T^{t_i}y=f_i(w_i)
$$
holds at every input boundary with nondecreasing nonnegative integer times $t_i$ of bounded increments. The $f_i$ are chosen from a finite list of nonconstant rational functions, with no assumption of identities on other inputs. Then all sufficiently late labels are affine. If the input contains every finite word, y eventually meets the trajectory from $4w_0-1$. Both conclusions extend to observations on any subsequence with bounded gaps. Neither theorem excludes a positive infinite input.

## 2. How a table loses the nonlinear terms

A rational function taking integer values on arbitrarily large positive integers must be a polynomial. The polynomial part has values of bounded denominator on integers and the proper part tends to zero. Thus the latter vanishes infinitely often. A label of degree d has positive leading coefficient a with $d!a$ an integer by taking d successive finite differences.

On each transition in (1) at least one output parity string works infinitely often. Its formula
$$
                        3^q f(w)+C=2^t g(\Phi(w))                     \tag{3}
$$
is then an identity of polynomials, for an integer C and $0\le q\le t$. In particular degrees are preserved. Iterate along s letters I, collecting the total output time $T_s$ and odd count $Q_s$. With $a_s$ the final leading coefficient and $a_0$ the initial one, we have
$$
          a_s=a_0\,3^{Q_s-ds}2^{ds-T_s}
             =a_0(3/2)^{T_s-ds}3^{Q_s-T_s}.
$$
Since $a_s\ge1/d!$ and $Q_s\le T_s$, we obtain $T_s\ge ds-O_f(1)$.

Apply the composite identity at $w=2^s u$ and $2^s(u+1)$ for arbitrarily large positive integers u. The final polynomial is evaluated at $3^su$ and $3^s(u+1)$, both integers. Subtracting gives
$$
           v_2\big(f(2^s(u+1))-f(2^s u)\big)\ \ge\ T_s .
$$
If e is the lowest positive exponent in f and its coefficient is c, the left side equals $se+v_2(c)$ for large s. The power difference $(u+1)^e-u^e$ is odd and all later terms have strictly higher valuation. Thus $e=d$. This works starting at **every state**, so each label has the form $aw^d+b$. In a J transition the coefficient of $w^{d-1}$ on the right of (3) is nonzero. For $d\ge2$ it vanishes on the left. This proves affinity, and integer values on all large inputs imply integral coefficients.

## 3. Classifying the adjusted formulas

For a letter write $\Phi(w)=(3^p w+\epsilon)/2^\ell$, so $(p,\epsilon)=(1,0)$ or $(2,1)$. For an affine f advance the output by $n=v_2(a)$ steps. The resulting formula on every integer w is
$$
       \widetilde f(w)=3^q a\,w/2^n+T^n b
$$
with q as in (2), since the parity string through n steps depends only on the input modulo $2^n$. For a successor g use $n'$ analogously. Comparing the 2-orders of the linear terms in (3) yields
$$
                      t+n'=\ell+n.
$$
Thus the adjusted table has odd integral slopes and uses exactly $\ell$ output steps. We prove a slightly stronger lemma for the later application.

**Lemma.** An adjusted table with odd positive rational slopes bounded away from zero and rational intercepts integral at two has only the formulas $9w-1,27w-1$. Here we assume identities (3) with $t=\ell$ and parity strings given by the branch rule in $\mathbb Z_2$ on each input class. An odd slope means 2-order zero. The lemma permits rational coefficients using trit information, even without ordinary identities on every lift.

Write a formula as $aw-m$. At each transition of p input odd departures and q output odd departures the slope becomes $a'=3^{q-p}a$. From any starting state the smallest reachable slope $\mu$ exists by the lower bound and discreteness of the powers of three. At any state of this slope, every subsequent I step must be odd at the output. At $w=0$ this means $-m$ has an all-odd signed trajectory, hence $m=1$ by the identity $T(x)+1=3(x+1)/2$ at odd steps. Now try J, substituting $w=-1$ for its class. The first output is even since $\mu$ is odd. Thus $q\le2$, and minimality forces equality. The successor again has intercept $-1$. Consequently $-(\mu+1)$ is fixed by its three-step branch of T with two ones and starting in a zero. The only possible word is 011 with formula $(9x+10)/8$, giving $\mu=9$.

For any starting state write $a=9\cdot3^k$, $k\ge0$. Along repeated I, each even departure at $-m$ reduces k by one. Thus at most k such departures occur, and the remaining trajectory is all odd, at $-1$. Inverting this finite signed path shows
$$
                         1\le m\le2^k.
$$
Indeed inverse steps on the negative magnitude are $u\mapsto2u$ and $u\mapsto(2u+1)/3$, the latter keeping $[1,\infty)$ and never increasing u there.

In a J transition write $a'=9\cdot3^{k'}$, and $m'$ for the successor parameter. Evaluate at $w=-1$, so $T^3(-a-m)=-a'-m'$. With C the usual numerator in (3),
$$
                  8m'=a'+3^q m-C,\qquad
                  C\le\begin{cases}
                       0&q=0,\\4&q=1,\\10&q=2,\\19&q=3 .
                  \end{cases}
$$
The listed bounds follow by placing the odd bits last. Hence $9\cdot3^{k'}\le 8\cdot 2^{k'}+1$, forcing $k'=0$. Now $m'=1$ and $q=2-k$. For $k=2$ this would give $8=9+m$, impossible. At $k=1$ we get $3m=C-1\le3$, forcing $m=1$. At $k=0$ the repeated I argument already gives $m=1$. This proves the lemma.

Directly, both adjusted formulas stay unchanged on I, and both become $9w-1$ on J. These identities hold for every allowed positive w. A formula satisfying (2) can therefore be added to that table by taking $n+\ell$ steps on its first transition and using the adjusted successor. This proves sufficiency. For any such formula let $Y=T^n f(w)=9w-1$ or $27w-1$. With q odd steps, output Y is maximized at fixed launch by placing all odd steps last. Thus
$$
                  f(w)\ge 2^{n-q}\big((2/3)^q(Y+1)-1\big).
$$
Since $q\le2$ for the first slope and $q\le3$ for the second by (2), the right side is at least $4w-1$. Every infinite positive input contains J infinitely often as I alone exhausts the factors of two. Hence the adjusted paths agree with $9w-1$ eventually. The nondecreasing elapsed output times tend to infinity since the actual values, bounded below by $4w-1$, tend to infinity. In applying an arbitrary table to small w, (3) remains an identity and the output parities are fixed on the input class: the time relation implies $t\le\ell+n$, and varying w by $2^\ell$ preserves those parities.

## 4. A finite list on one orbit

For observations with gaps, fill each gap by holding the output time fixed and expressing the previous input as an affine function of the current w using the intervening letters. This retains a finite list of rational functions. Discard functions used only finitely often. As in §2 each remaining function is a polynomial with positive leading coefficient. Along consecutive observations there are only finitely many possible choices of functions, letter, time gap and output parity string. Consequently (3) is an identity eventually at every transition, since any nonidentity has only finitely many roots and $w_i\to\infty$. The degree d is now constant.

If $d\ge2$, let r be minus the coefficient at $w^{d-1}$ divided by d times the leading coefficient, namely the mean of the roots counted with multiplicity. In (3), adding C has no effect on r. Comparing coefficients gives
$$
                            r_{i+1}=\Phi_i(r_i).
$$
These rational numbers take only finitely many values. They must all be integral at two on this tail. Indeed any negative 2-order would decrease by the input length on each subsequent step, since the numerator $3^p r+\epsilon$ then has the same order as r. Integrality of the next value forces $r_i\equiv0\bmod2$ at I and $r_i\equiv7\bmod8$ at J. These two conditions are disjoint. A finite sequence of states with that deterministic next-letter rule is ultimately periodic, contradicting §1. This excludes all degrees above one.

Now assume the input contains every finite word. For $T^{t_i}y=a_i w_i+b_i$ replace the output time by $t_i+v_2(a_i)$. For positive shifts take actual forward steps, and for negative shifts invert the actual earlier branch string. The times $t_i$ tend to infinity by the finite list and $w_i\to\infty$, so the latter adjustment is possible on a tail. This gives a finite list of adjusted formulas with odd positive slopes and 2-integral intercepts, the latter because the observations are ordinary integers. The new time differences have bounded absolute value. Again every observed relation is eventually an identity, allowing inversion if the adjusted output time temporarily decreases. Comparing slope 2-orders gives time increment exactly $\ell$. The output parity string is now determined by the formula and the input letter, since an odd rational slope and a 2-integral intercept map a class modulo $2^\ell$ into just one such class. Then (3) determines the successor formula.

For completeness, a finite deterministic partial table supporting this input must contain a reachable nonempty total subtable. Otherwise, from each state some finite word forces an undefined transition, since if every continuation works the reachable set is total. Starting with the full set of possible states, use such a word to discard one and pass to the images of the survivors. Determinism prevents their number increasing. Repetition gives a single finite word unreadable from every state, contrary to the hypothesis. The same argument applies to the table of formulas seen infinitely often on our path, after deleting an initial segment. Each formula of its total subtable therefore occurs on the path. The lemma gives an occurrence of one of the adjusted formulas in (2). Determinism and the next J then force agreement with $9w-1$ from then on. This proves the single-orbit assertion.

## 5. Boundary

A relation with unbounded denominators along a single path or an exceptional input omitting a word need not supply a total table. Excluding the latter was unnecessary for the nonlinear part. The affine assertion for a single path uses the full-language hypothesis. [monomial.py](monomial.py) checks the finite branch identities and time adjustments for the integral launches. The general classification is a written argument.

