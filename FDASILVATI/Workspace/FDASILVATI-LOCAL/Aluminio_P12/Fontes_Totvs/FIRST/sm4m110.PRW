#INCLUDE "SM4M110.ch"
#INCLUDE "PROTHEUS.CH"

#define __CFO			1	// C¢digo do CFO
#define __ICMS  		2	// Aliquota do ICMS
#define __VALTOT		3	// Valor total da Mercadoria
#define __VALIPI		4 	// Valor do IPI
#define __VALICM		5	// Valor do ICMS
#define __ALIQIPI	6	// Aliquota de IPI
#define __TES			7	// C¢digo do TES
#define __ISS			8	// C¢digo de Servi‡o do ISS
#define __DESCON		9	// Desconto do Item

//STATIC lFisLivro := .F.//(SuperGetMV("MV_LJLVFIS",,1) == 2)		// Utiliza novo conceito para geracao do SF3

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ SM4M110  ³ Autor ³ Daniel A.M.Moreira    ³ Data ³02.09.2008  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Reprocessamento dos Livros Fiscais                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpL1: Indica se foi chamado por uma rotina automatica        ³±±
±±³          ³ExpA2: Parametros da rotina automatica                        ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION SM4M110

LOCAL nOpcA		:=	0
LOCAL aSays		:=	{}
LOCAL aButtons	:=	{} 
Local aPerg := {}
Local oObj      
Local cPerg := "M4M110"

Private aNfvRetIr	:= {}//Variável  usada no SmallXFis para calcular o acumulado de IR. Rafael Almeida 11/02/2010
Private aNFBasRet	:= {}//Variável  usada no SmallXFis para calcular o acumulado de PIS/COFINS/CSLL. Rafael Almeida 11/02/2010

