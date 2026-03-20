# Trial of Parandhama
#### Video Demo:  <[Trial of Parandhama](https://youtu.be/ND1F66o-Dr0)>
#### Description:
Trial of Parandhama as suggests is a trial that the player chooses to do in return for entry to Parandhama in a Game and has the player shoot and dodge to achieve victory.\
It has varied enemies, stats, spawn raise, time contraints and more to find joy in playing.
#### global.gd
This is the script which is global to all the files and scripts of the game which has multiple booleans of player movement, game win and game lose. Variables that change the main files settings are , stats, levels, trial level and difficulty mode. Then the most Important thing instance_node() function which instantiates a node. Lastly the global script handles the game time and win or lose logic as per the players progress.
### main.gd
This is the script attached to the game file which gets replayed or reloaded after each trial is passed or lost. It has the dialogue logic, different enemy spawns, functions changing the location of enemy spawn as per enemy type and enemy spawn raise set into it which gets played as per the player progress.
### player.gd
This is the script which has the player death, shooting, movement, collision and stamina logic built into it. It also updates global variables so that the enemies stop when the player moves.
### blood particles.gd
this is script attached to the blood particle producing node which on its timeout1 stops the blood splatter and then timer2 is initated after timeout2 the node queuefrees.
### bomb.gd
it first sets a random colour and then waits for any collisions with player object if any then it initates game lose.
### bullet.gd
moves towards the cursor and stays moving at that point even if the cursor changes.
### bulletx.gd
same as bullet.gd but instead of cursor location it moves towards the player location once and stays moving on on that angle
### Camera2D.gd
has the camera locate itself in global.camera variable then allows any other node or script to call screen_shake function by which initiating the screenshake logic.
### canvas_layer.gd
Script attached to the global dialogue_manager which takes the given text when called with start dialogue and then puts it in the invisible richlabel node and then slowly visibles each word in the richlabel by a loop to give a typewriter effect and pauses the game to not interfere other things.
### control.gd
has the entire pop up dialogue logic cleared with the respectable variables loaded in it.
### credits_menu.gd
has the dialogue inputed with sufficeint variables and then resets the global.gd varibales if the game retry is pressed.
### enemy.gd
Script attached to three different enemies which sets a random colour and then has death, movement to player, stop when the player moves and collision system with the bullet.
### healthbar.gd
This healthbar is repurposed as a stamina bar for the player and has maximum and minimum values of the stamina taken from parent player object then wehn the real variable of player changes it fills or empties the bar.
### menu.gd
It is attached to the first scene of the game the menu where it tries to update the global.game_mode as per what the player chooses.
### shooter.gd
attached to timer within a special enemy to instantiate bulletx as per timeout which then moves to the pplayer in conclusion shooting the player.
### wall.gd
special enemy or difficulty raise for the last trial in which the script chooses a specific tile or square then has a shrinking wall slowly as per trial time and kills the player if it enters it this was made using claude.ai halfway but then the player death and square options were modified by me.
