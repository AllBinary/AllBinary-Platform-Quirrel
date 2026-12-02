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

::DirectoryDataModel <- class(::JObject) {
    static jclassname = "DirectoryDataModel";
    static jpackage = "org.allbinary.data.tree.dom";
    static jinterfaces = " DomNodeInterface TransformInterface ";
    fileBasicArrayList = null;
    transformDocumentInterface = null;
    NO_TYPE = 0;

    function initFields_DirectoryDataModel() {
        ;
        ;
        this.NO_TYPE = 0;
    }
    

    function jinit_DirectoryDataModel_1(file) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DirectoryDataModel();
        this.fileBasicArrayList = ::Directory.getInstance_0().search_1(file);
        this.transformDocumentInterface = ::TransformDocumentFactory.getInstance_0();
        return this;
    }
    

    function getTypeId_0() {
        return this.NO_TYPE;
    }
    

    function getTransformInfoInterface_0() {
        return null;
    }
    

    function setTransformDocumentInterface_1(transformDocumentInterface) {
        this.transformDocumentInterface = transformDocumentInterface;
    }
    

    function getTransformDocumentInterface_0() {
        return this.transformDocumentInterface;
    }
    

    function toXmlNode_1(document) {
        local dirNode = document.createElement_1("dir");
        local size = this.fileBasicArrayList.size_0();
        local nextFile = null;
        local fileNode = null;
        for (local index = 0; (index < size); index++) {
            nextFile = this.fileBasicArrayList.get_1(index);
            fileNode = ::FileDomDataModel().jinit_FileDomDataModel_1(nextFile).toXmlNode_1(document);
            dirNode.appendChild_1(fileNode);
        }
        return dirNode;
    }
    

    function toXmlDoc_0() {
        return this.getTransformDocumentInterface_0().getDoc_0();
    }
    

    function view_0() {
        local node = this.toXmlNode_1(this.getTransformDocumentInterface_0().getDoc_0());
        this.getTransformDocumentInterface_0().getBaseNode_0().appendChild_1(node);
        return ::XmlDocumentHelper.toString_1(this.getTransformDocumentInterface_0().getDoc_0());
    }
}


