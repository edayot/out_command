# @public


execute 
    if data storage out_command:main commands[0] 
    run function ~/set_command:
        data modify block ~ ~1 ~ Command set from storage out_command:main commands[0].command
