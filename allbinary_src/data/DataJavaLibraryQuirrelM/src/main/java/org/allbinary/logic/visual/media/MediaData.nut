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
// package org.allbinary.logic.visual.media

::MediaData <- class(::JObject) {
    static jclassname = "MediaData";
    static jpackage = "org.allbinary.logic.visual.media";
    static jinterfaces = " ";
    static jclinitstate = [0, "MediaData"];
    name = null;
    type_ = null;
    extension = null;

    function initFields_MediaData() {
        ;
        ;
        ;
    }
    function staticGet_hashMap() {
        if (::MediaData.jclinitstate[0] != 3) {
            ::jclinit(::MediaData);
            if (!("MediaData.hashMap" in ::jstatic)) {
                ::jstatic["MediaData.hashMap"] <- null;
                ::jstatic["MediaData.hashMap"] <- ::StdUtil.getInstance_0().createHashMap_0();
            }
        }
        return ::jstatic["MediaData.hashMap"];
    }
    function staticSet_hashMap(value) {
        if (::MediaData.jclinitstate[0] != 3) ::jclinit(::MediaData);
        ::jstatic["MediaData.hashMap"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MediaData, ["hashMap"]);
    }
    

    function jinit_MediaData_1(a_Name) {
        if (::MediaData.jclinitstate[0] != 3) ::jclinit(::MediaData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MediaData();
        this.name = a_Name;
        this.extension = ("." + this.name);
        this.type_ = ::MediaTypeData.getInstance_0().NOT_RESIZABLE_MEDIA;
        ::MediaData.staticGet_hashMap().put_2(a_Name, this);
        return this;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function getType_0() {
        return this.type_;
    }
    

    function getExtension_0() {
        return this.extension;
    }
    

    function isConvertableTo_1(mediaData) {
        if (((this == ::MediaDataFactory.getInstance_0().GIF) && (mediaData == ::MediaDataFactory.getInstance_0().JPG))) {
            return true;
        }
        return false;
    }
    

    function toString_0() {
        return this.getName_0();
    }
    

    function get_1(a_Name) {
        if (::MediaData.jclinitstate[0] != 3) ::jclinit(::MediaData);
        local mediaData = ::MediaData.staticGet_hashMap().get_1(a_Name);
        if ((mediaData != null)) {
            return mediaData;
        } else {
            throw ::Exception().jinit_Exception_1("No Such MediaData");
        }
    }
    

    function getDefault_0() {
        if (::MediaData.jclinitstate[0] != 3) ::jclinit(::MediaData);
        return ::MediaDataFactory.getInstance_0().JPG;
    }
    

    function toHashMap_0() {
        return ::MediaData.staticGet_hashMap();
    }
}


