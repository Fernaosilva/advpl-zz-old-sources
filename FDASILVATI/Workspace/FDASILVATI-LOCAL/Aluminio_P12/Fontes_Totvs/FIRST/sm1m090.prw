#INCLUDE "sm1m090.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
#INCLUDE "FONT.CH"
#INCLUDE "ISAMQry.CH"   

//aTemp                     
#DEFINE _nPosNum    02
#DEFINE _nPosParc   03
#DEFINE _nPosPessoa 04
#DEFINE _nPosNome   05
#DEFINE _nPosSerie  06
#DEFINE _nPosEmis   07
#DEFINE _nPosVenRea 08
#DEFINE _nPosValor  09 
#DEFINE _nPosSaldo  10 
#DEFINE _nPosMoeda  11
#DEFINE _nPosTipo   12

//aReg
#DEFINE _nPosMark   01
#DEFINE _nPosRecno  02
#DEFINE _nPosSelect 03
#DEFINE _nPosRegSld 04

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1M090  ³ Autor ³ Julio Cesar           ³ Data ³ 26-03-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Compensacao de Titulos                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Claudio Silva ³ 23/12/08 ³      ³ Tratamento novos tipos de titulos     ³±±
±±³               ³          ³      ³ RA/PA/AB-/NCC/NDC/NDF/NCF e estorno.  ³±±
±±³               ³          ³      ³                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1M090()
			
Local cPerg := "M1MM90"
Local aPerg := {{cPerg,"01",STR0001,STR0039,STR0002,"mv_ch1","N",1,0,1,"C","","mv_par01",STR0003,STR0004,STR0005,"","",STR0006,STR0007,STR0008,"","","","","","","","","","","","","","","","",""}} //"Compensar          ?"###"Clearing           ?"###"Pagamento"###"Pago"###"Payment"###"Recebimento"###"Recibo"###"Act of Receiving" 
Local cAliasArq  := ""
LOCAL cCond
LOCAL cIndex  := ""
LOCAL nIndex

Private cArq    := ""							              
Private aRotina := {	{ STR0009 ,"AxPesqui", 1},;      //"Pesquisar" 
                    	{ STR0010 ,"AxVisual", 2},;     //"Visualizar" 
						{ STR0011 ,"M090Comp", 4},;      //"Compensar" 
						{ STR0052 ,"M090MEst", 4},;      //"Estorno"
						{ STR0012 ,"M090Legenda", 0 , 6} } //"Legenda"

CreateSX1(aPerg)

PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI

//Carrega variaveis com a definicao default dos tipos de titulos financeiro
CarTpTit()


If !Pergunte(cPerg,.T.)							
	Return
EndIf

If MV_PAR01 == 1							
	cArq := "SE2"
Else
	cArq := "SE1"
EndIf
cAliasArq  := If(cArq == "SE1","E1","E2")     

dbSelectArea(cArq)
cIndex 	    := CriaTrab(nil,.F.)
cCond		:= cAliasArq+"_SALDO > 0 .And. "+cAliasArq+"_FILIAL == '"+xFilial(cArq)+"'"
IndRegua(cArq,cIndex,IndexKey(),,cCond)
nIndex      := RetIndex(cArq)
#IFNDEF TOP
	dbSetIndex(cIndex+OrdBagExt())
#ENDIF

dbSetOrder(nIndex+1)
dbGoTop()

mBrowse(cArq,,aRotina,,,,,M090Legenda(cArq))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve a condicao original do arquivo principal             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cArq) 
RetIndex(cArq)
Set Filter to
DbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indices de trabalho                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cIndex+OrdBagExt())
	Ferase(cIndex+OrdBagExt())
EndIf

Return



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M090Comp   ³ Autor ³ Julio Cesar          ³ Data ³26.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria um formulario com os dados do titulo a ser compensado ³±±
±±³          ³ e tambem uma ListBox com os titulos que podem ser usados   ³±±
±±³          ³ na compensacao.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function M090Comp( cAlias, nReg, nOpc )

Local oDlgPrinc
Local oPanel
Local aSize		:= {}
Local cPrefix   := FPrefix(cArq)
Local cPontArq  := If(cArq == "SE1","->E1","->E2")     
Local cPref     := &(cArq+cPontArq+"_SERIE")
Local cNumero   := &(cArq+cPontArq+"_NUM")
Local cParc     := &(cArq+cPontArq+"_PARCELA")
Local cMoeda    := GetMV("MV_MOEDA"+&(cArq+cPontArq+"_MOEDA"))
Local cDescTipo := ""
Local nValor    := &(cArq+cPontArq+"_VALOR")
Local nRegArq   := &(cArq)->(RecNo())
Local lOk       := .F.
Local nSldTit   := &(cArq+cPontArq+"_SALDO")
Local lContinua := .T.
Local nSavOrd   := IndexOrd()
Local nRecno    := Recno()
Local nI		:= 0
Local nSldAbat	  := 0
Local bCodeF12
Local aJson      := SmRestContent()
Local lRestCall  := !( Empty(aJson) )        
Local lRet 		 := .T.
Local nA
Local nTValor	 := 0
Local aTitComps  := {}  //Titulos a compensar
Local aXTitulos  := {}
Local aJTitulos  := {}
Local cChaveTit
Local nVlrAcomp
Local oWnd		:= If(lRestCall, Nil, GetMainWnd())
Local bWhile
Local cSQL
Local cPerg := "M1M090"
Local aPerg := {}
Local nSoma := 0
Local cVldTipo := ""


ConOut("RECNO: " + cValToChar((cArq)->(Recno())))

PRIVATE cLote    := Posicione("SX5",1,"09FIN","X5_DESCRI")
Private oOk	      := LoadBitMap(GetResources(), "LBOK")
Private oNo	      := LoadBitMap(GetResources(), "LBNO")
Private oNever    := LoadBitMap(GetResources(), "DISABLE")
Private oSaldo    
Private aReg      := {}
Private aTemp     := {}
Private nMoedaCor := Val(&(cArq+cPontArq+"_MOEDA"))
Private nValComp  := CriaVar(cArq,SubStr(cPontArq,3,2)+"_VALOR")
Private cValComp  := ""
Private cCodCat   := CriaVar(cArq,SubStr(cPontArq,3,2)+"_CODCAT")
Private nSaldo    := &(cArq+cPontArq+"_SALDO")
Private cTipo     := &(cArq+cPontArq+"_TIPO")
Private cCliFor   := &(cArq+cPontArq+"_PESSOA")
Private cNome     := ""
Private aObjects  := {}
Private aButtons  := {}         
Private oListTit
Private aObj[02]
Private cCodLP    := ""


aPerg := {;
{cPerg,"01","Visualiza LP       ?","Visualiza LP       ?","Visualiza LP       ?","mv_ch1","N",1,0,1,"C","","mv_par01","Não","No","No","","","Sim","Sim","Yes","","","","","","","","","","","","","","","","",""},;
{cPerg,"02","LP Default Bx      ?","LP Default Bx      ?","LP Default Bx      ?","mv_ch2","C",3,0,0,"G","Vazio() .Or. (ExistCpo('CVA').And.FValLPAtiv(Mv_Par02,'5'))","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","VA5"} }

CreateSX1(aPerg)
Pergunte(cPerg,.F.)

cCodLP    := Mv_Par02

bCodeF12 := SetKey( VK_F12 )
SetKey( VK_F12, { || Pergunte(cPerg,.T.) } )

