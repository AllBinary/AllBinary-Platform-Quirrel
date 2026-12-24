// Generated Code Do Not Modify
// package org.allbinary.game

::BasicGameInfoFactory <- class(::JObject) {
    static jclassname = "BasicGameInfoFactory";
    static jpackage = "org.allbinary.game";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicGameInfoFactory"];
    currentReleaseIndex = 0;
    currentDestroyIndex = 0;
    total = 0;

    function initFields_BasicGameInfoFactory() {
        ;
        ;
        ;
    }
    function staticGet_SINGLETON() {
        if (::BasicGameInfoFactory.jclinitstate[0] != 3) {
            ::jclinit(::BasicGameInfoFactory);
            if (!("BasicGameInfoFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["BasicGameInfoFactory.SINGLETON"] <- null;
                ::jstatic["BasicGameInfoFactory.SINGLETON"] <- ::BasicGameInfoFactory().jinit_BasicGameInfoFactory_0();
            }
        }
        return ::jstatic["BasicGameInfoFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::BasicGameInfoFactory.jclinitstate[0] != 3) ::jclinit(::BasicGameInfoFactory);
        ::jstatic["BasicGameInfoFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicGameInfoFactory, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::BasicGameInfoFactory.staticGet_SINGLETON();
    }
    

    function jinit_BasicGameInfoFactory_0() {
        if (::BasicGameInfoFactory.jclinitstate[0] != 3) ::jclinit(::BasicGameInfoFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicGameInfoFactory();
        return this;
    }
    

    function init_1(total) {
        this.currentReleaseIndex = 0;
        this.currentDestroyIndex = 0;
        this.total = total;
    }
    

    function isPeaked_0() {
        if ((this.currentDestroyIndex >= this.total)) {
            return true;
        } else {
            return false;
        }
    }
    

    function howManyLeft_0() {
        return ::jint(this.total - this.currentDestroyIndex);
    }
}


