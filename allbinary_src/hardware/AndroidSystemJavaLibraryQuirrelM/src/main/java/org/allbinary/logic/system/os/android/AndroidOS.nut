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
// package org.allbinary.logic.system.os.android

::AndroidOS <- class(::GenericOperatingSystem) {
    static jclassname = "AndroidOS";
    static jpackage = "org.allbinary.logic.system.os.android";
    static jinterfaces = " ";
    stringBuffer = null;
    DEVICE_ID = null;
    DEVICE_SOFTWARE_VERSION = null;
    LINE_1_NUMBER = null;
    OUYA = null;

    function initFields_AndroidOS() {
        this.stringBuffer = ::StringMaker().jinit_StringMaker_0();
        this.DEVICE_ID = "DeviceId";
        this.DEVICE_SOFTWARE_VERSION = "DeviceSoftwareVersion";
        this.LINE_1_NUMBER = "Line1Number";
        this.OUYA = "ouya";
    }
    

    function jinit_AndroidOS_0() {
        ::GenericOperatingSystem.jinit_GenericOperatingSystem_0.call(this);
        this.initFields_AndroidOS();
        local SDK_VERSION = ::AndroidInfoFactory.getInstance_0().getVersion_0();
        if ((SDK_VERSION > 10)) {
            this.scalable = true;
        }
        local properties = ::AndroidSystemProperties.getInstance_0();
        local commonStrings = ::CommonSeps.getInstance_0();
        this.stringBuffer.append_1(this.DEVICE_ID);
        this.stringBuffer.append_1(commonStrings.EQUALS);
        this.stringBuffer.append_1(properties.getDeviceId_0());
        this.stringBuffer.append_1(commonStrings.SPACE);
        this.stringBuffer.append_1(this.DEVICE_SOFTWARE_VERSION);
        this.stringBuffer.append_1(commonStrings.EQUALS);
        this.stringBuffer.append_1(properties.getDeviceSoftwareVersion_0());
        this.stringBuffer.append_1(commonStrings.SPACE);
        this.stringBuffer.append_1(this.LINE_1_NUMBER);
        this.stringBuffer.append_1(commonStrings.EQUALS);
        this.stringBuffer.append_1(properties.getLine1Number_0());
        this.stringBuffer.append_1(commonStrings.SPACE);
        this.stringBuffer.append_1("NetworkCountryIso");
        this.stringBuffer.append_1(commonStrings.EQUALS);
        this.stringBuffer.append_1(properties.getNetworkCountryIso_0());
        this.stringBuffer.append_1(commonStrings.SPACE);
        this.stringBuffer.append_1("NetworkOperator");
        this.stringBuffer.append_1(commonStrings.EQUALS);
        this.stringBuffer.append_1(properties.getNetworkOperator_0());
        this.stringBuffer.append_1(commonStrings.SPACE);
        this.stringBuffer.append_1("NetworkOperatorName");
        this.stringBuffer.append_1(commonStrings.EQUALS);
        this.stringBuffer.append_1(properties.getNetworkOperatorName_0());
        this.stringBuffer.append_1(commonStrings.SPACE);
        this.stringBuffer.append_1("NetworkType");
        this.stringBuffer.append_1(commonStrings.EQUALS);
        this.stringBuffer.appendint_1(properties.getNetworkType_0());
        this.stringBuffer.append_1(commonStrings.SPACE);
        this.stringBuffer.append_1("PhoneType");
        this.stringBuffer.append_1(commonStrings.EQUALS);
        this.stringBuffer.appendint_1(properties.getPhoneType_0());
        this.stringBuffer.append_1(commonStrings.SPACE);
        this.stringBuffer.append_1("SimCountryIso");
        this.stringBuffer.append_1(commonStrings.EQUALS);
        this.stringBuffer.append_1(properties.getSimCountryIso_0());
        this.stringBuffer.append_1(commonStrings.SPACE);
        this.stringBuffer.append_1("SimOperator");
        this.stringBuffer.append_1(commonStrings.EQUALS);
        this.stringBuffer.append_1(properties.getSimOperator_0());
        this.stringBuffer.append_1(commonStrings.SPACE);
        this.stringBuffer.append_1("SimOperatorName");
        this.stringBuffer.append_1(commonStrings.EQUALS);
        this.stringBuffer.append_1(properties.getSimOperatorName_0());
        this.stringBuffer.append_1(commonStrings.SPACE);
        this.stringBuffer.append_1("SimSerialNumber");
        this.stringBuffer.append_1(commonStrings.EQUALS);
        this.stringBuffer.append_1(properties.getSimSerialNumber_0());
        this.stringBuffer.append_1(commonStrings.SPACE);
        this.stringBuffer.append_1("SubscriberId");
        this.stringBuffer.append_1(commonStrings.EQUALS);
        this.stringBuffer.append_1(properties.getSubscriberId_0());
        this.stringBuffer.append_1(commonStrings.SPACE);
        this.stringBuffer.append_1("VoiceMailAlphaTag");
        this.stringBuffer.append_1(commonStrings.EQUALS);
        this.stringBuffer.append_1(properties.getVoiceMailAlphaTag_0());
        this.stringBuffer.append_1(commonStrings.SPACE);
        this.stringBuffer.append_1("VoiceMailNumber");
        this.stringBuffer.append_1(commonStrings.EQUALS);
        this.stringBuffer.append_1(properties.getVoiceMailNumber_0());
        this.stringBuffer.append_1(commonStrings.SPACE);
        return this;
    }
    

    function isOverScan_0() {
        local properties = ::AndroidSystemProperties.getInstance_0();
        if ((::jcall(::jcall(properties.getDevice_0(), "toLowerCase_0"), "indexOf_1", this.OUYA) >= 0)) {
            return true;
        }
        return false;
    }
    

    function getOverScanXPercent_0() {
        return 90;
    }
    

    function getOverScanYPercent_0() {
        return 90;
    }
    

    function toString_0() {
        local osBuffer = ::StringMaker().jinit_StringMaker_0();
        osBuffer.append_1(::GenericOperatingSystem.toString_0.call(this));
        osBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
        osBuffer.append_1("Other System Info: \n");
        osBuffer.append_1(::jcall(this.stringBuffer, "toString_0"));
        return ::jcall(osBuffer, "toString_0");
    }
}


