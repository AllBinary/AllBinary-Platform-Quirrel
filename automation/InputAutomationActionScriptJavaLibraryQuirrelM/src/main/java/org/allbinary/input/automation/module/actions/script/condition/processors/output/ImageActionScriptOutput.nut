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
// package org.allbinary.input.automation.module.actions.script.condition.processors.output

::ImageActionScriptOutput <- class(::BasicProfileActionScriptOutput) {
    static jclassname = "ImageActionScriptOutput";
    static jpackage = "org.allbinary.input.automation.module.actions.script.condition.processors.output";
    static jinterfaces = " ImageActionScriptOutputInterface ";
    logUtil = null;
    saved = false;
    display = false;
    imageTypes = null;
    actionScriptOutputJPanel = null;

    function initFields_ImageActionScriptOutput() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.saved = false;
        this.display = false;
        this.imageTypes = null;
        ;
    }
    function staticGet_NAME() {
        if (!("ImageActionScriptOutput.NAME" in ::jstatic)) {
            ::jstatic["ImageActionScriptOutput.NAME"] <- null;
            ::jstatic["ImageActionScriptOutput.NAME"] <- "Captures";
        }
        return ::jstatic["ImageActionScriptOutput.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["ImageActionScriptOutput.NAME"] <- value;
        return value;
    };
    

    function jinit_ImageActionScriptOutput_1(node) {
        ::BasicProfileActionScriptOutput.jinit_BasicProfileActionScriptOutput_2.call(this, ::ImageActionScriptOutput.staticGet_NAME(), node);
        this.initFields_ImageActionScriptOutput();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        local actionNode = ::DomSearchHelper.getNode_2(::ImageActionScriptOutputData.staticGet_NAME(), node.getChildNodes_0());
        if ((actionNode != null)) {
            local nodeList = actionNode.getChildNodes_0();
            for (local index = 0; (index < nodeList.getLength_0()); index++) {
                local childNode = nodeList.item_1(index);
                if ((::jcall(childNode.getNodeName_0(), "compareTo_1", ::ImageActionScriptOutputData.staticGet_SAVE()) == 0)) {
                    local booleanString = ::DomNodeHelper.getTextNodeValue_1(childNode);
                    this.setSaved_1(::jcall(booleanString, "booleanValue_0"));
                } else if ((::jcall(childNode.getNodeName_0(), "compareTo_1", ::ImageActionScriptOutputData.staticGet_DISPLAY()) == 0)) {
                    local booleanString = ::DomNodeHelper.getTextNodeValue_1(childNode);
                    this.setSaved_1(::jcall(booleanString, "booleanValue_0"));
                } else if ((::jcall(childNode.getNodeName_0(), "compareTo_1", ::ImageActionScriptOutputData.staticGet_TYPES()) == 0)) {
                    this.setImageTypes_1(::ImageTypes().jinit_ImageTypes_1(childNode));
                } else {
                    throw ::Exception().jinit_Exception_1("Action Script Output Unknown Node");
                }
            }
        } else {
            throw ::Exception().jinit_Exception_1("Action Script Output Node Null");
        }
        this.setAllowsChildren_1(false);
        this.actionScriptOutputJPanel = ::ImageActionScriptOutputJPanel().jinit_ImageActionScriptOutputJPanel_1(this);
        return this;
    }
    

    function jinit_ImageActionScriptOutput_0() {
        ::BasicProfileActionScriptOutput.jinit_BasicProfileActionScriptOutput_1.call(this, ::ImageActionScriptOutput.staticGet_NAME());
        this.initFields_ImageActionScriptOutput();
        this.setImageTypes_1(::ImageTypes().jinit_ImageTypes_0());
        this.setAllowsChildren_1(false);
        this.actionScriptOutputJPanel = ::ImageActionScriptOutputJPanel().jinit_ImageActionScriptOutputJPanel_1(this);
        return this;
    }
    

    function getActionScriptOutputJPanel_0() {
        return this.actionScriptOutputJPanel;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::ImageActionScriptOutputData.staticGet_DISPLAY(), ::Boolean.toString_1(this.isDisplay_0()));
        hashMap.put_2(::ImageActionScriptOutputData.staticGet_SAVE(), ::Boolean.toString_1(this.isSaved_0()));
        this.logUtil.putF_3(("HashMap: " + ::jcall(hashMap, "toString_0")), this, "toHashMap()");
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        local node = ::BasicProfileActionScriptOutput.toXmlNode_1.call(this, document);
        local newNode = ::ModDomHelper.createNodeWithValueNodes_3(document, ::ImageActionScriptOutputData.staticGet_NAME(), this.toHashMap_0());
        newNode.appendChild_1(this.getImageTypes_0().toXmlNode_1(document));
        node.appendChild_1(newNode);
        return node;
    }
    

    function process_1(frame) {
        ::ImageActionScriptOutputProcessor.process_2(this, frame);
    }
    

    function showDialog_0() {
        this.actionScriptOutputJPanel.getCapturedImageActionJDialog_0().setVisible_1(true);
    }
    

    function isSaved_0() {
        return this.saved;
    }
    

    function setSaved_1(saved) {
        this.saved = saved;
    }
    

    function isDisplay_0() {
        return this.display;
    }
    

    function setDisplay_1(display) {
        this.display = display;
    }
    

    function future_toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(" Is Save: ");
        stringBuffer.appendboolean_1(this.isSaved_0());
        stringBuffer.append_1(" Is Display: ");
        stringBuffer.appendboolean_1(this.isDisplay_0());
        stringBuffer.append_1(" ");
        stringBuffer.append_1(::jcall(this.getImageTypes_0(), "toString_0"));
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function log_0() {
        this.logUtil.putF_3(this.future_toString_0(), this, "log");
    }
    

    function getImageTypes_0() {
        return this.imageTypes;
    }
    

    function setImageTypes_1(imageTypes) {
        this.imageTypes = imageTypes;
    }
}


