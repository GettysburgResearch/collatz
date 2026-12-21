# A single escaping parity word defeats adaptive leading-digit rules

**PROPOSED.** A deterministic machine reads leading-digit information at each step, guesses the parity, then sees the truth before updating its memory. It may be designed after seeing the entire word. We prove a lower bound for the number of mistakes, even allowing one freely chosen real threshold per cut and charging nothing for the precision of a threshold. It concerns every hypothetical escape. The main bound uses [Escape (1)–(2)](../../strike/ESCAPE.md), whose quantitative Diophantine inputs are specified there. A stronger bound for slow paths uses no Subspace Theorem.

## 1. Statement

Let $x_i=T^i x$ for $T(2v)=v$, $T(2v+1)=3v+2$, and $w_i=x_i\bmod 2$. All logs are base two unless marked otherwise, and $\log^{(j)}$ denotes j iterations. Let
$$
                     F(N)=\frac{\log^{(3)}N}{\log^{(4)}N}
$$
for sufficiently large N.

Choose **one** of the following observations, and divide the unit circle into arcs with k endpoints. Use $k=1$ for a constant observation. At endpoints one may assign arbitrary labels.

* The binary phase $\{\log_2 x_i\}$.
* The ternary phase $\{\log_3 x_i\}$.
* The phase $\{\log_{3/2}(x_i+1)\}$.

The machine has s states. At date i it receives the current arc label, predicts $w_i$ and updates by a deterministic function of the old state, the label and the true bit. At an error it may even be reset to **any** state. Any forced change of a prediction or reset at other dates can be charged as an additional error. The initial state, cut locations, all tables and the choice of observation may differ at each N. The tables are fixed through a run unless otherwise stated.

There is an absolute $c>0$ such that if the orbit of x escapes, then, for all sufficiently large N depending on x, every such machine on dates $0\le i<N$ with $sk\le c F(N)$ makes at least
$$
                      \boxed{c F(N)\log N}                        \tag{1}
$$
errors. In particular **no** eventually correct fixed machine of this kind can generate an escaping parity sequence. This includes any fixed number of leading binary digits, any fixed number of leading ternary digits, and tests using the last several parities as memory. We allow combining the memory and the selected observation. We have no theorem here allowing all three phases simultaneously.

There is a second bound with no asymptotic assumption on the orbit. Suppose $x_0,\ldots,x_{N-1}$ are distinct and let $L=1+\lfloor\max_{i<N}\log x_i\rfloor$. With E errors we obtain
$$
        N\ \ll\ L\big(1+E+sk3^k(1+\log^* L)\big),                   \tag{2}
$$
where $\log^*$ counts iterations until at most one. Thus on any hypothetical polynomially bounded escape, even for the machines of (1), one needs $\gg_x N/\log N$ errors. More generally one needs $\gg N/L$ errors if $L\le N^{1-\delta}$ for fixed $\delta>0$ and N large. Without a phase observation, the cost $sk3^k(1+\log^* L)$ in (2) can be replaced by s.

These estimates constrain a specified information model. They leave open unbounded computation from the full integer. A machine with unbounded memory, or access to an external clock giving the correct bit at every step, need not obey them.

### Relation to earlier work

