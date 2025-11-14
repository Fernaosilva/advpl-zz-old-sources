#INCLUDE "PROTHEUS.CH"
#INCLUDE "TMSA070.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSA070  ³ Autor ³Patricia A. Salomao    ³ Data ³ 05.11.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Movimentos de Custo de Transporte                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA070()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA070()

Local   aCores    := {}            
Private cCadastro	:= STR0001 //"Movimento de Custo de Transporte"
Private aRotina	:= MenuDef()

Aadd(aCores,{"DG_STATUS == '1'",'BR_VERDE'	}) // Em Aberto
Aadd(aCores,{"DG_STATUS == '2'",'BR_VERMELHO'})// Baixa Parcial
Aadd(aCores,{"DG_STATUS == '3'",'BR_AZUL'	}) // Baixa Total
                    
AjustaSX1()
AjustaSX3()
AjustaHlp()                                                                                                                                                                                        

mBrowse(6,1,22,75,'SDG',,,,,,aCores)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA070Mnt  ³ Autor ³ Patricia A. Salomao ³ Data ³05.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao do Mov. de Custo de Transporte                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA070Mnt(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA070Mnt( cAlias, nReg, nOpcx )

Local oDlgEsp
Local oEnchoice
Local oGet
Local aSomaButtons :={}
Local nI           := 0
Local nOpca		    := 0
Local nOpcao       := 0
Local nCntFor	    := 0
Local aAreaAnt     := GetArea()
Local aAreaSX3     := {} 
Local aCampos	    := {}
Local aObjects     := {}
Local aPosObj	    := {}
Local aInfo		    := {}     
Local aSize		    := {}
Local aAlter       := NIL
Local aNoFields    := {}
Local aYesFields   := {}    
Local aButtons     := {}       
Local aCpos        := If(aRotina[nOpcx][4] == 3,NIL,{}) //Se Nao for Inclusao, Nao Edita campos da enchoice
Local cFiltro      := ""
Local cCusMed      := GetMv("MV_CUSMED")
Local lFiltro      := .F.
Local nOrdem       := 1
Local cSeekSDG     := ""
Local bSeekSDG     := { || .T. }
Local lEstBxAuto   := .F.
Local aSetKey      := {}
Local lTm070NCP    := ExistBlock('TM070NCP')
Local nCount       := 0
Local lIdent	    := SDG->(FieldPos("DG_IDENT")) > 0 .And. nModulo<>43
Local lTMSOPdg	    := AliasInDic('DEG') .And. SuperGetMV('MV_TMSOPDG',,'0') == '2'
Local lTm070ECP    := ExistBlock('TM070ECP')

Private lF12       := .F.
Private lBaixa     := .F.
Private lEstorno   := .F.
Private nUsado     := 0
Private aHeader    := {}
Private aCols      := {}       
Private aTela[0][0],aGets[0]
                
nOpcx  := aRotina[nOpcx][4]

If cCusMed == 'O' .And. nOpcx == 3
	Aadd(aSetKey, { VK_F12 , { || Pergunte("TM070D",.T.), lF12 := .T. } } )
	//-- Inicializa Teclas de Atalhos
	TmsKeyOn(aSetKey)	
EndIf

If nOpcx == 4 .Or. nOpcx == 8
	Aadd(aSetKey, { VK_F12 , { || Pergunte("TMA070",.T.), lF12 := .T. } } )
	//-- Inicializa Teclas de Atalhos
	TmsKeyOn(aSetKey)
EndIf

If nOpcx == 5 //-- Exclusao
	//-- Verifica a origem do movimento de custo
	If SDG->DG_ORIGEM <> "SDG" .And. SDG->DG_ORIGEM <> "COM"
	    Help(" ",1, "TMSA07002") //O Estorno Nao sera efetuado, pois este Movimento de Custo de Transporte Nao foi gerado por esta Rotina.
	    Return .F.
	EndIf			 
	//-- Verifica se existem movimentos baixados na exclusao.
	If !TMSA070VExc(SDG->DG_DOC)
		Return .F.
	EndIf
	//--- Verifica se o contrato ja foi quitado na Operadora de Frotas
	If lTMSOPdg 
		DES->(DbSetOrder(1))
		If DES->(MsSeek(xFilial('DES') + SDG->DG_FILORI + SDG->DG_VIAGEM))
			If DES->DES_STATUS == '2' //Quitado                         
		  		Help(" ",1, "TMSA07023") //O Estorno não será efetuado, pois o Contrato não está em aberto.         
				Return .F.		
			EndIf
		EndIf
	EndIf
	//-- Verifica se a viagem esta encerrada
	DTQ->(dbSetOrder(2))
	DTY->(dbSetOrder(2))
	If DTQ->( MsSeek( xFilial('DTQ') + SDG->DG_FILORI + SDG->DG_VIAGEM ))		
		If DTQ->DTQ_STATUS == StrZero(3,Len(DTQ->DTQ_STATUS)) .And. ;
   		IIf(DA3->(DbSeek(xFilial("DA3")+DA3->DA3_COD)) .And. DA3->DA3_FROVEI != StrZero(1,Len(DA3->DA3_FROVEI)),.T.,.F.) .And. ;
	 	DTY->(DbSeek(xFilial("DTY")+SDG->DG_FILORI + SDG->DG_VIAGEM))
		  	//	Help(' ', 1, 'TMSA07024') //-- Viagem Encerrada
		    Help(" ",1,"TMSA07014",,STR0018 + SDG->DG_FILORI + '/' + SDG->DG_VIAGEM + '. ' + STR0017 )//"Existe contrato para a viagem, a manutencao no movimento de custo nao podera ser realizada" ### "Viagem"
			Return .F.
		EndIf	
   EndIf
EndIf

If nOpcx == 6 //-- Estorno de Baixa

	//-- Verifica a origem do movimento de custo
	If SDG->DG_ORIGEM == "DTR"
	    Help(" ",1, "TMSA07002") //O Estorno Nao sera efetuado, pois este Movimento de Custo de Transporte Nao foi gerado por esta Rotina.
	    Return .F.

	//-- Qdo a origem for diferente de "SDG" o veiculo e a viagem devera estar preenchida.
	ElseIf SDG->DG_ORIGEM <> "SDG"		
		If Empty(SDG->DG_CODVEI) .Or. ( SDG->DG_MOTBAI == StrZero(1,Len(SDG->DG_MOTBAI)) .And. ( Empty(SDG->DG_FILORI) .Or. Empty(SDG->DG_VIAGEM) ) )
		    Help(" ",1, "TMSA07016") //-- Para o estorno da baixa de movimento de viagem que nao foi originado pelo cadastro de movimento de custo, os campos viagem e veiculo tem que estar preenchido.
		    Return .F.
		EndIf
	EndIf
	
	//-- Verifica o Status do movimento de custo
	If SDG->DG_STATUS <> StrZero(3,Len(SDG->DG_STATUS)) //-- Baixa Total
	    Help(" ",1, "TMSA07015") //-- Para estornar a baixa do movimento de custo, o mesmo devera estar com o status 'Baixa Total'.
	    Return .F.
	EndIf	
                        
   If cCusMed == 'O' 
		Aadd(aSetKey, { VK_F12 , { || Pergunte("TM070D",.T.), lF12 := .T. } } )
		//-- Inicializa Teclas de Atalhos
		TmsKeyOn(aSetKey)	
	EndIf	

EndIf

//-- Ponto de entrada para incluir botoes na enchoicebar
If	ExistBlock('TM070BUT')
	aSomaButtons:=ExecBlock('TM070BUT',.F.,.F.,{nOpcx})
	If	ValType(aSomaButtons) == 'A'
		For nCntFor:=1 To Len(aSomaButtons)
			AAdd(aButtons,aSomaButtons[nCntFor])
		Next
	EndIf
EndIf

RegToMemory("SDG", nOpcx==3) //-- Configura variaveis da Enchoice

//-- Inicializa Numero do Documento
If Empty(M->DG_DOC)
	M->DG_DOC := NextNumero("SDG",1,"DG_DOC",.T.)
EndIf

//-- Armazena dados para montagem do aheader e acols
cSeekSDG := xFilial("SDG") + M->DG_DOC
bSeekSDG := { || SDG->DG_FILIAL + SDG->DG_DOC }

//-- Campos que Deverao aparecer na Enchoice
aYesFields := {"DG_DOC","DG_EMISSAO","DG_DESTIP"}

//-- Ponto de Entrada para exibir os campos na Enchoice
If	lTm070ECP
	aPonto := ExecBlock('TM070ECP',.F.,.F.,{nOpcx})
	If ValType(aPonto) == "A" .And. Len(aPonto) > 0
		For nCount := 1 To Len(aPonto)
			If ValType(aPonto[nCount]) == "C" 
				Aadd( aYesFields , aPonto[nCount] )
			EndIf
		Next nCount
	EndIf
EndIf

//-- Campos que Nao Deverao aparecer na Getdados
aNoFields  := {"DG_DOC","DG_EMISSAO","DG_DESTIP","DG_TOTAL","DG_PERC","DG_TES","DG_TIPDES"}                                  
//-- Ponto de Entrada apos gravacao dos movimentos de Custo de Transporte
If	lTm070NCP
	aAreaSX3 := SX3->( GetArea() )
	SX3->( DbSetOrder(2) )
	aPonto := ExecBlock('TM070NCP',.F.,.F.,{nOpcx})
	If ValType(aPonto) == "A" .And. Len(aPonto) > 0
		For nCount := 1 To Len(aPonto)
			If ValType(aPonto[nCount]) == "C" .And. SX3->( MsSeek( aPonto[nCount] ) )
				Aadd( aNoFields , aPonto[nCount] )
			EndIf
		Next nCount
	EndIf
	RestArea( aAreaSX3)
EndIf

If nOpcx <> 6 //-- Estorno
	Aadd( aNoFields, "DG_ESTDOC"   )
EndIf                              
                        
nOpcao := nOpcx

If nOpcx == 2 .Or. nOpcx == 5 .Or. nOpcx == 6 //-- Visualizacao, Exclusao ou Estorno da Baixa
	aAlter := {}                                                                              
	If nOpcx == 6  //-- Estorno      
	   nOpcao := 4 //-- Permite alterar a GetDados
		aAlter := {}     
		Aadd(aAlter, "DG_ESTDOC" )                 		
		lEstorno := .T.	                         
		lFiltro  := .T.
		cFiltro  := " SDG->DG_FILIAL == '" + SDG->DG_FILIAL + "' .And. "
		cFiltro  += " SDG->DG_DOC    == '" + SDG->DG_DOC    + "' .And. "
		cFiltro  += " SDG->DG_STATUS == '" + StrZero(3,Len(SDG->DG_STATUS)) + "'"  //-- Baixa Total
		SDG->( DbSetFilter( { || &cFiltro },  cFiltro ) )		
	EndIf
	Aadd( aNoFields, "DG_BAIXA"   )
	Aadd( aNoFields, "DG_COND"    )
	Aadd( aNoFields, "DG_NUMPARC" )
	Aadd( aNoFields, "DG_PERVENC" )
	Aadd( aNoFields, "DG_VALBAI"  )
ElseIf nOpcx == 3 //-- Inclusao
	Aadd( aNoFields, "DG_BAIXA"   )
	Aadd( aNoFields, "DG_NUMSEQ"  )
	Aadd( aNoFields, "DG_SEQORI"  )
	Aadd( aNoFields, "DG_DATVENC" )
	Aadd( aNoFields, "DG_CUSTO2"  )
	Aadd( aNoFields, "DG_CUSTO3"  )
	Aadd( aNoFields, "DG_CUSTO4"  )
	Aadd( aNoFields, "DG_CUSTO5"  )
	Aadd( aNoFields, "DG_VALBAI"  )
	Aadd( aNoFields, "DG_DATBAI"  )
	Aadd( aNoFields, "DG_MOTBAI"  )
	Aadd( aNoFields, "DG_HISTOR"  )
	Aadd( aNoFields, "DG_BANCO"   )
	Aadd( aNoFields, "DG_AGENCIA" )
	Aadd( aNoFields, "DG_NUMCON"  )
	Aadd( aNoFields, "DG_NUMCHEQ" )
ElseIf nOpcx == 4 .Or. nOpcx == 8 //-- Baixar
	lBaixa := .T.
	Aadd( aNoFields, "DG_CUSTO2"  )
	Aadd( aNoFields, "DG_CUSTO3"  )
	Aadd( aNoFields, "DG_CUSTO4"  )
	Aadd( aNoFields, "DG_CUSTO5"  )
	Aadd( aNoFields, "DG_COND"    )
	Aadd( aNoFields, "DG_NUMPARC" )
	Aadd( aNoFields, "DG_PERVENC" )
	Aadd( aNoFields, "DG_BANCO"   )
	Aadd( aNoFields, "DG_AGENCIA" )
	Aadd( aNoFields, "DG_NUMCON"  )
	Aadd( aNoFields, "DG_NUMCHEQ" )
	//-- Campos que podem ser alterados
	aAlter := {}                                
	Aadd(aAlter, "DG_BAIXA" )
	Aadd(aAlter, "DG_FILORI")
	Aadd(aAlter, "DG_VIAGEM")
	Aadd(aAlter, "DG_MOTBAI")
	Aadd(aAlter, "DG_VALBAI")
	Aadd(aAlter, "DG_DATBAI")
	Aadd(aAlter, "DG_HISTOR")
	If lIdent
		Aadd(aAlter, "DG_IDENT")
	EndIf
	
	//-- Filtra Documentos baixados
	If nOpcx == 4 //-- Baixa por documento
		lFiltro := .T.
		cFiltro := " SDG->DG_FILIAL == '" + SDG->DG_FILIAL + "' .And. "
		cFiltro += " SDG->DG_DOC    == '" + SDG->DG_DOC    + "' .And. "
		cFiltro += " ( SDG->DG_STATUS == '" + StrZero(1,Len(SDG->DG_STATUS)) + "' .Or. "  //-- Em Aberto
		cFiltro += "   SDG->DG_STATUS == '" + StrZero(2,Len(SDG->DG_STATUS)) + "' ) "  //-- Baixa Parcial
		SDG->( DbSetFilter( { || &cFiltro },  cFiltro ) )
	ElseIf nOpcx == 8 //-- Baixa por Item
	   If SDG->DG_STATUS <> StrZero(1,Len(SDG->DG_STATUS)) .And. SDG->DG_STATUS <> StrZero(2,Len(SDG->DG_STATUS))
			Help(" ",1,"TMSA07011") //-- Nao ha movimentos em aberto.
			Return .F.	   
	   EndIf
		nOpcx    := 4
		nOpcao   := 4
		nOrdem   := 3
		cSeekSDG := xFilial("SDG") + M->DG_NUMSEQ
		bSeekSDG := { || SDG->DG_FILIAL + SDG->DG_NUMSEQ }
	EndIf	
EndIf

//-- Monta aHeader e aCols
FillGetDados( nOpcx, cAlias, nOrdem , cSeekSDG , bSeekSDG, {||.T.}, aNoFields, /*aYesFields*/, /*lOnlyYes*/,/*cQuery*/, /*bMontCols*/)

//-- Limpa Filtro
If lFiltro
	SDG->(DbClearFilter())
EndIf

//-- Verifica se existe movimento de custo em aberto.
If nOpcx == 4 //-- Baixa
	If Empty(GDFieldGet("DG_CODDES",1))
		Help(" ",1,"TMSA07011") //-- Nao ha movimentos em aberto.
		Return .F.
	EndIf
EndIf

//-- Inicializa o Item
If Empty(GDFieldGet("DG_ITEM",1))
	GDFieldPut("DG_ITEM",StrZero(1,Len(SDG->DG_ITEM)),1)
EndIf
			
aSize := MsAdvSize()
AAdd( aObjects, { 100, 20, .T., .T. } )
AAdd( aObjects, { 100, 100, .T., .T.} )
aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
aPosObj := MsObjSize( aInfo, aObjects,.T.)         

DEFINE MSDIALOG oDlgEsp TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] OF oMainWnd PIXEL
 	oEnchoice:= MsMGet():New(cAlias, nReg, nOpcx,,,,aYesFields,aPosObj[1],aCpos,3,,,,,,.T. )
	oGet:=MSGetDados():New(aPosObj[2,1], aPosObj[2,2], aPosObj[2,3], aPosObj[2,4], nOpcao, "TMSA070LinOk","AllwaysTrue","+DG_ITEM",.T.,aAlter,,,If(nOpcx == 3,,Len(aCols)),,,,If(nOpcx!=3,"AlwaysFalse",NIL))
ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp,{||nOpca:=1,if(Obrigatorio(aGets,aTela) .And. oGet:TudoOk() .And. TMSA070TOk(nOpcx),oDlgEsp:End(),nOpca := 0)},{||oDlgEsp:End()},, aButtons ) 

