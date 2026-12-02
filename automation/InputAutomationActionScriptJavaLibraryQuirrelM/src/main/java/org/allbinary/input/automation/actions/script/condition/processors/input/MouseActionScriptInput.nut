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
// package org.allbinary.input.automation.actions.script.condition.processors.input

::MouseActionScriptInput <- class(::BasicProfileActionScriptInput) {
    static jclassname = "MouseActionScriptInput";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " MouseActionScriptInputInterface ";
    logUtil = null;
    point = null;
    buttons = 0;
    mouseActionScriptInputJPanel = null;

    function initFields_MouseActionScriptInput() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.buttons = 0;
        ;
    }
    function staticGet_NAME() {
        if (!("MouseActionScriptInput.NAME" in ::jstatic)) {
            ::jstatic["MouseActionScriptInput.NAME"] <- null;
            ::jstatic["MouseActionScriptInput.NAME"] <- "Mouse";
        }
        return ::jstatic["MouseActionScriptInput.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["MouseActionScriptInput.NAME"] <- value;
        return value;
    };
    

    function jinit_MouseActionScriptInput_1(node) {
        ::BasicProfileActionScriptInput.jinit_BasicProfileActionScriptInput_2.call(this, ::MouseActionScriptInput.staticGet_NAME(), node);
        this.initFields_MouseActionScriptInput();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.point = ::Point().jinit_Point_0();
        local actionNode = ::DomSearchHelper.getNode_2(::MouseActionScriptInputData.staticGet_NAME(), node.getChildNodes_0());
        if ((actionNode != null)) {
            local nodeList = actionNode.getChildNodes_0();
            for (local index = 0; (index < nodeList.getLength_0()); index++) {
                local childNode = nodeList.item_1(index);
                if ((::jcall(childNode.getNodeName_0(), "compareTo_1", ::MouseActionScriptInputData.staticGet_BUTTONS()) == 0)) {
                    local buttons = ::DomNodeHelper.getTextNodeValue_1(childNode);
                    this.setButtonClicks_1(::jcall(::Integer.valueOf_1(buttons), "intValue_0"));
                } else if ((::jcall(childNode.getNodeName_0(), "compareTo_1", ::MouseActionScriptInputData.staticGet_MOVE()) == 0)) {
                    local mouseXNode = ::DomSearchHelper.getNode_2(::MouseActionScriptInputData.staticGet_MOVE_X(), childNode.getChildNodes_0());
                    local mouseXString = ::DomNodeHelper.getTextNodeValue_1(mouseXNode);
                    local mouseXInteger = ::Integer.valueOf_1(mouseXString);
                    local mouseYNode = ::DomSearchHelper.getNode_2(::MouseActionScriptInputData.staticGet_MOVE_Y(), childNode.getChildNodes_0());
                    local mouseYString = ::DomNodeHelper.getTextNodeValue_1(mouseYNode);
                    local mouseYInteger = ::Integer.valueOf_1(mouseYString);
                    local newPoint = ::Point().jinit_Point_2(::jcall(mouseXInteger, "intValue_0"), ::jcall(mouseYInteger, "intValue_0"));
                    this.setPoint_1(newPoint);
                } else {
                    throw ::Exception().jinit_Exception_1("Action Script Input Unknown Node");
                }
            }
        } else {
            throw ::Exception().jinit_Exception_1("Action Script Input Node Null");
        }
        this.setAllowsChildren_1(false);
        this.mouseActionScriptInputJPanel = ::MouseActionScriptInputJPanel().jinit_MouseActionScriptInputJPanel_1(this);
        return this;
    }
    

    function jinit_MouseActionScriptInput_0() {
        ::BasicProfileActionScriptInput.jinit_BasicProfileActionScriptInput_1.call(this, ::MouseActionScriptInput.staticGet_NAME());
        this.initFields_MouseActionScriptInput();
        this.point = ::Point().jinit_Point_0();
        this.setAllowsChildren_1(false);
        this.mouseActionScriptInputJPanel = ::MouseActionScriptInputJPanel().jinit_MouseActionScriptInputJPanel_1(this);
        return this;
    }
    

    function setPoint_1(point) {
        this.point = point;
    }
    

    function getPoint_0() {
        return this.point;
    }
    

    function getButtonClicks_0() {
        return this.buttons;
    }
    

    function setButtonClicks_1(buttons) {
        this.buttons = buttons;
    }
    

    function showDialog_0() {
        this.mouseActionScriptInputJPanel.getMouseActionJDialog_0().setVisible_1(true);
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::MouseActionScriptInputData.staticGet_BUTTONS(), ::Integer.toString_1(this.getButtonClicks_0()));
        this.logUtil.putF_3(("HashMap: " + ::jcall(hashMap, "toString_0")), this, "toHashMap()");
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        local node = ::BasicProfileActionScriptInput.toXmlNode_1.call(this, document);
        local mouseNode = ::ModDomHelper.createNodeWithValueNodes_3(document, ::MouseActionScriptInputData.staticGet_NAME(), this.toHashMap_0());
        node.appendChild_1(mouseNode);
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::MouseActionScriptInputData.staticGet_MOVE_X(), ::Integer.toString_1(this.getPoint_0().x));
        hashMap.put_2(::MouseActionScriptInputData.staticGet_MOVE_Y(), ::Integer.toString_1(this.getPoint_0().y));
        mouseNode.appendChild_1(::ModDomHelper.createNodeWithValueNodes_3(document, ::MouseActionScriptInputData.staticGet_MOVE(), hashMap));
        return node;
    }
    

    function process_1(frame) {
        ::MouseInputAutomationProcessor.process_1(this);
    }
    

    function log_0() {
        local buttonStringBuffer = ::StringMaker().jinit_StringMaker_0();
        buttonStringBuffer.append_1("1: ");
        local booleanFactory = ::BooleanFactory.getInstance_0();
        if ((((this.getButtonClicks_0() & ::InputEvent.staticGet_BUTTON1_MASK())) != 0)) {
            buttonStringBuffer.append_1(booleanFactory.TRUE_STRING);
        } else {
            buttonStringBuffer.append_1(booleanFactory.FALSE_STRING);
        }
        buttonStringBuffer.append_1(" 2: ");
        if ((((this.getButtonClicks_0() & ::InputEvent.staticGet_BUTTON2_MASK())) != 0)) {
            buttonStringBuffer.append_1(booleanFactory.TRUE_STRING);
        } else {
            buttonStringBuffer.append_1(booleanFactory.FALSE_STRING);
        }
        buttonStringBuffer.append_1(" 3: ");
        if ((((this.getButtonClicks_0() & ::InputEvent.staticGet_BUTTON3_MASK())) != 0)) {
            buttonStringBuffer.append_1(booleanFactory.TRUE_STRING);
        } else {
            buttonStringBuffer.append_1(booleanFactory.FALSE_STRING);
        }
        this.logUtil.putF_3(((((("Input Type: " + ::jcall(this.getInputRobotInterface_0(), "getName_0")) + " Point: ") + ::jstr(this.getPoint_0())) + " Buttons Clicked: ") + ::jcall(buttonStringBuffer, "toString_0")), this, "log");
    }
}


