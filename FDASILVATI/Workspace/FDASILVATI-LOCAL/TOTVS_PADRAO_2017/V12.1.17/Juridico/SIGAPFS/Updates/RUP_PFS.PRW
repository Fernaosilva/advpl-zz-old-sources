#INCLUDE "PROTHEUS.CH"
#INCLUDE "RUP_PFS.CH"

Static _lExecutou := .F.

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

Local aSX2     := {}
Local aSX2Estr := {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODOUN","X2_MODOEMP","X2_SYSOBJ","X2_USROBJ","X2_POSLGT"}

Local X3_UnOnB_R := CHAR(254) + CHAR(192) //X3_RESERV-Usado - Não Obrigatorio - Não Browse
Local X3_UOB     := REPLICATE(CHAR(128),14)+ CHAR(160) //X3_USADO
Local X3_nU      := REPLICATE(CHAR(128),15) //X3_USADO - Nao usado - Nao obrigatorio - Nao Browse
Local X3_nU_R    := REPLICATE(CHAR(128),2)  //X3_RESERV -Nao usado - Nao obrigatorio - Nao Browse

#IFNDEF TOP
	Return Nil
#ENDIF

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
	If NVE->(ColumnPos("NVE_CPART5")) > 0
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

	//JURPFS002-42 - CTREE - Substituição de arquivos por tabelas temporárias
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_TAMANHO"}
	Aadd(aSX3, {"NX0", "NX0_DCLIEN", 40} )
	Aadd(aSX3, {"NUE", "NUE_DMOED1", 10} )
	AtuSX3(aSX3, aSX3Estr, aSX3Old)

EndIf

//-------------------------------------------------------------------
//Atualizações necessárias para o release V12.1.16
//-------------------------------------------------------------------
If cRelStart <= "016" .AND. cRelFinish >= "016"

	//DJURFAT1-510 - Ajuste do tamanho dos campos de descrição da moeda
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_TAMANHO"}
	Aadd(aSX3, {"NRE", "NRE_DMOEDA", 10} )
	Aadd(aSX3, {"NRF", "NRF_DMOEDA", 10} )
	Aadd(aSX3, {"NS5", "NS5_DMOEDA", 10} )
	Aadd(aSX3, {"NTS", "NTS_DMOEDA", 10} )
	Aadd(aSX3, {"NU1", "NU1_DMOEDA", 10} )
	Aadd(aSX3, {"NUG", "NUG_DMOEDA", 10} )
	Aadd(aSX3, {"NUI", "NUI_DMOEDA", 10} )
	Aadd(aSX3, {"NVZ", "NVZ_DMOEDA", 10} )

	AtuSX3(aSX3, aSX3Estr, aSX3Old)

EndIf

//-------------------------------------------------------------------
//Atualizações necessárias para o release V12.1.17
//-------------------------------------------------------------------
If cRelStart <= "017" .AND. cRelFinish >= "017"

	//----------------------------------------------------------------------
	//DJURFAT1-1415 - Faturamento por Faixa de Processos
	//----------------------------------------------------------------------
	DbSelectArea("NT0")
	If NT0->(ColumnPos("NT0_CASPRO")) > 0
		AtuOrdem("NT0", 56, "NT0_CASPRO")
		AtuOrdem("NT0", 79, "NT0_DESPAR")
		AtuOrdem("NT0", 80, "NT0_DECPAR")
	EndIf

	DbSelectArea("NT1")
	If NT1->(ColumnPos("NT1_QTDADE")) > 0
		AtuOrdem("NT1", 27, "NT1_QTDADE")
	EndIf

	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_TITULO", "X3_DESCRIC"}

	Aadd(aSX3, {"NT0", "NT0_FXABM", "Aber períod?" , "Considera abertos no per?" } )
	Aadd(aSX3, {"NT0", "NT0_FXENCM", "Enc período?" , "Considera encerra no per?" } )

	AtuSX3(aSX3, aSX3Estr, aSX3Old)

	AtuCasPro()
	//-------------------------------------------------------------------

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

	//DJURFAT1-1825 - Atividade e-billing com mesmo código em mais de um documento
	If NUE->(ColumnPos( "NUE_CDOC" )) > 0
		AtuOrdem("NUE", 30, "NUE_CDOC")
		AtuOrdem("NUE", 31, "NUE_DDOC")
		Iif( !_lExecutou, JurInsDoc(),) //Insere valor no campo de Documento E-billing (NUE_CDOC) no Time Sheet
	EndIf

	//DJURFAT1-1228 - Ajuste de Descrição da Moeda nas Parcelas Fixas
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_RELACAO", "X3_INIBRW"}
	Aadd(aSX3, {"NT1", "NT1_DMOEDA", "IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NT1->NT1_CMOEDA,'CTO_SIMB'),'')", "POSICIONE('CTO',1,XFILIAL('CTO')+NT1->NT1_CMOEDA,'CTO_SIMB')"  } )
	AtuSX3(aSX3, aSX3Estr, aSX3Old)

	//DJURFAT1-1623 Cadastro de Naturezas (SED - parte 2)
	DbSelectArea("SED")
	If SED->(ColumnPos("ED_BANCJUR")) > 0 ;
		.And. SED->(ColumnPos("ED_CFJUR")) > 0 ;
		.And. SED->(ColumnPos("ED_CPJUR")) > 0;
		.And. SED->(ColumnPos("ED_CRJUR")) > 0

		SED->( dbSetOrder( 1 ) ) //ED_FILIAL + ED_CODIGO
		SED->( dbGoTop() )

		While SED->(!Eof())
			RecLock('SED',.F.)
				If Empty(SED->ED_BANCJUR)
					SED->ED_BANCJUR := "2"
				EndIf

				If Empty(SED->ED_CFJUR)
					SED->ED_CFJUR := "2"
				EndIf

				If Empty(SED->ED_CPJUR)
					SED->ED_CPJUR := "1"
				EndIf

				If Empty(SED->ED_CRJUR)
					SED->ED_CRJUR := "1"
				EndIf
			SED->( MsUnlock() )
			SED->(DbSkip())
		EndDo
	EndIf

	If SED->(ColumnPos("ED_TPCOJR")) > 0 ;
		.And. SED->(ColumnPos("ED_CFJUR")) > 0 ;
		.And. SED->(ColumnPos("ED_CPJUR")) > 0 ;
		.And. SED->(ColumnPos("ED_CRJUR")) > 0 ;
		.And. SED->(ColumnPos("ED_BANCJUR")) > 0 ;
		.And. SED->(ColumnPos("ED_CCJURI")) > 0 ;
		.And. SED->(ColumnPos("ED_RATJUR")) > 0 ;
		.And. SED->(ColumnPos("ED_CBANCO")) > 0 ;
		.And. SED->(ColumnPos("ED_CAGENC")) > 0 ;
		.And. SED->(ColumnPos("ED_CCONTA")) > 0

		AtuOrdem("SED", 90, "ED_TPCOJR")
		AtuOrdem("SED", 91, "ED_CFJUR")
		AtuOrdem("SED", 92, "ED_CPJUR")
		AtuOrdem("SED", 93, "ED_CRJUR")
		AtuOrdem("SED", 94, "ED_BANCJUR")
		AtuOrdem("SED", 95, "ED_CBANCO")
		AtuOrdem("SED", 96, "ED_CAGENC")
		AtuOrdem("SED", 97, "ED_CCONTA")
		AtuOrdem("SED", 98, "ED_DBANCO")
		AtuOrdem("SED", 99, "ED_CCJURI")
		AtuOrdem("SED", 100,"ED_RATJUR")

	EndIf

	If SED->(ColumnPos("ED_GRPNAT")) > 0 .And. SED->(ColumnPos("ED_ESCRIT")) > 0 .And. SED->(ColumnPos("ED_GRPJUR")) > 0

		aSX3      := {}
		aSX3Old   := {}
		aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_USADO", "X3_RESERV"}

		//----------------------------------------------------------------------
		//Atualização dos campo ED_GRPNAT, ED_ESCRIT e ED_GRPJUR para não usado
		//----------------------------------------------------------------------
		Aadd(aSX3, {"SED", "ED_GRPNAT",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) , Chr(254) + Chr(192)} )
		Aadd(aSX3, {"SED", "ED_ESCRIT",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) , Chr(254) + Chr(192)} )
		Aadd(aSX3, {"SED", "ED_GRPJUR",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) , Chr(254) + Chr(192)} )

		//Atualiza o dicionario de dados
		AtuSX3(aSX3, aSX3Estr, aSX3Old)

	EndIf

	SED->(DbCloseArea())

	DbSelectArea("NVE")
	If NVE->(ColumnPos("NVE_TITSUG")) > 0
		AtuOrdem("NVE", 8, "NVE_TITSUG")
	EndIf

	//-------------------------------------------------------------------
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_DECIMAL", "X3_PICTURE"}

	//-------------------------------------------------------------------
	//Atualização do campo NUK_PERC e NU9_PERC para 4 casas decimais
	//-------------------------------------------------------------------
	Aadd(aSX3,    {"NUK", "NUK_PERC", 4, "@E 99,999,999,999.9999"  } )
	Aadd(aSX3Old, {"NUK", "NUK_PERC", 2, "@E 9,999,999,999,999.99" } )

	Aadd(aSX3,    {"NU9", "NU9_PERC", 4, "@E 99,999,999,999.9999"  } )
	Aadd(aSX3Old, {"NU9", "NU9_PERC", 2, "@E 9,999,999,999,999.99" } )

	//Atualiza o dicionario de dados
	AtuSX3(aSX3, aSX3Estr, aSX3Old)
	X31UPDTABLE("NUK")
	X31UPDTABLE("NU9")

	//-------------------------------------------------------------------
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_RELACAO"}

	Aadd(aSX3,    {"NUT", "NUT_DCLIEN", "JURSGNUT()"  } )
	Aadd(aSX3Old, {"NUT", "NUT_DCLIEN", "IIF(!INCLUI,JURSGNUT(), '')" } )

	//Atualiza o dicionario de dados
	AtuSX3(aSX3, aSX3Estr, aSX3Old)

	//-------------------------------------------------------------------

	//---------------------------------------------------------------------------
	//Atualização para mudar titulo e descricao dos campos de revisor para sócio
	//---------------------------------------------------------------------------
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_TITULO", "X3_DESCRIC"}

	Aadd(aSX3, {"NT0", "NT0_SIGLA1", "Sócio Resp." , "Sigla Sócio responsável" } )
	Aadd(aSX3, {"NT0", "NT0_CPART1", "Cód Sócio"   , "Código do Sócio"         } )
	Aadd(aSX3, {"NT0", "NT0_DPART1", "Nome Sócio"  , "Nome do Sócio"           } )

	Aadd(aSX3, {"NW2", "NW2_SIGLA", "Sócio Resp." , "Sigla Sócio responsável" } )
	Aadd(aSX3, {"NW2", "NW2_CPART", "Cód Sócio"   , "Código do Sócio"         } )
	Aadd(aSX3, {"NW2", "NW2_DPART", "Nome Sócio"  , "Nome do Sócio"           } )

	Aadd(aSX3, {"NUH", "NUH_SIGLA", "Sócio Resp." , "Sigla Sócio responsável" } )
	Aadd(aSX3, {"NUH", "NUH_CPART", "Cód Sócio"   , "Código do Sócio"         } )
	Aadd(aSX3, {"NUH", "NUH_DPART", "Nome Sócio"  , "Nome do Sócio"           } )

	Aadd(aSX3, {"NVV", "NVV_SIGLA1", "Sócio Resp." , "Sigla Sócio responsável" } )
	Aadd(aSX3, {"NVV", "NVV_CPART1", "Cód Sócio"   , "Código do Sócio"         } )
	Aadd(aSX3, {"NVV", "NVV_DPART1", "Nome Sócio"  , "Nome do Sócio"           } )

	//Atualiza o dicionario de dados
	AtuSX3(aSX3, aSX3Estr, aSX3Old)

	//---------------------------------------------------------------------------
	//Atualização para mudar o contexto do campo NX8_CTPHON para REAL
	//---------------------------------------------------------------------------
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_CONTEXT", "X3_RELACAO", "X3_INIBRW"}

	Aadd(aSX3, {"NX8", "NX8_CTPHON", "R","",""})

	AtuSX3(aSX3, aSX3Estr, aSX3Old)

	//---------------------------------------------------------------------------
	// Atualização da ordem dos campos de valor base atual e data da atualização
	// do contrato
	//---------------------------------------------------------------------------
	DbSelectArea("NT0")
	If NT0->(ColumnPos("NT0_VALORA")) > 0 .And. NT0->(ColumnPos("NT0_DATAAT")) > 0
		AtuOrdem("NT0", 44, "NT0_VALORA")
		AtuOrdem("NT0", 45, "NT0_DATAAT")
	EndIf

	//---------------------------------------------------------------------------
	// Atualização da ordem dos campos de sigla, código e nome do participante
	// da junção do contrato
	//---------------------------------------------------------------------------
	DbSelectArea("NW2")
	If NW2->(ColumnPos("NW2_CPART")) > 0
		AtuOrdem("NW2", 18, "NW2_SIGLA")
		AtuOrdem("NW2", 19, "NW2_CPART")
		AtuOrdem("NW2", 20, "NW2_DPART")
	EndIf

	//-------------------------------------------------------------------

	//---------------------------------------------------------------------------
	//JURPFS002-324 Permitir alterar a Razão Social da fatura com NF emitida
	//Atualização para mudar o X3_VISUAL, X3_TAMANHO e X3_PICTURE do campo NXA_RAZSOC
	//---------------------------------------------------------------------------
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_VISUAL", "X3_TAMANHO", "X3_PICTURE"}

	Aadd(aSX3,    {"NXA", "NXA_RAZSOC", "A", 40, '@!'   })
	Aadd(aSX3Old, {"NXA", "NXA_RAZSOC", "V", 100, '@S50'})

	AtuSX3(aSX3, aSX3Estr, aSX3Old)
	X31UPDTABLE("NXA")

	//---------------------------------------------------------------------------
	// Atualização na ordem das descrições do cliente e caso
	//---------------------------------------------------------------------------
	AtuOrdem("NSZ", 04, "NSZ_DCLIEN")
	AtuOrdem("NSZ", 06, "NSZ_DCASO")

	//-------------------------------------------------------------------

	//---------------------------------------------------------------------------
	//JURPFS002-438 Alteração da forma de pagamento das faturas
	//Atualização para mudar o X3_WHEN do campo NXA_FPAGTO
	//---------------------------------------------------------------------------
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_WHEN"}

	Aadd(aSX3, {"NV4", "NXA_FPAGTO", "J204FPagto()" } )

	AtuSX3(aSX3, aSX3Estr, aSX3Old)

	//MJUR-551 - Erro no ajuste (aumento proporcional) do valor da pré-fatura
	MJur551()

	//JURPFS002-328 Travar Lancamentos de Time Sheet/Despesa/Lanc. Tabelado com Faturas Adicionais?
	JURPFS328()

	//DJURFAT1-302 - Controle de emissão de NF por Escritório
	DbSelectArea("NS7")
	If NS7->(ColumnPos("NS7_EMINFE")) > 0
		AtuOrdem("NS7", 12, "NS7_EMINFE")
		AtuOrdem("NS7", 13, "NS7_EMINFS")
		AtuOrdem("NS7", 14, "NS7_EMINFI")
	EndIf

	//-------------------------------------------------------------------

	//---------------------------------------------------------------------------
	//DJURFAT1-464 Não efetua WO de TS via REST
	//Alteração do campo NVY_OBSWO para Memo
	//---------------------------------------------------------------------------
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_TIPO"}

	Aadd(aSX3,    {"NVY", "NVY_OBSWO", "M" } )

	//Atualiza o dicionario de dados
	AtuSX3(aSX3, aSX3Estr, aSX3Old)
	X31UPDTABLE("NVY")

	//-------------------------------------------------------------------

	//----------------------------------------------------------------------
	// DJURFAT1-1010 Alteração do tamanho dos campos NTR_VLINI e NTR_VLFIM
	//----------------------------------------------------------------------
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_TAMANHO", "X3_PICTURE"}

	Aadd(aSX3, {"NTR", "NTR_VLINI", 15, "@E 999,999,999,999.99" } )
	Aadd(aSX3, {"NTR", "NTR_VLFIM", 15, "@E 999,999,999,999.99" } )

	AtuSX3(aSX3, aSX3Estr, aSX3Old)

	//-------------------------------------------------------------------

	//DJURFAT1-1847 - Sincronização de WO - NWZ no modelo JURA146
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_ORDEM", "X3_USADO", "X3_RESERV"}

	Aadd(aSX3, {"NWZ", "NWZ_CODWO",  "02", X3_UOB, X3_UnOnB_R} )
	Aadd(aSX3, {"NWZ", "NWZ_CCLIEN", "03", X3_UOB, X3_UnOnB_R} )
	Aadd(aSX3, {"NWZ", "NWZ_CLOJA",  "04", X3_UOB, X3_UnOnB_R} )
	Aadd(aSX3, {"NWZ", "NWZ_CCASO",  "05", X3_UOB, X3_UnOnB_R} )
	Aadd(aSX3, {"NWZ", "NWZ_CTPDSP", "06", X3_UOB, X3_UnOnB_R} )
	Aadd(aSX3, {"NWZ", "NWZ_CMOEDA", "07", X3_UOB, X3_UnOnB_R} )
	Aadd(aSX3, {"NWZ", "NWZ_VALOR",  "08", X3_UOB, X3_UnOnB_R} )

	AtuSX3(aSX3, aSX3Estr, aSX3Old)

	//DJURFAT1-2452 - Ajustes de escritório e centro de custo - Rateio entre grupos (JURA159)
	DbSelectArea("NSS")
	If NSS->(ColumnPos("NSS_CESCR")) > 0
		AtuOrdem("NSS", 04, "NSS_CESCR")
		AtuOrdem("NSS", 05, "NSS_DESCR")
		AtuOrdem("NSS", 06, "NSS_CC")
		AtuOrdem("NSS", 07, "NSS_DCC")
		AtuOrdem("NSS", 08, "NSS_PERC")
	EndIf

	DbSelectArea("NVM")
	If NVM->(ColumnPos("NVM_CESCR")) > 0
		AtuOrdem("NVM", 06, "NVM_CESCR")
		AtuOrdem("NVM", 07, "NVM_DESCR")
		AtuOrdem("NVM", 08, "NVM_CC")
		AtuOrdem("NVM", 09, "NVM_DCC")
		AtuOrdem("NVM", 10, "NVM_PERC")
	EndIf

	// DJURFAT1-3322 - Ajustes na tela de Solicitação de Despesas (JURA235)
	DbSelectArea("NZQ")
	If FWAliasInDic("NZQ")

		// Ajuste de ordem do campo NZQ_VALOR
		AtuOrdem("NZQ", 27, "NZQ_VALOR" )
		AtuOrdem("NZQ", 28, "NZQ_SIGRES")
		AtuOrdem("NZQ", 29, "NZQ_CODRES")
		AtuOrdem("NZQ", 30, "NZQ_NOMRES")
		AtuOrdem("NZQ", 31, "NZQ_DESC"  )
		AtuOrdem("NZQ", 32, "NZQ_OBSERV")
		AtuOrdem("NZQ", 33, "NZQ_MOTREP")

		// Tirar a obrigatoriedade do campo NZQ_SIGLA
		aSX3      := {}
		aSX3Old   := {}
		aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_RESERV"}
		Aadd(aSX3, {"NZQ", "NZQ_SIGLA", CHAR(198) + CHAR(128)} )
		AtuSX3(aSX3, aSX3Estr, aSX3Old)

	EndIf

	//===================================================
	// DJURFAT1-3602 - Erro ao emitir fatura adicional
	//===================================================
	aSX3		:= {}
    aSX3Old		:= {}
    If DecimalNWD( @aSX3 )
		aSX3Estr := {"X3_ARQUIVO", "X3_CAMPO", "X3_DECIMAL", "X3_PICTURE"}
		AtuSX3(aSX3, aSX3Estr, aSX3Old)
		X31UPDTABLE("NWD")
	EndIf

	//=========================================================
	// DJURFAT1-3469 - Ajustes no cadastro de Profissional
	//=========================================================
	If ! MpDicInDb() // Verifica se utiliza dicionário no banco de dados
		aSX3		:= {}
	    aSX3Old		:= {}
	    aSX3Estr	:= {"X3_ARQUIVO", "X3_CAMPO", "X3_USADO", "X3_RESERV"}
	    Aadd(aSX3, {"NUR", "NUR_CGRUPO", X3_nU, X3_nU_R})
	    Aadd(aSX3, {"NUR", "NUR_DGRUPO", X3_nU, X3_nU_R})
		AtuSX3(aSX3, aSX3Estr, aSX3Old)
	EndIf

	DbSelectArea("NUR") // Complemento de Participantes Jurídico
	If NUR->(ColumnPos("NUR_RATDES")) > 0
		DbSelectArea("RD0")	// Cadastro de Participantes
		DbSelectArea("NUS")	// Histórico de Participantes
		//---------------------------------------------
		// Atualiza campo no cadastro de participantes
		//---------------------------------------------
		BEGIN TRANSACTION
			UpdPart()
		END TRANSACTION
	EndIf

	// DJURFAT1-3700 - Ajustes na tela de Orçamento por Natureza
	DbSelectArea("SE7")
	If SE7->(ColumnPos("E7_CESCR")) > 0
		AtuOrdem("SE7", 26, "E7_CESCR")
		AtuOrdem("SE7", 27, "E7_DESCR")
		AtuOrdem("SE7", 28, "E7_CCUSTO")
		AtuOrdem("SE7", 29, "E7_SIGLA")
		AtuOrdem("SE7", 30, "E7_CPART")
		AtuOrdem("SE7", 31, "E7_DPART")
		AtuOrdem("SE7", 32, "E7_CRATEIO")
		AtuOrdem("SE7", 33, "E7_DRATEIO")
	EndIf

	//===================================================
	// DJURFAT1-22 - Lançamentos no Financeiro com origem do Tarifador(Equitrac)
	//===================================================
	DbSelectArea("NYV")
	If NYV->(ColumnPos("NYV_CNATUR")) > 0
		AtuOrdem("NYV", 05, "NYV_CNATUR")
		AtuOrdem("NYV", 06, "NYV_DNATUR")
	EndIf

	//-------------------------------------------------------------------
	//DJURFAT1-3572 - Atualização dos campos NX5_DTVENC e NX5_VLADIA para não usados
	//-------------------------------------------------------------------
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_USADO", "X3_RESERV"}

	Aadd(aSX3, {"NX5", "NX5_DTVENC", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) , Chr(254) + Chr(192)} )
	Aadd(aSX3, {"NX5", "NX5_VLADIA", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) , Chr(254) + Chr(192)} )

	//Atualiza o dicionario de dados
	AtuSX3(aSX3, aSX3Estr, aSX3Old)

	//Atualiza a ordem da NXG
	DbSelectArea("NXG")
	If NXG->(ColumnPos("NXG_VLADIA")) > 0
		AtuOrdem("NXG", 23, "NXG_VLADIA")
	EndIf

	// DJURFAT1-1846 [LD] Valor Utilizado e Estornado de adiantamentos
	DbSelectArea("NWF")
	If NWF->(ColumnPos("NWF_SALDO"))  > 0 .And. ;
	   NWF->(ColumnPos("NWF_VALUTI")) > 0 .And. ;
	   NWF->(ColumnPos("NWF_VALEST")) > 0
		AtuOrdem("NWF", 19, "NWF_SALDO" )
		AtuOrdem("NWF", 20, "NWF_VALUTI")
		AtuOrdem("NWF", 21, "NWF_VALEST")
		AtuOrdem("NWF", 22, "NWF_SITUAC")
		AtuOrdem("NWF", 23, "NWF_TITGER")
		AtuOrdem("NWF", 24, "NWF_TITULO")
		AtuOrdem("NWF", 25, "NWF_TITPRV")
		AtuOrdem("NWF", 26, "NWF_HIST"  )
		AtuOrdem("NWF", 27, "NWF_VENCTO")
		AtuOrdem("NWF", 28, "NWF_BANCO" )
		AtuOrdem("NWF", 29, "NWF_AGENCI")
		AtuOrdem("NWF", 30, "NWF_CONTA" )
		AtuOrdem("NWF", 31, "NWF_CESCR" )
	EndIf

	//===================================================
	//DJURFAT1-3484 - Criação de campos - Tributação de Despesas
	//===================================================
	UpdTpDes()

	//===================================================
	//DJURFAT1-3967 - Descontinuidade da rotina de Saldo de Adiantamentos
	//===================================================
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_TAMANHO"}

	Aadd(aSX3,    {"NWF", "NWF_DMOE", 10})
	Aadd(aSX3Old, {"NWF", "NWF_DMOE", 6})

	AtuSX3(aSX3, aSX3Estr, aSX3Old)
	X31UPDTABLE("NWF")

	//-------------------------------------------------------------------
    //DJURFAT1-4134 Faturamento - Tributação de Despesas
	//-------------------------------------------------------------------
	//Atualização de Ordem da NX0
	DbSelectArea("NX0")
	If NX0->(ColumnPos("NX0_VLREMB")) > 0
		AtuOrdem("NX0", 11, "NX0_VLREMB")
		AtuOrdem("NX0", 12, "NX0_VLTRIB")
	EndIf

	//Atualização de Ordem da NX8
	DbSelectArea("NX8")
	If NX8->(ColumnPos("NX8_VLREMB")) > 0
		AtuOrdem("NX8", 13, "NX8_VLREMB")
		AtuOrdem("NX8", 14, "NX8_VLTRIB")
	EndIf

	//Atualização de Ordem da NX1
	DbSelectArea("NX1")
	If NX1->(ColumnPos("NX1_VLREMB")) > 0
		AtuOrdem("NX1", 11, "NX1_VLREMB")
		AtuOrdem("NX1", 12, "NX1_VLTRIB")
	EndIf

	//Atualização de Ordem da NXA
	DbSelectArea("NXA")
	If NXA->(ColumnPos("NXA_VLREMB")) > 0
		AtuOrdem("NXA", 14, "NXA_VLREMB")
		AtuOrdem("NXA", 15, "NXA_VLTRIB")
		AtuOrdem("NXA", 16, "NXA_VLGROS")
		AtuOrdem("NXA", 17, "NXA_VLTXAD")
		AtuOrdem("NXA", 18, "NXA_VLTOTD")
		AtuOrdem("NXA", Val(RetAsc('A3', 3, .F.)), "NXA_TXADMN")
		AtuOrdem("NXA", Val(RetAsc('A4', 3, .F.)), "NXA_GROSMN")
		AtuOrdem("NXA", Val(RetAsc('A5', 3, .F.)), "NXA_REMBMN")
		AtuOrdem("NXA", Val(RetAsc('A6', 3, .F.)), "NXA_TRIBMN")
	EndIf

	//Atualização de Ordem da NXB
	DbSelectArea("NXB")
	If NXB->(ColumnPos("NXB_VLREMB")) > 0
		AtuOrdem("NXB", 14, "NXB_VLFATD")
		AtuOrdem("NXB", 15, "NXB_VLREMB")
		AtuOrdem("NXB", 16, "NXB_VLTRIB")
		AtuOrdem("NXB", 17, "NXB_VLGROS")
		AtuOrdem("NXB", 18, "NXB_VLTXAD")
		AtuOrdem("NXB", 19, "NXB_VLTOTD")
	EndIf

	//Atualização de Ordem da NXC
	DbSelectArea("NXC")
	If NXC->(ColumnPos("NXC_VLREMB")) > 0
		AtuOrdem("NXC", 13, "NXC_VLREMB")
		AtuOrdem("NXC", 14, "NXC_VLTRIB")
		AtuOrdem("NXC", 15, "NXC_VLGROS")
		AtuOrdem("NXC", 16, "NXC_VLTXAD")
		AtuOrdem("NXC", 17, "NXC_VLTOTD")
	EndIf

	//===================================================
	//DJURFAT1-3516 - Atualização de Ordem da NXA / Situação Financeira da Fatura
	//===================================================
	DbSelectArea("NXA")
	//If NXA->(ColumnPos("NXA_STATUS")) > 0
	If !Empty(GetSx3Cache('NXA_STATUS', 'X3_CAMPO'))
		AtuOrdem("NXA", 08, "NXA_STATUS")
		AtuOrdem("NXA", 09, "NXA_DTPAGT")
		AtuOrdem("NXA", 10, "NXA_VLRPAG")
	EndIf

	//===================================================
	//DJURFAT1-4628 - Alteração inicializador padrão campos NX1_SIGLA e NX1_DPART
	//===================================================
	JURPFS4628()

	//-------------------------------------------------------------------
    //DJURFAT1-3428 Relatório de Resultado por Moeda
	//-------------------------------------------------------------------
	DbSelectArea("OHB")
	If OHB->(ColumnPos("OHB_CRECEB")) > 0
		AtuOrdem("OHB", 73, "OHB_CRECEB")
	EndIf

	//===================================================
	//DJURFAT1-3429 Ajuste do compartilhamento da tabelas OHB para os relátórios (SIGAPFS_Sprint26)
	//===================================================
	aSX2Estr := {"X2_CHAVE", "X2_MODO","X2_MODOUN","X2_MODOEMP"}

	If SX2->(dbSeek("SE1"))
		aSX2 := aAdd(aSX2, {{"OHB" ,SX2->X2_MODO, SX2->X2_MODOUN, SX2->X2_MODOEMP}})
	EndIf

	AtuSX2(aSX2, aSX2Estr)
	X31UPDTABLE("OHB")

	JURPFS3429()

	//===================================================
	//DJURFAT1-3422 Preenche o valor do novo campo OHB_VLNAC
	//===================================================
	If FWAliasInDic("OHB")
		DbSelectArea("OHB")
		If OHB->(ColumnPos("OHB_VLNAC")) > 0
			JURPFS3422()
		EndIf
	EndIf

	//===================================================
	//DJURFAT1-4930 When dos campos NZQ_SIGPRO e NZQ_CRATEI
	//===================================================
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_WHEN"}
	Aadd(aSX3, {'NZQ', 'NZQ_SIGPRO', 'J235ANatWh("NZQ_SIGPRO")' } )
	Aadd(aSX3, {'NZQ', 'NZQ_CRATEI', 'J235ANatWh("NZQ_CRATEI")' } )
	AtuSX3(aSX3, aSX3Estr, aSX3Old)

	//===================================================
	//DJURFAT1-4681 - Tributação de Despesas - Fatura Adicional
	//===================================================
	If NVV->(ColumnPos("NVV_VALDTR")) > 0
		DbSelectArea("NVV")
		If !Empty(GetSx3Cache('NVV_VALDTR', 'X3_CAMPO'))
			AtuOrdem("NVV", 32, "NVV_VALDTR")
		EndIf	
	EndIf
	
	//===================================================
	//DJURFAT1-4986 - Lista de opções - ED_CCJURI
	//===================================================
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_CBOX" }
	Aadd(aSX3, {"SED", "ED_CCJURI", "#JurListCC()"})
	
	//=============================================================================
	//DJURFAT1-3757 - Encriptar o campo senha - Configuração do Servidor de E-mail
	//=============================================================================
	DbSelectArea("NR8")
	While NR8->( ! Eof() ) .And. ! _lExecutou
		If ! Empty( NR8->NR8_SENHA )
			RecLock( "NR8" , .F. )
			NR8->NR8_SENHA := Embaralha( Encode64( AllTrim( NR8->NR8_SENHA ) ) , 0 )
			NR8->( MsUnLock() )
			NR8->( DbSkip() )
		EndIf
	EndDo
	
	aSX3      := {}
	aSX3Old   := {}
	aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_RELACAO"}
	Aadd(aSX3, {"NR8", "NR8_SENHA", "@*"} )

	//============================================================
	// DJURFAT1-4947 - Tirar a obrigatoriedade do campo OHG_SIGLA
	//============================================================
	If FWAliasInDic("OHG")
		aSX3      := {}
		aSX3Old   := {}
		aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_RESERV"}
		Aadd(aSX3, {"OHG", "OHG_SIGLA", CHAR(198) + CHAR(128)} )
		AtuSX3(aSX3, aSX3Estr, aSX3Old)
	EndIf

	//===================================================
	//DJURFAT1-4681 Novo campo NUH_GROSUP para substirui o campo NUH_GLOSUP
	//              Altera o campo NUH_GLOSUP para "Não Usado"
	//===================================================
	DbSelectArea("NUH")
	If NUH->(ColumnPos("NUH_GROSUP")) > 0
		JURPFS4681()

		aSX3      := {}
		aSX3Old   := {}
		aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_USADO", "X3_RESERV"}
		Aadd(aSX3, {"NUH", "NUH_GLOSUP", Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) , Chr(254) + Chr(192)} )

		//Atualiza o dicionario de dados
		AtuSX3(aSX3, aSX3Estr, aSX3Old)
	EndIf
	
	//-------------------------------------------------------------------
	//DJURFAT1-4800 Cadastro Clientes - Campo E-mail Cópia
	//-------------------------------------------------------------------
	//Atualização de Ordem da NUH
	DbSelectArea("NUH")
	If NUH->(ColumnPos("NUH_CEMAIL")) > 0
		AtuOrdem("NUH", 41, "NUH_CEMAIL")
	EndIf

	//-------------------------------------------------------------------
	//DJURFAT1-4888 Bancos - vínculo com escritórios
	//-------------------------------------------------------------------
	If FWAliasInDic("OHK") .And. SuperGetMV("MV_JURXFIN",,.F.)
		JURPFS4888()
	EndIf
	
	//-------------------------------------------------------------------
	//DJURFAT1-4895 Filtrar Bancos através do Escritório
	//-------------------------------------------------------------------
	//Limpa SX3 validação do Usuário
	aSX3Estr := { "X3_ARQUIVO", "X3_CAMPO" , "X3_VLDUSER" }
	aSX3Old  := { {"NWF" , "NWF_BANCO" , 'ExistCpo("SA6",,,,,.F.)' } }
	aSX3     := { {"NWF" , "NWF_BANCO" , "" } }
	
	//Atualiza o dicionario de dados
	AtuSX3(aSX3, aSX3Estr, aSX3Old)
	
	//Atualização de Ordem da NWF
	DbSelectArea("NWF")
	If NWF->(ColumnPos("NWF_CESCR")) > 0
		AtuOrdem("NWF", 28, "NWF_CESCR")
	EndIf
	
	JURPFS4895() //Retirada da regra de preenchimento do campos bancarios do cliente. 

	//--------------------------------------------------------------------
	//DJURFAT1-5132 Corrige o tipo de conta da natureza que utilza banco
	//--------------------------------------------------------------------
	DbSelectArea("SED")
	If ! _lExecutou .And. SED->(ColumnPos("ED_TPCOJR")) > 0 .And. SED->(ColumnPos("ED_BANCJUR")) > 0 
		JURPFS5132()
	EndIf
	
	//--------------------------------------------------------------------------------------
	//DJURFAT1-5087 Retira "INCLUI" do X3_WHEN dos campos de Grupo, Cliente e Loja da NW2
	//--------------------------------------------------------------------------------------
	JURPFS5087()
	
