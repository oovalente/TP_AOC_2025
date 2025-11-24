--------------------------------------------------------------------------------
--                  RightShifterSticky24_by_max_26_comb_uid4
-- VHDL generated for DummyFPGA @ 0MHz
-- This operator is part of the Infinite Virtual Library FloPoCoLib
-- All rights reserved 
-- Authors: Bogdan Pasca (2008-2011), Florent de Dinechin (2008-2019)
--------------------------------------------------------------------------------
-- combinatorial
-- Clock period (ns): inf
-- Target frequency (MHz): 0
-- Input signals: X S
-- Output signals: R Sticky
--  approx. input signal timings: X: 2.260000nsS: 2.830000ns
--  approx. output signal timings: R: 3.930000nsSticky: 6.220000ns

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
library std;
use std.textio.all;
library work;

entity RightShifterSticky24_by_max_26_comb_uid4 is
    port (X : in  std_logic_vector(23 downto 0);
          S : in  std_logic_vector(4 downto 0);
          R : out  std_logic_vector(25 downto 0);
          Sticky : out  std_logic   );
end entity;

architecture arch of RightShifterSticky24_by_max_26_comb_uid4 is
signal ps :  std_logic_vector(4 downto 0);
   -- timing of ps: 2.830000ns
signal Xpadded :  std_logic_vector(25 downto 0);
   -- timing of Xpadded: 2.260000ns
signal level5 :  std_logic_vector(25 downto 0);
   -- timing of level5: 2.260000ns
signal stk4 :  std_logic;
   -- timing of stk4: 3.420000ns
signal level4 :  std_logic_vector(25 downto 0);
   -- timing of level4: 2.830000ns
signal stk3 :  std_logic;
   -- timing of stk3: 3.990000ns
signal level3 :  std_logic_vector(25 downto 0);
   -- timing of level3: 3.380000ns
signal stk2 :  std_logic;
   -- timing of stk2: 4.550000ns
signal level2 :  std_logic_vector(25 downto 0);
   -- timing of level2: 3.380000ns
signal stk1 :  std_logic;
   -- timing of stk1: 5.110000ns
signal level1 :  std_logic_vector(25 downto 0);
   -- timing of level1: 3.930000ns
signal stk0 :  std_logic;
   -- timing of stk0: 5.670000ns
signal level0 :  std_logic_vector(25 downto 0);
   -- timing of level0: 3.930000ns
signal stk :  std_logic;
   -- timing of stk: 6.220000ns
begin
   ps<= S;
   Xpadded <= X&(1 downto 0 => '0');
   level5<= Xpadded;
   stk4 <= '1' when (level5(15 downto 0)/="0000000000000000" and ps(4)='1')   else '0';
   level4 <=  level5 when  ps(4)='0'    else (15 downto 0 => '0') & level5(25 downto 16);
   stk3 <= '1' when (level4(7 downto 0)/="00000000" and ps(3)='1') or stk4 ='1'   else '0';
   level3 <=  level4 when  ps(3)='0'    else (7 downto 0 => '0') & level4(25 downto 8);
   stk2 <= '1' when (level3(3 downto 0)/="0000" and ps(2)='1') or stk3 ='1'   else '0';
   level2 <=  level3 when  ps(2)='0'    else (3 downto 0 => '0') & level3(25 downto 4);
   stk1 <= '1' when (level2(1 downto 0)/="00" and ps(1)='1') or stk2 ='1'   else '0';
   level1 <=  level2 when  ps(1)='0'    else (1 downto 0 => '0') & level2(25 downto 2);
   stk0 <= '1' when (level1(0 downto 0)/="0" and ps(0)='1') or stk1 ='1'   else '0';
   level0 <=  level1 when  ps(0)='0'    else (0 downto 0 => '0') & level1(25 downto 1);
   stk <= stk0;
   R <= level0;
   Sticky <= stk;
end architecture;

--------------------------------------------------------------------------------
--                           IntAdder_27_comb_uid6
-- VHDL generated for DummyFPGA @ 0MHz
-- This operator is part of the Infinite Virtual Library FloPoCoLib
-- All rights reserved 
-- Authors: Bogdan Pasca, Florent de Dinechin (2008-2016)
--------------------------------------------------------------------------------
-- combinatorial
-- Clock period (ns): inf
-- Target frequency (MHz): 0
-- Input signals: X Y Cin
-- Output signals: R
--  approx. input signal timings: X: 1.710000nsY: 4.480000nsCin: 6.770000ns
--  approx. output signal timings: R: 8.030000ns

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
library std;
use std.textio.all;
library work;