If	nOpca == 1 .And. nOpcx != 2
	TMSA070Grava(nOpcx)
EndIf

RestArea(aAreaAnt)

//-- Finaliza Teclas de Atalhos
TmsKeyOff(aSetKey)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA070Grava³ Autor ³ Patricia A. Salomao  ³ Data ³05.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravar dados                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA070Grava(nOpcx)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Opcao Selecionada                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA070Grava(nOpcx)

Local aAreaAnt   := GetArea()
Local aAreaDTQ   := DTQ->(GetArea())
Local aAreaDTR   := DTR->(GetArea())
Local nCnt       := 0
Local nCntFor    := 0
Local nCntFo1    := 0
Local nPosCampo  := 0
Local cMay       := ''
Local lChangeDoc := .F.                   
Local lEstDoc    := .F.
Local nParcela   := 0
Local nPerVenc   := 0
Local aParcelas  := {}
Local dDataVenc  := dDataBase
Local cItem      := ""
Local dDataBai   := CtoD("  /  /  ")
Local cMotBai    := ""
Local nValBai    := 0
Local cHistor    := ""
Local cFilOri    := ""
Local cViagem    := ""
Local cCodVei    := ""
Local cCusMed    := GetMv("MV_CUSMED")
Local cNumSeq    := ""
Local cParcela   := ""                                    
Local cParc      := ""                                    
Local cPrefixo   := ""                     
Local cSeek      := ""
Local cOrigem    := "SDG"
Local cTipNDF    := Padr( "NDF", Len( SE2->E2_TIPO ) ) //-- Gera Titulo Tipo "NDF"
Local cNatuDeb   := Padr( GetMV("MV_NATDEB"), Len( SE2->E2_NATUREZ ) ) //-- Natureza do Titulo
Local lBaixa     := .F.                               
Local lCtbOnLine := .F.
Local	lDigita    := .F.
Local	lAglutina  := .F.
Local aCotacao   := {1,RecMoeda(Date(),2),RecMoeda(Date(),3),RecMoeda(Date(),4),RecMoeda(Date(),5)}
Local nSobraTot  := 0
Local nSobraParc := 0                      
Local nPosEstDoc := GdFieldPos('DG_ESTDOC')
Local lGerTit    := GetMV('MV_GERTIT' ,,.T.)         // Verifica se devera gerar ou nao contas a pagar (SE2)
//-- Operadoras de Frota/Vale-Pedagio
Local lTMSOPdg   := AliasInDic('DEG') .And. SuperGetMV('MV_TMSOPDG',,'0') == '2'
Local aMovtos    := {}
Local lRet       := .T.
Local cCodDesp   := ''
Local lIdent	 := SDG->(FieldPos("DG_IDENT")) > 0 .And. nModulo<>43
Local cIdent	 := ""
Local lGerComp	 := .F.

Private nHdlPrv     :=  0    // Endereco do arquivo de contra prova dos lanctos cont.
Private lCriaHeader := .T.   // Para criar o header do arquivo Contra Prova
Private cLoteTMS 	  := ''    // Numero do lote para lancamentos do TMS     
Private nTotal      := 0 	  // Total dos lancamentos contabeis
Private cArquivo    := ''    // Nome do arquivo contra prova	
Private aRecnoSDG   := {}
           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o custo medio e' calculado On Line               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cCusMed == "O"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona numero do Lote para Lancamentos do Estoque         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX5")
	dbSeek(xFilial()+"09TMS")
	cLoteTMS :=IIF(Found(),Trim(X5_DESCRI),"TMS ")
EndIf

