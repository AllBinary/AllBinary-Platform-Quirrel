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

::ImageStrings <- class(::JObject) {
    static jclassname = "ImageStrings";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageStrings"];
    PNG = null;
    PNG_EXTENSION = null;

    function initFields_ImageStrings() {
        this.PNG = "PNG";
        this.PNG_EXTENSION = ".png";
    }

    function jinit_ImageStrings_0() {
        if (::ImageStrings.jclinitstate[0] != 3) ::jclinit(::ImageStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageStrings();
        return this;
    }
    function staticGet_instance() {
        if (::ImageStrings.jclinitstate[0] != 3) {
            ::jclinit(::ImageStrings);
            if (!("ImageStrings.instance" in ::jstatic)) {
                ::jstatic["ImageStrings.instance"] <- null;
                ::jstatic["ImageStrings.instance"] <- ::ImageStrings().jinit_ImageStrings_0();
            }
        }
        return ::jstatic["ImageStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageStrings.jclinitstate[0] != 3) ::jclinit(::ImageStrings);
        ::jstatic["ImageStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageStrings.staticGet_instance();
    }
}


