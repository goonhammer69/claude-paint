-- easel session "cabin": a painting replayed chunk by chunk.
-- Each "--@ chunk" line starts one chunk as it was run at the easel.
--@ engine 9
--@ knife-skim
--@ palette-carried-paint
--@ limbs-join-nearest
--@ reload-finite
--@ blend-feather
--@ brush-skim
--@ blend-at-masks
--@ glaze-film
--@ liquid-film-levels
--@ sealed-drawing-guide
--@ drawing-optics
--@ rag-lift
--@ full-palette-refuses
--@ pastel-current-heap
--@ calls-agree
--@ drain
--@ paper

--@ chunk 1
canvas{size=500, aspect=1.25, linen={12,11}, seed=927, ground={{pile={{"lead white",10},{"red earth",1.6}}, um=60, apply="knife", texture=0.4}}}
TY=505
LX,LY=600,185
wallL = pile{{"chrome yellow",2.2},{"lead white",7},{"Prussian blue",0.13}, blot=0.2, name="wallL"}
wallM = pile{{"chrome yellow",1.6},{"lead white",1.6},{"Prussian blue",0.4},{"red earth",0.2}, blot=0.2, name="wallM"}
wallD = pile{{"Prussian blue",1},{"chrome yellow",1.6},{"bone black",0.35}, name="wallD"}
tabL = pile{{"lead white",9},{"vermilion",1.1},{"chrome yellow",0.9}, blot=0.25, name="tabL"}
tabM = pile{{"vermilion",2.4},{"lead white",4},{"yellow ochre",0.8},{"cobalt blue",0.1}, blot=0.25, name="tabM"}
tabD = pile{{"red earth",2},{"vermilion",0.8},{"Prussian blue",0.25},{"lead white",0.5}, name="tabD"}
local function dl(x,y) return math.sqrt(((x-LX)/1.1)^2+(y-LY)^2) end
work(rect(0,0,1000,TY+6),{tool={kind="flat",width=20,hair=3,lay=7},coverage=2,length={50,140},angle=1.57,angle_jitter=0.05,fill=true,
 piles={{wallL,function(x,y) return 2.6*math.exp(-(dl(x,y)/190)^2) end},{wallM,function(x,y) return math.exp(-((dl(x,y)-250)/130)^2) end},{wallD,function(x,y) return 1.3*smoothstep(260,520,dl(x,y)) end}}})
-- the shadows each thing throws, away from the lamp
local function el(x,y,cx,cy,rx,ry) local d=math.sqrt(((x-cx)/rx)^2+((y-cy)/ry)^2); return 1-smoothstep(0.75,1.1,d) end
local function sh(x,y) return math.max(el(x,y,225,632,125,24),el(x,y,915,622,110,26),el(x,y,590,738,205,14)) end
work(rect(0,TY,1000,H-TY),{tool={kind="flat",width=16,hair=3,lay=7},coverage=2.2,length={30,110},angle=0,angle_jitter=0.05,fill=true,clip=true,
 piles={{tabL,function(x,y) return (1-sh(x,y))*1.4*math.exp(-((x-590)/270)^2-((y-625)/95)^2) end},{tabM,function(x,y) return (1-sh(x,y))*0.6 end},
  {tabD,function(x,y) return 6*sh(x,y)+smoothstep(300,560,math.abs(x-590))*0.8+smoothstep(715,800,y)*0.7 end}}})

