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
// package org.allbinary.logic.visual.transform.info

//Hack class should not exist
::TransformInfoBasic <- class(::AbContext) {
    static jclassname = "TransformInfoBasic";
    static jpackage = "org.allbinary.logic.visual.transform.info";
    static jinterfaces = " TransformInfoHttpInterface ";
    storeFrontInterface = null;

    function initFields_TransformInfoBasic() {
        ;
    }
    

    function jinit_TransformInfoBasic_3(storeFrontInterface, propertiesHashMap, pageContext) {
        ::AbContext.jinit_AbContext_2.call(this, propertiesHashMap, pageContext);
        this.initFields_TransformInfoBasic();
        this.storeFrontInterface = storeFrontInterface;
        return this;
    }
    

    function getStoreName_0() {
        return ::jcall(this.storeFrontInterface, "getName_0");
    }
    

    function log_0() {
        return this.commonStrings.NOT_IMPLEMENTED;
    }
    

    function override_1(hashMap) {
    }
    

    function getName_0() {
        return null;
    }
    

    function getObjectFile_0() {
        return null;
    }
    

    function getObject_0() {
        return null;
    }
    

    function getObjectConfigInterface_0() {
        return null;
    }
    

    function setObjectConfigInterface_1(transformInfoObjectConfigInterface) {
    }
    

    function getTemplateFilePath_0() {
        return null;
    }
    

    function getTemplateFile_0() {
        return null;
    }
    

    function getTemplate_0() {
        return null;
    }
    

    function getDataFilePath_0() {
        return null;
    }
    

    function getDataFile_0() {
        return null;
    }
    

    function getDataDocument_0() {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function setName_1(value) {
    }
    

    function setStoreName_1(value) {
    }
    

    function setObjectFile_1(value) {
    }
    

    function setObject_1(anyType) {
    }
    

    function setObjectConfigFile_1(value) {
    }
    

    function setTemplateFile_1(value) {
    }
    

    function setTemplate_1(value) {
    }
    

    function setDataFile_1(value) {
    }
    

    function setData_1(value) {
    }
    

    function setChild_0() {
    }
    

    function isChild_0() {
        return true;
    }
    

    function getImportUriPath_0() {
        return null;
    }
    

    function setImportUriPath_1(importUriPath) {
    }
    

    function getKey_0() {
        return null;
    }
    

    function toVector_0() {
        return null;
    }
    

    function toHashMap_0() {
        return null;
    }
    

    function getWeblisketSession_0() {
        return ::AbContext.getWeblisketSession_0.call(this);
    }
    

    function getPageContext_0() {
        return ::AbContext.getPageContext_0.call(this);
    }
    

    function getPropertiesHashMap_0() {
        return ::AbContext.getPropertiesHashMap_0.call(this);
    }
}


