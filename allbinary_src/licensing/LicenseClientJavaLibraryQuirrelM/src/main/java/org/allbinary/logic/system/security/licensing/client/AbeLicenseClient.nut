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
// package org.allbinary.logic.system.security.licensing.client

::AbeLicenseClient <- class(::JObject) {
    static jclassname = "AbeLicenseClient";
    static jpackage = "org.allbinary.logic.system.security.licensing.client";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    MINSERVERS = 0;

    function initFields_AbeLicenseClient() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.MINSERVERS = 3;
    }
    

    function jinit_AbeLicenseClient_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbeLicenseClient();
        return this;
    }
    

    function get_1(abeClientInformation) {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.GET);
            local xmlRpcAbeLicenseClient = ::XmlRpcAbeLicenseRetrievalClient().jinit_XmlRpcAbeLicenseRetrievalClient_1(abeClientInformation);
            local abeLicenseInterface = xmlRpcAbeLicenseClient.get_1(null);
            local licenseId = abeLicenseInterface.getLicenseId_0();
            local servers = abeLicenseInterface.getServers_0();
            local isNewLicenseId = false;
            local isBetterServerList = false;
            local stringValidationUtil = ::StringValidationUtil.getInstance_0();
            if ((::jcall(stringValidationUtil, "isEmpty_1", abeClientInformation.getLicenseId_0()) && !abeClientInformation.isSameId_1(licenseId))) {
                isNewLicenseId = true;
            }
            if (((servers.size_0() >= this.MINSERVERS) && abeClientInformation.isLargerOrDifferentServerList_1(servers))) {
                isBetterServerList = true;
            }
            if ((isBetterServerList || isNewLicenseId)) {
                local initInfo = ::LicenseInitInfoUtil.getInstance_0().read_0();
                initInfo.setLicenseId_1(licenseId);
                initInfo.setServerList_1(servers);
                ::LicenseInitInfoUtil.getInstance_0().write_1(initInfo);
                abeClientInformation.init_0();
            }
            this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.GET);
            return abeLicenseInterface;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
}


