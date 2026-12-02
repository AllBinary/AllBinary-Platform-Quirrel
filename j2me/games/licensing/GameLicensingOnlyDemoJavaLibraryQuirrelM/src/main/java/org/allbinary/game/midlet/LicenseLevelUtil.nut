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
// package org.allbinary.game.midlet

::LicenseLevelUtil <- class(::JObject) {
    static jclassname = "LicenseLevelUtil";
    static jpackage = "org.allbinary.game.midlet";
    static jinterfaces = " ";

    function initFields_LicenseLevelUtil() {
    }

    function jinit_LicenseLevelUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LicenseLevelUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("LicenseLevelUtil.instance" in ::jstatic)) {
            ::jstatic["LicenseLevelUtil.instance"] <- null;
            ::jstatic["LicenseLevelUtil.instance"] <- ::LicenseLevelUtil().jinit_LicenseLevelUtil_0();
        }
        return ::jstatic["LicenseLevelUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["LicenseLevelUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::LicenseLevelUtil.staticGet_instance();
    }
    

    function getMaxLevel_2(maxLevel, demoLevel) {
        return demoLevel;
    }
}


