$pdf_mode = 5;          # xelatex
$bibtex_use = 2;        # run biber
$xelatex = 'xelatex -synctex=1 -interaction=nonstopmode -file-line-error %O %S';
$clean_ext = 'bbl run.xml synctex.gz xdv';
