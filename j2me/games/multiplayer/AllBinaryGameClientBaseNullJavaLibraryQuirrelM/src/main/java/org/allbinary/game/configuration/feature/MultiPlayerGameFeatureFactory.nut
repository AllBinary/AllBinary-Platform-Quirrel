// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature

::MultiPlayerGameFeatureFactory <- class(::JObject) {
    static jclassname = "MultiPlayerGameFeatureFactory";
    static jpackage = "org.allbinary.game.configuration.feature";
    static jinterfaces = " ";

    function initFields_MultiPlayerGameFeatureFactory() {
    }
    function staticGet_instance() {
        if (!("MultiPlayerGameFeatureFactory.instance" in ::jstatic)) {
            ::jstatic["MultiPlayerGameFeatureFactory.instance"] <- null;
            ::jstatic["MultiPlayerGameFeatureFactory.instance"] <- ::MultiPlayerGameFeatureFactory().jinit_MultiPlayerGameFeatureFactory_0();
        }
        return ::jstatic["MultiPlayerGameFeatureFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["MultiPlayerGameFeatureFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::MultiPlayerGameFeatureFactory.staticGet_instance();
    }
    

    function jinit_MultiPlayerGameFeatureFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MultiPlayerGameFeatureFactory();
        return this;
    }
    

    function addCommands_1(anyType) {
        local gameCommandsFactory = ::GameCommandsFactory.getInstance_0();
        local canvas = anyType;
        canvas.addCommand_1(gameCommandsFactory.QUIT_COMMAND);
    }
}


