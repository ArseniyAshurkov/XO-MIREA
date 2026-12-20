function move(board, player, cell)
    if board[cell] ~= tostring(cell) then
        return player
    end

    board[cell] = player
    if player == "X" then
        return "O"
    end
    return "X"
end

function result(board)
    local lines = {
        {1,2,3}, {4,5,6}, {7,8,9},
        {1,4,7}, {2,5,8}, {3,6,9},
        {1,5,9}, {3,5,7}
    }

    for i = 1, 8 do
        local a = lines[i][1]
        local b = lines[i][2]
        local c = lines[i][3]
        if board[a] == board[b] and board[b] == board[c] then
            return board[a]
        end
    end

    for i = 1, 9 do
        if board[i] == tostring(i) then
            return "-"
        end
    end
    return "D"
end

if arg[3] then
    local board = {}
    for i = 1, 9 do
        board[i] = arg[1]:sub(i, i)
    end
    local player = move(board, arg[2], tonumber(arg[3]))
    print(table.concat(board), player, result(board))
end
