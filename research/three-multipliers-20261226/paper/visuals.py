from reportlab.pdfgen import canvas
from reportlab.lib.colors import HexColor
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from pathlib import Path
import math
import subprocess
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
for name,f in [('Lato','Regular'),('Bold','Bold')]:
    fontfile=subprocess.check_output(['fc-match','-f','%{file}',f'Lato:style={f}'],text=True)
    pdfmetrics.registerFont(TTFont(name,fontfile))
ink='#142E41';sea='#006E70';orange='#C55126';light='#EAF5F3';mute='#465D6C';line='#C8D7DB';white='#FFFFFF'
def fill(c,cx):c.setFillColor(HexColor(cx))
def stroke(c,cx):c.setStrokeColor(HexColor(cx))
def tx(c,x,y,s,size=11,cx=ink,font='Lato',anchor='left'):
    c.setFont(font,size);fill(c,cx)
    {'left':c.drawString,'right':c.drawRightString,'center':c.drawCentredString}[anchor](x,y,s)
def arrow(c,p,q,col,w=2.3,head=4.5):
    x,y=p;X,Y=q
    a=math.atan2(Y-y,X-x)
    u,v=math.cos(a),math.sin(a)
    X-=3*u;Y-=3*v
    stroke(c,col);fill(c,col);c.setLineWidth(w)
    c.line(x,y,X-u*head*.7,Y-v*head*.7)
    path=c.beginPath();path.moveTo(X,Y)
    path.lineTo(X-head*u+head*.57*v,Y-head*v-head*.57*u)
    path.lineTo(X-head*u-head*.57*v,Y-head*v+head*.57*u)
    path.close();c.drawPath(path,stroke=0,fill=1)
def crossing():
    c=canvas.Canvas('crossing_diagram.pdf',pagesize=(460,170))
    from three_rules import LEFT,UP
    fill(c,'#F3F7F8');c.roundRect(0,0,460,170,8,stroke=0,fill=1)
    def loc(x,y):return (13+x*19,15+y*20)
    for x in range(8):
        for y in range(8):
            fill(c,'#BACBD0');c.circle(*loc(x,y),1.3,stroke=0,fill=1)
    for path,col in ((UP,sea),(LEFT,orange)):
        for p,q in zip(path,path[1:]):
            if (p,q)==((5,7),(3,6)):
                stroke(c,'#F3F7F8');c.setLineWidth(6);c.line(*loc(*p),*loc(*q))
            arrow(c,loc(*p),loc(*q),col,1.9,4.1)
        for p in path:
            fill(c,col);c.circle(*loc(*p),2.6,stroke=0,fill=1)
    stroke(c,line);c.setLineWidth(.65);c.line(166,14,166,156)
    tx(c,185,140,'Each dot is one pair of exponents',14,ink,'Bold')
    tx(c,185,111,'Northbound',11,sea,'Bold')
    tx(c,185,95,'Multiplying by 3 moves one row up.',11)
    tx(c,185,71,'Westbound',11,orange,'Bold')
    tx(c,185,55,'Dividing by 12 moves two columns left',11)
    tx(c,185,40,'and one row down. The paths cross',11)
    tx(c,185,25,'between integer states.',11)
    c.showPage();c.save()
if __name__=='__main__':crossing()