entity IntAdder_27_comb_uid6 is
    port (X : in  std_logic_vector(26 downto 0);
          Y : in  std_logic_vector(26 downto 0);
          Cin : in  std_logic;
          R : out  std_logic_vector(26 downto 0)   );
end entity;

architecture arch of IntAdder_27_comb_uid6 is
signal Rtmp :  std_logic_vector(26 downto 0);
   -- timing of Rtmp: 8.030000ns
begin
   Rtmp <= X + Y + Cin;
   R <= Rtmp;
end architecture;

--------------------------------------------------------------------------------
--                      Normalizer_Z_28_28_28_comb_uid8
-- VHDL generated for DummyFPGA @ 0MHz
-- This operator is part of the Infinite Virtual Library FloPoCoLib
-- All rights reserved 
-- Authors: Florent de Dinechin, (2007-2020)
--------------------------------------------------------------------------------
-- combinatorial
-- Clock period (ns): inf
-- Target frequency (MHz): 0
-- Input signals: X
-- Output signals: Count R
--  approx. input signal timings: X: 8.030000ns
--  approx. output signal timings: Count: 13.070000nsR: 13.620000ns

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
library std;
use std.textio.all;
library work;

entity Normalizer_Z_28_28_28_comb_uid8 is
    port (X : in  std_logic_vector(27 downto 0);
          Count : out  std_logic_vector(4 downto 0);
          R : out  std_logic_vector(27 downto 0)   );
end entity;

architecture arch of Normalizer_Z_28_28_28_comb_uid8 is
signal level5 :  std_logic_vector(27 downto 0);
   -- timing of level5: 8.030000ns
signal count4 :  std_logic;
   -- timing of count4: 8.620000ns
signal level4 :  std_logic_vector(27 downto 0);
   -- timing of level4: 9.170000ns
signal count3 :  std_logic;
   -- timing of count3: 9.740000ns
signal level3 :  std_logic_vector(27 downto 0);
   -- timing of level3: 10.290000ns
signal count2 :  std_logic;
   -- timing of count2: 10.850000ns
signal level2 :  std_logic_vector(27 downto 0);
   -- timing of level2: 11.400000ns
signal count1 :  std_logic;
   -- timing of count1: 11.960000ns
signal level1 :  std_logic_vector(27 downto 0);
   -- timing of level1: 12.510000ns
signal count0 :  std_logic;
   -- timing of count0: 13.070000ns
signal level0 :  std_logic_vector(27 downto 0);
   -- timing of level0: 13.620000ns
signal sCount :  std_logic_vector(4 downto 0);
   -- timing of sCount: 13.070000ns
begin
   level5 <= X ;
   count4<= '1' when level5(27 downto 12) = (27 downto 12=>'0') else '0';
   level4<= level5(27 downto 0) when count4='0' else level5(11 downto 0) & (15 downto 0 => '0');

   count3<= '1' when level4(27 downto 20) = (27 downto 20=>'0') else '0';
   level3<= level4(27 downto 0) when count3='0' else level4(19 downto 0) & (7 downto 0 => '0');

   count2<= '1' when level3(27 downto 24) = (27 downto 24=>'0') else '0';
   level2<= level3(27 downto 0) when count2='0' else level3(23 downto 0) & (3 downto 0 => '0');

   count1<= '1' when level2(27 downto 26) = (27 downto 26=>'0') else '0';
   level1<= level2(27 downto 0) when count1='0' else level2(25 downto 0) & (1 downto 0 => '0');

   count0<= '1' when level1(27 downto 27) = (27 downto 27=>'0') else '0';
   level0<= level1(27 downto 0) when count0='0' else level1(26 downto 0) & (0 downto 0 => '0');

   R <= level0;
   sCount <= count4 & count3 & count2 & count1 & count0;
   Count <= sCount;
end architecture;

