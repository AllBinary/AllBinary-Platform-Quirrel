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

::KeyPressesAI <- class(::BasicAI) {
    static jclassname = "KeyPressesAI";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ";
    on = false;
    keys = null;

    function initFields_KeyPressesAI() {
        this.on = true;
        ;
    }
    

    function jinit_KeyPressesAI_3(hashtable, ownerLayerInterface, gameInput) {
        ::BasicAI.jinit_BasicAI_2.call(this, ownerLayerInterface, gameInput);
        this.initFields_KeyPressesAI();
        this.keys = ::jnewarray(hashtable.size_0(), null);
        local objectArray = ::HashtableUtil.getInstance_0().getKeysAsArray_1(hashtable);
        local size = objectArray.len();
        for (local index = 0; (index < size); index++) {
            this.keys[index] = hashtable.get_1(objectArray[index]);
        }
        return this;
    }
    

    function processAI_1(allBinaryLayerManager) {
        if (this.on) {
            for (local index = 0; (index < this.keys.len()); index++) {
                ::BasicAI.processKeyAI_1.call(this, ::jcall(this.keys[index], "intValue_0"));
            }
        }
    }
    

    function toggle_0() {
        if (this.isOn_0()) {
            this.setOn_1(false);
        } else {
            this.setOn_1(true);
        }
    }
    

    function disable_0() {
        this.setOn_1(false);
    }
    

    function enable_0() {
        this.setOn_1(true);
    }
    

    function setOn_1(on) {
        this.on = on;
    }
    

    function isOn_0() {
        return this.on;
    }
}


