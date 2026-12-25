--[[
V∞ CYBER OWNER + KEY
Single-file Lua GUI for Delta on Android.
Owner UserId: 5077628685

IMPORTANT:
- This is a client-side GUI. It does not grant server/admin permissions.
- The demo key is local and can be read from this file; it is not secure.
- Use only in experiences where you have permission to modify gameplay.
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local LP = Players.LocalPlayer

local OWNER_ID = 5077628685
local DEMO_KEY = "VINF-CYBER-2026"
local FRIENDS = {
    -- Add a friend's UserId like this:
    -- [123456789] = true,
}

local isOwner = LP.UserId == OWNER_ID
local isFriend = FRIENDS[LP.UserId] == true

local function make(className, props, parent)
    local obj = Instance.new(className)
    for key, value in pairs(props) do
        obj[key] = value
    end
    obj.Parent = parent
    return obj
end

local guiParent
pcall(function()
    guiParent = game:GetService("CoreGui")
end)
if not guiParent then
    guiParent = LP:WaitForChild("PlayerGui")
end

local oldGui = guiParent:FindFirstChild("VInfinityCyber")
if oldGui then oldGui:Destroy() end

local gui = make("ScreenGui", {
    Name = "VInfinityCyber",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, guiParent)

local CYAN = Color3.fromRGB(0, 225, 255)
local DARK = Color3.fromRGB(7, 12, 22)
local PANEL = Color3.fromRGB(15, 25, 40)
local WHITE = Color3.fromRGB(230, 245, 255)
local RED = Color3.fromRGB(255, 90, 110)

local function rounded(obj, radius)
    make("UICorner", {CornerRadius = UDim.new(0, radius or 8)}, obj)
end

local function outline(obj, color)
    make("UIStroke", {Color = color or CYAN, Thickness = 1.2}, obj)
end

-- Access screen
local allowed = isOwner or isFriend
if not allowed then
    local gate = make("Frame", {
        Size = UDim2.fromOffset(300, 190),
        Position = UDim2.new(0.5, -150, 0.5, -95),
        BackgroundColor3 = DARK,
        BorderSizePixel = 0
    }, gui)
    rounded(gate, 14)
    outline(gate)

    make("TextLabel", {
        Size = UDim2.new(1, -20, 0, 42),
        Position = UDim2.fromOffset(10, 8),
        BackgroundTransparency = 1,
        Text = "V∞  CYBER ACCESS",
        TextColor3 = CYAN,
        TextSize = 20,
        Font = Enum.Font.GothamBold
    }, gate)

    local keyBox = make("TextBox", {
        Size = UDim2.new(1, -28, 0, 42),
        Position = UDim2.fromOffset(14, 62),
        BackgroundColor3 = PANEL,
        TextColor3 = WHITE,
        PlaceholderText = "Enter access key",
        PlaceholderColor3 = Color3.fromRGB(130, 155, 175),
        Text = "",
        TextSize = 14,
        Font = Enum.Font.Gotham,
        ClearTextOnFocus = false
    }, gate)
    rounded(keyBox, 8)

    local status = make("TextLabel", {
        Size = UDim2.new(1, -20, 0, 25),
        Position = UDim2.fromOffset(10, 145),
        BackgroundTransparency = 1,
        Text = "OWNER / FRIEND AUTO ACCESS",
        TextColor3 = CYAN,
        TextSize = 11,
        Font = Enum.Font.Gotham
    }, gate)

    local verify = make("TextButton", {
        Size = UDim2.new(1, -28, 0, 38),
        Position = UDim2.fromOffset(14, 105),
        BackgroundColor3 = Color3.fromRGB(0, 105, 140),
        Text = "VERIFY KEY",
        TextColor3 = WHITE,
        TextSize = 14,
        Font = Enum.Font.GothamBold
    }, gate)
    rounded(verify, 8)

    verify.Activated:Connect(function()
        if keyBox.Text == DEMO_KEY then
            allowed = true
            gate:Destroy()
        else
            status.Text = "INVALID KEY"
            status.TextColor3 = RED
        end
    end)

    repeat task.wait() until allowed or not gui.Parent
    if not allowed then return end
end

-- Main panel
local main = make("Frame", {
    Size = UDim2.fromOffset(320, 430),
    Position = UDim2.new(0.5, -160, 0.5, -215),
    BackgroundColor3 = DARK,
    BorderSizePixel = 0
}, gui)
rounded(main, 13)
outline(main)

local header = make("Frame", {
    Size = UDim2.new(1, 0, 0, 48),
    BackgroundColor3 = PANEL,
    BorderSizePixel = 0
}, main)
rounded(header, 13)

make("TextLabel", {
    Size = UDim2.new(1, -95, 1, 0),
    Position = UDim2.fromOffset(12, 0),
    BackgroundTransparency = 1,
    Text = "V∞  CYBER OWNER",
    TextColor3 = CYAN,
    TextSize = 17,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, header)

local minimize = make("TextButton", {
    Size = UDim2.fromOffset(34, 30),
    Position = UDim2.new(1, -42, 0, 9),
    BackgroundColor3 = DARK,
    Text = "—",
    TextColor3 = CYAN,
    TextSize = 20,
    Font = Enum.Font.GothamBold
}, header)
rounded(minimize, 7)

local body = make("ScrollingFrame", {
    Size = UDim2.new(1, -16, 1, -60),
    Position = UDim2.fromOffset(8, 54),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = CYAN,
    CanvasSize = UDim2.new(0, 0, 0, 0)
}, main)

local list = make("UIListLayout", {
    Padding = UDim.new(0, 7),
    SortOrder = Enum.SortOrder.LayoutOrder
}, body)

list:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    body.CanvasSize = UDim2.new(0, 0, 0, list.AbsoluteContentSize.Y + 12)
end)

local function section(text)
    make("TextLabel", {
        Size = UDim2.new(1, -5, 0, 25),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = CYAN,
        TextSize = 12,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    }, body)
end

local function addButton(text, callback)
    local button = make("TextButton", {
        Size = UDim2.new(1, -5, 0, 37),
        BackgroundColor3 = PANEL,
        Text = text,
        TextColor3 = WHITE,
        TextSize = 13,
        Font = Enum.Font.GothamSemibold,
        AutoButtonColor = true
    }, body)
    rounded(button, 8)
    outline(button, Color3.fromRGB(0, 90, 120))
    button.Activated:Connect(callback)
    return button
end

local function addNumber(labelText, defaultValue, callback)
    local row = make("Frame", {
        Size = UDim2.new(1, -5, 0, 40),
        BackgroundColor3 = PANEL,
        BorderSizePixel = 0
    }, body)
    rounded(row, 8)

    make("TextLabel", {
        Size = UDim2.new(0.57, 0, 1, 0),
        Position = UDim2.fromOffset(9, 0),
        BackgroundTransparency = 1,
        Text = labelText,
        TextColor3 = WHITE,
        TextSize = 12,
        Font = Enum.Font.Gotham
    }, row)

    local box = make("TextBox", {
        Size = UDim2.new(0.32, 0, 0, 28),
        Position = UDim2.new(0.64, 0, 0.5, -14),
        BackgroundColor3 = DARK,
        Text = tostring(defaultValue),
        TextColor3 = CYAN,
        TextSize = 13,
        Font = Enum.Font.GothamBold,
        ClearTextOnFocus = false
    }, row)
    rounded(box, 6)

    box.FocusLost:Connect(function()
        local number = tonumber(box.Text)
        if number then
            callback(number)
        else
            box.Text = tostring(defaultValue)
        end
    end)
end

local function getCharacter()
    local character = LP.Character
    if not character then return nil, nil, nil end
    return character,
        character:FindFirstChildOfClass("Humanoid"),
        character:FindFirstChild("HumanoidRootPart")
end

section("01  /  MOVEMENT")

addNumber("Walk Speed", 16, function(value)
    local _, humanoid = getCharacter()
    if humanoid then humanoid.WalkSpeed = math.clamp(value, 0, 150) end
end)

addNumber("Jump Power", 50, function(value)
    local _, humanoid = getCharacter()
    if humanoid then
        humanoid.UseJumpPower = true
        humanoid.JumpPower = math.clamp(value, 0, 250)
    end
end)

local infiniteJump = false
local jumpButton
jumpButton = addButton("INFINITE JUMP  :  OFF", function()
    infiniteJump = not infiniteJump
    jumpButton.Text = "INFINITE JUMP  :  " .. (infiniteJump and "ON" or "OFF")
end)

UIS.JumpRequest:Connect(function()
    if infiniteJump then
        local _, humanoid = getCharacter()
        if humanoid then humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

local noclip = false
local noclipButton
noclipButton = addButton("NOCLIP  :  OFF", function()
    noclip = not noclip
    noclipButton.Text = "NOCLIP  :  " .. (noclip and "ON" or "OFF")
end)

local noclipConnection = RunService.Stepped:Connect(function()
    if not noclip then return end
    local character = LP.Character
    if character then
        for _, part in ipairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

local fly = false
local flySpeed = 55
local flyButton
flyButton = addButton("FLY  :  OFF", function()
    fly = not fly
    flyButton.Text = "FLY  :  " .. (fly and "ON" or "OFF")
end)

local flyConnection = RunService.RenderStepped:Connect(function()
    if not fly then return end
    local _, humanoid, root = getCharacter()
    if not humanoid or not root then return end

    local camera = workspace.CurrentCamera
    local direction = humanoid.MoveDirection
    local vertical = 0
    if UIS:IsKeyDown(Enum.KeyCode.Space) then vertical = 1 end
    if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then vertical = -1 end

    -- On mobile, use the movement thumbstick; jump / crouch controls
    -- provide vertical movement where supported by the game.
    root.AssemblyLinearVelocity =
        direction * flySpeed + Vector3.new(0, vertical * flySpeed, 0)
end)

section("02  /  CAMERA")

addNumber("Camera FOV", 70, function(value)
    local camera = workspace.CurrentCamera
    if camera then camera.FieldOfView = math.clamp(value, 40, 120) end
end)

addButton("RESET CAMERA FOV", function()
    local camera = workspace.CurrentCamera
    if camera then camera.FieldOfView = 70 end
end)

section("03  /  VISUAL")

local fullbright = false
local originalBrightness = Lighting.Brightness
local originalShadows = Lighting.GlobalShadows
local brightButton
brightButton = addButton("FULLBRIGHT  :  OFF", function()
    fullbright = not fullbright
    if fullbright then
        Lighting.Brightness = 3
        Lighting.GlobalShadows = false
    else
        Lighting.Brightness = originalBrightness
        Lighting.GlobalShadows = originalShadows
    end
    brightButton.Text = "FULLBRIGHT  :  " .. (fullbright and "ON" or "OFF")
end)

addButton("RESET CHARACTER", function()
    local _, humanoid = getCharacter()
    if humanoid then humanoid.Health = 0 end
end)

addButton("CLOSE GUI", function()
    fly = false
    noclip = false
    if flyConnection then flyConnection:Disconnect() end
    if noclipConnection then noclipConnection:Disconnect() end
    gui:Destroy()
end)

-- Minimize / restore
local minimized = false
minimize.Activated:Connect(function()
    minimized = not minimized
    body.Visible = not minimized
    main.Size = minimized and UDim2.fromOffset(320, 48)
        or UDim2.fromOffset(320, 430)
    minimize.Text = minimized and "+" or "—"
end)

-- Touch and mouse dragging
local dragging = false
local dragInput
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragInput = input
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale, startPosition.X.Offset + delta.X,
            startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input == dragInput
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

print("V∞ CYBER OWNER loaded. Access:", isOwner and "OWNER" or (isFriend and "FRIEND" or "KEY MEMBER"))
