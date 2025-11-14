#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPER109.CH"
#INCLUDE "REPORT.CH"
Static lPrinOn := .F.
Static cDAnt   := ""

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPER109   ºAutor  ³RH                     º Data ³ 21/06/2010   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio Folha de Pagamento                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Folha de pagamento - Localizacao                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador³ Data     ³ BOPS/FNC  | Motivo da Alteracao                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºGlaucia M. ³08/09/2011³013521/2010³Adequacao da variavel cFilPd p/ atender º±±
±±º           ³          ³	   SCQQVT³o compartilhamento SRV, no relatorio 	  º±±
±±º           ³          ³	     	 ³analitico								  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GPER109()               

Local	oReport   
Local	aArea 		:= GetArea()
Private cCodFunc	:= ""
Private cDescFunc	:= "" 
Private cPerg		:= "GPE109R" 
Private dDataRef	:= CtoD("  /  /  ")
Private cMesAnoRef	:= CtoD("  /  /  ")
Private cAnoMesRef	:= CtoD("  /  /  ")
Private dDtPerIni	:= Ctod("  /  /  ")
Private dDtPerFim	:= Ctod("  /  /  ")
Private dDtPago		:= Ctod("  /  /  ")
Private cTitulo		:= OemToAnsi(STR0001)	//"Folha de Pagamento"
Private cMascCus  	:= GetMv("MV_MASCCUS")
Private cCalcInf  	:= GetMv("MV_CALCINF")
Private cQuebFun  	:= GetMv("MV_QUEBFUN",,"S") //quando for igual a nao, imprime funcionario sem quebrar pagina 
Private cIRefSem  	:= GetMv("MV_IREFSEM",,"S")
Private lAglutPd  	:=(GetMv("MV_AGLUTPD",,"1") == "1" ) // 1-Aglutina verbas   2-Nao Aglutina
Private lItemCLVL   := SuperGetMv( "MV_ITMCLVL", .F., "2" ) == "1"	// Verificar contabilizacao por item contabil e classe de valor 
Private lDifLiq		:= .F.
Private lSumaVerba	:= .F.
Private nOrdSra		:= 1
Private cMod1		:= "" 
Private aLanB		:= {} 
Private aLanP		:= {}
Private aLanD   	:= {}
Private aNomeFunc	:= {} 
Private aDifLiquidos:= {}
Private cPDLiq	  	:= fGetCodFol("0047")
Private oSectDifLiq
Private oSectQtdFun 
Private cDepto		:=	""  //utilizado p/ informação historica
Private cDescDepto	:=	""
Private cCentroC	:=	""
Private cDescCC		:= 	""
Private cItemC		:=  ""
Private cDescItem	:=  ""
Private cCLVL		:=  ""
Private cDescCLVL	:=  ""
Private	cLocPag		:=	""
Private	cDescLPag	:=	""
Private nTotFunc	:= 0
If !lItemCLVL
	Private aOrd		:={	OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)													,;	//1  - "Matrícula + Lançamentos"	
							OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004)													,;	//2  - "Nome + Lançamentos"
							OemToAnsi(STR0005)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)							,;	//3  - "C.Custo Cad. + Matrícula + Lançamentos"
							OemToAnsi(STR0005)+"+"+OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004)							,;	//4  - "C.Custo Cad. + Nome + Lançamentos"
							OemToAnsi(STR0006)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)							,;	//5  - "C.Custo Mov. + Matrícula + Lançamentos"
							OemToAnsi(STR0006)+"+"+OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004)							,;	//6  - "C.Custo Mov. + Nome + Lançamentos"
							OemToAnsi(STR0007)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)							,;	//7  - "Depto. + Matricula + Lançamentos"
							OemToAnsi(STR0007)+"+"+OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004) 							,; 	//8  - "Depto. + Nome + Lançamentos"
							OemToAnsi(STR0006)+"+"+OemToAnsi(STR0007)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)	,;	//9  - "C.Custo Mov. + Depto. + Matrícula + Lançamentos"
							OemToAnsi(STR0006)+"+"+OemToAnsi(STR0007)+"+"+OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004)	,;	//10 - "C.Custo Mov. + Depto. + Nome + Lançamentos"
							OemToAnsi(STR0008)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)							,;	//11 - "Loc.Pago + Matrícula + Lançamentos"
							OemToAnsi(STR0008)+"+"+OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004)							;	//12 - "Loc.Pago + Nome + Lançamentos"
							}                                                                                   
Else
	Private aOrd		:={	OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)													,;	//1  - "Matrícula + Lançamentos"	
							OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004)													,;	//2  - "Nome + Lançamentos"
							OemToAnsi(STR0005)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)							,;	//3  - "C.Custo Cad. + Matrícula + Lançamentos"
							OemToAnsi(STR0005)+"+"+OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004)							,;	//4  - "C.Custo Cad. + Nome + Lançamentos"
							OemToAnsi(STR0006)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)							,;	//5  - "C.Custo Mov. + Matrícula + Lançamentos"
							OemToAnsi(STR0006)+"+"+OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004)							,;	//6  - "C.Custo Mov. + Nome + Lançamentos"
							OemToAnsi(STR0007)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)							,;	//7  - "Depto. + Matricula + Lançamentos"
							OemToAnsi(STR0007)+"+"+OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004) 							,; 	//8  - "Depto. + Nome + Lançamentos"
							OemToAnsi(STR0006)+"+"+OemToAnsi(STR0007)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)	,;	//9  - "C.Custo Mov. + Depto. + Matrícula + Lançamentos"
							OemToAnsi(STR0006)+"+"+OemToAnsi(STR0007)+"+"+OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004)	,;	//10 - "C.Custo Mov. + Depto. + Nome + Lançamentos"
							OemToAnsi(STR0008)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004)							,;	//11 - "Loc.Pago + Matrícula + Lançamentos"
							OemToAnsi(STR0008)+"+"+OemToAnsi(STR0003)+"+"+OemToAnsi(STR0004)							,;	//12 - "Loc.Pago + Nome + Lançamentos"
				            OemToAnsi(STR0006)+"+"+OemToAnsi(STR0057)+"+"+OemToAnsi(STR0058)+"+"+OemToAnsi(STR0002)+"+"+OemToAnsi(STR0004) ;	//13  - "C.Custo Mov. + Item + CLVL + Matrícula + Lançamentos"	
							}
Endif							

Private cProcesso	:= ""
Private cPeriodo	:= ""
Private cPagamento	:= ""
Private cRoteiro	:= ""
Private cAliasFun	:= ""
Private cAliasQry	:= ""
Private cAliasFunTT	:= "" 
Private nOrdem		:= 1
Private nAnaSin   	:= 0
Private nTpContr	:= 0
Private aInfo 		:= Array(26)  
Private cCodFilial	:= "##"
Private lSint		:= .F. // variável que informa se foi selecionado tipo sintético para ordem 13

//Cria a pergunta, se necessario
GP109RAjustaSx1()              
//Ajusta o dicionario, se necessario
AjGPER109X1XB()                    

Pergunte(cPerg,.F.)

oReport := ReportDef()
oReport:PrintDialog()

RestArea( aArea )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ReportDef  ³ Autor ³ Tania Bronzeri        ³ Data ³20/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Folha de Pagamento                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER106                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()
Local oReport 
Local oSecMat 
Local oSecNom
Local oSecLan      
Local oSecCtc
Local oSecCtm
Local oSecSqb
Local oSecRgc 
Local oSecDifLiq
Local oSectionh  
Local cDesc1	:= OemToAnsi(STR0001) + OemToAnsi(STR0009)		//"Folha de Pagamento" ### "Imprime a Folha de pagamento, de acordo com os parametros solicitados pelo usu rio."
Local oSecCont
Local oSecItem
Local oSecCLVL

Local bBlkEmp := { || If ( cCodFilial != (cAliasQry)->RA_FILIAL, Eval( { || fInfo(@aInfo,(cAliasQry)->RA_FILIAL), aInfo[3] } ), aInfo[3] ) }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao dos componentes de impressao                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE REPORT oReport NAME "GPER109" TITLE cTitulo PARAMETER cPerg ACTION {|oReport| R109Imp(oReport) } DESCRIPTION cDesc1	

	oReport:SetTotalInLine(.F.)     // para totalizar em linhas
	oReport:nFontBody	:= 8
	oReport:SetDynamic()
	oReport:PageTotalBefore(.T.)
	
	//SECTION 01
	DEFINE SECTION oSectionh OF oReport TITLE OemToAnsi(STR0010) TABLE "SM0","SRA" ORDERS aOrd	PAGE HEADER		//Processo / Periodo

		DEFINE CELL NAME "EMPRESA"    OF oSectionh TITLE OemToAnsi(STR0011)	SIZE 30 BLOCK {|| Eval( bBlkEmp ) } 		//Empresa: 
		DEFINE CELL NAME "RA_FILIAL"  OF oSectionh TITLE OemToAnsi(STR0055)	SIZE  2 BLOCK {|| 	If(!Empty((cAliasQry)->RA_FILIAL),;
																									cCodFilial:= (cAliasQry)->RA_FILIAL,;
																									NIL),;
																								cCodFilial}	

		DEFINE CELL NAME "FILIAL" 	  OF oSectionh TITLE " - " 				SIZE 30 BLOCK {|| aInfo[1] }						//Filial
			
		DEFINE CELL NAME "TPCONTR"    OF oSectionh TITLE OemToAnsi(STR0012) SIZE  5 	;					//Tipo de Contrato:
			BLOCK {||Iif(nTpContr==1,OemToAnsi(STR0013),Iif(nTpContr==2,OemToAnsi(STR0014),OemToAnsi(STR0015)))}	//Indeterminado ## Determinado ## Ambos
		DEFINE CELL NAME "PROCESSO"   OF oSectionh TITLE OemToAnsi(STR0016) SIZE  5 BLOCK {||cProcesso} 	//Processo: 
		DEFINE CELL NAME "DESCPROC"   OF oSectionh TITLE " - " SIZE 20 	;                 					//Desc.Processo
			BLOCK {||Substr(PosAlias("RCJ",cProcesso,xFilial("RCJ"),"RCJ_DESCRI"),1,20)} 
		DEFINE CELL NAME "PERIODO" 	  OF oSectionh TITLE OemToAnsi(STR0017) SIZE  6 BLOCK {||cPeriodo}		//Periodo: 
		DEFINE CELL NAME "PAGAMENTO"  OF oSectionh TITLE OemToAnsi(STR0018) SIZE  2 BLOCK {||cPagamento} 	//Pagamento:
		DEFINE CELL NAME "INIFIM"     OF oSectionh TITLE OemToAnsi(STR0019) SIZE 22 	;					//Dt.Período:
			BLOCK {||Dtoc(dDtPerIni)+"-"+Dtoc(dDtPerFim)} 
		DEFINE CELL NAME "DTPAGTO"    OF oSectionh TITLE OemToAnsi(STR0020) SIZE 10 BLOCK {||Dtoc(dDtPago)}	//Dt.Pagto:
    
		oSectionh:SetLineStyle()  
		oSectionh:SetCharSeparator("")
		oSectionh:Cell("TPCONTR"):SetCellBreak(.T.)


	//SECTION 02	
	DEFINE SECTION oSecMat OF oReport TITLE OemToAnsi(STR0036) TABLES "SRA","SQB","CTT","RCO","RGC" ORDERS aOrd	//"Filial / Funcionário"
                                             
		DEFINE CELL NAME "ESPACO"     OF oSecMat TITLE "" BLOCK {||" "}		//Recurso alternativo para que a section do funcionário náo saia colada a collection. 
		DEFINE CELL NAME "RA_FILIAL"  OF oSecMat ALIAS "SRA"
		DEFINE CELL NAME "RA_MAT"     OF oSecMat ALIAS "SRA" 
		DEFINE CELL NAME "RA_NOME"    OF oSecMat ALIAS "SRA"
		DEFINE CELL NAME "CODFUNC"	  OF oSecMat TITLE OemToAnsi(STR0021) SIZE 5 BLOCK {||cCodFunc}			//"Função"
		DEFINE CELL NAME "DESCFUNC"   OF oSecMat TITLE OemToAnsi(STR0028) SIZE 20 BLOCK {||Substr(cDescFunc,1,20)}

		DEFINE CELL NAME "RA_CC"	  OF oSecMat TITLE  SIZE 9 BLOCK {|| cCentroC:=	fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,2,,.T.)} //busca informação historicas
		DEFINE CELL NAME "CTT_DESC01" OF oSecMat TITLE OemToAnsi(STR0028) SIZE 20 BLOCK {|| cDescCC := fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,2,2,.T.)}
		DEFINE CELL NAME "RA_DEPTO"	  OF oSecMat TITLE OemToAnsi(STR0007) SIZE 9 BLOCK {|| cDepto := fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,3,,.T.)}
		DEFINE CELL NAME "QB_DESCRIC" OF oSecMat TITLE OemToAnsi(STR0028)SIZE 20 BLOCK {|| cDescDepto := fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,3,2,.T.)}
 
		DEFINE CELL NAME "RA_ADMISSA" OF oSecMat ALIAS "SRA"
		DEFINE CELL NAME "RA_CATFUNC" OF oSecMat ALIAS "SRA" 
		DEFINE CELL NAME "VALSAL"	  OF oSecMat TITLE OemToAnsi(STR0022) SIZE 20 PICTURE "@E 99,999,999,999.99" ;	//"Sal.: "
			BLOCK {||f109BuscaValSal()}			
		DEFINE CELL NAME "RA_DEPIR"   OF oSecMat ALIAS "SRA"
		DEFINE CELL NAME "RA_DEPSF"   OF oSecMat ALIAS "SRA"
		DEFINE CELL NAME "PERCADT"    OF oSecMat TITLE OemToAnsi(STR0023)	SIZE 3 		//"Perc.Adto.: "
		DEFINE CELL NAME "RA_HRSMES"  OF oSecMat ALIAS "SRA" 
		
		DEFINE CELL NAME "RA_CIC"     OF oSecMat ALIAS "SRA"
			
		DEFINE CELL NAME "RA_RG"      OF oSecMat ALIAS "SRA"

			
		DEFINE CELL NAME "RCO_NREPAT" OF oSecMat ALIAS "RCO"
		
		DEFINE CELL NAME "ESPACO2"    OF oSecMat TITLE "" BLOCK {||" "}		//Recurso alternativo para saltar linha. 
		DEFINE CELL NAME "PROVDESC"   OF oSecMat TITLE "" SIZE 125 

		If lItemCLVL
			DEFINE CELL NAME "RA_ITEM"	  OF oSecMat TITLE SIZE 9 BLOCK {|| cItemC:=	fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,7,,.T.)} //busca informação historicas
			DEFINE CELL NAME "CTD_DESC01" OF oSecMat TITLE OemToAnsi(STR0057) SIZE 20 BLOCK {|| cDescItem := fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,7,2,.T.)}
			DEFINE CELL NAME "RA_CLVL"	  OF oSecMat TITLE SIZE 9 BLOCK {|| cCLVL:=		fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,8,,.T.)} //busca informação historicas
			DEFINE CELL NAME "CTH_DESC01" OF oSecMat TITLE OemToAnsi(STR0058) SIZE 20 BLOCK {|| cDescCLVL := fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,8,2,.T.)}		
		Endif
				
		oSecMat:SetLineStyle()                                                         	
		oSecMat:SetCols(3)
		oSecMat:SetTotalInLine(.F.)
		oSecMat:Cell("ESPACO"    ):SetCellBreak(.T.)
		oSecMat:Cell("RA_NOME"   ):SetCellBreak(.T.) 
		oSecMat:Cell("DESCFUNC"  ):SetCellBreak(.T.)
		oSecMat:Cell("QB_DESCRIC"):SetCellBreak(.T.)
		oSecMat:Cell("CTT_DESC01"):SetCellBreak(.T.)
		oSecMat:Cell("ESPACO2"   ):SetCellBreak(.T.)
		oSecMat:Cell("RA_CIC"    ):Disable()
		oSecMat:Cell("RA_RG"     ):Disable()
		oSecMat:Cell("RCO_NREPAT"):Disable()

		oSecMat:Cell("RA_HRSMES" ):SetCellBreak(.T.)

		oSecMat:Disable()
		oSecMat:SetCharSeparator("")
		oSecMat:SetDynamicKey(OemToAnsi(STR0002))	//"Matrícula" 
		If nAnaSin == 1
			TRPosition():New(oSecMat,"SRA",nOrdSra,{|| (cAliasQry)->RA_FILIAL+(cAliasQry)->RA_MAT},.T.)
		EndIf

	//SECTION 03
	DEFINE SECTION oSecLan OF oReport TITLE OemToAnsi(STR0026) TABLES "SRC", "SRD", "SRV", "SRA"	//Verbas do Funcionário

		DEFINE CELL NAME "RA_MAT" OF oSecLan ALIAS "SRA"
		DEFINE CELL NAME "PDP"    OF oSecLan TITLE OemToAnsi(STR0027) SIZE 03 PICTURE "@!"	 	//"Cod."
		DEFINE CELL NAME "DESCP"  OF oSecLan TITLE OemToAnsi(STR0028) SIZE 14 PICTURE "@!" 		//"Descrição"
		DEFINE CELL NAME "REFERP" OF oSecLan TITLE OemToAnsi(STR0029) SIZE 08 					//"Ref."
		DEFINE CELL NAME "VALORP" OF oSecLan TITLE OemToAnsi(STR0030) SIZE 14 					//"Valor"
		DEFINE CELL NAME "PIPEP"  OF oSecLan TITLE "|"        BLOCK {||"|"}

		DEFINE CELL NAME "PDD"    OF oSecLan TITLE OemToAnsi(STR0027) SIZE 03 PICTURE "@!"	 	//"Cod."
		DEFINE CELL NAME "DESCD"  OF oSecLan TITLE OemToAnsi(STR0028) SIZE 14 PICTURE "@!" 		//"Descrição"
		DEFINE CELL NAME "REFERD" OF oSecLan TITLE OemToAnsi(STR0029) SIZE 08 					//"Ref."
		DEFINE CELL NAME "VALORD" OF oSecLan TITLE OemToAnsi(STR0030) SIZE 14 					//"Valor"
		DEFINE CELL NAME "PIPED"  OF oSecLan TITLE "|"        BLOCK {||"|"}

		DEFINE CELL NAME "PDB"    OF oSecLan TITLE OemToAnsi(STR0027) SIZE 03 PICTURE "@!"	 	//"Cod."
		DEFINE CELL NAME "DESCB"  OF oSecLan TITLE OemToAnsi(STR0028) SIZE 14 PICTURE "@!" 		//"Descrição"
		DEFINE CELL NAME "VALORB" OF oSecLan TITLE OemToAnsi(STR0030) SIZE 14 					//"Valor"
	
		oSecLan:SetName("LANCAMENTO")
		oSecLan:Cell("RA_MAT"):Disable()
		oSecLan:Cell("REFERP"):SetHeaderAlign("RIGHT")
		oSecLan:Cell("VALORP"):SetHeaderAlign("RIGHT")
		oSecLan:Cell("REFERD"):SetHeaderAlign("RIGHT")
		oSecLan:Cell("VALORD"):SetHeaderAlign("RIGHT")
		oSecLan:Cell("VALORB"):SetHeaderAlign("RIGHT")
		oSecLan:SetTotalInLine(.F.)
 		oSecLan:Disable()
		oSecLan:SetDynamicKey(OemToAnsi(STR0004))	//"Lançamentos"


	//SECTION 04
	DEFINE SECTION oSecNom OF oReport TITLE OemToAnsi(STR0040) TABLES "SRA","SQB","CTT","RCO" ORDERS aOrd	//"Filial / Nome"

		DEFINE CELL NAME "ESPACO"     OF oSecNom TITLE "" BLOCK {||" "}		//Recurso alternativo para que a section do funcionário náo saia colada a collection. 
		DEFINE CELL NAME "RA_FILIAL"  OF oSecNom ALIAS "SRA"
		DEFINE CELL NAME "RA_NOME"    OF oSecNom ALIAS "SRA"
		DEFINE CELL NAME "RA_MAT"     OF oSecNom ALIAS "SRA" 
		DEFINE CELL NAME "CODFUNC"	  OF oSecNom TITLE OemToAnsi(STR0021) SIZE 5 BLOCK {||cCodFunc}			//"Função"
		DEFINE CELL NAME "DESCFUNC"   OF oSecNom TITLE " - " SIZE 15 BLOCK {||Substr(cDescFunc,1,15)}

		DEFINE CELL NAME "RA_CC"	  OF oSecNom TITLE  SIZE 9 BLOCK {|| cCentroC :=	fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,2,,.T.)}        //busca função historicas.
		DEFINE CELL NAME "CTT_DESC01" OF oSecNom TITLE OemToAnsi(STR0028) SIZE 15 BLOCK {|| cDescCC := fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,2,2,.T.)}
		DEFINE CELL NAME "RA_DEPTO"	  OF oSecNom TITLE OemToAnsi(STR0007) SIZE 9 BLOCK {|| cDepto :=	fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,3,,.T.)}
		DEFINE CELL NAME "QB_DESCRIC"  OF oSecNom TITLE OemToAnsi(STR0028) SIZE 15 BLOCK {|| cDescDepto := fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,3,,.T.)}
	   
		DEFINE CELL NAME "RA_ADMISSA" OF oSecNom ALIAS "SRA"
		DEFINE CELL NAME "RA_CATFUNC" OF oSecNom ALIAS "SRA" 
		DEFINE CELL NAME "VALSAL"	  OF oSecNom TITLE OemToAnsi(STR0022) SIZE 20 PICTURE "@E 99,999,999,999.99" ;	//"Sal.: "
			BLOCK {||f109BuscaValSal()}			
		DEFINE CELL NAME "RA_DEPIR"   OF oSecNom ALIAS "SRA"
		DEFINE CELL NAME "RA_DEPSF"   OF oSecNom ALIAS "SRA"
		DEFINE CELL NAME "PERCADT"    OF oSecNom TITLE OemToAnsi(STR0023)	SIZE 3 		//"Perc.Adto.: "
		DEFINE CELL NAME "RA_HRSMES"  OF oSecNom ALIAS "SRA" 
		
		DEFINE CELL NAME "RA_CIC"     OF oSecNom ALIAS "SRA"

		DEFINE CELL NAME "RA_RG"      OF oSecNom ALIAS "SRA"
		
		DEFINE CELL NAME "RCO_NREPAT" OF oSecNom ALIAS "RCO"

		DEFINE CELL NAME "ESPACO2"    OF oSecNom TITLE "" BLOCK {||" "}		//Recurso alternativo para saltar linha. 
		DEFINE CELL NAME "PROVDESC"   OF oSecNom TITLE "" SIZE 125 

		oSecNom:SetLineStyle()                                                         	
		oSecNom:SetCols(3)
		oSecNom:SetTotalInLine(.F.) 
		oSecNom:Cell("ESPACO"    ):SetCellBreak(.T.)
		oSecNom:Cell("RA_MAT"    ):SetCellBreak(.T.) 
		oSecNom:Cell("DESCFUNC"  ):SetCellBreak(.T.)
		oSecNom:Cell("QB_DESCRIC"):SetCellBreak(.T.)
		oSecNom:Cell("CTT_DESC01"):SetCellBreak(.T.)
		oSecNom:Cell("ESPACO2"   ):SetCellBreak(.T.)
		oSecNom:Cell("RA_CIC"    ):Disable()
	
		oSecNom:Cell("RA_RG"     ):Disable()
		
		oSecNom:Cell("RCO_NREPAT"):Disable()
	
		oSecNom:Cell("RA_HRSMES" ):SetCellBreak(.T.)

		oSecNom:Disable()
		oSecNom:SetCharSeparator("")
		oSecNom:SetDynamicKey(OemToAnsi(STR0003))	//"Nome" 
		If nAnaSin == 1
			TRPosition():New(oSecNom,"SRA",nOrdSra,{|| (cAliasQry)->RA_FILIAL+(cAliasQry)->RA_MAT},.T.)
		EndIf

	//SECTION 05
	DEFINE SECTION oSecCtc OF oReport TABLES "CTT" ORDERS aOrd TITLE OemToAnsi(STR0041) TOTAL IN COLUMN // "C.Custo Cadastro"
		
		DEFINE CELL NAME "CTT_FILIAL" 	OF oSecCtc ALIAS "CTT"
		DEFINE CELL NAME "CTT_CUSTO"   	OF oSecCtc ALIAS "CTT" 
		DEFINE CELL NAME "CTT_DESC01"	OF oSecCtc ALIAS "CTT"

		oSecCtc:SetLineStyle()                                                         	
		oSecCtc:Disable()
		oSecCtc:SetDynamicKey(OemToAnsi(STR0005))	//"C.Custo Cad."


	//SECTION 06
	DEFINE SECTION oSecSqb OF oReport TABLES "SQB", "CTT", "SRA" ORDERS aOrd TITLE OemToAnsi(STR0046) TOTAL IN COLUMN // "Departamento"
		
		DEFINE CELL NAME "QB_FILIAL"   OF oSecSqb ALIAS "SQB"
		DEFINE CELL NAME "QB_DEPTO"	   OF oSecSqb TITLE OemToAnsi(STR0007) SIZE 9 BLOCK {|| cDepto:=	fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,3,,.T.)}  //busca função historica
		DEFINE CELL NAME "QB_DESCRIC"  OF oSecSqb TITLE OemToAnsi(STR0028) SIZE 15 BLOCK {||cDescDepto:=fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,3,2,.T.)}
	
		DEFINE CELL NAME "RA_CC"    	OF oSecSqb TITLE SIZE 9 BLOCK {|| cCentroC := fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,2,,.T.)} 
		DEFINE CELL NAME "CTT_DESC01"   OF oSecSqb TITLE OemToAnsi(STR0028) SIZE 15 BLOCK {|| cDescCC := fBusHisFun(SRA->RA_FILIAL,SRA->RA_MAT,dDataRef,2,,.T.)}


		oSecSqb:SetLineStyle()                                                         	
		oSecSqb:Cell("QB_FILIAL"):Disable()
		oSecSqb:Disable()
		oSecSqb:SetDynamicKey(OemToAnsi(STR0007))	//"Depto."


	//SECTION 07
	DEFINE SECTION oSecCtm OF oReport TABLES "CTT" ORDERS aOrd TITLE OemToAnsi(STR0048) TOTAL IN COLUMN // "C.Custo Movimento"
		
		DEFINE CELL NAME "CTT_FILIAL" 	OF oSecCtm ALIAS "CTT" 
		DEFINE CELL NAME "CTT_CUSTO"   	OF oSecCtm ALIAS "CTT" 
		DEFINE CELL NAME "CTT_DESC01"	OF oSecCtm ALIAS "CTT" 

		oSecCtm:SetLineStyle()                                                         	
		oSecCtm:Disable()
		oSecCtm:SetDynamicKey(OemToAnsi(STR0006))	//"C.Custo Mov."


	//SECTION 08
	DEFINE SECTION oSecRgc OF oReport TABLES "RGC" ORDERS aOrd TITLE OemToAnsi(STR0049) TOTAL IN COLUMN // "Localidade Pagamento"
		
		DEFINE CELL NAME "RGC_FILIAL" 	OF oSecRgc ALIAS "RGC"
		DEFINE CELL NAME "RGC_KEYLOC"  	OF oSecRgc ALIAS "RGC"
		DEFINE CELL NAME "RGC_DESLOC"	OF oSecRgc ALIAS "RGC"

		oSecRgc:SetLineStyle()                                                         	
		oSecRgc:Cell("RGC_FILIAL"):Disable()
		oSecRgc:Disable()
		oSecRgc:SetDynamicKey(OemToAnsi(STR0008))	//"Loc.Pago"

	//SECTION 09
	DEFINE SECTION oSecDifLiq OF oReport TITLE "" // "Dif de Liquidos"
	
	//SECTION 10	
	DEFINE SECTION oSecQtdFun OF oReport TITLE OemToAnsi(STR0036) 
	   	DEFINE CELL NAME "TOTFUNC" 	OF oSecQtdFun TITLE "" SIZE 150 
	
	//SECTION 11
	DEFINE SECTION oSecItem OF oReport TABLES "CTD", "CTT", "SRA" ORDERS aOrd TITLE OemToAnsi(STR0057) TOTAL IN COLUMN BREAK HEADER// "Item Contábil"
		
		DEFINE CELL NAME "CTD_FILIAL" 	OF oSecItem ALIAS "CTD" 
		DEFINE CELL NAME "CTD_ITEM"   	OF oSecItem ALIAS "CTD" 
		DEFINE CELL NAME "CTD_DESC01"	OF oSecItem ALIAS "CTD" 

		oSecItem:SetLineStyle()                                                         	
		oSecItem:Cell("CTD_FILIAL"):Disable()
		oSecItem:Disable()
		oSecItem:SetDynamicKey(OemToAnsi(STR0057))	//"Item Contábil
		
	//SECTION 12
	DEFINE SECTION oSecClvl OF oReport TABLES "CTH", "CTT", "SRA" ORDERS aOrd TITLE OemToAnsi(STR0058) TOTAL IN COLUMN // "Classe de Valor
		
		DEFINE CELL NAME "CTH_FILIAL" 	OF oSecClvl ALIAS "CTH" 
		DEFINE CELL NAME "CTH_CLVL"   	OF oSecClvl ALIAS "CTH" 
		DEFINE CELL NAME "CTH_DESC01"	OF oSecClvl ALIAS "CTH" 

		oSecClvl:SetLineStyle()                                                         	
		oSecCLVL:Cell("CTH_FILIAL"):Disable()
		oSecClvl:Disable()
		oSecClvl:SetDynamicKey(OemToAnsi(STR0058))	//"Classe de Valor
		
