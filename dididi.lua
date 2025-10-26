-- OEA HUB 合并版 (UI + 逻辑 + 名字检测)
local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- 加载黑曜石UI
local Obsidian = loadstring(game:HttpGet("https://raw.githubusercontent.com/ObsidianUI/Obsidian/main/src/Obsidian.lua"))()

-- ==================== 权限检测 ====================
local function CheckPermission()
    if player.Name ~= "DGDASWDF775" then
        player:Kick("❌ 你没有资格使用此功能")
        return false
    end
    return true
end

-- 如果玩家不符合条件，直接关闭UI
if not CheckPermission() then
    return -- 终止脚本执行
end

-- ==================== UI部分 ====================
local Window = Obsidian:CreateWindow({
    Title = "OEA HUB",
    Size = UDim2.new(0, 500, 0, 450),
    Theme = "Dark",
    AccentColor = Color3.fromRGB(0, 170, 255),
    Icon = "99523490565854" -- 贴图ID
})

-- 标签1：公告
local TabNotice = Window:CreateTab("公告")
TabNotice:CreateSection("更新日志")
    :CreateLabel("📢 当前版本：v1.0")
    :CreateLabel("🔄 更新内容：啥也没更新")

-- 标签2：通用功能
local TabGeneral = Window:CreateTab("通用")
local UtilityGroup = TabGeneral:CreateSection("实用工具")

-- ==================== 功能逻辑 ====================
-- 飞行功能
UtilityGroup:CreateButton({
    Text = "🛫 飞行模式 (R15)",
    Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Invinicible-Flight-R15-45414"))()
    end
})

-- 鹿动画功能
UtilityGroup:CreateButton({
    Text = "🦌 鹿动画 (R6)",
    Callback = function()
        local animScript = [[
            4,383|{~Ah!# :!! A j!&!( T o r s o!+!# L e f t  !4 g!& [ ] ,!# R i g h!7!9!;!=!3!5!7 A r m!F!> A!@!B!J!L!N!# H e a d!F } }!O r!&!V u m a n o i d R o o t P a r t!#!^!# l!& f a l s e!O k!2 A!4!6  !K!M A : [!( e!; 0 , 0!G A!q#'#-!# c!; - 0 . 1 2 9 ,#8#: 1 6#>#9#A 3#. . 9 5#F#-#? 5 7 3 ]!^#*#,#.#0#2 :#;!O#6#' [#D 9#B#D 7#a . 2 4 8#G#I#K#C .#N#P#R!##+#]#-#/!O#W#f#Z#7#9 2 8#B#? 2#N#l 3 6 1#i#J#.#l#n#Q ,#S#s#U#v!&$%#y#s#@ 5#G 1 0#K#: 4$8#9#j$*#M#O$-$/#(#t#V!&#g$5#($  3 4#l 2$'$ #`$(#k$C#o$.#q#T#u!##W 6#4 A#[$G#e 0#d 1 8$?#e#d$A#L#9$,#p A#r$G$1$_!& 7 2$L [#? 1 5#h$} 4$z$} 9#=$@$)$o#m$D$r$t#^$v#1!& 8$P#5#,#e 3#h#{ 1$P#9 3 0$'%)$W$p%-$Z$s$]$I#'$U%6#]$ #}$Q$##?$%$z%B$B%D$Y$F%0$^%2#'$:#h%L$e%<$k 1$<$i$<$n$+%E%Y$H$2%^ 2$b$d$|%> 3$8%R%@#l%$%h%*%j#o$-!# n!a A U n n a m e d   #$~!r
        ]]
        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://"..animScript
        local animator = player.Character:FindFirstChildOfClass("Humanoid"):LoadAnimation(anim)
        animator:Play()
    end
})

-- 穿墙开关
UtilityGroup:CreateToggle({
    Text = "🧱 穿墙模式",
    Callback = function(State)
        player.Character.Humanoid:ChangeState(State and Enum.HumanoidStateType.Physics or Enum.HumanoidStateType.Running)
    end
})

-- 防甩飞开关
UtilityGroup:CreateToggle({
    Text = "🛡️ 防甩飞",
    Callback = function(State)
        player.Character:FindFirstChildOfClass("Humanoid"):SetAttribute("AntiThrow", State)
    end
})

Window:Show()