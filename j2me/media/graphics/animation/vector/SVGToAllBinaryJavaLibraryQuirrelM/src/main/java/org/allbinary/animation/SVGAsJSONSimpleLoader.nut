/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.animation

::SVGAsJSONSimpleLoader <- class(::JObject) {
    static jclassname = "SVGAsJSONSimpleLoader";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";
    static jclinitstate = [0, "SVGAsJSONSimpleLoader"];
    graphicsStrings = null;
    shapeTypeFactory = null;
    KEY_SVG = null;
    KEY_X1 = null;
    KEY_Y1 = null;
    KEY_X2 = null;
    KEY_Y2 = null;
    KEY_CX = null;
    KEY_CY = null;
    KEY_R = null;
    KEY_X = null;
    KEY_Y = null;
    ERROR_PARSE_SVG_JSON = null;
    ERROR_MISSING_KEY_PREFIX = null;
    ERROR_INVALID_NUMBER_PREFIX = null;
    ERROR_EXPECTED_OBJECT_PREFIX = null;
    EMPTY_POINTS = null;
    SHAPE_SEPARATOR = null;
    CIRCLE_SEGMENTS = 0;

    function initFields_SVGAsJSONSimpleLoader() {
        this.graphicsStrings = ::GraphicsStrings.getInstance_0();
        this.shapeTypeFactory = ::ShapeTypeFactory.getInstance_0();
        this.KEY_SVG = "svg";
        this.KEY_X1 = "x1";
        this.KEY_Y1 = "y1";
        this.KEY_X2 = "x2";
        this.KEY_Y2 = "y2";
        this.KEY_CX = "cx";
        this.KEY_CY = "cy";
        this.KEY_R = "r";
        this.KEY_X = ::PositionStrings.getInstance_0().X;
        this.KEY_Y = ::PositionStrings.getInstance_0().Y;
        this.ERROR_PARSE_SVG_JSON = "Unable to parse SVG JSON";
        this.ERROR_MISSING_KEY_PREFIX = "Missing key: ";
        this.ERROR_INVALID_NUMBER_PREFIX = "Invalid number for key: ";
        this.ERROR_EXPECTED_OBJECT_PREFIX = "Expected object for: ";
        this.EMPTY_POINTS = ::PrimitiveIntUtil.getTwoDimensionalArrayInstance_0();
        this.SHAPE_SEPARATOR = [1000, 1000];
        this.CIRCLE_SEGMENTS = 16;
    }

    function jinit_SVGAsJSONSimpleLoader_0() {
        if (::SVGAsJSONSimpleLoader.jclinitstate[0] != 3) ::jclinit(::SVGAsJSONSimpleLoader);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SVGAsJSONSimpleLoader();
        return this;
    }
    function staticGet_instance() {
        if (::SVGAsJSONSimpleLoader.jclinitstate[0] != 3) {
            ::jclinit(::SVGAsJSONSimpleLoader);
            if (!("SVGAsJSONSimpleLoader.instance" in ::jstatic)) {
                ::jstatic["SVGAsJSONSimpleLoader.instance"] <- null;
                ::jstatic["SVGAsJSONSimpleLoader.instance"] <- ::SVGAsJSONSimpleLoader().jinit_SVGAsJSONSimpleLoader_0();
            }
        }
        return ::jstatic["SVGAsJSONSimpleLoader.instance"];
    }
    function staticSet_instance(value) {
        if (::SVGAsJSONSimpleLoader.jclinitstate[0] != 3) ::jclinit(::SVGAsJSONSimpleLoader);
        ::jstatic["SVGAsJSONSimpleLoader.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SVGAsJSONSimpleLoader, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SVGAsJSONSimpleLoader.staticGet_instance();
    }
    

    function load_1(svgAsJson) {
        if ((svgAsJson == null)) {
            return this.EMPTY_POINTS;
        }
        try {
            local root = ::JSONObject().jinit_JSONObject_1(svgAsJson);
            local svgValue = root.opt_1(this.KEY_SVG);
            local svg = ((svgValue == null) ? root : this.asObject_2(svgValue, this.KEY_SVG));
            local pointVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local objectArray = svg.keysAsArray_0();
            local size = objectArray.len();
            for (local index = 0; (index < size); index++) {
                local key = objectArray[index];
                local value = svg.opt_1(key);
                if (::jcall(this.shapeTypeFactory.KEY_LINE, "equals_1", key)) {
                    this.addShapes_3(pointVector, value, this.shapeTypeFactory.LINE);
                } else if (::jcall(this.shapeTypeFactory, "equals_1", key)) {
                    this.addShapes_3(pointVector, value, this.shapeTypeFactory.CIRCLE);
                } else if ((::jcall(this.shapeTypeFactory.KEY_RECT, "equals_1", key) || ::jcall(this.shapeTypeFactory.KEY_RECTANGLE, "equals_1", key))) {
                    this.addShapes_3(pointVector, value, this.shapeTypeFactory.RECTANGLE);
                }
            }
            return this.toPoints_1(pointVector);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "JSONException")) {
                local e = jcaught0;
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_2(this.ERROR_PARSE_SVG_JSON, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function addShapes_3(pointVector, value, shapeType) {
        if (::jinstanceof(value, "JSONArray")) {
            local array_ = value;
            local size = ::jcall(array_, "length_0");
            for (local index = 0; (index < size); index++) {
                this.addShape_3(pointVector, array_.opt_1(index), shapeType);
            }
        } else {
            this.addShape_3(pointVector, value, shapeType);
        }
    }
    

    function addShape_3(pointVector, value, shapeType) {
        local shape = this.asObject_2(value, ::jcall(shapeType, "getName_0"));
        if ((shapeType == this.shapeTypeFactory.LINE)) {
            this.addLine_2(pointVector, shape);
        } else if ((shapeType == this.shapeTypeFactory.CIRCLE)) {
            this.addCircle_2(pointVector, shape);
        } else {
            this.addRectangle_2(pointVector, shape);
        }
    }
    

    function addLine_2(pointVector, line) {
        this.addPoint_3(pointVector, this.readInt_2(line, this.KEY_X1), this.readInt_2(line, this.KEY_Y1));
        this.addPoint_3(pointVector, this.readInt_2(line, this.KEY_X2), this.readInt_2(line, this.KEY_Y2));
        this.addSeparator_1(pointVector);
    }
    

    function addCircle_2(pointVector, circle) {
        local cx = this.readInt_2(circle, this.KEY_CX);
        local cy = this.readInt_2(circle, this.KEY_CY);
        local radius = this.readInt_2(circle, this.KEY_R);
        for (local index = 0; (index <= this.CIRCLE_SEGMENTS); index += (index != 2147483647 ? 1 : -4294967295)) {
            local angle = ::jfdiv((((::Math.staticGet_PI() * 2.0) * (index).tofloat())), ((this.CIRCLE_SEGMENTS).tofloat()).tofloat());
            local x = ::jint(::Math.round_1(((cx).tofloat() + ((::Math.cos_1(angle) * (radius).tofloat())))));
            local y = ::jint(::Math.round_1(((cy).tofloat() + ((::Math.sin_1(angle) * (radius).tofloat())))));
            this.addPoint_3(pointVector, x, y);
        }
        this.addSeparator_1(pointVector);
    }
    

    function addRectangle_2(pointVector, rectangle) {
        local x = this.readInt_3(rectangle, this.KEY_X, 0);
        local y = this.readInt_3(rectangle, this.KEY_Y, 0);
        local width = this.readInt_2(rectangle, this.graphicsStrings.WIDTH);
        local height = this.readInt_2(rectangle, this.graphicsStrings.HEIGHT);
        this.addPoint_3(pointVector, x, y);
        this.addPoint_3(pointVector, ::jint(x + width), y);
        this.addPoint_3(pointVector, ::jint(x + width), ::jint(y + height));
        this.addPoint_3(pointVector, x, ::jint(y + height));
        this.addPoint_3(pointVector, x, y);
        this.addSeparator_1(pointVector);
    }
    

    function addPoint_3(pointVector, x, y) {
        pointVector.add_1([x, y]);
    }
    

    function addSeparator_1(pointVector) {
        pointVector.add_1([this.SHAPE_SEPARATOR[0], this.SHAPE_SEPARATOR[1]]);
    }
    

    function readInt_2(anyType, key) {
        local value = anyType.get_1(key);
        if ((value == null)) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1((this.ERROR_MISSING_KEY_PREFIX + key));
        }
        return this.toInt_2(value, key);
    }
    

    function readInt_3(anyType, key, defaultValue) {
        try {
            if (anyType.has_1(key)) {
                local value = anyType.get_1(key);
                return this.toInt_2(value, key);
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            e.printStackTrace_0();
            } else {
                throw jcaught1;
            }
        }
        return defaultValue;
    }
    

    function toInt_2(value, key) {
        if (::jinstanceof(value, "Number")) {
            return ::jint(::Math.round_1(::jcall((value), "doubleValue_0")));
        }
        if (::jinstanceof(value, "String")) {
            return ::jint(::Math.round_1(::Double.parseDouble_1(value)));
        }
        throw ::IllegalArgumentException().jinit_IllegalArgumentException_1((this.ERROR_INVALID_NUMBER_PREFIX + key));
    }
    

    function asObject_2(value, name) {
        if (::jinstanceof(value, "JSONObject")) {
            return value;
        }
        throw ::IllegalArgumentException().jinit_IllegalArgumentException_1((this.ERROR_EXPECTED_OBJECT_PREFIX + name));
    }
    

    function toPoints_1(pointVector) {
        if ((pointVector.size_0() == 0)) {
            return this.EMPTY_POINTS;
        }
        local points = ::jnewarray2(pointVector.size_0(), 2, 0);
        for (local index = 0; (index < pointVector.size_0()); index++) {
            local point = pointVector.get_1(index);
            points[index] = point;
        }
        return points;
    }
    

    function main_1(args) {
        if (::SVGAsJSONSimpleLoader.jclinitstate[0] != 3) ::jclinit(::SVGAsJSONSimpleLoader);
        local svgAsJson = ((((((((("{\"svg\": {\n" + "    \"rect\": {\n") + "        \"width\": 20,\n") + "        \"fill\": \"#008c00\",\n") + "        \"height\": 20\n") + "    },\n") + "    \"xmlns\": \"http://www.w3.org/2000/svg\",\n") + "    \"width\": 20,\n") + "    \"height\": 20\n") + "}}\n");
        local points = ::SVGAsJSONSimpleLoader.getInstance_0().load_1(svgAsJson);
        local stringBuilder = ::StringMaker().jinit_StringMaker_0();
        local size = points.len();
        for (local index = 0; (index < size); index++) {
            local size2 = points[index].len();
            for (local index2 = 0; (index2 < size2); index2++) {
                stringBuilder.appendint_1(points[index][index2]);
                stringBuilder.append_1(::CommonSeps.getInstance_0().COMMA);
            }
        }
        ::System.staticGet_out().println_1(::jcall(stringBuilder, "toString_0"));
    }
}


