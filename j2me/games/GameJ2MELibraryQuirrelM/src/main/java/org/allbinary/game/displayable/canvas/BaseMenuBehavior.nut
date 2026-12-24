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

::BaseMenuBehavior <- class(::JObject) {
    static jclassname = "BaseMenuBehavior";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "BaseMenuBehavior"];

    function initFields_BaseMenuBehavior() {
    }

    function jinit_BaseMenuBehavior_0() {
        if (::BaseMenuBehavior.jclinitstate[0] != 3) ::jclinit(::BaseMenuBehavior);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BaseMenuBehavior();
        return this;
    }
    function staticGet_instance() {
        if (::BaseMenuBehavior.jclinitstate[0] != 3) {
            ::jclinit(::BaseMenuBehavior);
            if (!("BaseMenuBehavior.instance" in ::jstatic)) {
                ::jstatic["BaseMenuBehavior.instance"] <- null;
                ::jstatic["BaseMenuBehavior.instance"] <- ::BaseMenuBehavior().jinit_BaseMenuBehavior_0();
            }
        }
        return ::jstatic["BaseMenuBehavior.instance"];
    }
    function staticSet_instance(value) {
        if (::BaseMenuBehavior.jclinitstate[0] != 3) ::jclinit(::BaseMenuBehavior);
        ::jstatic["BaseMenuBehavior.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BaseMenuBehavior, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BaseMenuBehavior.staticGet_instance();
    }
    

    function onDisplayChangeEvent_2(allBinaryGameCanvas, displayChangeEvent) {
    }
    

    function initSpecialPaint_1(allBinaryGameCanvas) {
        allBinaryGameCanvas.setNonBotPaintableP_1(::NullPaintable.getInstance_0());
    }
    

    function initMenu_1(allBinaryGameCanvas) {
    }
    

    function updateMenu_1(allBinaryGameCanvas) {
    }
    

    function popupMenu_1(allBinaryGameCanvas) {
    }
    

    function closeMenu_1(allBinaryGameCanvas) {
    }
}


