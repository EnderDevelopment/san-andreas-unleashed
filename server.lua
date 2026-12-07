-- Server side: relays a map move offset to every player.
-- Usage from any server script:
--   TriggerEvent('map:move', vector3(100.0, 200.0, 0.0))

RegisterNetEvent('map:requestMove', function(offset)
    if type(offset) ~= 'table' then return end
    local safe = {
        x = tonumber(offset.x) or 0.0,
        y = tonumber(offset.y) or 0.0,
        z = tonumber(offset.z) or 0.0,
    }
    TriggerClientEvent('map:move', -1, safe)
end)
