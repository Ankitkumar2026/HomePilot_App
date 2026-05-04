#ifndef LED_H
#define LED_H

void led_init();
void led_toggle();
void set_brightness(int val);
int get_state();

#endif