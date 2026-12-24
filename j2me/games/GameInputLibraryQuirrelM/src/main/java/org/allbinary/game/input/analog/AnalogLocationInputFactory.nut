// Generated Code Do Not Modify
// package org.allbinary.game.input.analog

::AnalogLocationInputFactory <- class(::JObject) {
    static jclassname = "AnalogLocationInputFactory";
    static jpackage = "org.allbinary.game.input.analog";
    static jinterfaces = " ";
    static jclinitstate = [0, "AnalogLocationInputFactory"];
    list = null;

    function initFields_AnalogLocationInputFactory() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_instance() {
        if (::AnalogLocationInputFactory.jclinitstate[0] != 3) {
            ::jclinit(::AnalogLocationInputFactory);
            if (!("AnalogLocationInputFactory.instance" in ::jstatic)) {
                ::jstatic["AnalogLocationInputFactory.instance"] <- null;
                ::jstatic["AnalogLocationInputFactory.instance"] <- ::AnalogLocationInputFactory().jinit_AnalogLocationInputFactory_0();
            }
        }
        return ::jstatic["AnalogLocationInputFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::AnalogLocationInputFactory.jclinitstate[0] != 3) ::jclinit(::AnalogLocationInputFactory);
        ::jstatic["AnalogLocationInputFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AnalogLocationInputFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AnalogLocationInputFactory.staticGet_instance();
    }
    

    function jinit_AnalogLocationInputFactory_0() {
        if (::AnalogLocationInputFactory.jclinitstate[0] != 3) ::jclinit(::AnalogLocationInputFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AnalogLocationInputFactory();
        return this;
    }
    

    function addPlayer_1(playerInputId) {
        local analogLocationInput = ::AnalogLocationInput.staticGet_NULL_ANALOG_LOCATION_INPUT();
        if ((playerInputId < this.list.size_0())) {
            analogLocationInput = this.list.get_1(playerInputId);
        }
        if ((analogLocationInput == ::AnalogLocationInput.staticGet_NULL_ANALOG_LOCATION_INPUT())) {
            analogLocationInput = ::AnalogLocationInput().jinit_AnalogLocationInput_1(playerInputId);
            this.list.add_1(analogLocationInput);
        }
    }
    

    function getInstanceForPlayer_1(playerInputId) {
        return this.list.get_1(playerInputId);
    }
    

    function getList_0() {
        return this.list;
    }
}


