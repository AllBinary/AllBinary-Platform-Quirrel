// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles

// No demo is active unless the game supplies one. 
::BaseRenderQualitySource <- class(::JObject) {
    static jclassname = "BaseRenderQualitySource";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " RenderQualitySource ";

    function initFields_BaseRenderQualitySource() {
    }

    function jinit_BaseRenderQualitySource_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BaseRenderQualitySource();
        return this;
    }
    

    function scene_0() {
        return ::FrameQuality.staticGet_NONE();
    }
    

    function targetMs_0() {
        return 33;
    }
}


