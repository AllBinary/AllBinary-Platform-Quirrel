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

::PCGameInputMapping <- class(::PersistentInputMapping) {
    static jclassname = "PCGameInputMapping";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";

    function initFields_PCGameInputMapping() {
    }
    

    function jinit_PCGameInputMapping_0() {
        ::PersistentInputMapping.jinit_PersistentInputMapping_1.call(this, ::GamePersistanceStrings.getInstance_0().SAVED_INPUT_CONFIGURATION_RECORD_ID);
        this.initFields_PCGameInputMapping();
        return this;
    }
    

    function init_1(abeClientInformation) {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.INIT);
        ::PCKeyFactory.getInstance_0();
        ::TouchMotionGestureFactory.getInstance_0();
        ::TrackballMotionGestureFactory.getInstance_0();
        ::BasicTouchInputFactory.getInstance_0();
        ::PersistentInputMapping.init_1.call(this, abeClientInformation);
        if (((this.getTotalMapped_0() == 0) || this.isDefaultNew_0())) {
            this.getInputMapping_0().addMapping_1(this.getDefault_0());
            this.save_1(abeClientInformation);
        }
    }
    

    function isDelete_1(input) {
        if ((input == ::PCKeyFactory.getInstance_0().DEL)) {
            return true;
        } else {
            return false;
        }
    }
    

    function isSystemInput_1(input) {
        return false;
    }
}


