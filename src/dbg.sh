bin="../bin"
flg="-O3 -flto -oc3 -w2"
dbg="-e -g-debug_c -p -tefs"
lib="-l parse_argv"
prg="archiver7"
src="main"

s7c $flg $dbg $lib $src.sd7
mkdir -p $bin ; mv $src $bin/$prg
