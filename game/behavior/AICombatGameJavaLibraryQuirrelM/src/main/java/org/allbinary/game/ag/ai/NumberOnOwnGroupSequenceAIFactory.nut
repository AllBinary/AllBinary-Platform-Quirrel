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
// package org.allbinary.game.ag.ai

::NumberOnOwnGroupSequenceAIFactory <- class(::JObject) {
    static jclassname = "NumberOnOwnGroupSequenceAIFactory";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_NumberOnOwnGroupSequenceAIFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_NumberOnOwnGroupSequenceAIFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NumberOnOwnGroupSequenceAIFactory();
        return this;
    }
    

    function getInstance_4(hashtable, artificialIntelligenceInterface, ownerLayerInterface, gameInput) {
        local integerArray = ::NumberInSameGroupSequence.getInstance_0().NUMBER_ON_SAME_TEAM_SEQUENCE;
        local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        for (local index = 0; (index < integerArray.len()); index++) {
            local integerCanBeNull = hashtable.get_1(integerArray[index]);
            if ((integerCanBeNull == null)) {
                break;
            }
            list.add_1(integerCanBeNull);
        }
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("Total AI Properties: ");
        stringBuffer.appendint_1(list.size_0());
        stringBuffer.append_1(" == Total AI: ");
        stringBuffer.appendint_1(artificialIntelligenceInterface.len());
        stringBuffer.append_1(" + 1");
        local commonStrings = ::CommonStrings.getInstance_0();
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, commonStrings.GET_INSTANCE);
        if ((::jint(artificialIntelligenceInterface.len() - 1) > list.size_0())) {
            throw ::Exception().jinit_Exception_1("Not enough AI properties.");
        }
        if ((::jint(artificialIntelligenceInterface.len() - 1) < list.size_0())) {
            throw ::Exception().jinit_Exception_1("Too Many AI properties.");
        }
        local numberOnSameTeam = ::jnewarray(list.size_0(), null);
        for (local index = 0; (index < numberOnSameTeam.len()); index++) {
            numberOnSameTeam[index] = list.objectArray[index];
        }
        return ::NumberOnOwnGroupSequenceAI().jinit_NumberOnOwnGroupSequenceAI_4(numberOnSameTeam, artificialIntelligenceInterface, ownerLayerInterface, gameInput);
    }
}


