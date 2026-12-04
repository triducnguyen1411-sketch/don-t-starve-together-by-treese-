[
 {
  "number": "1",
  "label": "Nút thay đồ nhanh",
  "parts": [
   {
    "label": "Nút thay đồ nhanh",
    "mode": "local",
    "text": "local IB=require(\"widgets/imagebutton\") local Im=require(\"widgets/image\") local P=ThePlayer local V=P.replica.inventory local X,Y=420,-130 local R=P._rot and P._rot[1] if P._qb then P._qb:Kill() end local function pick() local it=V:GetItems() for i=V:GetNumSlots(),1,-1 do local x=it[i] if x and x.replica.equippable then return x end end end local b=P.HUD.controls:AddChild(IB(\"images/hud.xml\",\"equip_slot.tex\",\"equip_slot.tex\",\"equip_slot.tex\")) b:SetPosition(X,Y) b:SetScale(R and R:GetScale().x or 1.25) b.image:SetTint(1,1,1,0.5) local ic=b:AddChild(Im(\"images/hud.xml\",\"equip_slot.tex\")) ic:SetClickable(false) ic:Hide() b.inst:DoPeriodicTask(0.25,function() pcall(function() local x=pick() if x then local i=x.replica.inventoryitem ic:SetTexture(i:GetAtlas(),i:GetImage()) ic:Show() else ic:Hide() end end) end) b:SetOnClick(function() local x=pick() if x then V:UseItemFromInvTile(x) end end) P._qb=b --M"
   }
  ]
 },
 {
  "number": "2",
  "label": "Nút thả linh hồn Wortox",
  "parts": [
   {
    "label": "Nút thả linh hồn Wortox",
    "mode": "local",
    "text": "local IB,Im=require\"widgets/imagebutton\",require\"widgets/image\" local P,V=ThePlayer,ThePlayer.replica.inventory if P._rsb then P._rsb:Kill()end local function f()local it=V:GetItems()for i=1,V:GetNumSlots()do local x=it[i]if x and x.prefab==\"wortox_soul\"then return x end end end local b=P.HUD.controls:AddChild(IB(\"images/hud.xml\",\"equip_slot.tex\",\"equip_slot.tex\",\"equip_slot.tex\")) b:SetPosition(330,-130) b:SetScale(1.25) b.image:SetTint(1,1,1,.5) b.ic=b:AddChild(Im(\"images/hud.xml\",\"equip_slot.tex\")) b.ic:SetClickable(false) b.ic:Hide() b.inst:DoPeriodicTask(.25,function()pcall(function()local x=f()if x then local i=x.replica.inventoryitem b.ic:SetTexture(i:GetAtlas(),i:GetImage())b.ic:Show()else b.ic:Hide()end end)end) b:SetOnClick(function()local x=f()if x then V:DropItemFromInvTile(x)end end) P._rsb=b --M"
   }
  ]
 },
 {
  "number": "3",
  "label": "Thanh máu mục tiêu",
  "parts": [
   {
    "label": "B1 khung và thanh",
    "mode": "local",
    "text": "local Wd,Im=require(\"widgets/widget\"),require(\"widgets/image\") local P=ThePlayer local c=P.HUD.controls if P._bhw then P._bhw:Kill() end local W,H=TheSim:GetScreenSize() local k=c:GetScale().x local w=c:GetWorldPosition() local B=420 local r=c:AddChild(Wd(\"bhp\")) r:SetPosition((W/2-w.x)/k,(H-w.y)/k-70,0) local function M(a,b,R,G,Bl) local i=r:AddChild(Im(\"images/global.xml\",\"square.tex\")) i:SetSize(a,b) i:SetTint(R,G,Bl,1) return i end M(B+12,26,.55,.42,.22) M(B+6,20,.05,.03,.03) local tg=M(B,14,.95,.8,.15) local fg=M(B,14,.8,.1,.1) r:Hide() P._bhw=r BH={r=r,fg=fg,tg=tg,B=B,o=1,f=1} --M"
   },
   {
    "label": "B2 chữ và số máu",
    "mode": "local",
    "text": "local Im,Tx=require(\"widgets/image\"),require(\"widgets/text\") local r=BH.r local p=r:AddChild(Im(\"images/global.xml\",\"square.tex\")) p:SetSize(130,24) p:SetTint(.55,.42,.22,1) p:SetPosition(0,-26,0) local q=r:AddChild(Im(\"images/global.xml\",\"square.tex\")) q:SetSize(124,18) q:SetTint(.05,.03,.03,1) q:SetPosition(0,-26,0) BH.nm=r:AddChild(Tx(NUMBERFONT,30,\"\")) BH.nm:SetPosition(0,26,0) BH.nu=r:AddChild(Tx(NUMBERFONT,22,\"\")) BH.nu:SetPosition(0,-26,0) BH.dm=r:AddChild(Tx(NUMBERFONT,26,\"\")) BH.dm:SetColour(1,.5,.1,1) BH.dm:Hide() --M"
   },
   {
    "label": "B3 cập nhật thanh",
    "mode": "local",
    "text": "BH.up=function(n,a,b) local S=BH if b<=0 then if not S.hd then S.hd=S.r.inst:DoTaskInTime(4,function() S.r:Hide() S.l=nil S.hd=nil end) end return end if S.hd then S.hd:Cancel() S.hd=nil end if S.n~=n then S.n=n S.l=nil end local f=math.max(0,math.min(1,a/b)) local B=S.B S.r:Show() S.fg:SetSize(math.max(1,B*f),14) S.fg:SetPosition(-B/2+B*f/2,0,0) if S.l and a<S.l then S.dm:SetString(\"-\"..(S.l-a)) S.dm:SetPosition(-B/2+B*f,34,0) S.dm:Show() S.dm.inst:DoTaskInTime(1,function() S.dm:Hide() end) if S.t then S.t:Cancel() end S.t=S.r.inst:DoTaskInTime(.7,function() S.o=S.f S.tg:SetSize(math.max(1,B*S.o),14) S.tg:SetPosition(-B/2+B*S.o/2,0,0) end) else S.o=f end S.f=f S.l=a local o=math.max(S.o,f) S.tg:SetSize(math.max(1,B*o),14) S.tg:SetPosition(-B/2+B*o/2,0,0) S.nm:SetString(n) S.nu:SetString(a..\" / \"..b) if a<=0 then S.hd=S.r.inst:DoTaskInTime(1.5,function() S.r:Hide() S.l=nil S.hd=nil end) end end --M"
   },
   {
    "label": "B4 nhận máu từ server",
    "mode": "local",
    "text": "if not rawget(_G,\"HND\") then rawset(_G,\"HND\",{}) local o=Networking_Announcement function Networking_Announcement(m,...) if type(m)==\"string\" then local f=HND[m:match(\"^(%u+)|\") or \"\"] if f then pcall(f,m) return end end return o(m,...) end end HND.BHP=function(m) local n,a,b=m:match(\"BHP|(.-)|(%d+)|(%d+)\") BH.up(n,tonumber(a),tonumber(b)) end --M"
   },
   {
    "label": "B5 server đọc máu quái bị target",
    "mode": "remote",
    "text": "local p=ThePlayer if p._bhp then p._bhp:Cancel() p._bhp=nil end local last=\"\" local lt,ln,lm p._bhp=p:DoPeriodicTask(0.2,function() local c=p.replica.combat local t=c and c:GetTarget() local s=\"BHP|0|0|0\" local h=t and t:IsValid() and t.components.health if h and not h:IsDead() then lt=t ln=(t:GetDisplayName():gsub(\"|\",\" \")) lm=math.floor(h.maxhealth+.5) s=string.format(\"BHP|%s|%d|%d\",ln,math.floor(h.currenthealth+.5),lm) elseif lt then local lh=lt:IsValid() and lt.components.health if not lh or lh:IsDead() then s=string.format(\"BHP|%s|0|%d\",ln,lm) end lt=nil end if s~=last then last=s c_announce(s) end end) --M"
   }
  ]
 },
 {
  "number": "4",
  "label": "Khung máu và thuần hoá của bò",
  "parts": [
   {
    "label": "C1 khung gỗ và ô máu",
    "mode": "local",
    "text": "local P=ThePlayer local c=P.HUD.controls if P._mw2 then P._mw2:Kill() end local Wd,Im,B=require(\"widgets/widget\"),require(\"widgets/image\"),require(\"widgets/badge\") local W,H=TheSim:GetScreenSize() local k=c:GetScale().x local w=c:GetWorldPosition() local sl=c.inv.inv[1] local s=sl:GetWorldPosition() local ok,sc=pcall(sl.GetWorldScale,sl) local sy=(ok and type(sc)==\"table\" and sc.y) or (ok and type(sc)==\"number\" and sc) or k local r=c:AddChild(Wd(\"mf\")) r:SetPosition((s.x+.65*H-w.x)/k+38,(s.y+58*sy-w.y)/k,0) local function M(a,b,x,y,R,G,Bl) local i=r:AddChild(Im(\"images/global.xml\",\"square.tex\")) i:SetSize(a,b) i:SetTint(R,G,Bl,1) i:SetPosition(x,y,0) end M(226,88,0,44,.55,.42,.22) M(218,80,0,44,.1,.07,.05) M(16,12,-98,92,.55,.42,.22) M(16,12,98,92,.55,.42,.22) local h=r:AddChild(B(nil,P,{.8,.5,.2,1},\"status_health\",nil,nil,true)) h:SetPosition(-76,52,0) h:SetScale(.7) r:Hide() P._mw2=r MH={r=r,h=h,B=B,Im=Im,P=P,d=0} --M"
   },
   {
    "label": "C2 ô thuần hoá",
    "mode": "local",
    "text": "local S=MH S.UA=require(\"widgets/uianim\") S.C={D={.75,.75,.78,1},O={.6,.25,.12,1},R={.16,.32,.35,1},P={.4,.18,.4,1}} S.mk=function(t,f) if S.t==t and S.db and not f then return end S.t=t if S.db then S.db:Kill() end local n=S.C[t] or S.C.D local ok,d=pcall(S.B,nil,S.P,n,nil,nil,nil,true) if not ok then d=S.B(nil,S.P,n,\"status_health\",nil,nil,true) end S.r:AddChild(d) d:SetPosition(0,52,0) d:SetScale(.7) local u=d:AddChild(S.UA()) u:SetClickable(false) u:SetScale(.05) u:SetPosition(0,-13,0) pcall(function() local a=u:GetAnimState() a:SetBank(\"beefalo\") a:SetBuild(\"beefalo_build\") a:PlayAnimation(\"idle_loop\",true) end) S.db=d d:SetPercent(S.d/100,100) end S.mk(S.t or \"D\",true) --M"
   },
   {
    "label": "C3 ô yên bên phải",
    "mode": "local",
    "text": "local S=MH local ok,t=pcall(S.B,nil,S.P,{.3,.6,.9,1},nil,nil,nil,true) if not ok then t=S.B(nil,S.P,{.3,.6,.9,1},\"status_health\",nil,nil,true) end S.r:AddChild(t) t:SetPosition(76,52,0) t:SetScale(.7) pcall(function() local n=\"saddle_basic.tex\" local i=t:AddChild(S.Im(GetInventoryItemAtlas(n),n)) i:SetSize(48,48) i:SetClickable(false) end) S.t2=t S.mx=1 --M"
   },
   {
    "label": "C4 nhận dữ liệu từ server",
    "mode": "local",
    "text": "if not rawget(_G,\"MH_P\") then rawset(_G,\"MH_P\",Networking_Announcement) end function Networking_Announcement(m,...) if type(m)==\"string\" then local a,b,c,t,e=m:match(\"MHP|(%d+)|(%d+)|(%d+)|(%a)|(%d+)\") if a then pcall(function() a,b,e=tonumber(a),tonumber(b),tonumber(e) local S=MH if b<=0 then S.r:Hide() S.mx=1 else S.r:Show() S.h:SetPercent(a/b,b) S.d=tonumber(c) S.mk(t) S.db:SetPercent(S.d/100,100) S.mx=math.max(S.mx or 1,e) S.t2:SetPercent(e/S.mx,S.mx) end end) return end end return rawget(_G,\"MH_P\")(m,...) end --M"
   },
   {
    "label": "C5 server đọc máu bò",
    "mode": "remote",
    "text": "local p=ThePlayer if p._mhp then p._mhp:Cancel() p._mhp=nil end local last=\"\" p._mhp=p:DoPeriodicTask(0.3,function() local m=p.components.rider:GetMount() local h=m and m.components.health local d=m and m.components.domesticatable local s=\"MHP|0|0|0|D|0\" if h and d then local t,x=\"D\",0 for k,n in pairs(d.tendencies) do if n>x then x=n t=k:sub(1,1) end end local e=m._bucktask and GetTaskRemaining(m._bucktask) or 0 s=string.format(\"MHP|%d|%d|%d|%s|%d\",math.floor(h.currenthealth+.5),math.floor(h.maxhealth+.5),math.floor(d.domestication*100+.5),t,math.max(0,math.floor(e+.5))) end if s~=last then last=s c_announce(s) end end) --M"
   }
  ]
 },
 {
  "number": "5",
  "label": "Khung xem đồ bundle wrap",
  "parts": [
   {
    "label": "D1 khung và 4 ô",
    "mode": "local",
    "text": "local UA,Im,Tx,Wd=require(\"widgets/uianim\"),require(\"widgets/image\"),require(\"widgets/text\"),require(\"widgets/widget\") local P=ThePlayer local c=P.HUD.controls if P._bdw then P._bdw:Kill() end local W,H=TheSim:GetScreenSize() local k=c:GetScale().x local w=c:GetWorldPosition() local r=c:AddChild(Wd(\"bd\")) r:SetPosition((W*.32-w.x)/k,(H*.57-w.y)/k,0) r:SetScale(.9) local s=r:AddChild(UA()):GetAnimState() s:SetBank(\"ui_bundle_2x2\") s:SetBuild(\"ui_bundle_2x2\") s:PlayAnimation(\"open\") local S={} for i=1,4 do local x,y=(i%2==1 and -37.5 or 37.5),(i<3 and 36 or -36) r:AddChild(Im(\"images/hud.xml\",\"inv_slot.tex\")):SetPosition(x,y,0) local m=r:AddChild(Im(\"images/hud.xml\",\"equip_slot.tex\")) m:SetPosition(x,y,0) m:Hide() local n=r:AddChild(Tx(NUMBERFONT,24,\"\")) n:SetPosition(x+16,y-20,0) S[i]={m=m,n=n} end r:Hide() P._bdw=r BD={r=r,S=S} --M"
   },
   {
    "label": "D2 nhận danh sách đồ",
    "mode": "local",
    "text": "BD.up=function(m) local S=BD.S local n=0 for p,q in m:gmatch(\"([%w_%-]+):(%d+)\") do n=n+1 if n<=4 then local t=p..\".tex\" S[n].m:SetTexture(GetInventoryItemAtlas(t),t) S[n].m:Show() S[n].n:SetString(tonumber(q)>1 and \"x\"..q or \"\") end end for i=n+1,4 do S[i].m:Hide() S[i].n:SetString(\"\") end if n>0 then BD.r:Show() else BD.r:Hide() end end if not rawget(_G,\"BD_OA\") then rawset(_G,\"BD_OA\",Networking_Announcement) end function Networking_Announcement(m,...) if type(m)==\"string\" and m:sub(1,4)==\"BDL|\" then pcall(BD.up,m:sub(5)) return end return rawget(_G,\"BD_OA\")(m,...) end --M"
   },
   {
    "label": "D3 server đọc gói bundle",
    "mode": "remote",
    "text": "local p=ThePlayer if p._bdp then p._bdp:Cancel() p._bdp=nil end local last=\"\" p._bdp=p:DoPeriodicTask(0.3,function() local I=p.components.inventory local it=I:GetItemInSlot(I.maxslots) local u=it and it.components.unwrappable if u and not u.itemdata then u=nil end local s=\"BDL|\" if u then local t={} for _,v in ipairs(u.itemdata) do local d=v.data t[#t+1]=v.prefab..\":\"..(d and d.stackable and d.stackable.stack or 1) end s=s..table.concat(t,\",\") end if s~=last then last=s c_announce(s) end end) --M"
   }
  ]
 }
]