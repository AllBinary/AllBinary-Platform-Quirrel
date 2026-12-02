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
// package org.allbinary.android.input.motion

::AnalogControllerHelper <- class(::JObject) {
    static jclassname = "AnalogControllerHelper";
    static jpackage = "org.allbinary.android.input.motion";
    static jinterfaces = " ";
    reduceTimeFactor = 0;
    SCALE_VALUE = 0;
    rightTimeElapsedHelper = null;
    leftTimeElapsedHelper = null;
    downTimeElapsedHelper = null;
    upTimeElapsedHelper = null;

    function initFields_AnalogControllerHelper() {
        ;
        this.SCALE_VALUE = ::AnalogControllerConfigurationFactory.getInstance_0().SCALE_VALUE;
        this.rightTimeElapsedHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(0);
        this.leftTimeElapsedHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(0);
        this.downTimeElapsedHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(0);
        this.upTimeElapsedHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(0);
    }
    

    function jinit_AnalogControllerHelper_1(reduceTimeFactor) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AnalogControllerHelper();
        this.reduceTimeFactor = reduceTimeFactor;
        return this;
    }
    

    function right_2(collidableDestroyableDamageableLayer, xAnalogValue) {
        this.rightTimeElapsedHelper.delay = (((::jint(this.SCALE_VALUE - xAnalogValue)) >> (this.reduceTimeFactor & 31)));
        if (this.rightTimeElapsedHelper.isTimeTNT_0()) {
            collidableDestroyableDamageableLayer.right_0();
        }
    }
    

    function left_2(collidableDestroyableDamageableLayer, xAnalogValue) {
        this.leftTimeElapsedHelper.delay = (((::jint(this.SCALE_VALUE + xAnalogValue)) >> (this.reduceTimeFactor & 31)));
        if (this.leftTimeElapsedHelper.isTimeTNT_0()) {
            collidableDestroyableDamageableLayer.left_0();
        }
    }
    

    function up_2(collidableDestroyableDamageableLayer, xAnalogValue) {
        this.upTimeElapsedHelper.delay = (((::jint(this.SCALE_VALUE - xAnalogValue)) >> (this.reduceTimeFactor & 31)));
        if (this.upTimeElapsedHelper.isTimeTNT_0()) {
            collidableDestroyableDamageableLayer.up_0();
        }
    }
    

    function down_2(collidableDestroyableDamageableLayer, xAnalogValue) {
        this.downTimeElapsedHelper.delay = (((::jint(this.SCALE_VALUE + xAnalogValue)) >> (this.reduceTimeFactor & 31)));
        if (this.downTimeElapsedHelper.isTimeTNT_0()) {
            collidableDestroyableDamageableLayer.down_0();
        }
    }
}


