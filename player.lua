Player = Object:extend()

function Player:new()
    self.image = love.graphics.newImage("shoter.png")
    self.image:setFilter("nearest", "nearest")
    self.x = 300
    self.y = 20
    self.speed = 300
    self.scale = 12
    self.width = self.image:getWidth() * self.scale
    self.height = self.image:getHeight() * self.scale
end

function Player:keyPressed(key)
    --If the spacebar is pressed
    if key == "space" then
        local cx = self.x + self.width / 2
        local cy = self.y + self.height / 2
        table.insert(listOfBullets, Bullet(cx, cy))
    end
end

function Player:update(dt)
    if love.keyboard.isDown("left") or love.keyboard.isDown("a") then
        self.x = self.x - self.speed * dt
    elseif love.keyboard.isDown("right") or love.keyboard.isDown("d") then
        self.x = self.x + self.speed * dt
    end

    local window_width = love.graphics.getWidth()

    -- If the left side is too far to the left then..
    if self.x < 0 then
        -- Set x to 0
        self.x = 0

    -- Else, if the right side is too far to the right then..
    elseif self.x + self.width > window_width then
        -- Set the right side to the window's width.
        self.x = window_width - self.width
    end
end

function Player:draw()
    love.graphics.draw(self.image, self.x, self.y, 0, self.scale, self.scale)
end