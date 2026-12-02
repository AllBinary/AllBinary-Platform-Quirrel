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
// package org.allbinary.business.context

::AbContext <- class(::JObject) {
    static jclassname = "AbContext";
    static jpackage = "org.allbinary.business.context";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    propertiesHashMap = null;
    pageContext = null;

    function initFields_AbContext() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
    }
    

    function jinit_AbContext_2(propertiesHashMap, pageContext) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbContext();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Properties HashMap: " + ::jcall(propertiesHashMap, "toString_0")), this, this.commonStrings.CONSTRUCTOR);
        }
        this.propertiesHashMap = propertiesHashMap;
        this.pageContext = pageContext;
        return this;
    }
    

    function getWeblisketSession_0() {
        return ::WeblisketSession().jinit_WeblisketSession_2(this.propertiesHashMap, this.pageContext);
    }
    

    function getPageContext_0() {
        return this.pageContext;
    }
    

    function getPropertiesHashMap_0() {
        return this.propertiesHashMap;
    }
}


