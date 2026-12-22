// Obudowa wyświetlacza TFT 2,8" (ILI9341 + XPT2046) + ESP32 DevKit 30 pin
// na wspólnej płytce PCB (../SakuraVESC-pcb), na kierownicę Kukirin G4 (Ø ~31 mm).
//
// Układ współrzędnych obudowy:
//   x = szerokość (ekran poziomo), y = wysokość (+y = góra), z = głębokość
//   z = 0 to przednia ściana (twarz ekranu), +z w stronę kierownicy.
//   Środek płytki TFT = (0, 0). Lewo/prawo jak dla patrzącego na ekran.
//   Ten układ jest lewoskrętny, więc wynik jest odbijany raz, na końcu pliku:
//   w STL i na podglądzie x ma przeciwny znak.
//
// Stos od przodu: ramka, pianka, TFT, płytka PCB, ESP32, pokrywa.
//
// Części (zmienna `part`):
//   "assembly" / "exploded"  złożenie z makietami / widok rozstrzelony
//   "front"   korpus (drukować twarzą do stołu)
//   "back"    pokrywa (zewnętrzną stroną do stołu)
//   "saddle", "cap"  obejma (druk na boku)
//   "test"    niska ramka do przymiarki TFT (wydrukować najpierw)
//   "print"   wszystkie części ułożone do druku
//   "stack"   same makiety elektroniki
//   "check_*" części wspólne brył (powinny być puste)

part = "assembly";

$fn = 72;

/* [TFT 2,8", zmierzone 2026-12-22] */
tft_pcb       = [86, 50];
tft_pcb_t     = 1.7;
tft_glass     = [68.8, 51];  // szkło wyższe od płytki, przyjęte symetrycznie
tft_glass_left = 7.2;        // lewa krawędź płytki (złącze SD) -> szkło; od prawej (14 pinów) 10
tft_total_t   = 6.0;         // szkło + płytka
tft_sd_h      = 3.0;         // 9 mm w miejscu slotu SD minus 6 mm
// Okno: środek od lewej krawędzi płytki (złącze SD), 38,1 jak na rysunku MSP2807.
// Mierzone od prawej krawędzi (14 pinów): 48,5 i 47,3, średnia 47,9; 86 - 47,9 = 38,1.
win           = [60, 47];
win_cx_left   = 38.1;
tft_hdr_right = 2.27;        // rząd 14 pinów -> prawa krawędź płytki: 1 mm + pół plastiku 2,54

/* [Płytka PCB SakuraVESC i ESP32] */
perf          = [66, 50];
perf_t        = 1.6;
perf_gap      = 5;           // tył płytki TFT -> płytka PCB
perf_hdr_edge = 1.3;         // rząd 14 pinów -> prawa krawędź płytki PCB
esp_pcb       = [51.5, 28.3]; // typowy DevKit 30 pin (NIEZMIERZONE)
esp_pcb_t     = 1.6;
esp_plastic   = 2.5;         // plastik goldpinów pod ESP32
esp_comp_h    = 3.5;         // najwyższy element ESP32
esp_cy        = 6.35;        // wolne miejsce na kable u dołu
esp_left      = 0.4;         // lewa krawędź płytki PCB -> ESP32

/* [Obudowa] */
bezel      = 2.0;
glass_gap  = 0.5;            // ściśnięta pianka / silikon między ramką a szkłem
fit        = 0.3;
wall       = 4.6;            // mieści rowek uszczelki
D          = 26;             // głębokość korpusu
back_t     = 3;
corner_r   = 5;
edge_ch    = 1.2;
lip_h      = 3;              // kołnierz centrujący pokrywę
lip_t      = 1.6;
lip_fit    = 0.25;

/* [Uszczelka: sznur gumowy / silikonowy Ø2] */
seal_w     = 2.3;
seal_d     = 1.5;            // sznur wystaje 0,5 mm = 25% ścisku

