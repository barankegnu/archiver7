bin="../bin"
flg="-O3 -flto -oc3 -w2"
lib="-l parse_argv"
prg="archiver7"
src="main"

s7c $flg $lib $src.sd7
mkdir -p $bin ; mv $src $bin/$prg
