local P=game:GetService("Players")
local UIS=game:GetService("UserInputService")
local RS=game:GetService("RunService")
local L=game:GetService("Lighting")
local SoundService=game:GetService("SoundService")
local plr=P.LocalPlayer
local pg=plr:WaitForChild("PlayerGui")
local cam=workspace.CurrentCamera

-- İki şarkı ID'si
local SONG_ID_1="rbxassetid://112255644126256" -- Huss Phonk 1
local SONG_ID_2="rbxassetid://105000479529169" -- Yeni eklenen şarkı

local A,E,F,C=false,false,false,false
local Z=false
local FB=false
local WS,FS,CS,AF,AS=16,50,20,150,0.2
local fv,fg,fc,cv,cg,cc,ct=nil,nil,nil,nil,nil,nil,nil
local esp={}
local boostOn,infJumpOn=false,false
local boostC,infJumpC=nil,nil
local boostMul=2
local sGui,sBoostBtn,sJumpBtn=nil,nil,nil
local flyGui=nil
local aimbotGui=nil
local espGui=nil
local aimbotToggleBtn=nil
local espToggleBtn=nil
local lt2SpeedBtn=nil
local lt2ChopBtn=nil
local lt2AutoBtn=nil
local LT2Speed,LT2Chop,LT2AutoCut=false,false,false
local minimized=false
local currentTab="scripts"
local phonkSound=nil
local phonkOn=false
local song2Sound=nil
local song2On=false
local babftAutoBuildConn=nil
local babftAutoBuildActive=false
local babftBuildData=nil

local sg=Instance.new("ScreenGui")
sg.Name="ArtacMenuGui"
sg.ResetOnSpawn=false
sg.Parent=pg

local mf=Instance.new("Frame")
mf.Size=UDim2.new(0,640,0,720)
mf.Position=UDim2.new(0,20,0,10)
mf.BackgroundColor3=Color3.fromRGB(15,15,15)
mf.BorderSizePixel=0
mf.Active=true
mf.Draggable=true
mf.Visible=true
mf.Parent=sg

local cr=Instance.new("UICorner")
cr.CornerRadius=UDim.new(0,12)
cr.Parent=mf

local stroke=Instance.new("UIStroke")
stroke.Color=Color3.fromRGB(60,60,60)
stroke.Thickness=1
stroke.Parent=mf

local titleBar=Instance.new("Frame")
titleBar.Size=UDim2.new(1,0,0,44)
titleBar.Position=UDim2.new(0,0,0,0)
titleBar.BackgroundColor3=Color3.fromRGB(20,20,20)
titleBar.BorderSizePixel=0
titleBar.Parent=mf

local tbc=Instance.new("UICorner")
tbc.CornerRadius=UDim.new(0,12)
tbc.Parent=titleBar

local tt=Instance.new("TextLabel")
tt.Size=UDim2.new(1,-100,0,36)
tt.Position=UDim2.new(0,50,0,4)
tt.BackgroundTransparency=1
tt.Text="Artaç Menüsü"
tt.TextColor3=Color3.fromRGB(100,180,255)
tt.TextSize=18
tt.Font=Enum.Font.GothamBold
tt.TextXAlignment=Enum.TextXAlignment.Left
tt.Parent=titleBar

local minBtn=Instance.new("TextButton")
minBtn.Size=UDim2.new(0,32,0,32)
minBtn.Position=UDim2.new(0,8,0,6)
minBtn.BackgroundColor3=Color3.fromRGB(60,60,60)
minBtn.TextColor3=Color3.fromRGB(255,255,255)
minBtn.Text="−"
minBtn.TextSize=22
minBtn.Font=Enum.Font.GothamBold
minBtn.BorderSizePixel=0
minBtn.Parent=titleBar
local mbc=Instance.new("UICorner")
mbc.CornerRadius=UDim.new(0,8)
mbc.Parent=minBtn

local closeBtn=Instance.new("TextButton")
closeBtn.Size=UDim2.new(0,32,0,32)
closeBtn.Position=UDim2.new(1,-40,0,6)
closeBtn.BackgroundColor3=Color3.fromRGB(160,40,40)
closeBtn.TextColor3=Color3.fromRGB(255,255,255)
closeBtn.Text="×"
closeBtn.TextSize=22
closeBtn.Font=Enum.Font.GothamBold
closeBtn.BorderSizePixel=0
closeBtn.Parent=titleBar
local cbc=Instance.new("UICorner")
cbc.CornerRadius=UDim.new(0,8)
cbc.Parent=closeBtn

local sidebar=Instance.new("Frame")
sidebar.Size=UDim2.new(0,170,1,-44)
sidebar.Position=UDim2.new(0,0,0,44)
sidebar.BackgroundColor3=Color3.fromRGB(20,20,20)
sidebar.BorderSizePixel=0
sidebar.Parent=mf

local sbc=Instance.new("UICorner")
sbc.CornerRadius=UDim.new(0,12)
sbc.Parent=sidebar

local sidebarLayout=Instance.new("UIListLayout")
sidebarLayout.Padding=UDim.new(0,6)
sidebarLayout.SortOrder=Enum.SortOrder.LayoutOrder
sidebarLayout.Parent=sidebar

local sidebarPad=Instance.new("UIPadding")
sidebarPad.PaddingTop=UDim.new(0,8)
sidebarPad.PaddingLeft=UDim.new(0,8)
sidebarPad.PaddingRight=UDim.new(0,8)
sidebarPad.PaddingBottom=UDim.new(0,8)
sidebarPad.Parent=sidebar

