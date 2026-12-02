// Generated Code Do Not Modify
// package org.apache.xmlrpc

::XmlRpcException <- class(::Exception) {
    static jclassname = "XmlRpcException";
    static jpackage = "org.apache.xmlrpc";
    static jinterfaces = " ";

    function initFields_XmlRpcException() {
    }
    

    function jinit_XmlRpcException_2(code, message) {
        ::Exception.jinit_Exception_1.call(this, message);
        this.initFields_XmlRpcException();
        return this;
    }
}


