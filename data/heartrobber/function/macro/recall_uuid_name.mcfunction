$execute unless data storage heartrobber:names "$(UUID)" at @s run function heartrobber:triggered/update_name
$data modify $(location) from storage heartrobber:names "$(UUID)"