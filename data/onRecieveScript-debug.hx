v3.6.0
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
    //init
    Global.merchLink = "https://craftifyx.com/products/ready-to-ship-nitro";
    Global.announcementMessages = [
        "Check out the new D-Sides update! 2 Troubleshootin' collab songs have been added."
        //"The Nitro plushie is back on sale for a limited time! Check out Craftify's website by selecting 'MERCH'!"
    ];
    Global.swagMessages = [
        //["Happy Birthday", "Torrent!"]
        //["you just made","a million cosmos"]
    ];
    
    //basic letters
    Global.pushLetter('v4letter');
    Global.pushLetter("plushie");
    
    //modifiers
    Global.setModifier("encoreCreditsMusic", true);
    Global.setModifier("randomChimpEvent", false);
    Global.setModifier("doFunnyPlushWhat", false);

    //cant forget the v in the version name :skull:
    if (Global.gameVersion == "v3.6.0")
    { 
        //modifiers -- aprilfools just lets the giant nitro plush thing happen. I think
        Global.setModifier("aprilFools", true);
        Global.setModifier("askBiosPlushieAd", true);
        Global.setModifier("plushieDuration", "AVAILABLE FOR:\nALL ETERNITY\n(~10 PLUSHIES\nREMAINING)");
        
        //new letters
        Global.pushLetter('birthday');
        Global.pushLetter('dsidescollab');

        //push letter to absolute back
        // if (MainMenuRewrite.EnvelopeSubstate.letters.contains("dsidescollab"))
        //     MainMenuRewrite.EnvelopeSubstate.letters.insert(MainMenuRewrite.EnvelopeSubstate.letters.length - 1, "dsidescollab");

        trace("init letters");
        trace("letters: " + MainMenuRewrite.EnvelopeSubstate.letters);

        for (letter in ["v4letter", "plushie", "dsidescollab"])
        {
            if (MainMenuRewrite.EnvelopeSubstate.letters.contains(letter))
                MainMenuRewrite.EnvelopeSubstate.letters.insert(MainMenuRewrite.EnvelopeSubstate.letters.length - 1, letter);

            trace("added letter: " + letter);
        }

        trace("pushed letters: ");
        
        if (FlxG.save.data.birthdayMode != null)
            Global.setModifier("birthdayMode", FlxG.save.data.birthdayMode);

        Global.CONSTANTS.merchLink = "https://craftifyx.com/products/ready-to-ship-nitro";
        Global.CONSTANTS.discordLink = "https://discord.gg/tjxYt4v2gU";
        Global.discordLink = "https://discord.gg/tjxYt4v2gU";
    }

    if (Global.gameVersion == "v3.5.5"){
        Global.announcementMessages = [
            "v3.6.0 is out now! Head over to Gamejolt/Gamebanana to download the update."
        ];
    }

    trace("game version: " + Global.gameVersion);
}