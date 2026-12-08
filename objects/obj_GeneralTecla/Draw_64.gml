 if (global.EnergyBlackout) exit;
 if (variable_global_exists("game_paused") && global.game_paused) exit;

 var _gw = display_get_gui_width();
 var _gh = display_get_gui_height();
 var _s  = min(_gw / 1280, _gh / 720);
 var _ox = (_gw - 1280 * _s) / 2;
 var _oy = (_gh - 720 * _s) / 2;

 var _old_col   = draw_get_colour();
 var _old_alpha = draw_get_alpha();
 var _old_ha    = draw_get_halign();
 var _old_va    = draw_get_valign();
 var _old_font  = draw_get_font(); 

 // A. Símbolo "!" parpadeante (visible en oficina y en cámaras, sin tapar reloj ni pausa)
 if (mostrar_alerta) {
     var _cx = _ox + 300 * _s; 
     var _cy = _oy + 60 * _s;
     var _r  = 28 * _s;

     draw_set_alpha(0.95);
     draw_set_colour((cuerda <= 0) ? c_red : c_yellow);
     draw_triangle(_cx, _cy - _r, _cx - _r, _cy + _r * 0.85, _cx + _r, 
     _cy + _r * 0.85, false);

     draw_set_colour(c_black);
     draw_triangle(_cx, _cy - _r, _cx - _r, _cy + _r * 0.85, _cx + _r,   
     _cy + _r * 0.85, true);

     draw_set_font(fnt_Privacidad);
     draw_set_halign(fa_center);
     draw_set_valign(fa_middle); 
     draw_text_transformed(_cx, _cy + 5 * _s, "!", 1.8 * _s, 1.8 * _s,
     0);
 }

 // B. Botón "DAR CUERDA" y medidor (solo dentro de Cam 17)
 if (global.CameraUp == 1 && global.blockCam == 0 && global.CamaraActiva
 == camara_objetivo) {
     var _x1 = _ox + btn_x1 * _s; 
     var _y1 = _oy + btn_y1 * _s;
     var _x2 = _ox + btn_x2 * _s;
     var _y2 = _oy + btn_y2 * _s;

     draw_set_alpha(0.82);
     draw_set_colour(dando_cuerda ? make_colour_rgb(40, 110, 40) : 
     make_colour_rgb(25, 25, 25));                                       
     draw_rectangle(_x1, _y1, _x2, _y2, false);                          
                                                                         
     draw_set_alpha(1);                                                  
     draw_set_colour((cuerda <= umbral_alerta) ? c_red : c_white);       
     draw_rectangle(_x1, _y1, _x2, _y2, true);                           
                                                                         
     draw_set_font(fnt_Privacidad);                                      
     draw_set_halign(fa_center);                                         
     draw_set_valign(fa_middle);                                         
     draw_set_colour(c_white);                                           
     draw_text_transformed((_x1 + _x2) / 2, _y1 + 26 * _s, "DAR CUERDA", 
     1.15 * _s, 1.15 * _s, 0);                                           
                                                                         
     var _bx1 = _x1 + 16 * _s;                                           
     var _by1 = _y1 + 52 * _s;                                           
     var _bx2 = _x2 - 16 * _s;                                           
     var _by2 = _y2 - 14 * _s;                                           
     var _pct = clamp(cuerda / cuerda_max, 0, 1);                        
                                                                         
     draw_set_colour(c_dkgray);                                          
     draw_rectangle(_bx1, _by1, _bx2, _by2, false);                      
                                                                         
     draw_set_colour((_pct > 0.35) ? c_lime : ((_pct > 0.15) ? c_yellow :
     c_red));                                                            
     if (_pct > 0) {                                                     
         draw_rectangle(_bx1, _by1, _bx1 + (_bx2 - _bx1) * _pct, _by2,   
         false);                                                         
     }                                                                   
     draw_set_colour(c_white);                                           
     draw_rectangle(_bx1, _by1, _bx2, _by2, true);                       
 }                                                                       
                                                                         
 draw_set_colour(_old_col);                                              
 draw_set_alpha(_old_alpha);                                             
 draw_set_halign(_old_ha);                                               
 draw_set_valign(_old_va);                                               
 draw_set_font(_old_font);    