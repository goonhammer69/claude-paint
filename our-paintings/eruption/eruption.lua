-- easel session "eruption": a painting replayed chunk by chunk.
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
-- everything on one sheet of dark paper: pencil, oil, rag, knife, spatter, pastel
canvas{size=500, aspect=1.25, seed=80, paper={tone={{"lead white",3},{"raw umber",1.2},{"bone black",0.5}}, grammage=250}}
h = pencil("6B")
h:sketch({{90,620},{260,470},{420,300},{470,285},{540,290},{600,330},{760,500},{930,630}},{pressure=0.7})
smoke = pile{{"bone black",3},{"Prussian blue",0.5},{"raw umber",1}, thinner=0.45, name="smoke"}
sky = rect(0,0,1000,640)
work(sky,{hand="broad",pile=smoke,coverage=2,angle=0.9,length={80,200}})
-- wipe the plume out of the wet dark with a rag dipped in spirits
r = rag{width=70}; r:dip(0.9)
r:wipe({{505,290},{490,200},{540,120},{640,60},{800,30}},{pressure={0.9,0.5}})
r:refold(); r:dip(0.9)
r:wipe({{500,280},{440,190},{420,110},{330,50}},{pressure={0.9,0.3}})
for i=1,9 do r:refold(); r:blot(500+rand(-150,220),110+rand(-70,70),{pressure=rand(0.4,0.9)}) end
print(r, r.damp)

--@ chunk 2
wait(20*24*60)
rock = pile{{"bone black",3},{"raw umber",2},{"red earth",0.5}, blot=0.3, name="rock"}
rock2 = pile{{"red earth",2},{"raw umber",1},{"bone black",0.6},{"lead white",0.4}, blot=0.3, name="rock2"}
hot = pile{{"vermilion",4},{"chrome yellow",1}, blot=0.4, name="hot"}
white = pile{{"chrome yellow",3},{"lead white",3}, blot=0.4, name="white"}
local n=noise{seed=4,period=90,octaves=5,kind="ridged"}
cone = below(function(x) local d=math.abs(x-505); return 285+ (d<45 and 14 or 0) + 0.62*math.max(0,d-45)^1.02 + 9*n(x,0) end)
-- two paints on one coarse brush, laid sixteen loads thick
work(cone,{tool={kind="flat",width=26,hair=3,lay=16},pile=rock,second={pile=rock2,side=1,share=0.4},
  coverage=1.6,length={40,120},angle=function(x,y) return x<505 and -0.75 or 0.75 end,fill=true,clip=true})

--@ chunk 3
-- knife: scrape channels through the wet rock, then slab lava into them
k = knife{width=16}; kw = knife{width=34}
flows = {{{500,298},{488,370},{455,440},{430,540},{350,640},{330,790}},{{520,298},{545,380},{600,450},{610,560},{690,660},{720,790}},{{508,300},{512,400},{530,500},{515,620},{540,790}}}
for _,f in ipairs(flows) do k:scrape(f,{pressure=1}); k:wipe() end
for i,f in ipairs(flows) do for j=1,#f-1 do
  local a,b=f[j],f[j+1]; k:load(j<3 and white or hot,1); k:lay({a,{(a[1]+b[1])/2+rand(-6,6),(a[2]+b[2])/2},b},{pressure={0.25,0.4}}) end end
kw:load(white,1); kw:lay({{470,296},{540,296}},{pressure={0.2,0.2}})
-- flicked embers
ember = pile{{"vermilion",3},{"chrome yellow",3}, turps=0.6, name="ember"}
s = brush{kind="round",width=16,lay=6}
for i=1,9 do s:load(ember,1); print(s:spatter{at={505,285},toward={rand(-190,190),rand(-270,-90)},spread=0.5,force=rand(0.3,1)}) end

--@ chunk 4
-- one unbroken knife pull per flow, thick, over the gaps
for i,f in ipairs(flows) do for pass=1,2 do for j=1,#f-1 do local a,b=f[j],f[j+1]
  for q=0,3 do local t0,t1=q/4-0.06,(q+1)/4+0.06
    k:load((j<2 or (j==2 and pass==2)) and white or hot,1)
    k:lay({{lerp(a[1],b[1],t0),lerp(a[2],b[2],t0)},{lerp(a[1],b[1],t1)+rand(-3,3),lerp(a[2],b[2],t1)}},{pressure={0.15,0.3}}) end end end end

