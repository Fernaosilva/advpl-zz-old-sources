#INCLUDE "PROTHEUS.CH"
#INCLUDE "MATA512.CH"
#INCLUDE "FWMVCDEF.CH"

/*/                
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MATA512   ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 14.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Rotina de Expedicao - Inclusao e/ou alteracao de Transporta-³±±
±±³          ³ra e Veiculo na Nota Fiscal de Saida                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MATA512

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina	:= MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro	:= OemtoAnsi(STR0004)         //"Expedicao"         

AjustaHlp()

dbSelectArea("SF2")
dbSetOrder(1)
MsSeek(xFilial("SF2"))
mBrowse(6,1,22,75,"SF2")

Return Nil

/*/                
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³A512Manut ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 14.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclusao e/ou alteracao de Transportadora e Veiculo         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A512Manut()

Local aArea		:= GetArea()
Local aTitles	:= {OemtoAnsi(STR0005)} //"Nota Fiscal"
Local nCntFor	:= 0
Local nOpc		:= 0
Local nX        := 0
Local lVeiculo	:= (SF2->(FieldPos("F2_VEICUL1"))>0 .And. SF2->(FieldPos("F2_VEICUL2"))>0 .And. SF2->(FieldPos("F2_VEICUL3"))>0)
Local cTransp	:= ""
Local cVeicul1	:= ""
Local cVeicul2	:= ""
Local cVeicul3	:= ""
Local oDlg
Local oFolder
Local oList
Local lM512Agr	:= ExistBlock("M512AGRV")
Local lIntGFE		:= SuperGetMv("MV_INTGFE",,.F.)
Local lIntGFEDir	:= SuperGetMv("MV_INTGFE2",,"2") == "1"
Local lRet			:= .T.                 
Local aStruModel	:= {}   
Local aFieldValue	:= {}
Local ARecnoSF2 	:= {}
Local bSeekSF2		:= NIL
Local cCarga     	:= ""
Local cSeqCarga		:= ""
Local nI  			:= 0
Local oModel		:= NIL
Local lNumProp		:= SuperGetMv("MV_EMITMP",.F.,'0') == "1" .And. SuperGetMv("MV_INTGFE2",.F.,"2") == "1"
Local lAtuDocCrg 	:= .T.	

Private aHeader	:= {}
Private aCols	   := {}

Private oTransp
Private oVeicul1
Private oVeicul2
Private oVeicul3
Private N

