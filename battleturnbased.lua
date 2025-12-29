


local player1 = {
    name = "kucing",
    attack = math.random(100, 500),
    hp = 1000
}

local player2 = {
    name = "tikus",
    attack = math.random(100, 500),
    hp = 1000
}


function battle(p1, p2)
    local round = 1

    while p1.hp > 0 and p2.hp > 0 do
        
        print("round : ", round)

        -- player 1 menyerang
        p2.hp = p2.hp - p1.attack
        print(p1.name, "attack", p2.name, "|damage:", p1.attack, " | sisa hp :", math.max(p2.hp, 0))

        local loading = {"Battle", ".",".","."}
        for _, b in pairs(loading) do
            io.write(b)
            os.execute("timeout /t 1 > nul")
        end

        if p2.hp <= 0 then
            print(p1.name, "win")
            break
        end

        print("")


        -- player 2 menyerang
        p1.hp = p1.hp - p2.attack
        print(p2.name, "attack", p1.name, "|damage:", p2.attack, " | sisa hp :", math.max(p1.hp, 0))

        local loading = {"Battle", ".",".","."}
        for _, b in pairs(loading) do
            io.write(b)
            os.execute("timeout /t 1 > nul")
        end

        if p1.hp <= 0 then
            print(p2.name, "win")
            break
        end


        round = round + 1

    end


end

battle(player1, player2)