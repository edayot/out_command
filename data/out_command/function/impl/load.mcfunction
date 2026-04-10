gamerule command_block_output false

data modify storage out_command:main commands set value []

scoreboard players set #out_command.loaded load.status 0


forceload add -30000000 1600
schedule function ~/load_after 1s replace

function ~/load_after:

    execute if score #out_command.loaded load.status matches 0 run forceload add -30000000 1600
    execute if score #out_command.loaded load.status matches 0 run schedule function ~/ 5t replace

    execute 
        if score #out_command.loaded load.status matches 1 
        run function ~/placing_worldborder_things:
            setblock -30000000 80 1600 minecraft:repeating_command_block[conditional=false,facing=up]{Command:"function #out_command:tick",auto:1b} 
            setblock -30000000 81 1600 minecraft:chain_command_block[conditional=false,facing=up]{Command:"function #out_command:calls/block/before",auto:1b} 
            setblock -30000000 82 1600 minecraft:chain_command_block[conditional=false,facing=east]{Command:"",auto:1b} 
            setblock -29999999 82 1600 minecraft:chain_command_block[conditional=false,facing=down]{Command:"function #out_command:calls/block/after",auto:1b} 
            setblock -29999999 81 1600 minecraft:chain_command_block[conditional=false,facing=west]{Command:"",auto:1b} 
            


    execute 
        if loaded -30000000 20 1600
        run scoreboard players set #out_command.loaded load.status 1




            