Begin Transaction
   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o custo medio e' calculado On Line               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cCusMed == 'O'  
		lCtbOnLine:= .T.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se necessario cria o cabecalho do arquivo de prova           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lCriaHeader
			lCriaHeader := .F.
			nHdlPrv := HeadProva(cLoteTMS,"TMSA070",cUserName,@cArquivo)
			If nHdlPrv < 0
				Help(" ",1,"SEM_LANC") //Nao foi possível abrir o arquivo de Contra Prova
	         Return .F. 
			EndIf			
		EndIf
	EndIf

	If	nOpcx == 5 	// Exclui                            
		//-- Exclusao do Movimento do Custo de Transporte
		For nCntFor := 1 To Len(aCols)
		
			//-- Verifica se o Movimento esta vinculado a Operadoras de Frota
			//-- Caso afirmativo, primeiro estorna o Movimento na Operadora de Frotas para depois
			//-- prosseguir com o estorno do movimento no Protheus
			DTR->(DbSetOrder(1))
			DTR->(MsSeek(xFilial('DTR')+SDG->(DG_FILORI + DG_VIAGEM))) 
					
			If lTMSOPdg .And. !Empty(GDFieldGet('DG_FILORI')) .And. !Empty(GDFieldGet('DG_VIAGEM'))
				DEN->(DbSetOrder(1)) //-- DEN_FILIAL+DEN_FILORI+DEN_VIAGEM
				If DEN->(MsSeek(xFilial('DEN') + GDFieldGet('DG_FILORI') + GDFieldGet('DG_VIAGEM')))
					While DEN->(DEN_FILIAL+DEN_FILORI+DEN_VIAGEM) == xFilial('DEN') + GDFieldGet('DG_FILORI') + GDFieldGet('DG_VIAGEM')
						If Rtrim(DEN->DEN_IDREG) == xFilial('SDG') + SDG->DG_DOC + GDFieldGet('DG_CODDES') + GDFieldGet('DG_ITEM')
							AAdd(aMovtos, {	xFilial('SDG') + SDG->DG_DOC + GDFieldGet('DG_CODDES') + GDFieldGet('DG_ITEM'),;
											DEN->DEN_CODMOV,;
											GDFieldGet('DG_CUSTO1'),;
											DEN->DEN_ACAO,;
											'1'} )
						EndIf
						DEN->(DbSkip())
					EndDo
				EndIf	
			EndIf            
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Envia os Movimentos para a Operadora³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(aMovtos)
				CursorWait()
				MsgRun( STR0019,; //-- "Gerando Movimentos para o Contrato..."
						STR0020,; //-- "Realizando Comunicação com a Operadora..."
						{|| lRet := TMSIncMov( DTR->DTR_CODOPE, DTR->DTR_FILORI, DTR->DTR_VIAGEM, aMovtos) })
				CursorArrow()
			EndIf

			//Verifica se a viagem utiliza REPOM.
			DTR->(DbSetOrder(1))
			If lTMSOPdg .And. !Empty(SDG->DG_FILORI) .And. !Empty(SDG->DG_VIAGEM).And. ;
			   DTR->(MsSeek(xFilial('DTR')+SDG->(DG_FILORI + DG_VIAGEM))) .And. Empty(DTR->DTR_PRCTRA)					
				lGerComp := .T.
			EndIf				

			If lRet
			   	cFilOri  := GdFieldGet('DG_FILORI',nCntFor)
			   	cViagem  := GdFieldGet('DG_VIAGEM',nCntFor) 
			   	cCodFor	 := Posicione("DA3",1,xFilial("DA3")+GdFieldGet('DG_CODVEI',nCntFor),"DA3_CODFOR")
				cLojFor	 := Posicione("DA3",1,xFilial("DA3")+GdFieldGet('DG_CODVEI',nCntFor),"DA3_LOJFOR")
				cPrefixo := TMA250GerPrf(cFilAnt)                  			   
				DTY->(DbSetOrder(2))
				If !Empty(cFilOri) .And. !Empty(cViagem) .And. lGerTit
					If (!lTMSOPdg .Or. lGerComp)
						TMA250DelTit(cPrefixo, cViagem, ,cCodFor, cLojFor, "", "", IIf(SDG->(FieldPos("DG_PARC")) > 0 , SDG->DG_PARC , "01"))	
					EndIf
				EndIf
				SDG->(DbSetOrder(1))
				If SDG->(MsSeek(xFilial("SDG")+M->DG_DOC+GDFieldGet("DG_CODDES",nCntFor)+GDFieldGet("DG_ITEM",nCntFor)))
					EstornaSDG(SDG->DG_ORIGEM,SDG->DG_NUMSEQ,lCtbOnLine,nHdlPrv,@nTotal,cLoteTMS,'TMSA070')
				EndIf
			EndIf				
		Next	
	EndIf
	
	If nOpcx == 3
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se durante a digitacao n„o foi incluido um documento³
		//³ com o mesmo numero por outro usu rio.                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SDG->(DbSetOrder(1))
		SDG->(MsSeek(xFilial("SDG")+M->DG_DOC))
		cMay := "SDG"+Alltrim(xFilial("SDG"))+M->DG_DOC
		While SDG->DG_FILIAL + SDG->DG_DOC == xFilial("SDG") + M->DG_DOC .Or.!MayIUseCode(cMay)
			M->DG_DOC := NextNumero("SDG",1,"DG_DOC",.T.)
			lChangeDoc := .T.
			cMay := "SDG"+Alltrim(xFilial("SDG"))+M->DG_DOC
			SDG->(DbSkip())
		EndDo
		If lChangeDoc
			Help("",1,"A240DOC",,M->DG_DOC,4,30) //O documento digitado ja foi usado por outro usuario durante a digitacao deste movimento. O novo numero de documento e
		EndIf
		
		//-- Grava Itens do Movimento de Custo de Transporte
		For nCntFor := 1 To Len(aCols)			
			If !GDDeleted(nCntFor)
				//-- Retorna a quantidade de parcelas
				aParcelas  := {}
				nSobraTot  := GdFieldGet('DG_CUSTO1',nCntFor)
				nSobraParc := GdFieldGet('DG_VALCOB',nCntFor)
				If !Empty(GdFieldGet("DG_COND",nCntFor))
					aParcelas:= Condicao(GdFieldGet("DG_VALCOB",nCntFor),GdFieldGet("DG_COND",nCntFor))
				Else
					nParcela  := GdFieldGet("DG_NUMPARC",nCntFor)
					nPerVenc  := GdFieldGet("DG_PERVENC",nCntFor)
					nParcela  := Iif(nParcela==0,1,nParcela) //-- Inicializa o numero de parcelas
					nDataVenc := dDataBase
					For nCnt := 1 To nParcela
						dDataVenc := dDataVenc + nPerVenc
						Aadd( aParcelas, { dDataVenc, GdFieldGet('DG_VALCOB',nCntFor) / nParcela } )
					Next nCnt
				EndIf
				//-- Gravacao das parcelas
				For nCnt := 1 To Len(aParcelas)
					lBaixa  := .F.
					cOrigem := "SDG"
					//-- Atualiza os itens
					If Val(cItem) == 0
						cItem := GdFieldGet("DG_ITEM",nCntFor)
					Else
						cItem := Soma1(cItem)
					EndIf
					RecLock("SDG",.T.)
					For nCntFo1 := 1 To Len(aHeader)
					    If !Empty( nPosCampo := FieldPos(aHeader[nCntFo1,2] ) ) 
							FieldPut( nPosCampo, aCols[nCntFor,nCntFo1])
						EndIf						
					Next nCntFo1
					cNumSeq := ProxNum()
					SDG->DG_FILIAL  := xFilial("SDG")
					SDG->DG_ITEM    := cItem
					SDG->DG_DOC     := M->DG_DOC
					SDG->DG_EMISSAO := M->DG_EMISSAO
					SDG->DG_ORIGEM  := cOrigem
					SDG->DG_NUMSEQ  := cNumSeq
					SDG->DG_SEQORI  := cNumSeq
					SDG->DG_SEQMOV  := cNumSeq
					SDG->DG_TOTAL   := GdFieldGet('DG_CUSTO1',nCntFor)
					If nCnt == Len(aParcelas) //-- Ultima Parcela
						SDG->DG_CUSTO1 := nSobraTot
					Else
						SDG->DG_CUSTO1  := GdFieldGet('DG_CUSTO1',nCntFor) / Len(aParcelas)
						nSobraTot -= SDG->DG_CUSTO1 //-- Armazena a sobra total das parcelas
					EndIf
					SDG->DG_CUSTO2  := If(aCotacao[2]>0,SDG->DG_CUSTO1/aCotacao[2],0)
					SDG->DG_CUSTO3  := If(aCotacao[3]>0,SDG->DG_CUSTO1/aCotacao[3],0)
					SDG->DG_CUSTO4  := If(aCotacao[4]>0,SDG->DG_CUSTO1/aCotacao[4],0)
					SDG->DG_CUSTO5  := If(aCotacao[5]>0,SDG->DG_CUSTO1/aCotacao[5],0)
					If nCnt == Len(aParcelas) //-- Ultima Parcela
						SDG->DG_VALCOB  := nSobraParc
						SDG->DG_SALDO   := nSobraParc
					Else
						SDG->DG_VALCOB  := aParcelas[nCnt,2]
						SDG->DG_SALDO   := aParcelas[nCnt,2]
						nSobraParc -= SDG->DG_VALCOB //-- Armazena a sobra total das parcelas
					EndIf					
					SDG->DG_DATVENC := aParcelas[nCnt,1]
					SDG->DG_TES     := "999"
					SDG->DG_PERC    := 100
					SDG->DG_STATUS  := StrZero(1,Len(SDG->DG_STATUS)) //-- Em Aberto
					MsUnLock()
					//-- Caso a viagem seja informada baixa o movimento de custo
					If lIdent .And. (!Empty(GDFieldGet("DG_FILORI",nCntFor)) .And. !Empty(GDFieldGet("DG_VIAGEM",nCntFor))) .Or.;
						(!Empty(GDFieldGet("DG_IDENT",nCntFor)))
						lBaixa := .T.
					Else
						//-- Caso a veiculo seja proprio baixa o movimento de custo
						DA3->(DbSetOrder(1))
						If DA3->(MsSeek(xFilial("DA3")+GDFieldGet("DG_CODVEI",nCntFor)))
							If DA3->DA3_FROVEI == "1"
								lBaixa := .T.
							EndIf
						EndIf
					EndIf	
					
					//-- Caso exista contrato de carreteiro gerado. 
					If (!Empty(GDFieldGet("DG_FILORI",nCntFor)) .And. !Empty(GDFieldGet("DG_VIAGEM",nCntFor)))
						DTY->(DbSetOrder(2))
						If DTY->(DbSeek(xFilial("DTY")+GDFieldGet("DG_FILORI",nCntFor)+GDFieldGet("DG_VIAGEM",nCntFor)))
							lBaixa := .T.
						EndIf
					EndIf					

					If lBaixa
						If lIdent
							TMSA070Bx("1",SDG->DG_NUMSEQ,SDG->DG_FILORI,SDG->DG_VIAGEM,SDG->DG_CODVEI,,,SDG->DG_VALCOB,,SDG->DG_IDENT)
						Else 
							TMSA070Bx("1",SDG->DG_NUMSEQ,SDG->DG_FILORI,SDG->DG_VIAGEM,SDG->DG_CODVEI,,,SDG->DG_VALCOB,,"")					
						EndIf
					EndIf					

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se for Contabilizacao On Line, considera os SDG's sem viagem informada  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					   			
					
					//Verifica se a viagem utiliza REPOM.
					DTR->(DbSetOrder(1))
					If lTMSOPdg .And. !Empty(SDG->DG_FILORI) .And. !Empty(SDG->DG_VIAGEM).And. ;
					   DTR->(MsSeek(xFilial('DTR')+SDG->(DG_FILORI + DG_VIAGEM))) .And. Empty(DTR->DTR_PRCTRA)					
						lGerComp := .T.
					EndIf					
					
					If SDG->(FieldPos('DG_DTLAEMI')) > 0 .And. cCusMed == "O" 
						nTotal+=DetProva(nHdlPrv,"903","TMSA070",cLoteTMS)
					   AAdd(aRecnoSDG, SDG->(Recno()) )                 			
					EndIf													   			         
				
				   //-- Se a Viagem tiver Contrato de Carreteiro, gerar titulo NDF
					DTY->(DbSetOrder(2))						
					If !Empty(SDG->DG_FILORI) .And. !Empty(SDG->DG_VIAGEM) .And. DTY->(MsSeek(xFilial("DTY")+SDG->(DG_FILORI+DG_VIAGEM) )) .And.;
						(!lTMSOPdg .Or. lGerComp)

						cOrigem  := 'COM'  //-- Complemento
						cParcela := StrZero(1, Len(SE2->E2_PARCELA)) 							
						If lGerTit
							cPrefixo   := TMA250GerPrf(cFilAnt)                  
							cParc      := StrZero(1, Len(SE2->E2_PARCELA))						
							SE2->(dbSetOrder(6))
							If SE2->( MsSeek( cSeek := xFilial("SE2") + DTY->DTY_CODFOR + DTY->DTY_LOJFOR + cPrefixo + PadR(DTY->DTY_VIAGEM, Len(SE2->E2_NUM)) )  )
								If SDG->(FieldPos("DG_PARC")) > 0
									Do While !SE2->(Eof()) .And. SE2->(E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM) == cSeek
										cParc:=Soma1(SE2->E2_PARCELA)
										SE2->(dbSkip())
									EndDo
								Else
									Aviso( STR0021 , STR0022 , { STR0024 } ) //"Atencao" ### "Foi encontrado na tabela SE2 um registro com a mesma chave primária, portanto não será possível efetuar a gravação." ### "OK"									
									Final( STR0023 ) // Execute o update UpdTMS32									
								EndIf
							EndIf	  
							cParcela := cParc												
							A050ManSE2(,DTY->DTY_VIAGEM,cPrefixo,cTipNDF,cParcela,SDG->DG_VALCOB,0,DTY->DTY_CODFOR,DTY->DTY_LOJFOR,;
										cNatuDeb,1,Nil, "SIGATMS", Date(), , Date(), , cFilAnt, {})														
						EndIf	
					EndIf		
					RecLock('SDG',.F.)
					If SDG->(FieldPos("DG_PARC")) > 0
						SDG->DG_PARC   := cParcela              
					EndIf
					SDG->DG_ORIGEM := cOrigem
					MsUnLock()

				Next nCnt

				//-- Viagem c/ Frota Propria: Caso o Fechamento da Viagem nao tenha sido realizado,
				//-- nao atualiza os movimentos na Operadora. O processo ira ocorrer no momento do 
				//-- Fechamento da Viagem					
				
				//-- Viagem c/ Frota Terceiros: Caso o Contrato ainda nao tenha sido emitido, nao 
				//-- atualiza os movimentos na Operadora. O processo ira ocorrer no momento da emissao
				//-- do Contrato de Carreteiro
				If lTMSOPdg .And. !Empty(SDG->DG_FILORI) .And. !Empty(SDG->DG_VIAGEM)
					//-- Posiciona no DTR para verificar se o processo com a Operadora de Frotas ja
					//-- foi iniciado
					DTR->(DbSetOrder(1))
					If DTR->(MsSeek(xFilial('DTR')+SDG->(DG_FILORI + DG_VIAGEM))) .And. !Empty(DTR->DTR_PRCTRA)
    	           		
    	           		//-- Posiciona no DTQ para verificar o Servico de Transporte e o Tipo de Transporte
    	           		//-- para confrontar com a tabela de Acoes (DEM)
    	         	DTQ->(DbSetOrder(2))
    	           	DTQ->(MsSeek(xFilial('DTQ')+DTR->DTR_FILORI+DTR->DTR_VIAGEM))
    	           		
                  DEM->(DbSetOrder(1))
                  If DEM->(MsSeek(xFilial('DEM') + DTR->DTR_CODOPE))
                  	While DEM->(DEM_FILIAL+DEM_CODOPE) == xFilial('DEM') + DTR->DTR_CODOPE
                     	If DEM->DEM_TIPMOV == 'E' .And.;
									DEM->DEM_SERTMS == DTQ->DTQ_SERTMS .And.;
									DEM->DEM_TIPTRA == DTQ->DTQ_TIPTRA

									//-- Executa a Formula
									cCodDesp := &(DEM->DEM_FORMUL)
									If ValType(cCodDesp) == 'C' .And. AllTrim(cCodDesp) == AllTrim(SDG->DG_CODDES)
                        		AAdd(aMovtos, {	SDG->(DG_FILIAL + DG_DOC + DG_CODDES + DG_ITEM),;
	    		                    						DEM->DEM_CODMOV,;
	            		            					SDG->DG_CUSTO1,;
	                    		    						DEM->DEM_ACAO,;
	                    		    						'0'} )
									EndIf
         					EndIf
                        DEM->(DbSkip())
              			EndDo
						EndIf
					EndIf
				EndIf
			EndIf
		Next nCntFor
		EvalTrigger()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Envia os Movimentos para a Operadora³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(aMovtos)
			CursorWait()
			MsgRun( STR0019,; //-- "Gerando Movimentos para o Contrato..."
					STR0020,; //-- "Realizando Comunicação com a Operadora..."
					{|| lRet := TMSIncMov( DTR->DTR_CODOPE, DTR->DTR_FILORI, DTR->DTR_VIAGEM, aMovtos) })
			CursorArrow()    
			
			If !lRet
				DisarmTransaction()
				Return .F.
			EndIf
		EndIf

	ElseIf nOpcx == 4 //-- Baixa
		//-- Baixa movimento do custo de transporte
		For nCnt := 1 To Len(aCols)
			If GDFieldGet("DG_BAIXA",nCnt) == "1" //-- Baixa
			   cNumSeq  := GDFieldGet("DG_NUMSEQ",nCnt)
				dDataBai := GDFieldGet("DG_DATBAI",nCnt)
				cMotBai  := GDFieldGet("DG_MOTBAI",nCnt)
				nValBai  := GDFieldGet("DG_VALBAI",nCnt)
				cHistor  := GDFieldGet("DG_HISTOR",nCnt)
				If lIdent
					cIdent	 := GDFieldGet("DG_IDENT",nCnt)
				Else
					cFilOri  := GDFieldGet("DG_FILORI",nCnt)
					cViagem  := GDFieldGet("DG_VIAGEM",nCnt)
				EndIf
				cCodVei  := GDFieldGet("DG_CODVEI",nCnt)
				TMSA070Bx("1",cNumSeq,cFilOri,cViagem,cCodVei,dDataBai,cMotBai,nValBai,cHistor,cIdent)
			EndIf
		Next nCnt
	
	ElseIf nOpcx == 6 //-- Estorno da Baixa
		For nCnt := 1 To Len(aCols)			    
		   lEstDoc  := IIF( nPosEstDoc > 0 , GDFieldGet("DG_ESTDOC",nCnt) == '1', .T. )
		   If lEstDoc  
				TMSA070Bx("2",GDFieldGet("DG_NUMSEQ",nCnt))
			EndIf	
		Next nCnt
	EndIf

End Transaction

