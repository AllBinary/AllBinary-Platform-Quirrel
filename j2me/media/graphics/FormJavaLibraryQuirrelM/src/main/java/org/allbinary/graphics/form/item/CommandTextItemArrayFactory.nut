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
// package org.allbinary.graphics.form.item

::CommandTextItemArrayFactory <- class(::JObject) {
    static jclassname = "CommandTextItemArrayFactory";
    static jpackage = "org.allbinary.graphics.form.item";
    static jinterfaces = " ";
    list = null;
    visitorInterface = null;

    function initFields_CommandTextItemArrayFactory() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ;
    }
    

    function jinit_CommandTextItemArrayFactory_1(visitorInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CommandTextItemArrayFactory();
        this.visitorInterface = visitorInterface;
        return this;
    }
    

    function getInstance_3(vector, backgroundBasicColor, foregroundBasicColor) {
        local vectorUtil = ::VectorUtil.getInstance_0();
        local size = vectorUtil.getSize_1(vector);
        this.list.clear_0();
        local textItem = null;
        local priorityLimit = 7;
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        local isLargeEnoughDisplayForBigMenu = (((displayInfo.isPortrait_0() && (displayInfo.getLastHeight_0() >= ::ScreenInfo.getInstance_0().MEDIUM_WIDTH))) || ((!displayInfo.isPortrait_0() && (displayInfo.getLastWidth_0() >= ::ScreenInfo.getInstance_0().MEDIUM_WIDTH))));
        if ((!isLargeEnoughDisplayForBigMenu && (size > 3))) {
            priorityLimit = 3;
        }
        local command = null;
        for (local index = 0; (index < size); index++) {
            command = vectorUtil.elementAt_2(vector, index);
            if ((command.getPriority_0() < priorityLimit)) {
                local aBoolean = this.visitorInterface.visit_1(command);
                if (::jcall(aBoolean, "booleanValue_0")) {
                    textItem = ::CommandTextItem().jinit_CommandTextItem_5(command, ::jinheritedstatic(::LcduiImageItem, "LAYOUT_DEFAULT"), ::StringUtil.getInstance_0().EMPTY_STRING, backgroundBasicColor, foregroundBasicColor);
                    this.list.add_1(textItem);
                }
            }
        }
        local textItemArray = ::jnewarray(this.list.size_0(), null);
        local size2 = textItemArray.len();
        for (local index = 0; (index < size2); index++) {
            textItemArray[index] = this.list.objectArray[index];
        }
        return textItemArray;
    }
}


