/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.building

::BuildingInfoHudPaintable <- class(::SelectionHudPaintable) {
    static jclassname = "BuildingInfoHudPaintable";
    static jpackage = "org.allbinary.game.layer.building";
    static jinterfaces = " ";
    static jclinitstate = [0, "BuildingInfoHudPaintable"];
    logUtil = null;
    HEALTH = null;
    productivityHud = null;
    efficiencyHud = null;
    healthHud = null;
    maxHealthHud = null;
    rtsLayer = null;
    currentHealth = 0;

    function initFields_BuildingInfoHudPaintable() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.HEALTH = "Health:";
        ;
        ;
        ;
        ;
        this.rtsLayer = ::NullPathFindingLayer.staticGet_NULL_PATH_FINDING_LAYER();
        this.currentHealth = 0;
    }
    function staticGet_instance() {
        if (::BuildingInfoHudPaintable.jclinitstate[0] != 3) {
            ::jclinit(::BuildingInfoHudPaintable);
            if (!("BuildingInfoHudPaintable.instance" in ::jstatic)) {
                ::jstatic["BuildingInfoHudPaintable.instance"] <- null;
                ::jstatic["BuildingInfoHudPaintable.instance"] <- ::BuildingInfoHudPaintable().jinit_BuildingInfoHudPaintable_0();
            }
        }
        return ::jstatic["BuildingInfoHudPaintable.instance"];
    }
    function staticSet_instance(value) {
        if (::BuildingInfoHudPaintable.jclinitstate[0] != 3) ::jclinit(::BuildingInfoHudPaintable);
        ::jstatic["BuildingInfoHudPaintable.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BuildingInfoHudPaintable, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BuildingInfoHudPaintable.staticGet_instance();
    }
    

    function jinit_BuildingInfoHudPaintable_0() {
        if (::BuildingInfoHudPaintable.jclinitstate[0] != 3) ::jclinit(::BuildingInfoHudPaintable);
        ::SelectionHudPaintable.jinit_SelectionHudPaintable_0.call(this);
        this.initFields_BuildingInfoHudPaintable();
        local numberStringHudFactory = ::NumberStringHudFactory.getInstance_0();
        local productivityHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        local efficiencyHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        local healthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        local maxHealthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        try {
            local basicHudFactory = ::BasicHudFactory.getInstance_0();
            local basicColor = this.getBasicColorP_0();
            local textX = this.textX;
            local y = this.y;
            productivityHud = ::BuildingInfoHudPaintable_BuildingNumberHud().jinit_BuildingInfoHudPaintable_BuildingNumberHud_9("Productivity:", 999, basicHudFactory, basicColor, textX, y, 1, 0, true);
            efficiencyHud = ::BuildingInfoHudPaintable_BuildingNumberHud().jinit_BuildingInfoHudPaintable_BuildingNumberHud_9("Efficiency:", 999, basicHudFactory, basicColor, textX, y, 2, 0, false);
            healthHud = ::BuildingInfoHudPaintable_BuildingNumberHud().jinit_BuildingInfoHudPaintable_BuildingNumberHud_9(this.HEALTH, 99999, basicHudFactory, basicColor, textX, y, 3, 0, true);
            maxHealthHud = ::BuildingInfoHudPaintable_BuildingNumberHud().jinit_BuildingInfoHudPaintable_BuildingNumberHud_9("/ ", 99999, basicHudFactory, basicColor, textX, y, 3, ::jint(::jcall(this.HEALTH, "length_0") + 1), false);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        this.productivityHud = productivityHud;
        this.efficiencyHud = efficiencyHud;
        this.healthHud = healthHud;
        this.maxHealthHud = maxHealthHud;
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        local totalLength = ::jint(::jcall(this.HEALTH, "length_0") + ::MathUtil.getInstance_0().getTotalDigits_1(this.currentHealth));
        this.maxHealthHud.setX_1((this.textX + ::MyFontProcessor.defaultStringWidth_2(font, totalLength)));
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function setBasicColorP_1(basicColor) {
        ::SelectionHudPaintable.setBasicColorP_1.call(this, basicColor);
        this.productivityHud.setBasicColorP_1(basicColor);
        this.efficiencyHud.setBasicColorP_1(basicColor);
        this.healthHud.setBasicColorP_1(basicColor);
        this.maxHealthHud.setBasicColorP_1(basicColor);
    }
    

    function paint_1(graphics) {
        ::SelectionHudPaintable.paint_1.call(this, graphics);
        this.myFontProcessor.process_1(graphics);
        this.productivityHud.paint_1(graphics);
        this.efficiencyHud.paint_1(graphics);
        this.healthHud.paint_1(graphics);
        this.maxHealthHud.paint_1(graphics);
        this.getAnimationInterface_0().paintXY_3(graphics, this.imageX, this.y);
    }
    

    function updateSelectionInfo_0() {
        local buildingLayer = this.rtsLayer;
        this.setName_1(::jcall(buildingLayer, "getName_0"));
        this.setAnimationInterface_1(buildingLayer.getVerticleBuildAnimationInterface_0());
        this.productivityHud.set_1(buildingLayer.getProductivity_0());
        this.efficiencyHud.set_1((buildingLayer.getEfficiency_0() / 100));
        this.currentHealth = buildingLayer.getHealthInterface_0().getHealth_0();
        this.healthHud.set_1(this.currentHealth);
        this.myFontProcessor = this.updateMyFontProcessor;
        this.maxHealthHud.set_1(buildingLayer.getHealthInterface_0().getMaxHealth_0());
    }
    

    function setRtsLayer_1(rtsLayer) {
        this.rtsLayer = rtsLayer;
    }
}

::BuildingInfoHudPaintable_BuildingNumberHud <- class(::NumberStringHud) {
    static jclassname = "BuildingInfoHudPaintable_BuildingNumberHud";
    static jpackage = "org.allbinary.game.layer.building";
    static jinterfaces = " ";
    baseTextX = 0;
    baseY = 0;
    row = 0;
    prefixLength = 0;
    positionBeforeMeasurement = false;

    function initFields_BuildingInfoHudPaintable_BuildingNumberHud() {
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_BuildingInfoHudPaintable_BuildingNumberHud_9(label, maximum, basicHudFactory, basicColor, baseTextX, baseY, row, prefixLength, positionBeforeMeasurement) {
            ::NumberStringHud.jinit_NumberStringHud_6.call(this, label, maximum, basicHudFactory.ABSOLUTE, basicHudFactory.HORIZONTAL, 0, basicColor);
            this.initFields_BuildingInfoHudPaintable_BuildingNumberHud();
            this.baseTextX = baseTextX;
            this.baseY = baseY;
            this.row = row;
            this.prefixLength = prefixLength;
            this.positionBeforeMeasurement = positionBeforeMeasurement;
            return this;
        }
        

        function updateMeasurement_1(graphics) {
            if (!this.positionBeforeMeasurement) {
                ::NumberStringHud.updateMeasurement_1.call(this, graphics);
            }
            local font = graphics.getFont_0();
            this.updateMaxWidth = ::jint(this.baseTextX + ::jint(this.prefixLength * font.getHeight_0()));
            this.updateMaxHeight = ::jint(this.baseY + ::jint(this.row * font.getHeight_0()));
            if (this.positionBeforeMeasurement) {
                ::NumberStringHud.updateMeasurement_1.call(this, graphics);
            }
        }
}