//-- Ponto de Entrada apos gravacao dos movimentos de Custo de Transporte
If	ExistBlock('TM070GRV')
	ExecBlock('TM070GRV',.F.,.F.,{nOpcx})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o custo medio e' calculado On Line               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cCusMed == "O" .And. nTotal > 0
	If nOpcx == 4 .Or. nOpcx == 8 //-- Baixa
   	Pergunte("TMA070",.F.)
		lDigita   := Iif(mv_par05 == 1,.T.,.F.)  //-- Mostra Lanctos. Contabeis ?
		lAglutina := Iif(mv_par06 == 1,.T.,.F.)  //-- Aglutina Lanctos. Contabeis ?
	ElseIf nOpcx == 3 .Or. nOpcx == 6 //-- Inclusao OU Estorno da Baixa
   	Pergunte("TM070D",.F.)	
		lDigita   := Iif(mv_par01 == 1,.T.,.F.)  //-- Mostra Lanctos. Contabeis ?
		lAglutina := Iif(mv_par02 == 1,.T.,.F.)  //-- Aglutina Lanctos. Contabeis ?	
	EndIf	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se ele criou o arquivo de prova ele deve gravar o rodape'    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RodaProva(nHdlPrv,nTotal)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia para Lan‡amento Cont bil 							  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cA100Incl(cArquivo,nHdlPrv,3,cLoteTMS,lDigita,lAglutina)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava Data da Contabilizacao no SDG      			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCntFor := 1 To Len(aRecnoSDG)
		SDG->(dbGoTo(aRecnoSDG[nCntFor]))
		RecLock('SDG',.F.)
		If nOpcx == 3 .And. SDG->(FieldPos('DG_DTLAEMI')) > 0 
			SDG->DG_DTLAEMI := dDataBase  //-- Data de lancamento contabil a partir da Inclusao da Despesa
		EndIf				
		If nOpcx == 6                 
			SDG->DG_DTLANC  := Ctod("")   //-- Se estornar a baixa, limpa o campo 
		Else
			SDG->DG_DTLANC  := dDataBase  //-- Data de lancamento contabil a partir da Baixa da Despesa
		EndIf	
		MsUnLock()
	Next
EndIf

RestArea(aAreaAnt)
RestArea(aAreaDTQ)
RestArea(aAreaDTR)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA070LinOK ³ Autor ³Patricia A. Salomao    ³ Data ³05.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consistencia da Linha digitada.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA070LinOK()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA070                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA070LinOK()

Local lRet     := .T.
Local lGerTit  := GetMV('MV_GERTIT' ,,.T.)         // Verifica se devera gerar ou nao contas a pagar (SE2)
Local nCnt     := 0
Local nSaldo   := 0
Local aCposBx  := {}
Local cFilOri  := ""
Local cViagem  := ""
Local cPrefixo := "" 
Local cSeek    := ""
Local cTipNDF  := Padr( "NDF", Len( SE2->E2_TIPO ) ) //-- Gera Titulo Tipo "NDF"
Local cParcela := StrZero(1, Len(SE2->E2_PARCELA))
//-- Operadoras de Frota/Vale-Pedagio
Local lTMSOPdg := AliasInDic('DEG') .And. SuperGetMV('MV_TMSOPDG',,'0') == '2'
Local lIdent	:= SDG->(FieldPos("DG_IDENT")) > 0.And. nModulo<>43
Local cIdent	:= ""

If !GDdeleted(n) .And. (lRet:=MaCheckCols(aHeader,aCols,n))

	//-- Analisa se ha itens duplicados na GetDados.
	If Inclui
		If lIdent
			lRet := GDCheckKey( { "DG_CODDES","DG_CODVEI","DG_IDENT" }, 4 )
		Else
			lRet := GDCheckKey( { "DG_CODDES","DG_CODVEI","DG_FILORI","DG_VIAGEM" }, 4 )
		EndIf
	EndIf

   If lRet
	   nSeek := Ascan( aCols, {|x| !x[Len(x)] .And. Empty(x[GdFieldPos('DG_CUSTO1')]) })
	 	If nSeek > 0
		    Help(" ",1,"TMSA07003")  //Informar os Campos de Custo
		    lRet := .F.
		ElseIf lBaixa
			//-- Valida preenchimento dos campos na baixa
			If GDFieldGet("DG_BAIXA",n) == "1"
				aCposBx := { "DG_VALBAI", "DG_DATBAI", "DG_MOTBAI" }
				For nCnt := 1 To Len(aCposBx)
					If Empty(GDFieldGet(aCposBx[nCnt],n))
						Help('',1,'OBRIGAT2',,RetTitle(aCposBx[nCnt]),04,01) //Um ou alguns campos obrigatorios nao foram preenchidos no Browse
						lRet := .F.
						Exit
					EndIf
				Next nCnt		
				//-- Qdo informado o motivo normal e o veiculo nao for proprio, o preenchimento do campo viagem sera obrigatorio.
				If lRet .And. GDFieldGet("DG_MOTBAI",n) == StrZero(1,Len(SDG->DG_MOTBAI)) //-- Normal
					DA3->(DbSetOrder(1))
					If DA3->(MsSeek(xFilial("DA3")+GDFieldGet("DG_CODVEI",n)))
						If DA3->DA3_FROVEI <> "1" //-- Proprio
							If lIdent
								If Empty(GDFieldGet("DG_IDENT",n))
									Help('',1,'OBRIGAT2',,RetTitle("DG_IDENT"),04,01) ////Um ou alguns campos obrigatorios nao foram preenchidos no Browse
									lRet := .F.
								EndIf
							Else
								If Empty(GDFieldGet("DG_FILORI",n)) .Or. Empty(GDFieldGet("DG_VIAGEM",n))
									Help('',1,'OBRIGAT2',,RetTitle("DG_FILORI")+" "+RetTitle("DG_VIAGEM"),04,01) ////Um ou alguns campos obrigatorios nao foram preenchidos no Browse
									lRet := .F.
								EndIf
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
		
		//-- Na inclusao devera ser informado o campo veiculo ou viagem.
		If lRet .And. Inclui                               
		   If lIdent
			   cIdent := GDFieldGet("DG_IDENT",n)
				If Empty(GDFieldGet("DG_IDENT",n)) .And. Empty(cIdent)
				    Help(" ",1,"TMSA07007")  //Devera ser informado o campo Veiculo ou a Viagem.
			    	lRet := .F.
				EndIf			
			Else	
			   cFilOri := GDFieldGet("DG_FILORI",n)
			   cViagem := GDFieldGet("DG_VIAGEM",n)
				If Empty(GDFieldGet("DG_CODVEI",n)) .And. ( Empty(cFilOri) .Or. Empty(cViagem) )
				    Help(" ",1,"TMSA07007")  //Devera ser informado o campo Veiculo ou a Viagem.
			    	lRet := .F.
				EndIf						
		 	EndIf
			DTY->(DbSetOrder(2))
			If !Empty(cFilOri) .And. !Empty(cViagem) .And. DTY->(MsSeek(cSeek:=xFilial("DTY")+cFilOri+cViagem ))
				If (!lTMSOPdg)
					Do While !DTY->(Eof()) .And. DTY->(DTY_FILIAL+DTY_FILORI+DTY_VIAGEM) == cSeek
						If DTY->DTY_TIPCTC == '1' .Or.  DTY->DTY_TIPCTC == '2' //-- Contrato 'Por Viagem' ou 'Por Periodo'
							nSaldo := 0
							If lGerTit
								//-- Verifica o Prefixo do Titulo
								cPrefixo := TMA250GerPrf(cFilAnt)					    
								dbSelectArea("SE2")
								dbSetOrder(6)
								If lRet .And. MsSeek( xFilial("SE2")+DTY->DTY_CODFOR+DTY->DTY_LOJFOR+cPrefixo+DTY->DTY_NUMCTC ) 				
									//-- Verifica se o Valor da Despesa e maior que o saldo do titulo      
									nSaldo := SaldoTit(cPrefixo,DTY->DTY_NUMCTC,cParcela,cTipNDF,,"P",DTY->DTY_CODFOR,,,,DTY->DTY_LOJFOR) 
								EndIf	
							Else                          
								SDG->(dbSetOrder(5))
								SDG->(MsSeek(xFilial("SDG")+DTY->DTY_FILORI+DTY->DTY_VIAGEM))
								Do While !SDG->(Eof()) .And. SDG->(DG_FILIAL+DG_FILORI+DG_VIAGEM) == xFilial("SDG")+DTY->DTY_FILORI+DTY->DTY_VIAGEM
									nSaldo += SDG->DG_VALCOB
									SDG->(dbSkip())
								EndDo
							EndIf		
							If nSaldo == 0
								Help('', 1, 'TMSA07022') //-- Titulo ja baixado ...
								lRet := .F.
							EndIf
							If lRet .And. GDFieldGet("DG_VALCOB",n) > nSaldo
								Help('', 1, 'TMSA07021') //-- Valor da Despesa nao pode ser maior que o Saldo do Titulo
								lRet := .F.
							EndIf			  
							Exit									
						EndIf	  
						DTY->(dbSkip())
					EndDo   		   
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA070Doc   ³ Autor ³Patricia A. Salomao    ³ Data ³06.11.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o Documento Digitado                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA070Doc()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA070                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA070Doc()

Local lRet     := .T.
Local aAreaSDG := {}
Local cDoc     := &(ReadVar())
Local aArea    := GetArea()

If Empty(cDoc)
	Help(" ",1,"NVAZIO") //Este campo deve ser informado
	lRet:= .F.
EndIf

If lRet .And. !Empty(cDoc)
	cDoc := PadL(AllTrim(cDoc),Len(cDoc))
	aAreaSDG := SDG->(GetArea())
	SDG->(DbSetOrder(1))
	If SDG->(MsSeek(xFilial("SDG")+cDoc))
		While SDG->(!Eof()) .And. SDG->DG_FILIAL + SDG->DG_DOC == xFilial("SDG") + cDoc
			M->DG_DOC := NextNumero("SDG",1,"DG_DOC",.T.)
			SDG->(DbSkip())
		EndDo
	Else
		M->DG_DOC := cDoc		
	EndIf
    RestArea(aAreaSDG)
EndIf

RestArea(aArea)

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsA070Val³ Autor ³ Patricia A. Salomao   ³ Data ³14.06.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacoes do sistema                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TmsA070Val()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TmsA070Val()

Local aAreaDTQ := DTQ->( GetArea() )
Local aAreaDTR := DTR->( GetArea() )
Local aAreaDTY := DTY->( GetArea() )
Local aAreaDA3 := DA3->( GetArea() )
Local cCampo   := ReadVar()
Local lRet	   := .T.      
Local cSeek    := ""       
Local cCodVei  := ""       
Local cFilOri  := ""       
Local cViagem  := ""
Local nA       := 0
Local nSeek    := 0

If Type("lBaixa") <> "L"
	lBaixa := .F.
EndIf      

If Type('aHeader') <> "A" //-- Os Rateios por Frota feitos no Mata103/Mata240/Mata241 nao possuem GetDados
	Return .T.
EndIf
                                            
cCodVei  := GDFieldGet("DG_CODVEI",n)
cFilOri  := GDFieldGet("DG_FILORI",n)
cViagem  := GDFieldGet("DG_VIAGEM",n)

If	cCampo == 'M->DG_FILORI' .Or. cCampo == 'M->DG_VIAGEM'
	If cCampo == 'M->DG_FILORI'
		If !Empty(M->DG_FILORI)
			cFilOri := M->DG_FILORI
			cSeek :=  M->DG_FILORI +  GDFieldGet( 'DG_VIAGEM', n )
			If Empty( GDFieldGet( 'DG_VIAGEM', n ) )
			 	Return .T.
			EndIf
		Else
			//-- Qdo limpar o conteudo da filial origem, limpa tb a viagem
			GDFieldPut("DG_VIAGEM",CriaVar("DG_VIAGEM",.F.),n)
		EndIf
	ElseIf cCampo == 'M->DG_VIAGEM'
		If !Empty(M->DG_VIAGEM)
			cViagem := M->DG_VIAGEM
			cSeek :=  GDFieldGet( 'DG_FILORI', n )  +  M->DG_VIAGEM
		Else
			//-- Qdo limpar o conteudo da viagem, limpa tb a filial origem
			GDFieldPut("DG_FILORI",CriaVar("DG_FILORI",.F.),n)
			Return .T.                              
		EndIf
	EndIf

	//-- Verifica se a viagem informada existe.
   DTQ->(dbSetOrder(2))
	If !DTQ->( MsSeek( xFilial('DTQ') + cSeek ))
		Help(' ', 1, 'TMSXFUNA7') //-- Viagem nao encontrada (DTQ).
		lRet := .F.		
	EndIf

	//-- Verifica se a viagem esta cancelada		
	If DTQ->DTQ_STATUS == StrZero(9,Len(DTQ->DTQ_STATUS))
		Help(' ', 1, 'TMSA07004') //-- Viagem Cancelada
		lRet := .F.			
	EndIf	                    
	
	If lRet
		//-- Verifica se existe Contrato de Carreteiro para viagem e se veiculo eh de terceiro.
		DA3->(DbSetOrder(1))
		DA3->(DbSeek(xFilial("DA3")+cCodVei))
		
		If DA3->DA3_FROVEI != StrZero(1,Len(DA3->DA3_FROVEI)) //-- Veiculo nao e proprio
			DTY->(DbSetOrder(2))
			If DTY->(DbSeek(xFilial("DTY")+cFilOri+cViagem)) .And. !(DTY->DTY_STATUS $ '1;2') //-- Contrato não está em aberto ou aguardando liberação
				If !Left(FunName(),7) == 'MATA103'
					Help(" ",1,"TMSA07014",,STR0018 + cFilOri + '/' + cViagem + '. ' + STR0017 )//"Existe contrato para a viagem, a manutencao no movimento de custo nao podera ser realizada" ### "Viagem"
					lRet := .F.			
				EndIf				
			EndIf	
		EndIf			

		If lRet
			//-- Verifica se o veiculo informado esta no complemento de viagem.
			DTR->(DbSetOrder(3))
			If !Empty(cCodVei) .And. DTR->(!MsSeek(xFilial("DTR")+cSeek+cCodVei))
				Help(" ",1,"TMSA07013") //-- O veiculo nao existe no complemento da viagem.
				lRet := .F.
			EndIf
	
			If lBaixa
				//-- Valida data da baixa
				If lRet .And. !Empty(GDFieldGet("DG_DATBAI",n)) .And. GDFieldGet("DG_DATBAI",n) < DTQ->DTQ_DATGER
					Help(" ", 1,"TMSA07009") //-- Data da baixa nao pode ser menor que a data da geracao da viagem.
					lRet := .F.
				EndIf
			EndIf
			
		   //-- Se a funcao estiver sendo chamada pelos programas de Requisicao Interna, gatilhar 
		   //-- o campo DG_TOTAL e DG_CODVEI.
		   If lRet .And. Left(FunName(),7) == 'MATA240' .Or. Left(FunName(),7) == 'MATA241'                                     
		  		//-- Gatilha automaticamente o primeiro veiculo do complemento de viagem se o veículo não foi informado .
		   	If Empty(cCodVei) 
			   	If cCampo == 'M->DG_FILORI'
			   	  	cSeek :=  M->DG_FILORI +  GDFieldGet( 'DG_VIAGEM', n )
			   	ElseIf cCampo == 'M->DG_VIAGEM'  	
				   	cSeek :=  GDFieldGet( 'DG_FILORI', n ) +  M->DG_VIAGEM
				   EndIf
				   DTR->(DbSetOrder(3))
					If DTR->(MsSeek(xFilial("DTR")+cSeek))
						//Verifica se a frota eh diferente de própria.	   
					   DA3->(DbSetOrder(1))
						If DA3->(MsSeek(xFilial("DA3")+DTR->DTR_CODVEI))
							If DA3->DA3_FROVEI <> "1"
								GdFieldPut("DG_CODVEI", DTR->DTR_CODVEI, n)
					  		EndIf
					  	EndIf		
					EndIf
				EndIf
			   TMSA070Tot()                              
			EndIf
		EndIf
   EndIf
   If !lRet
	   If cCampo == "M->DG_FILORI"
 			//-- Qdo limpar o conteudo da filial de origem, limpa tb a viagem
			GDFieldPut("DG_VIAGEM",CriaVar("DG_VIAGEM",.F.),n)
	   Else
 			//-- Qdo limpar o conteudo da viagem, limpa tb a filial origem
			GDFieldPut("DG_FILORI",CriaVar("DG_FILORI",.F.),n)	   	
	   EndIf

   EndIf
