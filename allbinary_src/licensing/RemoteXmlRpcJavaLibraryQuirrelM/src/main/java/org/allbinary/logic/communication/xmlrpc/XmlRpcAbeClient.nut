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
// package org.allbinary.logic.communication.xmlrpc

::XmlRpcAbeClient <- class(::JObject) {
    static jclassname = "XmlRpcAbeClient";
    static jpackage = "org.allbinary.logic.communication.xmlrpc";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    remoteMethod = null;
    clientInfo = null;
    client = null;
    server = 0;
    start = 0;
    maxServers = 0;
    isDone = false;
    START_SERVER = null;
    TRYING = null;
    SEP = null;
    CLIENT_INFO = null;
    RESULT = null;
    INVALID = null;
    EXCEPTION_IN_CLIENT = null;
    SERVER_REPORTED_ERROR = null;
    UNKNOWN_ERROR = null;
    TRYING_OTHER_SERVERS = null;
    HOST_NOT_RESOLVED_MSG = null;
    HOST_NOT_RESOLVED = null;
    myRandomFactory = null;

    function initFields_XmlRpcAbeClient() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        this.client = ::NullXmlRpcHandler.staticGet_NULL_XML_RPC_HANDLER();
        ;
        this.start = 0;
        this.maxServers = 0;
        ;
        this.START_SERVER = "Start With Server #";
        this.TRYING = "Trying Server #";
        this.SEP = ::CommonLabels.getInstance_0().COLON_SEP;
        this.CLIENT_INFO = "Client Info: \n";
        this.RESULT = (::CommonLabels.getInstance_0().RESULT_ + ::CommonSeps.getInstance_0().NEW_LINE);
        this.INVALID = "License data is Invalid Trying Other Servers";
        this.EXCEPTION_IN_CLIENT = "Exception in client";
        this.SERVER_REPORTED_ERROR = "Server reported error";
        this.UNKNOWN_ERROR = "Unknown License Retrieval Failure";
        this.TRYING_OTHER_SERVERS = "IOException Trying Other Servers";
        this.HOST_NOT_RESOLVED_MSG = "Not Trying Again Since Host Unresolved";
        this.HOST_NOT_RESOLVED = "Host is unresolved";
        this.myRandomFactory = ::MyRandomFactory.getInstance_0();
    }
    function staticGet_isOnline() {
        if (!("XmlRpcAbeClient.isOnline" in ::jstatic)) {
            ::jstatic["XmlRpcAbeClient.isOnline"] <- false;
            ::jstatic["XmlRpcAbeClient.isOnline"] <- true;
        }
        return ::jstatic["XmlRpcAbeClient.isOnline"];
    }
    function staticSet_isOnline(value) {
        ::jstatic["XmlRpcAbeClient.isOnline"] <- value;
        return value;
    };
    

    function jinit_XmlRpcAbeClient_2(clientInfo, remoteMethod) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_XmlRpcAbeClient();
        this.remoteMethod = remoteMethod;
        this.clientInfo = clientInfo;
        if ((clientInfo.getNumberOfLicenseServers_0() > 1)) {
            this.maxServers = ::jint(clientInfo.getNumberOfLicenseServers_0() - 2);
            this.start = ::jint(this.myRandomFactory.getAbsoluteNextInt_1(this.maxServers) + 1);
        } else if ((clientInfo.getNumberOfLicenseServers_0() == 1)) {
            this.maxServers = 0;
            this.start = 0;
        }
        this.isDone = false;
        this.server = this.start;
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.START_SERVER);
        stringBuffer.appendint_1(this.getServer_0());
        stringBuffer.append_1(this.SEP);
        stringBuffer.append_1(clientInfo.getLicenseServer_1(this.getServer_0()));
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.CONSTRUCTOR);
        return this;
    }
    

    function get_1(anyType) {
        ::ForcedLogUtil.log_2(this.commonStrings.NOT_IMPLEMENTED, this);
        return ::NullUtil.getInstance_0().NULL_OBJECT;
    }
    

    function tryAnother_1(anyType) {
        if ((this.getServer_0() < this.getMaxServers_0())) {
            this.setServer_1(::jint(this.getServer_0() + 1));
        } else {
            this.setServer_1(0);
        }
        if (((this.getServer_0() != this.getStart_0()) && !this.isIsDone_0())) {
            return this.get_1(anyType);
        } else {
            this.setIsDone_1(true);
        }
        throw ::Exception().jinit_Exception_1("Tried All Servers But Still Failed");
    }
    

    function getClientInfo_0() {
        return this.clientInfo;
    }
    

    function getClient_0() {
        return this.client;
    }
    

    function setClient_1(client) {
        this.client = client;
    }
    

    function getServer_0() {
        return this.server;
    }
    

    function setServer_1(server) {
        this.server = server;
    }
    

    function getStart_0() {
        return this.start;
    }
    

    function setStart_1(start) {
        this.start = start;
    }
    

    function getMaxServers_0() {
        return this.maxServers;
    }
    

    function setMaxServers_1(maxServers) {
        this.maxServers = maxServers;
    }
    

    function isIsDone_0() {
        return this.isDone;
    }
    

    function setIsDone_1(isDone) {
        this.isDone = isDone;
    }
    

    function getRemoteMethod_0() {
        return this.remoteMethod;
    }
}


