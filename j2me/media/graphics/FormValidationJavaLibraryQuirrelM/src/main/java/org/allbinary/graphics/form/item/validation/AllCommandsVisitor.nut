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
// package org.allbinary.graphics.form.item.validation

::AllCommandsVisitor <- class(::Visitor) {
    static jclassname = "AllCommandsVisitor";
    static jpackage = "org.allbinary.graphics.form.item.validation";
    static jinterfaces = " ";

    function initFields_AllCommandsVisitor() {
    }
    

    function jinit_AllCommandsVisitor_0() {
        ::Visitor.jinit_Visitor_0.call(this);
        this.initFields_AllCommandsVisitor();
        return this;
    }
    

    function visit_1(anyType) {
        return ::BooleanFactory.getInstance_0().TRUE;
    }
}