local content=Instance.new("Frame")
content.Size=UDim2.new(1,-170,1,-44)
content.Position=UDim2.new(0,170,0,44)
content.BackgroundTransparency=1
content.Parent=mf

local contentLayout=Instance.new("UIListLayout")
contentLayout.Padding=UDim.new(0,6)
contentLayout.SortOrder=Enum.SortOrder.LayoutOrder
contentLayout.Parent=content

local contentPad=Instance.new("UIPadding")
contentPad.PaddingTop=UDim.new(0,8)
contentPad.PaddingLeft=UDim.new(0,8)
contentPad.PaddingRight=UDim.new(0,8)
contentPad.PaddingBottom=UDim.new(0,36)
contentPad.Parent=content

local bottomHint=Instance.new("TextLabel")
bottomHint.Size=UDim2.new(1,0,0,26)
bottomHint.Position=UDim2.new(0,0,1,-28)
bottomHint.BackgroundColor3=Color3.fromRGB(20,20,20)
bottomHint.BorderSizePixel=0
bottomHint.Text="Ctrl İle Açılabilir"
bottomHint.TextColor3=Color3.fromRGB(130,180,255)
bottomHint.TextSize=12
bottomHint.Font=Enum.Font.GothamBold
bottomHint.Parent=mf
local bhc=Instance.new("UICorner")
bhc.CornerRadius=UDim.new(0,8)
bhc.Parent=bottomHint

local function setBtnState(b, isOn, onTxt, offTxt)
    if not b then return end
    if isOn then
        b.BackgroundColor3 = Color3.fromRGB(35, 160, 75)
        b.Text = onTxt
    else
        b.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
        b.Text = offTxt
    end
end

local function makeTab(txt,tabName,order)
    local b=Instance.new("TextButton")
    b.Size=UDim2.new(1,0,0,40)
    b.BackgroundColor3=Color3.fromRGB(35,35,35)
    b.TextColor3=Color3.fromRGB(230,230,230)
    b.Text=txt
    b.TextSize=13
    b.Font=Enum.Font.GothamBold
    b.BorderSizePixel=0
    b.LayoutOrder=order
    b.Parent=sidebar
    local c=Instance.new("UICorner")
    c.CornerRadius=UDim.new(0,8)
    c.Parent=b
    local st=Instance.new("UIStroke")
    st.Color=Color3.fromRGB(70,70,70)
    st.Thickness=1
    st.Parent=b
    b.MouseButton1Click:Connect(function()
        currentTab=tabName
        for _,child in ipairs(content:GetChildren()) do
            if child:IsA("TextButton") or child:IsA("TextLabel") then
                child.Visible=(child:GetAttribute("Tab")==tabName)
            end
        end
        for _,child in ipairs(sidebar:GetChildren()) do
            if child:IsA("TextButton") then
                child.BackgroundColor3=Color3.fromRGB(35,35,35)
            end
        end
        b.BackgroundColor3=Color3.fromRGB(40,90,160)
    end)
    return b
end

local function btn(txt,tabName,cb)
    local b=Instance.new("TextButton")
    b.Size=UDim2.new(1,0,0,38)
    b.BackgroundColor3=Color3.fromRGB(35,35,35)
    b.TextColor3=Color3.fromRGB(230,230,230)
    b.Text=txt
    b.TextSize=14
    b.Font=Enum.Font.GothamBold
    b.BorderSizePixel=0
    b.LayoutOrder=1
    b.Parent=content
    b:SetAttribute("Tab",tabName)
    local c=Instance.new("UICorner")
    c.CornerRadius=UDim.new(0,8)
    c.Parent=b
    local st=Instance.new("UIStroke")
    st.Color=Color3.fromRGB(70,70,70)
    st.Thickness=1
    st.Parent=b
    b.MouseButton1Click:Connect(cb)
    return b
end

local function label(txt,tabName)
    local l=Instance.new("TextLabel")
    l.Size=UDim2.new(1,0,0,24)
    l.BackgroundTransparency=1
    l.Text=txt
    l.TextColor3=Color3.fromRGB(150,200,255)
    l.TextSize=13
    l.Font=Enum.Font.Gotham
    l.Parent=content
    l:SetAttribute("Tab",tabName)
    return l
end

local function applyWS()
    local ch=plr.Character
    if ch then
        local h=ch:FindFirstChildOfClass("Humanoid")
        if h then h.WalkSpeed=WS end
    end
end

local function addESP(ch)
    if esp[ch] then return end
    local h=Instance.new("Highlight")
    h.Name="CheatESP"
    h.FillColor=Color3.fromRGB(255,50,50)
    h.OutlineColor=Color3.fromRGB(255,255,255)
    h.FillTransparency=0.5
    h.Parent=ch
    esp[ch]=h
end

local function remESP(ch)
    if esp[ch] then esp[ch]:Destroy(); esp[ch]=nil end
end

local function closest()
    local c=cam.ViewportSize/2
    local best,bd=nil,AF
    for _,p in ipairs(P:GetPlayers()) do
        if p~=plr and p.Character then
            local h=p.Character:FindFirstChild("Head")
            if h then
                local sp,v=cam:WorldToViewportPoint(h.Position)
                if v then
                    local d=(Vector2.new(sp.X,sp.Y)-c).Magnitude
                    if d<bd then bd=d; best=h end
                end
            end
        end
    end
    return best
end

