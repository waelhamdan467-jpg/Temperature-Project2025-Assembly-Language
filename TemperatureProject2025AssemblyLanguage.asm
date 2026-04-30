.MODEL SMALL  ;we use a small memory model
.STACK 100h   ;we define the stack size 
.DATA
main_menu     DB 13,10,'*-*-* Welcome to Temperature Converter *-*-*$'; define the main menue for the system 
case1         DB 13,10,'1. Celsius to Fahrenheit$';define option one in the menue that convert from cilsuis to fernhite
case2         DB 13,10,'2. Fahrenheit to Celsius$';define option two in the menue that convert from fernhite to cilcuis
case3         DB 13,10,'3. Celsius to Kelvin$';define option three in the menue that convert from cilsuis to kilvin
case4         DB 13,10,'4. Kelvin to Celsius$' ;define option four in the menue that convert from kilvin to cilsuis
case5         DB 13,10,'5. Fahrenheit to Kelvin$' ;define option five in the menue that convert from fernhite to kilvin
case6         DB 13,10,'6. Kelvin to Fahrenheit$' ;define option six in the menue that convert from kilvin to fernhite
case8         DB 13,10,'7. Exit$' ;define option seven in the menue that is to exit the programe
enter         DB 13,10,'Please enter your choice: $'; promot the user to enter the choise he want
temp_converter DB 13,10,'Please enter the temperature: $';promot the user to enter the temprature he want to convert
final_result  DB 13,10,'Temperature is equal to: $'; this is a label to print the result after convert operation
negative_msg  DB '-$'; this is a massege to show when nagetive number show
decimal_point DB '.$'; this is a varible from byte to decimal point
newline       DB 13,10,'$'; this is a one byte varible we will use it in a print new line
invalid_temp  DB 13,10,'Invalid temperature value !!!!!$' ; this is a message will show when the user enter a invalid temperture

choice        DB ?; define a varible to save user choise
sign_char     DB '+'; define a varibe for sign value 
temp_value    DW ? ; define a varible for the value the user enter
decimal_part  DW 0 ; define a varible for a temp with decimal part
result_value  DW ? ; define a varible to save the result in
conv_value    DW ? ; define a varible for the value after Conver 

arr           DB 21 DUP(0); we define an array that the size for it is 21 and all the data on it zero intialy
five          DW 5
nine          DW 9
ten           DW 10
hundred       DW 100
thirty_two    DW 32
kelvin_base   DW 273
abs_zero_c    DW -2731
abs_zero_f    DW -4596
abs_zero_k    DW 0
scale_factor  DW 10    

input_temp_msg   DB 'Input Temp: $'; define a varible to print it in the plot graph for the input value
converted_temp_msg DB 'Converted Temp: $'; define a varible to print it in the plot graph for the result value
x_axis_label    DB 'F$'; define a varible to print a name of x_axis intialy
y_axis_label    DB 'C $'; define a varible to print a name for a y_axis intialy  
press_key          DB  13,10,'Press any key to continue...$'; define a varible to return the user to the main menue



.CODE
.STARTUP

main: ; define a label for the main function

    MOV AX, @DATA
    MOV DS, AX; mov the data from AX to DS

menu_label:; define a label for a menue

    CALL show_menu; call the menue proc

    MOV AH, 01H; ask the user to enter his choise
    INT 21H; interupt it
    SUB AL, '0'; convert it to decemial
    MOV choice, AL; save the result in choise

    CMP AL, 1; comapre the choise by 1
    JE celsius_to_fahrenheit; if yes it will go to the label
    CMP AL, 2 ;comapre the choise by 2
    JE fahrenheit_to_celsius ;if yes it will go to the label
    CMP AL, 3 ;comapre the choise by 3
    JE celsius_to_kelvin ;if yes it will go to the label
    CMP AL, 4 ;comapre the choise by 4
    JE kelvin_to_celsius ;if yes it will go to the label
    CMP AL, 5 ;comapre the choise by 5
    JE fahrenheit_to_kelvin ;if yes it will go to the label
    CMP AL, 6 ;comapre the choise by 6
    JE kelvin_to_fahrenheit ;if yes it will go to the label
    CMP AL, 7 ;comapre the choise by 7
    JE end_program ;if yes it will go to the label

    JMP menu_label ; go back to main label

