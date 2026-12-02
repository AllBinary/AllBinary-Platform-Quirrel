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
// package org.allbinary.business.user

::UserDomNode <- class(::JObject) {
    static jclassname = "UserDomNode";
    static jpackage = "org.allbinary.business.user";
    static jinterfaces = " DomNodeInterface ";
    dataMappingInterface = null;

    function initFields_UserDomNode() {
        ;
    }
    

    function jinit_UserDomNode_1(dataMappingInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserDomNode();
        this.dataMappingInterface = dataMappingInterface;
        return this;
    }
    

    function toXmlNode_1(document) {
        local EMPTY_STRING = ::StringUtil.getInstance_0().EMPTY_STRING;
        local hashMap = this.dataMappingInterface.toHashMap_0();
        hashMap.put_2(::EntryData.getInstance_0().LASTMODIFIED, EMPTY_STRING);
        hashMap.put_2(::EntryData.getInstance_0().ENCRYPTION, EMPTY_STRING);
        hashMap.put_2(::UserData.staticGet_PASSWORD(), EMPTY_STRING);
        return ::ModDomHelper.createNameValueNodes_3(document, ::UserData.staticGet_NAME(), hashMap);
    }
    

    function toXmlDoc_0() {
        return null;
    }
    

    function view_0() {
        return null;
    }
}


