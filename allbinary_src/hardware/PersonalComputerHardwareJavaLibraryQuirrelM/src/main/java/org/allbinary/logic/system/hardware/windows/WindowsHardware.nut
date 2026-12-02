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
// package org.allbinary.logic.system.hardware.windows

::WindowsHardware <- class(::JObject) {
    static jclassname = "WindowsHardware";
    static jpackage = "org.allbinary.logic.system.hardware.windows";
    static jinterfaces = " HardwareInterface ";
    componentInterfaceVector = null;
    videoInterfaceVector = null;
    hardDriveControllerInterfaceVector = null;
    cpuInterfaceVector = null;
    usbInterfaceVector = null;
    ethernetInterfaceVector = null;
    multimediaInterfaceVector = null;
    fireWireInterfaceVector = null;
    bridgeInterfaceVector = null;
    hardDriveInterfaceVector = null;
    macInterfaceVector = null;
    monitorInterfaceVector = null;
    NAME = null;
    MINHARDWARE = 0;
    componentFactory = null;

    function initFields_WindowsHardware() {
        this.componentInterfaceVector = null;
        this.videoInterfaceVector = null;
        this.hardDriveControllerInterfaceVector = null;
        this.cpuInterfaceVector = null;
        this.usbInterfaceVector = null;
        this.ethernetInterfaceVector = null;
        this.multimediaInterfaceVector = null;
        this.fireWireInterfaceVector = null;
        this.bridgeInterfaceVector = null;
        this.hardDriveInterfaceVector = null;
        this.macInterfaceVector = null;
        this.monitorInterfaceVector = null;
        this.NAME = "Windows Hardware Profile";
        this.MINHARDWARE = 0;
        this.componentFactory = ::ComponentFactory.getInstance_0();
    }
    

    function jinit_WindowsHardware_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WindowsHardware();
        try {
            this.componentInterfaceVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            this.videoInterfaceVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            this.hardDriveControllerInterfaceVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            this.cpuInterfaceVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            this.usbInterfaceVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            this.ethernetInterfaceVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            this.multimediaInterfaceVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            this.fireWireInterfaceVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            this.bridgeInterfaceVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            this.hardDriveInterfaceVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            this.macInterfaceVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            this.monitorInterfaceVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            if ((this.componentInterfaceVector.size_0() < this.MINHARDWARE)) {
                throw ::Exception().jinit_Exception_1("Not Enough Data For A Valid License On Windows");
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            throw e;
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function getComponentType_1(component) {
        if ((::jcall(component, "indexOf_1", ::jcall(this.componentFactory.ETHERNET, "toString_0")) >= 0)) {
            return ::jcall(this.componentFactory.ETHERNET, "toString_0");
        } else if ((::jcall(component, "indexOf_1", ::jcall(this.componentFactory.BRIDGE, "toString_0")) >= 0)) {
            return ::jcall(this.componentFactory.BRIDGE, "toString_0");
        } else if ((::jcall(component, "indexOf_1", ::jcall(this.componentFactory.IDE, "toString_0")) >= 0)) {
            return ::jcall(this.componentFactory.IDE, "toString_0");
        } else if ((::jcall(component, "indexOf_1", ::jcall(this.componentFactory.MULTIMEDIA, "toString_0")) >= 0)) {
            return ::jcall(this.componentFactory.MULTIMEDIA, "toString_0");
        } else if ((::jcall(component, "indexOf_1", ::jcall(this.componentFactory.SCSI, "toString_0")) >= 0)) {
            return ::jcall(this.componentFactory.SCSI, "toString_0");
        } else if ((::jcall(component, "indexOf_1", ::jcall(this.componentFactory.USB, "toString_0")) >= 0)) {
            return ::jcall(this.componentFactory.USB, "toString_0");
        } else if ((::jcall(component, "indexOf_1", ::jcall(this.componentFactory.VGA, "toString_0")) >= 0)) {
            return ::jcall(this.componentFactory.VGA, "toString_0");
        } else {
            return null;
        }
    }
    

    function getMultimedia_1(index) {
        return this.multimediaInterfaceVector.get_1(index);
    }
    

    function getBridge_1(index) {
        return this.bridgeInterfaceVector.get_1(index);
    }
    

    function getCpu_1(index) {
        return this.cpuInterfaceVector.get_1(index);
    }
    

    function getEthernet_1(index) {
        return this.ethernetInterfaceVector.get_1(index);
    }
    

    function getFireWire_1(index) {
        return this.fireWireInterfaceVector.get_1(index);
    }
    

    function getHardDriveController_1(index) {
        return this.hardDriveControllerInterfaceVector.get_1(index);
    }
    

    function getHardDrive_1(index) {
        return this.hardDriveInterfaceVector.get_1(index);
    }
    

    function getMachineAccessControlAddress_1(index) {
        return this.macInterfaceVector.get_1(index);
    }
    

    function getMonitor_1(index) {
        return this.monitorInterfaceVector.get_1(index);
    }
    

    function getUsb_1(index) {
        return this.usbInterfaceVector.get_1(index);
    }
    

    function getVideo_1(index) {
        return this.videoInterfaceVector.get_1(index);
    }
    

    function getComponent_1(index) {
        return this.componentInterfaceVector.get_1(index);
    }
    

    function toString_0() {
        local hardwareBuffer = ::StringMaker().jinit_StringMaker_0();
        local size = this.componentInterfaceVector.size_0();
        for (local index = 0; (index < size); index++) {
            local componentInterface = this.componentInterfaceVector.get_1(index);
            hardwareBuffer.append_1(::jcall(componentInterface, "toString_0"));
            hardwareBuffer.append_1(::CommonSeps.getInstance_0().NEW_LINE);
        }
        return ::jcall(hardwareBuffer, "toString_0");
    }
    

    function compareTo_1(hardwareInterface) {
        return true;
    }
    

    function difference_1(hardwareInterface) {
        return ::StdUtil.getInstance_0().NULL_TABLE;
    }
}


