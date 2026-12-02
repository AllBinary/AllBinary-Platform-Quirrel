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
// package org.allbinary.business.advertisement

::AdConfiguration <- class(::JObject) {
    static jclassname = "AdConfiguration";
    static jpackage = "org.allbinary.business.advertisement";
    static jinterfaces = " ";
    INNERACTIVE = null;
    LEADBOLT = null;
    ADMOB = null;

    function initFields_AdConfiguration() {
        ;
        ;
        ;
    }
    

    function jinit_AdConfiguration_1(advertIdArray) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdConfiguration();
        this.INNERACTIVE = advertIdArray[0];
        this.ADMOB = advertIdArray[1];
        this.LEADBOLT = advertIdArray[2];
        return this;
    }
    

    function getValidAdSpots_0() {
        return ::jnewarray(0, null);
    }
    

    function process_1(gameState) {
    }
    

    function processDemo_1(state) {
    }
    

    function setShowAds_0() {
    }
    

    function setToggleAds_1(showAds) {
    }
    

    function isShowAds_0() {
        return true;
    }
}


