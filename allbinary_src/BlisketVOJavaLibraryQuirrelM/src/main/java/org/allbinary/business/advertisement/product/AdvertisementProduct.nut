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
// package org.allbinary.business.advertisement.product

::AdvertisementProduct <- class(::JObject) {
    static jclassname = "AdvertisementProduct";
    static jpackage = "org.allbinary.business.advertisement.product";
    static jinterfaces = " AdvertisementProductInterface ";
    type_ = null;
    link = null;
    number = 0;
    constraint = null;

    function initFields_AdvertisementProduct() {
        this.type_ = null;
        this.link = null;
        this.number = 0;
        this.constraint = null;
    }
    

    function jinit_AdvertisementProduct_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdvertisementProduct();
        return this;
    }
    

    function getType_0() {
        return this.type_;
    }
    

    function getLink_0() {
        return this.link;
    }
    

    function getNumber_0() {
        return this.number;
    }
    

    function getTwoDimensionalConstraint_0() {
        return this.constraint;
    }
}


