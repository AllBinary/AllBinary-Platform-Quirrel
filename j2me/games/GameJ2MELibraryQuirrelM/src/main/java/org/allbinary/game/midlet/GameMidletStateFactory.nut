// Generated Code Do Not Modify
// package org.allbinary.game.midlet

::GameMidletStateFactory <- class(::JObject) {
    static jclassname = "GameMidletStateFactory";
    static jpackage = "org.allbinary.game.midlet";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameMidletStateFactory"];
    logUtil = null;
    currentGameState = null;

    function initFields_GameMidletStateFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.currentGameState = ::GameStateFactory.getInstance_0().NO_GAME_STATE;
    }
    function staticGet_INSTANCE() {
        if (::GameMidletStateFactory.jclinitstate[0] != 3) {
            ::jclinit(::GameMidletStateFactory);
            if (!("GameMidletStateFactory.INSTANCE" in ::jstatic)) {
                ::jstatic["GameMidletStateFactory.INSTANCE"] <- null;
                ::jstatic["GameMidletStateFactory.INSTANCE"] <- ::GameMidletStateFactory().jinit_GameMidletStateFactory_0();
            }
        }
        return ::jstatic["GameMidletStateFactory.INSTANCE"];
    }
    function staticSet_INSTANCE(value) {
        if (::GameMidletStateFactory.jclinitstate[0] != 3) ::jclinit(::GameMidletStateFactory);
        ::jstatic["GameMidletStateFactory.INSTANCE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameMidletStateFactory, ["INSTANCE"]);
    }
    

    function jinit_GameMidletStateFactory_0() {
        if (::GameMidletStateFactory.jclinitstate[0] != 3) ::jclinit(::GameMidletStateFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameMidletStateFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::GameMidletStateFactory.staticGet_INSTANCE();
    }
    

    function getCurrentGameState_0() {
        return this.currentGameState;
    }
    

    function setCurrentGameState_1(currentGameState) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonLabels.getInstance_0().CURRENT).append_1(" GameState: ").append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", currentGameState)), "toString_0"), this, "setCurrentGameState");
        this.currentGameState = currentGameState;
    }
}


