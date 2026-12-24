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
// package org.allbinary.media.image

::ImageCompleteUtil <- class(::JObject) {
    static jclassname = "ImageCompleteUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageCompleteUtil"];
    ISREADY = null;
    COMPLETE = null;

    function initFields_ImageCompleteUtil() {
        this.ISREADY = "isReady";
        this.COMPLETE = "Image loading complete for: ";
    }

    function jinit_ImageCompleteUtil_0() {
        if (::ImageCompleteUtil.jclinitstate[0] != 3) ::jclinit(::ImageCompleteUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageCompleteUtil();
        return this;
    }
    function staticGet_instance() {
        if (::ImageCompleteUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImageCompleteUtil);
            if (!("ImageCompleteUtil.instance" in ::jstatic)) {
                ::jstatic["ImageCompleteUtil.instance"] <- null;
                ::jstatic["ImageCompleteUtil.instance"] <- ::ImageCompleteUtil().jinit_ImageCompleteUtil_0();
            }
        }
        return ::jstatic["ImageCompleteUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageCompleteUtil.jclinitstate[0] != 3) ::jclinit(::ImageCompleteUtil);
        ::jstatic["ImageCompleteUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageCompleteUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageCompleteUtil.staticGet_instance();
    }
    

    function waitForImage_2(image, name) {
    }
    

    function isReady_3(image, name, timeDelayHelper) {
        local playnImage = image;
        local playnCoreImage = playnImage.getImage_0();
        if ((!playnCoreImage.isReady_0() || ((playnCoreImage.width_0() + playnCoreImage.height_0()) <= 0))) {
            this.handleTimeout_1(name);
            return false;
        }
        if (!image.isReady_0()) {
            image.init_1(image.getImage_0());
            if (!image.isReady_0()) {
                ::PreLogUtil.put_3(("Waiting for Not Ready Image: " + ::jcall(image, "getName_0")), this, this.ISREADY);
            }
        }
        local commonStrings = ::CommonStrings.getInstance_0();
        ::PreLogUtil.put_3((this.COMPLETE + ::jcall(image, "getName_0")), this, commonStrings.SUCCESS);
        return true;
    }
    

    function handleTimeout_1(name) {
    }
    

    function waitForAll_0() {
    }
}


