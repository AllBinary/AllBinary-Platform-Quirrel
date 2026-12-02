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
// package org.allbinary.logic.system.security.licensing.registration

::XmlRpcRemoteLicenseRegistrationClient <- class(::XmlRpcAbeClient) {
    static jclassname = "XmlRpcRemoteLicenseRegistrationClient";
    static jpackage = "org.allbinary.logic.system.security.licensing.registration";
    static jinterfaces = " ";
    logUtil = null;
    PAGE = null;

    function initFields_XmlRpcRemoteLicenseRegistrationClient() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.PAGE = "licenseregistrationserverssl.php";
    }
    

    function jinit_XmlRpcRemoteLicenseRegistrationClient_1(clientInfo) {
        ::XmlRpcAbeClient.jinit_XmlRpcAbeClient_2.call(this, clientInfo, "LicenseRegistrationServer.process");
        this.initFields_XmlRpcRemoteLicenseRegistrationClient();
        this.setServer_1(0);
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
            local serverUrl = this.getClientInfo_0().getLicenseServer_1(this.getServer_0());
            local index = ::jcall(serverUrl, "lastIndexOf_1", "/");
            serverUrl = (::jcall(serverUrl, "substring_2", 0, ::jint(index + 1)) + this.PAGE);
            local xmlRpcClient = ::XmlRpcClient().jinit_XmlRpcClient_1(serverUrl);
            this.setClient_1(xmlRpcClient);
            xmlRpcClient.setBasicAuthentication_2(::StringUtil.getInstance_0().EMPTY_STRING, ::StringUtil.getInstance_0().EMPTY_STRING);
            local hashtable = anyType;
            this.logUtil.putF_3((::jstr(this.CLIENT_INFO) + ::jcall(hashtable, "toString_0")), this, this.commonStrings.GET);
            param.add_1(hashtable);
            local result = xmlRpcClient.executeWithCrypt_3(this.getRemoteMethod_0(), param, cryptInterface);
            this.logUtil.putF_3((::jstr(this.RESULT) + ::jcall(result, "toString_0")), this, this.commonStrings.GET);
            ::jinheritedstaticset(::XmlRpcRemoteLicenseRegistrationClient, "isOnline", true);
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "IOException")) {
                local e = jcaught0;
            this.logUtil.putF_3((::jstr(this.TRYING_OTHER_SERVERS) + ::ExceptionUtil.getInstance_0().getStackTrace_1(e)), this, this.commonStrings.GET);
            if (!::jcall(e.getMessage_0(), "startsWith_1", this.HOST_NOT_RESOLVED)) {
                return this.tryAnother_1(anyType);
            } else {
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