If nSldTit == 0
   HELP(2,"TITBAIX",STR0040) //"O titulo selecionado nao pode ser compensado porque ja esta totalmente baixado."
   lContinua  := .F.
EndIf

If lContinua
	//Busca saldo de titulo de abatimento
	nSldAbat	:= SumAbatFin(cNumero,cParc,nMoedaCor,"S",,cArq,cPontArq)

	SA1->(dbSetOrder(1))
	SA1->(dbSeek(xFilial("SA1")+cCliFor))
	cNome := SA1->A1_NOME
	cDescTipo  := RetDescTipo(cTipo)
	
	If lRestCall
		// E1_NUM, E1_PARCELA, E1_TIPO, E1_PESSOA, E1_SERIE, E1_FILORIG
		aTitComps   := If(cArq=="SE1",aJson[#"accountreceivableids"],aJson[#"accountpayableids"]) //Titulos a compensar com seus valores definidos pelo usuario

		If Empty(aTitComps)
			//Caso o usuário da api não informe os títulos que serão usados na compensação, então o título que estiver
			//sendo compensado tem que ter _TIPO <= '9'
			If SE1->E1_TIPO > '9'
				SmHelp(2, "invalidAccount", "Título inválido para compensação", "Escolha um título com tipo entre 1 e 9")
				Return .F.
			EndIf
			nValComp := nVlrAcomp := aJson[#"value"]

			If Empty(nVlrAcomp) .Or. nSldTit < nVlrAcomp
				SmHelp(2, "invalidValue", "Valor a ser compensado inválido", "Valor deve ser maior que zero e menor ou igual a "+ cValToChar(nSldTit))
				Return .F.
			EndIf

			aTitComps := {}
			aXTitulos := {}
			cSQL := "SELECT * FROM " + cArq + " WHERE " + SmSubRegFil(cArq, xFilial(cArq))
			cSQL += " AND " + cPrefix + "_PESSOA = " + Any2DBStr(cCliFor)
			cSQL += " AND " + cPrefix + "_TIPO IN ('M'," + IIF(cArq == "SE1", "'A')", "'B')")
			cSQL += " AND " + cPrefix + "_SALDO > 0"
				
			SmSQLExec(cSQL, cArq)
			If !SmHasResult()
				dbCloseArea()
				SmHelp(2, "operationDenied", "Não há saldo de adiantamento para esta pessoa", "")
				Return .F.
			Else
				While nVlrAcomp > 0 .and. !Eof()
					nSoma += SmField(cPrefix + "_SALDO")
					If nVlrAcomp < SmField(cPrefix + "_SALDO")
						nValorAcompensar := nVlrAcomp
						nVlrAcomp := 0
					Else
						nValorAcompensar := SmField(cPrefix + "_SALDO")
						nVlrAcomp -= SmField(cPrefix + "_SALDO")
					EndIf
					aItem := Array(#)
					//aItem[#If(cArq=="SE1", "accountreceivableid", "accountpayableid")] := "..."
					aItem[#"value"] := nValorAcompensar //O valor que será usado do título de compensação atual
					aAdd(aTitComps, aItem)
					aAdd(aXTitulos, SmField(cPrefix + "_NUM")+;
									 SmField(cPrefix + "_PARCELA")+;
									 SmField(cPrefix + "_TIPO")+;
									 SmField(cPrefix + "_PESSOA")+;
									 SmField(cPrefix + "_SERIE")+;
									 IIF(cPrefix == "E1", SmField("E1_FILORIG"), "")) // No SE1 existe o campo FILORIG na chave, no SE2 não
					dbSkip()
				EndDo
				If nVlrAcomp > 0
					SmHelp(2, "operationDenied", "Saldo adiantado insuficiente.", "Compense um valor menor ou igual a " + cValToChar(nSoma))
				EndIf
				dbCloseArea()
			EndIf

			cCodCat := If(Empty(aJson[#"categoryId"]), "", aJson[#"categoryId"])
		 
		Else
			For nA := 1 to Len(aTitComps)
				aJTitulos := SmParentKey(If(cArq=="SE1",aTitComps[nA][#"accountreceivableid"],aTitComps[nA][#"accountpayableid"]),If(cArq=="SE1","AccountsReceivable","AccountsPayable"))
				// E1_NUM, E1_PARCELA, E1_TIPO, E1_PESSOA, E1_SERIE, E1_FILORIG
				cChaveTit := Pad(aJTitulos[1],Len(&(cArq+cPontArq+"_NUM")))+;
							 Pad(aJTitulos[2],Len(&(cArq+cPontArq+"_PARCELA")))+;
							 Pad(aJTitulos[3],Len(&(cArq+cPontArq+"_TIPO")))+;
							 Pad(aJTitulos[4],Len(&(cArq+cPontArq+"_PESSOA")))+;
							 Pad(aJTitulos[5],Len(&(cArq+cPontArq+"_SERIE")))
				// No SE1 existe o campo FILORIG na chave, no SE2 não
				If cArq=="SE1"							 
					cChaveTit += Pad(aJTitulos[6],Len(SE1->E1_FILORIG))
				Endif	
				(cArq)->(DbSeek(xFilial(cArq)+cChaveTit))
				nVlrAcomp := If(Empty(aTitComps[nA][#"value"]),&(cArq+cPontArq+"_SALDO"),aTitComps[nA][#"value"])
				nTValor   += nVlrAcomp   
				//Titulos a compensar
				aadd(aXTitulos, cChaveTit)
			Next nA
			
			nValComp := nTValor
		EndIf

		/*			
		If  (nTValor <> nSldTit)
			cMensagem := "Valor total a compensar nao confere com o total dos itens!"
			lRet := .F.
			Break
		EndIf
		*/
		cCodCat := If(Empty(aJson[#"categoryId"]), "", aJson[#"categoryId"])
		 
		If  M1M090TudOk(nValComp,nSaldo)
			If A090Tit(nil, 0, cPontArq, lRestCall, aXTitulos, aTitComps) 
				lOk       := .T.
			Endif	
		Endif	
	Else
		AAdd(aButtons,{STR0013,{|| A090EditCel(oListTit,aTemp,cPontArq,nSldTit)},STR0014}) //"Edita Valor a Compensar..." //"PEDIDO"
		AAdd(aButtons,{STR0057,{|| Pergunte(cPerg,.T.) },STR0057}) //"Parâmetros"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz o calculo automatico de dimensoes de objetos     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSize := MsAdvSize(,.F.)
		aObjects := {}
		AAdd( aObjects, { 110,050, .T., .F.} )
		AAdd( aObjects, { 090,093, .T., .T.} )
		AAdd( aObjects, { 000,075, .T., .F.} )
		
		aInfo	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
		aPosObj	:= MsObjSize( aInfo, aObjects )
		
		aPosGet := MsObjGetPos(aSize[3]-aSize[1],310,;
		{{5,70,160,205,295},;
		{6,34,200,215},;
		{6,34,80,113,160,175},;
		{6,34,245,268,260},;
		{11,50,150,190},;
		{273,130,190,293,205}})
		
		DEFINE MSDIALOG oDlgPrinc TITLE STR0015 From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL //"Compensacao de Titulos" 
	
		oDlgPrinc:lMaximized := .F.	
			
		DEFINE FONT oFnt  NAME "Arial" SIZE 08,13 BOLD
		DEFINE FONT oBold NAME "Arial" SIZE 0,-13 BOLD
		
		//Cria un Panel
		oPanel	:= TPanel():New(149,005,'',oDlgPrinc, oDlgPrinc:oFont, .T., .T.,,,(aPosObj[1,4]-aPosObj[1,2])-10,60,.T.,.T. )
		
		//Cria ListBos com os titulos
		A090Tit(oDlgPrinc,(aPosObj[1,4]-aPosObj[1,2])-10,cPontArq)
		
		@ 15,aPosGet[1,1] To 16,aPosGet[1,5]-10 Label "" of oPanel PIXEL
		
		@ 05,aPosGet[1,1] SAY STR0016 of oPanel COLOR CLR_RED PIXEL FONT oBold //"Titulo a Compensar"
		@ 020,aPosGet[1,1] SAY STR0017          Of oPanel COLOR CLR_BLUE PIXEL SIZE 55 ,9  //"Prefixo"
		@ 026,aPosGet[1,1] SAY cPref    FONT oFnt Of oPanel PIXEL SIZE 55 ,9
		@ 020,aPosGet[1,2]-40 SAY STR0018           Of oPanel COLOR CLR_BLUE PIXEL SIZE 55 ,9  //"Numero"
		@ 026,aPosGet[1,2]-40 SAY cNumero  FONT oFnt Of oPanel PIXEL SIZE 55 ,9
		@ 020,aPosGet[1,3]-80 SAY STR0019          Of oPanel COLOR CLR_BLUE PIXEL SIZE 55 ,9  //"Parcela"
		@ 026,aPosGet[1,3]-80 SAY cParc    FONT oFnt Of oPanel PIXEL SIZE 55 ,9
		@ 020,aPosGet[1,4]-100 SAY STR0020             Of oPanel COLOR CLR_BLUE PIXEL SIZE 55 ,9  //"Tipo" 
		@ 026,aPosGet[1,4]-100 SAY cDescTipo  FONT oFnt Of oPanel PIXEL SIZE 55 ,15
		@ 020,aPosGet[1,5]-160 SAY STR0021       Of oPanel COLOR CLR_BLUE PIXEL SIZE 55 ,9  //"Fornecedor"
		@ 026,aPosGet[1,5]-160 SAY cNome  FONT oFnt Of oPanel PIXEL SIZE 120 ,18
		//--//
		@ 042,aPosGet[1,1] SAY STR0022                Of oPanel COLOR CLR_BLUE PIXEL SIZE 55 ,9  //"Saldo"
	
		//Mostra na tela valor de saldo descontando o valor de abatimento
		@ 048,aPosGet[1,1] SAY oSaldo VAR AllTrim(Transform(nSaldo-nSldAbat,FieldDic(SubStr(cPontArq,3,2)+"_SALDO",SD_FPICTURE,cArq))) FONT oFnt Of oPanel PIXEL SIZE 55 ,9
		
		@ 042,aPosGet[1,2]-20 SAY STR0023                Of oPanel COLOR CLR_BLUE PIXEL SIZE 55 ,9  //"Moeda" 
		@ 048,aPosGet[1,2]-20 SAY cMoeda   FONT oFnt     Of oPanel PIXEL SIZE 55 ,9
		cValComp := AllTrim(Transform(nValComp,FieldDic(SubStr(cPontArq,3,2)+"_VALOR",SD_FPICTURE,cArq)))
		@ 042,aPosGet[1,3]-80 SAY STR0024    Of oPanel COLOR CLR_BLUE PIXEL SIZE 55 ,9  //"Valor Compensado" 
		@ 048,aPosGet[1,3]-80 SAY aObj[01] Var cValComp FONT oFnt OF oPanel PIXEL SIZE 65 ,9
		@ 042,aPosGet[1,4]-75 SAY STR0025    Of oPanel COLOR CLR_BLUE PIXEL SIZE 55 ,9  //"Categoria" 
		@ 048,aPosGet[1,4]-75 MSGET aObj[02] Var cCodCat PICTURE FieldDic(SubStr(cPontArq,3,2)+"_CODCAT",SD_FPICTURE,cArq) OF oPanel PIXEL SIZE 60,9
	    
		// --------------------------------------------------------------
		// Cria a consulta padrão para o objeto
		// --------------------------------------------------------------
		FstLookUp("SED", cCodCat, aObj[02])
		
		@ 042,aPosGet[1,4]    SAY "Cod Lanc Pad" Of oPanel COLOR CLR_BLUE  PIXEL SIZE 48,9
		@ 048,aPosGet[1,4]    MSGET oCodLP VAR cCodLP Of oPanel Valid Vazio(cCodLP) .Or. ExistCpo("CVA",cCodLP) .And. FValLPAtiv(cCodLP,"5") PIXEL SIZE 47,9
		
		// --------------------------------------------------------------
		// Cria a consulta padrão para o objeto
		// --------------------------------------------------------------
		FstLookUp("VA5", cCodLP, oCodLP)
		
		ACTIVATE MSDIALOG oDlgPrinc ON INIT EnchoiceBar(oDlgPrinc,{|| If(M1M090TudOk(nValComp,nSaldo),(lOk:=.T.,oDlgPrinc:End()),lOk:=.F.)},{|| lOk:=.F.,oDlgPrinc:End()},,aButtons)
	Endif
	
	If lOk
		//Localiza o titulo de origem
		dbSelectArea(cArq)
		dbSetOrder(1)
		dbGoTo(nRegArq)
		cChavOrig:= &(SubStr(cArq,2,2)+"_NUM") +&(SubStr(cArq,2,2)+"_PARCELA") +&(SubStr(cArq,2,2)+"_TIPO") +&(SubStr(cArq,2,2)+"_PESSOA") +&(SubStr(cArq,2,2)+"_SERIE") +IIF(cArq == "SE1", &(SubStr(cArq,2,2)+"_FILORIG"), "")
		cVldTipo := &(SubStr(cArq,2,2)+"_TIPO")
		Begin Transaction
			
			For nI := 1 To Len(aReg)
				If aReg[nI][3]
					cSequencia:= M090SEQ(cChavOrig)
					//Atualiza os registros que estao sendo
					//utilizados na compensacao.
					//Atualiza o registro que esta sendo compensado
					A090GrvArq(cArq,nRegArq,cPontArq,,cSequencia,cChavOrig, nI, cVldTipo)
					A090GrvArq(cArq,aReg[nI][2],cPontArq,nI,cSequencia,cChavOrig,,cVldTipo)
					//Controle de Lock do registro
					MsRUnLock(&(cArq)->(RecNo()))
					aReg[nI][3] := .F.
				EndIf
			Next nI

		End Transaction
		
		If lRestCall
			SmRestResponse('{ "message": "Compensação efetuada com sucesso"}', .T.)
		Endif	

	Else
		//Controle de lock no arquivo SE1/SE2. Caso o usuario abandone a rotina eh
		//necessario verificar se existe algum registro com "Lock". Caso exista
		//o mesmo eh liberado para os demais usuarios.                         
	    dbSelectArea(cArq)
	    dbSetOrder(1)		
		For nI := 1 To Len(aReg)
			If aReg[nI][3]
				dbGoTo(aReg[nI][2])
				MsRUnLock(RecNo())
				aReg[nI][3] := .F.
			EndIF
		Next
	EndIf
	
EndIf

//Fecha area de trabalho temporaria
If Select("__"+cArq) <> 0
	dbSelectArea("__"+cArq)
	dbCloseArea()
Endif

dbSelectArea(cArq)
dbSetOrder(nSavOrd)
DbGoto(nRecno)

SetKey( VK_F12, bCodeF12 )

Return lOk



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M090Legenda³ Autor ³ Julio Cesar          ³ Data ³26.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse ou retorna a ³±±
±±³          ³ para o BROWSE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M090Legenda(cAlias,nReg)

Local aLegenda := {			{"BR_VERDE"   , STR0026 },;      //"Titulo em aberto" 
							{"BR_AMARELO" , STR0027 },;      //"Baixado parcialmente" 
							{"BR_VERMELHO", STR0028 }}       //"Titulo Baixado" 
Local uRetorno := .T.

If nReg = Nil	// Chamada direta da funcao onde nao passa, via menu Recno eh passado
	uRetorno := {}
	If cAlias = "SE1"
		Aadd(uRetorno, { {|| SE1->E1_SALDO = 0}, aLegenda[3][1] } )
		Aadd(uRetorno, { {|| SE1->E1_SALDO # E1_VALOR}, aLegenda[2][1] } )
		Aadd(uRetorno, { {|| SE1->E1_SALDO = SE1->E1_VALOR}, aLegenda[1][1] } )
	Else
		Aadd(uRetorno, { {|| SE2->E2_SALDO = 0}, aLegenda[3][1] } )
		Aadd(uRetorno, { {|| SE2->E2_SALDO # SE2->E2_VALOR}, aLegenda[2][1] } )
		Aadd(uRetorno, { {|| SE2->E2_SALDO = SE2->E2_VALOR}, aLegenda[1][1] } )
	Endif
Else
	If cAlias == "SE1"
		BrwLegenda(STR0029,STR0012,aLegenda) //"Contas a Receber"###"Legenda" 
	Else
		BrwLegenda(STR0030,STR0012,aLegenda) //"Contas a Pagar"###"Legenda" 
	EndIf
Endif

Return uRetorno



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A090Tit   ³ Autor ³ Julio Cesar           ³ Data ³19.03.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina que filtra os titulos que podem ser utilizados na     ³±±
±±³          ³compensacao e os exibe na ListBox.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto da Janela principal                            ³±±
±±³          ³ExpN2: Indica a posicao X de referencia p/ criacao da Janela ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A090Tit(oDlgTemp, nPosX, cPontArq, lRestCall, aTitComps, aIdTitComps)

Local aTam      := {20}
Local aCpos     := {"",cArq+cPontArq+"_NUM",cArq+cPontArq+"_PARCELA",cArq+cPontArq+"_PESSOA",;
                       cArq+cPontArq+"_NOME",cArq+cPontArq+"_SERIE",cArq+cPontArq+"_EMISSAO",;
                       cArq+cPontArq+"_VENCREA",cArq+cPontArq+"_VALOR",cArq+cPontArq+"_SALDO",;
                       cArq+cPontArq+"_MOEDA",cArq+cPontArq+"_TIPO"}

Local aCabec    := {" "} 
Local cCampo    := ""
Local cAlias    := ""
Local cTitulo   := ""
Local nTam      := 0
Local nI        := 0
Local nSldAbat  := 0
Local bFirst	:= { || dbSetOrder(2),;
						dbSeek(xFilial(cArq)+cCliFor)}
Local bWhile
Local nX := 1
Local lRet := .T.
					
Default lRestCall := .F.
                      
//Monta o Array com o Titulo dos campos e o tamanho da celula no ListBox
For nI := 2 To Len(aCpos)
	cCampo := AllTrim(SubStr(aCpos[nI],6,10))
	cAlias := AllTrim(SubStr(aCpos[nI],1,03))
	cTitulo:= Trim(FieldDic(cCampo,SD_FTITLE,cAlias))
	nTam   := FieldDic(cCampo,SD_FSIZE,cAlias)

	AAdd(aCabec,cTitulo)
	AAdd(aTam,Iif(nTam > Len(Trim(cTitulo)),nTam*4.1,Len(Trim(cTitulo))*4.1))
	If aCpos[nI] == cArq+cPontArq+"_MOEDA"  //Redimensiona o tamanho para a descricao da moeda
	   aTam[_nPosMoeda]  := Len(Trim(cTitulo))*7.4
	ElseIf aCpos[nI] == cArq+cPontArq+"_TIPO"	   
	   aTam[_nPosTipo]  := Len(Trim(cTitulo))*9.5	
	EndIf	
Next nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array com os titulos                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTemp := {}
dbSelectArea(cArq)
If lRestCall
	bWhile := { || nX <= Len(aTitComps)}
Else
	Eval(bFirst)
	bWhile := { || !Eof() .and. &(cArq+cPontArq+"_PESSOA") == cCliFor .And. &(cArq+cPontArq+"_FILIAL") == xFilial(cArq) }
Endif
While Eval(bWhile)

	If lRestCall
		// Posiciona no titulo enviado para compensação
		If ! DbSeek(xFilial(cArq)+aTitComps[nX]) 
			lRet := .F.
			Help(2,"COMP", "Um dos título a ser compensado não existe", "Verifique os titulos enviados para compensação")
			Exit
		Endif 
	Endif
	//Caso nao tenha saldo salta para o proximo registro
	If &(cArq+cPontArq+"_SALDO") == 0 .Or. (&(cArq+cPontArq+"_TIPO") == MVABATIM)
		nX++
		If lRestCall
			lRet := .F.
			Help(2,"COMP", "Um dos títulos a ser compensado está sem saldo ou trata-se de título de abatimento", "Verifique os titulos enviados para compensação")
			Exit
		Endif
		dbSkip()
		Loop
	EndIf

	//Verifica o arquivo e o tipo de documento.
	If cArq == "SE1"

		If (!(cTipo $ MVCRNEG+"/"+MVRECANT) .and. !(&(cArq+cPontArq+"_TIPO") $ MVCRNEG+"/"+MVRECANT))
			// Está em um titulo de adiantamento e selecionou um titulo que não é adiantamento
			If lRestCall
				lRet := .F.
				Help(2,"COMP", "Incompatibilidade entre os tipos dos títulos (compensar x a compensar)", "Verifique os titulos enviados para compensação e o título atual")
				Exit
			Endif
			nX++
			dbSkip()
			Loop
		ElseIf ((cTipo $ MVCRNEG+"/"+MVRECANT) .and. (&(cArq+cPontArq+"_TIPO") $ MVCRNEG+"/"+MVRECANT))
			// Está em um titulo de adiantamento e selecionou um titulo que é adiantamento
			If lRestCall
				lRet := .F.
				Help(2,"COMP", "Incompatibilidade entre os tipos dos títulos (compensar x a compensar)", "Verifique os titulos enviados para compensação e o título atual")
				Exit
			Endif
			
			nX++
			dbSkip()
			Loop	
		EndIf

	Else

		If (!(cTipo $ MVCPNEG+"/"+MVPAGANT) .and. !(&(cArq+cPontArq+"_TIPO") $ MVCPNEG+"/"+MVPAGANT))
			// Está em um titulo de adiantamento e selecionou um titulo que não é adiantamento
			If lRestCall
				lRet := .F.
				Help(2,"COMP", "Incompatibilidade entre os tipos dos títulos (compensar x a compensar)", "Verifique os titulos enviados para compensação e o título atual")
				Exit
			Endif
			nX++
			dbSkip()
			Loop
		ElseIf ((cTipo $ MVCPNEG+"/"+MVPAGANT) .and. (&(cArq+cPontArq+"_TIPO") $ MVCPNEG+"/"+MVPAGANT))
			// Está em um titulo de adiantamento e selecionou um titulo que é adiantamento
			If lRestCall
				lRet := .F.
				Help(2,"COMP", "Incompatibilidade entre os tipos dos títulos (compensar x a compensar)", "Verifique os titulos enviados para compensação e o título atual")
				Exit
			Endif
			nX++
			dbSkip()
			Loop	
		EndIf
		
	EndIf		

	//Busca saldo de abatimento de cada titulo
	nSldAbat:= SumAbatFin(&(cArq+cPontArq+"_NUM"),&(cArq+cPontArq+"_PARCELA"),Val(&(cArq+cPontArq+"_MOEDA")),"S",,cArq,cPontArq)
		
	cLin := "{-1"
	For nI := 2 To Len(aCpos)   
   		cLin := cLin+","+aCpos[nI]
	Next nI   
	cLin := cLin+"}"
	AAdd(aTemp,&(cLin))
	AAdd(aReg,{-1,&(cArq)->(RecNo()),lRestCall,&(cArq+cPontArq+"_SALDO")-nSldAbat})
	//	&(cArq+cPontArq+"_SALDO")-nSldAbat})
	If lRestCall
		aTemp[nX,_nPosSaldo] := If(Empty(aIdTitComps[nX][#"value"]),&(cArq+cPontArq+"_SALDO")-nSldAbat,aIdTitComps[nX][#"value"])
		If !A090DbClick(,aTemp,cPontArq)
			lRet := .F.
			Exit
		Endif
	Endif
	//Desc
	aTemp[Len(aTemp)][_nPosSaldo]  -= nSldAbat
	//Mostrar a descricao da moeda 
	aTemp[Len(aTemp)][_nPosMoeda]  := GetMv("MV_MOEDA"+&(cArq+cPontArq+"_MOEDA"))	       	
	//Mostra descricao do tipo do titulo
	aTemp[Len(aTemp)][_nPosTipo]   := RetDescTipo(aTemp[Len(aTemp)][_nPosTipo])	

	dbSkip()
	nX++
End  

If Empty(aTemp)
	AAdd(aTemp,{0,"","","","","",CTOD("  /  /  "),CTOD("  /  /  "),0,0,"",""})
EndIf

If  !( lRestCall )
	oListTit:= TWBrowse():New(020,005,nPosX,120,,aCabec,aTam,oDlgTemp,,,,,,,,,,,,.F.,,.T.,,.F.,,, )
	oListTit:SetArray(aTemp)  
	oListTit:lColDrag   := .T.                  
	oListTit:nFreeze    := 1  
	oListTit:bLDblClick := {|| A090DbClick(oListTit,aTemp,cPontArq)}
	oListTit:bLine      := {|| A090Lin(oListTit,aTemp,aCpos)}
	oListTit:lAutoEdit	:= .T.
EndIf                               

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A090Lin ³ Autor ³  Julio Cesar            ³ Data ³05.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualiza a linha do ListBox.                               ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A090Lin(oList,aTemp,aCpos)
                                            
Local nI      := 0
Local cCampo  := ""
Local cAlias  := ""
Local cPict   := ""
Local aRet    := {}
                                                          
AADD(aRet,If(aTemp[oList:nAt][1]>0,oOk,If(aTemp[oList:nAt][1]<0,oNo,oNever)))
For nI := 2 To Len(aCpos)
	cCampo := AllTrim(SubStr(aCpos[nI],6,10))
	cAlias := AllTrim(SubStr(aCpos[nI],1,03))
	cPict  := FieldDic(cCampo,SD_FPICTURE,cAlias)
	
	If FieldDic(cCampo,SD_FTYPE,cAlias) == "N"
		AAdd(aRet,TransForm(aTemp[oList:nAt][nI],cPict))
	Else
		AAdd(aRet,aTemp[oList:nAt][nI])
	EndIf
Next nI

Return aRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A090DbClick³ Autor ³  Julio Cesar            ³ Data ³05.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualiza o status da linha e as variaveis totalizadoras.      ³±±
±±³          ³                                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A090DbClick(oList,aTemp,cPontArq,lRestCall)                                   

Local cPict   := FieldDic(SubStr(cPontArq,3,2)+"_SALDO",SD_FPICTURE,cArq)
Local nValAux := 0
Local nLin    := If(oList<>Nil, oList:nAt, Len(aTemp))
Local nNumReg  := 0
Local aArea    := GetArea()
Local aAreaArq := &(cArq)->(GetArea())

Default lRestCall := .F.                  
//Controle de Lock no arquivo SE1/SE2. Caso o registro esteja locado eh
//exibida uma mensagem e o titulo nao podera ser selecionado, caso contrario
//o registro eh locado. 
If aTemp[nLin][1] <> 0
    nNumReg  := aReg[nLin][2]                         
	dbSelectArea(cArq)
	dbSetOrder(1)
	If aTemp[nLin][1] == -1
		dbGoTo(nNumReg)
		If MsRLock(RecNo())
			aReg[nLin][3] := .T.
		Else
			If lRestCall
				Help(2, "COMP", OemToAnsi(STR0031), "") //"O registro esta em uso por outra estacao."
			Else
				Alert(OemToAnsi(STR0031)) //"O registro esta em uso por outra estacao."
			Endif	 
			Return .F.
		Endif
	Else
		dbGoTo(nNumReg)
		MsRUnLock(RecNo())
		aReg[nLin][3] := .F.
	EndIf	
	
	//Modifica o status da linha (Marca/Desmarca)
	// -1 => Nao marcado
	// 1  => Marcado
	aTemp[nLin][1] := (aTemp[nLin][1] * -1)
	          
	nValAux := xMoeda(aTemp[nLin][_nPosSaldo],Val(aTemp[nLin][_nPosMoeda]),nMoedaCor) 
	If aTemp[nLin][1] == 1
		nValComp += nValAux
		nSaldo   -= nValAux
	Else            
		nValComp -= nValAux
		nSaldo   += nValAux		
	EndIf     
	cValComp := AllTrim(Transform(nValComp,FieldDic(SubStr(cPontArq,3,2)+"_VALOR",SD_FPICTURE,cArq)))
	//Retorna para Area padrao     
	RestArea(aAreaArq)
	RestArea(aArea)
	If ValType(aObj) == "A" .And. Len(aObj) > 0 .And. ValType(aObj[1]) == "O" 
		aObj[1]:Refresh()
		oSaldo:Refresh()
	Endif	
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A090EditCel ³ Autor ³ Julio Cesar         ³ Data ³19.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Permite a edicao do valor a ser compensado do titulo        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A090EditCel(oList,aTemp,cPontArq,nSaldoIni)

Local nValor	:= 0
Local nValorAnt	:= 0
Local nSalTit   := 0
Local nSomaTit  := 0
Local nI
Local nDecs     := MsDecimais(Str(nMoedaCor,1))

If aTemp[oList:nAT][1] <> 0                                                 
    nValor    := aTemp[oList:nAT][_nPosSaldo]
    nValorAnt := xMoeda(nValor,Val(aTemp[oList:nAt][_nPosMoeda]),nMoedaCor) 
    nSalTit   := aReg[oList:nAT][_nPosRegSld] 
	If aTemp[oList:nAT][1] == 1
		oListTit:ColPos := _nPosSaldo - 1  //Forcar para colocar o foco no saldo do titulo para a edicao
		MaFisEditCell(@nValor,oList,FieldDic(SubStr(cPontArq,3,2)+"_SALDO",SD_FPICTURE,cArq),_nPosSaldo,"A090VldVal(10,"+AllTrim(Str(nSalTit))+")")
		nValor   := xMoeda(nValor,Val(aTemp[oList:nAt][_nPosMoeda]),nMoedaCor)
		nValComp -= nValorAnt
		nValComp += nValor
		cValComp := AllTrim(Transform(nValComp,FieldDic(SubStr(cPontArq,3,2)+"_VALOR",SD_FPICTURE,cArq)))
		aObj[1]:Refresh()
		For nI := 1 to len(aTemp)  //Verifica se com o novo valor digitado o saldo da compensacao nao fica negativo
			If aTemp[nI][1] == 1    //Se  o titulo estiver marcado
				nSomaTit += Round(xMoeda(aTemp[nI][_nPosSaldo],Val(aTemp[nI][_nPosMoeda]),nMoedaCor,dDatabase(),nDecs+1),nDecs)
			EndIf
		Next nI
		nSaldo  := Round(nSaldoIni - nSomaTit,nDecs)
		oSaldo:Refresh()
	EndIf
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A090VldVal ³ Autor ³ Julio Cesar          ³ Data ³19.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida o valor informado                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A090VldVal(nCpo,nSalTit)

Local lRet      := .T.

Do Case
	Case nCpo == _nPosSaldo
		If M->CELL > nSalTit
			Help(2,"NTOTCOMP",STR0032,STR0033) //"O valor informado nao pode ser maior que o saldo do titulo"###"Informe um valor igual ou menor que o saldo do titulo"
			lRet := .F.
		EndIf
		
		If !Positivo()
			Help(2,"NPOSIT",STR0034,STR0035) //"O valor informado e menor que zero"###"Informe um valor maior que zero"
			lRet := .F.
		EndIf
EndCase

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M090TudOk³ Autor ³ Julio Cesar          ³ Data ³19-03-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se a soma dos titulos nao ultrapassa o valor a     ³±± 
±±³          ³compensar                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M1M090TudOk(nValComp,nSaldo)

Local lRet := .T.

If lRet .And. Len(aTemp) == 1 .And. Empty(aTemp[1][2])   //Se o numero do titulo estiver vazio nao selecionou nenhum item
   HELP(2,"RECNO",STR0041,STR0042)  //"Não foram encontrados títulos para efetuar a compensação"###"Verifique os dados do título selecionado"
   lRet   := .F.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o total compensado.                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. (nSaldo < 0 .Or. nValComp == 0)
	HELP(2,"NTOTCOMP",STR0036,STR0037)  //"A soma dos titulos escolhidos para a compensacao nao coincide com o total a ser compensado ou não marcado nenhum titulo."##"Altere o valor a compensar ou desmarque um ou mais titulos escolhidos"
	lRet := .F.
EndIf

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A090GrvArq ³ Autor ³ Julio Cesar          ³ Data ³19-03-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se a soma dos titulos nao ultrapassa o valor a     ³±± 
±±³          ³dos titulos nao ultrapassa o valor a compensar              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A090GrvArq(cArq,nRegArq,cPontArq,nI,cSequencia,cChavOrig,nJ,cVldTipo)
     
Local cCampo    := SubStr(cArq,2,2)+"_SALDO"
Local cCpoTipo  := SubStr(cArq,2,2)+"_TIPO"
Local cRecPag   := ""
Local cChave1		:= ""
Local cNum		 := Iif(nI==Nil,&(cArq+cPontArq+"_NUM"),aTemp[nI][_nPosNum] )
Local cParcela  := Iif(nI==Nil,&(cArq+cPontArq+"_PARCELA"),aTemp[nI][_nPosParc] )
Local nMoeda	 := Iif(nI==Nil,nMoedaCor,Val(aTemp[nI][_nPosMoeda]) )
Local nSldAbat  := 0
Local nCTRCOM	:= 0	//Identificador da comissao SE5/SE3
Local nValorBx  := 0
Local nValBCom  := 0
LOCAL cArquivo
LOCAL nTotal	:= 0
LOCAL nHdlPrv	:= 0		
Local lNCC := .F. 	//Valida se a compensação deriva de uma Nota de Crédito de Cliente

//Verifica abatimento
nSldAbat	:= SumAbatFin(cNum,cParcela,nMoeda,"S",,cArq,cPontArq)

//Atualiza o Arquivo SE1/SE2
dbSelectArea(cArq)
dbSetOrder(1)
dbGoTo(nRegArq)
If (nI == Nil)
	//Validação abaixo é feita para que a compensação tenha o mesmo valor que
    //O título a baixar a compensar
	If nJ != nil
		nValComp := aTemp[nJ][_nPosSaldo]
	EndIf
	RecLock(cArq,.F.)
	&(cCampo) -= (nValComp + nSldAbat)
	MsUnLock()
Else
	&(cCampo) -= (aTemp[nI][_nPosSaldo] + nSldAbat)
EndIf

//Baixa abatimento somente se o titulo principal estiver totalmente quitado
//If &(cCampo) == 0
//Baixa o abatimento na primeira baixa do titulo em caso de baixa parcial
	nSldAbat	:= SumAbatFin(cNum,cParcela,nMoeda,"S",,cArq,cPontArq,"BA")
//EndIf

If cArq == "SE1"
   If (&(cCpoTipo) $ MVCRNEG+"/"+MVRECANT)  //NCC
      cRecPag  := "P"   
   Else
      cRecPag  := "R"      
   EndIf
Else
   If (&(cCpoTipo) $ MVCPNEG+"/"+MVPAGANT)  //NDF
      cRecPag  := "R"   
   Else
      cRecPag  := "P"      
   EndIf
EndIf
   
//Gera Movimento no arquivo SE5
dbSelectArea("SE5")
dbSetOrder(1)
RecLock("SE5",.T.)
E5_FILIAL	:= xFilial("SE5")
E5_DATA		:= dDataBase()
E5_VALPAG 	:= If(nI==Nil,xMoeda(nValComp,nMoedaCor,1),xMoeda(aTemp[nI][_nPosSaldo],Val(aTemp[nI][_nPosMoeda]),1)) 
E5_VALBCO 	:= If(nI==Nil,nValComp,aTemp[nI][_nPosSaldo])
E5_CODCAT 	:= cCodCat
E5_RECPAG 	:= cRecPag
E5_TIPO		:= &(cArq+cPontArq+"_TIPO")
E5_HISTORI	:= STR0038 + Iif(cArq=="SE1"," A RECEBER"," A PAGAR")//"BAIXA POR COMPENSACAO"
E5_SERIE		:= If(nI==Nil,&(cArq+cPontArq+"_SERIE"),aTemp[nI][_nPosSerie])
E5_NUM		:= If(nI==Nil,&(cArq+cPontArq+"_NUM"),aTemp[nI][_nPosNum])
E5_PARCELA	:= If(nI==Nil,&(cArq+cPontArq+"_PARCELA"),aTemp[nI][_nPosParc])
E5_PESSOA 	:= If(nI==Nil,&(cArq+cPontArq+"_PESSOA"),aTemp[nI][_nPosPessoa])
E5_DTDIGIT	:= dDataBase() 
E5_MOVBCO	:= "2"
E5_FILORIG	:= IIf(cArq == "SE1",SE1->E1_FILORIG,SE2->E2_FILORIG)
E5_FLUXO		:= "1" //"Sim"
E5_DOCUMEN	:= cChavOrig   //Chave do titulo de origem
E5_SEQ		:= cSequencia
E5_TIPODOC	:= "CMP"   //Compensacao
E5_LANPAD   := cCodLP
SE5->E5_CTRCOM 		:= SmGetSX8("SE5", "E5_CTRCOM", 12)
E5_DTCRED	:= dDataBase()
SE5->(ConfirmSx8())
nCTRCOM				:= SE5->E5_CTRCOM
MsUnLock()

lNCC := Iif(!Empty(cVldTipo) .And. "M" $ cVldTipo, .T., .F.)

If cArq == "SE1" // Somente para Contas a receber
		If (SE1->E1_TIPO $ MVNFSAI+"/"+"8") .And. M030ChkDev(SE1->E1_NUM,SE1->E1_SERIE,SE1->E1_TIPO,.F.) .And. !lNCC
			If  SE1->E1_SERIE == "REN"
				// Gera comissão para titulo renegociado.
				nRecOri  := SE1->( Recno())
				cChaveAtu := SE1->(E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE)
				
				aAreaAtu := SE1->( GetArea() )

				DbSelectArea("SEZ")
				DbsetOrder(2)//EZ_FILIAL+EZ_TIPOLAN+EZ_CHDEST
				If SEZ->( DbSeek(xFilial("SEZ")+"R"+cChaveAtu) )
					While 	SEZ->( !Eof()) .and. ;
							AllTrim(SEZ->(EZ_FILIAL+EZ_TIPOLAN+EZ_CHDEST)) == ;
							AllTrim(xFilial("SEZ")+"R"+cChaveAtu) .and. ;
							nValComp > 0
							
						DbSelectArea("SE1")
						DbSetOrder(1)
						If SE1->( DbSeek(AllTrim(SEZ->EZ_CHORIG)) )
							nValBCom := ChkComiss(	SE1->E1_PESSOA, ;
													SE1->E1_NUM, ;
													SE1->E1_PARCELA, ;
													SE1->E1_SERIE, ;
													IIF((SE1->E1_VALOR > SEZ->EZ_VALOR), SE1->E1_VALOR, SEZ->EZ_VALOR)) 
							If nValBCom > 0
								If nValComp > nValBCom
									nValorBx   := nValBCom
									nValComp    -= nValBCom
								Else
									nValorBx   := nValComp
									nValComp    := 0
								EndIf
	
								M130ComBx(SE1->E1_NUM,SE1->E1_SERIE,Iif(SE1->E1_MOEDA<>"1",xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),1,dDataBase()),SE1->E1_VALOR),Iif(SE1->E1_MOEDA<>"1",xMoeda(nValorBx,Val(SE1->E1_MOEDA),1,dDataBase()),nValorBx),nCtrCom,,,SE1->E1_PARCELA,,,,, SE1->E1_IMPIPI, SE1->E1_IMPST) 
							EndIf								
						EndIf
						
						SEZ->( DbSkip() )
					EndDo
				Endif
				
				RestArea( aAreaAtu )
			Else
				// Gera comissão para titulo.
				M130ComBx(SE1->E1_NUM,SE1->E1_SERIE,Iif(SE1->E1_MOEDA<>"1",xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),1,dDataBase()),SE1->E1_VALOR),Iif(SE1->E1_MOEDA<>"1",xMoeda(nValComp,Val(SE1->E1_MOEDA),1,dDataBase()),nValComp),nCtrCom,,,SE1->E1_PARCELA,,,,, SE1->E1_IMPIPI, SE1->E1_IMPST)
			EndIf		
		EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia para Lan‡amento Contabil 						³
//³ por Daniel A.M. Moreira em 04/12/08         		³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nI == Nil) .And. !Empty(cCodLP)	
	nHdlPrv:=HeadProva(cLote,"SM1M090",cUsuario(),@cArquivo)
	nTotal+=DetProva(nHdlPrv,cCodLP,"SM1M090",cLote)
	RodaProva(nHdlPrv,nTotal)
	IF cArq == "SE1"
		cChave1 := SE1->(E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE+E1_FILORIG)
	ElseIf cArq == "SE2"
		cChave1 := SE2->(E2_FILIAL+E2_NUM+E2_PARCELA+E2_TIPO+E2_PESSOA+E2_SERIE)
	EndIf
	CTB_Incl(cArquivo,nHdlPrv,3,cLote,Iif(Mv_Par01==1,.F.,.T.),.F.,,,,,,,"FIN",cChave1)
EndIf

Return Nil



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RetDescTipo³ Autor ³ Fernando Machima     ³ Data ³24-06-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Retorna a descricao do tipo do titulo                       ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
03/12/2008 Claudio Silva     Adequado para  buscar descricao do SX5
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RetDescTipo(cTipo)

Local cTabTip:= Iif(cPaisLoc != "BRA","06","05")
Local cTipoTit  := ""

If SX5->(dbSeek(xFilial("SX5")+cTabTip+cTipo))
	cTipoTit:= SX5->X5_DESCRI
EndIf

Return (cTipoTit)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M010Calcel³ Autor ³ Edson Maricate        ³ Data ³ 04-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calcelamento das baixas do titulo.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M090MEst(cAlias,nReg,nOpc,nOpcAuto)

Local aRotina	:= 		{	{ "Visualizar", "AxVisual"  , 2},;
{ "Estorno", "M090DelBx" , 4} }
Local aJson      := SmRestContent() // Alessandro em 21/09/2015
Local lRestCall  := !( Empty(aJson) )
Local cChaveSe5  := ""        
Local lRet := .F.

Private cArq		:= cAlias
Private cPontArq  := If(cArq == "SE1","->E1","->E2")     
Private nSldAbat	:= ""

dbSelectArea("SE5")
dbSetOrder(3) // E5_FILIAL, E5_NUM, E5_PARCELA, E5_TIPO, E5_PESSOA, E5_RECPAG, E5_SERIE
If lRestCall
	If nOpcAuto == 2
		lRet := M090DelBx(,,,.T.)
	Else
		cChaveSe5 := &(cArq+cPontArq+"_NUM")+&(cArq+cPontArq+"_PARCELA")+&(cArq+cPontArq+"_TIPO")+&(cArq+cPontArq+"_PESSOA")+"R"+&(cArq+cPontArq+"_SERIE")
		If !SE5->(DbSeek(xFilial("SE5")+cChaveSe5))
			cChaveSe5 := &(cArq+cPontArq+"_NUM")+&(cArq+cPontArq+"_PARCELA")+&(cArq+cPontArq+"_TIPO")+&(cArq+cPontArq+"_PESSOA")+"P"+&(cArq+cPontArq+"_SERIE")
			If SE5->(DbSeek(xFilial("SE5")+cChaveSe5))
				lRet := M090MEst(cAlias,nReg,,2)
			Else
				Help(2,"ESTORNO", "Compensação não encontrada","")
			Endif
		Else
			lRet := M090MEst(cAlias,nReg,,2,)
		Endif
	Endif	
Else
	mBrowse("SE5",STR0053,aRotina,'M090Filtro','M090Filtro',,) //"Estorno Compensacões do Titulo"
Endif	

Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M090Filtro³ Autor ³ Claudio Silva         ³ Data ³ 11-12-2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o filtro da mBrowse para exibir somente as baixas do  ³±±
±±³          ³titulo selecionado.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M090                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M090Filtro()

Local cRetorno:= ""

cRetorno:=  xFilial(cArq)
cRetorno+=  &(cArq+cPontArq+"_NUM")
cRetorno+=  &(cArq+cPontArq+"_PARCELA")
cRetorno+=  &(cArq+cPontArq+"_TIPO")
cRetorno+=  &(cArq+cPontArq+"_PESSOA")

Return(cRetorno)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M010DelBx³ Autor ³ Edson Maricate         ³ Data ³ 04-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o cancelamento da baixa .                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M090DelBx(cAlias,nReg,nOpc,lRestCall)

Local aAreaOld	:= GetArea()
Local aAreaSE1 := SE1->(GetArea())
Local aAreaSE2 := SE2->(GetArea())
Local cArqTmp:= "__SE5"
Local cChave	:= SE5->E5_DOCUMEN
Local cSeq		:= SE5->E5_SEQ
Local aRegSE5	:= {}
Local nXi		:= 0
Local cSeek		:= ""

Default lRestCall := .F.

If SE5->E5_TIPODOC<>"CMP"
	Help(2,"M090DELBX",STR0054,STR0055) //"Não é possível efetuar o estorno por esta rotina."###"Efetue o estorno do titulo pela rotina de Origem."
	Return .F.
EndIf

If lRestCall .Or. MsgYesNo(STR0056 ) //"Deseja confirmar o cancelamento do estorno de compensação?"

	If Select(cArqTmp) <> 0
		DbSelectArea(cArqTmp)
		DbCloseArea()
	EndIf
	
	ChkFile("SE5",.F.,cArqTmp)
	
	Begin Transaction

		dbSelectArea(cArqTmp)
		dbSetOrder(11) //E5-FILIAL+E5_DOCUMEN
		dbSeek(cSeek:= xFilial("SE5")+Alltrim(cChave),.T.)
		While !Eof() .and. cSeek == E5_FILIAL+Alltrim(E5_DOCUMEN)
			//Caso nao seja do mesmo processo de compensacao salta
			//REST cancela todas SEMPRE, independente, para não quebrar comportamento da tela atualmente em uso
			If !lRestCall .And. cSeq <> (cArqTmp)->E5_SEQ
				dbSelectArea(cArqTmp)
				dbSkip()
				Loop
			EndIf

			aAdd(aRegSE5,Recno())

			DbSelectArea(cArqTmp)
			DbSkip()
		EndDo


		For nXi:= 1 To Len(aRegSE5)

			DbSelectArea(cArqTmp)
			DbGoto(aRegSE5[nXi])

			//Posiciona no titulo principal
			DbSelectArea(cArq)

			//Verifica abatimento
			nSldAbat	:= SumAbatFin((cArqTmp)->E5_NUM,(cArqTmp)->E5_PARCELA,Val(SE1->E1_MOEDA),"V",,cArq,cPontArq, "ES")

			//Posiciona no titulo principal
			DbSelectArea(cArq)
			DbSetOrder(1) //E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE
			DbSeek(xFilial(cArq)+(cArqTmp)->(E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_SERIE) )
			If !Eof()
				If RecLock(cArq,.F.)
					&(cArq+cPontArq+"_SALDO") += ((cArqTmp)->E5_VALPAG +nSldAbat)  //(xMoeda(SE5->E5_VALPAG,1,Val(SE1->E1_MOEDA),SE5->E5_DATA)+xMoeda(SE5->E5_VALIRRF,1,Val(SE1->E1_MOEDA),SE5->E5_DATA)+xMoeda(SE5->E5_DESC,1,Val(SE1->E1_MOEDA),SE5->E5_DATA)-xMoeda(SE5->E5_JUROS,1,Val(SE1->E1_MOEDA),SE5->E5_DATA))
					&(cArq+cPontArq+"_STATUS"):= If(&(cArq+cPontArq+"_SALDO") > 0," ","1")
					MsUnlock()
				EndIf
				
				//Para exclusao do lancamento contabil, deve estar posicionado no SE5
				DbSelectArea(cArqTmp)
				CTB_Del(cArqTmp)

                If SE5->( Recno() ) == aRegSE5[nXi]
					DbSelectArea("SE5")
					If RecLock("SE5",.F.)
						dbDelete()
						MsUnlock()
					EndIf
                Else
					DbSelectArea(cArqTmp)
					If RecLock(cArqTmp,.F.)
						dbDelete()
						MsUnlock()
					EndIf
				EndIf
			EndIf

			If !Empty(SE1->E1_VEND1)
				M130ExcCom(SE1->E1_VEND1,SE1->E1_NUM,SE1->E1_SERIE,(cArqTmp)->E5_CTRCOM)
			EndIf
			If !Empty(SE1->E1_VEND2)
				M130ExcCom(SE1->E1_VEND2,SE1->E1_NUM,SE1->E1_SERIE,(cArqTmp)->E5_CTRCOM)
			EndIf
			If !Empty(SE1->E1_VEND3)
				M130ExcCom(SE1->E1_VEND3,SE1->E1_NUM,SE1->E1_SERIE,(cArqTmp)->E5_CTRCOM)			
			EndIf
		Next nXi   

	End Transaction
EndIf

If Select(cArqTmp) <> 0
	DbSelectArea(cArqTmp)
	DbCloseArea()
EndIf

RestArea(aAreaSE2)
RestArea(aAreaSE1)
RestArea(aAreaOld)

If lRestCall
	smrestresponse('{"result":"Estorno da compensação efetuado com sucesso!"}', .T.)
Endif

Return .T.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M090Seq³ Autor ³ Edson Maricate         ³ Data ³ 04-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a sequencia para controle do movimento de baixa       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M090SEQ(cChavPes)
Local bIndexKey  := {|| E5_FILIAL+E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA }
Local aAreaSE5   := GetAreas({"SE5"})
Local cSequencia := "00"
Local cSeek

dbSelectArea("SE5")
dbSetOrder(3) //E5_FILIAL+E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_RECPAG+E5_SERIE
cSeek := Left(xFilial("SE5")+cChavPes, Len(Eval(bIndexKey)))
dbseek(cSeek)

While !Eof() .And. cSeek== Eval(bIndexKey)
	If cSequencia < SE5->E5_SEQ
		cSequencia := SE5->E5_SEQ
	Endif
	dbSkip()
EndDo

cSequencia := Soma1(cSequencia,2)
RestAreas(aAreaSE5)

Return(cSequencia)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ChkComiss ³ Autor ³WILSON JORGE TEDOKON   ³ Data ³ 25-03-2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se gerou comissao.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ChkComiss(cPessoa, cNum, cParcela, cSerie, nValor)
Local aArea     := GetArea()
Local nValVend  := 0
Local nValCli   := 0
Local nRet      := nValor

DbSelectArea("SE3")
DbSetOrder(3)

If DbSeek(xFilial("SE3")+cNum+cParcela)
	While 	SE3->( !Eof() ) .and. ;
			SE3->(E3_FILIAL+E3_NUM+E3_PARCELA) ==;
			xFilial("SE3")+cNum+cParcela
	
		If SE3->E3_SERIE == cSerie
			If SE3->E3_TIPO == "V"
				nValVend  += SE3->E3_BASE
			EndIf
			If SE3->E3_TIPO == "C"
				nValCli   += SE3->E3_BASE
			EndIf
		EndIf
		
		SE3->( DbSkip())
	EndDo
EndIf

If nValVend > 0
	nRet := nValor - nValVend
ElseIf nValCli > 0
	nRet := nValor - nValCli
EndIf            

If nRet < 0
	nRet := 0
EndIf

RestArea( aArea )
Return nRet

