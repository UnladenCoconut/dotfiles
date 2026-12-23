function fish_greeting
	if test "$TERM_PROGRAM" = "WezTerm"
		printf '\e[%dC' (math "round ($COLUMNS/4)")
		wezterm imgcat "$HOME/.config/fish/conf.d/hi.png" --width (math "round($COLUMNS/2)") 
	end
end