Return(oReport)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ R109Imp    ³ Autor ³ Tania Bronzeri        ³ Data ³30/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Folha de Pagamento                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER109                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function R109Imp(oReport)
Local oSectionh		:= oReport:Section(1)
Local oSectLanc  	:= oReport:Section(3)
Local oSectFunc     
Local oSectCttc 
Local oSectDept
Local oSectLocp
Local oSectItem
Local oSectCLVL
Local cFiltro 		:= ""   
Local cFiltroC 		:= ""   
Local cFiltroD 		:= ""   
Local cSitQuery		:= ""
Local cCatQuery		:= ""
Local cVerQuery		:= ""
Local cIndCond		:= ""
Local cOrdemFun		:= ""
Local cOrdemLan		:= ""
Local cDescrVerbas	:= ""
Local cTitFil		:= ""
Local cTitCC		:= ""
Local cTitDp		:= "" 
Local cTitLp		:= ""
Local cTitPd		:= ""
Local cTitFun		:= ""
Local cTitItem		:= ""
Local cTitCLVL		:= ""
Local cSinal		:= ""
Local cStatus		:= "" 
Local cBrFil		:= ""
Local cBrCc			:= ""
Local cBrDep		:= ""
Local cCpoAls		:= ""
Local cCpoAlsC		:= ""
Local cCpoAlsD		:= ""
Local cCpoView		:= ""
Local cCpoViewC		:= ""
Local cCpoViewD		:= ""
Local cCpoAdView	:= ""
Local cCpoDelim		:= "" 
Local cCpoDelimC	:= ""
Local cCpoDelimD	:= ""
Local cCpoAdic		:= ""
Local cJoin			:= ""
Local cJoinC		:= ""
Local cJoinD		:= ""
Local cCCpoQuebra	:= ""
Local cDCpoQuebra	:= ""
Local cJoinView		:= ""
Local cOrgJoin		:= ""
Local cNotDel		:= ""
Local cFilVerba		:= ""
Local cFilPd		:= ""
Local cCountQ		:= ""
Local cMes			:= ""
Local cAno			:= ""
Local cChaveArq		:= ""
Local cNumPg		:= Space(2)
Local cExtraC		:= "%%"                
Local cExtraD		:= "%%"
Local cGroupEC		:= "%%"               
Local cGroupED		:= "%%" 
Local nReg			:= 0
Local nCont			:= 0 
Local nExist		:= 0
Local nPos			:= 0
Local nQ			:= 0 
Local lQ			:= .T.     
Local lShar			:= .T.
Local bLancamentos  := {|oSelf|fImprimeLanca(oSelf)}
Local bLancSint		:= {|oSelf|fImprSint(oSelf)}
Local bBlock			:= {}
Local aChaveArq		:= array(2)
Local 	cCoalese	:=	"" 
Private aVerbas		:= {}
Private aVerbasRet	:= {}
Private aVerbasSin	:= {}
Private aPerAberto	:= {}
Private aPerFechado	:= {}
Private nHrsMes		:= 0
Private nSalario	:= 0 
Private cCpoQuebra	:= "" 
Private c2CpoQbr	:= ""

nOrdSra 	:= RetOrdem("RA_FILIAL+RA_MAT")
nOrdem		:= oReport:GetOrder()
cCpoView	:= "%RAFILIAL RA_FILIAL"
cCpoAls		:= "%RA_FILIAL RAFILIAL"

If nOrdem == 1		//Matrícula
	oSectFunc 	:= oReport:Section(2)
ElseIf nOrdem == 2		//Nome
	oSectFunc 	:= oReport:Section(4)
ElseIf nOrdem == 3		//C.Custo Cadastro + Matrícula
	oSectCttc	:= oReport:Section(5)
	oSectFunc 	:= oReport:Section(2)
	If nAnaSin == 1	//Analítico
		oSectFunc:Cell("RA_CC"     ):Disable()
		oSectFunc:Cell("CTT_DESC01"):Disable()  
	EndIf
ElseIf nOrdem == 4		//C.Custo Cadastro + Nome
	oSectCttc	:= oReport:Section(5)
	oSectFunc 	:= oReport:Section(4)
	If nAnaSin == 1	//Analítico
		oSectFunc:Cell("RA_CC"     ):Disable()
		oSectFunc:Cell("CTT_DESC01"):Disable() 
	EndIf
ElseIf nOrdem == 5		//C.Custo Movimento + Matrícula
	oSectCttc	:= oReport:Section(7)
	oSectFunc 	:= oReport:Section(2)
	If nAnaSin == 1	//Analítico
		oSectFunc:Cell("RA_CC"     ):Disable()
		oSectFunc:Cell("CTT_DESC01"):Disable() 
	EndIf
ElseIf nOrdem == 6		//C.Custo Movimento + Nome
	oSectCttc	:= oReport:Section(7)
	oSectFunc 	:= oReport:Section(4)
	If nAnaSin == 1	//Analítico
		oSectFunc:Cell("RA_CC"     ):Disable()
		oSectFunc:Cell("CTT_DESC01"):Disable() 
	EndIf
ElseIf nOrdem == 7		//Depto + Matrícula
	oSectDept	:= oReport:Section(6)
	oSectFunc 	:= oReport:Section(2)
	oSectDept:Cell("QB_FILIAL" ):Enable()
	If nAnaSin == 1	//Analítico
		oSectFunc:Cell("RA_DEPTO"  ):Disable()
		oSectFunc:Cell("QB_DESCRIC"):Disable()  
	EndIf
ElseIf nOrdem == 8		//Depto + Nome
	oSectDept	:= oReport:Section(6)
	oSectFunc 	:= oReport:Section(4)
	oSectDept:Cell("QB_FILIAL" ):Enable()
	If nAnaSin == 1	//Analítico
		oSectFunc:Cell("RA_DEPTO"  ):Disable()
		oSectFunc:Cell("QB_DESCRIC"):Disable()  
	EndIf
ElseIf nOrdem == 9		//C.Custo Cadastro + Depto + Matrícula
	oSectCttc	:= oReport:Section(7)
	oSectDept	:= oReport:Section(6)
	oSectFunc 	:= oReport:Section(2)
	oSectFunc:Cell("RA_CC"     ):Disable()
	oSectFunc:Cell("CTT_DESC01"):Disable()  
ElseIf nOrdem == 10		//C.Custo Cadastro + Depto + Nome
	oSectCttc	:= oReport:Section(7)
	oSectDept	:= oReport:Section(6)
	oSectFunc 	:= oReport:Section(4)
	oSectFunc:Cell("RA_CC"     ):Disable()
	oSectFunc:Cell("CTT_DESC01"):Disable() 
ElseIf nOrdem == 11		//Loc.Pago + Matrícula
	oSectLocp	:= oReport:Section(8)
	oSectFunc 	:= oReport:Section(2)
/*	If nAnaSin == 1	//Analítico
		oSectFunc:Cell("RA_KEYLOC" ):Disable() 
		oSectFunc:Cell("RGC_DESLOC"):Disable()	
	EndIf*/
ElseIf nOrdem == 12		//Loc.Pago + Nome
	oSectLocp	:= oReport:Section(8)
	oSectFunc 	:= oReport:Section(4)
/*	If nAnaSin == 1	//Analítico
		oSectFunc:Cell("RA_KEYLOC" ):Disable()
		oSectFunc:Cell("RGC_DESLOC"):Disable()	
	EndIf */
ElseIf nOrdem == 13		//C.Custo Movimento + Item + CLVL + Matrícula
	oSectCttc	:= oReport:Section(7)
	oSectCttc:lHeaderBreak := .T.
	
	oSectItem	:= oReport:Section(11)
	oSectItem:lHeaderBreak := .T.

	oSectCLVL	:= oReport:Section(12)
	oSectFunc 	:= oReport:Section(2)
	oSectFunc:lHeaderBreak := .T.
	
	If nAnaSin == 1	//Analítico	
		oSectFunc:Cell("RA_CC"     ):Disable()
		oSectFunc:Cell("CTT_DESC01"):Disable() 
	Endif
EndIf

If lItemCLVL
	oSectFunc:Cell("RA_ITEM"     ):Disable()
	oSectFunc:Cell("CTD_DESC01"):Disable()			
	oSectFunc:Cell("RA_CLVL"     ):Disable()
	oSectFunc:Cell("CTH_DESC01"):Disable()	
Endif
	
oSectFunc:SetName("FUNCIONARIO")
oSectFunc:SetLineCondition( { || Eval(bBlock) } )

cProcesso	:= mv_par01
cRoteiro	:= mv_par02
cPeriodo	:= mv_par03
cPagamento	:= mv_par04
cSituacao   := mv_par10
cCategoria 	:= mv_par11
nTpContr 	:= mv_par12						//Tipo Contrato:  1=Indeterminado; 2=Determinado; 3=Ambos
nAnaSin   	:= mv_par13						//Tipo Relatorio: 1=Analitico; 2=Sintetico
lBrkCc		:= Iif(mv_par14 == 1 .And. mv_par13 == 1,.T.,.F.)	//Salta Pag. quebra C.Custo: 1=Sim; 2=Nao
lBrkDp		:= Iif(mv_par15 == 1 .And. mv_par13 == 1,.T.,.F.)	//Salta Pag. quebra Depto:   1=Sim; 2=Nao
lImpFil  	:= Iif(mv_par16 == 1,.T.,.F.)	//Imprime totais por Filial: 1=Sim; 2=Nao
lImpEmp  	:= Iif(mv_par17 == 1,.T.,.F.)	//Imprime totais por Empr.:  1=Sim; 2=Nao
lImpNiv		:= Iif(mv_par18 == 1,.T.,.F.)	//Imprime niveis CCusto:	 1=Sim; 2=Nao
lUnicNV  	:= Iif(mv_par19 == 1,.T.,.F.)	//Imprime apenas niveis:	 1=Sim; 2=Nao
nTipCC   	:= mv_par20						//Tipo Impressao C.Custo: 1=Codigo; 2=Descricao; 3=Ambos
nTipDp		:= mv_par21						//Tipo Impressao Depto:   1=Codigo; 2=Descricao; 3=Ambos
lImpBase    := Iif(mv_par22 == 1,.T.,.F.)	//Imprimir Bases: 		  1=Sim; 2=Nao

cTitulo := fDesc( "SRY" , cRoteiro, "RY_DESC" , , xFilial("SRY") , RetOrdem( "SRY","RY_FILIAL+RY_CALCULO" ) )
oReport:SetTitle(AllTrim(cTitulo))

If nOrdem == 13 .And. nAnaSin == 2
	lSint := .T.
	nAnaSin := 1
Else
	lSint := .F.
Endif

If ( nAnaSin == 1)
   bBlock := {|| dbSelectArea("SRA"), SRA->(dbSetOrder(1)), SRA->(dbSeek((cAliasQry)->RA_FILIAL+(cAliasQry)->RA_MAT)), fBuscaFunc(dDataRef, @cCodFunc, @cDescFunc) }
   
ElseIf( nAnaSin == 2 )
	bBlock := {|| .T. }
	oSectLanc:SetParentRecno()
	oSectLanc:SetNoSkip()
EndIf

lDifLiq 	:= .F.
lSumaVerba  := .F.
          

If nTipCC == 1              	//-- Codigo C.Custo 
	oSectFunc:Cell("CTT_DESC01"):Disable()
ElseIf nTipCC == 2          	//-- Descricao C.Custo
	oSectFunc:Cell("RA_CC"     ):Disable()
EndIf

If nTipDp == 1              	//-- Codigo Depto.
	oSectFunc:Cell("QB_DESCRIC"):Disable()
ElseIf nTipDp == 2          	//-- Descricao Depto.
	oSectFunc:Cell("RA_DEPTO"  ):Disable()
EndIf


If lImpBase 
	oSectFunc:Cell("PROVDESC"  ):SetBlock({||OemToAnsi(STR0024)})
		//"        P R O V E N T O S                              D E S C O N T O S                              B A S E S"
Else	
	oSectLanc:Cell("PDB"     ):SetTitle("")	
	oSectLanc:Cell("DESCB"     ):SetTitle("")	
	oSectLanc:Cell("VALORB"     ):SetTitle("")	
	
	oSectLanc:Cell("PDB"     ):Hide()
	oSectLanc:Cell("DESCB"   ):Hide()
	oSectLanc:Cell("VALORB"  ):Hide()
	oSectFunc:Cell("PROVDESC"):SetBlock({||OemToAnsi(STR0025)})
		//"        P R O V E N T O S                              D E S C O N T O S "
EndIf

cNumPg := If (cPagamento == "99" , Nil , cPagamento)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Esta função busca todos os periodos em aberto e fechado dos funcionarios.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RetPerAbertFech(cProcesso,cRoteiro,cPeriodo,cPagamento,,,@aPerAberto,@aPerFechado)

If Empty(aPerAberto) .And. Empty(aPerFechado)
   MsgAlert(STR0031,STR0032)	//"Nao foi encontrado nenhum periodo" ### "Verifique Parâmetros de Impressão."
   Return
Endif          

If (nPos:=aScan(aPerAberto, {|x| x[1] == cPeriodo .And. x[2] == cNumPg})) > 0
	cMes		:= aPerAberto[nPos,3]
	cAno		:= aPerAberto[nPos,4]		
	dDtPerIni   := aPerAberto[nPos,5]
	dDtPerFim   := aPerAberto[nPos,6]
	dDtPago		:= aPerAberto[nPos,7]
Elseif (nPos:=aScan(aPerFechado, {|x| x[1] == cPeriodo .And. x[2] == cNumPg})) > 0
	cMes		:= aPerFechado[nPos,3]
	cAno		:= aPerFechado[nPos,4]		
	dDtPerIni   := aPerFechado[nPos,5]
	dDtPerFim   := aPerFechado[nPos,6]
	dDtPago		:= aPerFechado[nPos,7]
Endif 

//--Montagem do dDataRef sobre o Periodo
dDataRef	:= CtoD("01/" + cMes + "/" + cAno)
cMesAnoRef	:= StrZero(Month(dDataRef),2) + StrZero(Year(dDataRef),4)
cAnoMesRef	:= Right(cMesAnoRef,4) + Left(cMesAnoRef,2)

If cPagamento # "99"
	cTitulo += AllTrim(GR040RetPer( cPagamento, cPeriodo ))
