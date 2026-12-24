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
// package org.allbinary.midlet

::AllBinaryMidlet <- class(::MIDlet) {
    static jclassname = "AllBinaryMidlet";
    static jpackage = "org.allbinary.midlet";
    static jinterfaces = " CommandListener ";
    static jclinitstate = [0, "AllBinaryMidlet"];
    logUtil = null;
    commonStrings = null;
    SET_DISPLAY = null;
    SETTING_ = null;
    _DISPLAY_ = null;
    SETTING_NO_TITLE = null;
    hashtable = null;
    midletDestroyed = false;

    function initFields_AllBinaryMidlet() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.SET_DISPLAY = "setDisplay";
        this.SETTING_ = "Setting: ";
        this._DISPLAY_ = " Display: ";
        this.SETTING_NO_TITLE = "Setting: No Title, Display: ";
        this.hashtable = ::StdUtil.getInstance_0().createHashtable_0();
        ;
    }
    function staticGet_NULL_ALLBINARY_MIDLET() {
        if (::AllBinaryMidlet.jclinitstate[0] != 3) {
            ::jclinit(::AllBinaryMidlet);
            if (!("AllBinaryMidlet.NULL_ALLBINARY_MIDLET" in ::jstatic)) {
                ::jstatic["AllBinaryMidlet.NULL_ALLBINARY_MIDLET"] <- null;
                ::jstatic["AllBinaryMidlet.NULL_ALLBINARY_MIDLET"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["AllBinaryMidlet.NULL_ALLBINARY_MIDLET"];
    }
    function staticSet_NULL_ALLBINARY_MIDLET(value) {
        if (::AllBinaryMidlet.jclinitstate[0] != 3) ::jclinit(::AllBinaryMidlet);
        ::jstatic["AllBinaryMidlet.NULL_ALLBINARY_MIDLET"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AllBinaryMidlet, ["NULL_ALLBINARY_MIDLET"]);
    }
    

    function getNullInstance_0() {
        if (::AllBinaryMidlet.jclinitstate[0] != 3) ::jclinit(::AllBinaryMidlet);
        if ((::AllBinaryMidlet.staticGet_NULL_ALLBINARY_MIDLET() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::AllBinaryMidlet.staticSet_NULL_ALLBINARY_MIDLET(::AllBinaryMidlet().jinit_AllBinaryMidlet_0());
        }
        return ::AllBinaryMidlet.staticGet_NULL_ALLBINARY_MIDLET();
    }
    

    function jinit_AllBinaryMidlet_0() {
        if (::AllBinaryMidlet.jclinitstate[0] != 3) ::jclinit(::AllBinaryMidlet);
        ::MIDlet.jinit_MIDlet_0.call(this);
        this.initFields_AllBinaryMidlet();
        this.logUtil.putF_3(this.commonStrings.CONSTRUCTOR, this, "AllBinaryMidlet::AllBinaryMidlet");
        return this;
    }
    

    function setDisplay_1(newDisplay) {
        local title = ::StringUtil.getInstance_0().EMPTY_STRING;
        if ((newDisplay != ::NullCanvas.staticGet_NULL_CANVAS())) {
            title = newDisplay.getTitle_0();
            if ((title == null)) {
                title = ::StringUtil.getInstance_0().EMPTY_STRING;
            }
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.SETTING_).append_1(title).append_1(this._DISPLAY_).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", newDisplay)), "toString_0"), this, this.SET_DISPLAY);
        }
        local display = this.getDisplay_0();
        display.setCurrent_1(newDisplay);
    }
    

    function getDisplay_0() {
        return ::Display.getDisplay_1(this);
    }
    

    function getCurrentDisplayable_0() {
        return ::Display.getDisplay_1(this).getCurrent_0();
    }
    

    function setDestroyed_1(destroyed) {
        this.midletDestroyed = destroyed;
    }
    

    function isDestroyed_0() {
        return this.midletDestroyed;
    }
    

    function startApp_0() {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function pauseApp_0() {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function destroyAppInRunnable_2(unconditional, isProgress) {
    }
    

    function destroyApp_1(unconditional) {
        local METHOD_NAME = "AllBinaryMidlet::destroyApp";
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, METHOD_NAME);
            ::PreLogUtil.put_3(::Memory.getInfo_0(), this, METHOD_NAME);
            this.setDestroyed_1(true);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, METHOD_NAME, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function setStartStateHashtable_1(hashtable) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonLabels.getInstance_0().START_LABEL).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", hashtable)), "toString_0"), this, "setStartStateHashtable");
        this.hashtable = hashtable;
    }
    

    function getStartStateHashtable_0() {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonLabels.getInstance_0().START_LABEL).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", this.hashtable)), "toString_0"), this, "getStartStateHashtable");
        return this.hashtable;
    }
    

    function getCurrentStateHashtable_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "getStateHashtable");
        return ::StdUtil.getInstance_0().NULL_TABLE;
    }
    

    function commandAction_2(command, displayable) {
    }
}


