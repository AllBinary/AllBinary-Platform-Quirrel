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
    timeDelayHelper = null;
    allTimeDelayHelper = null;

    function initFields_ImageCompleteUtil() {
        this.timeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(18000);
        this.allTimeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(120000);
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
        this.timeDelayHelper.setStartTime_0();
        this.waitForATime_3(image, name, this.timeDelayHelper);
    }
    

    function isReady_3(image, name, timeDelayHelper) {
        local playnImage = image;
        if ((!playnImage.getImage_0().isReady_0() && ((playnImage.getImage_0().width_0() + playnImage.getImage_0().height_0()) == 0))) {
            if (timeDelayHelper.isTime_0()) {
                throw ::Exception().jinit_Exception_1(("isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " + name));
            }
            return false;
        }
        return true;
    }
    

    function waitForATime_3(image, name, timeDelayHelper) {
        local playnImage = image;
        while ((!playnImage.getImage_0().isReady_0() && ((playnImage.getImage_0().width_0() + playnImage.getImage_0().height_0()) == 0))) {
            if (timeDelayHelper.isTime_0()) {
                throw ::Exception().jinit_Exception_1(("waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " + name));
            }
        }
    }
    

    function waitForAll_0() {
        this.allTimeDelayHelper.setStartTime_0();
        local hashtable = ::GameFeatureImageCacheFactory.getInstance_0().getHashtable_0();
        local objectArray = ::HashtableUtil.getInstance_0().getKeysAsArray_1(hashtable);
        local size = objectArray.len();
        ::PreLogUtil.put_3(("Total: " + ::jstr(size)), this, "waitForAll");
        for (local index = 0; (index < size); index++) {
            this.waitForATime_3(hashtable.get_1(objectArray[index]), objectArray[index], this.allTimeDelayHelper);
        }
    }
}


