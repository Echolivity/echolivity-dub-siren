{
	"patcher": {
		"fileversion": 1,
		"appversion": {
			"major": 8,
			"minor": 6,
			"revision": 0,
			"architecture": "x64",
			"modernui": 1
		},
		"classnamespace": "box",
		"rect": [
			60,
			80,
			1700,
			1300
		],
		"openrect": [
			0,
			0,
			1064,
			169
		],
		"bglocked": 0,
		"openinpresentation": 1,
		"default_fontsize": 10.0,
		"default_fontface": 0,
		"default_fontname": "Arial Bold",
		"gridonopen": 1,
		"gridsize": [
			8.0,
			8.0
		],
		"gridsnaponopen": 1,
		"objectsnaponopen": 1,
		"statusbarvisible": 2,
		"toolbarvisible": 1,
		"devicewidth": 1064.0,
		"description": "Echolivity Dub Siren - performance dub siren instrument",
		"digest": "Echolivity Dub Siren 0.1.0",
		"tags": "dub siren reggae sound-system echolivity",
		"boxes": [
			{
				"box": {
					"id": "obj-1",
					"maxclass": "panel",
					"patching_rect": [
						1400,
						40,
						100,
						50
					],
					"presentation": 1,
					"presentation_rect": [
						0,
						0,
						1064,
						169
					],
					"bgcolor": [
						0.06,
						0.06,
						0.05,
						1.0
					],
					"mode": 0,
					"background": 1,
					"numinlets": 1,
					"numoutlets": 0,
					"border": 0,
					"rounded": 0
				}
			},
			{
				"box": {
					"id": "obj-2",
					"maxclass": "comment",
					"patching_rect": [
						1400,
						904,
						200,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						300,
						140,
						600,
						14
					],
					"text": "Panel images not found: keep the siren_*.png files next to the .amxd, or Freeze the device in Max.",
					"fontsize": 8.0,
					"textcolor": [
						0.82,
						0.76,
						0.58,
						1.0
					],
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"background": 1
				}
			},
			{
				"box": {
					"id": "obj-3",
					"maxclass": "fpic",
					"patching_rect": [
						1400,
						10,
						120,
						30
					],
					"presentation": 1,
					"presentation_rect": [
						0,
						0,
						1064,
						169
					],
					"pic": "siren_faceplate.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"background": 1
				}
			},
			{
				"box": {
					"id": "obj-184",
					"maxclass": "fpic",
					"pic": "siren_knob_k28.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						139.0,
						22.0,
						28,
						28
					],
					"patching_rect": [
						1500,
						66,
						28,
						28
					]
				}
			},
			{
				"box": {
					"id": "obj-4",
					"maxclass": "live.dial",
					"patching_rect": [
						40,
						400,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						128,
						8,
						50,
						52
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Pitch",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Pitch",
							"parameter_shortname": "PITCH",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								700
							],
							"parameter_mmin": 30,
							"parameter_mmax": 4000,
							"parameter_unitstyle": 3,
							"parameter_exponent": 3.0
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.86,
						0.11,
						0.13,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-187",
					"maxclass": "fpic",
					"pic": "siren_knob_k28.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						191.0,
						22.0,
						28,
						28
					],
					"patching_rect": [
						1500,
						92,
						28,
						28
					]
				}
			},
			{
				"box": {
					"id": "obj-5",
					"maxclass": "live.dial",
					"patching_rect": [
						100,
						400,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						180,
						8,
						50,
						52
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Sweep",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Sweep",
							"parameter_shortname": "SWEEP",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								60
							],
							"parameter_mmin": -100,
							"parameter_mmax": 100,
							"parameter_unitstyle": 5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-190",
					"maxclass": "fpic",
					"pic": "siren_knob_k28.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						243.0,
						22.0,
						28,
						28
					],
					"patching_rect": [
						1500,
						118,
						28,
						28
					]
				}
			},
			{
				"box": {
					"id": "obj-6",
					"maxclass": "live.dial",
					"patching_rect": [
						160,
						400,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						232,
						8,
						50,
						52
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Rate",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Rate",
							"parameter_shortname": "RATE",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1.2
							],
							"parameter_mmin": 0.05,
							"parameter_mmax": 20,
							"parameter_unitstyle": 3,
							"parameter_exponent": 2.5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-193",
					"maxclass": "fpic",
					"pic": "siren_knob_k28.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						295.0,
						22.0,
						28,
						28
					],
					"patching_rect": [
						1500,
						144,
						28,
						28
					]
				}
			},
			{
				"box": {
					"id": "obj-7",
					"maxclass": "live.dial",
					"patching_rect": [
						220,
						400,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						284,
						8,
						50,
						52
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Depth",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Depth",
							"parameter_shortname": "DEPTH",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								12
							],
							"parameter_mmin": 0,
							"parameter_mmax": 48,
							"parameter_unitstyle": 7
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.86,
						0.11,
						0.13,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-196",
					"maxclass": "fpic",
					"pic": "siren_knob_k28.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						347.0,
						22.0,
						28,
						28
					],
					"patching_rect": [
						1500,
						170,
						28,
						28
					]
				}
			},
			{
				"box": {
					"id": "obj-8",
					"maxclass": "live.dial",
					"patching_rect": [
						280,
						400,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						336,
						8,
						50,
						52
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Wobble",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Wobble",
							"parameter_shortname": "WOBBLE",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								5
							],
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-199",
					"maxclass": "fpic",
					"pic": "siren_knob_k28.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						399.0,
						22.0,
						28,
						28
					],
					"patching_rect": [
						1500,
						196,
						28,
						28
					]
				}
			},
			{
				"box": {
					"id": "obj-9",
					"maxclass": "live.dial",
					"patching_rect": [
						340,
						400,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						388,
						8,
						50,
						52
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Wave",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Wave",
							"parameter_shortname": "WAVE",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 3,
							"parameter_unitstyle": 1
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-202",
					"maxclass": "fpic",
					"pic": "siren_knob_k28.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						451.0,
						22.0,
						28,
						28
					],
					"patching_rect": [
						1500,
						222,
						28,
						28
					]
				}
			},
			{
				"box": {
					"id": "obj-10",
					"maxclass": "live.dial",
					"patching_rect": [
						400,
						400,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						440,
						8,
						50,
						52
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Mix",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Mix",
							"parameter_shortname": "MIX",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.86,
						0.11,
						0.13,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-205",
					"maxclass": "fpic",
					"pic": "siren_knob_k28.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						503.0,
						22.0,
						28,
						28
					],
					"patching_rect": [
						1500,
						248,
						28,
						28
					]
				}
			},
			{
				"box": {
					"id": "obj-11",
					"maxclass": "live.dial",
					"patching_rect": [
						460,
						400,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						492,
						8,
						50,
						52
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Filter",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Filter",
							"parameter_shortname": "FILTER",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								6000
							],
							"parameter_mmin": 40,
							"parameter_mmax": 18000,
							"parameter_unitstyle": 3,
							"parameter_exponent": 3.0
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-208",
					"maxclass": "fpic",
					"pic": "siren_knob_k28.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						555.0,
						22.0,
						28,
						28
					],
					"patching_rect": [
						1500,
						274,
						28,
						28
					]
				}
			},
			{
				"box": {
					"id": "obj-12",
					"maxclass": "live.dial",
					"patching_rect": [
						520,
						400,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						544,
						8,
						50,
						52
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Resonance",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Resonance",
							"parameter_shortname": "RESO",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								20
							],
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-211",
					"maxclass": "fpic",
					"pic": "siren_knob_k28.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						607.0,
						22.0,
						28,
						28
					],
					"patching_rect": [
						1500,
						300,
						28,
						28
					]
				}
			},
			{
				"box": {
					"id": "obj-13",
					"maxclass": "live.dial",
					"patching_rect": [
						580,
						400,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						596,
						8,
						50,
						52
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Drive",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Drive",
							"parameter_shortname": "DRIVE",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								15
							],
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.86,
						0.11,
						0.13,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-214",
					"maxclass": "fpic",
					"pic": "siren_knob_k28.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						659.0,
						22.0,
						28,
						28
					],
					"patching_rect": [
						1500,
						326,
						28,
						28
					]
				}
			},
			{
				"box": {
					"id": "obj-14",
					"maxclass": "live.dial",
					"patching_rect": [
						640,
						400,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						648,
						8,
						50,
						52
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Feedback",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Feedback",
							"parameter_shortname": "FEEDBK",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-217",
					"maxclass": "fpic",
					"pic": "siren_knob_k28.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						711.0,
						22.0,
						28,
						28
					],
					"patching_rect": [
						1500,
						352,
						28,
						28
					]
				}
			},
			{
				"box": {
					"id": "obj-15",
					"maxclass": "live.dial",
					"patching_rect": [
						700,
						400,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						700,
						8,
						50,
						52
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Level",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Level",
							"parameter_shortname": "LEVEL",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								-6
							],
							"parameter_mmin": -70,
							"parameter_mmax": 6,
							"parameter_unitstyle": 4
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-220",
					"maxclass": "fpic",
					"pic": "siren_knob_k28.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						771.0,
						22.0,
						28,
						28
					],
					"patching_rect": [
						1500,
						378,
						28,
						28
					]
				}
			},
			{
				"box": {
					"id": "obj-16",
					"maxclass": "live.dial",
					"patching_rect": [
						700,
						640,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						760,
						8,
						50,
						52
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Send Dub Delay",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Send Dub Delay",
							"parameter_shortname": "DLY>A",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.86,
						0.11,
						0.13,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-223",
					"maxclass": "fpic",
					"pic": "siren_knob_k28.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						823.0,
						22.0,
						28,
						28
					],
					"patching_rect": [
						1500,
						404,
						28,
						28
					]
				}
			},
			{
				"box": {
					"id": "obj-17",
					"maxclass": "live.dial",
					"patching_rect": [
						760,
						640,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						812,
						8,
						50,
						52
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Send Spring",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Send Spring",
							"parameter_shortname": "SPRG>B",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-226",
					"maxclass": "fpic",
					"pic": "siren_knob_k28.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						875.0,
						22.0,
						28,
						28
					],
					"patching_rect": [
						1500,
						430,
						28,
						28
					]
				}
			},
			{
				"box": {
					"id": "obj-18",
					"maxclass": "live.dial",
					"patching_rect": [
						820,
						640,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						864,
						8,
						50,
						52
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Send FX",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Send FX",
							"parameter_shortname": "FX>C",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-19",
					"maxclass": "comment",
					"patching_rect": [
						1400,
						972,
						200,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						924,
						9,
						132,
						14
					],
					"text": "TRACK SENDS",
					"fontsize": 8.0,
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0
				}
			},
			{
				"box": {
					"id": "obj-20",
					"maxclass": "comment",
					"patching_rect": [
						1400,
						976,
						200,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						924,
						23,
						132,
						12
					],
					"text": "A: dub delay return",
					"fontsize": 7.5,
					"textcolor": [
						0.86,
						0.11,
						0.13,
						1.0
					],
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0
				}
			},
			{
				"box": {
					"id": "obj-21",
					"maxclass": "comment",
					"patching_rect": [
						1400,
						980,
						200,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						924,
						35,
						132,
						12
					],
					"text": "B: Fisher spring return",
					"fontsize": 7.5,
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0
				}
			},
			{
				"box": {
					"id": "obj-22",
					"maxclass": "comment",
					"patching_rect": [
						1400,
						984,
						200,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						924,
						47,
						132,
						12
					],
					"text": "C: external FX return",
					"fontsize": 7.5,
					"textcolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0
				}
			},
			{
				"box": {
					"id": "obj-23",
					"maxclass": "comment",
					"patching_rect": [
						1400,
						988,
						200,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						128,
						64,
						80,
						13
					],
					"text": "A CLASSIC",
					"fontsize": 8.0,
					"textcolor": [
						0.86,
						0.11,
						0.13,
						1.0
					],
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0
				}
			},
			{
				"box": {
					"id": "obj-229",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						136.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						456,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-24",
					"maxclass": "live.dial",
					"patching_rect": [
						760,
						400,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						128,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "A Level",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "A Level",
							"parameter_shortname": "A LVL",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								100
							],
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.86,
						0.11,
						0.13,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-232",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						176.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						482,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-25",
					"maxclass": "live.dial",
					"patching_rect": [
						820,
						400,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						168,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Pulse Width",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Pulse Width",
							"parameter_shortname": "PW",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								50
							],
							"parameter_mmin": 5,
							"parameter_mmax": 95,
							"parameter_unitstyle": 5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.86,
						0.11,
						0.13,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-26",
					"maxclass": "comment",
					"patching_rect": [
						1400,
						1000,
						200,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						214,
						64,
						160,
						13
					],
					"text": "B NOISE",
					"fontsize": 8.0,
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0
				}
			},
			{
				"box": {
					"id": "obj-235",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						222.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						508,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-27",
					"maxclass": "live.dial",
					"patching_rect": [
						880,
						400,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						214,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "B Level",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "B Level",
							"parameter_shortname": "B LVL",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								100
							],
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-238",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						262.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						534,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-28",
					"maxclass": "live.dial",
					"patching_rect": [
						940,
						400,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						254,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Noise Color",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Noise Color",
							"parameter_shortname": "PINK",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								50
							],
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-241",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						302.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						560,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-29",
					"maxclass": "live.dial",
					"patching_rect": [
						1000,
						400,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						294,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Noise Q",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Noise Q",
							"parameter_shortname": "B Q",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								60
							],
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-244",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						342.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						586,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-30",
					"maxclass": "live.dial",
					"patching_rect": [
						1060,
						400,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						334,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Noise Filter Bal",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Noise Filter Bal",
							"parameter_shortname": "B BAL",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								70
							],
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-31",
					"maxclass": "comment",
					"patching_rect": [
						1400,
						1020,
						200,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						380,
						64,
						200,
						13
					],
					"text": "C DUAL",
					"fontsize": 8.0,
					"textcolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0
				}
			},
			{
				"box": {
					"id": "obj-247",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						388.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						612,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-32",
					"maxclass": "live.dial",
					"patching_rect": [
						1120,
						400,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						380,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "C Level",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "C Level",
							"parameter_shortname": "C LVL",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-250",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						428.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						638,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-33",
					"maxclass": "live.dial",
					"patching_rect": [
						1180,
						400,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						420,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "C Detune",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "C Detune",
							"parameter_shortname": "DETUNE",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								7
							],
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 1
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-253",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						468.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						664,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-34",
					"maxclass": "live.dial",
					"patching_rect": [
						40,
						480,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						460,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "C Interval",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "C Interval",
							"parameter_shortname": "INTVL",
							"parameter_type": 1,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": -24,
							"parameter_mmax": 24,
							"parameter_unitstyle": 7
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-256",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						508.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						690,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-35",
					"maxclass": "live.dial",
					"patching_rect": [
						100,
						480,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						500,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "C Wave 2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "C Wave 2",
							"parameter_shortname": "WAVE 2",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							],
							"parameter_mmin": 0,
							"parameter_mmax": 3,
							"parameter_unitstyle": 1
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-259",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						548.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						716,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-36",
					"maxclass": "live.dial",
					"patching_rect": [
						160,
						480,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						540,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "C Balance",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "C Balance",
							"parameter_shortname": "C BAL",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								50
							],
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-37",
					"maxclass": "comment",
					"patching_rect": [
						1400,
						1044,
						200,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						586,
						64,
						80,
						13
					],
					"text": "D SUB",
					"fontsize": 8.0,
					"textcolor": [
						0.86,
						0.11,
						0.13,
						1.0
					],
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0
				}
			},
			{
				"box": {
					"id": "obj-262",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						594.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						742,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-38",
					"maxclass": "live.dial",
					"patching_rect": [
						220,
						480,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						586,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "D Level",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "D Level",
							"parameter_shortname": "D LVL",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.86,
						0.11,
						0.13,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-265",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						634.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						768,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-39",
					"maxclass": "live.dial",
					"patching_rect": [
						280,
						480,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						626,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Sub Saturation",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Sub Saturation",
							"parameter_shortname": "SAT",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								20
							],
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.86,
						0.11,
						0.13,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-40",
					"maxclass": "comment",
					"patching_rect": [
						1400,
						1056,
						200,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						672,
						64,
						240,
						13
					],
					"text": "MOD",
					"fontsize": 8.0,
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0
				}
			},
			{
				"box": {
					"id": "obj-268",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						680.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						794,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-41",
					"maxclass": "live.dial",
					"patching_rect": [
						340,
						480,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						672,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Slide Amount",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Slide Amount",
							"parameter_shortname": "SLIDE",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 24,
							"parameter_unitstyle": 7
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-271",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						720.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						820,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-42",
					"maxclass": "live.dial",
					"patching_rect": [
						400,
						480,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						712,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Attack",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Attack",
							"parameter_shortname": "ATK",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								5
							],
							"parameter_mmin": 1,
							"parameter_mmax": 3000,
							"parameter_unitstyle": 2,
							"parameter_exponent": 3.0
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-274",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						760.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						846,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-43",
					"maxclass": "live.dial",
					"patching_rect": [
						460,
						480,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						752,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Release",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Release",
							"parameter_shortname": "REL",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								250
							],
							"parameter_mmin": 1,
							"parameter_mmax": 5000,
							"parameter_unitstyle": 2,
							"parameter_exponent": 3.0
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-277",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						800.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						872,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-44",
					"maxclass": "live.dial",
					"patching_rect": [
						520,
						480,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						792,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Rate Memory 1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Rate Memory 1",
							"parameter_shortname": "RATE 1",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.5
							],
							"parameter_mmin": 0.05,
							"parameter_mmax": 20,
							"parameter_unitstyle": 3,
							"parameter_exponent": 2.5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-280",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						840.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						898,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-45",
					"maxclass": "live.dial",
					"patching_rect": [
						580,
						480,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						832,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Rate Memory 2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Rate Memory 2",
							"parameter_shortname": "RATE 2",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							],
							"parameter_mmin": 0.05,
							"parameter_mmax": 20,
							"parameter_unitstyle": 3,
							"parameter_exponent": 2.5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-283",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						880.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						924,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-46",
					"maxclass": "live.dial",
					"patching_rect": [
						640,
						480,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						872,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Rate Memory 3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Rate Memory 3",
							"parameter_shortname": "RATE 3",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								6
							],
							"parameter_mmin": 0.05,
							"parameter_mmax": 20,
							"parameter_unitstyle": 3,
							"parameter_exponent": 2.5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-47",
					"maxclass": "comment",
					"patching_rect": [
						1400,
						1084,
						200,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						918,
						64,
						40,
						13
					],
					"text": "FILT",
					"fontsize": 8.0,
					"textcolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0
				}
			},
			{
				"box": {
					"id": "obj-286",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						926.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						950,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-48",
					"maxclass": "live.dial",
					"patching_rect": [
						700,
						480,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						918,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Filter Track",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Filter Track",
							"parameter_shortname": "TRACK",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-49",
					"maxclass": "comment",
					"patching_rect": [
						1400,
						1092,
						200,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						964,
						64,
						40,
						13
					],
					"text": "FBK",
					"fontsize": 8.0,
					"textcolor": [
						0.86,
						0.11,
						0.13,
						1.0
					],
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0
				}
			},
			{
				"box": {
					"id": "obj-289",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						972.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						976,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-50",
					"maxclass": "live.dial",
					"patching_rect": [
						760,
						480,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						964,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Feedback Time",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Feedback Time",
							"parameter_shortname": "FB TIME",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								12
							],
							"parameter_mmin": 1,
							"parameter_mmax": 60,
							"parameter_unitstyle": 2
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.86,
						0.11,
						0.13,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-51",
					"maxclass": "comment",
					"patching_rect": [
						1400,
						1100,
						200,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						1010,
						64,
						40,
						13
					],
					"text": "MIDI",
					"fontsize": 8.0,
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0
				}
			},
			{
				"box": {
					"id": "obj-292",
					"maxclass": "fpic",
					"pic": "siren_knob_k24.png",
					"autofit": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"presentation_rect": [
						1018.0,
						92.0,
						24,
						24
					],
					"patching_rect": [
						1500,
						1002,
						24,
						24
					]
				}
			},
			{
				"box": {
					"id": "obj-52",
					"maxclass": "live.dial",
					"patching_rect": [
						820,
						480,
						44,
						48
					],
					"presentation": 1,
					"presentation_rect": [
						1010,
						78,
						40,
						48
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"varname": "Velocity Amount",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Velocity Amount",
							"parameter_shortname": "VEL",
							"parameter_type": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								50
							],
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 5
						}
					},
					"activedialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"activeneedlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"needlecolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"dialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activefgdialcolor": [
						0.0,
						0.0,
						0.0,
						0.0
					],
					"triangle": 0
				}
			},
			{
				"box": {
					"id": "obj-53",
					"maxclass": "live.tab",
					"patching_rect": [
						880,
						480,
						60,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						586,
						130,
						78,
						16
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"varname": "Sub Octave",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Sub Octave",
							"parameter_shortname": "SUB OCT",
							"parameter_type": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 2,
							"parameter_enum": [
								"-1",
								"-2",
								"-3"
							]
						}
					},
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"num_lines_presentation": 0,
					"num_lines_patching": 1,
					"bgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"activebgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"bgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activebgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"textcolor": [
						0.95,
						0.92,
						0.82,
						1.0
					],
					"textoncolor": [
						0.06,
						0.06,
						0.05,
						1.0
					],
					"bordercolor": [
						0.35,
						0.33,
						0.28,
						1.0
					],
					"focusbordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"tricolor": [
						0.99,
						0.8,
						0.1,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-54",
					"maxclass": "live.menu",
					"patching_rect": [
						940,
						480,
						60,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						672,
						130,
						66,
						16
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"varname": "LFO Shape",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "LFO Shape",
							"parameter_shortname": "SHAPE",
							"parameter_type": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 7,
							"parameter_enum": [
								"Sine",
								"Triangle",
								"Ramp Up",
								"Ramp Down",
								"Square",
								"Spin-Up",
								"Bounce",
								"S&H"
							]
						}
					},
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"bgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"activebgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"bgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activebgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"textcolor": [
						0.95,
						0.92,
						0.82,
						1.0
					],
					"textoncolor": [
						0.06,
						0.06,
						0.05,
						1.0
					],
					"bordercolor": [
						0.35,
						0.33,
						0.28,
						1.0
					],
					"focusbordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"tricolor": [
						0.99,
						0.8,
						0.1,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-55",
					"maxclass": "live.text",
					"patching_rect": [
						1000,
						480,
						60,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						740,
						130,
						36,
						16
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"varname": "Tempo Sync",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Tempo Sync",
							"parameter_shortname": "SYNC",
							"parameter_type": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_enum": [
								"off",
								"on"
							]
						}
					},
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"mode": 1,
					"text": "SYNC",
					"texton": "SYNC",
					"bgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"activebgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"bgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activebgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"textcolor": [
						0.95,
						0.92,
						0.82,
						1.0
					],
					"textoncolor": [
						0.06,
						0.06,
						0.05,
						1.0
					],
					"bordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"focusbordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-56",
					"maxclass": "live.menu",
					"patching_rect": [
						1060,
						480,
						60,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						778,
						130,
						56,
						16
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"varname": "Sync Division",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Sync Division",
							"parameter_shortname": "DIV",
							"parameter_type": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								6
							],
							"parameter_mmin": 0,
							"parameter_mmax": 10,
							"parameter_enum": [
								"1/32",
								"1/16T",
								"1/16",
								"1/8T",
								"1/8",
								"1/4T",
								"1/4",
								"1/2",
								"1 bar",
								"2 bars",
								"4 bars"
							]
						}
					},
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"bgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"activebgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"bgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activebgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"textcolor": [
						0.95,
						0.92,
						0.82,
						1.0
					],
					"textoncolor": [
						0.06,
						0.06,
						0.05,
						1.0
					],
					"bordercolor": [
						0.35,
						0.33,
						0.28,
						1.0
					],
					"focusbordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"tricolor": [
						0.99,
						0.8,
						0.1,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-57",
					"maxclass": "live.text",
					"patching_rect": [
						1120,
						480,
						60,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						836,
						130,
						74,
						16
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"varname": "LFO Retrigger",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "LFO Retrigger",
							"parameter_shortname": "RTRG",
							"parameter_type": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							],
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_enum": [
								"off",
								"on"
							]
						}
					},
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"mode": 1,
					"text": "RTRG",
					"texton": "RTRG",
					"bgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"activebgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"bgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activebgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"textcolor": [
						0.95,
						0.92,
						0.82,
						1.0
					],
					"textoncolor": [
						0.06,
						0.06,
						0.05,
						1.0
					],
					"bordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"focusbordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-58",
					"maxclass": "live.tab",
					"patching_rect": [
						1180,
						480,
						60,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						672,
						148,
						238,
						16
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"varname": "Rate Select",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Rate Select",
							"parameter_shortname": "RATE SEL",
							"parameter_type": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 3,
							"parameter_enum": [
								"KNOB",
								"R1",
								"R2",
								"R3"
							]
						}
					},
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"num_lines_presentation": 0,
					"num_lines_patching": 1,
					"bgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"activebgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"bgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activebgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"textcolor": [
						0.95,
						0.92,
						0.82,
						1.0
					],
					"textoncolor": [
						0.06,
						0.06,
						0.05,
						1.0
					],
					"bordercolor": [
						0.35,
						0.33,
						0.28,
						1.0
					],
					"focusbordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"tricolor": [
						0.99,
						0.8,
						0.1,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-59",
					"maxclass": "live.tab",
					"patching_rect": [
						40,
						560,
						60,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						918,
						130,
						40,
						34
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"varname": "Filter Mode",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Filter Mode",
							"parameter_shortname": "F MODE",
							"parameter_type": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 2,
							"parameter_enum": [
								"LP",
								"BP",
								"HP"
							]
						}
					},
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"num_lines_presentation": 3,
					"num_lines_patching": 1,
					"bgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"activebgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"bgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activebgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"textcolor": [
						0.95,
						0.92,
						0.82,
						1.0
					],
					"textoncolor": [
						0.06,
						0.06,
						0.05,
						1.0
					],
					"bordercolor": [
						0.35,
						0.33,
						0.28,
						1.0
					],
					"focusbordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"tricolor": [
						0.99,
						0.8,
						0.1,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-60",
					"maxclass": "live.text",
					"patching_rect": [
						100,
						560,
						60,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						964,
						130,
						40,
						16
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"varname": "Hard Distortion",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Hard Distortion",
							"parameter_shortname": "HARD",
							"parameter_type": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_enum": [
								"off",
								"on"
							]
						}
					},
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"mode": 1,
					"text": "HARD",
					"texton": "HARD",
					"bgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"activebgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"bgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activebgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"textcolor": [
						0.95,
						0.92,
						0.82,
						1.0
					],
					"textoncolor": [
						0.06,
						0.06,
						0.05,
						1.0
					],
					"bordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"focusbordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-61",
					"maxclass": "live.text",
					"patching_rect": [
						160,
						560,
						60,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						1010,
						130,
						40,
						16
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"varname": "Key Tracking",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Key Tracking",
							"parameter_shortname": "KEY",
							"parameter_type": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_enum": [
								"off",
								"on"
							]
						}
					},
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"mode": 1,
					"text": "KEY",
					"texton": "KEY",
					"bgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"activebgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"bgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activebgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"textcolor": [
						0.95,
						0.92,
						0.82,
						1.0
					],
					"textoncolor": [
						0.06,
						0.06,
						0.05,
						1.0
					],
					"bordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"focusbordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-62",
					"maxclass": "comment",
					"patching_rect": [
						1400,
						1144,
						200,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						128,
						134,
						300,
						14
					],
					"text": "ECHOLIVITY DUB SIREN  v0.1.0  -  Stage A prototype",
					"fontsize": 8.5,
					"textcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"fontface": 1,
					"numinlets": 1,
					"numoutlets": 0
				}
			},
			{
				"box": {
					"id": "obj-63",
					"maxclass": "comment",
					"patching_rect": [
						1400,
						1148,
						200,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						128,
						149,
						300,
						13
					],
					"text": "Less interface. More attitude. More dub.",
					"fontsize": 7.5,
					"textcolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"fontface": 0,
					"numinlets": 1,
					"numoutlets": 0
				}
			},
			{
				"box": {
					"id": "obj-64",
					"maxclass": "live.text",
					"patching_rect": [
						220,
						560,
						60,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						6,
						6,
						56,
						46
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"varname": "Fire",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Fire",
							"parameter_shortname": "FIRE",
							"parameter_type": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_enum": [
								"off",
								"on"
							]
						}
					},
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"mode": 1,
					"text": "FIRE",
					"texton": "FIRE",
					"bgcolor": [
						0.45,
						0.06,
						0.07,
						1.0
					],
					"activebgcolor": [
						0.45,
						0.06,
						0.07,
						1.0
					],
					"bgoncolor": [
						0.86,
						0.11,
						0.13,
						1.0
					],
					"activebgoncolor": [
						0.86,
						0.11,
						0.13,
						1.0
					],
					"textcolor": [
						0.95,
						0.92,
						0.82,
						1.0
					],
					"textoncolor": [
						0.95,
						0.92,
						0.82,
						1.0
					],
					"bordercolor": [
						0.86,
						0.11,
						0.13,
						1.0
					],
					"focusbordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-65",
					"maxclass": "ubutton",
					"patching_rect": [
						40,
						300,
						56,
						46
					],
					"presentation": 1,
					"presentation_rect": [
						6,
						6,
						56,
						46
					],
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"bang",
						"bang",
						"",
						"int"
					],
					"handoff": "",
					"hltcolor": [
						1,
						1,
						1,
						0.0
					]
				}
			},
			{
				"box": {
					"id": "obj-66",
					"maxclass": "live.text",
					"patching_rect": [
						220,
						560,
						60,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						66,
						6,
						52,
						21
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"varname": "On Latch",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "On Latch",
							"parameter_shortname": "ON/OFF",
							"parameter_type": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_enum": [
								"off",
								"on"
							]
						}
					},
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"mode": 1,
					"text": "ON/OFF",
					"texton": "ON/OFF",
					"bgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"activebgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"bgoncolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"activebgoncolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"textcolor": [
						0.95,
						0.92,
						0.82,
						1.0
					],
					"textoncolor": [
						0.95,
						0.92,
						0.82,
						1.0
					],
					"bordercolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"focusbordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-67",
					"maxclass": "live.text",
					"patching_rect": [
						280,
						560,
						60,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						66,
						31,
						52,
						21
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"varname": "Flam",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Flam",
							"parameter_shortname": "FLAM",
							"parameter_type": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_enum": [
								"off",
								"on"
							]
						}
					},
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"mode": 0,
					"text": "FLAM",
					"texton": "FLAM",
					"bgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"activebgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"bgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activebgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"textcolor": [
						0.95,
						0.92,
						0.82,
						1.0
					],
					"textoncolor": [
						0.06,
						0.06,
						0.05,
						1.0
					],
					"bordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"focusbordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-68",
					"maxclass": "live.text",
					"patching_rect": [
						280,
						560,
						60,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						6,
						56,
						56,
						18
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"varname": "Retrigger",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Retrigger",
							"parameter_shortname": "RETRIG",
							"parameter_type": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_enum": [
								"off",
								"on"
							]
						}
					},
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"mode": 0,
					"text": "RETRIG",
					"texton": "RETRIG",
					"bgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"activebgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"bgoncolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"activebgoncolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"textcolor": [
						0.95,
						0.92,
						0.82,
						1.0
					],
					"textoncolor": [
						0.95,
						0.92,
						0.82,
						1.0
					],
					"bordercolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"focusbordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-69",
					"maxclass": "live.tab",
					"patching_rect": [
						280,
						560,
						60,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						66,
						56,
						52,
						18
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"varname": "Slide Direction",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Slide Direction",
							"parameter_shortname": "SLIDE DIR",
							"parameter_type": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							],
							"parameter_mmin": 0,
							"parameter_mmax": 2,
							"parameter_enum": [
								"UP",
								"OFF",
								"DN"
							]
						}
					},
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"num_lines_presentation": 0,
					"num_lines_patching": 1,
					"bgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"activebgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"bgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activebgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"textcolor": [
						0.95,
						0.92,
						0.82,
						1.0
					],
					"textoncolor": [
						0.06,
						0.06,
						0.05,
						1.0
					],
					"bordercolor": [
						0.35,
						0.33,
						0.28,
						1.0
					],
					"focusbordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"tricolor": [
						0.99,
						0.8,
						0.1,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-70",
					"maxclass": "live.menu",
					"patching_rect": [
						340,
						560,
						60,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						6,
						78,
						112,
						17
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"varname": "Mode",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Mode",
							"parameter_shortname": "MODE",
							"parameter_type": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							],
							"parameter_mmin": 0,
							"parameter_mmax": 5,
							"parameter_enum": [
								"Manual",
								"Auto Sweep",
								"One-Shot",
								"Random",
								"Rhythmic",
								"Drone"
							]
						}
					},
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"bgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"activebgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"bgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activebgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"textcolor": [
						0.95,
						0.92,
						0.82,
						1.0
					],
					"textoncolor": [
						0.06,
						0.06,
						0.05,
						1.0
					],
					"bordercolor": [
						0.35,
						0.33,
						0.28,
						1.0
					],
					"focusbordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"tricolor": [
						0.99,
						0.8,
						0.1,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-71",
					"maxclass": "live.menu",
					"patching_rect": [
						400,
						560,
						60,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						6,
						99,
						112,
						17
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"varname": "Factory Preset",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Factory Preset",
							"parameter_shortname": "PRESET",
							"parameter_type": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_mmin": 0,
							"parameter_mmax": 10,
							"parameter_enum": [
								"- preset -",
								"Classic Tubby Siren",
								"Scientist Rising Siren",
								"Falling Warning",
								"Deep Sub Siren",
								"Square Wave Alarm",
								"Dub Noise Sweep",
								"Twin Oscillator",
								"Unstable Analog",
								"Rhythmic Siren",
								"Atmospheric Dub Drone"
							],
							"parameter_visibility": 2
						}
					},
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"bgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"activebgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"bgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activebgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"textcolor": [
						0.95,
						0.92,
						0.82,
						1.0
					],
					"textoncolor": [
						0.06,
						0.06,
						0.05,
						1.0
					],
					"bordercolor": [
						0.35,
						0.33,
						0.28,
						1.0
					],
					"focusbordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"tricolor": [
						0.99,
						0.8,
						0.1,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-72",
					"maxclass": "live.tab",
					"patching_rect": [
						400,
						560,
						60,
						20
					],
					"presentation": 1,
					"presentation_rect": [
						6,
						120,
						112,
						17
					],
					"parameter_enable": 1,
					"numinlets": 1,
					"varname": "Octave",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Octave",
							"parameter_shortname": "OCT",
							"parameter_type": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							],
							"parameter_mmin": 0,
							"parameter_mmax": 3,
							"parameter_enum": [
								"-1",
								"0",
								"+1",
								"+2"
							]
						}
					},
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"num_lines_presentation": 0,
					"num_lines_patching": 1,
					"bgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"activebgcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					],
					"bgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"activebgoncolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"textcolor": [
						0.95,
						0.92,
						0.82,
						1.0
					],
					"textoncolor": [
						0.06,
						0.06,
						0.05,
						1.0
					],
					"bordercolor": [
						0.35,
						0.33,
						0.28,
						1.0
					],
					"focusbordercolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"tricolor": [
						0.99,
						0.8,
						0.1,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-73",
					"maxclass": "live.meter~",
					"patching_rect": [
						300,
						760,
						112,
						10
					],
					"presentation": 1,
					"presentation_rect": [
						6,
						142,
						112,
						8
					],
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"list"
					],
					"coldcolor": [
						0.0,
						0.62,
						0.25,
						1.0
					],
					"warmcolor": [
						0.99,
						0.8,
						0.1,
						1.0
					],
					"hotcolor": [
						0.86,
						0.11,
						0.13,
						1.0
					],
					"overloadcolor": [
						0.86,
						0.11,
						0.13,
						1.0
					],
					"offcolor": [
						0.12,
						0.11,
						0.09,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-74",
					"maxclass": "newobj",
					"patching_rect": [
						600,
						1000,
						300,
						22
					],
					"text": "gen~ @title echolivity_dub_siren",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 8,
							"minor": 6,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "dsp.gen",
						"rect": [
							100,
							100,
							900,
							700
						],
						"boxes": [
							{
								"box": {
									"id": "obj-1",
									"maxclass": "codebox",
									"code": "// =====================================================================\n// ECHOLIVITY DUB SIREN  -  gen~ DSP core  v0.1.0 (Stage A prototype)\n// ---------------------------------------------------------------------\n// All parameters arrive as messages \"p_<name> <value>\" on gen~ inlet 1.\n// Mono voice, duplicated to out1/out2.\n// Signal flow:\n//   [A classic osc] [C dual osc] -> tone --\\\n//                                           MIX -> (+ bounded feedback)\n//   [B noise -> pitch-tracking BP] -> noise /      -> main SVF filter\n//   -> DRIVE (soft / hard) -> + [D sub] -> DC block -> amp env * vel\n//   -> LEVEL -> soft-knee output protection (ceiling -0.3 dBFS)\n// =====================================================================\n\n// ---------- helper functions (stateless) ----------------------------\n\n// PolyBLEP residual for band-limiting saw/pulse discontinuities\npbl(pb_t, pb_dt) {\n\tpb_r = 0;\n\tpb_x = 0;\n\tif (pb_t < pb_dt) {\n\t\tpb_x = pb_t / pb_dt;\n\t\tpb_r = pb_x + pb_x - pb_x * pb_x - 1;\n\t}\n\telse if (pb_t > 1 - pb_dt) {\n\t\tpb_x = (pb_t - 1) / pb_dt;\n\t\tpb_r = pb_x * pb_x + pb_x + pb_x + 1;\n\t}\n\treturn pb_r;\n}\n\n// Continuous waveform morph: 0 sine -> 1 triangle -> 2 saw -> 3 pulse\nwmorph(wm_ph, wm_dt, wm_w, wm_pw) {\n\twm_sin = sin(twopi * wm_ph);\n\twm_tri = 1 - 4 * abs(wrap(wm_ph + 0.25, 0, 1) - 0.5);\n\twm_saw = 2 * wm_ph - 1 - pbl(wm_ph, wm_dt);\n\twm_sq = (wm_ph < wm_pw ? 1 : -1) + pbl(wm_ph, wm_dt) - pbl(wrap(wm_ph - wm_pw, 0, 1), wm_dt) - (2 * wm_pw - 1);\n\twm_a = clamp(wm_w, 0, 3);\n\twm_r = 0;\n\tif (wm_a < 1) {\n\t\twm_r = mix(wm_sin, wm_tri, wm_a);\n\t}\n\telse if (wm_a < 2) {\n\t\twm_r = mix(wm_tri, wm_saw, wm_a - 1);\n\t}\n\telse {\n\t\twm_r = mix(wm_saw, wm_sq, wm_a - 2);\n\t}\n\treturn wm_r;\n}\n\n// Unipolar (0..1) modulation shapes\n// 0 sine, 1 triangle, 2 ramp up, 3 ramp down, 4 square,\n// 5 spin-up (capacitor charge), 6 bounce (rectified sine), 7 sample & hold\nlshape(ls_ph, ls_shp, ls_rnd) {\n\tls_u = 0;\n\tls_s = floor(ls_shp + 0.5);\n\tif (ls_s == 0) {\n\t\tls_u = 0.5 - 0.5 * cos(twopi * ls_ph);\n\t}\n\telse if (ls_s == 1) {\n\t\tls_u = 1 - abs(2 * ls_ph - 1);\n\t}\n\telse if (ls_s == 2) {\n\t\tls_u = ls_ph;\n\t}\n\telse if (ls_s == 3) {\n\t\tls_u = 1 - ls_ph;\n\t}\n\telse if (ls_s == 4) {\n\t\tls_u = ls_ph < 0.5 ? 1 : 0;\n\t}\n\telse if (ls_s == 5) {\n\t\tls_u = (1 - exp(-4 * ls_ph)) * 1.0186573;\n\t}\n\telse if (ls_s == 6) {\n\t\tls_u = abs(sin(pi * ls_ph));\n\t}\n\telse {\n\t\tls_u = ls_rnd;\n\t}\n\treturn ls_u;\n}\n\n// ---------- parameters ------------------------------------------------\nParam p_pitch(700, min=30, max=4000);\nParam p_sweep(60, min=-100, max=100);\nParam p_rate(1.2, min=0.05, max=20);\nParam p_depth(12, min=0, max=48);\nParam p_wobble(5, min=0, max=100);\nParam p_wave(0, min=0, max=3);\nParam p_mix(0, min=0, max=100);\nParam p_cutoff(6000, min=40, max=18000);\nParam p_res(20, min=0, max=100);\nParam p_drive(15, min=0, max=100);\nParam p_fb(0, min=0, max=100);\nParam p_level(-6, min=-70, max=6);\nParam p_alvl(100, min=0, max=100);\nParam p_blvl(100, min=0, max=100);\nParam p_clvl(0, min=0, max=100);\nParam p_dlvl(0, min=0, max=100);\nParam p_pw(50, min=5, max=95);\nParam p_color(50, min=0, max=100);\nParam p_bq(60, min=0, max=100);\nParam p_bbal(70, min=0, max=100);\nParam p_cdet(7, min=0, max=100);\nParam p_cint(0, min=-24, max=24);\nParam p_cw2(2, min=0, max=3);\nParam p_cbal(50, min=0, max=100);\nParam p_doct(0, min=0, max=2);\nParam p_dsat(20, min=0, max=100);\nParam p_shape(0, min=0, max=7);\nParam p_sync(0, min=0, max=1);\nParam p_div(6, min=0, max=10);\nParam p_rtrg(1, min=0, max=1);\nParam p_rsel(0, min=0, max=3);\nParam p_rate1(0.5, min=0.05, max=20);\nParam p_rate2(2, min=0.05, max=20);\nParam p_rate3(6, min=0.05, max=20);\nParam p_glide(0, min=0, max=24);\nParam p_slide(1, min=0, max=2);\nParam p_atk(5, min=1, max=3000);\nParam p_rel(250, min=1, max=5000);\nParam p_fmode(0, min=0, max=2);\nParam p_ftrk(0, min=0, max=100);\nParam p_fbt(12, min=1, max=60);\nParam p_dist(0, min=0, max=1);\nParam p_key(0, min=0, max=1);\nParam p_velamt(50, min=0, max=100);\nParam p_oct(1, min=0, max=3);\nParam p_mode(1, min=0, max=5);\nParam p_latch(0, min=0, max=1);\nParam p_note(60, min=0, max=127);\nParam p_vel(1, min=0, max=1);\nParam p_mgate(0, min=0, max=1);\nParam p_bgate(0, min=0, max=1);\nParam p_fgate(0, min=0, max=1);\nParam p_trig(0);\nParam p_bpm(120, min=20, max=999);\n\n// ---------- state -----------------------------------------------------\nHistory h_base(81);\nHistory h_sweep(60);\nHistory h_rate(1.2);\nHistory h_depth(12);\nHistory h_wob(5);\nHistory h_wave(0);\nHistory h_mix(0);\nHistory h_cut(115);\nHistory h_res(20);\nHistory h_drive(15);\nHistory h_fb(0);\nHistory h_level(-6);\nHistory h_alvl(100);\nHistory h_blvl(100);\nHistory h_clvl(0);\nHistory h_dlvl(0);\nHistory h_pw(50);\nHistory h_color(50);\nHistory h_bq(60);\nHistory h_bbal(70);\nHistory h_cdet(7);\nHistory h_cw2(2);\nHistory h_cbal(50);\nHistory h_dsat(20);\nHistory h_glide(0);\nHistory h_ftrk(0);\nHistory h_fbt(12);\nHistory h_dist(0);\n\nHistory h_gon(0);\nHistory h_trig(0);\nHistory h_ph(0);\nHistory h_rnd(0);\nHistory h_rgl(0);\nHistory h_us(0);\nHistory h_env(0);\nHistory h_env2(0);\nHistory h_vl(1);\nHistory h_vs(1);\nHistory h_d1(0);\nHistory h_d1b(0);\nHistory h_d2(0);\nHistory h_d2b(0);\nHistory h_d3(0);\nHistory h_d3b(0);\nHistory h_pa(0);\nHistory h_p1(0);\nHistory h_p2(0);\nHistory h_psb(0);\nHistory h_pb0(0);\nHistory h_pb1(0);\nHistory h_pb2(0);\nHistory h_n1(0);\nHistory h_n2(0);\nHistory h_ic1(0);\nHistory h_ic2(0);\n\nDelay fbline(12000);\n\n// ---------- smoothing coefficients ------------------------------------\nsr = samplerate;\nk_par = 1 - exp(-1 / (0.02 * sr));\nk_pit = 1 - exp(-1 / (0.008 * sr));\nk_mod = 1 - exp(-1 / (0.0025 * sr));\n\n// ---------- smoothed controls (one-pole, ~20 ms; pitch ~8 ms) ---------\nmd = floor(p_mode + 0.5);\nocto = (floor(p_oct + 0.5) - 1) * 12;\nkeyst = p_key > 0.5 ? (p_note - 60) : 0;\ns_base = h_base + (ftom(p_pitch) + octo + keyst - h_base) * k_pit;\nh_base = s_base;\ns_sweep = h_sweep + (p_sweep - h_sweep) * k_par;\nh_sweep = s_sweep;\ns_rate = h_rate + (p_rate - h_rate) * k_par;\nh_rate = s_rate;\ns_depth = h_depth + (p_depth - h_depth) * k_par;\nh_depth = s_depth;\ns_wob = h_wob + (p_wobble - h_wob) * k_par;\nh_wob = s_wob;\ns_wave = h_wave + (p_wave - h_wave) * k_par;\nh_wave = s_wave;\ns_mix = h_mix + (p_mix - h_mix) * k_par;\nh_mix = s_mix;\ns_cut = h_cut + (ftom(p_cutoff) - h_cut) * k_par;\nh_cut = s_cut;\ns_res = h_res + (p_res - h_res) * k_par;\nh_res = s_res;\ns_drive = h_drive + (p_drive - h_drive) * k_par;\nh_drive = s_drive;\ns_fb = h_fb + (p_fb - h_fb) * k_par;\nh_fb = s_fb;\ns_level = h_level + (p_level - h_level) * k_par;\nh_level = s_level;\ns_alvl = h_alvl + (p_alvl - h_alvl) * k_par;\nh_alvl = s_alvl;\ns_blvl = h_blvl + (p_blvl - h_blvl) * k_par;\nh_blvl = s_blvl;\ns_clvl = h_clvl + (p_clvl - h_clvl) * k_par;\nh_clvl = s_clvl;\ns_dlvl = h_dlvl + (p_dlvl - h_dlvl) * k_par;\nh_dlvl = s_dlvl;\ns_pw = h_pw + (p_pw - h_pw) * k_par;\nh_pw = s_pw;\ns_color = h_color + (p_color - h_color) * k_par;\nh_color = s_color;\ns_bq = h_bq + (p_bq - h_bq) * k_par;\nh_bq = s_bq;\ns_bbal = h_bbal + (p_bbal - h_bbal) * k_par;\nh_bbal = s_bbal;\ns_cdet = h_cdet + (p_cdet - h_cdet) * k_par;\nh_cdet = s_cdet;\ns_cw2 = h_cw2 + (p_cw2 - h_cw2) * k_par;\nh_cw2 = s_cw2;\ns_cbal = h_cbal + (p_cbal - h_cbal) * k_par;\nh_cbal = s_cbal;\ns_dsat = h_dsat + (p_dsat - h_dsat) * k_par;\nh_dsat = s_dsat;\ns_glide = h_glide + (p_glide - h_glide) * k_par;\nh_glide = s_glide;\ns_ftrk = h_ftrk + (p_ftrk - h_ftrk) * k_par;\nh_ftrk = s_ftrk;\ns_fbt = h_fbt + (p_fbt - h_fbt) * k_par;\nh_fbt = s_fbt;\ns_dist = h_dist + (p_dist - h_dist) * k_par;\nh_dist = s_dist;\n\n// ---------- gate & trigger logic --------------------------------------\n// modes: 0 manual, 1 auto sweep, 2 one-shot, 3 random, 4 rhythmic, 5 drone\ngin = max(max(p_mgate, p_bgate), max(p_fgate, p_latch));\ngon = md == 5 ? 1 : (gin > 0.5 ? 1 : 0);\nrising = (gon > 0.5 && h_gon < 0.5) ? 1 : 0;\nnewtrig = p_trig != h_trig ? 1 : 0;\nrt = (rising > 0 || newtrig > 0) ? 1 : 0;\nh_gon = gon;\nh_trig = p_trig;\n\n// ---------- modulation clock ------------------------------------------\nrsel = floor(p_rsel + 0.5);\nmanrate = selector(rsel + 1, s_rate, p_rate1, p_rate2, p_rate3);\ndivb = selector(floor(p_div + 0.5) + 1, 0.125, 0.16666667, 0.25, 0.33333333, 0.5, 0.66666667, 1, 2, 4, 8, 16);\nlhz = p_sync > 0.5 ? (p_bpm / 60) / divb : manrate;\nlhz = clamp(lhz, 0.01, 60);\ninc = lhz / sr;\n\ndoreset = 0;\nif (rt > 0) {\n\tif (md == 2 || md == 3 || md == 4) {\n\t\tdoreset = 1;\n\t}\n\telse if (md == 1 && p_rtrg > 0.5) {\n\t\tdoreset = 1;\n\t}\n}\nph = doreset > 0 ? 0 : h_ph;\nnph = ph + inc;\nwrapped = 0;\nif (md == 2) {\n\tnph = min(nph, 1);\n}\nelse if (nph >= 1) {\n\tnph = nph - floor(nph);\n\twrapped = 1;\n}\nh_ph = nph;\n\n// sample & hold / random targets\nnz_r = (noise() + 1) * 0.5;\nrnd = (wrapped > 0 || doreset > 0) ? nz_r : h_rnd;\nh_rnd = rnd;\ngk = 1 - exp(-1 / (max(0.35 / lhz, 0.002) * sr));\nrgl = h_rgl + (rnd - h_rgl) * gk;\nh_rgl = rgl;\n\nu = lshape(nph, p_shape, rnd);\nif (md == 0) {\n\tu = 1;\n}\nelse if (md == 3) {\n\tu = rgl;\n}\nus = h_us + (u - h_us) * k_mod;\nh_us = us;\n\n// rhythmic chop (per-sample, phase-locked to the modulation clock)\nchop = md == 4 ? (nph < 0.5 ? 1 : 0) : 1;\ngeff = gon * chop;\n\n// ---------- amplitude envelope (\"spin up / spin down\") ----------------\n// Two cascaded one-poles: zero initial slope (no onset click).\n// ATK = time to ~95 %, REL = time to -60 dB.\nac = exp(-4.74 / (max(p_atk, 0.5) * 0.001 * sr));\nrc = exp(-9.23 / (max(p_rel, 0.5) * 0.001 * sr));\nec = geff > h_env ? ac : rc;\nenv1 = geff + (h_env - geff) * ec;\nenv1 = (geff < 0.5 && env1 < 0.000001) ? 0 : env1;\nh_env = env1;\nenvv = env1 + (h_env2 - env1) * ec;\nenvv = (geff < 0.5 && envv < 0.000001) ? 0 : envv;\nh_env2 = envv;\n\n// velocity, latched at each trigger so release tails never jump\nvtarget = p_mgate > 0.5 ? mix(1, p_vel, p_velamt * 0.01) : 1;\nvl = rt > 0 ? vtarget : h_vl;\nh_vl = vl;\nvs = h_vs + (vl - h_vs) * k_mod;\nh_vs = vs;\n\n// ---------- pitch -----------------------------------------------------\n// UP/DOWN slide: pitch glides with the envelope (UP: rises into note, falls on release)\nsl = floor(p_slide + 0.5);\nsdir = sl == 0 ? 1 : (sl == 2 ? -1 : 0);\nglide_st = sdir * s_glide * (envv - 1);\n\n// wobble: three band-limited random drifts, approx. unit RMS\nwb = s_wob * 0.01;\na1 = twopi * 0.8 / sr;\na2 = twopi * 6 / sr;\na3 = twopi * 1.7 / sr;\nn1 = noise();\nn2 = noise();\nn3 = noise();\nd1 = h_d1 + (n1 - h_d1) * a1;\nh_d1 = d1;\nd1b = h_d1b + (d1 - h_d1b) * a1;\nh_d1b = d1b;\nd2 = h_d2 + (n2 - h_d2) * a2;\nh_d2 = d2;\nd2b = h_d2b + (d2 - h_d2b) * a2;\nh_d2b = d2b;\nd3 = h_d3 + (n3 - h_d3) * a3;\nh_d3 = d3;\nd3b = h_d3b + (d3 - h_d3b) * a3;\nh_d3b = d3b;\ndr1 = d1b * sqrt(12 / a1);\ndr2 = d2b * sqrt(12 / a2);\ndr3 = d3b * sqrt(12 / a3);\nwob_st = wb * (0.8 * dr1 + 0.2 * dr2);\n\nsweep_st = s_sweep * 0.01 * s_depth * us;\nst = clamp(s_base + sweep_st + glide_st + wob_st, 10, 130);\nfq = min(mtof(st), sr * 0.45);\n\n// ---------- engine A: classic siren -----------------------------------\npwv = s_pw * 0.01;\ndta = fq / sr;\npa = h_pa + dta;\npa = pa - floor(pa);\nh_pa = pa;\noa = wmorph(pa, dta, s_wave, pwv);\n\n// ---------- engine C: dual oscillator ---------------------------------\nfc1 = fq * pow(2, -s_cdet / 2400);\nfc2 = min(fq * pow(2, (p_cint * 100 + s_cdet * 0.5) / 1200 + wb * 0.25 * dr3 / 12), sr * 0.45);\ndt1 = fc1 / sr;\ndt2 = fc2 / sr;\np1 = h_p1 + dt1;\np1 = p1 - floor(p1);\nh_p1 = p1;\np2 = h_p2 + dt2;\np2 = p2 - floor(p2);\nh_p2 = p2;\no1 = wmorph(p1, dt1, s_wave, pwv);\no2 = wmorph(p2, dt2, s_cw2, pwv);\ncb = s_cbal * 0.01;\noc = o1 * cos(cb * pi * 0.5) + o2 * sin(cb * pi * 0.5);\n\n// ---------- engine B: noise siren -------------------------------------\nwn = noise();\npb0 = 0.99765 * h_pb0 + wn * 0.0990460;\npb1 = 0.96300 * h_pb1 + wn * 0.2965164;\npb2 = 0.57000 * h_pb2 + wn * 1.0526913;\nh_pb0 = pb0;\nh_pb1 = pb1;\nh_pb2 = pb2;\npink = (pb0 + pb1 + pb2 + wn * 0.1848) * 0.38;\nnraw = mix(wn, pink, s_color * 0.01);\n// resonant band-pass that follows the siren pitch (swept filter)\nnfc = clamp(fq, 60, sr * 0.45);\nng = tan(pi * nfc / sr);\nnk = 2 - 1.9 * s_bq * 0.01;\nna1 = 1 / (1 + ng * (ng + nk));\nna2 = ng * na1;\nna3 = ng * na2;\nnv3 = nraw - h_n2;\nnv1 = na1 * h_n1 + na2 * nv3;\nnv2 = h_n2 + na2 * h_n1 + na3 * nv3;\nnic1 = fixdenorm(fixnan(2 * nv1 - h_n1));\nnic2 = fixdenorm(fixnan(2 * nv2 - h_n2));\nh_n1 = nic1;\nh_n2 = nic2;\nnbp = nv1 * nk * sqrt(1 / nk) * 1.6;\nob = mix(nraw, nbp, s_bbal * 0.01);\n\n// ---------- engine mix ------------------------------------------------\ntone = (oa * s_alvl + oc * s_clvl) * 0.01;\nnse = ob * s_blvl * 0.01;\nmxv = s_mix * 0.01;\npre = 0.6 * (tone * cos(mxv * pi * 0.5) + nse * sin(mxv * pi * 0.5));\n\n// ---------- bounded feedback + main filter ----------------------------\n// The regeneration path is saturated (|tanh| <= 1) and scaled by <= 0.97,\n// so the injected feedback can never exceed 0.97 regardless of filter gain.\nfbd = clamp(s_fbt * 0.001 * sr, 2, 11990);\nfbr = fbline.read(fbd);\nfbk = s_fb * 0.01 * 0.97;\nxin = pre + fbk * tanh(1.5 * fbr);\n\nct = clamp(s_cut + s_ftrk * 0.01 * (st - s_base), 20, 136);\nfcut = min(mtof(ct), sr * 0.45);\nfg = tan(pi * fcut / sr);\nfk = 2 - 1.92 * s_res * 0.01;\nfa1 = 1 / (1 + fg * (fg + fk));\nfa2 = fg * fa1;\nfa3 = fg * fa2;\nfv3 = xin - h_ic2;\nfv1 = fa1 * h_ic1 + fa2 * fv3;\nfv2 = h_ic2 + fa2 * h_ic1 + fa3 * fv3;\nfic1 = fixdenorm(fixnan(2 * fv1 - h_ic1));\nfic2 = fixdenorm(fixnan(2 * fv2 - h_ic2));\nh_ic1 = fic1;\nh_ic2 = fic2;\nfm = floor(p_fmode + 0.5);\nyf = fm == 0 ? fv2 : (fm == 1 ? fv1 : xin - fk * fv1 - fv2);\nyf = fixnan(yf);\nfbline.write(dcblock(yf));\n\n// ---------- drive -----------------------------------------------------\ndv = s_drive * 0.01;\ndg = 1 + dv * dv * 30;\ndx = yf * dg;\ndsoft = tanh(dx);\ndhard = clamp(dx * 1.4, -0.85, 0.85) * 1.15;\ndsig = mix(dsoft, dhard, s_dist) / (1 + dv * 0.8);\n\n// ---------- engine D: sub (joins after drive so the low end stays solid)\ndoc = floor(p_doct + 0.5) + 1;\nfsub = fq / pow(2, doc);\npsb = h_psb + fsub / sr;\npsb = psb - floor(psb);\nh_psb = psb;\nsbs = sin(twopi * psb);\nsdv = 1 + s_dsat * 0.05;\nsubo = tanh(sbs * sdv) / tanh(sdv);\nmixd = dsig + subo * s_dlvl * 0.01 * 0.7;\n\n// ---------- output ----------------------------------------------------\ndcb = dcblock(mixd);\nlv = s_level <= -69.5 ? 0 : dbtoa(s_level);\no = dcb * envv * vs * lv;\n// output protection: transparent below -6 dBFS, soft knee to -0.3 dBFS ceiling\nao = abs(o);\nif (ao > 0.5) {\n\to = sign(o) * (0.5 + 0.466 * tanh((ao - 0.5) / 0.466));\n}\no = fixnan(o);\nout1 = o;\nout2 = o;\n",
									"fontface": 0,
									"fontname": "<Monospaced>",
									"fontsize": 12.0,
									"numinlets": 0,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										20,
										20,
										800,
										560
									]
								}
							},
							{
								"box": {
									"id": "obj-2",
									"maxclass": "newobj",
									"text": "out 1",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20,
										600,
										40,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-3",
									"maxclass": "newobj",
									"text": "out 2",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										400,
										600,
										40,
										22
									]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										1
									],
									"destination": [
										"obj-3",
										0
									]
								}
							}
						]
					}
				}
			},
			{
				"box": {
					"id": "obj-75",
					"maxclass": "newobj",
					"patching_rect": [
						600,
						1060,
						66,
						22
					],
					"text": "plugout~",
					"numinlets": 2,
					"numoutlets": 0,
					"outlettype": []
				}
			},
			{
				"box": {
					"id": "obj-76",
					"maxclass": "newobj",
					"patching_rect": [
						40,
						598,
						115,
						22
					],
					"text": "prepend p_pitch",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-77",
					"maxclass": "newobj",
					"patching_rect": [
						210,
						650,
						115,
						22
					],
					"text": "prepend p_sweep",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-78",
					"maxclass": "newobj",
					"patching_rect": [
						380,
						546,
						108,
						22
					],
					"text": "prepend p_rate",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-79",
					"maxclass": "newobj",
					"patching_rect": [
						550,
						598,
						115,
						22
					],
					"text": "prepend p_depth",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-80",
					"maxclass": "newobj",
					"patching_rect": [
						720,
						650,
						122,
						22
					],
					"text": "prepend p_wobble",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-81",
					"maxclass": "newobj",
					"patching_rect": [
						890,
						546,
						108,
						22
					],
					"text": "prepend p_wave",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-82",
					"maxclass": "newobj",
					"patching_rect": [
						1060,
						598,
						101,
						22
					],
					"text": "prepend p_mix",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-83",
					"maxclass": "newobj",
					"patching_rect": [
						1230,
						650,
						122,
						22
					],
					"text": "prepend p_cutoff",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-84",
					"maxclass": "newobj",
					"patching_rect": [
						1400,
						546,
						101,
						22
					],
					"text": "prepend p_res",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-85",
					"maxclass": "newobj",
					"patching_rect": [
						70,
						598,
						115,
						22
					],
					"text": "prepend p_drive",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-86",
					"maxclass": "newobj",
					"patching_rect": [
						240,
						650,
						94,
						22
					],
					"text": "prepend p_fb",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-87",
					"maxclass": "newobj",
					"patching_rect": [
						410,
						546,
						115,
						22
					],
					"text": "prepend p_level",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-88",
					"maxclass": "newobj",
					"patching_rect": [
						580,
						598,
						108,
						22
					],
					"text": "prepend p_alvl",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-89",
					"maxclass": "newobj",
					"patching_rect": [
						750,
						650,
						94,
						22
					],
					"text": "prepend p_pw",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-90",
					"maxclass": "newobj",
					"patching_rect": [
						920,
						546,
						108,
						22
					],
					"text": "prepend p_blvl",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-91",
					"maxclass": "newobj",
					"patching_rect": [
						1090,
						598,
						115,
						22
					],
					"text": "prepend p_color",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-92",
					"maxclass": "newobj",
					"patching_rect": [
						1260,
						650,
						94,
						22
					],
					"text": "prepend p_bq",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-93",
					"maxclass": "newobj",
					"patching_rect": [
						1430,
						546,
						108,
						22
					],
					"text": "prepend p_bbal",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-94",
					"maxclass": "newobj",
					"patching_rect": [
						100,
						598,
						108,
						22
					],
					"text": "prepend p_clvl",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-95",
					"maxclass": "newobj",
					"patching_rect": [
						270,
						650,
						108,
						22
					],
					"text": "prepend p_cdet",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-96",
					"maxclass": "newobj",
					"patching_rect": [
						440,
						546,
						108,
						22
					],
					"text": "prepend p_cint",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-97",
					"maxclass": "newobj",
					"patching_rect": [
						610,
						598,
						101,
						22
					],
					"text": "prepend p_cw2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-98",
					"maxclass": "newobj",
					"patching_rect": [
						780,
						650,
						108,
						22
					],
					"text": "prepend p_cbal",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-99",
					"maxclass": "newobj",
					"patching_rect": [
						950,
						546,
						108,
						22
					],
					"text": "prepend p_dlvl",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-100",
					"maxclass": "newobj",
					"patching_rect": [
						1120,
						598,
						108,
						22
					],
					"text": "prepend p_dsat",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-101",
					"maxclass": "newobj",
					"patching_rect": [
						1290,
						650,
						115,
						22
					],
					"text": "prepend p_glide",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-102",
					"maxclass": "newobj",
					"patching_rect": [
						1460,
						546,
						101,
						22
					],
					"text": "prepend p_atk",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-103",
					"maxclass": "newobj",
					"patching_rect": [
						130,
						598,
						101,
						22
					],
					"text": "prepend p_rel",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-104",
					"maxclass": "newobj",
					"patching_rect": [
						300,
						650,
						115,
						22
					],
					"text": "prepend p_rate1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-105",
					"maxclass": "newobj",
					"patching_rect": [
						470,
						546,
						115,
						22
					],
					"text": "prepend p_rate2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-106",
					"maxclass": "newobj",
					"patching_rect": [
						640,
						598,
						115,
						22
					],
					"text": "prepend p_rate3",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-107",
					"maxclass": "newobj",
					"patching_rect": [
						810,
						650,
						108,
						22
					],
					"text": "prepend p_ftrk",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-108",
					"maxclass": "newobj",
					"patching_rect": [
						980,
						546,
						101,
						22
					],
					"text": "prepend p_fbt",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-109",
					"maxclass": "newobj",
					"patching_rect": [
						1150,
						598,
						122,
						22
					],
					"text": "prepend p_velamt",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-110",
					"maxclass": "newobj",
					"patching_rect": [
						1320,
						650,
						108,
						22
					],
					"text": "prepend p_doct",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-111",
					"maxclass": "newobj",
					"patching_rect": [
						1490,
						546,
						115,
						22
					],
					"text": "prepend p_shape",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-112",
					"maxclass": "newobj",
					"patching_rect": [
						160,
						598,
						108,
						22
					],
					"text": "prepend p_sync",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-113",
					"maxclass": "newobj",
					"patching_rect": [
						330,
						650,
						101,
						22
					],
					"text": "prepend p_div",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-114",
					"maxclass": "newobj",
					"patching_rect": [
						500,
						546,
						108,
						22
					],
					"text": "prepend p_rtrg",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-115",
					"maxclass": "newobj",
					"patching_rect": [
						670,
						598,
						108,
						22
					],
					"text": "prepend p_rsel",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-116",
					"maxclass": "newobj",
					"patching_rect": [
						840,
						650,
						115,
						22
					],
					"text": "prepend p_fmode",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-117",
					"maxclass": "newobj",
					"patching_rect": [
						1010,
						546,
						108,
						22
					],
					"text": "prepend p_dist",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-118",
					"maxclass": "newobj",
					"patching_rect": [
						1180,
						598,
						101,
						22
					],
					"text": "prepend p_key",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-119",
					"maxclass": "newobj",
					"patching_rect": [
						1350,
						650,
						115,
						22
					],
					"text": "prepend p_latch",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-120",
					"maxclass": "newobj",
					"patching_rect": [
						1520,
						546,
						115,
						22
					],
					"text": "prepend p_slide",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-121",
					"maxclass": "newobj",
					"patching_rect": [
						190,
						598,
						108,
						22
					],
					"text": "prepend p_mode",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-122",
					"maxclass": "newobj",
					"patching_rect": [
						360,
						650,
						101,
						22
					],
					"text": "prepend p_oct",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-123",
					"maxclass": "newobj",
					"patching_rect": [
						900,
						300,
						59,
						22
					],
					"text": "counter",
					"numinlets": 5,
					"numoutlets": 4,
					"outlettype": [
						"int",
						"",
						"",
						"int"
					]
				}
			},
			{
				"box": {
					"id": "obj-124",
					"maxclass": "newobj",
					"patching_rect": [
						900,
						330,
						108,
						22
					],
					"text": "prepend p_trig",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-125",
					"maxclass": "message",
					"patching_rect": [
						40,
						360,
						40,
						22
					],
					"text": "1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-126",
					"maxclass": "message",
					"patching_rect": [
						90,
						360,
						40,
						22
					],
					"text": "0",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-127",
					"maxclass": "newobj",
					"patching_rect": [
						40,
						420,
						45,
						22
					],
					"text": "t i i",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-128",
					"maxclass": "newobj",
					"patching_rect": [
						120,
						450,
						45,
						22
					],
					"text": "sel 1",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"bang",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-129",
					"maxclass": "newobj",
					"patching_rect": [
						40,
						480,
						115,
						22
					],
					"text": "prepend p_bgate",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-130",
					"maxclass": "newobj",
					"patching_rect": [
						200,
						360,
						73,
						22
					],
					"text": "t b b b b",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"bang",
						"bang",
						"bang",
						"bang"
					]
				}
			},
			{
				"box": {
					"id": "obj-131",
					"maxclass": "message",
					"patching_rect": [
						200,
						450,
						73,
						22
					],
					"text": "p_fgate 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-132",
					"maxclass": "message",
					"patching_rect": [
						300,
						450,
						73,
						22
					],
					"text": "p_fgate 0",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-133",
					"maxclass": "newobj",
					"patching_rect": [
						260,
						390,
						52,
						22
					],
					"text": "del 55",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					]
				}
			},
			{
				"box": {
					"id": "obj-134",
					"maxclass": "newobj",
					"patching_rect": [
						320,
						390,
						52,
						22
					],
					"text": "del 85",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					]
				}
			},
			{
				"box": {
					"id": "obj-135",
					"maxclass": "newobj",
					"patching_rect": [
						380,
						390,
						59,
						22
					],
					"text": "del 260",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					]
				}
			},
			{
				"box": {
					"id": "obj-136",
					"maxclass": "newobj",
					"patching_rect": [
						320,
						420,
						45,
						22
					],
					"text": "t b b",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"bang",
						"bang"
					]
				}
			},
			{
				"box": {
					"id": "obj-137",
					"maxclass": "newobj",
					"patching_rect": [
						1100,
						300,
						52,
						22
					],
					"text": "notein",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"int",
						"int"
					]
				}
			},
			{
				"box": {
					"id": "obj-138",
					"maxclass": "newobj",
					"patching_rect": [
						1100,
						330,
						66,
						22
					],
					"text": "pack 0 0",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-139",
					"maxclass": "newobj",
					"patching_rect": [
						1100,
						360,
						283,
						22
					],
					"text": "if $i2 > 0 then on $i1 $i2 else off $i1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-140",
					"maxclass": "newobj",
					"patching_rect": [
						1100,
						390,
						94,
						22
					],
					"text": "route on off",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-141",
					"maxclass": "newobj",
					"patching_rect": [
						1100,
						420,
						59,
						22
					],
					"text": "t b b l",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"bang",
						"bang",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-142",
					"maxclass": "newobj",
					"patching_rect": [
						1180,
						450,
						80,
						22
					],
					"text": "unpack 0 0",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					]
				}
			},
			{
				"box": {
					"id": "obj-143",
					"maxclass": "newobj",
					"patching_rect": [
						1240,
						480,
						52,
						22
					],
					"text": "/ 127.",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"float"
					]
				}
			},
			{
				"box": {
					"id": "obj-144",
					"maxclass": "newobj",
					"patching_rect": [
						1240,
						510,
						101,
						22
					],
					"text": "prepend p_vel",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-145",
					"maxclass": "newobj",
					"patching_rect": [
						1180,
						480,
						45,
						22
					],
					"text": "t i i",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					]
				}
			},
			{
				"box": {
					"id": "obj-146",
					"maxclass": "newobj",
					"patching_rect": [
						1100,
						540,
						45,
						22
					],
					"text": "== -1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"int"
					]
				}
			},
			{
				"box": {
					"id": "obj-147",
					"maxclass": "newobj",
					"patching_rect": [
						1180,
						510,
						108,
						22
					],
					"text": "prepend p_note",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-148",
					"maxclass": "message",
					"patching_rect": [
						1100,
						600,
						73,
						22
					],
					"text": "p_mgate 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-149",
					"maxclass": "newobj",
					"patching_rect": [
						1100,
						570,
						45,
						22
					],
					"text": "sel 1",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"bang",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-150",
					"maxclass": "message",
					"patching_rect": [
						1200,
						600,
						73,
						22
					],
					"text": "p_mgate 0",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-151",
					"maxclass": "newobj",
					"patching_rect": [
						40,
						1000,
						115,
						22
					],
					"text": "live.thisdevice",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"bang",
						"int",
						"int"
					]
				}
			},
			{
				"box": {
					"id": "obj-152",
					"maxclass": "newobj",
					"patching_rect": [
						40,
						1030,
						87,
						22
					],
					"text": "t b b b b b",
					"numinlets": 1,
					"numoutlets": 5,
					"outlettype": [
						"bang",
						"bang",
						"bang",
						"bang",
						"bang"
					]
				}
			},
			{
				"box": {
					"id": "obj-153",
					"maxclass": "message",
					"patching_rect": [
						40,
						1060,
						227,
						22
					],
					"text": "p_mgate 0, p_bgate 0, p_fgate 0",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-154",
					"maxclass": "message",
					"patching_rect": [
						300,
						1060,
						40,
						22
					],
					"text": "0",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-155",
					"maxclass": "message",
					"patching_rect": [
						40,
						1100,
						101,
						22
					],
					"text": "path live_set",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-156",
					"maxclass": "newobj",
					"patching_rect": [
						40,
						1130,
						73,
						22
					],
					"text": "live.path",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-157",
					"maxclass": "newobj",
					"patching_rect": [
						40,
						1160,
						213,
						22
					],
					"text": "live.observer @property tempo",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-158",
					"maxclass": "newobj",
					"patching_rect": [
						40,
						1190,
						87,
						22
					],
					"text": "route tempo",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-159",
					"maxclass": "newobj",
					"patching_rect": [
						40,
						1220,
						101,
						22
					],
					"text": "prepend p_bpm",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-160",
					"maxclass": "message",
					"patching_rect": [
						300,
						1100,
						388,
						22
					],
					"text": "path this_device canonical_parent mixer_device sends 0",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-161",
					"maxclass": "newobj",
					"patching_rect": [
						300,
						1130,
						73,
						22
					],
					"text": "live.path",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-162",
					"maxclass": "newobj",
					"patching_rect": [
						300,
						1160,
						52,
						22
					],
					"text": "/ 100.",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"float"
					]
				}
			},
			{
				"box": {
					"id": "obj-163",
					"maxclass": "newobj",
					"patching_rect": [
						300,
						1190,
						94,
						22
					],
					"text": "live.remote~",
					"numinlets": 2,
					"numoutlets": 0,
					"outlettype": []
				}
			},
			{
				"box": {
					"id": "obj-164",
					"maxclass": "message",
					"patching_rect": [
						630,
						1100,
						388,
						22
					],
					"text": "path this_device canonical_parent mixer_device sends 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-165",
					"maxclass": "newobj",
					"patching_rect": [
						630,
						1130,
						73,
						22
					],
					"text": "live.path",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-166",
					"maxclass": "newobj",
					"patching_rect": [
						630,
						1160,
						52,
						22
					],
					"text": "/ 100.",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"float"
					]
				}
			},
			{
				"box": {
					"id": "obj-167",
					"maxclass": "newobj",
					"patching_rect": [
						630,
						1190,
						94,
						22
					],
					"text": "live.remote~",
					"numinlets": 2,
					"numoutlets": 0,
					"outlettype": []
				}
			},
			{
				"box": {
					"id": "obj-168",
					"maxclass": "message",
					"patching_rect": [
						960,
						1100,
						388,
						22
					],
					"text": "path this_device canonical_parent mixer_device sends 2",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-169",
					"maxclass": "newobj",
					"patching_rect": [
						960,
						1130,
						73,
						22
					],
					"text": "live.path",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-170",
					"maxclass": "newobj",
					"patching_rect": [
						960,
						1160,
						52,
						22
					],
					"text": "/ 100.",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"float"
					]
				}
			},
			{
				"box": {
					"id": "obj-171",
					"maxclass": "newobj",
					"patching_rect": [
						960,
						1190,
						94,
						22
					],
					"text": "live.remote~",
					"numinlets": 2,
					"numoutlets": 0,
					"outlettype": []
				}
			},
			{
				"box": {
					"id": "obj-172",
					"maxclass": "newobj",
					"patching_rect": [
						1400,
						300,
						178,
						22
					],
					"text": "sel 1 2 3 4 5 6 7 8 9 10",
					"numinlets": 2,
					"numoutlets": 11,
					"outlettype": [
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						"bang",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-173",
					"maxclass": "newobj",
					"patching_rect": [
						1400,
						420,
						900,
						22
					],
					"text": "unpack f f f f f f f f f f f f f f f f f f f f i f f f f f f f f f f f f i i i i i i i i i i i",
					"numinlets": 1,
					"numoutlets": 44,
					"outlettype": [
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"int",
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"float",
						"int",
						"int",
						"int",
						"int",
						"int",
						"int",
						"int",
						"int",
						"int",
						"int",
						"int"
					]
				}
			},
			{
				"box": {
					"id": "obj-174",
					"maxclass": "message",
					"patching_rect": [
						1400,
						340,
						1228,
						22
					],
					"text": "620.0 70.0 1.6 14.0 6.0 1.2 0.0 7000.0 15.0 20.0 0.0 -6.0 100.0 50.0 100.0 50.0 60.0 70.0 0.0 7.0 0 2.0 50.0 0.0 20.0 5.0 8.0 300.0 0.5 2.0 6.0 0.0 12.0 0 2 0 6 1 0 0 0 0 1 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-175",
					"maxclass": "message",
					"patching_rect": [
						1420,
						346,
						1249,
						22
					],
					"text": "260.0 100.0 0.35 36.0 5.0 2.3 0.0 3500.0 35.0 18.0 0.0 -6.0 100.0 50.0 100.0 50.0 60.0 70.0 0.0 7.0 0 2.0 50.0 0.0 20.0 0.0 5.0 900.0 0.5 2.0 6.0 60.0 12.0 0 5 0 6 1 0 0 0 1 2 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-176",
					"maxclass": "message",
					"patching_rect": [
						1440,
						352,
						1249,
						22
					],
					"text": "1400.0 -100.0 0.5 24.0 5.0 0.6 0.0 6000.0 20.0 10.0 0.0 -6.0 100.0 50.0 100.0 50.0 60.0 70.0 0.0 7.0 0 2.0 50.0 0.0 20.0 3.0 5.0 600.0 0.5 2.0 6.0 0.0 12.0 0 2 0 6 1 0 0 0 2 2 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-177",
					"maxclass": "message",
					"patching_rect": [
						1460,
						358,
						1228,
						22
					],
					"text": "160.0 50.0 0.4 12.0 5.0 0.3 0.0 1800.0 10.0 20.0 0.0 -6.0 70.0 50.0 100.0 50.0 60.0 70.0 0.0 7.0 0 2.0 50.0 90.0 35.0 0.0 5.0 500.0 0.5 2.0 6.0 0.0 12.0 0 0 0 6 1 0 0 0 1 1 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-178",
					"maxclass": "message",
					"patching_rect": [
						1480,
						364,
						1228,
						22
					],
					"text": "880.0 100.0 2.2 7.0 5.0 3.0 0.0 5200.0 10.0 25.0 0.0 -6.0 100.0 50.0 100.0 50.0 60.0 70.0 0.0 7.0 0 2.0 50.0 0.0 20.0 0.0 2.0 120.0 0.5 2.0 6.0 0.0 12.0 0 4 0 6 1 0 0 0 1 1 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-179",
					"maxclass": "message",
					"patching_rect": [
						1500,
						370,
						1284,
						22
					],
					"text": "300.0 100.0 0.25 36.0 5.0 0.0 100.0 4000.0 30.0 20.0 25.0 -6.0 100.0 50.0 100.0 40.0 94.0 100.0 0.0 7.0 0 2.0 50.0 0.0 20.0 0.0 5.0 800.0 0.5 2.0 6.0 100.0 18.0 0 1 0 6 1 0 0 0 1 1 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-180",
					"maxclass": "message",
					"patching_rect": [
						1520,
						376,
						1235,
						22
					],
					"text": "520.0 40.0 0.8 12.0 5.0 2.0 0.0 4500.0 25.0 15.0 0.0 -6.0 0.0 50.0 100.0 50.0 60.0 70.0 100.0 18.0 7 1.5 50.0 0.0 20.0 0.0 5.0 250.0 0.5 2.0 6.0 0.0 12.0 0 0 0 6 1 0 0 0 1 1 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-181",
					"maxclass": "message",
					"patching_rect": [
						1540,
						382,
						1256,
						22
					],
					"text": "480.0 60.0 1.5 10.0 55.0 2.6 0.0 2600.0 45.0 60.0 35.0 -6.0 100.0 35.0 100.0 50.0 60.0 70.0 40.0 25.0 0 2.0 50.0 0.0 20.0 0.0 5.0 250.0 0.5 2.0 6.0 40.0 7.0 0 0 0 6 1 0 0 0 1 3 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-182",
					"maxclass": "message",
					"patching_rect": [
						1560,
						388,
						1221,
						22
					],
					"text": "700.0 80.0 1.2 12.0 5.0 2.8 0.0 6000.0 20.0 25.0 0.0 -6.0 100.0 50.0 100.0 50.0 60.0 70.0 0.0 7.0 0 2.0 50.0 0.0 20.0 0.0 2.0 25.0 0.5 2.0 6.0 0.0 12.0 0 2 1 4 1 0 0 0 1 4 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-183",
					"maxclass": "message",
					"patching_rect": [
						1580,
						394,
						1312,
						22
					],
					"text": "110.0 30.0 0.07 5.0 20.0 0.8 25.0 1400.0 40.0 15.0 30.0 -12.0 60.0 50.0 100.0 90.0 70.0 80.0 70.0 12.0 12 2.0 50.0 40.0 20.0 0.0 1500.0 3000.0 0.5 2.0 6.0 30.0 35.0 0 0 0 6 1 0 0 0 1 5 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-185",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						66,
						300,
						22
					],
					"text": "expr -int(pow(max(0., min(1., ($f1 - 30) / 3970)), 0.3333333333333333) * 100. + 0.5) * 28",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-186",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						66,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-188",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						92,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - -100) / 200)) * 100. + 0.5) * 28",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-189",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						92,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-191",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						118,
						300,
						22
					],
					"text": "expr -int(pow(max(0., min(1., ($f1 - 0.05) / 19.95)), 0.4) * 100. + 0.5) * 28",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-192",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						118,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-194",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						144,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 48)) * 100. + 0.5) * 28",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-195",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						144,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-197",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						170,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 100)) * 100. + 0.5) * 28",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-198",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						170,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-200",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						196,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 3)) * 100. + 0.5) * 28",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-201",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						196,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-203",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						222,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 100)) * 100. + 0.5) * 28",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-204",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						222,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-206",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						248,
						300,
						22
					],
					"text": "expr -int(pow(max(0., min(1., ($f1 - 40) / 17960)), 0.3333333333333333) * 100. + 0.5) * 28",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-207",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						248,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-209",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						274,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 100)) * 100. + 0.5) * 28",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-210",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						274,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-212",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						300,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 100)) * 100. + 0.5) * 28",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-213",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						300,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-215",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						326,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 100)) * 100. + 0.5) * 28",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-216",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						326,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-218",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						352,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - -70) / 76)) * 100. + 0.5) * 28",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-219",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						352,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-221",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						378,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 100)) * 100. + 0.5) * 28",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-222",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						378,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-224",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						404,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 100)) * 100. + 0.5) * 28",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-225",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						404,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-227",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						430,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 100)) * 100. + 0.5) * 28",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-228",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						430,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-230",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						456,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 100)) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-231",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						456,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-233",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						482,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 5) / 90)) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-234",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						482,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-236",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						508,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 100)) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-237",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						508,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-239",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						534,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 100)) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-240",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						534,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-242",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						560,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 100)) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-243",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						560,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-245",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						586,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 100)) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-246",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						586,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-248",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						612,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 100)) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-249",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						612,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-251",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						638,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 100)) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-252",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						638,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-254",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						664,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - -24) / 48)) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-255",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						664,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-257",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						690,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 3)) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-258",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						690,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-260",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						716,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 100)) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-261",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						716,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-263",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						742,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 100)) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-264",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						742,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-266",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						768,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 100)) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-267",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						768,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-269",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						794,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 24)) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-270",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						794,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-272",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						820,
						300,
						22
					],
					"text": "expr -int(pow(max(0., min(1., ($f1 - 1) / 2999)), 0.3333333333333333) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-273",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						820,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-275",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						846,
						300,
						22
					],
					"text": "expr -int(pow(max(0., min(1., ($f1 - 1) / 4999)), 0.3333333333333333) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-276",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						846,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-278",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						872,
						300,
						22
					],
					"text": "expr -int(pow(max(0., min(1., ($f1 - 0.05) / 19.95)), 0.4) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-279",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						872,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-281",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						898,
						300,
						22
					],
					"text": "expr -int(pow(max(0., min(1., ($f1 - 0.05) / 19.95)), 0.4) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-282",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						898,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-284",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						924,
						300,
						22
					],
					"text": "expr -int(pow(max(0., min(1., ($f1 - 0.05) / 19.95)), 0.4) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-285",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						924,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-287",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						950,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 100)) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-288",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						950,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-290",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						976,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 1) / 59)) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-291",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						976,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-293",
					"maxclass": "newobj",
					"patching_rect": [
						1560,
						1002,
						300,
						22
					],
					"text": "expr -int(max(0., min(1., ($f1 - 0) / 100)) * 100. + 0.5) * 24",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-294",
					"maxclass": "newobj",
					"patching_rect": [
						1880,
						1002,
						110,
						22
					],
					"text": "prepend offset 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [
						"obj-74",
						0
					],
					"destination": [
						"obj-75",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-74",
						1
					],
					"destination": [
						"obj-75",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-74",
						0
					],
					"destination": [
						"obj-73",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-4",
						0
					],
					"destination": [
						"obj-76",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-76",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-5",
						0
					],
					"destination": [
						"obj-77",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-77",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-6",
						0
					],
					"destination": [
						"obj-78",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-78",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-7",
						0
					],
					"destination": [
						"obj-79",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-79",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-8",
						0
					],
					"destination": [
						"obj-80",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-80",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-9",
						0
					],
					"destination": [
						"obj-81",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-81",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-10",
						0
					],
					"destination": [
						"obj-82",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-82",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-11",
						0
					],
					"destination": [
						"obj-83",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-83",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-12",
						0
					],
					"destination": [
						"obj-84",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-84",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-13",
						0
					],
					"destination": [
						"obj-85",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-85",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-14",
						0
					],
					"destination": [
						"obj-86",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-86",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-15",
						0
					],
					"destination": [
						"obj-87",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-87",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						0
					],
					"destination": [
						"obj-88",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-88",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-25",
						0
					],
					"destination": [
						"obj-89",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-89",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-27",
						0
					],
					"destination": [
						"obj-90",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-28",
						0
					],
					"destination": [
						"obj-91",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-91",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-29",
						0
					],
					"destination": [
						"obj-92",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-92",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-30",
						0
					],
					"destination": [
						"obj-93",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-93",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-32",
						0
					],
					"destination": [
						"obj-94",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-94",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						0
					],
					"destination": [
						"obj-95",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-95",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-34",
						0
					],
					"destination": [
						"obj-96",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-96",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-35",
						0
					],
					"destination": [
						"obj-97",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-97",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-36",
						0
					],
					"destination": [
						"obj-98",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-98",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-38",
						0
					],
					"destination": [
						"obj-99",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-99",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-39",
						0
					],
					"destination": [
						"obj-100",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-100",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-41",
						0
					],
					"destination": [
						"obj-101",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-101",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-42",
						0
					],
					"destination": [
						"obj-102",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-102",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-43",
						0
					],
					"destination": [
						"obj-103",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-103",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-44",
						0
					],
					"destination": [
						"obj-104",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-104",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-45",
						0
					],
					"destination": [
						"obj-105",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-105",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-46",
						0
					],
					"destination": [
						"obj-106",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-106",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-48",
						0
					],
					"destination": [
						"obj-107",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-107",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-50",
						0
					],
					"destination": [
						"obj-108",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-108",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-52",
						0
					],
					"destination": [
						"obj-109",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-109",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-53",
						0
					],
					"destination": [
						"obj-110",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-110",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-54",
						0
					],
					"destination": [
						"obj-111",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-111",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-55",
						0
					],
					"destination": [
						"obj-112",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-112",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-56",
						0
					],
					"destination": [
						"obj-113",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-113",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-57",
						0
					],
					"destination": [
						"obj-114",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-114",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-58",
						0
					],
					"destination": [
						"obj-115",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-115",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-116",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-116",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-60",
						0
					],
					"destination": [
						"obj-117",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-117",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						0
					],
					"destination": [
						"obj-118",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-118",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-66",
						0
					],
					"destination": [
						"obj-119",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-119",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-69",
						0
					],
					"destination": [
						"obj-120",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-120",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-70",
						0
					],
					"destination": [
						"obj-121",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-121",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-72",
						0
					],
					"destination": [
						"obj-122",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-122",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-123",
						0
					],
					"destination": [
						"obj-124",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-124",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-65",
						1
					],
					"destination": [
						"obj-125",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-65",
						0
					],
					"destination": [
						"obj-126",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-125",
						0
					],
					"destination": [
						"obj-64",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-126",
						0
					],
					"destination": [
						"obj-64",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-64",
						0
					],
					"destination": [
						"obj-127",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-127",
						1
					],
					"destination": [
						"obj-128",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-128",
						0
					],
					"destination": [
						"obj-123",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-127",
						0
					],
					"destination": [
						"obj-129",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-129",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-67",
						0
					],
					"destination": [
						"obj-130",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-131",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-132",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-130",
						3
					],
					"destination": [
						"obj-131",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-130",
						3
					],
					"destination": [
						"obj-123",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-130",
						2
					],
					"destination": [
						"obj-133",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-130",
						1
					],
					"destination": [
						"obj-134",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-130",
						0
					],
					"destination": [
						"obj-135",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-133",
						0
					],
					"destination": [
						"obj-132",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-134",
						0
					],
					"destination": [
						"obj-136",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-136",
						1
					],
					"destination": [
						"obj-123",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-136",
						0
					],
					"destination": [
						"obj-131",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-135",
						0
					],
					"destination": [
						"obj-132",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-68",
						0
					],
					"destination": [
						"obj-123",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-137",
						0
					],
					"destination": [
						"obj-138",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-137",
						1
					],
					"destination": [
						"obj-138",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-138",
						0
					],
					"destination": [
						"obj-139",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-139",
						0
					],
					"destination": [
						"obj-140",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-140",
						0
					],
					"destination": [
						"obj-141",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-141",
						2
					],
					"destination": [
						"obj-142",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-142",
						1
					],
					"destination": [
						"obj-143",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-143",
						0
					],
					"destination": [
						"obj-144",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-144",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-142",
						0
					],
					"destination": [
						"obj-145",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-145",
						1
					],
					"destination": [
						"obj-146",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-145",
						0
					],
					"destination": [
						"obj-147",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-147",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-141",
						1
					],
					"destination": [
						"obj-123",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-141",
						0
					],
					"destination": [
						"obj-148",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-148",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-140",
						1
					],
					"destination": [
						"obj-146",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-146",
						0
					],
					"destination": [
						"obj-149",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-149",
						0
					],
					"destination": [
						"obj-150",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-150",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-151",
						0
					],
					"destination": [
						"obj-152",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						4
					],
					"destination": [
						"obj-153",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-153",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						4
					],
					"destination": [
						"obj-154",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-154",
						0
					],
					"destination": [
						"obj-64",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						3
					],
					"destination": [
						"obj-155",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-155",
						0
					],
					"destination": [
						"obj-156",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-156",
						0
					],
					"destination": [
						"obj-157",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-157",
						0
					],
					"destination": [
						"obj-158",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-158",
						0
					],
					"destination": [
						"obj-159",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-158",
						1
					],
					"destination": [
						"obj-159",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-159",
						0
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						2
					],
					"destination": [
						"obj-160",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-160",
						0
					],
					"destination": [
						"obj-161",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-16",
						0
					],
					"destination": [
						"obj-162",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-162",
						0
					],
					"destination": [
						"obj-163",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-161",
						0
					],
					"destination": [
						"obj-163",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						1
					],
					"destination": [
						"obj-16",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						2
					],
					"destination": [
						"obj-164",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-164",
						0
					],
					"destination": [
						"obj-165",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-17",
						0
					],
					"destination": [
						"obj-166",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-166",
						0
					],
					"destination": [
						"obj-167",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-165",
						0
					],
					"destination": [
						"obj-167",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						1
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						2
					],
					"destination": [
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-168",
						0
					],
					"destination": [
						"obj-169",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-18",
						0
					],
					"destination": [
						"obj-170",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-170",
						0
					],
					"destination": [
						"obj-171",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-169",
						0
					],
					"destination": [
						"obj-171",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						1
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-4",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-5",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-6",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-7",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-8",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-11",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-12",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-13",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-14",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-15",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-24",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-25",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-27",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-28",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-29",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-30",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-32",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-33",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-34",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-35",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-36",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-38",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-39",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-41",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-42",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-43",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-44",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-45",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-46",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-48",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-50",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-52",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-53",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-54",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-55",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-56",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-57",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-58",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-59",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-60",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-61",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-66",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-69",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-70",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-72",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-71",
						0
					],
					"destination": [
						"obj-172",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-172",
						0
					],
					"destination": [
						"obj-174",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-174",
						0
					],
					"destination": [
						"obj-173",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-172",
						1
					],
					"destination": [
						"obj-175",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-175",
						0
					],
					"destination": [
						"obj-173",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-172",
						2
					],
					"destination": [
						"obj-176",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-176",
						0
					],
					"destination": [
						"obj-173",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-172",
						3
					],
					"destination": [
						"obj-177",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-177",
						0
					],
					"destination": [
						"obj-173",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-172",
						4
					],
					"destination": [
						"obj-178",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-178",
						0
					],
					"destination": [
						"obj-173",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-172",
						5
					],
					"destination": [
						"obj-179",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-179",
						0
					],
					"destination": [
						"obj-173",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-172",
						6
					],
					"destination": [
						"obj-180",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-180",
						0
					],
					"destination": [
						"obj-173",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-172",
						7
					],
					"destination": [
						"obj-181",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-181",
						0
					],
					"destination": [
						"obj-173",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-172",
						8
					],
					"destination": [
						"obj-182",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-182",
						0
					],
					"destination": [
						"obj-173",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-172",
						9
					],
					"destination": [
						"obj-183",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-183",
						0
					],
					"destination": [
						"obj-173",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						0
					],
					"destination": [
						"obj-4",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						1
					],
					"destination": [
						"obj-5",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						2
					],
					"destination": [
						"obj-6",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						3
					],
					"destination": [
						"obj-7",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						4
					],
					"destination": [
						"obj-8",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						5
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						6
					],
					"destination": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						7
					],
					"destination": [
						"obj-11",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						8
					],
					"destination": [
						"obj-12",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						9
					],
					"destination": [
						"obj-13",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						10
					],
					"destination": [
						"obj-14",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						11
					],
					"destination": [
						"obj-15",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						12
					],
					"destination": [
						"obj-24",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						13
					],
					"destination": [
						"obj-25",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						14
					],
					"destination": [
						"obj-27",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						15
					],
					"destination": [
						"obj-28",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						16
					],
					"destination": [
						"obj-29",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						17
					],
					"destination": [
						"obj-30",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						18
					],
					"destination": [
						"obj-32",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						19
					],
					"destination": [
						"obj-33",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						20
					],
					"destination": [
						"obj-34",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						21
					],
					"destination": [
						"obj-35",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						22
					],
					"destination": [
						"obj-36",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						23
					],
					"destination": [
						"obj-38",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						24
					],
					"destination": [
						"obj-39",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						25
					],
					"destination": [
						"obj-41",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						26
					],
					"destination": [
						"obj-42",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						27
					],
					"destination": [
						"obj-43",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						28
					],
					"destination": [
						"obj-44",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						29
					],
					"destination": [
						"obj-45",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						30
					],
					"destination": [
						"obj-46",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						31
					],
					"destination": [
						"obj-48",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						32
					],
					"destination": [
						"obj-50",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						33
					],
					"destination": [
						"obj-53",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						34
					],
					"destination": [
						"obj-54",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						35
					],
					"destination": [
						"obj-55",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						36
					],
					"destination": [
						"obj-56",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						37
					],
					"destination": [
						"obj-57",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						38
					],
					"destination": [
						"obj-58",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						39
					],
					"destination": [
						"obj-59",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						40
					],
					"destination": [
						"obj-60",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						41
					],
					"destination": [
						"obj-69",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						42
					],
					"destination": [
						"obj-70",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						43
					],
					"destination": [
						"obj-72",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-4",
						0
					],
					"destination": [
						"obj-185",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-185",
						0
					],
					"destination": [
						"obj-186",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-186",
						0
					],
					"destination": [
						"obj-184",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-5",
						0
					],
					"destination": [
						"obj-188",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-188",
						0
					],
					"destination": [
						"obj-189",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-189",
						0
					],
					"destination": [
						"obj-187",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-6",
						0
					],
					"destination": [
						"obj-191",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-191",
						0
					],
					"destination": [
						"obj-192",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-192",
						0
					],
					"destination": [
						"obj-190",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-7",
						0
					],
					"destination": [
						"obj-194",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-194",
						0
					],
					"destination": [
						"obj-195",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-195",
						0
					],
					"destination": [
						"obj-193",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-8",
						0
					],
					"destination": [
						"obj-197",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-197",
						0
					],
					"destination": [
						"obj-198",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-198",
						0
					],
					"destination": [
						"obj-196",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-9",
						0
					],
					"destination": [
						"obj-200",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-200",
						0
					],
					"destination": [
						"obj-201",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-201",
						0
					],
					"destination": [
						"obj-199",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-10",
						0
					],
					"destination": [
						"obj-203",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-203",
						0
					],
					"destination": [
						"obj-204",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-204",
						0
					],
					"destination": [
						"obj-202",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-11",
						0
					],
					"destination": [
						"obj-206",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-206",
						0
					],
					"destination": [
						"obj-207",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-207",
						0
					],
					"destination": [
						"obj-205",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-12",
						0
					],
					"destination": [
						"obj-209",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-209",
						0
					],
					"destination": [
						"obj-210",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-210",
						0
					],
					"destination": [
						"obj-208",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-13",
						0
					],
					"destination": [
						"obj-212",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-212",
						0
					],
					"destination": [
						"obj-213",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-213",
						0
					],
					"destination": [
						"obj-211",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-14",
						0
					],
					"destination": [
						"obj-215",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-215",
						0
					],
					"destination": [
						"obj-216",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-216",
						0
					],
					"destination": [
						"obj-214",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-15",
						0
					],
					"destination": [
						"obj-218",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-218",
						0
					],
					"destination": [
						"obj-219",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-219",
						0
					],
					"destination": [
						"obj-217",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-16",
						0
					],
					"destination": [
						"obj-221",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-221",
						0
					],
					"destination": [
						"obj-222",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-222",
						0
					],
					"destination": [
						"obj-220",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-17",
						0
					],
					"destination": [
						"obj-224",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-224",
						0
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-225",
						0
					],
					"destination": [
						"obj-223",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-18",
						0
					],
					"destination": [
						"obj-227",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-227",
						0
					],
					"destination": [
						"obj-228",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-228",
						0
					],
					"destination": [
						"obj-226",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						0
					],
					"destination": [
						"obj-230",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-230",
						0
					],
					"destination": [
						"obj-231",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-231",
						0
					],
					"destination": [
						"obj-229",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-25",
						0
					],
					"destination": [
						"obj-233",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-233",
						0
					],
					"destination": [
						"obj-234",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-234",
						0
					],
					"destination": [
						"obj-232",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-27",
						0
					],
					"destination": [
						"obj-236",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-236",
						0
					],
					"destination": [
						"obj-237",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-237",
						0
					],
					"destination": [
						"obj-235",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-28",
						0
					],
					"destination": [
						"obj-239",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-239",
						0
					],
					"destination": [
						"obj-240",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-240",
						0
					],
					"destination": [
						"obj-238",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-29",
						0
					],
					"destination": [
						"obj-242",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-242",
						0
					],
					"destination": [
						"obj-243",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-243",
						0
					],
					"destination": [
						"obj-241",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-30",
						0
					],
					"destination": [
						"obj-245",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-245",
						0
					],
					"destination": [
						"obj-246",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-246",
						0
					],
					"destination": [
						"obj-244",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-32",
						0
					],
					"destination": [
						"obj-248",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-248",
						0
					],
					"destination": [
						"obj-249",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-249",
						0
					],
					"destination": [
						"obj-247",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						0
					],
					"destination": [
						"obj-251",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-251",
						0
					],
					"destination": [
						"obj-252",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-252",
						0
					],
					"destination": [
						"obj-250",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-34",
						0
					],
					"destination": [
						"obj-254",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-254",
						0
					],
					"destination": [
						"obj-255",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-255",
						0
					],
					"destination": [
						"obj-253",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-35",
						0
					],
					"destination": [
						"obj-257",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-257",
						0
					],
					"destination": [
						"obj-258",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-258",
						0
					],
					"destination": [
						"obj-256",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-36",
						0
					],
					"destination": [
						"obj-260",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-260",
						0
					],
					"destination": [
						"obj-261",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-261",
						0
					],
					"destination": [
						"obj-259",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-38",
						0
					],
					"destination": [
						"obj-263",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-263",
						0
					],
					"destination": [
						"obj-264",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-264",
						0
					],
					"destination": [
						"obj-262",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-39",
						0
					],
					"destination": [
						"obj-266",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-266",
						0
					],
					"destination": [
						"obj-267",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-267",
						0
					],
					"destination": [
						"obj-265",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-41",
						0
					],
					"destination": [
						"obj-269",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-269",
						0
					],
					"destination": [
						"obj-270",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-270",
						0
					],
					"destination": [
						"obj-268",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-42",
						0
					],
					"destination": [
						"obj-272",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-272",
						0
					],
					"destination": [
						"obj-273",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-273",
						0
					],
					"destination": [
						"obj-271",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-43",
						0
					],
					"destination": [
						"obj-275",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-275",
						0
					],
					"destination": [
						"obj-276",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-276",
						0
					],
					"destination": [
						"obj-274",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-44",
						0
					],
					"destination": [
						"obj-278",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-278",
						0
					],
					"destination": [
						"obj-279",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-279",
						0
					],
					"destination": [
						"obj-277",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-45",
						0
					],
					"destination": [
						"obj-281",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-281",
						0
					],
					"destination": [
						"obj-282",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-282",
						0
					],
					"destination": [
						"obj-280",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-46",
						0
					],
					"destination": [
						"obj-284",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-284",
						0
					],
					"destination": [
						"obj-285",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-285",
						0
					],
					"destination": [
						"obj-283",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-48",
						0
					],
					"destination": [
						"obj-287",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-287",
						0
					],
					"destination": [
						"obj-288",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-288",
						0
					],
					"destination": [
						"obj-286",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-50",
						0
					],
					"destination": [
						"obj-290",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-290",
						0
					],
					"destination": [
						"obj-291",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-291",
						0
					],
					"destination": [
						"obj-289",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-52",
						0
					],
					"destination": [
						"obj-293",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-293",
						0
					],
					"destination": [
						"obj-294",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-294",
						0
					],
					"destination": [
						"obj-292",
						0
					]
				}
			}
		],
		"dependency_cache": [
			{
				"name": "siren_faceplate.png",
				"type": "PNG",
				"implicit": 1
			},
			{
				"name": "siren_knob_k24.png",
				"type": "PNG",
				"implicit": 1
			},
			{
				"name": "siren_knob_k28.png",
				"type": "PNG",
				"implicit": 1
			},
			{
				"name": "siren_faceplate@2x.png",
				"type": "PNG",
				"implicit": 1
			},
			{
				"name": "siren_knob_k24@2x.png",
				"type": "PNG",
				"implicit": 1
			},
			{
				"name": "siren_knob_k28@2x.png",
				"type": "PNG",
				"implicit": 1
			}
		],
		"latency": 0,
		"is_mpe": 0,
		"minimum_live_version": "12.0",
		"minimum_max_version": "",
		"platform_compatibility": 0,
		"autosave": 0
	}
}