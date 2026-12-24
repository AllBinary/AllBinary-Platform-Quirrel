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

::BaseGameBehavior <- class(::DemoGameBehavior) {
    static jclassname = "BaseGameBehavior";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "BaseGameBehavior"];

    function initFields_BaseGameBehavior() {
    }

    function jinit_BaseGameBehavior_0() {
        if (::BaseGameBehavior.jclinitstate[0] != 3) ::jclinit(::BaseGameBehavior);
        ::DemoGameBehavior.jinit_DemoGameBehavior_0.call(this);
        this.initFields_BaseGameBehavior();
        return this;
    }
    function staticGet_instanceC() {
        if (::BaseGameBehavior.jclinitstate[0] != 3) {
            ::jclinit(::BaseGameBehavior);
            if (!("BaseGameBehavior.instanceC" in ::jstatic)) {
                ::jstatic["BaseGameBehavior.instanceC"] <- null;
                ::jstatic["BaseGameBehavior.instanceC"] <- ::BaseGameBehavior().jinit_BaseGameBehavior_0();
            }
        }
        return ::jstatic["BaseGameBehavior.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::BaseGameBehavior.jclinitstate[0] != 3) ::jclinit(::BaseGameBehavior);
        ::jstatic["BaseGameBehavior.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BaseGameBehavior, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::BaseGameBehavior.staticGet_instanceC();
    }
    

    function init_0() {
        local gameAdState = ::GameAdStateFactory.getInstance_0().getCurrentInstance_0();
        gameAdState.playingAdState_0();
    }
    

    function pause_1(allBinaryGameCanvas) {
        local features = ::Features.getInstance_0();
        if (features.isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL_AS_GAME_THREAD)) {
            local currentDisplayableFactory = ::CurrentDisplayableFactory.getInstance_0();
            currentDisplayableFactory.setRunnable_1(allBinaryGameCanvas.gamePauseRunnable);
        }
    }
    

    function unPause_1(allBinaryGameCanvas) {
        if (::Features.getInstance_0().isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL_AS_GAME_THREAD)) {
            local currentDisplayableFactory = ::CurrentDisplayableFactory.getInstance_0();
            currentDisplayableFactory.setRunnable_1(allBinaryGameCanvas.gameRunnable);
            currentDisplayableFactory.setDisplayable_1(allBinaryGameCanvas);
        }
    }
    

    function updateTouch_1(allBinaryGameCanvas) {
        allBinaryGameCanvas.updateTouch2_0();
    }
    

    function updateScreenButtonPaintable_1(allBinaryGameCanvas) {
        allBinaryGameCanvas.updateScreenButtonPaintable2_0();
    }
    

    function setGameState_1(allBinaryGameCanvas) {
        allBinaryGameCanvas.updateGameState_0();
    }
    

    function removeAllGameKeyInputListeners_1(allBinaryGameCanvas) {
        allBinaryGameCanvas.removeAllGameKeyInputListeners2_0();
    }
    

    function updateEndGameProcessor_1(allBinaryGameCanvas) {
        allBinaryGameCanvas.updateEndGameProcessor2_0();
    }
    

    function buildGame_1(allBinaryGameCanvas) {
        allBinaryGameCanvas.buildGame2_0();
    }
    

    function run_1(allBinaryGameCanvas) {
        allBinaryGameCanvas.run2_0();
    }
    

    function setHighScore_6(abeClientInformation, allBinaryGameCanvas, name, score, autoSubmit, isLast) {
        allBinaryGameCanvas.setHighScore2_5(abeClientInformation, name, score, autoSubmit, isLast);
    }
}


