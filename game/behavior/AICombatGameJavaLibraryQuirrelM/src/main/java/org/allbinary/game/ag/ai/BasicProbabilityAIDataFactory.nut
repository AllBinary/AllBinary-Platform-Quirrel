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

::BasicProbabilityAIDataFactory <- class(::JObject) {
    static jclassname = "BasicProbabilityAIDataFactory";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ";

    function initFields_BasicProbabilityAIDataFactory() {
    }

    function jinit_BasicProbabilityAIDataFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicProbabilityAIDataFactory();
        return this;
    }
    

    function getInstance_0() {
        local likelyhoodIntegerArray = ::jnewarray2(::jint(::Canvas.staticGet_KEY_NUM9() + 1), 2, null);
        local smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        likelyhoodIntegerArray[::Canvas.staticGet_UP()][0] = smallIntegerSingletonFactory.getAt_1(0);
        likelyhoodIntegerArray[::Canvas.staticGet_UP()][1] = smallIntegerSingletonFactory.getAt_1(10);
        likelyhoodIntegerArray[::Canvas.staticGet_DOWN()][0] = smallIntegerSingletonFactory.getAt_1(10);
        likelyhoodIntegerArray[::Canvas.staticGet_DOWN()][1] = smallIntegerSingletonFactory.getAt_1(14);
        likelyhoodIntegerArray[::Canvas.staticGet_LEFT()][0] = smallIntegerSingletonFactory.getAt_1(14);
        likelyhoodIntegerArray[::Canvas.staticGet_LEFT()][1] = smallIntegerSingletonFactory.getAt_1(18);
        likelyhoodIntegerArray[::Canvas.staticGet_RIGHT()][0] = smallIntegerSingletonFactory.getAt_1(18);
        likelyhoodIntegerArray[::Canvas.staticGet_RIGHT()][1] = smallIntegerSingletonFactory.getAt_1(22);
        likelyhoodIntegerArray[::Canvas.staticGet_KEY_NUM7()][0] = smallIntegerSingletonFactory.getAt_1(22);
        likelyhoodIntegerArray[::Canvas.staticGet_KEY_NUM7()][1] = smallIntegerSingletonFactory.getAt_1(26);
        likelyhoodIntegerArray[::Canvas.staticGet_KEY_NUM9()][0] = smallIntegerSingletonFactory.getAt_1(26);
        likelyhoodIntegerArray[::Canvas.staticGet_KEY_NUM9()][1] = smallIntegerSingletonFactory.getAt_1(30);
        likelyhoodIntegerArray[::Canvas.staticGet_KEY_NUM1()][0] = smallIntegerSingletonFactory.getAt_1(30);
        likelyhoodIntegerArray[::Canvas.staticGet_KEY_NUM1()][1] = smallIntegerSingletonFactory.getAt_1(40);
        local repeatLikelyhoodIntegerArray = ::jnewarray(::jint(::Canvas.staticGet_KEY_NUM9() + 1), null);
        repeatLikelyhoodIntegerArray[::Canvas.staticGet_UP()] = smallIntegerSingletonFactory.getAt_1(0);
        repeatLikelyhoodIntegerArray[::Canvas.staticGet_DOWN()] = smallIntegerSingletonFactory.getAt_1(0);
        repeatLikelyhoodIntegerArray[::Canvas.staticGet_LEFT()] = smallIntegerSingletonFactory.getAt_1(0);
        repeatLikelyhoodIntegerArray[::Canvas.staticGet_RIGHT()] = smallIntegerSingletonFactory.getAt_1(0);
        repeatLikelyhoodIntegerArray[::Canvas.staticGet_KEY_NUM7()] = smallIntegerSingletonFactory.getAt_1(0);
        repeatLikelyhoodIntegerArray[::Canvas.staticGet_KEY_NUM9()] = smallIntegerSingletonFactory.getAt_1(0);
        repeatLikelyhoodIntegerArray[::Canvas.staticGet_KEY_NUM1()] = smallIntegerSingletonFactory.getAt_1(10);
        local inputProbability = ::InputProbability().jinit_InputProbability_4(likelyhoodIntegerArray, repeatLikelyhoodIntegerArray, 42, ::NoTimeDelayHelper.staticGet_SINGLETON());
        return inputProbability.toHashtable_0();
    }
}