Else
	cTitulo += " / "+Upper(MesExtenso(Month(dDataRef)))+OemToAnsi(STR0035)+STR(YEAR(dDataRef),4) 	//" DE "
EndIf

If nAnaSin	== 1 	//Analitico	
	If !lSint
		cTitulo += " - " + OemToAnsi(STR0033)	//Analítico
	Else 
		cTitulo += " - " + OemToAnsi(STR0034)	//Sintetico
	Endif
	If nOrdem == 1
		cTitulo += " - " + OemToAnsi(STR0002)	//Matrícula
	ElseIf nOrdem == 2
		cTitulo += " - " + OemToAnsi(STR0003)	//Nome    
	Else
		oSectFunc:Cell("RA_FILIAL" ):Disable()
		If nOrdem == 9 .Or. nOrdem == 10
			oSectFunc:Cell("RA_DEPTO"  ):Disable()			
			oSectFunc:Cell("QB_DESCRIC"):Disable()
		EndIf
	EndIf
	oSectFunc:OnPrintLine(bLancamentos)
	oSectLanc:OnPrintLine(bLancamentos)
	oSectFunc:Cell("RA_CATFUNC"):SetBlock({||fDesc("SX5","28"+(cAliasFun)->RA_CATFUNC,"X5DESCRI()",12,(cAliasFun)->RA_FILIAL)})
	oSectFunc:Cell("PERCADT"   ):SetBlock({||StrZero((cAliasFun)->RA_PERCADT,3)})
	
Else	//Sintético 
	cTitulo += " - " + OemToAnsi(STR0034)	//Sintetico
	oSectFunc:OnPrintLine(bLancSint)
	oSectLanc:OnPrintLine(bLancSint) 
	oSectFunc:Cell("RA_MAT"    ):Disable()			
	oSectFunc:Cell("RA_NOME"   ):Disable()			
	oSectFunc:Cell("CODFUNC"   ):Disable()			
	oSectFunc:Cell("DESCFUNC"  ):Disable()			
	oSectFunc:Cell("RA_ADMISSA"):Disable()			
	oSectFunc:Cell("RA_CATFUNC"):Disable()			
	oSectFunc:Cell("VALSAL"    ):Disable()			
	oSectFunc:Cell("RA_DEPIR"  ):Disable()			
	oSectFunc:Cell("RA_DEPSF"  ):Disable()			
	oSectFunc:Cell("PERCADT"   ):Disable()			
	oSectFunc:Cell("RA_HRSMES" ):Disable()			
	oSectFunc:Cell("RA_CIC"    ):Disable()			
	
	oSectFunc:Cell("RA_RG"     ):Disable()			
	
	oSectFunc:Cell("RCO_NREPAT"):Disable()			

	If nOrdem == 1 .Or. nOrdem == 2
		oSectFunc:Cell("RA_DEPTO"):Disable()			
		oSectFunc:Cell("QB_DESCRIC"):Disable()			
		oSectFunc:Cell("RA_CC"):Disable()
		oSectFunc:Cell("CTT_DESC01"):Disable()
	EndIf

	If nOrdem == 3 .Or. nOrdem == 4 .Or. nOrdem == 5 .Or. nOrdem == 6	//C.Custo
		oSectFunc:Cell("RA_DEPTO"  ):Disable()
		oSectFunc:Cell("QB_DESCRIC"):Disable()			
	EndIf

	If nOrdem == 7 .Or. nOrdem == 8										//Depto.
		oSectFunc:Cell("RA_CC"     ):Disable()
		oSectFunc:Cell("CTT_DESC01"):Disable()                                 
		oSectDept:Cell("CTT_DESC01"):Disable()
	EndIf     

	If nOrdem == 9 .Or. nOrdem == 10          							//C.Custo + Depto.
		oSectDept:Cell("QB_DEPTO"  ):Disable()
		oSectDept:Cell("QB_DESCRIC"):Disable() 
		oSectFunc:Cell("RA_FILIAL" ):Disable()
	EndIf			

	If nOrdem == 11 .Or. nOrdem == 12
		oSectFunc:Cell("RA_DEPTO"  ):Disable()			
		oSectFunc:Cell("QB_DESCRIC"):Disable()			
		oSectFunc:Cell("RA_CC"     ):Disable()
		oSectFunc:Cell("CTT_DESC01"):Disable()                                 
	EndIf      
	
	If nOrdem == 13 // C.Custo + Item + CLVL
		oSectItem:Hide()										
		oSectCLVL:Hide()										
		oSectFunc:Hide()										
		oSectLanc:Hide()										
	Endif
EndIf

If nOrdem == 3 .Or. nOrdem == 4
	cTitulo += " - " + OemToAnsi(STR0041)	//"C.Custo Cadastro"
ElseIf nOrdem == 5 .Or. nOrdem == 6 
	cTitulo += " - " + OemToAnsi(STR0048)	//"C.Custo Movimento"
ElseIf nOrdem == 7 .Or. nOrdem == 8
	cTitulo += " - " + OemToAnsi(STR0046)	//"Departamento"
ElseIf nOrdem == 9 .Or. nOrdem == 10
	cTitulo += " - " + OemToAnsi(STR0048) + " + " + OemToAnsi(STR0046)	//"C.Custo Movimento"##"Departamento"
ElseIf nOrdem == 11 .Or. nOrdem == 12
	cTitulo += " - " + OemToAnsi(STR0049)	//"Localidade Pagamento"   
ElseIf nOrdem == 13
	cTitulo += " - " + OemToAnsi(STR0048) + " - " + OemToAnsi(STR0057) + " - " + OemToAnsi(STR0058)	//"C.Custo Movimento + Item + Classe Valor"   
EndIf  

//imprime total de funcinarios impressos
If (nAnaSin == 1 .And. !lSint)    //analitico
	oSectQtdFun	:= oReport:Section(10)	 		
	oSectQtdFun:SetLineStyle()

   	DEFINE BREAK oBreakQtdFun OF oSectFunc   WHEN {||(cAliasFun)->RA_FILIAL+(cAliasFun)->RA_MAT} 		
	DEFINE FUNCTION NAME "UQTDFUN"    FROM oSectFunc:Cell("PROVDESC") FUNCTION ONPRINT BREAK oBreakQtdFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0053) PICTURE "@!" FORMULA {|| f109TotFunc()}
   		
	oBreakQtdFun:OnBreak({|x,y|cTitFun:=OemToAnsi(STR0002)})	
    oBreakQtdFun:SetTotalText({||cTitFun})
    oBreakQtdFun:SetTotalInLine(.F.)   
EndIf

If (nAnaSin == 2 .Or. lSint)  //sintetico
	oSectQtdFun	:= oReport:Section(10)	 		
	oSectQtdFun:SetLineStyle()
EndIF

If ( lDifLiq .and. ( nAnaSin == 1 .And. !lSint) )
	oSectDifLiq	:= oReport:Section(9)	 		
	DEFINE CELL NAME "DIFLIQ" 	OF oSectDifLiq TITLE "" SIZE 150 
	oSectDifLiq:SetLineStyle()
	
   	DEFINE BREAK oBreakDifLiq OF oSectFunc   WHEN {||(cAliasFun)->RA_FILIAL+(cAliasFun)->RA_MAT} 		
	DEFINE FUNCTION NAME "UDIFLIQ"    FROM oSectFunc:Cell("PROVDESC") FUNCTION ONPRINT BREAK oBreakDifLiq NO END SECTION NO END REPORT TITLE OemToAnsi(STR0053) PICTURE "@!" FORMULA {|| f109CalcDifLiq(oSectLanc:GetFunction("ULIQVALOR"):GetLastValue())}
   		
	oBreakDifLiq:OnBreak({|x,y|cTitFun:=OemToAnsi(STR0054)})	
    oBreakDifLiq:SetTotalText({||cTitFun})
    oBreakDifLiq:SetTotalInLine(.F.)   
EndIf


If nAnaSin == 1 .And. !lSint	//Analítico
	DEFINE BREAK oBreakFun OF oSectFunc   WHEN {||(cAliasFun)->RA_FILIAL+(cAliasFun)->RA_MAT} 
	DEFINE FUNCTION NAME "UTOTREFERP" FROM oSectLanc:Cell("REFERP") FUNCTION SUM     BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"        	//"Ref."
	DEFINE FUNCTION NAME "UTOTVALORP" FROM oSectLanc:Cell("VALORP") FUNCTION SUM     BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"	//"Valor"
	DEFINE FUNCTION NAME "UTOTREFERD" FROM oSectLanc:Cell("REFERD") FUNCTION SUM     BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"  		//"Ref."
	DEFINE FUNCTION NAME "UTOTVALORD" FROM oSectLanc:Cell("VALORD") FUNCTION SUM     BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"  	//"Valor"
	DEFINE FUNCTION NAME "ULIQDESC"   FROM oSectLanc:Cell("DESCB" ) FUNCTION ONPRINT BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@!"     FORMULA {|| OemToAnsi(STR0039) } 	//"Liquido:"
	DEFINE FUNCTION NAME "ULIQVALOR"  FROM oSectLanc:Cell("VALORB") FUNCTION ONPRINT BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("UTOTVALORP"):GetLastValue() - oSectLanc:GetFunction("UTOTVALORD"):GetLastValue()) } 	//"Liquido:"
			
	oBreakFun:OnBreak({|x,y|cTitFun:=OemToAnsi(STR0037)+" "+Subs(x,3,Len(x)-2)})	//"Totais Funcionário "
   	oBreakFun:SetTotalText({||cTitFun})
   	oBreakFun:SetTotalInLine(.F.)    
EndIf    	                                                              

