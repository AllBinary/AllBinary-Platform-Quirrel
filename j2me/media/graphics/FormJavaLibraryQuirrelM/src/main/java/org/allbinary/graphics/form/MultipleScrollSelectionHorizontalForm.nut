// Generated Code Do Not Modify
// package org.allbinary.graphics.form

::MultipleScrollSelectionHorizontalForm <- class(::ScrollSelectionForm) {
    static jclassname = "MultipleScrollSelectionHorizontalForm";
    static jpackage = "org.allbinary.graphics.form";
    static jinterfaces = " UpdateMyFontInterface ";
    rectPaintable = null;
    multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = null;
    backgroundColor = 0;
    myFontProcessor = null;
    logged = false;
    fontHeight = 0;

    function initFields_MultipleScrollSelectionHorizontalForm() {
        this.rectPaintable = ::NullPaintable.getInstance_0();
        this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = ::ItemIndexPaintable.getInstance_0();
        this.backgroundColor = ::jcall(::BasicColorFactory.getInstance_0().TRANSPARENT_GREY, "intValue_0");
        this.myFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.logged = false;
        this.fontHeight = 0;
    }
    

    function createForm_7(title, items, rectangle, formType, border, backgroundBasicColor, foregroundBasicColor) {
        local scrollSelectionForm = ::MultipleScrollSelectionHorizontalForm().jinit_MultipleScrollSelectionHorizontalForm_6(title, items, ::ItemPaintableFactory.getInstance_0(), border, backgroundBasicColor, foregroundBasicColor);
        scrollSelectionForm.init_2(rectangle, formType);
        return scrollSelectionForm;
    }
    

    function jinit_MultipleScrollSelectionHorizontalForm_6(title, items, formPaintableFactory, border, backgroundBasicColor, foregroundBasicColor) {
        ::ScrollSelectionForm.jinit_ScrollSelectionForm_7.call(this, title, items, formPaintableFactory, border, 3, backgroundBasicColor, foregroundBasicColor);
        this.initFields_MultipleScrollSelectionHorizontalForm();
        if ((::J2MEUtil.isJ2ME_0() || ::J2MEUtil.isHTML_0())) {
        } else {
            this.rectPaintable = ::MultipleScrollSelectionFormRectPaintable().jinit_MultipleScrollSelectionFormRectPaintable_1(this);
        }
        return this;
    }
    

    function fillRect_1(graphics) {
        graphics.setColor_1(this.backgroundColor);
        graphics.fillRect_4(this.x, this.y, this.rectangle.getWidth_0(), this.rectangle.getHeight_0());
    }
    

    function init_2(rectangle, formType) {
        ::ScrollSelectionForm.init_2.call(this, rectangle, formType);
        local formTypeFactory = ::FormTypeFactory.getInstance_0();
        if ((formType == formTypeFactory.HORIZONTAL_FORM)) {
            this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = ::MultipleScrollSelectionFormHorizontalPaintable().jinit_MultipleScrollSelectionFormHorizontalPaintable_1(this);
        } else if ((formType == formTypeFactory.VERTICAL_CENTER_FORM)) {
            this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = ::MultipleScrollSelectionFormVerticalPaintable().jinit_MultipleScrollSelectionFormVerticalPaintable_1(this);
        } else if ((formType == formTypeFactory.NULL_FORM_TYPE)) {
        } else {
            throw ::Exception().jinit_Exception_1(formTypeFactory.UNK);
        }
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.fontHeight = font.getHeight_0();
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function paintHorizontal_5(graphics, index, item, dx, dy) {
        local dx2 = (this.paintItem_5(graphics, index, item, dx, dy) + this.border);
        this.paintable.paint_4(graphics, index, dx, dy);
        dx = dx2;
        return dx;
    }
    

    function paintVertical_5(graphics, index, item, dx, dy) {
        this.paintItem_5(graphics, index, item, dx, dy);
        this.paintable.paint_4(graphics, index, dx, dy);
        return dx;
    }
    

    function getStartIndex_0() {
        return this.getSelectedIndex_0();
    }
    

    function paint_1(graphics) {
        try {
            this.myFontProcessor.process_1(graphics);
            local start = this.getStartIndex_0();
            local size = this.size_0();
            local dx = this.x;
            local dy = this.y;
            this.rectPaintable.paint_1(graphics);
            graphics.drawString_4(this.getTitle_0(), this.x, (this.y - this.fontHeight), 0);
            local item = null;
            for (local index = start; (index < size); index++) {
                item = this.get_1(index);
                if ((dx >= this.rectangle.getMaxX_0())) {
                    if (this.logged) {
                    } else {
                        this.logged = true;
                        ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("painting beyond maxx: ").appendint_1(this.rectangle.getMaxX_0()), "toString_0"), this, this.canvasStrings.PAINT);
                    }
                }
                dx = this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable.paint_5(graphics, index, item, dx, dy);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::PreLogUtil.put_3(this.commonStrings.EXCEPTION, this, this.canvasStrings.PAINT);
            } else {
                throw jcaught0;
            }
        }
    }
}


