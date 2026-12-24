// Generated Code Do Not Modify
// package javax.microedition.lcdui

::NullCommandListener <- class(::JObject) {
    static jclassname = "NullCommandListener";
    static jpackage = "javax.microedition.lcdui";
    static jinterfaces = " CommandListener ";
    static jclinitstate = [0, "NullCommandListener"];

    function initFields_NullCommandListener() {
    }

    function jinit_NullCommandListener_0() {
        if (::NullCommandListener.jclinitstate[0] != 3) ::jclinit(::NullCommandListener);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullCommandListener();
        return this;
    }
    function staticGet_NULL_COMMAND_LISTENER() {
        if (::NullCommandListener.jclinitstate[0] != 3) {
            ::jclinit(::NullCommandListener);
            if (!("NullCommandListener.NULL_COMMAND_LISTENER" in ::jstatic)) {
                ::jstatic["NullCommandListener.NULL_COMMAND_LISTENER"] <- null;
                ::jstatic["NullCommandListener.NULL_COMMAND_LISTENER"] <- ::NullCommandListener().jinit_NullCommandListener_0();
            }
        }
        return ::jstatic["NullCommandListener.NULL_COMMAND_LISTENER"];
    }
    function staticSet_NULL_COMMAND_LISTENER(value) {
        if (::NullCommandListener.jclinitstate[0] != 3) ::jclinit(::NullCommandListener);
        ::jstatic["NullCommandListener.NULL_COMMAND_LISTENER"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullCommandListener, ["NULL_COMMAND_LISTENER"]);
    }
    

    function commandAction_2(c, d) {
    }
}