/* [Śruby obudowy] */
lid_x      = [-40, 0, 40];   // 6x M3x12 poza linią uszczelki
ear_r      = 4;
ear_out    = 1.8;            // oś śruby poza ścianą
ear_len    = 12;
pilot_d    = 2.5;            // wkręt M3 w plastik
clear_d    = 3.4;
tft_scr_dx = 2.4;            // 4x M3x6 z podkładką, obok krawędzi płytki TFT
tft_scr_y  = 21.8;           // 0,5 mm luzu podkładki do plastiku złącza 14 pin
tft_scr_wall = 3.8;          // oś wkrętu TFT -> ściana: podkładka Ø7 (3,5) + 0,3 luzu
boss_r     = 3.1;

/* [Kable w dolnej ściance: x, średnica] */
// kolejno: buzzer, główny 8-żyłowy, manetka, obie klamki razem, przełącznik
cables = [[-32, 5], [-12, 7], [10, 5], [20, 5], [30, 5]];

/* [Słupki pokrywy na płytkę PCB] */
post       = [4, 3.5];
post_gap   = 0.7;            // pianka 1 mm

/* [Obejma] */
bar_d        = 31;
bar_clear    = 1.0;        // na średnicy: guma / taśma 0,5 mm
clamp_w      = 20;         // szerokość obejmy (wzdłuż kierownicy)
clamp_wall   = 5;
mount_gap    = 8;          // od tyłu obudowy do kierownicy
mount_screw_y = 18;        // 2x M3 z wnętrza obudowy w siodło
insert_d     = 4.0;        // otwór pod wtopkę M3 (lub 2,5 pod wkręt samogwintujący)
insert_depth = 6.5;
mount_clear_d = 3.4;
bolt_d       = 4.5;        // 2x M4 zaciskające obejmę
bolt_head_d  = 8.5;
nut_af       = 7.3;        // nakrętka M4 (pod klucz 7)
nut_t        = 3.6;
split_gap    = 1.0;
ear_h        = 9.5;

// ---------- wartości pochodne ----------
cav    = [tft_pcb.x + 2*(tft_scr_dx + tft_scr_wall), max(tft_pcb.y, tft_glass.y) + 2*fit];
outer  = cav + [2*wall, 2*wall];
D_tot  = D + back_t;
z_pcb_front = bezel + glass_gap + tft_total_t - tft_pcb_t;
z_pcb_back  = z_pcb_front + tft_pcb_t;
z_perf      = z_pcb_back + perf_gap;
z_perf_back = z_perf + perf_t;
z_esp       = z_perf_back + esp_plastic;
z_esp_top   = z_esp + esp_pcb_t + esp_comp_h;
glass_cx  = -tft_pcb.x/2 + tft_glass_left + tft_glass.x/2;
win_cx    = -tft_pcb.x/2 + win_cx_left;
hdr_x     = tft_pcb.x/2 - tft_hdr_right;
perf_x1   = hdr_x + perf_hdr_edge;
perf_x0   = perf_x1 - perf.x;
esp_cx    = perf_x0 + esp_left + esp_pcb.x/2;
cable_z   = (z_perf_back + D - seal_d) / 2;
ear_y     = outer.y/2 + ear_out;
tft_scr_x = tft_pcb.x/2 + tft_scr_dx;
r_bore    = (bar_d + bar_clear) / 2;
r_out     = r_bore + clamp_wall;
v_top     = r_bore + mount_gap;
blk_w     = 2*(mount_screw_y + 5);
u_bolt    = r_bore + 5.5;
ear_u     = u_bolt + 5;
nut_v     = split_gap/2 + 4.5;
bar_z     = D_tot + v_top;                  // oś kierownicy w układzie obudowy

echo(str("Obudowa: ", outer.x, " x ", outer.y, " (z uszami ", 2*(ear_y + ear_r), ") x ", D_tot, " mm"));
echo(str("Luz ESP32 - pokrywa: ", D - z_esp_top, " mm, kable: z = ", cable_z));

// ---------- pomocnicze ----------
module rrect(s, r) {
    r2 = min(r, min(s.x, s.y)/2 - 0.01);
    offset(r2) square([s.x - 2*r2, s.y - 2*r2], center = true);
}

