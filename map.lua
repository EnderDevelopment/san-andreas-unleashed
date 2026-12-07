-- Spawns the objects from Config.Objects on the client.
-- Handles relocation: servers can move the whole map with the 'map:move' event.

local spawnedObjects = {}
local currentOrigin = vector3(0.0, 0.0, 0.0)
local mapLoaded = false

local function requestAndCreate(entry)
    local modelHash = joaat(entry.model)
    RequestModel(modelHash)
    local timeout = GetGameTimer() + 10000
    while not HasModelLoaded(modelHash) and GetGameTimer() < timeout do
        Wait(0)
    end
    if not HasModelLoaded(modelHash) then
        print(('[map] Failed to load model %s'):format(entry.model))
        return nil
    end

    local obj = CreateObject(
        modelHash,
        entry.coords.x + currentOrigin.x,
        entry.coords.y + currentOrigin.y,
        entry.coords.z + currentOrigin.z,
        false,
        false,
        false
    )
    SetEntityHeading(obj, entry.coords.w)
    FreezeEntityPosition(obj, true)
    SetModelAsNoLongerNeeded(modelHash)
    return obj
end

local function clearObjects()
    for _, obj in ipairs(spawnedObjects) do
        if DoesEntityExist(obj) then
            DeleteObject(obj)
        end
    end
    spawnedObjects = {}
end

local function spawnAll()
    clearObjects()
    for _, entry in ipairs(Config.Objects) do
        local obj = requestAndCreate(entry)
        if obj then
            spawnedObjects[#spawnedObjects + 1] = obj
        end
    end
    mapLoaded = true
end

RegisterNetEvent('map:move', function(offset)
    if type(offset) ~= 'table' then return end
    currentOrigin = vector3(offset.x or 0.0, offset.y or 0.0, offset.z or 0.0)
    spawnAll()
end)

CreateThread(function()
    -- Wait for the world to be ready so we do not spawn into unloaded terrain.
    while not HasCollisionLoadedAroundEntity(PlayerPedId()) do
        Wait(500)
    end
    if not mapLoaded then
        spawnAll()
    end
end)

AddEventHandler('onResourceStop', function(resource)
    if resource ~= GetCurrentResourceName() then return end
    clearObjects()
end)