--------------------------------------------------------------------------------
--                           IntAdder_34_comb_uid11
-- VHDL generated for DummyFPGA @ 0MHz
-- This operator is part of the Infinite Virtual Library FloPoCoLib
-- All rights reserved 
-- Authors: Bogdan Pasca, Florent de Dinechin (2008-2016)
--------------------------------------------------------------------------------
-- combinatorial
-- Clock period (ns): inf
-- Target frequency (MHz): 0
-- Input signals: X Y Cin
-- Output signals: R
--  approx. input signal timings: X: 14.160000nsY: 0.000000nsCin: 14.170000ns
--  approx. output signal timings: R: 15.500000ns

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
library std;
use std.textio.all;
library work;

entity IntAdder_34_comb_uid11 is
    port (X : in  std_logic_vector(33 downto 0);
          Y : in  std_logic_vector(33 downto 0);
          Cin : in  std_logic;
          R : out  std_logic_vector(33 downto 0)   );
end entity;

architecture arch of IntAdder_34_comb_uid11 is
signal Rtmp :  std_logic_vector(33 downto 0);
   -- timing of Rtmp: 15.500000ns
begin
   Rtmp <= X + Y + Cin;
   R <= Rtmp;
end architecture;

--------------------------------------------------------------------------------
--                            FPAdd_8_23_comb_uid2
-- VHDL generated for DummyFPGA @ 0MHz
-- This operator is part of the Infinite Virtual Library FloPoCoLib
-- All rights reserved 
-- Authors: Florent de Dinechin, Bogdan Pasca (2010-2017)
--------------------------------------------------------------------------------
-- combinatorial
-- Clock period (ns): inf
-- Target frequency (MHz): 0
-- Input signals: X Y
-- Output signals: R
--  approx. input signal timings: X: 0.000000nsY: 0.000000ns
--  approx. output signal timings: R: 16.600000ns

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
library std;
use std.textio.all;
library work;

entity FPAdd_8_23_comb_uid2 is
    port (X : in  std_logic_vector(8+23+2 downto 0);
          Y : in  std_logic_vector(8+23+2 downto 0);
          R : out  std_logic_vector(8+23+2 downto 0)   );
end entity;

architecture arch of FPAdd_8_23_comb_uid2 is
   component RightShifterSticky24_by_max_26_comb_uid4 is
      port ( X : in  std_logic_vector(23 downto 0);
             S : in  std_logic_vector(4 downto 0);
             R : out  std_logic_vector(25 downto 0);
             Sticky : out  std_logic   );
   end component;

   component IntAdder_27_comb_uid6 is
      port ( X : in  std_logic_vector(26 downto 0);
             Y : in  std_logic_vector(26 downto 0);
             Cin : in  std_logic;
             R : out  std_logic_vector(26 downto 0)   );
   end component;

   component Normalizer_Z_28_28_28_comb_uid8 is
      port ( X : in  std_logic_vector(27 downto 0);
             Count : out  std_logic_vector(4 downto 0);
             R : out  std_logic_vector(27 downto 0)   );
   end component;

   component IntAdder_34_comb_uid11 is
      port ( X : in  std_logic_vector(33 downto 0);
             Y : in  std_logic_vector(33 downto 0);
             Cin : in  std_logic;
             R : out  std_logic_vector(33 downto 0)   );
   end component;

signal excExpFracX :  std_logic_vector(32 downto 0);
   -- timing of excExpFracX: 0.000000ns
signal excExpFracY :  std_logic_vector(32 downto 0);
   -- timing of excExpFracY: 0.000000ns
signal swap :  std_logic;
   -- timing of swap: 1.160000ns
signal eXmeY :  std_logic_vector(7 downto 0);
   -- timing of eXmeY: 1.080000ns
signal eYmeX :  std_logic_vector(7 downto 0);
   -- timing of eYmeX: 1.080000ns
signal expDiff :  std_logic_vector(7 downto 0);
   -- timing of expDiff: 1.710000ns
signal newX :  std_logic_vector(33 downto 0);
   -- timing of newX: 1.710000ns
signal newY :  std_logic_vector(33 downto 0);
   -- timing of newY: 1.710000ns
signal expX :  std_logic_vector(7 downto 0);
   -- timing of expX: 1.710000ns
signal excX :  std_logic_vector(1 downto 0);
   -- timing of excX: 1.710000ns
signal excY :  std_logic_vector(1 downto 0);
   -- timing of excY: 1.710000ns
signal signX :  std_logic;
   -- timing of signX: 1.710000ns
