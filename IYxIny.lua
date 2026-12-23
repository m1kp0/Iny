--if IYxTW_Loaded then return end
if not game:IsLoaded() then game.Loaded:Wait() end
getgenv().IYxTW_Loaded = true

for _, UI in game.CoreGui:GetChildren() do
    if UI.Name ~= "IYxTW" then continue end
    UI:Destroy()
end

do
    local function missing(t, f, fallback)
        if type(f) == t then return f end
        return fallback
    end

    cloneref = missing("function", cloneref, function(...) return ... end)
    sethidden =  missing("function", sethiddenproperty or set_hidden_property or set_hidden_prop)
    gethidden =  missing("function", gethiddenproperty or get_hidden_property or get_hidden_prop)
    queueteleport =  missing("function", queue_on_teleport or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport))
    httprequest =  missing("function", request or http_request or (syn and syn.request) or (http and http.request) or (fluxus and fluxus.request))
    everyClipboard = missing("function", setclipboard or toclipboard or set_clipboard or (Clipboard and Clipboard.set))
    firetouchinterest = missing("function", firetouchinterest)
    waxwritefile, waxreadfile = writefile, readfile
    writefile = missing("function", waxwritefile) and function(file, data, safe)
        if safe == true then return pcall(waxwritefile, file, data) end
        waxwritefile(file, data)
    end
    readfile = missing("function", waxreadfile) and function(file, safe)
        if safe == true then return pcall(waxreadfile, file) end
        return waxreadfile(file)
    end
    isfile = missing("function", isfile, readfile and function(file)
        local success, result = pcall(function()
            return readfile(file)
        end)
        return success and result ~= nil and result ~= ""
    end)
    makefolder = missing("function", makefolder)
    isfolder = missing("function", isfolder)
    waxgetcustomasset = missing("function", getcustomasset or getsynasset)
    hookfunction = missing("function", hookfunction)
    hookmetamethod = missing("function", hookmetamethod)
    getnamecallmethod = missing("function", getnamecallmethod or get_namecall_method)
    checkcaller = missing("function", checkcaller, function() return false end)
    newcclosure = missing("function", newcclosure, function(f, ...) return f(...) end)
    getgc = missing("function", getgc or get_gc_objects)
    setthreadidentity = missing("function", setthreadidentity or (syn and syn.set_thread_identity) or syn_context_set or setthreadcontext)
    replicatesignal = missing("function", replicatesignal)
    getconnections = missing("function", getconnections or get_signal_cons)
end

local Serv = {
    Players = game:GetService("Players"), UserInputService = game:GetService("UserInputService"),
    TweenService = game:GetService("TweenService"), HttpService = game:GetService("HttpService"),
    ExperienceService = game:GetService("ExperienceService"), MarketplaceService = game:GetService("MarketplaceService"),
    RunService = game:GetService("RunService"), TeleportService = game:GetService("TeleportService"),
    StarterGui = game:GetService("StarterGui"), GuiService = game:GetService("GuiService"),
    Lighting = game:GetService("Lighting"), ContextActionService = game:GetService("ContextActionService"),
    ReplicatedStorage = game:GetService("ReplicatedStorage"), GroupService = game:GetService("GroupService"),
    PathfindingService = game:GetService("PathfindingService"), SoundService = game:GetService("SoundService"),
    Teams = game:GetService("Teams"), StarterPlayer = game:GetService("StarterPlayer"),
    InsertService = game:GetService("InsertService"), Chat = game:GetService("Chat"),
    ProximityPromptService = game:GetService("ProximityPromptService"), ContentProvider = game:GetService("ContentProvider"),
    Stats = game:GetService("Stats"), MaterialService = game:GetService("MaterialService"),
    AvatarEditorService = game:GetService("AvatarEditorService"), TextService = game:GetService("TextService"),
    TextChatService = game:GetService("TextChatService"), CaptureService = game:GetService("CaptureService"),
    VoiceChatService = game:GetService("VoiceChatService"), SocialService = game:GetService("SocialService"),
    PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui", 9e9), CoreGui = game.CoreGui
}; table.freeze(Serv); local Me = Serv.Players.LocalPlayer

