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
// package org.allbinary.game.layer.hud

::LapInfo <- class(::JObject) {
    static jclassname = "LapInfo";
    static jpackage = "org.allbinary.game.layer.hud";
    static jinterfaces = " ";
    static jclinitstate = [0, "LapInfo"];
    numberOfLaps = 0;
    totalLaps = 0;

    function initFields_LapInfo() {
        ;
        ;
    }
    function staticGet_NULL_LAP_INFO() {
        if (::LapInfo.jclinitstate[0] != 3) {
            ::jclinit(::LapInfo);
            if (!("LapInfo.NULL_LAP_INFO" in ::jstatic)) {
                ::jstatic["LapInfo.NULL_LAP_INFO"] <- null;
                ::jstatic["LapInfo.NULL_LAP_INFO"] <- ::LapInfo().jinit_LapInfo_1(::jint(-1));
            }
        }
        return ::jstatic["LapInfo.NULL_LAP_INFO"];
    }
    function staticSet_NULL_LAP_INFO(value) {
        if (::LapInfo.jclinitstate[0] != 3) ::jclinit(::LapInfo);
        ::jstatic["LapInfo.NULL_LAP_INFO"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LapInfo, ["NULL_LAP_INFO"]);
    }
    

    function jinit_LapInfo_1(totalLaps) {
        if (::LapInfo.jclinitstate[0] != 3) ::jclinit(::LapInfo);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LapInfo();
        this.totalLaps = totalLaps;
        this.numberOfLaps = 1;
        return this;
    }
    

    function add_0() {
        this.numberOfLaps += (this.numberOfLaps != 2147483647 ? 1 : -4294967295);
    }
    

    function getCurrentLap_0() {
        return this.numberOfLaps;
    }
    

    function getTotalLaps_0() {
        return this.totalLaps;
    }
    

    function isDone_0() {
        if ((this.numberOfLaps >= this.totalLaps)) {
            return true;
        }
        return false;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("isDone: ");
        stringBuffer.appendboolean_1(this.isDone_0());
        stringBuffer.append_1(" CurrentLap: ");
        stringBuffer.appendint_1(this.getCurrentLap_0());
        stringBuffer.append_1(" Total Laps: ");
        stringBuffer.appendint_1(this.getTotalLaps_0());
        return ::jcall(stringBuffer, "toString_0");
    }
}


