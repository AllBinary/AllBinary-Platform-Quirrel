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

::ItemIndexPaintable <- class(::JObject) {
    static jclassname = "ItemIndexPaintable";
    static jpackage = "org.allbinary.graphics.form";
    static jinterfaces = " ";
    static jclinitstate = [0, "ItemIndexPaintable"];

    function initFields_ItemIndexPaintable() {
    }

    function jinit_ItemIndexPaintable_0() {
        if (::ItemIndexPaintable.jclinitstate[0] != 3) ::jclinit(::ItemIndexPaintable);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ItemIndexPaintable();
        return this;
    }
    function staticGet_instance() {
        if (::ItemIndexPaintable.jclinitstate[0] != 3) {
            ::jclinit(::ItemIndexPaintable);
            if (!("ItemIndexPaintable.instance" in ::jstatic)) {
                ::jstatic["ItemIndexPaintable.instance"] <- null;
                ::jstatic["ItemIndexPaintable.instance"] <- ::ItemIndexPaintable().jinit_ItemIndexPaintable_0();
            }
        }
        return ::jstatic["ItemIndexPaintable.instance"];
    }
    function staticSet_instance(value) {
        if (::ItemIndexPaintable.jclinitstate[0] != 3) ::jclinit(::ItemIndexPaintable);
        ::jstatic["ItemIndexPaintable.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ItemIndexPaintable, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ItemIndexPaintable.staticGet_instance();
    }
    

    function paint_5(graphics, index, item, dx, dy) {
        return 0;
    }
}


