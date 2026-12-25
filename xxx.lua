local P=game:GetService("Players")
local lp=P.LocalPlayer
local UIS=game:GetService("UserInputService")
local RunService=game:GetService("RunService")
for _,g in ipairs(lp.PlayerGui:GetChildren()) do
if g.Name=="JiangjiTG" or g.Name=="JiangjiHUD" then g:Destroy() end
end
local gui=Instance.new("ScreenGui")
gui.Name="JiangjiTG"
gui.ResetOnSpawn=false
gui.IgnoreGuiInset=true
gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
gui.Parent=lp.PlayerGui
local hud=Instance.new("ScreenGui")
hud.Name="JiangjiHUD"
hud.ResetOnSpawn=false
hud.IgnoreGuiInset=true
hud.DisplayOrder=2
hud.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
hud.Parent=lp.PlayerGui
task.wait()
task.wait()
local uiOpen=true
local drawTrail=false
local bulletLines={}
local C_ON=Color3.fromRGB(226,126,48)
local C_OFF=Color3.fromRGB(30,31,34)
local C_TXT=Color3.fromRGB(226,227,230)
local C_DIM=Color3.fromRGB(143,145,150)
local C_LINE=Color3.fromRGB(56,58,63)
local C_PANEL=Color3.fromRGB(38,40,43)
local toggleBtn=Instance.new("TextButton")
toggleBtn.Size=UDim2.fromOffset(26,26)
toggleBtn.Position=UDim2.fromOffset(40,40)
toggleBtn.BackgroundColor3=Color3.fromRGB(24,25,27)
toggleBtn.Visible=false
toggleBtn.BorderSizePixel=1
toggleBtn.BorderColor3=C_LINE
toggleBtn.Text="≡"
toggleBtn.Font=Enum.Font.Code
toggleBtn.TextColor3=C_DIM
toggleBtn.TextSize=14
toggleBtn.AutoButtonColor=false

toggleBtn.Parent=gui
local win=Instance.new("Frame")
win.Size=UDim2.new(0,452,0,334)
win.Position=UDim2.new(0,90,0,90)
win.BackgroundColor3=Color3.fromRGB(23,24,26)
win.Active=true

