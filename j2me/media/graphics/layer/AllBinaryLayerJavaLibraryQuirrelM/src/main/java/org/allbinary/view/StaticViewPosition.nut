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

::StaticViewPosition <- class(::ViewPosition) {
    static jclassname = "StaticViewPosition";
    static jpackage = "org.allbinary.view";
    static jinterfaces = " ";

    function initFields_StaticViewPosition() {
    }
    

    function jinit_StaticViewPosition_3(x, y, z) {
        ::ViewPosition.jinit_ViewPosition_3.call(this, x, y, z);
        this.initFields_StaticViewPosition();
        return this;
    }
    

    function getX_0() {
        return this.getRawX_0();
    }
    

    function getY_0() {
        return this.getRawY_0();
    }
    

    function getZ_0() {
        return this.getRawZ_0();
    }
}