EndIf

_lExecutou := .T.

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
Local nI       := 0
Local nJ       := 0
Local cKey     := ""
Local xValue
/*
aSX3Estr/aSX3
[1]X3_ARQUIVO
[2]X3_CAMPO
*/

DbSelectArea("SX3")
SX3->( DbSetOrder(2) )		//X3_CAMPO

For nI:= 1 To Len(aSX3)

	If !Empty(aSX3[nI][1]) .And. ( aSX3[nI][1] == SubStr(aSX3[nI][2], 1, 3) .Or. ;
	                               ( SubStr(aSX3[nI][1], 1, 1) == 'S' .And. ;
								     SubStr(aSX3[nI][1], 2, 3) == SubStr(aSX3[nI][2], 1, 2) ) ) // Tabelas com a letra S no início

		cKey := PadR( aSX3[nI][2], 10)

		If SX3->( DbSeek(cKey) )

			RecLock("SX3",.F.)

			For nJ:=1 To Len(aSX3[nI])
				If FieldPos(aSX3Estr[nJ]) > 0

					//Só altera se não tiver conteudo anterior ou o conteudo do campo X3_XXX atual for igual ao conteudo do release para não alterar customizações.
					If Len(aSX3Old) == 0 .OR. ( Upper(Alltrim(SX3->&(aSX3Estr[nJ]))) == Upper(Alltrim(aSX3Old[nI][nJ])) )

						//Adiciona novo valor no X3_XXX do campo
						xValue := Iif(ValType(aSX3[nI,nJ]) == "N", aSX3[nI,nJ], Alltrim(aSX3[nI,nJ]))
						FieldPut(FieldPos(Alltrim(aSX3Estr[nJ])),xValue)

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
	Local nQtdCpos  := 0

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
		nQtdCpos := Len(aCampos)
		For nX := nOldOrder To nOrdem Step nPasso

			cNewOrder := RetAsc(Str(nX),2,.T.)

			If nX == nOrdem	.And. nX <= nQtdCpos .And. nX >= 1
				aCampos[nX]   := aClone(aCpo)
				aCampos[nX,2] := cNewOrder
			Else
				If nX+nPasso <= nQtdCpos  .And. nX+nPasso >= 1
					aCampos[nX] := aClone(aCampos[nX+nPasso])
					aCampos[nX,2] := cNewOrder
				EndIf
			EndIf

			//Novas ordens
			If nX <= nQtdCpos .And. nX >= 1
				AAdd(aOrdem, {cTabela, aCampos[nX][1], aCampos[nX][2]} )
			EndIf
		Next nX

		If Len( aOrdem ) > 0

			//Ordena array
			aOrdem := aSort(aOrdem,,,{|x,y| x[3] < y[3] })

			//Reposiciona os campos
			AtuSX3(aOrdem, aSX3Estr, {})
		EndIf

	EndIf

	RestArea(aSX3Area)
	RestArea(aArea)

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} AtuSX2(aSX2, aSX2Estr)
Função para ajustar o SX2.
Uso Geral

