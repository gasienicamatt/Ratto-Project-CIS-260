/// @description Insert description here
// You can write your code in this editor
direct = 90 // starting direction, angle
cw = 1 // spin speed
presses = 0.5

radius = 45
centerX = 80
centerY = 45

margin = 6 //margin of input error for geting the point
beat = 50 // easy 10,medium 25, hard 50, impossible 100

point = direct + random_range(90,30) * cw

angle1 = point_direction(centerX,centerY,centerX + lengthdir_x(radius,point),centerY + lengthdir_y(radius,point))//player
angle2 = point_direction(centerX,centerY,centerX + lengthdir_x(radius,direct),centerY + lengthdir_y(radius,direct))//circle
angletimer = angle_difference(angle1,angle2)+margin

wait = 3