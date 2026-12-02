// Generated Code Do Not Modify
// package org.allbinary.game.input

::ActivityFractureControllerUtilFactory <- class(::JObject) {
    static jclassname = "ActivityFractureControllerUtilFactory";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";

    function initFields_ActivityFractureControllerUtilFactory() {
    }

    function jinit_ActivityFractureControllerUtilFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ActivityFractureControllerUtilFactory();
        return this;
    }
    

    function getInstance_0() {
        local SDK_VERSION = ::AndroidInfoFactory.getInstance_0().getVersion_0();
        if ((SDK_VERSION <= 8)) {
            return ::AndroidAPI1KeyFactory.getInstance_0();
        } else if ((SDK_VERSION <= 11)) {
            return ::AndroidAPI9KeyFactory.getInstance_0();
        } else {
            return ::AndroidAPI12KeyFactory.getAPI12Instance_0();
        }
    }
}


