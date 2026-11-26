# latexmk configuration: LuaLaTeX, and find the theme and fonts of this repo.
# Walks up from this folder until it finds theme/beamerthemeabdc.sty, so the
# same file works in template/, talks/<name>/ or any deeper folder.
use Cwd 'abs_path';
my $root = abs_path('.');
for (1..6) {
  last if -e "$root/theme/beamerthemeabdc.sty";
  $root = abs_path("$root/..");
}
die "abdc: theme/beamerthemeabdc.sty not found above this folder\n"
  unless -e "$root/theme/beamerthemeabdc.sty";
my $sep = ($^O eq 'MSWin32') ? ';' : ':';

$ENV{'TEXINPUTS'}     = "$root/theme//$sep" . ($ENV{'TEXINPUTS'} // '');
$ENV{'OPENTYPEFONTS'} = "$root/fonts//$sep" . ($ENV{'OPENTYPEFONTS'} // '');
$ENV{'TTFONTS'}       = "$root/fonts//$sep" . ($ENV{'TTFONTS'} // '');

# Engine: LuaLaTeX by default; set ABDC_ENGINE=xelatex to use XeLaTeX.
$pdf_mode = (($ENV{'ABDC_ENGINE'} // '') eq 'xelatex') ? 5 : 4;
$lualatex = 'lualatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
$xelatex  = 'xelatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
@default_files = ('main.tex');
$clean_ext = 'nav snm vrb synctex.gz';
