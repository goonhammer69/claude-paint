-- easel session "harbor": a painting replayed chunk by chunk.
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
canvas{size=600, aspect=1.4, linen={12,11}, seed=68, ground={{pile={{"lead white",12},{"vermilion",1.6}}, um=60, apply="knife", texture=0.4}}}
HZ=318
acid = pile{{"chrome yellow",1.6},{"lead white",9},{"Prussian blue",0.035}, blot=0.2, name="acid"}
green = pile{{"chrome yellow",2.2},{"lead white",7},{"Prussian blue",0.15}, blot=0.2, name="green"}
deep = pile{{"Prussian blue",1},{"chrome yellow",1.6},{"bone black",0.35}, name="deep"}
teal = pile{{"chrome yellow",1.5},{"lead white",5},{"Prussian blue",0.3}, blot=0.2, name="teal"}
pink = pile{{"lead white",10},{"vermilion",1.2},{"cobalt blue",0.12}, blot=0.3, name="pink"}
hot = pile{{"vermilion",2.6},{"lead white",4.5},{"cobalt blue",0.15}, blot=0.3, name="hot"}
blush = pile{{"lead white",18},{"vermilion",0.6}, blot=0.3, name="blush"}
SX,SY=640,236
-- sky: thick strokes circling the sun
work(rect(0,0,1000,HZ+8),{tool={kind="flat",width=20,hair=3,lay=8},coverage=2,length={40,120},fill=true,
  angle=function(x,y) return math.atan(y-SY,(x-SX)*0.8)+math.pi/2 end,
  piles={{acid,function(x,y) local d=math.sqrt((x-SX)^2+(y-SY)^2); return math.exp(-(d/190)^2)*1.6 end},
         {green,function(x,y) local d=math.sqrt((x-SX)^2+(y-SY)^2); return math.exp(-((d-270)/170)^2) end},
         {teal,function(x,y) local d=math.sqrt((x-SX)^2+(y-SY)^2); return smoothstep(280,620,d)*1.2 end}}})

--@ chunk 2
-- water: pink, laid flat, then slabbed with the knife
work(rect(0,HZ,1000,H-HZ),{tool={kind="flat",width=22,hair=3,lay=5},coverage=2,length={60,170},angle=0,angle_jitter=0.05,fill=true,clip=true,
  piles={{blush,function(x,y) return 1.3*math.exp(-((y-HZ)/60)^2) end},{pink,function(x,y) return math.exp(-((y-440)/110)^2) end},{hot,function(x,y) return smoothstep(430,690,y) end}}})
wait(6*24*60)
ks=knife{width=9}; km=knife{width=15}
local function slab(p,x,y,w,k) k:wipe(); k:load(p,1); k:lay({{x-w/2,y},{x+w/2,y+rand(-1.5,1.5)}},{angle=math.pi/2,pressure={0.2,0.35}}) end
-- the sky lying in the water, broken
for i=1,120 do local t=rand(0,1)^0.8; local y=HZ+14+t*370; slab(rand(0,1)<0.5 and teal or green, rand(0,1000), y, 22+90*t*rand(0.5,1.2), t<0.4 and ks or km) end
-- the sun's road
for i=1,46 do local t=i/46; slab(rand(0,1)<0.72 and blush or acid, SX+randn(0,10+34*t), HZ+12+t*330, 26+70*t*rand(0.6,1.2), t<0.4 and ks or km) end

