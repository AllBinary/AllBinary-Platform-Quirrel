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

::ImageCacheBase <- class(::JObject) {
    static jclassname = "ImageCacheBase";
    static jpackage = "org.allbinary.image";
    static jinterfaces = " ";
    logUtil = null;
    imageFactory = null;
    hashtable = null;
    SIZE = 0;
    widths = null;
    heights = null;
    listOfList = null;
    availableListOfList = null;
    volume = 0;
    nextIndex = 0;

    function initFields_ImageCacheBase() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.imageFactory = ::ImageFactory.getInstance_0();
        this.hashtable = ::StdUtil.getInstance_0().createHashtable_0();
        this.SIZE = 128;
        this.widths = ::jnewarray(this.SIZE, 0);
        this.heights = ::jnewarray(this.SIZE, 0);
        this.listOfList = ::jnewarray(this.SIZE, null);
        this.availableListOfList = ::jnewarray(this.SIZE, null);
        this.volume = 0;
        this.nextIndex = 0;
    }
    

    function jinit_ImageCacheBase_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageCacheBase();
        for (local index = ::jint(this.listOfList.len() - 1); (index >= 0); index--) {
            this.listOfList[index] = ::BasicArrayListD().jinit_BasicArrayListD_0();
        }
        for (local index = ::jint(this.availableListOfList.len() - 1); (index >= 0); index--) {
            this.availableListOfList[index] = ::BasicArrayListD().jinit_BasicArrayListD_0();
        }
        return this;
    }
    

    function getImage_1(resourceId) {
        local imageCanBeNull = this.hashtable.get_1(resourceId);
        if ((imageCanBeNull == null)) {
            return ::NullImage.staticGet_NULL_IMAGE();
        }
        return imageCanBeNull;
    }
    

    function releaseAll_0() {
        for (local index = ::jint(this.listOfList.len() - 1); (index >= 0); index--) {
            this.availableListOfList[index].clear_0();
            this.availableListOfList[index].addAllList_1(this.listOfList[index]);
        }
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("ImageCache: ").append_1(this.toString_0()), "toString_0"), this, "releaseAll");
    }
    

    function getIndexWH_2(width, height) {
        local foundIndex = ::jint(-1);
        local size = this.widths.len();
        for (local index = 0; (index < size); index++) {
            if (((this.widths[index] == width) && (this.heights[index] == height))) {
                foundIndex = index;
                return foundIndex;
            }
        }
        return foundIndex;
    }
    

    function getFromAvailable_3(foundIndex, width, height) {
        if ((foundIndex != ::jint(-1))) {
            if ((this.availableListOfList[foundIndex].size_0() > 0)) {
                local list = this.availableListOfList[foundIndex];
                return list.removeAt_1(::jint(list.size_0() - 1));
            }
        }
        return ::NullImage.staticGet_NULL_IMAGE();
    }
    

    function get_3(caller, width, height) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getWithKey_1(key) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function createImage_3(caller, width, height) {
        return this.imageFactory.createImage_3(caller, width, height);
    }
    

    function createImageFromInputStream_2(key, inputStream) {
        return this.imageFactory.createImageFromInputStream_2(key, inputStream);
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        for (local index = ::jint(this.nextIndex - 1); (index >= 0); index--) {
            local width = this.widths[index];
            local height = this.heights[index];
            local total = this.listOfList[index].size_0();
            local totalAvailable = this.availableListOfList[index].size_0();
            stringBuffer.append_1(" w: ");
            stringBuffer.appendint_1(width);
            stringBuffer.append_1(" h: ");
            stringBuffer.appendint_1(height);
            stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
            stringBuffer.append_1(::CommonLabels.getInstance_0().TOTAL_LABEL);
            stringBuffer.appendint_1(total);
            stringBuffer.append_1(" available: ");
            stringBuffer.appendint_1(totalAvailable);
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function getHashtableP_0() {
        return this.hashtable;
    }
    

    function init_1(image) {
    }
    

    function initProgress_0() {
    }
}


