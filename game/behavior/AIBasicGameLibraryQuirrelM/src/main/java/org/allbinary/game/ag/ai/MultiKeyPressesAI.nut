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

::MultiKeyPressesAI <- class(::KeyPressesAI) {
    static jclassname = "MultiKeyPressesAI";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ";
    toggleTimeHelper = null;
    gameTickTimeDelayHelper = null;

    function initFields_MultiKeyPressesAI() {
        this.toggleTimeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(600);
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
    }
    

    function jinit_MultiKeyPressesAI_3(hashtable, ownerLayerInterface, gameInput) {
        ::KeyPressesAI.jinit_KeyPressesAI_3.call(this, hashtable, ownerLayerInterface, gameInput);
        this.initFields_MultiKeyPressesAI();
        this.update_0();
        return this;
    }
    

    function processAI_1(allBinaryLayerManager) {
    }
    

    function update_0() {
        local gameInput = this.getGameInput_0();
        local keys = this.keys;
        local size = keys.len();
        if (this.isOn_0()) {
            for (local index = 0; (index < size); index++) {
                local key = ::jcall(keys[index], "intValue_0");
                if ((key != ::jint(-1))) {
                    gameInput.add_1(this.gameKeyEventFactory.getInstanceForKey_2(this, key));
                }
            }
        } else {
            for (local index = 0; (index < size); index++) {
                local key = ::jcall(keys[index], "intValue_0");
                if ((key != ::jint(-1))) {
                    gameInput.addForRemoval_1(this.gameKeyEventFactory.getInstanceForKey_2(this, key));
                }
            }
        }
    }
    

    function toggle_0() {
        if (this.toggleTimeHelper.isTime_1(this.gameTickTimeDelayHelper.startTime)) {
            ::KeyPressesAI.toggle_0.call(this);
            this.update_0();
        }
    }
    

    function disable_0() {
        if (this.toggleTimeHelper.isTime_1(this.gameTickTimeDelayHelper.startTime)) {
            ::KeyPressesAI.disable_0.call(this);
            this.update_0();
        }
    }
    

    function enable_0() {
        if (this.toggleTimeHelper.isTime_1(this.gameTickTimeDelayHelper.startTime)) {
            ::KeyPressesAI.enable_0.call(this);
            this.update_0();
        }
    }
}


