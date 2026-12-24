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
// package org.allbinary.graphics

::Anchor <- class(::JObject) {
    static jclassname = "Anchor";
    static jpackage = "org.allbinary.graphics";
    static jinterfaces = " ";
    static jclinitstate = [0, "Anchor"];

    function initFields_Anchor() {
    }

    function jinit_Anchor_0() {
        if (::Anchor.jclinitstate[0] != 3) ::jclinit(::Anchor);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Anchor();
        return this;
    }
    function staticGet_TOP_LEFT() {
        if (::Anchor.jclinitstate[0] != 3) {
            ::jclinit(::Anchor);
            if (!("Anchor.TOP_LEFT" in ::jstatic)) {
                ::jstatic["Anchor.TOP_LEFT"] <- 0;
                ::jstatic["Anchor.TOP_LEFT"] <- (::Graphics.staticGet_TOP() & ::Graphics.staticGet_LEFT());
            }
        }
        return ::jstatic["Anchor.TOP_LEFT"];
    }
    function staticSet_TOP_LEFT(value) {
        if (::Anchor.jclinitstate[0] != 3) ::jclinit(::Anchor);
        ::jstatic["Anchor.TOP_LEFT"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::Anchor, ["TOP_LEFT"]);
    }
}


