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

::HardDriveController <- class(::JObject) {
    static jclassname = "HardDriveController";
    static jpackage = "org.allbinary.logic.system.hardware.components.linux";
    static jinterfaces = " HardwareComponentInterface HardDriveControllerInterface ";
    data = null;

    function initFields_HardDriveController() {
        ;
    }
    

    function jinit_HardDriveController_1(data) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HardDriveController();
        this.data = data;
        return this;
    }
    

    function compareTo_1(componentInterface) {
        return true;
    }
    

    function toString_0() {
        return this.data;
    }
}


