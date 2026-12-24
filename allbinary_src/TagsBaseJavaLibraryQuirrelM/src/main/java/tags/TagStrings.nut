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
// package tags

::TagStrings <- class(::JObject) {
    static jclassname = "TagStrings";
    static jpackage = "tags";
    static jinterfaces = " ";
    static jclinitstate = [0, "TagStrings"];
    DO_START_TAG = null;

    function initFields_TagStrings() {
        this.DO_START_TAG = "doStartTag";
    }

    function jinit_TagStrings_0() {
        if (::TagStrings.jclinitstate[0] != 3) ::jclinit(::TagStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TagStrings();
        return this;
    }
    function staticGet_instance() {
        if (::TagStrings.jclinitstate[0] != 3) {
            ::jclinit(::TagStrings);
            if (!("TagStrings.instance" in ::jstatic)) {
                ::jstatic["TagStrings.instance"] <- null;
                ::jstatic["TagStrings.instance"] <- ::TagStrings().jinit_TagStrings_0();
            }
        }
        return ::jstatic["TagStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::TagStrings.jclinitstate[0] != 3) ::jclinit(::TagStrings);
        ::jstatic["TagStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TagStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TagStrings.staticGet_instance();
    }
}