If nOrdem == 7 .Or. nOrdem == 8	 .Or. nOrdem == 9 .Or. nOrdem == 10	//Departamento
	If nAnaSin == 1	//Analítico
		DEFINE BREAK oBreakDp  OF oSectDept WHEN  oSectDept:Cell("QB_DEPTO" ) 
		oBreakDp:lPageBreak := lBrkDp

		If nOrdem == 7 .Or. nOrdem == 8
			DEFINE BREAK oBreakFil OF oReport   WHEN  oSectDept:Cell("QB_FILIAL")
		EndIf
	Else			//Sintético   
		oSectFunc:Cell("RA_DEPTO"):SetBlock({||(cAliasQry)->RA_DEPTO})
		If nOrdem == 7 .Or. nOrdem == 8
			cCpoQuebra	:= "RA_DEPTO"
			cCpoAls		+= ", RA_DEPTO RADEPTO"
			cCpoView	+= ", RADEPTO RA_DEPTO"                                      
			DEFINE BREAK oBreakDp  OF oReport WHEN  oSectFunc:Cell("RA_DEPTO" ) TITLE OemToAnsi(STR0047) //"Total do Departamento"
			oBreakDp:lPageBreak := lBrkDp

			DEFINE BREAK oBreakFil OF oReport WHEN  oSectFunc:Cell("RA_FILIAL") TITLE OemToAnsi(STR0030) //"Total da Filial "
		Else	//nOrdem == 9 .Or. nOrdem == 10
			cCpoQuebra	:= "RA_DEPTO"
			c2CpoQbr	:= "RA_CC"
			cCpoAls		+= ", RA_CC RACC, RA_DEPTO RADEPTO"
			cCpoView	+= ", RACC RA_CC, RADEPTO RA_DEPTO"                                      
			
			DEFINE BREAK oBreakDp  OF oSectFunc WHEN  oSectFunc:Cell("RA_DEPTO" ) TITLE OemToAnsi(STR0047) //"Total do Departamento"
			oBreakDp:lPageBreak := lBrkDp
		EndIf
	EndIf
	DEFINE FUNCTION NAME "DTOTREFERP" FROM oSectLanc:Cell("REFERP") FUNCTION SUM     BREAK oBreakDp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"         	//"Ref."
	DEFINE FUNCTION NAME "DTOTVALORP" FROM oSectLanc:Cell("VALORP") FUNCTION SUM     BREAK oBreakDp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"   	//"Valor"
	DEFINE FUNCTION NAME "DTOTREFERD" FROM oSectLanc:Cell("REFERD") FUNCTION SUM     BREAK oBreakDp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99" 			//"Ref."
	DEFINE FUNCTION NAME "DTOTVALORD" FROM oSectLanc:Cell("VALORD") FUNCTION SUM     BREAK oBreakDp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"  	//"Valor"
	DEFINE FUNCTION NAME "DLIQDESC"   FROM oSectLanc:Cell("DESCB" ) FUNCTION ONPRINT BREAK oBreakDp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@!"     FORMULA {|| OemToAnsi(STR0039) } 	//"Liquido:"
	DEFINE FUNCTION NAME "DLIQVALOR"  FROM oSectLanc:Cell("VALORB") FUNCTION ONPRINT BREAK oBreakDp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("DTOTVALORP"):GetLastValue() - oSectLanc:GetFunction("DTOTVALORD"):GetLastValue()) } 	//"Liquido:"

	oBreakDp:OnBreak({|x,y|cTitDp:=OemToAnsi(STR0047)+" "+x})	//"Total Departamento "
   	oBreakDp:SetTotalText({||cTitDp})
   	oBreakDp:SetTotalInLine(.F.)                                                                
			
	If nAnaSin == 1 
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText() + " " + oSectLanc:Cell("DESCP"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERP"):GetValue(.T.)}	BREAK oBreakDp TITLE OemToAnsi(STR0043) PICTURE "@E 99,999.99"			NO END SECTION	NO END REPORT	//"Proventos"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText()} CONTENT {|| oSectLanc:Cell("VALORP"):GetValue(.T.)} BREAK oBreakDp TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Valor"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText() + " " + oSectLanc:Cell("DESCD"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERD"):GetValue(.T.)}	BREAK oBreakDp TITLE OemToAnsi(STR0044) PICTURE "@E 99,999.99"			NO END SECTION	NO END REPORT	//"Descontos"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText()} CONTENT {|| oSectLanc:Cell("VALORD"):GetValue(.T.)}	BREAK oBreakDp TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Valor"
		If lImpBase
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM FORMULA {|| oSectLanc:Cell("PDB"):GetText() + " " + oSectLanc:Cell("DESCB"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("VALORB"):GetValue(.T.)} BREAK oBreakDp TITLE OemToAnsi(STR0045) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Bases"
		EndIf
	EndIf
EndIf

If nOrdem == 3 .Or. nOrdem == 4 .Or. nOrdem == 5 .Or. nOrdem == 6 .Or. nOrdem == 9 .Or. nOrdem == 10 .Or. nOrdem == 13		//Centro de Custo
	If nAnaSin == 1	//Analítico
		If nOrdem == 13	//Item Contábil e Classe de Valor
			DEFINE BREAK oBreakCLVL OF oReport   WHEN  {||((cAliasFun)->CTH_FILIAL+(cAliasFun)->CTT_CUSTO+(cAliasFun)->CTD_ITEM+(cAliasFun)->CTH_CLVL)} 			
			DEFINE BREAK oBreakItem OF oReport   WHEN  {||((cAliasFun)->CTD_FILIAL+(cAliasFun)->CTT_CUSTO+(cAliasFun)->CTD_ITEM)} 		
		Endif
		DEFINE BREAK oBreakCc   OF oReport   WHEN  {||((cAliasFun)->CTT_FILIAL+(cAliasFun)->CTT_CUSTO)} 
		oBreakCc:lPageBreak := lBrkCc

		DEFINE BREAK oBreakFil  OF oReport   WHEN  {||((cAliasFun)->CTT_FILIAL)}                            
	Else			//Sintético
		If nOrdem == 3 .Or. nOrdem == 4 .Or. nOrdem == 5 .Or. nOrdem == 6 .Or. nOrdem == 13
			oSectFunc:Cell("CTT_DESC01"):SetBlock({||(cAliasQry)->CTT_DESC01})       
		Else	//nOrdem == 9 .Or. nOrdem == 10
			oSectDept:Cell("CTT_DESC01"):SetBlock({||(cAliasQry)->CTT_DESC01})  
		EndIf
		If nOrdem == 3 .Or. nOrdem == 4 
			oSectFunc:Cell("RA_CC"     ):SetBlock({||(cAliasQry)->RA_CC})
			cCpoQuebra	:= "RA_CC"
			cCpoAls		+= ", RA_CC RACC"
			cCpoView	+= ", RACC RA_CC"                                      
			DEFINE BREAK oBreakCc  OF oReport   WHEN  oSectFunc:Cell("RA_CC") 
			oBreakCc:lPageBreak := lBrkCc
			
		Elseif nOrdem == 5 .Or. nOrdem == 6 
			oSectFunc:Cell("RA_CC"     ):SetBlock({||(cAliasQry)->RCDCC})
			cCpoQuebra	:= "RCDCC"
			cCCpoQuebra	:= "RC_CC"
			cCpoAlsC	:= cCpoAls + ", RC_CC RCDCC"
			cCpoViewC	+= ", RCDCC RC_CC"                                      
			cDCpoQuebra	:= "RD_CC"
			cCpoAlsD	:= cCpoAls + ", RD_CC RCDCC"
			cCpoViewD	+= ", RCDCC RD_CC"                                      
			DEFINE BREAK oBreakCc  OF oSectFunc   WHEN {||((cAliasQry)->FILIAL+(cAliasQry)->RCDCC)} 
			oBreakCc:lPageBreak := lBrkCc
			
		ElseIf nOrdem == 13                                                                         
			oSectFunc:Cell("RA_CC"):SetBlock({||(cAliasQry)->RCDCC})
			oSectFunc:Cell("RA_ITEM"):SetBlock({||(cAliasQry)->RCDITEM})
			oSectFunc:Cell("RA_CLVL"):SetBlock({||(cAliasQry)->RCDCLVL})

			oSectCttc:Cell("CTT_FILIAL"):SetBlock({||(cAliasQry)->FILIAL})
			oSectCttc:Cell("CTT_CUSTO"):SetBlock({||(cAliasQry)->RCDCC})

			oSectClvl:Cell("CTH_FILIAL"):SetBlock({||(cAliasQry)->FILIAL})
			oSectClvl:Cell("CTH_CLVL"):SetBlock({||(cAliasQry)->RCDCLVL})

			oSectItem:Cell("CTD_FILIAL"):SetBlock({||(cAliasQry)->FILIAL})
			oSectItem:Cell("CTD_ITEM"):SetBlock({||(cAliasQry)->RCDITEM})

			cCpoQuebra	:= "RCDCC, RCDITEM, RCDCLVL"
			cCCpoQuebra	:= "RC_CC, RC_ITEM, RC_CLVL"
			cCpoAlsC	:= cCpoAls + ", RC_CC RCDCC, RC_ITEM RCDITEM, RC_CLVL RCDCLVL"
			cCpoViewC	+= ", RCDCC RC_CC, RCDITEM RC_ITEM, RCDCLVL RC_CLVL"                                      
			cDCpoQuebra	:= "RD_CC, RD_ITEM, RD_CLVL"
			cCpoAlsD	:= cCpoAls + ", RD_CC RCDCC, RD_ITEM RCDITEM, RD_CLVL RCDCLVL"
			cCpoViewD	+= ", RCDCC RD_CC, RCDITEM RD_ITEM, RCDCLVL RD_CLVL"                                      
			DEFINE BREAK oBreakCLVL OF oSectCLVL WHEN  {||((cAliasQry)->FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM+(cAliasQry)->RCDCLVL)} TITLE OemToAnsi(STR0062) // "Total da Classe de Valor"      			
			DEFINE BREAK oBreakItem OF oSectCttc WHEN  {||((cAliasQry)->FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM)} TITLE OemToAnsi(STR0061) //"Total do Item Contábil"      
			DEFINE BREAK oBreakCc   OF oSectCttc WHEN  {||((cAliasQry)->FILIAL+(cAliasQry)->RCDCC)} 					
			oBreakCc:lPageBreak := lBrkCc
			
		Else	//nOrdem == 9 .Or. nOrdem == 10                                                                                                                                                                             
			cCpoQuebra	:= "RA_CC, " + cCpoQuebra
			DEFINE BREAK oBreakCc  OF oReport   WHEN  oSectDept:Cell("RA_CC") 
			oBreakCc:lPageBreak := lBrkCc
		EndIf
		DEFINE BREAK oBreakFil OF oReport   WHEN  oSectFunc:Cell("RA_FILIAL") 
	EndIf
	DEFINE FUNCTION NAME "CTOTREFERP" FROM oSectLanc:Cell("REFERP") FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"         	//"Ref." 
	DEFINE FUNCTION NAME "CTOTVALORP" FROM oSectLanc:Cell("VALORP") FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"   	//"Valor"
	DEFINE FUNCTION NAME "CTOTREFERD" FROM oSectLanc:Cell("REFERD") FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99" 			//"Ref."
	DEFINE FUNCTION NAME "CTOTVALORD" FROM oSectLanc:Cell("VALORD") FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"  	//"Valor"
	DEFINE FUNCTION NAME "CLIQDESC"   FROM oSectLanc:Cell("DESCB" ) FUNCTION ONPRINT BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@!"     FORMULA {|| OemToAnsi(STR0039) } 	//"Liquido:" 
	DEFINE FUNCTION NAME "CLIQVALOR"  FROM oSectLanc:Cell("VALORB") FUNCTION ONPRINT BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("CTOTVALORP"):GetLastValue() - oSectLanc:GetFunction("CTOTVALORD"):GetLastValue()) } 	//"Liquido:" 

	oBreakCc:OnBreak({|x,y|cTitCC:=OemToAnsi(STR0042)+" "+x})	//"Total C.Custo"
   	oBreakCc:SetTotalText({||cTitCC})
   	oBreakCc:SetTotalInLine(.F.)   
   	
   	If nOrdem == 13
		DEFINE FUNCTION NAME "CTOTREFERCP" FROM oSectLanc:Cell("REFERP") FUNCTION SUM     BREAK oBreakCLVL NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"         	//"Ref." 
		DEFINE FUNCTION NAME "CTOTVALORCP" FROM oSectLanc:Cell("VALORP") FUNCTION SUM     BREAK oBreakCLVL NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"   	//"Valor"
		DEFINE FUNCTION NAME "CTOTREFERCD" FROM oSectLanc:Cell("REFERD") FUNCTION SUM     BREAK oBreakCLVL NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99" 			//"Ref."
		DEFINE FUNCTION NAME "CTOTVALORCD" FROM oSectLanc:Cell("VALORD") FUNCTION SUM     BREAK oBreakCLVL NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"  	//"Valor"
		DEFINE FUNCTION NAME "CLIQDESCC"   FROM oSectLanc:Cell("DESCB" ) FUNCTION ONPRINT BREAK oBreakCLVL NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@!"     FORMULA {|| OemToAnsi(STR0039) } 	//"Liquido:"
		DEFINE FUNCTION NAME "CLIQVALORC"  FROM oSectLanc:Cell("VALORB") FUNCTION ONPRINT BREAK oBreakCLVL NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("CTOTVALORCP"):GetLastValue() - oSectLanc:GetFunction("CTOTVALORCD"):GetLastValue()) } 	//"Liquido:"
	
		oBreakCLVL:OnBreak({|x,y|cTitCLVL:=OemToAnsi(STR0062)+" "+x})	//"Total Classe de Valor"
	   	oBreakCLVL:SetTotalText({||cTitCLVL})
	   	oBreakCLVL:SetTotalInLine(.F.)      	

		DEFINE FUNCTION NAME "CTOTREFERIP" FROM oSectLanc:Cell("REFERP") FUNCTION SUM     BREAK oBreakItem NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"         	//"Ref."
		DEFINE FUNCTION NAME "CTOTVALORIP" FROM oSectLanc:Cell("VALORP") FUNCTION SUM     BREAK oBreakItem NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"   	//"Valor"
		DEFINE FUNCTION NAME "CTOTREFERID" FROM oSectLanc:Cell("REFERD") FUNCTION SUM     BREAK oBreakItem NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99" 			//"Ref."
		DEFINE FUNCTION NAME "CTOTVALORID" FROM oSectLanc:Cell("VALORD") FUNCTION SUM     BREAK oBreakItem NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"  	//"Valor"
		DEFINE FUNCTION NAME "CLIQDESCI"   FROM oSectLanc:Cell("DESCB" ) FUNCTION ONPRINT BREAK oBreakItem NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@!"     FORMULA {|| OemToAnsi(STR0039) } 	//"Liquido:"
		DEFINE FUNCTION NAME "CLIQVALORI"  FROM oSectLanc:Cell("VALORB") FUNCTION ONPRINT BREAK oBreakItem NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("CTOTVALORIP"):GetLastValue() - oSectLanc:GetFunction("CTOTVALORID"):GetLastValue()) } 	//"Liquido:"
	
		oBreakItem:OnBreak({|x,y|cTitItem:=OemToAnsi(STR0061)+" "+x})	//"Total Item Contábil"
	   	oBreakItem:SetTotalText({||cTitItem})
	   	oBreakItem:SetTotalInLine(.F.)   
	Endif   	
	
	If nAnaSin == 1 .Or. nOrdem == 9 .Or. nOrdem == 10 .Or. nOrdem == 13
		If nOrdem == 13 //Item Contabil e Classe de Valor
		   	DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText() + " " + oSectLanc:Cell("DESCP"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERP"):GetValue(.T.)}	BREAK oBreakCLVL TITLE OemToAnsi(STR0043) PICTURE "@E 99,999.99"			NO END SECTION	NO END REPORT	//"Proventos"
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText()} CONTENT {|| oSectLanc:Cell("VALORP"):GetValue(.T.)} BREAK oBreakCLVL TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Valor"
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText() + " " + oSectLanc:Cell("DESCD"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERD"):GetValue(.T.)}	BREAK oBreakCLVL TITLE OemToAnsi(STR0044) PICTURE "@E 99,999.99"			NO END SECTION	NO END REPORT	//"Descontos"
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText()} CONTENT {|| oSectLanc:Cell("VALORD"):GetValue(.T.)} BREAK oBreakCLVL TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Valor"

 			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText() + " " + oSectLanc:Cell("DESCP"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERP"):GetValue(.T.)}	BREAK oBreakItem TITLE OemToAnsi(STR0043) PICTURE "@E 99,999.99"			NO END SECTION	NO END REPORT	//"Proventos"
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText()} CONTENT {|| oSectLanc:Cell("VALORP"):GetValue(.T.)} BREAK oBreakItem TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Valor"
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText() + " " + oSectLanc:Cell("DESCD"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERD"):GetValue(.T.)}	BREAK oBreakItem TITLE OemToAnsi(STR0044) PICTURE "@E 99,999.99"			NO END SECTION	NO END REPORT	//"Descontos"
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText()} CONTENT {|| oSectLanc:Cell("VALORD"):GetValue(.T.)} BREAK oBreakItem TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Valor"
		Endif

		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText() + " " + oSectLanc:Cell("DESCP"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERP"):GetValue(.T.)}	BREAK oBreakCc TITLE OemToAnsi(STR0043) PICTURE "@E 99,999.99"			NO END SECTION	NO END REPORT	//"Proventos"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText()} CONTENT {|| oSectLanc:Cell("VALORP"):GetValue(.T.)} BREAK oBreakCc TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Valor"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText() + " " + oSectLanc:Cell("DESCD"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERD"):GetValue(.T.)}	BREAK oBreakCc TITLE OemToAnsi(STR0044) PICTURE "@E 99,999.99"			NO END SECTION	NO END REPORT	//"Descontos"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText()} CONTENT {|| oSectLanc:Cell("VALORD"):GetValue(.T.)}	BREAK oBreakCc TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Valor"
		
		If lImpBase
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM FORMULA {|| oSectLanc:Cell("PDB"):GetText() + " " + oSectLanc:Cell("DESCB"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("VALORB"):GetValue(.T.)} BREAK oBreakCc TITLE OemToAnsi(STR0045) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Bases"
		EndIf

	EndIf
EndIf

If nOrdem == 11 .Or. nOrdem == 12	//Localidade Pago
	If nAnaSin == 1
		DEFINE BREAK oBreakLp  OF oSectFunc WHEN  oSectLocp:Cell("RGC_KEYLOC" ) 
		DEFINE BREAK oBreakFil OF oReport   WHEN  oSectLocp:Cell("RGC_FILIAL")
	Else

		DEFINE BREAK oBreakFil OF oReport   WHEN  oSectFunc:Cell("RA_FILIAL") TITLE OemToAnsi(STR0030) //"Total Filial "

 		DEFINE BREAK oBreakFil OF oReport WHEN  oSectFunc:Cell("RA_FILIAL") TITLE OemToAnsi(STR0030) //"Total da Filial "
	EndIf

	DEFINE FUNCTION NAME "LTOTREFERP" FROM oSectLanc:Cell("REFERP") FUNCTION SUM     BREAK oBreakLp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"         	//"Ref."
	DEFINE FUNCTION NAME "LTOTVALORP" FROM oSectLanc:Cell("VALORP") FUNCTION SUM     BREAK oBreakLp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"   	//"Valor"
	DEFINE FUNCTION NAME "LTOTREFERD" FROM oSectLanc:Cell("REFERD") FUNCTION SUM     BREAK oBreakLp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99" 			//"Ref."
	DEFINE FUNCTION NAME "LTOTVALORD" FROM oSectLanc:Cell("VALORD") FUNCTION SUM     BREAK oBreakLp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"  	//"Valor"
	DEFINE FUNCTION NAME "LLIQDESC"   FROM oSectLanc:Cell("DESCB" ) FUNCTION ONPRINT BREAK oBreakLp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@!"     FORMULA {|| OemToAnsi(STR0039) } 	//"Liquido:"
	DEFINE FUNCTION NAME "LLIQVALOR"  FROM oSectLanc:Cell("VALORB") FUNCTION ONPRINT BREAK oBreakLp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0039) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("LTOTVALORP"):GetLastValue() - oSectLanc:GetFunction("LTOTVALORD"):GetLastValue()) } 	//"Liquido:"

	oBreakLp:OnBreak({|x,y|cTitLp:=OemToAnsi(STR0050)+" "+x})	//"Total Local. Pagamento "
   	oBreakLp:SetTotalText({||cTitLp})
   	oBreakLp:SetTotalInLine(.F.)                                                                
			
	If nAnaSin == 1
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText() + " " + oSectLanc:Cell("DESCP"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERP"):GetValue(.T.)}	BREAK oBreakLp TITLE OemToAnsi(STR0043) PICTURE "@E 99,999.99"			NO END SECTION	NO END REPORT	//"Proventos"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText()} CONTENT {|| oSectLanc:Cell("VALORP"):GetValue(.T.)} BREAK oBreakLp TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Valor"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText() + " " + oSectLanc:Cell("DESCD"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERD"):GetValue(.T.)}	BREAK oBreakLp TITLE OemToAnsi(STR0044) PICTURE "@E 99,999.99"			NO END SECTION	NO END REPORT	//"Descontos"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText()} CONTENT {|| oSectLanc:Cell("VALORD"):GetValue(.T.)}	BREAK oBreakLp TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Valor"
		If lImpBase
			DEFINE COLLECTION OF oSectLanc FUNCTION SUM FORMULA {|| oSectLanc:Cell("PDB"):GetText() + " " + oSectLanc:Cell("DESCB"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("VALORB"):GetValue(.T.)} BREAK oBreakLp TITLE OemToAnsi(STR0045) PICTURE "@E 999,999,999.99"	NO END SECTION	NO END REPORT	//"Bases"
		EndIf
	EndIf
EndIf                  

If nOrdem == 1 .Or. nOrdem == 2	                                        
	DEFINE BREAK oBreakFil OF oReport WHEN  oSectFunc:Cell("RA_FILIAL") 
EndIf   

If lImpFil
	DEFINE FUNCTION NAME "FTOTREFERP" FROM oSectLanc:Cell("REFERP") FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"        	//"Ref."
	DEFINE FUNCTION NAME "FTOTVALORP" FROM oSectLanc:Cell("VALORP") FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"	//"Valor"
	DEFINE FUNCTION NAME "FTOTREFERD" FROM oSectLanc:Cell("REFERD") FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0029) PICTURE "@E 999,999.99"  		//"Ref."
	DEFINE FUNCTION NAME "FTOTVALORD" FROM oSectLanc:Cell("VALORD") FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0030) PICTURE "@E 99,999,999,999.99"  	//"Valor"
	DEFINE FUNCTION NAME "FLIQDESC"   FROM oSectLanc:Cell("DESCB" ) FUNCTION ONPRINT BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0039) PICTURE "@!"     FORMULA {|| OemToAnsi(STR0039) } 	//"Liquido:"
	DEFINE FUNCTION NAME "FLIQVALOR"  FROM oSectLanc:Cell("VALORB") FUNCTION ONPRINT BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0039) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("FTOTVALORP"):GetLastValue() - oSectLanc:GetFunction("FTOTVALORD"):GetLastValue()) } 	//"Liquido:"
	oBreakFil:OnBreak({|x,y|cTitFil:=OemToAnsi(STR0038)+" "+x,oReport:ThinLine()})	//"Total Filial"
	oBreakFil:SetTotalText({||cTitFil})
	oBreakFil:SetTotalInLine(.F.)                                   
	

	DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText() + " " + oSectLanc:Cell("DESCP"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERP"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0043) PICTURE "@E 99,999.99"			NO END SECTION	//"Proventos"
	DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDP"):GetText()} CONTENT {|| oSectLanc:Cell("VALORP"):GetValue(.T.)} BREAK oBreakFil TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	//"Valor"
	DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText() + " " + oSectLanc:Cell("DESCD"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("REFERD"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0044) PICTURE "@E 99,999.99"			NO END SECTION	//"Descontos"
	DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PDD"):GetText()} CONTENT {|| oSectLanc:Cell("VALORD"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0030) PICTURE "@E 999,999,999.99"	NO END SECTION	//"Valor"
	If lImpBase
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM FORMULA {|| oSectLanc:Cell("PDB"):GetText() + " " + oSectLanc:Cell("DESCB"):GetValue(.T.)} CONTENT {|| oSectLanc:Cell("VALORB"):GetValue(.T.)} BREAK oBreakFil TITLE OemToAnsi(STR0045) PICTURE "@E 999,999,999.99"	NO END SECTION	//"Bases"
	EndIf
EndIf
                                                                   
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ aNiveis -  Armazena as chaves de quebra.                     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If lImpNiv

	aNiveis:= MontaMasc(cMascCus)

	//--Criar os Arrays com os Niveis de Quebras
	For nQ = 1 to Len(aNiveis)
		cQ := STR(NQ,1)
		Private aCcP&cQ := {}    // Centro de Custo
		Private aCcD&cQ := {}
		Private aCcB&cQ := {}
		cCcAnt&cQ       := ""    //Variaveis c.custo dos niveis de quebra

		//--Totais dos Funcionarios dos Niveis de quebra
		nCnor&cQ := nCafa&cQ := nCdem&cQ := nCfer&cQ := 0
		nCexc&cQ := nCtra&cQ := nCadm&cQ := nCtot&cQ := 0
	Next nQ
EndIf

cSitQuery	:= ""
For nReg:=1 to Len(cSituacao)
	cSitQuery += "'"+Subs(cSituacao,nReg,1)+"'"
	If ( nReg+1 ) <= Len(cSituacao)
		cSitQuery += "," 
	Endif
Next nReg     

cCatQuery	:= ""
For nReg:=1 to Len(cCategoria)
	cCatQuery += "'"+Subs(cCategoria,nReg,1)+"'"
	If ( nReg+1 ) <= Len(cCategoria)
		cCatQuery += "," 
	Endif
Next nReg

//-- Altera o titulo do relatorio
oReport:SetTitle(cTitulo)

MakeSqlExpr(cPerg)    

If nAnaSin == 1		//Analitico
	If nOrdem == 1
		cOrdemFun := "%RA_FILIAL,RA_MAT%"
		cOrdemLan := "%RA_FILIAL,RA_MAT,PD,SEQ%"
	ElseIf nOrdem == 2
		cOrdemFun := "%RA_FILIAL,RA_NOME,RA_MAT%"
		cOrdemLan := "%RA_FILIAL,RA_NOME,RA_MAT,PD,SEQ%"
	ElseIf nOrdem == 3
		cOrdemFun := "%RA_FILIAL,RA_CC,RA_MAT%"    
		cOrdemLan := "%RA_FILIAL,RA_CC,RA_MAT,PD,SEQ%" 
	ElseIf nOrdem == 4
		cOrdemFun := "%RA_FILIAL,RA_CC,RA_NOME,RA_MAT%"  
		cOrdemLan := "%RA_FILIAL,RA_CC,RA_NOME,RA_MAT,PD,SEQ%" 
	ElseIf nOrdem == 5
		cOrdemFun := "%FILIAL,CCUSTO,RA_MAT%"    
		cOrdemLan := "%FILIAL,CCUSTO,RA_MAT,PD,SEQ%" 
	ElseIf nOrdem == 6
		cOrdemFun := "%FILIAL,CCUSTO,RA_NOME,RA_MAT%"  
		cOrdemLan := "%FILIAL,CCUSTO,RA_NOME,RA_MAT,PD,SEQ%" 
	ElseIf nOrdem == 7
		cOrdemFun := "%RA_FILIAL,RA_DEPTO,RA_MAT%"    
		cOrdemLan := "%RA_FILIAL,RA_DEPTO,RA_MAT,PD,SEQ%"    
	ElseIf nOrdem == 8
		cOrdemFun := "%RA_FILIAL,RA_DEPTO,RA_NOME,RA_MAT%"  
		cOrdemLan := "%RA_FILIAL,RA_DEPTO,RA_NOME,RA_MAT,PD,SEQ%" 
	ElseIf nOrdem == 9
		cOrdemFun := "%RA_FILIAL,CCUSTO,RA_DEPTO,RA_MAT%"    
		cOrdemLan := "%RA_FILIAL,CCUSTO,RA_DEPTO,RA_MAT,PD,SEQ%" 
	ElseIf nOrdem == 10
		cOrdemFun := "%RA_FILIAL,CCUSTO,RA_DEPTO,RA_NOME,RA_MAT%"  
		cOrdemLan := "%RA_FILIAL,CCUSTO,RA_DEPTO,RA_NOME,RA_MAT,PD,SEQ%" 
	ElseIf nOrdem == 11
		cOrdemFun := "%RA_FILIAL,RA_KEYLOC,RA_MAT%"    
		cOrdemLan := "%RA_FILIAL,RA_KEYLOC,RA_MAT,PD,SEQ%"    
	ElseIf nOrdem == 12
		cOrdemFun := "%RA_FILIAL,RA_KEYLOC,RA_NOME,RA_MAT%"  
		cOrdemLan := "%RA_FILIAL,RA_KEYLOC,RA_NOME,RA_MAT,PD,SEQ%" 
	ElseIf nOrdem == 13
		cOrdemFun := "%FILIAL,CCUSTO,ITEM,CLVL,RA_MAT%"  
		cOrdemLan := "%FILIAL,CCUSTO,ITEM,CLVL,RA_MAT,PD,SEQ%" 	
	Endif
EndIf
	
cSitQuery	:= "%" + cSitQuery + "%"
cCatQuery	:= "%" + cCatQuery + "%"
cAliasQry	:= GetNextAlias()
cAliasFun	:= GetNextAlias()
cAliasFunTT	:=	GetNextAlias()

//-- Filial
If !Empty(mv_par05)
	cFiltro += mv_par05
EndIf

//-- Centro de Custo
If !Empty(mv_par06)
	If nOrdem == 5 .Or. nOrdem == 6  
		If At("RA_CC",Upper(mv_par06)) > 0
			cFiltro += Iif(!Empty(cFiltro)," AND ","")
    			cFiltro += "CCUSTO" + Substr(mv_par06,6,Len(AllTrim(mv_par06))-5)
    		EndIf
        Else
		cFiltro += Iif(!Empty(cFiltro)," AND ","")
		cFiltro += mv_par06
	EndIf
EndIf

//-- Departamento
If !Empty(mv_par07)
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro += mv_par07
EndIf

//=== Matricula   
If !Empty(mv_par08)
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro	+= mv_par08
EndIf

//=== Nome   
If !Empty(mv_par09)
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro += mv_par09
EndIf

If !Empty(cFiltro)
	cFiltroC	+= Iif(!Empty(cFiltroC)," AND "+cFiltro,cFiltro)
	cFiltroD	+= Iif(!Empty(cFiltroD)," AND "+cFiltro,cFiltro)
	cFiltro		:= Iif(!Empty(cFiltro ),cFiltro,"")
EndIf

SRA->( dbCloseArea() ) //Fecha o SRA para uso da Query
cFilPd	:= Iif(xFilial("SRV") == "  ", "%'  '%","%'"+xFilial("SRV")+"'%")
If nAnaSin == 1 	//Analitico
	If nOrdem == 3 .Or. nOrdem == 5 .Or. nOrdem == 7 .Or. nOrdem == 9 .Or. nOrdem == 13
		cTitulo += " + " + OemToAnsi(STR0002)	//Matrícula
	ElseIf nOrdem == 4 .Or. nOrdem == 6 .Or. nOrdem == 8 .Or. nOrdem == 10
		cTitulo += " + " + OemToAnsi(STR0003)	//Nome
	EndIf
	
	Sx2ChkModo( "CTT", NIL, .F., @cMod1, NIL )
	If cMod1 == "E" 
		cJoin		:= "% INNER JOIN " + RetSqlName("CTT") + " CTT ON SRA.RA_FILIAL = CTT.CTT_FILIAL	AND SRA.RA_CC = CTT.CTT_CUSTO %"
	Else
		cJoin		:= "% INNER JOIN " + RetSqlName("CTT") + " CTT ON SRA.RA_CC = CTT.CTT_CUSTO %"		
	EndIf

	If nOrdem == 1 .Or. nOrdem == 2
		cCpoAdic	:= "% , CTT.CTT_DESC01 %" 
		cNotDel		:= "% AND CTT.D_E_L_E_T_= ' ' %"
		BEGIN REPORT QUERY oSectFunc
	ElseIf nOrdem == 3 .Or. nOrdem == 4
		cCpoAdic	:= "% , CTT.CTT_FILIAL, CTT.CTT_CUSTO, CTT.CTT_DESC01 %"
		cNotDel		:= "% AND CTT.D_E_L_E_T_= ' ' %"
		BEGIN REPORT QUERY oSectCttc
	ElseIf nOrdem == 5 .Or. nOrdem == 6
		cCpoAdic	:= "% , CTT.CTT_FILIAL, CTT.CTT_CUSTO, CTT.CTT_DESC01 %"  
		If cMod1 == "E"  
			cJoinC		:= "% INNER JOIN " + RetSqlName("CTT") + " CTT ON SRC.RC_FILIAL = CTT.CTT_FILIAL	AND SRC.RC_CC = CTT.CTT_CUSTO %"
			cJoinD 		:= "% INNER JOIN " + RetSqlName("CTT") + " CTT ON SRD.RD_FILIAL = CTT.CTT_FILIAL	AND SRD.RD_CC = CTT.CTT_CUSTO %"
		Else
			cJoinC		:= "% INNER JOIN " + RetSqlName("CTT") + " CTT ON SRC.RC_CC = CTT.CTT_CUSTO %"
			cJoinD 		:= "% INNER JOIN " + RetSqlName("CTT") + " CTT ON SRD.RD_CC = CTT.CTT_CUSTO %"		
		EndIf
		cJoin 		:= "%%"
		cNotDel		:= "% AND CTT.D_E_L_E_T_= ' ' %"
		BEGIN REPORT QUERY oSectCttc
	ElseIf nOrdem == 7 .Or. nOrdem == 8
		cCpoAdic	:= "% , SQB.QB_FILIAL, SQB.QB_DEPTO, CTT.CTT_DESC01 %"
		cNotDel		:= "% AND CTT.D_E_L_E_T_= ' ' %"
		BEGIN REPORT QUERY oSectDept
	ElseIf nOrdem == 9 .Or. nOrdem == 10
		cCpoAdic	:= "% , CTT.CTT_FILIAL, CTT.CTT_CUSTO, CTT.CTT_DESC01 "
		cCpoAdic	+= "  , SQB.QB_FILIAL, SQB.QB_DEPTO %"
		If cMod1 == "E"
			cJoin		:= "% INNER JOIN " + RetSqlName("CTT") + " CTT ON SRC.RC_FILIAL = CTT.CTT_FILIAL AND SRC.RC_CC = CTT.CTT_CUSTO %"
		Else
			cJoin		:= "% INNER JOIN " + RetSqlName("CTT") + " CTT ON SRC.RC_CC = CTT.CTT_CUSTO %"
		EndIf
		cNotDel		:= "% AND CTT.D_E_L_E_T_= ' ' %"
		BEGIN REPORT QUERY oSectCttc
	ElseIf nOrdem == 11 .Or. nOrdem == 12
		cCpoAdic	:= "% , RGC.RGC_FILIAL, RGC.RGC_KEYLOC, RGC.RGC_DESLOC, CTT.CTT_DESC01 %"
		cNotDel		:= "% AND CTT.D_E_L_E_T_= ' ' %"
		BEGIN REPORT QUERY oSectLocp         
	ElseIf nOrdem == 13
		cCpoAdic	:= "% , SRA.RA_ITEM ITEM, SRA.RA_CLVL CLVL, CTT.CTT_FILIAL, CTT.CTT_CUSTO, CTT.CTT_DESC01, CTD.CTD_FILIAL, CTD.CTD_ITEM, CTD.CTD_DESC01, CTH.CTH_FILIAL, CTH.CTH_CLVL, CTH.CTH_DESC01 %"  
		If cMod1 == "E"  
			cJoinC	:= "% INNER JOIN " + RetSqlName("CTT") + " CTT ON SRC.RC_FILIAL = CTT.CTT_FILIAL AND SRC.RC_CC = CTT.CTT_CUSTO "
			cJoinC	+= "  INNER JOIN " + RetSqlName("CTD") + " CTD ON SRC.RC_FILIAL = CTD.CTD_FILIAL AND SRC.RC_ITEM = CTD.CTD_ITEM "
			cJoinC	+= "  INNER JOIN " + RetSqlName("CTH") + " CTH ON SRC.RC_FILIAL = CTH.CTH_FILIAL AND SRC.RC_CLVL = CTH.CTH_CLVL %"
			
			cJoinD 	:= "% INNER JOIN " + RetSqlName("CTT") + " CTT ON SRD.RD_FILIAL = CTT.CTT_FILIAL AND SRD.RD_CC = CTT.CTT_CUSTO "
			cJoinD	+= "  INNER JOIN " + RetSqlName("CTD") + " CTD ON SRD.RD_FILIAL = CTD.CTD_FILIAL AND SRD.RD_ITEM = CTD.CTD_ITEM "
			cJoinD	+= "  INNER JOIN " + RetSqlName("CTH") + " CTH ON SRD.RD_FILIAL = CTH.CTH_FILIAL AND SRD.RD_CLVL = CTH.CTH_CLVL %"
		Else
			cJoinC	:= "% INNER JOIN " + RetSqlName("CTT") + " CTT ON SRC.RC_CC = CTT.CTT_CUSTO "
			cJoinC	+= "  INNER JOIN " + RetSqlName("CTD") + " CTD ON SRC.RC_CC = CTD.CTD_ITEM  "
			cJoinC	+= "  INNER JOIN " + RetSqlName("CTH") + " CTH ON SRC.RC_CC = CTH.CTH_CLVL %"
			cJoinD	:= "% INNER JOIN " + RetSqlName("CTT") + " CTT ON SRD.RD_CC = CTT.CTT_CUSTO "
			cJoinD	+= "  INNER JOIN " + RetSqlName("CTD") + " CTD ON SRD.RD_CC = CTD.CTD_ITEM "
			cJoinD	+= "  INNER JOIN " + RetSqlName("CTH") + " CTH ON SRD.RD_CC = CTH.CTH_CLVL %"
		EndIf
		cJoin 		:= "%%"
		cNotDel		:= "% AND CTT.D_E_L_E_T_= ' ' %"
		BEGIN REPORT QUERY oSectCttc
	EndIf
	cJoinC		:= Iif(Empty(cJoinC),cJoin,cJoinC)
	cJoinD		:= Iif(Empty(cJoinD),cJoin,cJoinD) 
	cJoinD		:= strTran(cJoinD, "SRC", "SRD")
	cJoinD		:= strTran(cJoinD, "RC_", "RD_")
	cJoinC		:= Iif(Empty(cOrgJoin),cJoinC,Left(AllTrim(cJoinC),Len(AllTrim(cJoinC))-1)+cOrgJoin+"%")
	cJoinD		:= Iif(Empty(cOrgJoin),cJoinD,Left(AllTrim(cJoinD),Len(AllTrim(cJoinD))-1)+cOrgJoin+"%")
	cFiltroC	:= Iif(Empty(cFiltroC),"%%","% AND "+cFiltroC+"%")
	cFiltroD	:= Iif(Empty(cFiltroD),"%%","% AND "+cFiltroD+"%")
	cFiltro		:= Iif(Empty(cFiltro ),"%%","% AND "+cFiltro +"%")

	
	BeginSql alias cAliasFun

		SELECT	SRA.RA_FILIAL,  SRA.RA_MAT,           SRA.RA_CC,              SRA.RA_NOME,            
				SRA.RA_DEPTO,   SRA.RA_HRSMES,        SRA.RA_SALARIO,         SRA.RA_SITFOLH,  
				SRA.RA_CATFUNC,
				SRA.RA_PERCADT, SRA.RA_ADMISSA, 	  SRA.RA_DEPIR,
				SRA.RA_DEPSF  , SRA.RA_CIC, 		  SRA.RA_RG, 
				SRC.RC_FILIAL FILIAL,   			  SRC.RC_CC CCUSTO,	       
				SQB.QB_DESCRIC
				%exp:cCpoAdic%
		FROM %table:SRA% SRA    
		INNER JOIN  %table:SRC% SRC 
		ON 	    SRA.RA_FILIAL = SRC.RC_FILIAL	AND
				SRA.RA_MAT    = SRC.RC_MAT	   
		INNER JOIN %table:SQB% SQB 
		ON 		SRA.RA_DEPTO = SQB.QB_DEPTO  
		%exp:cJoinC%
		WHERE	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND
		   		SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND
		   		SRC.RC_PROCES  =   %exp:Upper(cProcesso)%  AND
		   		SRC.RC_PERIODO =   %exp:Upper(cPeriodo)%   AND  
		   		SRC.RC_ROTEIR  =   %exp:Upper(cRoteiro)%   AND
		   		SRC.RC_SEMANA  =   %exp:Upper(cPagamento)% AND
				SRA.%notDel% %exp:cFiltroC% AND SRC.%notDel% %exp:cNotDel% AND SQB.%notDel%  
		UNION
		
		(SELECT SRA.RA_FILIAL,  SRA.RA_MAT,           SRA.RA_CC,              SRA.RA_NOME,            
				SRA.RA_DEPTO,   SRA.RA_HRSMES,        SRA.RA_SALARIO,         SRA.RA_SITFOLH,  
				SRA.RA_CATFUNC,
				SRA.RA_PERCADT, SRA.RA_ADMISSA, 		  SRA.RA_DEPIR,
				SRA.RA_DEPSF  , SRA.RA_CIC, 		  	  SRA.RA_RG, 
				SRD.RD_FILIAL FILIAL,   			  SRD.RD_CC CCUSTO,	       
				SQB.QB_DESCRIC 
				%exp:cCpoAdic%
		FROM %table:SRA% SRA    
		INNER JOIN  %table:SRD% SRD 
		ON 	    SRA.RA_FILIAL = SRD.RD_FILIAL	AND
				SRA.RA_MAT    = SRD.RD_MAT
		INNER JOIN %table:SQB% SQB 
		ON 		SRA.RA_DEPTO = SQB.QB_DEPTO  
		%exp:cJoinD%
		WHERE	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND
		   		SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND
		   		SRD.RD_PROCES  =   %exp:Upper(cProcesso)%  AND
		   		SRD.RD_PERIODO =   %exp:Upper(cPeriodo)%   AND  
		   		SRD.RD_ROTEIR  =   %exp:Upper(cRoteiro)%   AND
		   		SRD.RD_SEMANA  =   %exp:Upper(cPagamento)% AND
				SRA.%notDel% %exp:cFiltroD% AND SRD.%notDel% %exp:cNotDel% AND SQB.%notDel% )
		ORDER BY %exp:cOrdemFun%
		 
	EndSql   

	
			
	If nOrdem == 1 .Or. nOrdem == 2
		END REPORT QUERY oSectFunc
	ElseIf nOrdem == 3 .Or. nOrdem == 4 .Or. nOrdem == 5 .Or. nOrdem == 6 .Or. nOrdem == 9 .Or. nOrdem == 10  .Or. nOrdem == 13
		END REPORT QUERY oSectCttc
	ElseIf nOrdem == 7 .Or. nOrdem == 8
		END REPORT QUERY oSectDept  
	ElseIf nOrdem == 11 .Or. nOrdem == 12
		END REPORT QUERY oSectLocp
	EndIf

	BEGIN REPORT QUERY oSectLanc


	BeginSql alias cAliasQry

		SELECT	SRA.RA_FILIAL,          SRA.RA_MAT,           SRA.RA_CC,              SRA.RA_NOME,            
				SRA.RA_DEPTO,           SRA.RA_HRSMES,        SRA.RA_SALARIO,         SRA.RA_SITFOLH,  
				SRA.RA_CATFUNC,
				SRA.RA_PERCADT,         			
				SRC.RC_FILIAL FILIAL,   SRC.RC_MAT MAT,       SRC.RC_CC CCUSTO,       SRC.RC_PD PD,   
				SRC.RC_TIPO1 TIPO1,     SRC.RC_QTDSEM QTDSEM, SRC.RC_HORINFO HORINFO, SRC.RC_HORAS HORAS, 
				SRC.RC_VALINFO VALINFO, SRC.RC_VALOR VALOR,   SRC.RC_VNAOAPL VNAOAPL, SRC.RC_DATA DATPGT, 
				SRC.RC_DTREF DTREF,     SRC.RC_SEMANA SEMANA, SRC.RC_PARCELA PARCELA, SRC.RC_TIPO2 TIPO2, 
				SRC.RC_SEQ SEQ,         SRC.RC_PROCES PROCES, SRC.RC_PERIODO PERIODO, SRC.RC_POSTO POSTO, 
				SRC.RC_NUMID NUMID,     SRC.RC_ROTEIR ROTEIR, SRV.RV_TIPOCOD,         SRV.RV_DESC, SRV.RV_IMPRIPD
				%exp:cCpoAdic%
		FROM %table:SRA% SRA    INNER JOIN      %table:SRC% SRC 
		ON 	    SRA.RA_FILIAL = SRC.RC_FILIAL	AND
				SRA.RA_MAT    = SRC.RC_MAT	
		INNER JOIN 	%table:SRV% SRV
		ON		SRV.RV_FILIAL = %exp:cFilPd%	AND
				SRV.RV_COD    = SRC.RC_PD	   
		INNER JOIN %table:SQB% SQB 
		ON 		SRA.RA_DEPTO = SQB.QB_DEPTO              
		 %exp:cJoinC%
		WHERE	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND
		   		SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND
		   		SRC.RC_PROCES  =   %exp:Upper(cProcesso)%  AND
		   		SRC.RC_PERIODO =   %exp:Upper(cPeriodo)%   AND  
		   		SRC.RC_ROTEIR  =   %exp:Upper(cRoteiro)%   AND
		   		SRC.RC_SEMANA  =   %exp:Upper(cPagamento)% AND
				SRA.%notDel% %exp:cFiltroC% AND SRV.%notDel% AND SRC.%notDel% AND SQB.%notDel%
		UNION

		(SELECT SRA.RA_FILIAL,          SRA.RA_MAT,           SRA.RA_CC,              SRA.RA_NOME,
				SRA.RA_DEPTO,           SRA.RA_HRSMES,        SRA.RA_SALARIO,         SRA.RA_SITFOLH,
				SRA.RA_CATFUNC,
				SRA.RA_PERCADT,         
				SRD.RD_FILIAL FILIAL,   SRD.RD_MAT MAT,       SRD.RD_CC CCUSTO,       SRD.RD_PD PD,         
				SRD.RD_TIPO1 TIPO1,     SRD.RD_QTDSEM QTDSEM, SRD.RD_HORINFO HORINFO, SRD.RD_HORAS HORAS,   
				SRD.RD_VALINFO VALINFO, SRD.RD_VALOR VALOR,   SRD.RD_VNAOAPL VNAOAPL, SRD.RD_DATPGT DATPGT, 
				SRD.RD_DTREF DTREF,     SRD.RD_SEMANA SEMANA, 0 PARCELA,              SRD.RD_TIPO2 TIPO2,   
				SRD.RD_SEQ SEQ,         SRD.RD_PROCES PROCES, SRD.RD_PERIODO PERIODO, SRD.RD_POSTO POSTO,   
				SRD.RD_NUMID NUMID,     SRD.RD_ROTEIR ROTEIR, SRV.RV_TIPOCOD,         SRV.RV_DESC, SRV.RV_IMPRIPD 
				%exp:cCpoAdic%
		FROM %table:SRA% SRA    INNER JOIN      %table:SRD% SRD 
		ON 	    SRA.RA_FILIAL = SRD.RD_FILIAL	AND
				SRA.RA_MAT    = SRD.RD_MAT	
		INNER JOIN 	%table:SRV% SRV
		ON		SRV.RV_FILIAL = %exp:cFilPd%	AND
				SRV.RV_COD    = SRD.RD_PD	   
		INNER JOIN %table:SQB% SQB 
		ON 		SRA.RA_DEPTO = SQB.QB_DEPTO              
		 %exp:cJoinD%
		WHERE	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND
		   		SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND
		   		SRD.RD_PROCES  =   %exp:Upper(cProcesso)%  AND
		   		SRD.RD_PERIODO =   %exp:Upper(cPeriodo)%   AND  
		   		SRD.RD_ROTEIR  =   %exp:Upper(cRoteiro)%   AND
		   		SRD.RD_SEMANA  =   %exp:Upper(cPagamento)% AND
				SRA.%notDel% %exp:cFiltroD% AND SRV.%notDel% AND SRD.%notDel% %exp:cNotDel% AND SQB.%notDel%  )
		ORDER BY %exp:cOrdemLan%                                                    					
	 
	ENDSQL   
	
	
	END REPORT QUERY oSectLanc

	If nOrdem == 1 .Or. nOrdem == 2
		//-- Matrícula x Lançamentos
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->MAT == cParam},{||(cAliasFun)->RA_FILIAL+(cAliasFun)->RA_MAT})
	ElseIf nOrdem == 3 .Or. nOrdem == 4 
		If cMod1 == "E" 
			//-- C.Custo x Matrícula
			oSectFunc:SetParentFilter({|cParam|(cAliasFun)->RA_FILIAL+(cAliasFun)->RA_CC==cParam},{||(cAliasQry)->CTT_FILIAL+(cAliasQry)->CTT_CUSTO})
		Else
			//-- C.Custo x Matrícula
			oSectFunc:SetParentFilter({|cParam|(cAliasFun)->RA_CC==cParam},{||(cAliasQry)->CTT_CUSTO})
		EndIf                                                                                         
		//-- Matrícula x Lançamentos
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->MAT == cParam},{||(cAliasFun)->RA_FILIAL+(cAliasFun)->RA_MAT})	
	ElseIf nOrdem == 5 .Or. nOrdem == 6
		If cMod1 == "E" 
			//-- C.Custo x Matrícula
			oSectFunc:SetParentFilter({|cParam|(cAliasFun)->FILIAL+(cAliasFun)->CCUSTO==cParam},{||(cAliasQry)->CTT_FILIAL+(cAliasQry)->CTT_CUSTO})
		Else
			//-- C.Custo x Matrícula
			oSectFunc:SetParentFilter({|cParam|(cAliasFun)->CCUSTO==cParam},{||(cAliasQry)->CTT_CUSTO})
		EndIf                                                                                          
		//-- Matrícula x Lançamentos
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->MAT == cParam},{||(cAliasFun)->RA_FILIAL+(cAliasFun)->RA_MAT})		
	ElseIf nOrdem == 7 .Or. nOrdem == 8
		//-- Depto x Matrícula
		oSectFunc:SetParentFilter({|cParam|(cAliasFun)->RA_DEPTO==cParam},{||(cAliasQry)->QB_DEPTO})
		//-- Matrícula x Lançamentos
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->MAT==cParam},{||(cAliasFun)->RA_FILIAL+(cAliasFun)->RA_MAT})
	ElseIf nOrdem == 9 .Or. nOrdem == 10  
		oSectDept:SetParentQuery()
		oSectFunc:SetParentQuery()
		If cMod1 == "E" 
			//-- C.Custo x Depto  
			oSectDept:SetParentFilter({|cParam|(cAliasFun)->FILIAL+(cAliasFun)->CCUSTO==cParam},{||(cAliasFun)->CTT_FILIAL+(cAliasFun)->CTT_CUSTO})
			//-- Depto x Matrícula
			oSectFunc:SetParentFilter({|cParam|(cAliasFun)->FILIAL+(cAliasFun)->RA_DEPTO==cParam},{||(cAliasFun)->CTT_FILIAL+(cAliasFun)->QB_DEPTO})
		Else
			//-- C.Custo x Depto  
			oSectDept:SetParentFilter({|cParam|(cAliasFun)->CCUSTO==cParam},{||(cAliasFun)->CTT_CUSTO})
			//-- Depto x Matrícula
			oSectFunc:SetParentFilter({|cParam|(cAliasFun)->RA_DEPTO==cParam},{||(cAliasFun)->QB_DEPTO})		
		EndIf
		//-- Matrícula x Lançamentos
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->MAT == cParam},{||(cAliasFun)->RA_FILIAL+(cAliasFun)->RA_MAT})
	ElseIf nOrdem == 11 .Or. nOrdem == 12
		oSectFunc:SetParentQuery()
		//-- Loc.Pago x Matrícula
		oSectFunc:SetParentFilter({|cParam|(cAliasFun)->RA_KEYLOC==cParam},{||(cAliasQry)->RGC_KEYLOC})
		//-- Matrícula x Lançamentos
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->MAT==cParam},{||(cAliasFun)->RA_FILIAL+(cAliasFun)->RA_MAT})
	ElseIf nOrdem == 13
		oSectFunc:SetParentQuery()
		If cMod1 == "E" 
			//-- C.Custo x Item contábil X Classe de Valor
			oSectFunc:SetParentFilter({|cParam|(cAliasFun)->FILIAL+(cAliasFun)->CCUSTO+(cAliasFun)->ITEM+(cAliasFun)->CLVL==cParam},{||(cAliasQry)->CTT_FILIAL+(cAliasQry)->CTT_CUSTO+(cAliasQry)->CTD_ITEM+(cAliasQry)->CTH_CLVL})
		Else
			//-- C.Custo x Item contábil X Classe de Valor
			oSectFunc:SetParentFilter({|cParam|(cAliasFun)->CCUSTO+(cAliasFun)->ITEM+(cAliasFun)->CLVL==cParam},{||(cAliasQry)->CTT_CUSTO+(cAliasQry)->CTD_ITEM+(cAliasQry)->CTH_CLVL})   		
		EndIf                                                                                          
		//-- Matrícula x Lançamentos
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->MAT == cParam},{||(cAliasFun)->RA_FILIAL+(cAliasFun)->RA_MAT})			
	EndIf
	dbSelectArea( cAliasFun )
	If cPaisLoc <> "ARG"
		If !Empty((cAliasFun)->RA_DTREC)
			oSectFunc:Cell("RA_FECREI" ):Disable()
			oSectFunc:Cell("RA_ADMISSA"):Disable()
		ElseIf !Empty((cAliasFun)->RA_FECREI)
			oSectFunc:Cell("RA_DTREC"  ):Disable()
			oSectFunc:Cell("RA_ADMISSA"):Disable()
		Else
			oSectFunc:Cell("RA_DTREC"  ):Disable()
			oSectFunc:Cell("RA_FECREI" ):Disable()
		EndIf		
	EndIf	