local Locals = {
    PlaceId = game.PlaceId, JobId = game.JobId,
    Mouse = Me:GetMouse(),
    IsOnMobile = table.find({Enum.Platform.Android, Enum.Platform.IOS}, Serv.UserInputService:GetPlatform()),
    Cam = workspace.CurrentCamera,
    Char = nil, Root = nil, Head = nil, Torso = nil, Hum = nil,
}; task.spawn(function() while task.wait(.033) do
    Locals.Char = Me.Character or nil
    Locals.Root = Locals.Char and Locals.Char:FindFirstChild("HumanoidRootPart") or nil
    Locals.Head = Locals.Char and Locals.Char:FindFirstChild("Head") or nil
    Locals.Torso = Locals.Char and Locals.Char:FindFirstChild("Torso") or nil
    Locals.Hum = Locals.Char and Locals.Char:FindFirstChild("Humanoid") or nil
end end)

getgenv().IY = {
    Assets = {
        ["infiniteyield/assets/bindsandplugins.png"] = "rbxassetid://5147695474",
        ["infiniteyield/assets/close.png"] = "rbxassetid://5054663650",
        ["infiniteyield/assets/editaliases.png"] = "rbxassetid://5147488658",
        ["infiniteyield/assets/editkeybinds.png"] = "rbxassetid://129697930",
        ["infiniteyield/assets/edittheme.png"] = "rbxassetid://4911962991",
        ["infiniteyield/assets/editwaypoints.png"] = "rbxassetid://5147488592",
        ["infiniteyield/assets/imgstudiopluginlogo.png"] = "rbxassetid://4113050383",
        ["infiniteyield/assets/logo.png"] = "rbxassetid://1352543873",
        ["infiniteyield/assets/minimize.png"] = "rbxassetid://2406617031",
        ["infiniteyield/assets/pin.png"] = "rbxassetid://6234691350",
        ["infiniteyield/assets/reference.png"] = "rbxassetid://3523243755",
        ["infiniteyield/assets/settings.png"] = "rbxassetid://1204397029"
    },
    UI = {
        Backgrounds = {},
        Elements = {
            Noise = {},
            Vingette = {}
        },
    },
    Tgl = {},
    Val = {},
    Connections = {},
    Commands = {},
    CommandIndex = {},
    Funcs = {},
    Boolas = {
        True = { ["true"] = true, ["t"] = true, ["1"] = true, ["yes"] = true, ["y"] = true, ["on"] = true, ["enable"] = true, ["enabled"] = true },
        False = { ["false"] = true, ["f"] = true, ["0"] = true, ["no"] = true, ["n"] = true, ["off"] = true, ["disable"] = true, ["disabled"] = true }
    },
    Settings = {
        KeepIY = true
    },

    Name = "IYxTW",
    Version = "v1.0",
    Prefix = ";",

    PositionXMinus = 250,
    CommandsCounter = 0,

    CmdToClone = nil,
}

