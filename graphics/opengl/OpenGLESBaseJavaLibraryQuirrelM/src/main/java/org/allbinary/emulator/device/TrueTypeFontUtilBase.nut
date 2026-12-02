/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.emulator.device

::TrueTypeFontUtilBase <- class(::JObject) {
    static jclassname = "TrueTypeFontUtilBase";
    static jpackage = "org.allbinary.emulator.device";
    static jinterfaces = " ";
    shortPattern = null;
    patternAsBytes = null;
    pattern = null;
    charArray = null;
    _characterWidth = null;
    characterArray = null;
    size = 0;
    lastCapIndex = 0;
    currentFont = null;
    scale = 0;
    CELLS_PER_ROW = 0;
    fontSize = 0;
    baseCharWidth = 0;
    cellSize = 0;
    textureSize = 0;
    actualCellsPerRow = 0;

    function initFields_TrueTypeFontUtilBase() {
        ;
        this.patternAsBytes = [32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 32, 32, 32, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 32, 32, 32, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 32, 32, 32, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 32, 32, 32, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 32, 32, 32, 33, 36, 37, 96, ::jbyte(::jint(-62)), ::jbyte(::jint(-84)), ::jbyte(::jint(-62)), ::jbyte(::jint(-84)), 34, ::jbyte(::jint(-62)), ::jbyte(::jint(-93)), ::jbyte(::jint(-62)), ::jbyte(::jint(-93)), 94, 38, 42, 40, 32, 32, 32, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 32, 32, 32, 64, 126, 44, 47, 60, 62, 92, 124, ::jbyte(::jint(-62)), ::jbyte(::jint(-82)), ::jbyte(::jint(-62)), ::jbyte(::jint(-82)), ::jbyte(::jint(-62)), ::jbyte(::jint(-87)), ::jbyte(::jint(-62)), ::jbyte(::jint(-87))];
        this.pattern = ::jnewstring(this.patternAsBytes);
        this.charArray = [0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x6f, 0x50, 0x56, 0x6b, 0x51, 0x52, 0x5a, 0x6a, 0x5c, 0x60, 0x5b, 0x62, 0x72, 0x63, 0x4b, 0x73, 0x1, 0x2, 0x3, 0x4, 0x5, 0x6, 0x7, 0x8, 0x9, 0xa, 0x6c, 0x69, 0x74, 0x64, 0x75, 0x4c, 0x70, 0xb, 0xc, 0x10, 0x11, 0x12, 0x13, 0x14, 0x15, 0x16, 0x17, 0x18, 0x19, 0x1a, 0x1b, 0x1c, 0x20, 0x21, 0x22, 0x23, 0x24, 0x25, 0x26, 0x27, 0x28, 0x29, 0x2a, 0x65, 0x76, 0x66, 0x59, 0x61, 0x53, 0x2b, 0x2c, 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x3a, 0x3b, 0x3c, 0x40, 0x41, 0x42, 0x43, 0x44, 0x45, 0x46, 0x47, 0x48, 0x49, 0x4a, 0x67, 0x77, 0x68, 0x71, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x58, 0x0, 0x0, 0x0, 0x0, 0x0, 0x7b, 0x0, 0x0, 0x55, 0x0, 0x79, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0];
        this._characterWidth = ::jnewarray(::jcall(this.pattern, "length_0"), 0);
        this.characterArray = ::jnewarray(1, 0);
        this.size = ::jcall(this.pattern, "length_0");
        this.lastCapIndex = ::jcall(this.pattern, "indexOf_1", 'Z');
        this.currentFont = ::Font.getDefaultFont_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_TrueTypeFontUtilBase_1(scale) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TrueTypeFontUtilBase();
        local shortPattern = ::StringUtil.getInstance_0().EMPTY_STRING;
        if (::AvianUtil.isAvian_0()) {
            local shortPatterAsByteArray = [32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, ::jbyte(::jint(-62)), ::jbyte(::jint(-84)), ::jbyte(::jint(-62)), ::jbyte(::jint(-84)), 34, ::jbyte(::jint(-62)), ::jbyte(::jint(-93)), ::jbyte(::jint(-62)), ::jbyte(::jint(-93)), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, ::jbyte(::jint(-62)), ::jbyte(::jint(-82)), ::jbyte(::jint(-62)), ::jbyte(::jint(-82)), ::jbyte(::jint(-62)), ::jbyte(::jint(-87)), ::jbyte(::jint(-62)), ::jbyte(::jint(-87))];
            shortPattern = ::jnewstring(shortPatterAsByteArray);
        } else {
            local shortPatterAsByteArray = [32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, ::jbyte(::jint(-62)), ::jbyte(::jint(-84)), 34, ::jbyte(::jint(-62)), ::jbyte(::jint(-93)), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, ::jbyte(::jint(-62)), ::jbyte(::jint(-82)), ::jbyte(::jint(-62)), ::jbyte(::jint(-87))];
            shortPattern = ::jnewstring(shortPatterAsByteArray);
        }
        this.shortPattern = shortPattern;
        this.scale = scale;
        this.CELLS_PER_ROW = 16;
        this.fontSize = ::jint((::jint(20 + 6)) * this.scale);
        this.baseCharWidth = ::jint(this.fontSize + (::jint(6 * this.scale)));
        this.cellSize = ::jint(this.fontSize + (::jint(6 * this.scale)));
        this.textureSize = this.getAsTextureSize_1(::jint(this.CELLS_PER_ROW * this.cellSize));
        this.actualCellsPerRow = ::jint(this.textureSize / this.cellSize);
        return this;
    }
    

    function getAsTextureSize_1(textureSize) {
        if ((textureSize <= 64)) {
            textureSize = 64;
        } else if ((textureSize <= 128)) {
            textureSize = 128;
        } else if ((textureSize <= 256)) {
            textureSize = 256;
        } else if ((textureSize <= 512)) {
            textureSize = 512;
        } else if ((textureSize <= 1024)) {
            textureSize = 1024;
        }
        return textureSize;
    }
    

    function getCellSize_1(cellSize) {
        if ((cellSize <= 16)) {
            cellSize = 16;
        } else if ((cellSize <= 32)) {
            cellSize = 32;
        } else if ((cellSize <= 64)) {
            cellSize = 64;
        } else if ((cellSize <= 128)) {
            cellSize = 128;
        } else if ((cellSize <= 256)) {
            cellSize = 256;
        }
        return cellSize;
    }
    

    function getYOffset_0() {
        return (::jint((::jint(this.scale - 1)) * this.cellSize));
    }
}


