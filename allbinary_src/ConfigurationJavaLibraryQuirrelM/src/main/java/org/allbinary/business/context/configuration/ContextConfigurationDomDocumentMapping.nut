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
// package org.allbinary.business.context.configuration

::ContextConfigurationDomDocumentMapping <- class(::JObject) {
    static jclassname = "ContextConfigurationDomDocumentMapping";
    static jpackage = "org.allbinary.business.context.configuration";
    static jinterfaces = " DomDocumentMappingInterface ";
    contextConfigurationInterface = null;

    function initFields_ContextConfigurationDomDocumentMapping() {
        ;
    }
    

    function jinit_ContextConfigurationDomDocumentMapping_1(contextConfigurationInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ContextConfigurationDomDocumentMapping();
        this.contextConfigurationInterface = contextConfigurationInterface;
        return this;
    }
    

    function toXmlDoc_0() {
        local document = ::DomDocumentHelper.create_0();
        local node = ::ContextConfigurationView().jinit_ContextConfigurationView_1(this.contextConfigurationInterface).toXmlNode_1(document);
        document.appendChild_1(node);
        return document;
    }
    

    function toDomDocumentString_0() {
        return ::XmlDocumentHelper.toString_1(this.toXmlDoc_0());
    }
}