-- Funcs
    local function AddConnection(Signal: RBXScriptSignal, Function: (...any) -> (), Name: string?): RBXScriptConnection
        local Conn = Signal:Connect(Function)
        IY.Connections[Name ~= nil and Name or #IY.Connections+1] = Conn
        return Conn
    end

    local function RemoveConnection(Connection: string)
        if IY.Connections[Connection] ~= nil then
            IY.Connections[Connection]:Disconnect()
            IY.Connections[Connection] = nil
        end
    end

    local function CreateElement(Name: string, Props: table?, Children: { any }?): Instance
        local Element

        if Name == "RoundFrame" then
            Element = Instance.new("Frame")

            local UICorner = Instance.new("UICorner")
            UICorner.CornerRadius = UDim.new(0, 30)
            UICorner.Parent = Element
        elseif Name == "FakeFrame" then
            Element = Instance.new("Frame")
            Element.BackgroundTransparency = 1
        elseif Name == "Noise" then
            Element = Instance.new("ImageLabel")
            Element.Name = "Noise"
            Element.Size = UDim2.new(1, 0, 1, 0)
            Element.Image = "rbxassetid://9968344227"
            Element.ScaleType = Enum.ScaleType.Tile
            Element.TileSize = UDim2.new(0, 128, 0, 128)
            Element.BackgroundTransparency = 1
            Element.ImageTransparency = 0.8
            Element.ZIndex = -100

            local UICorner = Instance.new("UICorner")
            UICorner.CornerRadius = UDim.new(0, 30)
            UICorner.Parent = Element
        elseif Name == "Vingette" then
            Element = Instance.new("ImageLabel")
            Element.Name = "Vingette"
            Element.Size = UDim2.new(1, 0, 1, 0)
            Element.Image = "rbxassetid://4576475446"
            Element.BackgroundTransparency = 0.5
            Element.ImageTransparency = 0
            Element.ZIndex = -99

            local UICorner = Instance.new("UICorner")
            UICorner.CornerRadius = UDim.new(0, 30)
            UICorner.Parent = Element

            IY.UI.Elements.Noise[#IY.UI.Elements.Noise+1] = Element
            IY.UI.Elements.Vingette[#IY.UI.Elements.Vingette+1] = Element 
        elseif Name == "Stroke" then
            Element = Instance.new("UIStroke")

            Element.Color = Color3.fromRGB(0, 0, 0)
            Element.Thickness = 1
            Element.Transparency = 0.85
        elseif Name == "Corner" then
            local UICorner = Instance.new("UICorner")
            UICorner.CornerRadius = UDim.new(0, 30)
            return UICorner
        elseif Name == "BackgroundImage" then
            Element = Instance.new("ImageLabel")
            Element.Name = "BackgroundImage"
            Element.Size = UDim2.new(1, 0, 1, 0)
            Element.Image = ""
            Element.BackgroundTransparency = 1
            Element.ImageTransparency = 0
            Element.ZIndex = -200
            Element.ScaleType = Enum.ScaleType.Crop

            local UICorner = Instance.new("UICorner")
            UICorner.CornerRadius = UDim.new(0, 30)
            UICorner.Parent = Element

            IY.UI.Backgrounds[#IY.UI.Backgrounds+1] = Element
        else
            Element = Instance.new(Name)
        end

        for Prop, Value in Props or {} do Element[Prop] = Value end

        for _, Child in Children or {} do
            if type(Child) == "table" and Child.Instance then
                Child.Instance.Parent = Element
            elseif typeof(Child) == "Instance" then
                Child.Parent = Element
            end
        end

        return Element
    end

    local function SetChildren(Parent: Instance, Children: { Instance }): Instance
        for _, Child in Children do Child.Parent = Parent end
        return Parent
    end

    local function PlayTween(...): TweenBase
        local Parent, Info, Args = table.unpack({...})
        Info = TweenInfo.new(typeof(Info) == "table" and table.unpack(Info) or Info)
        
        local Tween = Serv.TweenService:Create(Parent, Info, Args); Tween:Play()
        return Tween
    end

    local function Round(Number: number, Factor: number): number
        if not Number then return 0 end
        Number = tonumber(Number)
        
        local Sign = Number >= 0 and 1 or -1
        local Result = math.floor(Number / Factor + 0.5 * Sign) * Factor

        if Result < 0 then
            Result = Result + Factor
        end

        if Factor < 1 then
            local Str = tostring(Factor)
            local Dot = Str:find("%.")
            Result = tonumber(string_format("%." .. (Dot and #Str - Dot or 0) .. "f", Result))
        end

        return Result
    end

    local function PlaySound(SoundId: string, Volume: number)
        local Sound = Instance.new("Sound", LocalPlayer:FindFirstChild("Backpack") and LocalPlayer.Backpack or nil)
        Sound.SoundId = tostring(SoundId):match("rbxassetid://") and tostring(SoundId) or "rbxassetid://"..tostring(SoundId)
        Sound.Volume = Volume
        Sound:Play()
    end

-- UI
    IY.CmdToClone = CreateElement("TextButton", {
        Name = "CmdToClone",
        Size = UDim2.new(1, 0, 0, 15),
        BackgroundTransparency = 1,
        Text = "",
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = Color3.fromRGB(240, 240, 240),
        Font = Enum.Font.GothamMedium,
        TextSize = 15,
        ZIndex = 10
    })

    IY.UI.ScreenGui = CreateElement("ScreenGui", { Name = "IYxTW", Parent = Serv.CoreGui })

    IY.UI.MainFrame = CreateElement("FakeFrame", {
        Parent = IY.UI.ScreenGui,
        Name = "MainFrameFake",
        Size = UDim2.new(0, 250, 0, 220),
        Position = UDim2.new(1, -250, 1, -30),
        ZIndex = 100
    }, {
        CreateElement("RoundFrame", {
            Name = "TopBar",
            Size = UDim2.new(1, -10, 0, 25),
            BackgroundTransparency = 0.4,
            BackgroundColor3 = Color3.fromRGB(20, 20, 20),
        }, {
            CreateElement("TextLabel", {
                Name = "Title",
                Size = UDim2.new(1, -20, 0, 23),
                Position = UDim2.new(0, 10, 0, 0),
                BackgroundTransparency = 1,
                TextColor3 = Color3.fromRGB(240, 240, 240),
                Font = Enum.Font.GothamMedium,
                TextStrokeTransparency = 1,
                TextSize = 18,
                Text = IY.Name,
                TextXAlignment = Enum.TextXAlignment.Left
            }),
            CreateElement("TextLabel", {
                Name = "Version",
                Size = UDim2.new(1, -20, 0, 25),
                Position = UDim2.new(0, 65, 0, 0),
                BackgroundTransparency = 1,
                TextColor3 = Color3.fromRGB(240, 240, 240),
                TextTransparency = 0.5,
                Font = Enum.Font.GothamMedium,
                TextStrokeTransparency = 1,
                TextSize = 15,
                Text = IY.Version,
                TextXAlignment = Enum.TextXAlignment.Left
            }),
            CreateElement("TextBox", {
                Name = "CommandsInput",
                Size = UDim2.new(1, -20, 0, 25),
                Position = UDim2.new(0, 10, 0, 20),
                BackgroundTransparency = 1,
                TextColor3 = Color3.fromRGB(240, 240, 240),
                TextSize = 15,
                Font = Enum.Font.GothamMedium,
                TextXAlignment = Enum.TextXAlignment.Left,
                PlaceholderText = "Command Bar ("..IY.Prefix..")",
                Text = "",
                ClearTextOnFocus = true
            }),
            CreateElement("TextButton", {
                Name = "SettingsButton",
                Size = UDim2.new(0, 25, 1, 0),
                Position = UDim2.new(1, -25, 0, 0),
                Text = "",
                BackgroundTransparency = 1,
                ZIndex = 10
            }, {
                CreateElement("ImageLabel", {
                    Name = "Image",
                    Size = UDim2.new(0, 20, 0, 20),
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 0, 0.5, 0),
                    ImageColor3 = Color3.fromRGB(240, 240, 240),
                    BackgroundTransparency = 1,
                    Image = isfile("infiniteyield/assets/settings.png") and getcustomasset("infiniteyield/assets/settings.png") or "rbxassetid://1204397029"
                })
            }),
            CreateElement("Noise"),
            CreateElement("Vingette"),
            CreateElement("BackgroundImage"),
            CreateElement("Stroke")
        }),
        CreateElement("RoundFrame", {
            Name = "Holder",
            Size = UDim2.new(1, -10, 1, 0),
            Position = UDim2.new(0, 0, 0, 30),
            BackgroundTransparency = 0.4,
            BackgroundColor3 = Color3.fromRGB(20, 20, 20),
            ClipsDescendants = true
        }, {
            CreateElement("Noise"),
            CreateElement("Vingette"),
            CreateElement("BackgroundImage"),
            CreateElement("Stroke")
        })
    })

    IY.UI.ScrollHolder = CreateElement("ScrollingFrame", {
        Name = "ScrollHolder",
        Size = UDim2.new(1, -20, 0, 10),
        Position = UDim2.new(0, 10, 0, 10),
        BackgroundTransparency = 1,
        ScrollBarThickness = 0,
        Parent = IY.UI.MainFrame.Holder,
        ClipsDescendants = false
    }, {
        CreateElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0, 5)
        })
    })

    do -- Load Config
        local FileName = "IYxTW_Config.json"
        local FileText = isfile(FileName) and readfile(FileName) or nil
        if FileText then IY.Settings = Serv.HttpService:JSONDecode(FileText) end
    end

-- Commands Funcs
    IY.Funcs.Notify = function(Title: string, Description: string, Duration: number)
        print(Title, Description, Duration)
    end

    IY.Funcs.AddCmd = function(Name: string, Aliases: { string? }?, Func: (...any) -> ())
        if type(Aliases) == "function" then
            Func = Aliases
            Aliases = {}
        end

        IY.CommandsCounter += 1
        local Command = {
            Name = Name:lower(),
            Aliases = Aliases or {},
            Func = Func,
        }

        IY.Commands[IY.CommandsCounter] = Command
        IY.CommandIndex[Command.Name] = Command
        for _, Alias in Command.Aliases or {} do IY.CommandIndex[Alias:lower()] = Command end

        local Button = IY.CmdToClone:Clone()
        Button.Name = "cmd_"..Command.Name
        Button.Text = Command.Name..((Aliases and #Aliases ~= 0) and " / "..table.concat(Aliases, " / ") or "")
        Button.LayoutOrder = IY.CommandsCounter
        Button.Parent = IY.UI.ScrollHolder
        Command.UI = Button

        AddConnection(Button.MouseButton1Up, function()
            IY.UI.MainFrame.TopBar.CommandsInput:CaptureFocus()
            Serv.RunService.Heartbeat:Wait()
            IY.UI.MainFrame.TopBar.CommandsInput.Text = Command.Name
        end)
    end

    IY.Funcs.ExecCmd = function(CmdStr: string)
        local Raw = CmdStr:gsub("^%s+", ""):gsub("%s+$", "")
        if Raw == "" then return end
        if Raw:sub(1, #IY.Prefix) == IY.Prefix then
            Raw = Raw:sub(#IY.Prefix + 1)
        end

        local Args = {}
        for Word in Raw:gmatch("%S+") do table.insert(Args, Word) end
        if #Args == 0 then return end

        local CmdName = table.remove(Args, 1):lower()
        local Command = IY.CommandIndex[CmdName]
        if not Command then return end

        local Success, Err = pcall(Command.Func, Args)
        if not Success then
            warn(("[IY] Command '%s' error: %s"):format(CmdName, tostring(Err)))
        end
    end

    IY.Funcs.ParseBoolean = function(Raw: string | number, Default: boolean): boolean
        Raw = tostring(Raw):lower()
        if IY.Boolas.True[Raw] then return true end
        if IY.Boolas.False[Raw] then return false end
        return Default or false
    end

    IY.Funcs.AutoSave = function()
        writefile("IYxTW_Config.json", Serv.HttpService:JSONEncode(IY.Settings))
    end; if not isfile("IYxTW_Config.json") then IY.Funcs.AutoSave() end

-- Commands Add
    IY.Funcs.AddCmd("print", { "text" }, function(Args)
        local Text = Args and table.concat(Args, " "); if not Text then return end
        print(Text)
    end)

    IY.Funcs.AddCmd("test", {}, function()
        print("a successful test")
    end)

    IY.Funcs.AddCmd("rejoin", { "rj" }, function(Args)
        local Data = nil
        if IY.Funcs.ParseBoolean(Args[1], true) == true then if Me.Character then
            Data = Me.Character:GetPivot()
            queueteleport([[
                local Ok, Data = pcall(function() return game:GetService("TeleportService"):GetLocalPlayerTeleportData() end)
                if Ok and typeof(Data) == "CFrame" then
                    local Players = game:GetService("Players")
                    local Me = Players.LocalPlayer

                    while not Me do
                        Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
                        Me = Players.LocalPlayer
                    end

                    local Character = Me.Character or Me.CharacterAdded:Wait()
                    Character:WaitForChild("HumanoidRootPart")

                    local Start = tick()
                    while (tick() - Start) <= 0.3 do
                        Character:PivotTo(Data)
                        task.wait()
                    end
                end
            ]])
        end end

        if #Serv.Players:GetPlayers() <= 1 then
            Me:Kick("\nRejoining...")
            task.wait(0.3)
            Serv.TeleportService:Teleport(Locals.PlaceId, Me, Data)
        else
            Serv.TeleportService:TeleportToPlaceInstance(Locals.PlaceId, Locals.JobId, Me, nil, Data)
        end
    end)

    IY.Funcs.AddCmd("infiniteyield", { "iy" }, function() loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))() end)
    IY.Funcs.AddCmd("dex", { "dex++" }, function() loadstring(game:HttpGet("https://github.com/AZYsGithub/DexPlusPlus/releases/latest/download/out.lua"))() end)
    IY.Funcs.AddCmd("moondex", { "mdex" }, function() loadstring(game:HttpGet("https://raw.githubusercontent.com/infyiff/backup/main/dex.lua"))() end)
    IY.Funcs.AddCmd("rspy", { "cobalt", "cspy" }, function() loadstring(game:HttpGet("https://gitlab.com/upio/cobalt/-/releases/permalink/latest/downloads/Cobalt.luau"))() end)
    IY.Funcs.AddCmd("sspy", { "simplespy" }, function() loadstring(game:HttpGet("https://raw.githubusercontent.com/infyiff/backup/main/SimpleSpyV3/main.lua"))() end)

    IY.Funcs.AddCmd("noclip", { "nc" }, function()
        RemoveConnection("NoclipConn")

        IY.Tgl.NoclipEn = true
        IY.Val.NoclipParts = {}

        local Query = ">>BasePart"
        local FloatPartName = "IYxTWFloat"

        AddConnection(Serv.RunService.Stepped, function()
            if not Locals.Char then return end
            if not IY.Tgl.NoclipEn then return end

            for _, Part in Locals.Char:QueryDescendants(Query) do
                if not (Part.CanCollide and Part.Name ~= FloatPartName) then return end
                Part.CanCollide = false
                IY.Val.NoclipParts[Part] = true
            end
        end, "NoclipConn")
    end)

    IY.Funcs.AddCmd("unnoclip", { "unnc", "clip" }, function()
        RemoveConnection("NoclipConn")

        IY.Tgl.NoclipEn = false

        for Part, _ in IY.Val.NoclipParts do if typeof(Part) == "Instance" and Part:IsA("BasePart") and Part.Parent then
            Part.CanCollide = true
        end end

        IY.Val.NoclipParts = {}
    end)

    IY.Funcs.AddCmd("keepiy", {}, function()
        IY.Settings.KeepIY = true
        IY.Funcs.AutoSave()
    end)

    IY.Funcs.AddCmd("unkeepiy", {}, function()
        IY.Settings.KeepIY = false
        IY.Funcs.AutoSave()
    end)



-- Commands Connections
    AddConnection(Me.OnTeleport, function()
        if IY.Settings.KeepIY then queueteleport("loadstring(game:HttpGet('https://gitlab.com/m1kp0/iyxtw.lua/-/raw/main/iyXtw.lua'))()") end
    end)

-- UI Work
    IY.Tgl.MouseOnIY = false
    IY.Tgl.CloseTimer = nil
    IY.Tgl.CloseDelay = 0.5

    IY.Funcs.CloseIY = function()
        if IY.Tgl.CloseTimer then
            task.cancel(IY.Tgl.CloseTimer)
            IY.Tgl.CloseTimer = nil
        end
        IY.Tgl.CloseTimer = task.delay(IY.Tgl.CloseDelay, function()
            IY.Tgl.CloseTimer = nil
            if IY.Tgl.MouseOnIY then return end
            if IY.UI.MainFrame.TopBar.CommandsInput.Text ~= "" then return end

            PlayTween(IY.UI.MainFrame, 0.3, { Position = UDim2.new(1, -IY.PositionXMinus, 1, -30) })
            PlayTween(IY.UI.MainFrame.Holder, 0.3, { Position = UDim2.new(0, 0, 0, 30) })
            PlayTween(IY.UI.MainFrame.TopBar, 0.3, { Size = UDim2.new(1, -10, 0, 25) })
        end)
    end

    IY.Funcs.OpenIY = function()
        PlayTween(IY.UI.MainFrame, 0.3, { Position = UDim2.new(1, -IY.PositionXMinus, 1, -220) })
        PlayTween(IY.UI.MainFrame.Holder, 0.3, { Position = UDim2.new(0, 0, 0, 55) })
        PlayTween(IY.UI.MainFrame.TopBar, 0.3, { Size = UDim2.new(1, -10, 0, 50) })
    end

    IY.Funcs.IndexContents = function(Search: string?)
        local Holder = IY.UI.ScrollHolder
        Search = Search and Search:lower() or ""

        for _, Cmd in IY.Commands do
            local Label = Cmd.UI
            if not Label then continue end

            if Search == "" then
                Label.Visible = true
            else
                local Match = Cmd.Name:find(Search, 1, true) ~= nil
                if not Match then
                    for _, Alias in Cmd.Aliases do
                        if Alias:lower():find(Search, 1, true) then
                            Match = true
                            break
                        end
                    end
                end
                Label.Visible = Match
            end
        end

        Holder.CanvasSize = UDim2.new(0, 0, 0, Holder.UIListLayout.AbsoluteContentSize.Y)
    end

    AddConnection(IY.UI.MainFrame.MouseEnter, function()
        IY.Tgl.MouseOnIY = true
        if IY.Tgl.CloseTimer then
            task.cancel(IY.Tgl.CloseTimer)
            IY.Tgl.CloseTimer = nil
        end
    end)

    AddConnection(IY.UI.MainFrame.MouseLeave, function()
        IY.Tgl.MouseOnIY = false
        IY.Funcs.CloseIY()
    end)

    AddConnection(IY.UI.MainFrame.TopBar.MouseEnter, function()
        IY.Tgl.MouseOnIY = true
        if IY.Tgl.CloseTimer then
            task.cancel(IY.Tgl.CloseTimer)
            IY.Tgl.CloseTimer = nil
        end

        IY.Funcs.OpenIY()
    end)

    AddConnection(IY.UI.MainFrame.TopBar.CommandsInput.Focused, function()
        IY.Funcs.OpenIY()
    end)

    AddConnection(IY.UI.ScrollHolder.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
        local UIListLayout = IY.UI.ScrollHolder.UIListLayout
        IY.UI.ScrollHolder.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y)
    end)

    AddConnection(IY.UI.MainFrame.TopBar.CommandsInput:GetPropertyChangedSignal("Text"), function()
        local Input = IY.UI.MainFrame.TopBar.CommandsInput.Text
        local Search = Input:sub(1, #IY.Prefix) == IY.Prefix and Input:sub(#IY.Prefix + 1) or Input
        IY.Funcs.IndexContents(Search)
        IY.Funcs.OpenIY()
    end)

    AddConnection(IY.UI.MainFrame.TopBar.CommandsInput.FocusLost, function(EnterPressed)
        local Input = IY.UI.MainFrame.TopBar.CommandsInput

        if EnterPressed and Input.Text ~= "" then 
            task.spawn(IY.Funcs.ExecCmd, Input.Text, Me) 
        end

        Input.Text = ""
        task.defer(IY.Funcs.CloseIY)
    end)

    AddConnection(Locals.Mouse.KeyDown, function(Key)
        if Key ~= IY.Prefix then return end

        Serv.RunService.Heartbeat:Wait()
        IY.UI.MainFrame.TopBar.CommandsInput:CaptureFocus()
    end)
