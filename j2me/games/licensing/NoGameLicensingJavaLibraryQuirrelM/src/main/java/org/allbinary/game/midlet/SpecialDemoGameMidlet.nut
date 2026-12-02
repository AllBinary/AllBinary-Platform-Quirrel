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
// package org.allbinary.game.midlet

::SpecialDemoGameMidlet <- class(::DemoGameMidlet) {
    static jclassname = "SpecialDemoGameMidlet";
    static jpackage = "org.allbinary.game.midlet";
    static jinterfaces = " ";

    function initFields_SpecialDemoGameMidlet() {
    }
    

    function jinit_SpecialDemoGameMidlet_4(clientInformationFactory, licenseLoadingType, demoSetupFactory, licenseCheckRunnableFactory) {
        ::DemoGameMidlet.jinit_DemoGameMidlet_1.call(this, clientInformationFactory);
        this.initFields_SpecialDemoGameMidlet();
        return this;
    }
    

    function initView_0() {
    }
    

    function preInit_0() {
        ::LicenseServerInitFileUtil().jinit_LicenseServerInitFileUtil_0().init_0();
    }
}


