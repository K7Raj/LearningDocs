/*Account
Branch
 -- get acc branch

backup_cleanup -- signer_val cust_val branch 

update cust_val <-- as acc
condition : signer_val != acc . branch = branch . length(acc)>=10 . ltrim,trom(acc) = signer_val*/

--BULK COLLECT with FORALL incorprated in SELECT on TABLE JOIN Statement.
CREATE TABLE TEMP AS
select a.account_number,b.branch_code from db_schema.account a, db_schema.branch b
where a.branch_code=b.branch_code;

DECLARE
	TYPE acc_branch_rec_type is RECORD(
	account_number NUMBER,
	branch_code NUMBER
	);
	
	TYPE acc_branch_list_item IS TABLE OF acc_branch_rec_type;
	acc_branch_list acc_branch_list_item:=acc_branch_list_item();
BEGIN
	select a.account_number,b.branch_code 
	BULK COLLECT INTO acc_branch_list
	from db_schema.account a
	INNER JOIN db_schema.branch b ON a.branch_code=b.branch_code;
	
	FORALL I IN acc_branch_list.FIRST..acc_branch_list.LAST
		UPDATE db_schema.BACKUP_CLEANUP C SET C.CUST_VAL=I.account_number
		WHERE C.SIGNER_VAL != I.account_number AND C.BRANCH_CODE=I.BRANCH_CODE 
		AND LENGTH(I.account_number)>10 AND LTRIM(TRIM(C.account_number))=I.SIGNER_VAL;
END;
/
--------------------------------------------------------------------------------------------------
