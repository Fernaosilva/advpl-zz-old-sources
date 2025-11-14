#Include "Ctbr240.Ch"
#Include "PROTHEUS.Ch"

#DEFINE TAM_VALOR	16

// 17/08/2009 -- Filial com mais de 2 caracteres

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBR240  ³ Autor ³ Cicero J. Silva   	³ Data ³ 04.08.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Balancete 2 Entidades filtrada pela terceira Entidade	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Ctbr240      											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso 		 ³ SIGACTB      											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CTBR240()

Local aArea := GetArea()
Local oReport          
Local lOk := .T.
Local lAtSlComp		:= Iif(GETMV("MV_SLDCOMP") == "S",.T.,.F.)

PRIVATE cTipoAnt	:= ""
PRIVATE cPerg	 	:= "CTR240"
PRIVATE nomeProg  	:= "CTBR240"  
PRIVATE titulo

	If TRepInUse()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Mostra tela de aviso - atualizacao de saldos				 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cMensagem := OemToAnsi(STR0027)+chr(13)  		//"Caso nao atualize os saldos compostos na"
		cMensagem += OemToAnsi(STR0028)+chr(13)  		//"emissao dos relatorios(MV_SLDCOMP ='N'),"
		cMensagem += OemToAnsi(STR0029)+chr(13)  		//"rodar a rotina de atualizacao de saldos "
		
		IF !lAtSlComp
			If !MsgYesNo(cMensagem,OemToAnsi(STR0030))	//"ATEN€O"
				lOk := .F.
			EndIf
		Endif

		If lOk
			oReport := ReportDef()
			oReport:PrintDialog()
		EndIf
	Else
		CTBR240R3() // Executa versão anterior do fonte
	Endif
	
//Limpa os arquivos temporários 
CTBGerClean()
	
RestArea(aArea)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ReportDef º Autor ³ Cicero J. Silva    º Data ³  01/08/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Definicao do objeto do relatorio personalizavel e das      º±±
±±º          ³ secoes que serao utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ aCtbMoeda  - Matriz ref. a moeda                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGACTB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local oSection1
Local oSection2 
Local oTotais

Local cDesc1 		:= OemToAnsi(STR0001) //"Este programa ira imprimir o Balancete de 2 Entidades "
Local cDesc2 		:= OemToansi(STR0002) //"fitrando o saldo pela terceira Entidade. Utilizar esse "
Local cDesc3		:= OemToAnsi(STR0003) //"relatorio, caso utilize C.C/Item/Cl.Valor."		

Local aTamCC    	:= TamSX3("CTT_CUSTO")
Local aTamCCRes 	:= TamSX3("CTT_RES")
Local aTamConta		:= TamSX3("CT1_CONTA")
Local aTamCtaRes	:= TamSX3("CT1_RES")
Local aCtbMoeda		:= {}
                                            
Local nDivide		:= 1

Local bCdEnt1		:= ""
Local bCdEnt1RES	:= ""
Local bCdEnt2		:= ""
Local bCdEnt2RES	:= ""

//"Balancete de 2 Entidades filtrada pela Terceira Entidade"
oReport := TReport():New(nomeProg,OemToAnsi(STR0004),cPerg,{|oReport| Pergunte(cPerg,.F.),Iif(F240Valid(@aCtbMoeda,@nDivide),ReportPrint(oReport,aCtbMoeda,nDivide),oReport:CancelPrint())},cDesc1+cDesc2+cDesc3)
oReport:SetLandScape(.T.)

// Sessao 1
oSection1 := TRSection():New( oReport, STR0038, {"cArqTmp"},/*aOrder*/,/*lLoadCells*/,/*lLoadOrder*/)	//"1a. Entidade Contábil"
oReport:SetTotalInLine(.F.)
oReport:EndPage(.T.)

TRCell():New(oSection1,"ENTID1"	, "cArqTmp", STR0031,/*Picture*/,aTamConta[1],/*lPixel*/,/*bCodeBlock*/)	// "CODIGO"
TRCell():New(oSection1,"DESCENT1", "cArqTmp",,/*Picture*/,,/*lPixel*/,/*bCodeBlock*/)

oSection1:Cell("DESCENT1"):HideHeader()

// Sessao 2
oSection2 := TRSection():New(oReport, STR0039,{"cArqTmp"},/*aOrder*/,/*lLoadCells*/,/*lLoadOrder*/)	//"2a. Entidade Contábil"

TRCell():New(oSection2,"ENTID2"	, "cArqTmp", STR0031,/*Picture*/,aTamConta[1],/*lPixel*/,/*bCodeBlock*/ ) // "CODIGO"       
TRCell():New(oSection2,"DESCENT2", "cArqTmp", STR0032,/*Picture*/,,/*lPixel*/,/*bCodeBlock*/)		// "D  E  S  C  R  I  C  A  O"
TRCell():New(oSection2,"SALDOANT", "cArqTmp", STR0033,/*Picture*/,TAM_VALOR	,/*lPixel*/,/*bCodeBlock*/,"RIGHT",,"RIGHT")	// "SALDO ANTERIOR"
TRCell():New(oSection2,"SALDODEB", "cArqTmp", STR0034,/*Picture*/,TAM_VALOR	,/*lPixel*/,/*bCodeBlock*/,"RIGHT",,"RIGHT")	// "DEBITO"
TRCell():New(oSection2,"SALDOCRD", "cArqTmp", STR0035,/*Picture*/,TAM_VALOR	,/*lPixel*/,/*bCodeBlock*/,"RIGHT",,"RIGHT")	// "CREDITO"
TRCell():New(oSection2,"MOVIMENTO","cArqTmp", STR0036	,/*Picture*/,TAM_VALOR	,/*lPixel*/,/*bCodeBlock*/,"RIGHT",,"RIGHT")	// "MOVIMENTO PERIODO"
TRCell():New(oSection2,"SALDOATU","cArqTmp", STR0037	,/*Picture*/,TAM_VALOR	,/*lPixel*/,/*bCodeBlock*/,"RIGHT",,"RIGHT")	// "SALDO ATUAL"

oSection2:SetTotalInLine(.F.)
oSection2:SetHeaderPage()
                                    	
oTotais := TRSection():New( oReport,STR0040,,, .F., .F. )	//"Total"