--@ chunk 2
wait(25*24*60)
function fillm(m,p,a,w,l) work(m,{hand="detail",tool={kind="flat",width=w or 8,lay=5,hair=3},pile=p,length=l or {10,36},coverage=2.4,fill=true,clip=true,angle=a or 0}) end
function mixm(m,ps,a,w,l) work(m,{hand="detail",tool={kind="flat",width=w or 8,lay=5,hair=3},piles=ps,length=l or {10,30},coverage=2.4,fill=true,clip=true,angle=a or 0}) end
-- plank seams and table edge
local rg=brush{kind="rigger",width=4,point=1}
for _,x in ipairs{72,430,512,760,868,955} do rg:reload(wallD,0.9); rg:gesture({{x,0,0.6},{x+rand(-3,3),250,0.5},{x+rand(-2,2),TY,0.6}},{wobble=1}) end
rg:reload(tabD,0.9); rg:gesture({{0,TY,0.8},{300,TY+1,0.8}},{wobble=0.6}); rg:reload(tabD,0.9); rg:gesture({{300,TY+1,0.8},{650,TY,0.8}},{wobble=0.6}); rg:reload(tabD,0.9); rg:gesture({{650,TY,0.8},{1000,TY,0.8}},{wobble=0.6})
brass = pile{{"yellow ochre",3},{"chrome yellow",1.4},{"lead white",1.2},{"raw umber",0.4}, blot=0.2, name="brass"}
sea = pile{{"lead white",9},{"vermilion",1.4},{"cobalt blue",0.12}, blot=0.3, name="sea"}
hot = pile{{"vermilion",2.6},{"lead white",3},{"cobalt blue",0.1}, blot=0.3, name="hot"}
cream = pile{{"lead white",16},{"chrome yellow",0.3},{"vermilion",0.22}, blot=0.2, name="cream"}
-- porthole
local cx,cy=235,225
fillm(ellipse(cx,cy,138,138),brass,function(x,y) return math.atan(y-cy,x-cx)+1.57 end,10)
local g=ellipse(cx,cy,110,110)
mixm(g*rect(0,0,1000,cy+12),{{wallL,function(x,y) return smoothstep(130,230,y)+0.2 end},{wallM,function(x,y) return 1-smoothstep(110,210,y) end}},0.05,12)
mixm(g*rect(0,cy+12,1000,400),{{sea,function(x,y) return 1-smoothstep(245,330,y)*0.8 end},{hot,function(x,y) return smoothstep(255,335,y) end}},0,11)
for i=0,7 do local a=i*math.pi/4+0.3; local b=brush{kind="round",width=11,lay=6}; b:load(tabD,0.9); b:touch(cx+124*math.cos(a),cy+124*math.sin(a),{pressure=0.8}) end
-- lamp
fillm(rect(597,0,6,100),wallD,1.57,5)
mixm(poly{{566,95},{634,95},{704,176},{496,176}},{{hot,function(x,y) return 1 end},{sea,function(x,y) return 1.2*math.exp(-((x-575)/28)^2) end}},1.4,10)
-- notebook cover
fillm(poly{{420,592},{575,583},{724,590},{780,738},{592,728},{390,744}},wallD,0,9)

--@ chunk 3
wait(25*24*60)
palette{scrape={"wallM"}}
fillm(ellipse(LX,178,98,13),cream,0,8)
fillm(ellipse(270,212,22,22),hot,0.6,8,{6,16})   -- the sun outside
local k=knife{width=7}
for i=1,14 do k:wipe(); k:load(rand(0,1)<0.5 and wallL or cream,0.9); local y=246+i*6; local x=270+randn(0,5+i); local w=rand(10,26); if y<322 then k:lay({{x-w/2,y},{x+w/2,y}},{angle=1.57,pressure={0.2,0.35}}) end end
-- mug
coffee = pile{{"bone black",2},{"raw umber",2},{"red earth",0.7}, name="coffee"}
mugD = pile{{"Prussian blue",0.35},{"chrome yellow",0.9},{"lead white",1.8},{"bone black",0.12}, name="mugD"}
mugL = pile{{"lead white",8},{"chrome yellow",1.2},{"Prussian blue",0.1}, blot=0.2, name="mugL"}
local MX=335
fillm(ellipse(266,560,38,42)-ellipse(268,560,22,26),mugD,1.57,7,{6,18})
local body=poly{{MX-66,500},{MX+66,500},{MX+57,628},{MX-57,628}}+ellipse(MX,628,57,14)+ellipse(MX,500,66,17)
mixm(body,{{mugD,function(x,y) return 1-smoothstep(MX-45,MX+15,x) end},{mugL,function(x,y) return smoothstep(MX-30,MX+30,x) end}},1.57,10)
-- notebook: cover, then pages
pageS = pile{{"lead white",10},{"yellow ochre",0.8},{"cobalt blue",0.25}, name="pageS"}
mixm(poly{{434,597},{577,588},{592,718},{406,733}},{{cream,function(x,y) return 1-smoothstep(545,588,x) end},{pageS,function(x,y) return smoothstep(540,590,x) end}},0,10)
mixm(poly{{577,588},{714,596},{763,727},{592,718}},{{pageS,function(x,y) return 1-smoothstep(582,625,x) end},{cream,function(x,y) return smoothstep(580,630,x) end}},0.05,10)

