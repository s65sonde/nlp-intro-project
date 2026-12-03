
outdir=./build
srcdir=.

mainfile="${1:-main}"
# remove optional .tex extension
mainfile="${mainfile%.tex}"


main() {
		compile bib	$outdir/$mainfile.bib
		compile latex	$srcdir/$mainfile.tex \
	&&	open $outdir/$mainfile.pdf
}

compile (){
	case $1 in
		bib)
			shift
#			biber "$@"
			bibtex "$@"
			;;
		latex)
			shift
			pdflatex -output-directory=$outdir "$@"
			;;
	esac
}
open (){
	evince "$@"
}

main

