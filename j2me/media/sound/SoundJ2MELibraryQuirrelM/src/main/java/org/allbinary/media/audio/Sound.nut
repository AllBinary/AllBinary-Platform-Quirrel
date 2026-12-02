/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.media.audio

::Sound <- class(::JObject) {
    static jclassname = "Sound";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " SoundInterface Runnable ";
    resource = null;
    player = null;

    function initFields_Sound() {
        ;
        this.player = ::NoPlayer.staticGet_NO_PLAYER();
    }
    

    function jinit_Sound_1(resource) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Sound();
        this.resource = resource;
        return this;
    }
    

    function getResource_0() {
        return this.resource;
    }
    

    function getPlayerP_0() {
        return this.player;
    }
    

    function setPlayerP_1(player) {
        this.player = player;
    }
    

    function init_0() {
    }
    

    function getDuration_0() {
        return ::jint(-1);
    }
    

    function run_0() {
        try {
            this.player.start_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            ::PreLogUtil.put_3(commonStrings.EXCEPTION, this, commonStrings.RUN);
            } else {
                throw jcaught0;
            }
        }
    }
}


