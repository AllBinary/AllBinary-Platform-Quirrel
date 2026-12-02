/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.apache.xmlrpc

::NullXmlRpcHandler <- class(::JObject) {
    static jclassname = "NullXmlRpcHandler";
    static jpackage = "org.apache.xmlrpc";
    static jinterfaces = " XmlRpcHandler ";

    function initFields_NullXmlRpcHandler() {
    }

    function jinit_NullXmlRpcHandler_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullXmlRpcHandler();
        return this;
    }
    function staticGet_NULL_XML_RPC_HANDLER() {
        if (!("NullXmlRpcHandler.NULL_XML_RPC_HANDLER" in ::jstatic)) {
            ::jstatic["NullXmlRpcHandler.NULL_XML_RPC_HANDLER"] <- null;
            ::jstatic["NullXmlRpcHandler.NULL_XML_RPC_HANDLER"] <- ::NullXmlRpcHandler().jinit_NullXmlRpcHandler_0();
        }
        return ::jstatic["NullXmlRpcHandler.NULL_XML_RPC_HANDLER"];
    }
    function staticSet_NULL_XML_RPC_HANDLER(value) {
        ::jstatic["NullXmlRpcHandler.NULL_XML_RPC_HANDLER"] <- value;
        return value;
    };
    

    function execute_2(method, params) {
        return ::NullUtil.getInstance_0().NULL_OBJECT;
    }
}


