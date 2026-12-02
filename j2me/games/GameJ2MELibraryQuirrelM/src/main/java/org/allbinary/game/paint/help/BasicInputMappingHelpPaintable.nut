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

::BasicInputMappingHelpPaintable <- class(::HelpPaintable) {
    static jclassname = "BasicInputMappingHelpPaintable";
    static jpackage = "org.allbinary.game.paint.help";
    static jinterfaces = " ";
    gameInputMappingArray = null;
    NONE = null;

    function initFields_BasicInputMappingHelpPaintable() {
        ;
        this.NONE = ::GameKeyFactory.getInstance_0().NONE;
    }
    

    function jinit_BasicInputMappingHelpPaintable_2(gameInputMappingArray, basicColor) {
        ::HelpPaintable.jinit_HelpPaintable_3.call(this, "Help Screen", ::BasicColorFactory.getInstance_0().BLACK, basicColor);
        this.initFields_BasicInputMappingHelpPaintable();
        this.gameInputMappingArray = gameInputMappingArray;
        this.update_2(this.NONE, this.NONE);
        return this;
    }
    

    function update_2(selectedGameKey, selectedInput) {
        local gameKeyMapping = ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0();
        local EQUAL = " = ";
        local stringMaker = ::StringMaker().jinit_StringMaker_0();
        local size = this.gameInputMappingArray.len();
        local keyInfo = ::jnewarray(size, null);
        local gameInputMapping = null;
        local gameKey = null;
        local list = null;
        for (local index = 0; (index < size); index++) {
            gameInputMapping = this.gameInputMappingArray[index];
            gameKey = gameInputMapping.getGameKey_0();
            list = gameKeyMapping.getInputMapping_0().getMappedInput_1(gameKey);
            stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
            keyInfo[index] = ::jcall(stringMaker.append_1(::jcall(gameInputMapping, "getName_0")).append_1(EQUAL).append_1(this.get_1(list)), "toString_0");
        }
        ::HelpPaintable.setInputInfoP_1.call(this, keyInfo);
    }
    

    function get_1(keyList) {
        local commonSeps = ::CommonSeps.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local AND = "and ";
        local key = null;
        local size = keyList.size_0();
        for (local index = 0; (index < size); index++) {
            key = keyList.objectArray[index];
            stringBuffer.append_1(::jcall(key, "getName_0"));
            if ((::jint(index + 1) < keyList.size_0())) {
                if ((keyList.size_0() == 2)) {
                    stringBuffer.append_1(commonSeps.SPACE).append_1(AND);
                } else {
                    if ((::jint(index + 2) == keyList.size_0())) {
                        stringBuffer.append_1(commonSeps.COMMA_SEP);
                        stringBuffer.append_1(AND);
                    } else {
                        stringBuffer.append_1(commonSeps.COMMA_SEP);
                    }
                }
            }
        }
        return ::jcall(stringBuffer, "toString_0");
    }
}


