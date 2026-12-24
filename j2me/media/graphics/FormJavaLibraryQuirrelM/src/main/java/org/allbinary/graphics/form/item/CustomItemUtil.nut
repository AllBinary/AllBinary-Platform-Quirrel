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
// package org.allbinary.graphics.form.item

::CustomItemUtil <- class(::JObject) {
    static jclassname = "CustomItemUtil";
    static jpackage = "org.allbinary.graphics.form.item";
    static jinterfaces = " ";
    static jclinitstate = [0, "CustomItemUtil"];
    CUSTOM_ITEM_ARRAY = null;

    function initFields_CustomItemUtil() {
        this.CUSTOM_ITEM_ARRAY = ::jnewarray(0, null);
    }

    function jinit_CustomItemUtil_0() {
        if (::CustomItemUtil.jclinitstate[0] != 3) ::jclinit(::CustomItemUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CustomItemUtil();
        return this;
    }
    function staticGet_instance() {
        if (::CustomItemUtil.jclinitstate[0] != 3) {
            ::jclinit(::CustomItemUtil);
            if (!("CustomItemUtil.instance" in ::jstatic)) {
                ::jstatic["CustomItemUtil.instance"] <- null;
                ::jstatic["CustomItemUtil.instance"] <- ::CustomItemUtil().jinit_CustomItemUtil_0();
            }
        }
        return ::jstatic["CustomItemUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::CustomItemUtil.jclinitstate[0] != 3) ::jclinit(::CustomItemUtil);
        ::jstatic["CustomItemUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CustomItemUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CustomItemUtil.staticGet_instance();
    }
}


