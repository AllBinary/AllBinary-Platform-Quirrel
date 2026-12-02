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
// package org.allbinary.business.advertisement.area

::AdvertisementAreaConstraints <- class(::JObject) {
    static jclassname = "AdvertisementAreaConstraints";
    static jpackage = "org.allbinary.business.advertisement.area";
    static jinterfaces = " AdvertisementAreaConstraintsInterface ";
    displayInBrowserContraintsInterface = null;
    twoDimensionConstraintsInterface = null;

    function initFields_AdvertisementAreaConstraints() {
        ;
        ;
    }
    

    function jinit_AdvertisementAreaConstraints_1(document) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdvertisementAreaConstraints();
        local node = ::DomSearchHelper.getNode_2(::AdvertisementAreaData.getInstance_0().NAME, document.getChildNodes_0());
        this.displayInBrowserContraintsInterface = ::DisplayInBrowserContraints().jinit_DisplayInBrowserContraints_1(node);
        this.twoDimensionConstraintsInterface = ::TwoDimensionalConstraint().jinit_TwoDimensionalConstraint_1(node);
        return this;
    }
    

    function setDisplayInBrowserContraints_1(displayInBrowserContraintsInterface) {
        this.displayInBrowserContraintsInterface = displayInBrowserContraintsInterface;
    }
    

    function getTwoDimensionContraints_1(twoDimensionConstraintsInterface) {
        this.twoDimensionConstraintsInterface = twoDimensionConstraintsInterface;
    }
    

    function getDisplayInBrowserContraints_0() {
        return this.displayInBrowserContraintsInterface;
    }
    

    function getTwoDimensionContraints_0() {
        return this.twoDimensionConstraintsInterface;
    }
}


