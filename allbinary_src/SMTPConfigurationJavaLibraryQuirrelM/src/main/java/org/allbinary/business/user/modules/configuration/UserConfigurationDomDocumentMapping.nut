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
// package org.allbinary.business.user.modules.configuration

::UserConfigurationDomDocumentMapping <- class(::JObject) {
    static jclassname = "UserConfigurationDomDocumentMapping";
    static jpackage = "org.allbinary.business.user.modules.configuration";
    static jinterfaces = " DomDocumentMappingInterface ";
    userConfigurationInterface = null;

    function initFields_UserConfigurationDomDocumentMapping() {
        ;
    }
    

    function jinit_UserConfigurationDomDocumentMapping_1(userConfigurationInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserConfigurationDomDocumentMapping();
        this.userConfigurationInterface = userConfigurationInterface;
        return this;
    }
    

    function toXmlDoc_0() {
        local document = ::DomDocumentHelper.create_0();
        local node = ::UserConfigurationView().jinit_UserConfigurationView_1(this.userConfigurationInterface).toXmlNode_1(document);
        document.appendChild_1(node);
        return document;
    }
    

    function toDomDocumentString_0() {
        return ::XmlDocumentHelper.toString_1(this.toXmlDoc_0());
    }
}


