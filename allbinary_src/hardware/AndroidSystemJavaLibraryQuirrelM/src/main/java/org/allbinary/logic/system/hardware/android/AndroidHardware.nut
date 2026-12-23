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
// package org.allbinary.logic.system.hardware.android

::AndroidHardware <- class(::JObject) {
    static jclassname = "AndroidHardware";
    static jpackage = "org.allbinary.logic.system.hardware.android";
    static jinterfaces = " HardwareInterface ";
    logUtil = null;
    commonStrings = null;
    componentInterfaceVector = null;
    PROC_BUS_INPUT_DIRECTORY = null;
    DEVICES = null;
    MINHARDWARE = 0;

    function initFields_AndroidHardware() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.componentInterfaceVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.PROC_BUS_INPUT_DIRECTORY = "/proc/bus/input/";
        this.DEVICES = (this.PROC_BUS_INPUT_DIRECTORY + "devices/");
        this.MINHARDWARE = 3;
    }
    

    function jinit_AndroidHardware_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AndroidHardware();
        this.init_1(this.DEVICES);
        local size = this.componentInterfaceVector.size_0();
        if ((size < this.MINHARDWARE)) {
            throw ::Exception().jinit_Exception_1("Not Enough Data For A Valid License On Linux");
        }
        return this;
    }
    

    function init_1(filePath) {
        local lineNumberReader = ::NullCloseable.staticGet_NULL_CLOSEABLE();
        local jthrown0 = null;
        try {
            try {
            lineNumberReader = this.get_1(filePath);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(("Hardware Data: " + this.toString_0()), this, this.commonStrings.INIT, e);
            throw e;
            } else {
                throw jcaught0;
            }
        }
        } catch (jfinally0) {
            jthrown0 = jfinally0;
        }
            if ((lineNumberReader != null)) {
                lineNumberReader.close_0();
            }
        if (jthrown0 != null) throw jthrown0;
    }
    

    function get_1(filePath) {
        this.componentInterfaceVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local pciFile = ::FileReader().jinit_FileReader_1(filePath);
        local lineNumberReader = ::LineNumberReader().jinit_LineNumberReader_1(pciFile);
        this.logUtil.putF_3("File Found", this, this.commonStrings.CONSTRUCTOR);
        local nextLine = lineNumberReader.readLine_0();
        while ((nextLine != null)) {
            nextLine = lineNumberReader.readLine_0();
            if ((nextLine != null)) {
                this.componentInterfaceVector.add_1(::UnknownHardware().jinit_UnknownHardware_1(nextLine));
            }
        }
        return lineNumberReader;
    }
    

    function getComponent_1(index) {
        return this.componentInterfaceVector.get_1(index);
    }
    

    function toString_0() {
        local stringBuilder = ::StringMaker().jinit_StringMaker_0();
        local size = this.componentInterfaceVector.size_0();
        for (local index = 0; (index < size); index++) {
            local componentInterface = this.componentInterfaceVector.get_1(index);
            stringBuilder.append_1(::jcall(componentInterface, "toString_0"));
            stringBuilder.append_1(::CommonSeps.getInstance_0().NEW_LINE);
        }
        return ::jcall(stringBuilder, "toString_0");
    }
    

    function compareTo_1(hardwareInterface) {
        return true;
    }
    

    function difference_1(hardwareInterface) {
        return ::StdUtil.getInstance_0().NULL_TABLE;
    }
}


