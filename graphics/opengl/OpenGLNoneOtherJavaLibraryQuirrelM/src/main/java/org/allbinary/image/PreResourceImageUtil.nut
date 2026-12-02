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

::PreResourceImageUtil <- class(::JObject) {
    static jclassname = "PreResourceImageUtil";
    static jpackage = "org.allbinary.image";
    static jinterfaces = " ";

    function initFields_PreResourceImageUtil() {
    }

    function jinit_PreResourceImageUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PreResourceImageUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("PreResourceImageUtil.instance" in ::jstatic)) {
            ::jstatic["PreResourceImageUtil.instance"] <- null;
            ::jstatic["PreResourceImageUtil.instance"] <- ::PreResourceImageUtil().jinit_PreResourceImageUtil_0();
        }
        return ::jstatic["PreResourceImageUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["PreResourceImageUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::PreResourceImageUtil.staticGet_instance();
    }
    

    function encapsulate_1(image) {
        return image;
    }
    

    function updateGL_2(gl, image) {
    }
    

    function update_2(graphics, image) {
    }
}


