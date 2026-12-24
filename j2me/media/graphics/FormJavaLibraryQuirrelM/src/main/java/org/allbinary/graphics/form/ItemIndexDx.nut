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
// package org.allbinary.graphics.form

::ItemIndexDx <- class(::JObject) {
    static jclassname = "ItemIndexDx";
    static jpackage = "org.allbinary.graphics.form";
    static jinterfaces = " ";
    static jclinitstate = [0, "ItemIndexDx"];

    function initFields_ItemIndexDx() {
    }

    function jinit_ItemIndexDx_0() {
        if (::ItemIndexDx.jclinitstate[0] != 3) ::jclinit(::ItemIndexDx);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ItemIndexDx();
        return this;
    }
    function staticGet_instance() {
        if (::ItemIndexDx.jclinitstate[0] != 3) {
            ::jclinit(::ItemIndexDx);
            if (!("ItemIndexDx.instance" in ::jstatic)) {
                ::jstatic["ItemIndexDx.instance"] <- null;
                ::jstatic["ItemIndexDx.instance"] <- ::ItemIndexDx().jinit_ItemIndexDx_0();
            }
        }
        return ::jstatic["ItemIndexDx.instance"];
    }
    function staticSet_instance(value) {
        if (::ItemIndexDx.jclinitstate[0] != 3) ::jclinit(::ItemIndexDx);
        ::jstatic["ItemIndexDx.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ItemIndexDx, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ItemIndexDx.staticGet_instance();
    }
    

    function getDx_4(index, item, dx, dy) {
        return 0;
    }
}


