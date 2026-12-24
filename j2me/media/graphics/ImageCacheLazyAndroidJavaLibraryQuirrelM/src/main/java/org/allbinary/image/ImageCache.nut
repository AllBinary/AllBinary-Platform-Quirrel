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
// package org.allbinary.image

::ImageCache <- class(::ImageCacheBase) {
    static jclassname = "ImageCache";
    static jpackage = "org.allbinary.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageCache"];
    logUtil = null;
    commonStrings = null;
    systemWrapper = null;
    tsUtil = null;

    function initFields_ImageCache() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.systemWrapper = ::ABSystemWrapper.getInstance_0();
        this.tsUtil = ::TsUtil.getInstance_0();
    }
    function staticGet_NULL_IMAGE_CACHE() {
        if (::ImageCache.jclinitstate[0] != 3) {
            ::jclinit(::ImageCache);
            if (!("ImageCache.NULL_IMAGE_CACHE" in ::jstatic)) {
                ::jstatic["ImageCache.NULL_IMAGE_CACHE"] <- null;
                ::jstatic["ImageCache.NULL_IMAGE_CACHE"] <- ::ImageCache().jinit_ImageCache_0();
            }
        }
        return ::jstatic["ImageCache.NULL_IMAGE_CACHE"];
    }
    function staticSet_NULL_IMAGE_CACHE(value) {
        if (::ImageCache.jclinitstate[0] != 3) ::jclinit(::ImageCache);
        ::jstatic["ImageCache.NULL_IMAGE_CACHE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageCache, ["NULL_IMAGE_CACHE"]);
    }
    

    function jinit_ImageCache_0() {
        if (::ImageCache.jclinitstate[0] != 3) ::jclinit(::ImageCache);
        ::ImageCacheBase.jinit_ImageCacheBase_0.call(this);
        this.initFields_ImageCache();
        return this;
    }
    

    function get_3(caller, width, height) {
        local foundIndex = this.getIndexWH_2(width, height);
        local image = this.getFromAvailable_3(foundIndex, width, height);
        if ((image == ::NullImage.staticGet_NULL_IMAGE())) {
            this.volume = (this.volume + ::jint(width * height));
            if ((this.volume > 32000)) {
                this.tsUtil.gc_0();
                this.volume = 0;
            }
            image = this.createImage_3(caller, width, height);
            if ((foundIndex == ::jint(-1))) {
                foundIndex = this.nextIndex;
                this.widths[this.nextIndex] = width;
                this.heights[this.nextIndex] = height;
                this.nextIndex++;
            }
            this.listOfList[foundIndex].add_1(image);
        }
        return image;
    }
    

    function get_1(key) {
        local resourceUtil = ::ResourceUtil.getInstance_0();
        local resourceId = resourceUtil.getResourceId_1(key);
        local image = this.getImage_1(resourceId);
        if ((image == ::NullImage.staticGet_NULL_IMAGE())) {
            local inputStream = null;
            try {
                this.logUtil.putF_3(::Memory.getInfo_0(), this, this.commonStrings.GET);
                image = this.createImage_2(key, inputStream);
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                this.logUtil.put_4("Exception: Trying Again After GC", this, this.commonStrings.GET, e);
                this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("InputStream: ").append_1(::jcall(inputStream, "toString_0")), "toString_0"), this, this.commonStrings.GET);
                this.tsUtil.gc_0();
                this.tsUtil.gc_0();
                this.logUtil.putF_3(::Memory.getInfo_0(), this, this.commonStrings.GET);
                ::Thread.sleep_1(100);
                image = this.createImage_2(key, inputStream);
                } else {
                    throw jcaught0;
                }
            }
            this.hashtable.put_2(resourceId, image);
        }
        return image;
    }
    

    function getIndex_1(key) {
        local gdResources = ::GDResources.getInstance_0();
        local resourceStringArray = gdResources.resourceStringArray;
        local size = resourceStringArray.len();
        for (local index = 0; (index < size); index++) {
            if ((resourceStringArray[index] == key)) {
                return index;
            }
        }
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("unable to find key: ").append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", key)), "toString_0"), this, this.commonStrings.RUN);
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function createImage_2(key, inputStream) {
        return ::Image.createImageLater_3(key, ::jint(-1), ::jint(-1));
    }
    

    function isLazy_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


