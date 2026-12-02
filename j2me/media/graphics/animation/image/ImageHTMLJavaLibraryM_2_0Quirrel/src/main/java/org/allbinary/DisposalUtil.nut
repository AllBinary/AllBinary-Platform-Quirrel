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
// package org.allbinary

::DisposalUtil <- class(::JObject) {
    static jclassname = "DisposalUtil";
    static jpackage = "org.allbinary";
    static jinterfaces = " ";

    function initFields_DisposalUtil() {
    }

    function jinit_DisposalUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DisposalUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("DisposalUtil.instance" in ::jstatic)) {
            ::jstatic["DisposalUtil.instance"] <- null;
            ::jstatic["DisposalUtil.instance"] <- ::DisposalUtil().jinit_DisposalUtil_0();
        }
        return ::jstatic["DisposalUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["DisposalUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::DisposalUtil.staticGet_instance();
    }
    

    function disposeImage_1(image) {
    }
    

    function disposeResource_1(resource) {
        if (!resource.isDisposed_0()) {
            resource.dispose_0();
        }
    }
}


