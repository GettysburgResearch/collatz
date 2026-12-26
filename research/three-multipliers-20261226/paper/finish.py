"""Add a clickable reading guide, running folios and a table of contents."""
from visuals import *
import fitz, re
src=fitz.open('paper.pdf')
W,H=src[0].rect.width,src[0].rect.height
assert len(src)==32
out=fitz.open()
out.new_page(width=W,height=H)
out.insert_pdf(src)
c=canvas.Canvas('overlay.pdf',pagesize=(W,H))
pad=56.8
def hline(y,col=line,width=.55):
    stroke(c,col);c.setLineWidth(width);c.line(pad,y,W-pad,y)
def put(x,y,t,size=11,color=ink,font='Lato',anchor='left'):
    tx(c,x,y,t,size,color,font,anchor)
    if anchor=='left':
        assert pdfmetrics.stringWidth(t,font,size)<W-pad-x+1,(t,pdfmetrics.stringWidth(t,font,size)+x)
fill(c,ink);c.rect(0,H-282,W,282,stroke=0,fill=1)
put(pad,H-49,'COLLATZ     /     RESEARCH DRAFT',9.5,'#79DED1','Bold')
put(W-pad,H-49,'26 DEC 2026',9.5,'#DBE7E8','Bold','right')
hline(H-63,'#42606E')
put(pad,H-118,'Three multipliers and',37,white,'Bold')
put(pad,H-161,'the limits of a queue',37,white,'Bold')
put(pad,H-203,'A periodic rule can simulate a computer. The ordinary shortcut',13,'#D4E9E8')
put(pad,H-222,'puts measurable limits on how much information can survive',13,'#D4E9E8')
put(pad,H-241,'a climb to a larger integer.',13,'#D4E9E8')
put(pad,H-318,'READING GUIDE',10,sea,'Bold')
put(W-pad,H-318,'SELECT A SECTION',9,mute,'Bold','right')
blocks=[
(2,'A','A threshold for three formulas','With multiplication by 2 and 3, division by 12 allows a universal','program. Division by 6 forces decidability. The selector matters.'),
(13,'01','Distinct first entries for ordinary Collatz','The proposed count and timing law account for paths that meet','at different dates. The proof has no fixed time cutoff.'),
(21,'08','Can the shortcut store a queue?','Two obstructions restrict encoding rate and simulation time.','The second allows data-dependent dates and variable-length codes.'),
(24,'B','Checking the two claims in the screenshots','Two independently generated constants, a classification of the','permutations, and the remaining case of two affine formulas.'),
(30,'C','Implications for the project','Sparse changes preserve the first-entry law while allowing','undecidability. Includes a test for future compiler proposals.')]
links=[]
for j,(pg,label,title,a,b) in enumerate(blocks):
    y=H-334-j*75
    hline(y)
    put(pad,y-21,label,11,sea,'Bold')
    put(pad+42,y-21,title,13.5,ink,'Bold')
    put(W-pad,y-21,str(pg).zfill(2),11,sea,'Bold','right')
    put(pad+42,y-39,a,10.8,mute)
    put(pad+42,y-53,b,10.8,mute)
    links.append((fitz.Rect(pad,H-y,W-pad,H-y+73),pg-1))
hline(68)
put(pad,47,'Proposed proofs for review. The ordinary conjecture and P-hardness remain open.',10.4,ink,'Bold')
c.showPage()
for idx in range(len(src)):
    hline(42)
    put(pad,26,'COLLATZ     /     RESEARCH DRAFT',8.5,mute,'Bold')
    put(W-pad,26,str(idx+2).zfill(2),9.5,sea,'Bold','right')
    c.showPage()
c.save()
overlay=fitz.open('overlay.pdf')
for i in range(len(out)):
    out[i].show_pdf_page(out[i].rect,overlay,i)
for box,page in links:out[0].insert_link({'kind':fitz.LINK_GOTO,'from':box,'page':page,'to':fitz.Point(0,0)})
for i in range(1,len(out)):
    out[i].insert_link({'kind':fitz.LINK_GOTO,'from':fitz.Rect(pad,H-41,pad+170,H-15),'page':0,'to':fitz.Point(0,0)})
toc=[[1,'Reading guide',1]]
for i,p in enumerate(src):
    titles=p.get_text().strip().splitlines()
    if i+2 in [b[0] for b in blocks]:
        toc.append([1,next(b[2] for b in blocks if b[0]==i+2),i+2])
    toc.append([2,titles[0]+'   '+titles[2],i+2])
out.set_toc(toc)
out.set_metadata({'title':'Three multipliers and the limits of a queue','subject':'Generalized and ordinary Collatz dynamics • 26 December 2026','author':'Collatz research draft'})
out.save('Collatz-Three-Multipliers.pdf',garbage=4,deflate=True)
doc=fitz.open('Collatz-Three-Multipliers.pdf')
for i in (1,2,6,10,13,20,24,29,33):
    doc[i-1].get_pixmap(matrix=fitz.Matrix(1.13,1.13)).save(f'read{i}.png')
print('Pages',len(doc),'links',sum(len(p.get_links()) for p in doc),'outlines',len(doc.get_toc()))
print('Contents',doc.get_toc()[0:4])
