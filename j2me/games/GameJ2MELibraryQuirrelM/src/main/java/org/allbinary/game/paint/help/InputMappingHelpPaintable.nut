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
// package org.allbinary.game.paint.help

::InputMappingHelpPaintable <- class(::HelpPaintable) {
    static jclassname = "InputMappingHelpPaintable";
    static jpackage = "org.allbinary.game.paint.help";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    commonSeps = null;
    stringUtil = null;
    basicColorFactory = null;
    NONE = null;
    EMPTY_STRING = null;
    gameInputMappingArray = null;
    keyMappingArray = null;
    actionBasicColor = null;
    inputBasicColorArray = null;
    selectedBasicColor = null;
    updateMyFontProperties = null;

    function initFields_InputMappingHelpPaintable() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.basicColorFactory = ::BasicColorFactory.getInstance_0();
        this.NONE = ::GameKeyFactory.getInstance_0().NONE;
        this.EMPTY_STRING = ::StringUtil.getInstance_0().EMPTY_STRING;
        ;
        this.keyMappingArray = ::jnewarray(0, null);
        this.actionBasicColor = ::BasicColorUtil.getInstance_0().ZERO_ARRAY;
        this.inputBasicColorArray = ::jnewarray2(0, 0, null);
        this.selectedBasicColor = null;
        this.updateMyFontProperties = ::UpdateMyFontProperties().jinit_UpdateMyFontProperties_0();
    }
    function staticGet_AND() {
        if (!("InputMappingHelpPaintable.AND" in ::jstatic)) {
            ::jstatic["InputMappingHelpPaintable.AND"] <- null;
            ::jstatic["InputMappingHelpPaintable.AND"] <- " and ";
        }
        return ::jstatic["InputMappingHelpPaintable.AND"];
    }
    function staticSet_AND(value) {
        ::jstatic["InputMappingHelpPaintable.AND"] <- value;
        return value;
    };
    function staticGet_SEP() {
        if (!("InputMappingHelpPaintable.SEP" in ::jstatic)) {
            ::jstatic["InputMappingHelpPaintable.SEP"] <- null;
            ::jstatic["InputMappingHelpPaintable.SEP"] <- ", ";
        }
        return ::jstatic["InputMappingHelpPaintable.SEP"];
    }
    function staticSet_SEP(value) {
        ::jstatic["InputMappingHelpPaintable.SEP"] <- value;
        return value;
    };
    function staticGet_MORE_THAN_TWO_IN_LIST_AND() {
        if (!("InputMappingHelpPaintable.MORE_THAN_TWO_IN_LIST_AND" in ::jstatic)) {
            ::jstatic["InputMappingHelpPaintable.MORE_THAN_TWO_IN_LIST_AND"] <- null;
            ::jstatic["InputMappingHelpPaintable.MORE_THAN_TWO_IN_LIST_AND"] <- ", and ";
        }
        return ::jstatic["InputMappingHelpPaintable.MORE_THAN_TWO_IN_LIST_AND"];
    }
    function staticSet_MORE_THAN_TWO_IN_LIST_AND(value) {
        ::jstatic["InputMappingHelpPaintable.MORE_THAN_TWO_IN_LIST_AND"] <- value;
        return value;
    };
    

    function jinit_InputMappingHelpPaintable_3(gameInputMappingArray, backgroundBasicColor, basicColor) {
        ::HelpPaintable.jinit_HelpPaintable_3.call(this, "Input Mapping", backgroundBasicColor, basicColor);
        this.initFields_InputMappingHelpPaintable();
        this.gameInputMappingArray = gameInputMappingArray;
        this.update_2(this.NONE, this.NONE);
        if (((backgroundBasicColor == this.basicColorFactory.WHITE) || (basicColor == this.basicColorFactory.WHITE))) {
            this.selectedBasicColor = this.basicColorFactory.RED;
        } else {
            this.selectedBasicColor = this.basicColorFactory.WHITE;
        }
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        local updateMyFontProperties = ::UpdateMyFontProperties().jinit_UpdateMyFontProperties_0();
        updateMyFontProperties.charHeight = font.getHeight_0();
        local stringMaker = ::StringMaker().jinit_StringMaker_0();
        local inputInfo = this.inputInfo;
        local size = inputInfo.len();
        updateMyFontProperties.actionStringArray = ::jnewarray(size, null);
        updateMyFontProperties.keymappingBeginWidthArray = ::jnewarray(size, 0);
        updateMyFontProperties.actionStringDeltaXArray = ::jnewarray(size, 0);
        updateMyFontProperties.inputDeltaXArray = ::jnewarray2(size, 0, 0);
        updateMyFontProperties.sepArray = ::jnewarray2(size, 0, null);
        updateMyFontProperties.sepWidthArray = ::jnewarray2(size, 0, 0);
        local list = null;
        local keyMappings = null;
        local actionString = null;
        local input = null;
        local size2 = 0;
        for (local index = 0; (index < size); index++) {
            list = this.keyMappingArray[index];
            keyMappings = this.get_1(list);
            stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
            actionString = ::jcall(stringMaker.append_1(inputInfo[index]).append_1(this.commonSeps.COLON).append_1(this.commonSeps.SPACE).append_1(this.commonSeps.SPACE), "toString_0");
            updateMyFontProperties.actionStringArray[index] = actionString;
            stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
            updateMyFontProperties.keymappingBeginWidthArray[index] = ((font.stringWidth_1(::jcall(stringMaker.append_1(updateMyFontProperties.actionStringArray[index]).append_1(keyMappings), "toString_0")) >> (1 & 31)));
            updateMyFontProperties.actionStringDeltaXArray[index] = font.stringWidth_1(actionString);
            size2 = list.size_0();
            updateMyFontProperties.inputDeltaXArray[index] = ::jnewarray(size2, 0);
            updateMyFontProperties.sepArray[index] = ::jnewarray(size2, null);
            updateMyFontProperties.sepWidthArray[index] = ::jnewarray(size2, 0);
            for (local index2 = 0; (index2 < size2); index2++) {
                input = list.objectArray[index2];
                updateMyFontProperties.inputDeltaXArray[index][index2] = font.stringWidth_1(::jcall(input, "getName_0"));
                updateMyFontProperties.sepArray[index][index2] = this.EMPTY_STRING;
                if ((::jint(index2 + 1) < list.size_0())) {
                    if ((list.size_0() == 2)) {
                        updateMyFontProperties.sepArray[index][index2] = ::InputMappingHelpPaintable.staticGet_AND();
                    } else {
                        if ((::jint(index2 + 2) == list.size_0())) {
                            updateMyFontProperties.sepArray[index][index2] = ::InputMappingHelpPaintable.staticGet_MORE_THAN_TWO_IN_LIST_AND();
                        } else {
                            updateMyFontProperties.sepArray[index][index2] = ::InputMappingHelpPaintable.staticGet_SEP();
                        }
                    }
                }
                if ((updateMyFontProperties.sepArray[index][index2] != this.EMPTY_STRING)) {
                    updateMyFontProperties.sepWidthArray[index][index2] = font.stringWidth_1(updateMyFontProperties.sepArray[index][index2]);
                }
            }
        }
        this.updateMyFontProperties = updateMyFontProperties;
        ::HelpPaintable.updateMeasurement_1.call(this, graphics);
    }
    

    function update_2(selectedGameKey, selectedInput) {
        local stringMaker = ::StringMaker().jinit_StringMaker_0();
        this.logUtil.putF_3(::jcall(stringMaker.append_1(::CommonLabels.getInstance_0().START_LABEL).append_1("selected GameKey: ").append_1(::jcall(this.stringUtil, "toString_1", selectedGameKey)).append_1(" Input: ").append_1(::jcall(this.stringUtil, "toString_1", selectedInput)), "toString_0"), this, this.commonStrings.UPDATE);
        local gameKeyMapping = ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0();
        local size = this.gameInputMappingArray.len();
        local keyInfo = ::jnewarray(size, null);
        local keyMappingArray = ::jnewarray(size, null);
        local actionBasicColor = ::jnewarray(size, null);
        local inputBasicColorArray = ::jnewarray(size, null);
        local gameInputMapping = null;
        local gameKey = null;
        local list = null;
        for (local index = 0; (index < size); index++) {
            gameInputMapping = this.gameInputMappingArray[index];
            gameKey = gameInputMapping.getGameKey_0();
            list = gameKeyMapping.getInputMapping_0().getMappedInput_1(gameKey);
            local size2 = list.size_0();
            inputBasicColorArray[index] = ::jnewarray(size2, null);
            for (local index2 = 0; (index2 < size2); index2++) {
                inputBasicColorArray[index][index2] = this.basicColor;
            }
            if ((gameKey == selectedGameKey)) {
                stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
                this.logUtil.putF_3(::jcall(stringMaker.append_1("Found: selected GameKey: ").append_1(::jcall(this.stringUtil, "toString_1", selectedGameKey)), "toString_0"), this, this.commonStrings.UPDATE);
                actionBasicColor[index] = this.selectedBasicColor;
                local indexOfSelectedInput = ::jcall(list, "indexOf_1", selectedInput);
                if ((indexOfSelectedInput >= 0)) {
                    stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
                    this.logUtil.putF_3(::jcall(stringMaker.append_1("Found: selected Input: ").append_1(::jcall(this.stringUtil, "toString_1", selectedInput)), "toString_0"), this, this.commonStrings.UPDATE);
                    inputBasicColorArray[index][indexOfSelectedInput] = this.selectedBasicColor;
                }
            } else {
                actionBasicColor[index] = this.basicColor;
            }
            keyInfo[index] = ::jcall(gameInputMapping, "getName_0");
            keyMappingArray[index] = list;
        }
        this.keyMappingArray = keyMappingArray;
        this.actionBasicColor = actionBasicColor;
        this.inputBasicColorArray = inputBasicColorArray;
        ::HelpPaintable.setInputInfoP_1.call(this, keyInfo);
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    function get_1(keyList) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local key = null;
        local size = keyList.size_0();
        for (local index = 0; (index < size); index++) {
            key = keyList.objectArray[index];
            stringBuffer.append_1(::jcall(key, "getName_0"));
            if ((::jint(index + 1) < keyList.size_0())) {
                if ((keyList.size_0() == 2)) {
                    stringBuffer.append_1(::InputMappingHelpPaintable.staticGet_AND());
                } else {
                    if ((::jint(index + 2) == keyList.size_0())) {
                        stringBuffer.append_1(::InputMappingHelpPaintable.staticGet_MORE_THAN_TWO_IN_LIST_AND());
                    } else {
                        stringBuffer.append_1(::InputMappingHelpPaintable.staticGet_SEP());
                    }
                }
            }
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function paint_1(graphics) {
        this.myFontProcessor.process_1(graphics);
        local halfWidth = this.displayInfo.getLastHalfWidth_0();
        graphics.setColor_1(::jcall(this.basicColor, "intValue_0"));
        graphics.drawString_4(this.title, (halfWidth - this.titleBeginWidth), this.updateMyFontProperties.charHeight, this.anchor);
        local inputInfo = this.inputInfo;
        local size = inputInfo.len();
        local y = 0;
        local deltaX = 0;
        local size2 = 0;
        local actionString = null;
        local input = null;
        local list = null;
        local sep = null;
        local beginWidth = 0;
        for (local index = 0; (index < size); index++) {
            y = ::jint((::jint(index + 3)) * this.updateMyFontProperties.charHeight);
            deltaX = 0;
            list = this.keyMappingArray[index];
            size2 = list.size_0();
            beginWidth = this.updateMyFontProperties.keymappingBeginWidthArray[index];
            graphics.setColor_1(::jcall(this.actionBasicColor[index], "intValue_0"));
            actionString = this.updateMyFontProperties.actionStringArray[index];
            graphics.drawString_4(actionString, ::jint(::jint(halfWidth - beginWidth) + deltaX), y, this.anchor);
            deltaX = ::jint(deltaX + this.updateMyFontProperties.actionStringDeltaXArray[index]);
            for (local index2 = 0; (index2 < size2); index2++) {
                input = list.objectArray[index2];
                graphics.setColor_1(::jcall(this.inputBasicColorArray[index][index2], "intValue_0"));
                graphics.drawString_4(::jcall(input, "getName_0"), ::jint(::jint(halfWidth - beginWidth) + deltaX), y, this.anchor);
                deltaX = ::jint(deltaX + this.updateMyFontProperties.inputDeltaXArray[index][index2]);
                sep = this.updateMyFontProperties.sepArray[index][index2];
                graphics.setColor_1(::jcall(this.basicColor, "intValue_0"));
                graphics.drawString_4(sep, ::jint(::jint(halfWidth - beginWidth) + deltaX), y, this.anchor);
                deltaX = ::jint(deltaX + this.updateMyFontProperties.sepWidthArray[index][index2]);
            }
        }
    }
}


