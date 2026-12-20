dofile("game.lua")

local function read(name)
    local f = assert(io.open(name, "rb"))
    local data = f:read("*a")
    f:close()
    return data
end

local com = read("XO.COM")
local code = read("moves.bin")
assert(#com < 61440)
assert(com:find(code, 1, true))

local board = {"1","2","3","4","5","6","7","8","9"}
local total = 0

local function check(pc, player)
    local op = code:sub(pc, pc)
    local status = result(board)
    if status ~= "-" then
        assert(op == status)
        total = total + 1
        return
    end

    assert(op == player:lower())
    local pos = pc + 1
    for i = 1, 9 do
        if board[i] == tostring(i) then
            assert(code:sub(pos, pos) == tostring(i))
            local target = code:byte(pos + 1) + 256 * code:byte(pos + 2)
            local nextPlayer = move(board, player, i)
            check(target + 1, nextPlayer)
            board[i] = tostring(i)
            pos = pos + 3
        end
    end
    assert(code:byte(pos) == 0)
end

check(1, "X")
assert(total == 255168)
print("DOS: 255168 games OK")
