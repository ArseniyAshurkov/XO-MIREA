dofile("game.lua")

local board = {"1","2","3","4","5","6","7","8","9"}
local addresses = {}
local program = {}

function compile(player)
    local key = table.concat(board)
    if addresses[key] then
        return addresses[key]
    end

    local address = #program
    addresses[key] = address
    local status = result(board)
    if status ~= "-" then
        program[#program + 1] = status
        return address
    end

    program[#program + 1] = player:lower()
    local jumps = {}
    for i = 1, 9 do
        if board[i] == tostring(i) then
            program[#program + 1] = tostring(i)
            jumps[i] = #program + 1
            program[#program + 1] = "?"
            program[#program + 1] = "?"
        end
    end
    program[#program + 1] = string.char(0)

    for i = 1, 9 do
        if jumps[i] then
            local nextPlayer = move(board, player, i)
            local target = compile(nextPlayer)
            board[i] = tostring(i)
            program[jumps[i]] = string.char(target % 256)
            program[jumps[i] + 1] = string.char(math.floor(target / 256))
        end
    end
    return address
end

compile("X")
local file = assert(io.open("moves.bin", "wb"))
file:write(table.concat(program))
file:close()