Else	//Sintetico                

	cCpoDelim	:= "%RA_FILIAL"
	cCpoDelimC	:= Iif(!Empty(cCCpoQuebra),							;
						cCpoDelim+","+AllTrim(cCCpoQuebra)+"%",		;
						Iif(!Empty(cCpoQuebra ),					;
							cCpoDelim+","+AllTrim(cCpoQuebra)+"%",	;
							cCpoDelim+"%"							;
							)										;
						)
						
	cCpoDelimD	:= Iif(!Empty(cDCpoQuebra),							;
						cCpoDelim+","+AllTrim(cDCpoQuebra)+"%",		;
						Iif(!Empty(cCpoQuebra ),					;
							cCpoDelim+","+AllTrim(cCpoQuebra)+"%",	;
							cCpoDelim+"%"							;
							)										;
						)
						
	cCpoDelim	+= Iif(!Empty(cCpoQuebra ),","+AllTrim(cCpoQuebra)+"%","%")
	cCpoView	+= "%"
	cCpoAls		+= "%"
	
	cFiltro		:= Iif(Empty(cFiltro ),"%%","% AND "+cFiltro +"%") 
	cCpoAlsC	:= Iif(Empty(cCpoAlsC),cCpoAls,cCpoAlsC+"%")
	cCpoAlsD	:= Iif(Empty(cCpoAlsD),cCpoAls,cCpoAlsD+"%")

	cJoinC		:= "% AND SRA.RA_MAT = SRC.RC_MAT "                           
	cJoinD		:= "% AND SRA.RA_MAT = SRD.RD_MAT "
	cJoinC		:= Iif(Empty(cOrgJoin),	cJoinC+"%",cJoinC+cOrgJoin+"%")
	cJoinD		:= Iif(Empty(cOrgJoin),cJoinD+"%",cJoinD+cOrgJoin+"%")
	
	Sx2ChkModo( "CTT", NIL, .F., @cMod1, NIL )

	If nOrdem == 1 .Or. nOrdem == 2
		cJoinView	:= "%%"
		cCpoAdView	:= "%%"
		cExtraC		:= "%%"                
		cExtraD		:= "%%"
		cGroupEC	:= "%%"               
		cGroupED	:= "%%"  
		BEGIN REPORT QUERY oSectFunc
	ElseIf nOrdem == 3 .Or. nOrdem == 4
		cExtraC		:= "% , SRA.RA_CC RCCC %"                
		cExtraD		:= "% , SRA.RA_CC RCCC %"
		cGroupEC	:= "% , RA_CC %"                
		cGroupED	:= "% , RA_CC %"                
		cJoinView	:= "% INNER JOIN " + RetSqlName("CTT") + " CTTA ON CTTA.CTT_CUSTO = tView.RACC %"
		cCpoAdView	:= "% CTTA.CTT_DESC01, %"  
		BEGIN REPORT QUERY oSectCttc
	ElseIf nOrdem == 5 .Or. nOrdem == 6                      
		cExtraC		:= "% , SRC.RC_CC RCCC %"                
		cExtraD		:= "% , SRD.RD_CC RCCC %"  
		cGroupEC	:= "% , RC_CC %"                
		cGroupED	:= "% , RD_CC %"                  
		If cMod1 == "E"
			cJoinView	:= "% INNER JOIN " + RetSqlName("CTT") + " CTTA ON CTTA.CTT_CUSTO = tView.RCDCC AND CTTA.CTT_FILIAL = tView.RAFILIAL %"		
		Else		
			cJoinView	:= "% INNER JOIN " + RetSqlName("CTT") + " CTTA ON CTTA.CTT_CUSTO = tView.RCDCC %"
		Endif
		cCpoAdView	:= "% CTTA.CTT_DESC01, tView.RCDCC, %"  
		BEGIN REPORT QUERY oSectCttc
	ElseIf nOrdem == 7 .Or. nOrdem == 8
		cJoinView	:= "% INNER JOIN " + RetSqlName("SQB") + " SQBA ON SQBA.QB_DEPTO = tView.RADEPTO %"
		cCpoAdView	:= "% SQBA.QB_DESCRIC, %"
		cExtraC		:= "%%"                
		cExtraD		:= "%%"
		cGroupEC	:= "%%"               
		cGroupED	:= "%%"   
		BEGIN REPORT QUERY oSectDept 
	ElseIf nOrdem == 9 .Or. nOrdem == 10
		cExtraC		:= "% , SRC.RC_CC RCCC %"                
		cExtraD		:= "% , SRD.RD_CC RCCC %"       
		cGroupEC	:= "% , RC_CC %"                
		cGroupED	:= "% , RD_CC %"             
		cJoinView	:= "% INNER JOIN " + RetSqlName("CTT") + " CTTA ON CTTA.CTT_CUSTO = tView.RCCC "
		cJoinView	+= "  INNER JOIN " + RetSqlName("SQB") + " SQBA ON SQBA.QB_DEPTO = tView.RADEPTO %"
		cCpoAdView	:= "% CTTA.CTT_DESC01, SQBA.QB_DESCRIC, RCCC RC_CC,%"  
		BEGIN REPORT QUERY oSectCttc 
	ElseIf nOrdem == 11 .Or. nOrdem == 12
		cJoinView	:= "% INNER JOIN " + RetSqlName("RGC") + " RGC ON RGC.RGC_KEYLOC = tView.RAKEYLOC %"
		cCpoAdView	:= "% RGC.RGC_DESLOC, %" 
		cExtraC		:= "%%"                
		cExtraD		:= "%%"
		cGroupEC	:= "%%"               
		cGroupED	:= "%%"  
		BEGIN REPORT QUERY oSectLocp
	ElseIf nOrdem == 13
		cExtraC		:= "% , SRC.RC_CC RCCC, SRC.RC_ITEM RCITEM, SRC.RC_CLVL RCCLVL %"                
		cExtraD		:= "% , SRD.RD_CC RCCC, SRD.RD_ITEM RCITEM, SRD.RD_ITEM RCCLVL %"       
		cGroupEC	:= "% , RC_CC, RC_ITEM, RC_CLVL %"                
		cGroupED	:= "% , RD_CC, RD_ITEM, RD_CLVL %" 
		If cMod1 == "E"
			cJoinView	:= "% INNER JOIN " + RetSqlName("CTT") + " CTTA ON CTTA.CTT_CUSTO = tView.RCDCC  AND tView.RAFILIAL = CTTA.CTT_FILIAL "
			cJoinView	+= "  INNER JOIN " + RetSqlName("CTD") + " CTDA ON CTDA.CTD_ITEM = tView.RCDITEM AND tView.RAFILIAL = CTDA.CTD_FILIAL "
			cJoinView	+= "  INNER JOIN " + RetSqlName("CTH") + " CTHA ON CTHA.CTH_CLVL = tView.RCDCLVL AND tView.RAFILIAL = CTHA.CTH_FILIAL %"
		Else
			cJoinView	:= "% INNER JOIN " + RetSqlName("CTT") + " CTTA ON CTTA.CTT_CUSTO = tView.RCDCC   "
			cJoinView	+= "  INNER JOIN " + RetSqlName("CTD") + " CTDA ON CTDA.CTD_ITEM = tView.RCDITEM  "
			cJoinView	+= "  INNER JOIN " + RetSqlName("CTH") + " CTHA ON CTHA.CTH_CLVL = tView.RCDCLVL %"		
		Endif            
		cCpoAdView	:= "% CTTA.CTT_DESC01, CTDA.CTD_DESC01, CTHA.CTH_DESC01, tView.RCDCC, tView.RCDITEM, tView.RCDCLVL, %" 
		BEGIN REPORT QUERY oSectCttc 	
	EndIf
    
	BeginSql alias cAliasQry
	
		SELECT	tView.SALARIO, tView.PD,        tView.HORAS,  tView.VALOR,     tView.PROCES, 
				tView.PERIODO, tView.ROTEIR,    tView.FILIAL, SRVA.RV_TIPOCOD, %exp:cCpoAdView%
				SRVA.RV_DESC,  tView.%exp:cCpoView%             
		FROM
		(
			SELECT 	SUM(SRA.RA_SALARIO) SALARIO, SRC.RC_PD PD,         SUM(SRC.RC_HORAS) HORAS, 
					SUM(SRC.RC_VALOR) VALOR,     SRC.RC_PROCES PROCES, SRC.RC_PERIODO PERIODO,  
					SRC.RC_ROTEIR ROTEIR,        SRC.RC_FILIAL FILIAL	%exp:cExtraC%, 
					SRA.%exp:cCpoAlsC%
			FROM  %table:SRA% SRA	
			INNER JOIN %table:SRC% SRC 
			ON 		SRA.RA_FILIAL = SRC.RC_FILIAL %exp:cJoinC%
			WHERE 	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND 
					SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND 
					SRC.RC_PROCES  =   %exp:Upper(cProcesso)%  AND 
					SRC.RC_PERIODO =   %exp:Upper(cPeriodo)%   AND 
					SRC.RC_ROTEIR  =   %exp:Upper(cRoteiro)%   AND 
					SRC.RC_SEMANA =    %exp:Upper(cPagamento)% AND 
					SRA.%notDel% %exp:Upper(cFiltro)% AND SRC.%notDel% 
			GROUP BY RC_PROCES, RC_PERIODO, RC_ROTEIR, %exp:cCpoDelimC%, RC_PD, RC_FILIAL %exp:cGroupEC%
			
			UNION
			
			(SELECT SUM(SRA.RA_SALARIO) SALARIO, SRD.RD_PD PD,         SUM(SRD.RD_HORAS) HORAS, 
					SUM(SRD.RD_VALOR) VALOR,     SRD.RD_PROCES PROCES, SRD.RD_PERIODO PERIODO,  
					SRD.RD_ROTEIR ROTEIR,        SRD.RD_FILIAL FILIAL	%exp:cExtraD%,
					SRA.%exp:cCpoAlsD%
			FROM  %table:SRA% SRA	
			INNER JOIN %table:SRD% SRD 
			ON 		SRA.RA_FILIAL = SRD.RD_FILIAL %exp:cJoinD%
			WHERE 	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND 
					SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND 
					SRD.RD_PROCES  =   %exp:Upper(cProcesso)%  AND 
					SRD.RD_PERIODO =   %exp:Upper(cPeriodo)%   AND 
					SRD.RD_ROTEIR  =   %exp:Upper(cRoteiro)%   AND 
					SRD.RD_SEMANA =    %exp:Upper(cPagamento)% AND 
					SRA.%notDel% %exp:Upper(cFiltro)% AND SRD.%notDel% 
			GROUP BY RD_PROCES, RD_PERIODO, RD_ROTEIR, %exp:cCpoDelimD%, RD_PD, RD_FILIAL %exp:cGroupED%)
		) tView
		INNER JOIN	%table:SRV% SRVA
		ON			SRVA.RV_COD = tView.PD %exp:cJoinView%

		ORDER BY %exp:cCpoDelim%, PD 
    EndSql
    
	If nOrdem == 1 .Or. nOrdem == 2
		END REPORT QUERY oSectFunc
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL == cParam},{||(cAliasQry)->RA_FILIAL})
	ElseIf nOrdem == 3 .Or. nOrdem == 4
		END REPORT QUERY oSectCttc
		oSectFunc:SetParentQuery()
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->RA_CC == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_CC})
	ElseIf nOrdem == 5 .Or. nOrdem == 6
		END REPORT QUERY oSectCttc
		oSectFunc:SetParentQuery()
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->RCDCC == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RCDCC})
	ElseIf nOrdem == 7 .Or. nOrdem == 8
		END REPORT QUERY oSectDept
		oSectFunc:SetParentQuery()
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->RA_DEPTO == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_DEPTO})
	ElseIf nOrdem == 9 .Or. nOrdem == 10
		END REPORT QUERY oSectCttc
		oSectDept:SetParentQuery()
		oSectFunc:SetParentQuery()
		//oSectFunc:SetParentFilter({|cParam|(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_CC == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_CC})
		oSectFunc:SetParentFilter({|cParam|(cAliasQry)->RA_FILIAL+(cAliasQry)->RC_CC == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RC_CC})
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->RA_DEPTO == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_DEPTO})
	ElseIf nOrdem == 11 .Or. nOrdem == 12
		END REPORT QUERY oSectLocp
		oSectFunc:SetParentQuery()
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->RA_KEYLOC == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_KEYLOC})
	Elseif nOrdem == 13
		END REPORT QUERY oSectCttc
		
		oSectCLVL:SetParentQuery()		
		oSectCLVL:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM+(cAliasQry)->RCDCLVL == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM+(cAliasQry)->RCDCLVL})
		
		oSectItem:SetParentQuery()
		oSectItem:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM})		
		
		oSectFunc:SetParentQuery()
		oSectFunc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM+(cAliasQry)->RCDCLVL == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM+(cAliasQry)->RCDCLVL})
		//oSectFunc:SetParentQuery()
		//oSectFunc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM})		

		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM+(cAliasQry)->RCDCLVL == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RCDCC+(cAliasQry)->RCDITEM+(cAliasQry)->RCDCLVL})
	EndIf
	cAliasFun	:= cAliasQry
	
	//Contagem de funcionarios
	fContFunc(cJoinC,cJoinD,cSitQuery,cCatQuery,cProcesso,cPeriodo,cRoteiro,cPagamento,cFiltro)
	          
