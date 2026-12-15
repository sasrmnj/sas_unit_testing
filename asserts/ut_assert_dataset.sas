%macro ut_assert_dataset(description=, ds_01=, ds_02=, expected_result=PASS);
/*
    To be used to assert datasets are identical
    description:        description to explain the purpose of this test
    ds_01:              name of the first dataset
    ds_02:              name of the second dataset
    expected_result:    either PASS or FAIL
*/
    *-- Exit if framework state is erroneous --*;
    %if &ut_state. %then %do;
        %return;
    %end;

    %ut_tst_init(type=ut_assert_dataset, description=&description., expected_result=&expected_result.);

    proc compare data=&ds_01. compare=&ds_02. noprint;
    run;

    *-- Check the result of the proc compare (store into sysinfo) --*;
    %if &sysinfo. = 0 %then %do;
        %let ut_tst_res = PASS;
        %let ut_tst_det = Datasets &ds_01. and &ds_02. are identical;
    %end;
    %else %do;
        %let ut_tst_res = FAIL;
        %let ut_tst_det = Datasets &ds_01. and &ds_02. are different;
    %end;

    %ut_log_result;
%mend ut_assert_dataset;
