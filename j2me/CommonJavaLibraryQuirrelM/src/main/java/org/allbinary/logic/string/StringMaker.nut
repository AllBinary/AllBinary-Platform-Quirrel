// Generated Code Do Not Modify
// package org.allbinary.logic.string

::StringMaker <- class(::JObject) {
    static jclassname = "StringMaker";
    static jpackage = "org.allbinary.logic.string";
    static jinterfaces = " ";
    charArray = null;
    currentLength = 0;

    function initFields_StringMaker() {
        ;
        this.currentLength = 0;
    }
    

    function jinit_StringMaker_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StringMaker();
        this.charArray = ::jnewarray(20, 0);
        return this;
    }
    

    function append_1(string) {
        local stringLength = ::jcall(string, "length_0");
        this.ensureCapacity_1(::jint(this.currentLength + stringLength));
        ::jcall(string, "getChars_4", 0, stringLength, this.charArray, this.currentLength);
        this.currentLength = ::jint(this.currentLength + stringLength);
        return this;
    }
    

    function appendchar_1(c) {
        this.ensureCapacity_1(::jint(this.currentLength + 1));
        this.charArray[this.currentLength++] = c;
        return this;
    }
    

    function appendCharArray_3(charArray, start, end) {
        this.ensureCapacity_1(::jint(this.currentLength + (::jint(end - start))));
        for (local index = start; (index < end); index++) {
            this.charArray[this.currentLength++] = charArray[index];
        }
        return this;
    }
    

    function appendbyte_1(b) {
        this.append_1(::Integer.toString_1(b));
        return this;
    }
    

    function appendshort_1(b) {
        this.append_1(::Integer.toString_1(b));
        return this;
    }
    

    function appendint_1(i) {
        this.append_1(::Integer.toString_1(i));
        return this;
    }
    

    function appendlong_1(l) {
        this.append_1(::Long.toString_1(l));
        return this;
    }
    

    function appendfloat_1(f) {
        this.append_1(::Float.toString_1(f));
        return this;
    }
    

    function appendboolean_1(bool) {
        if (bool) {
            this.ensureCapacity_1(::jint(this.currentLength + 4));
            this.charArray[this.currentLength++] = 't';
            this.charArray[this.currentLength++] = 'r';
            this.charArray[this.currentLength++] = 'u';
            this.charArray[this.currentLength++] = 'e';
        } else {
            this.ensureCapacity_1(::jint(this.currentLength + 5));
            this.charArray[this.currentLength++] = 'f';
            this.charArray[this.currentLength++] = 'a';
            this.charArray[this.currentLength++] = 'l';
            this.charArray[this.currentLength++] = 's';
            this.charArray[this.currentLength++] = 'e';
        }
        return this;
    }
    

    function ensureCapacity_1(minSize) {
        local oldCapacity = this.charArray.len();
        if ((minSize > oldCapacity)) {
            local newCapacity = ::jint(oldCapacity * 3);
            if ((newCapacity < minSize)) {
                newCapacity = minSize;
            }
            local copy = ::jnewarray(newCapacity, 0);
            local min = this.min_2(this.charArray.len(), newCapacity);
            ::System.arraycopy_5(this.charArray, 0, copy, 0, min);
            this.charArray = copy;
        }
    }
    

    function min_2(value, value2) {
        return (((value <= value2)) ? value : value2);
    }
    

    function delete_2(start, end) {
        this.currentLength = ::jint(this.currentLength - (::jint(end - start)));
        return this;
    }
    

    function length_0() {
        return this.currentLength;
    }
    

    function toString_0() {
        return ::jnewstring(this.charArray, 0, this.currentLength);
    }
}


