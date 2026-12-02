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

::SpinnerAI <- class(::BasicAI) {
    static jclassname = "SpinnerAI";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ";
    isEven = false;
    direction = null;

    function initFields_SpinnerAI() {
        this.isEven = false;
        ;
    }
    

    function jinit_SpinnerAI_3(direction, ownerLayerInterface, gameInput) {
        ::BasicAI.jinit_BasicAI_2.call(this, ownerLayerInterface, gameInput);
        this.initFields_SpinnerAI();
        this.direction = direction;
        return this;
    }
    

    function processAI_1(allBinaryLayerManager) {
        if (this.isEven) {
            ::BasicAI.processKeyAI_1.call(this, this.direction[0]);
            this.isEven = false;
        } else {
            ::BasicAI.processKeyAI_1.call(this, ::Canvas.staticGet_KEY_NUM1());
            this.isEven = true;
        }
    }
}


