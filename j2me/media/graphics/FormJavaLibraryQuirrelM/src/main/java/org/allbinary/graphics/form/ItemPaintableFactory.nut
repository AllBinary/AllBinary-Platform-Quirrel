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
// package org.allbinary.graphics.form

::ItemPaintableFactory <- class(::ItemPaintable) {
    static jclassname = "ItemPaintableFactory";
    static jpackage = "org.allbinary.graphics.form";
    static jinterfaces = " ";

    function initFields_ItemPaintableFactory() {
    }

    function jinit_ItemPaintableFactory_0() {
        ::ItemPaintable.jinit_ItemPaintable_0.call(this);
        this.initFields_ItemPaintableFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("ItemPaintableFactory.instance" in ::jstatic)) {
            ::jstatic["ItemPaintableFactory.instance"] <- null;
            ::jstatic["ItemPaintableFactory.instance"] <- ::ItemPaintableFactory().jinit_ItemPaintableFactory_0();
        }
        return ::jstatic["ItemPaintableFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["ItemPaintableFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::ItemPaintableFactory.staticGet_instance();
    }
    

    function getInstanceItemPaintable_1(paintableForm) {
        return ::ItemPaintableFactory.staticGet_instance();
    }
}