--@ chunk 3
wait(12*24*60)
palette{scrape={"teal"}}
-- the sun
work(ellipse(SX,SY,44,44),{hand="detail",tool={kind="flat",width=9,lay=10,hair=3},pile=hot,length={12,30},coverage=2.4,fill=true,clip=true,angle=function(x,y) return math.atan(y-SY,x-SX)+math.pi/2 end})
-- harbor town along the far shore
plum = pile{{"vermilion",1.4},{"Prussian blue",0.5},{"lead white",1.2},{"bone black",0.3}, name="plum"}
moss = pile{{"Prussian blue",0.5},{"chrome yellow",1.4},{"lead white",0.8},{"bone black",0.25}, name="moss"}
local x=-10; wins={}
local cols={plum,moss,deep,hot,moss,plum,pink}
local i=0
while x<430 do i=i+1; local w=rand(26,50); local h=rand(26,62)*(1-0.45*smoothstep(260,430,x)); local gx=rand(0,1)<0.65 and 14 or 0
  local m=poly{{x,HZ+8},{x,HZ-h},{x+w/2,HZ-h-gx},{x+w,HZ-h},{x+w,HZ+8}}
  work(m,{hand="detail",tool="flat 7",pile=cols[(i*3)%7+1],length={10,30},coverage=2.4,fill=true,clip=true,angle=1.57})
  for q=1,2 do if rand(0,1)<0.75 then wins[#wins+1]={x+w*(q==1 and 0.3 or 0.7),HZ-h*0.55} end end
  x=x+w-1 end
-- breakwater and its light
work(poly{{425,HZ+9},{440,HZ-5},{850,HZ-3},{865,HZ+9}},{hand="detail",tool="flat 5",pile=deep,length={10,30},coverage=2.4,fill=true,clip=true,angle=0})
work(poly{{822,HZ-2},{827,HZ-78},{841,HZ-78},{846,HZ-2}},{hand="detail",tool="flat 5",pile=blush,length={8,20},coverage=2.4,fill=true,clip=true,angle=1.57})
for _,b in ipairs{{-60,-46},{-32,-18}} do work(rect(823,HZ+b[1],22,b[2]-b[1]),{hand="detail",tool="flat 5",pile=hot,length={6,16},coverage=2.2,fill=true,clip=true,angle=0}) end
work(poly{{824,HZ-78},{834,HZ-98},{844,HZ-78}},{hand="detail",tool="flat 4",pile=deep,length={4,10},coverage=2.6,fill=true,clip=true})

--@ chunk 4
wait(25*24*60)
local rg=brush{kind="rigger",width=4,point=1}
local function line(p,a,b,pr) rg:reload(p,0.9); rg:gesture({{a[1],a[2],pr},{(a[1]+b[1])/2,(a[2]+b[2])/2,pr*0.9},{b[1],b[2],pr*0.6}},{wobble=0.4}) end
local function fillm(m,p,a,w) work(m,{hand="detail",tool={kind="flat",width=w or 6,lay=5,hair=3},pile=p,length={10,34},coverage=2.4,fill=true,clip=true,angle=a or 0}) end
local kn=knife{width=10}
-- boat: x,y waterline center, s size, hull, stripe
local function boat(x,y,s,hull,trim,cab)
  -- broken reflection first
  for i=1,math.floor(9*s)+4 do kn:wipe(); kn:load(rand(0,1)<0.75 and hull or trim,0.9); local yy=y+5+i*6*s; local w=s*rand(50,110)*(1-i/(16*s+6)); local cx=x+rand(-8,8)*s
    kn:lay({{cx-w/2,yy},{cx+w/2,yy}},{angle=1.57,pressure={0.3,0.4}}) end
  fillm(poly{{x-62*s,y-24*s},{x+74*s,y-31*s},{x+56*s,y+3*s},{x-50*s,y+3*s}},hull,0,7*s)
  end
local function top(x,y,s,hull,trim,cab)
  fillm(poly{{x-62*s,y-24*s},{x+74*s,y-31*s},{x+71*s,y-24*s},{x-60*s,y-17*s}},trim,-0.05,4*s)
  fillm(poly{{x-34*s,y-23*s},{x-32*s,y-47*s},{x+6*s,y-47*s},{x+10*s,y-26*s}},cab,1.57,6*s)
  end
local function rig(x,y,s)
  fillm(rect(x-26*s,y-42*s,10*s,9*s)+rect(x-10*s,y-42*s,10*s,9*s),acid,0,4*s)
  line(deep,{x+20*s,y-26*s},{x+22*s,y-150*s},0.8); line(deep,{x+21*s,y-46*s},{x-40*s,y-62*s},0.5)
  line(deep,{x+22*s,y-146*s},{x+73*s,y-32*s},0.15); line(deep,{x+22*s,y-146*s},{x-58*s,y-25*s},0.15)
end
for _,w in ipairs(wins) do work(rect(w[1]-3,w[2]-4,6,8),{hand="detail",tool="flat 4",pile=acid,length={4,8},coverage=2.5,fill=true,clip=true,angle=1.57}) end
local fleet={{400,392,0.62,moss,blush,pink},{815,436,0.85,plum,acid,blush},{300,560,1.45,deep,hot,pink}}
for _,b in ipairs(fleet) do boat(table.unpack(b)) end
wait(25*24*60)
for _,b in ipairs(fleet) do top(table.unpack(b)) end
wait(25*24*60)
for _,b in ipairs(fleet) do rig(b[1],b[2],b[3]) end
-- mooring posts, front right
for _,p in ipairs{{880,560,20},{938,600,24},{985,640,28}} do fillm(rect(p[1],p[2],p[3],H-p[2]),deep,1.57,8); fillm(rect(p[1]-1,p[2]-6,p[3]+2,9),blush,0,5) end
-- gulls
for _,g in ipairs{{180,120,15},{232,92,11},{470,150,10}} do line(blush,{g[1],g[2]},{g[1]-g[3],g[2]-g[3]*0.5},0.5); line(blush,{g[1],g[2]},{g[1]+g[3],g[2]-g[3]*0.6},0.5) end

--@ chunk 5
-- her name
wait(25*24*60)
paintname = pile{{"lead white",16},{"vermilion",0.35},{"chrome yellow",0.35}, turps=0.15, name="paintname"}
do
  local rg=brush{kind="round",width=2.6,point=0.5,lay=3}
  local k,x0,y0=1.4,256,557
  local function P(ox,p) return x0+k*(ox+p[1]), y0-k*p[2]-0.045*k*(ox+p[1]) end
  local function s(ox,pts) local g={} for i,p in ipairs(pts) do local x,y=P(ox,p); g[i]={x,y,0.8} end
    for pass=1,2 do rg:reload(paintname,1); rg:gesture(g,{wobble=0.1,ramps={0.03,0.08},shake=0}) end end
  local x=0
  s(x,{{10.5,12.5},{7,15},{2.5,12.5},{0.8,7.5},{2.5,2},{6.5,0},{10.5,2}}); s(x,{{6.8,7},{9,7},{11,7}}); s(x,{{11,7},{11,4},{11,0.5}}); x=x+15.5
  s(x,{{0,15.5},{0,8},{0,0}}); x=x+5
  s(x,{{0,8},{0,4},{0,0}}); rg:reload(paintname,1); local dx,dy=P(x,{0,12}); rg:touch(dx,dy,{pressure=0.9}); x=x+5
  for q=1,2 do s(x,{{0,8.5},{0,4},{0,0}}); s(x,{{0,5.5},{2.3,8.3},{4.7,6.3},{4.8,3},{4.8,0}}); s(x,{{4.8,5.5},{7.1,8.3},{9.5,6.3},{9.6,3},{9.6,0}}); x=x+14 end
  s(x,{{0.6,4.4},{3.5,4.5},{6.3,4.8}}); s(x,{{6.3,4.8},{5.4,7.6},{3.2,8.5},{0.9,6.8},{0.4,4},{1.6,1},{4,0},{6.4,1.4}}); x=x+10.5
  s(x,{{0,8.5},{0,4},{0,0}}); s(x,{{0,5},{1.8,7.8},{4.6,8}})
end
