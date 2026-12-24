// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles

::RenderQualityStrings <- class(::JObject) {
    static jclassname = "RenderQualityStrings";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "RenderQualityStrings"];
    JOGL = null;
    DETAIL = null;
    CAMERA_BACK = null;
    CAR_GLOW = null;
    SAMPLER = null;
    LIGHT_POSITION = null;
    LIGHT_COLOR = null;
    CAMERA_POSITION = null;
    DIMENSION_SEPARATOR = null;
    BEGIN_METHOD = null;
    LINKED_PROGRAM = null;
    SHADER_LABEL = null;
    CREATE_METHOD = null;
    LINK_FAILURE = null;
    ES3_REQUIRED = null;
    LEGACY_CACHED = null;
    AUTOMATIC_METHOD = null;

    function initFields_RenderQualityStrings() {
        this.JOGL = "JOGL";
        this.DETAIL = "detail";
        this.CAMERA_BACK = "cameraBack";
        this.CAR_GLOW = "carGlow";
        this.SAMPLER = "myTexture";
        this.LIGHT_POSITION = "lightPos";
        this.LIGHT_COLOR = "lightColor";
        this.CAMERA_POSITION = "cameraPos";
        this.DIMENSION_SEPARATOR = "x";
        this.BEGIN_METHOD = "begin";
        this.LINKED_PROGRAM = " linked=true program=";
        this.SHADER_LABEL = " shader=";
        this.CREATE_METHOD = "create";
        this.LINK_FAILURE = "Failed to link ";
        this.ES3_REQUIRED = "Expected an ES 3 context, got major version ";
        this.LEGACY_CACHED = " quality=Legacy cached=true";
        this.AUTOMATIC_METHOD = "automatic";
    }
    function staticGet_INSTANCE() {
        if (::RenderQualityStrings.jclinitstate[0] != 3) {
            ::jclinit(::RenderQualityStrings);
            if (!("RenderQualityStrings.INSTANCE" in ::jstatic)) {
                ::jstatic["RenderQualityStrings.INSTANCE"] <- null;
                ::jstatic["RenderQualityStrings.INSTANCE"] <- ::RenderQualityStrings().jinit_RenderQualityStrings_0();
            }
        }
        return ::jstatic["RenderQualityStrings.INSTANCE"];
    }
    function staticSet_INSTANCE(value) {
        if (::RenderQualityStrings.jclinitstate[0] != 3) ::jclinit(::RenderQualityStrings);
        ::jstatic["RenderQualityStrings.INSTANCE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RenderQualityStrings, ["INSTANCE"]);
    }
    

    function jinit_RenderQualityStrings_0() {
        if (::RenderQualityStrings.jclinitstate[0] != 3) ::jclinit(::RenderQualityStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RenderQualityStrings();
        return this;
    }
    

    function getInstance_0() {
        return ::RenderQualityStrings.staticGet_INSTANCE();
    }
}


