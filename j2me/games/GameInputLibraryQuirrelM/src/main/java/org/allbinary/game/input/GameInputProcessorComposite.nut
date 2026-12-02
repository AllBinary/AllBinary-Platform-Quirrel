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
// package org.allbinary.game.input

::GameInputProcessorComposite <- class(::PlayerGameInput) {
    static jclassname = "GameInputProcessorComposite";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    name = null;
    gameInputProcessorInterface = null;
    NAME_LABEL = null;

    function initFields_GameInputProcessorComposite() {
        ;
        ;
        this.NAME_LABEL = " GameInputProcessorInterface: ";
    }
    

    function jinit_GameInputProcessorComposite_2(name, gameInputProcessorInterface) {
        ::PlayerGameInput.jinit_PlayerGameInput_3.call(this, ::BasicArrayListD().jinit_BasicArrayListD_0(), ::BasicArrayListD().jinit_BasicArrayListD_0(), ::jint(-1));
        this.initFields_GameInputProcessorComposite();
        this.name = name;
        this.gameInputProcessorInterface = gameInputProcessorInterface;
        return this;
    }
    

    function update_0() {
        try {
            local list = this.getGameKeyEventList_0();
            this.gameInputProcessorInterface.onInput_1(list);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function toString_0() {
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::PlayerGameInput.toString_0.call(this)).append_1(this.NAME_LABEL).append_1(this.name), "toString_0");
    }
}


