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

::XmlRpcAbeLicenseRetrievalClient <- class(::XmlRpcAbeClient) {
    static jclassname = "XmlRpcAbeLicenseRetrievalClient";
    static jpackage = "org.allbinary.logic.system.security.licensing.client";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_XmlRpcAbeLicenseRetrievalClient() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_XmlRpcAbeLicenseRetrievalClient_1(clientInfo) {
        ::XmlRpcAbeClient.jinit_XmlRpcAbeClient_2.call(this, clientInfo, "LicServ.getLicense");
        this.initFields_XmlRpcAbeLicenseRetrievalClient();
        return this;
    }
    

    function get_2(anyType, cryptInterface) {
        try {
            local server = this.getClientInfo_0().getLicenseServer_1(this.getServer_0());
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(this.TRYING);
            stringBuffer.appendint_1(this.getServer_0());
            stringBuffer.append_1(this.SEP);
            stringBuffer.append_1(server);
            this.logUtil.putF_3((::CommonLabels.getInstance_0().START_LABEL + ::jcall(stringBuffer, "toString_0")), this, this.commonStrings.GET);
            local param = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local xmlRpcClient = ::XmlRpcClient().jinit_XmlRpcClient_1(server);
            this.setClient_1(xmlRpcClient);
            xmlRpcClient.setBasicAuthentication_2(::StringUtil.getInstance_0().EMPTY_STRING, ::StringUtil.getInstance_0().EMPTY_STRING);
            local hashtable = this.getClientInfo_0().toHashtable_0();
            this.logUtil.putF_3((::jstr(this.CLIENT_INFO) + ::jcall(hashtable, "toString_0")), this, this.commonStrings.GET);
            param.add_1(hashtable);
            local result = xmlRpcClient.executeWithCrypt_3(this.getRemoteMethod_0(), param, cryptInterface);
            this.logUtil.putF_3((::jstr(this.RESULT) + ::jcall(result, "toString_0")), this, this.commonStrings.GET);
            local resultHashtable = result;
            if (!::AbeClientLicense.hasRequiredKeys_1(resultHashtable)) {
                this.logUtil.putF_3(this.INVALID, this, this.commonStrings.GET);
                return this.tryAnother_1(anyType);
            }
            local abeLicenseInterface = ::AbeClientLicense().jinit_AbeClientLicense_1(resultHashtable);
            this.logUtil.putF_3((this.commonStrings.END + ::jcall(stringBuffer, "toString_0")), this, this.commonStrings.GET);
            ::jinheritedstaticset(::XmlRpcAbeLicenseRetrievalClient, "isOnline", true);
            return abeLicenseInterface;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "IOException")) {
                local e = jcaught0;
            this.logUtil.put_4(this.EXCEPTION_IN_CLIENT, this, this.commonStrings.GET, e);
            this.logUtil.putF_3((::jstr(this.TRYING_OTHER_SERVERS) + ::ExceptionUtil.getInstance_0().getStackTrace_1(e)), this, this.commonStrings.GET);
            if (!::jcall(e.getMessage_0(), "startsWith_1", this.HOST_NOT_RESOLVED)) {
                return this.tryAnother_1(anyType);
            } else {
                ::jinheritedstaticset(::XmlRpcAbeLicenseRetrievalClient, "isOnline", false);
                throw ::Exception().jinit_Exception_1(this.HOST_NOT_RESOLVED_MSG);
            }
            } else if (::jinstanceof(jcaught0, "XmlRpcException")) {
                local e = jcaught0;
            this.logUtil.put_4(this.SERVER_REPORTED_ERROR, this, this.commonStrings.GET, e);
            return this.tryAnother_1(anyType);
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.UNKNOWN_ERROR, this, this.commonStrings.GET, e);
            return this.tryAnother_1(anyType);
            } else {
                throw jcaught0;
            }
        }
    }
}