If lVeiculo
	
	If lIntGFE 
		If Empty(SF2->F2_CARGA)
			If !(MsgYesNo(STR0010))  //A Integraçao: o OMS X GFE está ativada e a carga não foi montada no OMS. Deseja continuar ?	
				lRet := .F.
			EndIf	
		Else
			cCarga 	 := SF2->F2_CARGA
			cSeqCarga := SF2->F2_SEQCAR	
			GWN->(dbSetOrder(1))
			If GWN->(MsSeek(xFilial("GWN")+cCarga+cSeqCarga))
				oModel := FWLoadModel("GFEA050")
				oModel:SetOperation(MODEL_OPERATION_DELETE)								
				oModel:Activate()
				lRet := GFEA50VLD(oModel)																				
			EndIf		
		EndIf			
	EndIf		
	If lRet
		RegToMemory("SF2",.F.)
		
		cTransp	:= Posicione("SA4",1,xFilial("SA4")+SF2->F2_TRANSP,"A4_NOME")
		cVeicul1:= Posicione("DA3",1,xFilial("DA3")+SF2->F2_VEICUL1,"DA3_DESC")
		cVeicul2:= Posicione("DA3",1,xFilial("DA3")+SF2->F2_VEICUL2,"DA3_DESC")	
		cVeicul3:= Posicione("DA3",1,xFilial("DA3")+SF2->F2_VEICUL3,"DA3_DESC")
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Montagem do aHeader                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SX3")
		dbSetOrder(1)
		If dbSeek("SF2")
			While ( !Eof() .And. (SX3->X3_ARQUIVO == "SF2") )
				If ( X3USO(SX3->X3_USADO) .And. ;
					AllTrim(SX3->X3_CAMPO) $ "F2_DOC|F2_SERIE|F2_CLIENTE|F2_LOJA|F2_EMISSAO" .And. ;
					cNivel >= SX3->X3_NIVEL )
					
					Aadd(aHeader,{ TRIM(X3Titulo()),;
						SX3->X3_CAMPO,;
						SX3->X3_PICTURE,;
						SX3->X3_TAMANHO,;
						SX3->X3_DECIMAL,;
						SX3->X3_VALID,;
						SX3->X3_USADO,;
						SX3->X3_TIPO,;
						SX3->X3_ARQUIVO,;
						SX3->X3_CONTEXT } )
				EndIf
				dbSelectArea("SX3")
				dbSkip()
			EndDo
		EndIf                     
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Montagem do aCols                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SF2")
		If lIntGFE
			If !Empty(SF2->F2_CARGA)
				SF2->(dbSetOrder(5))
				bSeekSF2  := { || SF2->(dbSeek(xFilial('SF2')+cCarga)) }
				bWhileSF2 := { || SF2->(!Eof()) .And. xFilial('SF2')+SF2->F2_CARGA == xFilial('SF2')+cCarga }
			Else
				bWhileSF2 := { || .T. }			
			EndIf
		Else 
			bWhileSF2 := { || .T. }
		EndIf
		
		If bSeekSF2 != NIL
			Eval(bSeekSF2)
		EndIf
		
		While Eval(bWhileSF2)
			AADD(aCols,Array(Len(aHeader)))
			For nCntFor:=1 To Len(aHeader)
				If ( aHeader[nCntFor,10] <>  "V" )
					aCols[Len(aCols)][nCntFor] := FieldGet(FieldPos(aHeader[nCntFor,2]))
				Else			
					aCols[Len(aCols)][nCntFor] := CriaVar(aHeader[nCntFor,2])
				EndIf
			Next nCntFor
			AAdd(aRecnoSF2,SF2->(Recno()))
			If Empty(cCarga)
				Exit
			EndIf
			SF2->(dbSkip())		
		EndDo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta a tela de exibicao dos dados           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0006) FROM 09,00 TO 28.2,80 //"Manutencao de Transportadoras e Veiculos"
		
		oFolder	:= TFolder():New(001,001,aTitles,{"HEADER"},oDlg,,,, .T., .F.,315,141)
		oList 	:= TWBrowse():New( 5, 1, 310, 42,,{aHeader[1,1],aHeader[2,1],aHeader[3,1],aHeader[4,1],aHeader[5,1]},{30,90,50,30,50},oFolder:aDialogs[1],,,,,,,,,,,,.F.,,.T.,,.F.,,, ) //"Numero"###"Serie"###"Cliente"###"Loja"###"DT Emissao"
		oList:SetArray(aCols)
		oList:bLine	:= {|| {aCols[oList:nAt][1],aCols[oList:nAt][2],aCols[oList:nAt][3],aCols[oList:nAt][4],aCols[oList:nAt][5]}}
		oList:lAutoEdit	:= .F.
		
		@ 051,005 SAY RetTitle("F2_TRANSP")		SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
		@ 066,005 SAY RetTitle("F2_VEICUL1")	SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
		@ 081,005 SAY RetTitle("F2_VEICUL2")	SIZE 40,10 PIXEL OF oFolder:aDialogs[1]	
		@ 095,005 SAY RetTitle("F2_VEICUL3")	SIZE 40,10 PIXEL OF oFolder:aDialogs[1]		
		
		@ 051,050 MSGET M->F2_TRANSP	PICTURE PesqPict("SF2","F2_TRANSP")		F3 CpoRetF3("F2_TRANSP")	SIZE 50,07 PIXEL OF oFolder:aDialogs[1] VALID IIf(Vazio(),(cTransp:="",.T.),.F.) .Or. (ExistCpo("SA4").And.A512Disp(@cTransp))
		@ 066,050 MSGET M->F2_VEICUL1	PICTURE PesqPict("SF2","F2_VEICUL1")	F3 CpoRetF3("F2_VEICUL1")	SIZE 50,07 PIXEL OF oFolder:aDialogs[1] VALID IIf(Vazio(),(cVeicul1:="",.T.),.F.) .Or. (ExistCpo("DA3").And.A512Disp(@cVeicul1))
		@ 081,050 MSGET M->F2_VEICUL2	PICTURE PesqPict("SF2","F2_VEICUL2")	F3 CpoRetF3("F2_VEICUL2")	SIZE 50,07 PIXEL OF oFolder:aDialogs[1] VALID IIf(Vazio(),(cVeicul2:="",.T.),.F.) .Or. (ExistCpo("DA3").And.A512Disp(@cVeicul2))	
		@ 095,050 MSGET M->F2_VEICUL3	PICTURE PesqPict("SF2","F2_VEICUL3")	F3 CpoRetF3("F2_VEICUL3")	SIZE 50,07 PIXEL OF oFolder:aDialogs[1] VALID IIf(Vazio(),(cVeicul3:="",.T.),.F.) .Or. (ExistCpo("DA3").And.A512Disp(@cVeicul3))	
		
		@ 051,105 MSGET oTransp		VAR cTransp		PICTURE PesqPict("SF2","F2_TRANSP")		WHEN .F. SIZE 150,07 PIXEL OF oFolder:aDialogs[1]
		@ 066,105 MSGET oVeicul1	VAR cVeicul1	PICTURE PesqPict("SF2","F2_VEICUL1")	WHEN .F. SIZE 150,07 PIXEL OF oFolder:aDialogs[1]
		@ 081,105 MSGET oVeicul2	VAR cVeicul2	PICTURE PesqPict("SF2","F2_VEICUL2")	WHEN .F. SIZE 150,07 PIXEL OF oFolder:aDialogs[1]	
		@ 095,105 MSGET oVeicul3	VAR cVeicul3	PICTURE PesqPict("SF2","F2_VEICUL3")	WHEN .F. SIZE 150,07 PIXEL OF oFolder:aDialogs[1]		
		
		@ 110,005 TO 111,310 PIXEL OF oFolder:aDialogs[1]
		@ 113,225 BUTTON OemToAnsi(STR0008)	SIZE 040,13 FONT oFolder:aDialogs[1]:oFont ACTION (nOpc:=1,oDlg:End())	OF oFolder:aDialogs[1] PIXEL	//"Confirmar"
		@ 113,270 BUTTON OemToAnsi(STR0007)	SIZE 040,13 FONT oFolder:aDialogs[1]:oFont ACTION oDlg:End()			OF oFolder:aDialogs[1] PIXEL	//"Cancelar"
		
		ACTIVATE MSDIALOG oDlg CENTERED
		
		If nOpc == 1                                                   
			
			If lIntGFE .And. lIntGFEDir
				If lNumProp
		  			cTransp := Posicione("GU3",13,xFilial("GU3")+M->F2_TRANSP,"GU3_CDEMIT")
		  		Else
		  			cTransp := Posicione("SA4",1,xFilial("SA4")+M->F2_TRANSP,"A4_CGC")
		  		EndIf
		  		
		  		If Empty(cTransp)
		  			MsgStop("Transportador não está integrado com o Gestão de Frete Embarcador. Você deve realizar a integração antes de continuar a alteração.")
		  			RestArea(aArea)
		  			Return
		  		EndIf
		  		
		  		dbSelectArea("GU8")
		  		GU8->(dbSetOrder(1))
		  		
		  		If !Empty(M->F2_VEICUL1) .And. !GU8->(dbSeek(xFilial("GU8")+M->F2_VEICUL1))
			  		MsgStop("Veículo não está integrado com o Gestão de Frete Embarcador. Você deve realizar a integração antes de continuar a alteração.")
		  			Return
		  		EndIf
			EndIf
			
			If lIntGFE .And. !Empty(cCarga)
				For nI := 1 To Len(aRecnoSF2)	
					SF2->(dbGoTo(aRecnoSF2[nI]))
					If FindFunction("MaEnvEAI")
						MaEnvEAI(,,5,"MATA521")
					EndIf
				Next nI

				DAK->( DbSetOrder( 1 ) )
				
				If FindFunction("MaEnvEAI") .And. DAK->(MsSeek(xFilial("DAK")+cCarga))					
					//-- Envia exclusao da carga para o GFE
					MaEnvEAI(,,5,"OMSA200",{ { "DAK" , "OMSA200_DAK"} } )
					//--Carrega o CGC da Transportadora para o Model da Montagem de Carga										
					aFieldValue := { { "DAK_CGCTRA", { || Posicione("SA4",1,xFilial("SA4")+M->F2_TRANSP,"SA4->A4_CGC") } } }
					Aadd(aStruModel, { "DAK", "OMSA200_DAK", NIL, NIL, NIL, aFieldValue } )
					//-- Envia inclusão para atualizar os dados do Romaneio da Carga
					MaEnvEAI(,,3,"OMSA200",aStruModel)
				EndIf
			EndIf				

			If lIntGFE .And. lIntGFEDir .And. !Empty(cCarga)
				// Valida a alteração do veículo no romaneio do GFE
				lAtuDocCrg := AtuGWN(cCarga + cSeqCarga, {{2, "GWN_CDTPVC", Posicione("DA3", 1, xFilial("DA3") + M->F2_VEICUL1, "DA3_TIPVEI")}, {2, "GWN_PLACAD", Posicione("DA3", 1, xFilial("DA3") + M->F2_VEICUL1, "DA3_PLACA")}})
			EndIf

			If lAtuDocCrg
				For nI := 1 To Len(aRecnoSF2)	
					SF2->(dbGoTo(aRecnoSF2[nI]))
			  		
			  		RecLock("SF2",.F.)
			  		SF2->F2_TRANSP	:= M->F2_TRANSP
			  		SF2->F2_VEICUL1	:= M->F2_VEICUL1
			  		SF2->F2_VEICUL2	:= M->F2_VEICUL2		
			  		SF2->F2_VEICUL3	:= M->F2_VEICUL3
			 		MsUnlock()
					
					If lIntGFE .And. lIntGFEDir
						// Alterar Transportador do primeiro trecho dos "documentos de carga" GWU
						ATUGW1(cTransp)
					EndIf
					
					If FindFunction("MaEnvEAI")
						MaEnvEAI(,,4,"MATA461")
					EndIf
				Next nI
				
				If lIntGFE .And. lIntGFEDir .And. !Empty(cCarga)
					// Alterar Transportador do Romaneio
					AtuGWN(cCarga + cSeqCarga, {{1, "GWN_CDTRP", cTransp},{2, "GWN_CDTPVC", Posicione("DA3", 1, xFilial("DA3") + M->F2_VEICUL1, "DA3_TIPVEI")}})
				EndIf				
			EndIf

		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de entrada antes da gravacao da manutencao                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lM512Agr
			ExecBlock("M512AGRV",.F.,.F.)
		EndIf
	EndIf		