signal signY :  std_logic;
   -- timing of signY: 1.710000ns
signal EffSub :  std_logic;
   -- timing of EffSub: 2.260000ns
signal sXsYExnXY :  std_logic_vector(5 downto 0);
   -- timing of sXsYExnXY: 1.710000ns
signal sdExnXY :  std_logic_vector(3 downto 0);
   -- timing of sdExnXY: 1.710000ns
signal fracY :  std_logic_vector(23 downto 0);
   -- timing of fracY: 2.260000ns
signal excRt :  std_logic_vector(1 downto 0);
   -- timing of excRt: 2.310000ns
signal signR :  std_logic;
   -- timing of signR: 2.260000ns
signal shiftedOut :  std_logic;
   -- timing of shiftedOut: 2.280000ns
signal shiftVal :  std_logic_vector(4 downto 0);
   -- timing of shiftVal: 2.830000ns
signal shiftedFracY :  std_logic_vector(25 downto 0);
   -- timing of shiftedFracY: 3.930000ns
signal sticky :  std_logic;
   -- timing of sticky: 6.220000ns
signal fracYpad :  std_logic_vector(26 downto 0);
   -- timing of fracYpad: 3.930000ns
signal EffSubVector :  std_logic_vector(26 downto 0);
   -- timing of EffSubVector: 2.260000ns
signal fracYpadXorOp :  std_logic_vector(26 downto 0);
   -- timing of fracYpadXorOp: 4.480000ns
signal fracXpad :  std_logic_vector(26 downto 0);
   -- timing of fracXpad: 1.710000ns
signal cInSigAdd :  std_logic;
   -- timing of cInSigAdd: 6.770000ns
signal fracAddResult :  std_logic_vector(26 downto 0);
   -- timing of fracAddResult: 8.030000ns
signal fracSticky :  std_logic_vector(27 downto 0);
   -- timing of fracSticky: 8.030000ns
signal nZerosNew :  std_logic_vector(4 downto 0);
   -- timing of nZerosNew: 13.070000ns
signal shiftedFrac :  std_logic_vector(27 downto 0);
   -- timing of shiftedFrac: 13.620000ns
signal extendedExpInc :  std_logic_vector(8 downto 0);
   -- timing of extendedExpInc: 2.790000ns
signal updatedExp :  std_logic_vector(9 downto 0);
   -- timing of updatedExp: 14.160000ns
signal eqdiffsign :  std_logic;
   -- timing of eqdiffsign: 13.070000ns
signal expFrac :  std_logic_vector(33 downto 0);
   -- timing of expFrac: 14.160000ns
signal stk :  std_logic;
   -- timing of stk: 13.620000ns
signal rnd :  std_logic;
   -- timing of rnd: 13.620000ns
signal lsb :  std_logic;
   -- timing of lsb: 13.620000ns
signal needToRound :  std_logic;
   -- timing of needToRound: 14.170000ns
signal RoundedExpFrac :  std_logic_vector(33 downto 0);
   -- timing of RoundedExpFrac: 15.500000ns
signal upExc :  std_logic_vector(1 downto 0);
   -- timing of upExc: 15.500000ns
signal fracR :  std_logic_vector(22 downto 0);
   -- timing of fracR: 15.500000ns
signal expR :  std_logic_vector(7 downto 0);
   -- timing of expR: 15.500000ns
signal exExpExc :  std_logic_vector(3 downto 0);
   -- timing of exExpExc: 15.500000ns
signal excRt2 :  std_logic_vector(1 downto 0);
   -- timing of excRt2: 16.050000ns
signal excR :  std_logic_vector(1 downto 0);
   -- timing of excR: 16.600000ns
signal signR2 :  std_logic;
   -- timing of signR2: 13.620000ns
signal computedR :  std_logic_vector(33 downto 0);
   -- timing of computedR: 16.600000ns