EndIf

//-- Seleciona tabela de funcionarios  
dbSelectArea( "SM0" )     
dbSelectArea( cAliasQry )
(cAliasQry)->(DbGoTop())
                                 
oReport:SetMeter(LastRec())        
      
If (cAliasQry)->(Eof())
	oSectionh:Disable()
EndIf
oSectionh:SetLineCondition({||	If(cCodFilial != (cAliasQry)->RA_FILIAL,;
									fInfo(@aInfo, (cAliasQry)->RA_FILIAL),;
									NIL),;
								.T.	}	)
oReport:OnPageBreak({|| oSectionh:Init(), oSectionh:PrintLine(), oSectionh:Finish(), oReport:ThinLine() })

//-- Altera o titulo do relatorio
oReport:SetTitle(cTitulo)

If nOrdem == 1 .Or. nOrdem == 2
	oSectFunc:Print()
ElseIf nOrdem == 3 .Or. nOrdem == 4 .Or. nOrdem == 5 .Or. nOrdem == 6 
	If nAnaSin	== 1	//Analítico
		oSectCttc:Print()
	Else				//Sintético
		oSectFunc:Print()
	EndIf
ElseIf nOrdem == 7 .Or. nOrdem == 8  
	If nAnaSin	== 1	//Analítico
		oSectDept:Print()
	Else				//Sintético
		oSectFunc:Print()
	EndIf 
ElseIf nOrdem == 9 .Or. nOrdem == 10
	If nAnaSin	== 1	//Analítico
		oSectCttc:Print()     
	Else				//Sintético
		oSectDept:Print()
	EndIf
ElseIf nOrdem == 11 .Or. nOrdem == 12  
	If nAnaSin	== 1	//Analítico
		oSectLocp:Print()
	Else				//Sintético
		oSectFunc:Print()
	EndIf
ElseIf nOrdem == 13
	oReport:lFunctionBefore := .F.
	If lSint
		oSectItem:Hide()										
		oSectCLVL:Hide()										
		oSectFunc:Hide()										
		oSectLanc:Hide()										
	Endif
	oSectCttc:Print()
EndIf

If lDifLiq .AND. nAnaSin == 1	//Analítico    

	//IMPRIME AS DIFERENCAS DE LIQUIDOS
	f109ImpDifLiq(oReport)
	
	//FINALIZA O RELATORIO PARA IMPRESSAO DAS DIFERENCAS DE LIQUIDOS
	oReport:Finish() 
	oReport:aBreak := {}
	oReport:aCollection := {}
	oReport:aFunction := {}                                         
EndIf


//imprime total de funcionarios gerados.
f109ImprQFun(oReport)

oReport:aBreak := {}
oReport:aCollection := {}
oReport:aFunction := {}  
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GP109RAjustaSx1³ Autor ³ Tania Bronzeri   ³ Data ³08/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta SX1                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Folha Mexico                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GP109RAjustaSx1()

Local aRegs		:= {}
Local aHelp		:= {}
Local aHelpE	:= {}
Local aHelpI	:= {}   
Local cHelp		:= ""


aHelp := {	"Informe o Processo que deseja ",;
			"considerar para impressão do ",;
			"relatório." }
aHelpE:= {	"Informe el Proceso que desea considerar ",;
			"para impresion del informe." }
aHelpI:= {	"Enter the Process to be considered for ",;
			"printing the report." }
cHelp := ".RHPROCES."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues Pergunta Espanhol Pergunta Ingles Variavel  Tipo  Tamanho Decimal Presel GSC   Valid                   Var01      Def01  DefSPA1  DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05  DefSpa5 DefEng5 Cnt05 XF3   GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp       ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"01" ,"Processo ?"      ,"¿Proceso ?"     ,"Process?"     ,"MV_CH1" ,"C"  ,5      ,0     ,0     ,"G"  ,"Gpr040Valid(mv_par01)","MV_PAR01",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"RCJ",""    ,"S"  ,""      ,""       ,""      ,cHelp})


aHelp := {	"Informe o Roteiro de Cálculo que ",;
			"deseja considerar para impressão do ",;
			"relatório." }
aHelpE:= {	"Informe el procedimiento de calculo ",;
			"que desea considerar para impresion ",;
			"del informe." }
aHelpI:= {	"Enter the Roteiro to be considered ",;
			"for printing the report." }
cHelp := ".RHROTEIR."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues     Pergunta Espanhol  Pergunta Ingles Variavel Tipo Tamanho Decimal Presel GSC   Valid             Var01      Def01  DefSPA1  DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05  DefSpa5 DefEng5 Cnt05 XF3   GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"02" ,"Roteiro de Cálculo ?","¿Procedimiento ?","Roteiro?"     ,"MV_CH2","C" ,3      ,0     ,0     ,"G"  ,"Gpr040Roteiro()","MV_PAR02",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"SRY",""    ,"S"  ,""      ,""       ,""      ,cHelp})


aHelp := {	"Informe o Período que deseja ",;
			"considerar para impressão do ",;
			"relatório, no formato AAAAMM." }
aHelpE:= {	"Informe el periodo, en formato ",;
			"AAAAMM, para impresion del informe." }
aHelpI:= {	"Enter the Period to be considered for ",;
			"printing the report, in the format ",;
			"AAAAMM." }
cHelp := ".RHPERPAG."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues Pergunta Espanhol Pergunta Ingles Variavel  Tipo  Tamanho Decimal Presel GSC   Valid                                         Var01      Def01  DefSPA1  DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05  DefSpa5 DefEng5 Cnt05 XF3   GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"03" ,"Período ?"       ,"¿Periodo ?"     ,"Period?"      ,"MV_CH3" ,"C"  ,6      ,0     ,0     ,"G"  ,"Gpr040Valid(mv_par01 + mv_par02 + mv_par03)","MV_PAR03",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"RCH",""    ,"S"  ,""      ,""       ,""      ,cHelp})


aHelp := {	"Informe o Número do Pagamento que ",;
			"deseja considerar para impressão do ",;
			"relatório." }
aHelpE:= {	"Informe el numero de pago que desea ",;
			"considerar para impresion del informe." }
aHelpI:= {	"Enter the Payment Number to be considered ",;
			"for printing the report." }
cHelp := ".RHNUMPAG."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues   Pergunta Espanhol Pergunta Ingles      Variavel Tipo Tamanho Decimal Presel GSC   Valid                                                    Var01      Def01  DefSPA1  DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05  DefSpa5 DefEng5 Cnt05 XF3     GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"04" ,"Número Pagamento ?","¿Numero Pago ?" ,"Numero Pagamento?" ,"MV_CH4","C" ,2      ,0     ,0     ,"G"  ,"Gpr040Valid(mv_par01 + mv_par02 + mv_par03 + mv_par04)","MV_PAR04",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"RCH01",""    ,"S"  ,""      ,""       ,""      ,cHelp})


aHelp := {	"Informe intervalo de filiais que ",;
			"deseja considerar para impressão ",;
			"do relatorio." }
aHelpE:= {	"Informe el intervalo de sucursales ",;
			"que desea considerar para imprimir ",;
			"el informe.   " }
aHelpI:= {	"Enter the branch interval to be ",;
			"considered for the report printing." }
cHelp := ".RHFILIAL."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues  Pergunta Espanhol Pergunta Ingles Variavel Tipo Tamanho Decimal Presel GSC   Valid  Var01      Def01 DefSPA1 DefEng1 Cnt01       Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05 XF3   GrgSxg cPyme aHelpPor aHelpEng aHelpSpa cHelp       ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"05" ,"Filial ?"         ,"¿Sucursal ?"    ,"Branch?"      ,"MV_CH5","C" ,99     ,0     ,0     ,"R"  ,""    ,"MV_PAR05",""   ,""     ,""     ,"RA_FILIAL",""  ,""   ,""     ,""     ,""   ,""   ,""   ,""    ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,"XM0",""    ,"S"  ,""     ,""      ,""      ,cHelp})


aHelp := {	"Informe intervalo de Centros de Custo ",;
			"que deseja considerar para impressão ",;
			"do relatório." }
aHelpE:= {	"Informe el intervalo de centros de ",;
			"costo que desea considerar para ",;
			"imprimir el informe." }
aHelpI:= {	"Enter Cost Center range considered ",;
			"for printing report." }
cHelp := ".RHCCUSTO."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues  Pergunta Espanhol   Pergunta Ingles  Variavel Tipo Tamanho  Decimal Presel  GSC   Valid   Var01      Def01 DefSPA1  DefEng1  Cnt01   Var02  Def02  DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3  GrgSxg  cPyme aHelpPor aHelpEng aHelpSpa cHelp  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"06" ,"Centro de Custo ?","¿Centro de Costo ?","Cost Center ?","MV_CH6","C" ,99      ,0      ,0     ,"R"  ,""     ,"MV_PAR06",""    ,""      ,""     ,"RA_CC",""    ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,"CTT","004"  ,"S"  ,""      ,""      ,""     ,cHelp})


aHelp := {	"Informe intervalo de Departamentos ",;
			"que deseja considerar para impressão ",;
			"do relatório." }
aHelpE:= {	"Informe el intervalo de departamentos ",;
			"que desea considerar para impresion ",;
			"del informe." }
aHelpI:= {	"Enter the Department range to be ",;
			"considered for printing the report." }
cHelp := ".RHDEPTO."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues Pergunta Espanhol Pergunta Ingles Variavel Tipo Tamanho  Decimal Presel  GSC   Valid   Var01      Def01 DefSPA1  DefEng1  Cnt01      Var02  Def02  DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3  GrgSxg cPyme aHelpPor aHelpEng aHelpSpa cHelp   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"07" ,"Departamento ?"  ,"¿Departamento ?"      ,"Department?"  ,"MV_CH7","C" ,99      ,0      ,0     ,"R"  ,""     ,"MV_PAR07",""    ,""      ,""     ,"RA_DEPTO",""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,"SQB","022" ,"S"  ,""      ,""      ,""     ,cHelp})


aHelp := {	"Informe intervalo de matrículas que ",;
			"deseja considerar para impressão do ",;
			"relatório." }
aHelpE:= {	"Informe el intervalo de matriculas ",;
			"que desea considerar para imprimir ",;
			"el informe." }
aHelpI:= {	"Enter the registration interval to be ",;
			"considered to print the report." }
