-- easel session "solstice": a painting replayed chunk by chunk.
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
canvas{size=600, aspect=1.4, linen={14,13}, seed=1221,
 ground={{pile={{"lead white",20},{"yellow ochre",2},{"red earth",0.6}}, um=70, apply="knife", texture=0.3}}}
HZ = 430
night = pile{{"lead white",5},{"cobalt blue",2.2},{"bone black",0.35},{"red earth",0.3}, name="night"}
mid   = pile{{"lead white",9},{"cobalt blue",1.1},{"red earth",0.35}, name="mid"}
rose  = pile{{"lead white",10},{"vermilion",0.7},{"yellow ochre",0.7},{"cobalt blue",0.12}, name="rose"}
gold  = pile{{"lead white",10},{"chrome yellow",0.9},{"vermilion",0.35}, name="gold"}
local function bump(c,w) return function(x,y) local d=(y+18*math.sin(x/170)-c)/w; return math.exp(-d*d) end end
sky = rect(0,0,1000,HZ+12)
work(sky,{hand="broad", coverage=2.6, angle=function(x,y) return -0.06+0.1*math.sin(x/210+y/90) end, length={70,190}, fill=true,
 piles={{night,function(x,y) return y<120 and 1 or bump(110,95)(x,y) end},{mid,bump(235,70)},{rose,bump(330,48)},
        {gold,function(x,y) return y>400 and 1.2 or 1.2*bump(410,45)(x,y) end}}})
blend(rect(0,0,1000,HZ),{angle=0})

--@ chunk 2
wait(14*24*60)
farhill = pile{{"lead white",5},{"cobalt blue",1.5},{"red earth",0.8},{"bone black",0.12}, name="farhill"}
nearhill = pile{{"cobalt blue",2},{"lead white",1.3},{"bone black",0.7},{"red earth",0.6}, name="nearhill"}
water_d = pile{{"lead white",3.5},{"cobalt blue",2.2},{"bone black",0.5},{"red earth",0.35}, name="water_d"}
water_g = pile{{"lead white",9},{"chrome yellow",0.55},{"vermilion",0.4},{"cobalt blue",0.12}, name="water_g"}
local n = noise{seed=5, period=240, octaves=4}
local n2 = noise{seed=9, period=150, octaves=5}
far = below(function(x) return 372 - 34*math.exp(-((x-690)/190)^2) - 16*math.exp(-((x-200)/160)^2) + 9*n(x,0) end) * rect(0,0,1000,HZ+4)
near = below(function(x) return 424 - 52*smoothstep(420,0,x) - 22*smoothstep(760,1000,x) + 7*n2(x,50) end) * rect(0,0,1000,HZ+4)
water = rect(0,HZ,1000,H-HZ)
work(water,{hand="body", tool="filbert 14", coverage=2.4, angle=0, angle_jitter=0.04, length={50,150}, fill=true, clip=true,
  piles={{water_g,function(x,y) return 1.5*math.exp(-((y-450)/48)^2) end},{rose,function(x,y) return math.exp(-((y-515)/40)^2) end},
         {mid,function(x,y) return 0.8*math.exp(-((y-565)/45)^2) end},{water_d,function(x,y) return smoothstep(540,640,y) end}}})
work(rect(0,HZ,1000,H-HZ)*mask(function(x,y) return far:at(x,2*HZ-y) end),{pile=farhill, tool="filbert 7", coverage=0.9, angle=0, length={30,90}, load=0.35, clip=true})
work(far,{pile=farhill, tool="filbert 9", coverage=2.2, angle=0.15, length={15,45}, edge="firm", fill=true})

--@ chunk 3
wait(12*24*60)
work(near,{pile=nearhill, tool="filbert 7", coverage=2.4, angle=-0.2, length={12,36}, edge="found", fill=true})
-- the near hill lying in the water
work(rect(0,HZ,1000,60)*mask(function(x,y) return near:at(x,2*HZ-y) end),{pile=nearhill, tool="filbert 6", coverage=1.6, angle=0, length={25,80}, load=0.5, clip=true})
snow = pile{{"lead white",16},{"cobalt blue",0.22},{"red earth",0.1}, name="snow"}
snowsh = pile{{"lead white",9},{"cobalt blue",0.9},{"red earth",0.3}, name="snowsh"}
local n = noise{seed=31, period=130, octaves=4}
bank = below(function(x) return 648 - 128*smoothstep(640,60,x) + 6*n(x,3) end)
work(bank,{tool="filbert 14", coverage=2.6, angle=function(x,y) return -0.2*smoothstep(700,100,x)*-1 end, length={30,90}, fill=true, edge="firm",
  piles={{snow,function(x,y) return 0.6+0.6*n(x*0.7,y*2) end},{snowsh,function(x,y) return 0.5-0.5*n(x*0.7,y*2)+smoothstep(620,714,y)*0.6 end}}})

