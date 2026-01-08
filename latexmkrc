#!/usr/bin/env perl
# LatexMK file for auto compiling feynmp files (incase you use that)
#
$pdf_mode = 5; # 5 = use xelatex

$out_dir = "build";

# Custom dependency: if any .tex file in the root dir changes, rerun.
# This is better than the default which only watches the main file.
push @default_files, '*.tex';

# Cleanup rules: specify which files to delete when running 'latexmk -c'
# This cleans the output directory ($out_dir) as well.
$clean_ext = "%R.aux %R.bbl %R.bcf %R.blg %R.fdb_latexmk %R.fls %R.lof %R.log %R.lot %R.out %R.run.xml %R.synctex.gz %R.toc %R.xdv";
$clean_full_ext = "%R.pdf %R.synctex.gz";

add_cus_dep('mp', '1', 0, 'mpost');
sub mpost {
    my $file = $_[0];
    my ($name, $path) =  fileparse( $file );
    pushd( $path );
    my $return = system "mpost $name" ;
    popd();
    return $return;
}
