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

::CommonStrings <- class(::JObject) {
    static jclassname = "CommonStrings";
    static jpackage = "org.allbinary.string";
    static jinterfaces = " ";
    static jclinitstate = [0, "CommonStrings"];
    EMPTY = null;
    CREATE_IMAGE = null;
    PLEASE_WAIT = null;
    PLEASE_WAIT_FOR_SERVER = null;
    PERIODS = null;
    LOADING = null;
    CONSTRUCTOR = null;
    START = null;
    END = null;
    EXCEPTION = null;
    EXCEPTION_LABEL = null;
    CLEANUP = null;
    INIT = null;
    CLOSE = null;
    UP = null;
    DOWN = null;
    LEFT = null;
    RIGHT = null;
    DIRECTION_NAME = null;
    CREATE = null;
    REMOVE = null;
    UPDATE = null;
    DELETE = null;
    delete_ = null;
    LOAD = null;
    SAVE = null;
    ADD = null;
    DROP = null;
    INSERT = null;
    VISIT = null;
    START_METHOD_NAME = null;
    END_METHOD_NAME = null;
    GET = null;
    PROCESS = null;
    GET_INSTANCE = null;
    GET_LIST = null;
    RUN = null;
    START_RUNNABLE = null;
    RUNNING = null;
    END_RUNNABLE = null;
    DISABLE = null;
    ENABLE = null;
    SUCCESS = null;
    FAILURE = null;
    NOT_IMPLEMENTED = null;
    UNKNOWN = null;
    ON_EVENT = null;
    IS_VALID = null;
    TOSTRING = null;
    ADD_LISTENER = null;
    REMOVE_LISTENER = null;
    SIZE = null;

    function initFields_CommonStrings() {
        this.EMPTY = "Empty";
        this.CREATE_IMAGE = "createImage";
        this.PLEASE_WAIT = "Please Wait";
        this.PLEASE_WAIT_FOR_SERVER = "Please Wait Getting Data From Server...";
        this.PERIODS = "...";
        this.LOADING = "Loading...";
        this.CONSTRUCTOR = "Constructor";
        this.START = "Start";
        this.END = "End";
        this.EXCEPTION = "Exception";
        this.EXCEPTION_LABEL = "Exception: ";
        this.CLEANUP = "cleanup";
        this.INIT = "init";
        this.CLOSE = "close";
        this.UP = "up";
        this.DOWN = "down";
        this.LEFT = "left";
        this.RIGHT = "right";
        this.DIRECTION_NAME = [this.DOWN, this.LEFT, this.RIGHT, this.UP];
        this.CREATE = "Create";
        this.REMOVE = "Remove";
        this.UPDATE = "Update";
        this.DELETE = "Delete";
        this.delete_ = "delete";
        this.LOAD = "load";
        this.SAVE = "save";
        this.ADD = "Add";
        this.DROP = "Drop";
        this.INSERT = "Insert";
        this.VISIT = "visit";
        this.START_METHOD_NAME = this.START;
        this.END_METHOD_NAME = "end";
        this.GET = "get";
        this.PROCESS = "process";
        this.GET_INSTANCE = "getInstance";
        this.GET_LIST = "getList";
        this.RUN = "run";
        this.START_RUNNABLE = "Start Runnable";
        this.RUNNING = "Running";
        this.END_RUNNABLE = "End Runnable";
        this.DISABLE = "disable";
        this.ENABLE = "enable";
        this.SUCCESS = "Command Success";
        this.FAILURE = "Command Failed";
        this.NOT_IMPLEMENTED = "Not Implemented";
        this.UNKNOWN = "Unknown";
        this.ON_EVENT = "onEvent";
        this.IS_VALID = "isValid";
        this.TOSTRING = "toString";
        this.ADD_LISTENER = "addListener";
        this.REMOVE_LISTENER = "removeListener";
        this.SIZE = "size";
    }

    function jinit_CommonStrings_0() {
        if (::CommonStrings.jclinitstate[0] != 3) ::jclinit(::CommonStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CommonStrings();
        return this;
    }
    function staticGet_instance() {
        if (::CommonStrings.jclinitstate[0] != 3) {
            ::jclinit(::CommonStrings);
            if (!("CommonStrings.instance" in ::jstatic)) {
                ::jstatic["CommonStrings.instance"] <- null;
                ::jstatic["CommonStrings.instance"] <- ::CommonStrings().jinit_CommonStrings_0();
            }
        }
        return ::jstatic["CommonStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::CommonStrings.jclinitstate[0] != 3) ::jclinit(::CommonStrings);
        ::jstatic["CommonStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CommonStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CommonStrings.staticGet_instance();
    }
}


