/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

::NullDemoPaintable <- class(::JObject) {
    static jclassname = "NullDemoPaintable";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " DemoPaintableInterface ";
    static jclinitstate = [0, "NullDemoPaintable"];

    function initFields_NullDemoPaintable() {
    }

    function jinit_NullDemoPaintable_0() {
        if (::NullDemoPaintable.jclinitstate[0] != 3) ::jclinit(::NullDemoPaintable);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullDemoPaintable();
        return this;
    }
    function staticGet_NULL_DEMO_PAINTABLE() {
        if (::NullDemoPaintable.jclinitstate[0] != 3) {
            ::jclinit(::NullDemoPaintable);
            if (!("NullDemoPaintable.NULL_DEMO_PAINTABLE" in ::jstatic)) {
                ::jstatic["NullDemoPaintable.NULL_DEMO_PAINTABLE"] <- null;
                ::jstatic["NullDemoPaintable.NULL_DEMO_PAINTABLE"] <- ::NullDemoPaintable().jinit_NullDemoPaintable_0();
            }
        }
        return ::jstatic["NullDemoPaintable.NULL_DEMO_PAINTABLE"];
    }
    function staticSet_NULL_DEMO_PAINTABLE(value) {
        if (::NullDemoPaintable.jclinitstate[0] != 3) ::jclinit(::NullDemoPaintable);
        ::jstatic["NullDemoPaintable.NULL_DEMO_PAINTABLE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullDemoPaintable, ["NULL_DEMO_PAINTABLE"]);
    }
    

    function showGamePaintable_0() {
    }
}


