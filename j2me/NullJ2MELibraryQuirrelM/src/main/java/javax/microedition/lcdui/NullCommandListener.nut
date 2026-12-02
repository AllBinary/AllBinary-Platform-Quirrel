// Generated Code Do Not Modify
// package javax.microedition.lcdui

::NullCommandListener <- class(::JObject) {
    static jclassname = "NullCommandListener";
    static jpackage = "javax.microedition.lcdui";
    static jinterfaces = " CommandListener ";

    function initFields_NullCommandListener() {
    }

    function jinit_NullCommandListener_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullCommandListener();
        return this;
    }
    function staticGet_NULL_COMMAND_LISTENER() {
        if (!("NullCommandListener.NULL_COMMAND_LISTENER" in ::jstatic)) {
            ::jstatic["NullCommandListener.NULL_COMMAND_LISTENER"] <- null;
            ::jstatic["NullCommandListener.NULL_COMMAND_LISTENER"] <- ::NullCommandListener().jinit_NullCommandListener_0();
        }
        return ::jstatic["NullCommandListener.NULL_COMMAND_LISTENER"];
    }
    function staticSet_NULL_COMMAND_LISTENER(value) {
        ::jstatic["NullCommandListener.NULL_COMMAND_LISTENER"] <- value;
        return value;
    };
    

    function commandAction_2(c, d) {
    }
}


