// Generated Code Do Not Modify
// package org.allbinary.util

//This is a very fast and simple resizable list.
::BasicArrayList <- class(::JObject) {
    static jclassname = "BasicArrayList";
    static jpackage = "org.allbinary.util";
    static jinterfaces = " ";
    arrayUtil = null;
    objectArray = null;
    currentIndex = 0;

    function initFields_BasicArrayList() {
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        ;
        this.currentIndex = 0;
    }
    function staticGet_SIZE() {
        if (!("BasicArrayList.SIZE" in ::jstatic)) {
            ::jstatic["BasicArrayList.SIZE"] <- null;
            ::jstatic["BasicArrayList.SIZE"] <- ", Size: ";
        }
        return ::jstatic["BasicArrayList.SIZE"];
    }
    function staticSet_SIZE(value) {
        ::jstatic["BasicArrayList.SIZE"] <- value;
        return value;
    };
    

    function jinit_BasicArrayList_1(objectArray) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicArrayList();
        this.objectArray = objectArray;
        return this;
    }
    

    function addAt_2(index, element) {
        if (((index > this.currentIndex) || (index < 0))) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(::CommonLabels.getInstance_0().INDEX_LABEL);
            stringBuffer.appendint_1(index);
            stringBuffer.append_1(::BasicArrayList.staticGet_SIZE());
            stringBuffer.appendint_1(this.currentIndex);
            throw ::IndexOutOfBoundsException().jinit_IndexOutOfBoundsException_1(::jcall(stringBuffer, "toString_0"));
        }
        this.ensureCapacity_1(::jint(this.currentIndex + 1));
        ::System.arraycopy_5(this.objectArray, index, this.objectArray, ::jint(index + 1), ::jint(this.currentIndex - index));
        this.objectArray[index] = element;
        this.currentIndex += (this.currentIndex != 2147483647 ? 1 : -4294967295);
    }
    

    function add_1(anyType) {
        this.ensureCapacity_1(::jint(this.currentIndex + 1));
        this.objectArray[this.currentIndex++] = anyType;
        return true;
    }
    

    function removeAt_1(index) {
        if ((index >= this.currentIndex)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(::CommonLabels.getInstance_0().INDEX_LABEL);
            stringBuffer.appendint_1(index);
            stringBuffer.append_1(::BasicArrayList.staticGet_SIZE());
            stringBuffer.appendint_1(this.currentIndex);
            throw ::IndexOutOfBoundsException().jinit_IndexOutOfBoundsException_1(::jcall(stringBuffer, "toString_0"));
        }
        local oldValue = this.objectArray[index];
        local numMoved = ::jint(::jint(this.currentIndex - index) - 1);
        if ((numMoved > 0)) {
            ::System.arraycopy_5(this.objectArray, ::jint(index + 1), this.objectArray, index, numMoved);
        }
        this.objectArray[--this.currentIndex] = null;
        return oldValue;
    }
    

    function remove_1(anyType) {
        if ((anyType == null)) {
            for (local index = 0; (index < this.currentIndex); index++) {
                if ((this.objectArray[index] == null)) {
                    local numMoved = ::jint(::jint(this.currentIndex - index) - 1);
                    if ((numMoved > 0)) {
                        ::System.arraycopy_5(this.objectArray, ::jint(index + 1), this.objectArray, index, numMoved);
                    }
                    this.objectArray[--this.currentIndex] = null;
                    return true;
                }
            }
        } else {
            for (local index = 0; (index < this.currentIndex); index++) {
                if (((anyType == this.objectArray[index]) || ::jcall(anyType, "equals_1", this.objectArray[index]))) {
                    local numMoved = ::jint(::jint(this.currentIndex - index) - 1);
                    if ((numMoved > 0)) {
                        ::System.arraycopy_5(this.objectArray, ::jint(index + 1), this.objectArray, index, numMoved);
                    }
                    this.objectArray[--this.currentIndex] = null;
                    return true;
                }
            }
        }
        return false;
    }
    

    function removeAll2_1(list) {
        local result = true;
        local size = list.size_0();
        for (local index = 0; (index < size); index++) {
            if (this.remove_1(list.get_1(index))) {
            } else {
                result = false;
            }
        }
        return result;
    }
    

    function addAll2_1(list) {
        this.ensureCapacity_1((this.currentIndex + list.currentIndex));
        local listSize = list.currentIndex;
        for (local index = 0; (index < listSize); index++) {
            this.objectArray[this.currentIndex++] = list.objectArray[index];
        }
        return true;
    }
    

    function addAllList_1(list) {
        local newObjectArray = list.toArray_0();
        return this.addAll_1(newObjectArray);
    }
    

    function addAll_1(newObjectArray) {
        local numSize = newObjectArray.len();
        this.ensureCapacity_1(::jint(this.currentIndex + numSize));
        ::System.arraycopy_5(newObjectArray, 0, this.objectArray, this.currentIndex, numSize);
        this.currentIndex = ::jint(this.currentIndex + numSize);
        return (numSize != 0);
    }
    

    function ensureCapacity_1(minSize) {
        local oldCapacity = this.objectArray.len();
        if ((minSize > oldCapacity)) {
            local newCapacity = ::jint((((::jint(oldCapacity * 3)) >> (1 & 31))) + 1);
            if ((newCapacity < minSize)) {
                newCapacity = minSize;
            }
            this.objectArray = this.arrayUtil.copyOf_2(this.objectArray, newCapacity);
        }
    }
    

    function trimToSize_0() {
        local oldCapacity = this.objectArray.len();
        if ((this.currentIndex < oldCapacity)) {
            this.objectArray = this.arrayUtil.copyOf_2(this.objectArray, this.currentIndex);
        }
    }
    

    function indexOf_1(anyType) {
        if ((anyType == null)) {
            for (local i = 0; (i < this.currentIndex); i++) {
                if ((this.objectArray[i] == null)) {
                    return i;
                }
            }
        } else {
            for (local i = 0; (i < this.currentIndex); i++) {
                if (::jcall(anyType, "equals_1", this.objectArray[i])) {
                    return i;
                }
            }
        }
        return ::jint(-1);
    }
    

    function lastIndexOf_1(anyType) {
        if ((anyType == null)) {
            for (local i = ::jint(this.currentIndex - 1); (i >= 0); i--) {
                if ((this.objectArray[i] == null)) {
                    return i;
                }
            }
        } else {
            for (local i = ::jint(this.currentIndex - 1); (i >= 0); i--) {
                if (::jcall(anyType, "equals_1", this.objectArray[i])) {
                    return i;
                }
            }
        }
        return ::jint(-1);
    }
    

    function get_1(index) {
        if ((index >= this.currentIndex)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(::CommonLabels.getInstance_0().INDEX_LABEL);
            stringBuffer.appendint_1(index);
            stringBuffer.append_1(::BasicArrayList.staticGet_SIZE());
            stringBuffer.appendint_1(this.currentIndex);
            throw ::IndexOutOfBoundsException().jinit_IndexOutOfBoundsException_1(::jcall(stringBuffer, "toString_0"));
        }
        return this.objectArray[index];
    }
    

    function set_2(index, element) {
        if ((index >= this.currentIndex)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(::CommonLabels.getInstance_0().INDEX_LABEL);
            stringBuffer.appendint_1(index);
            stringBuffer.append_1(::BasicArrayList.staticGet_SIZE());
            stringBuffer.appendint_1(this.currentIndex);
            throw ::IndexOutOfBoundsException().jinit_IndexOutOfBoundsException_1(::jcall(stringBuffer, "toString_0"));
        }
        local oldValue = this.objectArray[index];
        this.objectArray[index] = element;
        return oldValue;
    }
    

    function clear_0() {
        for (local i = 0; (i < this.currentIndex); i++) {
            this.objectArray[i] = null;
        }
        this.currentIndex = 0;
    }
    

    function size_0() {
        return this.currentIndex;
    }
    

    function isEmpty_0() {
        return (this.currentIndex == 0);
    }
    

    function contains_1(anyType) {
        return (this.indexOf_1(anyType) >= 0);
    }
    

    function toArray_0() {
        return this.arrayUtil.copyOf_2(this.objectArray, this.currentIndex);
    }
    

    function toArrayType_1(objectArray) {
        if ((objectArray.len() < this.currentIndex)) {
            return this.arrayUtil.copyOfType_3(this.objectArray, this.currentIndex, ::jgetclass(objectArray));
        }
        ::System.arraycopy_5(this.objectArray, 0, objectArray, 0, this.currentIndex);
        if ((objectArray.len() > this.currentIndex)) {
            objectArray[this.currentIndex] = null;
        }
        return objectArray;
    }
    

    function clone_0() {
        local size = this.size_0();
        local list = ::BasicArrayListS().jinit_BasicArrayListS_1(size);
        local anyType = null;
        for (local index = 0; (index < size); index++) {
            anyType = this.objectArray[index];
            list.add_1(anyType);
        }
        return list;
    }
    

    function toString_0() {
        local COMMA_SEP = ::CommonSeps.getInstance_0().COMMA_SEP;
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        for (local index = 0; (index < this.currentIndex); index++) {
            stringBuffer.append_1(::jcall(this.objectArray[index], "toString_0"));
            stringBuffer.append_1(COMMA_SEP);
        }
        return ::jcall(stringBuffer, "toString_0");
    }
}


