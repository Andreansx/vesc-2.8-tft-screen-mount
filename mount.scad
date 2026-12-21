// Obudowa wyświetlacza TFT 2,8" (ILI9341 + XPT2046) + ESP32 DevKit
// na kierownicę Kukirin G4 (Ø ~31 mm), jedna obejma.
//
// Układ współrzędnych obudowy:
//   x = szerokość (ekran poziomo), y = wysokość (+y = góra), z = głębokość
//   z = 0 to przednia ściana (twarz ekranu), +z w stronę kierownicy.
//
// Części (zmienna `part`):
//   "assembly"  złożenie z makietami TFT, ESP32 i kierownicy
//   "exploded"  widok rozstrzelony
//   "front"     korpus z oknem (drukować twarzą do stołu, tak jak jest)
//   "back"      pokrywa tylna (obrócona do druku: zewnętrzna strona na stole)
//   "saddle"    dolna część obejmy, przykręcana do pokrywy (druk na boku)
//   "cap"       górna część obejmy (druk na boku)
//   "print"     wszystkie części ułożone do druku

part = "assembly";

$fn = 72;

/* [TFT 2,8" ILI9341] */
tft_pcb      = [86, 50];   // płytka
tft_pcb_t    = 1.6;
tft_glass    = [69, 50];   // wyświetlacz (szkło + podświetlenie + dotyk)
tft_glass_off = 6;         // od krawędzi płytki do "górnej" krawędzi wyświetlacza
tft_glass_t  = 4.0;        // grubość wyświetlacza nad płytką (zmierzyć!)
tft_active   = [57.6, 43.2]; // obszar aktywny 2,8" 4:3
tft_active_off = [0, 0];   // przesunięcie obszaru aktywnego względem środka szkła
window_margin = 0.8;       // okno większe od obszaru aktywnego (ramka nie dociska dotyku)
tft_margin_right = true;   // 11 mm margines (złącze) po prawej; false = po lewej

/* [ESP32 DevKit] */
esp_pcb      = [55, 28.5]; // DevKitC 38 pin ~54,4x27,9; DOIT 30 pin ~51,5x28,3
esp_pcb_t    = 1.6;
esp_lift     = 4;          // odstęp płytki ESP32 od pokrywy (podkładki)
esp_wall_gap = 2.5;        // od lewej ścianki do krawędzi płytki ESP32 (strona USB)
esp_usb_open = true;       // otwór na micro-USB w lewej ściance

/* [Obudowa] */
wall       = 2.2;
bezel      = 2.0;          // grubość przedniej ścianki
fit        = 0.3;          // luz płytki TFT na stronę
back_space = 20;           // wolna głębokość za płytką TFT (ESP32 + kable)
back_t     = 2.5;          // grubość pokrywy
corner_r   = 3.5;
edge_ch    = 1.0;          // fazka przedniej krawędzi
skirt_h    = 6;            // kołnierz pokrywy wchodzący do korpusu
skirt_t    = 1.8;
skirt_fit  = 0.2;
pillar     = 5;            // słupki dociskające rogi płytki TFT
pillar_gap = 0.5;          // szczelina na piankę / podkładkę
lid_screw_x = 30;          // 4 wkręty M3 (2 góra, 2 dół)
lid_screw_d = 3.3;
lid_pilot_d = 2.5;         // pod wkręt samogwintujący M3

/* [Kable] */
side_hole_d   = 6;         // lewa i prawa ścianka
side_hole_y   = -12;
bottom_hole_d = 8;         // dolna ścianka (główny przewód 8-pin)
bottom_hole_x = 0;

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
cav    = tft_pcb + [2*fit, 2*fit];
outer  = cav + [2*wall, 2*wall];
z_pcb_front = bezel + tft_glass_t;
z_pcb_back  = z_pcb_front + tft_pcb_t;
D      = z_pcb_back + back_space;           // głębokość korpusu
D_tot  = D + back_t;
sx     = tft_margin_right ? 1 : -1;
glass_cx  = sx * (-tft_pcb.x/2 + tft_glass_off + tft_glass.x/2);
active_c  = [glass_cx + sx*tft_active_off.x, tft_active_off.y];
win       = tft_active + [2*window_margin, 2*window_margin];
cable_z   = (z_pcb_back + D - skirt_h) / 2;
skirt_o   = cav - [2*skirt_fit, 2*skirt_fit];
esp_x0    = -cav.x/2 + esp_wall_gap;        // lewa krawędź płytki ESP32
esp_cx    = esp_x0 + esp_pcb.x/2;
esp_pcb_z = D - esp_lift - esp_pcb_t;       // strona elementów (do TFT)
usb_z     = esp_pcb_z - 1.6;
usb_open  = [12, 8];
r_bore    = (bar_d + bar_clear) / 2;
r_out     = r_bore + clamp_wall;
v_top     = r_bore + mount_gap;
blk_w     = 2*(mount_screw_y + 5);
u_bolt    = r_bore + 5.5;
ear_u     = u_bolt + 5;
nut_v     = split_gap/2 + 4.5;
bar_z     = D_tot + v_top;                  // oś kierownicy w układzie obudowy