--@ chunk 4
wait(25*24*60)
palette{scrape={"brass","sea"}}
fillm(ellipse(335,500,66,17),cream,0,5,{6,18}); 
fillm(ellipse(335,502,58,13),coffee,0,5,{6,18})
-- gneiss: bands squeezed and folded
local n=noise{seed=12,period=90,octaves=3}
local rock=poly{{748,612},{738,562},{768,506},{832,474},{902,494},{944,556},{934,612},{845,630}}:roughen(3,30,4)
rockm=rock
gd = pile{{"bone black",2},{"cobalt blue",0.6},{"lead white",1.2},{"raw umber",0.5}, name="gd"}
gl = pile{{"lead white",10},{"cobalt blue",0.18},{"raw umber",0.25}, blot=0.2, name="gl"}
gp = pile{{"lead white",7},{"vermilion",0.9},{"red earth",0.5}, blot=0.2, name="gp"}
local function v(x,y) return y+0.32*(x-840)+13*math.sin((x-760)/27)*math.exp(-((x-850)/75)^2)+9*n(x,y) end
local function ang(x,y) return -0.31-0.48*math.cos((x-760)/27)*math.exp(-((x-850)/75)^2) end
fillm(rock,gl,ang,6,{10,28})
local bands={{462,470,1},{482,486,1},{494,508,2},{514,519,1},{527,541,1},{549,553,1},{560,574,2},{580,592,1},{599,603,1},{611,625,2},{632,642,1},{650,662,1}}
for _,c in ipairs{2,1} do local m=mask(function(x,y) local q=v(x,y); for _,b in ipairs(bands) do if b[3]==c and q>b[1] and q<b[2] then return 1 end end return 0 end)
 fillm(m*rock,c==1 and gd or gp,ang,4,{8,24}) end

--@ chunk 5
wait(25*24*60)
-- shade the rock's far side with a dark glaze
shade = pile{{"bone black",1},{"raw umber",1.5}, medium=0.9, name="shade"}
work(rockm*mask(function(x,y) return smoothstep(850,935,x+0.35*(y-550)) end),{hand="glaze",tool="filbert 14",pile=shade,coverage=1,length={20,60},clip=true})
local r=brush{kind="round",width=2.4,point=0.7}
local function wr(x0,x1,y0,y1) local pts={}; local m=math.floor((x1-x0)/4); for i=0,m do local t=i/m; pts[#pts+1]={lerp(x0,x1,t),lerp(y0,y1,t)+rand(-2.6,2.6),0.55} end; r:reload(coffee,1); r:gesture(pts,{wobble=0.1}) end
-- six stars on the left page, a line of writing below; a full right page
local ss={{462,618,5},{500,628,4},{530,612,6},{478,650,3.5},{520,660,5},{552,642,4}}
for _,s in ipairs(ss) do for a=0,2 do local t=a*math.pi/3+0.2; r:reload(coffee,0.9); r:gesture({{s[1]-s[3]*math.cos(t),s[2]-s[3]*0.8*math.sin(t),0.5},{s[1]+s[3]*math.cos(t),s[2]+s[3]*0.8*math.sin(t),0.5}},{wobble=0}) end end
for i=0,2 do wr(430-i*3,560-(i==2 and 60 or 0),686+i*13,682+i*13) end
for i=0,8 do wr(598+i*1.2, (i==3 or i==8) and 650 or 700+i*4.6, 606+i*12.2, 609+i*12.8) end
-- pen
local p=brush{kind="round",width=8,point=0.4,lay=5}; p:reload(hot,1); p:gesture({{668,742,0.8},{735,700,0.8},{800,662,0.8}},{wobble=0}); p:reload(coffee,1); p:gesture({{668,742,0.6},{655,750,0.1}},{wobble=0})
-- lamplight caught: coffee, mug rim, rock crest
local g=brush{kind="round",width=5,point=0.6,lay=6}
g:reload(cream,1); g:gesture({{350,498,0.3},{368,500,0.7},{382,504,0.3}},{wobble=0}); g:reload(cream,1); g:gesture({{372,528,0.4},{370,570,0.7},{366,606,0.2}},{wobble=0.4})
-- steam
steam = pile{{"lead white",6},{"chrome yellow",0.2}, medium=0.5, thinner=0.4, name="steam"}
local s=brush{kind="round",width=12,point=0.3}
s:reload(steam,0.6); s:gesture({{322,486,0.15},{306,450,0.5},{334,415,0.6},{318,372,0.4},{335,335,0.05}},{wobble=2})
s:reload(steam,0.6); s:gesture({{352,486,0.15},{366,455,0.45},{346,424,0.45},{362,392,0.05}},{wobble=2})
