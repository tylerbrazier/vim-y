if exists("g:loaded_y") || &cp
	finish
endif
let g:loaded_y = 1

nnoremap gY :Y %:<Up><CR>
nnoremap gyy :.Y %:<Up><CR>
vnoremap gy :Y %:<Up><CR>

command -range -nargs=1 Y call s:y(<q-args>, <range>, <line1>, <line2>)

function s:y(fnmods, range, line1, line2)
	let f = expand(a:fnmods)

	if empty(f)
		echo 'No filename to yank'
		return
	endif

	if a:range > 0
		let f ..= ':'..a:line1
		if a:line1 != a:line2
			let f ..= '-'..a:line2
		endif
	endif

	let @" = f

	let regs = split(&clipboard, ',')
	if index(regs, 'unnamed') >= 0
		let @* = f
	endif
	if index(regs, 'unnamedplus') >= 0
		let @+ = f
	endif

	redraw " avoid the 'Press ENTER ...' prompt
	echo 'Yanked' f
endfunction
