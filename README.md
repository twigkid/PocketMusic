<img width="200" height="200" alt="pocketMusic" src="https://github.com/user-attachments/assets/0c95cca6-c5b3-4495-8937-5bff472385f4" />  

# Pocket Music
An experimental .wav music player script for the RadioMaster Pocket.  
Tested on EdgeTX (2.10.0-selfbuild)

# Important Notices
EdgeTX can only play **mono** .wav files with a sample rate of up to **32kz**  
.wav files appear to be limited by the firmware to roughly **5 minutes** in length before they start skipping  
**Please ensure** that any .wav files you intend to use are less than or have been shortened to **5 minutes or less**.

# Instructions

It's incredibly easy to setup & use PocketMusic!  
Simply, follow the steps below and you'll be listing to your favourite songs whilst enjoying your favourite RC Aircraft.

1. Download "PocketPlayer.lua"
2. Place "PocketPlayer.lua" into /SCRIPTS/TOOLS on your SD Card
3. Create a folder under /SCRIPTS/TOOLS called "PocketMusic"
4. Use a program like Audacity to convert your music into a mono 32kz, 16-bit .wav file
5. Place your converted music into the PocketMusic folder on the SD Card
6. Run the script