celsius_to_fahrenheit: ; define a label to comvert from celsius to fahernheit 

    CALL get_temperature ; call this proc to get the temp that the user will enter it

    MOV AX, temp_value ; mov the tempvalue to AX regester
    CWD ; convert it from word to double word
    MOV BX, scale_factor ; mov the value of scale_factor to BX regester
    IDIV BX; make a sign divition that AX/BX
    CMP AX, abs_zero_c; compare the absulate zero varible with AX regester
    JL invalid_celsius; if the answer less than it should jump for the invalid_Celsius

    MOV AX, temp_value; mov the value of temp to AX
    MOV BX, 9; mov the BX regester to 9
    IMUL BX ; make a sign multiplication that AX * BX 
    MOV BX, 5; mov the value of BX regetser to 5
    CWD ; cahnge the value from word to double word
    IDIV BX; make a sign devition that AX/BX

    ADD AX, 3200; add the result that are save in AX to 3200
    MOV result_value, AX; move the AX regester to result value

    CALL print_scaled_result; call print answer proc 
    CALL print_line; call print new line proc

   
    MOV BYTE PTR x_axis_label, 'C'; mov x axis to C
    MOV BYTE PTR y_axis_label, 'F'; mov y axis to F

    CALL draw_temperature_graph ; call drwa plot graph proc

    JMP menu_label; go back to the main menue

invalid_celsius:; define a invalid celsius for a wrong value
    CALL show_invalid_temp ; call the show invalid proc 
    CALL print_line; call print new line proc
    JMP menu_label ; jump to the meneu label

fahrenheit_to_celsius:; define a fahrenheit to celsius label   

    CALL get_temperature; call the get temp proc

    MOV AX, temp_value; mov the temp value to AX
    CWD; cahnge the temp from word to double word
    MOV BX, scale_factor; mov the scale factor t BX
    IDIV BX; make a sign divition by BX : AX/BX
    CMP AX, abs_zero_f; comapre the AX with the absulate zero f
    JL invalid_fahrenheit; if the answer is less it will go to invalid fahermheit

    MOV AX, temp_value; mov the temp value to AX
    SUB AX, 3200; sub 3200 from AX
    MOV BX, 5; mov BX to 5
    IMUL BX ; make a sign multiplication by BX : AX,BX
    MOV BX, 9; mov BX to 9
    CWD; change the word to double word
    IDIV BX; make a sign divition by BX 

    MOV result_value, AX ; mov the value of AX to result value

    CALL print_scaled_result; call print scaled result proc 
    CALL print_line; call print new line proc   
       
    MOV BYTE PTR x_axis_label, 'F'; put the x axis to F   
    MOV BYTE PTR y_axis_label, 'C'; put the x axis to C

    CALL draw_temperature_graph; call the draw graph proc  
    
    
    JMP menu_label; go back to the menue label

invalid_fahrenheit:; define a invalid fahenheit label
    CALL show_invalid_temp ; call the show invalid temp proc
    CALL print_line ; call print a new line proc
    JMP menu_label; go back to the menue label

celsius_to_kelvin:; define a celsius to kilvin label

    CALL get_temperature; call the get temp proc

    MOV AX, temp_value; mov the temp value to AX
    CWD; chnage the result from word to duble word
    MOV BX, scale_factor; mov the value of scale factor to BX
    IDIV BX; make a sign divition by BX : AX/BX
    CMP AX, abs_zero_c; compare the value of AX with the abslute zero c
    JL invalid_celsius_k; if the answer is less it will go to the invalid celsius k

    MOV AX, temp_value; mov the value of temp to the AX
    ADD AX, 27315;; add to AX regester 27315
    MOV result_value, AX ; mov the AX value to the result value

    CALL print_scaled_result; call print scaled result proc
    CALL print_line; call print new line proc
    
    MOV BYTE PTR x_axis_label, 'C'; mov x axis to C
    MOV BYTE PTR y_axis_label, 'K'; mov y axis to K

    CALL draw_temperature_graph; call the draw temp graph proc
    
    
    JMP menu_label ; go back to the menue label

invalid_celsius_k:; define a invalid celsius to k label

    CALL show_invalid_temp; call show invalid temp proc
    CALL print_line ;call print new line proc
    JMP menu_label; go back to the menue label