--@ chunk 4
wait(8*24*60)
wood = pile{{"raw umber",3},{"bone black",1},{"cobalt blue",0.6},{"lead white",0.7}, name="wood"}
woodl = pile{{"raw umber",3},{"red earth",0.8},{"cobalt blue",0.7},{"bone black",0.3},{"lead white",0.9}, name="woodl"}
dark = pile{{"bone black",2},{"raw umber",2},{"cobalt blue",0.6}, name="dark"}
glow = pile{{"chrome yellow",4},{"lead white",3},{"vermilion",0.35}, name="glow"}
spill = pile{{"lead white",14},{"chrome yellow",0.35},{"vermilion",0.28}, medium=0.35, name="spill"}
-- cottage: gable end facing us, long side running right
gable = poly{{168,562},{168,506},{197,470},{226,506},{226,562}}
side = poly{{226,506},{318,506},{318,566},{226,562}}
roof = poly{{191,470},{197,463},{300,463},{327,509},{229,509}}
chim = rect(276,440,13,28)
local o={hand="detail", tool="filbert 4", coverage=2.6, fill=true, clip=true}
local function pass(m,p,a) work(m,{hand="detail",tool="filbert 4",length={8,24},coverage=2.6,fill=true,clip=true,pile=p,angle=a}) end
pass(chim,wood,1.57); pass(gable,wood,1.57); pass(side,woodl,0); pass(roof,snowsh,1.0)
work(roof,{hand="detail",tool="filbert 4",length={8,20},coverage=1.4,pile=snow,angle=1.0,clip=true})
pass(rect(275,437,15,5),snow,0)
wins = rect(247,522,20,20)+rect(284,522,20,20)+rect(189,517,16,20)
pass(wins,glow,0)
-- lamplight on the snow
lamp = mask(function(x,y) local a=math.exp(-((x-265-(y-565)*0.35)/42)^2)*smoothstep(560,568,y)*(1-smoothstep(570,622,y)); return a end)
for i,k in ipairs{1,0.72,0.45} do
 local z = mask(function(x,y) local dx=(x-268-(y-566)*0.3)/(62*k); local dy=(y-574)/(30*k); return y>565 and 1-smoothstep(0.6,1.05,math.sqrt(dx*dx+dy*dy)) or 0 end)
 work(z,{hand="glaze",tool="filbert 9",length={20,50},pile=spill,angle=0.08,coverage=1,clip=true})
end

--@ chunk 5
wait(5*24*60)
r = brush{kind="rigger", width=2.2, point=1}
-- window bars
local function line(b,p,pts,o) b:reload(p,0.7); b:gesture(pts,o or {wobble=0.2}) end
for _,w in ipairs{{247,522,20,20},{284,522,20,20},{189,517,16,20}} do
 local x,y,ww,h=table.unpack(w)
 line(r,dark,{{x+ww/2,y,0.35},{x+ww/2,y+h,0.35}}); line(r,dark,{{x,y+h/2,0.35},{x+ww,y+h/2,0.35}})
end
-- bare tree on the right
local t = brush{kind="round", width=9, point=1}
local m = brush{kind="round", width=4, point=1}
local function limb(x,y,a,len,d)
 local x2,y2=x+math.cos(a)*len, y-math.sin(a)*len
 local mx,my=(x+x2)/2+rand(-0.09,0.09)*len,(y+y2)/2+rand(-0.05,0.05)*len
 local b = d>=5 and t or (d>=3 and m or r)
 local p0 = d>=5 and 0.8 or (d>=3 and 0.3+0.12*d or 0.2+0.12*d)
 b:reload(dark,0.8); b:gesture({{x,y,p0},{mx,my,p0*0.8},{x2,y2,d==0 and 0.03 or p0*0.6}},{wobble=0.6})
 if d==0 then return end
 limb(x2,y2,a+rand(0.2,0.5),len*rand(0.66,0.84),d-1)
 limb(x2,y2,a-rand(0.2,0.55),len*rand(0.62,0.82),d-1)
 if d>=2 and d<=4 then limb(mx,my,a+(rand(0,1)<0.5 and 0.75 or -0.75),len*0.55,d-2) end
end
limb(826,668,1.62,88,6)

--@ chunk 6
wait(60); palette{scrape={"night","mid","rose","gold"}}
-- six stars
starw = pile{{"lead white",20},{"chrome yellow",0.1}, name="starw"}
starb = pile{{"lead white",16},{"cobalt blue",0.35}, name="starb"}
stary = pile{{"lead white",16},{"chrome yellow",0.55},{"vermilion",0.08}, name="stary"}
local function star(x,y,p,w,pr,n)
  local b=brush{kind="round",width=w,point=0.2}
  for i=1,n do b:reload(p,0.9); b:touch(x,y,{pressure=pr}) end
end
star(196,84,starb,4,0.6,1)
star(612,262,stary,5.5,0.9,2)
star(452,118,starw,7,1,2)
star(505,34,starw,3,0.5,1)
star(806,72,starw,5,0.8,2)
star(318,170,stary,4.5,0.8,2)
