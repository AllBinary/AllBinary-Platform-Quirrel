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

::TestingInputSingleton <- class(::AllBinaryGameLayer) {
    static jclassname = "TestingInputSingleton";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " GameInputInterface ";
    inputProcessorArray = null;
    testInputPaintable = null;

    function initFields_TestingInputSingleton() {
        this.inputProcessorArray = ::jnewarray(::InputFactory.getInstance_0().MAX, null);
        this.testInputPaintable = ::NullPaintable.getInstance_0();
    }
    function staticGet_instance() {
        if (!("TestingInputSingleton.instance" in ::jstatic)) {
            ::jstatic["TestingInputSingleton.instance"] <- null;
            ::jstatic["TestingInputSingleton.instance"] <- ::TestingInputSingleton().jinit_TestingInputSingleton_0();
        }
        return ::jstatic["TestingInputSingleton.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["TestingInputSingleton.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::TestingInputSingleton.staticGet_instance();
    }
    

    function jinit_TestingInputSingleton_0() {
        ::AllBinaryGameLayer.jinit_AllBinaryGameLayer_3.call(this, ::StringUtil.getInstance_0().EMPTY_STRING, ::RectangleFactory.staticGet_SINGLETON(), ::ViewPosition.getInstanceD_0());
        this.initFields_TestingInputSingleton();
        ::GameInputProcessorUtil.init_1(this.inputProcessorArray);
        return this;
    }
    

    function initInputProcessors_0() {
    }
    

    function initInputProcessorsForTestInput_1(aTestInputInterface) {
        local testInputInterface = aTestInputInterface;
        this.testInputPaintable = testInputInterface;
        this.inputProcessorArray[::Canvas.staticGet_UP()] = (class(::GameInputProcessor) {
            

            function processEvent_2(allbinaryLayerManager, gameKeyEvent) {
                testInputInterface.up_0();
            }
        })().jinit_GameInputProcessor_0();
        this.inputProcessorArray[::Canvas.staticGet_DOWN()] = (class(::GameInputProcessor) {
            

            function processEvent_2(allbinaryLayerManager, gameKeyEvent) {
                testInputInterface.down_0();
            }
        })().jinit_GameInputProcessor_0();
        this.inputProcessorArray[::Canvas.staticGet_LEFT()] = (class(::GameInputProcessor) {
            

            function processEvent_2(allbinaryLayerManager, gameKeyEvent) {
                testInputInterface.left_0();
            }
        })().jinit_GameInputProcessor_0();
        this.inputProcessorArray[::Canvas.staticGet_RIGHT()] = (class(::GameInputProcessor) {
            

            function processEvent_2(allbinaryLayerManager, gameKeyEvent) {
                testInputInterface.right_0();
            }
        })().jinit_GameInputProcessor_0();
        this.inputProcessorArray[::Canvas.staticGet_KEY_NUM7()] = (class(::GameInputProcessor) {
            

            function processEvent_2(allbinaryLayerManager, gameKeyEvent) {
                testInputInterface.strafeLeft_0();
            }
        })().jinit_GameInputProcessor_0();
        this.inputProcessorArray[::Canvas.staticGet_KEY_NUM9()] = (class(::GameInputProcessor) {
            

            function processEvent_2(allbinaryLayerManager, gameKeyEvent) {
                testInputInterface.strafeRight_0();
            }
        })().jinit_GameInputProcessor_0();
        ::GameInputProcessorUtil.init_1(this.inputProcessorArray);
    }
    

    function processInputList_2(allbinaryLayerManager, list) {
        local key = 0;
        local gameKeyEvent = null;
        local size = list.size_0();
        for (local index = 0; (index < size); index++) {
            gameKeyEvent = (list.objectArray[index]);
            key = gameKeyEvent.getKey_0();
            this.inputProcessorArray[key].processEvent_2(allbinaryLayerManager, ::GameKeyEvent.staticGet_NONE());
        }
    }
    

    function processInput_1(allbinaryLayerManager) {
        this.processInputList_2(allbinaryLayerManager, this.getGameKeyEventList_0());
        this.getGameKeyEventList_0().clear_0();
    }
    

    function paint_1(graphics) {
        this.testInputPaintable.paint_1(graphics);
    }
    

    function implmentsGameInputInterface_0() {
        return true;
    }
}


