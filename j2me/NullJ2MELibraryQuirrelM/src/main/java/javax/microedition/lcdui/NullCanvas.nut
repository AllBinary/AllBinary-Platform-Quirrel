// Generated Code Do Not Modify
// package javax.microedition.lcdui

::NullCanvas <- class(::Canvas) {
    static jclassname = "NullCanvas";
    static jpackage = "javax.microedition.lcdui";
    static jinterfaces = " ";
    static jclinitstate = [0, "NullCanvas"];

    function initFields_NullCanvas() {
    }
    function staticGet_NULL_CANVAS() {
        if (::NullCanvas.jclinitstate[0] != 3) {
            ::jclinit(::NullCanvas);
            if (!("NullCanvas.NULL_CANVAS" in ::jstatic)) {
                ::jstatic["NullCanvas.NULL_CANVAS"] <- null;
                ::jstatic["NullCanvas.NULL_CANVAS"] <- ::NullCanvas().jinit_NullCanvas_0();
            }
        }
        return ::jstatic["NullCanvas.NULL_CANVAS"];
    }
    function staticSet_NULL_CANVAS(value) {
        if (::NullCanvas.jclinitstate[0] != 3) ::jclinit(::NullCanvas);
        ::jstatic["NullCanvas.NULL_CANVAS"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullCanvas, ["NULL_CANVAS"]);
    }
    

    function jinit_NullCanvas_0() {
        if (::NullCanvas.jclinitstate[0] != 3) ::jclinit(::NullCanvas);
        ::Canvas.jinit_Canvas_0.call(this);
        this.initFields_NullCanvas();
        return this;
    }
    

    function setFullScreenMode_1(mode) {
    }
    

    function sizeChanged_2(w, h) {
    }
    

    function getCommandStack_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function isCommand_1(command) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function addCommand_1(command) {
    }
    

    function removeCommand_1(command) {
    }
    

    function removeAllCommands_0() {
    }
    

    function setCommandListener_1(l) {
    }
    

    function getCustomCommandListener_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function isPaused_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function removePauseCommand_0() {
    }
    

    function pause_0() {
    }
    

    function unPause_0() {
    }
    

    function process_0() {
    }
    

    function paint_1(graphics) {
    }
    

    function destroy_0() {
    }
    

    function setPaused_1(isPaused) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function pointerDragged_2(x, y) {
    }
    

    function pointerPressed_2(x, y) {
    }
    

    function pointerReleased_2(x, y) {
    }
}


