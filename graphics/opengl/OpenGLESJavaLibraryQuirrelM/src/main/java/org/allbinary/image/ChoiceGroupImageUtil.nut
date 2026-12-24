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
// package org.allbinary.image

::ChoiceGroupImageUtil <- class(::JObject) {
    static jclassname = "ChoiceGroupImageUtil";
    static jpackage = "org.allbinary.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ChoiceGroupImageUtil"];

    function initFields_ChoiceGroupImageUtil() {
    }

    function jinit_ChoiceGroupImageUtil_0() {
        if (::ChoiceGroupImageUtil.jclinitstate[0] != 3) ::jclinit(::ChoiceGroupImageUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ChoiceGroupImageUtil();
        return this;
    }
    function staticGet_instance() {
        if (::ChoiceGroupImageUtil.jclinitstate[0] != 3) {
            ::jclinit(::ChoiceGroupImageUtil);
            if (!("ChoiceGroupImageUtil.instance" in ::jstatic)) {
                ::jstatic["ChoiceGroupImageUtil.instance"] <- null;
                ::jstatic["ChoiceGroupImageUtil.instance"] <- ::ChoiceGroupImageUtil().jinit_ChoiceGroupImageUtil_0();
            }
        }
        return ::jstatic["ChoiceGroupImageUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ChoiceGroupImageUtil.jclinitstate[0] != 3) ::jclinit(::ChoiceGroupImageUtil);
        ::jstatic["ChoiceGroupImageUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ChoiceGroupImageUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ChoiceGroupImageUtil.staticGet_instance();
    }
    

    function init_0() {
        local features = ::Features.getInstance_0();
        local choiceGroupFactory = ::ChoiceGroupImageFactory.getInstance_0();
        local imageArray = choiceGroupFactory.getImageArray_0();
        if (features.isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL)) {
            local preResourceImageUtil = ::PreResourceImageUtil.getInstance_0();
            local size = imageArray.len();
            for (local index = 0; (index < size); index++) {
                imageArray[index] = preResourceImageUtil.encapsulate_1(imageArray[index]);
            }
            choiceGroupFactory.init_1(imageArray);
        }
    }
    

    // jquirrel overload: GL
    function update_1_jo1(gl) {
        local features = ::Features.getInstance_0();
        local choiceGroupFactory = ::ChoiceGroupImageFactory.getInstance_0();
        local imageArray = choiceGroupFactory.getImageArray_0();
        if (features.isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL)) {
            local preResourceImageUtil = ::PreResourceImageUtil.getInstance_0();
            local size = imageArray.len();
            for (local index = 0; (index < size); index++) {
                preResourceImageUtil.updateGL_2(gl, imageArray[index]);
            }
        }
        choiceGroupFactory.init_1(imageArray);
    }
    

    // jquirrel overload: Graphics
    function update_1_jo2(graphics) {
        local features = ::Features.getInstance_0();
        local choiceGroupFactory = ::ChoiceGroupImageFactory.getInstance_0();
        local imageArray = choiceGroupFactory.getImageArray_0();
        if (features.isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL)) {
            local preResourceImageUtil = ::PreResourceImageUtil.getInstance_0();
            local size = imageArray.len();
            for (local index = 0; (index < size); index++) {
                preResourceImageUtil.update_2(graphics, imageArray[index]);
            }
        }
        choiceGroupFactory.init_1(imageArray);
    }

    // Quirrel: Java overloads of update_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function update_1(jarg0) {
        if (::jquirreloverload([jarg0], "GL")) return this.update_1_jo1(jarg0);
        return this.update_1_jo2(jarg0);
    }
}