function stopFly()
    F=false
    if fc then fc:Disconnect(); fc=nil end
    if fv then fv:Destroy(); fv=nil end
    if fg then fg:Destroy(); fg=nil end
    local ch=plr.Character
    if ch then
        local h=ch:FindFirstChildOfClass("Humanoid")
        if h then h.PlatformStand=false end
    end
end

function startFly()
    local ch=plr.Character
    if not ch then return end
    local h=ch:FindFirstChildOfClass("Humanoid")
    local r=ch:FindFirstChild("HumanoidRootPart")
    if not h or not r then return end
    F=true
    h.PlatformStand=true
    fv=Instance.new("BodyVelocity")
    fv.MaxForce=Vector3.new(9e9,9e9,9e9)
    fv.Velocity=Vector3.zero
    fv.Parent=r
    fg=Instance.new("BodyGyro")
    fg.MaxTorque=Vector3.new(9e9,9e9,9e9)
    fg.P=9e4
    fg.Parent=r
    fc=RS.RenderStepped:Connect(function()
        if not F or not r.Parent then return end
        local c=workspace.CurrentCamera
        fg.CFrame=c.CFrame
        local d=Vector3.zero
        if UIS:IsKeyDown(Enum.KeyCode.W) then d+=c.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.S) then d-=c.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.A) then d-=c.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.D) then d+=c.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then d+=Vector3.new(0,1,0) end
        if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then d-=Vector3.new(0,1,0) end
        fv.Velocity=d.Magnitude>0 and d.Unit*FS or Vector3.zero
    end)
end

local function findWall(r)
    local rp=RaycastParams.new()
    rp.FilterType=Enum.RaycastFilterType.Exclude
    rp.FilterDescendantsInstances={plr.Character}
    for _,d in ipairs({r.CFrame.LookVector,-r.CFrame.LookVector,r.CFrame.RightVector,-r.CFrame.RightVector}) do
        local res=workspace:Raycast(r.Position,d*5,rp)
        if res and math.abs(res.Normal.Y)<0.5 then return res.Normal end
    end
    return nil
end

function stopClimb()
    C=false
    if cc then cc:Disconnect(); cc=nil end
    if cv then cv:Destroy(); cv=nil end
    if cg then cg:Destroy(); cg=nil end
    if ct then ct:Stop(); ct=nil end
    local ch=plr.Character
    if ch then
        local h=ch:FindFirstChildOfClass("Humanoid")
        if h then h.PlatformStand=false end
    end
end

function startClimb()
    local ch=plr.Character
    if not ch then return end
    local h=ch:FindFirstChildOfClass("Humanoid")
    local r=ch:FindFirstChild("HumanoidRootPart")
    if not h or not r then return end
    if not findWall(r) then return end
    C=true
    h.PlatformStand=true
    local an=h:FindFirstChildOfClass("Animator")
    if an then
        for _,tr in ipairs(an:GetPlayingAnimationTracks()) do tr:Stop() end
        local a=Instance.new("Animation")
        a.AnimationId="rbxassetid://507767714"
        ct=an:LoadAnimation(a)
        ct.Looped=true
        ct.Priority=Enum.AnimationPriority.Action
        ct:Play()
    end
    cv=Instance.new("BodyVelocity")
    cv.MaxForce=Vector3.new(9e9,9e9,9e9)
    cv.Velocity=Vector3.zero
    cv.Parent=r
    cg=Instance.new("BodyGyro")
    cg.MaxTorque=Vector3.new(9e9,9e9,9e9)
    cg.P=9e4
    cg.Parent=r
    cc=RS.RenderStepped:Connect(function()
        if not C or not r.Parent then return end
        local c=workspace.CurrentCamera
        cg.CFrame=c.CFrame
        local d=Vector3.zero
        if UIS:IsKeyDown(Enum.KeyCode.W) then d+=Vector3.new(0,1,0) end
        if UIS:IsKeyDown(Enum.KeyCode.S) then d-=Vector3.new(0,1,0) end
        if UIS:IsKeyDown(Enum.KeyCode.A) then d-=c.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.D) then d+=c.CFrame.RightVector end
        cv.Velocity=d.Magnitude>0 and d.Unit*CS or Vector3.zero
        if not findWall(r) then stopClimb(); if cBtn then setBtnState(cBtn,false,"Tırman: ON","Tırman: OFF") end end
    end)
end

local function setBoost(s)
    boostOn=s
    if s then
        if boostC then return end
        boostC=RS.Heartbeat:Connect(function()
            local ch=plr.Character
            if not ch then return end
            local h=ch:FindFirstChildOfClass("Humanoid")
            local r=ch:FindFirstChild("HumanoidRootPart")
            if not h or not r then return end
            local md=h.MoveDirection
            if md.Magnitude>0 then
                r.AssemblyLinearVelocity=Vector3.new(md.X*WS*boostMul,r.AssemblyLinearVelocity.Y,md.Z*WS*boostMul)
            end
        end)
    else
        if boostC then boostC:Disconnect(); boostC=nil end
        applyWS()
    end
end

local function setInfJump(s)
    infJumpOn=s
    if s then
        if infJumpC then return end
        infJumpC=UIS.JumpRequest:Connect(function()
            local ch=plr.Character
            if ch then
                local h=ch:FindFirstChildOfClass("Humanoid")
                if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
            end
        end)
    else
        if infJumpC then infJumpC:Disconnect(); infJumpC=nil end
    end
end

local wsL, fsL