@Param aSX2      Array com alterações do arquivo SX2
@Param aSX7ESTR  Array com os campos da estrutura do arquivo SX2

@Return

@author Luciano Pereira dos Santos
@since 29/03/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuSX2(aSX2, aSX2Estr)
Local i       := 0
Local j       := 0
Local lSX2    := .F.
Local cAlias  := ''
Local cPath   := ''
Local cNome   := ''
Local lTabOld := .F. 	//falg para determinar se uma tabela eh nova ou antiga
Local cModo   := "E"
Local cModSRA := "E"
Local cModUn  := "E"   	//compartilhamento padrao de uma tabela nova: Unidade de negocio exclusiva
Local cModEmp := "E"		//compartilhamento padrao de uma tabela nova: Empresa exclusiva

dbSelectArea("SX2")
dbSetOrder(1)

SX2->(dbSeek("SRA"))
cPath 	:= SX2->X2_PATH
cNome 	:= Substr(SX2->X2_ARQUIVO,4,5)
cModSRA	:= SX2->X2_MODO

For i:= 1 To Len(aSX2)
	lTabOld := .T.
	If !Empty(aSX2[i][1])
		If !dbSeek(aSX2[i,1])
			RecLock("SX2",.T.)
			//-- Tabela Nova
			lTabOld := .F.
		Else
			RecLock("SX2",.F.)
			//-- Tabela Antiga
			lTabOld := .T.
		EndIf

		For j:=1 To Len(aSX2[i])
			If FieldPos(aSX2Estr[j]) > 0
				If !( ValType(aSX2[i,j]) == "U" )

					If aSX2Estr[j] == "X2_UNICO" .And.; //Atualiza o X2_UNICO se for diferente
						!(StrTran(Upper(AllTrim(SX2->X2_UNICO)), " ", "") == StrTran(Upper(AllTrim(aSX2[i,j])), " ", "" ))

						If MSFILE( RetSqlName( aSX2[i,1] ),RetSqlName( aSX2[i,1] ) + "_UNQ"  )
							TcInternal( 60, RetSqlName( aSX2[i,1] ) + "|" + RetSqlName( aSX2[i,1] ) + "_UNQ" )
						EndIf
					EndIf
					IF Empty(aSX2[1,2]) .And. (i = 1 .And. j = 2)
						FieldPut(FieldPos(aSX2Estr[j]),Substr(cAlias,1,3) + AllTrim(CNOME))
					ELSE
						FieldPut(FieldPos(aSX2Estr[j]),aSX2[i,j])
					EndIF
				EndIf
			EndIf

		Next j

		//-- Compartilhamento padrao para uma tabela nova
		cModUn  := "E"
		cModEmp := "E"

		//-- Para tabelas antigas sem o tipo de compartilhamento especificado
		//-- para unidade de negocio e empresa assume como "E"xclusivo
		//-- senao mantem a configuração especifica
		IF  lTabOld
			//-- Verifica a configuracao atual
			cModUn	:= IF( Empty( SX2->X2_MODOUN  	), cModUn	, SX2->X2_MODOUN   	)
			cModEmp	:= IF( Empty( SX2->X2_MODOEMP 	), cModEmp	, SX2->X2_MODOEMP 	)
			//Mantem o compartilhamento antigo da tabela
			cModo	:= SX2->X2_MODO
		Else
			//Assume o compartilhamento de Filial do SRA para tabelas novas
			cModo	:= cModSRA
		Endif

		//- Se existir elemento de compartilhamento
		//- Verifica a configuracao informada
		IF ( Len( aSX2[i] ) >12 ) .And. ( !Empty( aSX2[i,13] ) )
			cModUn :=  aSX2[i,13]
		Endif

		If ( Len( aSX2[i] ) > 13 )   .And. ( !Empty( aSX2[i,14] ) )
			cModemp:=	aSX2[i,14]
		Endif

		//-- Se for para alterar o modo de compartilhamento de filial
		//-- assume o valor do elemento 8, se informado.
		//-- Caso contrario, assume o compartilhamento exclusivo (SRA) para tabelas novas ou
		//-- mantem o compartilhamento antigo
		IF  ( Len( aSX2[i] ) > 7 ) .AND. !Empty(aSX2[i,8])
			cModo	:= aSX2[i,8]
		Endif

		SX2->X2_PATH    := cPath
		SX2->X2_ARQUIVO := aSX2[i,1]+cNome
		SX2->X2_MODO    := cModo
		//-- Se para uma determinada tabela nova ou antiga, possuir o elemento
		//-- que especifica o tipo de compartilhamento, assume o elemento
		//-- caso contrario, assume o compartilhamento padrao tratado anteriormente
		//-- ou seja, tabela sem especificacao sera exclusiva senao sera mantido o
		//-- compartilhamento especifico ja existente
		SX2->X2_MODOUN  := cModUn
		SX2->X2_MODOEMP := cModEmp
		SX2->(MsUnLock())
		SX2->(dbCommit())

		cAlias += aSX2[i,1]+If(Len(aSX2) > 1, "/", "")

		lSX2 := .T.
	EndIf
