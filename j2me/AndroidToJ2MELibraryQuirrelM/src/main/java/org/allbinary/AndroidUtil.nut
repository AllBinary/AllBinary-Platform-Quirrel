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
// package org.allbinary

::AndroidUtil <- class(::JObject) {
    static jclassname = "AndroidUtil";
    static jpackage = "org.allbinary";
    static jinterfaces = " ";
    static jclinitstate = [0, "AndroidUtil"];

    function initFields_AndroidUtil() {
    }

    function jinit_AndroidUtil_0() {
        if (::AndroidUtil.jclinitstate[0] != 3) ::jclinit(::AndroidUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AndroidUtil();
        return this;
    }
    function staticGet_NULL_ACTIVITY() {
        if (::AndroidUtil.jclinitstate[0] != 3) {
            ::jclinit(::AndroidUtil);
            if (!("AndroidUtil.NULL_ACTIVITY" in ::jstatic)) {
                ::jstatic["AndroidUtil.NULL_ACTIVITY"] <- null;
                ::jstatic["AndroidUtil.NULL_ACTIVITY"] <- ::Activity().jinit_Activity_0();
            }
        }
        return ::jstatic["AndroidUtil.NULL_ACTIVITY"];
    }
    function staticSet_NULL_ACTIVITY(value) {
        if (::AndroidUtil.jclinitstate[0] != 3) ::jclinit(::AndroidUtil);
        ::jstatic["AndroidUtil.NULL_ACTIVITY"] <- value;
        return value;
    };
    function staticGet_version() {
        if (::AndroidUtil.jclinitstate[0] != 3) {
            ::jclinit(::AndroidUtil);
            if (!("AndroidUtil.version" in ::jstatic)) {
                ::jstatic["AndroidUtil.version"] <- 0;
                ::jstatic["AndroidUtil.version"] <- ::Integer.parseInt_1(::Build.staticGet_VERSION().SDK);
            }
        }
        return ::jstatic["AndroidUtil.version"];
    }
    function staticSet_version(value) {
        if (::AndroidUtil.jclinitstate[0] != 3) ::jclinit(::AndroidUtil);
        ::jstatic["AndroidUtil.version"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AndroidUtil, ["NULL_ACTIVITY", "version"]);
    }
    

    function isMemoryRestrictive_0() {
        if (::AndroidUtil.jclinitstate[0] != 3) ::jclinit(::AndroidUtil);
        if ((::AndroidUtil.staticGet_version() < 30)) {
            return true;
        }
        return false;
    }
    

    function isAndroid_0() {
        if (::AndroidUtil.jclinitstate[0] != 3) ::jclinit(::AndroidUtil);
        return true;
    }
}