AAdd(aPerg,{cPerg,"01","Data Inicial       ?","¨Fecha Inicial     		?","Initial Date       ?","mv_ch1","D",8,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aPerg,{cPerg,"02","Data Final         ?","¨Fecha Final       		?","Final Date         ?","mv_ch2","D",8,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aPerg,{cPerg,"03","Livro De           ?","¨De Libro          		?","From record        ?","mv_ch3","N",1,0,0,"C","","","Entrada","Entrada","Inflow","","","Saida","Salida","Outflow","","","Ambos","Ambos","Bolth","","","","","","","","","","","",""})
AAdd(aPerg,{cPerg,"04","Nota Fiscal De     ?","¨De Factura           ?","From invoice       ?","mv_ch4","C",9,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aPerg,{cPerg,"05","Nota Fiscal Ate    ?","¨A Factura            ?","To invoice         ?","mv_ch5","C",9,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aPerg,{cPerg,"06","Serie De           ?","¨De Serie             ?","From series        ?","mv_ch6","C",3,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aPerg,{cPerg,"07","Serie Ate          ?","¨A Serie              ?","To series          ?","mv_ch7","C",3,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aPerg,{cPerg,"08","Pessoa De          ?","¨De Person            ?","From Person        ?","mv_ch8","C",6,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","","SA1"})
AAdd(aPerg,{cPerg,"09","Pessoa Ate         ?","¨A Persona            ?","To Person          ?","mv_ch9","C",6,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","","SA1"})
AAdd(aPerg,{cPerg,"10","Filial De          ?","¨De Sucursal          ?","From Branch        ?","mv_ch10","C",4,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aPerg,{cPerg,"11","Filial Ate         ?","¨A Sucursal           ?","To Branch          ?","mv_ch11","C",4,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","",""})

//Cria o grupo de perguntas no SX1
CreateSX1(aPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da Interface com o usuario                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

AADD(aSays,STR0001 ) //"Esta  rotina ira refazer os Livros Fiscais referente ao periodo"
AADD(aSays,STR0002 ) //"informado e o tipo, se Entrada ou Sa¡da. ATENCAO! Esta rotina"
AADD(aSays,STR0003 ) //"devera ser executada em modo mono-usuario."

AADD(aButtons,{ 5,.T.,{|o| Pergunte(cPerg,.T.) }} )
AADD(aButtons,{ 1,.T.,{|o| nOpca:= 1, o:oWnd:End() }} )
AADD(aButtons,{ 2,.T.,{|o| o:oWnd:End() }} )

FormBatch(STR0004,aSays,aButtons,,190,450 ) //"Reprocessamento Fiscal"

IF nOpcA == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica ultima data para operacoes fiscais                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FisChkDt(mv_par01) .And. FisChkDt(mv_par02)
		If cPaisLoc == "BRA"
			If (mv_par03  == 2) .Or. (mv_par03  == 3)
					Processa({|lEnd| A930RPSaida()})
			Endif	
			If (mv_par03  == 1) .Or. (mv_par03  == 3)
					Processa({|lEnd| A930RPEntrada()})
			EndIf
		Else
				Processa({||A930RepLoc()})
		EndIf
	EndIf
EndIf

Return(.T.)



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A930RPEntr³ Autor ³ Daniel A.M.Moreira    ³ Data ³02.09.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de reprocessamento das notas fiscal de entrada        ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpL1: Indica se nao existe interface                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo reprocessar os livros fiscais  ³±±
±±³          ³das notas de entrada.                                        ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A930RPEntrada()

Local aOtimizacao 	:= {}
Local cQuery      	:= ""
Local cAlias      	:= "SF1"
Local cIndex      	:= ""
Local lQuery      	:= .F.
Local lRefaz      	:= .F.
//Local lUsaCfps	  	:= GetNewPar("MV_USACFPS",.F.)
Local xWhile	  	  := ""
Local cFilOri		    := cFilAnt
Local cFilIni 		  := Iif(Empty(MV_PAR10),cFilAnt,MV_PAR10)
Local cFilFin 		  := Iif(Empty(MV_PAR11),cFilAnt,MV_PAR11)

#IFDEF TOP
	Local nX          := 0
	Local aStru       := {}
#ENDIF		

dbSelectArea("XX2")
dbSetOrder(1)
ProcRegua(IIf(Val(cFilFin)-Val(cFilIni)==0,1,Val(cFilFin)-Val(cFilIni)))
dbSeek(cFilIni,.T.)
Do While !XX2->(Eof ()) .And. XX2->(XX2_GRUPO+XX2_CODFIL)<=cFilFin

  	IncProc(AllTrim(XX2->XX2_DSCFIL)+"/"+XX2->(XX2_GRUPO+XX2_CODFIL))
	
	cFilAnt 		:= XX2->(XX2_GRUPO+XX2_CODFIL)	
	aOtimizacao		:= {}
	cQuery			:= ""
  	cAlias			:= "SF1"
	cIndex			:= ""
	lQuery			:= .F.
	lRefaz			:= .F.
	nX			  	:= 0
	xWhile			:= ""
	
	MaFisSX6() //  Verifica se a empresa possui parâmetros.
	
	dbSelectArea("SF1")
	dbSetOrder(1)
	cQuery += "F1_FILIAL='"+xFilial("SF1")+"'.AND."
	cQuery += "DTOS(F1_DTDIGIT)>='"+DTOS(MV_PAR01)+"'.AND."
	cQuery += "DTOS(F1_DTDIGIT)<='"+DTOS(MV_PAR02)+"'.AND."
	cQuery += "F1_DOC>='"+ALLTRIM(MV_PAR04)+"'.AND."
	cQuery += "F1_DOC<='"+ALLTRIM(MV_PAR05)+"'.AND."
	cQuery += "F1_SERIE>='"+MV_PAR06+"'.AND."
	cQuery += "F1_SERIE<='"+MV_PAR07+"'.AND."
	cQuery += "F1_PESSOA>='"+MV_PAR08+"'.AND."
	cQuery += "F1_PESSOA<='"+MV_PAR09+"'"

	cIndex := CriaTrab(,.F.)
	IndRegua("SF1",cIndex,IndexKey(),,cQuery)
	dbGotop()

	dbSelectArea(cAlias)	
  	ProcRegua(SF1->(LastRec()))
	
	While ( !Eof() )
	
		lRefaz := .T.			
	
		If lRefaz
			dbSelectArea("SF3")
			dbSetOrder(1)
			MsSeek(xFilial("SF3")+Dtos((cAlias)->F1_DTDIGIT)+SubStr((cAlias)->F1_DOC+Space(03),1,9)+(cAlias)->F1_SERIE+(cAlias)->F1_PESSOA)
		
			xWhile := "SF3->F3_FILIAL == xFilial('SF3') .And. SF3->F3_NFISCAL == SUBSTR((cAlias)->F1_DOC+SPACE(03),1,9) .And. "
			xWhile += "SF3->F3_SERIE == (cAlias)->F1_SERIE .And. SF3->F3_CLIEFOR == (cAlias)->F1_PESSOA .And. "
			xWhile += "SubStr(SF3->F3_CFO,1,1)<'5'"	
			xWhile := &('{||'+xWhile+'}')
		
			While !Eof() .And. Eval(xWhile)
				If SF3->F3_FORMUL=(cAlias)->F1_FORMUL .And. SF3->F3_REPROC == "N"
					lRefaz := .F.
					Exit
				EndIf
				dbSelectArea("SF3")		
				dbSkip()
			EndDo
		EndIf
		If lRefaz
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posicionando cadastro de clientes/fornecedores³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SA1->(dbSetOrder(1))
			SA1->(MsSeek(xFilial("SA1")+(cAlias)->F1_PESSOA))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Carrega a Nota Fiscal SF3 referente a Notas Fiscais de Entrada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MaFisIniNF(1,IIf(lQuery,(cAlias)->SF1RECNO,SF1->(RecNo())),@aOtimizacao,cAlias,.T.)
			
			Begin Transaction
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Efetua a exclusao dos registros referente a Nota Fiscal no SF3³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SF3")
				dbSetOrder(1)
				MsSeek(xFilial("SF3")+Dtos((cAlias)->F1_DTDIGIT)+SubStr((cAlias)->F1_DOC+Space(03),1,9)+(cAlias)->F1_SERIE+(cAlias)->F1_PESSOA)
							
				While !Eof() .And. Eval(xWhile)
					If Empty(SF3->F3_DTCANC)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Efetua a exclusao dos registros referente a Nota Fiscal no SFT³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If AliasInDic("SFT")
							dbSelectArea("SFT")
							dbSetOrder(3)
							MsSeek(xFilial("SFT")+"E"+SF3->F3_CLIEFOR+SF3->F3_SERIE+SF3->F3_NFISCAL+SF3->F3_IDENTFT)
							While !Eof() .And.;
								xFilial("SFT")+"E"+SF3->F3_CLIEFOR+SF3->F3_SERIE+SF3->F3_NFISCAL+SF3->F3_IDENTFT==;
								xFilial("SFT")+"E"+SFT->FT_CLIEFOR+SFT->FT_SERIE+SFT->FT_NFISCAL+SFT->FT_IDENTF3
								//
								RecLock('SFT',.F.,.T.)
									dbDelete()
								MsUnlock()
								//
								dbSelectArea("SFT")
								dbSkip()
							EndDo
						EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Efetua a exclusao dos registros referente a Nota Fiscal no SF3³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						RecLock('SF3',.F.,.T.)
						dbDelete()
						MsUnlock()
					EndIf
					dbSelectArea("SF3")
					dbSkip()
				EndDo
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ executa a funcao de livros fiscais                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
				MaFisSetLv(.T.)				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿				
				//³ Inicializa a gravacao nas funcoes Fiscais               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MaFisWrite()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Efetua a gravacao dos registros referente a Nota no SF3 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MaFisReprocess()
				MaFisAtuSF3(1,"E",IIf(lQuery,(cAlias)->SF1RECNO,SF1->(RecNo())),"","","")
				If SF1->F1_STATUS=="2"
					MaFisAtuSF3(3,"E",IIf(lQuery,(cAlias)->SF1RECNO,SF1->(RecNo())),"","","")
				EndIf
				
				//MAFISCDA(,,.T.,(cAlias)->("E"+F1_ESPECIE+F1_FORMUL+F1_DOC+F1_SERIE+F1_PESSOA),(cAlias)->F1_FORMUL,cAlias)
				//MAFISCDA(,2,,(cAlias)->("E"+F1_ESPECIE+F1_FORMUL+F1_DOC+F1_SERIE+F1_PESSOA),(cAlias)->F1_FORMUL,cAlias)
			End Transaction
			MaFisEnd()
		EndIf
		dbSelectArea(cAlias)
		dbSkip()

		IncProc(STR0006+" "+Dtoc((cAlias)->F1_DTDIGIT)+" "+STR0007+" "+(cAlias)->F1_SERIE+"-"+(cAlias)->F1_DOC)		

	EndDo
	
	XX2->(dbSkip())
	If ( lQuery )
		dbSelectArea(cAlias)
		dbCloseArea()
		dbSelectArea("SF1")
	Else
		dbSelectArea("SF1")
		RetIndex("SF1")
	EndIf
	
EndDo
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Volta a empresa anteriormente selecionada.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFilAnt := cFilOri

Return( .T. )
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A930RPSaid³ Autor ³ Daniel A.M.Moreira    ³ Data ³02.09.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de reprocessamento das notas fiscal de Saida          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpL1: Indica se nao existe interface                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo reprocessar os livros fiscais  ³±±
±±³          ³das notas de saida.                                          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A930RPSaida

Local aOtimizacao := {}
Local cQuery      := ""
Local cAlias      := "SF2"
Local cIndex      := ""
Local lQuery      := .F.
Local lRefaz      := .F.
//Local lUsaCfps	  := GetNewPar("MV_USACFPS",.F.)
Local xWhile	  := ""

#IFDEF TOP
	Local nX          := 0
	Local aStru       := {}
#ENDIF

Local cFilOri		  := cFilAnt
Local cFilIni 		:= Iif(Empty(MV_PAR10),cFilAnt,MV_PAR10)
Local cFilFin 		:= Iif(Empty(MV_PAR11),cFilAnt,MV_PAR11)
Local cOrigLan		:= ""

dbSelectArea("XX2")
dbSetOrder(1)
ProcRegua(IIf(Val(cFilFin)-Val(cFilIni)==0,1,Val(cFilFin)-Val(cFilIni)))
dbSeek(cFilIni,.T.)
Do While !XX2->(Eof ()) .And. XX2->(XX2_GRUPO+XX2_CODFIL)<=cFilFin

  	IncProc(AllTrim(XX2->XX2_DSCFIL)+"/"+XX2->(XX2_GRUPO+XX2_CODFIL))
	
	cFilAnt 	:= XX2->(XX2_GRUPO+XX2_CODFIL)
	#IFDEF TOP
		aStru       := {}
	#ENDIF
	aOtimizacao := {}
	cQuery      := ""
	cAlias      := "SF2"
	cIndex      := ""
	lQuery      := .F.
	lRefaz      := .F.
	nX          := 0
	xWhile	  	:= ""
	
	MaFisSX6() //  Verifica se a empresa possui parâmetros.
	
	dbSelectArea("SF2")
	dbSetOrder(1)

	cQuery += "F2_FILIAL='"+xFilial("SF2")+"'.AND."
	cQuery += "DTOS(F2_EMISSAO)>='"+DTOS(MV_PAR01)+"'.AND."
	cQuery += "DTOS(F2_EMISSAO)<='"+DTOS(MV_PAR02)+"'.AND."
	cQuery += "F2_DOC>='"+ALLTRIM(MV_PAR04)+"'.AND."
	cQuery += "F2_DOC<='"+ALLTRIM(MV_PAR05)+"'.AND."
	cQuery += "F2_SERIE>='"+MV_PAR06+"'.AND."
	cQuery += "F2_SERIE<='"+MV_PAR07+"'.AND."
	cQuery += "F2_PESSOA>='"+MV_PAR08+"'.AND."
	cQuery += "F2_PESSOA<='"+MV_PAR09+"'"

	cIndex := CriaTrab(,.F.)
	IndRegua('SF2',cIndex,IndexKey(),,cQuery)
	dbGotop()
                       
	dbSelectArea(cAlias)
	ProcRegua(SF2->(LastRec()))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a delecao dos registros provenientes do Mapa Resumo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  //	If lFisLivro
  //		A930LjDelF3()
  //   EndIf
	
	While !Eof()
	
		lRefaz := .T.

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Desconsiderar F2 que tenham sido gerados pelo LOJA e NFs sobre cupom³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		//SD2->(dbSetOrder(3))
		//If SD2->(dbSeek(xFilial("SD2")+(cAlias)->F2_DOC+(cAlias)->F2_SERIE+(cAlias)->F2_PESSOA))
		//	cOrigLan := SD2->D2_ORIGLAN
		//Endif
		
		If lRefaz //.And. IIf(!lFisLivro,(!(cAlias)->F2_ECF == "S" .AND. Empty((cAlias)->F2_NFCUPOM)) .Or. ((cAlias)->F2_ECF == "S" .AND. cOrigLan<>"LO" ),.T.)
			
			dbSelectArea("SF3")
			dbSetOrder(1)
			MsSeek(xFilial("SF3")+Dtos((cAlias)->F2_EMISSAO)+SubStr((cAlias)->F2_DOC+Space(03),1,9)+(cAlias)->F2_SERIE+(cAlias)->F2_PESSOA+"5",.T.)
				
			xWhile := "SF3->F3_FILIAL == xFilial('SF3') .And. SF3->F3_NFISCAL == SUBSTR((CALIAS)->F2_DOC+SPACE(03),1,9) .And. "
			xWhile += "SF3->F3_SERIE == (cAlias)->F2_SERIE .And. SF3->F3_CLIEFOR == (cAlias)->F2_PESSOA .And. "
			xWhile += "Left(SF3->F3_CFO,1)>='5'"
			xWhile := &('{||'+xWhile+'}')
	
			While !Eof() .And. Eval(xWhile)
				If SF3->F3_REPROC == "N"
					lRefaz := .F.
					Exit
				EndIf
				dbSelectArea("SF3")		
				dbSkip()
			EndDo
			If lRefaz
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Posicionando cadastro de clientes/fornecedores³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SA1->(dbSetOrder(1))
				SA1->(MsSeek(xFilial("SA1")+(cAlias)->F2_PESSOA))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Carrega a Nota Fiscal SF3 referente a Notas Fiscais de Entrada³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MaFisIniNF(2,IIf(lQuery,(cAlias)->SF2RECNO,SF2->(RecNo())),@aOtimizacao,cAlias,.T.,"SM4M110")
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Efetua a exclusao dos registros referente a Nota Fiscal no SF3³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Begin Transaction
					dbSelectArea("SF3")
					dbSetOrder(1)
					MsSeek(xFilial("SF3")+Dtos((cAlias)->F2_EMISSAO)+SubStr((cAlias)->F2_DOC+Space(03),1,9)+(cAlias)->F2_SERIE+(cAlias)->F2_PESSOA+"5",.T.)
							  
					While !Eof() .And. Eval(xWhile)
						If Empty(SF3->F3_DTCANC)
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Efetua a exclusao dos registros referente a Nota Fiscal no SFT³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If AliasInDic("SFT")
								dbSelectArea("SFT")
								dbSetOrder(3)
								MsSeek(xFilial("SFT")+"S"+SF3->F3_CLIEFOR+SF3->F3_SERIE+SF3->F3_NFISCAL+SF3->F3_IDENTFT)
								While !Eof() .And.;
									xFilial("SFT")+"S"+SF3->F3_CLIEFOR+SF3->F3_SERIE+SF3->F3_NFISCAL+SF3->F3_IDENTFT==;
									xFilial("SFT")+"S"+SFT->FT_CLIEFOR+SFT->FT_SERIE+SFT->FT_NFISCAL+SFT->FT_IDENTF3
									//
									RecLock('SFT',.F.,.T.)
										dbDelete()
									MsUnlock()
									//
									dbSelectArea("SFT")
									dbSkip()
								EndDo
							EndIf
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Efetua a exclusao dos registros referente a Nota Fiscal no SF3³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							RecLock('SF3',.F.,.T.)
							dbDelete()
							MsUnlock()
						EndIf
						dbSelectArea("SF3")
						dbSkip()
					EndDo
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ executa a funcao de livros fiscais                      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
					MaFisSetLv(.T.)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Inicializa a gravacao nas funcoes Fiscais               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					MaFisWrite()
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Efetua a gravacao dos registros referente a Nota no SF3 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					MaFisReprocess()
					
					MaFisAtuSF3(1,"S",IIf(lQuery,(cAlias)->SF2RECNO,SF2->(RecNo())),cAlias,"","SM4M110")
					If SF2->F2_STATUS=="2"
						MaFisAtuSF3(3,"S",IIf(lQuery,(cAlias)->SF2RECNO,SF2->(RecNo())),cAlias,"","SM4M110")
					EndIf
					
					//MAFISCDA(,,.T.,(cAlias)->("S"+F2_ESPECIE+"S"+F2_DOC+F2_SERIE+F2_PESSOA),"S",cAlias)
					//MAFISCDA(,2,,(cAlias)->("S"+F2_ESPECIE+"S"+F2_DOC+F2_SERIE+F2_PESSOA),"S",cAlias)
				End Transaction
			EndIf
		EndIf
		dbSelectArea(cAlias)
		dbSkip()

		IncProc(STR0006+" "+Dtoc((cAlias)->F2_EMISSAO)+" "+STR0007+" "+(cAlias)->F2_SERIE+"-"+(cAlias)->F2_DOC)

	EndDo
	
	If lQuery
		dbSelectArea(cAlias)
		dbCloseArea()
		dbSelectArea("SF2")	
	Else
		dbSelectArea("SF2")
		RetIndex("SF2")
	EndIf
    
		XX2->(dbSkip())

EndDo
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Volta a empresa anteriormente selecionada.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cFilAnt := cFilOri

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A930RepLoc   ³ Autor ³ Lucas             ³ Data ³ 23/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua reprocessamento para outros paises...               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA930                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A930RepLoc(lAuto)
LOCAL bBaseD1 := { |x| "D1_BASIMP"+x }
LOCAL bBaseD2 := { |x| "D2_BASIMP"+x }
LOCAL bBaseF3 := { |x| "F3_BASIMP"+x }
LOCAL bVImpD1 := { |x| "D1_VALIMP"+x }
LOCAL bVImpD2 := { |x| "D2_VALIMP"+x }
LOCAL bVImpF3 := { |x| "F3_VALIMP"+x }
LOCAL bAliqD1 := { |x| "D1_ALQIMP"+x }
LOCAL bAliqD2 := { |x| "D2_ALQIMP"+x }
LOCAL bAliqF3 := { |x| "F3_ALQIMP"+x }
LOCAL aBase:={},aVImp:={},aAliq:={},aExentas:={}
LOCAL aImpVarSD1 := { 0,0,0,0,0,{} }
LOCAL aImpVarSD2 := { 0,0,0,0,0,{} }
LOCAL aLivro     := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define tipo de Filtro a utilizar.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL cTipoMov := Str(mv_par03,1)
LOCAL nTotImpItem := 0
LOCAL nTotBase		:= 0
Local lAchou		:=	.F.
LOCAL aGetBook

PRIVATE cNFiscal  := CriaVar("F3_NFISCAL")
PRIVATE cSerie	   := CriaVar("F3_SERIE")
PRIVATE cEspecie  := CriaVar("F3_ESPECIE")
PRIVATE cTipo     := CriaVar("F3_ESPECIE")
PRIVATE dDEmissao := dDataBase
PRIVATE nMoedaCor := 1
PRIVATE nTxMoeda  := 1.00
//Temporario. Bruno. Nao foi usado a variuavel nTaxa como estava previsto
//o que pode dar problemas no calculo de livros, por isso se define nTaxa
PRIVATE nTaXa  := 1.00

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apagar do LIVROS FISCAIS os registros a REPROCESSAR³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A930DelSF3()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Reprocessar entradas...				                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cTipoMov == "1") .Or. (cTipoMov == "3")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Indice Condicional de SF1 para processar entradas.	 	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aInd := {}
	cIndexSF1 := CriaTrab(Nil,.F.)
	AADD(aInd,cIndexSF1)
	dbSelectArea("SF1")
	cKeySF1 := "F1_FILIAL+DTOS(F1_DTDIGIT)"
	cFiSF1 := 'F1_TIPO=="C".Or.F1_TIPO=="N".Or.F1_TIPO==" "'
	#IFDEF TOP
		cFiSF1 +=" .And. DTOS(F1_DTDIGIT) >= '"+DTOS(MV_PAR01)+"' .And. DTOS(F1_DTDIGIT) <= '"+DTOS(MV_PAR02)+" ' "
	#ELSE
		cFiSF1 +='.And. DTOS(F1_DTDIGIT) >= "'+DTOS(MV_PAR01)+'" .And. DTOS(F1_DTDIGIT) <= "'+DTOS(MV_PAR02)+'"'
	#ENDIF
	IndRegua("SF1",cIndexSF1,cKeySF1,,cFISF1,"Seleccionando Registros...")

	nIndexSF1 := RetIndex("SF1")
	dbSelectArea("SF1")

	#IFNDEF TOP
		dbSetIndex(cIndexSF1+OrdBagExt())
	#ENDIF

	dbSetOrder(nIndexSF1+1)
	dbGoTop()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Indice Condicional de SF1 para processar entradas.	 	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aInd := {}
	cIndexSD1 := CriaTrab(Nil,.F.)
	AADD(aInd,cIndexSD1)
	dbSelectArea("SD1")
	cKeySD1 := "D1_FILIAL+D1_DOC+D1_SERIE+D1_PESSOA+D1_CF"

	IndRegua("SD1",cIndexSD1,cKeySD1,,,"Seleccionando Registros...")

	nIndexSD1 := RetIndex("SD1")
	dbSelectArea("SD1")

	#IFNDEF TOP
		dbSetIndex(cIndexSD1+OrdBagExt())
	#ENDIF
	dbSetOrder(nIndexSD1+1)
	dbGoTop()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia reprocessamento                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcRegua( SF1->(RecCount()) )

	dbSelectArea("SF1")
	MsSeek(xFilial("SF1")+DTOS(mv_par01),.T.)
	While !Eof() .and. F1_FILIAL == xFilial("SF1") .and. SF1->F1_DTDIGIT >= mv_par01 ;
			.and. SF1->F1_DTDIGIT<= mv_par02

		cNFiscal  := SF1->F1_DOC
		cSerie    := SF1->F1_SERIE
		cEspecie  := SF1->F1_ESPECIE
		cTipo	  := SF1->F1_ESPECIE
		dDEmissao := SF1->F1_EMISSAO
		nMoedaCor := SF1->F1_MOEDA
		nTxMoeda  := SF1->F1_TXMOEDA
		nTaxa     := SF1->F1_TXMOEDA

		SA1->( dbSetOrder(1) )
		SA1->( MsSeek(xFilial("SA1")+SF1->F1_PESSOA) )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Movimenta a Regua de processamento  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc()

		lAchou	:=	.F.
		dbSelectArea("SD1")
		MsSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA)
		If Found()
			//While !eof() .and. Alltrim(SF1->F1_ESPECIE) <>  Alltrim(SD1->D1_ESPECIE) .And. ;
			//		SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA == D1_DOC+D1_SERIE+D1_PESSOA
			//	DbSkip()
			//	Loop
			//EndDo
			//If Alltrim(SF1->F1_ESPECIE) ==  Alltrim(SD1->D1_ESPECIE) .And. ;			
			//		SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA == D1_DOC+D1_SERIE+D1_PESSOA
				lAchou	:=	.T.
			//EndIf
		EndIf
		If lAchou
			cTES     := "   "
			cCFO     := "   "

			While !Eof() .and. D1_FILIAL == xFilial("SD1");
					.and. D1_DOC == SF1->F1_DOC;
					.and. D1_SERIE == SF1->F1_SERIE;
					.and. D1_PESSOA == SF1->F1_PESSOA

				//If Alltrim(SF1->F1_ESPECIE) <>  Alltrim(SD1->D1_ESPECIE)
				//	dbSkip()
				//	Loop
				//EndIf

				cTES     := SD1->D1_TES
				cCFO     := SD1->D1_CF
				aLivro   := {}
				aBase    := {}
				aVImp    := {}
				aAliq    := {}
				aExentas := { 0,0 }

				While !Eof() .and. D1_FILIAL == xFilial("SD1");
						.and. D1_DOC == SF1->F1_DOC;
						.and. D1_SERIE == SF1->F1_SERIE;
						.and. D1_PESSOA == SF1->F1_PESSOA;
						.and. D1_CF == cCFO

					//If Alltrim(SF1->F1_ESPECIE) <>  Alltrim(SD1->D1_ESPECIE)
					//	dbSkip()
					//	Loop
					//EndIf

					nTotImpItem := 0
					nTotBase    := 0
					cI := "1"
					nI	:=	1
					While .T.
						If  SD1->(Type(EVAL(bBaseD1,cI))) # "U"
							If nI > Len(aBase)
								Aadd(aBase, SD1->&(EVAL(bBaseD1,cI)))
								Aadd(aVImp, SD1->&(EVAL(bVImpD1,cI)))
								Aadd(aAliq, SD1->&(EVAL(bAliqD1,cI)))
							Else
								aBase[nI] += SD1->&(EVAL(bBaseD1,cI))
								aVImp[nI] += SD1->&(EVAL(bVImpD1,cI))
								aAliq[nI] := IIf(aAliq[nI]==0,SD1->&(EVAL(bAliqD1,cI)),aAliq[nI])
							EndIf
							nTotImpItem += SD1->&(EVAL(bVImpD1,cI))
							nTotBase		+=	aBase[nI]
							cI	:=	Soma1(cI,1)
							nI ++
						Else
							Exit
						EndIf
					Enddo

					If nTotImpItem <= 0
						aExentas[1] := aExentas[1] + xMoeda(SD1->D1_TOTAL-SD1->D1_VALDESC,SF1->F1_MOEDA,1,SF1->F1_DTDIGIT,,SF1->F1_TXMOEDA)
					EndIf

					dbSelectArea("SF4")
					dbSetOrder(1)
					MsSeek(xFilial("SF4")+SD1->D1_TES)
					If Found()
						// Calcula o Livro
						aLivro := GetBook( @aGetBook, aImpVarSD1, "C", nTaxa, aLivro, "E" )
					EndIf

					dbSelectArea("SD1")
					dbSkip()
				End

				If Len(aLivro) > 0

					If aBase[1]+aBase[2]+aBase[3]+aBase[4]+aBase[5]+aBase[6] > 0 .or.;
							aExentas[1] > 0

						dbSelectArea("SF3")
						dbSetOrder(1)
						MsSeek(xFilial("SF3")+DTOS(SF1->F1_DTDIGIT)+SubStr(SF1->F1_DOC+Space(03),1,9)+SF1->F1_SERIE+SF1->F1_PESSOA+cCFO)
						If ! Found()
							RecLock("SF3",.T.)
							Replace F3_FILIAL	  With xFilial("SF3")
							Replace F3_ENTRADA	  With SF1->F1_DTDIGIT
							Replace F3_NFISCAL   With SF1->F1_DOC
							Replace F3_SERIE	  With SF1->F1_SERIE
							Replace F3_CLIEFOR	  With SF1->F1_PESSOA
							Replace F3_ESTADO    With SF1->F1_EST
							Replace F3_EMISSAO   With SF1->F1_EMISSAO
							Replace F3_ESPECIE   With SF1->F1_ESPECIE
							Replace F3_VALCONT   With xMoeda(SF1->F1_VALBRUT,SF1->F1_MOEDA,1,SF1->F1_DTDIGIT,,nTaxa)
							Replace F3_REPROC    With "S"
							Replace F3_TES	      With cTES
							Replace F3_CFO       With cCFO
							Replace F3_TIPOMOV   With "C"
							Replace F3_TIPO      With SF1->F1_TIPO
							MsUnLock()
						EndIf
						if SF3->F3_REPROC != "N"
							RecLock("SF3",.F.)
							cI := "1"
							nI := 1
							While .T.
								If  SF3->(Type(EVAL(bBaseF3,cI))) # "U"
									Replace &(EVAL(bBaseF3,cI))  With xMoeda(aBase[nI],SF1->F1_MOEDA,1,SF1->F1_DTDIGIT,,SF1->F1_TXMOEDA)
									Replace &(EVAL(bVImpF3,cI))  With xMoeda(aVImp[nI],SF1->F1_MOEDA,1,SF1->F1_DTDIGIT,,SF1->F1_TXMOEDA)
									Replace &(EVAL(bAliqF3,cI))  With aAliq[nI]
									cI	:=	Soma1(cI,1)
									nI	++
								Else
									Exit
								EndIf
							Enddo
							Replace F3_EXENTAS	With aExentas[1]
							Replace F3_OUTRAS		With aExentas[2]
							If SF1->( Deleted() )
								Replace F3_CANCEL	With "S"
							EndIf
							MsUnLock()
						EndIf
					EndIf
				EndIf
				dbSelectArea("SD1")
			End
		EndIf
		dbSelectArea("SF1")
		dbSkip()
	End

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Indice Condicional de SF1 para processar entradas.	 	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aInd := {}
	cIndexSF2 := CriaTrab(Nil,.F.)
	AADD(aInd,cIndexSF2)
	dbSelectArea("SF2")
	cKeySF2 := "F2_FILIAL+DTOS(F2_EMISSAO)"
	cFiSF2 := 'F2_TIPO=="D"'
	#IFDEF TOP
		cFiSF2 +=" .And. DTOS(F2_EMISSAO) >= '"+DTOS(MV_PAR01)+"' .And. DTOS(F2_EMISSAO) <= '"+DTOS(MV_PAR02)+" ' "
	#ELSE
		cFiSF2 +='.And. DTOS(F2_EMISSAO) >= "'+DTOS(MV_PAR01)+'" .And. DTOS(F2_EMISSAO) <= "'+DTOS(MV_PAR02)+'"'
	#ENDIF
	IndRegua("SF2",cIndexSF2,cKeySF2,,cFISF2,"Seleccionando Registros...")

	nIndexSF2 := RetIndex("SF2")
	dbSelectArea("SF2")

	#IFNDEF TOP
		dbSetIndex(cIndexSF2+OrdBagExt())
	#ENDIF
	dbSetOrder(nIndexSF2+1)
	dbGoTop()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Indice Condicional de SF2 para processar entradas.	 	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aInd := {}
	cIndexSD2 := CriaTrab(Nil,.F.)
	AADD(aInd,cIndexSD2)
	dbSelectArea("SD2")
	cKeySD2 := "D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA+D2_CF"

	IndRegua("SD2",cIndexSD2,cKeySD2,,,"Seleccionando Registros...")

	nIndexSD2 := RetIndex("SD2")
	dbSelectArea("SD2")

	#IFNDEF TOP
		dbSetIndex(cIndexSD2+OrdBagExt())
	#ENDIF
	dbSetOrder(nIndexSD2+1)
	dbGoTop()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia reprocessamento                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lAuto
		ProcRegua( SF2->(RecCount()) )
	Endif

	dbSelectArea("SF2")
	dbSeek(xFilial("SF2")+DTOS(mv_par01),.T.)
	While !Eof() .and. F2_FILIAL == xFilial("SF2")  .AND. F2_EMISSAO >= mv_par01 ;
			.and. F2_EMISSAO <= mv_par02

		cNFiscal  := SF2->F2_DOC
		cSerie    := SF2->F2_SERIE
		cEspecie  := SF2->F2_ESPECIE
		cTipo		 := SF2->F2_ESPECIE
		dDEmissao := SF2->F2_EMISSAO
		nMoedaCor := SF2->F2_MOEDA
		nTxMoeda  := SF2->F2_TXMOEDA
		nTaxa     := SF2->F2_TXMOEDA

		SA1->( dbSetOrder(1) )
		SA1->( dbSeek(xFilial("SA1")+SF2->F2_PESSOA) )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Movimenta a Regua de processamento  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc()

		lAchou	:=	.F.
		dbSelectArea("SD2")
		dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA)

		If Found()
			//While !eof() .and. Alltrim(SF2->F2_ESPECIE) <>  Alltrim(SD2->D2_ESPECIE) .And. ;
			//		SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA == D2_DOC+D2_SERIE+D2_PESSOA
			//	DbSkip()
			//	Loop
			//EndDo
			//If Alltrim(SF2->F2_ESPECIE) ==  Alltrim(SD2->D2_ESPECIE) .And. ;
			//		SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA == D2_DOC+D2_SERIE+D2_PESSOA
				lAchou	:=	.T.
			//EndIf
		EndIf

		If lAchou

			cCFO  := "   "
			cTES  := "   "

			While !Eof() .and. D2_FILIAL == xFilial("SD2");
					.and. D2_DOC == SF2->F2_DOC;
					.and. D2_SERIE == SF2->F2_SERIE;
					.and. D2_PESSOA == SF2->F2_PESSOA

				//If Alltrim(SF2->F2_ESPECIE) <>  Alltrim(SD2->D2_ESPECIE)
				//	dbSkip()
				//	Loop
				//EndIf

				cCFO := SD2->D2_CF
				cTES := SD2->D2_TES

				aLivro   := {}
				aBase    := {}
				aVImp    := {}
				aAliq    := {}
				aExentas := { 0,0 }

				While !Eof() .and. D2_FILIAL == xFilial("SD2");
						.and. D2_DOC == SF2->F2_DOC;
						.and. D2_SERIE == SF2->F2_SERIE;
						.and. D2_PESSOA == SF2->F2_PESSOA;
						.and. D2_CF == cCFO

					//If Alltrim(SF2->F2_ESPECIE) <>  Alltrim(SD2->D2_ESPECIE)
					//	dbSkip()
					//	Loop
					//EndIf

					nTotImpItem := 0
					nTotBase    := 0
					cI := "1"
					nI := 1
					While .T.
						If  SD2->(Type(EVAL(bBaseD2,cI))) # "U"
							If nI > Len(aBase)
								Aadd(aBase, SD2->&(EVAL(bBaseD2,cI)))
								Aadd(aVImp, SD2->&(EVAL(bVImpD2,cI)))
								Aadd(aAliq, SD2->&(EVAL(bAliqD2,cI)))
							Else
								aBase[nI] += SD2->&(EVAL(bBaseD2,cI))
								aVImp[nI] += SD2->&(EVAL(bVImpD2,cI))
								aAliq[nI] := IIf(aAliq[nI]==0,SD2->&(EVAL(bAliqD2,cI)),aAliq[nI])
							EndIf
							nTotImpItem += SD2->&(EVAL(bVImpD2,cI))
							nTotBase		+=	aBase[nI]
							cI := Soma1(cI,1)
							nI ++
						Else
							Exit
						EndIf
					Enddo

					If nTotImpItem <= 0
						aExentas[1] := aExentas[1] + xMoeda(SD2->D2_TOTAL-SD2->D2_DESCON,SF2->F2_MOEDA,1,SF2->F2_EMISSAO,,SF2->F2_TXMOEDA)
					EndIf

					dbSelectArea("SF4")
					dbSetOrder(1)
					dbSeek(xFilial("SF4")+SD2->D2_TES)
					If Found()
						// Calcula o Livro
						aLivro := GetBook( @aGetBook, aImpVarSD2, "V", nTaxa, aLivro, "S" )
					EndIf

					dbSelectArea("SD2")
					dbSkip()
				End

				If Len(aLivro) > 0
					If aBase[1]+aBase[2]+aBase[3]+aBase[4]+aBase[5]+aBase[6] > 0 .or.;
							aExentas[1] > 0

						dbSelectArea("SF3")
						dbSetOrder(1)
						dbSeek(xFilial("SF3")+DTOS(SF2->F2_EMISSAO)+SubStr(SF2->F2_DOC+Space(03),1,9)+SF2->F2_SERIE+SF2->F2_PESSOA+cCFO)
						If ! Found()
							RecLock("SF3",.T.)
							Replace F3_FILIAL	  With xFilial("SF3")
							Replace F3_ENTRADA	  With SF2->F2_EMISSAO
							Replace F3_NFISCAL   With SF2->F2_DOC
							Replace F3_SERIE	  With SF2->F2_SERIE
							Replace F3_CLIEFOR	  With SF2->F2_PESSOA
							Replace F3_ESTADO    With SF2->F2_EST
							Replace F3_VALCONT   With xMoeda(SF2->F2_VALBRUT,SF2->F2_MOEDA,1,SF2->F2_EMISSAO,,nTaxa)
							Replace F3_EMISSAO   With SF2->F2_EMISSAO
							Replace F3_ESPECIE   With SF2->F2_ESPECIE
							Replace F3_REPROC    With "S"
							Replace F3_TES       With cTES
							Replace F3_CFO       With cCFO
							Replace F3_TIPOMOV   With "C"
							Replace F3_TIPO		  With SF2->F2_TIPO
							MsUnLock()
						EndIf
						if SF3->F3_REPROC != "N"
							RecLock("SF3",.F.)
							cI := "1"
							nI := 1
							While .T.
								If  SF3->(Type(EVAL(bBaseF3,cI))) # "U"
									Replace &(EVAL(bBaseF3,cI))  With xMoeda(aBase[nI],SF2->F2_MOEDA,1,SF2->F2_EMISSAO,,SF2->F2_TXMOEDA)
									Replace &(EVAL(bVImpF3,cI))  With xMoeda(aVImp[nI],SF2->F2_MOEDA,1,SF2->F2_EMISSAO,,SF2->F2_TXMOEDA)
									Replace &(EVAL(bAliqF3,cI))  With aAliq[nI]
									cI := Soma1(cI,1)
									nI ++
								Else
									Exit
								EndIf
							EndDo

							Replace F3_EXENTAS	With aExentas[1]
							Replace F3_OUTRAS		With aExentas[2]
							If SF2->( Deleted() )
								Replace F3_CANCEL	With "S"
							EndIf
							MsUnLock()
						EndIf	

					EndIf
				EndIf
				dbSelectArea("SD2")
			End
		EndIf
		dbSelectArea("SF2")
		dbSkip()
	End

	dbSelectArea("SD2")
	RetIndex("SD2")
	FErase( cIndexSD2+OrdBagExt())

	dbSelectArea("SF2")
	RetIndex("SF2")
	FErase( cIndexSF2+OrdBagExt())

	dbSelectArea("SD1")
	RetIndex("SD1")
	FErase( cIndexSD1+OrdBagExt())

	dbSelectArea("SF1")
	RetIndex("SF1")
	FErase( cIndexSF1+OrdBagExt())

Endif
If (cTipoMov == "2") .Or. (cTipoMov == "3")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Indice Condicional de SF1 para processar entradas.	 	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aInd := {}
	cIndexSF1 := CriaTrab(Nil,.F.)
	AADD(aInd,cIndexSF1)
	dbSelectArea("SF1")
	cKeySF1 := "F1_FILIAL+DTOS(F1_DTDIGIT)"
	cFiSF1 := 'F1_TIPO=="D"'
	#IFDEF TOP
		cFiSF1 +=" .And. DTOS(F1_DTDIGIT) >= '"+DTOS(MV_PAR01)+"' .And. DTOS(F1_DTDIGIT) <= '"+DTOS(MV_PAR02)+" ' "
	#ELSE
		cFiSF1 +='.And. DTOS(F1_DTDIGIT) >= "'+DTOS(MV_PAR01)+'" .And. DTOS(F1_DTDIGIT) <= "'+DTOS(MV_PAR02)+'"'
	#ENDIF


	IndRegua("SF1",cIndexSF1,cKeySF1,,CFISF1,"Seleccionando Registros...")

	nIndexSF1 := RetIndex("SF1")
	dbSelectArea("SF1")

	#IFNDEF TOP
		dbSetIndex(cIndexSF1+OrdBagExt())

	#ENDIF
	dbSetOrder(nIndexSF1+1)
	dbGoTop()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Indice Condicional de SF1 para processar entradas.	 	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aInd := {}
	cIndexSD1 := CriaTrab(Nil,.F.)
	AADD(aInd,cIndexSD1)
	dbSelectArea("SD1")
	cKeySD1 := "D1_FILIAL+D1_DOC+D1_SERIE+D1_PESSOA+D1_CF"

	IndRegua("SD1",cIndexSD1,cKeySD1,,,"Seleccionando Registros...")

	nIndexSD1 := RetIndex("SD1")
	dbSelectArea("SD1")

	#IFNDEF TOP
		dbSetIndex(cIndexSD1+OrdBagExt())
		dbSetOrder(nIndexSD1+1)
		dbGoTop()
	#ENDIF

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia reprocessamento                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	#IFDEF WINDOWS
	ProcRegua( SF1->(RecCount()) )
	#ENDIF

	dbSelectArea("SF1")
	dbSeek(xFilial("SF1")+DTOS(mv_par01),.T.)
	While !Eof() .and. F1_FILIAL == xFilial("SF1") .and.;
			DTOS(F1_DTDIGIT) >= DTOS(mv_par01) .and.;
			DTOS(F1_DTDIGIT) <= DTOS(mv_par02)

		cNFiscal  := SF1->F1_DOC
		cSerie    := SF1->F1_SERIE
		cEspecie  := SF1->F1_ESPECIE
		cTipo		 := SF1->F1_ESPECIE
		dDEmissao := SF1->F1_EMISSAO
		nMoedaCor := SF1->F1_MOEDA
		nTxMoeda  := SF1->F1_TXMOEDA
		nTaxa     := SF1->F1_TXMOEDA

		SA1->( dbSetOrder(1) )
		SA1->( dbSeek(xFilial("SA1")+SF1->F1_PESSOA) )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Movimenta a Regua de processamento  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc()
		lAchou	:=	.T.
		dbSelectArea("SD1")
		dbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA)
		If Found()
			//While !eof() .and. Alltrim(SF1->F1_ESPECIE) <>  Alltrim(SD1->D1_ESPECIE) .And. ;
			//		SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA == D1_DOC+D1_SERIE+D1_PESSOA
			//	DbSkip()
			//	Loop
			//Enddo
			//If Alltrim(SF1->F1_ESPECIE) ==  Alltrim(SD1->D1_ESPECIE) .And. ;
			//		SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA == D1_DOC+D1_SERIE+D1_PESSOA
				lAchou	:=	.T.
			//EndIf
		EndIf

		If Found()

			cTES     := "   "
			cCFO     := "   "

			While !Eof() .and. D1_FILIAL == xFilial("SD1");
					.and. D1_DOC == SF1->F1_DOC;
					.and. D1_SERIE == SF1->F1_SERIE;
					.and. D1_PESSOA == SF1->F1_PESSOA

				//If Alltrim(SF1->F1_ESPECIE) <>  Alltrim(SD1->D1_ESPECIE)
				//	dbSkip()
				//	Loop
				//EndIf

				cTES     := SD1->D1_TES
				cCFO     := SD1->D1_CF
				aLivro   := {}
				aBase	 := {}
				aVImp	 := {}
				aAliq	 := {}
				aExentas := { 0,0 }

				While !Eof() .and. D1_FILIAL == xFilial("SD1");
						.and. D1_DOC == SF1->F1_DOC;
						.and. D1_SERIE == SF1->F1_SERIE;
						.and. D1_PESSOA == SF1->F1_PESSOA;
						.and. D1_CF == cCFO

					//If Alltrim(SF1->F1_ESPECIE) <>  Alltrim(SD1->D1_ESPECIE)
					//	dbSkip()
					//	Loop
					//EndIf

					nTotImpItem := 0
					nTotBase    := 0
					cI := "1"
					nI := 1
					While .T.
						If  SD1->(Type(EVAL(bBaseD1,cI))) # "U"
							If nI > Len(aBase)
								Aadd(aBase, SD1->&(EVAL(bBaseD1,cI)))
								Aadd(aVImp, SD1->&(EVAL(bVImpD1,cI)))
								Aadd(aAliq, SD1->&(EVAL(bAliqD1,cI)))
							Else
								aBase[nI] += SD1->&(EVAL(bBaseD1,cI))
								aVImp[nI] += SD1->&(EVAL(bVImpD1,cI))
								aAliq[nI] := IIf(aAliq[nI]==0,SD1->&(EVAL(bAliqD1,cI)),aAliq[nI])
							EndIf
							nTotImpItem += SD1->&(EVAL(bVImpD1,cI))
							nTotBase	+= aBase[nI]
							cI	:=	Soma1(cI,1)
							nI	++
						Else
							Exit
						EndIf
					Enddo

					If nTotImpItem <= 0
						aExentas[1] := aExentas[1] + xMoeda(SD1->D1_TOTAL-SD1->D1_VALDESC,SF1->F1_MOEDA,1,SF1->F1_DTDIGIT,,nTaxa)
					EndIf

					dbSelectArea("SF4")
					dbSetOrder(1)
					dbSeek(xFilial("SF4")+SD1->D1_TES)
					If Found()
						// Calcula o Livro
						aLivro := GetBook( @aGetBook, aImpVarSD1, "C", nTaxa, aLivro, "E" )
					EndIf

					dbSelectArea("SD1")
					dbSkip()
				End

				If Len(aLivro) > 0

					If aBase[1]+aBase[2]+aBase[3]+aBase[4]+aBase[5]+aBase[6] > 0 .or.;
							aExentas[1] > 0

						dbSelectArea("SF3")
						dbSetOrder(1)
						dbSeek(xFilial("SF3")+DTOS(SF1->F1_DTDIGIT)+SubStr(SF1->F1_DOC+Space(03),1,9)+SF1->F1_SERIE+SF1->F1_PESSOA+cCFO)
						If ! Found()
							RecLock("SF3",.T.)
							Replace F3_FILIAL	  With xFilial("SF3")
							Replace F3_ENTRADA   With SF1->F1_DTDIGIT
							Replace F3_NFISCAL   With SF1->F1_DOC
							Replace F3_SERIE	  With SF1->F1_SERIE
							Replace F3_CLIEFOR	  With SF1->F1_PESSOA
							Replace F3_ESTADO    With SF1->F1_EST
							Replace F3_EMISSAO   With SF1->F1_EMISSAO
							Replace F3_ESPECIE   With SF1->F1_ESPECIE
							Replace F3_VALCONT   With xMoeda(SF1->F1_TOTAL,SF1->F1_MOEDA,1,SF1->F1_DTDIGIT,,nTaxa)
							Replace F3_REPROC    With "S"
							Replace F3_TES	      With cTES
							Replace F3_CFO       With cCFO
							Replace F3_TIPOMOV   With "V"
							Replace F3_TIPO		  With SF1->F1_TIPO
							MsUnLock()
						EndIf
						if SF3->F3_REPROC != "N"
							RecLock("SF3",.F.)
							cI := "1"
							nI := 1
							While .T.
								If  SF3->(Type(EVAL(bBaseF3,cI))) # "U"
									Replace &(EVAL(bBaseF3,cI))  With xMoeda(aBase[nI],SF1->F1_MOEDA,1,SF1->F1_DTDIGIT,,SF1->F1_TXMOEDA)
									Replace &(EVAL(bVImpF3,cI))  With xMoeda(aVImp[nI],SF1->F1_MOEDA,1,SF1->F1_DTDIGIT,,SF1->F1_TXMOEDA)
									Replace &(EVAL(bAliqF3,cI))  With aAliq[nI]
									cI := Soma1(cI,1)
									nI ++
								Else
									Exit
								EndIf
							Enddo
							Replace F3_EXENTAS	With aExentas[1]
							Replace F3_OUTRAS		With aExentas[2]
							If SF1->( Deleted() )
								Replace F3_CANCEL	With "S"
							EndIf
							MsUnLock()
						EndIf

					EndIf
				EndIf
				dbSelectArea("SD1")
			End
		EndIf
		dbSelectArea("SF1")
		dbSkip()
	End

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Indice Condicional de SF1 para processar entradas.	 	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aInd := {}
	cIndexSF2 := CriaTrab(Nil,.F.)
	AADD(aInd,cIndexSF2)
	dbSelectArea("SF2")
	cKeySF2 := "F2_FILIAL+DTOS(F2_EMISSAO)"
	cFiSF2 := 'F2_TIPO=="C".Or.F2_TIPO=="N".Or.F2_TIPO==" "'
	#IFDEF TOP
		cFiSF2 +=" .And. DTOS(F2_Emissao)= '"+DTOS(MV_PAR01)+"' .And. DTOS(F2_EMISSAO) <= '"+DTOS(MV_PAR02)+" ' "
	#ELSE
		cFiSF2 +='.And. DTOS(F2_EMISSAO) >= "'+DTOS(MV_PAR01)+'" .And. DTOS(F2_EMISSAO) <= "'+DTOS(MV_PAR02)+'"'
	#ENDIF

	IndRegua("SF2",cIndexSF2,cKeySF2,,cFisF2,"Seleccionando Registros...")

	nIndexSF2 := RetIndex("SF2")
	dbSelectArea("SF2")

	#IFNDEF TOP
		dbSetIndex(cIndexSF2+OrdBagExt())
	#ENDIF
	dbSetOrder(nIndexSF2+1)
	dbGoTop()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Indice Condicional de SF2 para processar entradas.	 	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aInd := {}
	cIndexSD2 := CriaTrab(Nil,.F.)
	AADD(aInd,cIndexSD2)
	dbSelectArea("SD2")
	cKeySD2 := "D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA+D2_CF"

	IndRegua("SD2",cIndexSD2,cKeySD2,,,"Seleccionando Registros...")

	nIndexSD2 := RetIndex("SD2")
	dbSelectArea("SD2")

	#IFNDEF TOP
		dbSetIndex(cIndexSD2+OrdBagExt())
	#ENDIF
	dbSetOrder(nIndexSD2+1)
	dbGoTop()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia reprocessamento                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	#IFDEF WINDOWS
	ProcRegua( SF2->(RecCount()) )
	#ENDIF

	dbSelectArea("SF2")
	dbSeek(xFilial("SF2")+DTOS(mv_par01),.T.)
	While !Eof() .and. F2_FILIAL == xFilial("SF2") ;
			.and. DTOS(F2_EMISSAO) >= DTOS(mv_par01) ;
			.and. DTOS(F2_EMISSAO) <= DTOS(mv_par02)

		cNFiscal  := SF2->F2_DOC
		cSerie    := SF2->F2_SERIE
		cEspecie  := SF2->F2_ESPECIE
		cTipo		 := SF2->F2_ESPECIE
		dDEmissao := SF2->F2_EMISSAO
		nMoedaCor := SF2->F2_MOEDA
		nTxMoeda  := SF2->F2_TXMOEDA
		nTaxa     := SF2->F2_TXMOEDA

		SA1->( dbSetOrder(1) )
		SA1->( dbSeek(xFilial("SA1")+SF2->F2_PESSOA) )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Movimenta a Regua de processamento  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lAuto
			IncProc()
		Endif
		lAchou   := .F.
		dbSelectArea("SD2")
		dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA)
		If Found()
			//While !eof() .and. Alltrim(SF2->F2_ESPECIE) <>  Alltrim(SD2->D2_ESPECIE) .And. ;
			//		SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA == D2_DOC+D2_SERIE+D2_PESSOA
			//	DbSkip()
			//	Loop
			//EndDo
			//If Alltrim(SF2->F2_ESPECIE) ==  Alltrim(SD2->D2_ESPECIE) .And. ;
			//		SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA == D2_DOC+D2_SERIE+D2_PESSOA
				lAchou	:=	.T.
			//EndIf
		EndIf

		If lAchou

			cCFO  := "   "
			cTES  := "   "

			While !Eof() .and. D2_FILIAL == xFilial("SD2");
					.and. D2_DOC == SF2->F2_DOC;
					.and. D2_SERIE == SF2->F2_SERIE;
					.and. D2_PESSOA == SF2->F2_PESSOA

				//If Alltrim(SF2->F2_ESPECIE) <>  Alltrim(SD2->D2_ESPECIE)
				//	dbSkip()
				//	Loop
				//EndIf

				cCFO := SD2->D2_CF
				cTES := SD2->D2_TES

				aLivro   := {}
				aBase    := {}
				aVImp    := {}
				aAliq    := {}
				aExentas := { 0,0 }

				While !Eof() .and. D2_FILIAL == xFilial("SD2");
						.and. D2_DOC == SF2->F2_DOC;
						.and. D2_SERIE == SF2->F2_SERIE;
						.and. D2_PESSOA == SF2->F2_PESSOA;
						.and. D2_CF == cCFO

					//If Alltrim(SF2->F2_ESPECIE) <>  Alltrim(SD2->D2_ESPECIE)
					//	dbSkip()
					//	Loop
					//EndIf

					nTotImpItem := 0
					nTotBase    := 0
					cI := "1"
					nI := 1
					While .T.
						If  SD2->(Type(EVAL(bBaseD2,cI))) # "U"
							If nI > Len(aBase)
								Aadd(aBase, SD2->&(EVAL(bBaseD2,cI)))
								Aadd(aVImp, SD2->&(EVAL(bVImpD2,cI)))
								Aadd(aAliq, SD2->&(EVAL(bAliqD2,cI)))
							Else
								aBase[nI] += SD2->&(EVAL(bBaseD2,cI))
								aVImp[nI] += SD2->&(EVAL(bVImpD2,cI))
								aAliq[nI] := IIf(aAliq[nI]==0,SD2->&(EVAL(bAliqD2,cI)),aAliq[nI])
							EndIf
							nTotImpItem += SD2->&(EVAL(bVImpD2,cI))
							nTotBase	+= aBase[nI]
							cI := Soma1(cI,1)
							nI ++
						Else
							Exit
						EndIf
					EndDo

					If nTotImpItem <= 0
						aExentas[1] := aExentas[1] + xMoeda(SD2->D2_TOTAL - SD2->D2_VALDESC ,SF2->F2_MOEDA,1,SF2->F2_EMISSAO,,nTaxa)
					EndIf

					dbSelectArea("SF4")
					dbSetOrder(1)
					dbSeek(xFilial("SF4")+SD2->D2_TES)
					If Found()
						// Calcula o Livro
						aLivro := GetBook( @aGetBook, aImpVarSD2, "V", nTaxa, aLivro, "S" )
					EndIf

					dbSelectArea("SD2")
					dbSkip()
				End

				If Len(aLivro) > 0
					If aBase[1]+aBase[2]+aBase[3]+aBase[4]+aBase[5]+aBase[6] > 0 .or.;
							aExentas[1] > 0

						dbSelectArea("SF3")
						dbSetOrder(1)
						dbSeek(xFilial("SF3")+DTOS(SF2->F2_EMISSAO)+SubStr(SF2->F2_DOC+Space(03),1,9)+SF2->F2_SERIE+SF2->F2_PESSOA+cCFO)
						If ! Found()
							RecLock("SF3",.T.)
							Replace F3_FILIAL	  With xFilial("SF3")
							Replace F3_ENTRADA	  With SF2->F2_EMISSAO
							Replace F3_NFISCAL   With SF2->F2_DOC
							Replace F3_SERIE	  With SF2->F2_SERIE
							Replace F3_CLIEFOR	  With SF2->F2_PESSOA
							Replace F3_ESTADO    With SF2->F2_EST
							Replace F3_VALCONT   With xMoeda(SF2->F2_TOTAL,SF2->F2_MOEDA,1,SF2->F2_EMISSAO,,nTaxa)
							Replace F3_EMISSAO   With SF2->F2_EMISSAO
							Replace F3_ESPECIE   With SF2->F2_ESPECIE
							Replace F3_REPROC    With "S"
							Replace F3_TES       With cTES
							Replace F3_CFO       With cCFO
							Replace F3_TIPOMOV   With "V"
							Replace F3_TIPO		  With SF2->F2_TIPO
							MsUnLock()
						EndIf
						if SF3->F3_REPROC != "N"
							RecLock("SF3",.F.)
							cI := "1"
							nI := 1
							While .T.
								If SF3->(Type(EVAL(bBaseF3,cI))) # "U"
									Replace &(EVAL(bBaseF3,cI))  With xMoeda(aBase[nI],SF2->F2_MOEDA,1,SF2->F2_EMISSAO,,SF2->F2_TXMOEDA)
									Replace &(EVAL(bVImpF3,cI))  With xMoeda(aVImp[nI],SF2->F2_MOEDA,1,SF2->F2_EMISSAO,,SF2->F2_TXMOEDA)
									Replace &(EVAL(bAliqF3,cI))  With aAliq[nI]
									cI := Soma1(cI,1)
									nI ++
								Else
									Exit
								EndIf
							EndDo
							Replace F3_EXENTAS	With aExentas[1]
							Replace F3_OUTRAS		With aExentas[2]
							If SF2->( Deleted() )
								Replace F3_CANCEL	With "S"
							EndIf
							MsUnLock()
						EndIf
					EndIf
				EndIf
				dbSelectArea("SD2")
			End
		EndIf
		dbSelectArea("SF2")
		dbSkip()
	End

	dbSelectArea("SD2")
	RetIndex("SD2")
	FErase( cIndexSD2+OrdBagExt())

	dbSelectArea("SF2")
	RetIndex("SF2")
	FErase( cIndexSF2+OrdBagExt())

	dbSelectArea("SD1")
	RetIndex("SD1")
	FErase( cIndexSD1+OrdBagExt())

	dbSelectArea("SF1")
	RetIndex("SF1")
	FErase( cIndexSF1+OrdBagExt())

EndIf

dbSelectArea("SF3")
dbGoTop()


Static Function A930DelSF3(cExprcF3,cTipoMov)

Local nRegs   := 0
Local ni      := 0
Local cCompl  := ""
Local cString := ""
Local nRegSf3 := 0

If cPaisLoc=="BRA"

		dbSelectArea("SF3")
		dbSetOrder(1)
		MsSeek(xFilial()+DTOS(mv_par01),.t.)

		While !eof() .and. xFilial()==SF3->F3_FILIAL ;
				.and. SF3->F3_ENTRADA >= mv_par01 ;
				.and. SF3->F3_ENTRADA <= mv_par02

			nRegSf3 := 0

			IF &cExprcF3.
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se um dos campos F3_DTLANC ou F3_DTCANC, existirem e estiverem ³
				//³ preenchido, nao executa reprocessamento deste registro.			 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !empty(SF3->F3_DTLANC) .or. !empty(SF3->F3_DTCANC)
					dbskip()
					Loop
				EndIf

				If ( SF3->F3_REPROC $ "S " .And. !(SF3->F3_SERIE=="ECF") )
					nRegs ++
					dbSkip()
					nRegSf3 := RecNo()
					dbSkip(-1)
					RecLock("SF3",.F.,.T.)
					SF3->F3_FILIAL := Chr(31)+Chr(31)
					dbDelete()
					MSUnlock()
					MsGoto(nRegSf3)
				EndIf
			EndIf
			If nRegSf3 == 0		// verifica se ja executou o dbSkip()
				dbSkip()
			EndIf
		EndDo

	dbSelectArea("SF"+cTipoMov)
	MsSeek(xFilial())

Else  //cPaisLoc != "BRA"

	dbSelectArea("SF3")
	dbSetOrder(1)
	MsSeek(xFilial()+DTOS(mv_par01),.t.)

	While !eof() .and. xFilial()==SF3->F3_FILIAL ;
			.and. SF3->F3_ENTRADA >= mv_par01 ;
			.and. SF3->F3_ENTRADA <= mv_par02

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se o campo F3_DTLANC existir e estiver preenchido, nao executa ³
		//³ reprocessamento deste registro.											 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If !(SF3->F3_REPROC $ "S " )
			dbskip()
			Loop
		EndIf	
		
		
		If SF3->(Fieldpos("F3_DTLANC")) <> 0
			If !empty(SF3->F3_DTLANC)
				dbskip()
				Loop
			EndIf
		EndIf

		If (mv_par03 == 1) .Or. (mv_par03  == 3)
			If ( SF3->F3_TIPOMOV == "C" ) .and. Empty(SF3->F3_DTCANC)
				RecLock("SF3",.F.,.T.)
				dbDelete()
				MSUnlock()
			EndIf         
		Endif
		If (mv_par03 == 2) .Or. (mv_par03  == 3)
			If ( SF3->F3_TIPOMOV == "V" ) .and. Empty(SF3->F3_DTCANC)
				RecLock("SF3",.F.,.T.)
				dbDelete()
				MSUnlock()
			EndIf
		EndIf
		dbSkip()
	EndDo
EndIf
RETURN(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Mary C. Hergert     º Data ³ 28/02/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta grupo de perguntas                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       |MATA930                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX1()    

Local aHelpP  := {}
Local aHelpE  := {}
Local aHelpS  := {}  

// mv_par12 - Da Filial?
Aadd( aHelpP, "Informe a filial inicial para o         " )
Aadd( aHelpP, "reprocessamento.                        " )
Aadd( aHelpP, "                                        " )
Aadd( aHelpE, "Informe a filial inicial para o         " )
Aadd( aHelpE, "reprocessamento.                        " )
Aadd( aHelpE, "                                        " )
Aadd( aHelpS, "Informe a filial inicial para o         " )
Aadd( aHelpS, "reprocessamento.                        " )
Aadd( aHelpS, "                                        " )
PutSX1("MTA930"	,"12","Da Filial","Da Filial","Da Filial","mv_chc","C",2,0,0,"G"," "," "," "," ","mv_par12"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 

// mv_par13 - Ate Filial?
Aadd( aHelpP, "Informe a filial final para o           " )
Aadd( aHelpP, "reprocessamento.                        " )
Aadd( aHelpP, "                                        " )
Aadd( aHelpE, "Informe a filial final para o           " )
Aadd( aHelpE, "reprocessamento.                        " )
Aadd( aHelpE, "                                        " )
Aadd( aHelpS, "Informe a filial final para o           " )
Aadd( aHelpS, "reprocessamento.                        " )
Aadd( aHelpS, "                                        " )
PutSX1("MTA930"	,"13","Ate a Filial","Ate a Filial","Ate a Filial","mv_chd","C",2,0,0,"G"," "," "," "," ","mv_par13"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A930LjDelFºAutor  ³Danilo Brito Calil  º Data ³ 06/08/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Deleta o SF3 no periodo informado nos parametros mv_par01  º±±
±±º          ³ e mv_par02 para Mapa Resumo.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA930                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A930LjDelF3()

Local dDataIni 	:= mv_par01				// Data inicial 
Local dDataFim 	:= mv_par02				// Data final
Local lExistSFT := AliasInDic("SFT")	// Se existe o SFT
Local aArea		:= GetArea()			// Guarda a area corrente

While dDataIni <= dDataFim
	DbSelectArea("SF3")
	DbSetOrder(1)
	If DbSeek(xFilial()+DTOS(dDataIni),.T.)
		While SF3->F3_FILIAL == xfilial() .AND. ! SF3->(EOF()) .AND. SF3->F3_ENTRADA >= dDataIni .AND. SF3->F3_ENTRADA <= dDataFim
			If SF3->F3_SERIE == "ECF" .AND. !Empty( F3_PDV ) .AND. Alltrim( SF3->F3_OBSERV ) <> "NF CANCELADA"
				SF3->(RecLOCK("SF3",.F.))
				SF3->(dbDelete())
				SF3->(MsUnlock())
			EndIf
			SF3->(DbSkip())
		End
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Apos deletar o registro no SF3, deleta os itens no SFT³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lExistSFT
		DbSelectArea("SFT")
		DbSetOrder(2)
		If DbSeek(xFilial("SFT") + "S" + DTOS(dDataIni),.T.)
			While 	SFT->FT_FILIAL == xfilial("SFT") .AND. ! SFT->(EOF()) .AND. SFT->FT_ENTRADA >= dDataIni .AND. ;
					SFT->FT_ENTRADA <= dDataFim
				If SFT->FT_SERIE == "ECF" .AND. !Empty( SFT->FT_PDV ) .AND. Alltrim( SFT->FT_OBSERV ) <> "NF CANCELADA" 

					RecLock("SFT",.F.)
					dbDelete()
					MsUnlock()

				EndIf
				DbSkip()
			End
		EndIf
	EndIf
	dDataIni++
End

RestArea(aArea)

Return NIL



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  ³ GetBook    º Autor ³      Nava       º Data ³  24/06/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao ³ Calcula aLivro ( Livro Entrada/Saida )	 				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe   ³ GetBook(aGetBook,aImpostoL,cTipoL,nTaxaL,aLivroF,cModo,   º±±
±±º           ³         lSoma,lGlobal)                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametros³ 									  					  º±±
±±º        01 ³ aGetBook	- NIL, passado por REFERENCIA            	  º±±
±±º        02 ³ aImpostoL	- Impostos ( SD1 ou SD2 ) 			  		  º±±
±±º        03 ³ cTipoL		- "V" para Venda ou "C" para Compra      	  º±±
±±º        04 ³ nTaxaL		- Taxa da Moeda                        	      º±±
±±º        05 ³ lSoma		- Somar (.T.) ou subtrair (.F.) os valores    º±±
±±º           ³ 			  dos impostos do livro fiscal         	      º±±
±±º        06 ³ lGlobal		- Determina se esta gerando os registros de   º±±
±±º           ³ 			  livro fiscal de uma Fatura Global(Mexico)   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno   ³ aLivro preenchido                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       ³ SIGALOJA - Localizacoes - Protheus 508/609				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º 20/07/07  ³117704|Norbert ³O sistema nao estava gravando a serie correº±±
±±º           ³      |        ³ta no SD2 conforme escolha da serie na     º±±
±±º           ³      |        ³rotina de fatura global                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION GetBook( aGetBook	, aImpostoL	, cTipoL	, nTaxaL	,;
				  aLivroF	, cModo		, lSoma		, lGlobal 	,;
                  dDtEmissa	, cSerieF2 , lUltimoItem	)
Local aLivro	  := {}                                  

PRIVATE aImposto 	:= aClone( aImpostoL )  //	Estas Variaveis DEVEM SER PRIVATES
PRIVATE aLivroL  	:= aClone( aLivroF )    // por causa do uso de macro
PRIVATE nTaxa    	:= nTaxaL               // no execblock .

DEFAULT lSoma      	:= .T.
DEFAULT lGlobal    	:= .F.              
DEFAULT cSerieF2	:= ""					// Somente e utilizada quando emitido fatura global (Mexico)
DEFAULT lUltimoItem:= .F.					// Utilizado para arredondamento no Chile

aGetBook := {}

If SF4->F4_GERALF <> "2" .AND. !SF4->(EOF())	// Livro deve ser gerado ? ( "1" Gera Livro, "2" Nao Gera ... )
   If cModo == "S"
		aLivro := M460Livr(	aImposto		, aLivroL	, nTaxa		, cTipoL,;
      	 					If(lSoma,1,-1)	, dDtEmissa	, cSerieF2 , lUltimoItem 	)
   Else
	   aLivro := M100Livr( aImposto, aLivroL, nTaxa, cTipoL, If(lSoma,1,-1),dDtEmissa)
   EndIf
ElseIf lGlobal  //Se esta gerando Fatura Global(rotina LOJA480) deve gerar registro de Livro Fiscal(Loc. Mexico)
   aLivro := M460Livr( 	aImposto		, aLivroL	, nTaxa		, cTipoL,;
   		 				If(lSoma,1,-1)	, dDtEmissa	, cSerieF2	)    
Else                                       
   aLivro := aClone( aLivroF )   
EndIf

RETURN aLivro



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º M460Livr   º Autor ºDaniel A.M.Moreirº Data º  02/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º        Programa de Geracao de Livro Fiscal para todos os Paises       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe   º M460Livr( aItemInfo, aLivro, nTaxa, cTipoMov )            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametrosº aItemInfo  - Impostos Variaveis do SD2 			          º±±
±±º           º aLivro     - Livros Fiscais            			          º±±
±±º           º nTaxa      - Taxa corrente da moeda     			      º±±
±±º           º cTipoMov   - Tipo Movimentacao         			          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno   º aLivro(array com os dados do livro fiscal)                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       º Localizacoes 							            	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º         Atualizacoes efetuadas desde a codificacao inicial            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramadorº Data   º BOPS º  Motivo da Alteracao                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º                                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M460Livr( 	aItemInfo	, aLivro	, nTaxa, cTipoMov,;
					nSinal		, dDataS	, cSerieF2, lUltimoItem )


/* Paises Contemplados nesta versao
DO CASE
CASE cPaisLoc == "ARG"
CASE cPaisLoc == "CHI"
CASE cPaisLoc == "COL"
CASE cPaisLoc == "MEX"
CASE cPaisLoc == "PAR"
CASE cPaisLoc == "PER"
CASE cPaisLoc == "URU"
CASE cPaisLoc == "VEN"
ENDCASE
*/

LOCAL nX,nY,nZ
LOCAL aArea 		:= GetArea()
LOCAL aImpostos		:= {}
LOCAL nTotalImp		:=	0
LOCAL aItDel
LOCAL nMoedaValor	:= 0
LOCAL nDecs			:= MsDecimais( 1 )
LOCAL nPosValr 
LOCAL nPosAliq 
LOCAL nPosBase
Local lPrcDec       := .F.//SuperGetMV("MV_PRCDEC",,.F.)
Local aCampAlias  := FieldList("SF3")
Local cCampo := ""
Local nxI := 0
PRIVATE cNumero		:= 0
PRIVATE nE			:=0

DEFAULT nSinal		:= 1                                   
DEFAULT cSerieF2	:= ""		// Grava a serie informada na rotina de fatura global
DEFAULT lUltimoItem := .F.		// Utilizado para tratamento de arredondamento no Chile

cTipo		:=If(Type("cTipo")<>"C","N",cTipo)
nTaxa		:=If(Type("nTaxa")<>"N",0,nTaxa)

cEspecie	:= IIF(Type("cEspecie")!="U",cEspecie,MVNOTAFIS)
nMoedaAux	:=	If(Type("nMoedaNF")	=="N",nMoedaNf,If(Type("nMoedaCor")=="N",nMoedaCor,1))

aImpostos	:= aItemInfo[6]
cNrLivro	:= 1//SF4->F4_NRLIVRO
cFormula	:= ""//SF4->F4_FORMULA

/*
If !AtIsRotina("LOCXNF") .And. nModulo == 12 .And. ; 
   (( Upper(Substr(FunName(),1,4)) == "LOJA" ) .Or.;
    ( Upper(Substr(FunName(),1,3)) == "RPC"  ) .Or.;
    ( Upper(Substr(FunName(),1,4)) <> "MATA" )).And.;
    FunName() != "LOJR130"  //Nao deve buscar a serie no SL2 para geracao de NF para cupom
     
	cNFiscal:= SL2->L2_DOC
	If cSerieF2 <> ""
		cSerie:= cSerieF2
	Else
		cSerie:= SL2->L2_SERIE
	Endif
EndIf
*/

cNumero:=If(Type("cNFiscal")=="C",cNFiscal,"")
cSerie:=If(Type("cSerie")=="C",cSerie,"")

IF Empty( aLivro )
	aLivro := {{}}
	
	For nxI := 1 To Len(aCampAlias)
		//Campo corrente
		cCampo := aCampAlias[nxI][1]
		//Somente para campos usados
		If FieldDic(cCampo,SD_FUSED,"SF3")
			Aadd( aLivro[1], RTrim(cCampo) )
		EndIf		
	Next nxI
		
ENDIF

_IdxF01 := AScan( aLivro[1],{|x| x == "F3_VALCONT" } )
_IdxF02 := AScan( aLivro[1],{|x| x == "F3_NRLIVRO" } )
_IdxF03 := AScan( aLivro[1],{|x| x == "F3_FORMULA" } )
_IdxF04 := AScan( aLivro[1],{|x| x == "F3_ENTRADA" } )
_IdxF05 := AScan( aLivro[1],{|x| x == "F3_NFISCAL" } )
_IdxF06 := AScan( aLivro[1],{|x| x == "F3_SERIE" } )
_IdxF07 := AScan( aLivro[1],{|x| x == "F3_CLIEFOR" } )
_IdxF08 := AScan( aLivro[1],{|x| x == "F3_LOJA" } )
_IdxF09 := AScan( aLivro[1],{|x| x == "F3_ESTADO" } )
_IdxF10 := AScan( aLivro[1],{|x| x == "F3_EMISSAO" } )
_IdxF11 := AScan( aLivro[1],{|x| x == "F3_ESPECIE" } )
_IdxF12 := AScan( aLivro[1],{|x| x == "F3_TIPOMOV" } )
_IdxF13 := AScan( aLivro[1],{|x| x == "F3_TPDOC" } )
_IdxF14 := AScan( aLivro[1],{|x| x == "F3_TIPO" } )
//+---------------------------------------------------------------+
//¦ Nao eliminar o CFO. (Lucas)...                                ¦
//+---------------------------------------------------------------+
_IdxF15 := AScan( aLivro[1],{|x| x == "F3_CFO" } )
_IdxF16 := AScan( aLivro[1],{|x| x == "F3_TES" } )
_IdxF17 := Ascan( aLivro[1],{|x| x == "F3_NIT" } )
_IdxF32 := AScan( aLivro[1],{|x| x == "F3_EXENTAS" } )
_IdxF33 := AScan( aLivro[1],{|x| x == "F3_FRETE" } )
_IdxF34 := AScan( aLivro[1],{|x| x == "F3_VALMERC" } )
_IdxF35 := AScan( aLivro[1],{|x| x == "F3_MANUAL" } )

aItDel:=Array(Len(aLivro))
Afill(aItDel,.F.)
IF !(cPaisLoc $ "MEX|COL")
	
	nE := Len( aLivro )
	//Quebra por TES, Bruno
	nE	:=	IIf(_IdxF16 > 0 .And. nE > 1 ,Ascan( aLivro ,{ |x| x[_IdxF16] == SF4->F4_CODIGO } ,2),nE)
	// nE < 2 significa que eh o primeiro ou que o TES escolhido nao existe no ARRAY
	If nE < 2
		GeraLivr46(@aLivro,cTipoMov,aItemInfo,dDataS)	
	ENDIF
	
	IF cPaisLoc == "CHI" .And. lPrcDec
		aLivro[nE,_IdxF01] += (Round(xMoeda( aItemInfo[3] + aItemInfo[4] + aItemInfo[5],nMoedaAux,1,SF2->F2_EMISSAO,nDecs+1,nTaxa ),nDecs) * nSinal	)
	ELSE
		aLivro[nE,_IdxF01] += xMoeda( aItemInfo[3] + aItemInfo[4] + aItemInfo[5],nMoedaAux,1,SF2->F2_EMISSAO,nDecs+1,nTaxa ) * nSinal
	ENDIF		
ENDIF

If Len(aImpostos) > 0
	FOR nX:=1 TO Len(aImpostos)
		If aImpostos[nX,3] <> 0.00    
			nPosBase:= Ascan( aLivro[1],{|x| x == "F3_BASIMP"+aImpostos[nX][17] } )
			nPosAliq:= Ascan( aLivro[1],{|x| x == "F3_ALQIMP"+aImpostos[nX][17] } )
			nPosValr:= Ascan( aLivro[1],{|x| x == "F3_VALIMP"+aImpostos[nX][17] } )
			
			DO CASE
				CASE cPaisLoc == "MEX"
			     nE := Ascan( aLivro, { |x| ( x[nPosAliq] == aImpostos[nX,2] .OR. x[nPosAliq] == 0 ) .AND. ;
					IIF( _IdxF15 <> 0, x[_IdxF15] == SF4->F4_CF, .T. ) .AND. ;
					IIF( _IdxF16 <> 0, x[_IdxF16] == SF4->F4_CODIGO, .T. ) }, 2 )
				CASE cPaisLoc == "COL"
			     nE := Ascan( aLivro, { |x| ( x[nPosAliq] == aImpostos[nX,2] .OR. x[nPosAliq] == 0 ) .AND. ;
					IIF( _IdxF15 <> 0, x[_IdxF15] == SF4->F4_CF, .T. ) .AND. ;
					IIF( _IdxF16 <> 0, x[_IdxF16] == SF4->F4_CODIGO, .T. ) .AND. ;
					IIF( _IdxF17 <> 0, x[_IdxF17] == aItemInfo[7], .T. ) }, 2 )
					
			ENDCASE
			
			IF cPaisLoc $ "MEX COL" .And. nSinal > 0
				If nE == 0
					GeraLivr46(@aLivro,cTipoMov,aItemInfo,dDataS)	
				EndIf
			ENDIF
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³No caso de moeda extrangeira, deve-se converter para moeda local³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
				nMoedaValor := xMoeda(aImpostos[nX,4],nMoedaAux,1,SF2->F2_EMISSAO,nDecs+1,nTaxa)
			IF cPaisLoc == "CHI" .And. lPrcDec
				aLivro[nE,nPosBase] := IIf(aLivro[nE,nPosBase]==Nil,0,(Round(aLivro[nE,nPosBase]  + xMoeda(aImpostos[nX,3],nMoedaAux,1,SF2->F2_EMISSAO,nDecs+1,nTaxa),nDecs)*nSinal))
				aLivro[nE,nPosValr] := Iif(aLivro[nE,nPosValr]==Nil,0,Round( aLivro[nE,nPosValr]+(nMoedaValor * nSinal),nDecs) )
			ELSE	
				aLivro[nE,nPosBase] := IIf(aLivro[nE,nPosBase]==Nil,0,aLivro[nE,nPosBase]) + (xMoeda(aImpostos[nX,3],nMoedaAux,1,SF2->F2_EMISSAO,nDecs+1,nTaxa)*nSinal)
				aLivro[nE,nPosValr] := Iif(aLivro[nE,nPosValr]==Nil,0,aLivro[nE,nPosValr]) + (nMoedaValor * nSinal)			
			ENDIF			
			aLivro[nE,nPosAliq] := aImpostos[nX,2]
			
			nTotalImp += aLivro[nE,nPosValr]
			
			//+---------------------------------------------------------------------+
			//¦Soma os impostos incidentes no campo F3_VALCONT.                     ¦
			//+---------------------------------------------------------------------+
			
			IF Substr(aImpostos[nX][5],2,1)=="1"
				IF cPaisLoc == "CHI" .And. lPrcDec
					aLivro[nE,_IdxF01] += Round(nMoedaValor,nDecs) * nSinal
				ELSE
					aLivro[nE,_IdxF01] += nMoedaValor * nSinal
				ENDIF
			ELSEIF Substr(aImpostos[nX][5],2,1)=="2"
				aLivro[nE,_IdxF01] -= nMoedaValor * nSinal
			ENDIF
			
		ENDIF
	NEXT nX
ElseIf cPaisLoc $ "MEX|COL"  //Tratamento quando nao ha impostos
	nE := Ascan( aLivro, { |x| IIF( _IdxF15 <> 0, x[_IdxF15] == SF4->F4_CF, .T. ) .AND. ;
	IIF( _IdxF16 <> 0, x[_IdxF16] == SF4->F4_CODIGO, .T. ) .AND. ;
	IIf (cPaisLoc == "COL", (IIF( _IdxF17 <> 0, x[_IdxF17] == aItemInfo[7], .T. )) ,.T.) }, 2 )
	If nE == 0 .And. nSinal > 0
		GeraLivr46(@aLivro,cTipoMov,aItemInfo,dDataS)	
	EndIf
EndIf


If nE>0
	IF nTotalImp == 0  .AND. _IdxF32 > 0 // Exentas
		IF cPaisLoc=="CHI"
			aLivro[nE,_IdxF32] += (Round(xMoeda(aItemInfo[3]+aItemInfo[4]+aItemInfo[5],nMoedaAux,1,SF2->F2_EMISSAO,nDecs+1,nTaxa),nDecs)*nSinal)
		ELSE
			aLivro[nE,_IdxF32] += (xMoeda(aItemInfo[3]+aItemInfo[4]+aItemInfo[5],nMoedaAux,1,SF2->F2_EMISSAO,nDecs+1,nTaxa)*nSinal)
		ENDIF
	ENDIF
	
	IF _IdxF33 > 0 // Frete
		IF cPaisLoc == "CHI"
			aLivro[nE,_IdxF33] += (Round(xMoeda(aitemInfo[4],nMoedaAux,1,SF2->F2_EMISSAO,nDecs+1,nTaxa),nDecs)*nSinal)
		ELSE
			aLivro[nE,_IdxF33] += (xMoeda(aitemInfo[4],nMoedaAux,1,SF2->F2_EMISSAO,nDecs+1,nTaxa)*nSinal)
		ENDIF
	ENDIF
	
	IF _IdxF34 > 0 // ValMerc
		IF cPaisLoc == "CHI"  .And. lPrcDec
			aLivro[nE,_IdxF34] += (Round(xMoeda(aitemInfo[3],nMoedaAux,1,SF2->F2_EMISSAO,nDecs+1,nTaxa),nDecs)*nSinal)
		ELSE
			aLivro[nE,_IdxF34] += (xMoeda(aitemInfo[3],nMoedaAux,1,SF2->F2_EMISSAO,nDecs+1,nTaxa)*nSinal)
		ENDIF
	ENDIF
	
	IF cPaisLoc $ "COL MEX" .AND. Len(aLivro)>1
		aLivro[nE,_IdxF01] += (xMoeda(aItemInfo[3]+aItemInfo[4]+aItemInfo[5],nMoedaAux,1,SF2->F2_EMISSAO,nDecs+1,nTaxa)*nSinal)
	ENDIF
EndIf

IF nSinal<0 .AND. nE>1
	IF aLivro[nE,_IdxF01]<=0 
		aItDel[nE-1]:=.T.
	ENDIF
ENDIF

IF nSinal<0
	nY:=Len(aItDel)
	nX:=Len(aLivro)
	IF nY>0
		FOR nZ := nY TO 1 STEP -1
			IF aItDel[nZ]
				aLivro := Adel(aLivro,nZ+1)
				nX--
			ENDIF
		Next nZ
		aLivro:=ASize(aLivro,nX)
	ENDIF
ENDIF
RestArea( aArea )

If lUltimoItem .And. cPaisLoc=="CHI" .And. !lPrcDec
	aLivro[nE,_IdxF01]  := Round(aLivro[nE,_IdxF01],nDecs)
	aLivro[nE,_IdxF34]  := Round(aLivro[nE,_IdxF34],nDecs)
	If Len(aImpostos) > 0
		FOR nX:=1 TO Len(aImpostos)
			If aImpostos[nX,3] <> 0.00    
				nPosBase:= Ascan( aLivro[1],{|x| x == "F3_BASIMP"+aImpostos[nX][17] } )
				nPosValr:= Ascan( aLivro[1],{|x| x == "F3_VALIMP"+aImpostos[nX][17] } )
				aLivro[nE,nPosBase] := Round(aLivro[nE,nPosBase],nDecs)
				aLivro[nE,nPosValr] := Round(aLivro[nE,nPosValr],nDecs)
			EndIf
		Next nX
	EndIf
EndIf	
Return( aLivro )        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³GeraLivr46³ Autor ³ Daniel A.M.Moreira    ³ Data ³ 02/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Grava os dados no array aLivro                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FIRST                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function GeraLivr46(aLivro,cTipoMov,aItemInfo,dDtEmis)	

Local nY
Local lNotaManual  := IIf(Type("lNFManual")#"U",lNFManual,.F.)

DEFAULT dDtEmis := dDataBase

nE := Len(aLivro)+1
AAdd(aLivro,Array(Len(aLivro[1])))
FOR nY := 1 TO Len( aLivro[1] )
	aLivro[nE, nY] := Criavar( aLivro[1, nY] )
NEXT nY

aLivro[nE,_IdxF01] := 0.00
IIf (_IdxF02 > 0, aLivro[nE,_IdxF02] := cNrLivro, .T.)
aLivro[nE,_IdxF03] := cFormula
aLivro[nE,_IdxF04] := dDataBase
aLivro[nE,_IdxF05] := cNumero
If MaFisFound()
	aLivro[nE,_IdxF06] := MaFisRet(,"NF_SERIENF")
	If Empty(aLivro[nE,_IdxF06])
		aLivro[nE,_IdxF06] := cSerie
	EndIf		
Else
	aLivro[nE,_IdxF06] := cSerie
EndIf 
aLivro[nE,_IdxF07] := SA1->A1_PESSOA
aLivro[nE,_IdxF08] := ""
aLivro[nE,_IdxF09] := SA1->A1_EST
aLivro[nE,_IdxF10] := dDtEmis
aLivro[nE,_IdxF11] := cEspecie
aLivro[nE,_IdxF12] := cTipoMov
IF _IdxF13 > 0 .AND. cPaisLoc == "PER"
	/*Tratamento especifico do Peru:
	Cod.  Tipo de documento
	01 - Faturas(Pessoa Juridica, possui CNPJ)
	03 - Boleta de Venda(Pessoa Fisica, nao possui CNPJ)
	07 - Nota de Credito
	08 - Nota de Debito
	
	Obs: Os codigos sao fixos
	*/
	SA1->(DbSetOrder(1))
	If SA1->(DbSeek(xFilial("SA1")+aLivro[nE,_IdxF07]))
		If Alltrim(cEspecie) $"NF|FT"
			If Empty(SA1->A1_CGC)
				aLivro[nE,_IdxF13] := "03"
			Else
				aLivro[nE,_IdxF13] := "01"
			Endif
		Else
			If Alltrim(cEspecie) $"NCC|NCP"
				aLivro[nE,_IdxF13] := "07"
			Else
				aLivro[nE,_IdxF13] := "08"
			Endif
		EndIf
	Endif
Endif
IIf (_IdxF14 > 0, aLivro[nE,_IdxF14]:= cTipo, .T.)
IIf (_IdxF15 > 0, aLivro[nE,_IdxF15]:= SF4->F4_CF, .T.)
IIf (_IdxF16 > 0, aLivro[nE,_IdxF16]:= SF4->F4_CODIGO, .T.)
IIf (_IdxF17 > 0 .And. cPaisLoc == "COL", aLivro[nE,_IdxF17] := aItemInfo[7],.T.)
IIf (_IdxF35 >0 .And. cPaisLoc == "GUA", aLivro[nE,_IdxF35] := IIf(lNotaManual,"S","N"), Nil)

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º M100Livr   º Autor ºDaniel A.M.Moreira Data º  02/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º        Programa de Geracao de Livro Fiscal para todos os Paises       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe   º M100Livr( aItemInfo, aLivro, nTaxa, cTipoMov )            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametrosº aItemInfo  - Impostos Variaveis do SD1 			           º±±
±±º           º aLivro     - Livros Fiscais            			           º±±
±±º           º nTaxa      - Taxa corrente da moeda     			           º±±
±±º           º cTipoMov   - Tipo Movimentacao         			           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno   º aLivro(array com os dados do livro fiscal)                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       º Localizacoes 							            	           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º         Atualizacoes efetuadas desde a codificacao inicial            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramadorº Data   º BOPS º  Motivo da Alteracao                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º           º        º      º                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M100Livr( aItemInfo, aLivro, nTaxa, cTipoMov, nSinal,dDataE )

/* Paises Contemplados nesta versao 
DO CASE
	CASE cPaisLoc == "ARG" //
	CASE cPaisLoc == "CHI" //
	CASE cPaisLoc == "COL" //
	CASE cPaisLoc == "MEX" //
	CASE cPaisLoc == "PAR"
	CASE cPaisLoc == "PER" //
	CASE cPaisLoc == "URU"
	CASE cPaisLoc == "VEN"
	CASE cPaisLoc == "SAL"
	CASE cPaisLoc == "GUA"	
ENDCASE
*/

LOCAL nX
LOCAL nY
LOCAL nZ
LOCAL nG
LOCAL aArea 		:= GetArea()
LOCAL aImpostos	:= {}
LOCAL nTotalImp	:=	0
LOCAL nMoedaValor	:= 0
LOCAL nDecs			:= MsDecimais( 1 )
LOCAL nMoedaAux
LOCAL nPosValr, nPosAliq, nPosBase
LOCAL aItDel
Local aCampAlias  := FieldList("SF3")
Local cCampo := ""
Local nxI := 0

PRIVATE nE			:= 0

DEFAULT nSinal		:= 1

cTipo:=If(Type("cTipo")=="C",cTipo,"N")
cEspecie:=If(Type("cEspecie")=="C",cEspecie,"NF")
nTaxa:=If(Type("nTaxa")=="N",nTaxa,0)

nMoedaAux:=	If(Type("nMoedaNF")	=="N",nMoedaNf,If(Type("nMoedaCor")=="N",nMoedaCor,1))
cVenda      := IIF(Type("cVenda")!="U",cVenda,"NORMAL")

aImpostos	:= aItemInfo[6]

cNrLivro		:= 1//SF4->F4_NRLIVRO
cFormula		:= ""//SF4->F4_FORMULA

/*
IF !AtIsRotina("LOCXNF") .And. Upper(Substr(FunName(),1,4)) == "LOJA"
   cNFiscal  := SF1->F1_DOC
   cSerie    := SF1->F1_SERIE
	IF cVenda == "RAPIDA"
		aImpostos := {}
	ENDIF
ENDIF 
*/
cNumero:=If(Type("cNFiscal")=="C",cNFiscal,"")
cSerie:=If(Type("cSerie")=="C",cSerie,"")

IF Empty( aLivro )
	aLivro := {{}}
	
	For nxI := 1 To Len(aCampAlias)
		//Campo corrente
		cCampo := aCampAlias[nxI][1]
		//Somente para campos usados
		If FieldDic(cCampo,SD_FUSED,"SF3")
			Aadd( aLivro[1], RTrim(cCampo) )
		EndIf		
	Next nxI
		
ENDIF

_IdxF01 := AScan( aLivro[1],{|x| x == "F3_VALCONT" } )
_IdxF02 := AScan( aLivro[1],{|x| x == "F3_NRLIVRO" } )
_IdxF03 := AScan( aLivro[1],{|x| x == "F3_FORMULA" } )
_IdxF04 := AScan( aLivro[1],{|x| x == "F3_ENTRADA" } )
_IdxF05 := AScan( aLivro[1],{|x| x == "F3_NFISCAL" } )
_IdxF06 := AScan( aLivro[1],{|x| x == "F3_SERIE" } )
_IdxF07 := AScan( aLivro[1],{|x| x == "F3_CLIEFOR" } )
_IdxF08 := AScan( aLivro[1],{|x| x == "F3_LOJA" } )
_IdxF09 := AScan( aLivro[1],{|x| x == "F3_ESTADO" } )
_IdxF10 := AScan( aLivro[1],{|x| x == "F3_EMISSAO" } )
_IdxF11 := AScan( aLivro[1],{|x| x == "F3_ESPECIE" } )
_IdxF12 := AScan( aLivro[1],{|x| x == "F3_TIPOMOV" } )
_IdxF13 := AScan( aLivro[1],{|x| x == "F3_TPDOC" } )
_IdxF14 := AScan( aLivro[1],{|x| x == "F3_TIPO" } )
//+---------------------------------------------------------------+
//¦ Nao eliminar o CFO. (Lucas)...                                ¦
//+---------------------------------------------------------------+
_IdxF15 := AScan( aLivro[1],{|x| x == "F3_CFO" } )
_IdxF16 := AScan( aLivro[1],{|x| x == "F3_TES" } )
_IdxF17 := Ascan( aLivro[1],{|x| x == "F3_NIT" } ) 
_IdxF32 := AScan( aLivro[1],{|x| x == "F3_EXENTAS" } )
_IdxF33 := AScan( aLivro[1],{|x| x == "F3_FRETE" } )
_IdxF34 := AScan( aLivro[1],{|x| x == "F3_VALMERC" } )
_IdxF35 := AScan( aLivro[1],{|x| x == "F3_MANUAL" } )

aItDel:=Array(Len(aLivro))
Afill(aItDel,.F.)
IF !(cPaisLoc $ "MEX|COL")
	nE := Len( aLivro )
	//Quebra por TES, Bruno
	nE	:=	IIf(_IdxF16 > 0 .And. nE > 1 ,Ascan( aLivro ,{ |x| x[_IdxF16] == SF4->F4_CODIGO } ,2),nE)
	// nE < 2 significa que eh o primeiro ou que o TES escolhido nao existe no ARRAY
	If nE < 2 
		AAdd( aLivro, Array( Len( aLivro[1] ) ) )
		nE := Len(aLivro)
		//Bruno, Inicializar livro para nao mensagen de Nil no Protheus.
		For nZ	:=	1	To Len(aLivro[1])
			aLivro[nE][nZ]	:=	Criavar(aLivro[1][nZ])
		Next		
		GeraLivr(@aLivro,cTipoMov,aItemInfo,dDataE)
	ENDIF
   aLivro[nE,_IdxF01] += (xMoeda( aItemInfo[3] + aItemInfo[4] + aItemInfo[5],nMoedaAux,1,SF1->F1_DTDIGIT,nDecs+1,nTaxa )*nSinal)
ENDIF

FOR nX:=1 TO Len(aImpostos)
	If aImpostos[nX]<>Nil
		If aImpostos[nX,3] > 0.00
			nPosBase:= Ascan( aLivro[1],{|x| x == "F3_BASIMP"+aImpostos[nX][17] } )
			nPosAliq:= Ascan( aLivro[1],{|x| x == "F3_ALQIMP"+aImpostos[nX][17] } )
			nPosValr:= Ascan( aLivro[1],{|x| x == "F3_VALIMP"+aImpostos[nX][17] } )
			
			DO CASE
				CASE cPaisLoc == "MEX"
					nE := Ascan( aLivro, { |x| ( x[nPosAliq] == aImpostos[nX,2] .OR. x[nPosAliq] == 0 ) .AND. ;
					IIF( _IdxF15 <> 0, x[_IdxF15] == SF4->F4_CF, .T. ) .AND. ;
					IIF( _IdxF16 <> 0, x[_IdxF16] == SF4->F4_CODIGO, .T. ) }, 2 )
				CASE cPaisLoc == "COL"
					nE := Ascan( aLivro, { |x| ( x[nPosAliq] == aImpostos[nX,2] .OR. x[nPosAliq] == 0 ) .AND. ;
					IIF( _IdxF15 <> 0, x[_IdxF15] == SF4->F4_CF, .T. ) .AND. ;
					IIF( _IdxF16 <> 0, x[_IdxF16] == SF4->F4_CODIGO, .T. ) .AND. ;
					IIF( _IdxF17 <> 0, x[_IdxF17] == aItemInfo[7], .T. ) }, 2 )
					
			ENDCASE
			
			IF cPaisLoc $ "MEX COL"
				IF nE == 0
					nE := Len(aLivro)+1
					AAdd(aLivro,Array(Len(aLivro[1])))
					FOR nY := 1 TO Len( aLivro[1] )
						aLivro[nE, nY] := Criavar( aLivro[1, nY] )
					NEXT nY
					IF nSinal<0
		   				Aadd(aItDel,.F.)
					ENDIF
					GeraLivr(@aLivro,cTipoMov,aItemInfo,dDataE)
				Endif
			ENDIF
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³No caso de moeda extrangeira, deve-se converter para moeda local³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
		nMoedaValor := xMoeda(aImpostos[nX,4],nMoedaAux,1,SF1->F1_DTDIGIT,nDecs+1,nTaxa) * nSinal
			
		aLivro[nE,nPosBase] := IIf(aLivro[nE,nPosBase]==Nil,0,aLivro[nE,nPosBase]) + (xMoeda(aImpostos[nX,3],nMoedaAux,1,SF1->F1_DTDIGIT,nDecs+1,nTaxa)*nSinal)
			aLivro[nE,nPosValr] := Iif(aLivro[nE,nPosValr]==Nil,0,aLivro[nE,nPosValr]) + nMoedaValor
			aLivro[nE,nPosAliq] := aImpostos[nX,2]
			
			nTotalImp += aLivro[nE,nPosValr]
			
			//+---------------------------------------------------------------------+
			//¦Soma os impostos incidentes no campo F3_VALCONT.                     ¦
			//+---------------------------------------------------------------------+
			
			IF Substr(aImpostos[nX][5],2,1)=="1"
				aLivro[nE,_IdxF01] += nMoedaValor
			ELSEIF Substr(aImpostos[nX][5],2,1)=="2" 
				aLivro[nE,_IdxF01] -= nMoedaValor
			ENDIF
			
			IF nSinal<0 .AND. nE>1
				IF aLivro[nE,nPosBase]<=0 .and. aLivro[nE,nPosValr]<=0
					aItDel[nE-1]:=.T.
				ENDIF
			ENDIF
		ENDIF
	ENDIF
NEXT nX


IF nE>0
	IF nTotalImp == 0  .AND. _IdxF32 > 0    // Exentas
		aLivro[nE,_IdxF32] += (xMoeda(aItemInfo[3]+aItemInfo[4]+aItemInfo[5],nMoedaAux,1,SF1->F1_DTDIGIT,nDecs+1,nTaxa)*nSinal)
	ENDIF
	
	IF _IdxF33 > 0 // Frete
		aLivro[nE,_IdxF33] += (xMoeda(aitemInfo[4],nMoedaAux,1,SF1->F1_DTDIGIT,nDecs+1,nTaxa)*nSinal)
	ENDIF
	
	IF _IdxF34 > 0 // ValMerc
		aLivro[nE,_IdxF34] += (xMoeda(aitemInfo[3],nMoedaAux,1,SF1->F1_DTDIGIT,nDecs+1,nTaxa)*nSinal)
	ENDIF
	
	IF cPaisLoc $ "COL MEX" .AND. Len(aLivro)>1
		aLivro[nE,_IdxF01] += (xMoeda(aItemInfo[3]+aItemInfo[4]+aItemInfo[5],nMoedaAux,1,SF1->F1_DTDIGIT,nDecs+1,nTaxa)*nSinal)
	ENDIF
ENDIF

IF nSinal<0 .AND. nE>1
	IF aLivro[nE,_IdxF01]<=0 
		aItDel[nE-1]:=.T.
	ENDIF
ENDIF


IF nSinal<0
	nY:=Len(aItDel)
	nX:=Len(aLivro)
	IF nY>0
		FOR nG:=nY TO 1 STEP -1
			IF aItDel[nG]
			   aLivro:=Adel(aLivro,nG+1)
			   nX--
			ENDIF
		NEXT
		aLivro:=ASize(aLivro,nX)   	
	ENDIF
ENDIF
RestArea( aArea )

Return( aLivro )        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GeraLivr ³ Autor ³ Fernando Machima      ³ Data ³ 09/07/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Grava os dados no array aLivro                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATA467, MATA468, MATA466, MATA465                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function GeraLivr(aLivro,cTipoMov,aItemInfo,dDtEmis)    

Local lNotaManual  := IIf(Type("lNFManual")#"U",lNFManual,.F.)

DEFAULT dDtEmis := dDataBase

aLivro[nE,_IdxF01] := 0.00       
IIf (_IdxF02 > 0, aLivro[nE,_IdxF02] := cNrLivro, .T.)
aLivro[nE,_IdxF03] := cFormula
aLivro[nE,_IdxF04] := dDataBase
aLivro[nE,_IdxF05] := cNumero
If MaFisFound()
	aLivro[nE,_IdxF06] := MaFisRet(,"NF_SERIENF")
EndIf 
If Empty(aLivro[nE,_IdxF06])
   aLivro[nE,_IdxF06] := cSerie
EndIf		
aLivro[nE,_IdxF07] := SA1->A1_PESSOA
aLivro[nE,_IdxF08] := ""
aLivro[nE,_IdxF09] := SA1->A1_EST
aLivro[nE,_IdxF10] := dDtEmis
aLivro[nE,_IdxF11] := cEspecie  
aLivro[nE,_IdxF12] := cTipoMov

/*Tratamento especifico do Peru:
Cod.  Tipo de documento
01 - Faturas(Pessoa Juridica, possui CNPJ)
03 - Boleta de Venda(Pessoa Fisica, nao possui CNPJ)
07 - Nota de Credito
08 - Nota de Debito

Obs: Os codigos sao fixos
*/
IF _IdxF13 > 0 .AND. cPaisLoc == "PER"
	SA1->(DbSetOrder(1)) 
	If SA1->(DbSeek(xFilial("SA1")+aLivro[nE,_IdxF07]))
	   If Alltrim(cEspecie) $"NF|FT"
		   If Empty(SA1->A1_CGC)  
		      aLivro[nE,_IdxF13] := "03"
		   Else
		      aLivro[nE,_IdxF13] := "01"
		   Endif                   
		Else
		   If Alltrim(cEspecie) $"NCI"
		      aLivro[nE,_IdxF13] := "07"
		   Else
		      aLivro[nE,_IdxF13] := "08"                
		   Endif              
		EndIf   
   Endif
Endif   

IIf (_IdxF14 > 0, aLivro[nE,_IdxF14]:= cTipo, .T.)  
IIf (_IdxF15 > 0, aLivro[nE,_IdxF15]:= SF4->F4_CF, .T.)  
IIf (_IdxF16 > 0, aLivro[nE,_IdxF16]:= SF4->F4_CODIGO, .T.)  
IIf (_IdxF17 >0 .And. cPaisLoc == "COL", aLivro[nE,_IdxF17] := aItemInfo[7],.T.)   
IIf (_IdxF35 >0 .And. cPaisLoc == "GUA", aLivro[nE,_IdxF35] := IIf(lNotaManual,"S","N"), Nil)   				
				
Return
