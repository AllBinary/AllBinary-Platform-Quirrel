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
// package org.allbinary.game.displayable.canvas

::CheatGameInputProcessor <- class(::PlayerGameInput) {
    static jclassname = "CheatGameInputProcessor";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "CheatGameInputProcessor"];
    PROCESS_GAME = null;
    gameCanvas = null;
    gameKeyFactory = null;

    function initFields_CheatGameInputProcessor() {
        this.PROCESS_GAME = "processGame";
        ;
        this.gameKeyFactory = ::GameKeyFactory.getInstance_0();
    }
    function staticGet_inputProcessor() {
        if (::CheatGameInputProcessor.jclinitstate[0] != 3) {
            ::jclinit(::CheatGameInputProcessor);
            if (!("CheatGameInputProcessor.inputProcessor" in ::jstatic)) {
                ::jstatic["CheatGameInputProcessor.inputProcessor"] <- null;
                ::jstatic["CheatGameInputProcessor.inputProcessor"] <- ::SpecialGameInputFactory.staticGet_NO_SPECIAL_GAME_INPUT();
            }
        }
        return ::jstatic["CheatGameInputProcessor.inputProcessor"];
    }
    function staticSet_inputProcessor(value) {
        if (::CheatGameInputProcessor.jclinitstate[0] != 3) ::jclinit(::CheatGameInputProcessor);
        ::jstatic["CheatGameInputProcessor.inputProcessor"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CheatGameInputProcessor, ["inputProcessor"]);
    }
    

    function jinit_CheatGameInputProcessor_1(gameCanvas) {
        if (::CheatGameInputProcessor.jclinitstate[0] != 3) ::jclinit(::CheatGameInputProcessor);
        ::PlayerGameInput.jinit_PlayerGameInput_3.call(this, ::BasicArrayListD().jinit_BasicArrayListD_0(), ::BasicArrayListD().jinit_BasicArrayListD_0(), ::jint(-1));
        this.initFields_CheatGameInputProcessor();
        this.gameCanvas = gameCanvas;
        return this;
    }
    

    function update_0() {
        try {
            local gameLayerManager = this.gameCanvas.getLayerManager_0();
            local list = this.getGameKeyEventList_0();
            local size = list.size_0();
            for (local index = 0; (index < size); index++) {
                local anyType = list.objectArray[index];
                local key = ::GameKeyEventUtil.getKey_1(anyType);
                if ((key == this.gameKeyFactory.LEVEL_DOWN.getId_0())) {
                    ::CheatGameInputProcessor.staticGet_inputProcessor().strafeLeft_0();
                    break;
                } else if ((key == this.gameKeyFactory.LEVEL_UP.getId_0())) {
                    ::CheatGameInputProcessor.staticGet_inputProcessor().strafeRight_0();
                    break;
                }
                if ((key == this.gameKeyFactory.LEFT.getId_0())) {
                    ::CheatGameInputProcessor.staticGet_inputProcessor().left_0();
                    break;
                } else if ((key == this.gameKeyFactory.RIGHT.getId_0())) {
                    ::CheatGameInputProcessor.staticGet_inputProcessor().right_0();
                    break;
                } else if ((key == this.gameKeyFactory.UP.getId_0())) {
                    ::CheatGameInputProcessor.staticGet_inputProcessor().up_0();
                    break;
                } else if ((key == this.gameKeyFactory.DOWN.getId_0())) {
                    ::CheatGameInputProcessor.staticGet_inputProcessor().down_0();
                    break;
                } else if ((key == this.gameKeyFactory.KEY_NUM1.getId_0())) {
                    ::CheatGameInputProcessor.staticGet_inputProcessor().special1_2(gameLayerManager, ::GameKeyEvent.staticGet_NONE());
                    break;
                } else if ((key == this.gameKeyFactory.KEY_NUM3.getId_0())) {
                    ::CheatGameInputProcessor.staticGet_inputProcessor().special2_2(gameLayerManager, ::GameKeyEvent.staticGet_NONE());
                    break;
                }
            }
            list.clear_0();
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
}