--@ chunk 5
wait(40*24*60)
print("sky", drying(850,250), "rock", drying(250,600), "lava", drying(330,740))
-- a glaze over ridges: should pool in the valleys
gl = pile{{"vermilion",2},{"red earth",1}, medium=0.85, name="gl"}
local g=mask(function(x,y) local b=0; for _,f in ipairs(flows) do for j=1,#f-1 do local ax,ay,bx,by=f[j][1],f[j][2],f[j+1][1],f[j+1][2]
  local t=clamp(((x-ax)*(bx-ax)+(y-ay)*(by-ay))/((bx-ax)^2+(by-ay)^2),0,1); local d=math.sqrt((x-ax-t*(bx-ax))^2+(y-ay-t*(by-ay))^2); b=math.max(b,1-smoothstep(12,60,d)) end end return b end)
work(g*cone,{hand="glaze",tool="filbert 20",pile=gl,coverage=1,length={40,100},clip=true,angle=1.4})
wait(25*24*60)

--@ chunk 6
print("before", feel(850,150), feel(620,120))
bolt = pastel(pile{{"lead white",6},{"cobalt blue",0.3}},{kind="hard"})
glowp = pastel(pile{{"cobalt blue",1},{"lead white",3},{"vermilion",0.3}},{kind="soft"})
firep = pastel(pile{{"vermilion",2},{"chrome yellow",2},{"lead white",1}},{kind="soft"})
-- pastel plume light, smudged
for i=1,26 do local a=rand(0,6.28); local x,y=505+rand(-70,90),200+rand(-60,70); firep:stroke({{x,y},{x+40*math.cos(a),y+30*math.sin(a)}},{force=rand(0.8,2.5),alt=35}) end
smudge(ellipse(515,205,130,95):soften(60),{angle=60,passes=2,pattern="strokes"})
-- lightning: a jagged walk, forked
local function zap(x,y,a,n,f) for i=1,n do local L=rand(18,44); local b=a+rand(-0.8,0.8); local x2,y2=x+math.cos(b)*L,y+math.sin(b)*L
  glowp:stroke({{x,y},{x2,y2}},{force=1.2,alt=30}); bolt:stroke({{x,y},{x2,y2}},{force=f,alt=70})
  if n>4 and rand(0,1)<0.35 then zap(x2,y2,a+(rand(0,1)<0.5 and 0.9 or -0.9),math.floor(n/2),f*0.5) end
  x,y=x2,y2 end end
zap(700,75,1.35,10,4.5); zap(330,60,1.8,9,4.5)
-- a paper mask: hard-edged moon behind the ash
lay_sheet(everywhere()-ellipse(880,110,42,42),{grammage=200})
for i=0,14 do glowp:stroke({{825,66+i*6.5},{935,66+i*6.5}},{force=2.5,alt=25}); bolt:stroke({{825,69+i*6.5},{935,69+i*6.5}},{force=2,alt=30}) end
lift_sheet()
blow(505,240,{distance=40,speed=14}); tap({g=100})
print("after", feel(880,110), feel(515,205))
print(bolt, firep)

--@ chunk 7
-- lightning cores in oil over the pastel
core = pile{{"lead white",20},{"cobalt blue",0.15}, name="core"}
b = brush{kind="rigger",width=4,point=1,lay=8}
local function fork(x,y,a,n,p) while n>0 do local pts={{x,y,p}}
  for i=1,3 do local L=rand(16,34); local t=a+rand(-0.9,0.9); x,y=x+math.cos(t)*L,y+math.sin(t)*L; pts[#pts+1]={x,y,p*(1-i*0.08)} end
  b:reload(core,1); for i=1,#pts-1 do b:stroke({{pts[i][1],pts[i][2]},{pts[i+1][1],pts[i+1][2]}},{pressure=pts[i][3],ramps={0,0},shake=0}) end
  if n>1 and rand(0,1)<0.8 then fork(x,y,a+(rand(0,1)<0.5 and 0.9 or -0.9),n-1,p*0.5) end
  n=n-1; p=p*0.85 end end
fork(760,8,1.75,5,0.9); fork(300,8,1.5,4,0.9)
