// Generated Code Do Not Modify
// package org.apache.xmlrpc

::XmlRpcClient <- class(::JObject) {
    static jclassname = "XmlRpcClient";
    static jpackage = "org.apache.xmlrpc";
    static jinterfaces = " XmlRpcHandler ";
    url = null;

    function initFields_XmlRpcClient() {
        ;
    }
    

    function jinit_XmlRpcClient_1(url) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_XmlRpcClient();
        this.url = ::URL().jinit_URL_1(url);
        return this;
    }
    

    function getURL_0() {
        return this.url;
    }
    

    function setBasicAuthentication_2(user, password) {
    }
    

    function execute_2(method, params) {
        return ::NullUtil.getInstance_0().NULL_OBJECT;
    }
    

    function executeWithCrypt_3(method, params, cryptInterface) {
        return ::NullUtil.getInstance_0().NULL_OBJECT;
    }
}


