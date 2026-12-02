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
// package org.allbinary.logic.communication.log.config

::LogConfig <- class(::JObject) {
    static jclassname = "LogConfig";
    static jpackage = "org.allbinary.logic.communication.log.config";
    static jinterfaces = " ";
    isEnabled = false;
    name = null;
    description = null;
    path = null;
    fileName = null;

    function initFields_LogConfig() {
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_LogConfig_4(aName, aDescription, aPath, aFileName) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LogConfig();
        this.isEnabled = false;
        this.name = aName;
        this.description = aDescription;
        this.path = aPath;
        this.fileName = aFileName;
        return this;
    }
    

    function jinit_LogConfig_1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LogConfig();
        local enabledValueNode = ::DomSearchHelper.getNode_2(::EntryData.getInstance_0().ENABLE, node.getChildNodes_0());
        local isEnabledString = ::DomNodeHelper.getTextNodeValue_1(enabledValueNode);
        this.isEnabled = ::BooleanUtil.getInstance_0().getFromString_1(isEnabledString);
        local logConfigData = ::LogConfigData.getInstance_0();
        local nameValueNode = ::DomSearchHelper.getNode_2(logConfigData.NAME, node.getChildNodes_0());
        this.name = ::DomNodeHelper.getTextNodeValue_1(nameValueNode);
        local descriptionValueNode = ::DomSearchHelper.getNode_2(logConfigData.DESCRIPTION, node.getChildNodes_0());
        this.description = ::DomNodeHelper.getTextNodeValue_1(descriptionValueNode);
        local fileValueNode = ::DomSearchHelper.getNode_2(logConfigData.FILE, node.getChildNodes_0());
        this.fileName = ::DomNodeHelper.getTextNodeValue_1(fileValueNode);
        return this;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function isEnabled_0() {
        return this.isEnabled;
    }
    

    function enable_0() {
        this.isEnabled = true;
    }
    

    function disable_0() {
        this.isEnabled = false;
    }
    

    function getDescription_0() {
        return this.description;
    }
    

    function getFileName_0() {
        return this.fileName;
    }
    

    function setName_1(value) {
        this.name = value;
    }
    

    function setDescription_1(value) {
        this.description = value;
    }
    

    function setPath_1(value) {
        this.path = value;
    }
    

    function setFileName_1(value) {
        this.fileName = value;
    }
    

    function getTypeVector_0() {
        local logKeyVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return logKeyVector;
    }
}