// ---------- korpus ----------
module front_shell() {
    difference() {
        union() {
            difference() {
                union() {
                    hull() {
                        linear_extrude(0.01) rrect(outer - [2*edge_ch, 2*edge_ch], corner_r - edge_ch);
                        translate([0, 0, edge_ch]) linear_extrude(D - edge_ch) rrect(outer, corner_r);
                    }
                    // uszy śrub pokrywy, od spodu skos do druku bez podpór
                    for (x = lid_x, s = [-1, 1]) hull() {
                        translate([x, s*ear_y, D - ear_len]) cylinder(r = ear_r, h = ear_len);
                        translate([x, s*(outer.y/2 - ear_r), D - ear_len - 6]) cylinder(r = ear_r, h = 1);
                    }
                }
                translate([0, 0, bezel]) linear_extrude(D) rrect(cav, 1);
            }
            tft_bosses();
        }
        // okno z fazką 45°
        translate([win_cx, 0, 0]) hull() {
            translate([0, 0, bezel]) linear_extrude(0.02) square(win, center = true);
            translate([0, 0, -0.01]) linear_extrude(0.01) square(win + [2*bezel, 2*bezel], center = true);
        }
        // rowek uszczelki
        translate([0, 0, D - seal_d]) linear_extrude(seal_d + 1) difference() {
            rrect(cav + [wall + seal_w, wall + seal_w], 3.6);
            rrect(cav + [wall - seal_w, wall - seal_w], 3.6 - seal_w);
        }
        for (x = lid_x, s = [-1, 1])
            translate([x, s*ear_y, D - 10.5]) cylinder(d = pilot_d, h = 11);
        for (sx = [-1, 1], sy = [-1, 1])
            translate([sx*tft_scr_x, sy*tft_scr_y, bezel - 1]) cylinder(d = pilot_d, h = D);
        for (c = cables)
            translate([c[0], -outer.y/2, cable_z]) rotate([90, 0, 0])
                cylinder(d = c[1], h = 3*wall, center = true);
    }
}

// Narożniki: kolumna pod wkręt obok płytki TFT i półka pod róg płytki.
module tft_bosses() {
    y0 = tft_scr_y - boss_r;
    x0 = tft_pcb.x/2 + fit;
    for (sx = [-1, 1], sy = [-1, 1]) scale([sx, sy, 1]) {
        translate([x0, y0, bezel - 0.01])
            cube([cav.x/2 - x0 + 0.5, cav.y/2 - y0 + 0.5, z_pcb_back - 0.3 - bezel]);
        translate([x0 - 4.5, y0 + 0.6, bezel - 0.01])
            cube([5, cav.y/2 - y0, z_pcb_front - 0.1 - bezel]);
    }
}

// ---------- pokrywa tylna (w układzie obudowy) ----------
module back_cover() {
    lo = cav - [2*lip_fit, 2*lip_fit];
    difference() {
        union() {
            translate([0, 0, D]) linear_extrude(back_t) {
                rrect(outer, corner_r);
                for (x = lid_x, s = [-1, 1]) hull() {
                    translate([x, s*ear_y]) circle(ear_r);
                    translate([x, s*(outer.y/2 - ear_r)]) circle(ear_r);
                }
            }
            translate([0, 0, D - lip_h]) linear_extrude(lip_h + 0.01) difference() {
                rrect(lo, 0.8);
                rrect(lo - [2*lip_t, 2*lip_t], 0.2);
            }
            // słupki dociskające rogi płytki PCB przez piankę
            for (x = [perf_x0 + 0.5, perf_x1 - post.x - 0.5], s = [-1, 1])
                translate([x, s > 0 ? perf.y/2 - 0.3 - post.y : -perf.y/2 + 0.3, z_perf_back + post_gap])
                    cube([post.x, post.y, D - z_perf_back - post_gap + 0.01]);
        }
        for (x = lid_x, s = [-1, 1])
            translate([x, s*ear_y, D - 1]) cylinder(d = clear_d, h = back_t + 2);
        // kable przechodzą pod kołnierzem
        for (c = cables)
            translate([c[0], -cav.y/2, cable_z]) rotate([90, 0, 0])
                cylinder(d = c[1] + 1, h = 8, center = true);
        // śruby obejmy, łby stożkowe wpuszczone od środka
        for (s = [-1, 1]) translate([0, s*mount_screw_y, D]) {
            translate([0, 0, -1]) cylinder(d = mount_clear_d, h = back_t + 2);
            translate([0, 0, -0.01]) cylinder(d1 = 6.6, d2 = mount_clear_d, h = 1.8);
        }
    }
}