begin
   excExpFracX <= X(33 downto 32) & X(30 downto 0);
   excExpFracY <= Y(33 downto 32) & Y(30 downto 0);
   swap <= '1' when excExpFracX < excExpFracY else '0';
   -- exponent difference
   eXmeY <= (X(30 downto 23)) - (Y(30 downto 23));
   eYmeX <= (Y(30 downto 23)) - (X(30 downto 23));
   expDiff <= eXmeY when swap = '0' else eYmeX;
   -- input swap so that |X|>|Y|
   newX <= X when swap = '0' else Y;
   newY <= Y when swap = '0' else X;
   -- now we decompose the inputs into their sign, exponent, fraction
   expX<= newX(30 downto 23);
   excX<= newX(33 downto 32);
   excY<= newY(33 downto 32);
   signX<= newX(31);
   signY<= newY(31);
   EffSub <= signX xor signY;
   sXsYExnXY <= signX & signY & excX & excY;
   sdExnXY <= excX & excY;
   fracY <= "000000000000000000000000" when excY="00" else ('1' & newY(22 downto 0));
   -- Exception management logic
   with sXsYExnXY  select  
   excRt <= "00" when "000000"|"010000"|"100000"|"110000",
      "01" when "000101"|"010101"|"100101"|"110101"|"000100"|"010100"|"100100"|"110100"|"000001"|"010001"|"100001"|"110001",
      "10" when "111010"|"001010"|"001000"|"011000"|"101000"|"111000"|"000010"|"010010"|"100010"|"110010"|"001001"|"011001"|"101001"|"111001"|"000110"|"010110"|"100110"|"110110", 
      "11" when others;
   signR<= '0' when (sXsYExnXY="100000" or sXsYExnXY="010000") else signX;
   shiftedOut <= '1' when (expDiff > 25) else '0';
   shiftVal <= expDiff(4 downto 0) when shiftedOut='0' else CONV_STD_LOGIC_VECTOR(26,5);
   RightShifterComponent: RightShifterSticky24_by_max_26_comb_uid4
      port map ( S => shiftVal,
                 X => fracY,
                 R => shiftedFracY,
                 Sticky => sticky);
   fracYpad <= "0" & shiftedFracY;
   EffSubVector <= (26 downto 0 => EffSub);
   fracYpadXorOp <= fracYpad xor EffSubVector;
   fracXpad <= "01" & (newX(22 downto 0)) & "00";
   cInSigAdd <= EffSub and not sticky; -- if we subtract and the sticky was one, some of the negated sticky bits would have absorbed this carry 
   fracAdder: IntAdder_27_comb_uid6
      port map ( Cin => cInSigAdd,
                 X => fracXpad,
                 Y => fracYpadXorOp,
                 R => fracAddResult);
   fracSticky<= fracAddResult & sticky; 
   LZCAndShifter: Normalizer_Z_28_28_28_comb_uid8
      port map ( X => fracSticky,
                 Count => nZerosNew,
                 R => shiftedFrac);
   extendedExpInc<= ("0" & expX) + '1';
   updatedExp <= ("0" &extendedExpInc) - ("00000" & nZerosNew);
   eqdiffsign <= '1' when nZerosNew="11111" else '0';
   expFrac<= updatedExp & shiftedFrac(26 downto 3);
   stk<= shiftedFrac(2) or shiftedFrac(1) or shiftedFrac(0);
   rnd<= shiftedFrac(3);
   lsb<= shiftedFrac(4);
   needToRound<= '1' when (rnd='1' and stk='1') or (rnd='1' and stk='0' and lsb='1')
  else '0';
   roundingAdder: IntAdder_34_comb_uid11
      port map ( Cin => needToRound,
                 X => expFrac,
                 Y => "0000000000000000000000000000000000",
                 R => RoundedExpFrac);
   -- possible update to exception bits
   upExc <= RoundedExpFrac(33 downto 32);
   fracR <= RoundedExpFrac(23 downto 1);
   expR <= RoundedExpFrac(31 downto 24);
   exExpExc <= upExc & excRt;
   with exExpExc  select  
   excRt2<= "00" when "0000"|"0100"|"1000"|"1100"|"1001"|"1101",
      "01" when "0001",
      "10" when "0010"|"0110"|"1010"|"1110"|"0101",
      "11" when others;
   excR <= "00" when (eqdiffsign='1' and EffSub='1'  and not(excRt="11")) else excRt2;
   signR2 <= '0' when (eqdiffsign='1' and EffSub='1') else signR;
   computedR <= excR & signR2 & expR & fracR;
   R <= computedR;
end architecture;

