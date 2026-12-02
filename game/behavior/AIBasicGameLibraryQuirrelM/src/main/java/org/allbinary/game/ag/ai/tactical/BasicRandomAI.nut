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
// package org.allbinary.game.ag.ai.tactical

::BasicRandomAI <- class(::BasicAI) {
    static jclassname = "BasicRandomAI";
    static jpackage = "org.allbinary.game.ag.ai.tactical";
    static jinterfaces = " ";
    i_random = 0;
    inputProbability = null;
    visitor = null;
    keyArray = null;
    myRandomFactory = null;

    function initFields_BasicRandomAI() {
        this.i_random = 0;
        ;
        ;
        this.keyArray = [::Canvas.staticGet_UP(), ::Canvas.staticGet_DOWN(), ::Canvas.staticGet_LEFT(), ::Canvas.staticGet_RIGHT(), ::Canvas.staticGet_KEY_NUM1(), ::Canvas.staticGet_KEY_NUM7(), ::Canvas.staticGet_KEY_NUM9()];
        this.myRandomFactory = ::MyRandomFactory.getInstance_0();
    }
    

    function jinit_BasicRandomAI_4(ownerLayerInterface, gameInput, inputProbability, visitor) {
        ::BasicAI.jinit_BasicAI_2.call(this, ownerLayerInterface, gameInput);
        this.initFields_BasicRandomAI();
        this.inputProbability = inputProbability;
        this.visitor = visitor;
        return this;
    }
    

    function processAI_1(allBinaryLayerManager) {
        if (this.inputProbability.getTimeDelayHelper_0().isTime_1(::GameTickTimeDelayHelperFactory.getInstance_0().startTime)) {
            this.i_random = this.myRandomFactory.getAbsoluteNextInt_1(this.inputProbability.getMax_0());
            local repeat = false;
            local repeatLikelyhoodIntegerArray = this.inputProbability.getRepeatLikelyhoodIntegerArray_0();
            if (((this.getLastKey_0() != ::jint(-1)) && (::jcall(repeatLikelyhoodIntegerArray[this.getLastKey_0()], "intValue_0") >= this.i_random))) {
                repeat = true;
            }
            if (!repeat) {
                local likelyhoodIntegerArray = this.inputProbability.getLikelyhoodIntegerArray_0();
                this.i_random = this.myRandomFactory.getAbsoluteNextInt_1(this.inputProbability.getMax_0());
                local size = this.keyArray.len();
                local likelyhoodIntegerKeyArray = null;
                for (local index = 0; (index < size); index++) {
                    local key = this.keyArray[index];
                    likelyhoodIntegerKeyArray = likelyhoodIntegerArray[key];
                    if (((likelyhoodIntegerArray.len() >= key) && (likelyhoodIntegerKeyArray[0] != null))) {
                        if (((this.i_random >= ::jcall(likelyhoodIntegerKeyArray[0], "intValue_0")) && (this.i_random < ::jcall(likelyhoodIntegerKeyArray[1], "intValue_0")))) {
                            this.setLastKey_1(key);
                            break;
                        }
                    }
                }
            }
            this.visitor.visit_1(this);
        }
    }
}


