# q_v3_readme_dropdown.txt - v3.2.23: Readme opens (in Npad); Npad's age is a dropdown - opened, 12 chosen
qemu -smp 2 -m 2G -cpu max
waitlog [chain] the system started 300
wait 14
moveto 64 48
click
wait 6
snap d_01_readme
moveto 780 120
click
wait 2
snap d_02_list
moveto 780 192
click
wait 2
snap d_03_chosen
