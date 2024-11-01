plugin_pre() {
	function tcolor() {
		printf "\x1b[${1};2;${2};${3};${4}m"
	}

	function tfg() {
		if [ $# -eq 1 ]; then
			local hex=$(echo "$1" | sed 's/#//')
			local r=$(printf "%d" 0x${hex:0:2})
			local g=$(printf "%d" 0x${hex:2:2})
			local b=$(printf "%d" 0x${hex:4:2})
			tcolor 38 $r $g $b
		else
			tcolor 38 $1 $2 $3
		fi
	}

	function tbg() {
		if [ $# -eq 1 ]; then
			local hex=$(echo "$1" | sed 's/#//')
			local r=$(printf "%d" 0x${hex:0:2})
			local g=$(printf "%d" 0x${hex:2:2})
			local b=$(printf "%d" 0x${hex:4:2})
			tcolor 48 $r $g $b
		else	
			tcolor 48 $1 $2 $3
		fi
	}

	function treset() {
		printf "\x1b[0m"
	}
}
