/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package admin.taghelpers

::TagHelperFactory <- class(::JObject) {
    static jclassname = "TagHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";
    commonStrings = null;

    function initFields_TagHelperFactory() {
        this.commonStrings = ::CommonStrings.getInstance_0();
    }

    function jinit_TagHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TagHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


