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

::ScrollSelectionForm <- class(::PaintableForm) {
    static jclassname = "ScrollSelectionForm";
    static jpackage = "org.allbinary.graphics.form";
    static jinterfaces = " ";
    static jclinitstate = [0, "ScrollSelectionForm"];
    rectangleCollisionUtil = null;
    border = 0;
    halfBorder = 0;
    buttonBasicColor = null;
    scrollSelectionFormFormTypeItemIndexPaintable = null;
    formTypeItemIndexDx = null;
    paintable = null;
    adjustedExtraBorder = 0;

    function initFields_ScrollSelectionForm() {
        this.rectangleCollisionUtil = ::RectangleCollisionUtil.getInstance_0();
        ;
        ;
        ;
        this.scrollSelectionFormFormTypeItemIndexPaintable = ::ItemIndexPaintable.getInstance_0();
        this.formTypeItemIndexDx = ::ItemIndexDx.getInstance_0();
        this.paintable = ::ItemPaintableFactory.getInstance_0();
        ;
    }
    function staticGet_NULL_SCROLL_SELECTION_FORM() {
        if (::ScrollSelectionForm.jclinitstate[0] != 3) {
            ::jclinit(::ScrollSelectionForm);
            if (!("ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM" in ::jstatic)) {
                ::jstatic["ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM"] <- null;
                ::jstatic["ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM"];
    }
    function staticSet_NULL_SCROLL_SELECTION_FORM(value) {
        if (::ScrollSelectionForm.jclinitstate[0] != 3) ::jclinit(::ScrollSelectionForm);
        ::jstatic["ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM"] <- value;
        return value;
    };
    function staticGet_NULL_SCROLL_SELECTION_HORIZONTAL_FORM() {
        if (::ScrollSelectionForm.jclinitstate[0] != 3) {
            ::jclinit(::ScrollSelectionForm);
            if (!("ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM" in ::jstatic)) {
                ::jstatic["ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM"] <- null;
                ::jstatic["ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM"];
    }
    function staticSet_NULL_SCROLL_SELECTION_HORIZONTAL_FORM(value) {
        if (::ScrollSelectionForm.jclinitstate[0] != 3) ::jclinit(::ScrollSelectionForm);
        ::jstatic["ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM"] <- value;
        return value;
    };
    function staticGet_INSIDE_FORM() {
        if (!("ScrollSelectionForm.INSIDE_FORM" in ::jstatic)) ::jstatic["ScrollSelectionForm.INSIDE_FORM"] <- " inside form";
        return ::jstatic["ScrollSelectionForm.INSIDE_FORM"];
    }
    function staticSet_INSIDE_FORM(value) {
        if (::ScrollSelectionForm.jclinitstate[0] != 3) ::jclinit(::ScrollSelectionForm);
        ::jstatic["ScrollSelectionForm.INSIDE_FORM"] <- value;
        return value;
    };
    function staticGet_IS_IN_FORM() {
        if (!("ScrollSelectionForm.IS_IN_FORM" in ::jstatic)) ::jstatic["ScrollSelectionForm.IS_IN_FORM"] <- "isInForm";
        return ::jstatic["ScrollSelectionForm.IS_IN_FORM"];
    }
    function staticSet_IS_IN_FORM(value) {
        if (::ScrollSelectionForm.jclinitstate[0] != 3) ::jclinit(::ScrollSelectionForm);
        ::jstatic["ScrollSelectionForm.IS_IN_FORM"] <- value;
        return value;
    };
    function staticGet_GET_SELECTED_INDEX() {
        if (!("ScrollSelectionForm.GET_SELECTED_INDEX" in ::jstatic)) ::jstatic["ScrollSelectionForm.GET_SELECTED_INDEX"] <- "getSelectedIndexForPoint";
        return ::jstatic["ScrollSelectionForm.GET_SELECTED_INDEX"];
    }
    function staticSet_GET_SELECTED_INDEX(value) {
        if (::ScrollSelectionForm.jclinitstate[0] != 3) ::jclinit(::ScrollSelectionForm);
        ::jstatic["ScrollSelectionForm.GET_SELECTED_INDEX"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ScrollSelectionForm, ["NULL_SCROLL_SELECTION_FORM", "NULL_SCROLL_SELECTION_HORIZONTAL_FORM", "INSIDE_FORM", "IS_IN_FORM", "GET_SELECTED_INDEX"]);
    }
    

    function createForm_6(title, items, formPaintableFactory, border, backgroundBasicColor, foregroundBasicColor) {
        if (::ScrollSelectionForm.jclinitstate[0] != 3) ::jclinit(::ScrollSelectionForm);
        try {
            if ((formPaintableFactory == ::ItemPaintableFactory.getInstance_0())) {
                return ::ScrollSelectionForm().jinit_ScrollSelectionForm_7(title, items, formPaintableFactory, border, ::jint(-3), backgroundBasicColor, foregroundBasicColor);
            } else {
                local commonStrings = ::CommonStrings.getInstance_0();
                local logUtil = ::LogUtil.getInstance_0();
                logUtil.putF_3(commonStrings.EXCEPTION, logUtil, commonStrings.EXCEPTION);
                return ::PaintableForm.getNullPaintableForm_0();
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            local logUtil = ::LogUtil.getInstance_0();
            logUtil.put_4(commonStrings.EXCEPTION, logUtil, commonStrings.EXCEPTION, e);
            return ::PaintableForm.getNullPaintableForm_0();
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getNullScrollSelectionForm_0() {
        if (::ScrollSelectionForm.jclinitstate[0] != 3) ::jclinit(::ScrollSelectionForm);
        if ((::ScrollSelectionForm.staticGet_NULL_SCROLL_SELECTION_FORM() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::ScrollSelectionForm.staticSet_NULL_SCROLL_SELECTION_FORM(::ScrollSelectionForm.createForm_6(::StringUtil.getInstance_0().EMPTY_STRING, ::jnewarray(0, null), ::ItemPaintableFactory.getInstance_0(), 0, ::BasicColorFactory.getInstance_0().BLACK, ::BasicColorFactory.getInstance_0().WHITE));
        }
        return ::ScrollSelectionForm.staticGet_NULL_SCROLL_SELECTION_FORM();
    }
    

    function getNullScrollSelectionFormHorizontal_0() {
        if (::ScrollSelectionForm.jclinitstate[0] != 3) ::jclinit(::ScrollSelectionForm);
        if ((::ScrollSelectionForm.staticGet_NULL_SCROLL_SELECTION_HORIZONTAL_FORM() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::ScrollSelectionForm.staticSet_NULL_SCROLL_SELECTION_HORIZONTAL_FORM(::ScrollSelectionForm.createForm_6(::StringUtil.getInstance_0().EMPTY_STRING, ::jnewarray(0, null), ::ItemPaintableFactory.getInstance_0(), 0, ::BasicColorFactory.getInstance_0().BLACK, ::BasicColorFactory.getInstance_0().WHITE));
        }
        return ::ScrollSelectionForm.staticGet_NULL_SCROLL_SELECTION_HORIZONTAL_FORM();
    }
    

    function jinit_ScrollSelectionForm_7(title, items, formPaintableFactory, border, adjustedExtraBorder, backgroundBasicColor, foregroundBasicColor) {
        if (::ScrollSelectionForm.jclinitstate[0] != 3) ::jclinit(::ScrollSelectionForm);
        ::PaintableForm.jinit_PaintableForm_4.call(this, title, items, backgroundBasicColor, foregroundBasicColor);
        this.initFields_ScrollSelectionForm();
        this.adjustedExtraBorder = adjustedExtraBorder;
        this.buttonBasicColor = foregroundBasicColor;
        this.border = border;
        this.halfBorder = ((border >> (1 & 31)));
        this.paintable = formPaintableFactory.getInstanceItemPaintable_1(this);
        return this;
    }
    

    function init_2(rectangle, formType) {
        ::PaintableForm.init_2.call(this, rectangle, formType);
        local formTypeFactory = ::FormTypeFactory.getInstance_0();
        if ((formType == formTypeFactory.HORIZONTAL_FORM)) {
            this.scrollSelectionFormFormTypeItemIndexPaintable = ::ScrollSelectionFormHorizontalPaintable().jinit_ScrollSelectionFormHorizontalPaintable_1(this);
            this.formTypeItemIndexDx = ::ScrollSelectionFormHorizontalDx().jinit_ScrollSelectionFormHorizontalDx_1(this);
        } else if ((formType == formTypeFactory.VERTICAL_CENTER_FORM)) {
            this.scrollSelectionFormFormTypeItemIndexPaintable = ::ScrollSelectionFormVerticalPaintable().jinit_ScrollSelectionFormVerticalPaintable_1(this);
            this.formTypeItemIndexDx = ::ScrollSelectionFormVericalDx().jinit_ScrollSelectionFormVericalDx_1(this);
        } else if ((formType == formTypeFactory.TEMP_HORIZONTAL_FORM)) {
            this.scrollSelectionFormFormTypeItemIndexPaintable = ::ScrollSelectionFormTempHorizontalPaintable().jinit_ScrollSelectionFormTempHorizontalPaintable_1(this);
            this.formTypeItemIndexDx = ::ScrollSelectionFormTempHorizontalDx().jinit_ScrollSelectionFormTempHorizontalDx_1(this);
        } else if ((formType == formTypeFactory.NULL_FORM_TYPE)) {
        } else {
            throw ::Exception().jinit_Exception_1(formTypeFactory.UNK);
        }
    }
    

    function paintItemHorizontal_5(graphics, index, item, x, y) {
        local width = item.getMinimumWidth_0();
        return ::jint(::jint(x + width) + this.border);
    }
    

    function paintItemVertical_5(graphics, index, item, x, y) {
        local height = item.getMinimumHeight_0();
        return ::jint(::jint(y + height) + this.border);
    }
    

    function paintItemTempHorizontal_5(graphics, index, item, x, y) {
        return 0;
    }
    

    function getSelectedIndexForPointHorizontalDx_4(index, item, dx, dy) {
        return ::jint(dx - this.halfBorder);
    }
    

    function getSelectedIndexForPointVerticalDx_4(index, item, dx, dy) {
        return ::jint(dx + this.getDiffX_1(item));
    }
    

    function getSelectedIndexForPointTempHorizontalDx_4(index, item, dx, dy) {
        return ::jint(dx + this.getDiffX_1(item));
    }
    

    function append_1(item) {
        return ::PaintableForm.append_1.call(this, item);
    }
    

    function getSelectedItem_1(point) {
        local index = this.getSelectedIndexForPoint_1(point);
        if ((index != ::jint(-1))) {
            return this.get_1(index);
        } else {
            return ::ABCustomItem.getNullInstance_0();
        }
    }
    

    function getItemIndex_1(item) {
        local nextItem = null;
        local size = this.size_0();
        for (local index = 0; (index < size); index++) {
            nextItem = this.get_1(index);
            if ((nextItem == item)) {
                return index;
            }
        }
        return ::jint(-1);
    }
    

    function getStartIndex_0() {
        return 0;
    }
    

    function getSelectedIndexForPoint_1(point) {
        local start = this.getStartIndex_0();
        local size = this.size_0();
        local dx = this.getDx_0();
        local dy = this.getDy_0();
        local formTypeFactory = ::FormTypeFactory.getInstance_0();
        local commonLabels = ::CommonLabels.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(commonLabels.START_LABEL);
        stringBuffer.appendint_1(start);
        stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
        stringBuffer.append_1(commonLabels.TOTAL_LABEL);
        stringBuffer.appendint_1(size);
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, ::ScrollSelectionForm.staticGet_GET_SELECTED_INDEX());
        local item = null;
        local width = 0;
        local height = 0;
        local diffX = 0;
        for (local index = start; (index < size); index++) {
            item = this.get_1(index);
            width = item.getMinimumWidth_0();
            height = item.getMinimumHeight_0();
            diffX = this.formTypeItemIndexDx.getDx_4(index, item, dx, dy);
            if (this.rectangleCollisionUtil.isInside_6(diffX, ::jint(dy - this.halfBorder), ::jint(::jint(diffX + width) + this.border), ::jint(::jint(::jint(dy + height) + this.halfBorder) + 1), point.getX_0(), point.getY_0())) {
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                stringBuffer.append_1(commonLabels.ITEM_LABEL);
                stringBuffer.append_1(item.getLabel_0());
                stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
                stringBuffer.append_1(commonLabels.INDEX_LABEL);
                stringBuffer.appendint_1(index);
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, ::ScrollSelectionForm.staticGet_GET_SELECTED_INDEX());
                return index;
            }
            if ((this.formType == formTypeFactory.HORIZONTAL_FORM)) {
                dx = ::jint(::jint(dx + width) + this.border);
                if ((dx > this.rectangle.getMaxX_0())) {
                    break;
                }
            } else if ((this.formType == formTypeFactory.VERTICAL_CENTER_FORM)) {
                dy = ::jint(::jint(dy + height) + this.border);
                if ((dy > this.rectangle.getMaxY_0())) {
                    break;
                }
            } else if ((this.formType == formTypeFactory.NULL_FORM_TYPE)) {
            } else {
                throw ::Exception().jinit_Exception_1(formTypeFactory.UNK);
            }
        }
        return ::jint(-1);
    }
    

    function processInputKey_1(gameKeyCode) {
        local formTypeFactory = ::FormTypeFactory.getInstance_0();
        if ((this.size_0() == 0)) {
            return ::jint(-1);
        }
        local index = this.getSelectedIndex_0();
        if (((this.formType == formTypeFactory.HORIZONTAL_FORM) || (this.formType == formTypeFactory.TEMP_HORIZONTAL_FORM))) {
            if ((gameKeyCode == ::Canvas.staticGet_RIGHT())) {
                index += (index != 2147483647 ? 1 : -4294967295);
            } else if ((gameKeyCode == ::Canvas.staticGet_LEFT())) {
                index -= (index != -2147483648 ? 1 : -4294967295);
            }
        } else if ((this.formType == formTypeFactory.VERTICAL_CENTER_FORM)) {
            if ((gameKeyCode == ::Canvas.staticGet_DOWN())) {
                index += (index != 2147483647 ? 1 : -4294967295);
            } else if ((gameKeyCode == ::Canvas.staticGet_UP())) {
                index -= (index != -2147483648 ? 1 : -4294967295);
            }
        } else if ((this.formType == formTypeFactory.NULL_FORM_TYPE)) {
        } else {
            throw ::Exception().jinit_Exception_1(formTypeFactory.UNK);
        }
        local max = ::jint(this.size_0() - 1);
        if ((index < 0)) {
            this.setSelectedIndex_1(0);
        } else if ((index > max)) {
            this.setSelectedIndex_1(max);
        } else {
            this.setSelectedIndex_1(index);
        }
        return ::jint(-1);
    }
    

    function isInForm_1(point) {
        if (this.rectangleCollisionUtil.isInside_6(this.x, (this.y - this.halfBorder), ::jint(this.rectangle.getMaxX_0() + this.border), ::jint(this.rectangle.getMaxY_0() + this.border), point.getX_0(), point.getY_0())) {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", point)).append_1(::ScrollSelectionForm.staticGet_INSIDE_FORM()), "toString_0"), this, ::ScrollSelectionForm.staticGet_IS_IN_FORM());
            return true;
        }
        return false;
    }
    

    function paintItem_5(graphics, index, item, x, y) {
        item.paintXY_3(graphics, x, y);
        local width = item.getMinimumWidth_0();
        local height = item.getMinimumHeight_0();
        graphics.setColor_1(::jcall(this.getButtonBasicColor_0(), "intValue_0"));
        local adjustedBorder = 3;
        graphics.drawRect_4(::jint(::jint(x - this.halfBorder) - adjustedBorder), ::jint(::jint(y - this.halfBorder) - adjustedBorder), ::jint(::jint(width + this.border) + this.adjustedExtraBorder), ::jint(::jint(height + this.border) + this.adjustedExtraBorder));
        return this.scrollSelectionFormFormTypeItemIndexPaintable.paint_5(graphics, index, item, x, y);
    }
    

    function paintUnselectedItem_5(graphics, index, item, x, y) {
        graphics.setColor_1(::jcall(this.getButtonBasicColor_0(), "intValue_0"));
        item.paintUnselected_3(graphics, x, y);
        return this.scrollSelectionFormFormTypeItemIndexPaintable.paint_5(graphics, index, item, x, y);
    }
    

    function getDiffX_1(item) {
        return 0;
    }
    

    function getDx_0() {
        return this.x;
    }
    

    function getDy_0() {
        return this.y;
    }
    

    function setButtonBasicColor_1(buttonBasicColor) {
        this.buttonBasicColor = buttonBasicColor;
    }
    

    function getButtonBasicColor_0() {
        return this.buttonBasicColor;
    }
}


