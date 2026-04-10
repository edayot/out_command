# @public

execute unless data storage out_command:main commands[0] run return fail

data remove storage out_command:main output
data modify storage out_command:main output set from block ~ ~-1 ~ LastOutput


function ~/callback with storage out_command:main commands[0]

function ~/callback:
    $$(callback)

data modify block ~ ~-1 ~ Command set value ""
data remove storage out_command:main commands[0]
