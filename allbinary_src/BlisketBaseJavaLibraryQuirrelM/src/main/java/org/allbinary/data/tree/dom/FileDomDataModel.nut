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
// package org.allbinary.data.tree.dom

::FileDomDataModel <- class(::JObject) {
    static jclassname = "FileDomDataModel";
    static jpackage = "org.allbinary.data.tree.dom";
    static jinterfaces = " DomNodeInterface ";
    file = null;

    function initFields_FileDomDataModel() {
        ;
    }
    

    function jinit_FileDomDataModel_1(file) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FileDomDataModel();
        this.file = file;
        return this;
    }
    

    function toXmlNode_1(document) {
        local tableMappingInterface = ::FileTableMapping().jinit_FileTableMapping_1(this.file);
        local hashMap = tableMappingInterface.toHashMap_0();
        return ::ModDomHelper.createNodeWithValueNodes_3(document, "file", hashMap);
    }
}