kelvin_to_celsius:; define a kelvin to celsius label;

    CALL get_temperature; call get temp proc

    MOV AX, temp_value; mov the temp value to AX
    CWD ; change the result from word to double word
    MOV BX, scale_factor; mov the scale factor value to BX
    IDIV BX; make a sign divition to BX : AS/BX
    CMP AX, abs_zero_k ; mov the value of abs zero k to AX
    JL invalid_kelvin; if the result is less than it will jump to invalid kelvin

    MOV AX, temp_value; mov temp value to AX
    SUB AX, 27315; sub a 27315 from AX and save the result in the AX
    MOV result_value, AX ; mov the value of AX to  result value

    CALL print_scaled_result; call print scaled result proc
    CALL print_line; call print new line proc
      
    MOV BYTE PTR x_axis_label, 'K'; mov the x axis to K   
    MOV BYTE PTR y_axis_label, 'C'; mov the x axis to C

    CALL draw_temperature_graph ; call draw temp graph proc
    
    JMP menu_label ; go back to the menue label

invalid_kelvin:; define a invalid kelivin label 

    CALL show_invalid_temp; call the show invalid temo proc
    CALL print_line ; call print new line proc
    JMP menu_label  ; go back to the main menue

fahrenheit_to_kelvin:; define a fahrenhei to kilvin label

    CALL get_temperature ; call the get temp proc

    MOV AX, temp_value; mov the value of temp to AX
    CWD ; cahnge the reuslt from the word to double word
    MOV BX, scale_factor; mov the value of scale factor to BX
    IDIV BX; make a sign divition by BX  : AX/BX
    CMP AX, abs_zero_f; compare AX to the abs zero f
    JL invalid_fahrenheit_k ; if less it will jump to the invalid fahemheite k

    MOV AX, temp_value; mov the temp value to AX
    SUB AX, 3200 ; sub 3200 from AX
    MOV BX, 5; mov the BX by 5
    IMUL BX ; make a sign multiplcation by BX : AX * BX
    MOV BX, 9; mov the 9 to BX
    CWD; cahnge the word to double word
    IDIV BX; make a sign divition by BX : AX/BX
    ADD AX, 27315; add 27315 to the AX regester
    JO overflow_error; if equal to zero it will jump to the overflow error

    MOV result_value, AX; mov the value of AX to the result value

    CALL print_scaled_result; call print scaled result proc
    CALL print_line ; call print new line proc
    
    MOV BYTE PTR x_axis_label, 'F'; mov the x axis to the F
    MOV BYTE PTR y_axis_label, 'K'; mov the y axis to the K

    CALL draw_temperature_graph ; call the draw temp proc t draw the graph
    
    JMP menu_label; go back to the menue label

invalid_fahrenheit_k:; dfeine a invalid fahe to kilvin label

    CALL show_invalid_temp ; call the show invalid temp proc
    CALL print_line ; call print new line proc
    JMP menu_label ; go back to the menue label

kelvin_to_fahrenheit:; define a kelvin to fagernheit label

    CALL get_temperature; defein call get temp proc

    MOV AX, temp_value; mov the value of temp to the AX
    CWD ; cahnge the result to the double word
    MOV BX, scale_factor; mov the scale of factor to BX
    IDIV BX; make a sign diviton by BX : AX/BX
    CMP AX, abs_zero_k; comapre the AX with abs zero k
    JL invalid_kelvin_f; if the answer less will jump to the invalid kelivin to f 

    MOV AX, temp_value; mov temp value to AX
    SUB AX, 27315; sub 2735 from AX and save the answer in AX
    MOV BX, 9 ; mov 9 to BX
    IMUL BX; make a sign multipication by BX : AX * BX
    MOV BX, 5; mov 5 to BX
    CWD ; cahnge the result from word to double word
    IDIV BX;make a sign divition by BX : AX/BX
    ADD AX, 3200; add a 3200 to AX
    JO overflow_error;if the reuslt be zero it will jump to overflow error

    MOV result_value, AX; mov AX regester too result value

    CALL print_scaled_result;call the print scaled result proc 
    CALL print_line; call print new line proc
    
    MOV BYTE PTR x_axis_label, 'K'; mov the x axis to K
    MOV BYTE PTR y_axis_label, 'F'; mov the x axis to F

    CALL draw_temperature_graph; call the draw temp graph proc
    
    JMP menu_label; go back to the menue label

invalid_kelvin_f:; define a label to invalid kelvin f
    CALL show_invalid_temp; call the show invalid temp proc 
    CALL print_line; call print new line proc
    JMP menu_label; go back to the menue label

overflow_error:; define a label for overflow error
    LEA DX, invalid_temp; get the value of invalid temp and get him to DX
    MOV AH, 09H; mov AH to 09h
    INT 21H; save the result
    CALL print_line; call the print new line proc
    JMP menu_label; go back to the menue label