local function openSpeed()
    if sGui and sGui.Parent then sGui:Destroy(); sGui=nil; return end
    sGui=Instance.new("ScreenGui")
    sGui.Name="BrainrotSpeedGui"
    sGui.ResetOnSpawn=false
    sGui.Parent=pg
    local f=Instance.new("Frame")
    f.Size=UDim2.new(0,300,0,260)
    f.Position=UDim2.new(0,680,0,80)
    f.BackgroundColor3=Color3.fromRGB(15,15,15)
    f.BorderSizePixel=0
    f.Active=true
    f.Draggable=true
    f.Parent=sGui
    local c=Instance.new("UICorner")
    c.CornerRadius=UDim.new(0,12)
    c.Parent=f
    local st=Instance.new("UIStroke")
    st.Color=Color3.fromRGB(60,60,60)
    st.Thickness=1
    st.Parent=f
    local t=Instance.new("TextLabel")
    t.Size=UDim2.new(1,-16,0,32)
    t.Position=UDim2.new(0,8,0,8)
    t.BackgroundTransparency=1
    t.Text="Hız Menüsü"
    t.TextColor3=Color3.fromRGB(100,180,255)
    t.TextSize=17
    t.Font=Enum.Font.GothamBold
    t.Parent=f
    local function mk(txt,y,cb)
        local b=Instance.new("TextButton")
        b.Size=UDim2.new(1,-16,0,34)
        b.Position=UDim2.new(0,8,0,y)
        b.BackgroundColor3=Color3.fromRGB(35,35,35)
        b.TextColor3=Color3.fromRGB(230,230,230)
        b.Text=txt
        b.TextSize=13
        b.Font=Enum.Font.GothamBold
        b.BorderSizePixel=0
        b.Parent=f
        local cc2=Instance.new("UICorner")
        cc2.CornerRadius=UDim.new(0,8)
        cc2.Parent=b
        local st2=Instance.new("UIStroke")
        st2.Color=Color3.fromRGB(70,70,70)
        st2.Thickness=1
        st2.Parent=b
        b.MouseButton1Click:Connect(cb)
        return b
    end
    sBoostBtn=mk("Hız Artırma: OFF",44,function()
        setBoost(not boostOn)
        setBtnState(sBoostBtn,boostOn,"Hız Artırma: ON","Hız Artırma: OFF")
    end)
    sJumpBtn=mk("Sonsuz Zıplama: OFF",82,function()
        setInfJump(not infJumpOn)
        setBtnState(sJumpBtn,infJumpOn,"Sonsuz Zıplama: ON","Sonsuz Zıplama: OFF")
    end)
    mk("Yürüme Hızı Artır (+4)",120,function()
        WS=math.min(200,WS+4)
        if wsL then wsL.Text="Yürüme Hızı: "..WS end
        applyWS()
    end)
    mk("Yürüme Hızı Azalt (-4)",158,function()
        WS=math.max(8,WS-4)
        if wsL then wsL.Text="Yürüme Hızı: "..WS end
        applyWS()
    end)
    mk("Uçuş Hızı Artır (+10)",196,function()
        FS=math.min(200,FS+10)
        if fsL then fsL.Text="Uçuş Hızı: "..FS end
    end)
    mk("Uçuş Hızı Azalt (-10)",228,function()
        FS=math.max(10,FS-10)
        if fsL then fsL.Text="Uçuş Hızı: "..FS end
    end)
end

local function openFlyMenu()
    if flyGui and flyGui.Parent then flyGui:Destroy(); flyGui=nil; return end
    flyGui=Instance.new("ScreenGui")
    flyGui.Name="FlyMenuGui"
    flyGui.ResetOnSpawn=false
    flyGui.Parent=pg
    local f=Instance.new("Frame")
    f.Size=UDim2.new(0,260,0,160)
    f.Position=UDim2.new(0,680,0,100)
    f.BackgroundColor3=Color3.fromRGB(15,15,15)
    f.BorderSizePixel=0
    f.Active=true
    f.Draggable=true
    f.Parent=flyGui
    local c=Instance.new("UICorner")
    c.CornerRadius=UDim.new(0,12)
    c.Parent=f
    local st=Instance.new("UIStroke")
    st.Color=Color3.fromRGB(60,60,60)
    st.Thickness=1
    st.Parent=f
    local t=Instance.new("TextLabel")
    t.Size=UDim2.new(1,-16,0,30)
    t.Position=UDim2.new(0,8,0,6)
    t.BackgroundTransparency=1
    t.Text="Uçuş Menüsü"
    t.TextColor3=Color3.fromRGB(100,180,255)
    t.TextSize=16
    t.Font=Enum.Font.GothamBold
    t.Parent=f
    local spL=Instance.new("TextLabel")
    spL.Size=UDim2.new(1,-16,0,22)
    spL.Position=UDim2.new(0,8,0,40)
    spL.BackgroundTransparency=1
    spL.Text="Hız: "..FS
    spL.TextColor3=Color3.fromRGB(150,200,255)
    spL.TextSize=13
    spL.Font=Enum.Font.Gotham
    spL.Parent=f
    local fBtn=Instance.new("TextButton")
    fBtn.Size=UDim2.new(0.55,-8,0,30)
    fBtn.Position=UDim2.new(0,8,0,68)
    fBtn.BackgroundColor3=Color3.fromRGB(35,35,35)
    fBtn.TextColor3=Color3.fromRGB(230,230,230)
    fBtn.Text="Uç"
    fBtn.TextSize=14
    fBtn.Font=Enum.Font.GothamBold
    fBtn.BorderSizePixel=0
    fBtn.Parent=f
    local fbc=Instance.new("UICorner")
    fbc.CornerRadius=UDim.new(0,8)
    fbc.Parent=fBtn
    local minB=Instance.new("TextButton")
    minB.Size=UDim2.new(0.2,-4,0,30)
    minB.Position=UDim2.new(0.55,0,0,68)
    minB.BackgroundColor3=Color3.fromRGB(35,35,35)
    minB.TextColor3=Color3.fromRGB(230,230,230)
    minB.Text="-"
    minB.TextSize=18
    minB.Font=Enum.Font.GothamBold
    minB.BorderSizePixel=0
    minB.Parent=f
    local mbc2=Instance.new("UICorner")
    mbc2.CornerRadius=UDim.new(0,8)
    mbc2.Parent=minB
    local plusB=Instance.new("TextButton")
    plusB.Size=UDim2.new(0.2,-4,0,30)
    plusB.Position=UDim2.new(0.76,0,0,68)
    plusB.BackgroundColor3=Color3.fromRGB(35,35,35)
    plusB.TextColor3=Color3.fromRGB(230,230,230)
    plusB.Text="+"
    plusB.TextSize=18
    plusB.Font=Enum.Font.GothamBold
    plusB.BorderSizePixel=0
    plusB.Parent=f
    local pbc=Instance.new("UICorner")
    pbc.CornerRadius=UDim.new(0,8)
    pbc.Parent=plusB
    fBtn.MouseButton1Click:Connect(function()
        if F then
            stopFly()
            setBtnState(fBtn,false,"Durdur","Uç")
        else
            startFly()
            setBtnState(fBtn,true,"Durdur","Uç")
        end
    end)
    minB.MouseButton1Click:Connect(function()
        FS=math.max(10,FS-10)
        spL.Text="Hız: "..FS
    end)
    plusB.MouseButton1Click:Connect(function()
        FS=math.min(200,FS+10)
        spL.Text="Hız: "..FS
    end)
