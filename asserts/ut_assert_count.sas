%macro ut_assert_count(description=, ds=, stmt=, expected_count=, expected_result=PASS);
/*
    To be used to assert a dataset contains expected_count observations
    description:        description to explain the purpose of this test
    ds:                 name of the dataset to test
    stmt:               statement to filter observations
    expected_count:     expected number of observations
    expected_result:    either PASS or FAIL
*/
    *-- Exit if framework state is erroneous --*;
    %if &ut_state. %then %do;
        %return;
    %end;

    %ut_tst_init(type=ut_assert_count, description=&description., expected_result=&expected_result.);

    %local count;
    %let count=;
    proc sql noprint;
        select      count(*)
        into        :count trimmed
        from        &ds.

        %if %sysevalf(%superq(stmt) ne, boolean) %then %do;
            where       &stmt
        %end;
        ;
    quit;

    *-- Statement provided to check macro varialbe value, so continue testing --*;
    %if %eval(&count.) = %eval(&expected_count.) %then %do;
        %let ut_tst_res = PASS;
        %let ut_tst_det = Dataset &ds. contains the expected number of observations (&expected_count.);
    %end;
    %else %do;
        %let ut_tst_res = FAIL;
        %let ut_tst_det = Dataset &ds. contains &count. observations whereas &expected_count. are expected;
    %end;

    %ut_log_result;
%mend ut_assert_count;