ElseIf cCampo == "M->DG_CODDES"
	//-- Sugere os custos cadastrados para a despesa.
	If DT7->(MsSeek(xFilial("DT7")+M->DG_CODDES))		

		//-- Qdo a chamado for 'Internos', somente podera ser lancada despesa que controle estoque.
		If DT7->DT7_MOVBCO == "1" .Or. DT7->DT7_CONEST == "2"
			If Left(FunName(),7) == "MATA240" .Or. ; //-- Internos
		      Left(FunName(),7) == "MATA241"
				Help(" ", 1, "TMSA07018") //-- A Despesa informada devera ter somente controle de estoque.
				lRet := .F.
			EndIf
		EndIf			       

		If lRet
			If DT7->DT7_CONEST == "2" .And. DT7->DT7_MOVBCO == "2"
				If Left(FunName(),7) == "TMSA240" .Or. Left(FunName(),7) == "TMSA140" .Or. ;
					Left(FunName(),7) == "TMSA141" .Or. Left(FunName(),7) == "TMSA190" .Or. ;
					Left(FunName(),7) == "TMSA144"
					GDFieldPut("DG_TOTAL" ,DT7->DT7_CUSTO1,n)
					GDFieldPut("DG_VALBAI",DT7->DT7_CUSTO1,n)
				Else
					GDFieldPut("DG_CUSTO1",DT7->DT7_CUSTO1,n)
				EndIf
				GDFieldPut("DG_VALCOB",DT7->DT7_CUSTO1,n) //-- Sugere o valor cobrado
				GDFieldPut("DG_SALDO" ,DT7->DT7_CUSTO1,n)
			Else		
				If Left(FunName(),7) == "TMSA070" .Or. ; //-- Movimentos de Custo de Transporte
					Left(FunName(),7) == "MATA103" //-- Documento de Entrada
					Help(" ", 1, "TMSA07005") //-- A Despesa informada, movimenta banco ou existe controle de estoque, o lancamento nao podera ser efetuado nesta cadastro.
					lRet := .F.
				EndIf
			EndIf
		EndIf
		                                                
		If lRet .And. Left(FunName(),7) == "TMSA240" .Or. Left(FunName(),7) == "TMSA140" .Or. ;
			Left(FunName(),7) == "TMSA141" .Or. Left(FunName(),7) == "TMSA190" .Or. ;
			Left(FunName(),7) == "TMSA144"
		   If DT7->DT7_CONEST == "1" //-- Se a Depesa Controlar Estoque
				Help(" ", 1, "TMSA07017") //-- A Despesa informada, movimenta estoque, o lancamento nao podera ser efetuado neste cadastro.		   
				Return(.F.)
		   EndIf
			If DT7->DT7_MOVBCO == "1" //-- Se a Despesa tiver Movimento bancario 
			   If Len(SE2->E2_PARCELA) < 2
					Help(" ", 1, "TMSA07019") //-- O tamanho do campo E2_PARCELA devera' ser maior que 1 ... Favor alterar o tamanho deste campo no configurador ...
					Return(.F.)			   	
			   EndIf
				//-- Procura se existe outra despesa no acols, com dados bancarios informados;
				//-- Se existir, copia os dados bancarios para a Despesa posicionada				
				If (Type('M->DTR_CODOPE')<> 'U' .And. !Empty(M->DTR_CODOPE))
					GdFieldPut("DG_BANCO"  , Posicione('DEG',1,xFilial('DEG')+M->DTR_CODOPE,'DEG_BANCO'), n)
					GdFieldPut("DG_AGENCIA", DEG->DEG_AGENCI, n)
					GdFieldPut("DG_NUMCON" , DEG->DEG_NUMCON, n)
				Else
					nSeek   := Ascan( aCols, {|x| !x[Len(x)] .And. !Empty(x[GdFieldPos('DG_BANCO')]) } )
					If nSeek > 0 
						GdFieldPut("DG_BANCO"  , GdFieldGet("DG_BANCO"   ,nSeek), n)
						GdFieldPut("DG_AGENCIA", GdFieldGet("DG_AGENCIA" ,nSeek), n)
						GdFieldPut("DG_NUMCON" , GdFieldGet("DG_NUMCON"  ,nSeek), n)
					EndIf						
				EndIf	
			Else
				GdFieldPut("DG_BANCO"  , Space(Len(SDG->DG_BANCO))  , n)
				GdFieldPut("DG_AGENCIA", Space(Len(SDG->DG_AGENCIA)), n)
				GdFieldPut("DG_NUMCON" , Space(Len(SDG->DG_NUMCON)) , n)
			EndIf
		EndIf
		
	EndIf

ElseIf cCampo == "M->DG_CUSTO1"
	//-- Sugere o valor cobrado
	If Empty(GDFieldGet("DG_VALCOB",n))
		GDFieldPut("DG_VALCOB",M->DG_CUSTO1,n)
		GDFieldPut("DG_SALDO" ,M->DG_CUSTO1,n)
	EndIf

ElseIf cCampo == "M->DG_COND"
	//-- Zera os campos parcela e periodo de vencimento
	GDFieldPut("DG_NUMPARC",CriaVar("DG_NUMPARC",.F.),n)
	GDFieldPut("DG_PERVENC",CriaVar("DG_PERVENC",.F.),n)

ElseIf cCampo == "M->DG_VALCOB"
	If Left(FunName(),7) == "TMSA240" .Or. Left(FunName(),7) == "TMSA140" .Or. ;
		Left(FunName(),7) == "TMSA141" .Or. Left(FunName(),7) == "TMSA190" .Or. ;
		Left(FunName(),7) == "TMSA144"
		GDFieldPut("DG_VALBAI",M->DG_VALCOB,n)
	   //-- Se a Despesa foi selecionada
     If GDFieldGet("DG_TIPDES",n) == "2"  
		  GDFieldPut("DG_SALDO",M->DG_VALCOB,n)  
	  Else
	  	If DT7->(MsSeek(xFilial("DT7")+GDFieldGet("DG_CODDES",n)))
			//Despesa não movimenta banco
			If DT7->DT7_MOVBCO == "2"
				GDFieldPut("DG_SALDO",M->DG_VALCOB,n)
			EndIf 	  		 
	  	EndIf
	  EndIf	  
	Else
	  GDFieldPut("DG_SALDO",M->DG_VALCOB,n)   
	EndIf		
	
ElseIf cCampo == "M->DG_TOTAL"
	If Left(FunName(),7) == "TMSA240" .Or. Left(FunName(),7) == "TMSA140" .Or. ;
		Left(FunName(),7) == "TMSA141" .Or. Left(FunName(),7) == "TMSA190" .Or. ;
		Left(FunName(),7) == "TMSA144"
		If DT7->(MsSeek(xFilial("DT7")+GDFieldGet("DG_CODDES",n)))
			//Despesa não movimenta banco
			If DT7->DT7_MOVBCO == "1"
				GDFieldPut("DG_VALCOB",M->DG_TOTAL,n)   			
				GDFieldPut("DG_VALBAI",M->DG_TOTAL,n)
			Else
				GDFieldPut("DG_VALCOB",M->DG_TOTAL,n)   			
				GDFieldPut("DG_SALDO",M->DG_TOTAL,n)
			EndIf 	  		 
	  	EndIf
		
		   		
	EndIf		   
ElseIf cCampo == "M->DG_VALBAI"
	If M->DG_VALBAI > GDFieldGet("DG_VALCOB",n)
		Help(" ", 1, "TMSA07006") //-- O Valor da baixa nao podera ser maior que o valor cobrado.
		lRet := .F.
	Else
		GDFieldPut("DG_SALDO",( GDFieldGet("DG_VALCOB",n) - M->DG_VALBAI ),n)
	EndIf

ElseIf cCampo == "M->DG_MOTBAI"
	If M->DG_MOTBAI == StrZero(2,Len(SDG->DG_MOTBAI)) //-- Valor Perdoado
		DA3->(DbSetOrder(1))
		If DA3->(MsSeek(xFilial("DA3")+GDFieldGet("DG_CODVEI",n)))
			If DA3->DA3_FROVEI == "1" //-- Proprio
				Help(" ", 1,"TMSA07008") //-- Valor perdoado permitido somente para veiculos de terceiro ou agregado.
				lRet := .F.
			EndIf
		EndIf
		If !Empty(M->DG_VIAGEM)
			Help(" ", 1,"TMSA07026") //-- Baixa por valor perdoado só será permitido para despesa não vinculada a viagem.
			lRet := .F.
		EndIf
	EndIf

ElseIf cCampo == "M->DG_DATBAI"
	If !Empty(GDFieldGet("DG_FILORI",n)) .And. !Empty(GDFieldGet("DG_VIAGEM",n))
		If M->DG_DATBAI < Posicione("DTQ",2,xFilial("DTQ")+GDFieldGet("DG_FILORI",n)+GDFieldGet("DG_VIAGEM",n),"DTQ_DATGER")
			Help(" ", 1,"TMSA07009") //-- Data da baixa nao pode ser menor que a data da geracao da viagem.
			lRet := .F.
		EndIf
	EndIf

ElseIf cCampo == "M->DG_CODVEI" 

	//-- Verifica se o veiculo informado esta no complemento de viagem.
	If !Empty(M->DG_CODVEI)
		DTR->(DbSetOrder(3))
		If !Empty(cFilOri) .And. !Empty(cViagem) .And. DTR->(!MsSeek(xFilial("DTR")+cFilOri+cViagem+M->DG_CODVEI))
	  		Help(" ",1,"TMSA07013") //-- O veiculo nao existe no complemento da viagem.
	  		lRet := .F.
	  	EndIf	
	EndIf

   //-- Se a funcao estiver sendo chamada pelos programas de Requisicao Interna, gatilhar 
   //-- o campo DG_TOTAL 
   If Left(FunName(),7) == 'MATA240' .Or. Left(FunName(),7) == 'MATA241'                                     
	   TMSA070Tot()                              
	EndIf
EndIf

RestArea(aAreaDTQ)
RestArea(aAreaDTR)
RestArea(aAreaDTY)
RestArea(aAreaDA3)

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA070Leg³ Autor ³ Eduardo de Souza      ³ Data ³ 23/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe a Legenda do Agendamento                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA070Leg()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA070Leg( cTxtLeg )
Local cTitulo   := STR0001 // "Movimento de Custo de Transporte"
Local aStatus   := {}
Default cTxtLeg := STR0007

Aadd( aStatus, {'BR_VERDE'   , STR0008 } ) // 'Em Aberto'
Aadd( aStatus, {'BR_VERMELHO', STR0009 } ) // 'Baixa Parcial'
Aadd( aStatus, {'BR_AZUL'    , STR0010 } ) // 'Baixa Total'

