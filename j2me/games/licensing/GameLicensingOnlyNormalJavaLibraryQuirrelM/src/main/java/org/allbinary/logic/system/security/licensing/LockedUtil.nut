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
// package org.allbinary.logic.system.security.licensing

::LockedUtil <- class(::JObject) {
    static jclassname = "LockedUtil";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " LockedUtilInterface ";

    function initFields_LockedUtil() {
    }

    function jinit_LockedUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LockedUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("LockedUtil.instance" in ::jstatic)) {
            ::jstatic["LockedUtil.instance"] <- null;
            ::jstatic["LockedUtil.instance"] <- ::LockedUtil().jinit_LockedUtil_0();
        }
        return ::jstatic["LockedUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["LockedUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::LockedUtil.staticGet_instance();
    }
    

    function isLocked_0() {
        return false;
    }
    

    function isLockedFeature_1(lockableFeatrue) {
        return false;
    }
}