end

local function openAimbotMenu()
    if aimbotGui and aimbotGui.Parent then aimbotGui:Destroy(); aimbotGui=nil; aimbotToggleBtn=nil; return end
    aimbotGui=Instance.new("ScreenGui")
    aimbotGui.Name="AimbotMenuGui"
    aimbotGui.ResetOnSpawn=false
    aimbotGui.Parent=pg
    local f=Instance.new("Frame")
    f.Size=UDim2.new(0,260,0,160)
    f.Position=UDim2.new(0,680,0,280)
    f.BackgroundColor3=Color3.fromRGB(15,15,15)
    f.BorderSizePixel=0
    f.Active=true
    f.Draggable=true
    f.Parent=aimbotGui
    local c=Instance.new("UICorner")
    c.CornerRadius=UDim.new(0,12)
    c.Parent=f
    local st=Instance.new("UIStroke")
    st.Color=Color3.fromRGB(60,60,60)
    st.Thickness=1
    st.Parent=f
    local t=Instance.new("TextLabel")
    t.Size=UDim2.new(1,-16,0,30)
    t.Position=UDim2.new(0,8,0,6)
    t.BackgroundTransparency=1
    t.Text="Aimbot Menüsü (V)"
    t.TextColor3=Color3.fromRGB(100,180,255)
    t.TextSize=16
    t.Font=Enum.Font.GothamBold
    t.Parent=f
    local fovL=Instance.new("TextLabel")
    fovL.Size=UDim2.new(1,-16,0,22)
    fovL.Position=UDim2.new(0,8,0,40)
    fovL.BackgroundTransparency=1
    fovL.Text="FOV: "..AF
    fovL.TextColor3=Color3.fromRGB(150,200,255)
    fovL.TextSize=13
    fovL.Font=Enum.Font.Gotham
    fovL.Parent=f
    local ab=Instance.new("TextButton")
    ab.Size=UDim2.new(0.55,-8,0,30)
    ab.Position=UDim2.new(0,8,0,68)
    ab.BackgroundColor3=Color3.fromRGB(35,35,35)
    ab.TextColor3=Color3.fromRGB(230,230,230)
    ab.Text="Aimbot: OFF"
    ab.TextSize=14
    ab.Font=Enum.Font.GothamBold
    ab.BorderSizePixel=0
    ab.Parent=f
    local abc=Instance.new("UICorner")
    abc.CornerRadius=UDim.new(0,8)
    abc.Parent=ab
    local minB=Instance.new("TextButton")
    minB.Size=UDim2.new(0.2,-4,0,30)
    minB.Position=UDim2.new(0.55,0,0,68)
    minB.BackgroundColor3=Color3.fromRGB(35,35,35)
    minB.TextColor3=Color3.fromRGB(230,230,230)
    minB.Text="-"
    minB.TextSize=18
    minB.Font=Enum.Font.GothamBold
    minB.BorderSizePixel=0
    minB.Parent=f
    local mbc2=Instance.new("UICorner")
    mbc2.CornerRadius=UDim.new(0,8)
    mbc2.Parent=minB
    local plusB=Instance.new("TextButton")
    plusB.Size=UDim2.new(0.2,-4,0,30)
    plusB.Position=UDim2.new(0.76,0,0,68)
    plusB.BackgroundColor3=Color3.fromRGB(35,35,35)
    plusB.TextColor3=Color3.fromRGB(230,230,230)
    plusB.Text="+"
    plusB.TextSize=18
    plusB.Font=Enum.Font.GothamBold
    plusB.BorderSizePixel=0
    plusB.Parent=f
    local pbc=Instance.new("UICorner")
    pbc.CornerRadius=UDim.new(0,8)
    pbc.Parent=plusB
    ab.MouseButton1Click:Connect(function()
        A=not A
        setBtnState(ab,A,"Aimbot: ON","Aimbot: OFF")
    end)
    minB.MouseButton1Click:Connect(function()
        AF=math.max(50,AF-10)
        fovL.Text="FOV: "..AF
    end)
    plusB.MouseButton1Click:Connect(function()
        AF=math.min(500,AF+10)
        fovL.Text="FOV: "..AF
    end)
    aimbotToggleBtn=ab