Else

	MsgAlert(OemToAnsi(STR0009))
                                            	
Endif

RestArea(aArea)

Return Nil


/*/	Altera informações do romaneio de carga no GFE
@author Helder Fuckner dos Santos
@version P11
@since 03/07/2015
/*/Static Function AtuGWN(cNrRom, aCampos)
	Local lRet 	:= .T.
	Local nI	:= 0
	Local oModel
	
	dbSelectArea("GWN")
	GWN->(dbSetOrder(1))
	If GWN->(MsSeek(xFilial("GWN") + cNrRom)) //cCarga + cSeqCarga
		oModel := FWLoadModel("GFEA050")
		oModel:SetOperation( 4 )
		oModel:Activate()
		
		For nI := 1 To Len(aCampos)
			If aCampos[nI][1] == 1 // LoadValue
				oModel:LoadValue('GFEA050_GWN', aCampos[nI][2], aCampos[nI][3] )
			Else // SetValue
				oModel:SetValue('GFEA050_GWN', aCampos[nI][2], aCampos[nI][3] )
			EndIf
		Next nI
		
		If oModel:VldData() .And. oModel:GetModel("GFEA050_GWN"):VldData()
			oModel:CommitData()
		Else
			MsgAlert( oModel:GetErrorMessage()[6] )
			lRet := .F.
		EndIf
		
		oModel:Deactivate()
	EndIf	