win.Visible=true
win.Parent=gui
local winStroke=Instance.new("UIStroke")
winStroke.Color=Color3.fromRGB(60,62,67)
winStroke.Thickness=1
winStroke.Parent=win
local bar=Instance.new("Frame")
bar.Size=UDim2.new(1,0,0,30)
bar.BackgroundColor3=Color3.fromRGB(18,19,21)
bar.BorderSizePixel=0
bar.Active=true
bar.Parent=win
local barLine=Instance.new("Frame")
barLine.Size=UDim2.new(1,0,0,2)
barLine.Position=UDim2.new(0,0,1,-2)
barLine.BackgroundColor3=C_ON
barLine.BorderSizePixel=0
barLine.Parent=bar
local barMark=Instance.new("Frame")
barMark.Size=UDim2.fromOffset(6,6)
barMark.Position=UDim2.fromOffset(10,12)
barMark.BackgroundColor3=C_ON
barMark.BorderSizePixel=0
barMark.Parent=bar
local title=Instance.new("TextLabel")
title.Size=UDim2.new(1,-76,1,0)
title.Position=UDim2.fromOffset(22,0)
title.BackgroundTransparency=1
title.Text="降级TG"
title.TextSize=13
title.TextColor3=Color3.fromRGB(234,235,238)
title.Font=Enum.Font.Code
title.TextStrokeTransparency=0.4
title.TextSize=13
title.TextXAlignment=Enum.TextXAlignment.Left
title.Active=true
title.Parent=bar
local minBtn=Instance.new("TextButton")
minBtn.Size=UDim2.fromOffset(22,18)
minBtn.Position=UDim2.new(1,-56,0,6)
minBtn.BackgroundTransparency=1
minBtn.Text="−"
minBtn.TextColor3=C_DIM
minBtn.TextSize=14
minBtn.Font=Enum.Font.Code
minBtn.AutoButtonColor=false
minBtn.Parent=bar
local closeBtn=Instance.new("TextButton")
closeBtn.Size=UDim2.fromOffset(22,18)
closeBtn.Position=UDim2.new(1,-30,0,6)
closeBtn.BackgroundTransparency=1
closeBtn.Text="×"
closeBtn.TextColor3=C_DIM
closeBtn.TextSize=13
closeBtn.Font=Enum.Font.Code
closeBtn.AutoButtonColor=false
closeBtn.Parent=bar
local function foldUI()
uiOpen=false
win.Visible=false
toggleBtn.Visible=true
end
local function unfoldUI()
uiOpen=true
win.Visible=true
toggleBtn.Visible=false
end
minBtn.Activated:Connect(foldUI)
closeBtn.Activated:Connect(foldUI)
toggleBtn.Activated:Connect(unfoldUI)
minBtn.MouseEnter:Connect(function() minBtn.TextColor3=C_TXT end)
minBtn.MouseLeave:Connect(function() minBtn.TextColor3=C_DIM end)
closeBtn.MouseEnter:Connect(function() closeBtn.TextColor3=C_ON end)
closeBtn.MouseLeave:Connect(function() closeBtn.TextColor3=C_DIM end)
UIS.InputBegan:Connect(function(i,gp)
if gp then return end
if i.KeyCode==Enum.KeyCode.Insert then
if uiOpen then foldUI() else unfoldUI() end
end
end)
local tabHolder=Instance.new("Frame")
tabHolder.Size=UDim2.new(0,92,1,-32)
tabHolder.Position=UDim2.fromOffset(0,32)
tabHolder.BackgroundColor3=Color3.fromRGB(23,24,26)
tabHolder.BorderSizePixel=0
tabHolder.Parent=win
local navLine=Instance.new("Frame")
navLine.Size=UDim2.new(0,1,1,0)
navLine.Position=UDim2.new(1,-1,0,0)
navLine.BackgroundColor3=Color3.fromRGB(60,62,67)
navLine.BorderSizePixel=0
navLine.Parent=tabHolder
local contentArea=Instance.new("ScrollingFrame")
contentArea.Size=UDim2.new(1,-110,1,-82)
contentArea.Position=UDim2.fromOffset(100,62)
contentArea.BackgroundTransparency=1
contentArea.BorderSizePixel=0
contentArea.ScrollBarThickness=4
contentArea.ScrollBarImageColor3=Color3.fromRGB(52,54,60)
contentArea.ScrollingDirection=Enum.ScrollingDirection.Y
contentArea.AutomaticCanvasSize=Enum.AutomaticSize.None
contentArea.CanvasSize=UDim2.new(0,0,0,360)
contentArea.ElasticBehavior=Enum.ElasticBehavior.Never
contentArea.Parent=win
local pageTitle=Instance.new("TextLabel")
local pageMark=Instance.new("Frame")
pageMark.Size=UDim2.fromOffset(4,4)
pageMark.Position=UDim2.fromOffset(100,46)
pageMark.BackgroundColor3=C_ON
pageMark.BorderSizePixel=0
pageMark.Parent=win
pageTitle.Size=UDim2.new(1,-118,0,24)
pageTitle.Position=UDim2.fromOffset(110,34)
pageTitle.BackgroundTransparency=1
pageTitle.Text="视觉"
pageTitle.TextColor3=C_ON
pageTitle.Font=Enum.Font.Code
pageTitle.TextStrokeTransparency=0.4
pageTitle.TextSize=14
pageTitle.TextXAlignment=Enum.TextXAlignment.Left
pageTitle.Parent=win
local footBar=Instance.new("Frame")
footBar.Size=UDim2.new(1,0,0,18)
footBar.Position=UDim2.new(0,0,1,-18)
footBar.BackgroundColor3=Color3.fromRGB(18,19,21)
footBar.BorderSizePixel=0
footBar.Parent=win
local footLine=Instance.new("Frame")
footLine.Size=UDim2.new(1,0,0,1)
footLine.BackgroundColor3=C_LINE
footLine.BorderSizePixel=0
footLine.Parent=footBar
local footL=Instance.new("TextLabel")
footL.Size=UDim2.new(1,-120,1,0)
footL.Position=UDim2.fromOffset(10,0)
footL.BackgroundTransparency=1
footL.Text="降级TG  ·  v1.32"
footL.TextColor3=C_DIM
footL.Font=Enum.Font.Code
footL.TextSize=10
footL.TextXAlignment=Enum.TextXAlignment.Left
footL.Parent=footBar
local footR=Instance.new("TextLabel")
footR.Size=UDim2.new(0,110,1,0)
footR.Position=UDim2.new(1,-118,0,0)
footR.BackgroundTransparency=1
footR.Text="Insert 开关"
footR.TextColor3=C_DIM
footR.Font=Enum.Font.Code
footR.TextSize=10
footR.TextXAlignment=Enum.TextXAlignment.Right
footR.Parent=footBar
local tabNames={"视觉","自瞄","设置"}
local pages={}
local tabBtns={}
local tabMarks={}
local activePage=2
local function createPage()
local p=Instance.new("Frame")
p.Size=UDim2.new(1,-10,0,0)
p.AutomaticSize=Enum.AutomaticSize.Y
p.BackgroundTransparency=1
p.Visible=false
p.Parent=contentArea
return p
end
pages[1]=createPage()
pages[2]=createPage()
pages[3]=createPage()
pages[activePage].Visible=true
local function paintTabs()
for i,tb in ipairs(tabBtns) do
local on=i==activePage
tb.BackgroundColor3=on and C_PANEL or Color3.fromRGB(23,24,26)
if on and tabNames[i] then pageTitle.Text=tabNames[i] end
tb.Font=on and Enum.Font.Code or Enum.Font.Code
tb.TextColor3=on and Color3.fromRGB(236,237,240) or C_DIM
if tabMarks[i] then tabMarks[i].Visible=on end
end
end
local function makeTab(name,index,x)
local tab=Instance.new("TextButton")
tab.Size=UDim2.new(1,0,0,30)
tab.Position=UDim2.fromOffset(0,(index-1)*30)
tab.BackgroundColor3=Color3.fromRGB(23,24,26)
tab.BorderSizePixel=0
tab.Text="   "..name
tab.Font=Enum.Font.Code
tab.TextSize=12
tab.TextColor3=C_DIM
tab.TextXAlignment=Enum.TextXAlignment.Left
tab.AutoButtonColor=false
tab.Parent=tabHolder
local mk=Instance.new("Frame")
mk.Size=UDim2.new(0,3,1,0)
mk.Position=UDim2.fromOffset(0,0)
mk.BackgroundColor3=C_ON
mk.BorderSizePixel=0
mk.Visible=false
mk.Parent=tab
tabMarks[index]=mk
tabBtns[index]=tab
tab.Activated:Connect(function()
activePage=index
paintTabs()
for i,p in ipairs(pages) do
p.Visible=i==activePage
end
contentArea.CanvasPosition=Vector2.new(0,0)
end)
end
makeTab("视觉",1,0)
makeTab("自瞄",2,120)
makeTab("设置",3,240)
paintTabs()
local function addToggle(parent,y,txt,default,callback)
local row=Instance.new("Frame")
row.Size=UDim2.new(1,0,0,24)
row.Position=UDim2.fromOffset(0,y)
row.BackgroundTransparency=1
row.Parent=parent
local label=Instance.new("TextLabel")
label.Size=UDim2.new(1,-24,1,0)
label.BackgroundTransparency=1
label.Text=txt
label.TextColor3=C_TXT
label.Font=Enum.Font.Code
label.TextSize=12
label.TextXAlignment=Enum.TextXAlignment.Left
label.Parent=row
local box=Instance.new("TextButton")
box.Size=UDim2.fromOffset(10,10)
box.Position=UDim2.new(1,-10,0,7)
box.Text=""
box.TextSize=1
box.BorderSizePixel=1
box.AutoButtonColor=false
box.Parent=row
local on=default and true or false
local function paint()
box.BackgroundColor3=on and C_ON or Color3.fromRGB(30,31,34)
box.BorderColor3=on and C_ON or Color3.fromRGB(92,94,100)
end
paint()
box.Activated:Connect(function()
on=not on
paint()
if callback then callback(on) end
end)
end
local function addSlider(parent,y,text,default,maxVal,callback,minVal)
maxVal=maxVal or 100
minVal=minVal or 0
if maxVal<=minVal then maxVal=minVal+1 end
local row=Instance.new("Frame")
row.Size=UDim2.new(1,0,0,24)
row.Position=UDim2.fromOffset(0,y)
row.BackgroundTransparency=1
row.Parent=parent
local label=Instance.new("TextLabel")
label.Size=UDim2.new(0,132,1,0)
label.BackgroundTransparency=1
label.Text=text
label.TextColor3=C_TXT
label.Font=Enum.Font.Code
label.TextSize=12
label.TextXAlignment=Enum.TextXAlignment.Left
label.Parent=row
local valTxt=Instance.new("TextLabel")
valTxt.Size=UDim2.new(0,46,1,0)
valTxt.Position=UDim2.new(1,-46,0,0)
valTxt.BackgroundTransparency=1
valTxt.Text=tostring(default)
valTxt.TextColor3=C_ON
valTxt.Font=Enum.Font.Code
valTxt.TextSize=12
valTxt.TextXAlignment=Enum.TextXAlignment.Right
valTxt.Parent=row
local barBg=Instance.new("Frame")
barBg.Size=UDim2.new(1,-192,0,2)
barBg.Position=UDim2.fromOffset(140,11)
barBg.BackgroundColor3=Color3.fromRGB(48,52,58)
barBg.BorderSizePixel=0
barBg.Active=true
barBg.Parent=row
local barFill=Instance.new("Frame")
barFill.Size=UDim2.new((default-minVal)/(maxVal-minVal),0,1,0)
barFill.BackgroundColor3=C_ON
barFill.Active=false
barFill.BorderSizePixel=0
barFill.Parent=barBg
local knob=Instance.new("Frame")
knob.AnchorPoint=Vector2.new(0.5,0.5)
knob.Size=UDim2.fromOffset(9,9)
knob.Position=UDim2.new((default-minVal)/(maxVal-minVal),0,0.5,0)
knob.BackgroundColor3=Color3.fromRGB(206,210,218)
knob.BorderSizePixel=0
knob.ZIndex=2
knob.Parent=barBg
local dragging=false
local function updateSlider(input)
local rel=math.clamp((input.Position.X-barBg.AbsolutePosition.X)/math.max(barBg.AbsoluteSize.X,1),0,1)
barFill.Size=UDim2.new(rel,0,1,0)
knob.Position=UDim2.new(rel,0,0.5,0)
local val=math.floor(minVal+rel*(maxVal-minVal)+0.5)
if val<minVal then val=minVal end
valTxt.Text=tostring(val)
if callback then callback(val) end
end
local function isDown(i)
return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch
end
barBg.InputBegan:Connect(function(i)
if isDown(i) then
dragging=true
updateSlider(i)
end
end)
UIS.InputChanged:Connect(function(i)
if dragging and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
updateSlider(i)
end
end)
UIS.InputEnded:Connect(function(i)
if isDown(i) then
dragging=false
end
end)
end
local function bindDrag(handle,getPos,setPos)
local start,base
handle.InputBegan:Connect(function(i)
if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
start=i.Position
base=getPos()
i.Changed:Connect(function()
if i.UserInputState==Enum.UserInputState.End then
start,base=nil,nil
end
end)
end
end)
UIS.InputChanged:Connect(function(i)
if start and base and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
local d=i.Position-start
setPos(UDim2.new(base.X.Scale,base.X.Offset+d.X,base.Y.Scale,base.Y.Offset+d.Y))
end
end)
end
bindDrag(title,function() return win.Position end,function(p) win.Position=p end)
bindDrag(toggleBtn,function() return toggleBtn.Position end,function(p) toggleBtn.Position=p end)
local espBox=true
local espNameOn=true
local espDistOn=true
local espHpOn=true
local espMax=900
local espLayer=Instance.new("Frame")
espLayer.Size=UDim2.fromScale(1,1)
espLayer.BackgroundTransparency=1
espLayer.ZIndex=10
espLayer.Parent=hud
local ring=Instance.new("Frame")
ring.AnchorPoint=Vector2.new(0.5,0.5)
ring.Position=UDim2.fromScale(0.5,0.5)
ring.BackgroundTransparency=1
ring.BorderSizePixel=0
ring.Visible=false
ring.ZIndex=13
Instance.new("UICorner",ring).CornerRadius=UDim.new(0.5,0)
local ringStroke=Instance.new("UIStroke")
ringStroke.Color=C_ON
ringStroke.Thickness=1
ringStroke.Transparency=0.2
ringStroke.Parent=ring
ring.Parent=espLayer
local bullets=Instance.new("Frame")
bullets.Size=UDim2.fromScale(1,1)
bullets.BackgroundTransparency=1
bullets.Active=false
bullets.ZIndex=9
bullets.Parent=hud
local aimLine=Instance.new("Frame")
aimLine.AnchorPoint=Vector2.new(0.5,0.5)
aimLine.BackgroundColor3=Color3.fromRGB(255,60,60)
aimLine.BorderSizePixel=0
aimLine.Visible=false
aimLine.ZIndex=9
aimLine.Parent=hud
local aimDot=Instance.new("Frame")
aimDot.AnchorPoint=Vector2.new(0.5,0.5)
aimDot.BackgroundColor3=Color3.fromRGB(255,60,60)
aimDot.BorderSizePixel=0
aimDot.Visible=false
aimDot.ZIndex=10
Instance.new("UICorner",aimDot).CornerRadius=UDim.new(0.5,0)
aimDot.Parent=hud
local indStyle=1
local indRadius=46
local hasDraw=(Drawing~=nil)
local indLines={}
local indCircle=nil
local indTexts={}
if hasDraw then
indCircle=Drawing.new("Circle")
indCircle.Thickness=1
indCircle.Filled=false
indCircle.NumSides=48
indCircle.Visible=false
for i=1,16 do
local l=Drawing.new("Line")
l.Thickness=1
l.Visible=false
indLines[i]=l
end
for i=1,3 do
local tx=Drawing.new("Text")
tx.Size=13
tx.Center=false
tx.Outline=true
tx.Visible=false
if Drawing.Fonts and Drawing.Fonts.Plex then tx.Font=Drawing.Fonts.Plex end
indTexts[i]=tx
end
end
local function indLine(i,p1,p2,c)
local o=indLines[i]
if not o then return end
o.From=p1
o.To=p2
o.Color=c
o.Visible=true
end
local function indHide(from)
for k=from,#indLines do
if indLines[k] then indLines[k].Visible=false end
end
end
local function indAll(vis)
if indCircle then indCircle.Visible=vis end
for i=1,#indLines do if indLines[i] then indLines[i].Visible=vis end end
for i=1,#indTexts do if indTexts[i] then indTexts[i].Visible=vis end end
end
local C_TGT=Color3.fromRGB(255,60,60)
local C_TGT2=Color3.fromRGB(255,165,50)
local RAY_MAX=1000
local function tgtColor(d)
if d<=350 then return C_TGT end
if d<=600 then return C_TGT2 end
return C_TGT
end
addToggle(pages[1],0,"方框",true,function(v) espBox=v end)
addToggle(pages[1],26,"玩家名字",true,function(v) espNameOn=v end)
addToggle(pages[1],52,"显示距离",true,function(v) espDistOn=v end)
addToggle(pages[1],78,"血条",true,function(v) espHpOn=v end)
local faded={}
local WALL_ALPHA=0.55
local function applyWallAlpha()
for p,v in pairs(faded) do
if p.Parent then
p.LocalTransparencyModifier=math.max(WALL_ALPHA,v)
end
end
end
local function wallXray(on)
if on then
task.spawn(function()
local hr=lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
local org=hr and hr.Position or Vector3.new()
local n=0
for _,d in ipairs(workspace:GetDescendants()) do
if d:IsA("BasePart") and d.Transparency<0.6 and not faded[d] then
local m=d:FindFirstAncestorOfClass("Model")
if not(m and m:FindFirstChildOfClass("Humanoid")) then
if (d.Position-org).Magnitude<=260 then
faded[d]=d.LocalTransparencyModifier
d.LocalTransparencyModifier=math.max(WALL_ALPHA,d.LocalTransparencyModifier)
end
end
n=n+1
if n%300==0 then task.wait() end
end
end
end)
else
for p,v in pairs(faded) do
if p.Parent then p.LocalTransparencyModifier=v end
end
faded={}
end
end
local xrayOn=false
addToggle(pages[1],96,"X光墙体透视",false,function(v)
xrayOn=v
wallXray(v)
end)
addSlider(pages[1],120,"X光透明度",55,100,function(v)
WALL_ALPHA=v/100
applyWallAlpha()
end)
addToggle(pages[1],144,"子弹轨迹",false,function(v) drawTrail=v end)
local aimrayOn=true
addToggle(pages[1],168,"目标射线",true,function(v) aimrayOn=v end)
local cntOn=false
local snapOn=false
local cntLabel=Instance.new("TextLabel")
cntLabel.AnchorPoint=Vector2.new(0.5,0)
cntLabel.Size=UDim2.fromOffset(240,24)
cntLabel.Position=UDim2.new(0.5,0,0,46)
cntLabel.BackgroundTransparency=1
cntLabel.Font=Enum.Font.Code
cntLabel.TextSize=15
cntLabel.TextColor3=Color3.fromRGB(60,255,120)
cntLabel.TextStrokeColor3=Color3.new(0,0,0)
cntLabel.TextStrokeTransparency=0.4
cntLabel.Text="人数 0"
cntLabel.Visible=false
cntLabel.ZIndex=12
cntLabel.Parent=hud
local SNAP_X=0.5
local SNAP_Y=74
addToggle(pages[1],192,"显示人数",false,function(v)
cntOn=v
cntLabel.Visible=v
end)
addToggle(pages[1],216,"显示射线",false,function(v) snapOn=v end)
addSlider(pages[1],240,"最大距离",900,2000,function(v) espMax=v end)
local aimOn=false
local aimWall=true
local cfg={fov=60,power=55,lead=35,range=300,smooth=40}
local teamCheck=false
local fireSync=false
local HIT_RE=nil
task.spawn(function()
local rs=game:GetService("ReplicatedStorage")
local ok,e=pcall(function() return rs:WaitForChild("TG_HitAuth",10) end)
if ok and e then HIT_RE=e end
end)
addToggle(pages[2],0,"自瞄总开关",false,function(v) aimOn=v end)
addSlider(pages[2],24,"FOV范围",60,200,function(v) cfg.fov=v end)
addSlider(pages[2],48,"自瞄力度",55,100,function(v) cfg.power=v end)
addSlider(pages[2],72,"预判幅度",35,100,function(v) cfg.lead=v end)
addSlider(pages[2],96,"自瞄距离",300,1000,function(v) cfg.range=v end)
addSlider(pages[2],120,"平滑速度",40,100,function(v) cfg.smooth=v end)
addSlider(pages[3],0,"界面不透明度",80,100,function(v) win.BackgroundTransparency=1-v/100 end)
addSlider(pages[3],24,"界面缩放",100,200,function(v)
local s=v/100
win.Size=UDim2.new(0,452*s,0,334*s)
end)
local smoothAim=true
local predictAim=true
local espMs=40
local perfMode=false
local indOn=true
local infoOn=true
addToggle(pages[2],144,"平滑自瞄",true,function(v) smoothAim=v end)
addToggle(pages[2],168,"预判自瞄",true,function(v) predictAim=v end)
addToggle(pages[2],192,"自瞄掩体判断",true,function(v) aimWall=v end)
addToggle(pages[2],216,"队伍检查",false,function(v) teamCheck=v end)
addToggle(pages[2],240,"开火同步(服务端判定)",false,function(v) fireSync=v end)
addSlider(pages[2],264,"指示器样式",1,5,function(v) indStyle=v end,1)
addToggle(pages[2],288,"目标信息",true,function(v) infoOn=v end)
local function setNightVision(on)
local L=game:GetService("Lighting")
local cc=L:FindFirstChild("DoubaoNV")
if on then
if not cc then
cc=Instance.new("ColorCorrectionEffect")
cc.Name="DoubaoNV"
cc.Brightness=0.12
cc.Contrast=0.15
cc.Saturation=-0.15
cc.TintColor=Color3.fromRGB(205,255,220)
cc.Parent=L
end
elseif cc then
cc:Destroy()
end
end
addToggle(pages[3],48,"夜视",false,function(v) setNightVision(v) end)
local bigHead=false
local headSize=2
local dimCache={}
local HB_NAME="TG_HeadHitbox"
local function headSet(pl)
local ch=pl.Character
if not ch then return end
local hd=ch:FindFirstChild("Head")
if not hd then return end
local old=ch:FindFirstChild(HB_NAME)
if old then old:Destroy() end
if not bigHead then return end
local s=headSize
local hb=Instance.new("Part")
hb.Name=HB_NAME
hb.Shape=Enum.PartType.Ball
hb.Size=Vector3.new(hd.Size.X*s,hd.Size.Y*s,hd.Size.Z*s)
hb.Transparency=1
hb.CanCollide=false
hb.CanTouch=false
hb.Massless=true
hb.CFrame=hd.CFrame
hb.Parent=ch
local w=Instance.new("WeldConstraint")
w.Part0=hb
w.Part1=hd
w.Parent=hb
end
local function headAll()
dimCache={}
for _,pl in pairs(P:GetPlayers()) do headSet(pl) end
end
for _,pl in pairs(P:GetPlayers()) do
pl.CharacterAdded:Connect(function()
task.wait(0.3)
headSet(pl)
end)
end
P.PlayerAdded:Connect(function(pl)
pl.CharacterAdded:Connect(function()
task.wait(0.3)
headSet(pl)
end)
end)
addToggle(pages[3],72,"大头",false,function(v)
bigHead=v
headAll()
end)
addSlider(pages[3],120,"刷新频率(ms)",40,50,function(v) espMs=v end,10)
addToggle(pages[3],144,"性能模式",false,function(v)
perfMode=v
if v then
espMs=40
indOn=false
infoOn=false
drawTrail=false
if hasDraw then indAll(false) end
end
end)
addSlider(pages[3],96,"头部大小",2,6,function(v)
headSize=v
if bigHead then headAll() end
end,1)
local function addTrail(p1,p2)
if not drawTrail then return end
local d=(p2-p1).Magnitude
if d<1 or d>4000 then return end
local f=Instance.new("Frame")
f.AnchorPoint=Vector2.new(0.5,0.5)
f.Size=UDim2.new(0,d,0,2)
f.Position=UDim2.new(0,(p1.X+p2.X)/2,0,(p1.Y+p2.Y)/2)
f.Rotation=math.deg(math.atan2(p2.Y-p1.Y,p2.X-p1.X))
f.BackgroundColor3=Color3.fromRGB(77,255,242)
f.BorderSizePixel=0
f.ZIndex=1
f.Parent=bullets
table.insert(bulletLines,f)
end
RunService.RenderStepped:Connect(function(dt)
for idx=#bulletLines,1,-1 do
local f=bulletLines[idx]
if f and f.Parent then
f.BackgroundTransparency=f.BackgroundTransparency+dt*4
if f.BackgroundTransparency>=1 then
f:Destroy()
table.remove(bulletLines,idx)
end
else
table.remove(bulletLines,idx)
end
end
end)
local shots={}
local trails={}
local function isShot(o)
if not o:IsA("BasePart") then return false end
local n=string.lower(o.Name)
for _,k in ipairs({"bullet","projectile","tracer","ray","beam","arrow","shell","shot"}) do
if string.find(n,k,1,true) then return true end
end
return false
end
local function watch(o)
if o:IsA("Trail") then
table.insert(trails,o)
elseif isShot(o) then
shots[o]={p=o.Position,t=0}
end
end
workspace.DescendantAdded:Connect(watch)
task.spawn(function()
local list=workspace:GetDescendants()
for i=1,#list do
watch(list[i])
if i%200==0 then task.wait() end
end
list=nil
end)
local ownRp=RaycastParams.new()
ownRp.FilterType=Enum.RaycastFilterType.Exclude
ownRp.IgnoreWater=true
local function ownShot()
if not drawTrail then return end
local cam=workspace.CurrentCamera
if not cam then return end
local vp=cam.ViewportSize
local ray=cam:ViewportPointToRay(vp.X*0.5,vp.Y*0.5)
if lp.Character then
ownRp.FilterDescendantsInstances={lp.Character}
else
ownRp.FilterDescendantsInstances={}
end
local hit=workspace:Raycast(ray.Origin,ray.Direction*2000,ownRp)
local to=hit and hit.Position or (ray.Origin+ray.Direction*600)
local sx,sy,sz=cam:WorldToViewportPoint(to)
if sz<=0 then return end
addTrail(Vector2.new(vp.X*0.5,vp.Y*0.5),Vector2.new(sx,sy))
end
UIS.InputBegan:Connect(function(i,gpe)
if gpe then return end
if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
ownShot()
end
end)
local function hookTools(ch)
for _,d in ipairs(ch:GetDescendants()) do
if d:IsA("Tool") then
d.Activated:Connect(ownShot)
end
end
end
for _,pl in pairs(P:GetPlayers()) do
if pl.Character then hookTools(pl.Character) end
pl.CharacterAdded:Connect(function(ch)
task.wait(0.3)
hookTools(ch)
end)
end
local rp=RaycastParams.new()
rp.FilterType=Enum.RaycastFilterType.Exclude
rp.IgnoreWater=true
local function canSee(cam,ch)
local head=ch:FindFirstChild("Head")
if not head then return false end
local list={}
if lp.Character then list[#list+1]=lp.Character end
list[#list+1]=ch
rp.FilterDescendantsInstances=list
return workspace:Raycast(cam.CFrame.Position,head.Position-cam.CFrame.Position,rp)==nil
end
local aimTarget=nil
local fovR=60
local SLOT_PART="Head"
local FIRE_T=nil
local SLOT_NEAREST=false
local function headScreen(cam)
local ctr=Vector2.new(cam.ViewportSize.X*0.5,cam.ViewportSize.Y*0.5)
local eye=cam.CFrame.Position
local best,bestD=nil,math.huge
for _,pl in ipairs(P:GetPlayers()) do
if pl~=lp and not(teamCheck and pl.Team~=nil and pl.Team==lp.Team) then
local ch=pl.Character
local hum=ch and ch:FindFirstChildOfClass("Humanoid")
if hum and hum.Health>0 then
local head=ch:FindFirstChild(SLOT_PART) or ch:FindFirstChild("Head")
if head then
local dist=(head.Position-eye).Magnitude
if dist>0.5 and dist<=cfg.range then
local v=cam:WorldToViewportPoint(head.Position)
if v.Z>0 then
local sd=SLOT_NEAREST and dist or (Vector2.new(v.X,v.Y)-ctr).Magnitude
if (SLOT_NEAREST or sd<=fovR) and sd<bestD then
if not aimWall or canSee(cam,ch) then
bestD=sd
best={pos=head.Position,pl=pl,hum=hum}
end
end
end
end
end
end
end
end
return best
end
local lastTgt=nil
local lastT=0
RunService.RenderStepped:Connect(function(dt)
local cam=workspace.CurrentCamera
if not cam then return end
if not aimOn then
aimTarget=nil
if ring.Visible then ring.Visible=false end
aimLine.Visible=false
aimDot.Visible=false
if hasDraw then indAll(false) end
return
end
local half=cam.ViewportSize.Y*0.5
fovR=math.clamp(math.tan(math.rad(cfg.fov/2))/math.max(math.tan(math.rad(cam.FieldOfView/2)),1e-3)*half,4,half*1.6)
local rs=UDim2.fromOffset(fovR*2,fovR*2)
if not ring.Visible then ring.Visible=true end
if ring.Size~=rs then ring.Size=rs end
local t=headScreen(cam)
aimTarget=t
if not t then
aimLine.Visible=false
aimDot.Visible=false
if hasDraw then indAll(false) end
lastTgt=nil
return
end
local tgt=t.pos
local v=cam:WorldToViewportPoint(tgt)
if v.Z<=0 then
aimLine.Visible=false
aimDot.Visible=false
return
end
local dist=(tgt-cam.CFrame.Position).Magnitude
local a=Vector2.new(cam.ViewportSize.X*0.5,cam.ViewportSize.Y*0.5)
local b=Vector2.new(v.X,v.Y)
local tcol=tgtColor(dist)
if hasDraw and indOn then
local R0=indRadius
if indStyle==1 then
indCircle.Position=b
indCircle.Radius=R0
indCircle.Color=tcol
indCircle.Visible=true
indHide(1)
elseif indStyle==2 then
local pts={}
for i=1,3 do
local ang=(i-1)*(math.pi*2/3)-math.pi/2
pts[i]=b+Vector2.new(math.cos(ang),math.sin(ang))*R0
end
for i=1,3 do indLine(i,pts[i],pts[i%3+1],tcol) end
indHide(4)
indCircle.Visible=false
elseif indStyle==3 then
local pts={}
for i=1,5 do
local ang=(i-1)*(math.pi*2/5)-math.pi/2
pts[i]=b+Vector2.new(math.cos(ang),math.sin(ang))*R0
end
local ord={1,3,5,2,4}
for i=1,5 do indLine(i,pts[ord[i]],pts[ord[i%5+1]],tcol) end
indHide(6)
indCircle.Visible=false
elseif indStyle==4 then
local L=26
local G=8
indLine(1,b+Vector2.new(0,-L),b+Vector2.new(0,-G),tcol)
indLine(2,b+Vector2.new(0,L),b+Vector2.new(0,G),tcol)
indLine(3,b+Vector2.new(-L,0),b+Vector2.new(-G,0),tcol)
indLine(4,b+Vector2.new(L,0),b+Vector2.new(G,0),tcol)
indHide(5)
indCircle.Visible=false
elseif indStyle==5 then
local L=26
local G=8
for i=1,3 do
local ang=(i-1)*(math.pi*2/3)
local d=Vector2.new(math.cos(ang),math.sin(ang))
indLine(i,b+d*G,b+d*L,tcol)
end
indHide(4)
indCircle.Visible=false
end
if infoOn then
local base=b+Vector2.new(R0+8,-14)
indTexts[1].Text=t.pl.DisplayName
indTexts[1].Position=base
indTexts[1].Color=Color3.fromRGB(226,227,230)
indTexts[1].Visible=true
indTexts[2].Text="HP "..math.floor(t.hum.Health)
indTexts[2].Position=base+Vector2.new(0,14)
indTexts[2].Color=Color3.fromRGB(226,227,230)
indTexts[2].Visible=true
indTexts[3].Text=math.floor(dist).."m"
indTexts[3].Position=base+Vector2.new(0,28)
indTexts[3].Color=Color3.fromRGB(226,227,230)
indTexts[3].Visible=true
else
for i=1,3 do if indTexts[i] then indTexts[i].Visible=false end end
end
end
if aimrayOn and dist<=RAY_MAX then
local dd=(b-a).Magnitude
if dd>1 then
local tc=tgtColor(dist)
aimLine.Size=UDim2.new(0,dd,0,1)
aimLine.Position=UDim2.fromOffset((a.X+b.X)/2,(a.Y+b.Y)/2)
aimLine.Rotation=math.deg(math.atan2(b.Y-a.Y,b.X-a.X))
aimLine.BackgroundColor3=tc
aimLine.Visible=true
aimDot.Size=UDim2.fromOffset(4,4)
aimDot.Position=UDim2.fromOffset(b.X,b.Y)
aimDot.BackgroundColor3=tc
aimDot.Visible=true
end
else
aimLine.Visible=false
aimDot.Visible=false
end
if fireSync and HIT_RE and UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
if not FIRE_T or os.clock()-FIRE_T>0.08 then
FIRE_T=os.clock()
HIT_RE:FireServer(cam.CFrame.Position,(tgt-cam.CFrame.Position).Unit)
end
end
local vel=Vector3.new()
if lastTgt then vel=(tgt-lastTgt)/math.max(dt,1/240) end
lastTgt=tgt
local lead=predictAim and (cfg.lead/100*0.18) or 0
local want=CFrame.lookAt(cam.CFrame.Position,tgt+vel*lead)
local blend=1
if smoothAim then
local resp=1-math.exp(-(cfg.smooth/100*12+2)*dt)
blend=math.clamp(cfg.power/100*resp,0,1)
end
cam.CFrame=cam.CFrame:Lerp(want,blend)
end)
local C_BOX=Color3.fromRGB(255,43,43)
local espCache={}
local function project(cam,p)
local v=cam:WorldToViewportPoint(p)
if v.Z<=0 then return nil end
return Vector2.new(v.X,v.Y)
end
local function hpColor(f)
if f>0.5 then
return Color3.fromRGB(60,220,110)
elseif f>0.25 then
return Color3.fromRGB(255,165,50)
else
return Color3.fromRGB(255,60,60)
end
end
local function newEsp()
local t={}
local box=Instance.new("Frame")
box.BackgroundTransparency=1
box.BorderSizePixel=0
box.Visible=false
box.ZIndex=11
local stroke=Instance.new("UIStroke")
stroke.Thickness=1
stroke.Color=C_BOX
stroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
stroke.Parent=box
box.Parent=espLayer
t.box=box
t.stroke=stroke
local hpBg=Instance.new("Frame")
hpBg.BackgroundColor3=Color3.fromRGB(20,20,20)
hpBg.BackgroundTransparency=0.35
hpBg.BorderSizePixel=0
hpBg.Visible=false
hpBg.ZIndex=11
hpBg.Parent=espLayer
local hpFill=Instance.new("Frame")
hpFill.BackgroundColor3=C_BOX
hpFill.BorderSizePixel=0
hpFill.Size=UDim2.new(1,0,1,0)
hpFill.ZIndex=12
hpFill.Parent=hpBg
t.hpBg=hpBg
t.hpFill=hpFill
local nm=Instance.new("TextLabel")
nm.BackgroundTransparency=1
nm.Font=Enum.Font.Code
nm.TextSize=12
nm.TextColor3=Color3.new(1,1,1)
nm.TextStrokeColor3=Color3.new(0,0,0)
nm.TextStrokeTransparency=1
nm.TextXAlignment=Enum.TextXAlignment.Center
nm.Visible=false
nm.ZIndex=12
nm.Parent=espLayer
t.name=nm
local ds=Instance.new("TextLabel")
ds.BackgroundTransparency=1
ds.Font=Enum.Font.Code
ds.TextSize=11
ds.TextColor3=Color3.new(1,1,1)
ds.TextStrokeColor3=Color3.new(0,0,0)
ds.TextStrokeTransparency=1
ds.TextXAlignment=Enum.TextXAlignment.Center
ds.Visible=false
ds.ZIndex=12
ds.Parent=espLayer
t.dist=ds
local sl=Instance.new("Frame")
sl.AnchorPoint=Vector2.new(0.5,0.5)
sl.BackgroundColor3=Color3.fromRGB(60,255,120)
sl.BorderSizePixel=0
sl.Visible=false
sl.ZIndex=8
sl.Parent=hud
t.line=sl
t.vis=false
return t
end
local function hideEsp(t)
if t.vis then
t.box.Visible=false
t.hpBg.Visible=false
t.name.Visible=false
t.dist.Visible=false
t.line.Visible=false
t.vis=false
end
end
local xrayCh={}
local function setXrayModel(ch,on)
if on then
if xrayCh[ch] then return end
local h=Instance.new("Highlight")
h.Name="DoubaoXray"
h.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
h.FillColor=C_BOX
h.FillTransparency=0.55
h.OutlineColor=Color3.fromRGB(255,0,0)
h.OutlineTransparency=0
h.Adornee=ch
h.Parent=ch
xrayCh[ch]=h
else
local h=xrayCh[ch]
if h then
h:Destroy()
xrayCh[ch]=nil
end
end
end
local function charHeight(ch)
local y=dimCache[ch]
if y then return y end
local ok,yy=pcall(function()
local _,dim=ch:GetBoundingBox()
return dim.Y
end)
y=ok and yy or 6
dimCache[ch]=y
return y
end
local function updateEsp(pl,cam)
local ch=pl.Character
if not ch then return false end
local root=ch:FindFirstChild("HumanoidRootPart")
local head=ch:FindFirstChild("Head")
local hum=ch:FindFirstChildOfClass("Humanoid")
if not(root and head) then return false end
local t=espCache[pl]
if not t then
t=newEsp()
espCache[pl]=t
end
setXrayModel(ch,xrayOn)
local frac=1
if hum then
frac=math.clamp(hum.Health/math.max(hum.MaxHealth,1),0,1)
end
local pos=root.Position
local dist=(cam.CFrame.Position-pos).Magnitude
if dist>espMax then
hideEsp(t)
return false
end
local dimY=charHeight(ch)
local center=project(cam,pos)
local topP=project(cam,pos+Vector3.new(0,dimY/2,0))
local botP=project(cam,pos-Vector3.new(0,dimY/2,0))
if not(center and topP and botP) then
hideEsp(t)
return false
end
local h=math.max(math.abs(botP.Y-topP.Y),6)
local w=math.max(h*0.44,4)
local x=center.X-w/2
local y=math.min(topP.Y,botP.Y)
if w>2000 or h>2000 or w<1 then
hideEsp(t)
return false
end
local k=math.clamp(h/60,0.5,1.9)
local gap=math.max(2,math.floor(2+6*k))
local lineH=math.max(10,math.floor(14*k))
local font=math.clamp(math.floor(12*k+0.5),8,20)
local fontD=math.clamp(math.floor(11*k+0.5),8,18)
local txtW=math.max(60,math.floor(130*k))
local pad=math.max(0,math.floor(3*k))
if t.box.Visible~=espBox then t.box.Visible=espBox end
local bp=UDim2.fromOffset(x-pad,y-pad)
local bsz=UDim2.fromOffset(w+pad*2,h+pad*2)
if t.bp~=bp then
t.box.Position=bp
t.bp=bp
end
if t.bsz~=bsz then
t.box.Size=bsz
t.bsz=bsz
end
if t.strT~=0 then
t.stroke.Transparency=0
t.strT=0
end
local sth=k>1.35 and 2 or 1
if t.sth~=sth then
t.stroke.Thickness=sth
t.sth=sth
end
local scol=hpColor(frac)
if t.scol~=scol then
t.stroke.Color=scol
t.scol=scol
end
local canHp=espHpOn and hum~=nil
if t.hpBg.Visible~=canHp then t.hpBg.Visible=canHp end
if canHp then
local barW=math.max(6,math.floor(9*k))
local hbp=UDim2.fromOffset(x-gap-barW,y-1)
local hbs=UDim2.fromOffset(barW,barW)
if t.hbp~=hbp then
t.hpBg.Position=hbp
t.hbp=hbp
end
if t.hbs~=hbs then
t.hpBg.Size=hbs
t.hbs=hbs
end
if t.hfrac~=frac then
t.hpFill.Size=UDim2.new(1,0,frac,0)
t.hpFill.Position=UDim2.new(0,0,1-frac,0)
t.hfrac=frac
end
if t.hcol~=scol then
t.hpFill.BackgroundColor3=scol
t.hcol=scol
end
end
if t.name.Visible~=espNameOn then t.name.Visible=espNameOn end
if t.nt~=pl.Name then
t.name.Text=pl.Name
t.nt=pl.Name
end
if t.nf~=font then
t.name.TextSize=font
t.nf=font
end
local ns=UDim2.fromOffset(txtW,lineH)
if t.ns~=ns then
t.name.Size=ns
t.ns=ns
end
local np=UDim2.fromOffset(x+w/2-txtW/2,y-lineH-2)
if t.np~=np then
t.name.Position=np
t.np=np
end
if t.dist.Visible~=espDistOn then t.dist.Visible=espDistOn end
local dtxt=math.floor(dist).."m"
if t.dt~=dtxt then
t.dist.Text=dtxt
t.dt=dtxt
end
if t.df~=fontD then
t.dist.TextSize=fontD
t.df=fontD
end
if t.ds~=ns then
t.dist.Size=ns
t.ds=ns
end
local dp=UDim2.fromOffset(x+w/2-txtW/2,y+h+2)
if t.dp~=dp then
t.dist.Position=dp
t.dp=dp
end
if snapOn then
local sx=cam.ViewportSize.X*SNAP_X
local ex=x+w/2
local ey=y
local dx=ex-sx
local dy=ey-SNAP_Y
local len=math.sqrt(dx*dx+dy*dy)
local ls=UDim2.new(0,len,0,1)
local lp2=UDim2.fromOffset((sx+ex)/2,(SNAP_Y+ey)/2)
if t.ls~=ls then
t.line.Size=ls
t.ls=ls
end
if t.lp~=lp2 then
t.line.Position=lp2
t.lp=lp2
end
local lr=math.deg(math.atan2(dy,dx))
if t.lr~=lr then
t.line.Rotation=lr
t.lr=lr
end
if not t.line.Visible then t.line.Visible=true end
elseif t.line.Visible then
t.line.Visible=false
end
t.vis=true
return true
end
local ESP_TICK=0.01
local tk=0
local plList=P:GetPlayers()
task.spawn(function()
while not(lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")) do task.wait(0.5) end
local tFrame=os.clock()
local tPrint=0
while gui.Parent and hud.Parent do
local cam=workspace.CurrentCamera
tk=tk+1
if tk%10==0 then plList=P:GetPlayers() end
local alive={}
if cam then
for _,pl in ipairs(plList) do
if pl~=lp then
if updateEsp(pl,cam) then alive[pl]=true end
end
end
end
if cntOn then
local n=0
for _ in pairs(alive) do n=n+1 end
cntLabel.Text="人数 "..n
cntLabel.Visible=true
else
cntLabel.Visible=false
end
for pl,t in pairs(espCache) do
if not alive[pl] then
t.box:Destroy()
t.hpBg:Destroy()
t.name:Destroy()
t.dist:Destroy()
t.line:Destroy()
local ch=pl.Character
if ch then
local hx=ch:FindFirstChild("DoubaoXray")
if hx then hx:Destroy() end
end
espCache[pl]=nil
end
end
if drawTrail and cam then
for o,st in pairs(shots) do
if not o.Parent then
shots[o]=nil
else
local cur=o.Position
if (cur-st.p).Magnitude>0.5 then
local a=project(cam,st.p)
local b=project(cam,cur)
if a and b then addTrail(a,b) end
st.p=cur
end
st.t=st.t+espMs/1000
if st.t>2 then shots[o]=nil end
end
end
if tk%3==0 then
for i=#trails,1,-1 do
local tr=trails[i]
if not tr.Parent then
table.remove(trails,i)
elseif tr.Enabled and tr.Attachment0 and tr.Attachment1 then
local a=project(cam,tr.Attachment0.WorldPosition)
local b=project(cam,tr.Attachment1.WorldPosition)
if a and b then addTrail(a,b) end
end
end
end
end
local tEnd=os.clock()
tPrint=tPrint+1
if tPrint%40==0 then
print(string.format("[TG] 单帧 %.2f ms / 刷新 %d ms / 玩家 %d",(tEnd-tFrame)*1000,espMs,#plList))
end
tFrame=os.clock()
task.wait(espMs/1000)
end
end)
