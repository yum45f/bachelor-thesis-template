$pdf_mode = 4;

$lualatex = 'lualatex -interaction=nonstopmode -file-line-error %O %S';

$bibtex_use = 2;
$biber      = 'biber %O %B';

@default_files = ('thesis.tex');

$out_dir = 'out';
$aux_dir = 'out';

$clean_ext = 'aux log out toc lof lot fls fdb_latexmk synctex.gz bcf bbl blg run.xml nav snm vrb';
$clean_full_ext = 'pdf';

$pdf_previewer = 'open -a Skim';
$force_mode = 1;

$max_repeat = 5;
