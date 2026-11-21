/// @description Insert description here
// You can write your code in this editor


price = 10;
price_increase = 1.5;
lengthLevel = global.setSwordLoops-2;

calcPrice = price * price_increase * lengthLevel;

text = "[fnt_kiwi_shadow][fa_center][wave,siz,frequency,0.1]Pay "+string(calcPrice)+"[spr_ico_cheese]\nto increase length";
myText = scribble(text);
