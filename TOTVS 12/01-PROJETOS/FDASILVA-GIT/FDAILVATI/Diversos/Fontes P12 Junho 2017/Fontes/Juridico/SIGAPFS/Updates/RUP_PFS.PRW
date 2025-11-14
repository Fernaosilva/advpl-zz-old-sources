#INCLUDE "PROTHEUS.CH"
#INCLUDE "RUP_PFS.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} RUP_PFS
Função para compatibilização do release incremental.
Esta função é relativa ao módulo pré-faturamento de Serviços (PFS).

@param  cVersion   - Versão do Protheus
@param  cMode      - Modo de execução. 1=Por grupo de empresas / 2=Por grupo de empresas + filial (filial completa)
@param  cRelStart  - Release de partida  Ex: 002
@param  cRelFinish - Release de chegada Ex: 005
@param  cLocaliz   - Localização (país). Ex: BRA

@Author Cristina Cintra
@since 15/04/2015
@version P12
*/
//-------------------------------------------------------------------

Function RUP_PFS(cVersion, cMode, cRelStart, cRelFinish, cLocaliz)
Local aSX3     := {}
Local aSX3Old  := {}
Local aSX3Estr := {"X3_ARQUIVO", "X3_CAMPO", "X3_ORDEM"}

Local aSX9     := {}
Local aSX9Estr := {"X9_DOM","X9_IDENT","X9_CDOM","X9_EXPDOM","X9_EXPCDOM","X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE","X9_VINFIL","X9_CHVFOR", "lApaga" }

