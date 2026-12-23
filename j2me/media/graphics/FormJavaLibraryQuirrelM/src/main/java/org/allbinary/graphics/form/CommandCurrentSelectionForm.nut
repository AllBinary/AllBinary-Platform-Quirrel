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

::CommandCurrentSelectionForm <- class(::ScrollCurrentSelectionForm) {
    static jclassname = "CommandCurrentSelectionForm";
    static jpackage = "org.allbinary.graphics.form";
    static jinterfaces = " UpdateMyFontInterface ";
    selectedAnimationArray = null;
    unSelectedAnimationArray = null;

    function initFields_CommandCurrentSelectionForm() {
        this.selectedAnimationArray = ::jnewarray(16, null);
        this.unSelectedAnimationArray = ::jnewarray(16, null);
    }
    function staticGet_BUTTON_GAP() {
        if (!("CommandCurrentSelectionForm.BUTTON_GAP" in ::jstatic)) {
            ::jstatic["CommandCurrentSelectionForm.BUTTON_GAP"] <- 0;
            ::jstatic["CommandCurrentSelectionForm.BUTTON_GAP"] <- 3;
        }
        return ::jstatic["CommandCurrentSelectionForm.BUTTON_GAP"];
    }
    function staticSet_BUTTON_GAP(value) {
        ::jstatic["CommandCurrentSelectionForm.BUTTON_GAP"] <- value;
        return value;
    };
    

    function centeredLeft_1(width) {
        return ((::jint(this.rectangle.getMaxX_0() - width)) / 2);
    }
    

    function getXVerticalForm_4(index, item, dx, dy) {
        local buttonWidth = ((item.getMinimumWidth_0() + this.border) - ::CommandCurrentSelectionForm.staticGet_BUTTON_GAP());
        return ((::jint(this.centeredLeft_1(buttonWidth) - dx) + this.halfBorder) + ::CommandCurrentSelectionForm.staticGet_BUTTON_GAP());
    }
    

    function getSelectedIndexForPointVerticalDx_4(index, item, dx, dy) {
        return this.centeredLeft_1((item.getMinimumWidth_0() + this.border));
    }
    

    function jinit_CommandCurrentSelectionForm_6(title, items, border, moveForSmallScreen, backgroundBasicColor, foregroundBasicColor) {
        ::ScrollCurrentSelectionForm.jinit_ScrollCurrentSelectionForm_8.call(this, title, items, ::ItemPaintableFactory.getInstance_0(), border, ::jint(-3), moveForSmallScreen, backgroundBasicColor, foregroundBasicColor);
        this.initFields_CommandCurrentSelectionForm();
        this.initAnimations_0();
        this.addAll_1(items);
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        this.updateAll_2(graphics, this.getAllitems_0());
        ::ScrollCurrentSelectionForm.updateMeasurement_1.call(this, graphics);
    }
    

    function initAnimations_0() {
        local nullAnimation = ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
        for (local index = this.selectedAnimationArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            this.selectedAnimationArray[index] = nullAnimation;
        }
        for (local index = this.unSelectedAnimationArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            this.unSelectedAnimationArray[index] = nullAnimation;
        }
    }
    

    function addAll_1(items) {
        for (local index = items.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            this.addAt_2(index, items[index]);
        }
    }
    

    function addAt_2(index, item) {
        local basicColorFactory = ::BasicColorFactory.getInstance_0();
        local buttonColor = basicColorFactory.TRANSPARENT_GREY;
        local selectedButtonColor = basicColorFactory.TRANSPARENT_RED;
        local width = item.getMinimumWidth_0();
        local height = item.getMinimumHeight_0();
        local adjustedBorder = ::CommandCurrentSelectionForm.staticGet_BUTTON_GAP();
        local offset = -((this.halfBorder + adjustedBorder));
        local rectWidth = ((width + this.border) - adjustedBorder);
        local rectHeight = ((height + this.border) - adjustedBorder);
        if ((::J2MEUtil.isJ2ME_0() || ::J2MEUtil.isHTML_0())) {
            this.selectedAnimationArray[index] = ::RectangleAdjustedAnimation().jinit_RectangleAdjustedAnimation_5(rectWidth, rectHeight, offset, offset, selectedButtonColor);
        } else {
            this.selectedAnimationArray[index] = ::RectangleFilledAdjustedAnimation().jinit_RectangleFilledAdjustedAnimation_5(rectWidth, rectHeight, offset, offset, selectedButtonColor);
        }
        adjustedBorder = 4;
        if ((::J2MEUtil.isJ2ME_0() || ::J2MEUtil.isHTML_0())) {
            this.unSelectedAnimationArray[index] = ::RectangleAdjustedAnimation().jinit_RectangleAdjustedAnimation_5(rectWidth, rectHeight, offset, offset, buttonColor);
        } else {
            this.unSelectedAnimationArray[index] = ::RectangleFilledAdjustedAnimation().jinit_RectangleFilledAdjustedAnimation_5(rectWidth, rectHeight, offset, offset, buttonColor);
        }
    }
    

    function updateAll_2(graphics, items) {
        for (local index = items.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            items[index].preMeasurement_1(graphics);
            this.updateAt_2(index, items[index]);
        }
    }
    

    function updateAt_2(index, item) {
        local basicColorFactory = ::BasicColorFactory.getInstance_0();
        local buttonColor = basicColorFactory.TRANSPARENT_GREY;
        local selectedButtonColor = basicColorFactory.TRANSPARENT_RED;
        local width = item.getMinimumWidth_0();
        local height = item.getMinimumHeight_0();
        local adjustedBorder = ::CommandCurrentSelectionForm.staticGet_BUTTON_GAP();
        local offset = -((this.halfBorder + adjustedBorder));
        local rectWidth = ((width + this.border) - adjustedBorder);
        local rectHeight = ((height + this.border) - adjustedBorder);
        if ((::J2MEUtil.isJ2ME_0() || ::J2MEUtil.isHTML_0())) {
            local rectangleAdjustedAnimation = this.selectedAnimationArray[index];
            rectangleAdjustedAnimation.setWidth_1(rectWidth);
            rectangleAdjustedAnimation.setHeight_1(rectHeight);
            rectangleAdjustedAnimation.setOffsetX_1(offset);
            rectangleAdjustedAnimation.setOffsetY_1(offset);
            rectangleAdjustedAnimation.setBasicColorP_1(selectedButtonColor);
        } else {
            local rectangleAdjustedAnimation = this.selectedAnimationArray[index];
            rectangleAdjustedAnimation.setWidth_1(rectWidth);
            rectangleAdjustedAnimation.setHeight_1(rectHeight);
            rectangleAdjustedAnimation.setOffsetX_1(offset);
            rectangleAdjustedAnimation.setOffsetY_1(offset);
            rectangleAdjustedAnimation.setBasicColorP_1(selectedButtonColor);
        }
        adjustedBorder = 4;
        if ((::J2MEUtil.isJ2ME_0() || ::J2MEUtil.isHTML_0())) {
            local rectangleAdjustedAnimation = this.unSelectedAnimationArray[index];
            rectangleAdjustedAnimation.setWidth_1(rectWidth);
            rectangleAdjustedAnimation.setHeight_1(rectHeight);
            rectangleAdjustedAnimation.setOffsetX_1(offset);
            rectangleAdjustedAnimation.setOffsetY_1(offset);
            rectangleAdjustedAnimation.setBasicColorP_1(buttonColor);
        } else {
            local rectangleAdjustedAnimation = this.unSelectedAnimationArray[index];
            rectangleAdjustedAnimation.setWidth_1(rectWidth);
            rectangleAdjustedAnimation.setHeight_1(rectHeight);
            rectangleAdjustedAnimation.setOffsetX_1(offset);
            rectangleAdjustedAnimation.setOffsetY_1(offset);
            rectangleAdjustedAnimation.setBasicColorP_1(buttonColor);
        }
    }
    

    function getSelectedCommand_0() {
        local index = ::ScrollCurrentSelectionForm.getSelectedIndex_0.call(this);
        local commandTextItem = this.get_1(index);
        return commandTextItem.getCommand_0();
    }
    

    function append_1(item) {
        local result = ::ScrollCurrentSelectionForm.append_1.call(this, item);
        this.addAt_2(result, item);
        return result;
    }
    

    function delete_1(itemNum) {
        ::ScrollCurrentSelectionForm.delete_1.call(this, itemNum);
    }
    

    function deleteAll_0() {
        this.initAnimations_0();
        ::ScrollCurrentSelectionForm.deleteAll_0.call(this);
    }
    

    function insert_2(itemNum, item) {
        ::ScrollCurrentSelectionForm.insert_2.call(this, itemNum, item);
    }
    

    function set_2(itemNum, item) {
        ::ScrollCurrentSelectionForm.set_2.call(this, itemNum, item);
    }
    

    function paint_1(graphics) {
        this.myFontProcessor.process_1(graphics);
        ::ScrollCurrentSelectionForm.paint_1.call(this, graphics);
    }
    

    function paintItem_5(graphics, index, item, x, y) {
        this.selectedAnimationArray[index].paintXY_3(graphics, x, y);
        return ::ScrollCurrentSelectionForm.paintItem_5.call(this, graphics, index, item, x, y);
    }
    

    function paintUnselectedItem_5(graphics, index, item, x, y) {
        this.unSelectedAnimationArray[index].paintXY_3(graphics, x, y);
        return ::ScrollCurrentSelectionForm.paintUnselectedItem_5.call(this, graphics, index, item, x, y);
    }
}


