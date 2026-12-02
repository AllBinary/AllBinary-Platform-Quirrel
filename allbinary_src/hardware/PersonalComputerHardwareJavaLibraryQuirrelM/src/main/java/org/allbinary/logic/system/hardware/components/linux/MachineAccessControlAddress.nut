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
// package org.allbinary.logic.system.hardware.components.linux

::MachineAccessControlAddress <- class(::JObject) {
    static jclassname = "MachineAccessControlAddress";
    static jpackage = "org.allbinary.logic.system.hardware.components.linux";
    static jinterfaces = " HardwareComponentInterface MachineAccessControlAddressInterface ";

    function initFields_MachineAccessControlAddress() {
    }
    

    function jinit_MachineAccessControlAddress_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MachineAccessControlAddress();
        return this;
    }
    

    function compareTo_1(componentInterface) {
        return true;
    }
    

    function toString_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
}


