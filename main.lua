if arg[2] == "debug" then
    require("lldebugger").start()
end
------------
function love.load()
    Object = require "classic"
    require "player"
    require "enemy"
    require "bullet"

    player = Player()
    enemy = Enemy()
    listOfBullets = {}
    Score = 0
    font = love.graphics.newFont(60)
end

function love.keypressed(key)
    player:keyPressed(key)
end

function love.update(dt)
    player:update(dt)
    enemy:update(dt)

    for i,v in ipairs(listOfBullets) do
        v:update(dt)
        v:checkCollision(enemy)

        if v.dead then
            table.remove(listOfBullets,i)
        end
    end
end

function love.draw()
    love.graphics.setBackgroundColor(1,1,1,1)

    love.graphics.setColor(0,0,0,1)
    love.graphics.setFont(font)

    local s = tostring(Score)
    local fw = font:getWidth(s)
    local fh = font:getHeight()
    local cx = love.graphics.getWidth() / 2
    local cy = love.graphics.getHeight() / 2

    local x = math.floor(cx - fw / 2 + 0.5)
    local y = math.floor(cy - fh / 2 + 0.5)

    love.graphics.print(s,x,y)
    love.graphics.setColor(1,1,1,1)

    player:draw()
    enemy:draw()
    for i,v in ipairs(listOfBullets) do
        v:draw()
    end
end
---------
local love_errorhandler = love.errorhandler
local lldebugger
function love.errorhandler(msg)
    if lldebugger then
        error(msg, 2)
    else
        return love_errorhandler(msg)
    end
end