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

::ImageTypeUtil <- class(::JObject) {
    static jclassname = "ImageTypeUtil";
    static jpackage = "org.allbinary.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageTypeUtil"];
    PNG = null;
    JPG = null;
    GIF = null;
    list = null;

    function initFields_ImageTypeUtil() {
        this.PNG = "png";
        this.JPG = "jpg";
        this.GIF = "gif";
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_SINGLETON() {
        if (::ImageTypeUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImageTypeUtil);
            if (!("ImageTypeUtil.SINGLETON" in ::jstatic)) {
                ::jstatic["ImageTypeUtil.SINGLETON"] <- null;
                ::jstatic["ImageTypeUtil.SINGLETON"] <- ::ImageTypeUtil().jinit_ImageTypeUtil_0();
            }
        }
        return ::jstatic["ImageTypeUtil.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::ImageTypeUtil.jclinitstate[0] != 3) ::jclinit(::ImageTypeUtil);
        ::jstatic["ImageTypeUtil.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageTypeUtil, ["SINGLETON"]);
    }
    

    function jinit_ImageTypeUtil_0() {
        if (::ImageTypeUtil.jclinitstate[0] != 3) ::jclinit(::ImageTypeUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageTypeUtil();
        this.list.add_1(this.JPG);
        this.list.add_1(this.GIF);
        this.list.add_1(this.PNG);
        return this;
    }
    

    function isSupported_1(mediaFileType) {
        mediaFileType = ::jcall(mediaFileType, "toLowerCase_0");
        for (local index = ::jint(this.list.size_0() - 1); (index >= 0); index--) {
            local name = this.list.objectArray[index];
            if ((::jcall(mediaFileType, "compareTo_1", name) == 0)) {
                return true;
            }
        }
        return false;
    }
    

    function getInstance_0() {
        return ::ImageTypeUtil.staticGet_SINGLETON();
    }
}