Local aSX7     := {}
Local aSX7Estr := {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI", "lApaga" }

//-------------------------------------------------------------------
//Atualizações necessárias para o release V12.1.5
//-------------------------------------------------------------------
If cRelStart >= "004" .And. cRelFinish <= "006"

	//-------------------------------------------------------------------
	//Atualização de Ordem da NX5
	//-------------------------------------------------------------------
	Aadd(aSX3, {"NX5", "NX5_DSPFIX" , "35"} )
	Aadd(aSX3, {"NX5", "NX5_CPREFT" , "36"} )
	Aadd(aSX3, {"NX5", "NX5_CFIXO"  , "37"} )
	Aadd(aSX3, {"NX5", "NX5_CFATAD" , "38"} )
	Aadd(aSX3, {"NX5", "NX5_DREFIH" , "39"} )
	Aadd(aSX3, {"NX5", "NX5_DREFFH" , "40"} )
	Aadd(aSX3, {"NX5", "NX5_DREFID" , "41"} )
	Aadd(aSX3, {"NX5", "NX5_DREFFD" , "42"} )
	Aadd(aSX3, {"NX5", "NX5_DREFIT" , "43"} )
	Aadd(aSX3, {"NX5", "NX5_DREFFT" , "44"} )
	Aadd(aSX3, {"NX5", "NX5_TEXFAT" , "45"} )
	Aadd(aSX3, {"NX5", "NX5_QVIAC"  , "46"} )
	Aadd(aSX3, {"NX5", "NX5_QVIAB"  , "47"} )
	Aadd(aSX3, {"NX5", "NX5_QVIAR"  , "48"} )
	Aadd(aSX3, {"NX5", "NX5_CODUSR" , "49"} )
	Aadd(aSX3, {"NX5", "NX5_CEXITO" , "50"} )
	Aadd(aSX3, {"NX5", "NX5_EXITO"  , "51"} )

	//Atualiza o dicionario de dados
	AtuSX3(aSX3, aSX3Estr, aSX3Old)

	//-------------------------------------------------------------------
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_USADO", "X3_RESERV"}

	//-------------------------------------------------------------------
	//Atualização do campo NUR_QTDCOR e NUR_HRCOR para não usado
	//-------------------------------------------------------------------
	Aadd(aSX3, {"NUR", "NUR_QTDCOR",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) , Chr(254) + Chr(192)} )
	Aadd(aSX3, {"NUR", "NUR_HRCOR" ,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) , Chr(254) + Chr(192)} )

	//Atualiza o dicionario de dados
	AtuSX3(aSX3, aSX3Estr, aSX3Old)

	//-------------------------------------------------------------------
	//Atualização do campo NUR_QTDCOR e NUR_HRCOR para não usado
	//-------------------------------------------------------------------
	Aadd(aSX3, {"NX0", "NX0_PERFAT",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) , Chr(254) + Chr(192)} )

	//Atualiza o dicionario de dados
	AtuSX3(aSX3, aSX3Estr, aSX3Old)

	//-------------------------------------------------------------------
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_ORDEM"}
   //-------------------------------------------------------------------
   //Atualização de Ordem da NX0
   //-------------------------------------------------------------------
   Aadd(aSX3, {"NX0", "NX0_COD"   ,"02"} )
   Aadd(aSX3, {"NX0", "NX0_SITUAC","03"} )
   Aadd(aSX3, {"NX0", "NX0_DSITUA","04"} )
   Aadd(aSX3, {"NX0", "NX0_DTEMI" ,"05"} )
   Aadd(aSX3, {"NX0", "NX0_DMAXEM","06"} )
   Aadd(aSX3, {"NX0", "NX0_CMOEDA","07"} )
   Aadd(aSX3, {"NX0", "NX0_DMOEDA","08"} )
   Aadd(aSX3, {"NX0", "NX0_VLFATH","09"} )
   Aadd(aSX3, {"NX0", "NX0_VLFATD","10"} )
   Aadd(aSX3, {"NX0", "NX0_ALTPER","13"} )
   Aadd(aSX3, {"NX0", "NX0_VTS"   ,"14"} )
   Aadd(aSX3, {"NX0", "NX0_VTSANT","15"} )
   Aadd(aSX3, {"NX0", "NX0_TPDESC","16"} )
   Aadd(aSX3, {"NX0", "NX0_DESCH" ,"17"} )
   Aadd(aSX3, {"NX0", "NX0_PDESCH","18"} )
   Aadd(aSX3, {"NX0", "NX0_VDESCT","19"} )
   Aadd(aSX3, {"NX0", "NX0_DESCON","20"} )
   Aadd(aSX3, {"NX0", "NX0_TPACRE","21"} )
   Aadd(aSX3, {"NX0", "NX0_ACRESH","22"} )
   Aadd(aSX3, {"NX0", "NX0_PACREH","23"} )
   Aadd(aSX3, {"NX0", "NX0_CESCR" ,"24"} )
   Aadd(aSX3, {"NX0", "NX0_DESCR" ,"25"} )
   Aadd(aSX3, {"NX0", "NX0_CCONTR","26"} )
   Aadd(aSX3, {"NX0", "NX0_DCONTR","27"} )
   Aadd(aSX3, {"NX0", "NX0_CJCONT","28"} )
   Aadd(aSX3, {"NX0", "NX0_CTPHON","29"} )
   Aadd(aSX3, {"NX0", "NX0_DTPHON","30"} )
   Aadd(aSX3, {"NX0", "NX0_SIGLA" ,"31"} )
   Aadd(aSX3, {"NX0", "NX0_CPART" ,"32"} )
   Aadd(aSX3, {"NX0", "NX0_DPART" ,"33"} )
   Aadd(aSX3, {"NX0", "NX0_TS"    ,"34"} )
   Aadd(aSX3, {"NX0", "NX0_DESP"  ,"35"} )
   Aadd(aSX3, {"NX0", "NX0_LANTAB","36"} )
   Aadd(aSX3, {"NX0", "NX0_FIXO"  ,"37"} )
   Aadd(aSX3, {"NX0", "NX0_FATADC","38"} )
   Aadd(aSX3, {"NX0", "NX0_CODEXI","39"} )
   Aadd(aSX3, {"NX0", "NX0_DINITS","40"} )
   Aadd(aSX3, {"NX0", "NX0_DFIMTS","41"} )
   Aadd(aSX3, {"NX0", "NX0_DINIDP","42"} )
   Aadd(aSX3, {"NX0", "NX0_DFIMDP","43"} )
   Aadd(aSX3, {"NX0", "NX0_DINITB","44"} )
   Aadd(aSX3, {"NX0", "NX0_DFIMTB","45"} )
   Aadd(aSX3, {"NX0", "NX0_DFIMFX","46"} )
   Aadd(aSX3, {"NX0", "NX0_DINIFX","47"} )
   Aadd(aSX3, {"NX0", "NX0_CFTADC","48"} )
   Aadd(aSX3, {"NX0", "NX0_CPAREX","49"} )
   Aadd(aSX3, {"NX0", "NX0_CGRUPO","50"} )
   Aadd(aSX3, {"NX0", "NX0_DGRUPO","51"} )
   Aadd(aSX3, {"NX0", "NX0_CCLIEN","52"} )
   Aadd(aSX3, {"NX0", "NX0_CLOJA" ,"53"} )
   Aadd(aSX3, {"NX0", "NX0_DCLIEN","54"} )
   Aadd(aSX3, {"NX0", "NX0_CCONTA","55"} )
   Aadd(aSX3, {"NX0", "NX0_DCONTA","56"} )
   Aadd(aSX3, {"NX0", "NX0_SITCB" ,"57"} )
   Aadd(aSX3, {"NX0", "NX0_DSITCB","58"} )
   Aadd(aSX3, {"NX0", "NX0_DTINC" ,"59"} )
   Aadd(aSX3, {"NX0", "NX0_REVIS" ,"60"} )
   Aadd(aSX3, {"NX0", "NX0_DTLIB" ,"61"} )
   Aadd(aSX3, {"NX0", "NX0_TPEMI" ,"62"} )
   Aadd(aSX3, {"NX0", "NX0_OBSFAT","63"} )
   Aadd(aSX3, {"NX0", "NX0_OBSREV","64"} )
   Aadd(aSX3, {"NX0", "NX0_OBSRED","65"} )
   Aadd(aSX3, {"NX0", "NX0_CODUSR","66"} )
   Aadd(aSX3, {"NX0", "NX0_USUEMI","67"} )
   Aadd(aSX3, {"NX0", "NX0_DUSUEM","68"} )
   Aadd(aSX3, {"NX0", "NX0_DTALT" ,"69"} )
   Aadd(aSX3, {"NX0", "NX0_USRALT","70"} )
   Aadd(aSX3, {"NX0", "NX0_DUSRAL","71"} )
   Aadd(aSX3, {"NX0", "NX0_USRCAN","72"} )
   Aadd(aSX3, {"NX0", "NX0_DUSRCA","73"} )
   Aadd(aSX3, {"NX0", "NX0_ESCOLD","74"} )
   Aadd(aSX3, {"NX0", "NX0_FATOLD","75"} )
   Aadd(aSX3, {"NX0", "NX0_VLRHFA","76"} )
   Aadd(aSX3, {"NX0", "NX0_VLRDFA","77"} )
   Aadd(aSX3, {"NX0", "NX0_CIDIO" ,"78"} )
   Aadd(aSX3, {"NX0", "NX0_DIDIO" ,"79"} )
   Aadd(aSX3, {"NX0", "NX0_PERFAT","80"} )
   Aadd(aSX3, {"NX0", "NX0_OK"    ,"81"} )

   Aadd(aSX3, {"NX0", "NX0_VLFATF","11"} )
   Aadd(aSX3, {"NX0", "NX0_VLFATT","12"} )

   //-------------------------------------------------------------------
   //Atualização de Ordem da NX8
   //-------------------------------------------------------------------
   Aadd(aSX3, {"NX8", "NX8_TKRET" ,"02"} )
   Aadd(aSX3, {"NX8", "NX8_CPREFT","03"} )
   Aadd(aSX3, {"NX8", "NX8_CCLIEN","04"} )
   Aadd(aSX3, {"NX8", "NX8_CLOJA" ,"05"} )
   Aadd(aSX3, {"NX8", "NX8_DCLIEN","06"} )
   Aadd(aSX3, {"NX8", "NX8_CCONTR","07"} )
   Aadd(aSX3, {"NX8", "NX8_DCONTR","08"} )
   Aadd(aSX3, {"NX8", "NX8_CJCONT","09"} )
   Aadd(aSX3, {"NX8", "NX8_DJCONT","10"} )
   Aadd(aSX3, {"NX8", "NX8_VHON"  ,"11"} )
   Aadd(aSX3, {"NX8", "NX8_VDESP" ,"12"} )
   Aadd(aSX3, {"NX8", "NX8_VTAB"  ,"13"} )
   Aadd(aSX3, {"NX8", "NX8_VFIXO" ,"14"} )
   Aadd(aSX3, {"NX8", "NX8_VTS"   ,"15"} )
   Aadd(aSX3, {"NX8", "NX8_VTSVIN","16"} )
   Aadd(aSX3, {"NX8", "NX8_VTSTAB","17"} )
   Aadd(aSX3, {"NX8", "NX8_VTSANT","18"} )
   Aadd(aSX3, {"NX8", "NX8_VLDESC","19"} )
   Aadd(aSX3, {"NX8", "NX8_VDESCO","20"} )
   Aadd(aSX3, {"NX8", "NX8_VDESCT","21"} )
   Aadd(aSX3, {"NX8", "NX8_VLTSLM","22"} )
   Aadd(aSX3, {"NX8", "NX8_VLLTLM","23"} )
   Aadd(aSX3, {"NX8", "NX8_VLFXLM","24"} )
   Aadd(aSX3, {"NX8", "NX8_VLFALM","25"} )
   Aadd(aSX3, {"NX8", "NX8_VUTFAT","26"} )
   Aadd(aSX3, {"NX8", "NX8_VSLDPX","27"} )
   Aadd(aSX3, {"NX8", "NX8_VEXLIM","28"} )
   Aadd(aSX3, {"NX8", "NX8_VEXFX" ,"29"} )
   Aadd(aSX3, {"NX8", "NX8_VEXHR" ,"30"} )
   Aadd(aSX3, {"NX8", "NX8_VFXFAT","31"} )
   Aadd(aSX3, {"NX8", "NX8_TS"    ,"32"} )
   Aadd(aSX3, {"NX8", "NX8_DESP"  ,"33"} )
   Aadd(aSX3, {"NX8", "NX8_LANTAB","34"} )
   Aadd(aSX3, {"NX8", "NX8_FIXO"  ,"35"} )
   Aadd(aSX3, {"NX8", "NX8_FATADC","36"} )
   Aadd(aSX3, {"NX8", "NX8_CODEXI","37"} )
   Aadd(aSX3, {"NX8", "NX8_CPARFX","38"} )
   Aadd(aSX3, {"NX8", "NX8_CFTADC","39"} )
   Aadd(aSX3, {"NX8", "NX8_CMOETH","40"} )
   Aadd(aSX3, {"NX8", "NX8_DMOETH","41"} )
   Aadd(aSX3, {"NX8", "NX8_TSREV" ,"42"} )
   Aadd(aSX3, {"NX8", "NX8_DSPREV","43"} )
   Aadd(aSX3, {"NX8", "NX8_TABREV","44"} )
   Aadd(aSX3, {"NX8", "NX8_SIGLA" ,"45"} )
   Aadd(aSX3, {"NX8", "NX8_CPART" ,"46"} )
   Aadd(aSX3, {"NX8", "NX8_DPART" ,"47"} )
   Aadd(aSX3, {"NX8", "NX8_TPCOBH","48"} )
   Aadd(aSX3, {"NX8", "NX8_TPCOBF","49"} )
   Aadd(aSX3, {"NX8", "NX8_TPNCOB","50"} )

   //-------------------------------------------------------------------
   //Atualização de Ordem da NX2
   //-------------------------------------------------------------------
   Aadd(aSX3, {"NX2", "NX2_TKRET" ,"02"} )
   Aadd(aSX3, {"NX2", "NX2_CPREFT","03"} )
   Aadd(aSX3, {"NX2", "NX2_SIGLA" ,"04"} )
   Aadd(aSX3, {"NX2", "NX2_CPART" ,"05"} )
   Aadd(aSX3, {"NX2", "NX2_DPART" ,"06"} )
   Aadd(aSX3, {"NX2", "NX2_CCATEG","07"} )
   Aadd(aSX3, {"NX2", "NX2_DCATEG","08"} )
   Aadd(aSX3, {"NX2", "NX2_UTCLI" ,"09"} )
   Aadd(aSX3, {"NX2", "NX2_HRCLI" ,"10"} )
   Aadd(aSX3, {"NX2", "NX2_HFCLI" ,"11"} )
   Aadd(aSX3, {"NX2", "NX2_UTLANC","12"} )
   Aadd(aSX3, {"NX2", "NX2_HRLANC","13"} )
   Aadd(aSX3, {"NX2", "NX2_HFLANC","14"} )
   Aadd(aSX3, {"NX2", "NX2_UTR"   ,"15"} )
   Aadd(aSX3, {"NX2", "NX2_HORAR" ,"16"} )
   Aadd(aSX3, {"NX2", "NX2_TEMPOR","17"} )
   Aadd(aSX3, {"NX2", "NX2_VALORH","18"} )
   Aadd(aSX3, {"NX2", "NX2_CMOTBH","19"} )
   Aadd(aSX3, {"NX2", "NX2_DMOTBH","20"} )
   Aadd(aSX3, {"NX2", "NX2_VLHTBH","21"} )
   Aadd(aSX3, {"NX2", "NX2_VALOR1","22"} )
   Aadd(aSX3, {"NX2", "NX2_CLTAB" ,"23"} )
   Aadd(aSX3, {"NX2", "NX2_CMOPRE","24"} )
   Aadd(aSX3, {"NX2", "NX2_DMOPRE","25"} )
   Aadd(aSX3, {"NX2", "NX2_CCLIEN","26"} )
   Aadd(aSX3, {"NX2", "NX2_CLOJA" ,"27"} )
   Aadd(aSX3, {"NX2", "NX2_DCLIEN","28"} )
   Aadd(aSX3, {"NX2", "NX2_CCONTR","29"} )
   Aadd(aSX3, {"NX2", "NX2_DCONTR","30"} )
   Aadd(aSX3, {"NX2", "NX2_CCASO" ,"31"} )
   Aadd(aSX3, {"NX2", "NX2_DCASO" ,"32"} )
   Aadd(aSX3, {"NX2", "NX2_CODSEQ","33"} )

   //-------------------------------------------------------------------
   //Atualização de Ordem da NX1
   //-------------------------------------------------------------------
   Aadd(aSX3, {"NX1", "NX1_TKRET" ,"02"} )
   Aadd(aSX3, {"NX1", "NX1_CPREFT","03"} )
   Aadd(aSX3, {"NX1", "NX1_CCLIEN","04"} )
   Aadd(aSX3, {"NX1", "NX1_CLOJA" ,"05"} )
   Aadd(aSX3, {"NX1", "NX1_DCLIEN","06"} )
   Aadd(aSX3, {"NX1", "NX1_CCASO" ,"07"} )
   Aadd(aSX3, {"NX1", "NX1_DCASO" ,"08"} )
   Aadd(aSX3, {"NX1", "NX1_VHON"  ,"09"} )
   Aadd(aSX3, {"NX1", "NX1_VDESP" ,"10"} )
   Aadd(aSX3, {"NX1", "NX1_VTAB"  ,"11"} )
   Aadd(aSX3, {"NX1", "NX1_VFIXO" ,"12"} )
   Aadd(aSX3, {"NX1", "NX1_VTS"   ,"13"} )
   Aadd(aSX3, {"NX1", "NX1_VTSVIN","14"} )
   Aadd(aSX3, {"NX1", "NX1_VTSTAB","15"} )
   Aadd(aSX3, {"NX1", "NX1_VTSANT","16"} )
   Aadd(aSX3, {"NX1", "NX1_VEXLIM","17"} )
   Aadd(aSX3, {"NX1", "NX1_VUTFAT","18"} )
   Aadd(aSX3, {"NX1", "NX1_VSLDPX","19"} )
   Aadd(aSX3, {"NX1", "NX1_VFXFAT","20"} )
   Aadd(aSX3, {"NX1", "NX1_REDAC" ,"21"} )
   Aadd(aSX3, {"NX1", "NX1_VLDESC","22"} )
   Aadd(aSX3, {"NX1", "NX1_PCDESC","23"} )
   Aadd(aSX3, {"NX1", "NX1_VDESCO","24"} )
   Aadd(aSX3, {"NX1", "NX1_VDESCT","25"} )
   Aadd(aSX3, {"NX1", "NX1_PDESCH","26"} )
   Aadd(aSX3, {"NX1", "NX1_CMOETH","27"} )
   Aadd(aSX3, {"NX1", "NX1_DMOETH","28"} )
   Aadd(aSX3, {"NX1", "NX1_TS"    ,"29"} )
   Aadd(aSX3, {"NX1", "NX1_DESP"  ,"30"} )
   Aadd(aSX3, {"NX1", "NX1_LANTAB","31"} )
   Aadd(aSX3, {"NX1", "NX1_CODEXI","32"} )
   Aadd(aSX3, {"NX1", "NX1_CCONTR","33"} )
   Aadd(aSX3, {"NX1", "NX1_DCONTR","34"} )
   Aadd(aSX3, {"NX1", "NX1_CJCONT","35"} )
   Aadd(aSX3, {"NX1", "NX1_DJCONT","36"} )
   Aadd(aSX3, {"NX1", "NX1_TSREV" ,"37"} )
   Aadd(aSX3, {"NX1", "NX1_DSPREV","38"} )
   Aadd(aSX3, {"NX1", "NX1_TABREV","39"} )
   Aadd(aSX3, {"NX1", "NX1_SIGLA" ,"40"} )
   Aadd(aSX3, {"NX1", "NX1_CPART" ,"41"} )
   Aadd(aSX3, {"NX1", "NX1_DPART" ,"42"} )
   Aadd(aSX3, {"NX1", "NX1_DTPREL","43"} )
   Aadd(aSX3, {"NX1", "NX1_CTPREL","44"} )
   Aadd(aSX3, {"NX1", "NX1_CPAREX","45"} )
   Aadd(aSX3, {"NX1", "NX1_VEXITO","46"} )

   //Atualiza o dicionario de dados
	AtuSX3(aSX3, aSX3Estr, aSX3Old)

	//-------------------------------------------------------------------
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_USADO", "X3_RESERV"}

	//-------------------------------------------------------------------
	//Atualização do campo NX0_VLFATF e NX0_VLFATT para não Obrigatorio
	//-------------------------------------------------------------------
	Aadd(aSX3, {"NX0", "NX0_VLFATF", Char(128)+Char(128)+Char(128)+Char(128)+Char(128)+Char(128)+Char(128)+Char(128)+Char(128)+Char(128)+Char(128)+Char(128)+Char(128)+Char(128)+Char(160), Char(158)+Char(128) } )
	Aadd(aSX3, {"NX0", "NX0_VLFATT", Char(128)+Char(128)+Char(128)+Char(128)+Char(128)+Char(128)+Char(128)+Char(128)+Char(128)+Char(128)+Char(128)+Char(128)+Char(128)+Char(128)+Char(160), Char(158)+Char(128) } )

	//Atualiza o dicionario de dados
	AtuSX3(aSX3, aSX3Estr, aSX3Old)

