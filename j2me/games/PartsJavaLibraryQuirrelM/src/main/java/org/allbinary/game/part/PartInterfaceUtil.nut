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
// package org.allbinary.game.part

::PartInterfaceUtil <- class(::JObject) {
    static jclassname = "PartInterfaceUtil";
    static jpackage = "org.allbinary.game.part";
    static jinterfaces = " ";
    static jclinitstate = [0, "PartInterfaceUtil"];

    function initFields_PartInterfaceUtil() {
    }

    function jinit_PartInterfaceUtil_0() {
        if (::PartInterfaceUtil.jclinitstate[0] != 3) ::jclinit(::PartInterfaceUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PartInterfaceUtil();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::PartInterfaceUtil.jclinitstate[0] != 3) {
            ::jclinit(::PartInterfaceUtil);
            if (!("PartInterfaceUtil.SINGLETON" in ::jstatic)) {
                ::jstatic["PartInterfaceUtil.SINGLETON"] <- null;
                ::jstatic["PartInterfaceUtil.SINGLETON"] <- ::jnewarray(0, null);
            }
        }
        return ::jstatic["PartInterfaceUtil.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::PartInterfaceUtil.jclinitstate[0] != 3) ::jclinit(::PartInterfaceUtil);
        ::jstatic["PartInterfaceUtil.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PartInterfaceUtil, ["SINGLETON"]);
    }
    

    function getZeroArray_0() {
        return ::PartInterfaceUtil.staticGet_SINGLETON();
    }
}


