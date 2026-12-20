dofile("game.lua")

local board = {"1","2","3","4","5","6","7","8","9"}

assert(result(board) == "-")
assert(move(board, "X", 1) == "O")
assert(move(board, "O", 1) == "O")
assert(board[1] == "X")
assert(move(board, "X", 0) == "X")
assert(move(board, "X", 10) == "X")
assert(result({"X","2","3","4","X","6","7","8","X"}) == "X")
assert(result({"X","O","X","X","O","O","O","X","X"}) == "D")
print("Unit tests OK")

board[1] = "1"
local total = {X = 0, O = 0, D = 0}

function check(player)
    local winner = result(board)
    if winner ~= "-" then
        total[winner] = total[winner] + 1
        return
    end

    for i = 1, 9 do
        if board[i] == tostring(i) then
            local nextPlayer = move(board, player, i)
            assert(board[i] == player)
            assert(nextPlayer ~= player)
            check(nextPlayer)
            board[i] = tostring(i)
        end
    end
end

check("X")
assert(total.X == 131184)
assert(total.O == 77904)
assert(total.D == 46080)
print("All 255168 games OK")

if arg[1] == "xo.exe" or arg[1] == "./xo" then
    local file = ".xo-moves.txt"
    assert(not io.open(file, "r"), "Test file already exists")
    local moves = assert(io.open(file, "w"))
    moves:write("bad\n1\n1\n4\n2\n5\n3\n")
    moves:close()

    local pipe = assert(io.popen(arg[1] .. " < " .. file))
    local output = pipe:read("*a")
    local ok = pipe:close()
    os.remove(file)
    assert(ok)
    assert(output:find("Enter one digit"))
    assert(output:find("Cell taken"))
    assert(output:find("X wins!"))
    print("Match OK")
end
