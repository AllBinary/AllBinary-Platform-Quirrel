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
// package org.allbinary.graphics

::ItemColorFactory <- class(::JObject) {
    static jclassname = "ItemColorFactory";
    static jpackage = "org.allbinary.graphics";
    static jinterfaces = " ";
    static jclinitstate = [0, "ItemColorFactory"];
    INVERT_PAINT = 0;
    PAINT = 0;
    TEXT_FIELD_NO_FOCUS = 0;

    function initFields_ItemColorFactory() {
        this.INVERT_PAINT = ::jint(0xFF000000);
        this.PAINT = ::jint(0xFFe07718);
        this.TEXT_FIELD_NO_FOCUS = 0x7F7F7F;
    }

    function jinit_ItemColorFactory_0() {
        if (::ItemColorFactory.jclinitstate[0] != 3) ::jclinit(::ItemColorFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ItemColorFactory();
        return this;
    }
    function staticGet_instance() {
        if (::ItemColorFactory.jclinitstate[0] != 3) {
            ::jclinit(::ItemColorFactory);
            if (!("ItemColorFactory.instance" in ::jstatic)) {
                ::jstatic["ItemColorFactory.instance"] <- null;
                ::jstatic["ItemColorFactory.instance"] <- ::ItemColorFactory().jinit_ItemColorFactory_0();
            }
        }
        return ::jstatic["ItemColorFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::ItemColorFactory.jclinitstate[0] != 3) ::jclinit(::ItemColorFactory);
        ::jstatic["ItemColorFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ItemColorFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ItemColorFactory.staticGet_instance();
    }
}


