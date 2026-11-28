:- module(parrot, [parrot_type/1, parrot/1, get_speed/2, get_cry/2]).
:- use_module(library(clpfd)).

parrot_type(european).
parrot_type(african).
parrot_type(norwegian_blue).

is_not_negative(Number) :- between(0, 5, Number).

is_boolean(true).
is_boolean(false).

parrot(Parrot) :-
    Parrot = (ParrotType, NumberOfCoconuts, _Voltage, IsNailed),
    parrot_type(ParrotType),
    is_not_negative(NumberOfCoconuts),
    % float(Voltage),
    is_boolean(IsNailed).

get_base_speed(Parrot, 12.0) :-
    parrot(Parrot).

get_load_factor(Parrot, 9.0) :-
    parrot(Parrot).

get_base_speed_with_voltage(Parrot, CurrentVoltage, BaseSpeedVoltage) :-
    parrot(Parrot),
    % float(CurrentVoltage),
    % float(BaseSpeedVoltage),
    get_base_speed(Parrot, BaseSpeed),
    TempSpeed is CurrentVoltage * BaseSpeed,
    BaseSpeedVoltage is min(24.0, TempSpeed).

get_speed(Parrot, Speed) :-
    parrot(Parrot),
    Parrot = (ParrotType, NumberOfCoconuts, Voltage, IsNailed),
    % float(Speed),
    ( ParrotType == european ->
        get_base_speed(Parrot, Speed)
    ; ParrotType = african ->
        get_base_speed(Parrot, BaseSpeed),
        get_load_factor(Parrot, LoadFactor),
        Temp is BaseSpeed - LoadFactor * NumberOfCoconuts,
        Speed is max(0.0, Temp)
    ; ParrotType = norwegian_blue ->
        ( IsNailed == true -> Speed is 0.0
        ; get_base_speed_with_voltage(Parrot, Voltage, Speed)
        )
    % no else means failing
    ).

get_cry(Parrot, Cry) :-
    parrot(Parrot), Parrot = (ParrotType, _NumberOfCoconuts, Voltage, _IsNailed),
    % string(Cry),
    ( ParrotType == european ->
        Cry = "Sqoork!"
    ; ParrotType = african ->
        Cry = "Sqaark!"
    ; ParrotType = norwegian_blue ->
        ( Voltage > 0 -> Cry = "Bzzzzzz" ; Cry = "..." )
    ).