// ---------- obejma (układ lokalny: oś kierownicy = x, obudowa w +v) ----------
module saddle_2d() {
    difference() {
        intersection() {
            hull() {
                translate([-blk_w/2, v_top - 8]) square([blk_w, 8]);
                circle(r_out);
                translate([-ear_u, split_gap/2]) square([2*ear_u, ear_h]);
            }
            translate([-100, split_gap/2]) square([200, 100]);
        }
        circle(r_bore);
    }
}

module cap_2d() {
    difference() {
        intersection() {
            hull() {
                circle(r_out);
                translate([-ear_u, -split_gap/2 - ear_h]) square([2*ear_u, ear_h]);
            }
            translate([-100, -100 - split_gap/2]) square([200, 100]);
        }
        circle(r_bore);
    }
}

// lokalnie: profil w XY (u, v), wytłoczenie wzdłuż Z (= oś kierownicy)
module saddle_local() {
    difference() {
        translate([0, 0, -clamp_w/2]) linear_extrude(clamp_w) saddle_2d();
        for (s = [-1, 1]) {
            // śruby M4 + kieszeń na nakrętkę wsuwaną z boku
            translate([s*u_bolt, 0, 0]) rotate([-90, 0, 0]) cylinder(d = bolt_d, h = nut_v + nut_t/2 + 5);
            translate([s*u_bolt, nut_v, 0]) hull() {
                rotate([-90, 0, 0]) cylinder(d = nut_af / cos(30), h = nut_t, center = true, $fn = 6);
                translate([s*20, 0, 0]) rotate([-90, 0, 0]) cylinder(d = nut_af / cos(30), h = nut_t, center = true, $fn = 6);
            }
            // wtopki M3 od strony obudowy
            translate([s*mount_screw_y, v_top - insert_depth, 0]) rotate([-90, 0, 0])
                cylinder(d = insert_d, h = insert_depth + 0.01);
        }
    }
}

module cap_local() {
    difference() {
        translate([0, 0, -clamp_w/2]) linear_extrude(clamp_w) cap_2d();
        for (s = [-1, 1]) {
            translate([s*u_bolt, -40, 0]) rotate([-90, 0, 0]) cylinder(d = bolt_d, h = 41);
            translate([s*u_bolt, -40, 0]) rotate([-90, 0, 0]) cylinder(d = bolt_head_d, h = 40 - split_gap/2 - 6.5);
        }
    }
}

// lokalny -> obudowa: u = y, v = -z (obudowa przed kierownicą), oś = x
module to_case() {
    translate([0, 0, bar_z]) rotate([0, 0, 0]) multmatrix([[0, 0, 1, 0], [1, 0, 0, 0], [0, -1, 0, 0], [0, 0, 0, 1]]) children();
}

// ---------- makiety ----------
module dummy_tft() {
    color("darkred") translate([0, 0, z_pcb_front]) linear_extrude(tft_pcb_t) square(tft_pcb, center = true);
    color("#222") translate([glass_cx, 0, bezel + glass_gap]) linear_extrude(tft_total_t - tft_pcb_t) square(tft_glass, center = true);
    color("#2a6fd6") translate([win_cx, 0, bezel + glass_gap - 0.05]) linear_extrude(0.1) square([59, 47], center = true);
    // złącze 14 pin i slot SD (położenie slotu orientacyjne)
    color("#111") translate([hdr_x, 0, z_pcb_back]) linear_extrude(2.5) square([2.5, 35.56], center = true);
    color("gold") for (i = [0:13]) translate([hdr_x, (i - 6.5)*2.54, z_pcb_back]) linear_extrude(8.5) square(0.64, center = true);
    color("silver") translate([-20, 0, z_pcb_back]) linear_extrude(tft_sd_h) square([28, 26], center = true);
}