The phase coding and the idea of counting windows around exceptional positions are related to [Phase rules, paper 205, §§5–6](https://rstation.ai/problems/collatz/papers/205), in which a small cover of the binary phases at consecutive odd departures forces descent. Here **no upper bound** on the length of the arcs assigned to either output is imposed. For example a rule can explicitly choose supercritical odd density and switch between rules based on the observations. The price is determinism except at the charged mistakes. We use the earlier [quantitative complexity argument](../../strike/ESCAPE.md) and sum constraints at separated **heights**, confining the errors to late portions of their respective time windows. Compare [PR 250 on short periodic pieces](https://github.com/GettysburgResearch/collatz/blob/7f37c8da6cfea517a34dbd61e52b3651f12ace36/research/tate-20261220/flux/SCALES.md) for a stronger rate in its periodic setting.

## 2. Rotation with steps that may pause

In each case write $\phi_i$ for the true phase. There is a fixed irrational $\alpha$ and an active flag $a(w_i)$ equal to zero or one such that
$$
 \phi_{i+1}=\phi_i+\alpha a(w_i)+e_i\pmod1,\qquad
           0\le e_i\le C/x_i,\qquad a(w_i)=0\ \Longrightarrow\ e_i=0.
                                                                    \tag{3}
$$
For the binary phase take $\alpha=\log_2 3$ and $a(w)=w$. For the ternary phase take $\alpha=-\log_3 2$ and $a(w)=1$. For the third use $\alpha=-\log_{3/2}2$ and $a(w)=1-w$. Indeed on odds $Tx+1=3(x+1)/2$, and on evens $Tx+1=((x+1)+1)/2$. Thus an inactive step leaves the phase **exactly** unchanged.

For this finite list of rotations choose absolute $D,d>0$ with
$$
                  \|j\alpha\|_{\mathbb R/\mathbb Z}\ge d j^{-D}
                    \quad(j\ge1).                               \tag{4}
$$
This is the standard fixed linear-forms estimate, for example [Matveev's theorem as stated in Theorem 3.1 here](https://nyjm.albany.edu/j/2020/26-32v.pdf#page=4). After clearing the fixed logarithmic denominator each difference from the nearest integer is a nonzero combination of $\ln 2,\ln 3$ with integral coefficients of size $O(j)$, using multiplicative independence. Any zero coefficient is harmless.

Fix $P(m)=C_0(m+1)^{D+2}$ with $C_0$ large enough. Consider a contiguous piece of at most m dates with all states $\ge P(m)$. Starting with its first true angle, the ideal angles obtained by deleting $e_i$ in (3), still using the actual active flags, are within $d m^{-D}/4$ of the true angles throughout. Among the ideal angles of the distinct active counts $0,\ldots,m$, at most one per cut is that close by (4). Thus all possible observation differences are confined to at most k intervals of dates, each with constant active count. Throughout any one such interval the phase is constant and at most the **last** date may have an active bit. Repeated pauses do not cost one error per date.

For a single ideal run the number of different length-r words without a mistake is at most
$$
                             s(2kr+1).                            \tag{5}
$$
Indeed the starting state and the initial angle determine the word by the predicted bits with truthful feedback. Split the circle at the translates of the k endpoints by $-j\alpha$ for $0\le j<r$. Each open cell gives a fixed list of labels at possible active counts and the cut points can be treated separately. This counts all possible starts even when the comparison to the ideal run began much earlier.

Consequently on any such piece, the number of different length-r factors with starts in a specified subinterval is at most
$$
              s(2kr+1)+3kr+1+r E',                              \tag{6}
$$
where $E'$ counts errors in the union of the length-r windows in question. Each exceptional interval costs at most $2r$ starts crossing one of its boundaries. Windows contained in it have only the inactive symbol apart from a possible final active bit, giving at most one additional constant word and at most one additional start per interval. All remaining windows are counted by (5) or contain an error. The same estimate holds across several pieces with the $3kr+1$ allowance paid per piece, while (5) is paid just once for a common machine. In particular (5) does not require the active count to be independent of the predicted bits.

## 3. A bound when the states are small

Here is an elementary packing argument using (4). On a list of distinct states, the starts with $x_i<2^r$ have **different** length-r factors whenever these factors are available. Indeed the parity sequence of length r is in bijection with the starting residues modulo $2^r$ by binary lifting.

For use on many short pieces, we need a single list covering **all** error-free length-r windows with every state in the window $\ge P(r)$. There are at most
$$
                        s(4kr+1)3^k                               \tag{7}
$$
such words. Indeed split the possible initial angles by both endpoints of the small neighborhoods of radius $d r^{-D}/4$ around each translated cut. Cells and points give the factor $4kr+1$ (reduce d if necessary). For each possible active count $j<r$ the true label lies in the list of arcs and endpoints met within this radius of the ideal angle. To ensure this list is fixed on a cell, the arc labels are regarded as the labels of the open components between consecutive cuts, with a separate allowed value at each cut. A neighborhood containing $k_j$ cuts permits at most $2k_j+1$ choices. Since the translated angles are spaced by (4), $\sum_j k_j\le k$. At a given active count the phase stays exactly fixed until that count changes. Thus an entire list of labels at active counts can be chosen in at most $\prod_j(2k_j+1)\le3^k$ ways. Given this list and starting state, all outputs on the window are determined. This proves (7), including windows started at different heights.

Fix an integer $r\ge1$. Consider a collection of dates in the given run with pairwise distances at least $20r$ and $x_t<2^r$. Omitting at most two near the ends ensures that $[t,t+8r)$ lies in the run for each retained date. These neighborhoods are disjoint. Discard each neighborhood containing an error, at the cost of at most E centers. We claim that there are at most $O(1+sk3^k(1+\log^*r))$ remaining.

Start with scale $u=r$. At any stage every active center t has $x_t<2^u$. For an absolute large threshold $u_0$ assume $u\ge u_0$, and consider $[t,t+4u)$. If all states there are at least $P(4u)$ the center is good. For its first u starts the states are below $2^{2u}$ since $Tz\le2z$. The length-$2u$ windows there are all distinct across these starts and all good centers, by binary lifting. Bound (7) thus allows at most $O(sk3^k)$ good centers. Remove them. From each surviving center move forward to a date with $x_i<P(4u)$. Use the new scale
$$
                    u'=\lceil\log P(4u)\rceil+1.
$$
Choose $u_0$ so that $u'\le u/2$ above it. The total travel including the last window is less than $8r$, so all windows remain in their disjoint original neighborhoods. Since $u'=O(\log u)$ this iteration has at most $O(1+\log^* r)$ stages. For example two iterations reduce u below $\log u$ for sufficiently large u. At the end at most $2^{u_0}$ centers remain by distinctness. This proves the claim.

Taking $r=L$ and centers at spacing $20L$ proves (2). In fact the argument also bounds **all visits** below $2^r$ by $O(r(1+E+sk3^k(1+\log^* r)))$ for any r, by taking a maximal separated subcollection. Without observations, on error-free length-L windows there are only s possible outputs. Each error spoils at most L windows and one loses fewer than L starts at the end, giving $N\le s+LE+L$.

## 4. Many disjoint late windows on a large rise

Fix $A=\lfloor10^{-19} F(N)\rfloor$. We consider sufficiently large N so $A$ is large. The constants are deliberately small. Suppose $sk\le A/100$. If $L\le\sqrt N$, (2) already implies a stronger error bound than (1). Indeed $sk3^k(1+\log^* L)=N^{o(1)}$. Otherwise fix a date $T<N$ at which $x_T$ has bit length L.

Consider indices j divisible by three in the interval
$$
               (\log N)/8\le j\le(\log N)/4,\qquad n=2^j.
$$
Take $t_j$ to be the date just after the **last** state below $2^n$ up to time T. For fixed initial x and large N such a date exists, $2^n\le x_{t_j}<2^{n+1}$, and all states through T from there are at least $2^n$. In particular $T-t_j\ge L-n-2>An$ by the bound on a single upward step. Also $t_j$ is nondecreasing with j.

By the finite theorem in [Escape §1](../../strike/ESCAPE.md), using $B=2$, at most
$$
                  2^{\,2^{\,2\cdot10^{15} A\log(2A)}}
                   = o(\log N)                                  \tag{8}
$$
of these j are exceptional. Indeed the innermost exponent is at most $\tfrac12\log^{(3)}N$ eventually. For every other j put $V=w_{[t_j,t_j+An)}$. If no length-n block repeats, $p(V,n)=(A-1)n+1$. Otherwise the reverse weak inequality in Escape (2) gives
$$
              p(V,n)\ \ge\ (A-2)n/\log_2 3.
$$
The bound also holds in the first case. Delete the starts before $t_j+\lceil An/4\rceil$. There remain at least $An/4$ distinct length-n factors for large A. This is the reason for working with the **later** part of each window.

Apply (6) with $m=An$, $r=n$ on this high piece. Indeed $2^n\ge P(An)$ for all the chosen j eventually. The errors in the interval
$$
                   [t_j+\lceil An/4\rceil,t_j+An)
$$
number at least $A/4-8sk\ge A/8$. The later intervals are disjoint since each next n is at least eight times its predecessor and the $t_j$ are ordered. There are at least $(\log N)/30$ nonexceptional indices eventually. This proves (1), for instance with $c=10^{-23}$. The count even permits refitting a **separate** phase rule on each of these disjoint later intervals: to use (6) there, simply start the approximation (3) anew at that interval's first date.

All constants in the error lower bounds concern sufficiently large inputs. The limits do not identify a practical length. The arguments provide no supply of correct rules for an arbitrary escaping trajectory, so they do not exclude escape itself.

## 5. Other input streams

One can replace the phase by any one supplied stream whose number of distinct length-r factors is at most $kr$ for every r up to N. In this model each error-free length-r output is determined by the initial state and the input window. The bound $skr+rE$ replaces (6) for the whole prefix. The proof of (1) still applies, and now binary lifting directly gives $N\le L+skL+LE$. Thus even with truth feedback one cannot follow an escaping parity word with a bounded number of edits from any one such stream. The stream may depend arbitrarily on the entire prefix. This includes arbitrary circle rotation codings by fixed numbers of arcs with the constant adjusted for the number of endpoints. No precision bound on the rotation number is required.

The [finite replay](check_phase.py) exhausts short windows on actual starts and verifies exact lift and label invariants and the error accounting on short ideal rotation inputs. It does not test any asymptotic estimate.
