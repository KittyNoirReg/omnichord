//FSM module for letter key inputs
module letter_FSM (CLOCK_50, Resetn, ps2_rec, scancode, VGA_signals, SW[3:0], LINEOUT_signals);

	// state names for the FSM that controls drawing of objects (LETTER KEYS ONLY)
    parameter Q_state = 5'b00000, W_state = 5'b00001, E_state = 5'b00010, R_state = 5'b00011, T_state = 5'b00100, Y_state = 5'b00101, U_state = 5'b00110, I_state = 5'b00111, O_state = 5'b01000,
					idle = 5'b11100, choose_state = 5'b11101, A_state = 5'b01001, S_state = 5'b01010, D_state = 5'b01011, F_state = 5'b01100, G_state = 5'b01101, H_state = 5'b01110, J_state = 5'b01111, K_state = 5'b10000, L_state = 5'b10001, 
              Z_state = 5'b10010, X_state = 5'b10011, C_state = 5'b10100, V_state = 5'b10101, B_state = 5'b10111, N_state = 5'b11000, M_state = 5'b11001, COMMA_state = 5'b11010, PERIOD_state = 5'b11011;
				
				  
	// scancode parameters for keys, detected from SERIAL input
	parameter q = 8'h15, w = 8'h1d, e = 8'h24, r = 8'h2d, t = 8'h2c, y = 8'h35, u = 8'h3c, i = 8'h43, o = 8'h44, 
					a = 8'h1c, s = 8'h1b, d = 8'h23, f = 8'h2b, g = 8'h34, h = 8'h33, j = 8'h3b, k = 8'h42, l = 8'h4b,
					z = 8'h1a, x = 8'h22, c = 8'h21, v = 8'h2a, b = 8'h32, n = 8'h31, m = 8'h3a, comma = 8'h41, period = 8'h49,
					one = 8'h16, two = 8'h1e, three = 8'h26, four = 8'h25, five = 8'h2e, six = 8'h36, seven = 8'h3d, eight = 8'h3e, nine = 8'h46, zero = 8'h45,
					hyphen = 8'h4e, equal = 8'h55, escape = 8'h76;
					
					
	input CLOCK_50, Resetn, ps2_rec;
	input [3:0] SW;
	reg [4:0] current_state, next_state;
	input [7:0] scancode;
	output [26:0] VGA_signals;
	output [35:0] LINEOUT_signals;

	 // FSM state table to choose states, specifically for the letter (chord) keys. Idle state is default; no audio is playing.
	 // choose_state is to decide which "state" (i.e. which chord to play) based on scancode input (defined by parameters above).
	 // every other state corresponds to one singular letter key. FSM stays in that state indefinitely until one of two cases are reached:
	 // 1) reset occurs or 2) another scancode from one of the letter keys is detected. therefore input of number keys and other non-used
	 // keys should not affect the state of the FSM
	 always @ (*) begin
		case (current_state) 
			idle: if (!ps2_rec || !Resetn) next_state = idle;
					else next_state = choose_state;
			choose_state:
					if (!Resetn || scancode==escape) next_state = idle;
					else if (scancode == q) next_state = Q_state;
					else if (scancode == w) next_state = W_state;
					else if (scancode == e) next_state = E_state;
					else if (scancode == r) next_state = R_state;
					else if (scancode == t) next_state = T_state;
					else if (scancode == y) next_state = Y_state;
					else if (scancode == u) next_state = U_state;
					else if (scancode == i) next_state = I_state;
					else if (scancode == o) next_state = O_state;
					else if (scancode == a) next_state = A_state;
					else if (scancode == s) next_state = S_state;
					else if (scancode == d) next_state = D_state;
					else if (scancode == f) next_state = F_state;
					else if (scancode == g) next_state = G_state;
					else if (scancode == h) next_state = H_state;
					else if (scancode == j) next_state = J_state;
					else if (scancode == k) next_state = K_state;
					else if (scancode == l) next_state = L_state;
					else if (scancode == z) next_state = Z_state;
					else if (scancode == x) next_state = X_state;
					else if (scancode == c) next_state = C_state;
					else if (scancode == v) next_state = V_state;
					else if (scancode == b) next_state = B_state;
					else if (scancode == n) next_state = N_state;
					else if (scancode == m) next_state = M_state;
					else if (scancode == comma) next_state = COMMA_state;
					else if (scancode == period) next_state = PERIOD_state;
					else next_state = idle;
				Q_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = Q_state;
				W_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = W_state;
				E_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = E_state;
				R_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = R_state;
				T_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = T_state;
				Y_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = Y_state;
				U_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = U_state;
				I_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = I_state;
				O_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = O_state;
				A_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = A_state;
				S_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = S_state;
				D_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = D_state;
				F_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = F_state;
				G_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = G_state;
				H_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = H_state;
				J_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = J_state;
				K_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = K_state;
				L_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = L_state;
				Z_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = Z_state;
				X_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = X_state;
				C_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = C_state;
				V_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = V_state;
				B_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = B_state;
				N_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = N_state;
				M_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = M_state;
				COMMA_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = COMMA_state;
				PERIOD_state: if (!Resetn || scancode == escape) next_state = idle;
							else if (scancode == q) next_state = Q_state;
							else if (scancode == w) next_state = W_state;
							else if (scancode == e) next_state = E_state;
							else if (scancode == r) next_state = R_state;
							else if (scancode == t) next_state = T_state;
							else if (scancode == y) next_state = Y_state;
							else if (scancode == u) next_state = U_state;
							else if (scancode == i) next_state = I_state;
							else if (scancode == o) next_state = O_state;
							else if (scancode == a) next_state = A_state;
							else if (scancode == s) next_state = S_state;
							else if (scancode == d) next_state = D_state;
							else if (scancode == f) next_state = F_state;
							else if (scancode == g) next_state = G_state;
							else if (scancode == h) next_state = H_state;
							else if (scancode == j) next_state = J_state;
							else if (scancode == k) next_state = K_state;
							else if (scancode == l) next_state = L_state;
							else if (scancode == z) next_state = Z_state;
							else if (scancode == x) next_state = X_state;
							else if (scancode == c) next_state = C_state;
							else if (scancode == v) next_state = V_state;
							else if (scancode == b) next_state = B_state;
							else if (scancode == n) next_state = N_state;
							else if (scancode == m) next_state = M_state;
							else if (scancode == comma) next_state = COMMA_state;
							else if (scancode == period) next_state = PERIOD_state;
							else next_state = PERIOD_state;
				default: next_state = idle;
		endcase
	end

		//FSM flip flops
		always @ (posedge CLOCK_50) begin
			if (!Resetn)
				current_state <= idle;
			else 
				current_state <= next_state;
		end
	
	//outputs for VGA
	assign VGA_signals[0] = (current_state == Q_state);
	assign VGA_signals[1] = (current_state == W_state);
	assign VGA_signals[2] = (current_state == E_state);
	assign VGA_signals[3] = (current_state == R_state);
	assign VGA_signals[4] = (current_state == T_state);
	assign VGA_signals[5] = (current_state == Y_state);
	assign VGA_signals[6] = (current_state == U_state);
	assign VGA_signals[7] = (current_state == I_state);
	assign VGA_signals[8] = (current_state == O_state);
	assign VGA_signals[9] = (current_state == A_state);
	assign VGA_signals[10] = (current_state == S_state);
	assign VGA_signals[11] = (current_state == D_state);
	assign VGA_signals[12] = (current_state == F_state);
	assign VGA_signals[13] = (current_state == G_state);
	assign VGA_signals[14] = (current_state == H_state);
	assign VGA_signals[15] = (current_state == J_state);
	assign VGA_signals[16] = (current_state == K_state);
	assign VGA_signals[17] = (current_state == L_state);
	assign VGA_signals[18] = (current_state == Z_state);
	assign VGA_signals[19] = (current_state == X_state);
	assign VGA_signals[20] = (current_state == C_state);
	assign VGA_signals[21] = (current_state == V_state);
	assign VGA_signals[22] = (current_state == B_state);
	assign VGA_signals[23] = (current_state == N_state);
	assign VGA_signals[24] = (current_state == M_state);
	assign VGA_signals[25] = (current_state == COMMA_state);
	assign VGA_signals[26] = (current_state == PERIOD_state);
	
	assign LINEOUT_signals[0] = ((current_state == Q_state) & (SW == 4'b1001)) |	//Cmajor
											((current_state == W_state) & (SW == 4'b0010)) |
											((current_state == E_state) & (SW == 4'b0111)) |
											((current_state == R_state) & (SW == 4'b0000)) |
											((current_state == T_state) & (SW == 4'b0101)) |
											((current_state == Y_state) & (SW == 4'b1010)) |
											((current_state == U_state) & (SW == 4'b0011)) |
											((current_state == I_state) & (SW == 4'b1000)) |
											((current_state == O_state) & (SW == 4'b0001));
											
										
	assign LINEOUT_signals[1] = ((current_state == Q_state) & (SW == 4'd10)) | //Dflat major
											((current_state == W_state) & (SW == 4'd3)) |
											((current_state == E_state) & (SW == 4'd8)) |
											((current_state == R_state) & (SW == 4'd1)) |
											((current_state == T_state) & (SW == 4'd6)) |
											((current_state == Y_state) & (SW == 4'd11)) |
											((current_state == U_state) & (SW == 4'd4)) |
											((current_state == I_state) & (SW == 4'd9)) |
											((current_state == O_state) & (SW == 4'd2));
	
	assign LINEOUT_signals[2] = ((current_state == Q_state) & (SW == 4'd11)) | //D major
											((current_state == W_state) & (SW == 4'd4)) |
											((current_state == E_state) & (SW == 4'd9)) |
											((current_state == R_state) & (SW == 4'd2)) |
											((current_state == T_state) & (SW == 4'd7)) |
											((current_state == Y_state) & (SW == 4'd0)) |
											((current_state == U_state) & (SW == 4'd5)) |
											((current_state == I_state) & (SW == 4'd10)) |
											((current_state == O_state) & (SW == 4'd3));
	
	
	assign LINEOUT_signals[3] = ((current_state == Q_state) & (SW == 4'b0000)) | //Eflat major
											((current_state == W_state) & (SW == 4'b0101)) |
											((current_state == E_state) & (SW == 4'b1010)) |
											((current_state == R_state) & (SW == 4'b0011)) |
											((current_state == T_state) & (SW == 4'b1000)) |
											((current_state == Y_state) & (SW == 4'b0001)) |
											((current_state == U_state) & (SW == 4'b0110)) |
											((current_state == I_state) & (SW == 4'b1011)) |
											((current_state == O_state) & (SW == 4'b0100));
	
	assign LINEOUT_signals[4] = ((current_state == Q_state) & (SW == 4'd1)) | //Emajor
											((current_state == W_state) & (SW == 4'd6)) |
											((current_state == E_state) & (SW == 4'd11)) |
											((current_state == R_state) & (SW == 4'd4)) |
											((current_state == T_state) & (SW == 4'd9)) |
											((current_state == Y_state) & (SW == 4'd2)) |
											((current_state == U_state) & (SW == 4'd7)) |
											((current_state == I_state) & (SW == 4'd0)) |
											((current_state == O_state) & (SW == 4'd5));
	
	assign LINEOUT_signals[5] = ((current_state == Q_state) & (SW == 4'd2)) | //F major
											((current_state == W_state) & (SW == 4'd7)) |
											((current_state == E_state) & (SW == 4'd0)) |
											((current_state == R_state) & (SW == 4'd5)) |
											((current_state == T_state) & (SW == 4'd10)) |
											((current_state == Y_state) & (SW == 4'd3)) |
											((current_state == U_state) & (SW == 4'd8)) |
											((current_state == I_state) & (SW == 4'd1)) |
											((current_state == O_state) & (SW == 4'd6));
		
	assign LINEOUT_signals[6] = ((current_state == Q_state) & (SW == 4'd3)) |	//Fsharp major
											((current_state == W_state) & (SW == 4'd8)) |
											((current_state == E_state) & (SW == 4'd1)) |
											((current_state == R_state) & (SW == 4'd6)) |
											((current_state == T_state) & (SW == 4'd11)) |
											((current_state == Y_state) & (SW == 4'd4)) |
											((current_state == U_state) & (SW == 4'd9)) |
											((current_state == I_state) & (SW == 4'd2)) |
											((current_state == O_state) & (SW == 4'd7));
	
	assign LINEOUT_signals[7] = ((current_state == Q_state) & (SW == 4'd4)) | //G major
											((current_state == W_state) & (SW == 4'd9)) |
											((current_state == E_state) & (SW == 4'd2)) |
											((current_state == R_state) & (SW == 4'd7)) |
											((current_state == T_state) & (SW == 4'd0)) |
											((current_state == Y_state) & (SW == 4'd5)) |
											((current_state == U_state) & (SW == 4'd10)) |
											((current_state == I_state) & (SW == 4'd3)) |
											((current_state == O_state) & (SW == 4'd8));
	
	assign LINEOUT_signals[8] = ((current_state == Q_state) & (SW == 4'd5)) | //Gsharp major
											((current_state == W_state) & (SW == 4'd10)) |
											((current_state == E_state) & (SW == 4'd3)) |
											((current_state == R_state) & (SW == 4'd8)) |
											((current_state == T_state) & (SW == 4'd1)) |
											((current_state == Y_state) & (SW == 4'd6)) |
											((current_state == U_state) & (SW == 4'd11)) |
											((current_state == I_state) & (SW == 4'd4)) |
											((current_state == O_state) & (SW == 4'd9));
	
	assign LINEOUT_signals[9] = ((current_state == Q_state) & (SW == 4'd6)) | //A major
											((current_state == W_state) & (SW == 4'd11)) |
											((current_state == E_state) & (SW == 4'd4)) |
											((current_state == R_state) & (SW == 4'd9)) |
											((current_state == T_state) & (SW == 4'd2)) |
											((current_state == Y_state) & (SW == 4'd7)) |
											((current_state == U_state) & (SW == 4'd0)) |
											((current_state == I_state) & (SW == 4'd5)) |
											((current_state == O_state) & (SW == 4'd10));
	
	assign LINEOUT_signals[10] = ((current_state == Q_state) & (SW == 4'd7)) | //B flat major
											((current_state == W_state) & (SW == 4'd0)) |
											((current_state == E_state) & (SW == 4'd5)) |
											((current_state == R_state) & (SW == 4'd10)) |
											((current_state == T_state) & (SW == 4'd3)) |
											((current_state == Y_state) & (SW == 4'd8)) |
											((current_state == U_state) & (SW == 4'd1)) |
											((current_state == I_state) & (SW == 4'd6)) |
											((current_state == O_state) & (SW == 4'd11));
	
	assign LINEOUT_signals[11] =  ((current_state == Q_state) & (SW == 4'd8)) | //B major
											((current_state == W_state) & (SW == 4'd1)) |
											((current_state == E_state) & (SW == 4'd6)) |
											((current_state == R_state) & (SW == 4'd11)) |
											((current_state == T_state) & (SW == 4'd4)) |
											((current_state == Y_state) & (SW == 4'd9)) |
											((current_state == U_state) & (SW == 4'd2)) |
											((current_state == I_state) & (SW == 4'd7)) |
											((current_state == O_state) & (SW == 4'd0));
											
	assign LINEOUT_signals[12] = ((current_state == A_state) & (SW == 4'b1001)) |	//Cminor
											((current_state == S_state) & (SW == 4'b0010)) |
											((current_state == D_state) & (SW == 4'b0111)) |
											((current_state == F_state) & (SW == 4'b0000)) |
											((current_state == G_state) & (SW == 4'b0101)) |
											((current_state == H_state) & (SW == 4'b1010)) |
											((current_state == J_state) & (SW == 4'b0011)) |
											((current_state == K_state) & (SW == 4'b1000)) |
											((current_state == L_state) & (SW == 4'b0001));
											
										
	assign LINEOUT_signals[13] = ((current_state == A_state) & (SW == 4'd10)) | //Dflat minor
											((current_state == S_state) & (SW == 4'd3)) |
											((current_state == D_state) & (SW == 4'd8)) |
											((current_state == F_state) & (SW == 4'd1)) |
											((current_state == G_state) & (SW == 4'd6)) |
											((current_state == H_state) & (SW == 4'd11)) |
											((current_state == J_state) & (SW == 4'd4)) |
											((current_state == K_state) & (SW == 4'd9)) |
											((current_state == L_state) & (SW == 4'd2));
	
	assign LINEOUT_signals[14] = ((current_state == A_state) & (SW == 4'd11)) | //D minor
											((current_state == S_state) & (SW == 4'd4)) |
											((current_state == D_state) & (SW == 4'd9)) |
											((current_state == F_state) & (SW == 4'd2)) |
											((current_state == G_state) & (SW == 4'd7)) |
											((current_state == H_state) & (SW == 4'd0)) |
											((current_state == J_state) & (SW == 4'd5)) |
											((current_state == K_state) & (SW == 4'd10)) |
											((current_state == L_state) & (SW == 4'd3));
	
	
	assign LINEOUT_signals[15] = ((current_state == A_state) & (SW == 4'b0000)) | //Eflat minor
											((current_state == S_state) & (SW == 4'b0101)) |
											((current_state == D_state) & (SW == 4'b1010)) |
											((current_state == F_state) & (SW == 4'b0011)) |
											((current_state == G_state) & (SW == 4'b1000)) |
											((current_state == H_state) & (SW == 4'b0001)) |
											((current_state == J_state) & (SW == 4'b0110)) |
											((current_state == K_state) & (SW == 4'b1011)) |
											((current_state == L_state) & (SW == 4'b0100));
	
	assign LINEOUT_signals[16] = ((current_state == A_state) & (SW == 4'd1)) | //Eminor
											((current_state == S_state) & (SW == 4'd6)) |
											((current_state == D_state) & (SW == 4'd11)) |
											((current_state == F_state) & (SW == 4'd4)) |
											((current_state == G_state) & (SW == 4'd9)) |
											((current_state == H_state) & (SW == 4'd2)) |
											((current_state == J_state) & (SW == 4'd7)) |
											((current_state == K_state) & (SW == 4'd0)) |
											((current_state == L_state) & (SW == 4'd5));
	
	assign LINEOUT_signals[17] = ((current_state == A_state) & (SW == 4'd2)) | //F minor
											((current_state == S_state) & (SW == 4'd7)) |
											((current_state == D_state) & (SW == 4'd0)) |
											((current_state == F_state) & (SW == 4'd5)) |
											((current_state == G_state) & (SW == 4'd10)) |
											((current_state == H_state) & (SW == 4'd3)) |
											((current_state == J_state) & (SW == 4'd8)) |
											((current_state == K_state) & (SW == 4'd1)) |
											((current_state == L_state) & (SW == 4'd6));
		
	assign LINEOUT_signals[18] = ((current_state == A_state) & (SW == 4'd3)) |	//Fsharp minor
											((current_state == S_state) & (SW == 4'd8)) |
											((current_state == D_state) & (SW == 4'd1)) |
											((current_state == F_state) & (SW == 4'd6)) |
											((current_state == G_state) & (SW == 4'd11)) |
											((current_state == H_state) & (SW == 4'd4)) |
											((current_state == J_state) & (SW == 4'd9)) |
											((current_state == K_state) & (SW == 4'd2)) |
											((current_state == L_state) & (SW == 4'd7));
	
	assign LINEOUT_signals[19] = ((current_state == A_state) & (SW == 4'd4)) | //G minor
											((current_state == S_state) & (SW == 4'd9)) |
											((current_state == D_state) & (SW == 4'd2)) |
											((current_state == F_state) & (SW == 4'd7)) |
											((current_state == G_state) & (SW == 4'd0)) |
											((current_state == H_state) & (SW == 4'd5)) |
											((current_state == J_state) & (SW == 4'd10)) |
											((current_state == K_state) & (SW == 4'd3)) |
											((current_state == L_state) & (SW == 4'd8));
	
	assign LINEOUT_signals[20] = ((current_state == A_state) & (SW == 4'd5)) | //Gsharp minor
											((current_state == S_state) & (SW == 4'd10)) |
											((current_state == D_state) & (SW == 4'd3)) |
											((current_state == F_state) & (SW == 4'd8)) |
											((current_state == G_state) & (SW == 4'd1)) |
											((current_state == H_state) & (SW == 4'd6)) |
											((current_state == J_state) & (SW == 4'd11)) |
											((current_state == K_state) & (SW == 4'd4)) |
											((current_state == L_state) & (SW == 4'd9));
	
	assign LINEOUT_signals[21] = ((current_state == A_state) & (SW == 4'd6)) | //A minor
											((current_state == S_state) & (SW == 4'd11)) |
											((current_state == D_state) & (SW == 4'd4)) |
											((current_state == F_state) & (SW == 4'd9)) |
											((current_state == G_state) & (SW == 4'd2)) |
											((current_state == H_state) & (SW == 4'd7)) |
											((current_state == J_state) & (SW == 4'd0)) |
											((current_state == K_state) & (SW == 4'd5)) |
											((current_state == L_state) & (SW == 4'd10));
	
	assign LINEOUT_signals[22] = ((current_state == A_state) & (SW == 4'd7)) | //B flat minor
											((current_state == S_state) & (SW == 4'd0)) |
											((current_state == D_state) & (SW == 4'd5)) |
											((current_state == F_state) & (SW == 4'd10)) |
											((current_state == G_state) & (SW == 4'd3)) |
											((current_state == H_state) & (SW == 4'd8)) |
											((current_state == J_state) & (SW == 4'd1)) |
											((current_state == K_state) & (SW == 4'd6)) |
											((current_state == L_state) & (SW == 4'd11));
	
	assign LINEOUT_signals[23] =  ((current_state == A_state) & (SW == 4'd8)) | //B minor
											((current_state == S_state) & (SW == 4'd1)) |
											((current_state == D_state) & (SW == 4'd6)) |
											((current_state == F_state) & (SW == 4'd11)) |
											((current_state == G_state) & (SW == 4'd4)) |
											((current_state == H_state) & (SW == 4'd9)) |
											((current_state == J_state) & (SW == 4'd2)) |
											((current_state == K_state) & (SW == 4'd7)) |
											((current_state == L_state) & (SW == 4'd0));
	
	assign LINEOUT_signals[24] = ((current_state == Z_state) & (SW == 4'b1001)) |	//Cdom7
											((current_state == X_state) & (SW == 4'b0010)) |
											((current_state == C_state) & (SW == 4'b0111)) |
											((current_state == V_state) & (SW == 4'b0000)) |
											((current_state == B_state) & (SW == 4'b0101)) |
											((current_state == N_state) & (SW == 4'b1010)) |
											((current_state == M_state) & (SW == 4'b0011)) |
											((current_state == COMMA_state) & (SW == 4'b1000)) |
											((current_state == PERIOD_state) & (SW == 4'b0001));
											
										
	assign LINEOUT_signals[25] = ((current_state == Z_state) & (SW == 4'd10)) | //Dflat dom7
											((current_state == X_state) & (SW == 4'd3)) |
											((current_state == C_state) & (SW == 4'd8)) |
											((current_state == V_state) & (SW == 4'd1)) |
											((current_state == B_state) & (SW == 4'd6)) |
											((current_state == N_state) & (SW == 4'd11)) |
											((current_state == M_state) & (SW == 4'd4)) |
											((current_state == COMMA_state) & (SW == 4'd9)) |
											((current_state == PERIOD_state) & (SW == 4'd2));
	
	assign LINEOUT_signals[26] = ((current_state == Z_state) & (SW == 4'd11)) | //D dom7
											((current_state == X_state) & (SW == 4'd4)) |
											((current_state == C_state) & (SW == 4'd9)) |
											((current_state == V_state) & (SW == 4'd2)) |
											((current_state == B_state) & (SW == 4'd7)) |
											((current_state == N_state) & (SW == 4'd0)) |
											((current_state == M_state) & (SW == 4'd5)) |
											((current_state == COMMA_state) & (SW == 4'd10)) |
											((current_state == PERIOD_state) & (SW == 4'd3));
	
	
	assign LINEOUT_signals[27] = ((current_state == Z_state) & (SW == 4'b0000)) | //Eflat dom7
											((current_state == X_state) & (SW == 4'b0101)) |
											((current_state == C_state) & (SW == 4'b1010)) |
											((current_state == V_state) & (SW == 4'b0011)) |
											((current_state == B_state) & (SW == 4'b1000)) |
											((current_state == N_state) & (SW == 4'b0001)) |
											((current_state == M_state) & (SW == 4'b0110)) |
											((current_state == COMMA_state) & (SW == 4'b1011)) |
											((current_state == PERIOD_state) & (SW == 4'b0100));
	
	assign LINEOUT_signals[28] = ((current_state == Z_state) & (SW == 4'd1)) | //Edom7
											((current_state == X_state) & (SW == 4'd6)) |
											((current_state == C_state) & (SW == 4'd11)) |
											((current_state == V_state) & (SW == 4'd4)) |
											((current_state == B_state) & (SW == 4'd9)) |
											((current_state == N_state) & (SW == 4'd2)) |
											((current_state == M_state) & (SW == 4'd7)) |
											((current_state == COMMA_state) & (SW == 4'd0)) |
											((current_state == PERIOD_state) & (SW == 4'd5));
	
	assign LINEOUT_signals[29] = ((current_state == Z_state) & (SW == 4'd2)) | //F dom7
											((current_state == X_state) & (SW == 4'd7)) |
											((current_state == C_state) & (SW == 4'd0)) |
											((current_state == V_state) & (SW == 4'd5)) |
											((current_state == B_state) & (SW == 4'd10)) |
											((current_state == N_state) & (SW == 4'd3)) |
											((current_state == M_state) & (SW == 4'd8)) |
											((current_state == COMMA_state) & (SW == 4'd1)) |
											((current_state == PERIOD_state) & (SW == 4'd6));
		
	assign LINEOUT_signals[30] = ((current_state == Z_state) & (SW == 4'd3)) |	//Fsharp dom7
											((current_state == X_state) & (SW == 4'd8)) |
											((current_state == C_state) & (SW == 4'd1)) |
											((current_state == V_state) & (SW == 4'd6)) |
											((current_state == B_state) & (SW == 4'd11)) |
											((current_state == N_state) & (SW == 4'd4)) |
											((current_state == M_state) & (SW == 4'd9)) |
											((current_state == COMMA_state) & (SW == 4'd2)) |
											((current_state == PERIOD_state) & (SW == 4'd7));
	
	assign LINEOUT_signals[31] = ((current_state == Z_state) & (SW == 4'd4)) | //G dom7
											((current_state == X_state) & (SW == 4'd9)) |
											((current_state == C_state) & (SW == 4'd2)) |
											((current_state == V_state) & (SW == 4'd7)) |
											((current_state == B_state) & (SW == 4'd0)) |
											((current_state == N_state) & (SW == 4'd5)) |
											((current_state == M_state) & (SW == 4'd10)) |
											((current_state == COMMA_state) & (SW == 4'd3)) |
											((current_state == PERIOD_state) & (SW == 4'd8));
	
	assign LINEOUT_signals[32] = ((current_state == Z_state) & (SW == 4'd5)) | //Gsharp dom7
											((current_state == X_state) & (SW == 4'd10)) |
											((current_state == C_state) & (SW == 4'd3)) |
											((current_state == V_state) & (SW == 4'd8)) |
											((current_state == B_state) & (SW == 4'd1)) |
											((current_state == N_state) & (SW == 4'd6)) |
											((current_state == M_state) & (SW == 4'd11)) |
											((current_state == COMMA_state) & (SW == 4'd4)) |
											((current_state == PERIOD_state) & (SW == 4'd9));
	
	assign LINEOUT_signals[33] = ((current_state == Z_state) & (SW == 4'd6)) | //A dom7
											((current_state == X_state) & (SW == 4'd11)) |
											((current_state == C_state) & (SW == 4'd4)) |
											((current_state == V_state) & (SW == 4'd9)) |
											((current_state == B_state) & (SW == 4'd2)) |
											((current_state == N_state) & (SW == 4'd7)) |
											((current_state == M_state) & (SW == 4'd0)) |
											((current_state == COMMA_state) & (SW == 4'd5)) |
											((current_state == PERIOD_state) & (SW == 4'd10));
	
	assign LINEOUT_signals[34] = ((current_state == Z_state) & (SW == 4'd7)) | //B flat dom7
											((current_state == X_state) & (SW == 4'd0)) |
											((current_state == C_state) & (SW == 4'd5)) |
											((current_state == V_state) & (SW == 4'd10)) |
											((current_state == B_state) & (SW == 4'd3)) |
											((current_state == N_state) & (SW == 4'd8)) |
											((current_state == M_state) & (SW == 4'd1)) |
											((current_state == COMMA_state) & (SW == 4'd6)) |
											((current_state == PERIOD_state) & (SW == 4'd11));
	
	assign LINEOUT_signals[35] =  ((current_state == Z_state) & (SW == 4'd8)) | //B dom7
											((current_state == X_state) & (SW == 4'd1)) |
											((current_state == C_state) & (SW == 4'd6)) |
											((current_state == V_state) & (SW == 4'd11)) |
											((current_state == B_state) & (SW == 4'd4)) |
											((current_state == N_state) & (SW == 4'd9)) |
											((current_state == M_state) & (SW == 4'd2)) |
											((current_state == COMMA_state) & (SW == 4'd7)) |
											((current_state == PERIOD_state) & (SW == 4'd0));	
											
										
	
endmodule


