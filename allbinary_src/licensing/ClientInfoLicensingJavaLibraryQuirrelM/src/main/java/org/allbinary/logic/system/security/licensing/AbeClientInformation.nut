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
// package org.allbinary.logic.system.security.licensing

// This is the information sent to the license server
::AbeClientInformation <- class(::ClientInformation) {
    static jclassname = "AbeClientInformation";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_AbeClientInformation() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_AbeClientInformation_4(name, version, specialName, shortName) {
        ::ClientInformation.jinit_ClientInformation_4.call(this, name, version, specialName, shortName);
        this.initFields_AbeClientInformation();
        return this;
    }
    

    function init_0() {
        try {
            this.setOperatingSystemInterface_1(::OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0());
            local licenseInitInfo = ::LicenseInitInfoUtil.getInstance_0().read_0();
            this.setLicenseId_1(licenseInitInfo.getLicenseId_0());
            this.setLicenseServers_1(licenseInitInfo.getServerList_0());
            local stringValidationUtil = ::StringValidationUtil.getInstance_0();
            if (::jcall(stringValidationUtil, "isEmpty_1", this.getLicenseId_0())) {
                local NONE = "No License Id";
                this.setLicenseId_1(NONE);
            }
            local commonStrings = ::CommonStrings.getInstance_0();
            ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Special Name: ").append_1(this.getSpecialName_0()), "toString_0"), this, commonStrings.CONSTRUCTOR);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local logUtil = ::LogUtil.getInstance_0();
            local commonStrings = ::CommonStrings.getInstance_0();
            logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


