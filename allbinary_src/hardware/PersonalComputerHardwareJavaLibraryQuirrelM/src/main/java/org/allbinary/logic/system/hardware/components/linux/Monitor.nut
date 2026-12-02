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

::Monitor <- class(::JObject) {
    static jclassname = "Monitor";
    static jpackage = "org.allbinary.logic.system.hardware.components.linux";
    static jinterfaces = " HardwareComponentInterface MonitorInterface ";
    data = null;

    function initFields_Monitor() {
        ;
    }
    

    function jinit_Monitor_1(data) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Monitor();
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


