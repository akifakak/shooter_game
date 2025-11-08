Enemy = Object:extend()

function Enemy:new()
    self.image = love.graphics.newImage("enemy.png")
    self.image:setFilter("nearest", "nearest")
    self.x = 325
    self.y = 450
    self.speed = 150
    self.scale = 13
    self.width = self.image:getWidth() * self.scale
    self.height = self.image:getHeight() * self.scale
end

function Enemy:update(dt)
    self.x = self.x + self.speed * dt 

    local window_width = love.graphics.getWidth()

    if self.x < 0 then
        self.x = 0
        self.speed = -self.speed
    elseif self.x + self.width > window_width then
        self.x = window_width - self.width
        self.speed = -self.speed
    end
end

function Enemy:draw()
    love.graphics.draw(self.image, self.x, self.y, 0, self.scale, self.scale)
end