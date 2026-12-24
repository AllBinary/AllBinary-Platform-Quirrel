// Generated Code Do Not Modify
// package org.allbinary.util

::ArrayUtil <- class(::JObject) {
    static jclassname = "ArrayUtil";
    static jpackage = "org.allbinary.util";
    static jinterfaces = " ";
    static jclinitstate = [0, "ArrayUtil"];
    mathUtil = null;

    function initFields_ArrayUtil() {
        this.mathUtil = ::MathUtil.getInstance_0();
    }

    function jinit_ArrayUtil_0() {
        if (::ArrayUtil.jclinitstate[0] != 3) ::jclinit(::ArrayUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ArrayUtil();
        return this;
    }
    function staticGet_instance() {
        if (::ArrayUtil.jclinitstate[0] != 3) {
            ::jclinit(::ArrayUtil);
            if (!("ArrayUtil.instance" in ::jstatic)) {
                ::jstatic["ArrayUtil.instance"] <- null;
                ::jstatic["ArrayUtil.instance"] <- ::ArrayUtil().jinit_ArrayUtil_0();
            }
        }
        return ::jstatic["ArrayUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ArrayUtil.jclinitstate[0] != 3) ::jclinit(::ArrayUtil);
        ::jstatic["ArrayUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ArrayUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ArrayUtil.staticGet_instance();
    }
    

    function copyOf_2(original, newLength) {
        return this.copyOfType_3(original, newLength, ::jgetclass(original));
    }
    

    function copyOfType_3(original, newLength, newType) {
        local copy = ::jnewarray(newLength, null);
        ::System.arraycopy_5(original, 0, copy, 0, this.mathUtil.min_2(original.len(), newLength));
        return copy;
    }
    

    function copyOfbyte_2(original, newLength) {
        local copy = ::jnewarray(newLength, 0);
        ::System.arraycopy_5(original, 0, copy, 0, this.mathUtil.min_2(original.len(), newLength));
        return copy;
    }
    

    function copyOfshort_2(original, newLength) {
        local copy = ::jnewarray(newLength, 0);
        ::System.arraycopy_5(original, 0, copy, 0, this.mathUtil.min_2(original.len(), newLength));
        return copy;
    }
    

    function copyOfint_2(original, newLength) {
        local copy = ::jnewarray(newLength, 0);
        ::System.arraycopy_5(original, 0, copy, 0, this.mathUtil.min_2(original.len(), newLength));
        return copy;
    }
    

    function copyOflong_2(original, newLength) {
        local copy = ::jnewarray(newLength, 0);
        ::System.arraycopy_5(original, 0, copy, 0, this.mathUtil.min_2(original.len(), newLength));
        return copy;
    }
    

    function copyOfchar_2(original, newLength) {
        local copy = ::jnewarray(newLength, 0);
        ::System.arraycopy_5(original, 0, copy, 0, this.mathUtil.min_2(original.len(), newLength));
        return copy;
    }
    

    function copyOffloat_2(original, newLength) {
        local copy = ::jnewarray(newLength, 0.0);
        ::System.arraycopy_5(original, 0, copy, 0, this.mathUtil.min_2(original.len(), newLength));
        return copy;
    }
    

    function copyOfdouble_2(original, newLength) {
        local copy = ::jnewarray(newLength, 0.0);
        ::System.arraycopy_5(original, 0, copy, 0, this.mathUtil.min_2(original.len(), newLength));
        return copy;
    }
    

    function copyOfboolean_2(original, newLength) {
        local copy = ::jnewarray(newLength, false);
        ::System.arraycopy_5(original, 0, copy, 0, this.mathUtil.min_2(original.len(), newLength));
        return copy;
    }
    

    function reverse_1(intArray) {
        local length = ::jint(intArray.len() - 1);
        local temp = 0;
        local size = (length / 2);
        for (local index = 0; (index <= size); index += (index != 2147483647 ? 1 : -4294967295)) {
            temp = intArray[index];
            intArray[index] = intArray[::jint(length - index)];
            intArray[::jint(length - index)] = temp;
        }
    }
    

    function flip_3(intArray, width, height) {
        local length = ::jint(height - 1);
        local temp = 0;
        local index = 0;
        local rowIndex = 0;
        for (local y = 0; (y <= (length / 2)); y += (y != 2147483647 ? 1 : -4294967295)) {
            for (local x = 0; (x < width); x++) {
                rowIndex = (::jint((::jint(length - y)) * width));
                index = ::jint(x + (::jint(y * width)));
                temp = intArray[index];
                intArray[index] = intArray[::jint(rowIndex + x)];
                intArray[::jint(rowIndex + x)] = temp;
            }
        }
    }
    

    function toStringFromTwoDimensionaArray_1(twoDimensionalIntArray) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local commonSeps = ::CommonSeps.getInstance_0();
        local endIndex = twoDimensionalIntArray.len();
        local endIndex2 = twoDimensionalIntArray[0].len();
        for (local index = 0; (index < endIndex); index++) {
            stringBuffer.append_1(commonSeps.BRACE_OPEN);
            for (local index2 = 0; (index2 < endIndex2); index2++) {
                stringBuffer.appendint_1(twoDimensionalIntArray[index][index2]);
                stringBuffer.append_1(commonSeps.COMMA_SEP);
            }
            stringBuffer.append_1(commonSeps.BRACE_CLOSE);
            stringBuffer.append_1(commonSeps.NEW_LINE);
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function toStringFromObjectArray_1(objectArray) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local commonSeps = ::CommonSeps.getInstance_0();
        for (local index = 0; (index < objectArray.len()); index++) {
            stringBuffer.append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", objectArray[index]));
            stringBuffer.append_1(commonSeps.COMMA_SEP);
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function toStringFromByteArray_1(byteArray) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local commonSeps = ::CommonSeps.getInstance_0();
        for (local index = 0; (index < byteArray.len()); index++) {
            stringBuffer.appendbyte_1(byteArray[index]);
            stringBuffer.append_1(commonSeps.COMMA_SEP);
        }
        return ::jcall(stringBuffer, "toString_0");
    }
}