Next i

Return()



//-------------------------------------------------------------------
/*/{Protheus.doc} MJur551()
Update para correção/melhoria da issue MJUR-551 Erro no ajuste (aumento proporcional)
do valor da pré-fatura

@Return

@author Luciano Pereira dos Santos
@since 17/03/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MJur551()
Local aSX3       := {}
Local aSX3Old    := {}
Local X3_UOB     := REPLICATE(CHAR(128),14)+ CHAR(160) //X3_USADO
Local X3_UnOnB_R := CHAR(254) + CHAR(192) //X3_RESERV-Usado - Não Obrigatorio - Não Browse
Local aSX3Estr   := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"}

//Inclusão de campos NX1
// SX3      "ARQ","ORD","CAMPO"     ,"TIPO","TAM"                  ,"DEC" ,"TITULO"             ,"TITSPA" ,"TITENG"  ,"DESCRIC"                 ,"DESCSPA"  ,"DESCENG"   ,"PICTURE"       ,"VALID"                                                                                                                ,"USADO"   ,"RELACAO"                                                                           ,"F3"      ,"NIVEL","RESERV"     ,"CHECK"  ,"TRIGGER","PROPRI","BROWSE" ,"VISUAL" ,"CONTEXT","OBRIGAT","VLDUSER" ,"CBOX"                   , "CBOXSPA"                 ,   "CBOXENG"                 ,"PICTVAR"    ,"WHEN","INIBRW"                                                          ,"GRPSXG","FOLDER" ,"PYME" ,"CONDSQL","CHKSQL"}
aAdd(aSX3, {'NX1','54' ,'NX1_CONTTS','N'   , 10                    , 0   ,'Time Sheets'         ,''      ,''        ,'Time Sheets do caso'      ,''         ,''          ,'@E 99,999,999' , ''                                                                                                                    ,X3_UOB    , "J202LdNX1('NX1_CONTTS')"                                                          , ''       , 1     , X3_UnOnB_R  , ''      , ''      , 'S'    , 'N'     , 'V'      ,'V'     , ''      , ''       , ''                      , ''                        ,   ''                        ,    ''       , ''   ,''                                                               , ''     , ''      , 'S'   , ''      ,'' })
aAdd(aSX3, {'NX1','55' ,'NX1_CONTDP','N'   , 10                    , 0   ,'Despesas'            ,''      ,''        ,'Despesas do caso'         ,''         ,''          ,'@E 99,999,999' , ''                                                                                                                    ,X3_UOB    , "J202LdNX1('NX1_CONTDP')"                                                          , ''       , 1     , X3_UnOnB_R  , ''      , ''      , 'S'    , 'N'     , 'V'      ,'V'     , ''      , ''       , ''                      , ''                        ,   ''                        ,    ''       , ''   ,''                                                               , ''     , ''      , 'S'   , ''      ,'' })
aAdd(aSX3, {'NX1','56' ,'NX1_CONTLT','N'   , 10                    , 0   ,'Lanc. Tab.'          ,''      ,''        ,'Lanc. Tabelado do caso'   ,''         ,''          ,'@E 99,999,999' , ''                                                                                                                    ,X3_UOB    , "J202LdNX1('NX1_CONTLT')"                                                          , ''       , 1     , X3_UnOnB_R  , ''      , ''      , 'S'    , 'N'     , 'V'      ,'V'     , ''      , ''       , ''                      , ''                        ,   ''                        ,    ''       , ''   ,''                                                               , ''     , ''      , 'S'   , ''      ,'' })
aAdd(aSX3, {'NX1','57' ,'NX1_CIDIO' ,'C'   , TamSx3('NVE_CIDIO')[1], 0   ,'Cod. Idioma'         ,''      ,''        ,'Código de Idimoa do Caso' ,''         ,''          ,''              , ''                                                                                                                    ,X3_UOB    , "J202LdNX1('NX1_CIDIO')"                                                           , ''       , 1     , X3_UnOnB_R  , ''      , ''      , 'S'    , 'N'     , 'V'      ,'V'     , ''      , ''       , ''                      , ''                        ,   ''                        ,    ''       , ''   ,''                                                               , ''     , ''      , 'S'   , ''      ,'' })

AtuSX3(aSX3, aSX3Estr, aSX3Old)

//Atualização de inicializador padrão /Browser
aSX3      := {}
aSX3Old   := {}
aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_RELACAO", "X3_INIBRW"}

//NUE
Aadd(aSX3, {"NUE", "NUE_SIGLA1", "IF(!INCLUI,JA202DPART('1',NUE->NUE_CPART1),'')", "POSICIONE('RD0',1,xFilial('RD0')+NUE->NUE_CPART1,'RD0_SIGLA')"})
Aadd(aSX3, {"NUE", "NUE_DPART1", "IF(!INCLUI,JA202DPART('2',NUE->NUE_CPART1),'')", "POSICIONE('RD0',1,xFilial('RD0')+NUE->NUE_CPART1,'RD0_NOME')"})
Aadd(aSX3, {"NUE", "NUE_SIGLA2", "IF(!INCLUI,JA202DPART('1',NUE->NUE_CPART2),'')", "POSICIONE('RD0',1,xFilial('RD0')+NUE->NUE_CPART2,'RD0_SIGLA')"})
Aadd(aSX3, {"NUE", "NUE_DPART2", "IF(!INCLUI,JA202DPART('2',NUE->NUE_CPART2),'')", "POSICIONE('RD0',1,xFilial('RD0')+NUE->NUE_CPART2,'RD0_NOME')"})
Aadd(aSX3, {"NUE", "NUE_SIGLAA", "IF(!INCLUI,JA202DPART('1',NUE->NUE_CUSERA),'')", "POSICIONE('RD0',1,xFilial('RD0')+NUE->NUE_CUSERA,'RD0_SIGLA')"})
Aadd(aSX3, {"NUE", "NUE_DUSERA", "IF(!INCLUI,JA202DPART('2',NUE->NUE_CUSERA),'')", "POSICIONE('RD0',1,xFilial('RD0')+NUE->NUE_CUSERA,'RD0_NOME')"})
Aadd(aSX3, {"NUE", "NUE_DGRPCL", "IF(!INCLUI,JA144DESCS('NUE_DGRPCL'),'')"       , "POSICIONE('ACY',1,xFilial('ACY')+NUE->NUE_CGRPCL,'ACY_DESCRI')"})
Aadd(aSX3, {"NUE", "NUE_DCLIEN", "IF(!INCLUI,JA144DESCS('NUE_DCLIEN'),'')"       , "POSICIONE('SA1',1,xFilial('SA1')+NUE->NUE_CCLIEN+NUE->NUE_CLOJA,'A1_NOME')"})
Aadd(aSX3, {"NUE", "NUE_DCASO" , "IF(!INCLUI,JA144DESCS('NUE_DCASO'),'')"        , "JA144DESCS('NUE_DCASO')"})
Aadd(aSX3, {"NUE", "NUE_DATIVI", "IF(!INCLUI,POSICIONE('NRC',1,xFilial('NRC')+NUE->NUE_CATIVI,'NRC_DESC'),'')"        , "POSICIONE('NRC',1,xFilial('NRC')+NUE->NUE_CATIVI,'NRC_DESC')"})
Aadd(aSX3, {"NUE", "NUE_DRETIF", "IF(!INCLUI,JA144DESCS('NUE_DRETIF'),'')"       , "POSICIONE('NSB',1,xFilial('NSB')+NUE->NUE_CRETIF,'NSB_DESC')"})
Aadd(aSX3, {"NUE", "NUE_DLTAB" , "IF(!INCLUI,JA144DESCS('NUE_DLTAB'),'')"        , "JA144DESCS('NUE_DLTAB')"})
Aadd(aSX3, {"NUE", "NUE_DFASE" , "IF(!INCLUI,JA144DESCS('NUE_DFASE'),'')"        , "JA144DESCS('NUE_DFASE')"})
Aadd(aSX3, {"NUE", "NUE_DTAREB", "IF(!INCLUI,JA144DESCS('NUE_DTAREB'),'')"       , "JA144DESCS('NUE_DTAREB')"})
Aadd(aSX3, {"NUE", "NUE_DTAREF", "IF(!INCLUI,JA144DESCS('NUE_DTAREF'),'')"       , "JA144DESCS('NUE_DTAREF')"})
Aadd(aSX3, {"NUE", "NUE_DMOEDA", "IF(!INCLUI,JA202DMOED(NUE->NUE_CMOEDA),'')"    , "POSICIONE('CTO',1,xFilial('CTO')+NUE->NUE_CMOEDA,'CTO_SIMB')"})
Aadd(aSX3, {"NUE", "NUE_DMOED1", "IF(!INCLUI,JA144DESCS('NUE_DMOED1'),'')"       , "POSICIONE('CTO',1,xFilial('CTO')+NUE->NUE_CMOED1,'CTO_SIMB')"})

//NVY
Aadd(aSX3, {"NVY", "NVY_SIGLA" , "IF(!INCLUI,JA202DPART('1',NVY->NVY_CPART),'')"      , "POSICIONE('RD0',1,xFilial('RD0')+NVY->NVY_CPART,'RD0_SIGLA')"})
Aadd(aSX3, {"NVY", "NVY_DPART" , "IF(!INCLUI,JA202DPART('2',NVY->NVY_CPART),'')"      , "POSICIONE('RD0',1,xFilial('RD0')+NVY->NVY_CPART,'RD0_NOME')"})
Aadd(aSX3, {"NVY", "NVY_DCLIEN", "IF(!INCLUI,JA049DESC('NVY_DCLIEN'),'')"             , "POSICIONE('SA1',1,xFilial('SA1')+NVY->NVY_CCLIEN+NVY->NVY_CLOJA,'A1_NOME')"})
Aadd(aSX3, {"NVY", "NVY_DCASO" , "IF(!INCLUI,JA049DESC('NVY_DCASO'),'')"              , "JA049DESC('NVY_DCASO')"})
Aadd(aSX3, {"NVY", "NVY_DGRUPO", "IF(!INCLUI,JA049DESC('NVY_DGRUPO'),'')"             , "POSICIONE('ACY',1,xFilial('ACY')+NVY->NVY_CGRUPO,'ACY_DESCRI')"})
Aadd(aSX3, {"NVY", "NVY_DMOEDA", "IF(!INCLUI,JA202DMOED(NVY->NVY_CMOEDA),'')"         , "POSICIONE('CTO',1,xFilial('CTO')+NVY->NVY_CMOEDA,'CTO_SIMB')"})
Aadd(aSX3, {"NVY", "NVY_TPCOB",  "IF(!INCLUI,POSICIONE('NRH',1,xFilial('NRH')+NVY->NVY_CTPDSP,'NRH_COBRAR'),'')"  , "POSICIONE('NRH',1,xFilial('NRH')+NVY->NVY_CTPDSP,'NRH_COBRAR')"})

//NV4
Aadd(aSX3, {"NV4", "NV4_SIGLA",  "IF(!INCLUI,JA202DPART('1',NV4->NV4_CPART),'')"      , "POSICIONE('RD0',1,xFilial('RD0')+NV4->NV4_CPART,'RD0_SIGLA')"})
Aadd(aSX3, {"NV4", "NV4_DPART",  "IF(!INCLUI,JA202DPART('2',NV4->NV4_CPART),'')"      , "POSICIONE('RD0',1,xFilial('RD0')+NV4->NV4_CPART,'RD0_NOME')"})
Aadd(aSX3, {"NV4", "NV4_DCLIEN", "IF(!INCLUI,JA027DESCS('NV4_DCLIEN'),'')"            , "POSICIONE('SA1',1,xFilial('SA1')+NV4->NV4_CCLIEN+NV4->NV4_CLOJA,'A1_NOME')"})
Aadd(aSX3, {"NV4", "NV4_DCASO",  "IF(!INCLUI,JA027DESCS('NV4_DCASO'),'')"             , "JA027DESCS('NV4_DCASO')"})
Aadd(aSX3, {"NV4", "NV4_DGRUPO", "IF(!INCLUI,JA027DESCS('NV4_DCASO'),'')"             , "POSICIONE('ACY',1,xFilial('ACY')+NV4->NV4_CGRUPO,'ACY_DESCRI')"})
Aadd(aSX3, {"NV4", "NV4_DMOEH",  "IF(!INCLUI,JA202DMOED(NV4->NV4_CMOEH),'')"          , "POSICIONE('CTO',1,xFilial('CTO')+NV4->NV4_CMOEH,'CTO_SIMB')"})
Aadd(aSX3, {"NV4", "NV4_DMOED",  "IF(!INCLUI,JA202DMOED(NV4->NV4_CMOED),'')"          , "POSICIONE('CTO',1,xFilial('CTO')+NV4->NV4_CMOED,'CTO_SIMB')"})

//NX2
Aadd(aSX3, {"NX2", "NX2_SIGLA",  "IF(!INCLUI,JA202DPART('1',NX2->NX2_CPART),'')"      , "POSICIONE('RD0',1,xFilial('RD0')+NX2->NX2_CPART,'RD0_SIGLA')"})
Aadd(aSX3, {"NX2", "NX2_DPART",  "IF(!INCLUI,JA202DPART('2',NX2->NX2_CPART),'')"      , "POSICIONE('RD0',1,xFilial('RD0')+NX2->NX2_CPART,'RD0_NOME')"})
Aadd(aSX3, {"NX2", "NX2_DCLIEN", "IF(!INCLUI,JA202DESCS('NX2_DCLIEN'),'')"            , "POSICIONE('SA1',1,xFilial('SA1')+NX2->NX2_CCLIEN+NX2->NX2_CLOJA,'A1_NOME')"})
Aadd(aSX3, {"NX2", "NX2_DCONTR", "IF(!INCLUI,JA202DESCS('NX2_DCONTR'),'')"            , "POSICIONE('NT0',1,xFilial('NT0')+NX2->NX2_CCONTR ,'NT0_NOME')"})
Aadd(aSX3, {"NX2", "NX2_DCASO",  "IF(!INCLUI,JA202DESCS('NX2_DCASO'),'')"             , "JA202DESCS('NX2_DCASO')"})
Aadd(aSX3, {"NX2", "NX2_DMOPRE", "IF(!INCLUI,JA202DESCS('NX2_DMOPRE'),'')"            , "POSICIONE('CTO',1,xFilial('CTO')+NX2->NX2_CMOPRE,'CTO_SIMB')"})
Aadd(aSX3, {"NX2", "NX2_DMOTBH", "IF(!INCLUI,JA202DMOED(NX2->NX2_CMOTBH),'')"         , "POSICIONE('CTO',1,xFilial('CTO')+NX2->NX2_CMOTBH,'CTO_SIMB')"})

//NX1
Aadd(aSX3, {"NX1", "NX1_DCLIEN", "POSICIONE('SA1',1,xFilial('SA1')+NX1->NX1_CCLIEN+NX1->NX1_CLOJA,'A1_NOME')"  , "POSICIONE('SA1',1,xFilial('SA1')+NX1->NX1_CCLIEN+NX1->NX1_CLOJA,'A1_NOME')"})
Aadd(aSX3, {"NX1", "NX1_DCONTR", "POSICIONE('NT0',1,xFilial('NT0')+NX1->NX1_CCONTR,'NT0_NOME')"                , "POSICIONE('NT0',1,xFilial('NT0')+NX1->NX1_CCONTR,'NT0_NOME')"})
Aadd(aSX3, {"NX1", "NX1_DCASO",  "JA202DESCS('NX1_DCASO')"                                                     , "JA202DESCS('NX1_DCASO')"})
Aadd(aSX3, {"NX1", "NX1_DJCONT", "JA202DESCS('NX1_DJCONT')"                                                    , "POSICIONE('NW2',1,xFilial('NW2')+NX1->NX1_CJCONT,'NW2_DESC')"})
Aadd(aSX3, {"NX1", "NX1_SIGLA" , "JA202DPART('1',NX1->NX1_CPART)"                                              , "POSICIONE('RD0',1,xFilial('RD0')+NX1->NX1_CPART,'RD0_SIGLA')"})
Aadd(aSX3, {"NX1", "NX1_DPART" , "JA202DPART('2',NX1->NX1_CPART)"                                              , "POSICIONE('RD0',1,xFilial('RD0')+NX1->NX1_CPART,'RD0_SIGLA')"})
Aadd(aSX3, {"NX1", "NX1_DMOETH", "JA202DMOED(NX1->NX1_CMOETH)"                                                 , "POSICIONE('CTO',1,xFilial('CTO')+NX1->NX1_CMOETH,'CTO_SIMB')"})
Aadd(aSX3, {"NX1", "NX1_DTPREL", "JA202DESCS('NX1_DTPREL')"                                                    , "POSICIONE('NRJ',1,xFilial('NRJ')+NX1->NX1_CTPREL,'NRJ_DESC')"})
Aadd(aSX3, {"NX1", "NX1_DRETRV", "JA202DESCS('NX1_DRETRV')"                                                    , "POSICIONE('NSC',1,xFilial('NSC')+NX1->NX1_RETREV,'NSC_DESC')"})

//NX8
Aadd(aSX3, {"NX8", "NX8_DCLIEN", "POSICIONE('SA1',1,xFilial('SA1')+NX8->NX8_CCLIEN+NX8->NX8_CLOJA,'A1_NOME')"  , "POSICIONE('SA1',1,xFilial('SA1')+NX8->NX8_CCLIEN+NX8->NX8_CLOJA,'A1_NOME')"})
Aadd(aSX3, {"NX8", "NX8_DCONTR", "POSICIONE('NT0',1,xFilial('NT0')+NX8->NX8_CCONTR,'NT0_NOME')"                , "POSICIONE('NT0',1,xFilial('NT0')+NX8->NX8_CCONTR,'NT0_NOME')"})
Aadd(aSX3, {"NX8", "NX8_DJCONT", "POSICIONE('NW2',1,xFilial('NW2')+NX8->NX8_CJCONT,'NW2_DESC')"                , "POSICIONE('NW2',1,xFilial('NW2')+NX8->NX8_CJCONT,'NW2_DESC')"})
Aadd(aSX3, {"NX8", "NX8_DMOETH", "JA202DMOED(NX8->NX8_CMOETH)"                                                 , "POSICIONE('CTO',1,xFilial('CTO')+NX8->NX8_CMOETH,'CTO_SIMB')"})
Aadd(aSX3, {"NX8", "NX8_DPART" , "JA202DPART('2',NX8->NX8_CPART)"                                              , "POSICIONE('RD0',1,xFilial('RD0')+NX8->NX8_CPART,'RD0_NOME')"})
Aadd(aSX3, {"NX8", "NX8_SIGLA" , "JA202DPART('1',NX8->NX8_CPART)"                                              , "POSICIONE('RD0',1,xFilial('RD0')+NX8->NX8_CPART,'RD0_SIGLA')"})
Aadd(aSX3, {"NX8", "NX8_DTPHON", "POSICIONE('NRA',1,xFilial('NRA')+NX8->NX8_CTPHON,'NRA_DESC')"                , "POSICIONE('NRA',1,xFilial('NRA')+NX8->NX8_CCONTR,'NRA_DESC')"})
Aadd(aSX3, {"NX8", "NX8_TPNCOB", "POSICIONE('NRA',1,xFilial('NRA')+NX8->NX8_CTPHON,'NRA_NCOBRA')"              , "POSICIONE('NRA',1,xFilial('NRA')+NX8->NX8_CCONTR,'NRA_NCOBRA')"})
Aadd(aSX3, {"NX8", "NX8_TPCOBH", "POSICIONE('NRA',1,xFilial('NRA')+NX8->NX8_CTPHON,'NRA_COBRAH')"              , "POSICIONE('NRA',1,xFilial('NRA')+NX8->NX8_CCONTR,'NRA_COBRAH')"})
Aadd(aSX3, {"NX8", "NX8_TPCOBF", "POSICIONE('NRA',1,xFilial('NRA')+NX8->NX8_CTPHON,'NRA_COBRAF')"              , "POSICIONE('NRA',1,xFilial('NRA')+NX8->NX8_CCONTR,'NRA_COBRAF')"})

//NX4
Aadd(aSX3, {"NX4", "NX4_DPART", "JA202DPART('2',NX4->NX4_CPART)"                                               , "POSICIONE('RD0',1,xFilial('RD0')+NX4->NX4_CPART,'RD0_NOME')"})
Aadd(aSX3, {"NX4", "NX4_SIGLA", "JA202DPART('1',NX4->NX4_CPART)"                                               , "POSICIONE('RD0',1,xFilial('RD0')+NX4->NX4_CPART,'RD0_SIGLA')"})

//NX0
Aadd(aSX3, {"NX0", "NX0_DMOEDA" , "JA202DMOED(NX0->NX0_CMOEDA)"                                                , "POSICIONE('CTO',1,xFilial('CTO')+NX0->NX0_CMOEDA,'CTO_SIMB')"})
Aadd(aSX3, {"NX0", "NX0_DESCR"  , "POSICIONE('NS7',1,xFilial('NS7')+NX0->NX0_CESCR,'NS7_NOME')"                , "POSICIONE('NS7',1,xFilial('NS7')+NX0->NX0_CESCR,'NS7_NOME')"})
Aadd(aSX3, {"NX0", "NX0_DCONTR" , "POSICIONE('NT0',1,xFilial('NT0')+NX0->NX0_CCONTR,'NT0_NOME')"               , "POSICIONE('NT0',1,xFilial('NT0')+NX0->NX0_CCONTR,'NT0_NOME')"})
Aadd(aSX3, {"NX0", "NX0_CTPHON" , "POSICIONE('NT0',1,xFilial('NT0')+NX0->NX0_CCONTR, 'NT0_CTPHON')"            , "POSICIONE('NT0',1,xFilial('NT0')+NX0->NX0_CCONTR, 'NT0_CTPHON')"})
Aadd(aSX3, {"NX0", "NX0_DTPHON" , "JA202DESCS('NX0_DTPHON')"                                                   , "JA202DESCS('NX0_DTPHON')"})
Aadd(aSX3, {"NX0", "NX0_SIGLA"  , "JA202DPART('1', NX0->NX0_CPART)"                                            , "POSICIONE('RD0',1,xFilial('RD0')+NX0->NX0_CPART,'RD0_SIGLA')"})
Aadd(aSX3, {"NX0", "NX0_SIGLA"  , "JA202DPART('2', NX0->NX0_CPART)"                                            , "POSICIONE('RD0',1,xFilial('RD0')+NX0->NX0_CPART,'RD0_NOME')"})
Aadd(aSX3, {"NX0", "NX0_SIGLA"  , "POSICIONE('ACY',1,xFilial('ACY')+NX0->NX0_CGRUPO,'ACY_DESCRI')"             , "POSICIONE('ACY',1,xFilial('ACY')+NX0->NX0_CGRUPO,'ACY_DESCRI')"})
Aadd(aSX3, {"NX0", "NX0_DCLIEN" , "POSICIONE('SA1',1,xFilial('SA1')+NX0->NX0_CCLIEN+NX0->NX0_CLOJA,'A1_NOME')" , "POSICIONE('SA1',1,xFilial('SA1')+NX0->NX0_CCLIEN+NX0->NX0_CLOJA,'A1_NOME')"})
Aadd(aSX3, {"NX0", "NX0_DCONTA" , "POSICIONE('SU5',1,xFilial('SU5')+NX0->NX0_CCONTA,'U5_CONTAT')"              , "POSICIONE('SU5',1,xFilial('SU5')+NX0->NX0_CCONTA,'U5_CONTAT')"})
Aadd(aSX3, {"NX0", "NX0_DSITCB" , "POSICIONE('NSC',1,xFilial('NSC')+NX0->NX0_SITCB,'NSC_DESC')"                , "POSICIONE('NSC',1,xFilial('NSC')+NX0->NX0_SITCB,'NSC_DESC')"})
Aadd(aSX3, {"NX0", "NX0_DIDIO"  , "POSICIONE('NR1',1,xFilial('NR1')+NX0->NX0_CIDIO,'NR1_DESC')"                , "POSICIONE('NR1',1,xFilial('NR1')+NX0->NX0_CIDIO,'NR1_DESC')"})
Aadd(aSX3, {"NX0", "NX0_DUSUEM" , "JA202DPART('2',NX0->NX0_USUEMI)"                                            , "POSICIONE('RD0',1,xFilial('RD0')+NX0->NX0_USUEMI,'RD0_NOME')"})
Aadd(aSX3, {"NX0", "NX0_DUSRCA" , "JA202DPART('2',NX0->NX0_USRCAN)"                                            , "POSICIONE('RD0',1,xFilial('RD0')+NX0->NX0_USRCAN,'RD0_NOME')"})
Aadd(aSX3, {"NX0", "NX0_DUSRAL" , "JA202DPART('2',NX0->NX0_USRALT)"                                            , "POSICIONE('RD0',1,xFilial('RD0')+NX0->NX0_USRALT,'RD0_NOME')"})

AtuSX3(aSX3, aSX3Estr, aSX3Old)

//Atualização de valid
aSX3      := {}
aSX3Old   := {}
aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_VALID" }
Aadd(aSX3, {"NX2", "NX2_TKRET" , "J202TKTDS('NX2')"})
Aadd(aSX3, {"NX1", "NX1_TKRET" , "J202TKTDS('NX1')"})
Aadd(aSX3, {"NX8", "NX8_TKRET" , "J202TKTDS('NX8')"})

AtuSX3(aSX3, aSX3Estr, aSX3Old)

//Atualização de grupo de campo e tamanho
aSX3      := {}
aSX3Old   := {}
aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_TAMANHO", "X3_GRPSXG"}
Aadd(aSX3, {"NX0", "NX2_CLTAB" , 6, 108})

AtuSX3(aSX3, aSX3Estr, aSX3Old)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JURPFS328()
Update para correção/melhoria da issue JURPFS002-328 Travar Lancamentos
de Time Sheet/Despesa/Lanc. Tabelado com Faturas Adicionais?

@Return

@author Luciano Pereira dos Santos
@since 17/04/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURPFS328()
Local aSX3     := {}
Local aSX3Old  := {}
Local aSX3Estr := {"X3_ARQUIVO", "X3_CAMPO", "X3_WHEN"}

Aadd(aSX3, {"NV4", "NV4_DESCRI", "" } )

AtuSX3(aSX3, aSX3Estr, aSX3Old)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuCasPro()
Função para preencher o novo campo NT0_CASPRO.

@author Cristina Cintra
@since 	14/07/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuCasPro()
Local aArea 	:= GetArea()
Local cUpdate	:= ""

DbSelectArea("NT0")
If NT0->(ColumnPos("NT0_CASPRO")) > 0
	cUpdate := " UPDATE " + RetSqlName("NT0")
	cUpdate	+= " SET NT0_CASPRO = '1'"	//1=Casos
	cUpdate	+= " WHERE NT0_FILIAL = '" + xFilial("NT0") + "' AND NT0_CASPRO = ' ' AND D_E_L_E_T_ = ' '"
	TcSqlExec(cUpdate)
EndIf

RestArea( aArea )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JurInsDoc
Insere valor no campo de Documento E-billing (NUE_CDOC) no Time Sheet

@author bruno.ritter
@since 03/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JurInsDoc()
Local cEmpEbi   := ""
Local cQuery    := ""
Local cQAlias   := GetNextAlias()
Local cDocEbCli := ""
Local aDocEb    := {}
Local cDocEb    := ""
Local lOk       := .T.
Local cTSerros  := ""
Local cMsglog   := ""

	DbSelectArea("NUE")
	NUE->( dbSetOrder( 1 ) ) //ED_FILIAL + ED_CODIGO
	NUE->( dbGoTop() )

	While NUE->(!Eof())

		If !Empty(NUE->NUE_CTAREB)
			cDocEb  := ""
			aDocEb  := {}
			cQuery  := ""

			cQuery :=  "SELECT NS0_CDOC  "
			cQuery +=    "FROM "+RetSqlName("NS0")+"  NS0 "
			cQuery +=   "WHERE NS0.D_E_L_E_T_ = ' '"
			cQuery +=     "AND NS0.NS0_FILIAL = '" + xFilial("NS0") + "'"
			cQuery +=     "AND NS0.NS0_CATIV  = '" + NUE->NUE_CTAREB + "'"
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQAlias,.T.,.T.)

			While (cQAlias)->(!Eof())
				aAdd(aDocEb, (cQAlias)->NS0_CDOC)
				(cQAlias)->(DbSkip())
			EndDo
			(cQAlias)->( dbcloseArea() )

			If Len(aDocEb) == 1
				cDocEb := aDocEb[1]

			ElseIf Len(aDocEb) > 1
				cEmpEbi    := JurGetDados("NUH", 1, xFilial("NUE") + NUE->NUE_CCLIEN+NUE->NUE_CLOJA, "NUH_CEMP")
				cDocEbCli  := JurGetDados("NRX", 1, xFilial("NUE") + cEmpEbi, "NRX_CDOC")

				//Valida se o documento encontrado no cliente tem relação com o documento encontrado pela tarefa ebilling do time sheet
				If aScan(aDocEb, {|cX| cX == cDocEbCli} ) > 0
					cDocEb := cDocEbCli

				Else
					lOk      := .F.
					cTSerros += NUE->NUE_COD + ', '

				EndIf
			EndIf

			If !Empty(cDocEb)
				RecLock('NUE',.F.)
				NUE->NUE_CDOC := cDocEb
				NUE->( MsUnlock() )
			EndIf
		EndIf

		NUE->(DbSkip())
	EndDo

	If !lOk
		cTSerros := SubStr(cTSerros,1, Len(cTSerros)-2) //Remove o último ', ' do final da string
		cMsglog  := I18n(STR0003,{cTSerros}) //"Por inconsistência nos dados, não foi possível incluir automaticamente o Documento de E-billing no(s) Time(s) Sheet(s) '#1'"
		AutoGrLog(cMsglog)
		ConOut(cMsglog)
	EndIf

Return cMsglog

//-------------------------------------------------------------------
/*/{Protheus.doc} DecimalNWD
Altera decimal dos campos da NWD se estiver o valor original de 8