Return lRet



//-----------------------------------------------------
/*/	Altera transportador do primeiro trecho do documento de carga no GFE
@author Helder Fuckner dos Santos
@version P11
@since 18/04/2015
/*/
//------------------------------------------------------
Static Function ATUGW1(cTransp)
	Local cF2_CDTPDC 	:= ""
	Local cEmisDc 		:= ""
	Local aArray 		:= {}
		
	Aadd(aArray, AllTrim(SF2->F2_DOC)     + Space( TamSx3("GW1_CDTPDC")[1] -(Len( AllTrim(SF2->F2_DOC))) ) )
	Aadd(aArray, AllTrim(SF2->F2_SERIE)   + Space( TamSx3("GW1_SERDC")[1]  -(Len( AllTrim(SF2->F2_SERIE))) ) )
	Aadd(aArray, AllTrim(SF2->F2_CLIENTE) + Space( TamSx3("F2_CLIENTE")[1] -(Len( AllTrim(SF2->F2_CLIENTE))) ) )
	Aadd(aArray, AllTrim(SF2->F2_LOJA)    + Space( TamSx3("F2_LOJA")[1]    -(Len( AllTrim(SF2->F2_LOJA))) ) )
	Aadd(aArray, AllTrim(SF2->F2_TIPO)    + Space( TamSx3("F2_TIPO")[1]    -(Len( AllTrim(SF2->F2_TIPO))) ) )
	
	cF2_CDTPDC := Posicione("SX5",1,xFilial("SX5")+"MQ"+AllTrim(aArray[5])+"S","X5_DESCRI")
	
	If Empty(cF2_CDTPDC)
		cF2_CDTPDC := Posicione("SX5",1,xFilial("SX5")+"MQ"+AllTrim(aArray[5]),"X5_DESCRI")
	EndIf
	
	cF2_CDTPDC 	:= AllTrim(cF2_CDTPDC) + Space( TamSx3("GW1_CDTPDC")[1] -(Len( AllTrim(cF2_CDTPDC))) )
	cEmisDc 	:= OMSM011COD(,,,.T.,xFilial("SF2"))
	
	dbSelectArea("GW1")
	GW1->( dbSetOrder(1) )
	GW1->( dbSeek( xFilial("GW1") + cF2_CDTPDC + cEmisDc + aArray[2] + aArray[1] ) )
	If !GW1->( Eof() ) .And. GW1->GW1_FILIAL == xFilial("GW1");
						 .And. AllTrim(GW1->GW1_CDTPDC) == AllTrim(cF2_CDTPDC);
						 .And. AllTrim(GW1->GW1_EMISDC) == AllTrim(cEmisDc);
						 .And. AllTrim(GW1->GW1_SERDC) == AllTrim(aArray[2]);
						 .And. AllTrim(GW1->GW1_NRDC) == AllTrim(aArray[1])
		
		dbSelectArea("GWU")
		GWU->( dbSetOrder(1) )
		If GWU->( dbSeek(xFilial("GWU") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC ) )
	  		RecLock("GWU",.F.)
		  	GWU->GWU_CDTRP := cTransp 
	 		MsUnlock()		
		EndIf		
	EndIf
