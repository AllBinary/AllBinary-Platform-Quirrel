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
// package org.allbinary.opengles

::GLUtil <- class(::JObject) {
    static jclassname = "GLUtil";
    static jpackage = "org.allbinary.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "GLUtil"];
    BYTES_PER_FLOAT = 0;
    NULL_FLOAT_BUFFER = null;

    function initFields_GLUtil() {
        this.BYTES_PER_FLOAT = 4;
        this.NULL_FLOAT_BUFFER = ::ByteBuffer.allocateDirect_1(0).asFloatBuffer_0();
    }

    function jinit_GLUtil_0() {
        if (::GLUtil.jclinitstate[0] != 3) ::jclinit(::GLUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GLUtil();
        return this;
    }
    function staticGet_instance() {
        if (::GLUtil.jclinitstate[0] != 3) {
            ::jclinit(::GLUtil);
            if (!("GLUtil.instance" in ::jstatic)) {
                ::jstatic["GLUtil.instance"] <- null;
                ::jstatic["GLUtil.instance"] <- ::GLUtil().jinit_GLUtil_0();
            }
        }
        return ::jstatic["GLUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::GLUtil.jclinitstate[0] != 3) ::jclinit(::GLUtil);
        ::jstatic["GLUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GLUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GLUtil.staticGet_instance();
    }
    

    function makeFloatBuffer3_3(p_a, p_b, p_c) {
        local b = ::ByteBuffer.allocateDirect_1(::jint(3 * this.BYTES_PER_FLOAT));
        b.order_1(::ByteOrder.nativeOrder_0());
        local buffer = b.asFloatBuffer_0();
        buffer.put_1(p_a);
        buffer.put_1(p_b);
        buffer.put_1(p_c);
        this.position_2(buffer, 0);
        return buffer;
    }
    

    function makeFloatBuffer4_4(p_a, p_b, p_c, p_d) {
        local b = ::ByteBuffer.allocateDirect_1(::jint(4 * this.BYTES_PER_FLOAT));
        b.order_1(::ByteOrder.nativeOrder_0());
        local buffer = b.asFloatBuffer_0();
        buffer.put_1(p_a);
        buffer.put_1(p_b);
        buffer.put_1(p_c);
        buffer.put_1(p_d);
        this.position_2(buffer, 0);
        return buffer;
    }
    

    function makeFloatBuffer_1(byteBuffer) {
        local b = ::ByteBuffer.allocateDirect_1((byteBuffer.limit_0() * this.BYTES_PER_FLOAT));
        b.order_1(::ByteOrder.nativeOrder_0());
        local buffer = b.asFloatBuffer_0();
        local unsigned = 0;
        local v = 0.0;
        while (byteBuffer.hasRemaining_0()) {
            unsigned = ((::jint(byteBuffer.get_0())) & 0xFF);
            v = ::jtofloat(::jfdiv((::jtofloat(unsigned)), ::jtofloat(255.0)));
            buffer.put_1(v);
        }
        this.position_2(buffer, 0);
        return buffer;
    }
    

    function position_2(buffer, newPosition) {
        return buffer.position_1(newPosition);
    }
    

    function rotateUVs_4(uvs, angleDegrees, pivotU, pivotV) {
        local angleRad = ::Math.toRadians_1(angleDegrees);
        local cosA = ::Math.cos_1(angleRad);
        local sinA = ::Math.sin_1(angleRad);
        for (local i = 0; (i < uvs.len()); i += (i <= 2147483645 ? 2 : 2 - 4294967296)) {
            local u = uvs[i];
            local v = uvs[::jint(i + 1)];
            local du = ::jtofloat(u - pivotU);
            local dv = ::jtofloat(v - pivotV);
            local ru = ::jtofloat(::jtofloat((((du * cosA) - (dv * sinA)))) + pivotU);
            local rv = ::jtofloat(::jtofloat((((du * sinA) + (dv * cosA)))) + pivotV);
            uvs[i] = ru;
            uvs[::jint(i + 1)] = rv;
        }
    }
}


