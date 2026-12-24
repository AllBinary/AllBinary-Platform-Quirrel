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
// package org.allbinary.canvas

::FullScreenUtil <- class(::JObject) {
    static jclassname = "FullScreenUtil";
    static jpackage = "org.allbinary.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "FullScreenUtil"];

    function initFields_FullScreenUtil() {
    }

    function jinit_FullScreenUtil_0() {
        if (::FullScreenUtil.jclinitstate[0] != 3) ::jclinit(::FullScreenUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FullScreenUtil();
        return this;
    }
    function staticGet_instance() {
        if (::FullScreenUtil.jclinitstate[0] != 3) {
            ::jclinit(::FullScreenUtil);
            if (!("FullScreenUtil.instance" in ::jstatic)) {
                ::jstatic["FullScreenUtil.instance"] <- null;
                ::jstatic["FullScreenUtil.instance"] <- ::FullScreenUtil().jinit_FullScreenUtil_0();
            }
        }
        return ::jstatic["FullScreenUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::FullScreenUtil.jclinitstate[0] != 3) ::jclinit(::FullScreenUtil);
        ::jstatic["FullScreenUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FullScreenUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::FullScreenUtil.staticGet_instance();
    }
    

    function initOnRun_2(fullScreenInterface, commandListener) {
        (fullScreenInterface).waitOnNotify_1(0);
        if ((commandListener != null)) {
            this.init_1(fullScreenInterface);
        }
    }
    

    function init_1(fullScreenInterface) {
        local mainFeatureFactory = ::MainFeatureFactory.getInstance_0();
        local features = ::Features.getInstance_0();
        if (features.isFeature_1(mainFeatureFactory.FULL_SCREEN)) {
            fullScreenInterface.setFullScreenMode_1(true);
        } else {
            fullScreenInterface.setFullScreenMode_1(false);
        }
    }
    

    function isScreenChange_1(isFullScreen) {
        local mainFeatureFactory = ::MainFeatureFactory.getInstance_0();
        local features = ::Features.getInstance_0();
        if ((features.isFeature_1(mainFeatureFactory.FULL_SCREEN) != isFullScreen)) {
            return true;
        }
        return false;
    }
    

    function isScreenChangeCanvas_1(fullScreenInterface) {
        return this.isScreenChange_1(fullScreenInterface.isFullScreenMode_0());
    }
}