end_program:; define a label for end of the programe
    MOV AH, 4CH; mov the AH t 4ch
    INT 21H; save the result

show_menu PROC; define a show menu proc
    
    LEA DX, main_menu; get the main menu varible to DX
    MOV AH, 09H; mov AH to 09h to take a String
    INT 21H; make INT 21h

    LEA DX, case1;save the case1 in DX
    MOV AH, 09H;mov the AH for 09h
    INT 21H; make INT 21H

    LEA DX, case2;save the case2 in DX
    MOV AH, 09H ;mov the AH for 09h
    INT 21H; make INT 21H

    LEA DX, case3;save the case3 in DX
    MOV AH, 09H ;mov the AH for 09h
    INT 21H; make INT 21H

    LEA DX, case4 ;save the case4 in DX
    MOV AH, 09H;mov the AH for 09h
    INT 21H; make INT 21H

    LEA DX, case5;save the case5 in DX
    MOV AH, 09H ;mov the AH for 09h
    INT 21H; make INT 21H

    LEA DX, case6;save the case6 in DX
    MOV AH, 09H;mov the AH for 09h
    INT 21H; make INT 21H

    LEA DX, case8;save the case8 in DX
    MOV AH, 09H ;mov the AH for 09h
    INT 21H; make INT 21H

    LEA DX, enter ;save the enter value in DX
    MOV AH, 09H ;mov the AH for 09h
    INT 21H; make INT 21H
    RET
show_menu ENDP; end the proc

print_line PROC; define a print new line proc
    MOV AH, 02H; mov AH to 02h
    MOV DL, 13; mov DL to 13
    INT 21H;make INT 21H
    MOV DL, 10;mov the value DL to 10
    INT 21H; make INT 21H
    RET
print_line ENDP; end the print new line proc  

get_temperature PROC ; define a get temp proc 
    
    LEA DX, temp_converter ; save the temp value into DX
    MOV AH, 09H; mov the AH to 09h
    INT 21H; make INT 21h

    MOV temp_value, 0; mov temp value to 0
    MOV decimal_part, 0; mov decimal part value to 0
    MOV sign_char, '+'; mov sign char value to 0

    MOV AH, 01H ; mov AH value to 01h
    INT 21H; int 21h
    CMP AL, '-'; comapre the AL to -
    JNE not_negative;if not equal it will jump to not negative 
    MOV sign_char, '-'; mov sign char ti -
    JMP read_integer; jumpto read integer

not_negative: ; define a not negaive label
    CMP AL, '+'; compare the value of AL with +
    JNE digit_entered; if not equal it will jump to digit entered
    JMP read_integer ; jump to read integer

digit_entered: ; define a digit entered label
    SUB AL, '0'; convert the value of AL to decimal
    MOV AH, 0; mov AH to 0
    MOV temp_value, AX; mov AX value tp temp value

read_integer:; define a read integer label
    MOV AH, 01H; mov AH to 01h to read one char
    INT 21H; make INT 21h
    CMP AL, '.'; cpmare AL with -
    JE read_decimal; jump if equal to read decimal
    CMP AL, 13; comapre AL with 13
    JE finish_input; jump if equal to finish input
    CMP AL, '0'; compare AL with 0
    JB invalid_input; junp if bellow to invalid input
    CMP AL, '9'; compare AL with 9
    JA invalid_input;; jump if above to invalid input 

    SUB AL, '0'; sub AL by 0 so convert to decim      al
    MOV BL, AL; mov AL to BL
    MOV BH, 0; mov 0 to BH
    MOV AX, temp_value ; mov the value of temp to AX
    MUL ten; multiply by ten varible
    JO overflow_input; jump if zero to overflow input
    ADD AX, BX; ADD BX to AX
    JO overflow_input; jump if zero to overflow input
    MOV temp_value, AX; mov AX to temp value
    JMP read_integer; jump to read integer

read_decimal:; define a read decimal label
    MOV decimal_part, 0; mov decimal part to 0
    MOV CX, 100;mov CX to 100

