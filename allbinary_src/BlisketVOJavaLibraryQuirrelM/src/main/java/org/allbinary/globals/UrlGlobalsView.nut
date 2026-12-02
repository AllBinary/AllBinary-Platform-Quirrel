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
// package org.allbinary.globals

::UrlGlobalsView <- class(::JObject) {
    static jclassname = "UrlGlobalsView";
    static jpackage = "org.allbinary.globals";
    static jinterfaces = " DomNodeInterface ";

    function initFields_UrlGlobalsView() {
    }
    

    function jinit_UrlGlobalsView_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UrlGlobalsView();
        return this;
    }
    

    function toXmlNode_1(document) {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::UrlGlobalsData.staticGet_WEBAPPPATH(), ::jinheritedstatic(::UrlGlobalsView, "URLGLOBALS").getWebappPath_0());
        local node = ::ModDomHelper.createNameValueNodes_3(document, ::UrlGlobalsData.staticGet_NAME(), hashMap);
        return node;
    }
}


