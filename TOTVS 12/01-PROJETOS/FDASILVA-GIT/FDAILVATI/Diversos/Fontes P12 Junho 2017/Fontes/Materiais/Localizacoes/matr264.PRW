#INCLUDE "MATR264.CH"
#INCLUDE "PROTHEUS.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATR264  ³ Autor ³Bruno Schmidt			³ Data ³ 10/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ REGISTRO DE INVENTARIO PERMANENTE EN UNIDADES FISICAS      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³Data    ³ BOPS     ³ Motivo da Alteracao                  ³±±
±±³L.Enríquez  ³21.12.16³SERINN001 ³ Se realizó merge contra los cambios  ³±±
±±³            ³        ³-375      ³ hechos para dejar de usar CriaTrab y ³±±
±±³            ³        ³          ³ utilizar clase FWTemporaryTable.     ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function MATR264()
Local oReport   := Nil
Local lOk		:= .T.
Local lImpR4	:= FindFunction( "TRepInUse" ) .And. TRepInUse()
	Private oTmpTable := Nil

Private titulo		:= ""
Private nomeprog	:= STR0005

If lOk .And. lImpR4

	oReport := ReportDef()
	
	If Valtype( oReport ) == 'O'
		If ! Empty( oReport:uParam )
			Pergunte( oReport:uParam, .F. )
		EndIf
		
		oReport:PrintDialog()
	Endif
Endif
	
oReport := Nil

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³Bruno Schmidt		    ³ Data ³ 10/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatorio                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()

Local aOrdem    := {}
Local cPicD1Qt  := PesqPict("SD1","D1_QUANT" ,18)
Local cPicD2Qt  := PesqPict("SD2","D2_QUANT" ,18)
Local cTamD1Qt  := TamSX3('D1_QUANT')[1]
Local cTamD2Qt  := TamSX3('D2_QUANT')[1]
Local cTamD1Doc := TamSX3('D1_DOC')[1]
Local cPicB2Qt  := PesqPictQt("B2_QATU",18)
Local oSection1
Local oSection2
Local oSection3
Local oReport 
Local oCell         
Local cDesc1 := ""
Local cDesc2 := ""
Local cDesc3 := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:=TReport():New("MATR264",substr(STR0001,1,94),"MTR264",{|oReport| IIf (Len(Alltrim(MV_PAR10)) >= 4 .And. Len(Alltrim(MV_PAR10)) < 8 ,ReportPrint(oReport),VerPar())},cDesc1+cDesc2+cDesc3)//validação 4 digitos na pergunta estabelecimento
oReport:SetTotalInLine(.F.)

