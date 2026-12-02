/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

::GameAdStateBase <- class(::JObject) {
    static jclassname = "GameAdStateBase";
    static jpackage = "org.allbinary.business.advertisement";
    static jinterfaces = " ";
    adConfigurationP = null;
    advertisementsP = null;
    okayToShowAdsP = false;

    function initFields_GameAdStateBase() {
        ;
        this.advertisementsP = ::Advertisements().jinit_Advertisements_0();
        this.okayToShowAdsP = false;
    }
    

    function jinit_GameAdStateBase_1(adConfiguration) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameAdStateBase();
        this.adConfigurationP = adConfiguration;
        return this;
    }
    

    function initViewArray_1(viewArray) {
    }
    

    function onStart_1(anyType) {
        this.init_0();
    }
    

    function init_0() {
    }
    

    function isShowingAtLocation_1(location) {
        return false;
    }
    

    function isShowingAt_0() {
        return false;
    }
    

    function show_0() {
    }
    

    function hide_0() {
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function processAdState_2(gameState, gameType) {
    }
    

    function processPageAdState_0() {
    }
    

    function playingAdState_0() {
    }
    

    function playingAdStateWH_2(width, height) {
    }
    

    function notPlayingAdState_0() {
    }
    

    function setGameIsReady_1(gameIsReady) {
    }
    

    function isGameIsReady_0() {
        return false;
    }
    

    function getAdvertisements_0() {
        return this.advertisementsP;
    }
    

    function getAdConfiguration_0() {
        return this.adConfigurationP;
    }
    

    function isOkayToShowPageAd_0() {
        return false;
    }
    

    function setOkayToShowAds_1(okayToShowAds) {
        this.okayToShowAdsP = okayToShowAds;
    }
    

    function isOkayToShowAds_0() {
        return this.okayToShowAdsP;
    }
    

    function isEnabled_0() {
        return false;
    }
}


