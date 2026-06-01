-- สคริปต์สำเร็จรูปสำหรับวนหยุดเวลา 4 ตัว
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- [สำคัญ] ใส่ Path ของปุ่มโกโจแต่ละตัวให้ถูกต้อง (เช็กใน Explorer)
local GojoButtons = {
    PlayerGui.MainGui.Gojo1, -- เปลี่ยนเป็นตำแหน่งปุ่มจริงของพี่
    PlayerGui.MainGui.Gojo2,
    PlayerGui.MainGui.Gojo3,
    PlayerGui.MainGui.Gojo4
}

local cooldown = 15 -- เวลาที่สถานะหยุดเวลาบนหัวมอนหาย (ปรับตามจริง)

spawn(function()
    while true do
        for i = 1, #GojoButtons do
            local btn = GojoButtons[i]
            if btn and btn.Visible then
                firesignal(btn.MouseButton1Click) -- กดใช้สกิล
                task.wait(cooldown) -- รอจนกว่าสถานะจะหายแล้วค่อยกดตัวถัดไป
            end
        end
        task.wait(1) -- รอรอบใหม่
    end
end)
