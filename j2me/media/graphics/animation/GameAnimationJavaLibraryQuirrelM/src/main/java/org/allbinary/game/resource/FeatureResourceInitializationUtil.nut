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
// package org.allbinary.game.resource

::FeatureResourceInitializationUtil <- class(::JObject) {
    static jclassname = "FeatureResourceInitializationUtil";
    static jpackage = "org.allbinary.game.resource";
    static jinterfaces = " ";
    static jclinitstate = [0, "FeatureResourceInitializationUtil"];
    logUtil = null;

    function initFields_FeatureResourceInitializationUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_FeatureResourceInitializationUtil_0() {
        if (::FeatureResourceInitializationUtil.jclinitstate[0] != 3) ::jclinit(::FeatureResourceInitializationUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FeatureResourceInitializationUtil();
        return this;
    }
    function staticGet_instance() {
        if (::FeatureResourceInitializationUtil.jclinitstate[0] != 3) {
            ::jclinit(::FeatureResourceInitializationUtil);
            if (!("FeatureResourceInitializationUtil.instance" in ::jstatic)) {
                ::jstatic["FeatureResourceInitializationUtil.instance"] <- null;
                ::jstatic["FeatureResourceInitializationUtil.instance"] <- ::FeatureResourceInitializationUtil().jinit_FeatureResourceInitializationUtil_0();
            }
        }
        return ::jstatic["FeatureResourceInitializationUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::FeatureResourceInitializationUtil.jclinitstate[0] != 3) ::jclinit(::FeatureResourceInitializationUtil);
        ::jstatic["FeatureResourceInitializationUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FeatureResourceInitializationUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::FeatureResourceInitializationUtil.staticGet_instance();
    }
    

    function init_1(level) {
        local commonStrings = ::CommonStrings.getInstance_0();
        this.logUtil.putF_3(commonStrings.START, this, commonStrings.INIT);
        local featuredResourceFactory = ::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0();
        featuredResourceFactory.init_1(level);
        ::FeaturedResourceRelativeRelationshipFactory.getInstance_0().init_1(level);
    }
}


