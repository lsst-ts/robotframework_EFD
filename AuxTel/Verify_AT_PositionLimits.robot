*** Settings ***
Resource    ../Global_Vars.resource
Resource    ../CSC_Lists.resource
Resource    ../Common_Keywords.resource
Library     Collections
Force Tags    auxtel_pos_limits

*** Variables ***
@{azimuthInPosition}    inPosition
@{allAxesInPosition}    inPosition
@{atMountState}         state
@{in_pos_expected}      False
@{states_expected}      8

*** Test Cases ***
Verify AuxTel Position Limits
    [Tags]
    ${dataframe}=    Get Recent Samples    ATMCS    logevent_positionLimits    ["maximum0", "maximum1", "maximum2", "maximum3", "maximum4", "minimum0", "minimum1", "minimum2", "minimum3","minimum4",]    1    None
    Should Not Be Empty    ${dataframe}
    Should Be Equal As Integers    ${dataframe.maximum0.values}[0]    90
    Should Be Equal As Integers    ${dataframe.maximum1.values}[0]    270
    Should Be Equal As Integers    ${dataframe.maximum2.values}[0]    165
    Should Be Equal As Integers    ${dataframe.maximum3.values}[0]    165
    Should Be Equal As Integers    ${dataframe.maximum4.values}[0]    180
    Should Be Equal As Integers    ${dataframe.minimum0.values}[0]    5
    Should Be Equal As Integers    ${dataframe.minimum1.values}[0]    -270
    Should Be Equal As Integers    ${dataframe.minimum2.values}[0]    -165
    Should Be Equal As Integers    ${dataframe.minimum3.values}[0]    -165
    Should Be Equal As Integers    ${dataframe.minimum4.values}[0]    0

## Elevation ##
Verify AuxTel Elevation Limit - Maximum
    [Tags]    elevation
    ${scripts}    ${states}=    Execute Integration Test    auxtel_point_azel    0    91    --target_name="Elevation limit max"
    Should Be Equal As Integers    ${states}[0]    11    #configure_failed

Verify AuxTel Elevation Limit - Script Minium
    [Tags]    elevation
    ${scripts}    ${states}=    Execute Integration Test    auxtel_point_azel    0    -1    --target_name="Elevation limit script min"
    Should Be Equal As Integers    ${states}[0]    11    #configure_failed

Verify AuxTel Elevation Limit - Minimum
    [Tags]    elevation
    ${scripts}    ${states}=    Execute Integration Test    auxtel_point_azel    0    4    --target_name="Elevation limit min"
    Should Be Equal As Integers    ${states}[0]    10    #failed

## Azimuth ##
Verify AuxTel Azimuth Limit - Maximum
    [Tags]    azimuth
    ${scripts}    ${states}=    Execute Integration Test    auxtel_point_azel    271    80    --target_name="Azimuth limit max"
    Should Be Equal As Integers    ${states}[0]    10    #failed

Verify AuxTel Azimuth Limit - Minimum
    [Tags]    azimuth
    ${scripts}    ${states}=    Execute Integration Test    auxtel_point_azel    -271    80    --target_name="Azimuth limit min"
    Should Be Equal As Integers    ${states}[0]    10    #failed

## Nasymth1 ##
Select Nasmyth1 Port
    [Tags]    nasmyth1
    ${scripts}    ${states}=    Execute Integration Test    run_command    2    ATMCS    setInstrumentPort    --parameters=port:1
    Verify Scripts Completed Successfully    ${scripts}    ${states}
    Verify Topic Attribute    ATMCS    logevent_m3PortSelected    ["selected",]    ["1",]

Verfiy AuxTel Nasmyth1 Limit - Maximum
    [Tags]    nasmyth1
    ${scripts}    ${states}=    Execute Integration Test    auxtel_point_azel    0    80    --rot_tel=176    --target_name="Nasmyth1 limit max"
    Should Be Equal As Integers    ${states}[0]    10    #failed

Verify AuxTel Nasmyth1 Limit - Minimum
    [Tags]    nasmyth1
    ${scripts}    ${states}=    Execute Integration Test    auxtel_point_azel    0    80    --rot_tel=-176    --target_name="Nasmyth1 limit min"
    Should Be Equal As Integers    ${states}[0]    10    #failed

## Nasymth2 ##
Select Nasmyth2 Port
    [Tags]    nasmyth2
    ${scripts}    ${states}=    Execute Integration Test    run_command    2    ATMCS    setInstrumentPort    --parameters=port:2
    Verify Scripts Completed Successfully    ${scripts}    ${states}
    Verify Topic Attribute    ATMCS    logevent_m3PortSelected    ["selected",]    ["2",]

Verfiy AuxTel Nasmyth2 Limit - Maximum
    [Tags]    nasmyth2
    ${scripts}    ${states}=    Execute Integration Test    auxtel_point_azel    0    80    --rot_tel=176    --target_name="Nasmyth2 limit max"
    Should Be Equal As Integers    ${states}[0]    10    #failed

Verify AuxTel Nasmyth2 Limit - Minimum
    [Tags]    nasmyth2
    ${scripts}    ${states}=    Execute Integration Test    auxtel_point_azel    0    80    --rot_tel=-176    --target_name="Nasmyth2 limit max"
    Should Be Equal As Integers    ${states}[0]    10    #failed

## M3 ##
Select M3 Port
    [Tags]    m3
    ${scripts}    ${states}=    Execute Integration Test    run_command    2    ATMCS    setInstrumentPort    --parameters=port:3
    Verify Scripts Completed Successfully    ${scripts}    ${states}
    Verify Topic Attribute    ATMCS    logevent_m3PortSelected    ["selected",]    ["3",]

Verfiy AuxTel M3 Limit - Maximum
    [Tags]    m3
    ${scripts}    ${states}=    Execute Integration Test    auxtel_point_azel    0    80    --rot_tel=181    --target_name="M3 limit max"
    Should Be Equal As Integers    ${states}[0]    10    #failed

Verify AuxTel M3 Limit - Minimum
    [Tags]    m3
    ${scripts}    ${states}=    Execute Integration Test    auxtel_point_azel    0    80    --rot_tel=-1    --target_name="M3 limit max"
    Should Be Equal As Integers    ${states}[0]    10    #failed