EndIf
	
//-------------------------------------------------------------------
//Atualizações necessárias para o release V12.1.7
//-------------------------------------------------------------------
If cRelStart >= "005" .And. cRelFinish <= "007"

	//-------------------------------------------------------------------
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_USADO", "X3_RESERV"}

	//----------------------------------------------------------------------------------------------------------------------------
	//Atualização dos campos de Sigla e Cód Part do SIGAPFS para padronização de validação
	//----------------------------------------------------------------------------------------------------------------------------
	Aadd(aSX3, {"NR6", "NR6_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NR6", "NR6_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(158) + Chr(128)} )
	Aadd(aSX3, {"NR6", "NR6_DPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(158) + Chr(192)} )
	Aadd(aSX3, {"NSD", "NSD_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NSD", "NSD_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(150) + Chr(128)} )
	Aadd(aSX3, {"NT0", "NT0_SIGLA1", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(134) + Chr(128)} )
	Aadd(aSX3, {"NT0", "NT0_CPART1", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(158) + Chr(128)} )
	Aadd(aSX3, {"NTL", "NTL_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NTL", "NTL_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(150) + Chr(128)} )
	Aadd(aSX3, {"NTO", "NTO_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NTO", "NTO_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(150) + Chr(128)} )
	Aadd(aSX3, {"NTO", "NTO_SIGLA2", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NTO", "NTO_CPART2", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(150) + Chr(128)} )
	Aadd(aSX3, {"NTT", "NTT_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NTT", "NTT_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(150) + Chr(128)} )
	Aadd(aSX3, {"NU9", "NU9_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NU9", "NU9_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(150) + Chr(128)} )
	Aadd(aSX3, {"NUD", "NUD_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NUD", "NUD_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(150) + Chr(128)} )
	Aadd(aSX3, {"NUE", "NUE_SIGLA1", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(134) + Chr(128)} )
	Aadd(aSX3, {"NUE", "NUE_CPART1", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(158) + Chr(128)} )
	Aadd(aSX3, {"NUE", "NUE_SIGLA2", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(134) + Chr(128)} )
	Aadd(aSX3, {"NUE", "NUE_CPART2", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(158) + Chr(128)} )
	Aadd(aSX3, {"NUH", "NUH_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(134) + Chr(128)} )
	Aadd(aSX3, {"NUH", "NUH_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(150) + Chr(128)} )
	Aadd(aSX3, {"NUK", "NUK_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NUK", "NUK_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(150) + Chr(128)} )
	Aadd(aSX3, {"NUT", "NUT_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NUT", "NUT_CPART1", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(158) + Chr(128)} )
	Aadd(aSX3, {"NV0", "NV0_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NV0", "NV0_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(150) + Chr(128)} )
	Aadd(aSX3, {"NV2", "NV2_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NV2", "NV2_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(150) + Chr(128)} )
	Aadd(aSX3, {"NV4", "NV4_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NV4", "NV4_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NVE", "NVE_SIGLA1", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(134) + Chr(128)} )
	Aadd(aSX3, {"NVE", "NVE_CPART1", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(150) + Chr(128)} )
	Aadd(aSX3, {"NVE", "NVE_SIGLA2", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(134) + Chr(128)} )
	Aadd(aSX3, {"NVE", "NVE_CPART2", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(150) + Chr(128)} )
	Aadd(aSX3, {"NVE", "NVE_SIGLA3", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(134) + Chr(128)} )
	Aadd(aSX3, {"NVE", "NVE_CPART3", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(150) + Chr(128)} )
	Aadd(aSX3, {"NVE", "NVE_SIGLA4", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(134) + Chr(128)} )
	Aadd(aSX3, {"NVE", "NVE_CPART4", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(150) + Chr(128)} )
	Aadd(aSX3, {"NVE", "NVE_SGLREV", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NVE", "NVE_CPARTR", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(158) + Chr(128)} )
	Aadd(aSX3, {"NVF", "NVF_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(192)} )
	Aadd(aSX3, {"NVF", "NVF_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(150) + Chr(192)} )
	Aadd(aSX3, {"NVV", "NVV_SIGLA1", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NVV", "NVV_CPART1", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(158) + Chr(128)} )
	Aadd(aSX3, {"NVY", "NVY_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NVY", "NVY_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(158) + Chr(128)} )
	Aadd(aSX3, {"NW0", "NW0_SIGLA2", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NW0", "NW0_CPART2", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(158) + Chr(128)} )
	Aadd(aSX3, {"NW0", "NW0_SIGLA1", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NW0", "NW0_CPART1", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NW2", "NW2_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(134) + Chr(128)} )
	Aadd(aSX3, {"NW2", "NW2_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(134) + Chr(128)} )
	Aadd(aSX3, {"NW4", "NW4_SIGLA1", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(246) + Chr(128)} )
	Aadd(aSX3, {"NW4", "NW4_DPART1", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(246) + Chr(128)} )
	Aadd(aSX3, {"NWM", "NWM_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NWM", "NWM_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NWM", "NWM_SIGLA2", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NWM", "NWM_ALTPAR", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NWN", "NWN_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(158) + Chr(128)} )
	Aadd(aSX3, {"NWN", "NWN_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NX0", "NX0_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(134) + Chr(192)} )
	Aadd(aSX3, {"NX0", "NX0_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(158) + Chr(192)} )
	Aadd(aSX3, {"NX1", "NX1_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(134) + Chr(128)} )
	Aadd(aSX3, {"NX1", "NX1_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(158) + Chr(128)} )
	Aadd(aSX3, {"NX2", "NX2_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(134) + Chr(128)} )
	Aadd(aSX3, {"NX2", "NX2_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(159) + Chr(128)} )
	Aadd(aSX3, {"NX4", "NX4_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NX4", "NX4_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(158) + Chr(128)} )
	Aadd(aSX3, {"NXA", "NXA_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(134) + Chr(192)} )
	Aadd(aSX3, {"NXD", "NXD_SIGLA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(132) + Chr(128)} )
	Aadd(aSX3, {"NXD", "NXD_CPART", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , Chr(159) + Chr(128)} )

	//Atualiza o dicionario de dados
	AtuSX3(aSX3, aSX3Estr, aSX3Old)

	//Força a recriação do índice 01 da tabela NRL no banco de dados, pois sofreu alteração na chave
	TcInternal( 60, RetSqlName( "NRL" ) + "|" + RetSqlName( "NRL" ) + "1" )

	//Chamado TULZSY
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_RELACAO", "X3_INIBRW"}
	Aadd(aSX3, {"NW2", "NW2_SIGLA", "IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NW2->NW2_CPART,'RD0_SIGLA'),'')" , "POSICIONE('RD0',1,XFILIAL('RD0')+NW2->NW2_CPART,'RD0_SIGLA')"  } )
	AtuSX3(aSX3, aSX3Estr, aSX3Old)

	//-------------------------------------------------------------------
    // ER_PCREQ-9651-Alteração de tipo de relatório pela tela de emissão de pré-fatura
	//-------------------------------------------------------------------
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_ORDEM"}

	//-------------------------------------------------------------------
	//Atualização de Ordem da NX0
	//-------------------------------------------------------------------
	Aadd(aSX3, {"NX0", "NX0_RELPRE" , "80"} )
	Aadd(aSX3, {"NX0", "NX0_DRELPR" , "81"} )
	Aadd(aSX3, {"NX0", "NX0_PERFAT" , "82"} )
	Aadd(aSX3, {"NX0", "NX0_OK"     , "83"} )

	//-------------------------------------------------------------------
	//Atualização de Ordem da NW2
	//-------------------------------------------------------------------
	Aadd(aSX3, {"NW2", "NW2_RELPRE" , "38"} )
	Aadd(aSX3, {"NW2", "NW2_DRELPR" , "39"} )
	Aadd(aSX3, {"NW2", "NW2_CPART"  , "40"} )
	Aadd(aSX3, {"NW2", "NW2_DPART"  , "41"} )
	Aadd(aSX3, {"NW2", "NW2_DISCAS" , "42"} )
	Aadd(aSX3, {"NW2", "NW2_TITFAT" , "43"} )

	//-------------------------------------------------------------------
	//Atualização de Ordem da NT0
	//-------------------------------------------------------------------
	Aadd(aSX3, {"NT0",	"NT0_RELPRE", "12"} )
	Aadd(aSX3, {"NT0",	"NT0_DRELPR", "13"} )
	Aadd(aSX3, {"NT0",	"NT0_CMOE"  , "14"} )
	Aadd(aSX3, {"NT0",	"NT0_DMOE"	, "15"} )
	Aadd(aSX3, {"NT0",	"NT0_CESCR"	, "16"} )
	Aadd(aSX3, {"NT0",	"NT0_DESCR"	, "17"} )
	Aadd(aSX3, {"NT0",	"NT0_CRELAT", "18"} )
	Aadd(aSX3, {"NT0",	"NT0_DIDIO"	, "19"} )
	Aadd(aSX3, {"NT0",	"NT0_DRELAT", "20"} )
	Aadd(aSX3, {"NT0",	"NT0_CIDIO"	, "21"} )
	Aadd(aSX3, {"NT0",	"NT0_DTINC"	, "22"} )
	Aadd(aSX3, {"NT0",	"NT0_USRINC", "23"} )
	Aadd(aSX3, {"NT0",	"NT0_CTPHON", "24"} )
	Aadd(aSX3, {"NT0",	"NT0_DTPHON", "25"} )
	Aadd(aSX3, {"NT0",	"NT0_DESPES", "26"} )
	Aadd(aSX3, {"NT0",	"NT0_SERTAB", "27"} )
	Aadd(aSX3, {"NT0",	"NT0_ENCH"	, "28"} )
	Aadd(aSX3, {"NT0",	"NT0_ENCD"	, "29"} )
	Aadd(aSX3, {"NT0",	"NT0_ENCT"	, "30"} )
	Aadd(aSX3, {"NT0",	"NT0_CONTR"	, "31"} )
	Aadd(aSX3, {"NT0",	"NT0_SIT"	, "32"} )
	Aadd(aSX3, {"NT0",	"NT0_REV"	, "33"} )
	Aadd(aSX3, {"NT0",	"NT0_CMOELI", "34"} )
	Aadd(aSX3, {"NT0",	"NT0_DMOELI", "35"} )
	Aadd(aSX3, {"NT0",	"NT0_VLRLI"	, "36"} )
	Aadd(aSX3, {"NT0",	"NT0_SALDOI", "37"} )
	Aadd(aSX3, {"NT0",	"NT0_DISPON", "38"} )
	Aadd(aSX3, {"NT0",	"NT0_VLRLIF", "39"} )
	Aadd(aSX3, {"NT0",	"NT0_DTBASE", "40"} )
	Aadd(aSX3, {"NT0",	"NT0_CMOEF"	, "41"} )
	Aadd(aSX3, {"NT0",	"NT0_DMOEF"	, "42"} )
	Aadd(aSX3, {"NT0",	"NT0_VLRBAS", "43"} )
	Aadd(aSX3, {"NT0",	"NT0_PERFIX", "44"} )
	Aadd(aSX3, {"NT0",	"NT0_PEREX"	, "45"} )
	Aadd(aSX3, {"NT0",	"NT0_TPCEXC", "46"} )
	Aadd(aSX3, {"NT0",	"NT0_LIMEXH", "47"} )
	Aadd(aSX3, {"NT0",	"NT0_PERCD"	, "48"} )
	Aadd(aSX3, {"NT0",	"NT0_PARFIX", "49"} )
	Aadd(aSX3, {"NT0",	"NT0_FINAJU", "50"} )
	Aadd(aSX3, {"NT0",	"NT0_FIXEXC", "51"} )
	Aadd(aSX3, {"NT0",	"NT0_TPFX"	, "52"} )
	Aadd(aSX3, {"NT0",	"NT0_CALFX"	, "53"} )
	Aadd(aSX3, {"NT0",	"NT0_FXENCM", "54"} )
	Aadd(aSX3, {"NT0",	"NT0_FXABM"	, "55"} )
	Aadd(aSX3, {"NT0",	"NT0_TPERCD", "56"} )
	Aadd(aSX3, {"NT0",	"NT0_COPFAT", "57"} )
	Aadd(aSX3, {"NT0",	"NT0_DESPAD", "58"} )
	Aadd(aSX3, {"NT0",	"NT0_QTPARC", "59"} )
	Aadd(aSX3, {"NT0",	"NT0_DTREFI", "60"} )
	Aadd(aSX3, {"NT0",	"NT0_DTREFF", "61"} )
	Aadd(aSX3, {"NT0",	"NT0_DTVENC", "62"} )
	Aadd(aSX3, {"NT0",	"NT0_DIAEMI", "63"} )
	Aadd(aSX3, {"NT0",	"NT0_DISCAS", "64"} )
	Aadd(aSX3, {"NT0",	"NT0_TITFAT", "65"} )
	Aadd(aSX3, {"NT0",	"NT0_DTENC"	, "66"} )
	Aadd(aSX3, {"NT0",	"NT0_ATIVO"	, "67"} )
	Aadd(aSX3, {"NT0",	"NT0_TPVDIV", "68"} )
	Aadd(aSX3, {"NT0",	"NT0_VALDIV", "69"} )
	Aadd(aSX3, {"NT0",	"NT0_TPCORR", "70"} )
	Aadd(aSX3, {"NT0",	"NT0_PERCOR", "71"} )
	Aadd(aSX3, {"NT0",	"NT0_CINDIC", "72"} )
	Aadd(aSX3, {"NT0",	"NT0_DINDIC", "73"} )
	Aadd(aSX3, {"NT0",	"NT0_OBS"	, "74"} )
	Aadd(aSX3, {"NT0",	"NT0_PARCE"	, "75"} )
	Aadd(aSX3, {"NT0",	"NT0_DECPAR", "76"} )
	Aadd(aSX3, {"NT0",	"NT0_DESPAR", "77"} )
	Aadd(aSX3, {"NT0",	"NT0_CFXCVL", "78"} )
	Aadd(aSX3, {"NT0",	"NT0_CTBCVL", "79"} )
	Aadd(aSX3, {"NT0",	"NT0_CTIPOF", "80"} )
	Aadd(aSX3, {"NT0",	"NT0_DTIPOF", "81"} )
	Aadd(aSX3, {"NT0",	"NT0_CFACVL", "82"} )
	Aadd(aSX3, {"NT0",	"NT0_CEXCVL", "83"} )

	//Atualiza o dicionario de dados
	AtuSX3(aSX3, aSX3Estr, aSX3Old)

	//Chamado TVIFTC
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_WHEN"}
	Aadd(aSX3, {"NV4", "NV4_CMOEH", "FwFldGet('NV4_SITUAC') == '1'.AND.JA027VLCLC('NV4_CMOEH')" } )
	Aadd(aSX3, {"NV4", "NV4_CMOED", "FwFldGet('NV4_SITUAC') == '1'.AND.JA027VLCLC('NV4_CMOED')" } )
	Aadd(aSX3, {"NV4", "NV4_FINANC", "FwFldGet('NV4_SITUAC') == '1'.AND.J027CPW()" } )
	AtuSX3(aSX3, aSX3Estr, aSX3Old)

	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_RESERV"}
	Aadd(aSX3, {"NW4", "NW4_PRECNF", Chr(158) + Chr(65)} )
	Aadd(aSX3, {"NW4", "NW4_CFATUR", Chr(158) + Chr(65)} )
	Aadd(aSX3, {"NW4", "NW4_CESCR", Chr(158) + Chr(65)} )
	Aadd(aSX3, {"NW4", "NW4_CWO", Chr(158) + Chr(65)} )
	AtuSX3(aSX3, aSX3Estr, aSX3Old)

	//Chamado TVCOCW
	aSX9 := {}
	//         {"X9_DOM","X9_IDENT","X9_CDOM"	,"X9_EXPDOM" ,"X9_EXPCDOM","X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE","X9_VINFIL","X9_CHVFOR", "lApaga"}
	aAdd(aSX9 ,{"RD0"   ,"076"     ,"NUE"     ,"RD0_CODIGO","NUE_CPART1","S"        ,"1"        ,"N"         ,""          ,"S"        ,"S"        ,"2"        ,"2"         ,""})
	aAdd(aSX9 ,{"RD0"   ,"077"     ,"NUE"     ,"RD0_CODIGO","NUE_CPART2","S"        ,"1"        ,"N"         ,""          ,"S"        ,"S"        ,"2"        ,"2"         ,""})
	aAdd(aSX9 ,{"RD0"   ,"078"     ,"NW2"     ,"RD0_CODIGO","NW2_CPART" ,"S"        ,"1"        ,"N"         ,""          ,"S"        ,"S"        ,"2"        ,"2"         ,""})
	aAdd(aSX9 ,{"RD0"   ,"079"     ,"NWN"     ,"RD0_CODIGO","NWN_CPART" ,"S"        ,"1"        ,"N"         ,""          ,"S"        ,"S"        ,"2"        ,"2"         ,""})
	aAdd(aSX9 ,{"RD0"   ,"080"     ,"NY1"     ,"RD0_CODIGO","NY1_CPART" ,"S"        ,"1"        ,"N"         ,""          ,"S"        ,"S"        ,"2"        ,"2"         ,""})
	aAdd(aSX9 ,{"RD0"   ,"081"     ,"NZ8"     ,"RD0_CODIGO","NZ8_CPARTL","S"        ,"1"        ,"N"         ,""          ,"S"        ,"S"        ,"2"        ,"2"         ,""})
	aAdd(aSX9 ,{"RD0"   ,"082"     ,"NZ9"     ,"RD0_CODIGO","NZ9_CPART" ,"S"        ,"1"        ,"N"         ,""          ,"S"        ,"S"        ,"2"        ,"2"         ,""})
	aAdd(aSX9 ,{"RD0"   ,"083"     ,"NWM"     ,"RD0_CODIGO","NWM_CPART" ,"S"        ,"1"        ,"N"         ,""          ,"S"        ,"S"        ,"2"        ,"2"         ,""})
	aAdd(aSX9 ,{"RD0"   ,"084"     ,"NX1"     ,"RD0_CODIGO","NX1_CPART" ,"S"        ,"1"        ,"N"         ,""          ,"S"        ,"S"        ,"2"        ,"2"         ,""})
	AtuSX9(aSX9, aSX9Estr)

	//Chamado TVMQMW
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_RELACAO", "X3_INIBRW"}
	Aadd(aSX3, {"NT1", "NT1_DCONTR", "IF(!INCLUI,GETADVFVAL('NT0','NT0_NOME', xFilial('NT0')+NT1->NT1_CCONTR,1),'')", "GETADVFVAL('NT0','NT0_NOME', xFilial('NT0')+NT1->NT1_CCONTR,1)" } )
	Aadd(aSX3, {"NT1", "NT1_CCLIEN", "IF(!INCLUI,GETADVFVAL('NT0','NT0_CCLIEN',XFILIAL('NT0')+NT1->NT1_CCONTR,1),'')", "GETADVFVAL('NT0','NT0_CCLIEN',XFILIAL('NT0')+NT1->NT1_CCONTR,1)" } )
	Aadd(aSX3, {"NT1", "NT1_CLOJA", "IF(!INCLUI,GETADVFVAL('NT0','NT0_CLOJA',XFILIAL('NT0')+NT1->NT1_CCONTR,1),'')", "GETADVFVAL('NT0','NT0_CLOJA',XFILIAL('NT0')+NT1->NT1_CCONTR,1)" } )
	Aadd(aSX3, {"NT1", "NT1_CTPHON", "IF(!INCLUI,GETADVFVAL('NT0','NT0_CTPHON',XFILIAL('NT0')+NT1->NT1_CCONTR,1),'')", "GETADVFVAL('NT0','NT0_CTPHON',XFILIAL('NT0')+NT1->NT1_CCONTR,1)" } )
	AtuSX3(aSX3, aSX3Estr, aSX3Old)

EndIf

//-------------------------------------------------------------------
//Atualizações necessárias para o release V12.1.15
//-------------------------------------------------------------------
If cRelStart <= "014" .AND. cRelFinish >= "014"

	//Issue MJUR-245
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_RELACAO"}
	Aadd(aSX3, {"NT7", "NT7_COD", ""} )
	Aadd(aSX3, {"NT7", "NT7_REV", ""} )
	AtuSX3(aSX3, aSX3Estr, aSX3Old)

	//Issue MJUR-364
	aSX7      := {}
	aSX7Estr  := {"X7_CAMPO","X7_SEQUENC","lApaga" }
	Aadd(aSX7, {"NWF_CLOJA ", "002", "__lApaga"} )
	AtuSX7(aSX7, aSX7Estr)

	//JURPFS002-1 - LD - Revisão de pré-fatura
	DbSelectArea("NVE")
	If ColumnPos("NVE_CPART5") > 0
		AtuOrdem("NVE", 21, "NVE_SIGLA5")
		AtuOrdem("NVE", 22, "NVE_CPART5")
		AtuOrdem("NVE", 23, "NVE_DPART5")
	EndIf
	
	//MJUR-450 - Tirar a obrigatoriedade do campo NVE_CIDIO
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_RESERV"}
	Aadd(aSX3, {"NVE", "NVE_CIDIO", CHAR(198) + CHAR(128)} )
	AtuSX3(aSX3, aSX3Estr, aSX3Old)

EndIf

//-------------------------------------------------------------------
//Atualizações necessárias para o release V12.1.17
//-------------------------------------------------------------------
If cRelStart <= "017" .AND. cRelFinish >= "016"

	//DJURFAT1-1199 - Sistêmico - Ordenação da tabela de Configuração de Envio de Email
	AtuOrdem("NRU", 02, "NRU_COD")
	AtuOrdem("NRU", 03, "NRU_DESC")
	AtuOrdem("NRU", 04, "NRU_CC")
	AtuOrdem("NRU", 05, "NRU_CCO")
	AtuOrdem("NRU", 06, "NRU_FRMPGO")
	AtuOrdem("NRU", 07, "NRU_ATIVA")
	AtuOrdem("NRU", 08, "NRU_CONLEI")
	AtuOrdem("NRU", 09, "NRU_PRIOR")
	AtuOrdem("NRU", 10, "NRU_EMAILR")
	AtuOrdem("NRU", 11, "NRU_CORPO")
	
	//DJURFAT1-1216 - Sistêmico - Ordenação dos campos de Cliente e Loja da tabela NVZ
	AtuOrdem("NVZ", 13, "NVZ_CCLIEN")
	AtuOrdem("NVZ", 14, "NVZ_CLOJA")
	
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuSX3(aSX3)
Função para ajustar o SX3. Caso aSX3Old tenha conteúdo, a alteração é
realizada apenas se o conteúdo for igual a base do cliente.
Uso Geral

@Param aSX3 Array com alterações do arquivo SX3

@Return

@author Cristina Cintra
@since 15/04/15
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuSX3(aSX3, aSX3Estr, aSX3Old)
Local nI	   := 0
Local nJ	   := 0
Local lSX3  := .F.
Local cKey	  := ""
/*
aSX3Estr/aSX3
[1]X3_ARQUIVO
[2]X3_CAMPO
*/

DbSelectArea("SX3")
SX3->( DbSetOrder(2) )		//X3_CAMPO

For nI:= 1 To Len(aSX3)

	If !Empty(aSX3[nI][1]) .And. aSX3[nI][1] == SubStr(aSX3[nI][2], 1, 3)

		cKey := PadR( aSX3[nI][2], 10)

		If SX3->( DbSeek(cKey) )

			RecLock("SX3",.F.)

			For nJ:=1 To Len(aSX3[nI])
				If FieldPos(aSX3Estr[nJ]) > 0

					//Só altera se não tiver conteudo anterior ou o conteudo do campo X3_XXX atual for igual ao conteudo do release para não alterar customizações.
					If Len(aSX3Old) == 0 .OR. ( Upper(Alltrim(SX3->&(aSX3Estr[nJ]))) == Upper(Alltrim(aSX3Old[nI][nJ])) )

						//Adiciona novo valor no X3_XXX do campo
						FieldPut(FieldPos(Alltrim(aSX3Estr[nJ])),Alltrim(aSX3[nI,nJ]))
					EndIf
				EndIf
			Next nJ

			SX3->(MsUnLock())
			dbCommit()

		Else

			ConOut( JurTimeStamp( 2 ) + " " + STR0001 + cKey )	//"Campo não encontrado: "
		EndIf

	EndIf
Next nI

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuSX9(aSX9)
Função para ajustar o SX9.
lApaga -> A funcao compatibilizadora procura pelo rotulo 'lApaga'  no array aSX9ESTR e
verifica se a posição correspondente no array aSX9 possui o conteudo '__lApaga'.
Nessas condicoes o relacionamento será apagado se o conteudo existir, e se não existir
ou for diferente, todas as informacoes do mesmo serao substituidas pelas informadas em aSX9.
No procedimento padrao, o relacionamento é adicionado no caso de não existir.

Uso Geral

@Param aSX9 Array com alterações do arquivo SX9

@Return

@author Ricardo Ferreira Neves
@since 25/07/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuSX9(aSX9, aSX9Estr)
Local i       := 0
Local j       := 0
Local nPosUpd := Ascan(aSX9Estr,{|x| x == "lApaga"} )
Local lApaga  := .F.

dbSelectArea("SX9")
dbSetOrder(2)

For i:= 1 To Len(aSX9)
	If !Empty(aSX9[i][2])
		If (dbSeek(aSX9[i,3]+aSX9[i,1]) .And. SX9->X9_EXPCDOM == aSX9[i,5])
			RecLock("SX9",.F.)

			If ( Len(aSX9[i] ) >= Len(aSX9Estr) )
				//-- Se existir a coluna de atualizacao no array aSX9Est e se no array de parametros existir
				//-- a instrucao de exclusão do parametro força a exclusão do registro.
				IF( nPosUpd > 0 ) .and. aSX9[i, nPosUpd ] ==  "__lApaga"
					lApaga	:= .T.
				Else
					lApaga	:= .F.
				Endif
			Endif
		Else
			RecLock("SX9",.T.)
		EndIf

		If !lApaga
			For j:=1 To Len(aSX9[i])
				If !Empty(FieldName(FieldPos(aSX9Estr[j])))
					FieldPut(FieldPos(aSX9Estr[j]),aSX9[i,j])
				EndIf
			Next j
		Else
			SX9->(DbDelete())
		EndIf

		SX9->(MsUnLock())
		SX9->(dbCommit())

	EndIf
Next i

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} AtuSX7(aSX7, aSX7ESTR)
Função para ajustar o SX7.
lApaga -> A funcao compatibilizadora procura pelo rotulo 'lApaga'  no array aSX7ESTR e
verifica se a posição correspondente no array aSX7 possui o conteudo '__lApaga'.
Nessas condicoes o gatilho será apagado se o conteudo existir, e se não existir
ou for diferente, todas as informacoes do mesmo serao substituidas pelas informadas em aSX7.
No procedimento padrao, o relacionamento é adicionado no caso de não existir.

Uso Geral

@Param aSX7      Array com alterações do arquivo SX7
@Param aSX7ESTR  Array com os campos da estrutura do arquivo SX7

@Return

@author Luciano Pereira dos Santos
@since 28/12/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuSX7(aSX7, aSX7ESTR)
Local i       := 0
Local j       := 0
Local lSX7    := .F.
Local lNovo   := .F.
Local cEspaco := ''
Local nPosDel  := Ascan(aSX7Estr,{|x| x == "lApaga"} )
Local nPosCdom := Ascan(aSX7Estr,{|x| x == "X7_CDOMIN"})
Local nPosRegr := Ascan(aSX7Estr,{|x| x == "X7_REGRA"})
Local nPosAlia := Ascan(aSX7Estr,{|x| x == "X7_ALIAS"})
Local nPosOrdm := Ascan(aSX7Estr,{|x| x == "X7_ORDEM"})
Local nPosChav := Ascan(aSX7Estr,{|x| x == "X7_CHAVE"})
Local nPosCond := Ascan(aSX7Estr,{|x| x == "X7_CONDIC"})


Local lApaga  := .F.

dbSelectArea("SX7")
SX7->(dbSetOrder(1))

For i:= 1 To Len(aSX7)
	lGravaSX7 := .T.
	lNovo     := .F.
	lApaga    := .F.
	cEspaco   := space(10-(len(aSX7[i,1])))
	If SX7->(DbSeek(aSX7[i,1]+cEspaco+aSX7[i,2]))
		If Iif(nPosCdom > 0, Upper(AllTrim(SX7->X7_CDOMIN)) == Upper(AllTrim(aSX7[i,4])), .T.) .And. ;
				Iif(nPosRegr > 0, Upper(AllTrim(SX7->X7_REGRA)) == Upper(AllTrim(aSX7[i,3])), .T.) .And. ;
				Iif(nPosAlia > 0, Upper(AllTrim(SX7->X7_ALIAS)) == Upper(AllTrim(aSX7[i,7])), .T.) .And. ;
				Iif(nPosOrdm > 0, Upper((AllTrim(AllToChar(SX7->X7_ORDEM)))) == Upper(AllTrim(AllToChar(aSX7[i,8]))), .T.) .And. ;
				Iif(nPosChav > 0, Upper(AllTrim(SX7->X7_CHAVE)) == Upper(AllTrim(aSX7[i,9])), .T.) .And. ;
				Iif(nPosCond > 0, Upper(AllTrim(SX7->X7_CONDIC)) == Upper(AllTrim(aSX7[i,10])), .T.)

			lGravaSX7:= .F.
		Endif

		If ( Len(aSX7[i] ) >= Len(aSX7Estr) )
			//-- Se existir a coluna de atualizacao no array aSX9Est e se no array de parametros existir
			//-- a instrucao de exclusão do parametro força a exclusão do registro.
			If( nPosDel > 0 ) .and. aSX7[i, nPosDel ] == "__lApaga"
				lApaga    := .T.
				lGravaSX7 := .T.
			Else
				lApaga := .F.
			Endif
		Endif

	Else
		If( nPosDel > 0 ) .and. aSX7[i, nPosDel ] == "__lApaga" //Não achou e é para apagar
			lGravaSX7 := .F.
		EndIf
		lNovo := .T.
	Endif

	If lGravaSX7
		lSX7:= .T.
		RecLock("SX7",lNovo)
		If !lApaga
			For j:=1 To Len(aSX7[i])
				If FieldPos(aSX7Estr[j])>0
					FieldPut(FieldPos(aSX7Estr[j]),aSX7[i,j])
				EndIf
			Next j
		Else
			SX7->(DbDelete())
		EndIf

		SX7->(MsUnLock())
		SX7->(dbCommit())
	Endif


Next i

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuOrdem  
Libera a ordem dos campos das tabelas passadas como parametro e atualiza a ordem no SX3.
Funcao como base da versao 11 - JurcOrdem

@author Rafael Tenorio da Costa
@since 27/05/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuOrdem(cTabela, nOrdem, cCampo)

	Local aArea		:= GetArea()
	Local aSX3Area	:= SX3->( GetArea() )
	Local aOrdem	:= {}
	Local aSX3Estr	:= {"X3_ARQUIVO", "X3_CAMPO", "X3_ORDEM"}
	Local aCampos	:= {}
	Local nOldOrder	:= 0
	Local nPasso	:= 0
	Local aCpo		:= {}
	Local nX		:= 0
	Local cNewOrder := ""

	SX3->( DbSetOrder(2) )	//X3_CAMPO
	If SX3->( DbSeek( cCampo ) )

	//Carrega todos os campos da tabela
		SX3->( DbSetOrder(1) )	//X3_ARQUIVO + X3_ORDEM
		SX3->( DbSeek( cTabela ) )
		Do While SX3->( ! EoF() ) .And. SX3->X3_ARQUIVO == cTabela
	
			Aadd(aCampos, {SX3->X3_CAMPO, SX3->X3_ORDEM} )
			SX3->( DbSkip() )
		End Do
	
	//Acerta todas as ordens caso tenha pulado alguma ou tenha ordem iguais
		For nX:= 1 To Len(aCampos)
	
			cNewOrder := RetAsc(Str(nX),2,.T.)
	
			If cNewOrder <> aCampos[nX][2]
		
				SX3->( DbSetOrder(2) )	//X3_CAMPO
				If SX3->( DbSeek( aCampos[nX][1] ) )
 
					RecLock("SX3", .F.)
					SX3->X3_ORDEM	:= cNewOrder
					aCampos[nX][2]	:= cNewOrder
					SX3->( MsUnLock() )
				EndIf
			EndIf
		Next nX
	
	//Pega ordem atual do campo na base
		SX3->( DbSetOrder(2) )	//X3_CAMPO
		If SX3->( DbSeek( cCampo ) )
			nOldOrder 	:= Val( RetAsc(SX3->X3_ORDEM, 2, .F.) )
			nPasso 		:= IIF(nOrdem > nOldOrder, 1, -1)
			aCpo		:= aClone( aCampos[nOldOrder] )
		EndIf

	//Carrega novas ordens
		For nX := nOldOrder To nOrdem Step nPasso
	
			cNewOrder := RetAsc(Str(nX),2,.T.)
		
			If nX == nOrdem
				aCampos[nX]   := aClone(aCpo)
				aCampos[nX,2] := cNewOrder
			Else
				If nX+nPasso <= Len(aCampos) .And. nX+nPasso >= 1 
					aCampos[nX] := aClone(aCampos[nX+nPasso])
					aCampos[nX,2] := cNewOrder
				EndIf
			EndIf
		
		//Novas ordens	
			AAdd(aOrdem, {cTabela, aCampos[nX][1], aCampos[nX][2]} )
		Next nX
	
		If Len( aOrdem ) > 0
	
		//Ordena array 
			aOrdem := aSort(aOrdem,,,{|x,y| x[3] < y[3] })
	
		//Reposiciona os campos	
			AtuSX3(aOrdem, aSX3Estr, {})
		EndIf

	EndIf
	
	/*	ALTERADA MANEIRA DE ATUALIZACAO DAS ORDENS, PORQUE ESTAVA PULANDO ORDEM	
	
	//Atualiza ordem do campo passado no parametro
	cOrd := RetAsc(Str(nOrdem),2,.T.)
	AtuSX3( {{cTabela, cCampo, cOrd}} //aSX3//, aSX3Estr, {}//aSX3Old//)
	
	SX3->(DbSetOrder(nSX3Ord))
	SX3->( dbSeek( cTabela ) )
	
	//-- Obtem as novas ordens sem risco de perder a sequencia de alteracao
	Do While SX3->( ! EoF() ) .And. SX3->X3_ARQUIVO == cTabela
	
	    //Só faz alterações quando a ordadmin	bcsem for igual ou superior a ordem que deve ser liberada.
	    If SX3->X3_ORDEM >= RetAsc(Str(nOrdem),2,.T.)
	    
		    //Se o número atual for igual a ordem que deve ser liberada e o campo não é o informado, força a movimentação para frente.
		    If nOrd == nOrdem .And. SX3->X3_CAMPO != cCampo
		    	nOrd ++
		    Endif
		    
			cOrd := RetAsc(Str(nOrd),2,.T.)
		
			If SX3->X3_ORDEM <> cOrd
				AAdd(aOrdem, {cTabela,SX3->X3_CAMPO,cOrd} )
			EndIf
			
			nOrd ++
		
			SX3->(DbSetOrder(nSX3Ord))
		Endif
	
		SX3->( dbSkip() )
	EndDo
	
	//Reposiciona os campos
	If Len(aOrdem) > 0
		AtuSX3(aOrdem, aSX3Estr, {})
	EndIf
	*/
	
	RestArea(aSX3Area)
	RestArea(aArea)

Return Nil
