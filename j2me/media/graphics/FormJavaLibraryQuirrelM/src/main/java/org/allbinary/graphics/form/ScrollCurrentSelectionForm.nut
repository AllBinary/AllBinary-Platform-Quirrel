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
// package org.allbinary.graphics.form

::ScrollCurrentSelectionForm <- class(::ScrollSelectionForm) {
    static jclassname = "ScrollCurrentSelectionForm";
    static jpackage = "org.allbinary.graphics.form";
    static jinterfaces = " UpdateMyFontInterface ";
    moveForSmallScreen = false;
    updateMyFontProcessor = null;
    myFontProcessor = null;
    processor = null;
    preItemIndexDx = null;
    dx = 0;
    dy = 0;
    maxWidth = 0;

    function initFields_ScrollCurrentSelectionForm() {
        ;
        this.updateMyFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.myFontProcessor = this.updateMyFontProcessor;
        this.processor = ::Processor.getInstance_0();
        this.preItemIndexDx = ::ItemIndexDx.getInstance_0();
        this.dx = 0;
        this.dy = 0;
        this.maxWidth = 0;
    }
    

    function jinit_ScrollCurrentSelectionForm_8(title, items, formPaintableFactory, border, adjustedExtraBorder, moveForSmallScreen, backgroundBasicColor, foregroundBasicColor) {
        ::ScrollSelectionForm.jinit_ScrollSelectionForm_7.call(this, title, items, formPaintableFactory, border, adjustedExtraBorder, backgroundBasicColor, foregroundBasicColor);
        this.initFields_ScrollCurrentSelectionForm();
        this.moveForSmallScreen = moveForSmallScreen;
        return this;
    }
    

    function init_2(rectangle, formType) {
        ::ScrollSelectionForm.init_2.call(this, rectangle, formType);
        local formTypeFactory = ::FormTypeFactory.getInstance_0();
        if ((formType == formTypeFactory.TEMP_HORIZONTAL_FORM)) {
            this.processor = ::TempHorizontalFormProcessor().jinit_TempHorizontalFormProcessor_1(this);
            this.preItemIndexDx = ::TempHorizontalItemIndexDx().jinit_TempHorizontalItemIndexDx_1(this);
        } else if ((formType == formTypeFactory.HORIZONTAL_FORM)) {
            this.processor = ::HorizontalFormProcessor().jinit_HorizontalFormProcessor_1(this);
            this.preItemIndexDx = ::HorizontalItemIndexDx().jinit_HorizontalItemIndexDx_1(this);
        } else if ((formType == formTypeFactory.VERTICAL_CENTER_FORM)) {
            this.processor = ::VerticalFormProcessor().jinit_VerticalFormProcessor_1(this);
            this.preItemIndexDx = ::VerticalItemIndexDx().jinit_VerticalItemIndexDx_1(this);
        } else if ((formType == formTypeFactory.NULL_FORM_TYPE)) {
        } else {
            this.logUtil.putF_3(formTypeFactory.UNK, this, this.commonStrings.INIT);
        }
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    function updateMeasurement_1(graphics) {
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function processTempHorizontalForm_0() {
        this.dx = ((this.x - 30) + ((this.rectangle.getWidth_0() >> (1 & 31))));
        this.dy = this.y;
    }
    

    function processHorizontalForm_0() {
        local size = this.size_0();
        local totalWidth = 0;
        local item = null;
        for (local index = 0; (index < size); index++) {
            item = this.get_1(index);
            totalWidth = ::jint(totalWidth + (item.getMinimumWidth_0() + this.border));
        }
        this.dx = ((this.x + ((this.rectangle.getWidth_0() >> (1 & 31)))) - ((totalWidth >> (1 & 31))));
        this.dy = (this.y + ((this.rectangle.getHeight_0() >> (1 & 31))));
        if (this.moveForSmallScreen) {
            local maxTitleHeight = 175;
            if ((this.dy < maxTitleHeight)) {
                this.dy = maxTitleHeight;
            }
        }
    }
    

    function processVerticalForm_0() {
        local totalHeight = 0;
        local size = this.size_0();
        local item2 = null;
        for (local index = 0; (index < size); index++) {
            item2 = this.get_1(index);
            if ((this.maxWidth < item2.getMinimumWidth_0())) {
                this.maxWidth = item2.getMinimumWidth_0();
            }
            totalHeight = ::jint(totalHeight + (item2.getMinimumHeight_0() + this.border));
        }
        this.dx = (::jint((::jint(this.rectangle.getWidth_0() - this.maxWidth)) / 2));
        if ((this.size_0() > 0)) {
            this.dy = (this.y + (::jint((::jint(this.rectangle.getHeight_0() - totalHeight)) / 2)));
            if (this.moveForSmallScreen) {
                local maxTitleHeight = 175;
                if ((this.dy < maxTitleHeight)) {
                    this.dy = maxTitleHeight;
                }
            }
        } else {
            this.dy = this.y;
        }
    }
    

    function getXTempHorizontalForm_4(index, item, dx, dy) {
        return this.getDiffX_1(item);
    }
    

    function getXHorizontalForm_4(index, item, dx, dy) {
        return 0;
    }
    

    function getXVerticalForm_4(index, item, dx, dy) {
        return (this.getDiffX_1(item) + this.halfBorder);
    }
    

    function getDiffX_1(item) {
        return (((::jint(this.maxWidth - item.getMinimumWidth_0())) >> (1 & 31)));
    }
    

    function getDx_0() {
        return this.dx;
    }
    

    function getDy_0() {
        return this.dy;
    }
    

    function paint_1(graphics) {
        try {
            this.processor.process_0();
            local delta = 0;
            local deltaX = this.getDx_0();
            local deltaY = this.getDy_0();
            local size = this.size_0();
            local formTypeFactory = ::FormTypeFactory.getInstance_0();
            local item = null;
            for (local index = 0; (index < size); index++) {
                item = this.get_1(index);
                local diffX = this.preItemIndexDx.getDx_4(index, item, this.dx, this.dy);
                if ((index == this.getSelectedIndex_0())) {
                    delta = this.paintItem_5(graphics, index, item, ::jint(deltaX + diffX), deltaY);
                    this.paintable.paint_4(graphics, index, ::jint(deltaX + diffX), deltaY);
                } else {
                    delta = this.paintUnselectedItem_5(graphics, index, item, ::jint(deltaX + diffX), deltaY);
                    this.paintable.paint_4(graphics, index, ::jint(deltaX + diffX), deltaY);
                }
                if ((this.formType == formTypeFactory.TEMP_HORIZONTAL_FORM)) {
                } else if ((this.formType == formTypeFactory.HORIZONTAL_FORM)) {
                    deltaX = delta;
                } else if ((this.formType == formTypeFactory.VERTICAL_CENTER_FORM)) {
                    deltaY = delta;
                } else {
                    throw ::Exception().jinit_Exception_1(formTypeFactory.UNK);
                }
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.canvasStrings.PAINT, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


