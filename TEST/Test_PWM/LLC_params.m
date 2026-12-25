% LLC_params.m - parameters for LLC_model.slx (same values as LLC_fullbridge.asc)
% Run this again after every change, then start the simulation.

% --- operating point ---
fs    = 80e3;      % switching frequency [Hz]
SR    = 0;         % 0: secondary diodes only, 1: secondary switches active
Td    = 200e-9;    % dead time [s]

% --- circuit ---
Lr    = 32e-6;     % resonant inductor [H]
Cr    = 80e-9;     % resonant capacitor [F]
Lm    = 160e-6;    % magnetizing inductance [H]
R     = 50e-3;     % series resistance [Ohm]
Cout  = 20e-6;     % output capacitor [F]
Rout  = 50;        % load [Ohm]
Vo0   = 400;       % initial output voltage [V]

% --- simulation ---
Tstep = 10e-9;     % fixed step [s]
Tstop = 2e-3;      % stop time [s]

% --- PWM timing, counted in simulation steps ---
Nhalf = round(1/fs/2/Tstep);     % steps in half a switching period
Nper  = 2*Nhalf;                 % steps in one switching period
Nd    = round(Td/2/Tstep);       % steps in half the dead time
Non   = Nhalf - 2*Nd;            % steps a switch is on