echo(str("Obudowa: ", outer.x, " x ", outer.y, " x ", D_tot, " mm, kierownica ",
         bar_z, " mm za twarzą ekranu"));

// ---------- pomocnicze ----------
module rrect(s, r) {
    r2 = min(r, min(s.x, s.y)/2 - 0.01);
    offset(r2) square([s.x - 2*r2, s.y - 2*r2], center = true);
}

// ---------- korpus ----------
module front_shell() {
    difference() {
        hull() {
            linear_extrude(0.01) rrect(outer - [2*edge_ch, 2*edge_ch], corner_r - edge_ch);
            translate([0, 0, edge_ch]) linear_extrude(D - edge_ch) rrect(outer, corner_r);
        }
        // komora
        translate([0, 0, bezel]) linear_extrude(D) rrect(cav, 0.5);
        // okno z fazką 45°
        translate([active_c.x, active_c.y, 0])
            hull() {
                translate([0, 0, bezel - 0.01]) linear_extrude(0.02 + 0.01) square(win, center = true);
                translate([0, 0, -0.01]) linear_extrude(0.01) square(win + [2*bezel, 2*bezel], center = true);
            }
        // otwory na kable: boki
        for (s = [-1, 1])
            translate([s*outer.x/2, side_hole_y, cable_z])
                rotate([0, 90, 0]) cylinder(d = side_hole_d, h = 4*wall, center = true);
        // otwór na kable: dół
        translate([bottom_hole_x, -outer.y/2, cable_z])
            rotate([90, 0, 0]) cylinder(d = bottom_hole_d, h = 4*wall, center = true);
        // micro-USB ESP32
        if (esp_usb_open)
            translate([-outer.x/2, 0, usb_z])
                rotate([0, 90, 0]) linear_extrude(4*wall, center = true)
                    rrect([usb_open.y, usb_open.x], 2);
        // wkręty pokrywy
        for (sxx = [-1, 1], sy = [-1, 1])
            translate([sxx*lid_screw_x, sy*outer.y/2, D - skirt_h/2])
                rotate([90, 0, 0]) cylinder(d = lid_screw_d, h = 4*wall, center = true);
    }
}

// ---------- pokrywa tylna (w układzie obudowy) ----------
module back_cover() {
    pad_t = 5;
    difference() {
        union() {
            // płyta
            translate([0, 0, D]) linear_extrude(back_t) rrect(outer, corner_r);
            // kołnierz
            translate([0, 0, D - skirt_h]) linear_extrude(skirt_h)
                difference() {
                    rrect(skirt_o, 0.4);
                    rrect(skirt_o - [2*skirt_t, 2*skirt_t], 0.2);
                }
            // nadlewy pod wkręty pokrywy
            for (sxx = [-1, 1], sy = [-1, 1])
                translate([sxx*lid_screw_x - 3.5, sy > 0 ? skirt_o.y/2 - pad_t : -skirt_o.y/2, D - skirt_h])
                    cube([7, pad_t, skirt_h]);
            // słupki dociskające rogi TFT
            for (sxx = [-1, 1], sy = [-1, 1])
                translate([sxx*(skirt_o.x/2 - pillar/2), sy*(skirt_o.y/2 - pillar/2), (z_pcb_back + pillar_gap + D)/2])
                    cube([pillar, pillar, D - z_pcb_back - pillar_gap], center = true);
            // ESP32: podkładki i narożne prowadnice
            esp_holder();
        }
        // wcięcie w kołnierzu pod USB
        if (esp_usb_open)
            translate([-skirt_o.x/2, 0, D - skirt_h/2 - 0.01])
                cube([4*skirt_t, usb_open.x, skirt_h + 0.04], center = true);
        // otwory pilotowe wkrętów pokrywy
        for (sxx = [-1, 1], sy = [-1, 1])
            translate([sxx*lid_screw_x, sy*(skirt_o.y/2 + 0.01), D - skirt_h/2])
                rotate([sy > 0 ? 90 : -90, 0, 0]) cylinder(d = lid_pilot_d, h = 6.5);
        // śruby obejmy
        for (sy = [-1, 1])
            translate([0, sy*mount_screw_y, D - 1])
                cylinder(d = mount_clear_d, h = back_t + 2);
    }
}