--------------------------------------------------------------------------------
--                     IntMultiplier_24x24_48_comb_uid16
-- VHDL generated for DummyFPGA @ 0MHz
-- This operator is part of the Infinite Virtual Library FloPoCoLib
-- All rights reserved 
-- Authors: Martin Kumm, Florent de Dinechin, Andreas Böttcher, Kinga Illyes, Bogdan Popa, Bogdan Pasca, 2012-
--------------------------------------------------------------------------------
-- combinatorial
-- Clock period (ns): inf
-- Target frequency (MHz): 0
-- Input signals: X Y
-- Output signals: R
--  approx. input signal timings: X: 0.000000nsY: 0.000000ns
--  approx. output signal timings: R: 0.000000ns

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
library std;
use std.textio.all;
library work;

entity IntMultiplier_24x24_48_comb_uid16 is
    port (X : in  std_logic_vector(23 downto 0);
          Y : in  std_logic_vector(23 downto 0);
          R : out  std_logic_vector(47 downto 0)   );
end entity;

architecture arch of IntMultiplier_24x24_48_comb_uid16 is
signal XX_m17 :  std_logic_vector(23 downto 0);
   -- timing of XX_m17: 0.000000ns
signal YY_m17 :  std_logic_vector(23 downto 0);
   -- timing of YY_m17: 0.000000ns
signal XX :  unsigned(-1+24 downto 0);
   -- timing of XX: 0.000000ns
signal YY :  unsigned(-1+24 downto 0);
   -- timing of YY: 0.000000ns
signal RR :  unsigned(-1+48 downto 0);
   -- timing of RR: 0.000000ns
begin
   XX_m17 <= X ;
   YY_m17 <= Y ;
   XX <= unsigned(X);
   YY <= unsigned(Y);
   RR <= XX*YY;
   R <= std_logic_vector(RR(47 downto 0));
end architecture;

--------------------------------------------------------------------------------
--                           IntAdder_33_comb_uid20
-- VHDL generated for DummyFPGA @ 0MHz
-- This operator is part of the Infinite Virtual Library FloPoCoLib
-- All rights reserved 
-- Authors: Bogdan Pasca, Florent de Dinechin (2008-2016)
--------------------------------------------------------------------------------
-- combinatorial
-- Clock period (ns): inf
-- Target frequency (MHz): 0
-- Input signals: X Y Cin
-- Output signals: R
--  approx. input signal timings: X: 2.180000nsY: 0.000000nsCin: 1.700000ns
--  approx. output signal timings: R: 3.500000ns

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
library std;
use std.textio.all;
library work;

entity IntAdder_33_comb_uid20 is
    port (X : in  std_logic_vector(32 downto 0);
          Y : in  std_logic_vector(32 downto 0);
          Cin : in  std_logic;
          R : out  std_logic_vector(32 downto 0)   );
end entity;

architecture arch of IntAdder_33_comb_uid20 is
signal Rtmp :  std_logic_vector(32 downto 0);
   -- timing of Rtmp: 3.500000ns
begin
   Rtmp <= X + Y + Cin;
   R <= Rtmp;
end architecture;

--------------------------------------------------------------------------------
--                        FPMult_8_23_uid13_comb_uid14
-- VHDL generated for DummyFPGA @ 0MHz
-- This operator is part of the Infinite Virtual Library FloPoCoLib
-- All rights reserved 
-- Authors: Bogdan Pasca, Florent de Dinechin 2008-2021
--------------------------------------------------------------------------------
-- combinatorial
-- Clock period (ns): inf
-- Target frequency (MHz): 0
-- Input signals: X Y
-- Output signals: R
--  approx. input signal timings: X: 0.000000nsY: 0.000000ns
--  approx. output signal timings: R: 3.500000ns

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
library std;
use std.textio.all;
library work;

entity FPMult_8_23_uid13_comb_uid14 is
    port (X : in  std_logic_vector(8+23+2 downto 0);
          Y : in  std_logic_vector(8+23+2 downto 0);
          R : out  std_logic_vector(8+23+2 downto 0)   );
end entity;

architecture arch of FPMult_8_23_uid13_comb_uid14 is
   component IntMultiplier_24x24_48_comb_uid16 is
      port ( X : in  std_logic_vector(23 downto 0);
             Y : in  std_logic_vector(23 downto 0);
             R : out  std_logic_vector(47 downto 0)   );
   end component;

   component IntAdder_33_comb_uid20 is
      port ( X : in  std_logic_vector(32 downto 0);
             Y : in  std_logic_vector(32 downto 0);
             Cin : in  std_logic;
             R : out  std_logic_vector(32 downto 0)   );
   end component;

