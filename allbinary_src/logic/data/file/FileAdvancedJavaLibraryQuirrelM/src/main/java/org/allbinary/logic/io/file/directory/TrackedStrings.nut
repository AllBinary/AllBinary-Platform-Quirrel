/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.logic.io.file.directory

::TrackedStrings <- class(::JObject) {
    static jclassname = "TrackedStrings";
    static jpackage = "org.allbinary.logic.io.file.directory";
    static jinterfaces = " ";
    static jclinitstate = [0, "TrackedStrings"];
    TARGET_PATH_WINDOWS = null;
    TARGET_PATH_UNIX = null;
    HTML_TEMP = null;
    APPLICATION = null;
    APP = null;
    GIT_COMMAND = null;
    CHANGE_DIRECTORY_OPTION = null;
    LIST_FILES_COMMAND = null;
    ERROR_UNMATCH_OPTION = null;
    PATHSPEC_SEPARATOR = null;
    SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE = null;

    function initFields_TrackedStrings() {
        this.TARGET_PATH_WINDOWS = "\\target\\";
        this.TARGET_PATH_UNIX = "/target/";
        this.HTML_TEMP = "HTMLTemp";
        this.APPLICATION = "Application";
        this.APP = "\\app";
        this.GIT_COMMAND = "git";
        this.CHANGE_DIRECTORY_OPTION = "-C";
        this.LIST_FILES_COMMAND = "ls-files";
        this.ERROR_UNMATCH_OPTION = "--error-unmatch";
        this.PATHSPEC_SEPARATOR = "--";
        this.SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE = "-z";
    }

    function jinit_TrackedStrings_0() {
        if (::TrackedStrings.jclinitstate[0] != 3) ::jclinit(::TrackedStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TrackedStrings();
        return this;
    }
    function staticGet_instance() {
        if (::TrackedStrings.jclinitstate[0] != 3) {
            ::jclinit(::TrackedStrings);
            if (!("TrackedStrings.instance" in ::jstatic)) {
                ::jstatic["TrackedStrings.instance"] <- null;
                ::jstatic["TrackedStrings.instance"] <- ::TrackedStrings().jinit_TrackedStrings_0();
            }
        }
        return ::jstatic["TrackedStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::TrackedStrings.jclinitstate[0] != 3) ::jclinit(::TrackedStrings);
        ::jstatic["TrackedStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TrackedStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TrackedStrings.staticGet_instance();
    }
}


