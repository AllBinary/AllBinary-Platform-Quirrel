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
// package org.allbinary.string

::CommonStateStrings <- class(::JObject) {
    static jclassname = "CommonStateStrings";
    static jpackage = "org.allbinary.string";
    static jinterfaces = " ";
    static jclinitstate = [0, "CommonStateStrings"];
    CONTEXT = null;
    FINISH = null;
    CREATE = null;
    START = null;
    RESTART = null;
    RESUME = null;
    PAUSE = null;
    STOP = null;
    DESTROY = null;
    BIND = null;
    ON_SAVE_INSTANCE_STATE = null;
    ON_START_COMMAND = null;

    function initFields_CommonStateStrings() {
        this.CONTEXT = "Context: ";
        this.FINISH = "finish";
        this.CREATE = "onCreate";
        this.START = "onStart";
        this.RESTART = "onRestart";
        this.RESUME = "onResume";
        this.PAUSE = "onPause";
        this.STOP = "onStop";
        this.DESTROY = "onDestroy";
        this.BIND = "onBind";
        this.ON_SAVE_INSTANCE_STATE = "onSaveInstanceState";
        this.ON_START_COMMAND = "onStartCommand";
    }

    function jinit_CommonStateStrings_0() {
        if (::CommonStateStrings.jclinitstate[0] != 3) ::jclinit(::CommonStateStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CommonStateStrings();
        return this;
    }
    function staticGet_instance() {
        if (::CommonStateStrings.jclinitstate[0] != 3) {
            ::jclinit(::CommonStateStrings);
            if (!("CommonStateStrings.instance" in ::jstatic)) {
                ::jstatic["CommonStateStrings.instance"] <- null;
                ::jstatic["CommonStateStrings.instance"] <- ::CommonStateStrings().jinit_CommonStateStrings_0();
            }
        }
        return ::jstatic["CommonStateStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::CommonStateStrings.jclinitstate[0] != 3) ::jclinit(::CommonStateStrings);
        ::jstatic["CommonStateStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CommonStateStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CommonStateStrings.staticGet_instance();
    }
}