@author jonatas.martins
@since 15/01/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Static Function DecimalNWD( aSX3 )

	Local aFieldsNWD	:= {"NWD_VALORH", "NWD_VALORT", "NWD_VALORD"}
	Local cNameFil		:= ""
	Local nField		:= 1
	Local lUpd			:= .F.

	For nField := 1 To Len( aFieldsNWD )
		cNameFil := aFieldsNWD[nField]
		//-----------------------------------------------------------
		// Verificar se contém o valor original no tamanho e decimal
		//-----------------------------------------------------------
		If TamSX3(cNameFil)[1] == 16 .And. TamSX3(cNameFil)[2] == 8
			Aadd(aSX3, {"NWD", cNameFil, 2, "@E 9,999,999,999,999.99"})
		EndIf
	Next nField

	lUpd := ! Empty( aSX3 )

Return ( lUpd )

//-------------------------------------------------------------------
/*/{Protheus.doc} UpdPart
Atualiza novos campos do Cadastro de Participantes

@author jonatas.martins
@since 16/01/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Static Function UpdPart()
	Local aAreaNUR := NUR->( GetArea() )
	Local aAreaRD0 := RD0->( GetArea() )
	Local aAreaNUS := NUS->( GetArea() )
	Local lHist    := NUS->(ColumnPos("NUS_RATDES")) > 0 .And. NUS->(ColumnPos("NUS_DTADMI")) > 0 .And. NUS->(ColumnPos("NUS_DTADEM")) > 0

	RD0->( DbSetOrder(1) )	// RD0_FILIAL+RD0_CODIGO
	NUR->( DbSetOrder(1) )	// NUR_FILIAL+NUR_CPART
	NUS->( DbSetOrder(1) )	// NUS_FILIAL+NUS_CPART+NUS_AMINI

	While NUR->( ! Eof() ) .And. NUR->NUR_FILIAL == xFilial("NUR")
		//--------------------------------------
		// Proteção caso a rotina já executada
		//--------------------------------------
		If Empty(NUR->NUR_RATDES)
			RecLock( "NUR" , .F. )
			NUR->NUR_RATDES := "1" // Rateio de Despesas?
			NUR->( MsUnLock() )
			//-------------------------------------
			// Atualiza histórico do participante
			//-------------------------------------
			If lHist .And. RD0->( DbSeek( xFilial("RD0") + NUR->NUR_CPART ) )
				UpdHist()
			EndIf
		EndIf
		NUR->( DbSkip() )
	End

	RestArea( aAreaNUS )
	RestArea( aAreaRD0 )
	RestArea( aAreaNUR )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} UpdHist
Atualiza novos campos do Histórico de Participantes

@author jonatas.martins
@since 16/01/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Static Function UpdHist()
	Local lDemis := ! Empty( RD0->RD0_DTADEM )

	If NUS->( DbSeek( xFilial("NUS") + RD0->RD0_CODIGO ) )
		While NUS->( ! Eof() ) .And. NUS->NUS_FILIAL == xFilial("NUS") ;
			.And. NUS->NUS_CPART = RD0->RD0_CODIGO

			RecLock( "NUS" , .F. )
			NUS->NUS_RATDES := NUR->NUR_RATDES		// Rateio de Despesas?
			NUS->NUS_DTADMI := RD0->RD0_DTADMI		// Data de Admissão

			If  lDemis .And. StoD( NUS->NUS_AMINI + "01" ) < RD0->RD0_DTADEM
				NUS->NUS_DTADEM := RD0->RD0_DTADEM	// Data de Demissão
			EndIf

			NUS->( MsUnLock() )
			NUS->( DbSkip() )
		End
	EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} UpdTpDes()
Função para preencher o novo campo NRH_CTPCB.

@author Nivia Ferreira
@since 	23/02/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function UpdTpDes()
Local aArea 	:= GetArea()
Local cUpdate	:= ""

DbSelectArea("NRH")
If NRH->(ColumnPos("NRH_CTPCB")) > 0
	cUpdate := " UPDATE " + RetSqlName("NRH")
	cUpdate	+= " SET NRH_CTPCB = '1'"	//1=Reembolso
	cUpdate	+= " WHERE NRH_FILIAL = '" + xFilial("NRH") + "' AND NRH_CTPCB = ' ' AND D_E_L_E_T_ = ' '"
	TcSqlExec(cUpdate)
EndIf

RestArea( aArea )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JURPFS4628()
Ajuste no inicializador padrão dos campos NX1_SIGLA e NX1_DPART

@Return

@author Abner Fogaça de Oliveira
@since 08/03/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURPFS4628()
Local aSX3       := {}
Local aSX3Old    := {}
Local aSX3Estr   := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"}

AtuSX3(aSX3, aSX3Estr, aSX3Old)

//Atualização de inicializador padrão
aSX3      := {}
aSX3Old   := {}
aSX3Estr  := {"X3_ARQUIVO", "X3_CAMPO", "X3_RELACAO"}

Aadd(aSX3, {"NX1", "NX1_SIGLA" , "JA202DPART('1',NX1->NX1_CPART)"})
Aadd(aSX3, {"NX1", "NX1_DPART" , "JA202DPART('2',NX1->NX1_CPART)"})

AtuSX3(aSX3, aSX3Estr, aSX3Old)

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} JURPFS3429()
Ajuste do campo filial da tabela OHB

@author Luciano Pereira dos Santos
@since 29/03/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Static Function JURPFS3429()
Local aArea   := GetArea()
Local cQuery  := ""
Local cQAlias := ""
Local cFil    := ""

If FWAliasInDic("OHB") .And. !_lExecutou

	DbSelectArea("OHB")
	cQAlias := GetNextAlias()

	cQuery :=  "SELECT OHB.R_E_C_N_O_ RECNO  "
	cQuery +=    "FROM "+RetSqlName("OHB")+" OHB "
	cQuery +=   "WHERE OHB.OHB_FILIAL = '" + Space(Len(xFilial("OHB"))) + "'"
	cQuery +=     "AND OHB.D_E_L_E_T_ = ' ' "

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQAlias,.T.,.T.)

	While (cQAlias)->(!Eof())
		OHB->( DbGoTo((cQAlias)->RECNO) )

		cFil := FWxFilial("OHB", OHB->OHB_FILORI)

		RecLock( "OHB", .F.)
		OHB->OHB_FILIAL := cFil
		OHB->(MsUnLock())

		(cQAlias)->(DbSkip())
	EndDo

	(cQAlias)->( DbcloseArea() )

EndIf

RestArea( aArea )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JURPFS3422()
Converter valor do lançamento para a moeda nacional e preencher o campo OHB_VLNAC

@author Bruno Ritter
@since 29/03/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Static Function JURPFS3422()
Local aArea      := GetArea()
Local nVlrNac    := 0
Local cMoedaNac  := SuperGetMv('MV_JMOENAC',,'01' ) // Moeda Nacional
Local nDecimal   := TamSX3('OHB_VLNAC')[2]
Local cQuery     := ""
Local cQAlias    := ""
Local cFil       := ""

If !_lExecutou .Or. !Empty(xFilial("OHB")) // Se não executou nenhuma vez OU não é compartilhada a tabela OHB
	DbSelectArea("OHB")
	cQAlias := GetNextAlias()

	cQuery :=  "SELECT OHB.R_E_C_N_O_ RECNO  "
	cQuery +=    "FROM "+RetSqlName("OHB")+" OHB "
	cQuery +=   "WHERE OHB.OHB_FILIAL = '"+ xFilial("OHB") +"'"
	cQuery +=     "AND OHB.D_E_L_E_T_ = ' ' "

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN", TcGenQry(,,cQuery), cQAlias, .T., .T.)

	While (cQAlias)->(!Eof())
		OHB->( DbGoTo((cQAlias)->RECNO) )

		Do Case
			Case OHB->OHB_CMOELC == cMoedaNac
				nVlrNac := OHB->OHB_VALOR

			Case OHB->OHB_CMOEC == cMoedaNac
				nVlrNac := OHB->OHB_VALORC

			Otherwise
				nVlrNac := JA201FConv(cMoedaNac, OHB->OHB_CMOELC, OHB->OHB_VALOR, "8", OHB->OHB_DTLANC, , , , , , "2", nDecimal )[1]
		EndCase

		RecLock( "OHB", .F.)
		OHB->OHB_VLNAC := nVlrNac
		OHB->(MsUnLock())

		(cQAlias)->(DbSkip())
	EndDo
	(cQAlias)->( DbcloseArea() )
EndIf

RestArea( aArea )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JURPFS4681()
Atualizar o valor do campo novo NUH_GROSUP com o valor do campo antigo NUH_GLOSUP

@author Bruno Ritter
@since 17/04/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Static Function JURPFS4681()
Local aArea      := GetArea()
Local cQuery     := ""
Local cQAlias    := ""

If !_lExecutou
	DbSelectArea("NUH")
	cQAlias := GetNextAlias()

	cQuery :=  "SELECT NUH.R_E_C_N_O_ RECNO  "
	cQuery +=    " FROM "+RetSqlName("NUH")+" NUH "
	cQuery +=   " WHERE NUH.NUH_GLOSUP > 0 "
	cQuery +=     " AND NUH.NUH_GROSUP = 0 "
	cQuery +=     " AND NUH.D_E_L_E_T_ = ' ' "

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN", TcGenQry(,,cQuery), cQAlias, .T., .T.)

	While (cQAlias)->(!Eof())
		NUH->( DbGoTo((cQAlias)->RECNO) )

		RecLock( "NUH", .F.)
		NUH->NUH_GROSUP := NUH->NUH_GLOSUP
		NUH->(MsUnLock())

		(cQAlias)->(DbSkip())
	EndDo
	(cQAlias)->( DbcloseArea() )
EndIf

RestArea( aArea )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JURPFS4888()
Preenche os escritórios na nova tabela

@author Bruno Ritter
@since 24/04/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Static Function JURPFS4888()
Local aArea      := GetArea()
Local cQueryNS7  := ""
Local cAliasNS7  := ""
Local cQuerySA6  := ""
Local cAliasSA6  := ""
Local cQueryOHK  := ""
Local cAliasOHK  := ""

If !_lExecutou

	cAliasOHK := GetNextAlias()
	cQueryOHK :=   "SELECT COUNT(OHK.R_E_C_N_O_) CONTA FROM "+RetSqlName("OHK")+" OHK "
	cQueryOHK := ChangeQuery(cQueryOHK)
	dbUseArea(.T.,"TOPCONN", TcGenQry(,,cQueryOHK), cAliasOHK, .T., .T.)

	If (cAliasOHK)->(!Eof()) .And. (cAliasOHK)->CONTA == 0

		cAliasNS7 := GetNextAlias()
		cQueryNS7 :=  "SELECT NS7.R_E_C_N_O_ RECNO  "
		cQueryNS7 +=    " FROM "+RetSqlName("NS7")+" NS7 "
		cQueryNS7 +=   " WHERE NS7.NS7_EMITEF = '1' "
		cQueryNS7 +=     " AND NS7.NS7_ATIVO = '1' "
		cQueryNS7 +=     " AND NS7.D_E_L_E_T_ = ' ' "
		cQueryNS7 := ChangeQuery(cQueryNS7)
		dbUseArea(.T.,"TOPCONN", TcGenQry(,,cQueryNS7), cAliasNS7, .T., .T.)

		cAliasSA6 := GetNextAlias()
		cQuerySA6 :=  "SELECT SA6.R_E_C_N_O_ RECNO  "
		cQuerySA6 +=    " FROM "+RetSqlName("SA6")+" SA6 "
		cQuerySA6 +=   " WHERE SA6.A6_BLOCKED = '2' "
		cQuerySA6 +=     " AND SA6.D_E_L_E_T_ = ' ' "
		cQuerySA6 := ChangeQuery(cQuerySA6)
		dbUseArea(.T.,"TOPCONN", TcGenQry(,,cQuerySA6), cAliasSA6, .T., .T.)

		While(cAliasSA6)->(!Eof())
			SA6->( DbGoTo((cAliasSA6)->RECNO) )

			(cAliasNS7)->(DbGoTop())
			While(cAliasNS7)->(!Eof())
				NS7->( DbGoTo((cAliasNS7)->RECNO) )

				RecLock( "OHK", .T.)
					OHK->OHK_CESCRI := NS7->NS7_COD
					OHK->OHK_CBANCO := SA6->A6_COD
					OHK->OHK_CAGENC := SA6->A6_AGENCIA
					OHK->OHK_CCONTA := SA6->A6_NUMCON
				OHK->(MsUnLock())

				(cAliasNS7)->(DbSkip())
			EndDo

			(cAliasSA6)->(DbSkip())
		EndDo
		(cAliasSA6)->( DbcloseArea() )
		(cAliasNS7)->( DbcloseArea() )

	EndIf
EndIf

RestArea( aArea )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JURPFS5132
Ajusta o tipo de conta das naturezas que possuem vínculo com banco

@author  Jonatas Martins
@since   30/04/2018
@version 12.1.17
/*/
//------------------------------
Static Function JURPFS5132()
	Local cAlsSED := GetNextAlias()
	
	BeginSql Alias cAlsSED
		SELECT R_E_C_N_O_ SEDREC
		FROM %Table:SED%
		WHERE ED_BANCJUR = "1" // 1 - Sim
			AND ED_TPCOJR <> "1"
			AND %NotDel%
	EndSql
	
	While (cAlsSED)->( ! Eof() )
		SED->( DbGoTo( (cAlsSED)->SEDREC ) )
		RecLock("SED", .F.)
		SED->ED_TPCOJR := "1" // "1 - Banco/Caixa"
		SED->( MsUnLock() )
		(cAlsSED)->( DbSkip() )
	End
	
	(cAlsSED)->( DbCloseArea() )