read_decimal_digit:; define a read decimal digit label 

    MOV AH, 01H; mov the AH to 01h
    INT 21H; make INT 21h
    CMP AL, 13; compare AL with 13
    JE finish_input; jump if equal to finsih input
    CMP AL, '0'; compare AL with 0
    JB invalid_input; jump if bellow to invalid input
    CMP AL, '9'; compare the value of AL to 9
    JA invalid_input; jump if above to invalid input

    SUB AL, '0'; convert the value of AL to decimal
    MOV BL, AL; mov AL to BL
    MOV BH, 0; mov the value of BH to 0
    MOV AX, decimal_part; mov the value of decimal part to AX
    MUL ten; multiply the AX by ten varible
    JO overflow_input; jump if zero to overflow input
    ADD AX, BX; ADD the value of AX to BX and save the result to AX
    JO overflow_input; jump if zero to overflow input
    MOV decimal_part, AX; mov the value of AX to decimal point

    CMP CX, 1;comapre the value of CX to 1
    JE finish_input; jump if equal to finish input
    MOV AX, CX; mov CX value to AX
    MOV DX, 0; mov the value of DX to 0
    DIV ten; make a notsign divition by ten
    MOV CX, AX; mov the value of X to CX
    JMP read_decimal_digit; jump to read decimal digit

invalid_input:; define a invalid input
    MOV AH, 01H; mov AH to 01h
    INT 21H; make INT 21h
    CMP AL, 13; compare the value of AL by 13
    JNE invalid_input; jump if not equal to invalid input

    MOV temp_value, 0; mov the value of temp value to 0
    MOV decimal_part, 0; mov the value of decimal value to 0
    JMP finish_input; jump to finish input

overflow_input:; define a overflow input
    MOV AH, 01H; mov the value of AH to 01h
    INT 21H; make INT 21h
    CMP AL, 13; comapre AL with 13
    JNE overflow_input; jump if not equal to overflow input

    MOV temp_value, 0; mov the temp value to 0
    MOV decimal_part, 0; mov the decimal part value to 0
    JMP finish_input ; jump to finish input if not equal

finish_input:; define a finish input label

    MOV AX, temp_value; mov the value of temp value to AX
    MUL hundred; multiply the value of AX by 100
    JO overflow_scale; jump if zero to overflow scale label
    MOV temp_value, AX; mov the AX to temp value
    MOV AX, temp_value; mov the temp value to AX
    ADD AX, decimal_part; mov the decimal part value to AX
    JO overflow_scale; jump if zero to overflow scale
    MOV temp_value, AX; mov the value of AX to temp value

    CMP sign_char, '-'; comapre sign char with -
    JNE positive_temp ; jump if not equal with positive temp
    NEG temp_value; make twos complmnet to temp value

positive_temp:; define a positive temp label
    RET

overflow_scale:; define a overflow scale
    MOV temp_value, 0; mov the value of temp value to 0
    RET
get_temperature ENDP; end the get temp proc

print_scaled_result PROC; define a print scaled result proc
    
    LEA DX, final_result; mov the final result to DX
    MOV AH, 09H; read String
    INT 21H; make INT 21h

    MOV AX, result_value; mov result valur to AX
    TEST AX, AX; test the Ax
    JNS positive_result;jump if not sign  

    PUSH AX; push AX for a stack
    LEA DX, negative_msg;mov the negative msg to DX
    MOV AH, 09H; read a String
    INT 21H; make INT 21h
    POP AX; pop AX from a stack
    NEG AX; make twos complmnet to AX

positive_result:; define a positive result label
 
    MOV BX, hundred; mov 100 to BX
    MOV DX, 0; mov 0 to DX 
    DIV BX; div BX BY AX
    PUSH DX

    MOV CX, 0; mov 0 to CX
    MOV BX, ten; mov ten to BX

    CMP AX, 0 ; comapre the AX with 0
    JNE convert_int_loop; jump if not equal to convert int loop

    MOV DX, 0; mov 0 to DX
    PUSH DX; push DX to stack
    INC CX; increment CX
    JMP print_int_loop; jump to print int loop

convert_int_loop:; define a convert int loop

    MOV DX, 0; mov 0 to DX
    DIV BX; divtion BX by AX : AX/BX
    PUSH DX; push DX to the stack
    INC CX; increment CX
    CMP AX, 0; compare AX with 0
    JNE convert_int_loop; jump if not equal to convert int loop

