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

    function initFields_ItemIndexDx() {
    }

    function jinit_ItemIndexDx_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ItemIndexDx();
        return this;
    }
    function staticGet_instance() {
        if (!("ItemIndexDx.instance" in ::jstatic)) {
            ::jstatic["ItemIndexDx.instance"] <- null;
            ::jstatic["ItemIndexDx.instance"] <- ::ItemIndexDx().jinit_ItemIndexDx_0();
        }
        return ::jstatic["ItemIndexDx.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["ItemIndexDx.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::ItemIndexDx.staticGet_instance();
    }
    

    function getDx_4(index, item, dx, dy) {
        return 0;
    }
}


