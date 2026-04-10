gamerule command_block_output false

data modify storage out_command:main commands set value []

scoreboard players set #out_command.loaded load.status 0


forceload add -30000000 1616
schedule function ~/load_after 1s replace

function ~/load_after:

    execute if score #out_command.loaded load.status matches 0 run forceload add -30000000 1616
    execute if score #out_command.loaded load.status matches 0 run schedule function ~/ 5t replace

    execute 
        if score #out_command.loaded load.status matches 1 
        run function ~/placing_worldborder_things:
            setblock -30000000 99 1616 minecraft:repeating_command_block[conditional=false,facing=down]{Command:"function #out_command:tick",SuccessCount:0,TrackOutput:1b,UpdateLastExecution:1b,auto:1b,components:{},conditionMet:1b}
            setblock -30000000 100 1616 minecraft:repeating_command_block[conditional=false,facing=up]{Command:"function #out_command:calls/block/before",SuccessCount:0,TrackOutput:1b,UpdateLastExecution:1b,auto:1b,components:{},conditionMet:1b}
            setblock -30000000 101 1616 minecraft:chain_command_block[conditional=false,facing=up]{Command:"",SuccessCount:0,TrackOutput:1b,UpdateLastExecution:1b,auto:1b,components:{},conditionMet:1b}
            setblock -30000000 102 1616 minecraft:chain_command_block[conditional=false,facing=up]{Command:"function #out_command:calls/block/after",SuccessCount:0,TrackOutput:1b,UpdateLastExecution:1b,auto:1b,components:{},conditionMet:1b}

            for i in range(16):
                for j in range(16):
                    for k in range(1):
                        clone -30000000 100 1616 -30000000 102 1616 (-30000000 + j) (100 + k*4) (1616 + i)


    execute 
        if loaded -30000000 20 1610
        run scoreboard players set #out_command.loaded load.status 1




            


