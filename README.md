# Check In 9/12

Congrats on make the separate repo. Always make sure to add a README as you go by the way.

Ratto CIS 260 Project - V0.01

\-Resolution locked to 640 x 360 for pixel-perfect scaling to 720p, 1080p, 4k as well as to save on resolution

\-Testing the look of higher resolution pixel art with no aliasing for denser pixel-art look

\-Testing viability of physics-based weapons, using gamemakers raycast and joint physics for a mace-like main weapon, could be expanded into multiple weapons if time permits

~~-One empty graybox level with a square for the main character, oval with bounding box for the enemy and (currently not working) physics weapon~~
-Graybox level has a temp enemy, main character with an old sprite, and semi-working weapon in a physics based room

* a lot of changes to combat, physics are mostly finalized
* few more enemies with different density to test the "weight"
* Added a trail behind the sword to showcase the speed at which the sword deals damage
* Added a shadow to the main character for depth clarity
* Added huitmarkers and damage numbers
* Added health bars to enemies
* Switch the movement behavior of the player into something more physics-based
* The collision boxes have been divided into a hitbox for damage, movement
* Other small tweaks to the code



10.3.2026

* More small tweaks(physics, movement, some small visual hickups)
* Changed the way health bars are displayed to prevent screen clutter(the boxes may still be moved to the side instead of following the enemy)
* Added a basic map screen, not much interaction as of right now
* Added support for enemy movement
* Separated collision and hurt boxes. Now both player and the enemy will have a box for movement(to prevent them from clipping through each other and the walls) and their own hurtbox (for detecting player attacks)
* Changed the graphic for hit markers, instead of fading they now get deleted on the last frame of their animation
* A lot of code cleanup, especially for the player, drawing, movement, collision, debug, and other behaviors have been split into separate scripts. Other code cleanup 
* Damage now buffer and combines into a single displayed value to reduce visual noise. When a hit is detected, the buffer runs for 4 frames and collects all damage values.
* Player health bar is now displayed, the player can get damaged and die which returns the player to the map screen

10.08.2026
* Enemies can now use states for their AI behavior. This allows them to have a sort of personality and gives the player something to keep track of. Each enemy will have their own set of behaviors but the base code will be inherited from its enemy parent.
* Added sprites for the sheep enemy, it now walks, has a panic animation for when it’s hurt, and has a “dying” animation for when its health hits 0.


10.10.2026
* Changed some sprites to make sure they display better

10.31.2026
* Added a base for the forest level with its own tilesheet
* Added a mole enemy with its behaviors
* Redid the collision boxes for each enemy and the collission detection for the player and enemies
* Forest level is populated with walls based on the tiles used 
* Enemy walk path now won't taget the wall
* Corrected physics for the sword(again)
* A lot of performance fixes

11.07.2026
* Added exp gain
* Added currency gain (cheese)
* The sword now has actual visual representation of the sword made of 3 segments that replace the physics objects used for damaging enemies
* You can now level up. The player gains skill points when leveling up (cannot be allocated as of rn)
* Added pickups, cheese, with corresponding animations
* Added a rough version of a map used for the shopkeeper, here the player will be able to purchase items and upgrade their sword
* Finalized forest sprites
* Added shop to the map

11.12.2026
* UI rework
* EXP bar rework and HP rework to lower the size taken on the screen while increasing the contrast so the player can still easily see their stats

11.26.2026
* Changed the shop from a 2D RPG style to side view with multiple flat rooms
* Added a bigger version of the main character with their own (non-functional) sword
* Added a way to go from room to room

12.05.2026
* You can upgrade your sword in the shop for 10 cheese each
* Changed the amount of cheese given so the progression in final prototype can be experienced a bit faster 
* Added a path leading back to the main map in the forest level
* Fixed enemeis sometimes facing the wrong way
* The sword present in the shop room now reacts to player mouse movement
* Changed the graphics for the shop keeper and the blacksmiths
* Exported a playable .exe version and uploaded it to the github repo as well as the powerpoint, and updated documentation redone with a markdown template 

