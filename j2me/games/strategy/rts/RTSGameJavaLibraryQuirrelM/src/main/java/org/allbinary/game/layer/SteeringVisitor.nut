/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer

::SteeringVisitor <- class(::Visitor) {
    static jclassname = "SteeringVisitor";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    list = null;

    function initFields_SteeringVisitor() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }

    function jinit_SteeringVisitor_0() {
        ::Visitor.jinit_Visitor_0.call(this);
        this.initFields_SteeringVisitor();
        return this;
    }
    

    function getList_0() {
        return this.list;
    }
}


