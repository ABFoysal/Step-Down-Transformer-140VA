function check_review()
% Regression checks against independently rounded hand calculations.
r = transformer_review();
assert(r.target_VA == 140)
assert(abs(r.ideal_primary_A - 0.63636) < 1e-5)
assert(abs(r.ideal_secondary_V - 35.04155) < 1e-5)
assert(abs(r.gross_area_flux_T - 1.07232) < 1e-5)
assert(abs(r.SC_Z_ohm - 32.96703) < 1e-5)
assert(abs(r.SC_R_ohm - 30.18959) < 1e-5)
assert(abs(r.SC_X_ohm - 13.24439) < 1e-5)
assert(abs(r.if_140W_in_pct - 80) < 1e-8)
assert(abs(r.if_140W_out_pct - 83.33333) < 1e-5)
root = fileparts(fileparts(mfilename('fullpath')));
saved = readtable(fullfile(root,'Results','calculated.csv'));
assert(max(abs(saved{:,:}-r{:,:})) < 1e-9)
info = imfinfo(fullfile(root,'Results','voltage-check.png'));
assert(info.Width > 800 && info.Height > 200)
disp('PASS: design, conditional test parameters, efficiency cases, CSV and chart')
end