cHelp := ".RHMATRIC."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues Pergunta Espanhol Pergunta Ingles  Variavel  Tipo  Tamanho Decimal Presel GSC   Valid   Var01      Def01  DefSPA1  DefEng1  Cnt01   Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3     GrgSxg  cPyme aHelpPor aHelpEng  aHelpSpa cHelp  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"08" ,"Matrícula ?"     ,"¿Matricula ?"   ,"Registration ?","MV_CH8" ,"C"  ,99     ,0     ,0     ,"R"  ,""     ,"MV_PAR08",""    ,""      ,""     ,"RA_MAT",""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,"SRA",""     ,"S"  ,""      ,""      ,""       ,cHelp})


aHelp := {	"Informe intervalo de nomes de funcio-",;
			"nários que deseja considerar para im-",;
			"pressão do relatório." }
aHelpE:= {	"Informe el intervalo de nombres de ",;
			"empleados que desea considerar para ",;
			"imprimir el informe." }
aHelpI:= {	"Enter the employee names interval ",;
			"to be considered to print the report." }
cHelp := ".RHNOME."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues  Pergunta Espanhol  Pergunta Ingles  Variavel  Tipo Tamanho Decimal Presel GSC   Valid   Var01      Def01  DefSPA1  DefEng1 Cnt01     Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05  Def05 DefSpa5 DefEng5 Cnt05 XF3 GrgSxg  cPyme aHelpPor aHelpEng aHelpSpa cHelp  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"09" ,"Nome ?"           ,"¿Nombre ?"       ,"Name ?"        ,"MV_CH9" ,"C" ,99     ,0     ,0     ,"R"  ,""     ,"MV_PAR09",""    ,""      ,""     ,"RA_NOME",""    ,""   ,""     ,""     ,""  ,""   ,""   ,""     ,""    ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""    ,""    ,""     ,""   ,"" ,""    ,"S"   ,""     ,""      ,""      ,cHelp})


aHelp := {	"Informe ou Selecione as Situações ",;
			"dos Funcionários para Filtro dos ",;
			"dados." }
aHelpE:= {	"Informe o seleccione las situaciones ",;
			"de los empleados para filtrar los datos." }
aHelpI:= {	"Enter or select the employees´ status ",;
			"to filter the data." }
cHelp := ".RHSITUA."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues  Pergunta Espanhol  Pergunta Ingles  Variavel  Tipo  Tamanho Decimal Presel  GSC  Valid         Var01      Def01  DefSPA1  DefEng1  Cnt01  Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"10" ,"Situações ?"      ,"¿Situaciones ?"  ,"Status ?"      ,"MV_CHA" ,"C"  ,6      ,0     ,0      ,"G" ,"fSituacao()","MV_PAR10",""    ,""      ,""     ,""    ,""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,""      ,""      ,""      ,cHelp})


aHelp := {	"Informe ou Selecione as Categorias ",;
			"dos Funcionários para Filtro dos dados." }
aHelpE:= {	"Informe o seleccione las categorias ",;
			"de los empleados en el filtro de los ",;
			"datos." }
aHelpI:= {	"Indicate or select the employees ",;
			"categories to filter the data." }
cHelp := ".RHCATEG."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues Pergunta Espanhol Pergunta Ingles Variavel Tipo Tamanho  Decimal Presel  GSC   Valid          Var01      Def01 DefSPA1  DefEng1  Cnt01  Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg cPyme aHelpPor aHelpEng aHelpSpa cHelp    ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"11" ,"Categorias ?"    ,"¿Categorias ?"  ,"Classes ?"    ,"MV_CHB","C" ,18      ,0      ,0     ,"G"  ,"fCategoria()","MV_PAR11",""    ,""      ,""     ,""   ,""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,""     ,""      ,""      ,cHelp})


aHelp := {	"Informe o Tipo de Contrato que deseja ",;
			"considerar para impressão do Relatório." }
aHelpE:= {	"Informe el Tipo de Contrato que desea ",;
			"considerar para impresion del Informe. " }
aHelpI:= {	"Informe o Tipo de Contrato que deseja ",;
			"considerar para impressão do Relatório." }
cHelp := ".GPE106R12."
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues   Pergunta Espanhol     Pergunta Ingles      Variavel Tipo Tamanho Decimal Presel GSC Valid        Var01      Def01           DefSPA1         DefEng1        Cnt01 Var02 Def02         DefSpa2       DefEng2      Cnt02 Var03 Def03   DefSpa3  DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05 DefSpa5 DefEng5 Cnt05 XF3 GrgSxg cPyme aHelpPor aHelpEng aHelpSpa cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"12" ,"Tipo de Contrato ?","¿Tipo de Contrato ?","Type of Contract ?","MV_CHC","C" ,1      ,0      ,3    ,"C","NaoVazio()","MV_PAR12","Indeterminado","Indeterminado","Undetermined",""   ,""   ,"Determinado","Determinado","Determined",""   ,""   ,"Ambos","Ambos","Both" ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"" ,""    ,"S"  ,aHelp  ,aHelpI  ,aHelpE  ,cHelp})


aHelp := {	"Informe se deseja que o Relatório",;
			"seja impresso de Forma Analítica,",;
			"onde será descriminado com detalhes,",;
			"ou Sintética, onde será descriminado",;
			"Resumidamente." }
aHelpE:= {	"Informe si desea que el informe se",;
		    "imprima de forma analitica, con ",;
		    "detalles o sintetico, resumido." }
aHelpI:= {	"Indicate if you want the report to",;
			"be printed in Detailed or ",;
			"Summarized way." }
cHelp := ".RHTPREL."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues   Pergunta Espanhol           Pergunta Ingles     Variavel Tipo Tamanho Decimal Presel GSC Valid        Var01      Def01       DefSPA1     DefEng1    Cnt01 Var02 Def02       DefSpa2      DefEng2      Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05 DefSpa5 DefEng5 Cnt05 XF3 GrgSxg cPyme aHelpPor aHelpEng aHelpSpa cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"13" ,"Formato da Folha ?","¿Formato de la Planilla ?","Type of Payroll ?","MV_CHD","C" ,1      ,0      ,1    ,"C","NaoVazio()","MV_PAR13","Analitico","Analitico","Detailed",""   ,""   ,"Sintetico","Sintetico","Summarized",""   ,""   ,""   ,""     ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""    ,""   ,"" ,""    ,"S"  ,""      ,""      ,""      ,cHelp})


aHelp := {	"Informe se deseja que o Relatório ",;
			"seja impresso com Quebra de Página ",;
			"por Centro de Custo. Opção válida ",;
			"somente se a Ordem escolhida previr ",;
			"ordenação pelo campo Centro de Custo." }
aHelpE:= {	"Informe si desea que el informe se ",;
			"imprima con division por pagina por ",;
			"centro de costo. Opcion valida ",;
			"solamente si el orden seleccionado ",;
			"preve la ordenacion por el campo ",;
			"centro de costo." }
aHelpI:= {	"Enter whether the Report is printed ",;
			"with Page Break by Cost Center." }
cHelp := ".RHBRKCC."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues         Pergunta Espanhol           Pergunta Ingles             Variavel  Tipo Tamanho Decimal Presel  GSC   Valid        Var01     Def01  DefSPA1 DefEng1  Cnt01  Var02  Def02  DefSpa2  DefEng2  Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng  aHelpSpa cHelp     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"14" ,"Salta Pag. por C.Custo ?","¿Salta Pag. por C.Costo ?","Salta Pag. por C.Custo ?" ,"MV_CHE" ,"C" ,1      ,0      ,2     ,"C"  ,"NaoVazio()","MV_PAR14","Sim","Si"   ,"Yes"   ,""    ,""    ,"Não","No"    ,"No"    ,""   ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,""      ,""      ,""      ,cHelp})


aHelp := {	"Informe se deseja que o Relatório ",;
			"seja impresso com Quebra de Página ",;
			"por Departamento. Opção válida ",;
			"somente se a Ordem escolhida previr ",;
			"ordenação pelo campo Departamento." }
aHelpE:= {	"Informe si desea imprimir el Informe ",;
			"con Salto de Pagina por Departamento. ",;
			"Opcion valida solamente si la Orden ",;
			"elegida preve orden por el campo ",;
			"Departamento. " }
aHelpI:= {	"Enter whether the Report is printed ",;
			"with Page Break by Department." }
cHelp := ".RHBRKDEP."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues              Pergunta Espanhol          Pergunta Ingles               Variavel  Tipo Tamanho Decimal Presel  GSC   Valid        Var01     Def01  DefSPA1 DefEng1  Cnt01  Var02  Def02  DefSpa2  DefEng2  Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng  aHelpSpa cHelp     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"15" ,"Salta Pag. por Departamento ?","¿Salta Pag. por Departamento ?","Salta Pag. por Department ?","MV_CHF" ,"C" ,1      ,0      ,2     ,"C"  ,"NaoVazio()","MV_PAR15","Sim","Si"   ,"Yes"   ,""    ,""    ,"Não","No"    ,"No"    ,""   ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,""      ,""      ,""      ,cHelp})


aHelp := {	"Informe se deseja imprimir os totais ",;
			"por Filial." }
aHelpE:= {	"Informe si desea imprimir los totales ",;
			"por Sucursal." }
aHelpI:= {	"Informe se deseja imprimir os totais ",;
			"por Filial." }
cHelp := ".GPE106R16."
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues          Pergunta Espanhol            Pergunta Ingles             Variavel  Tipo Tamanho Decimal Presel  GSC   Valid        Var01      Def01 DefSPA1  DefEng1  Cnt01  Var02  Def02  DefSpa2  DefEng2  Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng  aHelpSpa cHelp   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"16" ,"Lista Totais por Filial ?","¿Lista Totales por Sucursal ?","Lista Totais por Filial ?","MV_CHG" ,"C" ,1      ,0     ,1      ,"C"  ,"NaoVazio()","MV_PAR16","Sim","Si"    ,"Yes"   ,""    ,""    ,"Não","No"    ,"No"    ,""   ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,aHelp   ,aHelpI   ,aHelpE  ,cHelp})


aHelp := {	"Informe se deseja imprimir o total da ",;
			"Empresa." }
aHelpE:= {	"Informe si desea imprimir el total ",;
			"de la empresa." }
aHelpI:= {	"Informe se deseja imprimir o total da ",;
			"Empresa." }
cHelp := ".RHTOTEMP."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues      Pergunta Espanhol        Pergunta Ingles        Variavel  Tipo Tamanho Decimal Presel  GSC   Valid        Var01      Def01 DefSPA1  DefEng1  Cnt01  Var02  Def02  DefSpa2  DefEng2  Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng  aHelpSpa cHelp   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"17" ,"Lista Total Empresa ?","¿Lista Total Empresa ?","Company Total List ?","MV_CHH" ,"C" ,1      ,0     ,1      ,"C"  ,"NaoVazio()","MV_PAR17","Sim","Si"    ,"Yes"   ,""    ,""    ,"Não","No"    ,"No"    ,""   ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,""      ,""       ,""      ,cHelp})


aHelp := {	"Informe se deseja que o Relatório ",;
			"seja impresso com Quebra por Níveis ",;
			"de Centro de Custo." }
aHelpE:= {	"Informe si desea imprimir el Informe ",;
			"con Division por Niveles de Centro ",;
			"de Costo." }
aHelpI:= {	"Informe se deseja que o Relatório ",;
			"seja impresso com Quebra por Níveis ",;
			"de Centro de Custo." }
cHelp := ".GPE106R18."
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues       Pergunta Espanhol          Pergunta Ingles            Variavel  Tipo Tamanho Decimal Presel  GSC   Valid        Var01      Def01 DefSPA1  DefEng1  Cnt01  Var02  Def02  DefSpa2  DefEng2  Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng  aHelpSpa cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"18" ,"Impr. Níveis C.Custo ?","¿Impr.Niveles C. Costo ?","Print C. Center Levels ?","MV_CHI" ,"C" ,1      ,0     ,2      ,"C"  ,"NaoVazio()","MV_PAR18","Sim","Si"    ,"Yes"   ,""    ,""    ,"Não","No"    ,"No"    ,""   ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,aHelp   ,aHelpI   ,aHelpE  ,cHelp})


aHelp := {	"Informe se deseja que o Relatório ",;
			"seja impresso apenas com as Quebras ",;
			"de Níveis." }
aHelpE:= {	"Informe si desea imprimir el Informe ",;
			"solamente con Divisiones por Niveles." }
aHelpI:= {	"Informe se deseja que o Relatório ",;
			"seja impresso apenas com as Quebras ",;
			"de Níveis." }
cHelp := ".GPE106R19."
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues      Pergunta Espanhol     Pergunta Ingles     Variavel  Tipo Tamanho Decimal Presel  GSC   Valid        Var01      Def01 DefSPA1  DefEng1  Cnt01  Var02  Def02  DefSpa2  DefEng2  Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng  aHelpSpa cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"19" ,"Apenas Quebra Nível ?","¿Solo Salta Nivel ?","Only Skip Level?" ,"MV_CHJ" ,"C" ,1      ,0     ,2      ,"C"  ,"NaoVazio()","MV_PAR19","Sim","Si"    ,"Yes"   ,""    ,""    ,"Não","No"    ,"No"    ,""   ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,aHelp   ,aHelpI   ,aHelpE  ,cHelp})


aHelp := {	"Informe se deseja que o Relatório ",;
			"seja impresso apenas com a Descrição ",;
			"do Centro de Custo, apenas com o ",;
			"Código do Centro de Custo, ou Ambos." }
aHelpE:= {	"Informe si desea imprimir el Informe ",;
			"solamente con la Descripcion del ",;
			"Centro de Costo, con el Codigo del ",;
			"Centro de Costo o Ambos." }
aHelpI:= {	"Select if you want to print the ",;
			"report only with the Cost Center ",;
			"Description, only with the Cost ",;
			"Center Code or Both. " }
cHelp := ".GPE106R20."
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues   Pergunta Espanhol     Pergunta Ingles       Variavel  Tipo Tamanho Decimal Presel  GSC   Valid        Var01      Def01    DefSPA1  DefEng1 Cnt01 Var02 Def02       DefSpa2       DefEng2       Cnt02 Var03 Def03   DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05  Def05  DefSpa5 DefEng5 Cnt05 XF3 GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"20" ,"Imprime C. Custo ?","¿Imprime C. Costo ?","Print Cost Center?","MV_CHK" ,"C" ,1      ,0     ,3      ,"C"  ,"NaoVazio()","MV_PAR20","Código","Codigo","Code" ,""   ,""   ,"Descrição","Descripcion","Description",""  ,""   ,"Ambos","Ambos","Both" ,""   ,""   ,""  ,""     ,""     ,""   ,""    ,""    ,""     ,""    ,""   ,"" ,""    ,"S"  ,aHelp   ,aHelpI   ,aHelpE  ,cHelp})


aHelp := {	"Informe se deseja que o Relatório ",;
			"seja impresso apenas com a Descrição ",;
			"do Departamento, apenas com o Código ",;
			"do Departamento, ou Ambos." }
aHelpE:= {	"Informe si desea imprimir el Informe ",;
			"solamente con la Descripcion del ",;
			"Departamento, con el Codigo del ",;
			"Departamento o Ambos." }
aHelpI:= {	"Select if you want to print the ",;
			"report only with the Department ",;
			"Description, only with the Department ",;
			"Code or Both." }
cHelp := ".GPE106R21."
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues       Pergunta Espanhol   Pergunta Ingles      Variavel  Tipo Tamanho Decimal Presel  GSC   Valid        Var01      Def01    DefSPA1  DefEng1 Cnt01 Var02 Def02       DefSpa2       DefEng2       Cnt02 Var03 Def03   DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05  Def05  DefSpa5 DefEng5 Cnt05 XF3 GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"21" ,"Imprime Departamento?","¿Imprime Departamento ?","Print Department  ?","MV_CHL" ,"C" ,1      ,0     ,3      ,"C"  ,"NaoVazio()","MV_PAR21","Código","Codigo","Code" ,""   ,""   ,"Descrição","Descripcion","Description",""  ,""   ,"Ambos","Ambos","Both" ,""   ,""   ,""  ,""     ,""     ,""   ,""    ,""    ,""     ,""    ,""   ,"" ,""    ,"S"  ,aHelp   ,aHelpI   ,aHelpE  ,cHelp})


aHelp := {	"Informe se deseja imprimir os códigos",;
			"do tipo Base." }
aHelpE:= {	"Informe si desea imprimir los codigos",;
 			"del tipo Base." }
aHelpI:= {	"Inform if you want to print the type",;
			"Base Code." }
cHelp := ".GPE106R22."
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues           Pergunta Espanhol         Pergunta Ingles     Variavel  Tipo Tamanho Decimal Presel  GSC   Valid        Var01      Def01 DefSPA1  DefEng1  Cnt01  Var02  Def02  DefSpa2  DefEng2  Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng  aHelpSpa cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"22" ,"Imprime Códigos de Bases?","¿Imprime Codigos Base ?","Print Base Code  ?","MV_CHM" ,"C" ,1      ,0     ,1      ,"C"  ,"NaoVazio()","MV_PAR22","Sim","Si"    ,"Yes"   ,""    ,""    ,"Não","No"    ,"No"    ,""   ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,aHelp   ,aHelpI   ,aHelpE  ,cHelp})


If cPaisLoc == "MEX"
	aHelp := {	"Informe se deseja validar e Imprimir ",;
				"a diferença entre a verba de Líquido ",;
				"e o Líquido calculado no relatório. ",;
				"Válido somente para a impressão ",;
				"analítica e a verba de líquido deverá ",;
				"estar definda como 'IMPRIMIR'." }
	aHelpE:= {	"Informe si desea validar e imprimir la ",;
				"diferencia entre el Concepto Neto y el ",;
				"Neto Calculado en el informe. Valido ",;
				"solamente para impresion analítica y, ",;
				"siempre y cuando el Concepto Neto este ",;
				"definido como 'IMPRIMIR'." }
	aHelpI:= {	"Informe se deseja imprimir o salário ",;
				"do cadastro." }
	cHelp := ".GPE106R23."
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³           Grupo  Ordem Pergunta Portugues        Pergunta Espanhol       Pergunta Ingles        Variavel Tipo Tamanho Decimal Presel  GSC   Valid        Var01      Def01 DefSPA1  DefEng1  Cnt01  Var02  Def02  DefSpa2  DefEng2  Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng  aHelpSpa cHelp      ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	Aadd(aRegs,{cPerg,"23" ,"Imprime Dif. Líquidos?","¿Imprime Dif. Netos ?","Print Dif. Liquidos ?","MV_CHN","C" ,1      ,0     ,2      ,"C"  ,"NaoVazio()","MV_PAR23","Sim","Si"    ,"Yes"   ,""    ,""    ,"Não","No"    ,"No"    ,""   ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,aHelp   ,aHelpI   ,aHelpE  ,cHelp})


	aHelp := {	"Informe se deseja imprimir so uma vez",;
				"e somar todos os registros da mesma  ",;
				"verba." }
	aHelpE :={	"Informe si desea imprimir sola una   ",;
				"vez y sumariza todos los registros   ",;
				"del mismo concepto." }
	aHelpI := {	"Informe se deseja imprimir so uma vez",;
				"e somar todos os registros da mesma  ",;
				"verba." }
	cHelp := ".GPE106SV."
	PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³           Grupo  Ordem Pergunta Portugues	Pergunta Espanhol       	Pergunta Ingles    	Variavel 	Tipo 	Tamanho Decimal Presel  GSC   	Valid   		Var01		Def01 	DefSPA1	DefEng1	Cnt01  Var02  	Def02	DefSpa2	DefEng2	Cnt02	Var03	Def03	DefSpa3 DefEng3	Cnt03	Var04	Def04	DefSpa4	DefEng4	Cnt04	Var05	Def05	DefSpa5	DefEng5	Cnt05	XF3	GrgSxg	cPyme	aHelpPor	aHelpEng	aHelpSpa	cHelp ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	Aadd(aRegs,{cPerg,"24"	,"Somar Verbas ?"	,"¿Sumariza Concepto ?",	"Somar Verbas ?",	"MV_CHO",	"C",	1,		0,		1,		"C",	"NaoVazio()",	"MV_PAR24",	"Sim",	"Si",	"Yes",	"",		"",		"Não",	"No",	"No",	"",		"",		"",		"",		"",		"",		"",		"",		"",		"",		"",		"",		"",		"",		"",		"",	"",		"",		"S",	aHelp,		aHelpI,		aHelpE,		cHelp})	

EndIf
       	
ValidPerg(aRegs,"GPE109R",.T.)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fBuscaValSal  ³ Autor ³ Tania Bronzeri   ³ Data ³28/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Encontra o salario a imprimir no relatorio                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Folha Mexico                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function f109BuscaValSal()
Local nValSal	:= 0

nValSal := fBuscaSal(dDataRef,,,.F.)
If nValSal ==0 
	If nAnaSin == 1
		nValSal := (cAliasQry)->RA_SALARIO
	ElseIf nAnaSin == 2
		nValSal := (cAliasQry)->SALARIO	
	EndIf
EndIf

Return nValSal

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ fImprimeLanca ³ Autor ³ Tania Bronzeri        ³ Data ³06/12/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime os lancamentos da Folha de Pagamento                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER109                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fImprimeLanca(oSelf) 

Local aArea	:= GetArea()
Local cPDB	:= ""	//Horas / Dias / Valores
Local nMax	:= 0	//Controle maximo de verbas por tipo
Local nMaxP := 0
Local nMaxD := 0
Local nMaxB := 0
Local nCta	:= 0
Local nCtaB	:= 0
Local lImprLine 

If oSelf:cName == "FUNCIONARIO" 
	oSelf:oReport:SkipLine()
	If oSelf:lVisible == .T.
		oSelf:oReport:FatLine()      
	ElseIf lSint
		nTotFunc++
	Endif
	lPrinOn	:= .T. 
