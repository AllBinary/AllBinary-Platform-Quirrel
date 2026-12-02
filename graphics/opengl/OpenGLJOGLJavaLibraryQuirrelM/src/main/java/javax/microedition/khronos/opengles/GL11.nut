// Generated Code Do Not Modify
// package javax.microedition.khronos.opengles

::GL11 <- class(::JObject) {
    static jclassname = "GL11";
    static jpackage = "javax.microedition.khronos.opengles";
    static jinterfaces = " GL10 ";

    function jinit_GL11_0() {
        ::JObject.jinit_JObject_0.call(this);
        return this;
    }
    function staticGet_GL_ACTIVE_TEXTURE() {
        if (!("GL11.GL_ACTIVE_TEXTURE" in ::jstatic)) {
            ::jstatic["GL11.GL_ACTIVE_TEXTURE"] <- 0;
            ::jstatic["GL11.GL_ACTIVE_TEXTURE"] <- 34016;
        }
        return ::jstatic["GL11.GL_ACTIVE_TEXTURE"];
    }
    function staticSet_GL_ACTIVE_TEXTURE(value) {
        ::jstatic["GL11.GL_ACTIVE_TEXTURE"] <- value;
        return value;
    };
    function staticGet_GL_ADD_SIGNED() {
        if (!("GL11.GL_ADD_SIGNED" in ::jstatic)) {
            ::jstatic["GL11.GL_ADD_SIGNED"] <- 0;
            ::jstatic["GL11.GL_ADD_SIGNED"] <- 34164;
        }
        return ::jstatic["GL11.GL_ADD_SIGNED"];
    }
    function staticSet_GL_ADD_SIGNED(value) {
        ::jstatic["GL11.GL_ADD_SIGNED"] <- value;
        return value;
    };
    function staticGet_GL_ALPHA_SCALE() {
        if (!("GL11.GL_ALPHA_SCALE" in ::jstatic)) {
            ::jstatic["GL11.GL_ALPHA_SCALE"] <- 0;
            ::jstatic["GL11.GL_ALPHA_SCALE"] <- 3356;
        }
        return ::jstatic["GL11.GL_ALPHA_SCALE"];
    }
    function staticSet_GL_ALPHA_SCALE(value) {
        ::jstatic["GL11.GL_ALPHA_SCALE"] <- value;
        return value;
    };
    function staticGet_GL_ALPHA_TEST_FUNC() {
        if (!("GL11.GL_ALPHA_TEST_FUNC" in ::jstatic)) {
            ::jstatic["GL11.GL_ALPHA_TEST_FUNC"] <- 0;
            ::jstatic["GL11.GL_ALPHA_TEST_FUNC"] <- 3009;
        }
        return ::jstatic["GL11.GL_ALPHA_TEST_FUNC"];
    }
    function staticSet_GL_ALPHA_TEST_FUNC(value) {
        ::jstatic["GL11.GL_ALPHA_TEST_FUNC"] <- value;
        return value;
    };
    function staticGet_GL_ALPHA_TEST_REF() {
        if (!("GL11.GL_ALPHA_TEST_REF" in ::jstatic)) {
            ::jstatic["GL11.GL_ALPHA_TEST_REF"] <- 0;
            ::jstatic["GL11.GL_ALPHA_TEST_REF"] <- 3010;
        }
        return ::jstatic["GL11.GL_ALPHA_TEST_REF"];
    }
    function staticSet_GL_ALPHA_TEST_REF(value) {
        ::jstatic["GL11.GL_ALPHA_TEST_REF"] <- value;
        return value;
    };
    function staticGet_GL_ARRAY_BUFFER() {
        if (!("GL11.GL_ARRAY_BUFFER" in ::jstatic)) {
            ::jstatic["GL11.GL_ARRAY_BUFFER"] <- 0;
            ::jstatic["GL11.GL_ARRAY_BUFFER"] <- 34962;
        }
        return ::jstatic["GL11.GL_ARRAY_BUFFER"];
    }
    function staticSet_GL_ARRAY_BUFFER(value) {
        ::jstatic["GL11.GL_ARRAY_BUFFER"] <- value;
        return value;
    };
    function staticGet_GL_ARRAY_BUFFER_BINDING() {
        if (!("GL11.GL_ARRAY_BUFFER_BINDING" in ::jstatic)) {
            ::jstatic["GL11.GL_ARRAY_BUFFER_BINDING"] <- 0;
            ::jstatic["GL11.GL_ARRAY_BUFFER_BINDING"] <- 34964;
        }
        return ::jstatic["GL11.GL_ARRAY_BUFFER_BINDING"];
    }
    function staticSet_GL_ARRAY_BUFFER_BINDING(value) {
        ::jstatic["GL11.GL_ARRAY_BUFFER_BINDING"] <- value;
        return value;
    };
    function staticGet_GL_BLEND_DST() {
        if (!("GL11.GL_BLEND_DST" in ::jstatic)) {
            ::jstatic["GL11.GL_BLEND_DST"] <- 0;
            ::jstatic["GL11.GL_BLEND_DST"] <- 3040;
        }
        return ::jstatic["GL11.GL_BLEND_DST"];
    }
    function staticSet_GL_BLEND_DST(value) {
        ::jstatic["GL11.GL_BLEND_DST"] <- value;
        return value;
    };
    function staticGet_GL_BLEND_SRC() {
        if (!("GL11.GL_BLEND_SRC" in ::jstatic)) {
            ::jstatic["GL11.GL_BLEND_SRC"] <- 0;
            ::jstatic["GL11.GL_BLEND_SRC"] <- 3041;
        }
        return ::jstatic["GL11.GL_BLEND_SRC"];
    }
    function staticSet_GL_BLEND_SRC(value) {
        ::jstatic["GL11.GL_BLEND_SRC"] <- value;
        return value;
    };
    function staticGet_GL_BUFFER_ACCESS() {
        if (!("GL11.GL_BUFFER_ACCESS" in ::jstatic)) {
            ::jstatic["GL11.GL_BUFFER_ACCESS"] <- 0;
            ::jstatic["GL11.GL_BUFFER_ACCESS"] <- 35003;
        }
        return ::jstatic["GL11.GL_BUFFER_ACCESS"];
    }
    function staticSet_GL_BUFFER_ACCESS(value) {
        ::jstatic["GL11.GL_BUFFER_ACCESS"] <- value;
        return value;
    };
    function staticGet_GL_BUFFER_SIZE() {
        if (!("GL11.GL_BUFFER_SIZE" in ::jstatic)) {
            ::jstatic["GL11.GL_BUFFER_SIZE"] <- 0;
            ::jstatic["GL11.GL_BUFFER_SIZE"] <- 34660;
        }
        return ::jstatic["GL11.GL_BUFFER_SIZE"];
    }
    function staticSet_GL_BUFFER_SIZE(value) {
        ::jstatic["GL11.GL_BUFFER_SIZE"] <- value;
        return value;
    };
    function staticGet_GL_BUFFER_USAGE() {
        if (!("GL11.GL_BUFFER_USAGE" in ::jstatic)) {
            ::jstatic["GL11.GL_BUFFER_USAGE"] <- 0;
            ::jstatic["GL11.GL_BUFFER_USAGE"] <- 34661;
        }
        return ::jstatic["GL11.GL_BUFFER_USAGE"];
    }
    function staticSet_GL_BUFFER_USAGE(value) {
        ::jstatic["GL11.GL_BUFFER_USAGE"] <- value;
        return value;
    };
    function staticGet_GL_CLIENT_ACTIVE_TEXTURE() {
        if (!("GL11.GL_CLIENT_ACTIVE_TEXTURE" in ::jstatic)) {
            ::jstatic["GL11.GL_CLIENT_ACTIVE_TEXTURE"] <- 0;
            ::jstatic["GL11.GL_CLIENT_ACTIVE_TEXTURE"] <- 34017;
        }
        return ::jstatic["GL11.GL_CLIENT_ACTIVE_TEXTURE"];
    }
    function staticSet_GL_CLIENT_ACTIVE_TEXTURE(value) {
        ::jstatic["GL11.GL_CLIENT_ACTIVE_TEXTURE"] <- value;
        return value;
    };
    function staticGet_GL_CLIP_PLANE0() {
        if (!("GL11.GL_CLIP_PLANE0" in ::jstatic)) {
            ::jstatic["GL11.GL_CLIP_PLANE0"] <- 0;
            ::jstatic["GL11.GL_CLIP_PLANE0"] <- 12288;
        }
        return ::jstatic["GL11.GL_CLIP_PLANE0"];
    }
    function staticSet_GL_CLIP_PLANE0(value) {
        ::jstatic["GL11.GL_CLIP_PLANE0"] <- value;
        return value;
    };
    function staticGet_GL_CLIP_PLANE1() {
        if (!("GL11.GL_CLIP_PLANE1" in ::jstatic)) {
            ::jstatic["GL11.GL_CLIP_PLANE1"] <- 0;
            ::jstatic["GL11.GL_CLIP_PLANE1"] <- 12289;
        }
        return ::jstatic["GL11.GL_CLIP_PLANE1"];
    }
    function staticSet_GL_CLIP_PLANE1(value) {
        ::jstatic["GL11.GL_CLIP_PLANE1"] <- value;
        return value;
    };
    function staticGet_GL_CLIP_PLANE2() {
        if (!("GL11.GL_CLIP_PLANE2" in ::jstatic)) {
            ::jstatic["GL11.GL_CLIP_PLANE2"] <- 0;
            ::jstatic["GL11.GL_CLIP_PLANE2"] <- 12290;
        }
        return ::jstatic["GL11.GL_CLIP_PLANE2"];
    }
    function staticSet_GL_CLIP_PLANE2(value) {
        ::jstatic["GL11.GL_CLIP_PLANE2"] <- value;
        return value;
    };
    function staticGet_GL_CLIP_PLANE3() {
        if (!("GL11.GL_CLIP_PLANE3" in ::jstatic)) {
            ::jstatic["GL11.GL_CLIP_PLANE3"] <- 0;
            ::jstatic["GL11.GL_CLIP_PLANE3"] <- 12291;
        }
        return ::jstatic["GL11.GL_CLIP_PLANE3"];
    }
    function staticSet_GL_CLIP_PLANE3(value) {
        ::jstatic["GL11.GL_CLIP_PLANE3"] <- value;
        return value;
    };
    function staticGet_GL_CLIP_PLANE4() {
        if (!("GL11.GL_CLIP_PLANE4" in ::jstatic)) {
            ::jstatic["GL11.GL_CLIP_PLANE4"] <- 0;
            ::jstatic["GL11.GL_CLIP_PLANE4"] <- 12292;
        }
        return ::jstatic["GL11.GL_CLIP_PLANE4"];
    }
    function staticSet_GL_CLIP_PLANE4(value) {
        ::jstatic["GL11.GL_CLIP_PLANE4"] <- value;
        return value;
    };
    function staticGet_GL_CLIP_PLANE5() {
        if (!("GL11.GL_CLIP_PLANE5" in ::jstatic)) {
            ::jstatic["GL11.GL_CLIP_PLANE5"] <- 0;
            ::jstatic["GL11.GL_CLIP_PLANE5"] <- 12293;
        }
        return ::jstatic["GL11.GL_CLIP_PLANE5"];
    }
    function staticSet_GL_CLIP_PLANE5(value) {
        ::jstatic["GL11.GL_CLIP_PLANE5"] <- value;
        return value;
    };
    function staticGet_GL_COLOR_ARRAY_BUFFER_BINDING() {
        if (!("GL11.GL_COLOR_ARRAY_BUFFER_BINDING" in ::jstatic)) {
            ::jstatic["GL11.GL_COLOR_ARRAY_BUFFER_BINDING"] <- 0;
            ::jstatic["GL11.GL_COLOR_ARRAY_BUFFER_BINDING"] <- 34968;
        }
        return ::jstatic["GL11.GL_COLOR_ARRAY_BUFFER_BINDING"];
    }
    function staticSet_GL_COLOR_ARRAY_BUFFER_BINDING(value) {
        ::jstatic["GL11.GL_COLOR_ARRAY_BUFFER_BINDING"] <- value;
        return value;
    };
    function staticGet_GL_COLOR_ARRAY_POINTER() {
        if (!("GL11.GL_COLOR_ARRAY_POINTER" in ::jstatic)) {
            ::jstatic["GL11.GL_COLOR_ARRAY_POINTER"] <- 0;
            ::jstatic["GL11.GL_COLOR_ARRAY_POINTER"] <- 32912;
        }
        return ::jstatic["GL11.GL_COLOR_ARRAY_POINTER"];
    }
    function staticSet_GL_COLOR_ARRAY_POINTER(value) {
        ::jstatic["GL11.GL_COLOR_ARRAY_POINTER"] <- value;
        return value;
    };
    function staticGet_GL_COLOR_ARRAY_SIZE() {
        if (!("GL11.GL_COLOR_ARRAY_SIZE" in ::jstatic)) {
            ::jstatic["GL11.GL_COLOR_ARRAY_SIZE"] <- 0;
            ::jstatic["GL11.GL_COLOR_ARRAY_SIZE"] <- 32897;
        }
        return ::jstatic["GL11.GL_COLOR_ARRAY_SIZE"];
    }
    function staticSet_GL_COLOR_ARRAY_SIZE(value) {
        ::jstatic["GL11.GL_COLOR_ARRAY_SIZE"] <- value;
        return value;
    };
    function staticGet_GL_COLOR_ARRAY_STRIDE() {
        if (!("GL11.GL_COLOR_ARRAY_STRIDE" in ::jstatic)) {
            ::jstatic["GL11.GL_COLOR_ARRAY_STRIDE"] <- 0;
            ::jstatic["GL11.GL_COLOR_ARRAY_STRIDE"] <- 32899;
        }
        return ::jstatic["GL11.GL_COLOR_ARRAY_STRIDE"];
    }
    function staticSet_GL_COLOR_ARRAY_STRIDE(value) {
        ::jstatic["GL11.GL_COLOR_ARRAY_STRIDE"] <- value;
        return value;
    };
    function staticGet_GL_COLOR_ARRAY_TYPE() {
        if (!("GL11.GL_COLOR_ARRAY_TYPE" in ::jstatic)) {
            ::jstatic["GL11.GL_COLOR_ARRAY_TYPE"] <- 0;
            ::jstatic["GL11.GL_COLOR_ARRAY_TYPE"] <- 32898;
        }
        return ::jstatic["GL11.GL_COLOR_ARRAY_TYPE"];
    }
    function staticSet_GL_COLOR_ARRAY_TYPE(value) {
        ::jstatic["GL11.GL_COLOR_ARRAY_TYPE"] <- value;
        return value;
    };
    function staticGet_GL_COLOR_CLEAR_VALUE() {
        if (!("GL11.GL_COLOR_CLEAR_VALUE" in ::jstatic)) {
            ::jstatic["GL11.GL_COLOR_CLEAR_VALUE"] <- 0;
            ::jstatic["GL11.GL_COLOR_CLEAR_VALUE"] <- 3106;
        }
        return ::jstatic["GL11.GL_COLOR_CLEAR_VALUE"];
    }
    function staticSet_GL_COLOR_CLEAR_VALUE(value) {
        ::jstatic["GL11.GL_COLOR_CLEAR_VALUE"] <- value;
        return value;
    };
    function staticGet_GL_COLOR_WRITEMASK() {
        if (!("GL11.GL_COLOR_WRITEMASK" in ::jstatic)) {
            ::jstatic["GL11.GL_COLOR_WRITEMASK"] <- 0;
            ::jstatic["GL11.GL_COLOR_WRITEMASK"] <- 3107;
        }
        return ::jstatic["GL11.GL_COLOR_WRITEMASK"];
    }
    function staticSet_GL_COLOR_WRITEMASK(value) {
        ::jstatic["GL11.GL_COLOR_WRITEMASK"] <- value;
        return value;
    };
    function staticGet_GL_COMBINE() {
        if (!("GL11.GL_COMBINE" in ::jstatic)) {
            ::jstatic["GL11.GL_COMBINE"] <- 0;
            ::jstatic["GL11.GL_COMBINE"] <- 34160;
        }
        return ::jstatic["GL11.GL_COMBINE"];
    }
    function staticSet_GL_COMBINE(value) {
        ::jstatic["GL11.GL_COMBINE"] <- value;
        return value;
    };
    function staticGet_GL_COMBINE_ALPHA() {
        if (!("GL11.GL_COMBINE_ALPHA" in ::jstatic)) {
            ::jstatic["GL11.GL_COMBINE_ALPHA"] <- 0;
            ::jstatic["GL11.GL_COMBINE_ALPHA"] <- 34162;
        }
        return ::jstatic["GL11.GL_COMBINE_ALPHA"];
    }
    function staticSet_GL_COMBINE_ALPHA(value) {
        ::jstatic["GL11.GL_COMBINE_ALPHA"] <- value;
        return value;
    };
    function staticGet_GL_COMBINE_RGB() {
        if (!("GL11.GL_COMBINE_RGB" in ::jstatic)) {
            ::jstatic["GL11.GL_COMBINE_RGB"] <- 0;
            ::jstatic["GL11.GL_COMBINE_RGB"] <- 34161;
        }
        return ::jstatic["GL11.GL_COMBINE_RGB"];
    }
    function staticSet_GL_COMBINE_RGB(value) {
        ::jstatic["GL11.GL_COMBINE_RGB"] <- value;
        return value;
    };
    function staticGet_GL_CONSTANT() {
        if (!("GL11.GL_CONSTANT" in ::jstatic)) {
            ::jstatic["GL11.GL_CONSTANT"] <- 0;
            ::jstatic["GL11.GL_CONSTANT"] <- 34166;
        }
        return ::jstatic["GL11.GL_CONSTANT"];
    }
    function staticSet_GL_CONSTANT(value) {
        ::jstatic["GL11.GL_CONSTANT"] <- value;
        return value;
    };
    function staticGet_GL_COORD_REPLACE_OES() {
        if (!("GL11.GL_COORD_REPLACE_OES" in ::jstatic)) {
            ::jstatic["GL11.GL_COORD_REPLACE_OES"] <- 0;
            ::jstatic["GL11.GL_COORD_REPLACE_OES"] <- 34914;
        }
        return ::jstatic["GL11.GL_COORD_REPLACE_OES"];
    }
    function staticSet_GL_COORD_REPLACE_OES(value) {
        ::jstatic["GL11.GL_COORD_REPLACE_OES"] <- value;
        return value;
    };
    function staticGet_GL_CULL_FACE_MODE() {
        if (!("GL11.GL_CULL_FACE_MODE" in ::jstatic)) {
            ::jstatic["GL11.GL_CULL_FACE_MODE"] <- 0;
            ::jstatic["GL11.GL_CULL_FACE_MODE"] <- 2885;
        }
        return ::jstatic["GL11.GL_CULL_FACE_MODE"];
    }
    function staticSet_GL_CULL_FACE_MODE(value) {
        ::jstatic["GL11.GL_CULL_FACE_MODE"] <- value;
        return value;
    };
    function staticGet_GL_CURRENT_COLOR() {
        if (!("GL11.GL_CURRENT_COLOR" in ::jstatic)) {
            ::jstatic["GL11.GL_CURRENT_COLOR"] <- 0;
            ::jstatic["GL11.GL_CURRENT_COLOR"] <- 2816;
        }
        return ::jstatic["GL11.GL_CURRENT_COLOR"];
    }
    function staticSet_GL_CURRENT_COLOR(value) {
        ::jstatic["GL11.GL_CURRENT_COLOR"] <- value;
        return value;
    };
    function staticGet_GL_CURRENT_NORMAL() {
        if (!("GL11.GL_CURRENT_NORMAL" in ::jstatic)) {
            ::jstatic["GL11.GL_CURRENT_NORMAL"] <- 0;
            ::jstatic["GL11.GL_CURRENT_NORMAL"] <- 2818;
        }
        return ::jstatic["GL11.GL_CURRENT_NORMAL"];
    }
    function staticSet_GL_CURRENT_NORMAL(value) {
        ::jstatic["GL11.GL_CURRENT_NORMAL"] <- value;
        return value;
    };
    function staticGet_GL_CURRENT_TEXTURE_COORDS() {
        if (!("GL11.GL_CURRENT_TEXTURE_COORDS" in ::jstatic)) {
            ::jstatic["GL11.GL_CURRENT_TEXTURE_COORDS"] <- 0;
            ::jstatic["GL11.GL_CURRENT_TEXTURE_COORDS"] <- 2819;
        }
        return ::jstatic["GL11.GL_CURRENT_TEXTURE_COORDS"];
    }
    function staticSet_GL_CURRENT_TEXTURE_COORDS(value) {
        ::jstatic["GL11.GL_CURRENT_TEXTURE_COORDS"] <- value;
        return value;
    };
    function staticGet_GL_DEPTH_CLEAR_VALUE() {
        if (!("GL11.GL_DEPTH_CLEAR_VALUE" in ::jstatic)) {
            ::jstatic["GL11.GL_DEPTH_CLEAR_VALUE"] <- 0;
            ::jstatic["GL11.GL_DEPTH_CLEAR_VALUE"] <- 2931;
        }
        return ::jstatic["GL11.GL_DEPTH_CLEAR_VALUE"];
    }
    function staticSet_GL_DEPTH_CLEAR_VALUE(value) {
        ::jstatic["GL11.GL_DEPTH_CLEAR_VALUE"] <- value;
        return value;
    };
    function staticGet_GL_DEPTH_FUNC() {
        if (!("GL11.GL_DEPTH_FUNC" in ::jstatic)) {
            ::jstatic["GL11.GL_DEPTH_FUNC"] <- 0;
            ::jstatic["GL11.GL_DEPTH_FUNC"] <- 2932;
        }
        return ::jstatic["GL11.GL_DEPTH_FUNC"];
    }
    function staticSet_GL_DEPTH_FUNC(value) {
        ::jstatic["GL11.GL_DEPTH_FUNC"] <- value;
        return value;
    };
    function staticGet_GL_DEPTH_RANGE() {
        if (!("GL11.GL_DEPTH_RANGE" in ::jstatic)) {
            ::jstatic["GL11.GL_DEPTH_RANGE"] <- 0;
            ::jstatic["GL11.GL_DEPTH_RANGE"] <- 2928;
        }
        return ::jstatic["GL11.GL_DEPTH_RANGE"];
    }
    function staticSet_GL_DEPTH_RANGE(value) {
        ::jstatic["GL11.GL_DEPTH_RANGE"] <- value;
        return value;
    };
    function staticGet_GL_DEPTH_WRITEMASK() {
        if (!("GL11.GL_DEPTH_WRITEMASK" in ::jstatic)) {
            ::jstatic["GL11.GL_DEPTH_WRITEMASK"] <- 0;
            ::jstatic["GL11.GL_DEPTH_WRITEMASK"] <- 2930;
        }
        return ::jstatic["GL11.GL_DEPTH_WRITEMASK"];
    }
    function staticSet_GL_DEPTH_WRITEMASK(value) {
        ::jstatic["GL11.GL_DEPTH_WRITEMASK"] <- value;
        return value;
    };
    function staticGet_GL_DOT3_RGB() {
        if (!("GL11.GL_DOT3_RGB" in ::jstatic)) {
            ::jstatic["GL11.GL_DOT3_RGB"] <- 0;
            ::jstatic["GL11.GL_DOT3_RGB"] <- 34478;
        }
        return ::jstatic["GL11.GL_DOT3_RGB"];
    }
    function staticSet_GL_DOT3_RGB(value) {
        ::jstatic["GL11.GL_DOT3_RGB"] <- value;
        return value;
    };
    function staticGet_GL_DOT3_RGBA() {
        if (!("GL11.GL_DOT3_RGBA" in ::jstatic)) {
            ::jstatic["GL11.GL_DOT3_RGBA"] <- 0;
            ::jstatic["GL11.GL_DOT3_RGBA"] <- 34479;
        }
        return ::jstatic["GL11.GL_DOT3_RGBA"];
    }
    function staticSet_GL_DOT3_RGBA(value) {
        ::jstatic["GL11.GL_DOT3_RGBA"] <- value;
        return value;
    };
    function staticGet_GL_DYNAMIC_DRAW() {
        if (!("GL11.GL_DYNAMIC_DRAW" in ::jstatic)) {
            ::jstatic["GL11.GL_DYNAMIC_DRAW"] <- 0;
            ::jstatic["GL11.GL_DYNAMIC_DRAW"] <- 35048;
        }
        return ::jstatic["GL11.GL_DYNAMIC_DRAW"];
    }
    function staticSet_GL_DYNAMIC_DRAW(value) {
        ::jstatic["GL11.GL_DYNAMIC_DRAW"] <- value;
        return value;
    };
    function staticGet_GL_ELEMENT_ARRAY_BUFFER() {
        if (!("GL11.GL_ELEMENT_ARRAY_BUFFER" in ::jstatic)) {
            ::jstatic["GL11.GL_ELEMENT_ARRAY_BUFFER"] <- 0;
            ::jstatic["GL11.GL_ELEMENT_ARRAY_BUFFER"] <- 34963;
        }
        return ::jstatic["GL11.GL_ELEMENT_ARRAY_BUFFER"];
    }
    function staticSet_GL_ELEMENT_ARRAY_BUFFER(value) {
        ::jstatic["GL11.GL_ELEMENT_ARRAY_BUFFER"] <- value;
        return value;
    };
    function staticGet_GL_ELEMENT_ARRAY_BUFFER_BINDING() {
        if (!("GL11.GL_ELEMENT_ARRAY_BUFFER_BINDING" in ::jstatic)) {
            ::jstatic["GL11.GL_ELEMENT_ARRAY_BUFFER_BINDING"] <- 0;
            ::jstatic["GL11.GL_ELEMENT_ARRAY_BUFFER_BINDING"] <- 34965;
        }
        return ::jstatic["GL11.GL_ELEMENT_ARRAY_BUFFER_BINDING"];
    }
    function staticSet_GL_ELEMENT_ARRAY_BUFFER_BINDING(value) {
        ::jstatic["GL11.GL_ELEMENT_ARRAY_BUFFER_BINDING"] <- value;
        return value;
    };
    function staticGet_GL_FRONT_FACE() {
        if (!("GL11.GL_FRONT_FACE" in ::jstatic)) {
            ::jstatic["GL11.GL_FRONT_FACE"] <- 0;
            ::jstatic["GL11.GL_FRONT_FACE"] <- 2886;
        }
        return ::jstatic["GL11.GL_FRONT_FACE"];
    }
    function staticSet_GL_FRONT_FACE(value) {
        ::jstatic["GL11.GL_FRONT_FACE"] <- value;
        return value;
    };
    function staticGet_GL_GENERATE_MIPMAP() {
        if (!("GL11.GL_GENERATE_MIPMAP" in ::jstatic)) {
            ::jstatic["GL11.GL_GENERATE_MIPMAP"] <- 0;
            ::jstatic["GL11.GL_GENERATE_MIPMAP"] <- 33169;
        }
        return ::jstatic["GL11.GL_GENERATE_MIPMAP"];
    }
    function staticSet_GL_GENERATE_MIPMAP(value) {
        ::jstatic["GL11.GL_GENERATE_MIPMAP"] <- value;
        return value;
    };
    function staticGet_GL_GENERATE_MIPMAP_HINT() {
        if (!("GL11.GL_GENERATE_MIPMAP_HINT" in ::jstatic)) {
            ::jstatic["GL11.GL_GENERATE_MIPMAP_HINT"] <- 0;
            ::jstatic["GL11.GL_GENERATE_MIPMAP_HINT"] <- 33170;
        }
        return ::jstatic["GL11.GL_GENERATE_MIPMAP_HINT"];
    }
    function staticSet_GL_GENERATE_MIPMAP_HINT(value) {
        ::jstatic["GL11.GL_GENERATE_MIPMAP_HINT"] <- value;
        return value;
    };
    function staticGet_GL_INTERPOLATE() {
        if (!("GL11.GL_INTERPOLATE" in ::jstatic)) {
            ::jstatic["GL11.GL_INTERPOLATE"] <- 0;
            ::jstatic["GL11.GL_INTERPOLATE"] <- 34165;
        }
        return ::jstatic["GL11.GL_INTERPOLATE"];
    }
    function staticSet_GL_INTERPOLATE(value) {
        ::jstatic["GL11.GL_INTERPOLATE"] <- value;
        return value;
    };
    function staticGet_GL_LINE_WIDTH() {
        if (!("GL11.GL_LINE_WIDTH" in ::jstatic)) {
            ::jstatic["GL11.GL_LINE_WIDTH"] <- 0;
            ::jstatic["GL11.GL_LINE_WIDTH"] <- 2849;
        }
        return ::jstatic["GL11.GL_LINE_WIDTH"];
    }
    function staticSet_GL_LINE_WIDTH(value) {
        ::jstatic["GL11.GL_LINE_WIDTH"] <- value;
        return value;
    };
    function staticGet_GL_LOGIC_OP_MODE() {
        if (!("GL11.GL_LOGIC_OP_MODE" in ::jstatic)) {
            ::jstatic["GL11.GL_LOGIC_OP_MODE"] <- 0;
            ::jstatic["GL11.GL_LOGIC_OP_MODE"] <- 3056;
        }
        return ::jstatic["GL11.GL_LOGIC_OP_MODE"];
    }
    function staticSet_GL_LOGIC_OP_MODE(value) {
        ::jstatic["GL11.GL_LOGIC_OP_MODE"] <- value;
        return value;
    };
    function staticGet_GL_MATRIX_MODE() {
        if (!("GL11.GL_MATRIX_MODE" in ::jstatic)) {
            ::jstatic["GL11.GL_MATRIX_MODE"] <- 0;
            ::jstatic["GL11.GL_MATRIX_MODE"] <- 2976;
        }
        return ::jstatic["GL11.GL_MATRIX_MODE"];
    }
    function staticSet_GL_MATRIX_MODE(value) {
        ::jstatic["GL11.GL_MATRIX_MODE"] <- value;
        return value;
    };
    function staticGet_GL_MAX_CLIP_PLANES() {
        if (!("GL11.GL_MAX_CLIP_PLANES" in ::jstatic)) {
            ::jstatic["GL11.GL_MAX_CLIP_PLANES"] <- 0;
            ::jstatic["GL11.GL_MAX_CLIP_PLANES"] <- 3378;
        }
        return ::jstatic["GL11.GL_MAX_CLIP_PLANES"];
    }
    function staticSet_GL_MAX_CLIP_PLANES(value) {
        ::jstatic["GL11.GL_MAX_CLIP_PLANES"] <- value;
        return value;
    };
    function staticGet_GL_MODELVIEW_MATRIX() {
        if (!("GL11.GL_MODELVIEW_MATRIX" in ::jstatic)) {
            ::jstatic["GL11.GL_MODELVIEW_MATRIX"] <- 0;
            ::jstatic["GL11.GL_MODELVIEW_MATRIX"] <- 2982;
        }
        return ::jstatic["GL11.GL_MODELVIEW_MATRIX"];
    }
    function staticSet_GL_MODELVIEW_MATRIX(value) {
        ::jstatic["GL11.GL_MODELVIEW_MATRIX"] <- value;
        return value;
    };
    function staticGet_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES() {
        if (!("GL11.GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES" in ::jstatic)) {
            ::jstatic["GL11.GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES"] <- 0;
            ::jstatic["GL11.GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES"] <- 35213;
        }
        return ::jstatic["GL11.GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES"];
    }
    function staticSet_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES(value) {
        ::jstatic["GL11.GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES"] <- value;
        return value;
    };
    function staticGet_GL_MODELVIEW_STACK_DEPTH() {
        if (!("GL11.GL_MODELVIEW_STACK_DEPTH" in ::jstatic)) {
            ::jstatic["GL11.GL_MODELVIEW_STACK_DEPTH"] <- 0;
            ::jstatic["GL11.GL_MODELVIEW_STACK_DEPTH"] <- 2979;
        }
        return ::jstatic["GL11.GL_MODELVIEW_STACK_DEPTH"];
    }
    function staticSet_GL_MODELVIEW_STACK_DEPTH(value) {
        ::jstatic["GL11.GL_MODELVIEW_STACK_DEPTH"] <- value;
        return value;
    };
    function staticGet_GL_NORMAL_ARRAY_BUFFER_BINDING() {
        if (!("GL11.GL_NORMAL_ARRAY_BUFFER_BINDING" in ::jstatic)) {
            ::jstatic["GL11.GL_NORMAL_ARRAY_BUFFER_BINDING"] <- 0;
            ::jstatic["GL11.GL_NORMAL_ARRAY_BUFFER_BINDING"] <- 34967;
        }
        return ::jstatic["GL11.GL_NORMAL_ARRAY_BUFFER_BINDING"];
    }
    function staticSet_GL_NORMAL_ARRAY_BUFFER_BINDING(value) {
        ::jstatic["GL11.GL_NORMAL_ARRAY_BUFFER_BINDING"] <- value;
        return value;
    };
    function staticGet_GL_NORMAL_ARRAY_POINTER() {
        if (!("GL11.GL_NORMAL_ARRAY_POINTER" in ::jstatic)) {
            ::jstatic["GL11.GL_NORMAL_ARRAY_POINTER"] <- 0;
            ::jstatic["GL11.GL_NORMAL_ARRAY_POINTER"] <- 32911;
        }
        return ::jstatic["GL11.GL_NORMAL_ARRAY_POINTER"];
    }
    function staticSet_GL_NORMAL_ARRAY_POINTER(value) {
        ::jstatic["GL11.GL_NORMAL_ARRAY_POINTER"] <- value;
        return value;
    };
    function staticGet_GL_NORMAL_ARRAY_STRIDE() {
        if (!("GL11.GL_NORMAL_ARRAY_STRIDE" in ::jstatic)) {
            ::jstatic["GL11.GL_NORMAL_ARRAY_STRIDE"] <- 0;
            ::jstatic["GL11.GL_NORMAL_ARRAY_STRIDE"] <- 32895;
        }
        return ::jstatic["GL11.GL_NORMAL_ARRAY_STRIDE"];
    }
    function staticSet_GL_NORMAL_ARRAY_STRIDE(value) {
        ::jstatic["GL11.GL_NORMAL_ARRAY_STRIDE"] <- value;
        return value;
    };
    function staticGet_GL_NORMAL_ARRAY_TYPE() {
        if (!("GL11.GL_NORMAL_ARRAY_TYPE" in ::jstatic)) {
            ::jstatic["GL11.GL_NORMAL_ARRAY_TYPE"] <- 0;
            ::jstatic["GL11.GL_NORMAL_ARRAY_TYPE"] <- 32894;
        }
        return ::jstatic["GL11.GL_NORMAL_ARRAY_TYPE"];
    }
    function staticSet_GL_NORMAL_ARRAY_TYPE(value) {
        ::jstatic["GL11.GL_NORMAL_ARRAY_TYPE"] <- value;
        return value;
    };
    function staticGet_GL_OPERAND0_ALPHA() {
        if (!("GL11.GL_OPERAND0_ALPHA" in ::jstatic)) {
            ::jstatic["GL11.GL_OPERAND0_ALPHA"] <- 0;
            ::jstatic["GL11.GL_OPERAND0_ALPHA"] <- 34200;
        }
        return ::jstatic["GL11.GL_OPERAND0_ALPHA"];
    }
    function staticSet_GL_OPERAND0_ALPHA(value) {
        ::jstatic["GL11.GL_OPERAND0_ALPHA"] <- value;
        return value;
    };
    function staticGet_GL_OPERAND0_RGB() {
        if (!("GL11.GL_OPERAND0_RGB" in ::jstatic)) {
            ::jstatic["GL11.GL_OPERAND0_RGB"] <- 0;
            ::jstatic["GL11.GL_OPERAND0_RGB"] <- 34192;
        }
        return ::jstatic["GL11.GL_OPERAND0_RGB"];
    }
    function staticSet_GL_OPERAND0_RGB(value) {
        ::jstatic["GL11.GL_OPERAND0_RGB"] <- value;
        return value;
    };
    function staticGet_GL_OPERAND1_ALPHA() {
        if (!("GL11.GL_OPERAND1_ALPHA" in ::jstatic)) {
            ::jstatic["GL11.GL_OPERAND1_ALPHA"] <- 0;
            ::jstatic["GL11.GL_OPERAND1_ALPHA"] <- 34201;
        }
        return ::jstatic["GL11.GL_OPERAND1_ALPHA"];
    }
    function staticSet_GL_OPERAND1_ALPHA(value) {
        ::jstatic["GL11.GL_OPERAND1_ALPHA"] <- value;
        return value;
    };
    function staticGet_GL_OPERAND1_RGB() {
        if (!("GL11.GL_OPERAND1_RGB" in ::jstatic)) {
            ::jstatic["GL11.GL_OPERAND1_RGB"] <- 0;
            ::jstatic["GL11.GL_OPERAND1_RGB"] <- 34193;
        }
        return ::jstatic["GL11.GL_OPERAND1_RGB"];
    }
    function staticSet_GL_OPERAND1_RGB(value) {
        ::jstatic["GL11.GL_OPERAND1_RGB"] <- value;
        return value;
    };
    function staticGet_GL_OPERAND2_ALPHA() {
        if (!("GL11.GL_OPERAND2_ALPHA" in ::jstatic)) {
            ::jstatic["GL11.GL_OPERAND2_ALPHA"] <- 0;
            ::jstatic["GL11.GL_OPERAND2_ALPHA"] <- 34202;
        }
        return ::jstatic["GL11.GL_OPERAND2_ALPHA"];
    }
    function staticSet_GL_OPERAND2_ALPHA(value) {
        ::jstatic["GL11.GL_OPERAND2_ALPHA"] <- value;
        return value;
    };
    function staticGet_GL_OPERAND2_RGB() {
        if (!("GL11.GL_OPERAND2_RGB" in ::jstatic)) {
            ::jstatic["GL11.GL_OPERAND2_RGB"] <- 0;
            ::jstatic["GL11.GL_OPERAND2_RGB"] <- 34194;
        }
        return ::jstatic["GL11.GL_OPERAND2_RGB"];
    }
    function staticSet_GL_OPERAND2_RGB(value) {
        ::jstatic["GL11.GL_OPERAND2_RGB"] <- value;
        return value;
    };
    function staticGet_GL_POINT_DISTANCE_ATTENUATION() {
        if (!("GL11.GL_POINT_DISTANCE_ATTENUATION" in ::jstatic)) {
            ::jstatic["GL11.GL_POINT_DISTANCE_ATTENUATION"] <- 0;
            ::jstatic["GL11.GL_POINT_DISTANCE_ATTENUATION"] <- 33065;
        }
        return ::jstatic["GL11.GL_POINT_DISTANCE_ATTENUATION"];
    }
    function staticSet_GL_POINT_DISTANCE_ATTENUATION(value) {
        ::jstatic["GL11.GL_POINT_DISTANCE_ATTENUATION"] <- value;
        return value;
    };
    function staticGet_GL_POINT_FADE_THRESHOLD_SIZE() {
        if (!("GL11.GL_POINT_FADE_THRESHOLD_SIZE" in ::jstatic)) {
            ::jstatic["GL11.GL_POINT_FADE_THRESHOLD_SIZE"] <- 0;
            ::jstatic["GL11.GL_POINT_FADE_THRESHOLD_SIZE"] <- 33064;
        }
        return ::jstatic["GL11.GL_POINT_FADE_THRESHOLD_SIZE"];
    }
    function staticSet_GL_POINT_FADE_THRESHOLD_SIZE(value) {
        ::jstatic["GL11.GL_POINT_FADE_THRESHOLD_SIZE"] <- value;
        return value;
    };
    function staticGet_GL_POINT_SIZE() {
        if (!("GL11.GL_POINT_SIZE" in ::jstatic)) {
            ::jstatic["GL11.GL_POINT_SIZE"] <- 0;
            ::jstatic["GL11.GL_POINT_SIZE"] <- 2833;
        }
        return ::jstatic["GL11.GL_POINT_SIZE"];
    }
    function staticSet_GL_POINT_SIZE(value) {
        ::jstatic["GL11.GL_POINT_SIZE"] <- value;
        return value;
    };
    function staticGet_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES() {
        if (!("GL11.GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES" in ::jstatic)) {
            ::jstatic["GL11.GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES"] <- 0;
            ::jstatic["GL11.GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES"] <- 35743;
        }
        return ::jstatic["GL11.GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES"];
    }
    function staticSet_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES(value) {
        ::jstatic["GL11.GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES"] <- value;
        return value;
    };
    function staticGet_GL_POINT_SIZE_ARRAY_OES() {
        if (!("GL11.GL_POINT_SIZE_ARRAY_OES" in ::jstatic)) {
            ::jstatic["GL11.GL_POINT_SIZE_ARRAY_OES"] <- 0;
            ::jstatic["GL11.GL_POINT_SIZE_ARRAY_OES"] <- 35740;
        }
        return ::jstatic["GL11.GL_POINT_SIZE_ARRAY_OES"];
    }
    function staticSet_GL_POINT_SIZE_ARRAY_OES(value) {
        ::jstatic["GL11.GL_POINT_SIZE_ARRAY_OES"] <- value;
        return value;
    };
    function staticGet_GL_POINT_SIZE_ARRAY_POINTER_OES() {
        if (!("GL11.GL_POINT_SIZE_ARRAY_POINTER_OES" in ::jstatic)) {
            ::jstatic["GL11.GL_POINT_SIZE_ARRAY_POINTER_OES"] <- 0;
            ::jstatic["GL11.GL_POINT_SIZE_ARRAY_POINTER_OES"] <- 35212;
        }
        return ::jstatic["GL11.GL_POINT_SIZE_ARRAY_POINTER_OES"];
    }
    function staticSet_GL_POINT_SIZE_ARRAY_POINTER_OES(value) {
        ::jstatic["GL11.GL_POINT_SIZE_ARRAY_POINTER_OES"] <- value;
        return value;
    };
    function staticGet_GL_POINT_SIZE_ARRAY_STRIDE_OES() {
        if (!("GL11.GL_POINT_SIZE_ARRAY_STRIDE_OES" in ::jstatic)) {
            ::jstatic["GL11.GL_POINT_SIZE_ARRAY_STRIDE_OES"] <- 0;
            ::jstatic["GL11.GL_POINT_SIZE_ARRAY_STRIDE_OES"] <- 35211;
        }
        return ::jstatic["GL11.GL_POINT_SIZE_ARRAY_STRIDE_OES"];
    }
    function staticSet_GL_POINT_SIZE_ARRAY_STRIDE_OES(value) {
        ::jstatic["GL11.GL_POINT_SIZE_ARRAY_STRIDE_OES"] <- value;
        return value;
    };
    function staticGet_GL_POINT_SIZE_ARRAY_TYPE_OES() {
        if (!("GL11.GL_POINT_SIZE_ARRAY_TYPE_OES" in ::jstatic)) {
            ::jstatic["GL11.GL_POINT_SIZE_ARRAY_TYPE_OES"] <- 0;
            ::jstatic["GL11.GL_POINT_SIZE_ARRAY_TYPE_OES"] <- 35210;
        }
        return ::jstatic["GL11.GL_POINT_SIZE_ARRAY_TYPE_OES"];
    }
    function staticSet_GL_POINT_SIZE_ARRAY_TYPE_OES(value) {
        ::jstatic["GL11.GL_POINT_SIZE_ARRAY_TYPE_OES"] <- value;
        return value;
    };
    function staticGet_GL_POINT_SIZE_MAX() {
        if (!("GL11.GL_POINT_SIZE_MAX" in ::jstatic)) {
            ::jstatic["GL11.GL_POINT_SIZE_MAX"] <- 0;
            ::jstatic["GL11.GL_POINT_SIZE_MAX"] <- 33063;
        }
        return ::jstatic["GL11.GL_POINT_SIZE_MAX"];
    }
    function staticSet_GL_POINT_SIZE_MAX(value) {
        ::jstatic["GL11.GL_POINT_SIZE_MAX"] <- value;
        return value;
    };
    function staticGet_GL_POINT_SIZE_MIN() {
        if (!("GL11.GL_POINT_SIZE_MIN" in ::jstatic)) {
            ::jstatic["GL11.GL_POINT_SIZE_MIN"] <- 0;
            ::jstatic["GL11.GL_POINT_SIZE_MIN"] <- 33062;
        }
        return ::jstatic["GL11.GL_POINT_SIZE_MIN"];
    }
    function staticSet_GL_POINT_SIZE_MIN(value) {
        ::jstatic["GL11.GL_POINT_SIZE_MIN"] <- value;
        return value;
    };
    function staticGet_GL_POINT_SPRITE_OES() {
        if (!("GL11.GL_POINT_SPRITE_OES" in ::jstatic)) {
            ::jstatic["GL11.GL_POINT_SPRITE_OES"] <- 0;
            ::jstatic["GL11.GL_POINT_SPRITE_OES"] <- 34913;
        }
        return ::jstatic["GL11.GL_POINT_SPRITE_OES"];
    }
    function staticSet_GL_POINT_SPRITE_OES(value) {
        ::jstatic["GL11.GL_POINT_SPRITE_OES"] <- value;
        return value;
    };
    function staticGet_GL_POLYGON_OFFSET_FACTOR() {
        if (!("GL11.GL_POLYGON_OFFSET_FACTOR" in ::jstatic)) {
            ::jstatic["GL11.GL_POLYGON_OFFSET_FACTOR"] <- 0;
            ::jstatic["GL11.GL_POLYGON_OFFSET_FACTOR"] <- 32824;
        }
        return ::jstatic["GL11.GL_POLYGON_OFFSET_FACTOR"];
    }
    function staticSet_GL_POLYGON_OFFSET_FACTOR(value) {
        ::jstatic["GL11.GL_POLYGON_OFFSET_FACTOR"] <- value;
        return value;
    };
    function staticGet_GL_POLYGON_OFFSET_UNITS() {
        if (!("GL11.GL_POLYGON_OFFSET_UNITS" in ::jstatic)) {
            ::jstatic["GL11.GL_POLYGON_OFFSET_UNITS"] <- 0;
            ::jstatic["GL11.GL_POLYGON_OFFSET_UNITS"] <- 10752;
        }
        return ::jstatic["GL11.GL_POLYGON_OFFSET_UNITS"];
    }
    function staticSet_GL_POLYGON_OFFSET_UNITS(value) {
        ::jstatic["GL11.GL_POLYGON_OFFSET_UNITS"] <- value;
        return value;
    };
    function staticGet_GL_PREVIOUS() {
        if (!("GL11.GL_PREVIOUS" in ::jstatic)) {
            ::jstatic["GL11.GL_PREVIOUS"] <- 0;
            ::jstatic["GL11.GL_PREVIOUS"] <- 34168;
        }
        return ::jstatic["GL11.GL_PREVIOUS"];
    }
    function staticSet_GL_PREVIOUS(value) {
        ::jstatic["GL11.GL_PREVIOUS"] <- value;
        return value;
    };
    function staticGet_GL_PRIMARY_COLOR() {
        if (!("GL11.GL_PRIMARY_COLOR" in ::jstatic)) {
            ::jstatic["GL11.GL_PRIMARY_COLOR"] <- 0;
            ::jstatic["GL11.GL_PRIMARY_COLOR"] <- 34167;
        }
        return ::jstatic["GL11.GL_PRIMARY_COLOR"];
    }
    function staticSet_GL_PRIMARY_COLOR(value) {
        ::jstatic["GL11.GL_PRIMARY_COLOR"] <- value;
        return value;
    };
    function staticGet_GL_PROJECTION_MATRIX() {
        if (!("GL11.GL_PROJECTION_MATRIX" in ::jstatic)) {
            ::jstatic["GL11.GL_PROJECTION_MATRIX"] <- 0;
            ::jstatic["GL11.GL_PROJECTION_MATRIX"] <- 2983;
        }
        return ::jstatic["GL11.GL_PROJECTION_MATRIX"];
    }
    function staticSet_GL_PROJECTION_MATRIX(value) {
        ::jstatic["GL11.GL_PROJECTION_MATRIX"] <- value;
        return value;
    };
    function staticGet_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES() {
        if (!("GL11.GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES" in ::jstatic)) {
            ::jstatic["GL11.GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES"] <- 0;
            ::jstatic["GL11.GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES"] <- 35214;
        }
        return ::jstatic["GL11.GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES"];
    }
    function staticSet_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES(value) {
        ::jstatic["GL11.GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES"] <- value;
        return value;
    };
    function staticGet_GL_PROJECTION_STACK_DEPTH() {
        if (!("GL11.GL_PROJECTION_STACK_DEPTH" in ::jstatic)) {
            ::jstatic["GL11.GL_PROJECTION_STACK_DEPTH"] <- 0;
            ::jstatic["GL11.GL_PROJECTION_STACK_DEPTH"] <- 2980;
        }
        return ::jstatic["GL11.GL_PROJECTION_STACK_DEPTH"];
    }
    function staticSet_GL_PROJECTION_STACK_DEPTH(value) {
        ::jstatic["GL11.GL_PROJECTION_STACK_DEPTH"] <- value;
        return value;
    };
    function staticGet_GL_RGB_SCALE() {
        if (!("GL11.GL_RGB_SCALE" in ::jstatic)) {
            ::jstatic["GL11.GL_RGB_SCALE"] <- 0;
            ::jstatic["GL11.GL_RGB_SCALE"] <- 34163;
        }
        return ::jstatic["GL11.GL_RGB_SCALE"];
    }
    function staticSet_GL_RGB_SCALE(value) {
        ::jstatic["GL11.GL_RGB_SCALE"] <- value;
        return value;
    };
    function staticGet_GL_SAMPLE_BUFFERS() {
        if (!("GL11.GL_SAMPLE_BUFFERS" in ::jstatic)) {
            ::jstatic["GL11.GL_SAMPLE_BUFFERS"] <- 0;
            ::jstatic["GL11.GL_SAMPLE_BUFFERS"] <- 32936;
        }
        return ::jstatic["GL11.GL_SAMPLE_BUFFERS"];
    }
    function staticSet_GL_SAMPLE_BUFFERS(value) {
        ::jstatic["GL11.GL_SAMPLE_BUFFERS"] <- value;
        return value;
    };
    function staticGet_GL_SAMPLE_COVERAGE_INVERT() {
        if (!("GL11.GL_SAMPLE_COVERAGE_INVERT" in ::jstatic)) {
            ::jstatic["GL11.GL_SAMPLE_COVERAGE_INVERT"] <- 0;
            ::jstatic["GL11.GL_SAMPLE_COVERAGE_INVERT"] <- 32939;
        }
        return ::jstatic["GL11.GL_SAMPLE_COVERAGE_INVERT"];
    }
    function staticSet_GL_SAMPLE_COVERAGE_INVERT(value) {
        ::jstatic["GL11.GL_SAMPLE_COVERAGE_INVERT"] <- value;
        return value;
    };
    function staticGet_GL_SAMPLE_COVERAGE_VALUE() {
        if (!("GL11.GL_SAMPLE_COVERAGE_VALUE" in ::jstatic)) {
            ::jstatic["GL11.GL_SAMPLE_COVERAGE_VALUE"] <- 0;
            ::jstatic["GL11.GL_SAMPLE_COVERAGE_VALUE"] <- 32938;
        }
        return ::jstatic["GL11.GL_SAMPLE_COVERAGE_VALUE"];
    }
    function staticSet_GL_SAMPLE_COVERAGE_VALUE(value) {
        ::jstatic["GL11.GL_SAMPLE_COVERAGE_VALUE"] <- value;
        return value;
    };
    function staticGet_GL_SAMPLES() {
        if (!("GL11.GL_SAMPLES" in ::jstatic)) {
            ::jstatic["GL11.GL_SAMPLES"] <- 0;
            ::jstatic["GL11.GL_SAMPLES"] <- 32937;
        }
        return ::jstatic["GL11.GL_SAMPLES"];
    }
    function staticSet_GL_SAMPLES(value) {
        ::jstatic["GL11.GL_SAMPLES"] <- value;
        return value;
    };
    function staticGet_GL_SCISSOR_BOX() {
        if (!("GL11.GL_SCISSOR_BOX" in ::jstatic)) {
            ::jstatic["GL11.GL_SCISSOR_BOX"] <- 0;
            ::jstatic["GL11.GL_SCISSOR_BOX"] <- 3088;
        }
        return ::jstatic["GL11.GL_SCISSOR_BOX"];
    }
    function staticSet_GL_SCISSOR_BOX(value) {
        ::jstatic["GL11.GL_SCISSOR_BOX"] <- value;
        return value;
    };
    function staticGet_GL_SHADE_MODEL() {
        if (!("GL11.GL_SHADE_MODEL" in ::jstatic)) {
            ::jstatic["GL11.GL_SHADE_MODEL"] <- 0;
            ::jstatic["GL11.GL_SHADE_MODEL"] <- 2900;
        }
        return ::jstatic["GL11.GL_SHADE_MODEL"];
    }
    function staticSet_GL_SHADE_MODEL(value) {
        ::jstatic["GL11.GL_SHADE_MODEL"] <- value;
        return value;
    };
    function staticGet_GL_SRC0_ALPHA() {
        if (!("GL11.GL_SRC0_ALPHA" in ::jstatic)) {
            ::jstatic["GL11.GL_SRC0_ALPHA"] <- 0;
            ::jstatic["GL11.GL_SRC0_ALPHA"] <- 34184;
        }
        return ::jstatic["GL11.GL_SRC0_ALPHA"];
    }
    function staticSet_GL_SRC0_ALPHA(value) {
        ::jstatic["GL11.GL_SRC0_ALPHA"] <- value;
        return value;
    };
    function staticGet_GL_SRC0_RGB() {
        if (!("GL11.GL_SRC0_RGB" in ::jstatic)) {
            ::jstatic["GL11.GL_SRC0_RGB"] <- 0;
            ::jstatic["GL11.GL_SRC0_RGB"] <- 34176;
        }
        return ::jstatic["GL11.GL_SRC0_RGB"];
    }
    function staticSet_GL_SRC0_RGB(value) {
        ::jstatic["GL11.GL_SRC0_RGB"] <- value;
        return value;
    };
    function staticGet_GL_SRC1_ALPHA() {
        if (!("GL11.GL_SRC1_ALPHA" in ::jstatic)) {
            ::jstatic["GL11.GL_SRC1_ALPHA"] <- 0;
            ::jstatic["GL11.GL_SRC1_ALPHA"] <- 34185;
        }
        return ::jstatic["GL11.GL_SRC1_ALPHA"];
    }
    function staticSet_GL_SRC1_ALPHA(value) {
        ::jstatic["GL11.GL_SRC1_ALPHA"] <- value;
        return value;
    };
    function staticGet_GL_SRC1_RGB() {
        if (!("GL11.GL_SRC1_RGB" in ::jstatic)) {
            ::jstatic["GL11.GL_SRC1_RGB"] <- 0;
            ::jstatic["GL11.GL_SRC1_RGB"] <- 34177;
        }
        return ::jstatic["GL11.GL_SRC1_RGB"];
    }
    function staticSet_GL_SRC1_RGB(value) {
        ::jstatic["GL11.GL_SRC1_RGB"] <- value;
        return value;
    };
    function staticGet_GL_SRC2_ALPHA() {
        if (!("GL11.GL_SRC2_ALPHA" in ::jstatic)) {
            ::jstatic["GL11.GL_SRC2_ALPHA"] <- 0;
            ::jstatic["GL11.GL_SRC2_ALPHA"] <- 34186;
        }
        return ::jstatic["GL11.GL_SRC2_ALPHA"];
    }
    function staticSet_GL_SRC2_ALPHA(value) {
        ::jstatic["GL11.GL_SRC2_ALPHA"] <- value;
        return value;
    };
    function staticGet_GL_SRC2_RGB() {
        if (!("GL11.GL_SRC2_RGB" in ::jstatic)) {
            ::jstatic["GL11.GL_SRC2_RGB"] <- 0;
            ::jstatic["GL11.GL_SRC2_RGB"] <- 34178;
        }
        return ::jstatic["GL11.GL_SRC2_RGB"];
    }
    function staticSet_GL_SRC2_RGB(value) {
        ::jstatic["GL11.GL_SRC2_RGB"] <- value;
        return value;
    };
    function staticGet_GL_STATIC_DRAW() {
        if (!("GL11.GL_STATIC_DRAW" in ::jstatic)) {
            ::jstatic["GL11.GL_STATIC_DRAW"] <- 0;
            ::jstatic["GL11.GL_STATIC_DRAW"] <- 35044;
        }
        return ::jstatic["GL11.GL_STATIC_DRAW"];
    }
    function staticSet_GL_STATIC_DRAW(value) {
        ::jstatic["GL11.GL_STATIC_DRAW"] <- value;
        return value;
    };
    function staticGet_GL_STENCIL_CLEAR_VALUE() {
        if (!("GL11.GL_STENCIL_CLEAR_VALUE" in ::jstatic)) {
            ::jstatic["GL11.GL_STENCIL_CLEAR_VALUE"] <- 0;
            ::jstatic["GL11.GL_STENCIL_CLEAR_VALUE"] <- 2961;
        }
        return ::jstatic["GL11.GL_STENCIL_CLEAR_VALUE"];
    }
    function staticSet_GL_STENCIL_CLEAR_VALUE(value) {
        ::jstatic["GL11.GL_STENCIL_CLEAR_VALUE"] <- value;
        return value;
    };
    function staticGet_GL_STENCIL_FAIL() {
        if (!("GL11.GL_STENCIL_FAIL" in ::jstatic)) {
            ::jstatic["GL11.GL_STENCIL_FAIL"] <- 0;
            ::jstatic["GL11.GL_STENCIL_FAIL"] <- 2964;
        }
        return ::jstatic["GL11.GL_STENCIL_FAIL"];
    }
    function staticSet_GL_STENCIL_FAIL(value) {
        ::jstatic["GL11.GL_STENCIL_FAIL"] <- value;
        return value;
    };
    function staticGet_GL_STENCIL_FUNC() {
        if (!("GL11.GL_STENCIL_FUNC" in ::jstatic)) {
            ::jstatic["GL11.GL_STENCIL_FUNC"] <- 0;
            ::jstatic["GL11.GL_STENCIL_FUNC"] <- 2962;
        }
        return ::jstatic["GL11.GL_STENCIL_FUNC"];
    }
    function staticSet_GL_STENCIL_FUNC(value) {
        ::jstatic["GL11.GL_STENCIL_FUNC"] <- value;
        return value;
    };
    function staticGet_GL_STENCIL_PASS_DEPTH_FAIL() {
        if (!("GL11.GL_STENCIL_PASS_DEPTH_FAIL" in ::jstatic)) {
            ::jstatic["GL11.GL_STENCIL_PASS_DEPTH_FAIL"] <- 0;
            ::jstatic["GL11.GL_STENCIL_PASS_DEPTH_FAIL"] <- 2965;
        }
        return ::jstatic["GL11.GL_STENCIL_PASS_DEPTH_FAIL"];
    }
    function staticSet_GL_STENCIL_PASS_DEPTH_FAIL(value) {
        ::jstatic["GL11.GL_STENCIL_PASS_DEPTH_FAIL"] <- value;
        return value;
    };
    function staticGet_GL_STENCIL_PASS_DEPTH_PASS() {
        if (!("GL11.GL_STENCIL_PASS_DEPTH_PASS" in ::jstatic)) {
            ::jstatic["GL11.GL_STENCIL_PASS_DEPTH_PASS"] <- 0;
            ::jstatic["GL11.GL_STENCIL_PASS_DEPTH_PASS"] <- 2966;
        }
        return ::jstatic["GL11.GL_STENCIL_PASS_DEPTH_PASS"];
    }
    function staticSet_GL_STENCIL_PASS_DEPTH_PASS(value) {
        ::jstatic["GL11.GL_STENCIL_PASS_DEPTH_PASS"] <- value;
        return value;
    };
    function staticGet_GL_STENCIL_REF() {
        if (!("GL11.GL_STENCIL_REF" in ::jstatic)) {
            ::jstatic["GL11.GL_STENCIL_REF"] <- 0;
            ::jstatic["GL11.GL_STENCIL_REF"] <- 2967;
        }
        return ::jstatic["GL11.GL_STENCIL_REF"];
    }
    function staticSet_GL_STENCIL_REF(value) {
        ::jstatic["GL11.GL_STENCIL_REF"] <- value;
        return value;
    };
    function staticGet_GL_STENCIL_VALUE_MASK() {
        if (!("GL11.GL_STENCIL_VALUE_MASK" in ::jstatic)) {
            ::jstatic["GL11.GL_STENCIL_VALUE_MASK"] <- 0;
            ::jstatic["GL11.GL_STENCIL_VALUE_MASK"] <- 2963;
        }
        return ::jstatic["GL11.GL_STENCIL_VALUE_MASK"];
    }
    function staticSet_GL_STENCIL_VALUE_MASK(value) {
        ::jstatic["GL11.GL_STENCIL_VALUE_MASK"] <- value;
        return value;
    };
    function staticGet_GL_STENCIL_WRITEMASK() {
        if (!("GL11.GL_STENCIL_WRITEMASK" in ::jstatic)) {
            ::jstatic["GL11.GL_STENCIL_WRITEMASK"] <- 0;
            ::jstatic["GL11.GL_STENCIL_WRITEMASK"] <- 2968;
        }
        return ::jstatic["GL11.GL_STENCIL_WRITEMASK"];
    }
    function staticSet_GL_STENCIL_WRITEMASK(value) {
        ::jstatic["GL11.GL_STENCIL_WRITEMASK"] <- value;
        return value;
    };
    function staticGet_GL_SUBTRACT() {
        if (!("GL11.GL_SUBTRACT" in ::jstatic)) {
            ::jstatic["GL11.GL_SUBTRACT"] <- 0;
            ::jstatic["GL11.GL_SUBTRACT"] <- 34023;
        }
        return ::jstatic["GL11.GL_SUBTRACT"];
    }
    function staticSet_GL_SUBTRACT(value) {
        ::jstatic["GL11.GL_SUBTRACT"] <- value;
        return value;
    };
    function staticGet_GL_TEXTURE_BINDING_2D() {
        if (!("GL11.GL_TEXTURE_BINDING_2D" in ::jstatic)) {
            ::jstatic["GL11.GL_TEXTURE_BINDING_2D"] <- 0;
            ::jstatic["GL11.GL_TEXTURE_BINDING_2D"] <- 32873;
        }
        return ::jstatic["GL11.GL_TEXTURE_BINDING_2D"];
    }
    function staticSet_GL_TEXTURE_BINDING_2D(value) {
        ::jstatic["GL11.GL_TEXTURE_BINDING_2D"] <- value;
        return value;
    };
    function staticGet_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDING() {
        if (!("GL11.GL_TEXTURE_COORD_ARRAY_BUFFER_BINDING" in ::jstatic)) {
            ::jstatic["GL11.GL_TEXTURE_COORD_ARRAY_BUFFER_BINDING"] <- 0;
            ::jstatic["GL11.GL_TEXTURE_COORD_ARRAY_BUFFER_BINDING"] <- 34970;
        }
        return ::jstatic["GL11.GL_TEXTURE_COORD_ARRAY_BUFFER_BINDING"];
    }
    function staticSet_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDING(value) {
        ::jstatic["GL11.GL_TEXTURE_COORD_ARRAY_BUFFER_BINDING"] <- value;
        return value;
    };
    function staticGet_GL_TEXTURE_COORD_ARRAY_POINTER() {
        if (!("GL11.GL_TEXTURE_COORD_ARRAY_POINTER" in ::jstatic)) {
            ::jstatic["GL11.GL_TEXTURE_COORD_ARRAY_POINTER"] <- 0;
            ::jstatic["GL11.GL_TEXTURE_COORD_ARRAY_POINTER"] <- 32914;
        }
        return ::jstatic["GL11.GL_TEXTURE_COORD_ARRAY_POINTER"];
    }
    function staticSet_GL_TEXTURE_COORD_ARRAY_POINTER(value) {
        ::jstatic["GL11.GL_TEXTURE_COORD_ARRAY_POINTER"] <- value;
        return value;
    };
    function staticGet_GL_TEXTURE_COORD_ARRAY_SIZE() {
        if (!("GL11.GL_TEXTURE_COORD_ARRAY_SIZE" in ::jstatic)) {
            ::jstatic["GL11.GL_TEXTURE_COORD_ARRAY_SIZE"] <- 0;
            ::jstatic["GL11.GL_TEXTURE_COORD_ARRAY_SIZE"] <- 32904;
        }
        return ::jstatic["GL11.GL_TEXTURE_COORD_ARRAY_SIZE"];
    }
    function staticSet_GL_TEXTURE_COORD_ARRAY_SIZE(value) {
        ::jstatic["GL11.GL_TEXTURE_COORD_ARRAY_SIZE"] <- value;
        return value;
    };
    function staticGet_GL_TEXTURE_COORD_ARRAY_STRIDE() {
        if (!("GL11.GL_TEXTURE_COORD_ARRAY_STRIDE" in ::jstatic)) {
            ::jstatic["GL11.GL_TEXTURE_COORD_ARRAY_STRIDE"] <- 0;
            ::jstatic["GL11.GL_TEXTURE_COORD_ARRAY_STRIDE"] <- 32906;
        }
        return ::jstatic["GL11.GL_TEXTURE_COORD_ARRAY_STRIDE"];
    }
    function staticSet_GL_TEXTURE_COORD_ARRAY_STRIDE(value) {
        ::jstatic["GL11.GL_TEXTURE_COORD_ARRAY_STRIDE"] <- value;
        return value;
    };
    function staticGet_GL_TEXTURE_COORD_ARRAY_TYPE() {
        if (!("GL11.GL_TEXTURE_COORD_ARRAY_TYPE" in ::jstatic)) {
            ::jstatic["GL11.GL_TEXTURE_COORD_ARRAY_TYPE"] <- 0;
            ::jstatic["GL11.GL_TEXTURE_COORD_ARRAY_TYPE"] <- 32905;
        }
        return ::jstatic["GL11.GL_TEXTURE_COORD_ARRAY_TYPE"];
    }
    function staticSet_GL_TEXTURE_COORD_ARRAY_TYPE(value) {
        ::jstatic["GL11.GL_TEXTURE_COORD_ARRAY_TYPE"] <- value;
        return value;
    };
    function staticGet_GL_TEXTURE_MATRIX() {
        if (!("GL11.GL_TEXTURE_MATRIX" in ::jstatic)) {
            ::jstatic["GL11.GL_TEXTURE_MATRIX"] <- 0;
            ::jstatic["GL11.GL_TEXTURE_MATRIX"] <- 2984;
        }
        return ::jstatic["GL11.GL_TEXTURE_MATRIX"];
    }
    function staticSet_GL_TEXTURE_MATRIX(value) {
        ::jstatic["GL11.GL_TEXTURE_MATRIX"] <- value;
        return value;
    };
    function staticGet_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES() {
        if (!("GL11.GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES" in ::jstatic)) {
            ::jstatic["GL11.GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES"] <- 0;
            ::jstatic["GL11.GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES"] <- 35215;
        }
        return ::jstatic["GL11.GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES"];
    }
    function staticSet_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES(value) {
        ::jstatic["GL11.GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES"] <- value;
        return value;
    };
    function staticGet_GL_TEXTURE_STACK_DEPTH() {
        if (!("GL11.GL_TEXTURE_STACK_DEPTH" in ::jstatic)) {
            ::jstatic["GL11.GL_TEXTURE_STACK_DEPTH"] <- 0;
            ::jstatic["GL11.GL_TEXTURE_STACK_DEPTH"] <- 2981;
        }
        return ::jstatic["GL11.GL_TEXTURE_STACK_DEPTH"];
    }
    function staticSet_GL_TEXTURE_STACK_DEPTH(value) {
        ::jstatic["GL11.GL_TEXTURE_STACK_DEPTH"] <- value;
        return value;
    };
    function staticGet_GL_VERTEX_ARRAY_BUFFER_BINDING() {
        if (!("GL11.GL_VERTEX_ARRAY_BUFFER_BINDING" in ::jstatic)) {
            ::jstatic["GL11.GL_VERTEX_ARRAY_BUFFER_BINDING"] <- 0;
            ::jstatic["GL11.GL_VERTEX_ARRAY_BUFFER_BINDING"] <- 34966;
        }
        return ::jstatic["GL11.GL_VERTEX_ARRAY_BUFFER_BINDING"];
    }
    function staticSet_GL_VERTEX_ARRAY_BUFFER_BINDING(value) {
        ::jstatic["GL11.GL_VERTEX_ARRAY_BUFFER_BINDING"] <- value;
        return value;
    };
    function staticGet_GL_VERTEX_ARRAY_POINTER() {
        if (!("GL11.GL_VERTEX_ARRAY_POINTER" in ::jstatic)) {
            ::jstatic["GL11.GL_VERTEX_ARRAY_POINTER"] <- 0;
            ::jstatic["GL11.GL_VERTEX_ARRAY_POINTER"] <- 32910;
        }
        return ::jstatic["GL11.GL_VERTEX_ARRAY_POINTER"];
    }
    function staticSet_GL_VERTEX_ARRAY_POINTER(value) {
        ::jstatic["GL11.GL_VERTEX_ARRAY_POINTER"] <- value;
        return value;
    };
    function staticGet_GL_VERTEX_ARRAY_SIZE() {
        if (!("GL11.GL_VERTEX_ARRAY_SIZE" in ::jstatic)) {
            ::jstatic["GL11.GL_VERTEX_ARRAY_SIZE"] <- 0;
            ::jstatic["GL11.GL_VERTEX_ARRAY_SIZE"] <- 32890;
        }
        return ::jstatic["GL11.GL_VERTEX_ARRAY_SIZE"];
    }
    function staticSet_GL_VERTEX_ARRAY_SIZE(value) {
        ::jstatic["GL11.GL_VERTEX_ARRAY_SIZE"] <- value;
        return value;
    };
    function staticGet_GL_VERTEX_ARRAY_STRIDE() {
        if (!("GL11.GL_VERTEX_ARRAY_STRIDE" in ::jstatic)) {
            ::jstatic["GL11.GL_VERTEX_ARRAY_STRIDE"] <- 0;
            ::jstatic["GL11.GL_VERTEX_ARRAY_STRIDE"] <- 32892;
        }
        return ::jstatic["GL11.GL_VERTEX_ARRAY_STRIDE"];
    }
    function staticSet_GL_VERTEX_ARRAY_STRIDE(value) {
        ::jstatic["GL11.GL_VERTEX_ARRAY_STRIDE"] <- value;
        return value;
    };
    function staticGet_GL_VERTEX_ARRAY_TYPE() {
        if (!("GL11.GL_VERTEX_ARRAY_TYPE" in ::jstatic)) {
            ::jstatic["GL11.GL_VERTEX_ARRAY_TYPE"] <- 0;
            ::jstatic["GL11.GL_VERTEX_ARRAY_TYPE"] <- 32891;
        }
        return ::jstatic["GL11.GL_VERTEX_ARRAY_TYPE"];
    }
    function staticSet_GL_VERTEX_ARRAY_TYPE(value) {
        ::jstatic["GL11.GL_VERTEX_ARRAY_TYPE"] <- value;
        return value;
    };
    function staticGet_GL_VIEWPORT() {
        if (!("GL11.GL_VIEWPORT" in ::jstatic)) {
            ::jstatic["GL11.GL_VIEWPORT"] <- 0;
            ::jstatic["GL11.GL_VIEWPORT"] <- 2978;
        }
        return ::jstatic["GL11.GL_VIEWPORT"];
    }
    function staticSet_GL_VIEWPORT(value) {
        ::jstatic["GL11.GL_VIEWPORT"] <- value;
        return value;
    };
    function staticGet_GL_WRITE_ONLY() {
        if (!("GL11.GL_WRITE_ONLY" in ::jstatic)) {
            ::jstatic["GL11.GL_WRITE_ONLY"] <- 0;
            ::jstatic["GL11.GL_WRITE_ONLY"] <- 35001;
        }
        return ::jstatic["GL11.GL_WRITE_ONLY"];
    }
    function staticSet_GL_WRITE_ONLY(value) {
        ::jstatic["GL11.GL_WRITE_ONLY"] <- value;
        return value;
    };
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
}


