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

::KeyFactoryInitializer <- class(::Init) {
    static jclassname = "KeyFactoryInitializer";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_KeyFactoryInitializer() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_KeyFactoryInitializer_0() {
        ::Init.jinit_Init_0.call(this);
        this.initFields_KeyFactoryInitializer();
        return this;
    }
    

    function init_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.INIT);
        ::SmallIntegerSingletonFactory.getInstance_0().initWithRange_2(0x2D0, 6);
    }
}


