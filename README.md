# DopplerEffect2D

A version of an audio stream player 2D node for the Godot game engine which applies the doppler effect whenever the  emitter node or listener node are moving in relationship to one another. The implementation is entirely doen in GDScript.

for more information please on the Doppler effect and the math used to implement it see: https://www.grc.nasa.gov/www/k-12/airplane/doppler.html

# Dependencies

Godot 4.4 or newer.

# Getting Started

## Existing 2D scene

1) install the add-in using the Godot asset library.

2) Select an existing 2D scene.

3) Create a new or select a Camera2D node, and then create a new AudioListener2D node as a child of the Camera2D node.

4) Create a new DopplerEffectPlayer node. If you are working with an existing scene, you can attach the DopplerEffectPlyer as a child of any 2D node that moves in relationship to your camera. (I suggest a fast moving object so you can hear the effect.)

5) Load a looping sound into the new DopplerEffectPlayer node. Sirens are good cadndidates so are droning loops and low hiss sounds for projectiles or vehicles.

6) Look for the Pixels Per Meter property and adjust that to match the scale of your scene.

7) You may optionally select the AudioListener2D node, otherwise the DopplerEffectPlayer node will automatically use the first listener it finds.

## New 2D Scene

Note: this is nearly the same as the example scene provided with the add-on.

1) install the add-in using the Godot asset library.

2) Create a new 2D scene.

3) Create a new Camera2D node, and then create a new AudioListener2D node as a child of the Camera2D node.

4) Create Sprite2D node and use the "Godot.SVG" icon as a texture.

5) Create a new DopplerEffectPlayer node. Create a new DopplerEffectPlayer node as a child of the Sprite2D node.

6) Load a looping sound into the new DopplerEffectPlayer node. Sirens are good cadndidates so are droning loops and low hiss sounds for projectiles or vehicles.

7) Create a new AnimationPlayer node.

8) Use the animation player to animate your SpritNode's position so it passes by (Not Through!) the center of the camera.

9) Run the scene.

