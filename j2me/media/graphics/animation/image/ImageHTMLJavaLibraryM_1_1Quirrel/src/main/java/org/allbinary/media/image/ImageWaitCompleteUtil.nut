/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

::ImageWaitCompleteUtil <- class(::ImageCompleteUtil) {
    static jclassname = "ImageWaitCompleteUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    logUtil = null;
    timeDelayHelper = null;
    allTimeDelayHelper = null;

    function initFields_ImageWaitCompleteUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.timeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(18000);
        this.allTimeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(120000);
    }
    

    function jinit_ImageWaitCompleteUtil_0() {
        ::ImageCompleteUtil.jinit_ImageCompleteUtil_0.call(this);
        this.initFields_ImageWaitCompleteUtil();
        return this;
    }
    

    function waitForImage_2(image, name) {
        this.timeDelayHelper.setStartTimeTNT_0();
        this.waitForATime_3(image, name, this.timeDelayHelper);
    }
    

    function handleTimeout_1(name) {
        if (this.timeDelayHelper.isTimeTNT_0()) {
            throw ::Exception().jinit_Exception_1(("isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " + name));
        }
    }
    

    function waitForATime_3(image, name, timeDelayHelper) {
        local playnImage = image;
        local playnCoreImage = playnImage.getImage_0();
        while ((!playnCoreImage.isReady_0() || ((playnCoreImage.width_0() + playnCoreImage.height_0()) <= 0))) {
            if (timeDelayHelper.isTimeTNT_0()) {
                throw ::Exception().jinit_Exception_1(("waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " + name));
            }
        }
        if (!image.isReady_0()) {
            image.init_1(image.getImage_0());
        }
    }
    

    function waitForAll_0() {
        this.allTimeDelayHelper.setStartTimeTNT_0();
        local hashtable = ::GameFeatureImageCacheFactory.getInstance_0().getHashtableP_0();
        local objectArray = ::HashtableUtil.getInstance_0().getKeysAsArray_1(hashtable);
        local size = objectArray.len();
        ::PreLogUtil.put_3(("Image Total: " + ::jstr(size)), this, "waitForAll");
        for (local index = 0; (index < size); index++) {
            this.waitForATime_3(hashtable.get_1(objectArray[index]), objectArray[index], this.allTimeDelayHelper);
        }
    }
}


