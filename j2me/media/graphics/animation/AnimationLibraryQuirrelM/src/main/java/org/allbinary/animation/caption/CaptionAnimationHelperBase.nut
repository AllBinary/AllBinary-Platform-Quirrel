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
// package org.allbinary.animation.caption

::CaptionAnimationHelperBase <- class(::Animation) {
    static jclassname = "CaptionAnimationHelperBase";
    static jpackage = "org.allbinary.animation.caption";
    static jinterfaces = " ";
    static jclinitstate = [0, "CaptionAnimationHelperBase"];

    function initFields_CaptionAnimationHelperBase() {
    }

    function jinit_CaptionAnimationHelperBase_0() {
        if (::CaptionAnimationHelperBase.jclinitstate[0] != 3) ::jclinit(::CaptionAnimationHelperBase);
        ::Animation.jinit_Animation_0.call(this);
        this.initFields_CaptionAnimationHelperBase();
        return this;
    }
    function staticGet_INSTANCE() {
        if (::CaptionAnimationHelperBase.jclinitstate[0] != 3) {
            ::jclinit(::CaptionAnimationHelperBase);
            if (!("CaptionAnimationHelperBase.INSTANCE" in ::jstatic)) {
                ::jstatic["CaptionAnimationHelperBase.INSTANCE"] <- null;
                ::jstatic["CaptionAnimationHelperBase.INSTANCE"] <- ::CaptionAnimationHelperBase().jinit_CaptionAnimationHelperBase_0();
            }
        }
        return ::jstatic["CaptionAnimationHelperBase.INSTANCE"];
    }
    function staticSet_INSTANCE(value) {
        if (::CaptionAnimationHelperBase.jclinitstate[0] != 3) ::jclinit(::CaptionAnimationHelperBase);
        ::jstatic["CaptionAnimationHelperBase.INSTANCE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CaptionAnimationHelperBase, ["INSTANCE"]);
    }
    

    function isShowing_0() {
        return false;
    }
    

    function tick_0() {
    }
    

    function update_2(message, basicColor) {
    }
    

    function paintXY_3(graphics, x, y) {
    }
}


