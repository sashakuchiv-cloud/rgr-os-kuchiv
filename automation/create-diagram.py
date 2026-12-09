from PIL import Image, ImageDraw, ImageFont
from pathlib import Path
root=Path(r'E:\RGR_OS_2025\wordpress-rgr')
out=root/'docs'/'architecture.png'
font_path=r'C:\Windows\Fonts\arial.ttf'
ft=ImageFont.truetype(font_path,31)
fb=ImageFont.truetype(font_path,24)
fs=ImageFont.truetype(font_path,19)
im=Image.new('RGB',(1450,570),'#f7f9fc')
d=ImageDraw.Draw(im)
d.text((62,35),'Архітектура WordPress у Docker Compose',font=ft,fill='#142538')
d.rounded_rectangle((355,120,1385,400),radius=25,outline='#9fb4c8',width=3)
d.text((380,135),'app-network (bridge)',font=fs,fill='#53677b')
boxes=[((60,210,310,355),'Браузер','HTTPS', '#3255a4'),((390,210,640,355),'Nginx','80 / 443', '#147d7a'),((725,210,975,355),'WordPress','PHP-FPM', '#7a4ca2'),((1060,210,1310,355),'MySQL','8.4', '#ae6326')]
for box,title,sub,color in boxes:
 d.rounded_rectangle(box,radius=17,fill=color)
 x1,y1,x2,y2=box
 for txt,font,y in [(title,fb,y1+35),(sub,fs,y1+83)]:
  b=d.textbbox((0,0),txt,font=font);d.text(((x1+x2-(b[2]-b[0]))/2,y),txt,font=font,fill='white')
def arrow(x1,y1,x2,y2,label):
 d.line((x1,y1,x2,y2),fill='#243d57',width=5)
 d.polygon([(x2,y2),(x2-16,y2-9),(x2-16,y2+9)],fill='#243d57')
 b=d.textbbox((0,0),label,font=fs)
 d.text(((x1+x2-(b[2]-b[0]))/2,y1-110),label,font=fs,fill='#243d57')
arrow(312,282,385,282,'HTTPS')
arrow(643,282,720,282,'FastCGI 9000')
arrow(978,282,1055,282,'TCP 3306')
d.rounded_rectangle((600,445,940,505),radius=12,fill='#e7e3f1',outline='#a69abc',width=2)
d.text((640,461),'том wordpress',font=fs,fill='#51426c')
d.line((810,357,810,442),fill='#7a4ca2',width=3)
d.line((515,357,515,415,680,415,680,442),fill='#7a4ca2',width=3)
d.rounded_rectangle((1070,445,1320,505),radius=12,fill='#f4eadb',outline='#c6a678',width=2)
d.text((1117,461),'том dbdata',font=fs,fill='#714c22')
d.line((1185,357,1185,442),fill='#ae6326',width=3)
im.save(out)
print(out)