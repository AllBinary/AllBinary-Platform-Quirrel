/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.displayable.canvas

::DemoGameBehavior <- class(::JObject) {
    static jclassname = "DemoGameBehavior";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "DemoGameBehavior"];
    logUtil = null;

    function initFields_DemoGameBehavior() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_DemoGameBehavior_0() {
        if (::DemoGameBehavior.jclinitstate[0] != 3) ::jclinit(::DemoGameBehavior);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DemoGameBehavior();
        return this;
    }
    function staticGet_instance() {
        if (::DemoGameBehavior.jclinitstate[0] != 3) {
            ::jclinit(::DemoGameBehavior);
            if (!("DemoGameBehavior.instance" in ::jstatic)) {
                ::jstatic["DemoGameBehavior.instance"] <- null;
                ::jstatic["DemoGameBehavior.instance"] <- ::DemoGameBehavior().jinit_DemoGameBehavior_0();
            }
        }
        return ::jstatic["DemoGameBehavior.instance"];
    }
    function staticSet_instance(value) {
        if (::DemoGameBehavior.jclinitstate[0] != 3) ::jclinit(::DemoGameBehavior);
        ::jstatic["DemoGameBehavior.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DemoGameBehavior, ["instance"]);
    }
    

    function getInstance_0() {
        return ::DemoGameBehavior.staticGet_instance();
    }
    

    function init_0() {
    }
    

    function pause_1(allBinaryGameCanvas) {
    }
    

    function unPause_1(allBinaryGameCanvas) {
    }
    

    function updateTouch_1(allBinaryGameCanvas) {
    }
    

    function updateScreenButtonPaintable_1(allBinaryGameCanvas) {
        allBinaryGameCanvas.setTouchPaintableP_1(::NullPaintable.getInstance_0());
    }
    

    function setGameState_1(allBinaryGameCanvas) {
    }
    

    function removeAllGameKeyInputListeners_1(allBinaryGameCanvas) {
    }
    

    function updateEndGameProcessor_1(allBinaryGameCanvas) {
    }
    

    function buildGame_1(allBinaryGameCanvas) {
    }
    

    function run_1(allBinaryGameCanvas) {
        local commonStrings = ::CommonStrings.getInstance_0();
        this.logUtil.putF_3(::jcall(::GameTypeFactory.getInstance_0().BOT, "toString_0"), this, commonStrings.RUN);
    }
    

    function setHighScore_6(abeClientInformation, allBinaryGameCanvas, name, score, autoSubmit, isLast) {
    }
}


