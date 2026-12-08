#!/usr/bin/env perl
# Sprawdza dostępność narzędzi potrzebnych do budowania (Linux i Windows).
use strict; use warnings;
my $win = $^O eq 'MSWin32';
my @need = (
    ['lualatex',  'LuaLaTeX (TeX Live >= 2022 lub MiKTeX)'],
    ['latexmk',   'latexmk'],
    ['biber',     'biber (bibliografia)'],
    ['perl',      'perl (dla latexmk)'],
);
my $ok = 1;
sub which {
    my ($c) = @_;
    for my $d (split($win ? ';' : ':', $ENV{PATH} // '')) {
        for my $ext ($win ? ('.exe', '.bat', '.cmd', '') : ('')) {
            return "$d/$c$ext" if -f "$d/$c$ext";
        }
    }
    return;
}
for (@need) {
    my ($cmd, $desc) = @$_;
    my $p = which($cmd);
    printf "%-10s %s  %s\n", $cmd, ($p ? 'OK ' : 'BRAK'), ($p // $desc);
    $ok = 0 unless $p;
}
# minted: Pygments (minted 2) lub latexminted (minted 3)
my $pyg = which('pygmentize') || which('latexminted');
unless ($pyg) {
    for my $py ($win ? ('python', 'py') : ('python3', 'python')) {
        next unless which($py);
        if (system("$py -c \"import pygments\"" . ($win ? ' 2>NUL' : ' 2>/dev/null')) == 0) { $pyg = "$py: pygments"; last }
    }
}
printf "%-10s %s  %s\n", 'pygments', ($pyg ? 'OK ' : 'BRAK'), ($pyg // 'Pygments dla minted');
$ok = 0 unless $pyg;
print $ok ? "\nWszystko gotowe — uruchom: make\n" : "\nBrakuje narzędzi — uruchom: make install\n";
exit($ok ? 0 : 1);
