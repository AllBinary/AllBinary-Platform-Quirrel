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
// package org.allbinary.view

::ViewPositionBase <- class(::GPoint) {
    static jclassname = "ViewPositionBase";
    static jpackage = "org.allbinary.view";
    static jinterfaces = " ";
    static jclinitstate = [0, "ViewPositionBase"];

    function initFields_ViewPositionBase() {
    }
    function staticGet_NULL_VIEW_POSITION() {
        if (::ViewPositionBase.jclinitstate[0] != 3) {
            ::jclinit(::ViewPositionBase);
            if (!("ViewPositionBase.NULL_VIEW_POSITION" in ::jstatic)) {
                ::jstatic["ViewPositionBase.NULL_VIEW_POSITION"] <- null;
                ::jstatic["ViewPositionBase.NULL_VIEW_POSITION"] <- ::ViewPositionBase().jinit_ViewPositionBase_3(0, 0, 0);
            }
        }
        return ::jstatic["ViewPositionBase.NULL_VIEW_POSITION"];
    }
    function staticSet_NULL_VIEW_POSITION(value) {
        if (::ViewPositionBase.jclinitstate[0] != 3) ::jclinit(::ViewPositionBase);
        ::jstatic["ViewPositionBase.NULL_VIEW_POSITION"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ViewPositionBase, ["NULL_VIEW_POSITION"]);
    }
    

    function jinit_ViewPositionBase_3(x, y, z) {
        if (::ViewPositionBase.jclinitstate[0] != 3) ::jclinit(::ViewPositionBase);
        ::GPoint.jinit_GPoint_3.call(this, x, y, z);
        this.initFields_ViewPositionBase();
        return this;
    }
    

    function getX2_0() {
        return this.getX_0();
    }
    

    function getY2_0() {
        return this.getY_0();
    }
    

    function getZ2_0() {
        return this.getZ_0();
    }
    

    function setAllbinaryLayer_1(allbinaryLayer) {
    }
}