Return Nil



//-------------------------------------------------------------------
/*/{Protheus.doc} JURPFS4895()
Remover a regra de preenchimento de banco, agencia e conta da tabela de cliente

@author Luciano Pereira do Santos
@since 02/05/2018
@version 12.1.21
/*/
//-------------------------------------------------------------------
Static Function JURPFS4895()
Local aArea      := GetArea()
Local cQuery     := ""
Local cQAlias    := ""

If !_lExecutou
	DbSelectArea("NTZ")
	cQAlias := GetNextAlias()

	cQuery :=  "SELECT NTZ.R_E_C_N_O_ RECNO  "
	cQuery +=    " FROM "+RetSqlName("NTZ")+" NTZ "
	cQuery +=   " WHERE NTZ.NTZ_ORIGEM IN ('NUH_CAGENC', 'NUH_CBANCO') "
	cQuery +=     " AND NTZ.NTZ_PROPRI = 'S' "
	cQuery +=     " AND NTZ.D_E_L_E_T_ = ' ' "

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN", TcGenQry(,,cQuery), cQAlias, .T., .T.)

	While (cQAlias)->(!Eof())
		NTZ->( DbGoTo((cQAlias)->RECNO) )

		RecLock( "NTZ", .F.)
		NTZ->(DBDelete())
		NTZ->(MsUnLock())

		(cQAlias)->(DbSkip())
	EndDo
	(cQAlias)->( DbcloseArea() )
EndIf

RestArea( aArea )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JURPFS5087()
Ajusta modo de edição dos campos da junção de contratos 

@author  Jonatas Martins
@since   03/05/2018
@version 12.1.21
@obs     Remove função "INCLUI" do X3_WHEN nos campos 
         NW2_CGRUPO, NW2_CCLIEN e NW2_CLOJA
/*/
//-------------------------------------------------------------------
Static Function JURPFS5087()
	Local aSX3     := {}
	Local aSX3Old  := {}
	Local aSX3Estr := {} 

	If ! MpDicInDb() // Verifica se utiliza dicionário no banco de dados
		aSX3Estr := {"X3_ARQUIVO", "X3_CAMPO", "X3_WHEN"}
		
		Aadd(aSX3, {"NW2", "NW2_CGRUPO", ""})
		Aadd(aSX3, {"NW2", "NW2_CCLIEN", ""})
		Aadd(aSX3, {"NW2", "NW2_CLOJA" , ""})
		
		AtuSX3(aSX3, aSX3Estr, aSX3Old)
	EndIf

Return Nil
