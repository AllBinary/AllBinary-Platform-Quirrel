// Generated Code Do Not Modify
// package org.allbinary.business.advertisement

::GameAdStateFactory <- class(::JObject) {
    static jclassname = "GameAdStateFactory";
    static jpackage = "org.allbinary.business.advertisement";
    static jinterfaces = " GameAdStateFactoryInterface ";
    gameAdStateArray = null;
    gameAdState = null;

    function initFields_GameAdStateFactory() {
        this.gameAdStateArray = [::GameAdState().jinit_GameAdState_1(::AppNameLicensingAdConfiguration().jinit_AppNameLicensingAdConfiguration_0())];
        this.gameAdState = this.gameAdStateArray[0];
    }

    function jinit_GameAdStateFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameAdStateFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("GameAdStateFactory.instance" in ::jstatic)) {
            ::jstatic["GameAdStateFactory.instance"] <- null;
            ::jstatic["GameAdStateFactory.instance"] <- ::GameAdStateFactory().jinit_GameAdStateFactory_0();
        }
        return ::jstatic["GameAdStateFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["GameAdStateFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::GameAdStateFactory.staticGet_instance();
    }
    

    function getCurrentInstance_0() {
        return this.gameAdState;
    }
    

    function getInstanceForApp_1(softwareInformation) {
        this.gameAdState = this.gameAdStateArray[0];
        return this.gameAdStateArray[0];
    }
    

    function isEnabled_0() {
        return false;
    }
}


