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

::MediaTypeData <- class(::JObject) {
    static jclassname = "MediaTypeData";
    static jpackage = "org.allbinary.logic.visual.media";
    static jinterfaces = " ";
    static jclinitstate = [0, "MediaTypeData"];
    RESIZABLE_MEDIA = null;
    NOT_RESIZABLE_MEDIA = null;

    function initFields_MediaTypeData() {
        this.RESIZABLE_MEDIA = "RESIZABLE_MEDIA";
        this.NOT_RESIZABLE_MEDIA = "NOT_RESIZABLE_MEDIA";
    }
    function staticGet_instance() {
        if (::MediaTypeData.jclinitstate[0] != 3) {
            ::jclinit(::MediaTypeData);
            if (!("MediaTypeData.instance" in ::jstatic)) {
                ::jstatic["MediaTypeData.instance"] <- null;
                ::jstatic["MediaTypeData.instance"] <- ::MediaTypeData().jinit_MediaTypeData_0();
            }
        }
        return ::jstatic["MediaTypeData.instance"];
    }
    function staticSet_instance(value) {
        if (::MediaTypeData.jclinitstate[0] != 3) ::jclinit(::MediaTypeData);
        ::jstatic["MediaTypeData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MediaTypeData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::MediaTypeData.staticGet_instance();
    }
    

    function jinit_MediaTypeData_0() {
        if (::MediaTypeData.jclinitstate[0] != 3) ::jclinit(::MediaTypeData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MediaTypeData();
        return this;
    }
}


