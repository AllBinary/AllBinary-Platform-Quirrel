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
// package org.allbinary.game.ag.ai

::ThrustAIVisitor <- class(::Visitor) {
    static jclassname = "ThrustAIVisitor";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ";
    logUtil = null;
    TRUE = null;

    function initFields_ThrustAIVisitor() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.TRUE = ::BooleanFactory.getInstance_0().TRUE;
    }
    

    function jinit_ThrustAIVisitor_0() {
        ::Visitor.jinit_Visitor_0.call(this);
        this.initFields_ThrustAIVisitor();
        return this;
    }
    

    function visit_1(anyType) {
        try {
            local basicAI = anyType;
            basicAI.processKeyAI_1(::Canvas.staticGet_UP());
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.VISIT, e);
            } else {
                throw jcaught0;
            }
        }
        return this.TRUE;
    }
}


