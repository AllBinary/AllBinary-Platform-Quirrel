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
// package org.allbinary.bounds.event

::BoundsChangeEvent <- class(::AllBinaryEventObject) {
    static jclassname = "BoundsChangeEvent";
    static jpackage = "org.allbinary.bounds.event";
    static jinterfaces = " ";

    function initFields_BoundsChangeEvent() {
    }
    

    function jinit_BoundsChangeEvent_1(rectangle) {
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, rectangle);
        this.initFields_BoundsChangeEvent();
        return this;
    }
    

    function getRectangle_0() {
        return this.getSource_0();
    }
}


