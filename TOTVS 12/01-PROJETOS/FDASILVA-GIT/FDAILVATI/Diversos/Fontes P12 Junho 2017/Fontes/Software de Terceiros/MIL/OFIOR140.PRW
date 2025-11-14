// …ÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕÕª
// ∫ Versao ∫ 45     ∫
// »ÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕÕº

#Include "protheus.ch"
#Include "Fileio.ch"
#Include "OFIOR140.CH"


///////////////////////////////
// Posicoes dos valores       //
////////////////////////////////
Static NUMOSV1 := 1  , DATABE1 := 2  , HORABE1 := 3  , FUNABE1 := 4  , PROVEI1 := 5  , LOJVEI1 := 6  ,;
       NOMCLI1 := 7  , ENDCLI1 := 8  , CIDCLI1 := 9  , UFCLI1  := 10 , TELCLI1 := 11 , CODMAR1 := 12 ,;
       MODVEI1 := 13 , ANOCOR1 := 14 , CHASSI1 := 15 , PLAVEI1 := 16 , CODFRO1 := 17 , FIL_VO1 := 18 ,;
       KM1 := 19
Static TIPTEM2 := 1  , FATPAR2 := 2  , FATLOJ2 := 3  , FATNOM2 := 4  , FUNFEC2 := 5  , DATDIS2 := 6  ,;
       DATFEC2 := 7  , DATCAN2 := 8  , NUMNFI2 := 9  , VLRPEC2 := 10 , TEMPAD2 := 11 , TEMTRA2 := 12 ,;
       TEMCOB2 := 13 , TEMVEN2 := 14 , VLRSRV2 := 15 , DEPGAR2 := 16 , DEPINT2 := 17
Static TIPTEM3 := 1  , NOSNUM3  := 2 , GRUITE3 := 3  , CODITE3 := 4  , DESITE3 := 5  , QTDITE3 := 6  ,;
       PROREQ3 := 7  , FORMULP3 := 8 , VLRPEC3 := 9  , VLRTOT3 := 10
Static TIPTEM4 := 1  , TIPSER4 := 2  , GRUSER4 := 3  , CODSER4 := 4  , DESSER4 := 5  , CODPRO4 := 6  ,;
       NOMPRO4 := 7  , TEMPAD4 := 8  , TEMTRA4 := 9  , TEMCOB4 := 10 , TEMVEN4 := 11 , VLRSER4 := 12

////////////////////////////////
// Posicoes dos resumidos     //
////////////////////////////////
Static RTIPTEM1 := 1 , RDESTTE1 := 2 , RQTDITE1 := 3 , RVLRPEC1 := 4  , RTEMPAD1 := 5  , RTEMTRA1 := 6  ,;
       RTEMCOB1 := 7 , RTEMVEN1 := 8 , RVLRSER1 := 9 , RQTDOSV1 := 10 , RTIPOSV1 := 11 , RQTDTIP1 := 12
Static RTIPTEM2 := 1 , RDESTTE2 := 2 , RQTDITE2 := 3 , RVLRPEC2 := 4  , RTEMPAD2 := 5  , RTEMTRA2 := 6  ,;
       RTEMCOB2 := 7 , RTEMVEN2 := 8 , RVLRSER2 := 9 , RQTDOSV2 := 10 , RTIPOSV2 := 11 , RQTDTIP2 := 12

////////////////////////////////
// Posicoes dos Departamentos //
////////////////////////////////
Static DDEPTO1  := 1 , DDESDEP1 := 2 , DQTDITE1 := 3 , DVLRPEC1 := 4  , DTEMPAD1 := 5  , DTEMTRA1 := 6  ,;
       DTEMCOB1 := 7 , DTEMVEN1 := 8 , DVLRSER1 := 9 , DQTDOSV1 := 10 , DSITTPO1 := 11
Static DQTDITE2 := 3 , DVLRPEC2 := 4 , DTEMPAD2 := 5 , DTEMTRA2 := 6  , DTEMCOB2 := 7  ,;
       DTEMVEN2 := 8 , DVLRSER2 := 9 , DQTDOSV2 := 10
Static DDEPTO2  := 1 , DDESDEP2 := 2 , DSITTPO2 := 11

////////////////////////////////
// Posicoes dos parametros    //
////////////////////////////////
Static PAR01 := 1  , PAR02 := 2  , PAR03 := 3  , PAR05 := 4  , PAR06 := 5  , PAR07 := 6  ,;
       PAR08 := 7  , PAR09 := 8  , PAR10 := 9  , PAR11 := 10 , PAR12 := 11 , PAR13 := 12 ,;
       PAR14 := 13 , PAR15 := 14 , PAR16 := 15 , PAR18 := 16 , PAR19 := 17

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥ OFIOR140 ≥ Autor ≥ Emilton/Fabio         ≥ Data ≥ 21/11/00 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Relatorio de Ordens de Servico                             ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function OFIOR140()