end

local function openESPMenu()
    if espGui and espGui.Parent then espGui:Destroy(); espGui=nil; espToggleBtn=nil; return end
    espGui=Instance.new("ScreenGui")
    espGui.Name="ESPMenuGui"
    espGui.ResetOnSpawn=false
    espGui.Parent=pg
    local f=Instance.new("Frame")
    f.Size=UDim2.new(0,260,0,100)
    f.Position=UDim2.new(0,680,0,460)
    f.BackgroundColor3=Color3.fromRGB(15,15,15)
    f.BorderSizePixel=0
    f.Active=true
    f.Draggable=true
    f.Parent=espGui
    local c=Instance.new("UICorner")
    c.CornerRadius=UDim.new(0,12)
    c.Parent=f
    local st=Instance.new("UIStroke")
    st.Color=Color3.fromRGB(60,60,60)
    st.Thickness=1
    st.Parent=f
    local t=Instance.new("TextLabel")
    t.Size=UDim2.new(1,-16,0,30)
    t.Position=UDim2.new(0,8,0,6)
    t.BackgroundTransparency=1
    t.Text="ESP Menüsü (T)"
    t.TextColor3=Color3.fromRGB(100,180,255)
    t.TextSize=16
    t.Font=Enum.Font.GothamBold
    t.Parent=f
    local eb=Instance.new("TextButton")
    eb.Size=UDim2.new(1,-16,0,30)
    eb.Position=UDim2.new(0,8,0,44)
    eb.BackgroundColor3=Color3.fromRGB(35,35,35)
    eb.TextColor3=Color3.fromRGB(230,230,230)
    eb.Text="ESP: OFF"
    eb.TextSize=14
    eb.Font=Enum.Font.GothamBold
    eb.BorderSizePixel=0
    eb.Parent=f
    local ebc=Instance.new("UICorner")
    ebc.CornerRadius=UDim.new(0,8)
    ebc.Parent=eb
    eb.MouseButton1Click:Connect(function()
        E=not E
        setBtnState(eb,E,"ESP: ON","ESP: OFF")
    end)
    espToggleBtn=eb
end

makeTab("Scriptler","scripts",1)
makeTab("Huss Phonk","phonk",2)
makeTab("Lumber Tycoon 2","lt2",3)
makeTab("Build a Boat","babft",4)

minBtn.MouseButton1Click:Connect(function()
    minimized=not minimized
    if minimized then
        mf.Size=UDim2.new(0,640,0,44)
        sidebar.Visible=false
        content.Visible=false
        bottomHint.Visible=false
        minBtn.Text="+"
    else
        mf.Size=UDim2.new(0,640,0,720)
        sidebar.Visible=true
        content.Visible=true
        bottomHint.Visible=true
        minBtn.Text="−"
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    sg.Enabled=not sg.Enabled
end)

local aBtn=btn("Aimbot","scripts",function() openAimbotMenu() end)
local eBtn=btn("ESP","scripts",function() openESPMenu() end)
local fBtn=btn("Uç","scripts",function() openFlyMenu() end)

local cBtn=btn("Tırman: OFF","scripts",function()
    if C then
        stopClimb()
        setBtnState(cBtn,false,"Tırman: ON","Tırman: OFF")
    else
        startClimb()
        if C then
            setBtnState(cBtn,true,"Tırman: ON","Tırman: OFF")
        end
    end
end)

local zBtn=btn("Infinite Zoom: OFF","scripts",function()
    Z=not Z
    if Z then
        plr.CameraMaxZoomDistance=math.huge
        plr.CameraMinZoomDistance=0
    else
        plr.CameraMaxZoomDistance=100
        plr.CameraMinZoomDistance=0.5
    end
    setBtnState(zBtn,Z,"Infinite Zoom: ON","Infinite Zoom: OFF")
end)

