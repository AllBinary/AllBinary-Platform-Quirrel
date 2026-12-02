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
// package org.allbinary.business.advertisement.image

::AdvertisementImage <- class(::JObject) {
    static jclassname = "AdvertisementImage";
    static jpackage = "org.allbinary.business.advertisement.image";
    static jinterfaces = " AdvertisementImageInterface ";
    imageFileName = null;
    imageUrl = null;
    constraint = null;

    function initFields_AdvertisementImage() {
        this.imageFileName = null;
        this.imageUrl = null;
        this.constraint = null;
    }
    

    function jinit_AdvertisementImage_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdvertisementImage();
        return this;
    }
    

    function getFileName_0() {
        return this.imageFileName;
    }
    

    function getUrl_0() {
        return this.imageUrl;
    }
    

    function getTwoDimensionalConstraint_0() {
        return this.constraint;
    }
}


