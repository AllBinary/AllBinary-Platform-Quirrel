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
// package org.allbinary.logic.control.workflow

::RequestWorkFlowFactory <- class(::JObject) {
    static jclassname = "RequestWorkFlowFactory";
    static jpackage = "org.allbinary.logic.control.workflow";
    static jinterfaces = " ";

    function initFields_RequestWorkFlowFactory() {
    }
    

    function jinit_RequestWorkFlowFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RequestWorkFlowFactory();
        return this;
    }
    

    function getInstance_4(request, response, servletConfig, servletContext) {
        local httpRequest = request;
        local requestCommand = httpRequest.getPathInfo_0();
        local index = ::jcall(requestCommand, "indexOf_1", ::AbPathData.getInstance_0().SEPARATOR);
        local storeName = ::jcall(requestCommand, "substring_2", 0, index);
        local requestName = ::jcall(requestCommand, "substring_2", index, ::jcall(requestCommand, "length_0"));
        return ::WorkFlowEntityFactory.getInstance_0().create2_0().get_2(requestName, storeName);
    }
    

    function getInstance_2(hashMap, pageContext) {
        local workFlowName = pageContext.getRequest_0().getParameter_1(::WorkFlowData.getInstance_0().NAME);
        local weblisketSession = ::WeblisketSession().jinit_WeblisketSession_2(hashMap, pageContext);
        local storeName = weblisketSession.getStoreName_0();
        return ::WorkFlowEntityFactory.getInstance_0().create2_0().get_2(workFlowName, storeName);
    }
}