local fbBtn=btn("Fullbright: OFF","scripts",function()
    if not _G.FBExecuted then
        _G.FBExecuted = true
        _G.FBEnabled = false
        _G.NormalLighting = {
            Brightness = L.Brightness,
            ClockTime = L.ClockTime,
            FogEnd = L.FogEnd,
            GlobalShadows = L.GlobalShadows,
            Ambient = L.Ambient
        }
        L:GetPropertyChangedSignal("Brightness"):Connect(function()
            if L.Brightness ~= 1 and L.Brightness ~= _G.NormalLighting.Brightness then
                _G.NormalLighting.Brightness = L.Brightness
                if _G.FBEnabled then L.Brightness = 1 end
            end
        end)
        L:GetPropertyChangedSignal("ClockTime"):Connect(function()
            if L.ClockTime ~= 12 and L.ClockTime ~= _G.NormalLighting.ClockTime then
                _G.NormalLighting.ClockTime = L.ClockTime
                if _G.FBEnabled then L.ClockTime = 12 end
            end
        end)
        L:GetPropertyChangedSignal("FogEnd"):Connect(function()
            if L.FogEnd ~= 786543 and L.FogEnd ~= _G.NormalLighting.FogEnd then
                _G.NormalLighting.FogEnd = L.FogEnd
                if _G.FBEnabled then L.FogEnd = 786543 end
            end
        end)
        L:GetPropertyChangedSignal("GlobalShadows"):Connect(function()
            if L.GlobalShadows ~= false and L.GlobalShadows ~= _G.NormalLighting.GlobalShadows then
                _G.NormalLighting.GlobalShadows = L.GlobalShadows
                if _G.FBEnabled then L.GlobalShadows = false end
            end
        end)
        L:GetPropertyChangedSignal("Ambient"):Connect(function()
            if L.Ambient ~= Color3.fromRGB(178,178,178) and L.Ambient ~= _G.NormalLighting.Ambient then
                _G.NormalLighting.Ambient = L.Ambient
                if _G.FBEnabled then L.Ambient = Color3.fromRGB(178,178,178) end
            end
        end)
    end

    FB=not FB
    _G.FBEnabled=FB
    if FB then
        L.Brightness = 1
        L.ClockTime = 12
        L.FogEnd = 786543
        L.GlobalShadows = false
        L.Ambient = Color3.fromRGB(178,178,178)
    else
        L.Brightness = _G.NormalLighting.Brightness
        L.ClockTime = _G.NormalLighting.ClockTime
        L.FogEnd = _G.NormalLighting.FogEnd
        L.GlobalShadows = _G.NormalLighting.GlobalShadows
        L.Ambient = _G.NormalLighting.Ambient
    end
    setBtnState(fbBtn,FB,"Fullbright: ON","Fullbright: OFF")
end)

btn("Infinite Yield","scripts",function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
end)

btn("Hız Menüsü Aç","scripts",function() openSpeed() end)

wsL=label("Yürüme Hızı: "..WS,"scripts")
fsL=label("Uçuş Hızı: "..FS,"scripts")
label("V: Aimbot | T: ESP","scripts")

-- ===== LT2 =====
lt2SpeedBtn=btn("LT2 Hız + Zıplama: OFF","lt2",function()
    LT2Speed=not LT2Speed
    local ch=plr.Character
    if ch then
        local h=ch:FindFirstChildOfClass("Humanoid")
        if h then
            if LT2Speed then h.WalkSpeed=65; h.JumpPower=90; h.UseJumpPower=true
            else h.WalkSpeed=WS; h.JumpPower=50 end
        end
    end
    setBtnState(lt2SpeedBtn,LT2Speed,"LT2 Hız + Zıplama: ON","LT2 Hız + Zıplama: OFF")
end)

lt2ChopBtn=btn("LT2 Testere/Balta Hızı: OFF","lt2",function()
    LT2Chop=not LT2Chop
    setBtnState(lt2ChopBtn,LT2Chop,"LT2 Testere/Balta Hızı: ON","LT2 Testere/Balta Hızı: OFF")
end)

lt2AutoBtn=btn("LT2 Otomatik Kesme: OFF","lt2",function()
    LT2AutoCut=not LT2AutoCut
    setBtnState(lt2AutoBtn,LT2AutoCut,"LT2 Otomatik Kesme: ON","LT2 Otomatik Kesme: OFF")
end)

btn("LT2 Base'e Işınlan (Güvenli)","lt2",function()
    local ch=plr.Character
    if not ch then return end
    local root=ch:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local charPos=root.Position
    local bestPart=nil
    local bestDist=math.huge
    for _,v in ipairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") then
            local n=v.Name:lower()
            if (n:find("myland") or n:find("mybase") or n:find("plot") or n:find("land") or n:find("base") or n:find("spawn")) and not n:find("lava") and not n:find("water") then
                if v.Position.Y > 0 then
                    local dist=(v.Position-charPos).Magnitude
                    if dist < bestDist then
                        bestDist=dist
                        bestPart=v
                    end
                end
            end
        end
    end
    if bestPart then
        root.CFrame=CFrame.new(bestPart.Position+Vector3.new(0,8,0))
    else
        local sp=workspace:FindFirstChildOfClass("SpawnLocation")
        if sp then root.CFrame=CFrame.new(sp.Position+Vector3.new(0,5,0)) end
    end
end)

btn("LT2 Lavdan Kurtar","lt2",function()
    local ch=plr.Character
    if not ch then return end
    local root=ch:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local sp=workspace:FindFirstChildOfClass("SpawnLocation")
    if sp then root.CFrame=CFrame.new(sp.Position+Vector3.new(0,5,0))
    else root.CFrame=CFrame.new(0,20,0) end
end)

label("LT2: Ağaç keserken Testere/Balta Hızı ve Otomatik Kesme açık olsun.","lt2")

-- ===== BABFT =====
btn("BoatHub Altın Farmı (Keyless)","babft",function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/robomohit/BoatHub/main/boathub.lua"))()
end)

btn("FalseScript Sandığa Uçuş (Keyless)","babft",function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/falselibrary/FalseScript/refs/heads/main/BabftFarm.lua"))()
end)

btn("warn_BuildABoat Farm + Görevler","babft",function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/ElChacra/warn_BuildABoat/main/warn_BuildABoat.lua"))()
end)

btn("Ultimate AutoFarm (Uçuş + Noclip)","babft",function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/scarabhub/buildaboatAutoFarm/refs/heads/main/main.lua"))()
end)

