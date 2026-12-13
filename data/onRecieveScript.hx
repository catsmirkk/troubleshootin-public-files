v3.6.1
------<v3.6.0>------
Added Spanish Localization
Fixed Jukebox bugs
Updated some song/stage visuals
Added missing SFX
Fixed some sprite offsets
Date Sim bug fixes
General bug fixes
Added "Experiments" to Options
Added the horses
%

onRecieveScript = function(){
    //init stuff
    Global.merchLink = "https://craftifyx.com/products/ready-to-ship-nitro";
    Global.announcementMessages = [
        "Check out the new D-Sides update! 2 Troubleshootin' collab songs have been added."
        //"The Nitro plushie is back on sale for a limited time! Check out Craftify's website by selecting 'MERCH'!"
    ];
    Global.swagMessages = [
        //["Happy Birthday", "Torrent!"]
        //["you just made","a million cosmos"]
    ];
    
    Global.pushLetter('v4letter');
    Global.pushLetter("plushie");

    trace("you just made a million cosmos");
    trace("game version: " + Global.gameVersion);
    
    //modifiers
    Global.setModifier("encoreCreditsMusic", true);
    Global.setModifier("randomChimpEvent", false);
    // Global.setModifier("doFunnyPlushWhat", false); //never turn this back on

    if (Global.gameVersion == "3.6.0"){
        trace("starting troubleshootin' collab stuff");
        //re-enable kaiju nitro plush on title screen
        Global.setModifier("aprilFools", false);
        trace("april fools disabled");
        //ask bios plushie campain duration
        Global.setModifier("plushieDuration", "ALL ETERNITY");
        trace("plushie duration set to: " + Global.getModifier("plushieDuration"));
        //can ask bios abt plushie
        Global.setModifier("askBiosPlushieAd", true);
        trace("ask bios plushie ad enabled");

        //new letters
        Global.pushLetter('birthday');
        Global.pushLetter('dsidescollab');

        trace("pushed letters: ");
        
        if (FlxG.save.data.birthdayMode != null)
            Global.setModifier("birthdayMode", FlxG.save.data.birthdayMode);

        trace("set birthdyagdmode");

        trace("you just made a million cosmos 2!!!!!!!");
    }

    if (Global.gameVersion == "v3.5.5"){
        Global.announcementMessages = [
            "v3.6.0 is out now! Head over to Gamejolt/Gamebanana to download the update."
        ];
    }

    trace("onRecieveScript finished");
}