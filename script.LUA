local purple = pge.gfx.createcolor(180, 0, 255)
local white = pge.gfx.createcolor(255, 255, 255)

playerX = 240
playerY = 136
spawnX = 240
spawnY = 136
size = 30
speed = 3

-- Looping flag
looping = false

-- Volume value
volume = 32768

-- Start playing the MP3
pge.mp3.play("game.mp3")

while pge.running() do

    pge.controls.update()

    -- 🎮 D-Pad
    if pge.controls.held(PGE_CTRL_UP) then playerY = playerY - speed end
    if pge.controls.held(PGE_CTRL_DOWN) then playerY = playerY + speed end
    if pge.controls.held(PGE_CTRL_LEFT) then playerX = playerX - speed end
    if pge.controls.held(PGE_CTRL_RIGHT) then playerX = playerX + speed end

    -- 🎮 Аналоговый стик
    local ax = pge.controls.analogx()
    local ay = pge.controls.analogy()

    playerX = playerX + ax * 0.1
    playerY = playerY + ay * 0.1

    -- 🔁 START — респавн
    if pge.controls.pressed(PGE_CTRL_START) then
        playerX = spawnX
        playerY = spawnY
    end

    -- ❌ SELECT — выход
    if pge.controls.pressed(PGE_CTRL_SELECT) then
        break
    end

    pge.gfx.startdrawing()
    pge.gfx.clearscreen()

    pge.gfx.drawrect(playerX, playerY, size, size, purple)



    pge.gfx.enddrawing()
    pge.gfx.swapbuffers()

end

if music then
    pge.mp3.stop(music)
end