btn("AutoBuild - Yapı Dosyasını Yükle","babft",function()
    if babftAutoBuildActive then
        babftAutoBuildActive=false
        if babftAutoBuildConn then babftAutoBuildConn:Disconnect(); babftAutoBuildConn=nil end
        return
    end
    babftAutoBuildActive=true
    local buildUrl="https://raw.githubusercontent.com/ahmetartac51-svg/artac/main/build.json"
    local ok,data=pcall(function() return game:HttpGet(buildUrl) end)
    if not ok or not data then
        warn("Build dosyasi yuklenemedi!")
        babftAutoBuildActive=false
        return
    end
    local decoded=game:GetService("HttpService"):JSONDecode(data)
    if not decoded or not decoded.blocks then
        warn("Gecersiz build formati!")
        babftAutoBuildActive=false
        return
    end
    babftBuildData=decoded
    local ch=plr.Character
    local root=ch and ch:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local idx=0
    babftAutoBuildConn=RS.Heartbeat:Connect(function()
        if not babftAutoBuildActive or not babftBuildData then return end
        idx=idx+1
        if idx > #babftBuildData.blocks then
            babftAutoBuildActive=false
            if babftAutoBuildConn then babftAutoBuildConn:Disconnect(); babftAutoBuildConn=nil end
            return
        end
        local blk=babftBuildData.blocks[idx]
        if blk and blk.position then
            local pos=root.Position+Vector3.new(blk.position.x or 0, blk.position.y or 0, blk.position.z or 0)
        end
    end)
end)

btn("BABFT Anti-AFK","babft",function()
    local vu=game:GetService("VirtualUser")
    local conn
    conn=RS.Heartbeat:Connect(function()
        vu:CaptureController()
        vu:ClickButton2(Vector2.new())
    end)
    task.delay(1,function() conn:Disconnect() end)
end)

label("BABFT: Build dosyasi icin GitHub'a build.json yukle.","babft")

-- ===== HUSS PHONK (İKİ ŞARKI) =====
local phonkBtn=btn("▶ Start (Huss Phonk)", "phonk", function()
    phonkOn=not phonkOn
    if phonkOn then
        if phonkSound then phonkSound:Stop(); phonkSound:Destroy(); phonkSound=nil end
        phonkSound=Instance.new("Sound")
        phonkSound.SoundId=SONG_ID_1
        phonkSound.Volume=3
        phonkSound.Looped=true
        phonkSound.Parent=SoundService
        phonkSound:Play()
        setBtnState(phonkBtn,true,"■ Stop (Huss Phonk)","▶ Start (Huss Phonk)")
    else
        if phonkSound then phonkSound:Stop(); phonkSound:Destroy(); phonkSound=nil end
        setBtnState(phonkBtn,false,"■ Stop (Huss Phonk)","▶ Start (Huss Phonk)")
    end
end)

local song2Btn=btn("▶ Start (Yeni Şarkı)", "phonk", function()
    song2On=not song2On
    if song2On then
        if song2Sound then song2Sound:Stop(); song2Sound:Destroy(); song2Sound=nil end
        song2Sound=Instance.new("Sound")
        song2Sound.SoundId=SONG_ID_2
        song2Sound.Volume=3
        song2Sound.Looped=true
        song2Sound.Parent=SoundService
        song2Sound:Play()
        setBtnState(song2Btn,true,"■ Stop (Yeni Şarkı)","▶ Start (Yeni Şarkı)")
    else
        if song2Sound then song2Sound:Stop(); song2Sound:Destroy(); song2Sound=nil end
        setBtnState(song2Btn,false,"■ Stop (Yeni Şarkı)","▶ Start (Yeni Şarkı)")
    end
end)

label("İki şarkıdan birini başlatabilirsin. Tekrar basınca durur.","phonk")

-- ===== Varsayılan sekme ve görünürlük =====
for _,child in ipairs(content:GetChildren()) do
    if child:IsA("TextButton") or child:IsA("TextLabel") then
        child.Visible=(child:GetAttribute("Tab")=="scripts")
    end
end
for _,child in ipairs(sidebar:GetChildren()) do
    if child:IsA("TextButton") then
        if child.Text=="Scriptler" then
            child.BackgroundColor3=Color3.fromRGB(40,90,160)
        end
    end
end

RS.RenderStepped:Connect(function()
    if A then
        local h=closest()
        if h then
            cam.CFrame=cam.CFrame:Lerp(CFrame.lookAt(cam.CFrame.Position,h.Position),AS)
        end
    end
    for _,p in ipairs(P:GetPlayers()) do
        if p~=plr and p.Character then
            if E then addESP(p.Character) else remESP(p.Character) end
        end
    end
end)

UIS.InputBegan:Connect(function(i,gp)
    if gp then return end
    local k=i.KeyCode
    if k==Enum.KeyCode.LeftControl then
        sg.Enabled=not sg.Enabled
    elseif k==Enum.KeyCode.V then
        A=not A
        if aimbotToggleBtn then setBtnState(aimbotToggleBtn,A,"Aimbot: ON","Aimbot: OFF") end
    elseif k==Enum.KeyCode.T then
        E=not E
        if espToggleBtn then setBtnState(espToggleBtn,E,"ESP: ON","ESP: OFF") end
    elseif k==Enum.KeyCode.Y then
        setInfJump(not infJumpOn)
        if sJumpBtn then setBtnState(sJumpBtn,infJumpOn,"Sonsuz Zıplama: ON","Sonsuz Zıplama: OFF") end
    elseif k==Enum.KeyCode.U then
        setBoost(not boostOn)
        if sBoostBtn then setBtnState(sBoostBtn,boostOn,"Hız Artırma: ON","Hız Artırma: OFF") end
    end
end)

plr.CharacterAdded:Connect(function(ch)
    local h=ch:WaitForChild("Humanoid")
    h.WalkSpeed=WS
end)

applyWS()