ElseIf oSelf:cName == "LANCAMENTO"
	If lPrinOn
		oSelf:SetLineStyle(.F.)
		aLanP	:= {}
		aLanD  	:= {}
		aLanB 	:= {}
		
		While (cAliasQry)->(!Eof()) .And. ;
				(cAliasQry)->FILIAL == (cAliasFun)->RA_FILIAL .And. ;
				(cAliasQry)->MAT == (cAliasFun)->RA_MAT
		
			cPDB:=(cAliasQry)->RV_TIPOCOD
			aNomeFunc := { (cAliasQry)->RA_FILIAL, (cAliasQry)->RA_MAT, (cAliasQry)->RA_NOME }
			
			If cPDB == "1"
				nPos := Ascan(aLanP,{ |x| x[1] = (cAliasQry)->PD })
				If nPos > 0 .And. lSumaVerba
					aLanP[nPos,3] += (cAliasQry)->HORAS
					aLanP[nPos,4] += (cAliasQry)->VALOR
				Else
					aAdd(aLanP,{					 ;
								(cAliasQry)->PD		,;
								Left((cAliasQry)->RV_DESC,14)	,;
								(cAliasQry)->HORAS	,;
								(cAliasQry)->VALOR	,;
								(cAliasQry)->SEQ	,;
								})
				EndIf
			ElseIf cPDB == "2"
				nPos := Ascan(aLanD,{ |x| x[1] = (cAliasQry)->PD })
				If nPos > 0 .And. lSumaVerba
					aLanD[nPos,3] += (cAliasQry)->HORAS
					aLanD[nPos,4] += (cAliasQry)->VALOR
				Else
					aAdd(aLanD,{					 ;
								(cAliasQry)->PD		,;
								Left ((cAliasQry)->RV_DESC,14)	,;
								(cAliasQry)->HORAS	,;
								(cAliasQry)->VALOR	,;
								(cAliasQry)->SEQ	,;
								})
				EndIf
			ElseIf cPDB $ "3/4" 
				nPos := Ascan(aLanB,{ |x| x[1] = (cAliasQry)->PD })
				If nPos > 0 .And. lSumaVerba
					aLanB[nPos,3] += (cAliasQry)->HORAS
					aLanB[nPos,4] += (cAliasQry)->VALOR
				Else
					aAdd(aLanB,{					 ;
								(cAliasQry)->PD 	,;
								Left ((cAliasQry)->RV_DESC,14)	,;
								(cAliasQry)->HORAS	,;
								(cAliasQry)->VALOR	,;
								(cAliasQry)->SEQ	,;
								(cAliasQry)->RV_IMPRIPD;
								})
				EndIf
			EndIf
		    
			(cAliasQry)->(DbSkip())     
		EndDo 
					
		nMaxP	:= Len(aLanP)
		nMaxD 	:= Len(aLanD)
		nMaxB 	:= Len(aLanB)
		nMax	:= MAX(MAX(nMaxP,nMaxD),nMaxB)                  
		
	   	aSort(aLanB,,,{ |x,y| x[6]+x[1] < y[6]+y[1]})
		lPrinOn := .F.
		nCtaB := 1		
		oSelf:Init()
		For nCta :=1 to nMax
		    
			lImprLine := .F.
			If nCta > nMaxP  
				oSelf:Cell("REFERP"):Hide()
				oSelf:Cell("VALORP"):Hide()
				oSelf:Cell("PDP"   ):Hide()
				oSelf:Cell("DESCP" ):Hide()
				oSelf:Cell("REFERP"):Hide()
				oSelf:Cell("VALORP"):Hide()
				oSelf:Cell("PIPEP"):Hide()
			
				oSelf:Cell("REFERP"):SetPicture("")
				oSelf:Cell("VALORP"):SetPicture("")
				oSelf:Cell("PDP"   ):SetValue("")	//"Cod."
				oSelf:Cell("DESCP" ):SetValue("")	//"Descrição"
				oSelf:Cell("REFERP"):SetValue("")	//"Ref."
				oSelf:Cell("VALORP"):SetValue("")	//"Valor" 
				
				lImprLine := lImprLine .OR. .F.
			Else
				oSelf:Cell("REFERP"):Show()
				oSelf:Cell("VALORP"):Show()
				oSelf:Cell("PDP"   ):Show()
				oSelf:Cell("DESCP" ):Show()
				oSelf:Cell("REFERP"):Show()
				oSelf:Cell("VALORP"):Show()
				oSelf:Cell("PIPEP"):Show()
				
				oSelf:Cell("REFERP"):SetPicture("@E 999,999.99")
				oSelf:Cell("VALORP"):SetPicture("@E 99,999,999,999.99")
				oSelf:Cell("PDP"   ):SetValue(aLanP[nCta,1])	//"Cod."
				oSelf:Cell("DESCP" ):SetValue(aLanP[nCta,2])	//"Descrição"
				oSelf:Cell("REFERP"):SetValue(aLanP[nCta,3])	//"Ref."
				oSelf:Cell("VALORP"):SetValue(aLanP[nCta,4])	//"Valor" 
				lImprLine := lImprLine .OR. .T.
			EndIf
		
			If nCta > nMaxD
				oSelf:Cell("REFERD"):Hide()
				oSelf:Cell("VALORD"):Hide()
				oSelf:Cell("PDD"   ):Hide()
				oSelf:Cell("DESCD" ):Hide()
				oSelf:Cell("REFERD"):Hide()
				oSelf:Cell("VALORD"):Hide()
				oSelf:Cell("PIPED"):Hide()
				
				oSelf:Cell("REFERD"):SetPicture("")
				oSelf:Cell("VALORD"):SetPicture("")
				oSelf:Cell("PDD"   ):SetValue("")	//"Cod."
				oSelf:Cell("DESCD" ):SetValue("")	//"Descrição"
				oSelf:Cell("REFERD"):SetValue("")	//"Ref."
				oSelf:Cell("VALORD"):SetValue("")	//"Valor" 
				lImprLine := lImprLine .OR. .F.
			Else
				oSelf:Cell("REFERD"):Show()
				oSelf:Cell("VALORD"):Show()
				oSelf:Cell("PDD"   ):Show()
				oSelf:Cell("DESCD" ):Show()
				oSelf:Cell("REFERD"):Show()
				oSelf:Cell("VALORD"):Show()
				oSelf:Cell("PIPED"):Show()   
				
				oSelf:Cell("REFERD"):SetPicture("@E 999,999.99")
				oSelf:Cell("VALORD"):SetPicture("@E 99,999,999,999.99")
				oSelf:Cell("PDD"   ):SetValue(aLanD[nCta,1])	//"Cod."
				oSelf:Cell("DESCD" ):SetValue(aLanD[nCta,2])	//"Descrição"
				oSelf:Cell("REFERD"):SetValue(aLanD[nCta,3])	//"Ref."
				oSelf:Cell("VALORD"):SetValue(aLanD[nCta,4])	//"Valor"     
				lImprLine := lImprLine .OR. .T.
			EndIf
		
			If nCta > nMaxB .OR. nCtaB > nMaxB
				oSelf:Cell("VALORB"):SetPicture("")
				oSelf:Cell("PDB"   ):SetValue("")	//"Cod."
				oSelf:Cell("DESCB" ):SetValue("")	//"Descrição"
				oSelf:Cell("VALORB"):SetValue("")	//"Valor"
				lImprLine := lImprLine .OR. .F.
			Else                                        
            	If nCta > nMaxB  
					oSelf:Cell("VALORB"):Hide()
					oSelf:Cell("PDB"   ):Hide()
					oSelf:Cell("DESCB" ):Hide()
					oSelf:Cell("VALORB"):Hide() 
					lImprLine := lImprLine .OR. .F.
					
					oSelf:Cell("VALORB"):SetPicture("")
					oSelf:Cell("PDB"   ):SetValue("")	//"Cod."
					oSelf:Cell("DESCB" ):SetValue("")	//"Descrição"
					oSelf:Cell("VALORB"):SetValue("")	//"Valor"
				Else  
				   	If aLanB[nCta,6] == "2" .OR. !lImpBase 
						oSelf:Cell("VALORB"):Hide()
						oSelf:Cell("PDB"   ):Hide()
						oSelf:Cell("DESCB" ):Hide()
						oSelf:Cell("VALORB"):Hide()
						lImprLine := lImprLine .OR. .F. 
					Else          
						oSelf:Cell("VALORB"):Show()
						oSelf:Cell("PDB"   ):Show()
						oSelf:Cell("DESCB" ):Show()
						oSelf:Cell("VALORB"):Show()
						lImprLine := lImprLine .OR. .T.
					EndIf	  
					oSelf:Cell("VALORB"):SetPicture("@E 99,999,999,999.99")
					oSelf:Cell("PDB"   ):SetValue(aLanB[nCta,1])	//"Cod."
					oSelf:Cell("DESCB" ):SetValue(Substr(aLanB[nCta,2],1,14))	//"Descrição"
					oSelf:Cell("VALORB"):SetValue(aLanB[nCta,4])	//"Valor"   
				EndIf		
			EndIf
		        
			If nCta < nMax 
				If lImprLine 
					oSelf:PrintLine()
				Endif
			EndIf
				     
		Next nCta
		
		oSelf:Finish()
	EndIf
EndIf

RestArea( aArea )

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ fImprSint     ³ Autor ³ Tania Bronzeri        ³ Data ³27/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime os lancamentos da Folha de Pagamento Sintetica          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER109                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fImprSint(oSelf) 

Local aArea	:= GetArea()
Local cPDB	:= ""	//Horas / Dias / Valores
Local nMax	:= 0	//Controle maximo de verbas por tipo
Local nMaxP := 0
Local nMaxD := 0
Local nMaxB := 0
Local nCta	:= 0
Local aLanP	:= {}
Local aLanD := {}
Local aLanB := {}
Local cCpoQbr	:= (cAliasQry)->(&(cCpoQuebra))
cDAnt := (cAliasQry)->FILIAL + IIf(Empty(cCpoQbr), "", cCpoQbr) 

If oSelf:cName != "LANCAMENTO"  
	oSelf:oReport:SkipLine()
	oSelf:oReport:FatLine()
	lPrinOn	:= .T. 
Else
	If lPrinOn
		oSelf:SetLineStyle(.F.)
		aLanP	:= {}
		aLanD  	:= {}
		aLanB 	:= {}
		
		While (cAliasQry)->(!Eof()) .And. ;
			cDAnt == (cAliasQry)->FILIAL + IIf(Empty((cAliasQry)->(&(cCpoQuebra))), "", (cAliasQry)->(&(cCpoQuebra))) 

			cPDB:=(cAliasQry)->RV_TIPOCOD
			
			If cPDB == "1"
				aAdd(aLanP,{						 ;
							(cAliasQry)->PD			,;
							(cAliasQry)->RV_DESC	,;
							(cAliasQry)->HORAS		,;
							(cAliasQry)->VALOR		,;
							})
			ElseIf cPDB == "2"
				aAdd(aLanD,{						 ;
							(cAliasQry)->PD			,;
							(cAliasQry)->RV_DESC	,;
							(cAliasQry)->HORAS		,;
							(cAliasQry)->VALOR		,;
							})
			ElseIf cPDB $ "3/4" 
				aAdd(aLanB,{						 ;
							(cAliasQry)->PD 		,;
							(cAliasQry)->RV_DESC	,;
							(cAliasQry)->HORAS		,;
							(cAliasQry)->VALOR		,;
							})
			EndIf
		
			(cAliasQry)->(DbSkip())     
		EndDo 
					
		nMaxP	:= Len(aLanP)
		nMaxD 	:= Len(aLanD)
		nMaxB 	:= Len(aLanB)
		nMax	:= MAX(MAX(nMaxP,nMaxD),nMaxB) 
		lPrinOn := .F.
		
		oSelf:Init()
		For nCta :=1 to nMax
		
			If nCta > nMaxP
				oSelf:Cell("REFERP"):SetPicture("")
				oSelf:Cell("VALORP"):SetPicture("")
				oSelf:Cell("PDP"   ):SetValue("")	//"Cod."
				oSelf:Cell("DESCP" ):SetValue("")	//"Descrição"
				oSelf:Cell("REFERP"):SetValue("")	//"Ref."
				oSelf:Cell("VALORP"):SetValue("")	//"Valor"
			Else
				oSelf:Cell("REFERP"):SetPicture("@E 999,999.99")
				oSelf:Cell("VALORP"):SetPicture("@E 99,999,999,999.99")
				oSelf:Cell("PDP"   ):SetValue(aLanP[nCta,1])	//"Cod."
				oSelf:Cell("DESCP" ):SetValue(Substr(aLanP[nCta,2],1,14))	//"Descrição"
				oSelf:Cell("REFERP"):SetValue(aLanP[nCta,3])	//"Ref."
				oSelf:Cell("VALORP"):SetValue(aLanP[nCta,4])	//"Valor"
			EndIf
		
			If nCta > nMaxD
				oSelf:Cell("REFERD"):SetPicture("")
				oSelf:Cell("VALORD"):SetPicture("")
				oSelf:Cell("PDD"   ):SetValue("")	//"Cod."
				oSelf:Cell("DESCD" ):SetValue("")	//"Descrição"
				oSelf:Cell("REFERD"):SetValue("")	//"Ref."
				oSelf:Cell("VALORD"):SetValue("")	//"Valor"
			Else
				oSelf:Cell("REFERD"):SetPicture("@E 999,999.99")
				oSelf:Cell("VALORD"):SetPicture("@E 99,999,999,999.99")
				oSelf:Cell("PDD"   ):SetValue(aLanD[nCta,1])	//"Cod."
				oSelf:Cell("DESCD" ):SetValue(Substr(aLanD[nCta,2],1,14))	//"Descrição"
				oSelf:Cell("REFERD"):SetValue(aLanD[nCta,3])	//"Ref."
				oSelf:Cell("VALORD"):SetValue(aLanD[nCta,4])	//"Valor"
			EndIf
		
			If nCta > nMaxB
				oSelf:Cell("VALORB"):SetPicture("")
				oSelf:Cell("PDB"   ):SetValue("")	//"Cod."
				oSelf:Cell("DESCB" ):SetValue("")	//"Descrição"
				oSelf:Cell("VALORB"):SetValue("")	//"Valor"
			Else  
				oSelf:Cell("VALORB"):SetPicture("@E 99,999,999,999.99")
				oSelf:Cell("PDB"   ):SetValue(aLanB[nCta,1])	//"Cod."
				oSelf:Cell("DESCB" ):SetValue(Substr(aLanB[nCta,2],1,14))	//"Descrição"
				oSelf:Cell("VALORB"):SetValue(aLanB[nCta,4])	//"Valor"
			EndIf
		
			If nCta < nMax
				oSelf:PrintLine()
			EndIf
				     
		Next nCta
		
		oSelf:Finish()
	EndIf
EndIf

RestArea( aArea )

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPER109   ºAutor  ³Microsiga           º Data ³  09/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    
Function f109CalcDifLiq( nValDif )

Local nCont 		:= 0
Local nProc 		:= aScan( aLanB, { |x| x[1] == cPdLiq})
Local nValLiq		:= 0
Local nTotVal		:= 0
Local nValPro		:= 0
Local nValDes		:= 0

Local cRet	:= ""

	//Soma os Proventos
	For nCont := 1 To Len(aLanP)
		//nValPro := nValPro+ If ( aLanP[ nCont, 4 ] < 0 , ( -1*aLanP[ nCont, 4 ] ),  aLanP[ nCont, 4 ] )
		nValPro := nValPro + aLanP[ nCont, 4 ] 
	Next
	
	//Soma os Descontos
	For nCont := 1 To Len(aLanD)
		//nValDes := nValDes+ If ( aLanD[ nCont, 4 ] < 0, (-1*aLanD[ nCont, 4 ] ), aLanD[ nCont, 4 ] )
		nValDes := nValDes+ aLanD[ nCont, 4 ] 
	Next
	
	If ( nProc > 0 )
		nValLiq	:= aLanB[ nProc, 4 ]
	Else
		nValLiq := 0
	EndIf  
			
	If 	( ( nTotVal := ( nValLiq - ( nValPro - nValDes ) )  ) != 0 )
	
		cRet := " "+OemToAnsi(STR0055)+" " 	+ AllTrim(aNomeFunc[1]) 
		cRet += Space(15-Len(cRet)) + "|"
		cRet += " "+OemToAnsi(STR0002)+" " + AllTrim(aNomeFunc[2]) 
		cRet += Space(35-Len(cRet)) + "|"
		cRet += " "+OemToAnsi(STR0003)+" " + Substr(AllTrim(aNomeFunc[3]), 1, 25) 
		cRet += Space(70-Len(cRet)) + "|"
		cRet += " "+OemToAnsi(STR0027)+" " + AllTrim(cPdLiq)
 		cRet += " | "+OemToAnsi(STR0053)+" " + AllTrim(Str(nTotVal))
 		//Adiciona resultado no array que sera impresso no final 
 		//do relatorio com todas as diferencas de liquidos
		aAdd(aDifLiquidos, cRet)
					
		cRet := " "+OemToAnsi(STR0053)+" " + AllTrim(Str(nTotVal))		
	Else
		cRet := " "+OemToAnsi(STR0039)+" 0.00" 
	EndIf

                                  
Return cRet       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPER109   ºAutor  ³Microsiga           º Data ³  09/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function f109ImpDifLiq( oReport )

Local nCont		:= 0
Local nTamADif 	:= Len(aDifLiquidos)

oSectDifLiq:Init()
oSectDifLiq:cell("DIFLIQ"):SetValue( OemToAnsi(STR0053) ) 
oSectDifLiq:PrintLine()
oReport:ThinLine()     
oReport:SkipLine()

If ( nTamADif > 0 )
	For nCont := 1 To nTamADif 
		oSectDifLiq:cell("DIFLIQ"):SetValue( aDifLiquidos[ nCont ] )
   		oSectDifLiq:PrintLine()
	Next
EndIf             

oReport:SkipLine()

Return ( Nil )    
       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPER109   ºAutor  ³AjustaX1/XB         º Data ³  25/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta o SX1 do Relatorio GPER109 e a consulta padrao    	  º±±
±±º          ³SXB para poder retornar somente a matricula no F3           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AjGPER109X1XB()
	Local aArea := getArea()
    
	//E possivel que a consulta padrao ainda esteja como SRA02 impossibilitando
	//a correcao da FNC 000000128902009, por isso a consulta padrao foi 
	//alterada para SRA
	dbSelectArea("SX1")
	SX1->(dbSetOrder(1))
	If (SX1->(dbSeek("GPE106R   08")) .AND. SX1->X1_F3 <> "SRA   ")
		SX1->( RecLock( "SX1", .F. ) )		
		SX1->X1_F3 := "SRA   "
		SX1->( MsUnLock() )
	EndIf
	
	//Com a consulta padrao alterada para SRA, e possivel que se esteja com o dicionario
	//incorreto fazendo com que seja tambem retornado a filial, propiciando o erro novamente
	//então se for encontrado o retorno de filial nesta consulta padrao ele sera deletado
	//para deixar de acordo com o ATUSX 
	dbSelectArea("SXB")
	SXB->(dbSetOrder(1))
	If (SXB->(dbSeek("SRA   502")))
		SXB->( RecLock( "SXB", .F. ) )		
		SXB->( dbDelete() )
		SXB->( MsUnLock() )
	EndIf
		
	RestArea(aArea)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fImprQFu  ºAutor  ³Reginaldo           º Data ³  15/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³imprime a total de funcionario que foram Gerados	          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPER109                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function f109ImprQFun( oReport )

oReport:SkipLine()
oSectQtdFun:Init()
oSectQtdFun:cell("TOTFUNC"):SetValue( OemToAnsi(STR0056) + Str(nTotFunc) ) 
oSectQtdFun:PrintLine()

If nAnaSin == 1
	oReport:ThinLine()
	oReport:SkipLine()
EndIf

Return ( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³f109TotFuncºAutor  ³Reginaldo           º Data ³  15/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Conta os funcionarios que serão imprssos na opção analitica    º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPER109                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function f109TotFunc()
	nTotFunc++	          
Return Nil 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fContFunc    ºAutor  ³Reginaldo           º Data ³  20/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Conta os funcionarios que serão imprssos na opção sintetica    º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPER109                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fContFunc(cJoinC,cJoinD,cSitQuery,cCatQuery,cProcesso,cPeriodo,cRoteiro,cPagamento,cFiltro)
      
	//cAliasFunTT:=GetNextAlias()

		BeginSql alias cAliasFunTT 
			
			SELECT Sum(TOTAL) Tot FROM (
				SELECT	COUNT(MATRICULA) TOTAL             
				FROM
				(
					SELECT 	RC_FILIAL  FILIAL, RC_MAT MATRICULA
					FROM  %table:SRA% SRA	
					INNER JOIN %table:SRC% SRC 
					ON 		SRA.RA_FILIAL = SRC.RC_FILIAL %exp:cJoinC%
					WHERE 	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND 
							SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND 
							SRC.RC_PROCES  =   %exp:Upper(cProcesso)%  AND 
							SRC.RC_PERIODO =   %exp:Upper(cPeriodo)%   AND 
							SRC.RC_ROTEIR  =   %exp:Upper(cRoteiro)%   AND 
							SRC.RC_SEMANA =    %exp:Upper(cPagamento)% AND 
							SRA.%notDel% %exp:Upper(cFiltro)% AND SRC.%notDel% 
					GROUP BY RC_FILIAL, RC_MAT
					
					UNION
					
					(SELECT RD_FILIAL FILIAL , RD_MAT MATRICULA 
					FROM  %table:SRA% SRA	
					INNER JOIN %table:SRD% SRD 
					ON 		SRA.RA_FILIAL = SRD.RD_FILIAL %exp:cJoinD%
					WHERE 	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND 
							SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND 
							SRD.RD_PROCES  =   %exp:Upper(cProcesso)%  AND 
							SRD.RD_PERIODO =   %exp:Upper(cPeriodo)%   AND 
							SRD.RD_ROTEIR  =   %exp:Upper(cRoteiro)%   AND 
							SRD.RD_SEMANA =    %exp:Upper(cPagamento)% AND 
							SRA.%notDel% %exp:Upper(cFiltro)% AND SRD.%notDel% 
					GROUP BY RD_FILIAL , RD_MAT )
				) tView
				GROUP BY MATRICULA, tView.FILIAL
				)tViewTot
		EndSql

	 nTotFunc := (cAliasFunTT)->tot
	
return()	
  
