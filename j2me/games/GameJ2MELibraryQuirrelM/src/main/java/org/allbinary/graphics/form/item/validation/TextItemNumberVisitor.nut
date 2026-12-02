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

::TextItemNumberVisitor <- class(::Visitor) {
    static jclassname = "TextItemNumberVisitor";
    static jpackage = "org.allbinary.graphics.form.item.validation";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_TextItemNumberVisitor() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_TextItemNumberVisitor_0() {
        ::Visitor.jinit_Visitor_0.call(this);
        this.initFields_TextItemNumberVisitor();
        return this;
    }
    

    function visit_1(anyType) {
        local value = anyType;
        if ((::jcall(value, "length_0") < 2)) {
            local stringValidationUtil = ::StringValidationUtil.getInstance_0();
            if (stringValidationUtil.isNumber_1(value)) {
                return ::BooleanFactory.getInstance_0().TRUE;
            } else {
                try {
                    ::TextNotificationUtil.getInstance_0().fireError_1("Numbers Only");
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
                return ::BooleanFactory.getInstance_0().FALSE;
            }
        } else {
            return ::BooleanFactory.getInstance_0().FALSE;
        }
    }
}


