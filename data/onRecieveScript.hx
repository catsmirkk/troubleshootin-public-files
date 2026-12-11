v3.5.5
------<v3.6.0>------
fucked some fuck shit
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
    
    //modifiers
    Global.setModifier("encoreCreditsMusic", true);
    Global.setModifier("randomChimpEvent", false);
    
    if (Global.gameVersion == "3.6.01111"){
        Global.pushLetter('birthday');
        Global.pushLetter('dsidescollab');
        
        if (FlxG.save.data.birthdayMode != null)
            Global.setModifier("birthdayMode", FlxG.save.data.birthdayMode);
    }
    
    //this statement works. yay
    if (Global.gameVersion == "v3.5.5"){
        //Global.swagMessages = [
        //["test line", Std.string(Global.gameVersion)]
        //];
    }
}