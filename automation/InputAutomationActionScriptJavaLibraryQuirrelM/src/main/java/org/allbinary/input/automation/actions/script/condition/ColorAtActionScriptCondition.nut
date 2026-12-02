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
// package org.allbinary.input.automation.actions.script.condition

::ColorAtActionScriptCondition <- class(::BasicProfileActionScriptCondition) {
    static jclassname = "ColorAtActionScriptCondition";
    static jpackage = "org.allbinary.input.automation.actions.script.condition";
    static jinterfaces = " ColorAtActionScriptConditionInterface ";
    logUtil = null;
    colorAtActionScriptConditionJPanel = null;
    point = null;
    colorRangeInterface = null;

    function initFields_ColorAtActionScriptCondition() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.colorAtActionScriptConditionJPanel = null;
        ;
        this.colorRangeInterface = ::ColorRange().jinit_ColorRange_0();
    }
    function staticGet_NAME() {
        if (!("ColorAtActionScriptCondition.NAME" in ::jstatic)) {
            ::jstatic["ColorAtActionScriptCondition.NAME"] <- null;
            ::jstatic["ColorAtActionScriptCondition.NAME"] <- "If Color At";
        }
        return ::jstatic["ColorAtActionScriptCondition.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["ColorAtActionScriptCondition.NAME"] <- value;
        return value;
    };
    

    function jinit_ColorAtActionScriptCondition_1(node) {
        ::BasicProfileActionScriptCondition.jinit_BasicProfileActionScriptCondition_2.call(this, ::ColorAtActionScriptCondition.staticGet_NAME(), node);
        this.initFields_ColorAtActionScriptCondition();
        this.point = ::Point().jinit_Point_2(0, 0);
        local actionNode = ::DomSearchHelper.getNode_2(::ColorAtActionScriptConditionData.staticGet_NAME(), node.getChildNodes_0());
        if ((actionNode != null)) {
            local nodeList = actionNode.getChildNodes_0();
            for (local index = 0; (index < nodeList.getLength_0()); index++) {
                local childNode = nodeList.item_1(index);
                if ((::jcall(childNode.getNodeName_0(), "compareTo_1", ::ColorAtActionScriptConditionData.staticGet_LOCATION_X()) == 0)) {
                    local locationX = ::DomNodeHelper.getTextNodeValue_1(childNode);
                    this.point.x = ::Integer.valueOf_1(locationX);
                } else if ((::jcall(childNode.getNodeName_0(), "compareTo_1", ::ColorAtActionScriptConditionData.staticGet_LOCATION_Y()) == 0)) {
                    local locationY = ::DomNodeHelper.getTextNodeValue_1(childNode);
                    this.point.y = ::Integer.valueOf_1(locationY);
                } else if ((::jcall(childNode.getNodeName_0(), "compareTo_1", ::ColorAtActionScriptConditionData.staticGet_MIN_RED()) == 0)) {
                    local string = ::DomNodeHelper.getTextNodeValue_1(childNode);
                    this.getColorRangeInterface_0().setMinRed_1(::Integer.valueOf_1(string));
                } else if ((::jcall(childNode.getNodeName_0(), "compareTo_1", ::ColorAtActionScriptConditionData.staticGet_MAX_RED()) == 0)) {
                    local string = ::DomNodeHelper.getTextNodeValue_1(childNode);
                    this.getColorRangeInterface_0().setMaxRed_1(::Integer.valueOf_1(string));
                } else if ((::jcall(childNode.getNodeName_0(), "compareTo_1", ::ColorAtActionScriptConditionData.staticGet_MIN_GREEN()) == 0)) {
                    local string = ::DomNodeHelper.getTextNodeValue_1(childNode);
                    this.getColorRangeInterface_0().setMinGreen_1(::Integer.valueOf_1(string));
                } else if ((::jcall(childNode.getNodeName_0(), "compareTo_1", ::ColorAtActionScriptConditionData.staticGet_MAX_GREEN()) == 0)) {
                    local string = ::DomNodeHelper.getTextNodeValue_1(childNode);
                    this.getColorRangeInterface_0().setMaxGreen_1(::Integer.valueOf_1(string));
                } else if ((::jcall(childNode.getNodeName_0(), "compareTo_1", ::ColorAtActionScriptConditionData.staticGet_MIN_BLUE()) == 0)) {
                    local string = ::DomNodeHelper.getTextNodeValue_1(childNode);
                    this.getColorRangeInterface_0().setMinBlue_1(::Integer.valueOf_1(string));
                } else if ((::jcall(childNode.getNodeName_0(), "compareTo_1", ::ColorAtActionScriptConditionData.staticGet_MAX_BLUE()) == 0)) {
                    local string = ::DomNodeHelper.getTextNodeValue_1(childNode);
                    this.getColorRangeInterface_0().setMaxBlue_1(::Integer.valueOf_1(string));
                }
            }
        } else {
            throw ::Exception().jinit_Exception_1("Color At Action Script Condition Node Null");
        }
        this.init_0();
        return this;
    }
    

    function jinit_ColorAtActionScriptCondition_0() {
        ::BasicProfileActionScriptCondition.jinit_BasicProfileActionScriptCondition_1.call(this, ::ColorAtActionScriptCondition.staticGet_NAME());
        this.initFields_ColorAtActionScriptCondition();
        this.point = ::Point().jinit_Point_2(0, 0);
        this.init_0();
        return this;
    }
    

    function init_0() {
        this.colorAtActionScriptConditionJPanel = ::ColorAtActionScriptConditionJPanel().jinit_ColorAtActionScriptConditionJPanel_1(this);
    }
    

    function getPoint_0() {
        return this.point;
    }
    

    function setPoint_1(point) {
        this.point = point;
    }
    

    function showDialog_0() {
        this.colorAtActionScriptConditionJPanel.getColorAtActionJDialog_0().setVisible_1(true);
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::ColorAtActionScriptConditionData.staticGet_LOCATION_X(), ::Integer.toString_1(this.getPoint_0().x));
        hashMap.put_2(::ColorAtActionScriptConditionData.staticGet_LOCATION_Y(), ::Integer.toString_1(this.getPoint_0().y));
        hashMap.put_2(::ColorAtActionScriptConditionData.staticGet_MIN_RED(), ::Integer.toString_1(this.getColorRangeInterface_0().getMinRed_0()));
        hashMap.put_2(::ColorAtActionScriptConditionData.staticGet_MAX_RED(), ::Integer.toString_1(this.getColorRangeInterface_0().getMaxRed_0()));
        hashMap.put_2(::ColorAtActionScriptConditionData.staticGet_MIN_GREEN(), ::Integer.toString_1(this.getColorRangeInterface_0().getMinGreen_0()));
        hashMap.put_2(::ColorAtActionScriptConditionData.staticGet_MAX_GREEN(), ::Integer.toString_1(this.getColorRangeInterface_0().getMaxGreen_0()));
        hashMap.put_2(::ColorAtActionScriptConditionData.staticGet_MIN_BLUE(), ::Integer.toString_1(this.getColorRangeInterface_0().getMinBlue_0()));
        hashMap.put_2(::ColorAtActionScriptConditionData.staticGet_MAX_BLUE(), ::Integer.toString_1(this.getColorRangeInterface_0().getMaxBlue_0()));
        this.logUtil.putF_3(("HashMap: " + ::jcall(hashMap, "toString_0")), this, "toHashMap()");
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        local node = ::BasicProfileActionScriptCondition.toXmlNode_1.call(this, document);
        node.appendChild_1(::ModDomHelper.createNodeWithValueNodes_3(document, ::ColorAtActionScriptConditionData.staticGet_NAME(), this.toHashMap_0()));
        return node;
    }
    

    function shouldProcess_1(frame) {
        local capturedBufferedImageCacheable = (::CapturedBufferedImagesCacheSingleton.getInstance_0()).get_1(::Long.valueOf_1(frame));
        local bufferedImage = capturedBufferedImageCacheable.getBufferedImage_0();
        local automaticCacheInterface = ::ColorCacheFactory.getInstance_0();
        local colorInteger = ::Integer.valueOf_1(bufferedImage.getRGB_2(this.getPoint_0().x, this.getPoint_0().y));
        local colorCacheable = automaticCacheInterface.get_1(colorInteger);
        local color = colorCacheable.getColor_0();
        if (this.colorRangeInterface.isInRange_1(color)) {
            return ::BasicProfileActionScriptCondition.shouldProcess_1.call(this, frame);
        }
        return false;
    }
    

    function log_0() {
        local message = ::jcall(::StringMaker().jinit_StringMaker_0().append_1("getPoint(): ").append_1(::jcall(this.getPoint_0(), "toString_0")).append_1(::CommonSeps.getInstance_0().NEW_LINE).append_1(::jcall(this.getColorRangeInterface_0(), "toString_0")), "toString_0");
        this.logUtil.putF_3(message, this, "log");
    }
    

    function getColorRangeInterface_0() {
        return this.colorRangeInterface;
    }
    

    function setColorRangeInterface_1(colorRangeInterface) {
        this.colorRangeInterface = colorRangeInterface;
    }
}


