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
// package org.allbinary.input.motion.button

::CommonButtons <- class(::JObject) {
    static jclassname = "CommonButtons";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    static jclinitstate = [0, "CommonButtons"];
    STANDARD_BUTTON_SIZE = 0;
    NORMAL_BUTTON = null;
    LARGE_BUTTON = null;

    function initFields_CommonButtons() {
        ;
        ;
        ;
    }
    function staticGet_instance() {
        if (::CommonButtons.jclinitstate[0] != 3) {
            ::jclinit(::CommonButtons);
            if (!("CommonButtons.instance" in ::jstatic)) {
                ::jstatic["CommonButtons.instance"] <- null;
                ::jstatic["CommonButtons.instance"] <- ::CommonButtons().jinit_CommonButtons_0();
            }
        }
        return ::jstatic["CommonButtons.instance"];
    }
    function staticSet_instance(value) {
        if (::CommonButtons.jclinitstate[0] != 3) ::jclinit(::CommonButtons);
        ::jstatic["CommonButtons.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CommonButtons, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CommonButtons.staticGet_instance();
    }
    

    function jinit_CommonButtons_0() {
        if (::CommonButtons.jclinitstate[0] != 3) ::jclinit(::CommonButtons);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CommonButtons();
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        local commonButtonSize = 128;
        while ((commonButtonSize > 64)) {
            local totalColumns = ::jint(displayInfo.getLastWidth_0() / commonButtonSize);
            local totalRows = ::jint(displayInfo.getLastHeight_0() / commonButtonSize);
            local max = totalColumns;
            if ((totalRows > max)) {
                max = totalRows;
            }
            if ((max > 9)) {
                break;
            }
            commonButtonSize = (commonButtonSize >> (1 & 31));
        }
        this.STANDARD_BUTTON_SIZE = commonButtonSize;
        this.NORMAL_BUTTON = ::Rectangle().jinit_Rectangle_3(::PointFactory.getInstance_0().ZERO_ZERO, this.STANDARD_BUTTON_SIZE, this.STANDARD_BUTTON_SIZE);
        this.LARGE_BUTTON = ::Rectangle().jinit_Rectangle_3(::PointFactory.getInstance_0().ZERO_ZERO, ::jint(this.STANDARD_BUTTON_SIZE << (1 & 31)), ::jint(this.STANDARD_BUTTON_SIZE << (1 & 31)));
        return this;
    }
}


