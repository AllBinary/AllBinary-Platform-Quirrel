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
// package org.allbinary.game.ai

::BasicAI <- class(::ArtificialIntelligence) {
    static jclassname = "BasicAI";
    static jpackage = "org.allbinary.game.ai";
    static jinterfaces = " GameKeyEventSourceInterface ";
    static jclinitstate = [0, "BasicAI"];
    logUtil = null;
    commonStrings = null;
    gameKeyEventFactory = null;
    ownerLayerInterface = null;
    gameInput = null;
    lastKey = 0;

    function initFields_BasicAI() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.gameKeyEventFactory = ::GameKeyEventFactory.getInstance_0();
        ;
        ;
        this.lastKey = ::jint(-1);
    }
    function staticGet_AI_VISITOR() {
        if (::BasicAI.jclinitstate[0] != 3) {
            ::jclinit(::BasicAI);
            if (!("BasicAI.AI_VISITOR" in ::jstatic)) {
                ::jstatic["BasicAI.AI_VISITOR"] <- null;
                ::jstatic["BasicAI.AI_VISITOR"] <- ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(2);
            }
        }
        return ::jstatic["BasicAI.AI_VISITOR"];
    }
    function staticSet_AI_VISITOR(value) {
        if (::BasicAI.jclinitstate[0] != 3) ::jclinit(::BasicAI);
        ::jstatic["BasicAI.AI_VISITOR"] <- value;
        return value;
    };
    function staticGet_ID() {
        if (::BasicAI.jclinitstate[0] != 3) {
            ::jclinit(::BasicAI);
            if (!("BasicAI.ID" in ::jstatic)) {
                ::jstatic["BasicAI.ID"] <- null;
                ::jstatic["BasicAI.ID"] <- ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(1);
            }
        }
        return ::jstatic["BasicAI.ID"];
    }
    function staticSet_ID(value) {
        if (::BasicAI.jclinitstate[0] != 3) ::jclinit(::BasicAI);
        ::jstatic["BasicAI.ID"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicAI, ["AI_VISITOR", "ID"]);
    }
    

    function jinit_BasicAI_2(ownerLayerInterface, gameInput) {
        if (::BasicAI.jclinitstate[0] != 3) ::jclinit(::BasicAI);
        ::ArtificialIntelligence.jinit_ArtificialIntelligence_0.call(this);
        this.initFields_BasicAI();
        this.ownerLayerInterface = ownerLayerInterface;
        this.gameInput = gameInput;
        return this;
    }
    

    function processAI_1(allBinaryLayerManager) {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function processKeyAI_1(key) {
        if ((key != ::jint(-1))) {
            this.gameInput.add_1(this.gameKeyEventFactory.getInstanceForKey_2(this, key));
        }
    }
    

    function setLastKey_1(lastKey) {
        this.lastKey = lastKey;
    }
    

    function getLastKey_0() {
        return this.lastKey;
    }
    

    function getOwnerLayerInterface_0() {
        return this.ownerLayerInterface;
    }
    

    function getGameInput_0() {
        return this.gameInput;
    }
    

    function getName_0() {
        return ::jcall(::jgetclass(this), "getName_0");
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::CommonSeps.getInstance_0().NEW_LINE);
        stringBuffer.append_1(this.getName_0());
        stringBuffer.append_1(" LastKey: ");
        stringBuffer.append_1(::CanvasUtil.getKeyName_1(this.getLastKey_0()));
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function getSourceId_0() {
        return 1;
    }
}