print_int_loop:; define a print int loop label 

    POP DX; pop DX from the stack
    ADD DL, '0'; Add 0 to DL
    MOV AH, 02H; mov 02h to AH 
    INT 21H; make INT 21h
    LOOP print_int_loop; make a loop to print int loop

    LEA DX, decimal_point; get the decimal point value and mov it to the DX
    MOV AH, 09H; read a String
    INT 21H; make INT 21h

    POP AX;pop AX from the satck
    CMP AX, 10; comprae the vaue of AX by 10
    JAE skip_leading_zero; jump if above or equal to skip leading zero

    PUSH AX; push AX into the stack
    MOV DL, '0';mov Dl by 0
    MOV AH, 02H; mov AH to 02h
    INT 21H; make INT 21h
    POP AX

skip_leading_zero:; define a skip leading zero label

    MOV CX, 0; mov the value of CX to 0
    MOV BX, 10; mov the value of BX to 10

convert_dec_loop:; define a convert dec loop

    MOV DX, 0; mov DX value to 0
    DIV BX; divition BX : AX / BX
    PUSH DX; push DX to the stack
    INC CX; increment CX
    CMP CX, 2; compare CX with 2
    JB convert_dec_loop; jump if bellow to convert dec loop 

print_dec_loop:; define a print dec loop label

    POP DX; pop the DX from the stack
    ADD DL, '0'; ADD DL to 0
    MOV AH, 02H; mov AH to 02h
    INT 21H; make INT 21h
    LOOP print_dec_loop; loop print dex loop

    RET
print_scaled_result ENDP; end the proc

show_invalid_temp PROC; define a show invalid temp proc
    
    LEA DX, invalid_temp ; get the invalid temp value and save it in the DX
    MOV AH, 09H; read a String
    INT 21H; make INT 21h
    RET
show_invalid_temp ENDP; end the proc 
                                              
abs_temperature PROC
   
    MOV AX, temp_value
    CMP AX, 0
    JGE skip_temp_abs
    NEG AX
    MOV temp_value, AX
skip_temp_abs:

    MOV AX, conv_value
    CMP AX, 0
    JGE skip_conv_abs
    NEG AX
    MOV conv_value, AX
skip_conv_abs:

    RET
abs_temperature ENDP

draw_temperature_graph PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    PUSH DI

    MOV AX, 0013h
    INT 10h

    MOV AH, 0Ch
    MOV AL, 15
    MOV BH, 0
    MOV CX, 40
    MOV DX, 20
y_axis_loop:
    INT 10h
    INC DX
    CMP DX, 180
    JLE y_axis_loop

    MOV CX, 40
    MOV DX, 180
x_axis_loop:
    INT 10h
    INC CX
    CMP CX, 280
    JLE x_axis_loop

    MOV AL, 7
    MOV CX, 80
v_grid_loop:
    CMP CX, 280
    JG done_v_grid
    MOV DX, 20
v_line:
    INT 10h
    INC DX
    CMP DX, 180
    JLE v_line
    ADD CX, 40
    JMP v_grid_loop
done_v_grid:

    MOV DX, 40
h_grid_loop:
    CMP DX, 180
    JGE done_h_grid
    MOV CX, 40
h_line:
    INT 10h
    INC CX
    CMP CX, 280
    JLE h_line
    ADD DX, 40
    JMP h_grid_loop
done_h_grid:

   
    MOV AH, 0Ch
    MOV AL, 4        
    MOV BH, 0
    
   
    MOV SI, 40      
    MOV DI, 180     
    MOV BP, 280      
    
   
    MOV AX, 160      
    MOV BX, 240      
    
    
    MOV CX, SI       
    MOV DX, DI      
    
diagonal_line_loop:
   
    PUSH CX
    PUSH DX

    MOV AH, 0Ch
    MOV AL, 12       
    INT 10h

    INC CX
    INT 10h

    INC DX
    INT 10h

    DEC CX
    INT 10h

    DEC CX
    INT 10h
    
    
    DEC DX
    INT 10h
    
    
    DEC DX
    INT 10h
    
    
    INC CX
    INT 10h
    
  
    INC CX
    INT 10h
    
    POP DX
    POP CX
    
  
    INC CX
    
   
    PUSH AX
    PUSH BX
    PUSH DX

    MOV AX, CX
    SUB AX, SI       
    MOV BP, 160      
    MUL BP           
    MOV BX, 240      
    DIV BX           
    MOV DX, DI     
    SUB DX, AX       

    POP AX
    POP BX
    POP AX
    
    
    CMP CX, BP
    JG diagonal_line_done  
   
    JMP diagonal_line_loop
    
diagonal_line_done: 