BrwLegenda( cTitulo, cTxtLeg, aStatus ) //'Legenda'

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA070Whn³ Autor ³ Eduardo de Souza      ³ Data ³ 24/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se o campo podera ser alterado                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA070Whn()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA070Whn()

Local lRet   := .T.
Local cCampo := ReadVar()

If Type("lBaixa") <> "L"
	lBaixa := .F.
EndIf

If cCampo == "M->DG_CUSTO1"
	//-- Somente permite alterar o campo qdo nao existir informacao no cadastro de despesas.
	lRet := Empty(Posicione("DT7",1,xFilial("DT7")+GDFieldGet("DG_CODDES",n),"DT7_CUSTO1"))
ElseIf Left(FunName(),7) == "TMSA240" .Or. Left(FunName(),7) == "TMSA140" .Or. ;
		Left(FunName(),7) == "TMSA141" .Or. Left(FunName(),7) == "TMSA190" .Or. ;
		Left(FunName(),7) == "TMSA144"
   //-- Nao Permite alterar nenhum campo se o custo ja tiver sido baixado (total)
   SDG->(dbSetOrder(3))
   If SDG->(MsSeek(xFilial('SDG')+GDFieldGet("DG_NUMSEQ",n))) .And. SDG->DG_STATUS == StrZero(3,Len(SDG->DG_STATUS)) //-- Baixa Total
   	Return(.F.)
   EndIf	
   	   
   //-- Se a Despesa foi selecionada, so' permitir alterar o campo 'DG_VALBAI'
   If GDFieldGet("DG_TIPDES",n) == "2"  
		lRet := ( cCampo == "M->DG_VALBAI" )                                        
   Else   
		If cCampo == "M->DG_TOTAL"
			//-- Somente permite alterar o campo qdo nao existir informacao no cadastro de despesas.
			lRet := Empty(Posicione("DT7",1,xFilial("DT7")+GDFieldGet("DG_CODDES",n),"DT7_CUSTO1"))
			
		ElseIf cCampo $ "M->DG_BANCO.M->DG_AGENCIA.M->DG_NUMCON.M->DG_NUMCHEQ"
			//-- Somente permite alterar os campos se a Despesa tiver movimento bancario
			lRet := ( Posicione("DT7",1,xFilial("DT7")+GDFieldGet("DG_CODDES",n),"DT7_MOVBCO") == "1" )
			If lRet .And. Type('M->DTR_CODOPE')<> 'U' .And. !Empty(M->DTR_CODOPE)
				lRet := .F.
			EndIf
		ElseIf cCampo == "M->DG_VALBAI"
			lRet := .F.
		EndIf	
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA070Bx ³ Autor ³ Eduardo de Souza      ³ Data ³ 25/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Baixa Movimento de Custo de Transporte                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA070Bx(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5,ExpD1,ExpC6,ExpN1  ³±±
±±³          ³ ExpC7)                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Acao (1=Baixar / 2=Estornar Baixa)                 ³±±
±±³          ³ ExpC2 - Numero da Sequencia                                ³±±
±±³          ³ ExpC3 - Filial Origem                                      ³±±
±±³          ³ ExpC4 - Viagem                                             ³±±
±±³          ³ ExpC5 - Codigo do Veiculo                                  ³±±
±±³          ³ ExpD1 - Data da Baixa                                      ³±±
±±³          ³ ExpC6 - Motivo da Baixa                                    ³±±
±±³          ³ ExpN1 - Valor da Baixa                                     ³±±
±±³          ³ ExpC7 - Historico                                          ³±±
±±³          ³ ExpC8 - Identificador                                      ³±± 
±±³          ³ ExpC9 - Codigo da Despesa                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA070 / MATA103 / MATA240 / MATA241 / TMSA240            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA070Bx(cAcao,cNumSeq,cFilOri,cViagem,cCodVei,dDataBai,cMotBai,nValBai,cHistor,cIdent,cCodDes)

Local aAreaSDG   := SDG->(GetArea())
Local aArea      := {}
Local cStatus    := ""
Local nSaldo     := 0
Local aCampos    := {}                
Local lDeleta    := .F.
Local cNewSeq    := ""
Local nSequen    := 0
Local cSeqOri    := ""
Local nCustoTot  := 0
Local nCusto     := 0
Local aCotacao   := {1,RecMoeda(Date(),2),RecMoeda(Date(),3),RecMoeda(Date(),4),RecMoeda(Date(),5)}
Local cCusMed    := GetMv("MV_CUSMED")
Local lIdent	 := SDG->(FieldPos("DG_IDENT")) > 0 .And. nModulo<>43
Local cStaAtu	 := SDG->DG_STATUS //Utilizado para o contrato de carreteiro não duplique o valor no DTR_ADIFRE.   
Local lRepom	 := SuperGetMV( 'MV_VSREPOM',, '1' ) == '2' .And. SuperGetMV( 'MV_TMSOPDG',, '1' ) == '2'
Local cDesAdf	 := SuperGetMV( 'MV_DESADF',, '' )     
Local lBxRep	 := .F. 
Local cSeekDTY   := ""

Default cAcao    := "1" //-- Baixar
Default cFilOri  := CriaVar("DG_FILORI",.F.)
Default cViagem  := CriaVar("DG_VIAGEM",.F.)
Default cCodVei  := CriaVar("DG_CODVEI",.F.)
Default dDataBai := dDataBase
Default cMotBai  := StrZero(1,Len(SDG->DG_MOTBAI)) //-- Normal
Default nValBai  := 0
Default cHistor  := ""
Default cIdent   := "" 
Default cCodDes  := ""

SDG->(DbSetOrder(3))
If SDG->(MsSeek(xFilial("SDG")+cNumSeq))
	If cAcao == "1" //-- Baixa 
		If nValBai == SDG->DG_VALCOB
			nSaldo  := 0
			cStatus := StrZero(3,Len(SDG->DG_STATUS)) //-- Baixa Total   
			If lRepom .And. Alltrim(cDesAdf) == Alltrim(SDG->DG_CODDES) .And.  !Empty(cCodDes) //-- Com Repom ativo, casos de baixa total são registrados
				lBxRep := .T.
			EndIf
		ElseIf nValBai < SDG->DG_VALCOB
			nSaldo  := SDG->DG_VALCOB - nValBai
			cStatus := StrZero(2,Len(SDG->DG_STATUS)) //-- Baixa Parcial
		EndIf
		RecLock("SDG",.F.)
		SDG->DG_SALDO  := nSaldo                                                   
		SDG->DG_STATUS := cStatus
		If nSaldo > 0 .Or. lBxRep
			nCustoTot      := SDG->DG_CUSTO1
			nCusto         := ( ( nSaldo * nCustoTot ) / SDG->DG_VALCOB ) //-- Custo proporcional
			If lIdent
				SDG->DG_IDENT  := CriaVar("DG_IDENT",.F.)
			Else
				SDG->DG_FILORI := CriaVar("DG_FILORI",.F.)
				SDG->DG_VIAGEM := CriaVar("DG_VIAGEM",.F.)
			EndIf
			SDG->DG_VALCOB := nSaldo
			SDG->DG_CUSTO1 := nCusto
			SDG->DG_CUSTO2 := If(aCotacao[2]>0,nCusto/aCotacao[2],0)
			SDG->DG_CUSTO3 := If(aCotacao[3]>0,nCusto/aCotacao[3],0)
			SDG->DG_CUSTO4 := If(aCotacao[4]>0,nCusto/aCotacao[4],0)
			SDG->DG_CUSTO5 := If(aCotacao[5]>0,nCusto/aCotacao[5],0)
		Else
			If lIdent
				SDG->DG_IDENT  := cIdent
			Else
				SDG->DG_FILORI := cFilOri
				SDG->DG_VIAGEM := cViagem
			EndIf
			SDG->DG_DATBAI := dDataBai
			SDG->DG_MOTBAI := cMotBai
			SDG->DG_HISTOR := cHistor
		EndIf
		MsUnLock()
		If nSaldo > 0 .Or. lBxRep
			Aadd( aCampos, { 'DG_ITEM'  , TMSA070Ite(SDG->DG_DOC,SDG->DG_ITEM) , .F. } )
			If lIdent
				Aadd( aCampos, { 'DG_IDENT', cIdent            , .F. } )
			Else
				Aadd( aCampos, { 'DG_FILORI', cFilOri            , .F. } )
				Aadd( aCampos, { 'DG_VIAGEM', cViagem            , .F. } )
			EndIf
			If !Empty(cCodDes)
				Aadd( aCampos, { 'DG_CODDES', cCodDes			 	 , .F. } )
			EndIf
			Aadd( aCampos, { 'DG_CUSTO1', nCustoTot - nCusto , .F. } )
			Aadd( aCampos, { 'DG_CUSTO2', If(aCotacao[2]>0,(nCustoTot-nCusto)/aCotacao[2],0) , .F. } )
			Aadd( aCampos, { 'DG_CUSTO3', If(aCotacao[3]>0,(nCustoTot-nCusto)/aCotacao[3],0) , .F. } )
			Aadd( aCampos, { 'DG_CUSTO4', If(aCotacao[4]>0,(nCustoTot-nCusto)/aCotacao[4],0) , .F. } )
			Aadd( aCampos, { 'DG_CUSTO5', If(aCotacao[5]>0,(nCustoTot-nCusto)/aCotacao[5],0) , .F. } )
			Aadd( aCampos, { 'DG_VALCOB', nValBai            , .F. } )
			Aadd( aCampos, { 'DG_SALDO' , 0                  , .F. } )
			Aadd( aCampos, { 'DG_NUMSEQ', ProxNum()          , .F. } )
			Aadd( aCampos, { 'DG_SEQORI', cNumSeq            , .F. } )
			Aadd( aCampos, { 'DG_SEQMOV', cNumSeq            , .F. } )
			Aadd( aCampos, { 'DG_DATBAI', dDataBai           , .F. } )
			Aadd( aCampos, { 'DG_MOTBAI', cMotBai            , .F. } )
			Aadd( aCampos, { 'DG_HISTOR', cHistor            , .F. } )
			Aadd( aCampos, { 'DG_STATUS', StrZero(3,Len(SDG->DG_STATUS)) , .F. } ) //-- Baixa Total
			TmsCopyReg( aCampos )
		EndIf
		//-- Acrescenta o valor da baixa no adiantamento de frete do complemento de viagem.
		If Left(FunName(),7) == "TMSA070" .And. SDG->DG_ORIGEM = 'DTR' 
			DTR->(DbSetOrder(3))
			If DTR->(MsSeek(xFilial("DTR")+cFilOri+cViagem+cCodVei)) .And. (cStaAtu <> "3")
				RecLock("DTR",.F.)
				DTR->DTR_ADIFRE += nValBai
				MsUnLock()
				DTY->(dbSetOrder(2))
				DTY->(dbSeek(cSeekDTY := xFilial('DTY')+cFilOri+cViagem))
				While DTY->(!Eof()) .And. DTY->(DTY_FILIAL+DTY_FILORI+DTY_VIAGEM) == cSeekDTY
					If DTY->DTY_CODVEI == cCodVei
						RecLock('DTY',.F.)
						DTY->DTY_ADIFRE := DTR->DTR_ADIFRE
						MsUnLock()
						Exit
					EndIf
					DTY->(dbSkip())
				EndDo												
			EndIf                 

			//-- Verifica se as variaveis de contabilizacao estao declaradas, pois existem programas (Ex.Mata103), 
			//-- que chamam esta funcao e por nao fazerem a contabilizacao, nao tem estas variaveis definidas
			If Type('nHdlPrv') <> "U" .And. Type('cLoteTMS') <> "U"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se for Contabilizacao On Line, considera os SDG's sem viagem informada  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					   			
				If SDG->(FieldPos('DG_DTLANC')) > 0 .And. cCusMed == "O" .And. SDG->DG_STATUS == StrZero(3,Len(SDG->DG_STATUS)) .And. Empty(SDG->DG_DTLANC)
					nTotal+=DetProva(nHdlPrv,"901","TMSA070",cLoteTMS)
				   AAdd(aRecnoSDG, SDG->(Recno()) )                 			
				EndIf													   			
			EndIf	
      EndIf
            
	//-- Estorno da Baixa
	ElseIf cAcao == "2"
	                                                                                                
		//-- Verifica se as variaveis de contabilizacao estao declaradas, pois existem programas (Ex.Mata103), 
		//-- que chamam esta funcao e por nao fazerem a contabilizacao, nao tem estas variaveis definidas
		If Type('nHdlPrv') <> "U" .And. Type('cLoteTMS') <> "U"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se for Contabilizacao On Line, considera os SDG's sem viagem informada  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					   
			If Left(FunName(),7) <> "TMSA240" .And. Left(FunName(),7) <> "TMSA140" .And. ;
				Left(FunName(),7) <> "TMSA141" .And. Left(FunName(),7) <> "TMSA190" .And. ;
				Left(FunName(),7) <> "TMSA144"
				If SDG->(FieldPos('DG_DTLANC')) > 0 .And. cCusMed == "O" .And. !Empty(SDG->DG_DTLANC)
					nTotal+=DetProva(nHdlPrv,"902","TMSA070",cLoteTMS)
				   AAdd(aRecnoSDG, SDG->(Recno()) )                 						
				EndIf													   
			EndIf	
	   EndIf
    
		If lIdent
			cIdent  := SDG->DG_IDENT
		Else
			cFilOri := SDG->DG_FILORI
			cViagem := SDG->DG_VIAGEM
		EndIf
		
		nValCob := SDG->DG_VALCOB
		nCusto  := SDG->DG_CUSTO1

		//-- Verifica se a baixa foi originada de baixa parcial.
		If SDG->DG_NUMSEQ <> SDG->DG_SEQORI
			cSeqOri := SDG->DG_SEQORI
			aArea   := SDG->(GetArea())
			//-- Retorna a quantidade de sequencias (baixa parcial) geradas a partir do movimento principal.
			SDG->(DbSetOrder(2))
			If SDG->(MsSeek(xFilial("SDG")+cSeqOri))
				While SDG->(!Eof()) .And. SDG->DG_FILIAL + SDG->DG_SEQORI == xFilial("SDG") + cSeqOri
					nSequen ++
					//-- Se encontrar tres sequencia geradas pela principal o status do movimento sera 'Baixa Parcial'.
					If nSequen == 3
						Exit
					EndIf
					SDG->(DbSkip())
				EndDo
			EndIf							
			SDG->(DbSetOrder(3))
			If SDG->(MsSeek(xFilial("SDG")+cSeqOri))
				//-- Atualiza a sequencia do movimento de custo baixado.
				If SDG->DG_STATUS == StrZero(3,Len(SDG->DG_STATUS)) //-- Baixa Total
					cNewSeq	:= ProxNum()
					cNumSeq := SDG->DG_NUMSEQ
					RecLock("SDG",.F.)
					SDG->DG_NUMSEQ := cNewSeq
					MsUnlock()
				Else
					lDeleta := .T.
					RecLock("SDG",.F.)
					SDG->DG_VALCOB += nValCob
					SDG->DG_SALDO  += nValCob
					SDG->DG_CUSTO1 += nCusto
					SDG->DG_CUSTO2 := If(aCotacao[2]>0,SDG->DG_CUSTO1/aCotacao[2],0)
					SDG->DG_CUSTO3 := If(aCotacao[3]>0,SDG->DG_CUSTO1/aCotacao[3],0)
					SDG->DG_CUSTO4 := If(aCotacao[4]>0,SDG->DG_CUSTO1/aCotacao[4],0)
					SDG->DG_CUSTO5 := If(aCotacao[5]>0,SDG->DG_CUSTO1/aCotacao[5],0)
					//-- Verifica se existe mais que dois registro utilizando a sequencial origem (1=Principal,2=Atual,3=Outras Baixas)
					If nSequen > 2
						SDG->DG_STATUS := StrZero(2,Len(SDG->DG_STATUS)) //-- Baixa Parcial
					Else
						SDG->DG_STATUS := StrZero(1,Len(SDG->DG_STATUS)) //-- Em Aberto
					EndIf
					MsUnLock()						
				EndIf
			EndIf
			RestArea( aArea )
		EndIf
		
		Reclock("SDG",.F.)
		If lDeleta
			//-- Exclusao do movimento de custo originado pela baixa parcial
			SDG->(DbDelete())
		Else			
			//-- Volta o status do movimento de custo 'Em Aberto'.
			If Left(FunName(),7) == "TMSA070"
				If lIdent
					SDG->DG_IDENT  := CriaVar("DG_IDENT",.F.)
				Else
					SDG->DG_FILORI := CriaVar("DG_FILORI",.F.)
					SDG->DG_VIAGEM := CriaVar("DG_VIAGEM",.F.)
				EndIf
			EndIf
			SDG->DG_NUMSEQ := cNumSeq
			SDG->DG_DATBAI := CriaVar("DG_DATBAI",.F.)
			SDG->DG_MOTBAI := CriaVar("DG_MOTBAI",.F.)
			SDG->DG_HISTOR := CriaVar("DG_HISTOR",.F.)
			SDG->DG_SALDO  := SDG->DG_VALCOB				
			SDG->DG_STATUS := StrZero(1,Len(SDG->DG_STATUS)) //-- Em Aberto
		EndIf
		MsUnlock()
                           
		//-- Diminui o valor da baixa no adiantamento de frete do complemento de viagem.
		If (Left(FunName(),7) == "TMSA070" .And. SDG->DG_ORIGEM = 'DTR')
			DTR->(DbSetOrder(3))
			If DTR->(MsSeek(xFilial("DTR")+cFilOri+cViagem+SDG->DG_CODVEI))
				RecLock("DTR",.F.)
				DTR->DTR_ADIFRE -= nValCob
				MsUnLock()
			EndIf
		EndIf	
		
	EndIf
