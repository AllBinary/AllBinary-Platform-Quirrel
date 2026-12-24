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

::FormTypeFactory <- class(::JObject) {
    static jclassname = "FormTypeFactory";
    static jpackage = "org.allbinary.graphics.form";
    static jinterfaces = " ";
    static jclinitstate = [0, "FormTypeFactory"];
    UNK = null;
    NULL_FORM_TYPE = null;
    TEMP_HORIZONTAL_FORM = null;
    HORIZONTAL_FORM = null;
    VERTICAL_CENTER_FORM = null;

    function initFields_FormTypeFactory() {
        this.UNK = "Unknown FormType";
        this.NULL_FORM_TYPE = ::FormType().jinit_FormType_1(::StringUtil.getInstance_0().NULL_STRING);
        this.TEMP_HORIZONTAL_FORM = ::FormType().jinit_FormType_1("TempHorizontal");
        this.HORIZONTAL_FORM = ::FormType().jinit_FormType_1("Horizontal");
        this.VERTICAL_CENTER_FORM = ::FormType().jinit_FormType_1("Vertical");
    }

    function jinit_FormTypeFactory_0() {
        if (::FormTypeFactory.jclinitstate[0] != 3) ::jclinit(::FormTypeFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FormTypeFactory();
        return this;
    }
    function staticGet_instance() {
        if (::FormTypeFactory.jclinitstate[0] != 3) {
            ::jclinit(::FormTypeFactory);
            if (!("FormTypeFactory.instance" in ::jstatic)) {
                ::jstatic["FormTypeFactory.instance"] <- null;
                ::jstatic["FormTypeFactory.instance"] <- ::FormTypeFactory().jinit_FormTypeFactory_0();
            }
        }
        return ::jstatic["FormTypeFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::FormTypeFactory.jclinitstate[0] != 3) ::jclinit(::FormTypeFactory);
        ::jstatic["FormTypeFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FormTypeFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::FormTypeFactory.staticGet_instance();
    }
    

    function getFormType_0() {
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        local formType = null;
        if (displayInfo.isPortrait_0()) {
            formType = this.VERTICAL_CENTER_FORM;
        } else {
            formType = this.HORIZONTAL_FORM;
        }
        return formType;
    }
}


