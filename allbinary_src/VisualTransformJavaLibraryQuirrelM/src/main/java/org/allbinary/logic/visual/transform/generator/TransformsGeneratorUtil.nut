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
// package org.allbinary.logic.visual.transform.generator

::TransformsGeneratorUtil <- class(::JObject) {
    static jclassname = "TransformsGeneratorUtil";
    static jpackage = "org.allbinary.logic.visual.transform.generator";
    static jinterfaces = " ";
    static jclinitstate = [0, "TransformsGeneratorUtil"];
    logUtil = null;

    function initFields_TransformsGeneratorUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::TransformsGeneratorUtil.jclinitstate[0] != 3) {
            ::jclinit(::TransformsGeneratorUtil);
            if (!("TransformsGeneratorUtil.instance" in ::jstatic)) {
                ::jstatic["TransformsGeneratorUtil.instance"] <- null;
                ::jstatic["TransformsGeneratorUtil.instance"] <- ::TransformsGeneratorUtil().jinit_TransformsGeneratorUtil_0();
            }
        }
        return ::jstatic["TransformsGeneratorUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::TransformsGeneratorUtil.jclinitstate[0] != 3) ::jclinit(::TransformsGeneratorUtil);
        ::jstatic["TransformsGeneratorUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TransformsGeneratorUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TransformsGeneratorUtil.staticGet_instance();
    }
    

    function jinit_TransformsGeneratorUtil_0() {
        if (::TransformsGeneratorUtil.jclinitstate[0] != 3) ::jclinit(::TransformsGeneratorUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformsGeneratorUtil();
        return this;
    }
    

    function generateComponentsFromObjectConfig_3(abeClientInformation, transformInfoInterface, group) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Started Group: " + group), this, "generateComponentsFromObjectConfig(2)");
        }
        local transformInfoObjectConfigInterface = transformInfoInterface.getObjectConfigInterface_0();
        local result = this.generateComponentsFromObjectConfig_4(abeClientInformation, transformInfoObjectConfigInterface, transformInfoInterface, group);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("End Group: " + group), this, "generateComponentsFromObjectConfig(2)");
        }
        return result;
    }
    

    function generateComponentsFromObjectConfig_4(abeClientInformation, transformInfoObjectConfigInterface, transformInfoInterface, group) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Started Group: " + group), this, "generateComponentsFromObjectConfig()");
        }
        local transformInfoObjectConfigComponentVector = transformInfoObjectConfigInterface.getTransformsGroup_1(group);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Processing ");
            stringBuffer.appendint_1(transformInfoObjectConfigComponentVector.size_0());
            stringBuffer.append_1(" Components Group: ");
            stringBuffer.append_1(group);
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "generateComponentsFromObjectConfig()");
        }
        if ((transformInfoObjectConfigComponentVector.size_0() < 1)) {
            throw ::Exception().jinit_Exception_1("No Pages Generated For Template.");
        }
        local size = transformInfoObjectConfigComponentVector.size_0();
        for (local index = 0; (index < size); index++) {
            local transformInfoObjectConfigComponent = transformInfoObjectConfigComponentVector.get_1(index);
            ::TransformGeneratorUtil.getInstance_0().generate_3(abeClientInformation, transformInfoObjectConfigComponent, transformInfoInterface);
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Done Group: " + group), this, "generateComponentsFromObjectConfig()");
        }
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("<!-- Generated all template views successfully for View: ");
        stringBuffer.append_1(::jcall(transformInfoInterface, "getName_0"));
        stringBuffer.append_1("-->");
        return ::jcall(stringBuffer, "toString_0");
    }
}


