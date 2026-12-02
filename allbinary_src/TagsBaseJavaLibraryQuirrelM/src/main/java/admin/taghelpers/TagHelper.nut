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

::TagHelper <- class(::JObject) {
    static jclassname = "TagHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperInterface ";
    commonStrings = null;

    function initFields_TagHelper() {
        this.commonStrings = ::CommonStrings.getInstance_0();
    }

    function jinit_TagHelper_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TagHelper();
        return this;
    }
}