module dummy_board() {
    color("#2e7d4f") translate([perf_x0, -perf.y/2, z_perf]) cube([perf.x, perf.y, perf_t]);
    color("#111") for (s = [-1, 1]) translate([esp_cx, esp_cy + s*12.7, z_perf_back]) linear_extrude(esp_plastic) square([38.1, 2.5], center = true);
    color("#1a3a8a") translate([esp_cx, esp_cy, z_esp]) linear_extrude(esp_pcb_t) square(esp_pcb, center = true);
    color("silver") translate([esp_cx + esp_pcb.x/2 - 13, esp_cy, z_esp + esp_pcb_t]) linear_extrude(3.2) square([25, 18], center = true);
    color("silver") translate([esp_cx - esp_pcb.x/2 + 2.5, esp_cy, z_esp + esp_pcb_t]) linear_extrude(esp_comp_h) square([6, 8], center = true);
    // najwyższe elementy PCB: zworka JP1 (8,6 mm) i kondensator C1 (Ø6,3 x 7,7 mm)
    color("#111") translate([perf_x0 + 6.0, -perf.y/2 + 12.8, z_perf_back]) linear_extrude(8.6) square([2.5, 5], center = true);
    color("silver") translate([perf_x0 + 25, -perf.y/2 + 11.3, z_perf_back]) cylinder(d = 6.3, h = 7.7);
}

// podkładki Ø7 i łby wkrętów M3x6 trzymających TFT
module dummy_screws() color("silver")
    for (sx = [-1, 1], sy = [-1, 1]) translate([sx*tft_scr_x, sy*tft_scr_y, z_pcb_back + 0.01]) {
        cylinder(d = 7, h = 0.5);
        cylinder(d = 5.5, h = 3);
    }

module dummy_bar() {
    color("#555", 0.6) translate([0, 0, bar_z]) rotate([0, 90, 0]) cylinder(d = bar_d, h = 180, center = true);
}

// ---------- wybór ----------
module assembly(e = 0) {
    color("#3b3f45") front_shell();
    translate([0, 0, 1.0*e]) dummy_tft();
    translate([0, 0, 1.6*e]) dummy_board();
    color("#5c636b") translate([0, 0, 2.6*e]) back_cover();
    color("#7a828c") translate([0, 0, 3.2*e]) to_case() saddle_local();
    color("#8d96a0") translate([0, 0, 4.0*e]) to_case() cap_local();
    translate([0, 0, 3.6*e]) dummy_bar();
}

// Układ opisu (x w prawo dla patrzącego, z od patrzącego) jest lewoskrętny,
// a STL prawoskrętny: odbicie daje bryłę zgodną z rzeczywistością.
// Nie dodawać mirror() w pojedynczych modułach, bo odbicie weszłoby dwa razy.
module wynik() {
    if (part == "assembly") assembly(0);
    else if (part == "exploded") assembly(25);
    else if (part == "front") front_shell();
    else if (part == "test") intersection() { front_shell(); translate([-100, -100, -1]) cube([200, 200, 1 + z_pcb_back]); }
    else if (part == "back") rotate([180, 0, 0]) translate([0, 0, -D_tot]) back_cover();
    else if (part == "saddle") translate([0, 0, clamp_w/2]) saddle_local();
    else if (part == "cap") translate([0, 0, clamp_w/2]) cap_local();
    else if (part == "stack") { dummy_tft(); dummy_board(); }
    else if (part == "check_front") intersection() { front_shell(); union() { dummy_tft(); dummy_board(); dummy_screws(); } }
    else if (part == "check_back") intersection() { back_cover(); union() { dummy_tft(); dummy_board(); dummy_screws(); } }
    else if (part == "check_lid") intersection() { front_shell(); translate([0, 0, 0.01]) back_cover(); }
    else if (part == "check_board") intersection() {
        translate([perf_x0, -perf.y/2, z_perf]) cube([perf.x - 3, perf.y, perf_t]);
        dummy_tft();
    }
    else if (part == "print") {
        front_shell();
        translate([0, 2*(ear_y + ear_r) + 6, 0]) rotate([180, 0, 0]) translate([0, 0, -D_tot]) back_cover();
        translate([outer.x/2 + 40, 10, clamp_w/2]) saddle_local();
        translate([outer.x/2 + 40, 60, clamp_w/2]) rotate([0, 0, 180]) cap_local();
    }
}
mirror([1, 0, 0]) wynik();