signal sign :  std_logic;
   -- timing of sign: 0.050000ns
signal expX :  std_logic_vector(7 downto 0);
   -- timing of expX: 0.000000ns
signal expY :  std_logic_vector(7 downto 0);
   -- timing of expY: 0.000000ns
signal expSumPreSub :  std_logic_vector(9 downto 0);
   -- timing of expSumPreSub: 1.090000ns
signal bias :  std_logic_vector(9 downto 0);
   -- timing of bias: 0.000000ns
signal expSum :  std_logic_vector(9 downto 0);
   -- timing of expSum: 2.180000ns
signal sigX :  std_logic_vector(23 downto 0);
   -- timing of sigX: 0.000000ns
signal sigY :  std_logic_vector(23 downto 0);
   -- timing of sigY: 0.000000ns
signal sigProd :  std_logic_vector(47 downto 0);
   -- timing of sigProd: 0.000000ns
signal excSel :  std_logic_vector(3 downto 0);
   -- timing of excSel: 0.000000ns
signal exc :  std_logic_vector(1 downto 0);
   -- timing of exc: 0.050000ns
signal norm :  std_logic;
   -- timing of norm: 0.000000ns
signal expPostNorm :  std_logic_vector(9 downto 0);
   -- timing of expPostNorm: 2.180000ns
signal sigProdExt :  std_logic_vector(47 downto 0);
   -- timing of sigProdExt: 0.550000ns
signal expSig :  std_logic_vector(32 downto 0);
   -- timing of expSig: 2.180000ns
signal sticky :  std_logic;
   -- timing of sticky: 0.550000ns
signal guard :  std_logic;
   -- timing of guard: 1.150000ns
signal round :  std_logic;
   -- timing of round: 1.700000ns
signal expSigPostRound :  std_logic_vector(32 downto 0);
   -- timing of expSigPostRound: 3.500000ns
signal excPostNorm :  std_logic_vector(1 downto 0);
   -- timing of excPostNorm: 3.500000ns
signal finalExc :  std_logic_vector(1 downto 0);
   -- timing of finalExc: 3.500000ns
begin
   sign <= X(31) xor Y(31);
   expX <= X(30 downto 23);
   expY <= Y(30 downto 23);
   expSumPreSub <= ("00" & expX) + ("00" & expY);
   bias <= CONV_STD_LOGIC_VECTOR(127,10);
   expSum <= expSumPreSub - bias;
   sigX <= "1" & X(22 downto 0);
   sigY <= "1" & Y(22 downto 0);
   SignificandMultiplication: IntMultiplier_24x24_48_comb_uid16
      port map ( X => sigX,
                 Y => sigY,
                 R => sigProd);
   excSel <= X(33 downto 32) & Y(33 downto 32);
   with excSel  select  
   exc <= "00" when  "0000" | "0001" | "0100", 
          "01" when "0101",
          "10" when "0110" | "1001" | "1010" ,
          "11" when others;
   norm <= sigProd(47);
   -- exponent update
   expPostNorm <= expSum + ("000000000" & norm);
   -- significand normalization shift
   sigProdExt <= sigProd(46 downto 0) & "0" when norm='1' else
                         sigProd(45 downto 0) & "00";
   expSig <= expPostNorm & sigProdExt(47 downto 25);
   sticky <= sigProdExt(24);
   guard <= '0' when sigProdExt(23 downto 0)="000000000000000000000000" else '1';
   round <= sticky and ( (guard and not(sigProdExt(25))) or (sigProdExt(25) ))  ;
   RoundingAdder: IntAdder_33_comb_uid20
      port map ( Cin => round,
                 X => expSig,
                 Y => "000000000000000000000000000000000",
                 R => expSigPostRound);
   with expSigPostRound(32 downto 31)  select 
   excPostNorm <=  "01"  when  "00",
                               "10"             when "01", 
                               "00"             when "11"|"10",
                               "11"             when others;
   with exc  select  
   finalExc <= exc when  "11"|"10"|"00",
                       excPostNorm when others; 
   R <= finalExc & sign & expSigPostRound(30 downto 0);
end architecture;

