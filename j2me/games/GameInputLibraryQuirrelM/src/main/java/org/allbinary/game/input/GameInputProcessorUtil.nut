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

::GameInputProcessorUtil <- class(::JObject) {
    static jclassname = "GameInputProcessorUtil";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";

    function initFields_GameInputProcessorUtil() {
    }

    function jinit_GameInputProcessorUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameInputProcessorUtil();
        return this;
    }
    

    function init_1(inputProcessorArray) {
        local noInputProcessor = ::GameInputProcessor.getInstance_0();
        local total = ::InputFactory.getInstance_0().MAX;
        for (local index = 0; (index < total); index++) {
            local inputProcessorCanBeNull = inputProcessorArray[index];
            if ((inputProcessorCanBeNull == null)) {
                inputProcessorArray[index] = noInputProcessor;
            }
        }
    }
}