Local cDesc1     := STR0001 //Impressao de Ordens de Servico
Local cDesc2     := ""
Local cDesc3     := ""
Local cAlias     := "VO1"
Local aRegistros := {}
Private aQtdOS   := {{"",""}}
Private nqtiptem :=0
Private nLin     := 1
Private m_Pag    := 1
Private aPag     := 1
Private nIte     := 1
Private aReturn  := { STR0002, 1,STR0003, 2, 2, 1, "",1 } //Zebrado###Administracao
Private cTamanho := "M" // P/M/G
Private Limite   := 132 // 80/132/220
Private aOrdem   := {}  // Ordem do Relatorio
Private cTitulo  := STR0004 //Ordens de Servico
Private cNomProg := "OFIOR140"
Private cNomeRel := "OFIOR140"
Private nLastKey := 0
Private cPerg	 := "OFR140"
Private lA1_IBGE := IIf(SA1->(FieldPos("A1_IBGE"))#0,.t.,.f.)
Private lImpr    := .f.

//////////////////////////////////////////////////////////////////////////////////
// Necessario carregar valores nas variaveis para nao dar WARNING de compilacao //
//////////////////////////////////////////////////////////////////////////////////
DDEPTO2  := 1
DDESDEP2 := 2
DSITTPO2 := 11
PAR01    := 1
PAR02    := 2
PAR03    := 3
PAR05    := 4
PAR06    := 5
PAR07    := 6
PAR08    := 7
PAR09    := 8
PAR10    := 9
PAR11    := 10
PAR12    := 11
PAR13    := 12
PAR14    := 13
PAR15    := 14
PAR16    := 15
PAR18    := 16
PAR19    := 17
//////////////////////////////////////////////////////////////////////////////////

ValidPerg()

// WorkFlow
If ( ExistBlock("WFPARAM") )
	cNomeRel := ExecBlock("WFPARAM",.f.,.f., { cNomeRel } )
EndIf

cNomeRel := SetPrint(cAlias,cNomeRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.f.,,,cTamanho)
If nLastKey == 27
	Return
Endif
PERGUNTE("OFR140",.F.)

SetDefault(aReturn,cAlias)

RptStatus( { |lEnd| ImpOR140(@lEnd,cNomeRel,cAlias) } , cTitulo )

If lImpr
	If aReturn[5] == 1
		OurSpool( cNomeRel )
	EndIf
Else
	MsgAlert(STR0060,STR0061)  //Nao existem dados para este relatorio! # Atencao
EndIf

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥ ImpOR140 ∫Autor  ≥Fabio               ∫ Data ≥  06/13/01   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Impressao                                                  ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function ImpOR140(lEnd,cNomeRel,cAlias)

Local i := 0
Local nx := 0 , aSomas := {} , cTpFechados := "" , aTpFechados := {} , nBarra := 0
Local bValid := {|cCampox,xValorx,nRetornox,cxAdcionais| ( cCampo := cCampox , xValor := xValorx , nRetorno := nRetornox , cAdcionais := cxAdcionais ) , IIf( !Empty( &( cCampo ) ) , &( aValid[ &( Substr( cCampo , 4 ) ) , nRetorno ] ) , IIf(nRetorno==2,.t.,&(cCampo)) ) }
Local bVetPrint := { |nTotal,nCampo,nOpcao,cPosicao| IIf( cPosicao # "P" , aVetPrint[ nTotal , nCampo , nOpcao ] , nCampo ) }
Local bResumido := { |nTotal,nCampo,nOpcao,cPosicao| IIf( cPosicao # "P" , aResumido[ nTotal , nCampo , nOpcao ] , nCampo ) }
Local bDepto    := { |nTotal,nCampo,nOpcao,cPosicao| IIf( cPosicao # "P" , aDepto[    nTotal , nCampo , nOpcao ] , nCampo ) }
Local cQuery    := ""
Local nl := 0
Local lFilVO3VO4 := .f. // Controla se no SELECT principal vai ser utilizado VO3/VO4

// Variaveis utilizadas para filtro de Filial no Relatorio 
Local cFilOld	:= cFilAnt	// Grava a filial atual 
Local aSM0		:= FWLoadSM0()
Local cFilDe
Local cFilAte
Local nCntFil
//
Local cFilVV1   := ""
Local cFilVV2   := ""
Local cFilVVC   := ""
Local cFilSA1   := ""
Local cFilVE4   := ""
Local cFilVOI   := ""
Local cFilSX5   := ""
Local cFilSB1   := ""
Local cFilVOK   := ""
Local cFilVO6   := ""
Local cFilVO1   := ""
Local cFilVO2   := ""
Local cFilVO3   := ""
Local cFilVO4   := ""
Local cFilVAI   := ""

Local cNomeXls  := __RelDir+cNomeRel+".XLS"   // Monta nome do XLS
Local cTempXls  := ""
Local cS__LocalDriver := __LocalDriver   && Salva o drive
Local cTcp      := ""
Local cIPServer := ""
Local cDiret    := ""
Local cArq      := ""
Local _aStru    := {}

//
Private cQAlVO1 := "SQLVO1" // VO1
Private cQAlVO3 := "SQLVO3" // VO3
Private cQAlVO4 := "SQLVO4" // VO4
Private cQAlVV1 := "SQLVV1" // VV1
Private aValid  := {} , aVetPrint := {} , aResumido := {} , aDepto := {} , nLin := 0
Private cCampo  := "" , nTotal := 0 , nOpcao := 0 , cPosicao := "" , xValor := 0 , nRetorno := 0 , cAdcionais := ""
Private aCodSer := {} , aTipOsv := {}
Private aTipSer := {}

Private nqtOs := 0

// Vetor de configuracao do Resumido
Aadd( aResumido , { {} , { STR0005 , STR0006 , STR0007 , STR0008 , STR0009 , STR0010 , STR0011 , STR0012 , STR0013 , STR0062 , STR0063 , STR0064 } , { "TIPTEM" , "DESTTE" , "QTDITE" , "VLRPEC" , "TEMPAD" , "TEMTRA" , "TEMCOB" , "TEMVEN" , "VLRSER" , "QTDOSV" , "TIPOSV" , "QTDTIP" } } ) //"Tipo de Tempo"###"Descricao"###"Qtde."###"Pecas"###"TpoPad"###"TpoTra"###"TpoCob"###"TpoVen"###"Servicos"###"Qtd Tp"###"Tip Os"###"Qtd Os"
Aadd( aResumido , { {} , { STR0005 , STR0006 , STR0007 , STR0008 , STR0009 , STR0010 , STR0011 , STR0012 , STR0013 , STR0062 , STR0063 , STR0064 } , { "TIPTEM" , "DESTTE" , "QTDITE" , "VLRPEC" , "TEMPAD" , "TEMTRA" , "TEMCOB" , "TEMVEN" , "VLRSER" , "QTDOSV" , "TIPOSV" , "QTDTIP" } } ) //"Tipo de Tempo"###"Descricao"###"Qtde."###"Pecas"###"TpoPad"###"TpoTra"###"TpoCob"###"TpoVen"###"Servicos"###"Qtd Tp"###"Tip Os"###"Qtd Os"
Aadd( aResumido[2,1] , { "" , "" ,0,0,0,0,0,0,0,0,"",0 } )

// Vetor de configuracao do Departamento
Aadd( aDepto , { {} , { STR0065 , STR0006 , STR0007 , STR0008 , STR0009 , STR0010 , STR0011 , STR0012 , STR0013 , STR0064 } , { "DEPTO" , "DESDEP" , "QTDITE" , "VLRPEC" , "TEMPAD" , "TEMTRA" , "TEMCOB" , "TEMVEN" , "VLRSER" , "QTDOSV" , "SITTPO" } } ) //"Departamento"###"Descricao"###"Qtde."###"Pecas"###"TpoPad"###"TpoTra"###"TpoCob"###"TpoVen"###"Servicos"###"Qtd Os"
Aadd( aDepto , { {} , { STR0065 , STR0006 , STR0007 , STR0008 , STR0009 , STR0010 , STR0011 , STR0012 , STR0013 , STR0064 } , { "DEPTO" , "DESDEP" , "QTDITE" , "VLRPEC" , "TEMPAD" , "TEMTRA" , "TEMCOB" , "TEMVEN" , "VLRSER" , "QTDOSV" , "SITTPO" } } ) //"Departamento"###"Descricao"###"Qtde."###"Pecas"###"TpoPad"###"TpoTra"###"TpoCob"###"TpoVen"###"Servicos"###"Qtd Os"
Aadd( aDepto[2,1] , { "" , "" ,0,0,0,0,0,0,0,0,"" } )

//<<<< Filtra o VO1 de acordo com o VO3 e VO4 >>>>//
lFilVO3VO4 := .f.
If !Empty(Left(MV_PAR01,4)) .Or. ;	// Filtra por TT
   MV_PAR02 == 2 .Or. ;		// Imprime TT Aberto 
   MV_PAR04 <> 1 .Or. ;		// Filtra pela data de Liberacao/Fechamento/Cancelamento
   !Empty(MV_PAR09) .Or. ;	// Cliente Faturar Para
   !Empty(MV_PAR10) .Or. ;	// Loja Faturar Para 
   !Empty(MV_PAR15) .Or. ;	// Consultor Fechamento
   !Empty(MV_PAR16) .Or. ;	// Produtivo 
   !Empty(MV_PAR18) .Or. ;	// Tipo de Servico DE
   !Empty(MV_PAR19)			// Tipo de Servico ATE
   
	lFilVO3VO4 := .t.
   
EndIf


//////////////////////////////
// Cria arquivo de trabalho para exportar para o excel
/////////////////////////////
If MV_PAR26 == 2

	Dele File (cNomeXls)
	
	_aStru := {}
	aadd( _aStru , { STR0093 , "C" , 8  , 0 } )
	aadd( _aStru , { STR0094 , "D" , 8  , 0 } )
	aadd( _aStru , { STR0095 , "N" , 5  , 0 } )
	aadd( _aStru , { STR0096 , "C" , 6  , 0 } )
	aadd( _aStru , { STR0151 , "N" , 8  , 0 } )
	aadd( _aStru , { STR0097 , "C" , 6  , 0 } )
	aadd( _aStru , { STR0098 , "C" , 2  , 0 } )
	aadd( _aStru , { STR0099 , "C" , 30 , 0 } )
	aadd( _aStru , { STR0100 , "C" , 6  , 0 } )
	aadd( _aStru , { STR0101 , "C" , 30 , 0 } )
	aadd( _aStru , { STR0102 , "C" , 30 , 0 } )
	aadd( _aStru , { STR0103 , "C" , 2  , 0 } )
	aadd( _aStru , { STR0104 , "C" , 15 , 0 } )

	aadd( _aStru , { STR0105 , "C" , 2  , 0 } )
	aadd( _aStru , { STR0106 , "C" , 3  , 0 } )
	aadd( _aStru , { STR0107 , "C" , 30 , 0 } )
	aadd( _aStru , { STR0108 , "C" , 8  , 0 } )
	aadd( _aStru , { STR0109 , "C" , 30 , 0 } )
	aadd( _aStru , { STR0110 , "C" , 6  , 0 } )
	aadd( _aStru , { STR0111 , "C" , 25 , 0 } )
	aadd( _aStru , { STR0112 , "C" , 10 , 0 } )
	aadd( _aStru , { STR0113 , "C" , 7  , 0 } )

	aadd( _aStru , { STR0114 , "C" , 4  , 0 } )
	aadd( _aStru , { STR0115 , "C" , 6  , 0 } )
	aadd( _aStru , { STR0116 , "C" , 2  , 0 } )
	aadd( _aStru , { STR0117 , "C" , 30 , 0 } )
	aadd( _aStru , { STR0118 , "C" , 2  , 0 } )
	aadd( _aStru , { STR0119 , "C" , 2  , 0 } )
	aadd( _aStru , { STR0120 , "C" , 6  , 0 } )
	aadd( _aStru , { STR0121 , "D" , 8  , 0 } )
	aadd( _aStru , { STR0122 , "D" , 8  , 0 } )
	aadd( _aStru , { STR0123 , "D" , 8  , 0 } )
	aadd( _aStru , { STR0124 , "C" , 9  , 0 } )
	aadd( _aStru , { STR0125 , "N" , 12 , 2 } )
	aadd( _aStru , { STR0126 , "N" , 5  , 0 } )
	aadd( _aStru , { STR0127 , "N" , 5  , 0 } )
	aadd( _aStru , { STR0128 , "N" , 5  , 0 } )
	aadd( _aStru , { STR0129 , "N" , 5  , 0 } )
	aadd( _aStru , { STR0130 , "N" , 12 , 2 } )

	aadd( _aStru , { STR0131 , "C" , 8  , 0 } )
	aadd( _aStru , { STR0132 , "C" , 4  , 0 } )
	aadd( _aStru , { STR0133 , "C" , 27 , 0 } )
	aadd( _aStru , { STR0134 , "C" , 30 , 0 } )
	aadd( _aStru , { STR0135 , "N" , 8  , 2 } )
	aadd( _aStru , { STR0136 , "C" , 6  , 0 } )
	aadd( _aStru , { STR0137 , "C" , 6  , 0 } )
	aadd( _aStru , { STR0138 , "N" , 12 , 2 } )
	aadd( _aStru , { STR0139 , "N" , 12 , 2 } )

	aadd( _aStru , { STR0140 , "C" , 3  , 0 } )
	aadd( _aStru , { STR0141 , "C" , 2  , 0 } )
	aadd( _aStru , { STR0142 , "C" , 15 , 0 } )
	aadd( _aStru , { STR0143 , "C" , 30 , 0 } )
	aadd( _aStru , { STR0144 , "C" , 6  , 0 } )
	aadd( _aStru , { STR0145 , "C" , 30 , 0 } )
	aadd( _aStru , { STR0146 , "N" , 5  , 0 } )
	aadd( _aStru , { STR0147 , "N" , 5  , 0 } )
	aadd( _aStru , { STR0148 , "N" , 5  , 0 } )
	aadd( _aStru , { STR0149 , "N" , 5  , 0 } )
	aadd( _aStru , { STR0150 , "N" , 12 , 2 } )

	__LocalDriver := "DBFCDXADS"   && Utiliza o drive DBF porque o ctree da conflito com o excel, nao abre a planilha.
	
	cTempXls := CriaTrab(_aStru, .T.)
	DbUseArea(.T.,__LocalDriver,cTempXls,"TMP140",.F.,.F.)
	
	__LocalDriver := cS__LocalDriver  && Restaura drive padrao.
		
EndIf


/*
mv_par01 = tipo de tempo
mv_par02 = status da OS
			1-todos
			2-aberta
			3-liberada
			4-fechada
			5-cancelada
mv_par03 = tipo de relatorio
			1-resumido
			2-sintetico
			3-analitico
mv_par04 = data ser considerada
			1-abertura
			2-liberacao
			3-fechamento
			4-cancelamento
mv_par05 = data inicial
mv_par06 = data final
mv_par07 = OS inicial
mv_par08 = OS final
mv_par09 = cliente
mv_par10 = loja
mv_par11 = marca
mv_par12 = modelo
mv_par13 = identificacao do veiculo
mv_par14 = consultor da abertura
mv_par15 = consultor do fechamento
*/

// Filtro de Filial 
If !Empty(MV_PAR24) .or. !Empty(MV_PAR25)
	cFilDe  := MV_PAR24
	cFilAte := MV_PAR25
Else
	cFilDe  := cFilAnt
	cFilAte := cFilAnt
EndIf
//

// Array para validar a Pergunte
Aadd(aValid, { "MV_PAR01" , "MV_PAR01 == xValor" 		, "MV_PAR01" } )
Aadd(aValid, { "MV_PAR02" , "FS_VALSTATUS(xValor)" , "xValor"  } )
Aadd(aValid, { "MV_PAR03" , "MV_PAR03 == xValor" 		, "MV_PAR03" } )
Aadd(aValid, { "MV_PAR05" , "!( Substr('#DATABE#DATDIS#DATFEC#DATCAN', ( (MV_PAR04)*7 )-5 , 6 ) $ cAdcionais ) .Or. xValor >= MV_PAR05" , "IIf( Substr('#DATABE#DATDIS#DATFEC#DATCAN', ( (MV_PAR04)*7 )-5 , 6 ) $ cAdcionais , xValor , Ctod('  /  /  ') )" } )
Aadd(aValid, { "MV_PAR06" , "!( Substr('#DATABE#DATDIS#DATFEC#DATCAN', ( (MV_PAR04)*7 )-5 , 6 ) $ cAdcionais ) .Or. xValor <= MV_PAR06" , "IIf( Substr('#DATABE#DATDIS#DATFEC#DATCAN', ( (MV_PAR04)*7 )-5 , 6 ) $ cAdcionais , xValor , Ctod('  /  /  ') )" } )
Aadd(aValid, { "MV_PAR07" , "xValor >= MV_PAR07" 		, "xValor" } )
Aadd(aValid, { "MV_PAR08" , "xValor <= MV_PAR08" 		, "xValor" } )
Aadd(aValid, { "MV_PAR09" , "MV_PAR09 == xValor" 		, "xValor" } )
Aadd(aValid, { "MV_PAR10" , "MV_PAR10 == xValor" 		, "xValor" } )
Aadd(aValid, { "MV_PAR11" , "MV_PAR11 == xValor" 		, "xValor" } )
Aadd(aValid, { "MV_PAR12" , "MV_PAR12 == xValor" 		, "xValor" } )
Aadd(aValid, { "MV_PAR13" , "MV_PAR13 == xValor"	 	, "xValor" } )
Aadd(aValid, { "MV_PAR14" , "MV_PAR14 == xValor"		, "xValor" } )
Aadd(aValid, { "MV_PAR15" , "MV_PAR15 == xValor" 		, "xValor" } )
Aadd(aValid, { "MV_PAR16" , "MV_PAR16 == xValor" 		, "xValor" } )
Aadd(aValid, { "MV_PAR18" , "xValor >= MV_PAR18" 		, "xValor" } )
Aadd(aValid, { "MV_PAR19" , "xValor <= MV_PAR19" 		, "xValor" } )

FG_POSVEI("MV_PAR13","VV1->VV1_CHAINT")

For nCntFil := 1 to Len(aSM0)

	// Filtro de Filial
	If !(aSM0[nCntFil,1] == cEmpAnt .and. (aSM0[nCntFil,2] >= cFilDe .and. aSM0[nCntFil,2] <= cFilAte))
		Loop
	EndIf
	//
	
	// Altera filial corrente...
	cFilAnt :=	aSM0[nCntFil,2]
	//

	cFilVV1 := xFilial("VV1")
	cFilVV2 := xFilial("VV2")
	cFilVVC := xFilial("VVC")
	cFilSA1 := xFilial("SA1")
	cFilVE4 := xFilial("VE4")
	cFilVOI := xFilial("VOI")
	cFilSX5 := xFilial("SX5")
	cFilSB1 := xFilial("SB1")
	cFilVOK := xFilial("VOK")
	cFilVO6 := xFilial("VO6")
	cFilVAI := xFilial("VAI")
	cFilVO1 := xFilial("VO1")
	cFilVO2 := xFilial("VO2")
	cFilVO3 := xFilial("VO3")
	cFilVO4 := xFilial("VO4")

	cQuery := "SELECT VO1.VO1_NUMOSV, VO1.R_E_C_N_O_ RECVO1 "
	cQuery += "FROM " + RetSqlName( "VO1" ) + " VO1 "

	// Filtro por Marca de Veiculo ou Modelo 
	If !Empty(MV_PAR11) .or. !Empty(MV_PAR12)
		cQuery += " JOIN " + RetSqlName("VV1") + " VV1 ON VV1.VV1_FILIAL = '" + cFilVV1 + "' AND VV1_CHAINT = VO1_CHAINT AND VV1.D_E_L_E_T_ = ' '"
	EndIf
	//

	// Utiliza requisicao de peca/servico para filtrar ...
	If lFilVO3VO4
		cQuery += " LEFT JOIN " + RetSqlName("VO2") + " VO2 ON VO2_FILIAL = '" + cFilVO2 + "' AND VO2_NUMOSV = VO1_NUMOSV AND VO2.D_E_L_E_T_ = ' ' "
		cQuery += " LEFT JOIN " + RetSqlName("VO3") + " VO3 ON VO3_FILIAL = '" + cFilVO3 + "' AND VO3_NOSNUM = VO2_NOSNUM AND VO3.D_E_L_E_T_ = ' ' "
		cQuery += " LEFT JOIN " + RetSqlName("VO4") + " VO4 ON VO4_FILIAL = '" + cFilVO4 + "' AND VO4_NOSNUM = VO2_NOSNUM AND VO4.D_E_L_E_T_ = ' ' "
	EndIf
	//

	cQuery += "WHERE VO1.VO1_FILIAL = '" + cFilVO1 + "' AND "
	If !Empty( MV_PAR07 )
		cQuery += "VO1.VO1_NUMOSV>='"+MV_PAR07+"' AND "
	EndIf
	If !Empty( MV_PAR08 )
		cQuery += "VO1.VO1_NUMOSV<='"+MV_PAR08+"' AND "
	EndIf
	If MV_PAR04 == 1 // Considera pela data de Abertura 
		cQuery += "VO1.VO1_DATABE>='"+dtos(MV_PAR05)+"' AND VO1.VO1_DATABE<='"+dtos(MV_PAR06)+"' AND "
	EndIf
	If !Empty(MV_PAR13)
		cQuery += "VO1.VO1_CHAINT='"+MV_PAR13+"' AND "
	EndIf
	If !Empty(MV_PAR14)
		cQuery += "VO1.VO1_FUNABE='"+MV_PAR14+"' AND "
	EndIf
	cQuery +="VO1.D_E_L_E_T_=' ' AND "

	// Filtro por Marca de Veiculo 
	If !Empty(MV_PAR11)
		cQuery += "VV1.VV1_CODMAR='"+MV_PAR11+"' AND "
	EndIf
	//

	// Filtro por Modelo do Veiculo 
	If !Empty(MV_PAR12)
		cQuery += "VV1.VV1_MODVEI='"+MV_PAR12+"' AND "
	EndIf
	//

	// Utiliza requisicao de peca/servico para filtrar ...
	If lFilVO3VO4

		cQuery += " ("
		
		// Lista OS's sem requisicao 
		If MV_PAR20 == 2
			cQuery += " ( VO2_FILIAL IS NULL ) OR "
		EndIf
		//
		
		cQuery += " ("
		
		// -------------------- //
		//  FILTRO DE PECAS     //
		// -------------------- //
		
		cQuery += " VO2.VO2_TIPREQ = 'P' AND "

		// Filtro por Tipo de Tempo 
		If !Empty(Left(MV_PAR01,4))
			cQuery += "VO3.VO3_TIPTEM IN " + FormatIN(Alltrim(MV_PAR01),"/") + " AND "
		EndIf
		
		// Filtro por Status do Tipo de Tempo 
		Do Case
		Case MV_PAR02 == 2 // Tipo de Tempo Aberto
			cQuery += "VO3.VO3_DATDIS = ' ' AND VO3.VO3_DATFEC = ' ' AND VO3.VO3_DATCAN = ' ' AND "
		Case MV_PAR02 == 3 // Tipo de Tempo Liberado
			cQuery += "VO3.VO3_DATDIS <> ' ' AND VO3.VO3_DATFEC = ' ' AND VO3.VO3_DATCAN = ' ' AND "
		Case MV_PAR02 == 4 // Tipo de Tempo Fechado
			cQuery += "VO3.VO3_DATDIS <> ' ' AND VO3.VO3_DATFEC <> ' ' AND VO3.VO3_DATCAN = ' ' AND "
		Case MV_PAR02 == 5 // Tipo de Tempo Cancelado
			cQuery += "VO3.VO3_DATCAN <> ' ' AND "
		End Case
		//
			

		// Filtro por Data a Ser Considerada	
		Do Case
		Case MV_PAR04 == 2 // Data de Liberacao
			cQuery += "VO3.VO3_DATDIS >= '" + DtoS(MV_PAR05) + "' AND VO3.VO3_DATDIS <= '" + DtoS(MV_PAR06) + "' AND "
		Case MV_PAR04 == 3 // Data de Fechamento 
			cQuery += "VO3.VO3_DATFEC >= '" + DtoS(MV_PAR05) + "' AND VO3.VO3_DATFEC <= '" + DtoS(MV_PAR06) + "' AND "
		Case MV_PAR04 == 4 // Data de Cancelamento
			cQuery += "VO3.VO3_DATCAN >= '" + DtoS(MV_PAR05) + "' AND VO3.VO3_DATCAN <= '" + DtoS(MV_PAR06) + "' AND "
		End Case   
		//
		
		// Filtro por Faturar Para 
		If !Empty(MV_PAR09) .or. !Empty(MV_PAR10)
			cQuery += "VO3.VO3_FATPAR = '" + MV_PAR09 + "' AND VO3.VO3_LOJA = '" + MV_PAR10 + "' AND "
		EndIf 
		//
		
		// Filtro por Consultor de Fechamento 
		If !Empty(MV_PAR15)
			cQuery += "VO3.VO3_FUNFEC = '" + MV_PAR15 + "' AND "
		EndIf
		//
		
		// Filtro por Produtivo 
		If !Empty(MV_PAR16)
			cQuery += "VO3.VO3_PROREQ = '" + MV_PAR16 + "' AND "
		EndIf
		//
		
		// Filtro por departamento interno
		If !Empty(MV_PAR21)
			cQuery += "VO3.VO3_DEPINT = '" + MV_PAR21 + "' AND "
		EndIf
		//
		
		// Filtro por departamento de garantia 
		If !Empty(MV_PAR22)
			cQuery += "VO3.VO3_DEPGAR = '" + MV_PAR22 + "' AND "
		EndIf
		//

		// Remove o ultimo AND antes de fechar o ")"
		If Right(AllTrim(cQuery),3) == "AND"
			cQuery := AllTrim(cQuery)
			cQuery := Left(cQuery,Len(cQuery)-3)
		EndIf
		//
		
		cQuery += " ) OR "
		
		cQuery += " ("
		
		// -------------------- //
		//  FILTRO DE SERVICOS  //
		// -------------------- //
		cQuery += " VO2.VO2_TIPREQ = 'S' AND "
		
		// Filtro por Tipo de Tempo 
		If !Empty(Left(MV_PAR01,4))
			cQuery += "VO4.VO4_TIPTEM IN " + FormatIN(Alltrim(MV_PAR01),"/") + " AND "
		EndIf
		
		// Filtro por Status do Tipo de Tempo 
		Do Case
		Case MV_PAR02 == 2 // Tipo de Tempo Aberto
			cQuery += "VO4.VO4_DATDIS = ' ' AND VO4.VO4_DATFEC = ' ' AND VO4.VO4_DATCAN = ' ' AND "
		Case MV_PAR02 == 3 // Tipo de Tempo Liberado
			cQuery += "VO4.VO4_DATDIS <> ' ' AND VO4.VO4_DATFEC = ' ' AND VO4.VO4_DATCAN = ' ' AND "
		Case MV_PAR02 == 4 // Tipo de Tempo Fechado
			cQuery += "VO4.VO4_DATDIS <> ' ' AND VO4.VO4_DATFEC <> ' ' AND VO4.VO4_DATCAN = ' ' AND "
		Case MV_PAR02 == 5 // Tipo de Tempo Cancelado
			cQuery += "VO4.VO4_DATCAN <> ' ' AND "
		End Case
		//
			

		// Filtro por Data a Ser Considerada	
		Do Case
		Case MV_PAR04 == 2 // Data de Liberacao
			cQuery += "VO4.VO4_DATDIS >= '" + DtoS(MV_PAR05) + "' AND VO4.VO4_DATDIS <= '" + DtoS(MV_PAR06) + "' AND "
		Case MV_PAR04 == 3 // Data de Fechamento 
			cQuery += "VO4.VO4_DATFEC >= '" + DtoS(MV_PAR05) + "' AND VO4.VO4_DATFEC <= '" + DtoS(MV_PAR06) + "' AND "
		Case MV_PAR04 == 4 // Data de Cancelamento
			cQuery += "VO4.VO4_DATCAN >= '" + DtoS(MV_PAR05) + "' AND VO4.VO4_DATCAN <= '" + DtoS(MV_PAR06) + "' AND "
		End Case   
		//
		
		// Filtro por Faturar Para 
		If !Empty(MV_PAR09) .or. !Empty(MV_PAR10)
			cQuery += "VO4.VO4_FATPAR = '" + MV_PAR09 + "' AND VO4.VO4_LOJA = '" + MV_PAR10 + "' AND "
		EndIf 
		//
		
		// Filtro por Consultor de Fechamento 
		If !Empty(MV_PAR15)
			cQuery += "VO4.VO4_FUNFEC = '" + MV_PAR15 + "' AND "
		EndIf
		//
		
		// Filtro por Produtivo 
		If !Empty(MV_PAR16)
			cQuery += "VO4.VO4_CODPRO = '" + MV_PAR16 + "' AND "
		EndIf
		//

		// Filtro por Tipo de Servico
		If !Empty( MV_PAR18 ) .or. !Empty( MV_PAR19 )
			cQuery += "VO4.VO4_TIPSER >= '" + MV_PAR18 + "' AND VO4.VO4_TIPSER <= '" + MV_PAR19 + "' AND "
		EndIf
		//
		
		// Filtro por departamento interno
		If !Empty(MV_PAR21)
			cQuery += "VO4.VO4_DEPINT = '" + MV_PAR21 + "' AND "
		EndIf
		//
		
		// Filtro por departamento de garantia 
		If !Empty(MV_PAR22)
			cQuery += "VO4.VO4_DEPGAR = '" + MV_PAR22 + "' AND "
		EndIf
		//
		
		// Remove o ultimo AND antes de fechar o ")"
		If Right(AllTrim(cQuery),3) == "AND"
			cQuery := AllTrim(cQuery)
			cQuery := Left(cQuery,Len(cQuery)-3)
		EndIf
		//
		
		cQuery += " ) " // Fecha ")" da comparacao de servicos ...
		
		cQuery += " ) "

	EndIf
	
	// Remove o ultimo AND antes de ordenar
	If Right(AllTrim(cQuery),3) == "AND"
		cQuery := AllTrim(cQuery)
		cQuery := Left(cQuery,Len(cQuery)-3)
	EndIf
	//

	cQuery  += " GROUP BY VO1.VO1_NUMOSV, VO1.R_E_C_N_O_ "
	cQuery  += " ORDER BY VO1.VO1_NUMOSV"

	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVO1 , .F., .T. )

	SetRegua(( cQAlVO1 )->( RecCount() ))

	VO1->(dbSetOrder(1))

	While !( cQAlVO1 )->( Eof() )

		VO1->(dbGoTo( ( cQAlVO1 )->RECVO1 ))
		
		aCodSer   := {}
		aTipOsv   := {}
		aVetPrint := FS_MONTAVET()
			
		cQuery := "SELECT VV1.VV1_CODMAR , VV1.VV1_MODVEI , VV1.VV1_CHAINT , VV1.VV1_FABMOD , VV1.VV1_CHASSI , VV1.VV1_PLAVEI , VV1.VV1_CODFRO , VV1.VV1_PROATU , VV1.VV1_LJPATU , VV2.VV2_DESMOD , VVC.VVC_DESCRI "
		cQuery += "FROM "+RetSqlName("VV1")+" VV1 "
		cQuery += "JOIN "+RetSqlName("VV2")+" VV2 ON ( VV2.VV2_FILIAL='"+cFilVV2+"' AND VV2.VV2_CODMAR=VV1.VV1_CODMAR AND VV2.VV2_MODVEI=VV1.VV1_MODVEI AND VV2.D_E_L_E_T_=' ' ) "
		cQuery += "JOIN "+RetSqlName("VVC")+" VVC ON ( VVC.VVC_FILIAL='"+cFilVVC+"' AND VVC.VVC_CODMAR=VV1.VV1_CODMAR AND VVC.VVC_CORVEI=VV1.VV1_CORVEI AND VVC.D_E_L_E_T_=' ' ) "
		cQuery += "WHERE VV1.VV1_FILIAL='"+cFilVV1+"' AND VV1.VV1_CHAINT='"+VO1->( VO1_CHAINT )+"' AND "
		If !Empty(MV_PAR11)
			cQuery += "VV1.VV1_CODMAR='"+MV_PAR11+"' AND "
		EndIf
		If !Empty(MV_PAR12)
			cQuery += "VV1.VV1_MODVEI='"+MV_PAR12+"' AND "
		EndIf
		cQuery += "VV1.D_E_L_E_T_=' '"
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVV1 , .F., .T. )
		If !( cQAlVV1 )->( Eof() )
			
			If !Empty(( cQAlVV1 )->VV1_PROATU)
				cClienteV := ( cQAlVV1 )->VV1_PROATU + ( cQAlVV1 )->VV1_LJPATU
			Else
				cClienteV := VO1->VO1_PROVEI + VO1->VO1_LOJPRO
			Endif
			
			If !Empty(cClienteV)
				If !Empty(MV_PAR23)
					SA1->(DbSetOrder(1))
					SA1->(MsSeek( cFilSA1 + cClienteV ))
					If SA1->A1_SATIV1 != MV_PAR23
						( cQAlVV1 )->( DbCloseArea() )
						DbSelectArea(cQAlVO1)
						( cQAlVO1 )->(dbSkip())
						Loop
					Endif
				Endif
			Else
				( cQAlVV1 )->( DbCloseArea() )
				DbSelectArea(cQAlVO1)
				( cQAlVO1 )->(dbSkip())
				Loop
			Endif
			
			lEntVO2 := .f.

			VE4->(DbSetOrder(1))
			VE4->(DbSeek( cFilVE4 + ( cQAlVV1 )->( VV1_CODMAR ) ))
			
			aVetProdutiv:= {}
			
			VO2->(dbSetOrder(1))  
			if mv_par20 == 1
				if !VO2->(MsSeek( cFilVO2 + VO1->( VO1_NUMOSV ) ))
					( cQAlVV1 )->( DbCloseArea() )
					DbSelectArea(cQAlVO1)
					( cQAlVO1 )->(dbSkip())
					Loop
				Endif
	        Else
				VO2->(MsSeek( cFilVO2 + VO1->( VO1_NUMOSV ) ))
	        Endif
			While !VO2->( Eof() ) .and. VO2->VO2_FILIAL == cFilVO2 .and. VO2->VO2_NUMOSV == VO1->( VO1_NUMOSV )
				lEntVO2 := .t.
				
				cTpFechados := ""
				
				If VO2->VO2_TIPREQ == "P"
				
					cQuery := "SELECT VO3.R_E_C_N_O_ AS RECVO3  FROM "+RetSqlName("VO3")+" VO3 WHERE VO3.VO3_FILIAL='"+cFilVO3+"' AND VO3.VO3_NOSNUM='"+VO2->VO2_NOSNUM+"' AND "
					If MV_PAR02 == 2 .or. MV_PAR02 == 3
						cQuery += "VO3.VO3_NUMNFI='"+space(len(VO3->VO3_NUMNFI))+"' AND VO3.VO3_DATFEC='"+space(8)+"' AND VO3.VO3_DATCAN='"+space(8)+"' AND "
					EndIf
					If !Empty(substr(MV_PAR01,1,4))
						cQuery += "VO3.VO3_TIPTEM IN " + FormatIN(Alltrim(MV_PAR01),"/") + " AND "
					EndIf
					If !Empty(MV_PAR09) .or. !Empty(MV_PAR10)
						cQuery += "VO3.VO3_FATPAR='"+MV_PAR09+"' AND VO3.VO3_LOJA='"+MV_PAR10+"' AND "
					EndIf
					If !Empty(MV_PAR15)
						cQuery += "VO3.VO3_FUNFEC='"+MV_PAR15+"' AND "
					EndIf
					If !Empty(MV_PAR16)
						cQuery += "VO3.VO3_PROREQ='"+MV_PAR16+"' AND "
					EndIf
					If MV_PAR04 == 2
						cQuery += "VO3.VO3_DATDIS>='"+dtos(MV_PAR05)+"' AND VO3.VO3_DATDIS<='"+dtos(MV_PAR06)+"' AND "
					ElseIf MV_PAR04 == 3
						cQuery += "VO3.VO3_DATFEC>='"+dtos(MV_PAR05)+"' AND VO3.VO3_DATFEC<='"+dtos(MV_PAR06)+"' AND "
					ElseIf MV_PAR04 == 4
						cQuery += "VO3.VO3_DATCAN>='"+dtos(MV_PAR05)+"' AND VO3.VO3_DATCAN<='"+dtos(MV_PAR06)+"' AND "
					EndIf
					If !Empty(MV_PAR21)
						cQuery += "VO3.VO3_DEPINT = '"+MV_PAR21+"' AND "
					EndIf
					If !Empty(MV_PAR22)
						cQuery += "VO3.VO3_DEPGAR = '"+MV_PAR22+"' AND "
					EndIf
					cQuery += "VO3.D_E_L_E_T_=' ' "
					
					dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVO3 , .F., .T. )
					While !( cQAlVO3 )->( Eof() )
			
						VO3->(DbGoTo( ( cQAlVO3 )->RECVO3 ))
						
						VOI->(DbSetOrder(1))
						VOI->(MsSeek( cFilVOI + VO3->VO3_TIPTEM ))
						
						If Eval( bValid , "MV_PAR02" , "VO3" , 2 , "VO3" )
							
							If !Empty(VO3->VO3_DEPGAR)
								SX5->(DbSetOrder(1))
								SX5->(DbSeek( cFilSX5 + "VF" + VO3->VO3_DEPGAR ))
							ElseIf !Empty(VO3->VO3_DEPINT)
								SX5->(DbSetOrder(1))
								SX5->(DbSeek( cFilSX5 + "VD" + VO3->VO3_DEPINT ))
							EndIf
							
							SB1->(DbSetOrder(7))
							SB1->(DbSeek( cFilSB1 + VO3->VO3_GRUITE + VO3->VO3_CODITE ))
							
							SD2->(DbSetOrder(3))
							SD2->(DbSeek( VO3->VO3_FILIAL + VO3->VO3_NUMNFI + VO3->VO3_SERNFI + VO3->VO3_FATPAR + VO3->VO3_LOJA + SB1->B1_COD  ))
							
							SA1->(DbSetOrder(1))
							SA1->(MsSeek( cFilSA1 + VO3->VO3_FATPAR + VO3->VO3_LOJA ))
							
							VEC->(DbSetOrder(5))
							If VEC->(DbSeek( VO3->VO3_FILIAL + VO1->( VO1_NUMOSV ) + VO3->VO3_TIPTEM + VO3->VO3_GRUITE + VO3->VO3_CODITE ))
								
								// Pecas fechadas
								If Len( aTpFechado ) == 0 .Or. Ascan( aTpFechado , VO1->( VO1_NUMOSV )+VO3->VO3_TIPTEM+VO3->VO3_GRUITE+VO3->VO3_CODITE ) == 0
									
									Aadd( aTpFechado , VO1->( VO1_NUMOSV )+VO3->VO3_TIPTEM+VO3->VO3_GRUITE+VO3->VO3_CODITE )
									
									VOO->(DbSetOrder(1))
									VOO->(MsSeek( VO3->VO3_FILIAL + VO1->( VO1_NUMOSV ) + VO3->VO3_TIPTEM ))
									
									aSomas := {}
									Aadd( aSomas , { "FATPAR" , VOO->VOO_FATPAR } )
									Aadd( aSomas , { "LOJA"   , VOO->VOO_LOJA   } )
									Aadd( aSomas , { "GRUITE" , VEC->VEC_GRUITE } )
									Aadd( aSomas , { "CODITE" , VEC->VEC_CODITE } )
									Aadd( aSomas , { "TIPTEM" , VEC->VEC_TIPTEM } )
									Aadd( aSomas , { "DEVOLU" , "1"             } )
									Aadd( aSomas , { "FUNFEC" , VO3->VO3_FUNFEC	} )
									Aadd( aSomas , { "DATDIS" , VO3->VO3_DATDIS } )
									Aadd( aSomas , { "DATFEC" , VO3->VO3_DATFEC } )
									Aadd( aSomas , { "DATCAN" , VO3->VO3_DATCAN } )
									Aadd( aSomas , { "NUMNFI" , VEC->VEC_NUMNFI } )
									
									Aadd( aSomas , { "VALPEC" , VEC->VEC_VALVDA/VEC->VEC_QTDITE } )
									
									Aadd( aSomas , { "QTDREQ" , VEC->VEC_QTDITE } )
									Aadd( aSomas , { "NOSNUM" , VEC->VEC_NUMREL } )
									Aadd( aSomas , { "PROREQ" , Space(Len(VO3->VO3_PROREQ)) } )
									Aadd( aSomas , { "FORMUL" , Space(Len(VO3->VO3_FORMUL)) } )
									Aadd( aSomas , { "DEPGAR" , VO3->VO3_DEPGAR } )
									Aadd( aSomas , { "DEPINT" , VO3->VO3_DEPINT } )
									
									FS_SOMAVAL( "P" , aVetPrint , aResumido , aDepto , bVetPrint , bResumido , bDepto , bValid , aSomas )
									
								EndIf
								
							Else
								
								aSomas := {}
								
								Aadd( aSomas , { "FATPAR" , VO3->VO3_FATPAR } )
								Aadd( aSomas , { "LOJA"   , VO3->VO3_LOJA   } )
								Aadd( aSomas , { "GRUITE" , VO3->VO3_GRUITE } )
								Aadd( aSomas , { "CODITE" , VO3->VO3_CODITE } )
								Aadd( aSomas , { "TIPTEM" , VO3->VO3_TIPTEM } )
								Aadd( aSomas , { "DEVOLU" , VO2->VO2_DEVOLU } )
								Aadd( aSomas , { "FUNFEC" , VO3->VO3_FUNFEC } )
								Aadd( aSomas , { "DATDIS" , VO3->VO3_DATDIS } )
								Aadd( aSomas , { "DATFEC" , VO3->VO3_DATFEC } )
								Aadd( aSomas , { "DATCAN" , VO3->VO3_DATCAN } )
								Aadd( aSomas , { "NUMNFI" , VO3->VO3_NUMNFI } )
								
								If VOI->VOI_VLPCAC == "1"
									Aadd( aSomas , { "VALPEC" , VO3->VO3_VALPEC } )
								Else
									Aadd( aSomas , { "VALPEC" , FG_VALPEC(VO3->VO3_TIPTEM,"VO3->VO3_FORMUL",VO3->VO3_GRUITE,VO3->VO3_CODITE,,.f.,.t.)	} )
								EndIf
								
								If ( !Empty(VO3->VO3_DATCAN) .And. MV_PAR17 == 1 )
									aSomas[Len(aSomas),2] := 0
								EndIf
								
								Aadd( aSomas , { "QTDREQ" , VO3->VO3_QTDREQ } )
								Aadd( aSomas , { "NOSNUM" , VO3->VO3_NOSNUM } )
								Aadd( aSomas , { "PROREQ" , VO3->VO3_PROREQ } )
								Aadd( aSomas , { "FORMUL" , VO3->VO3_FORMUL } )
								Aadd( aSomas , { "DEPGAR" , VO3->VO3_DEPGAR } )
								Aadd( aSomas , { "DEPINT" , VO3->VO3_DEPINT } )
								
								FS_SOMAVAL( "P" , aVetPrint , aResumido , aDepto , bVetPrint , bResumido , bDepto , bValid , aSomas )
								
							EndIf
							
						EndIf
						
						( cQAlVO3 )->( DbSkip() )
					EndDo
					( cQAlVO3 )->( DbCloseArea() )
				
				ElseIf VO2->VO2_TIPREQ == "S"
					cTpFechados := ""
					cQuery := "SELECT VO4.R_E_C_N_O_ AS RECVO4 FROM "+RetSqlName("VO4")+" VO4 WHERE VO4.VO4_FILIAL='"+cFilVO4+"' AND VO4.VO4_NOSNUM='"+VO2->VO2_NOSNUM+"' AND "
					If MV_PAR02 == 2  .or. MV_PAR02 == 3
						cQuery += "VO4.VO4_NUMNFI='"+space(len(VO4->VO4_NUMNFI))+"' AND VO4.VO4_DATFEC='"+space(8)+"' AND VO4.VO4_DATCAN='"+space(8)+"' AND "
					EndIf
					If !Empty(substr(MV_PAR01,1,4))
						cQuery += "VO4.VO4_TIPTEM IN " + FormatIN(Alltrim(MV_PAR01),"/") + " AND "
					EndIf
					If !Empty(MV_PAR09) .or. !Empty(MV_PAR10)
						cQuery += "VO4.VO4_FATPAR='"+MV_PAR09+"' AND VO4.VO4_LOJA='"+MV_PAR10+"' AND "
					EndIf
					If !Empty(MV_PAR15)
						cQuery += "VO4.VO4_FUNFEC='"+MV_PAR15+"' AND "
					EndIf
					If !Empty(MV_PAR16)
						cQuery += "VO4.VO4_CODPRO='"+MV_PAR16+"' AND "
					EndIf
					If MV_PAR04 == 2
						cQuery += "VO4.VO4_DATDIS>='"+dtos(MV_PAR05)+"' AND VO4.VO4_DATDIS<='"+dtos(MV_PAR06)+"' AND "
					ElseIf MV_PAR04 == 3
						cQuery += "VO4.VO4_DATFEC>='"+dtos(MV_PAR05)+"' AND VO4.VO4_DATFEC<='"+dtos(MV_PAR06)+"' AND "
					ElseIf MV_PAR04 == 4
						cQuery += "VO4.VO4_DATCAN>='"+dtos(MV_PAR05)+"' AND VO4.VO4_DATCAN<='"+dtos(MV_PAR06)+"' AND "
					EndIf
					If !Empty( MV_PAR18 ) .or. !Empty( MV_PAR19 )
						cQuery += "VO4.VO4_TIPSER>='"+MV_PAR18+"' AND VO4.VO4_TIPSER<='"+MV_PAR19+"' AND "
					EndIf
					If !Empty(MV_PAR21)
						cQuery += "VO4.VO4_DEPINT = '"+MV_PAR21+"' AND "
					EndIf
					If !Empty(MV_PAR22)
						cQuery += "VO4.VO4_DEPGAR = '"+MV_PAR22+"' AND "
					EndIf
					cQuery += "VO4.D_E_L_E_T_=' ' "
					
					dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVO4 , .F., .T. )
					While !( cQAlVO4 )->( Eof() )
						
						VO4->(DbGoTo( ( cQAlVO4 )->RECVO4 ))

						VOI->(DbSetOrder(1))
						VOI->(MsSeek( cFilVOI + VO4->VO4_TIPTEM ))

						If Eval( bValid , "MV_PAR02" , "VO4" , 2 , "VO4" )
							
							If !Empty(VO4->VO4_DEPGAR)
								SX5->(DbSetOrder(1))
								SX5->(DbSeek( cFilSX5 + "VF" + VO4->VO4_DEPGAR ))
							ElseIf !Empty(VO4->VO4_DEPINT)
								SX5->(DbSetOrder(1))
								SX5->(DbSeek( cFilSX5 + "VD" + VO4->VO4_DEPINT ))
							EndIf

							VO6->(DbSetOrder(3))
							VO6->(DbSeek( cFilVO6 + FG_MARSRV(( cQAlVV1 )->( VV1_CODMAR ),VO4->VO4_CODSER) + VO4->VO4_GRUSER + VO4->VO4_CODSER ))

							VOK->(DBSetOrder(1))
							VOK->(MsSeek( cFilVOK + VO4->VO4_TIPSER ))

							SA1->(DbSetOrder(1))
							SA1->(MsSeek( cFilSA1 + VO4->VO4_FATPAR + VO4->VO4_LOJA ))
						
							DbSelectArea("VSC")
							DbSetOrder(1)
							If DbSeek( VO4->VO4_FILIAL + VO1->( VO1_NUMOSV ) + VO4->VO4_TIPTEM + VO4->VO4_CODSER )
								
								If cTpFechados # VO1->( VO1_NUMOSV ) + VO4->VO4_TIPTEM + VO4->VO4_CODSER
									
									Do While !Eof() .And. VSC->VSC_FILIAL + VSC->VSC_NUMOSV + VSC->VSC_TIPTEM + VSC->VSC_CODSER == VO4->VO4_FILIAL + VO1->( VO1_NUMOSV ) + VO4->VO4_TIPTEM + VO4->VO4_CODSER
										
										cTpFechados := VO1->( VO1_NUMOSV ) + VO4->VO4_TIPTEM + VO4->VO4_CODSER
										If (MV_PAR02 = 2   .or. MV_PAR02 == 3 ) .AND. !EMPTY(VSC->VSC_NUMNFI)
											VSC->(DbSkip())
											Loop
										EndIf
										If IIf(!Empty(Mv_Par16),VSC->VSC_CODPRO==Mv_Par16,.t.) .and. (ascan(aVetProdutiv,VO1->( VO1_NUMOSV )+VO4->VO4_TIPTEM+VO4->VO4_CODSER+VSC->VSC_CODPRO+VSC->(str(recno(),8)))==0 ) ;
											.And. Eval( bValid , "MV_PAR18" , VSC->VSC_TIPSER , 2 ) ;
											.And. Eval( bValid , "MV_PAR19" , VSC->VSC_TIPSER , 2 )

											VAI->(DbSetOrder(1))
											VAI->(MsSeek( cFilVAI + VSC->VSC_CODPRO ))
											
											VOO->(DbSetOrder(1))
											VOO->(DbSeek( VO4->VO4_FILIAL + VO1->( VO1_NUMOSV ) + VO4->VO4_TIPTEM ))
											
											aadd(aVetProdutiv,VO1->( VO1_NUMOSV ) + VO4->VO4_TIPTEM + VO4->VO4_CODSER + VSC->VSC_CODPRO + VSC->(str(recno(),8)))
											
											aSomas := {}
											Aadd( aSomas , { "FATPAR" , VOO->VOO_FATPAR	} )
											Aadd( aSomas , { "LOJA"   , VOO->VOO_LOJA  	} )
											Aadd( aSomas , { "SERINT" , VSC->VSC_SERINT	} )
											Aadd( aSomas , { "CODPRO" , VSC->VSC_CODPRO	} )
											Aadd( aSomas , { "TIPTEM" , VSC->VSC_TIPTEM	} )
											Aadd( aSomas , { "TIPSER" , VSC->VSC_TIPSER	} )
											Aadd( aSomas , { "CODSER" , VSC->VSC_CODSER	} )
											Aadd( aSomas , { "FUNFEC" , VO4->VO4_FUNFEC	} )
											Aadd( aSomas , { "DATDIS" , VO4->VO4_DATDIS	} )
											Aadd( aSomas , { "DATFEC" , VO4->VO4_DATFEC	} )
											Aadd( aSomas , { "DATCAN" , VO4->VO4_DATCAN	} )
											Aadd( aSomas , { "NUMNFI" , VSC->VSC_NUMNFI	} )
											Aadd( aSomas , { "GRUSER" , VSC->VSC_GRUSER	} )
											Aadd( aSomas , { "TIPVER" , "F"				} )
											Aadd( aSomas , { "DEPGAR" , VO4->VO4_DEPGAR } )
											Aadd( aSomas , { "DEPINT" , VO4->VO4_DEPINT } )
											
											FS_SOMAVAL( "S" , aVetPrint , aResumido , aDepto , bVetPrint , bResumido , bDepto , bValid , aSomas )
											
										EndIf
										
										DbSelectArea("VSC")
										DbSkip()
										
									EndDo
									
								EndIf
								
							Else
								
								VAI->(DbSetOrder(1))
								VAI->(MsSeek( cFilVAI + VO4->VO4_CODPRO ))

								aSomas := {}
								
								Aadd( aSomas , { "FATPAR" , VO4->VO4_FATPAR } )
								Aadd( aSomas , { "LOJA"   , VO4->VO4_LOJA   } )
								Aadd( aSomas , { "SERINT" , VO4->VO4_SERINT } )
								Aadd( aSomas , { "CODPRO" , VO4->VO4_CODPRO } )
								Aadd( aSomas , { "TIPTEM" , VO4->VO4_TIPTEM } )
								Aadd( aSomas , { "TIPSER" , VO4->VO4_TIPSER } )
								Aadd( aSomas , { "CODSER" , VO4->VO4_CODSER } )
								Aadd( aSomas , { "FUNFEC" , VO4->VO4_FUNFEC } )
								Aadd( aSomas , { "DATDIS" , VO4->VO4_DATDIS } )
								Aadd( aSomas , { "DATFEC" , VO4->VO4_DATFEC } )
								Aadd( aSomas , { "DATCAN" , VO4->VO4_DATCAN } )
								Aadd( aSomas , { "NUMNFI" , VO4->VO4_NUMNFI } )
								Aadd( aSomas , { "GRUSER" , VO4->VO4_GRUSER } )
								Aadd( aSomas , { "TIPVER" , NIL	            } )
								Aadd( aSomas , { "DEPGAR" , VO4->VO4_DEPGAR } )
								Aadd( aSomas , { "DEPINT" , VO4->VO4_DEPINT } )
								
								FS_SOMAVAL( "S" , aVetPrint , aResumido , aDepto , bVetPrint , bResumido , bDepto , bValid , aSomas )
								
							EndIf
							
						EndIf
						
						( cQAlVO4 )->( DbSkip() )
						
					EndDo
					
					( cQAlVO4 )->( DbCloseArea() )
				EndIf 
				
				VO2->( DbSkip() )
				
			EndDo
			
			DbSelectArea("SA1")
			DbSetOrder(1)
			DbSeek( cFilSA1 + VO1->( VO1_PROVEI ) + VO1->( VO1_LOJPRO ) )
			If lA1_IBGE
				FG_Seek("VAM","SA1->A1_IBGE",1,.f.) // CIDADE
			EndIf
			DbSelectArea( "VO2" )
			DbSetOrder(1)
			
			If ( Len( aVetPrint[ 3 , 1 ] ) # 0 .Or. Len( aVetPrint[ 4 , 1 ] ) # 0 ) ;
				.Or. ( !DbSeek( VO1->( VO1_FILIAL ) + VO1->( VO1_NUMOSV ) ) ;
					   .And. (MV_PAR02==1 .Or. VO1->( VO1_STATUS ) $ Substr("ADFC",MV_PAR02-1,1)) ;
					   .And. Eval( bValid , "MV_PAR01" , "" , 2 ) ;
					   .And. Eval( bValid , "MV_PAR09" , "" , 2 ) .And. Eval( bValid , "MV_PAR10" , "" , 2 ) ;
					   .And. Eval( bValid , "MV_PAR15" , "" , 2 ) ;
					   .And. Eval( bValid , "MV_PAR16" , "" , 2 ) ;
					   .And. Eval( bValid , "MV_PAR05" , Ctod("  /  /  ") , 2 , "DATDIS" );
					   .And. Eval( bValid , "MV_PAR05" , Ctod("  /  /  ") , 2 , "DATFEC" );
					   .And. Eval( bValid , "MV_PAR05" , Ctod("  /  /  ") , 2 , "DATCAN" );
					   .And. Eval( bValid , "MV_PAR06" , Ctod("  /  /  ") , 2 , "DATDIS" );
					   .And. Eval( bValid , "MV_PAR06" , Ctod("  /  /  ") , 2 , "DATFEC" );
					   .And. Eval( bValid , "MV_PAR06" , Ctod("  /  /  ") , 2 , "DATCAN" ) ) ;
				.or. ((Mv_Par20 == 2 .and. (VO1->VO1_STATUS $ Substr("AD",MV_PAR02-1,1).or.MV_PAR02 == 1)) .and. lEntVO2 == .f. )
				
				cEnder := VO1->( VO1_NUMORC ) + " " + left(SA1->A1_END,31)
				
				// Salva dados da OS
				If lA1_IBGE
					Aadd( aVetPrint[ 1 , 1 ] , { VO1->( VO1_NUMOSV ),VO1->( VO1_DATABE ),VO1->( VO1_HORABE ),VO1->( VO1_FUNABE ),VO1->( VO1_PROVEI ),VO1->( VO1_LOJPRO ),SA1->A1_NOME,cEnder,;
					VAM->VAM_DESCID,VAM->VAM_ESTADO,SA1->A1_TEL,( cQAlVV1 )->( VV1_CODMAR ),left(Alltrim(( cQAlVV1 )->( VV1_MODVEI ))+" - "+Alltrim(( cQAlVV1 )->( VV2_DESMOD ))+space(44),44),;
					Transform(( cQAlVV1 )->( VV1_FABMOD ),"@R 9999/9999")+" "+left(( cQAlVV1 )->( VVC_DESCRI ),10),( cQAlVV1 )->( VV1_CHAINT )+" "+( cQAlVV1 )->( VV1_CHASSI ),( cQAlVV1 )->( VV1_PLAVEI ),( cQAlVV1 )->( VV1_CODFRO ) , VO1->( VO1_FILIAL ) , VO1->( VO1_KILOME ) } )
				Else
					Aadd( aVetPrint[ 1 , 1 ] , { VO1->( VO1_NUMOSV ),VO1->( VO1_DATABE ),VO1->( VO1_HORABE ),VO1->( VO1_FUNABE ),VO1->( VO1_PROVEI ),VO1->( VO1_LOJPRO ),SA1->A1_NOME,cEnder,;
					SA1->A1_MUN,SA1->A1_EST,SA1->A1_TEL,( cQAlVV1 )->( VV1_CODMAR ),left(Alltrim(( cQAlVV1 )->( VV1_MODVEI ))+" - "+Alltrim(( cQAlVV1 )->( VV2_DESMOD ))+space(44),44),;
					Transform(( cQAlVV1 )->( VV1_FABMOD ),"@R 9999/9999")+" "+left(( cQAlVV1 )->( VVC_DESCRI ),10),( cQAlVV1 )->( VV1_CHAINT )+" "+( cQAlVV1 )->( VV1_CHASSI ),( cQAlVV1 )->( VV1_PLAVEI ),( cQAlVV1 )->( VV1_CODFRO ) , VO1->( VO1_FILIAL ) , VO1->( VO1_KILOME ) } )
				EndIf
			EndIf
			
			FS_IMPOR140( aVetPrint , aResumido , aDepto , bVetPrint , bResumido , bDepto , bValid )
			// Soma quantidade de tipo de tempo/situacao no resumo e departamento
			FS_TOTOS(bVetPrint , bResumido , bDepto , VO1->( VO1_FILIAL ) , cFilVOI )
			
		EndIf
		
		( cQAlVV1 )->( DbCloseArea() )
		
		IncRegua()
		
		dbSelectArea(cQAlVO1)
		( cQAlVO1 )->( DbSkip() )
		
	EndDo

	( cQAlVO1 )->( DbCloseArea() )
	
Next nCntFil

// Volta a filial conectada 
cFilAnt := cFilOld
//

//INICIO DA IMPRESSAO DOS TOTAIS DE TODAS OS SERVICOS E AS PECAS POR TIPO DE TEMPO
If Len(aResumido[1,1]) # 0
	
	lImpr := .t.
	nLin := 0
	
	@ FS_CABR140() , 01 psay  " "
	@ FS_CABR140() , 00 psay STR0014 //"------------------------------------ R E S U M O -------------------------------------"
	@ FS_CABR140() , 01 psay  " "
	@ FS_CABR140() , 00 psay STR0015 //"Tipo de Tempo---------------- Qtde. ----Pecas TpoPad TpoTra TpoCob TpoVen --Servicos"
	@ FS_CABR140() , 01 psay  " "
	
	Asort(aResumido[ 1,1 ],,,{|x,y| x[Eval(bResumido,1,RTIPOSV1,,"P")]+Str( x[Eval(bResumido,1,RQTDTIP1,,"P")] ) < y[Eval(bResumido,1,RTIPOSV1,,"P")]+Str( y[Eval(bResumido,1,RQTDTIP1,,"P")] ) } )
	aTOSer := {0,0,0,0,0,0,0,0,""}
	aQtdOS := {{"",""}}
	
	For nx := 1 to Len( aResumido[1,1] )
		
		aTOSer[1] += aResumido[1,1,nx,Eval(bResumido,1,RQTDITE1,,"P")]
		aTOSer[2] += aResumido[1,1,nx,Eval(bResumido,1,RVLRPEC1,,"P")]
		aTOSer[3] += aResumido[1,1,nx,Eval(bResumido,1,RTEMPAD1,,"P")]
		aTOSer[4] += aResumido[1,1,nx,Eval(bResumido,1,RTEMTRA1,,"P")]
		aTOSer[5] += aResumido[1,1,nx,Eval(bResumido,1,RTEMCOB1,,"P")]
		aTOSer[6] += aResumido[1,1,nx,Eval(bResumido,1,RTEMVEN1,,"P")]
		aTOSer[7] += aResumido[1,1,nx,Eval(bResumido,1,RVLRSER1,,"P")]
		aTOSer[8] += aResumido[1,1,nx,Eval(bResumido,1,12,,"P")]
		
		If nx-1 <= 0 .Or. aResumido[1,1,nx-1,Eval(bResumido,1,RTIPOSV1,,"P")] # aResumido[1,1,nx,Eval(bResumido,1,RTIPOSV1,,"P")]
			If aResumido[1,1,nx,Eval(bResumido,1,RTIPOSV1,,"P")] == "1"
				@ FS_CABR140() , 01 psay  STR0066+Space(90)+ Transform(aResumido[1,1,nx,Eval(bResumido,1,RQTDTIP1,,"P")],"@E 9999999999999")//<< Publico  >>
			ElseIf aResumido[1,1,nx,Eval(bResumido,1,RTIPOSV1,,"P")] == "2"
				@ FS_CABR140() , 01 psay  STR0067+Space(90)+ Transform(aResumido[1,1,nx,Eval(bResumido,1,RQTDTIP1,,"P")],"@E 9999999999999")//<< Garantia >>
			ElseIf aResumido[1,1,nx,Eval(bResumido,1,RTIPOSV1,,"P")] == "3"
				@ FS_CABR140() , 01 psay  STR0068+Space(90)+ Transform(aResumido[1,1,nx,Eval(bResumido,1,RQTDTIP1,,"P")],"@E 9999999999999")//<< Interno  >>
			Else
				@ FS_CABR140() , 01 psay  STR0069+Space(90)+ Transform(aResumido[1,1,nx,Eval(bResumido,1,RQTDTIP1,,"P")],"@E 9999999999999")//<< Revisao  >>
			EndIf
		EndIf
		
		@ FS_CABR140() , 00 psay aResumido[1,1,nx,Eval(bResumido,1,RTIPTEM1,,"P")] +" "+;
								left(aResumido[1,1,nx,Eval(bResumido,1,RDESTTE1,,"P")],21) +" "+;
								Transform(aResumido[1,1,nx,Eval(bResumido,1,RQTDITE1,,"P")],"@E 99999999.99") +" "+;
								Transform(aResumido[1,1,nx,Eval(bResumido,1,RVLRPEC1,,"P")],"@E 9,999,999.99") +" "+;
								Transform(aResumido[1,1,nx,Eval(bResumido,1,RTEMPAD1,,"P")],"@R 999999:99") +" "+;
								Transform(aResumido[1,1,nx,Eval(bResumido,1,RTEMTRA1,,"P")],"@R 999999:99") +" "+;
								Transform(aResumido[1,1,nx,Eval(bResumido,1,RTEMCOB1,,"P")],"@R 999999:99") +" "+;
								Transform(aResumido[1,1,nx,Eval(bResumido,1,RTEMVEN1,,"P")],"@R 999999:99") +" "+;
								Transform(aResumido[1,1,nx,Eval(bResumido,1,RVLRSER1,,"P")],"@E 999,999.99") +" "+;
								Transform(aResumido[1,1,nx,Eval(bResumido,1,RQTDOSV1,,"P")],"@E 999,999,999")
	Next
	aQtdOS := {{"",""}}
	
	@ FS_CABR140() , 01 psay " "
	@ FS_CABR140() , 00 psay STR0016+Space(4)+;
							Transform(aTOSer[1],"@E 99999999.99") +" "+;
							Transform(aTOSer[2],"@E 9,999,999.99") +" "+;
							Transform(aTOSer[3],"@R 999999:99") +" "+;
							Transform(aTOSer[4],"@R 999999:99") +" "+;
							Transform(aTOSer[5],"@R 999999:99") +" "+;
							Transform(aTOSer[6],"@R 999999:99") +" "+;
							Transform(aTOSer[7],"@E 999,999.99") +Space(7)+;
							Transform(aTOSer[8],"@E 9999999999")
	// Imprime qtde de O.S. //Renato 06/09/2010
	If MV_PAR02 == 1
		@ FS_CABR140() , 01 psay " "
		@ FS_CABR140() , 00 psay PadR(AllTrim(STR0086),21,".") + ":"+space(6)+Transform(nqtOs,"@E 999999") // "Total O.S............:"
	ElseIf MV_PAR02 == 2
		@ FS_CABR140() , 01 psay " "
		@ FS_CABR140() , 00 psay PadR(AllTrim(STR0087),21,".") + ":"+space(6)+Transform(nqtOs,"@E 999999") // "Total O.S. Aberta ...:"
	ElseIf MV_PAR02 == 3
		@ FS_CABR140() , 01 psay " "
		@ FS_CABR140() , 00 psay PadR(AllTrim(STR0088),21,".") + ":"+space(6)+Transform(nqtOs,"@E 999999") // "Total O.S. Liberada..:"
	ElseIf MV_PAR02 == 4
		@ FS_CABR140() , 01 psay " "
		@ FS_CABR140() , 00 psay PadR(AllTrim(STR0089),21,".") + ":"+space(6)+Transform(nqtOs,"@E 999999") // "Total O.S. Fechada...:"
	ElseIf MV_PAR02 == 5
		@ FS_CABR140() , 01 psay " "
		@ FS_CABR140() , 00 psay PadR(AllTrim(STR0090),21,".") + ":"+space(6)+Transform(nqtOs,"@E 999999") // "Total O.S. Cancelada :"
	endif
	//FIM
	
EndIf

//INICIO DA IMPRESSAO DOS TOTAIS DE TODAS OS SERVICOS E AS PECAS POR DEPARTAMENTO
DbSelectArea("VOI")
DbSetOrder(1)

If Len(aDepto[1,1]) # 0
	
	lImpr := .t.
	nLin += 2
	
	@ FS_CABR140() , 01 psay  " "
	@ FS_CABR140() , 00 psay STR0070 //"---------------------------------------D E P A R T A M E N T O--------------------------------------------------"
	@ FS_CABR140() , 01 psay  " "
	@ FS_CABR140() , 00 psay STR0071 //"Departamento----------------- Qtde    ----Pecas    TpoPad    TpoTra    TpoCob    TpoVen --Servicos ----- Qtd. Os"
	@ FS_CABR140() , 01 psay  " "
	
	Asort(aDepto[ 1,1 ],,,{|x,y| x[Eval(bDepto,1,DSITTPO1,,"P")]+x[Eval(bDepto,1,DDEPTO1,,"P")] < y[Eval(bDepto,1,DSITTPO1,,"P")]+y[Eval(bDepto,1,DDEPTO1,,"P")] } )
	
	For nx := 1 to Len( aDepto[1,1] )
		If nx-1 <= 0 .Or. aDepto[1,1,nx-1,Eval(bDepto,1,DSITTPO1,,"P")] # aDepto[1,1,nx,Eval(bDepto,1,DSITTPO1,,"P")]
			If aDepto[1,1,nx,Eval(bDepto,1,DSITTPO1,,"P")] == "1"
				@ FS_CABR140() , 01 psay  STR0066 //<< Publico  >>
			ElseIf aDepto[1,1,nx,Eval(bDepto,1,DSITTPO1,,"P")] == "2"
				@ FS_CABR140() , 01 psay  STR0067 //<< Garantia >>
			ElseIf aDepto[1,1,nx,Eval(bDepto,1,DSITTPO1,,"P")] == "3"
				@ FS_CABR140() , 01 psay  STR0068 //<< Interno  >>
			Else
				@ FS_CABR140() , 01 psay  STR0069 //<< Revisao  >>
			EndIf
		EndIf
		@ FS_CABR140() , 00 psay aDepto[1,1,nx,Eval(bDepto,1,DDEPTO1,,"P")] +" "+;
								aDepto[1,1,nx,Eval(bDepto,1,DDESDEP1,,"P")] +" "+;
								Transform(aDepto[1,1,nx,Eval(bDepto,1,DQTDITE1,,"P")],"@E 99999999.99") +" "+;
								Transform(aDepto[1,1,nx,Eval(bDepto,1,DVLRPEC1,,"P")],"@E 9,999,999.99") +" "+;
								Transform(aDepto[1,1,nx,Eval(bDepto,1,DTEMPAD1,,"P")],"@R 999999:99") +" "+;
								Transform(aDepto[1,1,nx,Eval(bDepto,1,DTEMTRA1,,"P")],"@R 999999:99") +" "+;
								Transform(aDepto[1,1,nx,Eval(bDepto,1,DTEMCOB1,,"P")],"@R 999999:99") +" "+;
								Transform(aDepto[1,1,nx,Eval(bDepto,1,DTEMVEN1,,"P")],"@R 999999:99") +" "+;
								Transform(aDepto[1,1,nx,Eval(bDepto,1,DVLRSER1,,"P")],"@E 999,999.99") +" "+;
								Transform(aDepto[1,1,nx,Eval(bDepto,1,DQTDOSV1,,"P")],"@E 9,999,999,999")
	Next
	@ FS_CABR140() , 01 psay " "
	@ FS_CABR140() , 00 psay STR0016+" "+;
							Transform(aDepto[2,1,Len(aDepto[2,1]),Eval(bDepto,2,DQTDITE2,,"P")],"@E 99999999.99") +" "+;
							Transform(aDepto[2,1,Len(aDepto[2,1]),Eval(bDepto,2,DVLRPEC2,,"P")],"@E 9,999,999.99") +" "+;
							Transform(aDepto[2,1,Len(aDepto[2,1]),Eval(bDepto,2,DTEMPAD2,,"P")],"@R 999999:99") +" "+;
							Transform(aDepto[2,1,Len(aDepto[2,1]),Eval(bDepto,2,DTEMTRA2,,"P")],"@R 999999:99") +" "+;
							Transform(aDepto[2,1,Len(aDepto[2,1]),Eval(bDepto,2,DTEMCOB2,,"P")],"@R 999999:99") +" "+;
							Transform(aDepto[2,1,Len(aDepto[2,1]),Eval(bDepto,2,DTEMVEN2,,"P")],"@R 999999:99") +" "+;
							Transform(aDepto[2,1,Len(aDepto[2,1]),Eval(bDepto,2,DVLRSER2,,"P")],"@E 999,999.99") +" "+;
							Transform(aDepto[2,1,Len(aDepto[2,1]),Eval(bDepto,2,DQTDOSV2,,"P")],"@E 9,999,999,999")
EndIf
aVSerTot := {}
if Len(aTipSer) >0
	nLin += 2
	nTTpSer2 := 0
	nTTpSer3 := 0
	nTTpSer4 := 0
	nTTpSer5 := 0
	nTTpSer6 := 0
	nTTpSer7 := 0
	for nl := 1 to len(aTipSer)
		nPos := aScan(aVSerTot,{ |x| x[1] == aTipSer[nl,8]+" "+aTipSer[nl,2] })
		if nPos == 0
			aAdd(aVSerTot, { aTipSer[nl,8]+" "+aTipSer[nl,2], aTipSer[nl,3], aTipSer[nl,4], aTipSer[nl,5], aTipSer[nl,6], aTipSer[nl,7],1,aTipSer[nl,9],aTipSer[nl,10]} )
		else
			aVSerTot[nPos,2] += aTipSer[nl,3]
			aVSerTot[nPos,3] += aTipSer[nl,4]
			aVSerTot[nPos,4] += aTipSer[nl,5]
			aVSerTot[nPos,5] += aTipSer[nl,6]
			aVSerTot[nPos,6] += aTipSer[nl,7]
			aVSerTot[nPos,7] += 1
		endif
		nTTpSer2 += aTipSer[nl,3]
		nTTpSer3 += aTipSer[nl,4]
		nTTpSer4 += aTipSer[nl,5]
		nTTpSer5 += aTipSer[nl,6]
		nTTpSer6 += aTipSer[nl,7]
		nTTpSer7 += 1
	next
	aSort(aVSerTot,,,{|x,y| x[8]+x[1] < y[8]+y[1] } )
	@ FS_CABR140() , 01 psay " "
	@ FS_CABR140() , 00 psay STR0073 // --------------------------------------T I P O   D E   S E R V I C O-------------------------------------------------
	@ FS_CABR140() , 00 psay STR0074 // Tip.Ser   Descricao                      Tp Padrao   Tp Vendido     Tp  Trab.  Tp Cobrado    Valor Servico    Qtd.OS
	nValG := ""
	for nl := 1 to len(aVSerTot)
		if nValG <> aVSerTot[nl,8]
			nValG := aVSerTot[nl,8]
			if nValG == "1"
				@ FS_CABR140() , 00 psay STR0075 // << EXTERNO >>
			elseif nValG == "2"
				@ FS_CABR140() , 00 psay STR0076 // << INTERNO >>
			else
				@ FS_CABR140() , 00 psay STR0077 // << OFICINA >>
			endif
		endif
		@ FS_CABR140() , 00 psay left(aVserTot[nl,1]+space(19),19)+" "+left(avSerTot[nl,9],27)+" "+;
								Transform(aVserTot[nl,2],"@R 999999:99") + Space(4) + ;
								Transform(aVserTot[nl,3],"@R 999999:99") + Space(5) + ;
								Transform(aVserTot[nl,4],"@R 999999:99") + Space(3) + ;
								Transform(aVserTot[nl,5],"@R 999999:99") + Space(3) + ;
								Transform(aVserTot[nl,6],"@E 999,999,999.99") + Space(4) + ;
								Transform(aVserTot[nl,7],"@E 999999")
	next
	nLin += 1
	@ FS_CABR140() , 00 psay left(STR0016+Space(41),41)+Transform(nTTpSer2,"@R 999999:99") + Space(4) + ;
							Transform(nTTpSer3,"@R 999999:99") + Space(5) + ;
							Transform(nTTpSer4,"@R 999999:99") + Space(3) + ;
							Transform(nTTpSer5,"@R 999999:99") + Space(3) + ;
							Transform(nTTpSer6,"@E 999,999,999.99") + Space(4) +;
							Transform(nTTpSer7,"@E 999999")
endif

Eject

Set Printer to
Set Device  to Screen

MS_Flush()


//////////////////////////////
// Fecha arquivo de trabalho exportado para o excel
/////////////////////////////
If MV_PAR26 == 2

	cArq     := cTempXls+".DBF"
	
	DbSelectArea("TMP140")
	TMP140->(DbCloseArea())
	
	__CopyFIle(cArq , cNomeXls )
      
   && Identifica o TCP contido no INI do remote
   cTcp      := GetPvProfString ( "drivers", "active", "", GetRemoteIniName() )   
   && Identifica o IP do servidor contido no INI do remote
   cIPServer := GetPvProfString ( cTcp, "server", "", GetRemoteIniName() )   
	&& Monta caminho com o ip mais o rootpath                               
	cDiret := "\\"+cIPServer+Substr(GetSrvProfString("Rootpath",""),3)
     
	If File( cDiret + cNomeXls ) .And. ApOleClient("MsExcel")
		
		oExcelApp:= MsExcel():New()
		oExcelApp:WorkBooks:Open( cDiret + cNomeXls )
		oExcelApp:SetVisible(.T.)

	Else
	
		MsgInfo( STR0092+CHR(13)+CHR(10)+CHR(13)+CHR(10)+cNomeXls , STR0061 )
    
	EndIf
         
   If File(cArq)
      fErase(cArq)
   Endif

EndIf

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥FS_IMPOR140∫Autor  ≥Fabio              ∫ Data ≥  06/18/01   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Imprime dados                                              ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FS_IMPOR140( aVetPrint , aResumido , aDepto , bVetPrint , bResumido , bDepto , bValid )

Local nx := 0 , ni := 0 , aTmpImp := {} , nTmpImp := 0
Local lTmpImp := .F.

Local cNro_OS     := ""
Local dDt_Abert   := Ctod("  /  /  ")
Local nHr_Abert   := 0
Local cCons_Abe   := ""
Local nKm         := 0
Local cProprietar := ""
Local cLoja       := ""
Local cNome_clien := ""
Local cOrcamento  := ""
Local cEndereco   := ""
Local cCidade     := ""
Local cUF         := ""
Local cTelefone   := ""

Local cFil_VO1     := ""
Local cMarca      := ""
Local cModelo     := ""
Local cFab_Mod    := ""
Local cCor        := ""
Local cChassi_Int := ""
Local cChassi     := ""
Local cPlaca      := ""
Local cCod_Frota  := ""

Local	cTp         := ""
Local	cFat_Par    := ""
Local	cLj_Par     := ""
Local	cNome_Par   := ""
Local	cDepto_Gar  := ""
Local	cDepto_Int  := ""
Local	cCons_Fec   := ""
Local	dDt_Lib     := Ctod("  /  /  ")
Local	dDt_Fec     := Ctod("  /  /  ")
Local	dDt_Can     := Ctod("  /  /  ")
Local	cNro_NF     := ""
Local	nPecas_TT   := 0
Local	nTpoPad_TT  := 0
Local	nTpoTra_TT  := 0
Local	nTpoCob_TT  := 0
Local	nTpoVen_TT  := 0
Local	nServico_TT := 0


If Len( aVetPrint[ 1 , 1 ] ) == 0 .Or. Eval( bValid , "MV_PAR03" , 1 , 2 )
	Return
EndIf

// Valida Impressao de pecas com saldo zero
For ni := 1 to Len( aVetPrint[ 4,1 ] )
	lTmpImp := .T.
	If Len(aTmpImp) == 0 .Or. Ascan( aTmpImp, { |x| x[2] == aVetPrint[4,1,ni,Eval(bVetPrint,4,TIPTEM4,,"P")] } ) == 0
		Aadd( aTmpImp, {.t.,aVetPrint[4,1,ni,Eval(bVetPrint,4,TIPTEM4,,"P")] } )
	EndIf
Next

For ni := 1 to Len( aVetPrint[ 3,1 ] )
	lTmpImp := .T.
	If Len(aTmpImp) == 0 .Or. ( ( nTmpImp := Ascan( aTmpImp, { |x| x[2] == aVetPrint[3,1,ni,Eval(bVetPrint,3,TIPTEM3,,"P")] } ) ) == 0 )
		Aadd( aTmpImp, {.f.,aVetPrint[3,1,ni,Eval(bVetPrint,3,TIPTEM3,,"P")] } )
		nTmpImp := Len(aTmpImp)
	EndIf
	If !aTmpImp[nTmpImp,1] .And. aVetPrint[3,1,ni,Eval(bVetPrint,3,QTDITE3,,"P")] # 0
		aTmpImp[nTmpImp,1] := .t.
	EndIf
Next

If MV_PAR02 # 1 .and. MV_PAR02 # 5 //Caio 12/05/2011 -- Nao estava listando as OS's canceladas mesmo com a MV_PAR02 = 1 (Todas) ou = 5 (Canceladas).
	If Ascan(aTmpImp, {|x| x[1] == .t. }) == 0 .and. lTmpImp .and. Mv_Par20 == 1
		Return
	EndIf
EndIf

nqtOs ++ //Total O.S. / Renato 09/06/10

For nx := 1 to Len( aVetPrint[ 1,1 ] )
	lImpr := .t.
	@ FS_CABR140() , 01 psay  " "
	@ FS_CABR140() , 00 psay aVetPrint[1,1,nx,Eval(bVetPrint,1,NUMOSV1,,"P")] +" "+;
							left(Dtoc(aVetPrint[1,1,nx,Eval(bVetPrint,1,DATABE1,,"P")]),6)+right(Dtoc(aVetPrint[1,1,nx,Eval(bVetPrint,1,DATABE1,,"P")]),2) +" "+;
							Transform(aVetPrint[1,1,nx,Eval(bVetPrint,1,HORABE1,,"P")],"@R 99:99") +" "+;
							aVetPrint[1,1,nx,Eval(bVetPrint,1,FUNABE1,,"P")] +" "+;
							aVetPrint[1,1,nx,Eval(bVetPrint,1,PROVEI1,,"P")] +" "+;
							aVetPrint[1,1,nx,Eval(bVetPrint,1,LOJVEI1,,"P")] +"   "+;
							left(aVetPrint[1,1,nx,Eval(bVetPrint,1,NOMCLI1,,"P")]+space(18),18) +" "+;
							left(aVetPrint[1,1,nx,Eval(bVetPrint,1,ENDCLI1,,"P")]+space(39),39) +" "+;
							left(aVetPrint[1,1,nx,Eval(bVetPrint,1,CIDCLI1,,"P")]+space(15),15) +" "+;
							aVetPrint[1,1,nx,Eval(bVetPrint,1,UFCLI1,,"P")] +" "+;
							aVetPrint[1,1,nx,Eval(bVetPrint,1,TELCLI1,,"P")]
	nLin++
	@ nLin++ , 00 psay left(aVetPrint[1,1,nx,Eval(bVetPrint,1,FIL_VO1,,"P")]+space(14),14) +" "+;
							aVetPrint[1,1,nx,Eval(bVetPrint,1,CODMAR1,,"P")] +" "+;
							left(aVetPrint[1,1,nx,Eval(bVetPrint,1,MODVEI1,,"P")],38) +;
							aVetPrint[1,1,nx,Eval(bVetPrint,1,ANOCOR1,,"P")] +" "+;
							aVetPrint[1,1,nx,Eval(bVetPrint,1,CHASSI1,,"P")] +"    "+;
							left(Transform(aVetPrint[1,1,nx,Eval(bVetPrint,1,PLAVEI1,,"P")],x3Picture("VV1_PLAVEI"))+space(10),10) +" "+;
							aVetPrint[1,1,nx,Eval(bVetPrint,1,CODFRO1,,"P")]

   && Gera planilha
	If MV_PAR26 == 2

		cNro_OS        := aVetPrint[1,1,nx,Eval(bVetPrint,1,NUMOSV1,,"P")]
		dDt_Abert      := aVetPrint[1,1,nx,Eval(bVetPrint,1,DATABE1,,"P")]
		nHr_Abert      := aVetPrint[1,1,nx,Eval(bVetPrint,1,HORABE1,,"P")]
		cCons_Abe      := aVetPrint[1,1,nx,Eval(bVetPrint,1,FUNABE1,,"P")]
		nKm            := aVetPrint[1,1,nx,Eval(bVetPrint,1,KM1,,"P")]
		cProprietar    := aVetPrint[1,1,nx,Eval(bVetPrint,1,PROVEI1,,"P")]
		cLoja          := aVetPrint[1,1,nx,Eval(bVetPrint,1,LOJVEI1,,"P")]
		cNome_clien    := aVetPrint[1,1,nx,Eval(bVetPrint,1,NOMCLI1,,"P")]
		cOrcamento     := ""
		cEndereco      := aVetPrint[1,1,nx,Eval(bVetPrint,1,ENDCLI1,,"P")]
		cCidade        := aVetPrint[1,1,nx,Eval(bVetPrint,1,CIDCLI1,,"P")]
		cUF            := aVetPrint[1,1,nx,Eval(bVetPrint,1,UFCLI1,,"P")]
		cTelefone      := aVetPrint[1,1,nx,Eval(bVetPrint,1,TELCLI1,,"P")]

		cFil_VO1        := aVetPrint[1,1,nx,Eval(bVetPrint,1,FIL_VO1,,"P")]
		cMarca         := aVetPrint[1,1,nx,Eval(bVetPrint,1,CODMAR1,,"P")]
		cModelo        := aVetPrint[1,1,nx,Eval(bVetPrint,1,MODVEI1,,"P")]
		cFab_Mod       := Substr(aVetPrint[1,1,nx,Eval(bVetPrint,1,ANOCOR1,,"P")],1,9)
		cCor           := Substr(aVetPrint[1,1,nx,Eval(bVetPrint,1,ANOCOR1,,"P")],11,10)
		cChassi_Int    := Substr(aVetPrint[1,1,nx,Eval(bVetPrint,1,CHASSI1,,"P")],1,6)
		cChassi        := Substr(aVetPrint[1,1,nx,Eval(bVetPrint,1,CHASSI1,,"P")],8,25)
		cPlaca         := aVetPrint[1,1,nx,Eval(bVetPrint,1,PLAVEI1,,"P")]
		cCod_Frota     := aVetPrint[1,1,nx,Eval(bVetPrint,1,CODFRO1,,"P")]

		// Sintetico
		If Len( aVetPrint[ 2,1 ] ) == 0

         && Grava arquivo de trabalho para gerar a planilha
         DbSelectArea("TMP140")
			RecLock("TMP140", .T.)

			TMP140->Nro_OS        := cNro_OS
			TMP140->Dt_Abert      := dDt_Abert
			TMP140->Hr_Abert      := nHr_Abert
			TMP140->Cons_Abe      := cCons_Abe
			TMP140->Km            := nKm      
			TMP140->Proprietar    := cProprietar
			TMP140->Loja          := cLoja
			TMP140->Nome_clien    := cNome_clien
			TMP140->Orcamento     := cOrcamento
			TMP140->Endereco      := cEndereco
			TMP140->Cidade        := cCidade
			TMP140->UF            := cUF
			TMP140->Telefone      := cTelefone

			TMP140->Filial        := cFil_VO1
			TMP140->Marca         := cMarca
			TMP140->Modelo        := cModelo
			TMP140->Fab_Mod       := cFab_Mod
			TMP140->Cor           := cCor
			TMP140->Chassi_Int    := cChassi_Int
			TMP140->Chassi        := cChassi
			TMP140->Placa         := cPlaca
			TMP140->Cod_Frota     := cCod_Frota

			MsUnLock()

		EndIf
		
   EndIf

Next

// Ordem impressao
Asort(aVetPrint[ 2,1 ],,,{|x,y| x[Eval(bVetPrint,2,TIPTEM2,,"P")] < y[Eval(bVetPrint,2,TIPTEM2,,"P")] } )
Asort(aVetPrint[ 3,1 ],,,{|x,y| x[Eval(bVetPrint,3,TIPTEM3,,"P")]+x[Eval(bVetPrint,3,NOSNUM3,,"P")]+x[Eval(bVetPrint,3,GRUITE3,,"P")]+x[Eval(bVetPrint,3,CODITE3,,"P")] < y[Eval(bVetPrint,3,TIPTEM3,,"P")]+y[Eval(bVetPrint,3,NOSNUM3,,"P")]+y[Eval(bVetPrint,3,GRUITE3,,"P")]+y[Eval(bVetPrint,3,CODITE3,,"P")] } )
Asort(aVetPrint[ 4,1 ],,,{|x,y| x[Eval(bVetPrint,4,TIPTEM4,,"P")]+x[Eval(bVetPrint,4,GRUSER4,,"P")]+x[Eval(bVetPrint,4,CODSER4,,"P")] < y[Eval(bVetPrint,4,TIPTEM4,,"P")]+y[Eval(bVetPrint,4,GRUSER4,,"P")]+y[Eval(bVetPrint,4,CODSER4,,"P")] } )

For nx := 1 to Len( aVetPrint[ 2,1 ] )
	
	// Valida peca com saldo zero
	If ( (nTmpImp := Ascan(aTmpImp, {|x| x[2] == aVetPrint[2,1,nx,Eval(bVetPrint,2,TIPTEM2,,"P")] })) == 0 ) .or. !aTmpImp[nTmpImp,1]
		Loop
	EndIf
	
	lImpr := .t.
	
	// tipo de tempo
	@ FS_CABR140() , 01 psay  " "
	@ FS_CABR140() , 03 psay STR0017 //T Fat P/ Lj Nome Cliente----- CT Fec Liberada Fechada- Cancel.- Num NF -------Pecas TpoPad TpoTra TpoCob TpoVen ---Servicos
	@ FS_CABR140() , 03 psay aVetPrint[2,1,nx,Eval(bVetPrint,2,TIPTEM2,,"P")] +" "+;
							aVetPrint[2,1,nx,Eval(bVetPrint,2,FATPAR2,,"P")] +" "+;
							aVetPrint[2,1,nx,Eval(bVetPrint,2,FATLOJ2,,"P")] +" "+;
							left( aVetPrint[2,1,nx,Eval(bVetPrint,2,FATNOM2,,"P")] , 13 ) +" "+;
							aVetPrint[2,1,nx,Eval(bVetPrint,2,DEPGAR2,,"P")] +"  "+;
							aVetPrint[2,1,nx,Eval(bVetPrint,2,DEPINT2,,"P")] +" "+;
							aVetPrint[2,1,nx,Eval(bVetPrint,2,FUNFEC2,,"P")] +" "+;
							left(Dtoc(aVetPrint[2,1,nx,Eval(bVetPrint,2,DATDIS2,,"P")]),6)+right(Dtoc(aVetPrint[2,1,nx,Eval(bVetPrint,2,DATDIS2,,"P")]),2) +" "+;
							left(Dtoc(aVetPrint[2,1,nx,Eval(bVetPrint,2,DATFEC2,,"P")]),6)+right(Dtoc(aVetPrint[2,1,nx,Eval(bVetPrint,2,DATFEC2,,"P")]),2) +" "+;
							left(Dtoc(aVetPrint[2,1,nx,Eval(bVetPrint,2,DATCAN2,,"P")]),6)+right(Dtoc(aVetPrint[2,1,nx,Eval(bVetPrint,2,DATCAN2,,"P")]),2) +" "+;
							aVetPrint[2,1,nx,Eval(bVetPrint,2,NUMNFI2,,"P")] +"  "+;
							Transform(aVetPrint[2,1,nx,Eval(bVetPrint,2,VLRPEC2,,"P")],"@E 999,999.99") +" "+;
							Transform(aVetPrint[2,1,nx,Eval(bVetPrint,2,TEMPAD2,,"P")],"@R 999:99") +" "+;
							Transform(aVetPrint[2,1,nx,Eval(bVetPrint,2,TEMTRA2,,"P")],"@R 999:99") +" "+;
							Transform(aVetPrint[2,1,nx,Eval(bVetPrint,2,TEMCOB2,,"P")],"@R 999:99") +" "+;
							Transform(aVetPrint[2,1,nx,Eval(bVetPrint,2,TEMVEN2,,"P")],"@R 999:99") +"  "+;
							Transform(aVetPrint[2,1,nx,Eval(bVetPrint,2,VLRSRV2,,"P")],"@E 999,999.99")
     
   && Gera planilha
	If MV_PAR26 == 2

		cTp           := aVetPrint[2,1,nx,Eval(bVetPrint,2,TIPTEM2,,"P")]
		cFat_Par      := aVetPrint[2,1,nx,Eval(bVetPrint,2,FATPAR2,,"P")]
		cLj_Par       := aVetPrint[2,1,nx,Eval(bVetPrint,2,FATLOJ2,,"P")]
		cNome_Par     := aVetPrint[2,1,nx,Eval(bVetPrint,2,FATNOM2,,"P")]
		cDepto_Gar    := aVetPrint[2,1,nx,Eval(bVetPrint,2,DEPGAR2,,"P")]
		cDepto_Int    := aVetPrint[2,1,nx,Eval(bVetPrint,2,DEPINT2,,"P")]
		cCons_Fec     := aVetPrint[2,1,nx,Eval(bVetPrint,2,FUNFEC2,,"P")]
		dDt_Lib       := aVetPrint[2,1,nx,Eval(bVetPrint,2,DATDIS2,,"P")]
		dDt_Fec       := aVetPrint[2,1,nx,Eval(bVetPrint,2,DATFEC2,,"P")]
		dDt_Can       := aVetPrint[2,1,nx,Eval(bVetPrint,2,DATCAN2,,"P")]
		cNro_NF       := aVetPrint[2,1,nx,Eval(bVetPrint,2,NUMNFI2,,"P")]
		nPecas_TT     := aVetPrint[2,1,nx,Eval(bVetPrint,2,VLRPEC2,,"P")]
		nTpoPad_TT    := aVetPrint[2,1,nx,Eval(bVetPrint,2,TEMPAD2,,"P")]
		nTpoTra_TT    := aVetPrint[2,1,nx,Eval(bVetPrint,2,TEMTRA2,,"P")]
		nTpoCob_TT    := aVetPrint[2,1,nx,Eval(bVetPrint,2,TEMCOB2,,"P")]
		nTpoVen_TT    := aVetPrint[2,1,nx,Eval(bVetPrint,2,TEMVEN2,,"P")]
		nServico_TT   := aVetPrint[2,1,nx,Eval(bVetPrint,2,VLRSRV2,,"P")]

		// Sintetico
		If Eval( bValid , "MV_PAR03" , 2 , 2 )

         && Grava arquivo de trabalho para gerar a planilha
         DbSelectArea("TMP140")
			RecLock("TMP140", .T.)

			TMP140->Nro_OS        := cNro_OS
			TMP140->Dt_Abert      := dDt_Abert
			TMP140->Hr_Abert      := nHr_Abert
			TMP140->Cons_Abe      := cCons_Abe
			TMP140->Km            := nKm      
			TMP140->Proprietar    := cProprietar
			TMP140->Loja          := cLoja
			TMP140->Nome_clien    := cNome_clien
			TMP140->Orcamento     := cOrcamento
			TMP140->Endereco      := cEndereco
			TMP140->Cidade        := cCidade
			TMP140->UF            := cUF
			TMP140->Telefone      := cTelefone

			TMP140->Filial        := cFil_VO1
			TMP140->Marca         := cMarca
			TMP140->Modelo        := cModelo
			TMP140->Fab_Mod       := cFab_Mod
			TMP140->Cor           := cCor
			TMP140->Chassi_Int    := cChassi_Int
			TMP140->Chassi        := cChassi
			TMP140->Placa         := cPlaca
			TMP140->Cod_Frota     := cCod_Frota

			TMP140->Tp            := cTp
			TMP140->Fat_Par       := cFat_Par
			TMP140->Lj_Par        := cLj_Par
			TMP140->Nome_Par      := cNome_Par
			TMP140->Depto_Gar     := cDepto_Gar
			TMP140->Depto_Int     := cDepto_Int
			TMP140->Cons_Fec      := cCons_Fec
			TMP140->Dt_Lib        := dDt_Lib
			TMP140->Dt_Fec        := dDt_Fec
			TMP140->Dt_Can        := dDt_Can
			TMP140->Nro_NF        := cNro_NF
			TMP140->Pecas_TT      := nPecas_TT
			TMP140->TpoPad_TT     := nTpoPad_TT
			TMP140->TpoTra_TT     := nTpoTra_TT
			TMP140->TpoCob_TT     := nTpoCob_TT
			TMP140->TpoVen_TT     := nTpoVen_TT
			TMP140->Servico_TT    := nServico_TT
		
			MsUnLock()

		EndIf
		
	EndIf

	// Analitico
	If Eval( bValid , "MV_PAR03" , 3 , 2 )
		
		// Pecas
		If Len( aVetPrint[3,1] )  # 0
			
			ni := Ascan( aVetPrint[ 3 , 1 ] , {|x| x[Eval(bVetPrint,3,TIPTEM3,,"P")] == aVetPrint[ 2 , 1 , nx , Eval(bVetPrint,2,TIPTEM2,,"P") ] } )
			cTT := aVetPrint[ 2 , 1 , nx , Eval(bVetPrint,2,TIPTEM2,,"P") ]
			
			If ni # 0
				
				@ FS_CABR140() , 01 psay  " "
				@ FS_CABR140() , 08 psay STR0018 //PCS Relacao  Grp- Codigo da peca------------- Descricao----------------------- -Qtdade ProReq Formul ---Vlr Unit --Vlr Total
				
				For ni := ni to Len( aVetPrint[ 3,1 ] )
					
					cTT1 := aVetPrint[3,1,ni,1]
					If aVetPrint[3,1,ni,Eval(bVetPrint,3,QTDITE3,,"P")] # 0 .and. cTT1 == cTT
				
						@ FS_CABR140() , 12 psay aVetPrint[3,1,ni,Eval(bVetPrint,3,NOSNUM3,,"P")]+" "+;
												aVetPrint[3,1,ni,Eval(bVetPrint,3,GRUITE3,,"P")]+" "+;
												aVetPrint[3,1,ni,Eval(bVetPrint,3,CODITE3,,"P")]+" "+;
												left(aVetPrint[3,1,ni,Eval(bVetPrint,3,DESITE3,,"P")],32)+" "+;
												Transform(aVetPrint[3,1,ni,Eval(bVetPrint,3,QTDITE3,,"P")],"@E 999999.99")+" "+;
												aVetPrint[3,1,ni,Eval(bVetPrint,3,PROREQ3,,"P")]+" "+;
												aVetPrint[3,1,ni,Eval(bVetPrint,3,FORMULP3,,"P")]+"  "+;
												Transform(aVetPrint[3,1,ni,Eval(bVetPrint,3,VLRPEC3,,"P")],"@E 999,999.99")+"  "+;
												Transform(aVetPrint[3,1,ni,Eval(bVetPrint,3,VLRTOT3,,"P")],"@E 999,999.99")
						
					   && Gera planilha
						If MV_PAR26 == 2
	
	                  && Grava arquivo de trabalho para gerar a planilha
				         DbSelectArea("TMP140")
							RecLock("TMP140", .T.)
	
							TMP140->Nro_OS        := cNro_OS
							TMP140->Dt_Abert      := dDt_Abert
							TMP140->Hr_Abert      := nHr_Abert
							TMP140->Cons_Abe      := cCons_Abe
							TMP140->Km            := nKm      
							TMP140->Proprietar    := cProprietar
							TMP140->Loja          := cLoja
							TMP140->Nome_clien    := cNome_clien
							TMP140->Orcamento     := cOrcamento
							TMP140->Endereco      := cEndereco
							TMP140->Cidade        := cCidade
							TMP140->UF            := cUF
							TMP140->Telefone      := cTelefone
				
							TMP140->Filial        := cFil_VO1
							TMP140->Marca         := cMarca
							TMP140->Modelo        := cModelo
							TMP140->Fab_Mod       := cFab_Mod
							TMP140->Cor           := cCor
							TMP140->Chassi_Int    := cChassi_Int
							TMP140->Chassi        := cChassi
							TMP140->Placa         := cPlaca
							TMP140->Cod_Frota     := cCod_Frota
	
							TMP140->Tp            := cTp
							TMP140->Fat_Par       := cFat_Par
							TMP140->Lj_Par        := cLj_Par
							TMP140->Nome_Par      := cNome_Par
							TMP140->Depto_Gar     := cDepto_Gar
							TMP140->Depto_Int     := cDepto_Int
							TMP140->Cons_Fec      := cCons_Fec
							TMP140->Dt_Lib        := dDt_Lib
							TMP140->Dt_Fec        := dDt_Fec
							TMP140->Dt_Can        := dDt_Can
							TMP140->Nro_NF        := cNro_NF
							TMP140->Pecas_TT      := nPecas_TT
							TMP140->TpoPad_TT     := nTpoPad_TT
							TMP140->TpoTra_TT     := nTpoTra_TT
							TMP140->TpoCob_TT     := nTpoCob_TT
							TMP140->TpoVen_TT     := nTpoVen_TT
							TMP140->Servico_TT    := nServico_TT
							
							TMP140->Relacao       := aVetPrint[3,1,ni,Eval(bVetPrint,3,NOSNUM3,,"P")]
							TMP140->Grupo         := aVetPrint[3,1,ni,Eval(bVetPrint,3,GRUITE3,,"P")]
							TMP140->Cod_Item      := aVetPrint[3,1,ni,Eval(bVetPrint,3,CODITE3,,"P")]
							TMP140->Des_Item      := aVetPrint[3,1,ni,Eval(bVetPrint,3,DESITE3,,"P")]
							TMP140->Qtdade        := aVetPrint[3,1,ni,Eval(bVetPrint,3,QTDITE3,,"P")]
							TMP140->Prod_Req      := aVetPrint[3,1,ni,Eval(bVetPrint,3,PROREQ3,,"P")]
							TMP140->Formula       := aVetPrint[3,1,ni,Eval(bVetPrint,3,FORMULP3,,"P")]
							TMP140->Vlr_Unit      := aVetPrint[3,1,ni,Eval(bVetPrint,3,VLRPEC3,,"P")]
							TMP140->Vlr_Total     := aVetPrint[3,1,ni,Eval(bVetPrint,3,VLRTOT3,,"P")]
				
							MsUnLock()

						EndIf
						
					EndIf
					
				Next
				
			EndIf
			
		EndIf
		
		// Servicos
		If Len( aVetPrint[ 4, 1] ) # 0
			
			ni  := Ascan( aVetPrint[ 4 , 1 ] , {|x| x[Eval(bVetPrint,4,TIPTEM4,,"P")] == aVetPrint[ 2 , 1 , nx , Eval(bVetPrint,2,TIPTEM2,,"P") ] } )
			cTT := aVetPrint[ 2 , 1 , nx , Eval(bVetPrint,2,TIPTEM2,,"P") ]
			
			If ni # 0
				
				@ FS_CABR140() , 01 psay  " "
				@ FS_CABR140() , 08 psay STR0019 //Srv TS. GS Codigo Servico- Descricao----------------------- Produt Nome Produtivo--- TpoPad TpoTra TpoCob TpoVen ---Servicos
				
				For ni := ni to Len( aVetPrint[ 4,1 ] )
					
					cTT1 := aVetPrint[4,1,ni,1]
					If  cTT1 == cTT
						
						@ FS_CABR140() , 12 psay aVetPrint[4,1,ni,Eval(bVetPrint,4,TIPSER4,,"P")] +" "+;
												aVetPrint[4,1,ni,Eval(bVetPrint,4,GRUSER4,,"P")] +" "+;
												aVetPrint[4,1,ni,Eval(bVetPrint,4,CODSER4,,"P")] +" "+;
												aVetPrint[4,1,ni,Eval(bVetPrint,4,DESSER4,,"P")] +"   "+;
												aVetPrint[4,1,ni,Eval(bVetPrint,4,CODPRO4,,"P")] +" "+;
												left( aVetPrint[4,1,ni,Eval(bVetPrint,4,NOMPRO4,,"P")] , 17 ) +" "+;
												Transform(aVetPrint[4,1,ni,Eval(bVetPrint,4,TEMPAD4,,"P")],"@R 999:99") +" "+;
												Transform(aVetPrint[4,1,ni,Eval(bVetPrint,4,TEMTRA4,,"P")] ,"@R 999:99") +" "+;
												Transform(aVetPrint[4,1,ni,Eval(bVetPrint,4,TEMCOB4,,"P")], "@R 999:99") +" "+;
												Transform( aVetPrint[4,1,ni,Eval(bVetPrint,4,TEMVEN4,,"P")],"@R 999:99") +"  "+;
												Transform(aVetPrint[4,1,ni,Eval(bVetPrint,4,VLRSER4,,"P")],"@E 999,999.99")
						

					   && Gera planilha
						If MV_PAR26 == 2
	
	                  && Grava arquivo de trabalho para gerar a planilha
				         DbSelectArea("TMP140")
							RecLock("TMP140", .T.)
	
							TMP140->Nro_OS        := cNro_OS
							TMP140->Dt_Abert      := dDt_Abert
							TMP140->Hr_Abert      := nHr_Abert
							TMP140->Cons_Abe      := cCons_Abe
							TMP140->Km            := nKm      
							TMP140->Proprietar    := cProprietar
							TMP140->Loja          := cLoja
							TMP140->Nome_clien    := cNome_clien
							TMP140->Orcamento     := cOrcamento
							TMP140->Endereco      := cEndereco
							TMP140->Cidade        := cCidade
							TMP140->UF            := cUF
							TMP140->Telefone      := cTelefone
				
							TMP140->Filial        := cFil_VO1
							TMP140->Marca         := cMarca
							TMP140->Modelo        := cModelo
							TMP140->Fab_Mod       := cFab_Mod
							TMP140->Cor           := cCor
							TMP140->Chassi_Int    := cChassi_Int
							TMP140->Chassi        := cChassi
							TMP140->Placa         := cPlaca
							TMP140->Cod_Frota     := cCod_Frota
	
							TMP140->Tp            := cTp
							TMP140->Fat_Par       := cFat_Par
							TMP140->Lj_Par        := cLj_Par
							TMP140->Nome_Par      := cNome_Par
							TMP140->Depto_Gar     := cDepto_Gar
							TMP140->Depto_Int     := cDepto_Int
							TMP140->Cons_Fec      := cCons_Fec
							TMP140->Dt_Lib        := dDt_Lib
							TMP140->Dt_Fec        := dDt_Fec
							TMP140->Dt_Can        := dDt_Can
							TMP140->Nro_NF        := cNro_NF
							TMP140->Pecas_TT      := nPecas_TT
							TMP140->TpoPad_TT     := nTpoPad_TT
							TMP140->TpoTra_TT     := nTpoTra_TT
							TMP140->TpoCob_TT     := nTpoCob_TT
							TMP140->TpoVen_TT     := nTpoVen_TT
							TMP140->Servico_TT    := nServico_TT
							
							TMP140->Tipo_Srv      := aVetPrint[4,1,ni,Eval(bVetPrint,4,TIPSER4,,"P")]
							TMP140->Grupo_Srv     := aVetPrint[4,1,ni,Eval(bVetPrint,4,GRUSER4,,"P")]
							TMP140->Cod_Srv       := aVetPrint[4,1,ni,Eval(bVetPrint,4,CODSER4,,"P")]
							TMP140->Des_Srv       := aVetPrint[4,1,ni,Eval(bVetPrint,4,DESSER4,,"P")]
							TMP140->Produtivo     := aVetPrint[4,1,ni,Eval(bVetPrint,4,CODPRO4,,"P")]
							TMP140->Nome_Prod     := aVetPrint[4,1,ni,Eval(bVetPrint,4,NOMPRO4,,"P")]
							TMP140->TpoPad        := aVetPrint[4,1,ni,Eval(bVetPrint,4,TEMPAD4,,"P")]
							TMP140->TpoTra        := aVetPrint[4,1,ni,Eval(bVetPrint,4,TEMTRA4,,"P")]
							TMP140->TpoCob        := aVetPrint[4,1,ni,Eval(bVetPrint,4,TEMCOB4,,"P")]
							TMP140->TpoVen        := aVetPrint[4,1,ni,Eval(bVetPrint,4,TEMVEN4,,"P")]
							TMP140->Servico       := aVetPrint[4,1,ni,Eval(bVetPrint,4,VLRSER4,,"P")]
				
							MsUnLock()

						Endif

					Endif
					
				Next
				
			EndIf
			
		EndIf
		
	EndIf
	
Next

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥FS_CABR140∫Autor  ≥Fabio               ∫ Data ≥  06/13/01   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Cabecalho OFIOR140                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FS_CABR140()

Private cTitulo , cabec1 , cabec2 , nomeprog , tamanho , nCaracter
Private cbTxt,cbCont,cString,Li,wnRel

cbTxt    := Space(10)
cbCont   := 0
cString  := "TRA"
Li       := 80
wnRel    := "OFIOR140"

cTitulo  := STR0020 //Relatorio de Ordens de Servico
cabec1   := STR0021 //Nro OS-- Abertura Hr Ab CT Abe ProVei Loja Nome do Cliente--- OrÁament EndereÁo---------------------- Cidade--------- UF Telefone---
cabec2   := STR0022 //Filial-------- Mc. Modelo do Veiculo-------------------- Fab./Mod. Cor------- ChaInt Chassi do Veiculo----------- Placa----- CodFrt-

nomeprog := "OFIOR140"
tamanho	 := "M"
nCaracter:= 15

If nLin == 0 .Or. nLin >= 60
	nLin := cabec(ctitulo,cabec1,cabec2,nomeprog,tamanho,nCaracter) + 1
Else
	nLin++
EndIf

Return( nLin )

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥FS_MONTAVET∫Autor  ≥Fabio              ∫ Data ≥  06/15/01   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Monta vetor para impressao                                 ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FS_MONTAVET()

Local aVetPrint := {}

/*
1 - Total da OS
2 - total do tipo de tempo
3 - Pecas
4 - Servicos
5 - Resumido
6 - Total do resumido
*/

Aadd( aVetPrint , { {} , { STR0023 , STR0024 , STR0025 , STR0026 , STR0027 , STR0028 , STR0029 , STR0030 , STR0031 , STR0032 , STR0033 , STR0034 , STR0035 , STR0058 , STR0036 , STR0037 , STR0038, STR0151 } , { "NUMOSV" , "DATABE" , "HORABE" , "FUNABE" , "PROVEI" , "LOJVEI" , "NOMCLI" , "ENDCLI" , "CIDCLI" , "UFCLI" , "TELCLI" , "CODMAR" , "MODVEI" , "ANOCOR" , "CHASSI" , "PLAVEI" , "CODFRO" , "FIL_VO1", "KM" } } ) //Nro OS/Abertura/Hr Ab/CT Abe/ProVei/Loja/Nome do Cliente/Endereco do Cliente/Cidade/UF/Telefone/Mc/Modelo do Veiculo/Fab./Mod. Cor/ChaInt Chassi do Veiculo/Placa/CodFrt/Filial
Aadd( aVetPrint , { {} , { "T" , STR0039 , STR0028 , STR0029 , STR0040 , STR0041 , STR0042 , STR0043 , STR0044 , STR0008 , STR0009 , STR0010 , STR0011 , STR0012 , STR0013 , "Depto Int" , "Depto Gar" } , { "TIPTEM" , "FATPAR" , "FATLOJ" , "FATNOM" , "FUNFEC" , "DATDIS" , "DATFEC" , "DATCAN" , "NUMNFI" , "VLRPEC" , "TEMPAD" , "TEMTRA" , "TEMCOB" , "TEMVEN" , "VLRSRV" , "DEPGAR" , "DEPINT" } } ) //Fat P//Loja/Nome do Cliente/CT Fec/Liberada/Fechada/Cancel./Num NF/Peca/TpoPad/TpoTra/TpoCob/TpoVen/Servicos
Aadd( aVetPrint , { {} , { "T" , STR0045 , STR0046 , STR0047 , STR0006 , STR0048 , STR0049 , STR0050 , STR0051 , STR0052 } , { "TIPTEM" , "NOSNUM" , "GRUITE" , "CODITE" , "DESITE" , "QTDITE" , "PROREQ" , "FORMULP" , "VLRPEC" , "VLRTOT" } } ) //Relacao/Grp/Codigo da Peca/Descricao/Qtdade/ProReq/Formul/Vlr Unit/Vlr Total
Aadd( aVetPrint , { {} , { "T" , STR0053 , STR0054 , STR0055 , STR0006 , STR0056 , STR0057 , STR0009 , STR0010 , STR0011 , STR0012 , STR0013 } , { "TIPTEM" , "TIPSER" , "GRUSER" , "CODSER" , "DESSER" , "CODPRO" , "NOMPRO" , "TEMPAD" , "TEMTRA" , "TEMCOB" , "TEMVEN" , "VLRSER" } } ) //TS./GS/Codigo do Servico/Descricao/Produt/Nome Produtivo/TpoPad/TpoTra/TpoCob/TpoVen/Servicos

Return( aVetPrint )

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥FS_SOMAVAL∫Autor  ≥Fabio               ∫ Data ≥  06/19/01   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Soma valores                                               ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FS_SOMAVAL( cTipOperacao , aVetPrint , aResumido , aDepto , bVetPrint , bResumido , bDepto , bValid , aSomas )

Local nPosReg := 0 , aArea:={}
Local bSomas := {|aSomas,cCampo_x| ( cCampox := cCampo_x ) , aSomas[Ascan( aSomas,{|x| Alltrim(x[1]) == Alltrim(cCampox) }) , 2] }

Private cCampox := ""

If cTipOperacao == "P"   // Pecas
	
	// Soma no Total dos Itens Resumido
	nPosReg := 0
	If Len( aResumido[1,1] ) # 0
		nPosReg := Ascan( aResumido[1,1] , { |x| x[Eval(bResumido,1,RTIPTEM1,,"P")] == Eval(bSomas,aSomas,"TIPTEM") } )
	EndIf
	
	If nPosReg == 0
		Aadd( aResumido[1,1] , {Eval(bSomas,aSomas,"TIPTEM"),VOI->VOI_DESTTE,0,0,0,0,0,0,0,0,VOI->VOI_SITTPO,0,VO3->VO3_NUMOSV} )
		nPosReg := Len( aResumido[1,1] )
	EndIf
	
	If VO2->VO2_DEVOLU == "0"
		
		// Unitario
		aResumido[ 1 , 1 , nPosReg , Eval(bResumido,1,RQTDITE1,,"P") ] -= Eval(bSomas,aSomas,"QTDREQ")
		aResumido[ 1 , 1 , nPosReg , Eval(bResumido,1,RVLRPEC1,,"P") ] -= ( Eval(bSomas,aSomas,"VALPEC") * Eval(bSomas,aSomas,"QTDREQ") )
		
		// Total dos tipo de tempo resumido
		aResumido[ 2 , 1 , 1 , Eval(bResumido,2,RQTDITE2,,"P") ] -= Eval(bSomas,aSomas,"QTDREQ")
		aResumido[ 2 , 1 , 1 , Eval(bResumido,2,RVLRPEC2,,"P") ] -= ( Eval(bSomas,aSomas,"VALPEC") * Eval(bSomas,aSomas,"QTDREQ") )
		
	Else
		
		// Unitario
		aResumido[ 1 , 1 , nPosReg , Eval(bResumido,1,RQTDITE1,,"P") ] += Eval(bSomas,aSomas,"QTDREQ")
		aResumido[ 1 , 1 , nPosReg , Eval(bResumido,1,RVLRPEC1,,"P") ] += ( Eval(bSomas,aSomas,"VALPEC") * Eval(bSomas,aSomas,"QTDREQ") )
		aResumido[ 1 , 1 , nPosReg , Eval(bResumido,1,13,,"P") ] := VO3->VO3_NUMOSV
		
		// Total dos tipo de tempo resumido
		aResumido[ 2 , 1 , 1 , Eval(bResumido,2,RQTDITE2,,"P") ] += Eval(bSomas,aSomas,"QTDREQ")
		aResumido[ 2 , 1 , 1 , Eval(bResumido,2,RVLRPEC2,,"P") ] += ( Eval(bSomas,aSomas,"VALPEC") * Eval(bSomas,aSomas,"QTDREQ") )
		
	EndIf
	
	// Soma no Total dos Itens Resumido por Departamento
	nPosReg   := 0
	If Len( aDepto[1,1] ) # 0
		nPosReg := Ascan( aDepto[1,1] , { |x| x[Eval(bDepto,1,DDEPTO1,,"P")]+x[Eval(bDepto,1,DSITTPO1,,"P")] == Alltrim(Eval(bSomas,aSomas,"DEPGAR")+Eval(bSomas,aSomas,"DEPINT"))+VOI->VOI_SITTPO } )
	EndIf
	
	If nPosReg == 0
		If Empty(Alltrim(Eval(bSomas,aSomas,"DEPGAR")+Eval(bSomas,aSomas,"DEPINT")))
			cDepto := ""
			cDesDepto := STR0072 //" SEM DEPARTAMENTO    "
		Else
			cDepto := Alltrim(Eval(bSomas,aSomas,"DEPGAR")+Eval(bSomas,aSomas,"DEPINT"))
			cDesDepto := Substr(SX5->X5_DESCRI,1,20)
		Endif
		If !(Empty(Alltrim(Eval(bSomas,aSomas,"DEPGAR")+Eval(bSomas,aSomas,"DEPINT")))) .and. VOI->VOI_DEPGAR <> "0" .or. VOI->VOI_DEPINT <> "0"
			Aadd( aDepto[1,1] , {cDepto,cDesDepto,0,0,0,0,0,0,0,0,VOI->VOI_SITTPO} )
			nPosReg := Len( aDepto[1,1] )
		ElseIf Empty(Alltrim(Eval(bSomas,aSomas,"DEPGAR")+Eval(bSomas,aSomas,"DEPINT")))
			Aadd( aDepto[1,1] , {cDepto,cDesDepto,0,0,0,0,0,0,0,0,VOI->VOI_SITTPO} )
			nPosReg := Len( aDepto[1,1] )
		Else
			nPosReg := Ascan( aDepto[1,1] , { |x| x[2] == STR0072 } )
		Endif
	EndIf
	
	If VO2->VO2_DEVOLU == "0"
		
		// Unitario
		aDepto[ 1 , 1 , nPosReg , Eval(bDepto,1,DQTDITE1,,"P") ] -= Eval(bSomas,aSomas,"QTDREQ")
		aDepto[ 1 , 1 , nPosReg , Eval(bDepto,1,DVLRPEC1,,"P") ] -= ( Eval(bSomas,aSomas,"VALPEC") * Eval(bSomas,aSomas,"QTDREQ") )
		
		// Total dos departamentos resumido
		aDepto[ 2 , 1 , 1 , Eval(bDepto,2,DQTDITE2,,"P") ] -= Eval(bSomas,aSomas,"QTDREQ")
		aDepto[ 2 , 1 , 1 , Eval(bDepto,2,DVLRPEC2,,"P") ] -= ( Eval(bSomas,aSomas,"VALPEC") * Eval(bSomas,aSomas,"QTDREQ") )
		
	Else
		
		aDepto[ 1 , 1 , nPosReg , Eval(bDepto,1,DQTDITE1,,"P") ] += Eval(bSomas,aSomas,"QTDREQ")
		aDepto[ 1 , 1 , nPosReg , Eval(bDepto,1,DVLRPEC1,,"P") ] += ( Eval(bSomas,aSomas,"VALPEC") * Eval(bSomas,aSomas,"QTDREQ") )
		
		// Total dos departamentos resumido
		aDepto[ 2 , 1 , 1 , Eval(bDepto,2,DQTDITE2,,"P") ] += Eval(bSomas,aSomas,"QTDREQ")
		aDepto[ 2 , 1 , 1 , Eval(bDepto,2,DVLRPEC2,,"P") ] += ( Eval(bSomas,aSomas,"VALPEC") * Eval(bSomas,aSomas,"QTDREQ") )
		
	EndIf
	//   EndIf
	
	// Soma no Total dos Itens
	nPosReg := 0
	If Len( aVetPrint[2,1] ) # 0
		nPosReg := Ascan( aVetPrint[2,1] , { |x| x[Eval(bVetPrint,2,TIPTEM2,,"P")] == Eval(bSomas,aSomas,"TIPTEM") } )
	EndIf
	
	If nPosReg == 0
		Aadd( aVetPrint[2,1] , {Eval(bSomas,aSomas,"TIPTEM"),Eval(bSomas,aSomas,"FATPAR"),Eval(bSomas,aSomas,"LOJA"),SA1->A1_NOME,;
		Eval(bSomas,aSomas,"FUNFEC"),Eval(bSomas,aSomas,"DATDIS"),Eval(bSomas,aSomas,"DATFEC"),Eval(bSomas,aSomas,"DATCAN"),Eval(bSomas,aSomas,"NUMNFI"),0,0,0,0,0,0,Eval(bSomas,aSomas,"DEPGAR"),Eval(bSomas,aSomas,"DEPINT")} )
		nPosReg := Len( aVetPrint[2,1] )
	EndIf
	
	If VO2->VO2_DEVOLU == "0"
		aVetPrint[ 2 , 1 , nPosReg , Eval(bVetPrint,2,VLRPEC2,,"P") ] -= ( Eval(bSomas,aSomas,"VALPEC") * Eval(bSomas,aSomas,"QTDREQ") )
	Else
		aVetPrint[ 2 , 1 , nPosReg , Eval(bVetPrint,2,VLRPEC2,,"P") ] += ( Eval(bSomas,aSomas,"VALPEC") * Eval(bSomas,aSomas,"QTDREQ") )
	EndIf
	
	// Soma nos Itens
	nPosReg2:= nPosReg
	nPosReg := 0
	If Len( aVetPrint[3,1] ) # 0
		nPosReg := Ascan( aVetPrint[3,1] , { |x| x[Eval(bVetPrint,3,TIPTEM3,,"P")]+x[Eval(bVetPrint,3,GRUITE3,,"P")]+x[Eval(bVetPrint,3,CODITE3,,"P")]+x[Eval(bVetPrint,3,PROREQ3,,"P")]+x[Eval(bVetPrint,3,FORMULP3,,"P")] == Eval(bSomas,aSomas,"TIPTEM")+Eval(bSomas,aSomas,"GRUITE")+Eval(bSomas,aSomas,"CODITE")+Eval(bSomas,aSomas,"PROREQ")+Eval(bSomas,aSomas,"FORMUL") } )
	EndIf
	
	If nPosReg == 0
		Aadd( aVetPrint[3,1] , { Eval(bSomas,aSomas,"TIPTEM") , Eval(bSomas,aSomas,"NOSNUM") , Eval(bSomas,aSomas,"GRUITE") , Eval(bSomas,aSomas,"CODITE") , SB1->B1_DESC , 0 , Eval(bSomas,aSomas,"PROREQ") , Eval(bSomas,aSomas,"FORMUL") , 0 , 0 } )
		nPosReg := Len( aVetPrint[3,1] )
	EndIf
	
	If VO2->VO2_DEVOLU == "0"
		
		aVetPrint[ 3 , 1 , nPosReg , Eval(bVetPrint,3,QTDITE3,,"P") ] -= Eval(bSomas,aSomas,"QTDREQ")
		aVetPrint[ 3 , 1 , nPosReg , Eval(bVetPrint,3,VLRPEC3,,"P") ] := ((aVetPrint[ 3 , 1 , nPosReg , Eval(bVetPrint,3,VLRPEC3,,"P") ]-(Eval(bSomas,aSomas,"QTDREQ")*Eval(bSomas,aSomas,"VALPEC")))/aVetPrint[ 3 , 1 , nPosReg , Eval(bVetPrint,3,QTDITE3,,"P") ])
		aVetPrint[ 3 , 1 , nPosReg , Eval(bVetPrint,3,VLRTOT3,,"P") ] -= ( Eval(bSomas,aSomas,"VALPEC") * Eval(bSomas,aSomas,"QTDREQ") )
		
	Else
		
		aVetPrint[ 3 , 1 , nPosReg , Eval(bVetPrint,3,QTDITE3,,"P") ] += Eval(bSomas,aSomas,"QTDREQ")
		aVetPrint[ 3 , 1 , nPosReg , Eval(bVetPrint,3,VLRPEC3,,"P") ] := ((aVetPrint[ 3 , 1 , nPosReg , Eval(bVetPrint,3,VLRPEC3,,"P") ]+(Eval(bSomas,aSomas,"QTDREQ")*Eval(bSomas,aSomas,"VALPEC")))/aVetPrint[ 3 , 1 , nPosReg , Eval(bVetPrint,3,QTDITE3,,"P") ])
		aVetPrint[ 3 , 1 , nPosReg , Eval(bVetPrint,3,VLRTOT3,,"P") ] += ( Eval(bSomas,aSomas,"VALPEC") * Eval(bSomas,aSomas,"QTDREQ") )
		
	EndIf
	
Else
	
	// Calcula tempos e valor so servico
	aCodSer := FG_CALVLSER( aCodSer , Eval(bSomas,aSomas,"TIPTEM")+Eval(bSomas,aSomas,"TIPSER")+Eval(bSomas,aSomas,"CODSER") , Eval(bSomas,aSomas,"TIPVER"))
	
	If VOI->VOI_SITTPO == "3" .And. MV_PAR17 == 2

		If Eval(bSomas,aSomas,"TIPVER") == "F"
			
			aArea := sGetArea(aArea,Alias())
			aArea := sGetArea(aArea,"VO4")
			
			VO4->(DbSetOrder(1))
			VO4->(DbGoTo(Val(VSC->VSC_RECVO4)))

			If !Empty(VO4->VO4_DATFEC) .or. !Empty(VO4->VO4_DATCAN)
				aCodSer[1] := VO4->VO4_VALINT
			Else
				If VOK->VOK_INCTEM == "3"
					If aCodSer[6]  // se nao foi somado soma
					    if VOK->VOK_INCMOB == "2"
							aCodSer[1] := VO4->VO4_VALVEN // Valor Srv Interno    // Trabalhado
						Else
							aCodSer[1] := (VO4->VO4_TEMTRA / 100) * VO4->VO4_VALHOR // Valor Srv Interno    // Trabalhado
						Endif
					EndIf
				Else
					If aCodSer[6]  // se nao foi somado soma
					    if VOK->VOK_INCMOB == "2"
							aCodSer[1] := VO4->VO4_VALVEN // Valor Srv Interno    // Trabalhado
						Else
							aCodSer[1] := (VO4->VO4_TEMPAD / 100) * VO4->VO4_VALHOR // Valor Srv Interno    // Fabrica + Conc + Informado
						Endif	
					EndIf
				Endif
			Endif
			
			sRestArea(aArea)
			
		Else
			
			if !Empty(VO4->VO4_DATFEC) .or. !Empty(VO4->VO4_DATCAN)
				aCodSer[1] := VO4->VO4_VALINT
			Else
				if VOK->VOK_INCTEM == "3"
					If aCodSer[6]  // se nao foi somado soma  
					    if VOK->VOK_INCMOB == "2"
     						aCodSer[1] := VO4->VO4_VALVEN  // Valor Srv Interno    // Trabalhado
					    Else
     						aCodSer[1] := (VO4->VO4_TEMTRA / 100) * VO4->VO4_VALHOR // Valor Srv Interno    // Trabalhado
						Endif
					Endif
				Else
					If aCodSer[6]  // se nao foi somado soma
					    if VOK->VOK_INCMOB == "2"
     						aCodSer[1] := VO4->VO4_VALVEN  // Valor Srv Interno    // Trabalhado
					    Else
							aCodSer[1] := (VO4->VO4_TEMPAD / 100) * VO4->VO4_VALHOR // Valor Srv Interno    // Fabrica + Conc + Informado
						Endif	
					Endif
				Endif
			Endif
			
		EndIf
		
	EndIf
	
	If ( !Empty(VO4->VO4_DATCAN) .And. MV_PAR17 == 1 )
		aCodSer[1] := 0
	EndIf
	
	// Soma no Total dos Itens Resumido
	nPosReg := 0
	If Len( aResumido[1,1] ) # 0
		nPosReg := Ascan( aResumido[1,1] , { |x| x[Eval(bResumido,1,RTIPTEM1,,"P")] == Eval(bSomas,aSomas,"TIPTEM") } )
	EndIf
	
	If nPosReg == 0
		Aadd( aResumido[1,1] , {Eval(bSomas,aSomas,"TIPTEM"),VOI->VOI_DESTTE,0,0,0,0,0,0,0,0,VOI->VOI_SITTPO,0,VO4->VO4_NUMOSV} )
		nPosReg := Len( aResumido[1,1] )
	EndIf
	
	If aCodSer[6]  // se nao foi somado soma
		
		aResumido[ 1 , 1 , nPosReg , Eval(bResumido,1,RTEMPAD1,,"P") ] += aCodSer[2]   // tempo padrao
		aResumido[ 1 , 1 , nPosReg , Eval(bResumido,1,RTEMVEN1,,"P") ] += aCodSer[4]   // tempo vendido
		
		aResumido[ 2 , 1 , 1 , Eval(bResumido,2,RTEMPAD2,,"P") ] += aCodSer[2]   // tempo padrao
		aResumido[ 2 , 1 , 1 , Eval(bResumido,2,RTEMVEN2,,"P") ] += aCodSer[4]   // tempo vendido
		
	EndIf
	
	aResumido[ 1 , 1 , nPosReg , Eval(bResumido,1,RTEMTRA1,,"P") ] += aCodSer[5]   // tempo trabalhado
	aResumido[ 1 , 1 , nPosReg , Eval(bResumido,1,RTEMCOB1,,"P") ] += aCodSer[3]   // tempo cobrado
	aResumido[ 1 , 1 , nPosReg , Eval(bResumido,1,RVLRSER1,,"P") ] += aCodSer[1]   // Valor Srv
	
	aResumido[ 2 , 1 , 1 , Eval(bResumido,2,RTEMTRA2,,"P") ] += aCodSer[5]   // tempo trabalhado
	aResumido[ 2 , 1 , 1 , Eval(bResumido,2,RTEMCOB2,,"P") ] += aCodSer[3]   // tempo cobrado
	aResumido[ 2 , 1 , 1 , Eval(bResumido,2,RVLRSER2,,"P") ] += aCodSer[1]   // Valor Srv
	
	// Soma no Total dos Itens Resumido Departamente
	nPosReg := 0
	If Len( aDepto[1,1] ) # 0
		
		nPosReg := Ascan( aDepto[1,1] , { |x| x[Eval(bDepto,1,DDEPTO1,,"P")]+x[Eval(bDepto,1,DSITTPO1,,"P")] == Alltrim(Eval(bSomas,aSomas,"DEPGAR")+Eval(bSomas,aSomas,"DEPINT"))+VOI->VOI_SITTPO } )
		
	EndIf
	
	If nPosReg == 0
		If Empty(Alltrim(Eval(bSomas,aSomas,"DEPGAR")+Eval(bSomas,aSomas,"DEPINT")))
			cDepto := ""
			cDesDepto := STR0072  //" SEM DEPARTAMENTO    "
		Else
			cDepto := Alltrim(Eval(bSomas,aSomas,"DEPGAR")+Eval(bSomas,aSomas,"DEPINT"))
			cDesDepto := Substr(SX5->X5_DESCRI,1,20)
		Endif
		If !(Empty(Alltrim(Eval(bSomas,aSomas,"DEPGAR")+Eval(bSomas,aSomas,"DEPINT")))) .and. VOI->VOI_DEPGAR <> "0" .or. VOI->VOI_DEPINT <> "0"
			Aadd( aDepto[1,1] , {cDepto,cDesDepto,0,0,0,0,0,0,0,0,VOI->VOI_SITTPO} )
			nPosReg := Len( aDepto[1,1] )
		ElseIf Empty(Alltrim(Eval(bSomas,aSomas,"DEPGAR")+Eval(bSomas,aSomas,"DEPINT")))
			Aadd( aDepto[1,1] , {cDepto,cDesDepto,0,0,0,0,0,0,0,0,VOI->VOI_SITTPO} )
			nPosReg := Len( aDepto[1,1] )
		Else
			nPosReg := Ascan( aDepto[1,1] , { |x| x[2] == STR0072 } )
		Endif
	EndIf
	
	If aCodSer[6]  // se nao foi somado soma
		
		aDepto[ 1 , 1 , nPosReg , Eval(bDepto,1,DTEMPAD1,,"P") ] += aCodSer[2]   // tempo padrao
		aDepto[ 1 , 1 , nPosReg , Eval(bDepto,1,DTEMVEN1,,"P") ] += aCodSer[4]   // tempo vendido
		
		aDepto[ 2 , 1 , 1 , Eval(bDepto,2,DTEMPAD2,,"P") ] += aCodSer[2]   // tempo padrao
		aDepto[ 2 , 1 , 1 , Eval(bDepto,2,DTEMVEN2,,"P") ] += aCodSer[4]   // tempo vendido
		
	EndIf
	
	aDepto[ 1 , 1 , nPosReg , Eval(bDepto,1,DTEMTRA1,,"P") ] += aCodSer[5]   // tempo trabalhado
	aDepto[ 1 , 1 , nPosReg , Eval(bDepto,1,DTEMCOB1,,"P") ] += aCodSer[3]   // tempo cobrado
	aDepto[ 1 , 1 , nPosReg , Eval(bDepto,1,DVLRSER1,,"P") ] += aCodSer[1]   // Valor Srv
	
	aDepto[ 2 , 1 , 1 , Eval(bDepto,2,DTEMTRA2,,"P") ] += aCodSer[5]   // tempo trabalhado
	aDepto[ 2 , 1 , 1 , Eval(bDepto,2,DTEMCOB2,,"P") ] += aCodSer[3]   // tempo cobrado
	aDepto[ 2 , 1 , 1 , Eval(bDepto,2,DVLRSER2,,"P") ] += aCodSer[1]   // Valor Srv
	
	// Soma no Total dos Servicos
	nPosReg := 0
	If Len( aVetPrint[2,1] ) # 0
		nPosReg := Ascan( aVetPrint[2,1] , { |x| x[Eval(bVetPrint,2,TIPTEM2,,"P")] == Eval(bSomas,aSomas,"TIPTEM") } )
	EndIf
	
	If nPosReg == 0
		Aadd( aVetPrint[2,1] , {Eval(bSomas,aSomas,"TIPTEM"),Eval(bSomas,aSomas,"FATPAR"),Eval(bSomas,aSomas,"LOJA"),SA1->A1_NOME,Eval(bSomas,aSomas,"FUNFEC"),Eval(bSomas,aSomas,"DATDIS"),Eval(bSomas,aSomas,"DATFEC"),Eval(bSomas,aSomas,"DATCAN"),Eval(bSomas,aSomas,"NUMNFI"),0,0,0,0,0,0,Eval(bSomas,aSomas,"DEPGAR"),Eval(bSomas,aSomas,"DEPINT")} )
		nPosReg := Len( aVetPrint[2,1] )
	EndIf
	
	// Manoel - 11/Abril/2005
	aVetPrint[ 2 , 1 , nPosReg , Eval(bVetPrint,2,DEPGAR2,,"P") ] := Eval(bSomas,aSomas,"DEPGAR")
	aVetPrint[ 2 , 1 , nPosReg , Eval(bVetPrint,2,DEPINT2,,"P") ] := Eval(bSomas,aSomas,"DEPINT")
	
	If aCodSer[6]  // se nao foi somado soma
		aVetPrint[ 2 , 1 , nPosReg , Eval(bVetPrint,2,TEMPAD2,,"P") ] += aCodSer[2]   // tempo padrao
		aVetPrint[ 2 , 1 , nPosReg , Eval(bVetPrint,2,TEMVEN2,,"P") ] += aCodSer[4]   // tempo vendido
	EndIf
	
	aVetPrint[ 2 , 1 , nPosReg , Eval(bVetPrint,2,TEMTRA2,,"P") ] += aCodSer[5]   // tempo trabalhado
	aVetPrint[ 2 , 1 , nPosReg , Eval(bVetPrint,2,TEMCOB2,,"P") ] += aCodSer[3]   // tempo cobrado
	aVetPrint[ 2 , 1 , nPosReg , Eval(bVetPrint,2,VLRSRV2,,"P") ] += aCodSer[1]   // Valor Srv
	
	// Soma nos Servicos
	nPosReg := 0
	If Len( aVetPrint[4,1] ) # 0
		nPosReg := Ascan( aVetPrint[4,1] , { |x| x[Eval(bVetPrint,4,TIPTEM4,,"P")]+x[Eval(bVetPrint,4,TIPSER4,,"P")]+x[Eval(bVetPrint,4,GRUSER4,,"P")]+x[Eval(bVetPrint,4,CODSER4,,"P")]+x[Eval(bVetPrint,4,CODPRO4,,"P")] == Eval(bSomas,aSomas,"TIPTEM")+Eval(bSomas,aSomas,"TIPSER")+Eval(bSomas,aSomas,"GRUSER")+Eval(bSomas,aSomas,"CODSER")+Eval(bSomas,aSomas,"CODPRO") } )
	EndIf
	
	If nPosReg == 0
		Aadd( aVetPrint[4,1] , { Eval(bSomas,aSomas,"TIPTEM") , Eval(bSomas,aSomas,"TIPSER") , Eval(bSomas,aSomas,"GRUSER") , Eval(bSomas,aSomas,"CODSER") , Substr(VO6->VO6_DESSER,1,30) , Eval(bSomas,aSomas,"CODPRO") , VAI->VAI_NOMTEC , 0 , 0 , 0 , 0 , 0 } )
		nPosReg := Len( aVetPrint[4,1] )
	EndIf
	
	If aCodSer[6]  // se nao foi somado soma
		aVetPrint[ 4 , 1 , nPosReg , Eval(bVetPrint,4,TEMPAD4,,"P") ] += aCodSer[2]   // tempo padrao
		aVetPrint[ 4 , 1 , nPosReg , Eval(bVetPrint,4,TEMVEN4,,"P") ] += aCodSer[4]   // tempo vendido
	EndIf
	
	aVetPrint[ 4 , 1 , nPosReg , Eval(bVetPrint,4,TEMTRA4,,"P") ] += aCodSer[5]   // tempo trabalhado
	aVetPrint[ 4 , 1 , nPosReg , Eval(bVetPrint,4,TEMCOB4,,"P") ] += aCodSer[3]   // tempo cobrado
	aVetPrint[ 4 , 1 , nPosReg , Eval(bVetPrint,4,VLRSER4,,"P") ] += aCodSer[1]   // Valor Srv
	
	nTmpPadA  := 0
	nTmpVendA := 0
	If aCodSer[6]  // se nao foi somado soma
		nTmpPadA  := aCodSer[2]   // tempo padrao
		nTmpVendA := aCodSer[4]   // tempo vendido
	EndIf
	
	nTmpTrabA := aCodSer[5]   // tempo trabalhado
	nTmpCobA := aCodSer[3]   // tempo cobrado
	nValSrvA= aCodSer[1]   // Valor Srv
	
	nTs := Ascan( aTipSer, { |x| x[1]+x[2] == VO1->VO1_NUMOSV + VO4->VO4_TIPSER } )
	
	If nTs == 0
		aAdd(aTipSer, { VO1->VO1_NUMOSV, VO4->VO4_TIPSER, nTmpPadA, nTmpVendA, nTmpTrabA, nTmpCobA, nValSrvA , VO1->VO1_FILIAL , VOK->VOK_TIPHOR , VOK->VOK_DESSER } )
	Else
		aTipSer[nTs,3]+=nTmpPadA
		aTipSer[nTs,4]+=nTmpVendA
		aTipSer[nTs,5]+=nTmpTrabA
		aTipSer[nTs,6]+=nTmpCobA
		aTipSer[nTs,7]+=nValSrvA
	EndIf
	
EndIf

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥FS_VALSTATUS∫Autor  ≥Fabio             ∫ Data ≥  10/10/01   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Valida status do tipo de tempo                             ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FS_VALSTATUS(cArquivo)

Local nx2:=0 , cCpoArq := cArquivo+"_DATABE"+cArquivo+"_DATDIS"+cArquivo+"_DATFEC"+cArquivo+"_DATCAN"
Local cVarReferencia := ""

If 1 == 2 // Chamada somente para nao dar WARNING de compilacao
	FS_VALSTATUS("")
EndIf

DbSelectArea(cArquivo)

If MV_PAR02 # 1
	
	cVarReferencia := Substr(cCpoArq,((MV_PAR02*10)-19),10)
	For nx2:=((MV_PAR02*10)-9) to Len(cCpoArq)+1 Step 10
		If nx2<=Len(cCpoArq) .and. !Empty(&(Substr(cCpoArq,nx2,10)))
			Return(.f.)
		Else
			If FieldPos(cVarReferencia)#0 .and. Empty(&(cVarReferencia))
				Return(.f.)
			EndIf
		EndIf
	Next
	
EndIf

Return(.t.)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥ FS_TOTOS ∫Autor  ≥Fabio               ∫ Data ≥  10/10/01   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥Totaliza OS                                                 ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FS_TOTOS(bVetPrint , bResumido , bDepto , cFilVO1 , cFilVOI )

Local nPosResumo := 0 , nPosReg := 0 , nQtdReg := 0

// OS por tipo de tempo
For nPosResumo := 1 to Len(aResumido[ 1 , 1 ])
	
	nQtdReg := 0
	For nPosReg := 1 to Len(aVetPrint[ 3 , 1 ])
		
		If aVetPrint[ 3 , 1, nPosReg , Eval(bVetPrint,3,TIPTEM3,,"P") ] == aResumido[ 1 , 1 , nPosResumo , Eval(bResumido,1,RTIPTEM1,,"P") ] ;
			.And. aVetPrint[ 3 , 1, nPosReg , Eval(bVetPrint,3,QTDITE3,,"P") ] > 0
			
			nQtdReg += 1
			
		EndIf
		
	Next
	
	If Len(aVetPrint[ 4 , 1 ]) # 0 .And. Ascan( aVetPrint[4,1] , { |x| x[Eval(bVetPrint,4,TIPTEM4,,"P")] == aResumido[ 1 , 1 , nPosResumo , Eval(bResumido,1,RTIPTEM1,,"P") ] } ) # 0
		nQtdReg += 1
	EndIf
	
	If nQtdReg > 0
		
		If !Empty(cFilVOI)
			cFilVOI := cFilVO1
		EndIf
		VOI->(DbSetOrder(1))
		VOI->(DbSeek( cFilVOI + aResumido[ 1 , 1 , nPosResumo , Eval(bResumido,1,RTIPTEM1,,"P") ] ))
		
		nPosReg := Ascan( aVetPrint[2,1] , { |x| x[Eval(bVetPrint,2,TIPTEM2,,"P")] == aResumido[ 1 , 1 , nPosResumo , Eval(bResumido,1,RTIPTEM1,,"P") ] } )
		
		nPos := aScan(aQtdOS, { |x| x[1]+x[2] == VO1->( VO1_NUMOSV)+VOI->VOI_SITTPO  } )
		If nPos == 0
			nPosReg := Ascan( aDepto[1,1] , { |x| x[Eval(bDepto,1,DDEPTO1,,"P")]+x[Eval(bDepto,1,DSITTPO1,,"P")] == Alltrim(aVetPrint[2,1,nPosReg, Eval(bVetPrint,2,DEPGAR2,,"P")]+aVetPrint[2,1,nPosReg, Eval(bVetPrint,2,DEPINT2,,"P")])+VOI->VOI_SITTPO } )
			If nPosReg > 0
				aDepto[ 1 , 1 , nPosReg , Eval(bDepto,1,DQTDOSV1,,"P") ] += 1
				aDepto[ 2 , 1 , 1       , Eval(bDepto,2,DQTDOSV2,,"P") ] += 1
			Else
				nPosReg := Ascan( aDepto[1,1] , { |x| x[2] == STR0072 } )
				aDepto[ 1 , 1 , nPosReg , Eval(bDepto,1,DQTDOSV1,,"P") ] += 1
				aDepto[ 2 , 1 , 1       , Eval(bDepto,2,DQTDOSV2,,"P") ] += 1
			EndIf
		EndIf
		
		aResumido[ 1 , 1 , nPosResumo , Eval(bResumido,1,RQTDOSV1,,"P") ] += 1
		aResumido[ 2 , 1 , 1          , Eval(bResumido,2,RQTDOSV2,,"P") ] += 1
		
		nPosReg := Ascan( aResumido[1,1] , { |x| x[Eval(bResumido,1,RTIPOSV1,,"P")] == VOI->VOI_SITTPO } )
		
		nPos := aScan(aQtdOS, { |x| x[1]+x[2] == VO1->( VO1_FILIAL )+VO1->( VO1_NUMOSV)+VOI->VOI_SITTPO } )
		
		If nPos == 0 .and. nPosReg > 0
			Aadd( aQtdOS, {VO1->( VO1_FILIAL )+VO1->( VO1_NUMOSV),VOI->VOI_SITTPO } )
			aResumido[ 1 , 1 , nPosReg , Eval(bResumido,1,RQTDTIP1,,"P") ] += 1
			aResumido[ 2 , 1 , 1       , Eval(bResumido,2,RQTDTIP2,,"P") ] += 1
		EndIf
		
	EndIf
	
Next

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Funcao    ≥VALIDPERG ∫ Autor ≥ Valdir F. Silva    ∫ Data ≥  03/07/01   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Verifica a existencia das perguntas criando-as caso seja   ∫±±
±±∫          ≥ necessario (caso nao existam).                             ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function ValidPerg
Local _sAlias := Alias()
Local aRegs := {}
Local i,j
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,Len(SX1->X1_GRUPO))
aAdd(aRegs,{cPerg,"20",STR0078,"","","mv_chJ","N",1,0,0,"C","","mv_par20","1="+STR0079,"","","","","2="+STR0080,"","","","","","","","","","","","","","","","","","","",""}) // Lista Os s/ Requisicao ? / Nao / Sim
aAdd(aRegs,{cPerg,"21",STR0081,"","","mv_chk","C",1,0,0,"G","","mv_par21","","","","","","","","","","","","","","","","","","","","","","","","","VD",""}) // Departamento Interno ?
aAdd(aRegs,{cPerg,"22",STR0082,"","","mv_chl","C",1,0,0,"G","","mv_par22","","","","","","","","","","","","","","","","","","","","","","","","","VF",""}) // Departamento Garantia ?
aAdd(aRegs,{cPerg,"23",STR0083,"","","MV_CHM","C",6,0,0,"G","","MV_PAR23","","","","","","","","","","","","","","","","","","","","","","","","","XT3",""}) // Segmento do Cliente ?
aAdd(aRegs,{cPerg,"24",STR0084,"","","MV_CHN","C",FWSizeFilial(),0,0,"G","","MV_PAR24","","","","","","","","","","","","","","","","","","","","","","","","","SM0","","033"}) // Filial Inicial ?
aAdd(aRegs,{cPerg,"25",STR0085,"","","MV_CHO","C",FWSizeFilial(),0,0,"G","","MV_PAR25","","","","","","","","","","","","","","","","","","","","","","","","","SM0","","033"}) // Filial Final ?
aAdd(aRegs,{cPerg,"26",STR0091,"","","MV_CHP","C",1,0,0,"C","","MV_PAR26",STR0079,"","","","",STR0080,"","","","","","","","","","","","","","","","","","","","",""}) // Gera planilha ?
For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
If DbSeek(cPerg+"20")
	RecLock("SX1",.f.)
	X1_DEF01 := "Nao"
	X1_DEF02 := "Sim"
	MsUnlock()
Endif
If DbSeek(cPerg+"01")
	RecLock("SX1",.f.)
	X1_TAMANHO := 40
	X1_PICTURE := "!!!!/!!!!/!!!!/!!!!/!!!!/!!!!/!!!!/!!!!/"
	X1_VALID   := ""
	MsUnlock()
Endif
_sAlias := Alias()
dbSelectArea(_sAlias)
Return
