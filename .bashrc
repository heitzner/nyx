nyx() {
	# print if no other commands specified
	if [[ $# -eq 0 || "$1" == "-h" || "$1" == "--help" ]]; then

cat << 'EOF'
Usage: nyx <flag> [arguments...]

Usable flags:
(Flags can also be typed without the hyphens)
	-g,   --fine-grain		++ Optimise nix-store
	-f,   --fetch			++ Fastfetch, lol
	-lg,  --list-gen		++ List current generations
	-sb,  --submerge [generation]	++ Remove a generation number (e.g 2 or 65 66 67)
	-gc,  --gentoo-clean		++ Perform garbage cleaning (recommended after submerging a generation)
	-sh,  --shell <pkg>		++ Use nix-shell with the temporary package
	-w,   --world			++ Rebuild the configuration file
	-upd, --update			++ Check for updates
EOF

return 0
 fi

 local flag="$1"
 shift
 case "$flag" in
	 g|-g|--fine-grain|fine-grain)
		 nix-store --optimise
		 echo "done"
	 ;;
	 f|-f|--fetch|fetch)
		 fastfetch
	 ;;
	 lg|-lg|--list-gen|list-gen)
		sudo nix-env --list-generations --profile /nix/var/nix/profiles/system
	 ;;
	 sb|-sb|--submerge|submerge)
		 if [[ $# -eq 0 ]]; then
			 echo "specify a number from --list-gen output"
			 return 1
		fi

		for num in "$@"; do
			if ! [[ "$num" =~ ^[0-9]+$ ]]; then
				echo "invalid generation number, take a look at --list-gen output"
				return 1
			fi
		done
		sudo nix-env -p /nix/var/nix/profiles/system --delete-generations "$@"
		echo "Generation/s deleted"
	 ;;
	 gc|-gc|--gentoo-clean|gentoo-clean)
		echo "add gc instead onto nix, configure it in intervals"
	        return 1	
	;;
	 sh|-sh|--shell|shell)
		 if [[ $# -eq 0 ]]; then
			echo "requires package input e.g pciutils"
			return 1
		fi
		nix-shell -p "$@"
	 ;;
	 w|-w|--world|world)
		 sudo nixos-rebuild switch
	 ;;
	 upd|-upd|--update|update)
		 echo "i don't have a use-case for this yet tbh"
		 return 1
	  ;;
  *)
	echo "use -h or --help to display flags"
	return 1
	;;
esac
}
