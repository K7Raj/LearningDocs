--get ASCII value of any special char in Oracle
select ascii('&') as ascii_value from dual;

--get char of resprctive ascii value
select char(ascii('&')) as ascii_char from dual; --ascii('&') this give ascii value of the char
