// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature

::MultiPlayerGameFeatureFactory <- class(::JObject) {
    static jclassname = "MultiPlayerGameFeatureFactory";
    static jpackage = "org.allbinary.game.configuration.feature";
    static jinterfaces = " ";
    static jclinitstate = [0, "MultiPlayerGameFeatureFactory"];

    function initFields_MultiPlayerGameFeatureFactory() {
    }
    function staticGet_instance() {
        if (::MultiPlayerGameFeatureFactory.jclinitstate[0] != 3) {
            ::jclinit(::MultiPlayerGameFeatureFactory);
            if (!("MultiPlayerGameFeatureFactory.instance" in ::jstatic)) {
                ::jstatic["MultiPlayerGameFeatureFactory.instance"] <- null;
                ::jstatic["MultiPlayerGameFeatureFactory.instance"] <- ::MultiPlayerGameFeatureFactory().jinit_MultiPlayerGameFeatureFactory_0();
            }
        }
        return ::jstatic["MultiPlayerGameFeatureFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::MultiPlayerGameFeatureFactory.jclinitstate[0] != 3) ::jclinit(::MultiPlayerGameFeatureFactory);
        ::jstatic["MultiPlayerGameFeatureFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MultiPlayerGameFeatureFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::MultiPlayerGameFeatureFactory.staticGet_instance();
    }
    

    function jinit_MultiPlayerGameFeatureFactory_0() {
        if (::MultiPlayerGameFeatureFactory.jclinitstate[0] != 3) ::jclinit(::MultiPlayerGameFeatureFactory);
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


