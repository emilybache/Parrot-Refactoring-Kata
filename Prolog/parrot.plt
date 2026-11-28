:- use_module(parrot).

:- begin_tests(parrot).

test(get_speed_of_european_parrot) :- get_speed((european, 0, 0.0, false), 12.0).

test(get_speed_of_african_parrot_with_one_coconut) :- get_speed((african, 1, 0.0, false), 3.0).
test(get_speed_of_african_parrot_with_two_coconuts) :- get_speed((african, 2, 0.0, false), 0.0).
test(get_speed_of_african_parrot_with_no_coconuts) :- get_speed((african, 0, 0.0, false), 12.0).

test(get_speed_of_norwegian_blue_parrot_nailed) :- get_speed((norwegian_blue, 0, 1.5, true), 0.0).
test(get_speed_of_norwegian_blue_parrot_not_nailed) :- get_speed((norwegian_blue, 0, 1.5, false), 18.0).
test(get_speed_of_norwegian_blue_parrot_not_nailed_high_voltage) :- get_speed((norwegian_blue, 0, 4.0, false), 24.0).

test(get_cry_of_european_parrot) :- get_cry((european, 0, 0.0, false), "Sqoork!").
test(get_cry_of_african_parrot) :- get_cry((african, 1, 0.0, false), "Sqaark!").
test(get_cry_of_norwegian_blue_high_boltage) :- get_cry((norwegian_blue, 0, 4.0, false), "Bzzzzzz").
test(get_cry_of_norwegian_blue_no_voltage) :- get_cry((norwegian_blue, 0, 0.0, false), "...").

:- end_tests(parrot).