CALL print_X_at_point

    MOV AX, temp_value
    CWD
    MOV BX, 100
    IDIV BX
    ADD AX, 50
    MOV BX, 240
    MUL BX
    MOV BX, 200
    DIV BX
    ADD AX, 40
    MOV SI, AX

    MOV AX, result_value
    CWD
    MOV BX, 100
    IDIV BX
    ADD AX, 50
    MOV BX, 160
    MUL BX
    MOV BX, 200
    DIV BX
    MOV AX, 180
    SUB AX, BX
    MOV DI, AX

    CMP SI, 280
    JG skip_lines
    CMP DI, 180
    JG skip_lines
    CMP DI, 20
    JL skip_lines

    MOV AH, 0Ch
    MOV AL, 14
    MOV BH, 0
    CMP SI, 40
    JL skip_x_line
    MOV CX, 40
    MOV DX, DI
x_to_point:
    INT 10h
    INC CX
    CMP CX, SI
    JLE x_to_point 
    
    
skip_x_line:
    CMP DI, 180
    JG skip_y_line
    MOV CX, SI
    MOV DX, 180
y_to_point:
    INT 10h
    DEC DX
    CMP DX, DI
    JGE y_to_point
skip_y_line:

skip_lines:
    MOV AH, 0Ch
    MOV AL, 4
    MOV BH, 0
    MOV CX, SI
    MOV DX, DI
    CMP CX, 320
    JGE skip_point
    CMP DX, 200
    JGE skip_point
    CMP CX, 0
    JL skip_point
    CMP DX, 0
    JL skip_point
    INT 10h
    DEC CX
    CMP CX, 0
    JL skip_left  
    
    
    INT 10h
skip_left:
    ADD CX, 2
    CMP CX, 320
    JGE skip_right
    INT 10h
skip_right:
    DEC CX
    DEC DX
    CMP DX, 0
    JL skip_top
    INT 10h
skip_top:
    ADD DX, 2
    CMP DX, 200
    JGE skip_bottom
    INT 10h
skip_bottom:
    DEC DX
    DEC CX
    CMP CX, 0
    JL skip_top_left
    CMP DX, 0
    JL skip_top_left
    INT 10h
skip_top_left:
    ADD CX, 2
    CMP CX, 320
    JGE skip_top_right
    CMP DX, 0
    JL skip_top_right
    INT 10h
skip_top_right:
    ADD DX, 2
    CMP CX, 320
    JGE skip_bottom_right
    CMP DX, 200
    JGE skip_bottom_right
    INT 10h
skip_bottom_right:
    SUB CX, 2
    CMP CX, 0
    JL skip_bottom_left
    CMP DX, 200
    JGE skip_bottom_left
    INT 10h
skip_bottom_left:

skip_point:
    MOV AH, 02h
    XOR BH, BH
    MOV DH, 2
    MOV DL, 2
    INT 10h
    MOV AH, 09h
    LEA DX, input_temp_msg
    INT 21h
    MOV AX, temp_value
    CALL display_temperature

    MOV AH, 02h
    XOR BH, BH
    MOV DH, 4
    MOV DL, 2
    INT 10h
    MOV AH, 09h
    LEA DX, converted_temp_msg
    INT 21h
    MOV AX, result_value
    CALL display_temperature

    MOV AH, 02h
    XOR BH, BH
    MOV DH, 22
    MOV DL, 15
    INT 10h
    MOV AH, 09h
    LEA DX, x_axis_label
    INT 21h

    MOV AH, 02h
    XOR BH, BH
    MOV DH, 10
    MOV DL, 1
    INT 10h
    MOV AH, 09h
    LEA DX, y_axis_label
    INT 21h

    MOV AH, 02h
    XOR BH, BH
    MOV DH, 23
    MOV DL, 2
    INT 10h
    MOV AH, 09h
    LEA DX, press_key
    INT 21h

    MOV AH, 00h
    INT 16h 

    MOV AX, 0003h
    INT 10h

    POP DI
    POP SI
    POP DX
    POP CX
    POP BX
    POP AX
    RET
draw_temperature_graph ENDP 

print_X_at_point PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX

    MOV AX, SI
    MOV BL, 8
    DIV BL
    MOV DL, AL

    MOV AX, DI
    MOV BL, 8
    DIV BL
    MOV DH, AL

    MOV AH, 02h
    XOR BH, BH
    INT 10h

    MOV AH, 0Ah
    MOV AL, 'X'
    MOV BH, 0
    MOV CX, 1
    INT 10h

    POP DX
    POP CX
    POP BX
    POP AX
    RET
