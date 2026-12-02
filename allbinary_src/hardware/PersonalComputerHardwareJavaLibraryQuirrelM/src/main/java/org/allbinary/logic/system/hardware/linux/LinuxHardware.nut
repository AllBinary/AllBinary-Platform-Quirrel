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
    logUtil = null;
    commonStrings = null;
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

    function initFields_LinuxHardware() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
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
        this.NAME = "Linux Hardware Profile";
        this.MINHARDWARE = 5;
    }
    function staticGet_PCIFILE() {
        if (!("LinuxHardware.PCIFILE" in ::jstatic)) {
            ::jstatic["LinuxHardware.PCIFILE"] <- null;
            ::jstatic["LinuxHardware.PCIFILE"] <- "/proc/pci";
        }
        return ::jstatic["LinuxHardware.PCIFILE"];
    }
    function staticSet_PCIFILE(value) {
        ::jstatic["LinuxHardware.PCIFILE"] <- value;
        return value;
    };
    

    function jinit_LinuxHardware_1(path) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LinuxHardware();
        this.init_1(path);
        return this;
    }
    

    function jinit_LinuxHardware_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LinuxHardware();
        this.init_1(::LinuxHardware.staticGet_PCIFILE());
        if ((this.componentInterfaceVector.size_0() < this.MINHARDWARE)) {
            throw ::Exception().jinit_Exception_1("Not Enough Data For A Valid License On Linux");
        }
        local cpu = ::Cpu().jinit_Cpu_0();
        if ((cpu != null)) {
            this.cpuInterfaceVector.add_1(cpu);
            this.componentInterfaceVector.add_1(cpu);
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().OS)) {
            this.logUtil.putF_3(("Hardware Data: " + this.toString_0()), this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    function init_1(filePath) {
        local lineNumberReader = null;
        try {
            this.init_2(lineNumberReader, filePath);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().OS)) {
                this.logUtil.put_4(("Hardware Data: " + this.toString_0()), this, this.commonStrings.CONSTRUCTOR, e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function init_2(lineNumberReader, filePath) {
        local jthrown1 = null;
        try {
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
            local pciFile = ::FileReader().jinit_FileReader_1(filePath);
            lineNumberReader = ::LineNumberReader().jinit_LineNumberReader_1(pciFile);
            if ((lineNumberReader == null)) {
                local fileVector = ::SubDirectory.getInstance_0().search_2(filePath, ::AbFile.createAbFile_1(::FilePathData.getInstance_0().PATH_START));
                if (!::jcall(fileVector, "isEmpty_0")) {
                    local file = fileVector.get_1(0);
                    lineNumberReader = ::LineNumberReader().jinit_LineNumberReader_1(::FileReader().jinit_FileReader_1(file.getPath_0()));
                }
                if ((lineNumberReader == null)) {
                    throw ::Exception().jinit_Exception_1("No Linux File Data");
                }
            }
            if ((lineNumberReader != null)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().OS)) {
                    this.logUtil.putF_3("PCI File Found", this, this.commonStrings.CONSTRUCTOR);
                }
                local nextLine = lineNumberReader.readLine_0();
                while ((nextLine != null)) {
                    if (this.isNextHardware_1(nextLine)) {
                        break;
                    }
                    nextLine = lineNumberReader.readLine_0();
                }
                while (this.isNextHardware_1(nextLine)) {
                    local componentData = ::StringMaker().jinit_StringMaker_0();
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().OS)) {
                        this.logUtil.putF_3(("Found Hardware Device: " + ::jstr(this.componentInterfaceVector.size_0())), this, this.commonStrings.CONSTRUCTOR);
                    }
                    componentData.append_1(nextLine);
                    componentData.append_1(::CommonSeps.getInstance_0().NEW_LINE);
                    nextLine = lineNumberReader.readLine_0();
                    local componentType = ::PCComponentFactory.getInstance_0().getComponentType_1(nextLine);
                    while (true) {
                        componentData.append_1(nextLine);
                        componentData.append_1(::CommonSeps.getInstance_0().NEW_LINE);
                        nextLine = lineNumberReader.readLine_0();
                        if (((nextLine == null) || this.isNextHardware_1(nextLine))) {
                            break;
                        }
                    }
                    local componentInterface = ::PCComponentFactory.getInstance_0().getInstance_2(componentType, ::jcall(componentData, "toString_0"));
                    if ((componentInterface != null)) {
                        this.componentInterfaceVector.add_1(componentInterface);
                    }
                }
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().OS)) {
                    this.logUtil.putF_3("Could not load PCI File", this, this.commonStrings.CONSTRUCTOR);
                }
            }
            lineNumberReader.close_0();
        } catch (jcaught1) {
            throw jcaught1;
        }
        } catch (jfinally1) {
            jthrown1 = jfinally1;
        }
            if ((lineNumberReader != null)) {
                lineNumberReader.close_0();
            }
        if (jthrown1 != null) throw jthrown1;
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
            hardwareBuffer.append_1("Component ");
            hardwareBuffer.appendint_1(index);
            hardwareBuffer.append_1(": \n");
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
    

    function isNextHardware_1(nextLine) {
        if ((nextLine != null)) {
            local index = ::jcall(nextLine, "indexOf_1", "Bus");
            if (((index >= 0) && (index < 4))) {
                return true;
            }
        }
        return false;
    }
}


