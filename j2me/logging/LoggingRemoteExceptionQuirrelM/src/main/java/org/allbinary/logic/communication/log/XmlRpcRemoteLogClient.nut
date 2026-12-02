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
// package org.allbinary.logic.communication.log

::XmlRpcRemoteLogClient <- class(::XmlRpcAbeClient) {
    static jclassname = "XmlRpcRemoteLogClient";
    static jpackage = "org.allbinary.logic.communication.log";
    static jinterfaces = " ";
    noCrypt = null;

    function initFields_XmlRpcRemoteLogClient() {
        this.noCrypt = ::NoCrypt().jinit_NoCrypt_0();
    }
    

    function jinit_XmlRpcRemoteLogClient_1(clientInfo) {
        ::XmlRpcAbeClient.jinit_XmlRpcAbeClient_2.call(this, clientInfo, "SSLLogServ.logUtil");
        this.initFields_XmlRpcRemoteLogClient();
        return this;
    }
    

    function get_1(anyType) {
        try {
            local param = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local serverUrl = this.getClientInfo_0().getLicenseServer_1(this.getServer_0());
            local index = ::jcall(serverUrl, "lastIndexOf_1", "/");
            serverUrl = (::jcall(serverUrl, "substring_2", 0, ::jint(index + 1)) + "logservssl.php");
            local xmlRpcClient = ::XmlRpcClient().jinit_XmlRpcClient_1(serverUrl);
            this.setClient_1(xmlRpcClient);
            xmlRpcClient.setBasicAuthentication_2(::StringUtil.getInstance_0().EMPTY_STRING, ::StringUtil.getInstance_0().EMPTY_STRING);
            local hashtable = anyType;
            param.add_1(hashtable);
            local result = xmlRpcClient.executeWithCrypt_3(this.getRemoteMethod_0(), param, this.noCrypt);
            ::System.staticGet_out().println_1(((::CommonLabels.getInstance_0().RESULT_ + ::CommonSeps.getInstance_0().NEW_LINE) + ::jcall(result, "toString_0")));
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "IOException")) {
                local e = jcaught0;
            ::System.staticGet_out().println_1("IOException Trying Other Servers");
            if (!::jcall(e.getMessage_0(), "startsWith_1", this.HOST_NOT_RESOLVED)) {
                return this.tryAnother_1(anyType);
            } else {
                throw ::Exception().jinit_Exception_1(this.HOST_NOT_RESOLVED_MSG);
            }
            } else if (::jinstanceof(jcaught0, "XmlRpcException")) {
                local e = jcaught0;
            return this.tryAnother_1(anyType);
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            return this.tryAnother_1(anyType);
            } else {
                throw jcaught0;
            }
        }
    }
}


