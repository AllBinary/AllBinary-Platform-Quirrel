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

::ImageTypes <- class(::JObject) {
    static jclassname = "ImageTypes";
    static jpackage = "org.allbinary.input.automation.module.actions.script.condition.processors.output";
    static jinterfaces = " ";
    vector = null;

    function initFields_ImageTypes() {
        this.vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_ImageTypes_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageTypes();
        return this;
    }
    

    function jinit_ImageTypes_1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageTypes();
        local nodeList = node.getChildNodes_0();
        for (local index = 0; (index < nodeList.getLength_0()); index++) {
            local childNode = nodeList.item_1(index);
            if ((::jcall(childNode.getNodeName_0(), "compareTo_1", ::ImageActionScriptOutputData.staticGet_TYPE()) == 0)) {
                local nextImageTypeString = ::DomNodeHelper.getTextNodeValue_1(childNode);
                this.getVector_0().add_1(::InputImageType.getInstance_1(nextImageTypeString));
            } else {
                throw ::Exception().jinit_Exception_1("ImageTypes Unknown Node");
            }
        }
        return this;
    }
    

    function valueOf_1(anyType) {
        local imageTypes = ::ImageTypes().jinit_ImageTypes_0();
        for (local index = 0; (index < anyType.len()); index++) {
            local imageType = ::InputImageType.getInstance_1(anyType[index]);
            imageTypes.getVector_0().add_1(imageType);
        }
        return imageTypes;
    }
    

    function getVector_0() {
        return this.vector;
    }
    

    function toXmlNode_1(document) {
        local newNode = document.createElement_1(::ImageActionScriptOutputData.staticGet_TYPES());
        local size = this.vector.size_0();
        for (local index = 0; (index < size); index++) {
            local imageType = this.vector.get_1(index);
            newNode.appendChild_1(::ModDomHelper.createTextNode_3(document, ::ImageActionScriptOutputData.staticGet_TYPE(), ::jcall(imageType, "getName_0")));
        }
        return newNode;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("ImageTypes: ");
        local size = this.vector.size_0();
        for (local index = 0; (index < size); index++) {
            local imageType = this.vector.get_1(index);
            stringBuffer.append_1(::jcall(imageType, "getName_0"));
            if ((index < ::jint(size - 1))) {
                stringBuffer.append_1(", ");
            }
        }
        return ::jcall(stringBuffer, "toString_0");
    }
}


