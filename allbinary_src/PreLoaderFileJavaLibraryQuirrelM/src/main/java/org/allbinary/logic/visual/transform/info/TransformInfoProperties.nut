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

::TransformInfoProperties <- class(::JObject) {
    static jclassname = "TransformInfoProperties";
    static jpackage = "org.allbinary.logic.visual.transform.info";
    static jinterfaces = " ";
    name = null;
    label = null;
    description = null;
    objectFileName = null;
    objectConfigFileName = null;
    templateFileName = null;

    function initFields_TransformInfoProperties() {
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_TransformInfoProperties_6(name, label, description, objectFileName, objectConfigFileName, templateFileName) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoProperties();
        this.name = name;
        this.label = label;
        this.description = description;
        this.objectFileName = objectFileName;
        this.templateFileName = templateFileName;
        this.objectConfigFileName = objectConfigFileName;
        return this;
    }
    

    function setName_1(value) {
        this.name = value;
    }
    

    function setDescription_1(value) {
        this.description = value;
    }
    

    function setViewFile_1(value) {
        this.objectFileName = value;
    }
    

    function setTemplateFile_1(value) {
        this.templateFileName = value;
    }
    

    function setObjectConfigFile_1(value) {
        this.objectConfigFileName = value;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function getLabel_0() {
        return this.label;
    }
    

    function getDescription_0() {
        return this.description;
    }
    

    function getViewFile_0() {
        return this.objectFileName;
    }
    

    function getTemplateFile_0() {
        return this.templateFileName;
    }
    

    function getObjectConfigFile_0() {
        return this.objectConfigFileName;
    }
}


