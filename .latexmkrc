$pdf_mode = 4;

$lualatex = 'lualatex -interaction=nonstopmode -file-line-error %O %S';

$biber = 'biber %O %S';

@default_files = ('thesis.tex');

$out_dir = 'out';
$aux_dir = 'out';

add_cus_dep('bcf', 'bbl', 0, 'run_biber');
sub run_biber {
    system("biber \"$_[0]\"");
}

push @generated_exts, 'bcf', 'bbl', 'run.xml';

$clean_ext = 'aux log out toc lof lot fls fdb_latexmk synctex.gz bcf bbl blg run.xml nav snm vrb';
$clean_full_ext = 'pdf';

$force_mode = 0;

$max_repeat = 5;

