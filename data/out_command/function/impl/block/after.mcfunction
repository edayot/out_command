# @public

function ~/continue:
    data modify block ~-1 ~-1 ~ UpdateLastExecution set value 0b
    data modify block ~-1 ~ ~ UpdateLastExecution set value 0b
    data modify block ~ ~ ~ UpdateLastExecution set value 0b
    data modify block ~ ~-1 ~ UpdateLastExecution set value 0b

function ~/end:
    data modify block ~-1 ~-1 ~ UpdateLastExecution set value 1b
    data modify block ~-1 ~ ~ UpdateLastExecution set value 1b
    data modify block ~ ~ ~ UpdateLastExecution set value 1b
    data modify block ~ ~-1 ~ UpdateLastExecution set value 1b


execute unless data storage out_command:main commands[0] run function ~/end

data remove storage out_command:main output
data modify storage out_command:main output set from block ~-1 ~ ~ LastOutput


function ~/callback with storage out_command:main commands[0]

function ~/callback:
    $$(callback)

data modify block ~-1 ~ ~ Command set value ""
data remove storage out_command:main commands[0]
execute if data storage out_command:main commands[0] run function ~/continue
execute unless data storage out_command:main commands[0] run function ~/end