EndIf

RestArea(aAreaSDG)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA070VExc³ Autor ³ Eduardo de Souza     ³ Data ³ 25/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida exclusao do movimento de custo                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA070VExc(ExpC1)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Documento                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA070VExc(cDoc)

Local lRet     := .T.
Local aAreaSDG := SDG->(GetArea())
Local aAreaSE2 := SE2->(GetArea())
Local cPrefixo := TMA250GerPrf(cFilAnt)
Local nCount   := 0
Local aLegenda := {}
Local cParcela := ""

SDG->(DbSetOrder(1))
If SDG->(MsSeek(xFilial("SDG")+cDoc))
	While SDG->(!Eof()) .And. SDG->DG_FILIAL + SDG->DG_DOC == xFilial("SDG") + cDoc
		If SDG->DG_STATUS <> StrZero(1,Len(SDG->DG_STATUS)) .And. SDG->DG_ORIGEM <> 'COM'  
			Help(" ", 1,"TMSA07010") //-- Existe movimento de custo baixado para documento, a exclusao nao sera permitida.
			lRet := .F.
			Exit
		EndIf
		
		cFornec := Posicione("DA3",1,xFilial("DA3")+SDG->DG_CODVEI,"DA3_CODFOR") 
		cLoja   := Posicione("DA3",1,xFilial("DA3")+SDG->DG_CODVEI,"DA3_LOJFOR")
		
		SE2->(DbSetOrder(1)) //-- E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
		
		cParcela := IIf(SDG->(FieldPos("DG_PARC")) > 0 , SDG->DG_PARC , "01")
		
		If SE2->(DbSeek(xFilial("SE2")+cPrefixo+PadR(SDG->DG_VIAGEM,Len(SE2->E2_NUM))+cParcela+"NDF"+cFornec+cLoja))
			aLegenda := Fa040Legenda("SE2")
			For nCount := 1 To Len( aLegenda )
				If SE2->( &(aLegenda[nCount,1]) ) .And. aLegenda[nCount,2] != "BR_VERDE"
					Help('', 1, 'TMSA07025') //-- {"Não é possível excluir o movimento, pois o título não está em aberto"
					lRet := .F.
					Exit
				EndIf
			Next					
		EndIf
		
		SDG->(DbSkip())
	EndDo
EndIf

RestArea( aAreaSE2 )
RestArea( aAreaSDG )

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA070Ite ³ Autor ³ Eduardo de Souza     ³ Data ³ 25/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o proximo item do movimento de custo               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA070Ite(ExpC1,ExpC2)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Documento                                          ³±±
±±³          ³ ExpC2 - Item                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSA070Ite(cDoc,cItem)

Local aAreaSDG := SDG->(GetArea())

SDG->(DbSetOrder(1))
SDG->( MsSeek(xFilial("SDG")+cDoc+Replicate("Z",Len(SDG->DG_CODDES)),.T.) )
DbSkip(-1)

If SDG->DG_DOC == cDoc
	cItem := Soma1(SDG->DG_ITEM)
EndIf

RestArea( aAreaSDG )

