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
// package org.allbinary.emulator.device

//TTF
::TrueTypeFontUtil <- class(::TrueTypeFontUtilBase) {
    static jclassname = "TrueTypeFontUtil";
    static jpackage = "org.allbinary.emulator.device";
    static jinterfaces = " ";
    static jclinitstate = [0, "TrueTypeFontUtil"];
    logUtil = null;
    preResourceImageUtil = null;
    realFontSize = 0;
    fontImage = null;

    function initFields_TrueTypeFontUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.preResourceImageUtil = ::PreResourceImageUtil.getInstance_0();
        this.realFontSize = 18;
        this.fontImage = ::OpenGLESImage.staticGet_NULL_OPENGL_IMAGE();
    }
    function staticGet_instance() {
        if (::TrueTypeFontUtil.jclinitstate[0] != 3) {
            ::jclinit(::TrueTypeFontUtil);
            if (!("TrueTypeFontUtil.instance" in ::jstatic)) {
                ::jstatic["TrueTypeFontUtil.instance"] <- null;
                ::jstatic["TrueTypeFontUtil.instance"] <- ::TrueTypeFontUtil().jinit_TrueTypeFontUtil_0();
            }
        }
        return ::jstatic["TrueTypeFontUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::TrueTypeFontUtil.jclinitstate[0] != 3) ::jclinit(::TrueTypeFontUtil);
        ::jstatic["TrueTypeFontUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TrueTypeFontUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TrueTypeFontUtil.staticGet_instance();
    }
    

    function jinit_TrueTypeFontUtil_0() {
        if (::TrueTypeFontUtil.jclinitstate[0] != 3) ::jclinit(::TrueTypeFontUtil);
        ::TrueTypeFontUtilBase.jinit_TrueTypeFontUtilBase_1.call(this, 1);
        this.initFields_TrueTypeFontUtil();
        return this;
    }
    

    function saveFontAtlasAsFile_0() {
        try {
            local commonStrings = ::CommonStrings.getInstance_0();
            local file = ::ResourceUtil.getInstance_0().getContext_0().getFilesDir_0();
            local path = (::jstr(file.getAbsolutePath_0()) + ::CanvasStrings.getInstance_0().FONT_ATLAS);
            this.logUtil.putF_3(path, this, commonStrings.CONSTRUCTOR);
            local fos = ::FileOutputStream().jinit_FileOutputStream_1(path);
            local bitmap = (this.fontImage.openGLBitmap.getImage_0()).getBitmap_0();
            bitmap.compress_3(::Bitmap.staticGet_CompressFormat().PNG, 100, fos);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            ::PreLogUtil.putOE_4(commonStrings.EXCEPTION, this, commonStrings.EXCEPTION, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getFontBitmapGL_4(gl, filename, cellSize, basicColor) {
        if ((this.fontImage == ::OpenGLESImage.staticGet_NULL_OPENGL_IMAGE())) {
            local cellsPerRow2 = (this.CELLS_PER_ROW * 2);
            local cellsPerRow3 = (this.CELLS_PER_ROW * 3);
            local cellsPerRow4 = (this.CELLS_PER_ROW * 4);
            local cellsPerRow5 = (this.CELLS_PER_ROW * 5);
            local cellsPerRow6 = (this.CELLS_PER_ROW * 6);
            local cellsPerRow7 = (this.CELLS_PER_ROW * 7);
            local typeface = ::Typeface.staticGet_DEFAULT();
            local textureSize = this.getAsTextureSize_1((this.CELLS_PER_ROW * cellSize));
            local bitmap = ::Bitmap.createBitmap_3(textureSize, textureSize, ::Bitmap.staticGet_Config().ARGB_8888);
            local canvas = ::Canvas().jinit_Canvas_1(bitmap);
            local paint = ::Paint().jinit_Paint_0();
            paint.setTypeface_1(typeface);
            paint.setTextSize_1(::jtofloat(this.realFontSize));
            paint.setAlpha_1(::jint(basicColor.alpha));
            paint.setColor_1(::jcall(basicColor, "intValue_0"));
            local biggestHeight = 0;
            local bounds = ::Rect().jinit_Rect_0();
            local x = 0;
            local y = 0;
            for (local index = 0; (index < this.size); index++) {
                this.characterArray[0] = ::jcall(this.pattern, "charAt_1", index);
                paint.getTextBounds_4(this.characterArray, 0, 1, bounds);
                this._characterWidth[index] = bounds.right;
                if (((bounds.bottom - bounds.top) > biggestHeight)) {
                    biggestHeight = (bounds.bottom - bounds.top);
                }
                x = (((index % this.CELLS_PER_ROW)) * cellSize);
                x = ::jint(x + ((cellSize >> (1 & 31))));
                x = ::jint(x - ((this._characterWidth[index] >> 1)));
                y = 0;
                if ((index >= this.CELLS_PER_ROW)) {
                    y = ::jint(y + cellSize);
                }
                if ((index >= cellsPerRow2)) {
                    y = ::jint(y + cellSize);
                }
                if ((index >= cellsPerRow3)) {
                    y = ::jint(y + cellSize);
                }
                if ((index >= cellsPerRow4)) {
                    y = ::jint(y + cellSize);
                }
                if ((index >= cellsPerRow5)) {
                    y = ::jint(y + cellSize);
                }
                if ((index >= cellsPerRow6)) {
                    y = ::jint(y + cellSize);
                }
                if ((index >= cellsPerRow7)) {
                    y = ::jint(y + cellSize);
                }
                y = ::jint(y + cellSize);
                y = ::jint(y - ((cellSize >> (2 & 31))));
                canvas.drawText_6(this.characterArray, 0, 1, ::jtofloat(::jtofloat(x) - 3.0), ::jtofloat(::jtofloat(y) - 6.0), paint);
            }
            canvas.save_0();
            local image = ::AndroidImmutableImage.create_1(bitmap);
            this.fontImage = this.preResourceImageUtil.encapsulate_1(image);
            return this.fontImage;
        } else {
            return this.fontImage;
        }
    }
    

    function getFontWidths_2(filename, fontSize) {
        local typeface = ::Typeface.staticGet_DEFAULT();
        local paint = ::Paint().jinit_Paint_0();
        paint.setTypeface_1(typeface);
        paint.setTextSize_1(::jtofloat(fontSize));
        paint.setARGB_4(255, 255, 255, 255);
        local bounds = ::Rect().jinit_Rect_0();
        for (local index = 0; (index < this.size); index++) {
            this.characterArray[0] = ::jcall(this.pattern, "charAt_1", index);
            paint.getTextBounds_4(this.characterArray, 0, 1, bounds);
            if ((index < this.lastCapIndex)) {
                if ((this.characterArray[0] == '1')) {
                    this._characterWidth[index] = (bounds.right + 3);
                } else if ((((((((this.characterArray[0] == 'J') || (this.characterArray[0] == 'V')) || (this.characterArray[0] == '2')) || (this.characterArray[0] == '9')) || (this.characterArray[0] == 'I')) || (this.characterArray[0] == 'N')) || (this.characterArray[0] == 'U'))) {
                    this._characterWidth[index] = (bounds.right + 1);
                } else if (((((this.characterArray[0] == '4') || (this.characterArray[0] == 'C')) || (this.characterArray[0] == 'E')) || (this.characterArray[0] == 'O'))) {
                    this._characterWidth[index] = (bounds.right - 2);
                } else if (((((((this.characterArray[0] == 'B') || (this.characterArray[0] == 'D')) || (this.characterArray[0] == 'G')) || (this.characterArray[0] == 'H')) || (this.characterArray[0] == 'T')) || (this.characterArray[0] == 'W'))) {
                    this._characterWidth[index] = (bounds.right - 3);
                } else if ((((this.characterArray[0] == 'A') || (this.characterArray[0] == 'Q')) || (this.characterArray[0] == 'R'))) {
                    this._characterWidth[index] = (bounds.right - 5);
                } else if ((this.characterArray[0] == 'M')) {
                    this._characterWidth[index] = (bounds.right - 6);
                } else if ((this.characterArray[0] == 'm')) {
                    this._characterWidth[index] = (bounds.right - 8);
                } else {
                    this._characterWidth[index] = bounds.right;
                }
            } else {
                if ((this.characterArray[0] == ' ')) {
                    this._characterWidth[index] = (bounds.right + 10);
                } else if (((((((this.characterArray[0] == 'l') || (this.characterArray[0] == 'i')) || (this.characterArray[0] == 'j')) || (this.characterArray[0] == '.')) || (this.characterArray[0] == '!')) || (this.characterArray[0] == '|'))) {
                    this._characterWidth[index] = (bounds.right + 6);
                } else if (((((this.characterArray[0] == 'f') || (this.characterArray[0] == 't')) || (this.characterArray[0] == 'u')) || (this.characterArray[0] == 'v'))) {
                    this._characterWidth[index] = (bounds.right + 1);
                } else if ((this.characterArray[0] == 'r')) {
                    this._characterWidth[index] = (bounds.right + 2);
                } else if (((((this.characterArray[0] == 'a') || (this.characterArray[0] == 'b')) || (this.characterArray[0] == 'g')) || (this.characterArray[0] == 'u'))) {
                    this._characterWidth[index] = (bounds.right - 1);
                } else if (((this.characterArray[0] == 'o') || (this.characterArray[0] == 'e'))) {
                    this._characterWidth[index] = (bounds.right - 2);
                } else if ((this.characterArray[0] == 'm')) {
                    this._characterWidth[index] = (bounds.right - 7);
                } else {
                    this._characterWidth[index] = bounds.right;
                }
            }
        }
        this._characterWidth[0] = ::jint(((fontSize >> (1 & 31))) - 2);
        return this._characterWidth;
    }
}


