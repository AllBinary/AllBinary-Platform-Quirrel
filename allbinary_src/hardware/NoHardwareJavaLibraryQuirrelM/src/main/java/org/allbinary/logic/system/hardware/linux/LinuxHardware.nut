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
// package org.allbinary.logic.system.hardware.linux

::LinuxHardware <- class(::JObject) {
    static jclassname = "LinuxHardware";
    static jpackage = "org.allbinary.logic.system.hardware.linux";
    static jinterfaces = " HardwareInterface ";

    function initFields_LinuxHardware() {
    }
    

    function jinit_LinuxHardware_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LinuxHardware();
        return this;
    }
    

    function getMultimedia_1(index) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getBridge_1(index) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getCpu_1(index) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getEthernet_1(index) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getFireWire_1(index) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getHardDriveController_1(index) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getHardDrive_1(index) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getMachineAccessControlAddress_1(index) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getMonitor_1(index) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getUsb_1(index) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getVideo_1(index) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getComponent_1(index) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function toString_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function compareTo_1(hardwareInterface) {
        return true;
    }
    

    function difference_1(hardwareInterface) {
        return ::StdUtil.getInstance_0().NULL_TABLE;
    }
    

    function isNextHardware_1(nextLine) {
        return false;
    }
}


