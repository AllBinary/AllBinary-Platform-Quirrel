// Generated Code Do Not Modify
// package org.allbinary.game.input.analog

::AnalogLocationInput <- class(::JObject) {
    static jclassname = "AnalogLocationInput";
    static jpackage = "org.allbinary.game.input.analog";
    static jinterfaces = " ";
    static jclinitstate = [0, "AnalogLocationInput"];
    playerId = 0;
    customGPoint = null;
    rz = 0;
    rightTrigger = 0;
    leftTrigger = 0;

    function initFields_AnalogLocationInput() {
        ;
        ;
        ;
        ;
        ;
    }
    function staticGet_NULL_ANALOG_LOCATION_INPUT() {
        if (::AnalogLocationInput.jclinitstate[0] != 3) {
            ::jclinit(::AnalogLocationInput);
            if (!("AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT" in ::jstatic)) {
                ::jstatic["AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT"] <- null;
                ::jstatic["AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT"] <- ::AnalogLocationInput().jinit_AnalogLocationInput_1(::jint(-1));
            }
        }
        return ::jstatic["AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT"];
    }
    function staticSet_NULL_ANALOG_LOCATION_INPUT(value) {
        if (::AnalogLocationInput.jclinitstate[0] != 3) ::jclinit(::AnalogLocationInput);
        ::jstatic["AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AnalogLocationInput, ["NULL_ANALOG_LOCATION_INPUT"]);
    }
    

    function jinit_AnalogLocationInput_1(playerId) {
        if (::AnalogLocationInput.jclinitstate[0] != 3) ::jclinit(::AnalogLocationInput);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AnalogLocationInput();
        this.playerId = playerId;
        this.customGPoint = ::CustomGPoint().jinit_CustomGPoint_3(0, 0, 0);
        return this;
    }
    

    function getPlayerId_0() {
        return this.playerId;
    }
    

    function getCustomGPoint_0() {
        return this.customGPoint;
    }
    

    function getRz_0() {
        return this.rz;
    }
    

    function setRz_1(rz) {
        this.rz = rz;
    }
    

    function getRightTrigger_0() {
        return this.rightTrigger;
    }
    

    function setRightTrigger_1(rightTrigger) {
        this.rightTrigger = rightTrigger;
    }
    

    function getLeftTrigger_0() {
        return this.leftTrigger;
    }
    

    function setLeftTrigger_1(leftTrigger) {
        this.leftTrigger = leftTrigger;
    }
}


