bin="../bin"
dbg="-e -g-debug_c"
lib="-l parse_argv"
prg="archiver7"
src="main"

s7c -O1 -oc0 -w2 $dbg $lib $src.sd7
mkdir -p $bin ; mv $src $bin/$prg
