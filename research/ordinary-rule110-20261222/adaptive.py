"""Use an answer to select the next actual launch. Feed four.cpp --paths on stdin."""
from itertools import product
from cells import run, rule, score
from fold import load_edges, displacement, compressed, GATES, verify, seed

def route(rows,k,q,queries):
    # One (launch, [(possible endpoint, next bit), ...]) per incoming state.
    # Neither launch is run by this encoder.
    x0,x1=[x for x,_ in queries]
    h=1+max([x0,x1]+[y for _,labels in queries for y,_ in labels])
    d=x1+(h<<k)-x0
    rows.extend(displacement(d))
    points=[(y+i*h*3**q,b) for i,(_,labels) in enumerate(queries) for y,b in labels]
    assert 2<=len(points)<=4
    while len(points)<4:
        points.append((1+max(y for y,_ in points),0))
    ref=points[0][0]
    offsets=tuple(y-ref for y,_ in points)
    assert len(set(offsets))==4
    rows.append((k,q,x0,ref))
    rows.extend(compressed(offsets))
    mask=sum(b<<j for j,(_,b) in enumerate(points))
    rows.append(GATES[mask])


def main():
    load_edges()
    # Raw s=0 and s=3 have complementary outputs. The other branch has
    # a false count, or the right count with an impossible candidate list.
    labels=[(20,0),(19,1)]
    bad_count=(256, labels)
    bad_list=(181, [(7,0),(12,1)])
    assert run(256,8)[1]!=3 and run(181,8)==(20,3)
    cases=0
    for b,s,invalid in product([0,1],range(6),[bad_count,bad_list]):
        queries=[invalid,invalid]
        queries[b]=(181-s,labels)
        rows=[(0,0,1-b,1)]
        route(rows,8,3,queries)
        expected=int(2<=s<=4)
        verify(rows,expected)
        cases+=1
    print(cases,"inactive-promise violations passed on both ordinary deadlines")
    # Vary the state and the query chosen at every edge. Reference evaluation
    # runs separately from launch construction.
    stream=[(0,1,1),(1,1,1),(0,0,1),(1,0,0),(1,1,0),(0,0,0)]
    for initial in (0,1):
        b=initial
        program=[]
        for j,triple in enumerate(stream):
            both=[bad_list if j%2 else bad_count]*2
            both[b]=(181-score(*triple),labels)
            program.append(both)
            b=rule(*triple)
        rows=[(0,0,1-initial,1)]
        for queries in program:
            route(rows,8,3,queries)
        k=sum(r[0] for r in rows)
        q=sum(r[1] for r in rows)
        y,t=run(seed(rows,12345,20),k)
        assert t==q and y%(1<<20)==12345-b
        print("6 successive choices, initial",initial,"answer",b,"lengths",verify(rows,b))

if __name__=="__main__":
    main()