module esp_holder() {
    c   = 0.4;                 // luz płytki ESP32
    pad = 4;
    gt  = 1.2;                 // grubość prowadnicy
    gl  = 6;                   // długość ramienia prowadnicy
    gh  = esp_lift + esp_pcb_t + 1.5;
    L   = esp_pcb.x/2 + c;
    W   = esp_pcb.y/2 + c;
    translate([esp_cx, 0, D - gh])
        linear_extrude(gh + 0.01)
            for (sxx = [-1, 1], sy = [-1, 1]) {
                // wzdłuż długiego boku
                translate([sxx > 0 ? L - gl : -L, sy > 0 ? W : -W - gt]) square([gl, gt]);
                // na końcu od strony anteny (strona USB zostaje wolna)
                if (sxx > 0) translate([L, sy > 0 ? W - gl + gt : -W - gt]) square([gt, gl]);
            }
    // podkładki pod rogami płytki
    translate([esp_cx, 0, D - esp_lift])
        linear_extrude(esp_lift + 0.01)
            for (sxx = [-1, 1], sy = [-1, 1])
                translate([sxx*(esp_pcb.x/2 - pad/2), sy*(esp_pcb.y/2 - pad/2)]) square(pad, center = true);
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
    color("#222") translate([glass_cx, 0, bezel]) linear_extrude(tft_glass_t) square(tft_glass, center = true);
    color("#2a6fd6") translate([active_c.x, active_c.y, bezel - 0.05]) linear_extrude(0.1) square(tft_active, center = true);
    // złącze 14 pin z tyłu
    color("#111") translate([sx*(tft_pcb.x/2 - 2.5), 0, z_pcb_back]) linear_extrude(8.5) square([2.5, 36], center = true);
}

module dummy_esp() {
    color("#1a3a8a") translate([esp_cx, 0, esp_pcb_z]) linear_extrude(esp_pcb_t) square(esp_pcb, center = true);
    color("silver") translate([esp_x0 + esp_pcb.x - 18/2 - 1, 0, esp_pcb_z - 3.2]) linear_extrude(3.2) square([18, 16], center = true);
    color("silver") translate([esp_x0 + 2.5, 0, esp_pcb_z - 3]) linear_extrude(3) square([6, 8], center = true);
}

module dummy_bar() {
    color("#555", 0.6) translate([0, 0, bar_z]) rotate([0, 90, 0]) cylinder(d = bar_d, h = 180, center = true);
}

// ---------- wybór ----------
module assembly(e = 0) {
    color("#3b3f45") front_shell();
    color("#5c636b") translate([0, 0, 1.0*e]) back_cover();
    translate([0, 0, 0.3*e]) { dummy_tft(); }
    translate([0, 0, 1.0*e]) dummy_esp();
    color("#7a828c") translate([0, 0, 1.6*e]) to_case() saddle_local();
    color("#8d96a0") translate([0, 0, 2.4*e]) to_case() cap_local();
    translate([0, 0, 2.0*e]) dummy_bar();
}

if (part == "assembly") assembly(0);
else if (part == "exploded") assembly(25);
else if (part == "front") front_shell();
else if (part == "back") rotate([180, 0, 0]) translate([0, 0, -D_tot]) back_cover();
else if (part == "saddle") translate([0, 0, clamp_w/2]) saddle_local();
else if (part == "cap") translate([0, 0, clamp_w/2]) cap_local();
else if (part == "print") {
    front_shell();
    translate([0, outer.y + 8, 0]) rotate([180, 0, 0]) translate([0, 0, -D_tot]) back_cover();
    translate([outer.x/2 + 40, 10, clamp_w/2]) saddle_local();
    translate([outer.x/2 + 40, 60, clamp_w/2]) rotate([0, 0, 180]) cap_local();
}