print_X_at_point ENDP


fast_plot_point PROC ; define a fast plot point proc
    PUSH AX; push AX to the stack
    PUSH BX; push BX to the stack
    PUSH CX; push CX to the stack
    PUSH DX; push DX to the stack
    PUSH DI; push DI to the stack

    MOV DI, DX; mov the value DX to DI
    SHL DI, 8 ; mov 8 to the DI
    LEA BX, DI; get the value of DI and save it in the BX
    SHL DI, 2;make 2 shift logic for Dl 
    ADD DI, BX; Add BX to DI
    ADD DI, CX; Add CX to DI

    MOV ES:[DI], AL ; mov AL to ES

    DEC CX; decremnt CX
    MOV ES:[DI-1], AL ; mov AL to ES
    INC CX; incremnt CX
    INC CX; incremnt CX
    MOV ES:[DI+1], AL ; mov AL to Es+1
    DEC CX; decremnt CX
    DEC DX; decremnt DX
    SUB DI, 320; sub 320 from DI          
    MOV ES:[DI], AL; mov AL to ES
    INC DX; incremnt DX
    INC DX; incremnt DX
    ADD DI, 640; add 640 to DI         
    MOV ES:[DI], AL; mov AL ES

    POP DI; pop DI from the stack
    POP DX; pop DX from the stack
    POP CX; pop CX from the stack
    POP BX; pop BX from the stack
    POP AX; pop AX from the stack
    RET
fast_plot_point ENDP; end the fast plot point proc


display_temperature PROC; define a display temp proc
    PUSH BX; push BX to the stack
    PUSH CX; push CX to the stack
    PUSH DX; push DX to the stack

    MOV BX, 100; mov 100 to BX
    CWD; change the reuslt from the word to double word
    IDIV BX; make a sign divtion to BX and save the result BX                

    TEST AX, AX; make a test for AX
    JNS disp_temp_positive; jumpif not sign to the disp temp positve

    PUSH AX ; push AX to the stack
    PUSH DX ; push DX to the stack
    MOV AH, 02h; mov 02h to AH
    MOV DL, '-'; mov - to the DL            
    INT 21h; make INT 21h
    POP DX; pop DX from the stack
    POP AX; pop AX from the stack
    NEG AX; make a twos complemnt to AX                

disp_temp_positive:; define a disp temp positve label
    PUSH DX; push BX to the stack
    MOV BX, 10;mov 10 to BX
    XOR CX, CX; make Xor to CX with CX

disp_int_loop:; define a disp int loop label
    XOR DX, DX; make Xor with DX
    DIV BX; make a divition for BX
    PUSH DX; push BX to the stack
    INC CX; incrment CX
    TEST AX, AX; make a test for AX
    JNZ disp_int_loop; jump if not zero to the disp int loop

disp_int_print:; define a disp int printlabel
    POP DX; pop DX from the stack
    ADD DL, '0'; add 0 to the DL
    MOV AH, 02h; mov 02h to the AH
    INT 21h; make INT 21h
    LOOP disp_int_print ; loop for disp int print


    MOV AH, 02h; mov 02h to AH
    MOV DL, '.'; mov - to the DL
    INT 21h; make INT 21h

    POP AX; pop AX from the stack
    CMP AX, 10; comapre 10 with AX
    JAE skip_lead_zero; jump if Above or equal to skip lead zero

    MOV AH, 02h; mov 02h to AH
    MOV DL, '0'; mov 0 to the DL
    INT 21h; make INT 21h

skip_lead_zero:; define a skip lead zero label
    MOV BX, 10; mov 10 to BX
    XOR CX, CX; make a XOr to CX with CX

disp_dec_loop:; define a deis dec loop label
    XOR DX, DX; make Xor to DX with DX
    DIV BX; make a diction for BX
    PUSH DX; push DX to the stack
    INC CX; increment CX
    CMP CX, 2; compare CX with 2
    JB disp_dec_loop; jump if bellow to the disp decc loop

disp_dec_print:; define a disp dec print
    POP DX; pop DX from the stack
    ADD DL, '0'; Add 0 to the DL
    MOV AH, 02h; mov 02h to the AH
    INT 21h; make INT 21h
    LOOP disp_dec_print; loop in disp dec print

    POP DX; pop DX from the stack
    POP CX; pop CX from the stack
    POP BX; pop BX from the stack
    RET
display_temperature ENDP; end  the display temp proc

END; end the programe  

                                                            