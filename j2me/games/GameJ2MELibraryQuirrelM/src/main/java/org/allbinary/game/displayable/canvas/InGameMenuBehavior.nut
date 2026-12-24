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

::InGameMenuBehavior <- class(::BaseMenuBehavior) {
    static jclassname = "InGameMenuBehavior";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "InGameMenuBehavior"];

    function initFields_InGameMenuBehavior() {
    }

    function jinit_InGameMenuBehavior_0() {
        if (::InGameMenuBehavior.jclinitstate[0] != 3) ::jclinit(::InGameMenuBehavior);
        ::BaseMenuBehavior.jinit_BaseMenuBehavior_0.call(this);
        this.initFields_InGameMenuBehavior();
        return this;
    }
    function staticGet_instanceC() {
        if (::InGameMenuBehavior.jclinitstate[0] != 3) {
            ::jclinit(::InGameMenuBehavior);
            if (!("InGameMenuBehavior.instanceC" in ::jstatic)) {
                ::jstatic["InGameMenuBehavior.instanceC"] <- null;
                ::jstatic["InGameMenuBehavior.instanceC"] <- ::InGameMenuBehavior().jinit_InGameMenuBehavior_0();
            }
        }
        return ::jstatic["InGameMenuBehavior.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::InGameMenuBehavior.jclinitstate[0] != 3) ::jclinit(::InGameMenuBehavior);
        ::jstatic["InGameMenuBehavior.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InGameMenuBehavior, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::InGameMenuBehavior.staticGet_instanceC();
    }
    

    function onDisplayChangeEvent_2(allBinaryGameCanvas, displayChangeEvent) {
        allBinaryGameCanvas.updateMenuFromEvent_1(displayChangeEvent);
    }
    

    function initSpecialPaint_1(allBinaryGameCanvas) {
        allBinaryGameCanvas.setNonBotPaintableP_1(::GameCanvasNonBotPaintable().jinit_GameCanvasNonBotPaintable_1(allBinaryGameCanvas));
    }
    

    function initMenu_1(allBinaryGameCanvas) {
        allBinaryGameCanvas.initMenu2_0();
    }
    

    function updateMenu_1(allBinaryGameCanvas) {
        allBinaryGameCanvas.initMenu2_0();
    }
    

    function popupMenu_1(allBinaryGameCanvas) {
        allBinaryGameCanvas.popupMenu2_0();
    }
    

    function closeMenu_1(allBinaryGameCanvas) {
        allBinaryGameCanvas.closeMenu2_0();
    }
}