Return cItem

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA070TOk ³ Autor ³ Eduardo de Souza     ³ Data ³ 26/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao da Tela                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA070TOk(ExpN1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Opcao Selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSA070TOk( nOpcx )

Local nCnt       := 0
Local nAt        := n //-- Salva a variavel 'N'
Local lRet       := .T.
Local lEstDoc    := .T.
Local cFilOri    := ""
Local cViagem    := ""
Local cCodVei    := ""
Local aViagens   := {}
Local nPosEstDoc := GdFieldPos('DG_ESTDOC')
Local lGerAdf    := GetMV("MV_GERADF",,.F.)  // Gera Titulo de Adiantamento de Frete com valor superior ao Valor do Frete+Pedagio
Local lRetPE     := .F.

//-- Valida baixa do movimento de custo
If lBaixa

	For nCnt := 1 To Len(aCols)
		n := nCnt
		If !( lRet := TMSA070LinOK() )
			Exit
		EndIf
		//-- Verifica se o valor do adiantamento eh maior que o valor do frete.
		cFilOri := GDFieldGet("DG_FILORI",nCnt)
		cViagem := GDFieldGet("DG_VIAGEM",nCnt)
		cCodVei := GDFieldGet("DG_CODVEI",nCnt)		
		If !Empty(cFilOri) .And. !Empty(cViagem) .And. !Empty(cCodVei)
			If ( nPos:= Ascan( aViagens, { |x| x[1] + x[2] + x[3] == cFilOri + cViagem + cCodVei } ) ) == 0
				Aadd( aViagens, { cFilOri, cViagem, cCodVei, GDFieldGet("DG_VALBAI",nCnt) } )
			Else
				aViagens[nPos,4] += GDFieldGet("DG_VALBAI",nCnt)
			EndIf
		EndIf
	Next nCnt
	n := nAt //-- Restaura Variavel 'N'

	//-- Nao permite valor do adiantamento maior que o valor do frete.
	For nCnt := 1 To Len(aViagens)
		DTR->(DbSetOrder(3))
		If DTR->(MsSeek(xFilial("DTR")+aViagens[nCnt,1]+aViagens[nCnt,2]+aViagens[nCnt,3]))
			If !lGerAdf .And. DTR->DTR_VALFRE > 0 .And. ( DTR->DTR_ADIFRE + aViagens[nCnt,4] ) > DTR->DTR_VALFRE
				Help("",1,"TMSA07020") //-- O total dos adiantamentos nao podera ser maior que o valor do frete.
				lRet := .F.
				Exit
			EndIf
		EndIf
	Next nCnt

//-- Nao permite Estornar ou Incluir Movto. Custo, para as viagens que ja tenham contrato de Carreteiro gerado
ElseIf lEstorno .Or. Inclui
	For nCnt := 1 To Len(aCols)
		If !GDDeleted(nCnt)                                 
		   lEstDoc  := IIF( nPosEstDoc > 0 , GDFieldGet("DG_ESTDOC",nCnt) == '1', .F. )
			If lEstDoc                                       			
				//-- Verifica se existe contrato para a viagem				
				cFilOri := GDFieldGet("DG_FILORI",nCnt)
				cViagem := GDFieldGet("DG_VIAGEM",nCnt)
				DTY->(DbSetOrder(2))
				If !Empty(cFilOri) .And. !Empty(cViagem) .And. DTY->(MsSeek(xFilial("DTY")+cFilOri+cViagem))
					Help(" ",1,"TMSA07014",,STR0018 + cFilOri + '/' + cViagem + '. ' + STR0017 + AllTrim(Str(nCnt)),4,01) //"Existe contrato para a viagem, a manutencao no movimento de custo nao podera ser realizada" ### "Viagem" ### "Linha"
					lRet := .F.
					Exit
				EndIf				
			EndIf	
		EndIf	
	Next nCnt
EndIf
If	ExistBlock("TMA070TOK")
	lRetPE:=ExecBlock("TMA070TOK",.F.,.F.,{nOpcx})
	If	ValType(lRetPE)=="L"
		lRet := lRetPE
	EndIf
EndIf
Return lRet
             

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA070Tot  ³ Autor ³ Patricia A. Salomao ³ Data ³13.09.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gatilha valor no campo DG_TOTAL                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSA070Tot()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSA070Tot()	   
             
Local nPosCusto:= 0
Local nPosQuant:= 0
Local nQuant   := 0
Local nValCusto:= 0

//-- OBS: As variaveis aSavHeader, aSavCols e nSavn estao declaradas na funcao a103RatVei(), no Programa MATA103

If Left(FunName(),7) == 'MATA241'
	SF5->(dbSetOrder(1))
   SF5->(MsSeek(xFilial('SF5')+cTM )) //-- A Variavel cTM esta declarada como Private no programa MATA241
 	nPosCusto := Ascan(aSavHeader, {|x| AllTrim(x[2]) == 'D3_CUSTO1' })
	nPosQuant := Ascan(aSavHeader, {|x| AllTrim(x[2]) == 'D3_QUANT'  })    
   nValCusto := aSavCols[nSavn][nPosCusto]  //-- Valor do Custo informado (D3_CUSTO1)
	nQuant    := aSavCols[nSavn][nPosQuant]  //-- Quantidade informada     (D3_QUANT)
ElseIf Left(FunName(),7) == 'MATA240'
	SF5->(dbSetOrder(1))
   SF5->(MsSeek(xFilial('SF5')+M->D3_TM))
   nValCusto := M->D3_CUSTO1  //-- Valor do Custo informado (D3_CUSTO1) 	 
   nQuant    := M->D3_QUANT   //-- Quantidade informada     (D3_QUANT)
EndIf

//-- Se a Requisicao for valorizada, gatilhar no campo DG_TOTAL o valor informado no campo D3_CUSTO1
//-- Se a Requisicao NAO for Valorizada, gatilhar no campo DG_TOTAL o custo informado na Despesa (DT7_CUSTO)
//-- multiplicado pela Quantidade informada no movimento (D3_QUANT)
If !SF5->(Eof()) 
 	If SF5->F5_VAL == "S" //-- Se Requisicao Valorizada
		GdFieldPut('DG_TOTAL',nValCusto,n) 
 	Else 
 	   DT7->(dbSetOrder(1))
 	   If DT7->(MsSeek(xFilial('DT7')+M->DG_CODDES)) .And. !Empty(DT7->DT7_CUSTO1)
	 	   nValCusto := DT7->DT7_CUSTO1 * nQuant 
			GdFieldPut('DG_TOTAL',nValCusto,n)
 	   EndIf
 	EndIf
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³TMSA070Viag³ Autor ³ Eduardo de Souza     ³ Data ³ 16/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Visualiza os viagens                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA070Viag()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA070Viag()

Local aRotOld   := AClone(aRotina)
Local aAreaDTR  := DTR->(GetArea())
Local aAreaDTY  := DTY->(GetArea())
Local cCodVei   := GDFieldGet("DG_CODVEI",n)
Local aCampos   := {}
Local cArqTmp   := ""
Local cIndex    := ""
Local cQuery    := ""

Private nOpcSel    := 0
Private cAliasTRB1 := ""
Private cAliasTRB  := ""

cIndex    := ""

If Empty(cCodVei) .Or. Inclui
	ConPad1(,,,"DL5")
	nOpcSel := 1
Else
	Var_Ixb    := {}
	cAliasTRB1 := GetNextAlias()
	cAliasTRB  := GetNextAlias()

	//-- Chama a tela de perguntas para o filtro da viagem
	If !lF12
		Pergunte("TMA070",.T.)
		lF12 := .T.
	EndIf
	
	Aadd(aCampos, { "FILORI"    , "C", FWGETTAMFILIAL, 0 })
	Aadd(aCampos, { "VIAGEM"    , "C", TamSX3("DTQ_VIAGEM")[1], 0 })
	Aadd(aCampos, { "ROTA"      , "C", TamSX3("DTQ_ROTA"  )[1], 0 })
	
	cArqTmp := CriaTrab(aCampos,.T.)
	dbUseArea( .T.,,cArqTmp, cAliasTRB, .F., .F. )
	IndRegua ( cAliasTRB, cArqTmp ,"FILORI+VIAGEM",,,STR0014) // "Selecionando Registros..."
	
	cQuery := " SELECT "
	cQuery += " DTQ.DTQ_FILORI FILORI, DTQ.DTQ_VIAGEM VIAGEM, MAX(DTQ.DTQ_ROTA) ROTA "
	cQuery += "   FROM " + RetSqlName("DTR") + " DTR "
	cQuery += "   JOIN " + RetSqlName("DTQ") + " DTQ "
	cQuery += "     ON  DTQ.DTQ_FILORI = DTR.DTR_FILORI "
	cQuery += "     AND DTQ.DTQ_VIAGEM = DTR.DTR_VIAGEM "
	cQuery += "   WHERE DTR.DTR_FILIAL = '" + xFilial("DTR") + "' "
	cQuery += "     AND DTR.DTR_CODVEI = '" + cCodVei + "' "
	cQuery += "     AND ( DTR.DTR_VALFRE = 0 "
	cQuery += "        OR DTR.DTR_ADIFRE < DTR.DTR_VALFRE ) "
	cQuery += "     AND DTR.D_E_L_E_T_ = ' ' "
	cQuery += "     AND DTQ.DTQ_FILIAL = '" + xFilial("DTR") + "' "
	cQuery += "     AND DTQ.DTQ_SERTMS BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "'"
	cQuery += "     AND DTQ.DTQ_STATUS BETWEEN '" + StrZero(mv_par03,Len(DTQ->DTQ_STATUS)) + "' AND '" + StrZero(mv_par04,Len(DTQ->DTQ_STATUS)) + "'"
	cQuery += "     AND DTQ.DTQ_STATUS <> '" + StrZero(9,Len(DTQ->DTQ_STATUS)) + "' "
	cQuery += "     AND DTQ.D_E_L_E_T_ = ' ' "
	cQuery += "     AND NOT EXISTS "
	cQuery += "       ( SELECT 1 "
	cQuery += "           FROM " + RetSqlName("DTY") + " DTY "
	cQuery += "           WHERE DTY.DTY_FILIAL = '" + xFilial("DTY") + "' "
	cQuery += "              AND DTY.DTY_FILORI = DTR.DTR_FILORI "
	cQuery += "              AND DTY.DTY_VIAGEM = DTR.DTR_VIAGEM "
	cQuery += "              AND DTY.D_E_L_E_T_ = ' ' ) "
	cQuery += " GROUP BY DTQ_FILORI, DTQ_VIAGEM "
	cQuery += " ORDER BY DTQ_FILORI, DTQ_VIAGEM "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTRB1, .F., .T.)
	
	//-- Atualiza arquivoo de trabalho, utilizado para apresentacao dos dados no MaWndBrowse.
	While (cAliasTRB1)->(!Eof()) 
		RecLock(cAliasTRB,.T.)
		(cAliasTRB)->FILORI := (cAliasTRB1)->FILORI
		(cAliasTRB)->VIAGEM := (cAliasTRB1)->VIAGEM
		(cAliasTRB)->ROTA   := (cAliasTRB1)->ROTA
		MsUnlock()
		(cAliasTRB1)->(DbSkip())
	EndDo
	
	aCampos := {}
	Aadd( aCampos, { "FILORI", PesqPict("DTQ","DTQ_FILORI"), RetTitle("DTQ_FILORI") , FWGETTAMFILIAL } )
	Aadd( aCampos, { "VIAGEM", PesqPict("DTQ","DTQ_VIAGEM"), RetTitle("DTQ_VIAGEM") , TamSX3("DTQ_VIAGEM")[1] } )
	Aadd( aCampos, { "ROTA"  , PesqPict("DTQ","DTQ_ROTA"  ), RetTitle("DTQ_ROTA"  ) , TamSX3("DTQ_ROTA"  )[1] } )
	
	aRotina	:= { { STR0003 , "TMSA070Vis", 0, 2},; 		//"Visualizar"
	              { STR0016 , "TMSConfSel",0,2,,,.T.} } 	//"Confirmar"
	
	(cAliasTRB)->(DbGotop())
	MaWndBrowse(0,0,300,600,STR0015,cAliasTRB,aCampos,aRotina,,,,.T.,,,,,.F.) //"Viagens"
	
	Aadd( Var_Ixb, (cAliasTRB)->FILORI )
	Aadd( Var_Ixb, (cAliasTRB)->VIAGEM )
	
	//-- Apaga os arquivos temporarios
	If Select(cAliasTRB) > 0
		(cAliasTRB)->(DbCloseArea())
	EndIf
	Ferase(cArqTmp+GetDbExtension())
	Ferase(cArqTmp+OrdBagExt())
EndIf

//-- Restaura Area anteior
aRotina := aClone(aRotOld)
RestArea( aAreaDTR )
RestArea( aAreaDTY )

Return( nOpcSel == 1 )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³TMSA070Vis ³ Autor ³ Eduardo de Souza     ³ Data ³ 16/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Visualizacao da viagem                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA070Vis()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA070Vis()

Private cSerTms := ''
Private cTipTra := ''

DTQ->(DbSetOrder(2))
If DTQ->(MsSeek(xFilial("DTQ")+(cAliasTRB)->FILORI+(cAliasTRB)->VIAGEM))
	cSerTms := DTQ->DTQ_SERTMS
	cTipTra := DTQ->DTQ_TIPTRA
	If DTQ->DTQ_SERTMS == StrZero(2,Len(DTQ->DTQ_SERTMS)) //-- Transporte
		TmsA140Mnt("DTQ",DTQ->(Recno()), 2)
	Else
		TmsA141Mnt("DTQ",DTQ->(Recno()), 2)
	EndIf
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Marco Bianchi         ³ Data ³01/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef()
     
Private aRotina	:= {	{STR0002	,"AxPesqui"		,0,1,0,.F.},;		//"Pesquisar"
								{STR0003 ,"TMSA070Mnt"	,0,2,0,NIL},;		//"Visualizar"
								{STR0004 ,"TMSA070Mnt"	,0,3,0,NIL},;		//"Incluir"
								{STR0011 ,"TMSA070Mnt"	,0,4,0,NIL},;		//"Baixar Docto"
								{STR0013 ,"TMSA070Mnt"	,0,8,0,NIL},;		//"Baixar Item"
								{STR0005 ,"TMSA070Mnt"	,0,5,0,NIL},;		//"Excluir"
								{STR0012 ,"TMSA070Mnt"	,0,6,0,NIL},;		//"Estorna Baixa"
								{STR0007 ,"TMSA070Leg"	,0,7,0,.F.} }		//"Legenda"

If ExistBlock("TM070MNU")
	ExecBlock("TM070MNU",.F.,.F.)
EndIf

Return(aRotina)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³AjustaSX3 ³ Autor:³ Katia			         ³ Data:³16/10/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Ajusta a Tabela SX3 ref. aos campos Tamanho e Decimal			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³AjustaSX3()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³TMSA070 	                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX3()
Local aAreaSX3  := {}
Local cReserv   := ""

aAreaSX3 := SX3->(GetArea())

dbSelectArea("SX3")
dbSetOrder(2)  
If SX3->(MsSeek("DT6_VALFRE"))
	cReserv:= Alltrim(SX3->X3_RESERV)
EndIf                              
      
If !Empty(cReserv)
	If SX3->(MsSeek("DG_TOTAL")) .And. SX3->X3_RESERV <> cReserv
		RecLock("SX3",.F.)
		SX3->X3_RESERV:= cReserv
		SX3->(MsUnlock())
	EndIf
	
	If SX3->(MsSeek("DG_VALCOB")) .And. SX3->X3_RESERV <> cReserv
		RecLock("SX3",.F.)
		SX3->X3_RESERV:= cReserv
		SX3->(MsUnlock())
	EndIf
	
	If SX3->(MsSeek("DG_VALBAI")) .And. SX3->X3_RESERV <> cReserv
		RecLock("SX3",.F.)
		SX3->X3_RESERV:= cReserv
		SX3->(MsUnlock())
	EndIf
	
	If SX3->(MsSeek("DG_SALDO")) .And. SX3->X3_RESERV <> cReserv
		RecLock("SX3",.F.)
		SX3->X3_RESERV:= cReserv
		SX3->(MsUnlock())
	EndIf                    
EndIf
	
RestArea(aAreaSX3)
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³AjustaHlp ³ Autor:³ Katia			         ³ Data:³22/01/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Ajusta de Help de campos                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³AjustaHlp()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³TMSA070 	                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaHlp()

Local aHlpPor1    :=  {"O Estorno não será efetuado, ", "pois o Contrato não está em aberto."}
Local aHlpEsp1    :=  {"No se efectuara la reversion", "pues el contrato no esta en abierto."}
Local aHlpIng1    :=  {"No pending contract.", " The Reversal will not be accomplished."}
Local aHlpPor2    :=  {"Viagem Encerrada"}
Local aHlpEsp2    :=  {"Viaje Finalizada"}
Local aHlpIng2    :=  {"Trip Closed"}
Local aHlpPor3    :=  {"Para prosseguir é necessario estornar ","o encerramento da viagem."}
Local aHlpEsp3    :=  {"Para proseguir es necesario ","revertir la finalizacion del viaje."}
Local aHlpIng3    :=  {"To continue, you must ","reverse the finish of the trip."}
Local aHlpPor4    :=  {"Não é possível excluir o movimento,","pois o título não está em aberto"}
Local aHlpIng4    :=  {"You can not exclude the movement,","because the title is not open"}
Local aHlpEsp4    :=  {"No se puede excluir de la circulación,","porque el título no está abierto"}
Local aHlpPor5    :=  {"Baixa por valor perdoado só será"," permitido para despesa não"," vinculada a viagem."}
Local aHlpIng5    :=  {""}
Local aHlpEsp5    :=  {""}

//Ajuste de Novos Helps
PutHelp("PTMSA07023",aHlpPor1,aHlpIng1,aHlpEsp1,.F.)
PutHelp("PTMSA07024",aHlpPor2,aHlpIng2,aHlpEsp2,.F.)
PutHelp("STMSA07024",aHlpPor3,aHlpIng3,aHlpEsp3,.F.)
PutHelp("PTMSA07025",aHlpPor4,aHlpIng4,aHlpEsp4,.F.)
PutHelp("PTMSA07026",aHlpPor5,aHlpIng5,aHlpEsp5,.F.)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³AjustaSX1 ³ Autor:³ Katia			         ³ Data:³22/01/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Ajusta de Arquivo de Perguntas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³AjustaSX1()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³TMSA070 	                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1()
Local aArea := GetArea()
Local cPerg := Padr("TM070D",Len(SX1->X1_GRUPO))

SX1->(DbSetOrder(1))
If SX1->( DbSeek(cPerg))
	While !Eof() .And. SX1->X1_GRUPO == cPerg 
		If (SX1->X1_ORDEM == StrZero(1, Len(SX1->X1_ORDEM)) .Or. (SX1->X1_ORDEM == StrZero(2, Len(SX1->X1_ORDEM)) ));
		   .And. SX1->X1_GSC <> "C"
		   
			RecLock('SX1', .F.)
			SX1->X1_GSC := "C"
			MsUnlock()      
		EndIf	
		SX1->(DbSkip()) 	
	EndDo
EndIf

RestArea(aArea)
Return Nil