TRCell():New( oTotais, "TOT",,,/*Picture*/,78,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New( oTotais, "TOT_DEBITO"	,,,/*Picture*/,TAM_VALOR,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New( oTotais, "TOT_CREDITO",,,/*Picture*/,TAM_VALOR,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New( oTotais, "TOT_MOV",,,/*Picture*/,TAM_VALOR+1,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")

oTotais:Cell("TOT_DEBITO"):HideHeader()
oTotais:Cell("TOT_CREDITO"):HideHeader()
oTotais:Cell("TOT_MOV"):HideHeader()

Return oReport

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintº Autor ³ Cicero J. Silva    º Data ³  14/07/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Definicao do objeto do relatorio personalizavel e das      º±±
±±º          ³ secoes que serao utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,aCtbMoeda,nDivide)

Local oSection1 	:= oReport:Section(1)
Local oSection2		:= oReport:Section(2)
Local oTotais		:= oReport:Section(3)
Local cArqTmp   	:= ""

Local aSetOfBook 	:= CTBSetOf(mv_par12)	  
Local nDecimais 	:= DecimalCTB(aSetOfBook,mv_par14)
Local cDescMoeda 	:= aCtbMoeda[2]
Local cPicture 		:= aSetOfBook[4]
Local dDataLP  		:= mv_par30
Local dDataFim 		:= mv_par02
Local lPulaPag		:= (mv_par23==1)
Local lNormal1E		:= (mv_par24==1)
Local lNormal2E		:= (mv_par25==1)
Local lImpAntLP		:= (mv_par29==1)
Local lPrintZero	:= (mv_par27==1)
Local lVlrZerado	:= (mv_par13==1) 
Local lMov 			:= (mv_par22==1)
Local lPula	  		:= (mv_par26==1) 

Local nTamCC		:= (TamSX3("CTT_CUSTO")[1])
Local nTamItem		:= (TamSX3("CTD_ITEM")[1])
Local nTamClVl		:= (TamSX3("CTH_CLVL")[1])    
Local cConta		:= Space((TamSX3("CT1_CONTA")[1]))
Local nTamDesCC  	:= Len(CriaVar("CTT->CTT_DESC"+mv_par14))
Local nTamDesCta 	:= Len(CriaVar("CT1->CT1_DESC"+mv_par14))

Local cSegAte 	   	:= mv_par17 // Imprimir ate o Segmento?
Local nDigitAte		:= 0
Local cEntid1		:= ""
Local cEntid2		:= ""
Local cFiltroEnt	:= ""
Local cCodFilEnt	:= mv_par06 //Codigo de filtro da 3a. Entidade
Local cSayEnt1		:= ""
Local cSayEnt2		:= ""
Local cCustoIni		:= ""
Local cCustoFim		:= ""
Local cItemIni		:= ""
Local cItemFim		:= ""
Local cClVlIni		:= ""
Local cClVlFim		:= ""
Local nTotEnt1Db	:= 0
Local nTotEnt1Cr	:= 0                     
Local nTotEnt2Db	:= 0                     
Local nTotEnt2Cr	:= 0                     
Local cEnt1Ant		:= ""
Local cSepara1		:= ""
Local cSepara2		:= ""
Local cMascara1		:= ""
Local cMascara2		:= ""
Local lColDbCr 		:= If(cPaisLoc $ "RUS",.T.,.F.) // Disconsider cTipo in ValorCTB function, setting cTipo to empty
Local lRedStorn		:= If(cPaisLoc $ "RUS",SuperGetMV("MV_REDSTOR",.F.,.F.),.F.) // CAZARINI - 20/06/2017 - Parameter
Local nTotMov1		:= 0
Local nTotMov2		:= 0
Local bNormal		:= { || cArqTmp->NORMAL }

//Primeira Entidade
Do Case
	Case mv_par03 == 1
		cEntid1		:= 'CTT' //C.Custo
		cSayEnt1	:= CtbSayApro("CTT")	
		cCustoIni	:=	mv_par07 
		cCustoFim	:=	mv_par08
	Case mv_par03 == 2
		cEntid1		:= 'CTD' //Item
		cSayEnt1	:= CtbSayApro("CTD")
		cItemIni	:= mv_par07
		cItemFim	:= mv_par08                     
	Case mv_par03 == 3
		cEntid1	:= 'CTH' //Cl.Valor	
		cSayEnt1	:= CtbSayApro("CTH")	
		cClVlIni	:= mv_par07
		cClVlFim	:= mv_par08
EndCase

//Segunda Entidade
Do Case
	Case mv_par04 == 1
		cEntid2		:= 'CTT' //C.Custo
		cSayEnt2	:= CtbSayApro("CTT")		
		cCustoIni	:= mv_par09
		cCustoFim	:= mv_par10
		If lRedStorn
			bNormal := {|| Posicione("CTT",1,xFilial("CTT")+padr(cArqTmp->ENTID2,nTamCC),"CTT_NORMAL") }		
		Endif
	Case mv_par04 == 2
		cEntid2		:= 'CTD' //Item
		cSayEnt2	:= CtbSayApro("CTD")		
		cItemIni	:= mv_par09
		cItemFim	:= mv_par10
		If lRedStorn
			bNormal := {|| Posicione("CTD",1,xFilial("CTD")+padr(cArqTmp->ENTID2,nTamItem),"CTD_NORMAL") }		
		Endif
	Case mv_par04 == 3
		cEntid2		:= 'CTH' //Cl.Valor	
		cSayEnt2	:= CtbSayApro("CTH")		
		cClVlIni	:= mv_par09
		cClVlFim	:= mv_par10	
		If lRedStorn
			bNormal := {|| Posicione("CTH",1,xFilial("CTH")+padr(cArqTmp->ENTID2,nTamClVl),"CTH_NORMAL") }		
		Endif
EndCase       
	
//Arquivo a ser filtrado.                                                                       
Do Case
	Case (cEntid1 == 'CTT' .And. cEntid2 == 'CTD') .Or.(cEntid1 == 'CTD' .And. cEntid2 == 'CTT')  
		cFiltroEnt	:= 'CTH'                                     
		cClVlIni	:= Space(nTamClVl)
		cClVlFim	:= Replicate('Z',nTamClVl)
	Case (cEntid1 == 'CTT' .And. cEntid2 == 'CTH') .Or.(cEntid1 == 'CTH' .And. cEntid2 == 'CTT')  
		cFiltroEnt	:= 'CTD'
		cItemIni	:= Space(nTamItem)
		cItemFim	:= Replicate('Z',nTamItem)	
	Case (cEntid1 == 'CTD' .And. cEntid2 == 'CTH') .Or.(cEntid1 == 'CTH' .And. cEntid2 == 'CTD')   
		cFiltroEnt	:= 'CTT'                  
		cCustoIni	:= Space(nTamCC)
		cCustoFim	:= Replicate('Z',nTamCC)	
EndCase
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega titulo do relatorio de acordo com os parametros					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par11 == 1
	Titulo:=	OemToAnsi(STR0007)//"BALANCETE ANALITICO DE  "
ElseIf mv_par11 == 2
	Titulo:=	OemToAnsi(STR0008)//"BALANCETE SINTETICO DE  "
ElseIf mv_par11 == 3
	Titulo:=	OemToAnsi(STR0009)//"BALANCETE DE  "
EndIf

Titulo += Alltrim(Upper(cSayEnt1)) + " / " + Alltrim(Upper(cSayEnt2))
Titulo += 	OemToAnsi(STR0010) + DTOC(mv_par01) + OemToAnsi(STR0011) + Dtoc(mv_par02) + OemToAnsi(STR0012) + cDescMoeda

If mv_par16 > "1"			
	Titulo += " (" + Tabela("SL", mv_par16, .F.) + ")"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza pagina inicial e cabecalho customizado 						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:SetPageNumber(mv_par15) // Pagina Inicial
oReport:SetCustomText( { || CtCGCCabTR(,,,,,dDataFim,titulo,,,,,oReport) } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza conteudo das celulas das secoes        		        		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection2:Cell("SALDOANT"):SetBlock({|| ValorCTB(cArqTmp->SALDOANT ,,,TAM_VALOR,nDecimais,.T.,cPicture,Eval(bNormal),,,,,,lPrintZero,.F.)})
oSection2:Cell("SALDODEB"):SetBlock({|| ValorCTB(cArqTmp->SALDODEB ,,,TAM_VALOR,nDecimais,.F.,cPicture,Eval(bNormal),,,,,,lPrintZero,.F.,lColDbCr)})
oSection2:Cell("SALDOCRD"):SetBlock({|| ValorCTB(cArqTmp->SALDOCRD ,,,TAM_VALOR,nDecimais,.F.,cPicture,Eval(bNormal),,,,,,lPrintZero,.F.,lColDbCr)})
oSection2:Cell("SALDOATU"):SetBlock({|| ValorCTB(cArqTmp->SALDOATU ,,,TAM_VALOR,nDecimais,.T.,cPicture,Eval(bNormal),,,,,,lPrintZero,.F.)})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime coluna de movimentos                    		        		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lMov 
	oSection2:Cell("MOVIMENTO"):SetBlock({||ValorCTB(cArqTmp->MOVIMENTO,,,TAM_VALOR,nDecimais,.T.,cPicture,Eval(bNormal),,,,,,lPrintZero,.F.)})
Else
	oSection2:Cell("MOVIMENTO"):Disable()
	oTotais:Cell("TOT_MOV"):Disable()
EndIf

If lPulaPag
	oSection1:SetPageBreak(.T.)
EndIf
      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define salto de linha de acordo com o parametro "Salta linha sintetica?" ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection2:OnPrintLine( {|| ( IIf( lPula .And. (cTipoAnt == "1" .Or. (cArqTmp->TIPOENT2 == "1" .And. cTipoAnt == "2")), oReport:SkipLine(),NIL),;
								 cTipoAnt := cArqTmp->TIPOENT2 ) })

// Primeira Entidade
Do Case
	Case mv_par03 == 1
		nBook1		:= 6    
	Case mv_par03 == 2
		nBook1		:= 7         
	Case mv_par03 == 3
		nBook1	:= 8                    
EndCase
	
// Segunda Entidade
Do Case
	Case mv_par04 == 1
		nBook2		:= 6                       
	Case mv_par04 == 2
		nBook2		:= 7
	Case mv_par04 == 3
		nBook2		:= 8
EndCase       
	
cMascara1	:= IIF (Empty(aSetOfBook[nBook1]),"",RetMasCtb(aSetOfBook[nBook1],@cSepara1))// Mascara da Primeira Entidade
cMascara2	:= IIF (Empty(aSetOfBook[nBook2]),"",RetMasCtb(aSetOfBook[nBook2],@cSepara2))// Mascara da Segunda Entidade
                                        
oSection1:Cell("ENTID1"):SetTitle(Upper(cSayEnt1))
If lNormal1E                               
	oSection1:Cell("ENTID1"):SetBlock( {|| EntidadeCTB(cArqTmp->ENTID1,0,0,20,.F.,cMascara1,cSepara1,,,,,.F.) } )
Else
	oSection1:Cell("ENTID1"):SetBlock( {|| EntidadeCTB(cArqTmp->ENTRES1,0,0,20,.F.,cMascara1,cSepara1,,,,,.F.) } )
EndIf

If lNormal2E
	oSection2:Cell("ENTID2"):SetBlock( {|| Iif(cArqTmp->TIPOENT2=="1","","  ")+EntidadeCTB(cArqTmp->ENTID2,0,0,20,.F.,cMascara2,cSepara2,,,,,.F.) } )
Else
	oSection2:Cell("ENTID2"):SetBlock( {|| Iif(cArqTmp->TIPOENT2=="1","","  ")+EntidadeCTB(cArqTmp->ENTRES2,0,0,20,.F.,cMascara2,cSepara2,,,,,.F.) } )
EndIf                      

oSection1:Cell("DESCENT1"):SetSize(nTamDesCC)
oSection2:Cell("DESCENT2"):SetSize(nTamDesCta)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao							  	 	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
		CTGerPlan(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
		 mv_par01,mv_par02,"CTY","",cConta,cConta,cCustoIni,cCustoFim,cItemIni,cItemFim,;
		  cClVlIni,cClVlFim,mv_par14,mv_par16,aSetOfBook,mv_par18,;
		   mv_par19,mv_par20,mv_par21,!lMov,.F.,2,cEntid1,lImpAntLP,dDataLP,nDivide,lVlrZerado,;
		    cFiltroEnt,cCodFilEnt)},;
			 OemToAnsi(OemToAnsi(STR0015)),;  //"Criando Arquivo Tempor rio..."
			  OemToAnsi(STR0004)+Alltrim(Upper(cSayEnt1)) + " / " + Alltrim(Upper(cSayEnt2)))     //"Balancete Verificacao "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a impressao do relatorio                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("cArqTmp")
dbGotop()     

oReport:SetMeter(cArqTmp->(RecCount()))

//Se tiver parametrizado com Plano Gerencial, exibe a mensagem que o Plano Gerencial 
//nao esta disponivel e sai da rotina.
If !( RecCount() == 0 .And. !Empty(aSetOfBook[5]) )

	cEnt1Ant := cArqTmp->ENTID1

	Do While !Eof() .And. !oReport:Cancel()

	    oReport:IncMeter()

		If f240Fil(cSegAte, nDigitAte,cMascara2)
			dbSkip()
			Loop
		EndIF		

		//Imprime Section(1)
		oSection1:Init()       
     	oSection1:PrintLine()
	    oSection1:Finish()

     	oReport:ThinLine()    

		//Imprime Section(2)
   	 	oSection2:Init()

		Do While !Eof() .And. cEnt1Ant == cArqTmp->ENTID1

	     	oSection2:PrintLine()

			nTotEnt1Db	+= f240Soma("D",cSegAte)
			nTotEnt1Cr	+= f240Soma("C",cSegAte)
			nTotEnt2Db	+= f240Soma("D",cSegAte)
			nTotEnt2Cr	+= f240Soma("C",cSegAte)
			
			If cPaisLoc $ "RUS"
				nTotMov1	+= RedStorTt(nTotEnt1Db,nTotEnt1Cr,cArqTmp->TIPOENT2,cArqTmp->NORMAL,"T")
				nTotMov2	+= RedStorTt(nTotEnt2Db,nTotEnt2Cr,cArqTmp->TIPOENT2,cArqTmp->NORMAL,"T")
			Endif
			
			dbSkip()

		EndDo
	    oSection2:Finish()

            //Imprime o totalizador da entidade
		If (cEnt1Ant <> cArqTmp->ENTID1) .And. !Empty(cEnt1Ant)

			If mv_par24 == 2 .and. cArqTmp->TIPOENT1 == "2" //Se Imprime cod. reduzido da Entidade 1 e é analitica
				cTitEnt := EntidadeCTB(cEnt1RsAnt,0,0,20,.F.,cMascara1,cSepara1,,,,,.F.)
			Else //Se Imprime cod. normal do Item
				cTitEnt := EntidadeCTB(cEnt1Ant,0,0,20,.F.,cMascara1,cSepara1,,,,,.F.)
			Endif 			               

			oTotais:Cell("TOT"):SetTitle(OemToAnsi(STR0020)+ Upper(cSayEnt1)+ " : " + cTitEnt) 		//"T O T A I S  "			
			oTotais:Cell("TOT_DEBITO"	):SetBlock( { || ValorCTB(nTotEnt1Db,,,TAM_VALOR,nDecimais,.F.,cPicture,"1",,,,,,lPrintZero,.F.,lColDbCr) } )
			oTotais:Cell("TOT_CREDITO"):SetBlock( { || ValorCTB(nTotEnt1Cr,,,TAM_VALOR,nDecimais,.F.,cPicture,"2",,,,,,lPrintZero,.F.,lColDbCr) } )
			If lMov
				If lRedStorn
					nTotMov := nTotMov1
					oTotais:Cell("TOT_MOV"):SetBlock( { || ValorCTB(nTotMov,,,TAM_VALOR,nDecimais,.T.,cPicture,Iif(nTotMov<0,"1","2"),,,,,,lPrintZero,.F.,lColDbCr) } )
				Else
					nTotMov := (nTotEnt1Cr - nTotEnt1Db)
					If Round(NoRound(nTotMov,3),2) < 0
						oTotais:Cell("TOT_MOV"):SetBlock( { || ValorCTB(nTotMov,,,TAM_VALOR,nDecimais,.T.,cPicture,"1",,,,,,lPrintZero,.F.,lColDbCr) } )
					ElseIf Round(NoRound(nTotMov,3),2) >= 0
						oTotais:Cell("TOT_MOV"):SetBlock( { || ValorCTB(nTotMov,,,TAM_VALOR,nDecimais,.T.,cPicture,"2",,,,,,lPrintZero,.F.,lColDbCr) } )
					EndIf
				Endif
			EndIf
			
			oTotais:Init()
			oTotais:PrintLine()
			oTotais:Finish()

			nTotEnt1Db	:= 0
			nTotEnt1Cr	:= 0        
			nTotMov1	:= 0

		Endif	  

		If mv_par23 == 1 .And. ! Empty(cEnt1Ant)
			If cEnt1Ant <> cArqTmp->ENTID1 .And. !Eof() //Se o Item atual for diferente do Item anterior
			 	oReport:EndPage(.T.) // Quebra direto
			EndIf
		Endif
	 	cEnt1Ant := cArqTmp->ENTID1

	EndDo

	oTotais:Cell("TOT"):SetTitle(OemToAnsi(STR0019))  		//"T O T A I S  D O  P E R I O D O : "
	oTotais:Cell("TOT_DEBITO"	):SetBlock( { || ValorCTB(nTotEnt2Db,,,TAM_VALOR,nDecimais,.F.,cPicture,"1",,,,,,lPrintZero,.F.,lColDbCr) } )
	oTotais:Cell("TOT_CREDITO"):SetBlock( { || ValorCTB(nTotEnt2Cr,,,TAM_VALOR,nDecimais,.F.,cPicture,"2",,,,,,lPrintZero,.F.,lColDbCr) } )

	If lMov
		If lRedStorn
			nTotMov := nTotMov2
			If lMov
				oTotais:Cell("TOT_MOV"):SetBlock( { || ValorCTB(nTotMov,,,TAM_VALOR,nDecimais,.T.,cPicture,Iif(nTotMov<0,"1","2"),,,,,,lPrintZero,.F.,lColDbCr) } )
			EndIf
		Else
			nTotMov := (nTotEnt2Cr - nTotEnt2Db)
			If lMov
				If Round(NoRound(nTotMov,3),2) < 0
					oTotais:Cell("TOT_MOV"):SetBlock( { || ValorCTB(nTotMov,,,TAM_VALOR,nDecimais,.T.,cPicture,"1",,,,,,lPrintZero,.F.,lColDbCr) } )
				ElseIf Round(NoRound(nTotMov,3),2) >= 0
					oTotais:Cell("TOT_MOV"):SetBlock( { || ValorCTB(nTotMov,,,TAM_VALOR,nDecimais,.T.,cPicture,"2",,,,,,lPrintZero,.F.,lColDbCr) } )
				EndIf
			EndIf
		Endif
	EndIf
	
	oTotais:Init()
	oTotais:PrintLine()
	oTotais:Finish()

EndIf
	
dbSelectArea("cArqTmp")
Set Filter To
dbCloseArea()
If Select("cArqTmp") == 0
	Ferase(cArqTmp+GetDBExtension())
	FErase("cArqInd"+OrdBagExt())
EndIf	
dbselectArea("CT2")

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³f240Soma  ºAutor  ³Cicero J. Silva     º Data ³  24/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBR195                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function f240Soma(cTipo,cSegAte)

Local nRetValor		:= 0

	If mv_par11 == 1					// So imprime Sinteticas - Soma Sinteticas
		If cArqTmp->TIPOENT2 == "1" .And. cArqTmp->NIVEL1
			If cTipo == "D"
				nRetValor := cArqTmp->SALDODEB
			ElseIf cTipo == "C"
				nRetValor := cArqTmp->SALDOCRD
			EndIf
		EndIf
	Else								// Soma Analiticas
		If Empty(cSegAte)				//Se nao tiver filtragem ate o nivel
			If cArqTmp->TIPOENT2 == "2"
				If cTipo == "D"
					nRetValor := cArqTmp->SALDODEB
				ElseIf cTipo == "C"
					nRetValor := cArqTmp->SALDOCRD
				EndIf
			EndIf
		Else							//Se tiver filtragem, somo somente as sinteticas
			If cArqTmp->TIPOENT2 == "1" .And. cArqTmp->NIVEL1
				If cTipo == "D"
					nRetValor := cArqTmp->SALDODEB
				ElseIf cTipo == "C"
					nRetValor := cArqTmp->SALDOCRD
				EndIf
			EndIf
	   	Endif
	EndIf                     
	
Return nRetValor                                                                         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³f240Fil   ºAutor  ³Cicero J. Silva     º Data ³  24/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBR240                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function f240Fil(cSegAte, nDigitAte,cMascara2)

Local lDeixa	:= .F.
Local nCont    := 0

	If mv_par11 == 1					// So imprime Sinteticas
		If cArqTmp->TIPOENT2 == "2"
			lDeixa := .T.
		EndIf
	ElseIf mv_par11 == 2				// So imprime Analiticas
		If cArqTmp->TIPOENT2 == "1"
			lDeixa := .T.
		EndIf
	EndIf

	// Verifica Se existe filtragem Ate o Segmento
	//Filtragem ate o Segmento ( antigo nivel do SIGACON)		
	If !Empty(cSegAte)
		For nCont := 1 to Val(cSegAte)
			nDigitAte += Val(Subs(cMascara2,nCont,1))	
		Next
		If Len(Alltrim(cArqTmp->ENTID2)) > nDigitAte
			lDeixa := .T.
		Endif
	EndIf
	If mv_par11 == 2			// Saldos Zerados nao serao impressos
		If (Abs(cArqTmp->SALDOANT)+Abs(cArqTmp->SALDOATU)+Abs(cArqTmp->SALDODEB)+Abs(cArqTmp->SALDOCRD)) == 0
			lDeixa := .T.
		EndIf
	EndIf                                        

dbSelectArea("cArqTmp")

Return (lDeixa)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F240Valid ºAutor  ³ Gustavo Henrique   º Data ³  10/11/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Validar o preenchimento dos parametros apos confirmar o    º±±
±±º          ³ grupo de perguntas.                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Contabilidade Gerencial                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function f240Valid( aCtbMoeda, nDivide )

Local lOk := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
//³ Gerencial -> montagem especifica para impressao)			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ct040Valid(mv_par12) // Set Of Books
	lOk := .F.
EndIf 

If mv_par28 == 2			// Divide por cem
	nDivide := 100
ElseIf mv_par28 == 3		// Divide por mil
	nDivide := 1000
ElseIf mv_par28 == 4		// Divide por milhao
	nDivide := 1000000
EndIf	

If lOk
	aCtbMoeda  	:= CtbMoeda(mv_par14,nDivide) // Moeda?
   If Empty(aCtbMoeda[1])
      Help(" ",1,"NOMOEDA")
      lOk := .F.
   Endif
Endif           

If lOk                         
	//A 1a. Entidade nao pode ser igual a 2a.Entidade
	If mv_par03 == mv_par04 	
	    MsgAlert(OemToAnsi(STR0021))//"A segunda Entidade nao pode ser a mesma que a primeira Entidade!!!"
		lOk := .F.
	EndIf
EndIf 

If lOk
	If (mv_par03 == mv_par05) .Or. (mv_par04 == mv_par05)
		MsgAlert(OemToAnsi(STR0023))//"A Entidade a ser filtrada nao pode ser a mesma que a primeira e a segunda Entidade!!!"
		lOk	:= .F.
	EndIf                                       
EndIf

If lOk               
	// A pergunta de filtro nao pode ser vazia. 
	If Empty(mv_par05)
	    MsgAlert(OemToAnsi(STR0022))//"Favor Preencher a pergunta de Filtro 3a. Entidade..."
		lOk	:= .F.	
	Endif
EndIf

Return lOk

/*

------------------------------------------------------- RELESE 4 ---------------------------------------------------------------

*/

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Ctbr240R3³ Autor ³ Simone Mie Sato   	³ Data ³ 09.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Balancete 2 Entidades filtrada pela terceira Entidade	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Ctbr240R3      											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso 		 ³ SIGACTB      											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctbr240R3()

Local aSaveArea
Local aSetOfBook
Local aCtbMoeda		:= {}
Local cDesc1 		:= OemToAnsi(STR0001) //"Este programa ira imprimir o Balancete de 2 Entidades "
Local cDesc2 		:= OemToansi(STR0002) //"fitrando o saldo pela terceira Entidade. Utilizar esse "
Local cDesc3		:= OemToAnsi(STR0003) //"relatorio, caso utilize C.C/Item/Cl.Valor."		
LOCAL wnrel
LOCAL cString		:= "CTY"
Local titulo 		:= OemToAnsi(STR0004)//"Balancete de 2 Entidades filtrada pela Terceira Entidade"
Local lRet			:= .T.
Local nDivide		:= 1
Local lAtSlComp		:= Iif(GETMV("MV_SLDCOMP") == "S",.T.,.F.)
Local cMensagem		:= ""

PRIVATE nLastKey 	:= 0
PRIVATE cPerg	 	:= "CTR240"
PRIVATE aReturn 	:= { OemToAnsi(STR0015), 1,OemToAnsi(STR0016), 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
PRIVATE aLinha		:= {}
PRIVATE nomeProg  	:= "CTBR240"
PRIVATE Tamanho		:="M"

li 		:= 80
m_pag		:= 1         

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra tela de aviso - atualizacao de saldos				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMensagem := OemToAnsi(STR0027)+chr(13)  		//"Caso nao atualize os saldos compostos na"
cMensagem += OemToAnsi(STR0028)+chr(13)  		//"emissao dos relatorios(MV_SLDCOMP ='N'),"
cMensagem += OemToAnsi(STR0029)+chr(13)  		//"rodar a rotina de atualizacao de saldos "

IF !lAtSlComp
	If !MsgYesNo(cMensagem,OemToAnsi(STR0030))	//"ATEN€O"
		Return
	EndIf
Endif

Pergunte("CTR240",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros					  		     ³
//³ mv_par01				// Data Inicial              	       		 ³
//³ mv_par02				// Data Final                         		 ³
//³ mv_par03				// Primeira Entidade                   	 	 ³
//³ mv_par04				// Segunda Entidade					   		 ³
//³ mv_par05 				// Entidade a ser filtrada           	 	 ³
//³ mv_par06 				// Codigo da Entidade Filtrada       	 	 ³
//³ mv_par07				// Da 1a. Entidade                     	 	 ³
//³ mv_par08				// Ate 1a. Entidade					   		 ³
//³ mv_par09				// Da 2a. Entidade                     	 	 ³
//³ mv_par10 				// Ate 2a. Entidade					   		 ³
//³ mv_par11				// Imprime Entidade:Sintet/Analit/Ambas      ³
//³ mv_par12				// Set Of Books				    	  		 ³
//³ mv_par13				// Saldos Zerados?			     	  		 ³
//³ mv_par14				// Moeda?          			     	  		 ³
//³ mv_par15				// Pagina Inicial  		     		  		 ³
//³ mv_par16				// Saldos? Reais / Orcados	/Gerenciais	  	 ³
//³ mv_par17				// Imprimir ate o Segmento?			   	 	 ³
//³ mv_par18				// Filtra Segmento?					   		 ³
//³ mv_par19				// Conteudo Inicial Segmento?		   		 ³
//³ mv_par20				// Conteudo Final Segmento?		       	 	 ³
//³ mv_par21				// Conteudo Contido em?				  		 ³
//³ mv_par22				// Imprime Movimento do Mes           		 ³
//³ mv_par23				// Pula Pagina                        		 ³
//³ mv_par24				// Imprime Cod. 1a. Entidade?Normal/Reduzido ³
//³ mv_par25				// Imprime Cod. 2a. Entidade?Normal/Reduzido ³
//³ mv_par26				// Salta linha sintetica?              		 ³
//³ mv_par27 				// Imprime Valor 0.00?                	  	 ³
//³ mv_par28 				// Divide por?                         		 ³
//³ mv_par29				// Posicao Ant. L/P? Sim / Nao        		 ³
//³ mv_par30				// Data Lucros/Perdas?                 		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel	:= "CTBR240"            //Nome Default do relatorio em Disco
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
//³ Gerencial -> montagem especifica para impressao)			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ct040Valid(mv_par12)
	lRet := .F.
Else
   aSetOfBook := CTBSetOf(mv_par12)
Endif
                                                                         
If mv_par28 == 2			// Divide por cem
	nDivide := 100
ElseIf mv_par28 == 3		// Divide por mil
	nDivide := 1000
ElseIf mv_par28 == 4		// Divide por milhao
	nDivide := 1000000
EndIf	

If lRet
	aCtbMoeda  	:= CtbMoeda(mv_par14,nDivide)
	If Empty(aCtbMoeda[1])                        
      Help(" ",1,"NOMOEDA")
      lRet := .F.
   Endif
Endif                     

If lRet                         
	//A 1a. Entidade nao pode ser igual a 2a.Entidade
	If mv_par03 == mv_par04 	
	    MsgAlert(OemToAnsi(STR0021))//"A segunda Entidade nao pode ser a mesma que a primeira Entidade!!!"
	    lRet	:= .F.
	EndIf
EndIf                 
	
If lRet
	If (mv_par03 == mv_par05) .Or. (mv_par04 == mv_par05)
		MsgAlert(OemToAnsi(STR0023))//"A Entidade a ser filtrada nao pode ser a mesma que a primeira e a segunda Entidade!!!"
		lRet	:= .F.
	EndIf                                       
EndIf

If lRet               
	// A pergunta de filtro nao pode ser vazia. 
	If Empty(mv_par05)
	    MsgAlert(OemToAnsi(STR0022))//"Favor Preencher a pergunta de Filtro 3a. Entidade..."
		lRet	:= .F.	
	Endif
EndIf

If !lRet
	dbClearFilter()
	Return
EndIf

//SetDefault(aReturn,cString)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

RptStatus({|lEnd| CTR240Imp(@lEnd,wnRel,cString,aSetOfBook,aCtbMoeda,nDivide)})

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTR240IMP ³ Autor ³ Simone Mie Sato       ³ Data ³ 03.09.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime relatorio -> Balancete 2 Ent. filtrada pela 3a.	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTR24OImp(lEnd,wnRel,cString,aSetOfBook,aCtbMoeda,cSayItem,³±±
±±³          ³ cSayClVl)												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd			= Acao do CodeBlock                           ³±±
±±³			 ³ WnRel		= Titulo do Relatorio					      ³±±
±±³			 ³ cString		= Mensagem						              ³±±
±±³			 ³ aSetOfBook	= Registro de Config. Livros   		          ³±±
±±³			 ³ aCtbMoeda	= Registro ref. a moeda escolhida             ³±±
±±³			 ³ nDivide 		= Fator de Divisao     						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CTR240Imp(lEnd,WnRel,cString,aSetOfBook,aCtbMoeda,nDivide)

Local CbCont			:= 0
Local limite			:= 132
Local nDecimais  	
Local nTamConta			:= (TAMSX3("CT1_CONTA")[1])
Local nTamCC			:= (TAMSX3("CTT_CUSTO")[1])
Local nTamItem			:= (TAMSX3("CTD_ITEM")[1])
Local nTamClVl			:= (TAMSX3("CTH_CLVL")[1])
Local nDigitAte			:= 0
Local nTotEnt1Db		:= 0
Local nTotEnt1Cr		:= 0
Local nTotEnt2Db		:= 0
Local nTotEnt2Cr		:= 0
Local nBook1			:= 0
Local nBook2			:= 0
Local nTotMov			:= 0
Local nCont				:= 0

Local CbTxt		 		:= Space(10)
Local cabec1  			:= ""
Local cabec2			:= ""
Local cPicture
Local cDescMoeda    
Local cMascara1 		:= ""
Local cMascara2			:= ""           
Local cSepara1			:= ""
Local cSepara2			:= ""
Local cEnt1Ant			:= ""
Local cEnt1RsAnt		:= "" 
Local cConta			:= Space(nTamConta)
Local cSegAte 	    	:= mv_par17
Local cArqTmp   		:= ""
Local cEntid1			:= ""
Local cEntid2			:= ""
Local cFiltroEnt		:= ""
Local cCodFilEnt		:= mv_par06 //Codigo de filtro da 3a. Entidade
Local cSayEnt1			:= ""
Local cSayEnt2			:= ""
Local cCustoIni			:= ""
Local cCustoFim			:= ""
Local cItemIni			:= ""
Local cItemFim			:= ""
Local cClVlIni			:= ""
Local cClVlFim			:= ""

Local lFirstPage		:= .T.
Local l132				:= .T.
Local lPula	  			:= Iif(mv_par26==1,.T.,.F.) 
Local lPrintZero		:= Iif(mv_par27==1,.T.,.F.)
Local lImpAntLP			:= Iif(mv_par29 == 1,.T.,.F.)
Local lJaPulou			:= .F.
Local lVlrZerado		:= Iif(mv_par13==1,.T.,.F.) 

Local aColunas

Local dDataLP  		:= mv_par30
Local dDataFim 		:= mv_par02

Local cTipo         := ""

cDescMoeda 	:= aCtbMoeda[2]
nDecimais 	:= DecimalCTB(aSetOfBook,mv_par14)

//Primeira Entidade
Do Case
Case mv_par03 == 1
	cEntid1		:= 'CTT' //C.Custo
	nBook1		:= 6    
	cSayEnt1	:= CtbSayApro("CTT")	
	cCustoIni	:=	mv_par07 
	cCustoFim	:=	mv_par08
Case mv_par03 == 2
	cEntid1		:= 'CTD' //Item
	nBook1		:= 7         
	cSayEnt1	:= CtbSayApro("CTD")
	cItemIni	:= mv_par07
	cItemFim	:= mv_par08
Case mv_par03 == 3
	cEntid1	:= 'CTH' //Cl.Valor	
	nBook1	:= 8                    
	cSayEnt1	:= CtbSayApro("CTH")	
	cClVlIni	:= mv_par07
	cClVlFim	:= mv_par08
EndCase

//Segunda Entidade
Do Case
Case mv_par04 == 1
	cEntid2		:= 'CTT' //C.Custo
	nBook2		:= 6                       
	cSayEnt2	:= CtbSayApro("CTT")		
	cCustoIni	:= mv_par09
	cCustoFim	:= mv_par10
Case mv_par04 == 2
	cEntid2		:= 'CTD' //Item
	nBook2		:= 7
	cSayEnt2	:= CtbSayApro("CTD")		
	cItemIni	:= mv_par09
	cItemFim	:= mv_par10
Case mv_par04 == 3
	cEntid2		:= 'CTH' //Cl.Valor	
	nBook2		:= 8
	cSayEnt2	:= CtbSayApro("CTH")		
	cClVlIni	:= mv_par09
	cClVlFim	:= mv_par10	
EndCase       

//Arquivo a ser filtrado.                                                                       
Do Case
Case (cEntid1 == 'CTT' .And. cEntid2 == 'CTD') .Or.(cEntid1 == 'CTD' .And. cEntid2 == 'CTT')  
	cFiltroEnt	:= 'CTH'                                     
	cClVlIni	:= Space(nTamClVl)
	cClVlFim	:= Replicate('Z',nTamClVl)
Case (cEntid1 == 'CTT' .And. cEntid2 == 'CTH') .Or.(cEntid1 == 'CTH' .And. cEntid2 == 'CTT')  
	cFiltroEnt	:= 'CTD'
	cItemIni	:= Space(nTamItem)
	cItemFim	:= Replicate('Z',nTamItem)	
Case (cEntid1 == 'CTD' .And. cEntid2 == 'CTH') .Or.(cEntid1 == 'CTH' .And. cEntid2 == 'CTD')   
	cFiltroEnt	:= 'CTT'                  
	cCustoIni	:= Space(nTamCC)
	cCustoFim	:= Replicate('Z',nTamCC)	
EndCase

// Mascara da Primeira Entidade
If Empty(aSetOfBook[nBook1])
	cMascara1 := ""
Else
	cMascara1 := RetMasCtb(aSetOfBook[nBook1],@cSepara1)
EndIf

// Mascara da Segunda Entidade
If Empty(aSetOfBook[nBook2])
	cMascara2 := ""
Else
	cMascara2 := RetMasCtb(aSetOfBook[nBook2],@cSepara2)
EndIf

cPicture 		:= aSetOfBook[4]

If mv_par22 == 1 // Se imprime saldo movimento do periodo
	cabec1 := OemToAnsi(STR0005)  //"|  CODIGO              |   D  E  S  C  R  I  C  A  O    |   SALDO ANTERIOR  |    DEBITO     |    CREDITO   | MOVIMENTO DO PERIODO |   SALDO ATUAL    |"
	tamanho := "G"
	limite	:= 220        
	l132	:= .F.
Else	
	cabec1 := OemToAnsi(STR0006)  //"|  CODIGO               |   D  E  S  C  R  I  C  A  O    |   SALDO ANTERIOR  |      DEBITO    |      CREDITO   |   SALDO ATUAL     |"
Endif                                                            

SetDefault(aReturn,cString,,,Tamanho)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega titulo do relatorio de acordo com os parametros		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par11 == 1
	Titulo:=	OemToAnsi(STR0007)//"BALANCETE ANALITICO DE  "
ElseIf mv_par11 == 2
	Titulo:=	OemToAnsi(STR0008)//"BALANCETE SINTETICO DE  "
ElseIf mv_par11 == 3
	Titulo:=	OemToAnsi(STR0009)//"BALANCETE DE  "
EndIf

Titulo += Alltrim(Upper(cSayEnt1)) + " / " + Alltrim(Upper(cSayEnt2))
Titulo += 	OemToAnsi(STR0010) + DTOC(mv_par01) + OemToAnsi(STR0011) + Dtoc(mv_par02) + ;
				OemToAnsi(STR0012) + cDescMoeda

If mv_par16 > "1"			
	Titulo += " (" + Tabela("SL", mv_par16, .F.) + ")"
Endif

#DEFINE 	COL_SEPARA1			1
#DEFINE 	COL_CLVL  			2
#DEFINE 	COL_SEPARA2			3
#DEFINE 	COL_DESCRICAO		4
#DEFINE 	COL_SEPARA3			5
#DEFINE 	COL_SALDO_ANT     	6
#DEFINE 	COL_SEPARA4			7
#DEFINE 	COL_VLR_DEBITO    	8
#DEFINE 	COL_SEPARA5			9 
#DEFINE 	COL_VLR_CREDITO   	10
#DEFINE 	COL_SEPARA6			11
#DEFINE 	COL_MOVIMENTO 		12
#DEFINE 	COL_SEPARA7			13                                                                                       
#DEFINE 	COL_SALDO_ATU 		14
#DEFINE 	COL_SEPARA8			15

If l132
	aColunas := { 000,001, 024, 025, 057,058, 077, 078, 094, 095, 111, , , 112, 131 }
Else
	aColunas := { 000,001, 030, 032, 080,082, 112, 114, 131, 133, 151, 153, 183,185,219}
Endif
                                                      
m_pag := mv_par15
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
				CTGerPlan(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
				mv_par01,mv_par02,"CTY","",cConta,cConta,cCustoIni,cCustoFim,cItemIni,cItemFim,;
				cClVlIni,cClVlFim,mv_par14,mv_par16,aSetOfBook,mv_par18,;
				mv_par19,mv_par20,mv_par21,l132,.F.,2,cEntid1,lImpAntLP,dDataLP,nDivide,lVlrZerado,;
				cFiltroEnt,cCodFilEnt)},;				
				OemToAnsi(OemToAnsi(STR0015)),;  //"Criando Arquivo Tempor rio..."
				OemToAnsi(STR0004)+Alltrim(Upper(cSayEnt1)) + " / " + Alltrim(Upper(cSayEnt2)))     //"Balancete Verificacao "
				
// Verifica Se existe filtragem Ate o Segmento
If !Empty(cSegAte)
	For nCont := 1 to Val(cSegAte)
		nDigitAte += Val(Subs(cMascara2,nCont,1))	
	Next
EndIf				

If Select("cArqTmp") <= 0
	Return
Endif				
							
dbSelectArea("cArqTmp")
dbSetOrder(1)
dbGoTop()        

//Se tiver parametrizado com Plano Gerencial, exibe a mensagem que o Plano Gerencial 
//nao esta disponivel e sai da rotina.
If RecCount() == 0 .And. !Empty(aSetOfBook[5])                                       
	dbCloseArea()
	FErase(cArqTmp+GetDBExtension())
	FErase("cArqInd"+OrdBagExt())
	Return
Endif


SetRegua(RecCount())

While !Eof()

	If lEnd
		@Prow()+1,0 PSAY OemToAnsi(STR0017)   //"***** CANCELADO PELO OPERADOR *****"
		Exit
	EndIF

	IncRegua()

	******************** "FILTRAGEM" PARA IMPRESSAO *************************

	If mv_par11 == 1					// So imprime Sinteticas
		If TIPOENT2 == "2"
			dbSkip()
			Loop
		EndIf
	ElseIf mv_par11 == 2				// So imprime Analiticas
		If TIPOENT2 == "1"
			dbSkip()
			Loop
		EndIf
	EndIf

	If mv_par11 == 2						// Saldos Zerados nao serao impressos
		If (Abs(SALDOANT)+Abs(SALDOATU)+Abs(SALDODEB)+Abs(SALDOCRD)) == 0
			dbSkip()
			Loop
		EndIf
	EndIf                                        
	

	//Filtragem ate o Segmento ( antigo nivel do SIGACON)		
	If !Empty(cSegAte)
		If Len(Alltrim(ENTID2)) > nDigitAte
			dbSkip()
			Loop
		Endif
	EndIf
	

	************************* ROTINA DE IMPRESSAO *************************
	If li > 58 
		If !lFirstPage 
			@ Prow()+1,00 PSAY	Replicate("-",limite)
		EndIf
		CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
		lFirstPage := .F.		
	Endif                 

	If (cEnt1Ant <> cArqTmp->ENTID1) .And. ! Empty(cEnt1Ant)
		@li,00 PSAY	Replicate("-",limite)
		li++
		@li,0 PSAY "|"          			
		@li,aColunas[COL_CLVL] PSAY OemToAnsi(STR0020)+ Upper(cSayEnt1)+ " : " 		//"T O T A I S  "			
		If mv_par24 == 2 .and. TIPOENT1 == "2" //Se Imprime cod. reduzido da Entidade 1 e é analitica
			EntidadeCTB(cEnt1RsAnt,li,aColunas[COL_DESCRICAO]+5,20,.F.,cMascara1,Separa1)			
		Else //Se Imprime cod. normal do Item
			EntidadeCTB(cEnt1Ant,li,aColunas[COL_DESCRICAO]+5,20,.F.,cMascara1,cSepara1)					
		Endif 			
		@ li,aColunas[COL_SEPARA4] PSAY "|"
		ValorCTB(nTotEnt1Db,li,aColunas[COL_VLR_DEBITO],16,nDecimais,.F.,cPicture,"1" , , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA5] PSAY "|"
		ValorCTB(nTotEnt1Cr,li,aColunas[COL_VLR_CREDITO],16,nDecimais,.F.,cPicture,"2" , , , , , ,lPrintZero)			
		@ li,aColunas[COL_SEPARA6] PSAY "|"
		If !l132
			nTotMov := nTotMov + (nTotEnt1Cr - nTotEnt1Db)
			If Round(NoRound(nTotMov,3),2) < 0
				ValorCTB(nTotMov,li,aColunas[COL_MOVIMENTO],17,nDecimais,.T.,cPicture,"1", , , , , ,lPrintZero)
			ElseIf Round(NoRound(nTotMov,3),2) > 0
				ValorCTB(nTotMov,li,aColunas[COL_MOVIMENTO],17,nDecimais,.T.,cPicture,"2", , , , , ,lPrintZero)
            EndIf
			@ li,aColunas[COL_SEPARA7] PSAY "|"	
		Endif		
		@ li,aColunas[COL_SEPARA8] PSAY "|"
		nTotMov		:= 0	
		nTotEnt1Db	:= 0
		nTotEnt1Cr	:= 0                     
		li++                             
	Endif	  
	
	If mv_par23 == 1 .And. ! Empty(cEnt1Ant)
		If cEnt1Ant <> cArqTmp->ENTID1 //Se o Item atual for diferente do Item anterior
			li 	:= 60
		EndIf
	Endif
	
	If li > 58 
		If !lFirstPage 
			@ Prow()+1,00 PSAY	Replicate("-",limite)
		EndIf
		CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
		lFirstPage := .F.		
	Endif                        
	
	//Se mudar de entidade  contabil  
	If ENTID1 <> cEnt1Ant
		//Imprime titulo do item
		@li,00 PSAY REPLICATE("-",limite)					
		li++
		@ li,aColunas[COL_SEPARA1] PSAY "|"
		@ li,aColunas[COL_CLVL]+4 PSAY Upper(cSayEnt1)+ " : " 
		If mv_par24 == 2 .and. TIPOENT1 == "2"  //Se Imprime cod. Reduzido da Entidade 1 e é analitica
			EntidadeCTB(ENTRES1,li,aColunas[COL_CLVL]+20,20,.F.,cMascara1,cSepara1)			
		Else                                                                                
			EntidadeCTB(ENTID1,li,aColunas[COL_CLVL]+20,20,.F.,cMascara1,cSepara1)			
		Endif		
		@ li,aColunas[COL_SEPARA8] PSAY "|"		
		li++                                               
		@li,00 PSAY REPLICATE("-",limite)					
		li++
	Endif
	
	@ li,aColunas[COL_SEPARA1] PSAY "|"
	If mv_par25 == 2 //Codigo Reduzido da Segunda Entidade
		If TIPOENT2 == '1'   // Se for sintetica
			EntidadeCTB(ENTID2,li,aColunas[COL_CLVL],20,.F.,cMascara1,cSepara1)		
		Else  //desloca 2 posicoes                                                                          
			EntidadeCTB(ENTRES2,li,aColunas[COL_CLVL]+2,20,.F.,cMascara1,cSepara1)		
		EndIf
	Else	//Codigo Normal		
		If TIPOENT2 == '1'
			EntidadeCTB(ENTID2,li,aColunas[COL_CLVL],20,.F.,cMascara2,cSepara2)
		Else //desloca 2 posicoes                                                                      
			EntidadeCTB(ENTID2,li,aColunas[COL_CLVL]+2,20,.F.,cMascara2,cSepara2)
		EndIf		
	Endif	
	@ li,aColunas[COL_SEPARA2] PSAY "|"
	@ li,aColunas[COL_DESCRICAO] PSAY Substr(DESCENT2,1,31)
	@ li,aColunas[COL_SEPARA3] PSAY "|"
	ValorCTB(SALDOANT,li,aColunas[COL_SALDO_ANT],17,nDecimais,.T.,cPicture,NORMAL , , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA4] PSAY "|"
	ValorCTB(SALDODEB,li,aColunas[COL_VLR_DEBITO],16,nDecimais,.F.,cPicture,NORMAL , , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA5] PSAY "|"
	ValorCTB(SALDOCRD,li,aColunas[COL_VLR_CREDITO],16,nDecimais,.F.,cPicture,NORMAL , , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA6] PSAY "|"
	If !l132
		ValorCTB(MOVIMENTO,li,aColunas[COL_MOVIMENTO],17,nDecimais,.T.,cPicture,NORMAL , , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA7] PSAY "|"	
	Endif
	ValorCTB(SALDOATU,li,aColunas[COL_SALDO_ATU],17,nDecimais,.T.,cPicture,NORMAL , , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA8] PSAY "|"
	lJaPulou := .F.
	If lPula .And. TIPOENT2 == "1"				// Pula linha entre sinteticas
		li++
		@ li,aColunas[COL_SEPARA1] PSAY "|"
		@ li,aColunas[COL_SEPARA2] PSAY "|"
		@ li,aColunas[COL_SEPARA3] PSAY "|"	
		@ li,aColunas[COL_SEPARA4] PSAY "|"
		@ li,aColunas[COL_SEPARA5] PSAY "|"
		@ li,aColunas[COL_SEPARA6] PSAY "|"
		If !l132  
			@ li,aColunas[COL_SEPARA7] PSAY "|"
			@ li,aColunas[COL_SEPARA8] PSAY "|"
		Else
			@ li,aColunas[COL_SEPARA8] PSAY "|"
		EndIf	
		li++
		lJaPulou := .T.
	Else
		li++
	EndIf			

	************************* FIM   DA  IMPRESSAO *************************

	If mv_par11 == 1					// So imprime Sinteticas - Soma Sinteticas
		If TIPOENT2 == "1"
			If NIVEL1
				nTotEnt1Db	+= SALDODEB
				nTotEnt1Cr	+= SALDOCRD				
				nTotEnt2Db 	+= SALDODEB
				nTotEnt2Cr	+= SALDOCRD				
			EndIf
		EndIf
	Else								// Soma Analiticas
		If Empty(cSegAte)				//Se nao tiver filtragem ate o nivel
			If TIPOENT2 == "2"
				nTotEnt1Db	+= SALDODEB
				nTotEnt1Cr	+= SALDOCRD				
				nTotEnt2Db 	+= SALDODEB
				nTotEnt2Cr	+= SALDOCRD				
			EndIf
		Else							//Se tiver filtragem, somo somente as sinteticas
			If TIPOENT2 == "1"
				If NIVEL1
					nTotEnt1Db	+= SALDODEB
					nTotEnt1Cr	+= SALDOCRD				
					nTotEnt2Db 	+= SALDODEB
					nTotEnt2Cr	+= SALDOCRD				
				EndIf
			EndIf
    	Endif
	EndIf                     
	cEnt1Ant 	:= cArqTmp->ENTID1
	cEnt1Rsant	:= cArqTmp->ENTRES1
	cTipo       := cArqTmp->TIPOENT1
	
	dbSkip()	
	If lPula .And. TIPOENT2 == "1" 			// Pula linha entre sinteticas
		If !lJaPulou
			@ li,aColunas[COL_SEPARA1] PSAY "|"
			@ li,aColunas[COL_SEPARA2] PSAY "|"
			@ li,aColunas[COL_SEPARA3] PSAY "|"	
			@ li,aColunas[COL_SEPARA4] PSAY "|"
			@ li,aColunas[COL_SEPARA5] PSAY "|"
			@ li,aColunas[COL_SEPARA6] PSAY "|"
			If !l132  
				@ li,aColunas[COL_SEPARA7] PSAY "|"
				@ li,aColunas[COL_SEPARA8] PSAY "|"
			Else
				@ li,aColunas[COL_SEPARA8] PSAY "|"
			EndIf	
			li++
		EndIf	
	EndIf

	
EndDO

If li > 50
	If !lFirstPage 
		@ Prow()+1,00 PSAY	Replicate("-",limite)
	EndIf                                        
	CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
Endif                        

//Imprime o total do ultimo item a ser impresso.
@li,00 PSAY	Replicate("-",limite)
li++
@li,0 PSAY "|"          			
@li,aColunas[COL_CLVL]  PSAY OemToAnsi(STR0020)+ Upper(cSayEnt1)+ " : " 		//"T O T A I S  "
If mv_par24 == 2 .and. cTipo == "2"	//Se Imprime cod. reduzido da Entidade 1 e é analitica
	EntidadeCTB(cEnt1RsAnt,li,aColunas[COL_DESCRICAO]+5,20,.F.,cMascara1,cSepara1)			
Else //Se Imprime cod. normal do Item
	EntidadeCTB(cEnt1Ant,li,aColunas[COL_DESCRICAO]+5,20,.F.,cMascara1,cSepara1)					
Endif 
@ li,aColunas[COL_SEPARA4] PSAY "|"
ValorCTB(nTotEnt1Db,li,aColunas[COL_VLR_DEBITO],16,nDecimais,.F.,cPicture,"1" , , , , , ,lPrintZero)
@ li,aColunas[COL_SEPARA5] PSAY "|"
ValorCTB(nTotEnt1Cr,li,aColunas[COL_VLR_CREDITO],16,nDecimais,.F.,cPicture,"2" , , , , , ,lPrintZero)			
@ li,aColunas[COL_SEPARA6] PSAY "|"  
If !l132	
	nTotMov := nTotMov + (nTotEnt1Cr - nTotEnt1Db)
	If Round(NoRound(nTotMov,3),2) < 0
		ValorCTB(nTotMov,li,aColunas[COL_MOVIMENTO],17,nDecimais,.T.,cPicture,"1", , , , , ,lPrintZero)
	ElseIf Round(NoRound(nTotMov,3),2) > 0
		ValorCTB(nTotMov,li,aColunas[COL_MOVIMENTO],17,nDecimais,.T.,cPicture,"2", , , , , ,lPrintZero)
	EndIf
	@li,aColunas[COL_SEPARA7] PSAY "|"	
EndIf		
@ li,aColunas[COL_SEPARA8] PSAY "|"
li++
nTotEnt1Db	:= 0
nTotEnt1Cr	:= 0                                 
nTotMov		:= 0	


IF li != 80 .And. !lEnd
	@li,00 PSAY REPLICATE("-",limite)
	li++
	@li,0 PSAY "|"          			
	@li,aColunas[COL_CLVL]  PSAY OemToAnsi(STR0019)  		//"T O T A I S  D O  P E R I O D O : "
	@ li,aColunas[COL_SEPARA4] PSAY "|"	
	ValorCTB(nTotEnt2Db,li,aColunas[COL_VLR_DEBITO],16,nDecimais,.F.,cPicture,"1" , , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA5] PSAY "|"
	ValorCTB(nTotEnt2Cr,li,aColunas[COL_VLR_CREDITO],16,nDecimais,.F.,cPicture,"2" , , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA6] PSAY "|"
	If !l132	
		nTotMov := nTotMov + (nTotEnt2Cr - nTotEnt2Db)
		If Round(NoRound(nTotMov,3),2) < 0
			ValorCTB(nTotMov,li,aColunas[COL_MOVIMENTO],17,nDecimais,.T.,cPicture,"1", , , , , ,lPrintZero)
		ElseIf Round(NoRound(nTotMov,3),2) > 0
			ValorCTB(nTotMov,li,aColunas[COL_MOVIMENTO],17,nDecimais,.T.,cPicture,"2", , , , , ,lPrintZero)
		EndIf
		@li,aColunas[COL_SEPARA7] PSAY "|"	
	EndIf			
	@ li,aColunas[COL_SEPARA8] PSAY "|"
	li++
	@li,00 PSAY REPLICATE("-",limite)
	li++
	@li,0 PSAY " "
	If !lExterno
		roda(cbcont,cbtxt,"M")
		dbClearFilter()
	EndIf		
EndIF

If aReturn[5] = 1
	Set Printer To
	Commit
	Ourspool(wnrel)
EndIf

dbSelectArea("cArqTmp")
dbClearFilter()
dbCloseArea()
Ferase(cArqTmp+GetDBExtension())
FErase("cArqInd"+OrdBagExt())
dbselectArea("CT2")

MS_FLUSH()

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CtbSX1Opc   ³ Autor ³ Simone Mie Sato      ³ Data ³ 10.05.2002		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chama a tela de Entidade de acordo com a opcao escolhida      		³±±
±±³          ³ pelo usuario no parametro.                                 			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtbSX1Opc()                                                   	    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCtb                                                   			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cGrupo 		= Informa qual o grupo do SX1 a ser atualizado    	    ³±±
±±³          ³ cOrdAtu1  	= Ordem da Pergunta atual				          	    ³±±
±±³          ³ cOrdRet1  	= Ordem da Pergunta a ser atualizada.(1)			    ³±±
±±³ 		 ³ cOrdRet2   	= Ordem da Pergunta a ser atualizada.(2)	      	    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbSX1Opc(cGrupo,nOrdAtu1,cOrdRet1,cOrdRet2,nTotret)

Local aSaveArea	:= GetArea()

Local nMvParAtu	:= &('mv_par'+StrZero(nOrdAtu1,2))	//Conteudo do Parametro atual.
Local cPerg1	:= ""
Local cPerg2	:= ""          
Local cRetorno1	:= ""
Local cRetorno2	:= ""

cOrdRet1	:= Iif(cOrdRet1 == Nil,"",cOrdRet1)
cOrdRet2	:= Iif(cOrdRet2 == Nil,"",cOrdRet2)

Do Case
Case nMvParAtu 	== 1 	//Se for Centro de Custo
	cSayEnt		:= UPPER(Alltrim(CtbsayApro("CTT")))                  
	cF3			:= "CTT" 
	cRetorno1	:= Space(TAMSX3("CTT_CUSTO")[1])
	cRetorno2	:= Space(TAMSX3("CTT_CUSTO")[1])
Case nMvParAtu	== 2	//Se for Item Contabil
	cSayEnt	:= UPPER(Alltrim(CtbsayApro("CTD")))	
	cF3		:= "CTD"                             
	cRetorno1	:= Space(TAMSX3("CTD_ITEM")[1]) 
	cRetorno2	:= Space(TAMSX3("CTD_ITEM")[1])		
Case nMvParAtu == 3		//Se for Classe de Valor
	cSayEnt	:= UPPER(Alltrim(CtbsayApro("CTH")))
	cF3		:= "CTH"                     
	cRetorno1	:= Space(TAMSX3("CTH_CLVL")[1]) 
	cRetorno2	:= Space(TAMSX3("CTH_CLVL")[1])		
EndCase	

If empty(cOrdRet2)
	cPerg1	:= cSayEnt + "?"
	cPerg2	:= ""
Else
	cPerg1	:= cSayEnt + OemToAnsi(STR0024)+ "?"	//DE
	cPerg2	:= cSayEnt + OemToAnsi(STR0025)+ "?"	//ATE
EndIf

CtbOpcao(@cRetorno1,@cRetorno2,cSayEnt,cPerg1,cPerg2,cF3,nTotRet,cGrupo,cOrdRet1,cOrdRet2)

If !Empty(cRetorno1)
	&("mv_par"+StrZero(cOrdRet1,2)) 	:= cRetorno1
EndIf
If !Empty(cRetorno2)
	If nTotret	== 2
		&("mv_par"+StrZero(cOrdRet2,2))		:= cRetorno2
	EndIf
EndIf

RestArea(aSaveArea)

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CtbOpcao    ³ Autor ³ Simone Mie Sato      ³ Data ³ 10.05.2002		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta a tela com as perguntas a serem mostradas na tela.      		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtbOpcao()                                                    	    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCtb                                                   			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nMvParAtu	= Informa qual o grupo do SX1 a ser atualizado    	    ³±±
±±³          ³ cRetorno1 	= Codigo de Retorno da Entidade			         	    ³±±
±±³          ³ cRetorno2 	= Codigo de Retorno da Entidade         			    ³±±
±±³          ³ cSayEnt   	= Descrica da Entidade.                 			    ³±±
±±³          ³ cPerg1    	= Pergunta 1                            			    ³±±
±±³          ³ cPerg2    	= Pergunta 2                            			    ³±±
±±³          ³ cF3       	= Arquivo a ser consultado via F3	      			    ³±±
±±³          ³ nTotRet	   	= Numero total de Retorno        	      			    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbOpcao(cRetorno1,cRetorno2,cSayEnt,cPerg1,cPerg2,cF3,nTotRet,cGrupo,cOrdRet1,cOrdRet2)

//Não mais Utilizado

Return

//-------------------------------------------------------------------
/*/{Protheus.doc}CB240F3
Consulta F3
@author Eduardo Ferreira Lima
@since  27/04/2017
@version 12
/*/
//-------------------------------------------------------------------

Function CB240F3()
Local cReturn

	If (readvar()=="MV_PAR06" .and. MV_PAR05= 1) ;
			.or. (readvar()$ "MV_PAR07/MV_PAR08" .and. MV_PAR03= 1) ;
			.or. (readvar()$ "MV_PAR09/MV_PAR10" .and. MV_PAR04= 1)
		cReturn:="CTT"
	Endif
	If (readvar()=="MV_PAR06" .and. MV_PAR05= 2) ;	
			.or. (readvar()$ "MV_PAR07/MV_PAR08" .and. MV_PAR03= 2) ;
			.or. (readvar()$ "MV_PAR09/MV_PAR10" .and. MV_PAR04= 2)					
		cReturn:="CTD"
	Endif	
	If (readvar()=="MV_PAR06" .and. MV_PAR05= 3) ;	
			.or. (readvar()$ "MV_PAR07/MV_PAR08" .and. MV_PAR03= 3) ;
			.or. (readvar()$ "MV_PAR09/MV_PAR10" .and. MV_PAR04= 3)
		cReturn:="CTH"					
	Endif 			
	
Return CONPAD1(,,,cReturn)		