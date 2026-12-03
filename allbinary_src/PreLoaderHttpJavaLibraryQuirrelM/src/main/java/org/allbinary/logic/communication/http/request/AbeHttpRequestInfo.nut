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
// package org.allbinary.logic.communication.http.request

::AbeHttpRequestInfo <- class(::JObject) {
    static jclassname = "AbeHttpRequestInfo";
    static jpackage = "org.allbinary.logic.communication.http.request";
    static jinterfaces = " ";
    NAME = null;
    abeHttpRequestInfoData = null;
    commonSeps = null;
    httpUserAgent = null;
    remoteAddress = null;
    remoteHost = null;
    remoteHostByAddr = null;
    remotePort = null;
    requestedFilePath = null;

    function initFields_AbeHttpRequestInfo() {
        this.NAME = "AbeHttpRequestInfo";
        this.abeHttpRequestInfoData = ::AbeHttpRequestInfoData.getInstance_0();
        this.commonSeps = ::CommonSeps.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    // jquirrel overload: HashMap
    function jinit_AbeHttpRequestInfo_1_jo1(hashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbeHttpRequestInfo();
        local stringUtil = ::StringUtil.getInstance_0();
        this.httpUserAgent = stringUtil.getNonNull_1(hashMap.get_1(this.abeHttpRequestInfoData.HTTP_USER_AGENT));
        this.remoteAddress = stringUtil.getNonNull_1(hashMap.get_1(this.abeHttpRequestInfoData.REMOTE_ADDRESS));
        this.remoteHost = stringUtil.getNonNull_1(hashMap.get_1(this.abeHttpRequestInfoData.REMOTE_HOST));
        this.remoteHostByAddr = stringUtil.getNonNull_1(hashMap.get_1(this.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS));
        this.remotePort = stringUtil.getNonNull_1(hashMap.get_1(this.abeHttpRequestInfoData.REMOTE_PORT));
        this.requestedFilePath = stringUtil.getNonNull_1(hashMap.get_1(this.abeHttpRequestInfoData.REQUEST_FILE_PATH));
        return this;
    }
    

    // jquirrel overload: HttpServletRequest
    function jinit_AbeHttpRequestInfo_1_jo2(httpServletRequest) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbeHttpRequestInfo();
        local stringUtil = ::StringUtil.getInstance_0();
        this.httpUserAgent = stringUtil.EMPTY_STRING;
        local enumuration = httpServletRequest.getHeaderNames_0();
        while (enumuration.hasMoreElements_0()) {
            local key = enumuration.nextElement_0();
            local value = httpServletRequest.getHeader_1(key);
            if ((::jcall(key, "indexOf_1", "user") >= 0)) {
                this.httpUserAgent = ((("key: " + key) + " value: ") + value);
            }
        }
        this.remoteHostByAddr = stringUtil.EMPTY_STRING;
        this.remoteAddress = httpServletRequest.getRemoteAddr_0();
        this.remoteHost = httpServletRequest.getRemoteHost_0();
        this.requestedFilePath = httpServletRequest.getServletPath_0();
        this.remotePort = ::Integer.toString_1(httpServletRequest.getRemotePort_0());
        return this;
    }

    // Quirrel: Java overloads of jinit_AbeHttpRequestInfo_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_AbeHttpRequestInfo_1(jarg0) {
        if (::jquirreloverload([jarg0], "HashMap")) return this.jinit_AbeHttpRequestInfo_1_jo1(jarg0);
        return this.jinit_AbeHttpRequestInfo_1_jo2(jarg0);
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(this.abeHttpRequestInfoData.HTTP_USER_AGENT, this.httpUserAgent);
        hashMap.put_2(this.abeHttpRequestInfoData.REMOTE_ADDRESS, this.remoteAddress);
        hashMap.put_2(this.abeHttpRequestInfoData.REMOTE_HOST, this.remoteHost);
        hashMap.put_2(this.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS, this.remoteHostByAddr);
        hashMap.put_2(this.abeHttpRequestInfoData.REMOTE_PORT, this.remotePort);
        hashMap.put_2(this.abeHttpRequestInfoData.REQUEST_FILE_PATH, this.requestedFilePath);
        return hashMap;
    }
    

    function toVector_0() {
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        vector.add_1(this.httpUserAgent);
        vector.add_1(this.remoteAddress);
        vector.add_1(this.remoteHost);
        vector.add_1(this.remoteHostByAddr);
        vector.add_1(this.remotePort);
        vector.add_1(this.requestedFilePath);
        return vector;
    }
    

    function toString_0() {
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.NAME).append_1(this.commonSeps.COLON_SEP).append_1(this.abeHttpRequestInfoData.HTTP_USER_AGENT).append_1(this.commonSeps.COLON_SEP).append_1(this.httpUserAgent).append_1(this.commonSeps.SPACE).append_1(this.abeHttpRequestInfoData.REMOTE_ADDRESS).append_1(this.commonSeps.COLON_SEP).append_1(this.remoteAddress).append_1(this.commonSeps.SPACE).append_1(this.abeHttpRequestInfoData.REMOTE_HOST).append_1(this.commonSeps.COLON_SEP).append_1(this.remoteHost).append_1(this.commonSeps.SPACE).append_1(this.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS).append_1(this.commonSeps.COLON_SEP).append_1(this.remoteHostByAddr).append_1(this.commonSeps.SPACE).append_1(this.abeHttpRequestInfoData.REMOTE_PORT).append_1(this.commonSeps.COLON_SEP).append_1(this.remotePort).append_1(this.commonSeps.SPACE).append_1(this.abeHttpRequestInfoData.REQUEST_FILE_PATH).append_1(this.commonSeps.COLON_SEP).append_1(this.requestedFilePath), "toString_0");
    }
}


