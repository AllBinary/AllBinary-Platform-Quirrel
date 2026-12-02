// Generated Code Do Not Modify
// package org.allbinary.game.input

::PlatformKeyFactory <- class(::JObject) {
    static jclassname = "PlatformKeyFactory";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    androidKeyFactory = null;

    function initFields_PlatformKeyFactory() {
        this.androidKeyFactory = ::ActivityFractureControllerUtilFactory.getInstance_0();
    }

    function jinit_PlatformKeyFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PlatformKeyFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("PlatformKeyFactory.instance" in ::jstatic)) {
            ::jstatic["PlatformKeyFactory.instance"] <- null;
            ::jstatic["PlatformKeyFactory.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
        }
        return ::jstatic["PlatformKeyFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["PlatformKeyFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        if ((::PlatformKeyFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::PlatformKeyFactory.staticSet_instance(::PlatformKeyFactory().jinit_PlatformKeyFactory_0());
        }
        return ::PlatformKeyFactory.staticGet_instance();
    }
    

    function getString_1(keyCode) {
        return ::AndroidGameKey.getString_1(keyCode);
    }
    

    function isSubmission_1(input) {
        return this.androidKeyFactory.isSubmission_1(input);
    }
    

    function isDelete_1(input) {
        return this.androidKeyFactory.isDelete_1(input);
    }
    

    function isBackSpace_1(input) {
        return this.androidKeyFactory.isBackSpace_1(input);
    }
    

    function isLeft_1(input) {
        return this.androidKeyFactory.isLeft_1(input);
    }
    

    function isRight_1(input) {
        return this.androidKeyFactory.isRight_1(input);
    }
    

    function isUp_1(input) {
        return this.androidKeyFactory.isUp_1(input);
    }
    

    function isDown_1(input) {
        return this.androidKeyFactory.isDown_1(input);
    }
    

    function isEnter_1(input) {
        return this.androidKeyFactory.isEnter_1(input);
    }
}


