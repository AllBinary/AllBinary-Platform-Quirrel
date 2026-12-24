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

::AbeLicenseInterfaceFactory <- class(::JObject) {
    static jclassname = "AbeLicenseInterfaceFactory";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";
    static jclinitstate = [0, "AbeLicenseInterfaceFactory"];
    logUtil = null;
    commonStrings = null;
    time = 0;
    check = false;
    checkPeriod = 0;
    abeLicenseInterface = null;

    function initFields_AbeLicenseInterfaceFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.time = 0;
        this.check = false;
        this.checkPeriod = 36000000;
        this.abeLicenseInterface = null;
    }
    function staticGet_SINGLETON() {
        if (::AbeLicenseInterfaceFactory.jclinitstate[0] != 3) {
            ::jclinit(::AbeLicenseInterfaceFactory);
            if (!("AbeLicenseInterfaceFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["AbeLicenseInterfaceFactory.SINGLETON"] <- null;
                ::jstatic["AbeLicenseInterfaceFactory.SINGLETON"] <- ::AbeLicenseInterfaceFactory().jinit_AbeLicenseInterfaceFactory_0();
            }
        }
        return ::jstatic["AbeLicenseInterfaceFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::AbeLicenseInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::AbeLicenseInterfaceFactory);
        ::jstatic["AbeLicenseInterfaceFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AbeLicenseInterfaceFactory, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::AbeLicenseInterfaceFactory.staticGet_SINGLETON();
    }
    

    function jinit_AbeLicenseInterfaceFactory_0() {
        if (::AbeLicenseInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::AbeLicenseInterfaceFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbeLicenseInterfaceFactory();
        return this;
    }
    

    function getLicenseInstance_1(abeClientInformation) {
        if (this.isTimeToGetKey_0()) {
            return this.get_1(abeClientInformation);
        } else {
            return this.abeLicenseInterface;
        }
    }
    

    function get_1(abeClientInformation) {
        try {
            this.logUtil.putF_3("Getting Keys", this, this.commonStrings.GET);
            this.abeLicenseInterface = ::AbeNoLicense.getInstance_0();
            local licenseClient = ::AbeLicenseClient().jinit_AbeLicenseClient_0();
            this.abeLicenseInterface = licenseClient.get_1(abeClientInformation);
            if ((this.abeLicenseInterface != null)) {
                this.logUtil.putF_3(("Default Key: " + this.abeLicenseInterface.getKey_1(::AbeClientInformationData.getInstance_0().KEY)), this, this.commonStrings.GET);
            }
            return this.abeLicenseInterface;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "IOException")) {
                local e = jcaught0;
            this.logUtil.put_4("Licensing IO Error", this, this.commonStrings.GET, e);
            throw ::LicensingException().jinit_LicensingException_1("License Server Connection Error");
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4("Licensing Failure", this, this.commonStrings.GET, e);
            throw ::LicensingException().jinit_LicensingException_1(("Unknown License Failure: " + ::jcall(::jgetclass(this), "getName_0")));
            } else {
                throw jcaught0;
            }
        }
    }
    

    function isTimeToGetKey_0() {
        local calendar = ::Calendar.getInstance_0();
        local currentTime = calendar.getTimeInMillis_0();
        if ((((((this.abeLicenseInterface == null) || (this.abeLicenseInterface == ::AbeNoLicense.getInstance_0())) || !this.abeLicenseInterface.hasKey_0()) || this.isCheck_0()) || ((currentTime - this.checkPeriod) > this.time))) {
            this.abeLicenseInterface = null;
            this.time = currentTime;
            return true;
        } else {
            return false;
        }
    }
    

    function setCheck_1(check) {
        this.check = check;
    }
    

    function isCheck_0() {
        return this.check;
    }
}