Return

/*/                
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³A512Disp  ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 14.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Display do Campo                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A512Disp(cCampo)

Local aArea	:= GetArea()
Local cCpo	:= ReadVar()

Do Case
	Case cCpo == "M->F2_TRANSP"
		cCampo := Posicione("SA4",1,xFilial("SA4")+M->F2_TRANSP,"A4_NOME")
		oTransp:Refresh()
	Case cCpo == "M->F2_VEICUL1"
		cCampo	:= Posicione("DA3",1,xFilial("DA3")+M->F2_VEICUL1,"DA3_DESC")
		oVeicul1:Refresh()	
	Case cCpo == "M->F2_VEICUL2"
		cCampo	:= Posicione("DA3",1,xFilial("DA3")+M->F2_VEICUL2,"DA3_DESC")
		oVeicul2:Refresh()	
	Otherwise
		cCampo	:= Posicione("DA3",1,xFilial("DA3")+M->F2_VEICUL3,"DA3_DESC")
		oVeicul3:Refresh()	
EndCase

RestArea(aArea)

Return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Marco Bianchi         ³ Data ³12/05/2008³±±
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
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados         ³±±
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

Private aRotina	:= {	{ STR0001 ,"AxPesqui"  , 0 , 1,0,.F.},;	//"Pesquisar"
						{ STR0002 ,"AxVisual"  , 0 , 2,0,NIL},;	//"Visualizar"
						{ STR0003 ,"A512Manut" , 0 , 4,0,NIL} }	//"Manutencao"



If ExistBlock("MA512MNU")
	ExecBlock("MA512MNU",.F.,.F.)
EndIf

Return(aRotina)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AjustaHlp ³ Autor ³Leandro Paulino        ³ Data ³01.12.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Ajusta Helps 								          ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AjustaHlp()	               	                         ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                         ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function AjustaHlp()  

Local aHlpPor := {}
Local aHlpSpa := {}
Local aHlpEng := {}

Aadd (aHlpPor,"Não é possível alterar a transportadora," )
Aadd (aHlpPor,"pois a Integracao: OMS X GFE está ")
Aadd (aHlpPor,"ativa e a carga não foi montada no OMS")

Aadd (aHlpSpa,"No se puede cambiar de portador," )
Aadd (aHlpSpa,"porque la integración: OMS X GFE, esta")
Aadd (aHlpSpa,"activa y la carga no se ha montado en la OMS")

Aadd (aHlpEng,"You can not change the carrier, because ")
Aadd (aHlpEng,"OMS X GFE, is active and the load was not mounted on the OMS.")
Aadd (aHlpEng,"not mounted on the OMS.")

PutHelp("PMATA51201",aHlpPor,aHlpEng,aHlpSpa,.F.)                                                              

Return