Pergunte("MTR264",.F.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao da Sessao 1 - Dados do Produto                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1 := TRSection():New(oReport,STR0063,{"SA1","SA2"}) //"Cabecalio"
oSection1 :SetTotalInLine(.F.)
oSection1 :SetReadOnly()
oSection1 :SetLineStyle()
oSection1 :SetHeaderPage()
oSection1 :NCOLS:=1
TRCell():New(oSection1,"CODIGO"	,"",STR0071	,/*Picture*/,TAMSX3("B1_COD")[1] ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"TIPO"	,"",STR0025 ,/*Picture*/,10         		 ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"DESC"	,"",STR0072	,/*Picture*/,TAMSX3("B1_DESC")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"CODUN"  ,"",STR0073	,/*Picture*/,10         	     ,/*lPixel*/,/*{|| code-block de impressao }*/)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao da Sessao 2 - Cont. dos dados do Produto           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection2 := TRSection():New(oSection1,STR0064,{"SB1","SB2"}) //"Produtos (Parte 2)"
oSection2 :SetTotalInLine(.F.)
oSection2 :SetReadOnly()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao da Sessao 3 - Movimentos                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection3 := TRSection():New(oSection2,STR0065,{"SD1","SD2","SD3"}) //"Movimentação dos Produtos"
oSection3 :SetTotalInLine(.F.)
oSection3 :SetTotalText(STR0021) //"T O T A I S  :"
oSection3 :SetReadOnly() 

oSection3 :NCOLS:=1 
TRCell():New(oSection1," "	,"",SPACE(80),/*Picture*/,80,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1," "	,"",SPACE(80),/*Picture*/,80,/*lPixel*/,/*{|| code-block de impressao }*/) 
TRCell():New(oSection1," "	,"",Replicate("_",77),/*Picture*/,80,/*lPixel*/,/*{|| code-block de impressao }*/) 
TRCell():New(oSection1," "	,"","DOCUMENTO DE TRASLADO, COMPROBANTE DE PAGO, DOCUMENTO INTERNO O SIMILAR      :"+CRLF+Replicate("_",77),/*Picture*/,80,/*lPixel*/,/*{|| code-block de impressao }*/)
oSection3 :NCOLS:=0
TRCell():New(oSection3,"dDtMov"		,"   ",STR0040				,/*Picture*/,13         ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"Tipo"		,"   ",STR0058+" (Tabla 10)","@!"		,18			,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"cCF"		,"   "," "					,"@!"		,04         ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"SERIE"		,"   ",STR0074				,"@!"		,10			,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"cDoc"		,"   ",STR0044				,"@!"		,29			,/*lPixel*/,/*{|| code-block de impressao }*/) 
TRCell():New(oSection3,"cTraco1"	,"   ","|"+CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
TRCell():New(oSection3,"Tp Oper"	,"   ",STR0075 				,"@!"		,32			,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"cTraco1"	,"   ","|"+CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
TRCell():New(oSection3,"nENTQtd"	,"   ",STR0045				,cPicD1Qt	,20			,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"cTraco2"	,"   ","|"+CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
TRCell():New(oSection3,"nSAIQtd"	,"   ",STR0050	   			,cPicD2Qt	,20			,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"cTraco6"	,"   ","|"+CRLF+"|"			,/*Picture*/,1			,/*lPixel*/,{|| "|" })
TRCell():New(oSection3,"nSALDQtd"	,"   ",STR0051	   			,cPicD1Qt	,20			,/*lPixel*/,/*{|| code-block de impressao }*/)
       
TRFunction():New(oSection3:Cell("nENTQtd"),NIL,"SUM",/*oBreak*/,"",cPicD1Qt	,/*uFormula*/,.T.,.F.) 

TRFunction():New(oSection3:Cell("nSAIQtd"),NIL,"SUM",/*oBreak*/,"",cPicD2Qt	,/*uFormula*/,.T.,.F.) 

TRFunction():New(oSection3:Cell("nSALDQtd"),NIL,"ONPRINT",/*oBreak*/,"",cPicB2Qt  ,{|| oSection3:Cell("nSALDQtd"):GetValue(.T.) },.T.,.F.) 


Return(oReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Bruno Schmidt		    ³ Data ³ 10/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport)

Local oSection1:= oReport:Section(1) 
Local oSection2:= oReport:Section(1):Section(1)  
Local oSection3:= oReport:Section(1):Section(1):Section(1) 
Local cSelectD1 := '', cWhereD1 := '%%'
Local cSelectD2 := '', cWhereD2 := '', cD2EMISSAO := ''
Local cSelectD3 := '', cWhereD3 := '%%'
Local cWhereRE  := ''
Local cAlias    := ''
Local cProdAnt  := ''
Local cLocalAnt := ''
Local cSeqIni   := '999999'
Local cPERIODO  := ''
Local CprodAux  := ''
Local nTipo     := 0
Local nEntradas	:= 0
Local Saidas	:= 0
Local nSaida    := 0
Local nTam		:=18
Local aSalAtu   := {0,0,0,0,0,0,0}
Local lQuery 	:= .F. 
Local lSB9ok	:= .F.
Local nTamCod   := TamSX3("B1_COD")[1]
Local lUsaD2DIG := IIF(FindFunction("UsaD2DTDIG"), UsaD2DTDIG(), .F.)
Local cDepTrf   := SuperGetMv("MV_DEPTRANS",.F.,"95")	// Dep.transferencia
Local aArea		  := GetArea()
Local cRUC 		  :=""
Local cRAZONSOCIAL:="" 
Local cESTAB 	  :=""
Local cCODIGO     :=""
Local lTranSB2  := SuperGetMv("MV_TRANSB2" ,.F.,.F.)	// Atualiza saldos de transferencia
Local cTP :=""

#IFNDEF TOP
	Local cCondicao := ''
#ELSE
	Local cAliasTop := ''
#ENDIF


titulo	:= oReport:Title()

oReport:SetCustomText( {|| Cabec264( oReport ) })  


Private bBloco := { |nV,nX| Trim(nV)+IIf(Valtype(nX)='C',"",Str(nX,1)) }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³MV_CUSREP - Parametro utilizado para habilitar o calculo do   ³
//³            Custo de Reposicao.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lCusRep  := SuperGetMv("MV_CUSREP",.F.,.F.) .And. (FindFunction("MA330AvRep") .And. MA330AvRep())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se utiliza custo unificado por Empresa/Filial       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Genera segundo arquivo de Trabalho                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB1")
dbSetOrder(1)
Set Softseek On
dbseek(cFilial+mv_par01)
Set Softseek Off
cCond1:="SB1->B1_COD"
cCond2:="mv_par02"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera arquivo de Trabalho                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTamQ:=TamSX3("B2_QATU")
aTamT:=TamSX3("B2_VFIM1")
aTamC:=TamSX3("B2_CM1")
aTamX:=TamSX3("F4_CF")
aTamF:=TamSX3("A2_COD")
aTamL:=TamSX3("A2_LOJA")

aCampos := {}
AADD(aCampos,{"PRODUTO"  ,"C",nTamCod,0})
AADD(aCampos,{"EMISSAO"  ,"D",08,0})
AADD(aCampos,{"SEQCALC"  ,"C",14,0})
AADD(aCampos,{"NUMSEQ"   ,"C",14,0})
AADD(aCampos,{"TES"      ,"C",03,0})
AADD(aCampos,{"CF"       ,"C",aTamX[1],aTamX[2]})
AADD(aCampos,{"TIPODOC"  ,"C",03,0})
AADD(aCampos,{"NUMDOC"   ,"C",TamSX3('D1_DOC')[1],0})
AADD(aCampos,{"SERIE"    ,"C",03,0})
AADD(aCampos,{"QUANT"    ,"N",aTamQ[1],aTamQ[2]})
AADD(aCampos,{"CLIFOR"   ,"C",aTamF[1],aTamF[2]})
AADD(aCampos,{"LOJA"     ,"C",aTamL[1],aTamL[2]})
AADD(aCampos,{"UM"       ,"C",03,0})
AADD(aCampos,{"DTDIGIT"  ,"D",08,0})
AADD(aCampos,{"NODIA"    ,"C",10,0})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtragem do relatório                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao SQL                            ³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeSqlExpr(oReport:uParam)
	

		cAliasTop := "TRC"

	lQuery := .T.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query do relatorio da secao 1                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:Section(1):BeginQuery()	

    If lUsaD2DIG
    	cD2EMISSAO := "% D2_DTDIGIT EMISSAO,%"
    Else
    	cD2EMISSAO := "% D2_EMISSAO EMISSAO,%"
    EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Complemento do Where da tabela SD2                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cWhereD2 := "%" 
	cWhereD2 += " SD2.D2_LOCAL ='"+mv_par07+"' AND "
	// Verifica se usa o campo D2_DTDIGIT ou nao, de acordo com a funcao UsaD2DTDIG
    If lUsaD2DIG
		cWhereD2 += " SD2.D2_DTDIGIT >= '"+Dtos(mv_par05)+"' AND "
		cWhereD2 += " SD2.D2_DTDIGIT <= '"+Dtos(mv_par06)+"' AND "
	Else
		cWhereD2 += " SD2.D2_EMISSAO >= '"+Dtos(mv_par05)+"' AND "
		cWhereD2 += " SD2.D2_EMISSAO <= '"+Dtos(mv_par06)+"' AND "
	EndIf
	cWhereD2 += "%"    
	
	cWhereRE := "%" 
	cWhereRE += " (SD2.D2_REMITO   = '" + Space(TamSx3('D2_REMITO')[1]) + "' OR SD2.D2_TPDCENV IN ('1','A')) "	
	cWhereRE += "%" 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Complemento do WHERE da tabela SD3                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    cWhereD3 := "%"
   	cWhereD3 += " SD3.D3_LOCAL ='"+mv_par07+"' AND" 
   	
	If !lTranSB2 
		cWhereD3 += " SD3.D3_LOCAL <> '"+cDepTrf+"' AND"
	EndIf
   	If SuperGetMV('MV_D3ESTOR', .F., 'N') == 'N'
   		cWhereD3 += " SD3.D3_ESTORNO <> 'S' AND"
   	EndIf  
	If SuperGetMV('MV_D3SERVI', .F., 'N') == 'N' .And. IntDL()
		cWhereD3 += " ( (D3_SERVIC = '   ') OR (D3_SERVIC <> '   ' AND D3_TM <= '500' AND D3_STSERV = '3') ) AND"
	EndIf		      	
	cWhereD3 += "%"	

	cOrder := "%"
	If UPPER(TcGetDB()) != "INFORMIX"    
		cOrder += " PRODUTO, EMISSAO, NUMSEQ, TES, UM,DTDIGIT" 	 	
	Else
		cOrder += " 2, 5, 4, 6"
	EndIf

	cOrder += "%"
	
	BeginSql Alias cAliasTop
	
		SELECT 	 B1_TIPO TIPO, 				
		         D1_COD PRODUTO,
		         D1_SEQCALC SEQCALC,
		         D1_NUMSEQ NUMSEQ,
		         D1_DTDIGIT EMISSAO,
		         D1_TES TES,
		         D1_CF CF, 
		         D1_ESPECIE TIPODOC,
		         D1_DOC NUMDOC,
		         D1_SERIE SERIE,
		         D1_QUANT QUANT,
		         D1_FORNECE CLIFOR,
		         D1_LOJA LOJA,
		         D1_UM UM,
		         D1_DTDIGIT DTDIGIT,
		         F1_NODIA NODIA,
				 SD1.R_E_C_N_O_
	
		FROM %table:SD1% SD1,%table:SF4% SF4,%table:SB1% SB1,%table:SF1% SF1

		WHERE SD1.D1_FILIAL  =  %xFilial:SD1%	AND
              SD1.D1_COD     >= %Exp:mv_par01% 	AND
              SD1.D1_COD     <= %Exp:mv_par02%  AND          
		      SD1.D1_LOCAL   =  %Exp:mv_par07%  AND
		      SD1.D1_DTDIGIT >= %Exp:mv_par05% 	AND
			  SD1.D1_DTDIGIT <= %Exp:mv_par06%	AND		
			  SD1.D1_ORIGLAN <> 'LF'           	AND
			  SD1.D1_REMITO  = ' '             	AND
			  SD1.D1_TIPO_NF >= ' '            	AND
			  SD1.%NotDel%						AND
			  SF4.F4_FILIAL  =  %xFilial:SF4%	AND 	
			  SF4.F4_CODIGO  = SD1.D1_TES 		AND
			  SF4.F4_ESTOQUE = 'S' 				AND
			  SF4.%NotDel%                     	AND      
			  SB1.B1_FILIAL  =  %xFilial:SB1%	AND 	
			  SB1.B1_COD     = SD1.D1_COD 		AND
              SB1.B1_TIPO    >= %Exp:mv_par03% 	AND
              SB1.B1_TIPO    <= %Exp:mv_par04% 	AND          			  
              SB1.%NotDel%     						AND         
				SF1.F1_FILIAL = %xFilial:SF1%  AND 
				SF1.F1_DOC = SD1.D1_DOC   AND
				SF1.F1_SERIE = SD1.D1_SERIE AND 
				SF1.F1_FORNECE = SD1.D1_FORNECE  AND 
				SF1.F1_LOJA = SD1.D1_LOJA      AND   	 		
				SF1.F1_TIPO = SD1.D1_TIPO      AND  
              SF1.%NotDel%                     	         
              
	    UNION
	    
		SELECT 	B1_TIPO TIPO,
		        D2_COD PRODUTO,
		        D2_SEQCALC SEQCALC,
		        D2_NUMSEQ NUMSEQ,
		        %Exp:cD2EMISSAO%
		        D2_TES TES,
		        D2_CF CF,
		        D2_ESPECIE TIPODOC,
		        D2_DOC NUMDOC,
		        D2_SERIE SERIE,
		        D2_QUANT QUANT,
		        D2_CLIENTE CLIFOR,
		        D2_LOJA LOJA,
		        D2_UM UM, 
		        D2_DTDIGIT DTDIGIT, 
		        F2_NODIA NODIA,
				SD2.R_E_C_N_O_

		FROM %table:SD2% SD2,%table:SF4% SF4,%table:SB1% SB1,%table:SF2% SF2

		WHERE SD2.D2_FILIAL  =  %xFilial:SD2%	AND
              SD2.D2_COD     >= %Exp:mv_par01% 	AND
              SD2.D2_COD     <= %Exp:mv_par02% AND          
		      %Exp:cWhereD2%
			  SD2.D2_ORIGLAN <> 'LF'           	AND
			  %Exp:cWhereRE%                   	AND
			  SD2.%NotDel%						AND
			  SF4.F4_FILIAL  =  %xFilial:SF4%	AND 	
			  SF4.F4_CODIGO  = SD2.D2_TES 		AND
			  SF4.F4_ESTOQUE = 'S' 				AND
			  SF4.%NotDel%                     	AND      
			  SB1.B1_FILIAL  =  %xFilial:SB1%	AND 	
			  SB1.B1_COD     = SD2.D2_COD 		AND
              SB1.B1_TIPO    >= %Exp:mv_par03% 	AND
              SB1.B1_TIPO    <= %Exp:mv_par04% 	AND          			  
              SB1.%NotDel%                      AND
				SF2.F2_FILIAL = %xFilial:SF2%  AND 
				SF2.F2_DOC = SD2.D2_DOC   AND 
				SF2.F2_SERIE = SD2.D2_SERIE AND 
				SF2.F2_CLIENTE = SD2.D2_CLIENTE  AND 
				SF2.F2_LOJA = SD2.D2_LOJA      AND 	
				SF2.F2_TIPO = SD2.D2_TIPO      AND	  
              SF2.%NotDel%                     	             			  

		UNION		
	
		SELECT 	B1_TIPO TIPO,
		        D3_COD PRODUTO,
		        D3_SEQCALC SEQCALC,
		        D3_NUMSEQ NUMSEQ,
		        D3_EMISSAO EMISSAO, 
		        D3_TM TES, 
		        D3_CF CF, 
		        D3_CF TIPODOC,
		        D3_DOC NUMDOC,
		        ' ' SERIE,
		        D3_QUANT QUANT,
				' ' CLIFOR,
				' ' LOJA,	
				D3_UM UM,
				D3_EMISSAO DTDIGIT, 
				D3_NODIA NODIA, 
				SD3.R_E_C_N_O_
				
		FROM %table:SD3% SD3,%table:SB1% SB1

		WHERE SD3.D3_FILIAL  =  %xFilial:SD3%	AND
              SD3.D3_COD     >= %Exp:mv_par01% 	AND
              SD3.D3_COD     <= %Exp:mv_par02% AND
		      SD3.D3_EMISSAO >= %Exp:mv_par05% 	AND
			  SD3.D3_EMISSAO <= %Exp:mv_par06%	AND
			  %Exp:cWhereD3%                      
			  SD3.%NotDel%						AND
			  SB1.B1_FILIAL  =  %xFilial:SB1%	AND 	
			  SB1.B1_COD     = SD3.D3_COD 		AND
              SB1.B1_TIPO    >= %Exp:mv_par03% 	AND
              SB1.B1_TIPO    <= %Exp:mv_par04% 	AND          			  
              SB1.%NotDel%                     	                       

		ORDER BY %Exp:cOrder%
		
	EndSql 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Metodo EndQuery ( Classe TRSection )                                    ³
	//³                                                                        ³
	//³Prepara o relatorio para executar o Embedded SQL.                       ³
	//³                                                                        ³
	//³ExpA1 : Array com os parametros do tipo Range                           ³
	//³                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)
	
		aEval(aCampos, {|e| If(e[2]!= "C", TCSetField("TRC", e[1], e[2],e[3],e[4]),Nil)})
		MTR264FillTrb(aCampos)	
		
#ELSE
	dbSelectArea("SB2")
	dbSetOrder(1)
	
	dbSelectArea("SD1")
	dbSetOrder(5)
	
	dbSelectArea("SD2")
	dbSetOrder(1)
	
	dbSelectArea("SD3")
	dbSetOrder(3)

	cNomeArq:=CriaTrab(aCampos)
		
	dbUseArea( .T., __cRDDNTTS, cNomeArq, "TRB", if(.F. .Or. .F., !.F., NIL), .F. )

	IndRegua("TRB",cNomeArq,'PRODUTO+Dtos(EMISSAO)+NUMSEQ+TES',,,STR0011)  //"Selecionando Registros..."

	dbSelectArea("SB1")
	dbSetOrder(1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao Advpl                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeAdvplExpr(oReport:uParam)

	cCondicao := 'B1_FILIAL == "'+xFilial("SB1")+'".And.' 
	cCondicao += 'B1_COD >= "'+mv_par01+'".And.B1_COD <="'+mv_par02+'".And.'
	cCondicao += 'B1_TIPO >= "'+mv_par03+'".And.B1_TIPO <="'+mv_par04+'"'

	oReport:Section(1):SetFilter(cCondicao,IndexKey())
	
	DbSelectArea("SB1")
	While !Eof() 

   		dbSelectArea("SB2")
	   	dbSeek(cFilial+SB1->B1_COD+mv_par07)
    	
	   	lGravado  := .F.
   		cProdAnt  := SB1->B1_COD
		cLocalAnt := SB2->B2_LOCAL

		dbSelectArea("SD1")
		dbSeek(cFilial+SB1->B1_COD+SB2->B2_LOCAL)
		dbSelectArea("SD2")
	   	dbSeek(cFilial+SB1->B1_COD+SB2->B2_LOCAL)
   		dbSelectArea("SD3")
	   	dbSeek(cFilial+SB1->B1_COD+SB2->B2_LOCAL)

	   	dbSelectArea("SD1")
	   	dbSeek(xFilial("SD1")+SB1->B1_COD+SB2->B2_LOCAL)

   		While ! Eof() .And. D1_FILIAL == xFilial("SD1") .And. D1_COD == cProdAnt .And.(D1_LOCAL == cLocalAnt)

			dbSelectArea("SF4")
			dbSeek(cFilial+SD1->D1_TES)
			dbSelectArea("SD1")

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Para paises do MercoSul, desprezar as Notas Fiscais que foram ³
			//³ ingressadas por Remitos de Salida...                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        	If ! Empty(D1_REMITO)
           		dbSkip()
	           	Loop
        	EndIf
        	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//| Notas geradas pelo EIC considerar somente notas de FOB       |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        	If D1_TIPO_NF $ '6789AB'
           		dbSkip()
	           	Loop
        	EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Despreza Notas Fiscais Lancadas Pelo Modulo do Livro Fiscal  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If D1_ORIGLAN $ "LF" .Or. SF4->F4_ESTOQUE != "S"
         		dbSkip()
	         	Loop
    		Else
         		If D1_DTDIGIT < mv_par05 .Or. D1_DTDIGIT > mv_par06
            		dbSkip()
					loop
				Else
					cSeqIni := D1_NUMSEQ
					cAlias := Alias()
	         	EndIf
			EndIf

			dbSelectArea("TRB")
			RecLock("TRB",.T.)
			If SD1->D1_ESPECIE $ "FT /NF /   "
	        	cTipoDoc := "FAC"
			Else
         		cTipoDoc := SD1->D1_ESPECIE
			EndIf
     	   
			Replace PRODUTO   With SD1->D1_COD
			Replace SEQCALC   With SD1->D1_SEQCALC
			Replace NUMSEQ    With SD1->D1_NUMSEQ 
			Replace EMISSAO   With SD1->D1_DTDIGIT
			Replace TES       With SD1->D1_TES
			Replace CF        With SD1->D1_CF
			Replace TIPODOC   With cTipoDoc
			Replace NUMDOC    With SD1->D1_DOC
			Replace SERIE     With SD1->D1_SERIE
			Replace QUANT     With SD1->D1_QUANT
			Replace UM        With SD1->D1_UM  
			Replace DTDIGIT   With SD1->D1_DTDIGIT 
			Replace NODIA     With SF1->F1_NODIA     
			MsUnLock()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  		//³ Control para imprimir sin movimientos                   ³
	    	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	     	lGravado := .T.

			dbSelectArea("SD1")
			dbSkip()
		EndDo
  		dbSelectArea("SD2")
		dbSeek(xFilial("SD2")+SB1->B1_COD+SB2->B2_LOCAL)

		While ! Eof() .And. D2_FILIAL == xFilial("SD2") .And. D2_COD == cProdAnt .And.(D2_LOCAL == cLocalAnt)

			dbSelectArea("SF4")
			dbSeek(cFilial+SD2->D2_TES)
	    	dbSelectArea("SD2")

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    	//³ Para paises do MercoSul, desprezar as Notas Fiscais que foram ³
			//³ ingressadas por Remitos de Salida...                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ! Empty(D2_REMITO) .And. !(D2_TPDCENV $ "1A")
				SD2->(DbSkip())
		  		Loop
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  		//³ Despreza Notas Fiscais Lancadas Pelo Modulo do Livro Fiscal  ³
	      	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	      	If D2_ORIGLAN == "LF" .Or. SF4->F4_ESTOQUE != "S"
				SD2->(DbSkip())
		       	Loop
			Else
	      		If IIf(lUsaD2DIG, D2_DTDIGIT, D2_EMISSAO) < mv_par05 .or. IIf(lUsaD2DIG, D2_DTDIGIT, D2_EMISSAO) > mv_par06
	       			dbSkip()
		         	loop
				Else
   	          	 	If D2_NUMSEQ < cSeqIni
    	          		cSeqIni := D2_NUMSEQ
    	            	cAlias	:= Alias()
     	    	    Endif

     			EndIf
			Endif		

			dbSelectArea("TRB")

			RecLock("TRB",.T.)
			If SD2->D2_ESPECIE $ "FT /NF /   "
	    		cTipoDoc := "FAC"
			Else
         		cTipoDoc := SD2->D2_ESPECIE
			EndIf
     	   
			Replace PRODUTO   With SD2->D2_COD
	      	Replace SEQCALC   With SD2->D2_SEQCALC
     	   	Replace NUMSEQ    With SD2->D2_NUMSEQ 
	      	Replace EMISSAO   With IIf(lUsaD2DIG, SD2->D2_DTDIGIT, SD2->D2_EMISSAO)
	      	Replace TES       With SD2->D2_TES
     	   	Replace CF        With SD2->D2_CF
	      	Replace TIPODOC   With cTipoDoc
     	  	Replace NUMDOC    With SD2->D2_DOC
	      	Replace SERIE     With SD2->D2_SERIE
     	   	Replace QUANT		With SD2->D2_QUANT
     	   	Replace UM 	    With SD2->D2_UM 
     	   	Replace DTDIGIT   With SD2->D2_DTDIGIT  
     	   	Replace NODIA     With SF2->F2_NODIA 
			MsUnLock()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Controle para imprimir sin movimientos                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lGravado := .T.

			dbSelectArea("SD2")
			dbSkip()
		EndDo

		dbSelectArea("SD3")
		dbSeek(cFilial+SB1->B1_COD+SB2->B2_LOCAL)

		While !Eof()  .And. D3_FILIAL == xFilial("SD3") .And. D3_COD == cProdAnt .And. (D3_LOCAL == cLocalAnt)

			If !D3Valido()
   				SD3->(DbSkip())
	     		Loop
        	Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Nao imprimir os produtos que estao no armazem de transito                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cPaisLoc <> "BRA" .And. !lTranSB2 .And. AllTrim(SD3->D3_LOCAL) == AllTrim(cDepTrf)
				dbSkip()
				Loop
			EndIf	
		
			If D3_EMISSAO < mv_par05 .Or. D3_EMISSAO > mv_par06
				dbSkip()
	   			Loop
	      	Else
		   			If D3_NUMSEQ < cSeqIni
     	 				cSeqIni := D3_NUMSEQ
        	  			cAlias := Alias()
	        	    EndIf
			EndIf

			dbSelectArea("TRB")
   			RecLock("TRB",.T.)
	    	Replace PRODUTO   With SD3->D3_COD
	    	Replace SEQCALC   With SD3->D3_SEQCALC
     	   	Replace NUMSEQ    With SD3->D3_NUMSEQ 
	      	Replace EMISSAO   With SD3->D3_EMISSAO
     	   	Replace TES       With SD3->D3_TM
	      	Replace CF        With SD3->D3_CF
	       	Replace TIPODOC   With SD3->D3_CF
		    Replace NUMDOC    With SD3->D3_DOC
     		Replace SERIE     With ""
			Replace QUANT  With SD3->D3_QUANT
	      	MsUnLock()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Control para imprimir sin movimientos                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lGravado := .T.

			dbSelectArea("SD3")
			dbSkip()
		EndDo
	   	dbSelectArea("SB1")
   		dbSkip()
	EndDo

#ENDIF		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicio da impressao do fluxo do relatório                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB1") 
dbSetOrder(1)
SB1->(dbSeek(xFilial()+mv_par01,.T.))

dbSelectArea("TRB")
oReport:SetMeter(TRB->(LastRec()))
dbGoTop()
	 
While !oReport:Cancel() .And. !("TRB")->(Eof())
	
	nEntradas := 0
	nSalidas  := 0
	lImpCabec := .T.
    lSB9ok    := .F.
	cProduto  := PRODUTO

	SB1->(MsSeek(xFilial()+TRB->PRODUTO))   
	SB5->(MsSeek(xFilial()+TRB->PRODUTO))  
	
	If oReport:Cancel()
		Exit
	EndIf
		
	oSection3:Cell("nSALDQtd"):SetValue(0)
	oSection3:Cell("nENTQtd") :SetValue(0)
	oSection3:Cell("nSAIQtd") :SetValue(0)  
	
	If !lQuery .Or. (lQuery .And. TRB->PRODUTO == SB1->B1_COD)
		While !Eof() .And. PRODUTO == cProduto
	
			If oReport:Cancel()
				Exit
			EndIf				
			
			oReport:IncMeter()  
			
			If CprodAux <> SB1->B1_COD
				oSection1:Init()
				oSection1:Cell("CODIGO"):SetValue(SB1->B1_COD)    
				oSection1:Cell("TIPO")  :SetValue(SB1->B1_TIPOEX)
				oSection1:Cell("DESC")  :SetValue(SB1->B1_DESC)
				oSection1:Cell("CODUN") :SetValue(SB5->B5_UNSUNAT)
				oSection1:PrintLine()
				CprodAux:= SB1->B1_COD
            EndIf  
            
            oSection3:Init()
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ponto de partida para compor o saldo inicial.        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SB9")
			If !lSB9ok .And. DbSeek(xFilial("SB9")+SB1->B1_COD+mv_par07,.T.)
	           	cTP:=""
				cTP:="16"
				oSection3:Cell("Tp Oper") :SetValue(cTP)
				oSection3:Cell("nENTQtd") :Show()
				oSection3:Cell("nENTQtd") :SetValue(SB9->B9_QINI)
				oSection3:Cell("nSALDQtd"):SetValue(SB9->B9_QINI)
				aSalAtu[1]:= SB9->B9_QINI
				oSection3:Cell("nSAIQtd") :Hide()
				oSection3:Cell("dDtMov")  :Hide() 
				oSection3:Cell("cCF")     :Hide() 				
				oSection3:Cell("SERIE")   :Hide() 																
				oSection3:Cell("cDoc")    :Hide()
		   		oSection3:Cell("TIPO")    :Hide()	
				oSection3:PrintLine()
				oSection3:Cell("nSALDQtd"):SetValue(0)
				oSection3:Cell("nSAIQtd") :SetValue(0)
				oSection3:Cell("nSAIQtd") :Show()
				oSection3:Cell("dDtMov")  :Show() 
				oSection3:Cell("cCF")     :Show() 				
				oSection3:Cell("SERIE")   :Show() 																
				oSection3:Cell("cDoc")    :Show()
		   		oSection3:Cell("TIPO")    :Show()
		   		lSB9ok:= .T.	 
            EndIf
            
            
			dbSelectArea("TRB")
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica la fecha para productos sin movimientos        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			 
			If lQuery
			 	If TIPODOC $ "FT /NF /   "     
			    	TIPODOC := "FAC"
			 	EndIf
		  	EndIf
			If CtoD("  /  /  ") != EMISSAO

				oSection3:Cell("dDtMov"):SetValue(EMISSAO)
				oSection3:Cell("cCF")   :SetValue(TIPODOC)				
				oSection3:Cell("SERIE") :SetValue(SERIE)																
				oSection3:Cell("cDoc")  :SetValue(NUMDOC)			

				If TES <= "500" 
					oSection3:Cell("nENTQtd"):Show()
					oSection3:Cell("nENTQtd"):SetValue(QUANT)
					oSection3:Cell("nSAIQtd"):SetValue(0)				            
					oSection3:Cell("nSAIQtd"):Hide() 
					aSalAtu[1]:= aSalAtu[1]+ QUANT									
				Else                
					oSection3:Cell("nSAIQtd"):Show()
					oSection3:Cell("nSAIQtd"):SetValue(QUANT)
					oSection3:Cell("nENTQtd"):SetValue(0)										            
					oSection3:Cell("nENTQtd"):Hide()
					aSalAtu[1]:= aSalAtu[1] - QUANT												            					
				EndIf
	         
	
		        If aSalAtu[1] != 0
					oSection3:Cell("nSALDQtd"):Show()
					oSection3:Cell("nSALDQtd"):SetValue(aSalAtu[1])			
	        	Else
					oSection3:Cell("nSALDQtd"):Hide()
	        	EndIf

				cMovto := ""
	
				If TRB->TES > "500" .And. ALLTRIM(TRB->TIPODOC) $ "REM|NF|FAC"
					cMovto := OemToAnsi(STR0030) //"CLI"
				ElseIf TRB->TES > "500" .And. ALLTRIM(TRB->TIPODOC) $ "RE0|DE0|RE8|DE8"
					cMovto := OemToAnsi(STR0032) //"CC"
				ElseIf TRB->TES <= "500" .And. ALLTRIM(TRB->TIPODOC) $ "RE6|DE6"
					cMovto := OemToAnsi(STR0034) //"MAN"
				ElseIf TRB->TES <= "500" .And. ALLTRIM(TRB->TIPODOC) $ "RE8|DE8"
					cMovto := OemToAnsi(STR0032) //"CC"
				ElseIf TRB->TES <= "500" .And. ALLTRIM(TRB->TIPODOC) $ "REM|NF|FAC"
					cMovto := OemToAnsi(STR0031) //"PROV"
				Else
					cMovto := OemToAnsi(STR0033) //"OP"
				EndIf
		                                     		        
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Carrega os Tipos de Operacao ref. a tabela 12 da lei    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		        aArea:=Getarea()
				If ALLTRIM(TRB->TIPODOC) $ "RE4|DE4" 
					cTP:=""
					cTP:="11"
					oSection3:Cell("Tp Oper"):SetValue(cTP)
				ElseIf ALLTRIM(TRB->TIPODOC) $ "REM|NF|FAC|RCN|RFN"
					DbSelectArea("SF4")
					Dbsetorder(1)
					If dbseek(cFilial+TRB->TES)
						If Alltrim(SF4->F4_TPOP) <> ""
							oSection3:Cell("Tp Oper"):SetValue(SF4->F4_TPOP)	
						Else
							cTP:=""
				    		cTP:="99"
				 			oSection3:Cell("Tp Oper"):SetValue(cTP)
						Endif		
					EndIf 
				Else
					cTP:=""
				    cTP:="99"
				 	oSection3:Cell("Tp Oper"):SetValue(cTP)
				EndIf
		        RestArea(aArea)	
		        
	           	
	           	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Carrega os Tipos de Operacao ref. a tabela 10 da lei    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	            If ALLTRIM(TRB->TIPODOC) $ "NDI" 
	           		oSection3:Cell("TIPO"):SetValue("07")
	           	ElseIf ALLTRIM(TRB->TIPODOC) $ "FAC" 
	           		oSection3:Cell("TIPO"):SetValue("01")
	           	ElseIf ALLTRIM(TRB->TIPODOC) $ "RCN|RFN" 
	           		oSection3:Cell("TIPO"):SetValue("09")
	            ElseIf ALLTRIM(TRB->TIPODOC) $ "NCC" 
	           		oSection3:Cell("TIPO"):SetValue("08")
	           	Else
	           		oSection3:Cell("TIPO"):SetValue("00")
	            EndIf
	            
	
	
				nEntradas += Iif(TES <= "500",QUANT,0)
	         	nSalidas  += Iif(TES >  "500",QUANT,0)

				oSection3:PrintLine()
			EndIf
	     	dbSelectArea("TRB")
			dbSkip()
		EndDo
	EndIf	
		
	If (nEntradas + nSalidas) > 0
	   	oSection1:Finish()
		oSection2:Finish()
		oSection3:Finish()
		aSalAtu[1]:= 0
		oReport:ThinLine()		

	   	If lQuery
			SB1->(DbSkip())
		EndIf   
	Else
		SB1->(DbSkip())
	EndIf
EndDo

dbSelectArea("SB1")
DbClearFilter()
dbSetOrder(1)

If MV_PAR11 == 1  // - IMPRESSÃO DO ARQUIVO MAGNETICO
	IF MSGYESNO("Genera Archivo Magnético?") 
	   Processa({|| GerArq(AllTrim(MV_PAR12))},,"Genera Archivo Magnético?")
	Endif   
EndIf
dbSelectArea("TRB")
dbCloseArea()

If !lQuery
    Ferase(cNomeArq+GetDbExtension())	// Elimina arquivos de Trabalho
    Ferase(cNomeArq+OrdBagExt())		// Elimina arquivos de Trabalho
	Else
		If oTmpTable <> Nil   
			oTmpTable:Delete()  
			oTmpTable := Nil 
		EndIf 
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MTR264val³ Autor ³ Paulo Boschetti       ³ Data ³ 22.12.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Mtr264val()

If mv_par09 > 0 .And. mv_par09 < 3
   Return .T.
Else
   Return .T.
EndIf


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MTR264Dev³ Autor ³ Rodrigo de A. Sartorio³ Data ³ 17/07/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Avalia se item pertence a uma nota de devolu‡ao             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR264                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function MTR264Dev()
LOCAL cAlias:=Alias(),lRet:=.F.

If cAlias == "SD1"
   dbSelectArea("SF1")
   dbSeek(cFilial+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA)
   If SF1->F1_TIPO == "D"
      lRet:=.T.
   EndIf
ElseIf cAlias == "SD2"
   dbSelectArea("SF2")
   dbSeek(cFilial+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)
   If SF2->F2_TIPO == "D"
      lRet:=.T.
   EndIf
EndIf
dbSelectArea(cAlias)
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MTR264NFExp ³ Autor ³Lucas				 ³ Data ³18/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega arquivo TRB com resultado da Query                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR264                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function MTR264FillTrb(aCampos)

Local cNomeArq:=CriaTrab(aCampos)

If Select("TRB") > 0		
	TRB->(DbCloseArea())
EndIf
		
//Creacion de Objeto
oTmpTable := FWTemporaryTable():New("TRB") //leem
oTmpTable:SetFields( aCampos ) //leem

aOrdem	:=	{"PRODUTO","EMISSAO","NUMSEQ","TES"}  //leem

oTmpTable:AddIndex("IN1", aOrdem) //leem 
//Creacion de la tabla
oTmpTable:Create() //leem
		
DbSelectArea("TRC")
DbGoTop()
While !Eof()
	DbSelectArea("TRB")
	Reclock("TRB",.T.)
	Replace 	PRODUTO 	With	TRC->PRODUTO
	Replace 	EMISSAO 	With	TRC->EMISSAO
	Replace 	SEQCALC 	With	TRC->SEQCALC
	Replace 	NUMSEQ 		With	TRC->NUMSEQ
	Replace 	TES 		With	TRC->TES        
	Replace 	CF 			With	TRC->CF
	Replace 	TIPODOC 	With	If(AllTrim(TRC->TIPODOC) $ "FT|NF","FAC",TRC->TIPODOC)
	Replace 	NUMDOC 		With	TRC->NUMDOC
	Replace 	SERIE 		With	TRC->SERIE
	Replace 	QUANT 		With	TRC->QUANT
	Replace 	CLIFOR	 	With	TRC->CLIFOR
	Replace 	LOJA		With	TRC->LOJA
	Replace 	UM			With	TRC->UM 
	Replace 	DTDIGIT	With	TRC->DTDIGIT 
	Replace 	NODIA		With	TRC->NODIA 
	MsUnLock()
	DbSelectArea("TRC")
	DbSkip()
End	
Return 
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Cabec264   ³ Autor ³ Bruno Schmidt       ³ Data ³ 15/06/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±ºDesc.     ³Cria o cabecalio da rotia		                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATR262                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Cabec264( oReport )
Local aArea		:= GetArea()
Local aCabec	:= {}
Local cChar		:= chr(160)  // caracter dummy para alinhamento do cabeçalho
Local cPERIODO  := ""
SX3->( DbSetOrder(2) )
SX3->( MsSeek( "A1_CGC" , .T.))

cPERIODO := dtoC(mv_par05)+" "+STR0079+" "+DtoC(mv_par06) 
 
If SM0->(Eof())                                
	SM0->( MsSeek( cEmpAnt + cFilAnt , .T. ))
Endif

aCabec := {	"__LOGOEMP__" , cChar + "         " ;
	      + "         " + cChar + RptFolha+ TRANSFORM(oReport:Page(),'999999');
          , cChar + "         " ;
          + "         " + cChar ;
          , "SIGA /" + 'MATR264' + " /v." + cVersao ; 
          + "         " + cChar + UPPER(AllTrim(titulo)) ;
          + "         " + cChar;
          , RptHora + " " + time() + Iif(__Language=="SPANISH",  "         " + cChar + SubStr(STR0001,95,50)," ") + "         " + cChar + RptEmiss + " " + Dtoc(dDataBase),;
          + "  ",;
          + "PERIODO :" + cPERIODO,;
          + " RUC.: " + SM0->M0_CGC,;
          + ("APELLIDOS Y NOMBRES, DENOMINACIÓN O RAZÓN SOCIAL: " +Trim(SM0->M0_NOME) + "/" + Trim(SM0->M0_FILIAL)),;  
          + "__NOTRANSFORM__"+ "ESTABLECIMIENTO: " + Alltrim( MV_PAR10 )+cChar,;
          + "  "}

RestArea( aArea )
              
Return aCabec

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³AjustaSX1 ºAutor³		Bruno Schmidt	 º Data ³  15/06/12	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA170                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1()

Local aHelpPor01 :={}
Local aHelpEng01 :={}
Local aHelpSpa01 :={}

aAdd( aHelpPor01, "Informe o estabelecimento desejado" )
aAdd( aHelpEng01, "Enter the establishment" )
aAdd( aHelpSpa01, "Informe el establecimiento deseado" )


PutSx1( "MTR264","10","Estabelecimento (1):","Establecimiento (1).","Establishment (1)","mv_ch10",;
"C",60,0,0,"G","","","","","mv_par10","","","","","","","","","","","","","","","","",aHelpPor01,aHelpEng01,aHelpSpa01)

PutSx1("MTR264","11","Gera Arquivo?","¿Genera Archivo?","Generates file?","MV_CH11","N",1,0,0,"C","","","","","MV_PAR11","Sim","Si","Yes","",;
"Nao","No","No","","","","","","","","","",{"Informe se deve ser gerado o arquivo magnetico"},{"Generate a magnetic file"},{"Informe si debe generar un arquivo magnetico"})

PutSx1("MTR264","12","Diretorio ?","¿Directorio?","Directory?","MV_CH12","C",40,0,0,"G","","DIR","","","MV_PAR12","","","","",;
"","","","","","","","","","","","",{"Diretorio do arquivo"},{"Directory file determination"},{"Directorio de los archivos"})
Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao     ³ GerArq   ³ Autor ³                     ³ Data ³ 04.01.2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao  ³ Gera o arquivo magnético do Registro de Inventário         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cDir - Diretorio de criacao do arquivo.                    ³±±
±±³            ³ cArq - Nome do arquivo com extensao do arquivo.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno    ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Fiscal Peru - Registro de Inventário - Arquivo Magnetico   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GerArq(cDir)

Local nHdl     := 0
Local cLin     := ""
Local cSep     := "|"
Local dEmiss   := CTOD("  /  /  ")
Local nCont    := 0
Local cArq     := ""
Local cNumSeq  := 0
Local dDtDigit := CTOD("  /  /  ")
Local cExisten := " "

FOR nCont:=LEN(ALLTRIM(cDir)) TO 1 STEP -1
	IF SUBSTR(cDir,nCont,1)=='\'
		cDir:=Substr(cDir,1,nCont)
		EXIT
	ENDIF
	
NEXT

 // Nome do arquivo TXT a ser impresso
cArq += "LE"                            // Fixo  'LE'
cArq +=  AllTrim(SM0->M0_CGC)           // Ruc
cArq +=  AllTrim(Str(Year(MV_PAR06)))   // Ano
cArq +=  AllTrim(Strzero(Month(MV_PAR06),2))  // Mes
cArq +=  "00"                            // Fixo '00'
cArq += "120100"                         // Fixo '120100' 
cArq += "00"                             // Fixo '00'
cArq += "1"
cArq += "1"
cArq += "1"
cArq += "1"
cArq += ".TXT" // Extensao

nHdl := fCreate(cDir+cArq)
If nHdl <= 0
	ApMsgStop("Ocorreu um erro ao criar o arquivo.")
Else
		
		dbSelectArea("TRB")
		TRB->(dbGoTop())
		Do While TRB->(!EOF())
		
			dEmiss   := TRB->EMISSAO
			cNumSeq  := TRB->NUMSEQ
			dDtDigit := TRB->DTDIGIT
						
			cLin:=""	// Limpa conteúdo CLin
				
			// - 01 Periodo
			
				cLin += SubStr(DTOS(dEmiss),1,6)+"00"
				cLin += cSep
						
			// - 02 Código Único de la Operación (CUO)	
									
				cLin += ALLTRIM(TRB->NODIA)
				cLin += cSeP
							
			// - 03 correlativo 	
				
				If !Empty (ALLTRIM(TRB->NODIA))
					//cLin += "M"+StrZero(++nInd,9)
					cLin += "M"+Right(AllTrim(TRB->NODIA),9)
				Else
					cLin += ""	
				EndIf
					
				cLin += cSeP
							
			// - 04 Estabelecimento		
			
				cLin += AllTrim(MV_PAR10)
				cLin += cSep
								
			 // - 05 Código del catálogo utilizado tabela 13 -  USAR 3(EAN) OU 9(OUTROS)	
			 	
			 	lCodBar:=.F. 
			 	SB1->(DbSetOrder(1))
				SB1->(MsSeek(xFilial("SB1")+TRB->PRODUTO))
			 	If SB1->B1_CODBAR <> " "
					lCodBar:=.T.
					cLin += "3"
				Else
					cLin += "9"	
				EndIf	
				cLin += cSep	 
				
			// - 06 Tipo de existencia  - tabela 5, Creado en el UPDEST43	
						  
				cLin += ALLTRIM(SB1->B1_TIPOEX)					
				cLin += cSeP 
						  
			// - 07 Código propio de la existencia correspondiente al catálogo señalado en el campo 5. 
						  
				If lCodBar
					cLin += AllTrim(SB1->B1_CODBAR)
				Else
					cLin += AllTrim(TRB->PRODUTO)	
				EndIf	
				cLin += cSep
								
			// - 08 Código de la existencia, de acuerdo al Catálogo de Bienes, Servicios y Obras (*) - UPDEST43
						  
				SB5->(DbSetOrder(1))
				SB5->(DbSeek(xFilial("SB5")+TRB->PRODUTO))											
				cLin += ALLTRIM(SB5->B5_CODEXIS)
				cLin += cSep
				
			// - 09 Fecha de emisión del documento de traslado, comprobante de pago, documento interno o similar
									
				cLin += SubStr(DTOC(dEmiss),1,6)+SubStr(DTOS(dEmiss),1,4)
				cLin += cSeP     
					
			// - 10 Tipo del documento de traslado, comprobante de pago, documento interno o similar TABELA 10	
			  			  
				If ALLTRIM(TRB->TIPODOC) $ "NDI" 
		          cLin +="07"
		       ElseIf ALLTRIM(TRB->TIPODOC) $ "FAC" 
		          cLin +="01"
		       ElseIf ALLTRIM(TRB->TIPODOC) $ "RCN" 
		          cLin +="09"
		       ElseIf ALLTRIM(TRB->TIPODOC) $ "NCC" 
		          cLin +="08"		      
				Else	
					cLin +="00"
				EndIf	
          					   
				cLin += cSeP  
				  		
			// - 11 Número de serie del documento de traslado, comprobante de pago, documento interno o similar
				
				If !Empty (ALLTRIM(TRB->SERIE))
					cLin += ALLTRIM(TRB->SERIE)	
				Else
					cLin += "0"	
				EndIf	
				cLin += cSeP 
																						  																						  
			// - 12 Número del documento de traslado, comprobante de pago, documento interno o similar 
				
				If !Empty (ALLTRIM(TRB->NUMDOC)) 
					cLin += ALLTRIM(TRB->NUMDOC)
				Else
					cLin += "0"	
				EndIf		
				cLin += cSeP 	
		
								  
			// - 13 Tipo de operación efectuada - TABELA 12, Creado en el UPDEST43
				  				  
				aArea:=Getarea()					
				If ALLTRIM(TRB->TIPODOC) $ "REM|NF|FAC|RCN"
					DbSelectArea("SF4")
					Dbsetorder(1)
					If dbseek(cFilial+TRB->TES)
						cLin += ALLTRIM(SF4->F4_TPOP)
					EndIf 
				Else
					cLin +="99"
				EndIf
		       RestArea(aArea)	
				
				cLin += cSeP 
				
			// - 14 Descripción de la existencia P7 - Tabela 05 da Existencia, Creado en el UPDEST43  
							 				
				SX5->(DBSetOrder(1))
				SX5->(MsSeek(xFilial("SX5")+"P7"+SB1->B1_TIPOEX))
				cExisten := IIf(SX5->(Found()),Trim(X5Descri())," ")
				cLin += cExisten
				
				cLin += cSeP  
				  
			// - 15 Código Unidade de Medida TABELA 6, Creado en el UPDEST43	  	
															
				cLin += ALLTRIM(SB5->B5_UNSUNAT)					
				cLin += cSeP  
				
						
			// - 16 Entradas de las unidades físicas (la primera tupla corresponde al saldo inicial)
					
				If ALLTRIM(TRB->TES) < "500" 										
					cLin += AllTrim(StrTran(Transform(TRB->QUANT,"@E 99999999.99"),",","."))			
				Else
					cLin += "0.00"
				Endif	
				cLin += cSeP 
			
			// - 17 Salidas de las unidades físicas. Somente negativo ou 0.00	
			
				If ALLTRIM(TRB->TES) >= "500"	
					cLin += "-"+(AllTrim(StrTran(Transform(TRB->QUANT,"@E 99999999.99"),",",".")))					
				Else
					cLin += "0.00"
				Endif	
				cLin += cSeP
			
			// - 18 Indica el estado de la operación
			//	'1' cuando la operación corresponde al periodo Registrar 
			//	'8' cuando la operación corresponde a un periodo anterior y NO ha sido anotada en dicho periodo 
			//	'9' cuando la operación corresponde a un periodo anterior y SI ha sido anotada en dicho periodo."
			
				If dDtDigit >= MV_PAR05 .And. dDtDigit <= MV_PAR06 
					cLin += "1"
				Else	
					cLin += "8"
				EndIf
				
				cLin += cSeP 
										
			cLin += chr(13)+chr(10) // QUEBRA LINHA 
			
			fWrite(nHdl,cLin)
			TRB->(DbSkip())
			
		EndDo	
		fClose(nHdl)
		MsgAlert(STR0080,"Archivo")
EndIf
Return Nil


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VerPar³ Autor ³                         ³ Data ³ 14.01.2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar código do estabelecimento                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Fiscal Peru - Registro de Inventário - Arquivo Magnetico   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VerPar()

Local oReport

Aviso(STR0081,STR0082,{STR0083},2)

Return(oReport)

