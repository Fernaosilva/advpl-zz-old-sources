#INCLUDE "SM3M040.ch"  
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM3M040  ³ Autor ³ Marcelo               ³ Data ³ 01-02-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutecao das Movimentacoes Internas             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM3M040()

PRIVATE aRotina := menudef()

Private cFilSD3  := xFilial("SD3")
Private cFilSD4  := xFilial("SD4")
Private nOpcao   := 0
Private aCols    := {}
Private aHeader  := {}
Private N		   := 1
Private aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
Private aColsSDE := {}

mBrowse("SD3",STR0005,aRotina) //"Movimentacoes Internas"
return                                      

Static Function menudef()
Local aRotina    := {}

Aadd(aRotina,{STR0001	,"AxPesqui"  	    , 1})  //"Pesquisar"
Aadd(aRotina,{STR0002	,"M3M040Vis"	    , 2})  //"Visualizar"
Aadd(aRotina,{STR0003	,"M3M040Inc"	    , 3})  //"Incluir"
Aadd(aRotina,{STR0052	,"M3M040Alt"	    , 4})  //"Alterar"
Aadd(aRotina,{STR0004	,"M3M040Est"	    , 5})  //"Estornar"
Aadd(aRotina,{STR0023	,"M3M040Enc"	    , 6})	 //"Encerrar"
Aadd(aRotina,{STR0047	,"M3M040CTR" 	    , 7}) 	 //"Rateio"
						
return aRotina
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M3M040Incl³ Autor ³ Marcelo Pimentel  	³ Data ³ 15/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para inclusao de Movimentos Internos 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M3M040Incl(ExpC1,ExpN1,ExpN2)								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo									  ³±±
±±³			 ³ ExpN1 = Numero do registro 								  ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SM3M040   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M3M040Inc(cAlias,nReg,nOpc)
Local aArea	   := GetArea()
Local aButtons   := {}

aCols    := {}
aHeader  := {}
N		  := 1
aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
aColsSDE := {}

nOpcao := nOpc

dbSelectArea( cAlias )

Aadd(aButtons, {"CARGA", {||M3M040Rat(.F.,nOpc)} ,STR0047,STR0047}) //"Incluir rateio por item" ## "Rateio", "Rateio"

AxInclui(cAlias,STR0005,,,,"M040TudoOK()","M3M040Grv(,nOpcao)",aButtons)		//"Movimentacoes Internas"

RestArea(aArea)
Return(.T.)

/*/{Protheus.doc} M3M040Alt
Alteração do Movimentações Internas

@author Bruno Akyo Kubagawa
@since 24/07/2013
/*/
Function M3M040Alt(cAlias,nReg,nOpc)
Local aArea      := GetArea()
Local aCampos    := {}
nOpcao := nOpc

dbSelectArea( cAlias )
//verificar se movimentacao se é oriundo de inventario ou transferencia
If SD3->D3_CODTM == "499" .Or. SD3->D3_CODTM == "999"
	Help(2,"ALTERACAO",STR0053) // "Não será possível realizar a alteração desse lancamento pois pertencente a movimentações do sistema." 
	Return
EndIf

aAdd(aCampos,"D3_OBSTXT")
aAdd(aCampos,"D3_OBSERV") 

AxAltera(cAlias,nReg,4,,aCampos,,"M3M040Grv(,nOpcao)")		//"Movimentacoes Internas"

RestArea(aArea)
Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M3M040Est ³ Autor ³ Marcelo Pimentel  	³ Data ³ 15/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para Estorno dos Movimento Internos 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M3M040Est(ExpC1,ExpN1,ExpN2)								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo									  ³±±
±±³			 ³ ExpN1 = Numero do registro 								  ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SM3M040   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M3M040Est(cAlias,nReg,nOpc)

Local oDlg
Local oMsmget
Local oApp		:= GetAppDefault()
Local nOpcA		:= 0
Local nRecSD3   := 0
Local nD4QUANT  := 0
Local nOrdSD3
Local oDados    := SmREstContent()
Local lREstCall := !Empty(oDados)
Local oWnd		:= If(lREstCall, Nil, GetMainWnd())
Local aSize		:= If(lREstCall, Nil,MsAdvSize(,.T.))
Local aRegSD3  
Local nx		:= 0
Local bCampo 	:= {|n| FieldName(n) }
Local cSinal	:= ''
Local cSinalAnt:= ''
Local cCodTm	:= ''
Local cSeqPai
Local cNumOp
Local aRegSD4 := {}
Local aAreaSD4 := {}
Local nCntFor  := 0
Local cOpOrig  := ""
Local lRatElim := .F.
Local oTLogger := SmGetTblogger("database")
Local aSnapShot

aCols      := {}
aHeader    := {}
N		    := 1
aHeadSDE   := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
aColsSDE   := {}

dbSelectArea( "SD3" )
If SD3->D3_ESTORNO == "1" .Or. SD3->D3_CF == "499" .Or. SD3->D3_CF == "999"
	Help(2,"A240ESTORN",STR0008,STR0009) //"Esta movimentação já foi estornada."###"Mude de registro se quiser efetuar o estorno."
	Return .f.
EndIf

//verificar se movimentacao a estornar não e transferencia
If SD3->D3_CF =="RE4" .Or. SD3->D3_CF == "DE4"
	Help(2,"A240TRANSF",STR0019,STR0020) //"Movimentações de transferencia devem ser estornadas na propria tela."###"Vá até a rotina de Transferencia e faça o estorno."
	Return .F.
EndIf

//Checkar Data de Movimentacao
If ! ValDataEst("SD3", SD3->D3_EMISSAO, SD3->D3_OP)
	Return .F.
EndIf
         
// Verifica OP esta encerrada e se o movimento interno é o que gerou o encerramento.
dbSelectArea("SC2")
dbSetOrder(1)

If dbSeek(xFilial("SC2")+SD3->D3_OP)
	If !Empty(SC2->C2_DATRF) .and. SD3->D3_PARCTOT == "1"
		Help(2,"A240ESTORN",STR0027,STR0028) //"Movimento nao gerou encerramento da OP"###"Estorne o movimento que gerou o encerramento da OP."
		Return .F.
	EndIf
EndIf

cOpOrig := Substr(SD3->D3_OP,1,8) + AllTrim( StrZero(Val(Substr(SD3->D3_OP,9,3)) - 1,3) )
If SF5->( MsSeek(xFilial("SF5") + SD3->D3_CODTM ) ) .And. SF5->F5_TIPO == "1"

	If Val(Substr(SD3->D3_OP,9,3)) > 1 .And. SC2->( MsSeek(xFilial("SC2")+cOpOrig) ) .And. SC2->C2_QUJE > 0
		Help(2,"A240OPORIG",STR0039,STR0040) //"A Op original ja possui quantidade apontadas."#"Estorne antes o movimento da Op original."
		Return .F.
	EndIf         

EndIf
       
If SD3->D3_CODTM == "999" .AND. !Empty(SD3->D3_OP)
 	Help(2,STR0005,STR0048,STR0049) //"Movimentacoes Internas"#"Não será possível realizar o estorno desse lancamento pois pertencente a um apontamento de produção."#"Realize a Exclusão do Apontamento."
	Return .F.
EndIf         

nOpcA:=1

IF !lRestCall
	DEFINE MSDIALOG oDlg TITLE STR0005 From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL //"Movimentacoes Internas"
	
	oDlg:lMaximized := .F.	
	
	oMsmget := Msmget():New(,,(oDlg:nClientHeight - 4)/2,,cAlias,nOpc)

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca := 2,oDlg:End()},{|| nOpca := 1,oDlg:End()})
else
	RegToMemory('SD3',.f.,.f.)
	nOpcA:=2
endif

IF nOpcA == 2
	
	Begin Transaction
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria o registro de estorno com mesmos dados do original      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSnapShot := SmTabSnapShot("SD3")
		RecLock("SD3",.F.)
		SD3->D3_ESTORNO     := "1" //"Sim"
		cSeqPai             := SD3->D3_NUMSEQ
		cNumOp              := SD3->D3_OP
		MsUnlock()
		oTLogger:Update("SD3", aSnapShot)
		
		RecLock("SD3",.T.)
		For nx := 1 TO FCount()
			FieldPut(nx,M->&(EVAL(bCampo,nx)))
			SD3->D3_FILIAL := xFilial("SD3")
		Next nx

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava o Flag de estorno                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SD3->D3_ESTORNO		:= "1" //"Sim"
		cCodTm					:= SD3->D3_CODTM

		If SD3->D3_CODTM <= "500"
			If SD3->D3_VALOR == "1"
				SD3->D3_CF		:= "RE6"
			Else
				SD3->D3_CF		:= "RE0"			
			EndIf
			SD3->D3_CODTM	:= "999"
			cSinal			:= "-"
		Else
			SD3->D3_CF		:= "DE0"
			SD3->D3_CODTM	:= "499"
			cSinal			:= "+"
		EndIf
		
		cSinalAnt := cSinal
		
		If SF5->(dbSeek(xFilial("SF5")+cCodTm))

			If SF5->F5_TIPO == "1"	//Producao
			   
			   	// se Producao estorno altera D3_CF para "ER0"
			   	If SD3->D3_CF == "RE0"
			   		aSnapShot := SmTabSnapShot("SD3")
			   		SD3->D3_CF		:= "ER0"
			   		oTLogger:Update("SD3", aSnapShot)
				EndIf
			   
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza a quantidade da OP                                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SC2")
				dbSetOrder(1)
				If MsSeek(xFilial("SC2")+SD3->D3_OP)

					aSnapShot := SmTabSnapShot("SC2")
					RecLock("SC2",.F.)
					SC2->C2_QUJE	:= SC2->C2_QUJE - SD3->D3_QUANT
					SC2->C2_DATRF	:= Ctod("  /  /  ")
					MsUnlock()
					oTLogger:Update("SC2", aSnapShot)
					If SmUseLote(SD3->D3_CODPROD) $ "L/F" .And. SB1->( MsSeek(xFilial("SB1") + SD3->D3_CODPROD ) ) .And. SB1->B1_TIPO == '4'

						SMAvalOP(SD3->D3_CODPROD,SD3->D3_LOCAL, SD3->D3_QUANT ,"S",1,SD3->D3_LOTE,SD3->D3_DTVALID,SD3->D3_DTFABRI)
						SMAvalOP(SD3->D3_CODPROD,SD3->D3_LOCAL, SD3->D3_QUANT ,"S",2,SD3->D3_LOTE,SD3->D3_DTVALID,SD3->D3_DTFABRI)

						cOpOrig := SC2->C2_NUM + SC2->C2_ITEM + StrZero( ( Val(SC2->C2_SEQUEN) - 1 ), Len(SC2->C2_SEQUEN ))
						aAreaSD4:= SD4->( GetArea() )
						SD4->( DbSetOrder(2) )
						If SD4->( MsSeek(xFilial("SD4") + cOpOrig + SD3->D3_CODPROD + SD3->D3_LOCAL + SD3->D3_LOTE ) )
						   	//carga no array com campos
						   	aRegSD4 := {}
						   	For nCntFor := 1 TO SD4->( FCount() )
						   		aAdd( aRegSD4, SD4->( FieldGet(nCntFor) ) )
							Next nCntFor
							If SD4->D4_QUANT - SD3->D3_QUANT == 0 //foi encerramento total
								Reclock("SD4",.F.)
								SD4->( DbDelete() )
								SD4->( MsUnLock() )
								oTLogger:Delete("SD4")
							Else
								aSnapShot := SmTabSnapShot("SD4")
								Reclock("SD4",.F.)
								SD4->D4_QUANT -= SD3->D3_QUANT
								SD4->( MsUnLock() )
								oTLogger:Update("SD4", aSnapShot)
							EndIf
							If SD4->( MsSeek(xFilial("SD4") + cOpOrig + SD3->D3_CODPROD + SD3->D3_LOCAL + SC2->C2_LOTE ) ) 
								aSnapShot := SmTabSnapShot("SD4")
								Reclock("SD4",.F.)
								SD4->D4_QUANT += SD3->D3_QUANT
								SD4->( MsUnLock() )
								oTLogger:Update("SD4", aSnapShot)
							Else
								
								RecLock("SD4",.T.)
								For nCntFor := 1 TO FCount()
									FieldPut( nCntFor, aRegSD4[nCntFor] )
								Next nCntFor
			
								SD4->D4_LOTE    := SC2->C2_LOTE
								SD4->D4_DTFABRI := SC2->C2_DTFABRI
								SD4->D4_DTVALID := SC2->C2_DTVALID
								SD4->D4_QUANT   := SD3->D3_QUANT
								SD4->D4_QTDEORI := SC2->C2_QUANT
								SD4->( MsUnlock() )
								oTLogger:Insert("SD4")
							EndIf
						EndIf
		
					EndIf
					
					If SD3->D3_PARCTOT == "2"
						SMAvalOP(SD3->D3_CODPROD,SD3->D3_LOCAL,(SC2->C2_QUANT - SC2->C2_QUJE),"E",1,SC2->C2_LOTE,SC2->C2_DTVALID,SC2->C2_DTVALID,SC2->C2_DTFABRI)
					Else
						SMAvalOP(SD3->D3_CODPROD,SD3->D3_LOCAL,SD3->D3_QUANT,"E",1,SC2->C2_LOTE,SC2->C2_DTVALID,SC2->C2_DTVALID,SC2->C2_DTFABRI)
					EndIf
	
				EndIf
				
				//estorna  automaticamente os insumos da OP
				If ! Empty(SD3->D3_OP) .And. Empty(SD3->D3_IDENT)

					nRecSD3  := SD3->(Recno())
					nOrdSD3  := SD3->(IndexOrd())
		
					dbSelectArea("SD3")
					dbSetOrder(3)
					
					dbSeek(xFilial("SD3")+cNumOp)
			
					While ! Eof() .And. SD3->D3_Filial == cFilSD3 .And. SD3->D3_OP == cNumOp

					   If SD3->(Recno()) != nRecSD3 .And. ;
					   	SD3->D3_IDENT == cSeqPai .And. ;
					   	SD3->D3_ESTORNO != "1" 
					   	
					   	//carga no array com campos
					   	aRegSD3 := {}
					   	For nx := 1 TO FCount()
					   		aAdd( aRegSD3, FieldGet(nx) )
								nSd3Ori := SD3->(Recno())
							Next nx

							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Cria o registro de estorno com mesmos dados do original      ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							
							aSnapShot := SmTabSnapShot("SD3")
							RecLock("SD3",.F.)
							SD3->D3_ESTORNO		:= "1" //"Sim"
							MsUnlock()
							oTLogger:Update("SD3", aSnapShot)

							RecLock("SD3",.T.)
							For nx := 1 TO FCount()
								FieldPut( nx, aRegSD3[nx] )
							Next nx
							SD3->D3_FILIAL := xFilial("SD3")
		
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Grava o Flag de estorno                    ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							SD3->D3_ESTORNO		:= "1" //"Sim"
							cCodTm 					:= SD3->D3_CODTM
							
							If SD3->D3_CODTM <= "500"

								If SD3->D3_VALOR == "1"
									SD3->D3_CF	:= "RE6"
								Else
									SD3->D3_CF	:= "RE1"			
								EndIf
								SD3->D3_CODTM	:= "999"
								cSinal			:= "-"
							Else
								SD3->D3_CF		:= "DE1"
								SD3->D3_CODTM	:= "499"
								cSinal			:= "+"
							EndIf
							//atualiza saldo atual
							//AtuSB2(SD3->D3_CODPROD,SD3->D3_LOCAL,SD3->D3_QUANT,cSinal,SD3->D3_LOTE,SD3->D3_DTVALID,SD3->D3_DTFABRI)
							SD3->(SmAtuEst(D3_CODPROD, D3_LOCAL, D3_LOTE, D3_DTVALID, D3_DTFABRI, D3_EMISSAO, D3_NUMSEQ, IIF(cSinal == "+", D3_QUANT, -D3_QUANT)))
							MsUnlock()
							oTLogger:Insert("SD3")
							
							If cCodTm  > "500"
							   //retorna empenho
								dbSelectArea("SB1")
								dbSetOrder(1)
								dbSeek(xFilial("SB1")+SD3->D3_CODPROD)
								
								dbSelectArea("SD4")
								dbSetOrder(2)
								
								If dbSeek(xFilial("SD4")+SD3->D3_OP)
									
									While !Eof() .And. SD4->D4_Filial == cFilSD4 .And. SD4->D4_OP == SD3->D3_OP
									
										If SD4->D4_CODPROD == SD3->D3_CODPROD .And. ;
											SD4->D4_TRT == SD3->D3_TRT .And. SD4->D4_LOTE == SD3->D3_LOTE .And. SD4->D4_LOCAL == SD3->D3_LOCAL
											aSnapShot := SmTabSnapShot("SD4")
											RecLock("SD4",.F.)
											SD4->D4_QUANT	+= SD3->D3_QUANT
											MsUnlock()
											oTLogger:Update("SD4", aSnapShot)
											
											nD4QUANT := SD3->D3_QUANT + SD4->D4_QSUSP
											
											//Função inserida por Daniel Matos em 05/03/09
											//Quando existir a quantidade suspenda o saldo deve ser atualizado
											M3040Susp(.F.)
											//atualiza saldo de OP
											SMAvalOP(SD3->D3_CODPROD,SD3->D3_LOCAL,nD4QUANT,"S",1,SD3->D3_LOTE,SD3->D3_DTVALID,SD3->D3_DTFABRI)
											//Elimina os rateios
											M3M040Gra(nOpc)
											lRatElim := .T.
										ElseIf	SD4->D4_CODPROD == SD3->D3_CODPROD .And. ;
												((SD4->D4_QSUSP > 0 .And. SD4->D4_QSUSP == SD4->D4_QTDEORI) .or. (SB1->B1_TIPO == '4' .And. Empty(SD4->D4_LOTE)) )
										
											nD4QUANT := SD4->D4_QSUSP
											
											//Função inserida por Daniel Matos em 05/03/09
											//Quando existir a quantidade suspenda o saldo deve ser atualizado
											M3040Susp(.F.)
											//atualiza saldo de OP
											SMAvalOP(SD3->D3_CODPROD,SD4->D4_LOCAL,nD4QUANT,"S",1,SD4->D4_LOTE,SD4->D4_DTVALID,SD4->D4_DTFABRI)
											//Elimina os rateios
											M3M040Gra(nOpc)
											lRatElim := .T.
				                  	EndIf
									
									   dbSelectArea("SD4")
									   dbSkip()
									
									EndDo
									
				            	EndIf
				            
				         		dbSelectArea("SD4")
				            	dbSetOrder(1)
				            	
							EndIf   
							
							//apos appendar volta para registro que estava posicionado
							dbSelectArea("SD3")
							dbGoto(nSd3Ori)
					   EndIf
					   dbSelectArea("SD3")
					   dbSkip()
				   End
				EndIf
				dbSelectArea("SD3")
				dbSetOrder(nOrdSD3)
				SD3->(dBGoto(nRecSD3))
				cSinal := cSinalAnt
			Else
				If SF5->F5_ATUEMP == "1" .And. !Empty(SD3->D3_OP)
					nQtdeSD4 := SD3->D3_QUANT
					dbSelectArea("SD4")
					dbSetOrder(1)
					If dbSeek(xFilial("SD4")+SD3->D3_CODPROD+SD3->D3_OP+SD3->D3_TRT)
					   If SD4->D4_QUANT + nQtdeSD4 > SD4->D4_QTDEORI
					   	nQtdeSD4 := Min(nQtdeSD4, SD4->D4_QTDEORI-SD4->D4_QUANT)
					   EndIf
					   	aSnapShot := SmTabSnapShot("SD4")
						RecLock("SD4",.F.)
						SD4->D4_QUANT	:= SD4->D4_QUANT + nQtdeSD4
						MsUnlock()
						oTLogger:Update("SD4", aSnapShot)
					EndIf
				EndIf

			EndIf
			
		Else
		
			If ! Empty(SD3->D3_OP) .And. cCodTm > "500"
			   dbSelectArea("SD4")
				dbSetOrder(2)
				If dbSeek(xFilial("SD4")+SD3->D3_OP)
					
					While !Eof() .And. SD4->D4_Filial == cFilSD4 .And. SD4->D4_OP == SD3->D3_OP
					
						If SD4->D4_CODPROD == SD3->D3_CODPROD .And. ; 
							SD4->D4_TRT == SD3->D3_TRT .And. SD4->D4_LOTE == SD3->D3_LOTE .And. SD4->D4_LOCAL == SD3->D3_LOCAL
							aSnapShot := SmTabSnapShot("SD4")
							RecLock("SD4",.F.)
							SD4->D4_QUANT	+= SD3->D3_QUANT
							MsUnlock()
							oTLogger:Update("SD4", aSnapShot)
							nD4QUANT := SD4->D4_QUANT
    				    EndIf
					
					   dbSelectArea("SD4")
					   dbSkip()
					
					End
					SMAvalOP(SD3->D3_CODPROD,SD3->D3_LOCAL,SD3->D3_QUANT,"S",1,SD3->D3_LOTE,SD3->D3_DTVALID,SD3->D3_DTFABRI)
					//Elimina os rateios
					M3M040Gra(nOpc)
					lRatElim := .T.
           	EndIf
           	dbSetOrder(1)
			EndIf
			
	   EndIf

		//AtuSB2(SD3->D3_CODPROD,SD3->D3_LOCAL,SD3->D3_QUANT,cSinal,SD3->D3_LOTE,SD3->D3_DTVALID,SD3->D3_DTFABRI)
		SD3->(SmAtuEst(D3_CODPROD, D3_LOCAL, D3_LOTE, D3_DTVALID, D3_DTFABRI, D3_EMISSAO, D3_NUMSEQ, IIF(cSinal == "+", D3_QUANT, -D3_QUANT)))
		MsUnlock()
		oTLogger:Insert("SD3")
		If !lRatElim
			//Elimina os rateios
			M3M040Gra(nOpc)
		EndIf
		
	End Transaction

EndIf

IF lRestCall
	SmRestREsponse( ' { "result": "Op Estornada com sucesso." } ' )
ENDIF

Return(.T.)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M040AvalQt³ Rev.  ³Marcelo Pimentel       ³ Data ³ 27/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica a qtd a ser movimentada ou produzida              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M040AvalQt(ExpN1,ExpC1)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Quantidade de acordo com o conteudo do campo B1_TIPODEC    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Quantidade Original                                ³±±
±±³          ³ ExpC1 = Produto a ter a qtd calculada                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Smallerp                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M040AvalQt(nQuant,cProduto)
Local aAreaSB1	:={}
Local lOK		:=.T.
Local lSeek		:=.F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso necessario posiciona produto               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SB1->B1_CODPROD != cProduto
	aAreaSB1:=SB1->(GetArea())
	lSeek:=.T.
	lOk:=SB1->(dbSeek(xFilial("SB1")+cProduto))
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica o tipo de baixa do material de acordo  ³
//³com o campo B1_TIPODEC                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOk .And. (SB1->B1_TIPODEC == "2")
	nQuant := Round( nQuant,0 )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Volta status original no arquivo SB1            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lSeek
	RestArea(aAreaSB1)
EndIf
Return nQuant

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³VldOP     ³ Autor ³ Marcelo Pimentel       ³ Data ³05/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a validacao da Ordem de Producao                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VldOP(cOP)

Local lRet		:= .T.

Local aArea	:= GetArea()
Local aAreaSC2	:= SC2->(GetArea())
Local aAreaSF5	:= SF5->(GetArea())

Local nSaldo	:= 0

dbSelectArea("SF5")
dbSetOrder(1)
If dbSeek(xFilial("SF5")+M->D3_CODTM) .And. SF5->F5_TIPO == "1"	//Producao
	dbSelectArea("SC2")
	dbSetOrder(1)
	If SC2->C2_LAPRV != "N"
		If dbSeek(xFilial("SC2")+cOP)
			If SC2->C2_CODPROD <> M->D3_CODPROD
				Help(2,"NOPROD",STR0010,STR0011) //"O produto informado não está relacionado a Ordem de Produção."###"Informe outro produto ou outra Ordem de Produção relacionada ao produto."
				lRet := .F.
			EndIf
			If lRet
				nSaldo :=    SMSC2SLD()
				If nSaldo == 0
					Help(2,"NOSALDO",STR0012,STR0013) //"A Ordem de Produção informada não tem saldo suficiente."###"Informe outra Ordem de Produção."
					lRet := .F.
				EndIf
			EndIf
			If lRet .And. !Empty(SC2->C2_TEC) 
				M->D3_CODTEC := SC2->C2_TEC
				M->D3_NOMTEC := Posicione("AA1",1,SC2->C2_TEC,"AA1_NOMTEC")
			EndIf
		EndIf
	Else
		lRet := .F.
		Help(2,"Bloqueada",STR0050,STR0051)
	EndIf
EndIf

RestArea(aAreaSC2)
RestArea(aAreaSF5)
RestArea(aArea)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³VldProdOP ³ Autor ³ Marcelo Pimentel       ³ Data ³05/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a validacao do Produto com a Ordem de Producao      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VldProdOP(cProd)
Local lRet := .T.
Local aArea	:= GetArea()
Local aAreaSC2	:= SC2->(GetArea())
Local aAreaSF5	:= SF5->(GetArea())

If !Empty(M->D3_OP)
	dbSelectArea("SF5")
	dbSetOrder(1)
	If dbSeek(xFilial("SF5")+M->D3_CODTM) .And. SF5->F5_TIPO == "1"	//Producao
		dbSelectArea("SC2")
		dbSetOrder(1)
		If dbSeek(xFilial("SC2")+M->D3_OP)
			If SC2->C2_CODPROD <> cProd
				Help(2,"NOPROD",STR0010,STR0016) //"O produto informado não está relacionado a Ordem de Produção."###"Informe o produto corretamente."
				lRet := .T.
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aAreaSC2)
RestArea(aAreaSF5)
RestArea(aArea)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M040TudoOk³ Autor ³ Rodrigo de A. Sartorio ³ Data ³22/08/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a Enchoice em relacao as datas de inicio previsto   ³±±
±±³          ³ e entrega prevista com prazo de entrega.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M040TudoOk()
local aArea
Local aAreaAtual
Local aAreaSD4x
Local nSaldo := 0
Local lQuant
Local lRet		:= .T.  
Local aEstru   := {}
Local nQuant   := 0
Local nPesq    := 0
Local nCount   := 0
Local nSalEst  := 0
Local aProd    := {}
Local aAreaSF5	:= SF5->(GetArea())
Local aAreaSD4	:= SD4->(GetArea())
Local aAreaSB2	:= SB2->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local aAreaSC2	:= SC2->(GetArea())
Local cRatObr   := Upper(GetMV("MV_RATOBR"))
Local lRatObr   := Substr(cRatObr,AT("MOVINT=",cRatObr)+7,1) == "1"

Pergunte("M3M060",.F.)//carrega os perguntes da OP para função M060Estru não retornar erro
lRet := M3M040Qtd()

If lRet .And. ValDataEst("SD3",M->D3_EMISSAO,M->D3_OP)
	If M->D3_CODTM <= "500"          
		SF5->(dbSetOrder(1))//Filial+Codigo do tipo de movimento
		If SF5->(dbSeek(xFilial("SF5")+M->D3_CODTM))
			If SF5->F5_TIPO == "1"
				If Empty(M->D3_OP)
					Help(2,"M040NAOGR",STR0017,STR0018) //"O número da OP está em branco e este campo é obrigatório nas produções."###"Digite o número da OP."
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf
Else
	lRet := .F.
EndIf	
SF5->(dbSetOrder(1))//Filial+Codigo do tipo de movimento
If lRet .And. GetMv("Mv_EstNeg") == "2" .And. SF5->(dbSeek(xFilial("SF5")+M->D3_CodTm))
	If SF5->F5_Tipo == "1" .And. SF5->F5_AtuEmp == "1"
		SD4->(dbSetOrder(2))
		SD4->(dbSeek(xFilial("SD4")+M->D3_Op))
	    aArea:=getArea()  
		SB1->(dbSetOrder(1))	    
		While SD4->( !EoF() .And. SD4->D4_Filial == xFilial("SD4") .And. ;
								  SD4->D4_Op == M->D3_Op)								  
				SB2->(dbSetOrder(1))//Filial+Produto+Armazem+Lote
				SB2->(dbSeek(xFilial("SB2")+SD4->D4_CodProd+SD4->D4_Local+SD4->D4_LOTE))
				SB1->(dbSeek(xFilial("SB1")+SD4->D4_CodProd))
                If 	SD4->D4_QUANT > SB2->B2_QAtu .and. (val(SB1->B1_TIPO)!=4) .And. M->D3_PARCTOT == "2" // se for saída de produtos e não for intermediário...
                	Help(2,"ESTNEG",STR0021+"PRODUTO:"+Trim(SD4->D4_CodProd),STR0022)
                	lRet := .F.                      
                	Exit	
                EndIf
			SD4->(dbSkip())
		EndDo
		restArea(aArea)
	ElseIf SF5->(dbSeek(xFilial("SF5")+M->D3_CodTm)) .And. SF5->F5_Tipo $ "2|3" 
		
		SB2->(dbSetOrder(1))//Filial+Produto+Armazem+Lote
		SB2->(dbSeek(xFilial("SB2")+M->D3_CodProd+M->D3_Local+M->D3_Lote))
		
		If M->D3_Quant > SB2->B2_QAtu  .and. (val(M->D3_CODTM) > 500) // se for saída de produtos ou ordem de produção
        	Help(2,"ESTNEG",STR0021+"PRODUTO:"+Trim(M->D3_CodProd),STR0022)
         	lRet := .F.
		EndIf
                		
	EndIf
EndIf        

If lRet
	dbSelectArea("SC2")
	dbSetOrder(1)
	
	If lRet
		dbSeek(xFilial("SC2")+M->D3_OP)
		If SC2->(!Eof()) .And. AllTrim(SC2->C2_LOTE) <> AllTrim(M->D3_LOTE) .And. SC2->C2_CODPROD == M->D3_CODPROD .And. 	( SB1->(MsSeek(xFilial("SB1")+ M->D3_CODPROD )) .And. SB1->B1_TIPO <> '4' )
			Help(2,"CTRLLOTE",STR0036,STR0037+M->D3_LOTE+CHR(13)+CHR(10)+;
				STR0038+SC2->C2_LOTE) //#"O lote escolhido no apontamento é diferente do lote da OP!" #"Lote Apontamento: " # "Lote OP: "
			lRet := .F.
		EndIf
	EndIf
EndIf
If lRet .And. SF5->(MsSeek(xFilial("SF5")+M->D3_CodTm)) .And. SF5->F5_Tipo == "1" .And. SF5->F5_AtuEmp == "1"
	aEstru := M060Estru(M->D3_CODPROD,M->D3_QUANT,M->D3_EMISSAO)
	dbSelectArea("SD4")
	dbSetOrder(2)
	dbSeek(xFilial("SD4")+M->D3_OP)
	While SD4->( !EoF() .And. SD4->D4_Filial == xFilial("SD4") .And.  SD4->D4_OP == M->D3_OP)
		nPesq   := ASCAN(aProd,{|x| x[1] == SD4->D4_CODPROD })
		If SmUseLote(SD4->D4_CODPROD) $ "L/F"  .And. Empty(SD4->D4_LOTE)
			nSalEst	:= 0
		Else
			nSalEst := SmSldLot(xFilial("SB2"),SD4->D4_CODPROD, SD4->D4_LOCAL , SD4->D4_LOTE )
		EndIf
		If nPesq > 0
			aProd[nPesq,2] += nSalEst
		Else
			Aadd(aProd, { SD4->D4_CODPROD, nSalEst } )
		EndIf
		SD4->(dbSkip())
	EndDo
	For nCount := 1 To Len(aProd)
		nSaldo := 0
		nPos   :=  ASCAN(aEstru,{|x| x[1] == aProd[nCount,1] })

		If nPos > 0
			nQuant := aEstru[ nPos ,2 ]
			
			If nQuant > aProd[nCount,2] .And. ( SmUseLote(aProd[nCount,1]) $ "L/F" .Or. GetMv("MV_ESTNEG") == "2" )
				lQuant := .F.
				If VALTYPE(M->D3_OP) == 'C' .AND. !EMPTY(M->D3_OP)
					aAreaAtual := GetArea()
					aAreaSD4x := SD4->(GetArea())
					
					DbSelectArea("SD4")
					DbSetOrder(1)//D4_FILIAL+D4_CODPROD+D4_OP+D4_TRT
					DbGoTop()
					
					DBSeek(xFilial("SD4") + aProd[nCount,1] + M->D3_OP + "   ")
					While(xFilial("SD4") == SD4->D4_FILIAL .AND. aProd[nCount,1] == SD4->D4_CODPROD .AND.;
								M->D3_OP == SD4->D4_OP)
						nSaldo += SD4->D4_QUANT
						DbSkip()
					End
					
					If nSaldo <= aProd[nCount,2] .AND. nSaldo > 0
						lQuant := .T.
					EndIf 
					
					RestArea(aAreaSD4x)
					RestArea(aAreaAtual)
				EndIf
				
				If !lQuant
					Help(2,STR0029,STR0030,STR0031+aProd[nCount,1] + " - "  +Str(aProd[nCount,2])+Chr(10)+Chr(13)+; //"LOTENEG"###"Saldo em estoque menor que o saldo solicitado."###"Saldo em estoque para o produto: "
					STR0032+ Str(nQuant)) //"Quantidade solicitada: "
	
					lRet := .F.
					Exit
				EndIf
			EndIf
		EndIf
	Next nCount
EndIf   

If lRet .And. SmUseLote(M->D3_CODPROD) $ "L/F" 
	If Empty(M->D3_LOTE) .Or. Empty(M->D3_DTVALID) .Or. Empty(M->D3_DTFABRI)
		Help(2,"CTRL_LOTE",STR0054,STR0055) //"Este produto possui controle de lote ou FIFO."###"A data de fabricação, data de validade e código do lote devem ser preenchidos."
		lRet := .F.
	Endif

	If lRet .And. M->D3_CODTM >= "500" .And. M->D3_QUANT > 0
		If !SmLoteNeg(M->D3_CODPROD, M->D3_LOCAL, M->D3_LOTE, M->D3_QUANT)
			lRet := .F.
		EndIf
	EndIf
ElseIf lRet .And. !(Empty(M->D3_LOTE) .And. Empty(M->D3_DTVALID) .And. Empty(M->D3_DTFABRI))
	Help(2,"CTRL_LOTE",STR0056,STR0057) //"Este produto não possui controle de lote ou FIFO."###"A data de fabricação, data de validade e código do lote não devem ser preenchidos."
	lRet := .F.
EndIf       

If lRet
	If M->D3_CODTM >= "500" .And. Empty(M->D3_OP)
		lRet := FValEstNe(M->D3_QUANT, M->D3_CODPROD, M->D3_LOCAL, M->D3_LOTE)
	EndIf
EndIf

If lRet .And. lRatObr
	If Empty(aColsSDE)
		SmHelp(2,"RATEIO", STR0058, STR0059)
		lRet := .F.
	EndIf
EndIf

If lRet .AND. isInCallStack("M060IncApt")
	dbSelectArea("SD4")
	dbSetOrder(2)
	dbSeek(xFilial("SD4")+M->D3_OP)
	While SD4->( !EoF() .And. SD4->D4_Filial == xFilial("SD4") .And.  SD4->D4_OP == M->D3_OP)
		If SmUseLote(SD4->D4_CODPROD) $ "L/F" .AND. Empty(SD4->D4_LOTE)
			lRet := .F.
			SMHelp(2,"CTRL_LOTE","O produto " + Alltrim(SD4->D4_CODPROD) + " possui controle de lote ou FIFO.";
								  , "Por favor, informe o LOTE deste produto na rotina de Ajuste de Empenhos.")
		EndIf
		DbSkip()
	End
EndIf

RestArea(aAreaSF5)
RestArea(aAreaSD4)
RestArea(aAreaSB2)
RestArea(aAreaSB1)
RestArea(aAreaSC2)

Return lRet                             

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M040ParTot³ Rev.  ³ Marcelo Pimentel      ³ Data ³ 11/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializa a variavel PARCTOT (Parcial/Total)              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M040ParTot()
Local aArea := GetArea()
M->D3_PARCTOT := "2"

If M->D3_CODTM <= "500"
	If SF5->(dbSeek(xFilial("SF5")+M->D3_CODTM))
		If SF5->F5_TIPO == "1"                //.And. SF5->F5_ATUEMP == "1"
			dbSelectArea("SC2")
			DbSetOrder(1)
			If dbSeek(xFilial("SC2")+Alltrim(M->D3_OP))
				M->D3_LOTE := SC2->C2_LOTE
				M->D3_DTVALID := SC2->C2_DTVALID
				M->D3_DTFABRI := SC2->C2_DTFABRI			
				M->D3_PARCTOT := "2"
				If QtdComp(M->D3_QUANT) < QtdComp(SC2->C2_QUANT - SC2->C2_QUJE - SC2->C2_PERDA)
					M->D3_PARCTOT := "1"
				EndIf
			EndIf
		EndIf
	EndIf
EndIf
RestArea(aArea)
Return(.T.)

//-----------------------------------------------------------------------
/*/{Protheus.doc} M3M040Grv
Gravação do Movimento Interno 

@since 27/05/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Function M3M040Grv(lEnc, nOpc)

Local cSinal		:= ''
Local cCodOP		:= ''
Local aArraySD4   := {}
Local nCount      := 0
Local nLastRec    := 0
Local cSeqPai     := ""
Local nQuant		:= 0
Local nQuantBxSD4	:= 0
Local nSalOP      := 0
Local dEmissao
Local lGeraDev		:=.F.
Local nBaixaBxSD4	:= 0
Local lProdTot		:=.T.
Local nIndice		:= 1
Local aEstru      := {}
Local cProduto    := ""
Local aAreaSD4    := {}
Local nCntFor     := 0
Local nPrC		  := 0
Local lGerPI     := .F.
Local oTLogger	:= SmGetTbLogger("database")
Local aSnapShot
Local aColsSDE := {}
Local lValOP      := GetMV("MV_VALOP")
Local aValProd    := {}
Local cNumSeq

Default lEnc      := .F.

Begin transaction

If nOpc == 3
 oTLogger:Insert("SD3")
EndIf

If nOpc == 4
	aSnapShot := SmTabSnapShot("SD3")
	Reclock("SD3",.F.)  
	SD3->D3_OBSTXT := M->D3_OBSTXT 
	SD3->D3_OBSERV := M->D3_OBSERV
	MsUnlock()
	oTLogger:Update("SD3", aSnapShot)
Else
	Pergunte("M3M060",.F.)//carrega os perguntes da OP para função M060Estru não retornar erro
	aEstru := M060Estru(SD3->D3_CODPROD,SD3->D3_QUANT,SD3->D3_EMISSAO)
	If SD3->D3_CODTM <= "500"
		If SF5->(dbSeek(xFilial("SF5")+SD3->D3_CODTM))
			If SF5->F5_TIPO == "1"                      // .And. SF5->F5_ATUEMP == "1"
				lProdTot := IIF(SD3->D3_PARCTOT == "2",.T.,.F.)
				
				If !lEnc
					aSnapShot := SmTabSnapShot("SD3")
					Reclock("SD3",.F.)  
					SD3->D3_CF 	:= "PR0"
					SD3->D3_NUMSEQ	:= ProxNum()
					MsUnlock()
					oTLogger:Update("SD3", aSnapShot)
				EndIF
				cSeqPai := SD3->D3_NUMSEQ
				nQtdeSD4 := SD3->D3_QUANT
				dEmissao := SD3->D3_EMISSAO
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza a quantidade no SB2                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lEnc
					//AtuSB2(SD3->D3_CODPROD,SD3->D3_LOCAL,SD3->D3_QUANT,"+",SD3->D3_LOTE,SD3->D3_DTVALID,SD3->D3_DTFABRI)
					SD3->(SmAtuEst(D3_CODPROD, D3_LOCAL, D3_LOTE, D3_DTVALID, D3_DTFABRI, D3_EMISSAO, D3_NUMSEQ, D3_QUANT))
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza a quantidade da OP                                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SC2")
				dbSetOrder(1)
				If dbSeek(xFilial("SC2")+SD3->D3_OP)
					aSnapShot := SmTabSnapShot("SC2")
					RecLock("SC2",.F.)
					If !lEnc
						nSalOP          := SC2->C2_QUANT-SC2->C2_QUJE
						SC2->C2_QUJE	:= SC2->C2_QUJE + SD3->D3_QUANT
					EndIf
					//Daniel Matos em 05/03/09 a variavel deve ser calculada tanto para apontamento parcial quanto para total
					nIndice			:= Min(1,(SD3->D3_QUANT  / SC2->C2_QUANT))
					If !lProdTot				
						SC2->C2_DATRF	:= Ctod("  /  /  ")
					Else
						SC2->C2_DATRF	:= SD3->D3_EMISSAO
					EndIf
					MsUnlock()
					oTLogger:Update("SC2", aSnapShot)
				EndIf                        		                  		
	   			
				SD4->( MsSeek(xFilial("SD4")+SD3->D3_OP) )
							
				If !lEnc
					SMAvalOP(SD3->D3_CODPROD,SD3->D3_LOCAL, If(nSalOP > SD3->D3_QUANT, SD3->D3_QUANT, nSalOP),"E",2,	SC2->C2_LOTE,SC2->C2_DTVALID,SC2->C2_DTFABRI)
				EndIf
				
				If lProdTot .And. SC2->C2_QUANT-SC2->C2_QUJE > 0 
					SMAvalOP(SD3->D3_CODPROD,SD3->D3_LOCAL, SC2->C2_QUANT-SC2->C2_QUJE ,"E",2,SC2->C2_LOTE,SC2->C2_DTVALID,SC2->C2_DTFABRI)
				EndIf
				If SF5->F5_ATUEMP == "1"
	
					If SmUseLote(SD3->D3_CODPROD) $ "L/F" .And. SB1->( MsSeek(xFilial("SB1") + SD3->D3_CODPROD ) ) .And. SB1->B1_TIPO == '4' .And. !lEnc
		
						SMAvalOP(SD3->D3_CODPROD,SD3->D3_LOCAL, SD3->D3_QUANT ,"S",2,SD3->D3_LOTE,SD3->D3_DTVALID,SD3->D3_DTFABRI)
						SMAvalOP(SD3->D3_CODPROD,SD3->D3_LOCAL, SD3->D3_QUANT ,"S",1,SD3->D3_LOTE,SD3->D3_DTVALID,SD3->D3_DTFABRI)
		
						cOpOrig := SC2->C2_NUM + SC2->C2_ITEM + StrZero( ( Val(SC2->C2_SEQUEN) - 1 ), Len(SC2->C2_SEQUEN ))
						aAreaSD4:= SD4->( GetArea() )
						SD4->( DbSetOrder(2) )
						If SD4->( MsSeek(xFilial("SD4") + cOpOrig + SD3->D3_CODPROD + SD3->D3_LOCAL + SC2->C2_LOTE ) )
		
					   	//carga no array com campos
					   	aRegSD4 := {}
					   	For nCntFor := 1 TO SD4->( FCount() )
					   		aAdd( aRegSD4, SD4->( FieldGet(nCntFor) ) )
							Next nCntFor
							
							aSnapShot := SmTabSnapShot("SD4")
							Reclock("SD4",.F.)
							If SD4->D4_QUANT - SD3->D3_QUANT == 0
								SD4->( DbDelete() )
							Else
								SD4->D4_QUANT -= SD3->D3_QUANT
							EndIf
							SD4->( MsUnLock() )
							oTLogger:Update("SD4", aSnapShot)
							
							If SD4->( MsSeek(xFilial("SD4") + cOpOrig + SD3->D3_CODPROD + SD3->D3_LOCAL + SD3->D3_LOTE ) )
								aSnapShot := SmTabSnapShot("SD4")
								Reclock("SD4",.F.)
								SD4->D4_QUANT   += SD3->D3_QUANT
								SD4->D4_QTDEORI += SD3->D3_QUANT
								SD4->( MsUnLock() )
								oTLogger:Update("SD4", aSnapShot)
							Else
								RecLock("SD4",.T.)
								For nCntFor := 1 TO FCount()
									FieldPut( nCntFor, aRegSD4[nCntFor] )
								Next nCntFor
			
								SD4->D4_LOTE    := SD3->D3_LOTE
								SD4->D4_DTFABRI := SD3->D3_DTFABRI
								SD4->D4_DTVALID := SD3->D3_DTVALID
								SD4->D4_QUANT   := SD3->D3_QUANT
								SD4->D4_QTDEORI := SD3->D3_QUANT
								SD4->( MsUnlock() )
								oTLogger:Insert("SD4")
							EndIf	
		
						ElseIf SD4->( MsSeek(xFilial("SD4") + cOpOrig + SD3->D3_CODPROD + SD3->D3_LOCAL + SD3->D3_LOTE ) )
							aSnapShot := SmTabSnapShot("SD4")
							Reclock("SD4",.F.)
							SD4->D4_QUANT -= SD3->D3_QUANT
							SD4->( MsUnLock() )
							oTLogger:Update("SD4", aSnapShot)
							
						EndIf
		
						RestArea(aAreaSD4)
					EndIf
	
					SD4->(dbSetOrder(2))
					If SD4->( MsSeek(xFilial("SD4")+SD3->D3_OP) )
						cCodOP := SD4->D4_OP
						While SD4->( !Eof() .And. D4_Filial == cFilSD4 .And. cCodOP == D4_OP )
	
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Nao baixa se quantidade estiver zerada                             ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If QtdComp(SD4->D4_QUANT)=QtdComp(0)
								SD4->( dbSkip() )
								Loop
							EndIf
							//Verificação comentada pois impactava nas OPs da seguinte forma: PA=Controlando Lote; PI=Sem Lote; MP=Sem Lote. Nesse caso não deduzia o PI do estoque
							/*If !lEnc .and. SmUseLote(SD3->D3_CODPROD) $ "L/F" .And. SB1->( MsSeek(xFilial("SB1") + SD4->D4_CODPROD ) ) .And. SB1->B1_TIPO == '4' .And. Empty(SD4->D4_LOTE)
								SD4->( dbSkip() )
								Loop
							EndIf*/
							AADD(aArraySD4,{SD4->(Recno()),;
							SD4->D4_QUANT,;
							SD4->D4_CODPROD,;
							SD4->D4_QUANT,;
							SD4->D4_TRT,;
							SD4->D4_LOTE,;
							SD4->D4_DTVALID})
							
							SD4->( dbSkip() )
							
						EndDo
	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica quais empenhos serao baixados primeiro                 ³
						//³ Caso seja produto que controle lote, primeiro os lotes com data ³
						//³ de validade menor.                                              ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
						ASort(aArraySD4,,,{|x,y| x[3]+Dtos(x[7])+x[6] < y[3]+Dtos(y[7])+y[6]  })
	
						If !lProdTot
							For nCount := 1 to Len(aArraySD4)       					
		
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Verifico a quantidade necessaria do componente, para a quantidade digitada, para retirar do lote com menor data de validade³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								aArraySD4[nCount,2] := 0
								If Empty(cProduto) .Or. cProduto <> aArraySD4[nCount,3]
									cProduto  := aArraySD4[nCount,3]
									nEstru    := ASCAN(aEstru,{|x| x[1] == aArraySD4[nCount,3] })
									If nEstru > 0
										nQuantBxSD4 := QtdComp(aEstru[nEstru,2])
									Else
										nPrc		:= nQtdeSD4/SC2->C2_QUANT
										nQuantBxSD4	:= INT(aArraySD4[nCount,4]*nPrc)
										nQuantBxSD4 := Iif(nQuantBxSD4<1,1,nQuantBxSD4)
									EndIf
								EndIf
		
								If QtdComp(aArraySD4[nCount,4]) > nQuantBxSD4 .And. nQuantBxSD4 > 0
									aArraySD4[nCount,2] := nQuantBxSD4
									nQuantBxSD          -= aArraySD4[nCount,4]
								ElseIf nQuantBxSD4 > 0
									nQuantBxSD4         -= aArraySD4[nCount,4]
									aArraySD4[nCount,2] := aArraySD4[nCount,4]
								EndIf
								
							Next nCount
						EndIf
	
					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Percorre array para atualizar empenho .        ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						For nCount:=1 to Len(aArraySD4)
	
							If aArraySD4[nCount,2] != 0
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Posiciona no registro corrente .               ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								dbSelectArea("SD4")
								dbGoto(aArraySD4[nCount,1])
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Baixa apenas o saldo quando for ficar negativa ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								nQuant := aArraySD4[nCount,2]
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Variavel utilizada para gerar devolucao qdo usa qtd negativa ³
								//³ na estrutura.                                                ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								lGeraDev:=IIF(SD4->D4_QUANT>0,.F.,.T.)
	
								//Função inserida por Daniel Matos em 05/03/09
								//Quando apontamento total será atualizado a quantidade suspensa
								If lProdTot
									M3040Susp(.T.,IF(lEnc, SD4->D4_QUANT, (SD4->D4_QUANT - nQuant)) )
								EndIf
															
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Verifica o tipo de baixa do material de acordo  ³
								//³com o campo B1_TIPODEC                          ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	
								cSinal := IIF(lGeraDev,"+","-")
								nQuant := M040AvalQt(nQuant,SD4->D4_CODPROD)
								If !lEnc
									//AtuSB2  (SD4->D4_CODPROD,SD4->D4_LOCAL,nQuant,cSinal,SD4->D4_LOTE,SD4->D4_DTVALID,SD4->D4_DTFABRI)
									cNumSeq := ProxNum()
									SD4->(SmAtuEst(D4_CODPROD, D4_LOCAL, D4_LOTE, D4_DTVALID, D4_DTFABRI, dEmissao, cNumSeq,  IIF(cSinal = "+", nQuant, -nQuant)))
								EndIf
								SMAvalOP(SD4->D4_CODPROD,SD4->D4_LOCAL,IF(lEnc, SD4->D4_QSUSP,If(lProdTot, nQuant+ SD4->D4_QSUSP, nQuant)),"S",2,SD4->D4_LOTE,SD4->D4_DTVALID,SD4->D4_DTFABRI)
								aSnapShot := SmTabSnapShot("SD4")
								RecLock("SD4",.F.)
								SD4->D4_QUANT	:= Iif(!lProdTot,SD4->D4_QUANT - nQuant,0)
								MsUnlock()							
								oTLogger:Update("SD4", aSnapShot)
								
					 			If !lEnc
									
									dbSelectArea("SB1")
									dbSeek(xFilial("SB1")+SD4->D4_CODPROD)
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Gera requisicao automatica               ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									RecLock("SD3",.T.)
									SD3->D3_FILIAL       := xFilial("SD3")
									SD3->D3_CODPROD      := SD4->D4_CODPROD
									SD3->D3_DESCRI       := SB1->B1_DESCRI
									SD3->D3_OP           := SD4->D4_OP
									SD3->D3_LOCAL        := SD4->D4_LOCAL
									SD3->D3_EMISSAO      := dEmissao
									SD3->D3_CODUM        := SB1->B1_CODUM
									If lValOP .And. SmValOP(SD3->D3_CODPROD, SD3->D3_LOCAL, SD3->D3_LOTE, @aValProd)
										SD3->D3_CUSTO1   := aValProd[1] * ABS(nQuant)
										SD3->D3_CUSTO2   := aValProd[2] * ABS(nQuant)
										SD3->D3_CUSTO3   := aValProd[3] * ABS(nQuant)
										SD3->D3_CUSTO4   := aValProd[4] * ABS(nQuant)
										SD3->D3_CUSTO5   := aValProd[5] * ABS(nQuant)
										SD3->D3_VALOR    := "1"
									Else
										SD3->D3_VALOR    := "2"
									EndIf
									If SD3->D3_VALOR == "1"
										SD3->D3_CF        := IIF(lGeraDev,"DE6","RE6")
									Else
										SD3->D3_CF        := IIF(lGeraDev,"DE1","RE1")
									EndIf
									SD3->D3_QUANT        := ABS(nQuant)
									SD3->D3_CODTM        := IIF(lGeraDev,"499","999")
									SD3->D3_IDENT        := cSeqPai
									SD3->D3_TRT          := SD4->D4_TRT
									SD3->D3_ESTORNO      := "2"
									SD3->D3_NUMSEQ       := cNumSeq
									SD3->D3_DTDIGIT      := dDataBase()
									SD3->D3_LOTE		 := SD4->D4_LOTE
									SD3->D3_DTVALID		 := SD4->D4_DTVALID
									SD3->D3_DTFABRI		 := SD4->D4_DTFABRI
									MsUnlock()
									oTLogger:Insert("SD3")
									
									//Inclui rateio
									M3M040Gra(nOpc)
									lGerPI := .T.
									
								Else
									DbSelectArea("SD3")
									DbSetOrder(3)//D3_FILIAL+D3_OP+D3_CODPROD
									
									If DbSeek(xFilial("SD3")+SD4->(D4_OP+D4_CODPROD))
										While !Eof() .and. xFilial("SD3")+SD4->(D4_OP+D4_CODPROD) == D3_FILIAL+D3_OP+D3_CODPROD
										
											If AllTrim(D3_CF) == IIF(SD3->D3_VALOR == "1",IIF(lGeraDev,"DE6","RE6"),IIF(lGeraDev,"DE1","RE1"))
												nLastRec := Recno()
											EndIf
											
											DbSkip()
										EndDo
									EndIf
									
									SD3->( DbGoTo(nLastRec))
								EndIf
	
	  	            	EndIf
	
						Next nCount
						
					EndIf
	
					dbSelectArea("SD4")
					dbSetOrder(1)
				EndIf
				If !lGerPI
					//Inclui rateio
					M3M040Gra(nOpc)
				EndIf
			Else
				aSnapShot := SmTabSnapShot("SD3")
				Reclock("SD3")
				If SD3->D3_VALOR == "1"
					SD3->D3_CF 	:= "DE6"
				Else
					SD3->D3_CF 	:= "DE0"
				EndIf
				SD3->D3_NUMSEQ	:= ProxNum()
				MsUnlock()
				oTLogger:Update("SD3", aSnapShot)
				If SF5->(dbSeek(xFilial("SF5")+SD3->D3_CODTM))
					If SF5->F5_ATUEMP == "1" .And. !Empty(SD3->D3_OP)
						nQtdeSD4 := SD3->D3_QUANT
						dbSelectArea("SD4")
						dbSetOrder(1)
						If dbSeek(xFilial("SD4")+SD3->D3_CODPROD+SD3->D3_OP+SD3->D3_TRT)
							If SD4->D4_QUANT - nQtdeSD4 < 0
								nQtdeSD4 := SD4->D4_QUANT
							EndIf
							aSnapShot := SmTabSnapShot("SD4")
							RecLock("SD4",.F.)
							SD4->D4_QUANT	:= SD4->D4_QUANT - nQtdeSD4
							MsUnlock()
							oTLogger:Update("SD4", aSnapShot)
						EndIf
					EndIf
				EndIf
				AtuSB2(SD3->D3_CODPROD,SD3->D3_LOCAL,SD3->D3_QUANT,"+",SD3->D3_LOTE,SD3->D3_DTVALID,SD3->D3_DTFABRI)
				If !lGerPI
					//Inclui rateio
					M3M040Gra(nOpc)
				EndIf
			EndIf
		EndIf
	Else
		aSnapShot := SmTabSnapShot("SD3")
		Reclock("SD3",.F.)  
		If SD3->D3_VALOR == "1"
			SD3->D3_CF	:= "RE6"
		Else
			SD3->D3_CF	:= "RE0"	
		EndIf
		SD3->D3_NUMSEQ	:= ProxNum()
		MsUnlock()
		oTLogger:Update("SD3", aSnapShot)
		If SF5->(dbSeek(xFilial("SF5")+SD3->D3_CODTM))
			If SF5->F5_ATUEMP == "1" .And. !Empty(SD3->D3_OP)
				nQtdeSD4 := SD3->D3_QUANT
				dbSelectArea("SD4")
				dbSetOrder(1)
				If dbSeek(xFilial("SD4")+SD3->D3_CODPROD+SD3->D3_OP+SD3->D3_TRT)
					If SD4->D4_QUANT - nQtdeSD4 < 0
						nQtdeSD4 := SD4->D4_QTDEORI - SD4->D4_QUANT
					EndIf
					aSnapShot := SmTabSnapShot("SD4")
					Reclock("SD4",.F.)  
					SD4->D4_QUANT	:= SD4->D4_QUANT - nQtdeSD4
					MsUnlock()
					oTLogger:Update("SD4", aSnapShot)
				EndIf
			EndIf
		EndIf
		AtuSB2(SD3->D3_CODPROD,SD3->D3_LOCAL,SD3->D3_QUANT,"-",SD3->D3_LOTE,SD3->D3_DTVALID,SD3->D3_DTFABRI)
		If !lGerPI
			//Inclui rateio
			M3M040Gra(nOpc)
		EndIf
	EndIf
EndIf
End Transaction	

Return .T.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M3040Susp| Autor ³ Daniel A.M. Moreira             ³ 06/03/09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Em caso de suspencao de OP atualiza a quantidade suspensa   ³±±
±±³			 ³	nos empenhos. Em caso de nao suspencao zera a quantidade   ³±±
±±³			 ³	suspensa no empenho.									   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lSusp = Indica se a OP esta suspensa			               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M040 													   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M3040Susp(lSusp,nVal)
Local aArea := GetArea()
Local aSnapShot
Local oTLogger := SmGetTbLogger("database")
Default nVal := 0

If lSusp
	aSnapShot := SmTabSnapShot("SD4")
	RecLock("SD4",.F.)
	Replace D4_QSUSP With nVal
	MsUnLock()
	oTLogger:Update("SD4", aSnapShot)
Else
	If SD4->D4_QSUSP > 0
		aSnapShot := SmTabSnapShot("SD4")
		RecLock("SD4",.F.)
		Replace D4_QUANT With SD4->D4_QUANT + SD4->D4_QSUSP
		Replace D4_QSUSP With 0
		MsUnLock()
		oTLogger:Update("SD4", aSnapShot)
	EndIf
EndIf
	
RestArea(aArea)

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M3M040Enc ³ Autor ³ Wilson Jorge Tedokon  ³ Data ³ 12/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para Encerramento da OP              			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M3M040Enc(ExpC1,ExpN1,ExpN2)								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo									  ³±±
±±³			 ³ ExpN1 = Numero do registro 								  ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SM3M040   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M3M040Enc(cAlias,nReg,nOpc)
Local aArea      := GetArea()
Local aAreaSC2	 := SC2->(GetArea())
Local cChave     := (cAlias)->(D3_OP+D3_CODPROD)
Local cOP        := (cAlias)->D3_OP
Local nLastRec   := 0
Local oTLogger	:= SmGetTbLogger("database")
Local aSnapShot
Local lRet		 := .T.
Local oDados	 := SmRestContent()
Local lRestCall	 := !Empty(oDados)

DbSelectArea("SD3")
DbSetOrder(3)//D3_FILIAL+D3_OP+D3_CODPROD

If DbSeek(xFilial("SD3")+cChave)
	While !Eof() .and. xFilial("SD3")+cChave == D3_FILIAL+D3_OP+D3_CODPROD
	
		If Empty(D3_ESTORNO) .and. AllTrim(D3_CF) == "PR0"
			nLastRec := Recno()
		EndIf
		
		DbSkip()
	EndDo
EndIf

dbSelectArea("SC2")
dbSetOrder(1)
If dbSeek(xFilial("SC2")+cOP) .and. Empty(SC2->C2_DATRF)
	If SC2->C2_QUJE > 0 .And. SC2->C2_QUANT >= SC2->C2_QUJE

		If !Empty(nLastRec)
			SD3->( DbGoTo(nLastRec))
			// alterar para apontamento TOTAL
			aSnapShot := SmTabSnapShot("SD3")
			RecLock("SD3",.F.)
			SD3->D3_PARCTOT := '2' //Total
			MsUnLock()
			oTLogger:Update("SD3", aSnapShot)
			// Executa rotina de gravação só para encerrar OP.
			M3M040Grv(.T.,nOpc)		
			
			If lRestCall
				SmRestREsponse( ' { "result": "Op Encerrada com sucesso." } ' ) 
			Else
				MsgInfo(STR0024) //"Op Encerrada com sucesso."
			Endif	
		EndIf
	Else
		Help(2, "ENCOP", STR0025,"") //"Problemas com quantidade, OP nao encerrada."
		lRet := .F.
	EndIf
Else 
	Help(2, "ENCOP", STR0026, "") //"Op nao encontrada ou encerrada."
	lRet := .F.
EndIf	

RestArea( aAreaSC2 )
RestArea( aArea )
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M3M040Qtd ºAutor  ³Jose C. Frasson     º Data ³  10/06/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validar a entrada de movimentação interna valorizada e não  º±±
±±º          ³permitir quantidade igual a zero                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso		   ³ SM3M040   												  												³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M3M040Qtd()
Local lRet := .F.

If M->D3_VALOR == "1"
			   
	If (M->D3_CUSTO1 + M->D3_CUSTO2 + M->D3_CUSTO3 + M->D3_CUSTO4 + M->D3_CUSTO5) == 0
		Help(2,"NOPROD",STR0041,STR0042) //"Movimento Interno com valorização, deve-se informar ao menos um campo com valor maior que zero."###"Informe a valorização desse movimento."
		lRet := .F.
	Else
		lRet := .T.
	EndIf

	// Verificar se há saldo em estoque para valorizar
	
	If lRet .and. Empty(M->D3_QUANT)
		// Função pesquisa item com lote e sem lote.
		If SmSldLot(,M->D3_CODPROD,M->D3_LOCAL,IIF(!Empty(Alltrim(M->D3_LOTE)),M->D3_LOTE,""),0,.F.) <= 0
			Help(2,"NOPROD",STR0045,STR0046) //"Não é permitido movimentação interna para produtos que não possuem saldo."###"Informe um produto com saldo em estoque."
			lRet := .F.
		Else
			lRet := .T.
		EndIf
	EndIf
Else

	If Empty(M->D3_QUANT)
		Help(2,"NOPROD",STR0043,STR0044) //"Movimento Interno com quantidade igual a zero."###"Informe uma quantidade."
		lRet := .F.
	Else
		lRet := .T.
	EndIf
	
Endif

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M3M040Rst ºAutor  ³Jose C. Frasson     º Data ³  22/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Quando o usuario fizer mudança na opção combo, inicializar  º±±
±±º          ³os campos de valor e quantidade                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso	     ³ SM3M040   												  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M3M040Rst()
M->D3_CUSTO1	:= 0
M->D3_CUSTO1	:= 0
M->D3_CUSTO2	:= 0
M->D3_CUSTO3	:= 0
M->D3_CUSTO4	:= 0
M->D3_CUSTO5	:= 0
Return(.T.)

//-----------------------------------------------------------------------
/*/{Protheus.doc} M3M040CTR
Faz a chamada da tela de rateio

@author Guilherme Spadaccia
@since 27/05/2013
@version 1.0 
/*/
//----------------------------------------------------------------------- 
Function M3M040CTR()
Private aCols      := {}
Private aHeader    := {}
Private N		     := 1
Private aHeadSDE   := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
Private aColsSDE   := {}

If M3M040Rat(.F.,7)
	M3M040Gra(7)
EndIf

Return

//-----------------------------------------------------------------------
/*/{Protheus.doc} M3M040Rat
Inclusão de rateio

@author Guilherme Spadaccia
@since 27/05/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Function M3M040Rat(l040Visual, nOpc)

Local cStrChave  := Iif(nOpc == 7, SD3->D3_NUMSEQ, M->D3_NUMSEQ)
Local lRet       := .F.

lRet := NfeRatCC(aHeadSDE,aColsSDE,.T.,,l040Visual,nOpc,"SM3M040",cStrChave,.F.)

Return lRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} M3M040Vis
Inclusão de rateio

@author Guilherme Spadaccia
@since 27/05/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Function M3M040Vis(cAlias,nReg,nOpc)
Local aArea			:= GetArea()
Local aButtons       := {}

aCols      := {}
aHeader    := {}
N		    := 1
aHeadSDE   := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
aColsSDE   := {}

dbSelectArea( cAlias )

Aadd(aButtons, {"CARGA", {||M3M040Rat(.T.,nOpc)} ,"Rateio","Rateio"}) //"Incluir rateio por item" ## "Rateio", "Rateio"

AxVisual(cAlias,STR0005,,,,aButtons)		//"Movimentacoes Internas"

RestArea(aArea)
Return .T.

//-----------------------------------------------------------------------
/*/{Protheus.doc} M3M040Gra
Inclusão de rateio

@author Guilherme Spadaccia
@since 27/05/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Function M3M040Gra(nOpc)

Local nxI, nxY, nxW, nxZ, nCont := 0
Local lGrvRat := .F.
Local cChaveSDE := xFilial("SDE")+SD3->D3_NUMSEQ+"      "+"      "+" "
Local cAliasAux := Alias()
Local aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
Default aColsSDE  := {}

//Se for estorno apaga os lançamentos da SDE
If nOpc == 5 .Or. nOpc == 7 
	SDE->(DbSetOrder(1))
	If SDE->(dbSeek(cChaveSDE))
		While !SDE->(Eof()) .And. cChaveSDE == xFilial("SDE")+SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO) .And. AllTrim(SDE->DE_ORIGEM) == "SM3M040"
			If Len(Alltrim(xFilial("SD3"))) != 4 .Or. SD3->D3_FILIAL == SDE->DE_FILORIG
				RecLock("SDE",.F.)
				SDE->(dbDelete())
				SDE->( MsUnLock() )
			EndIf
			SDE->(dbSkip())
		EndDo	
	EndIf
EndIf
	
If nOpc == 3  .Or. nOpc == 7
	If (nxY	:= aScan(aColsSDE,{|x| x[1] == "001"})) > 0
		For nxZ := 1 To Len(aColsSDE[nxY][2])
			If !aColsSDE[nxY][2][nxZ][Len(aHeadSDE)+1] .And. GdFieldGet("DE_PERC",nxZ,NIL,aHeadSDE,ACLONE(aColsSDE[NxY,2])) > 0
				SDE->(DbSetOrder(1))
				RecLock("SDE",.T.)
				nCont += 1
				For nxW := 1 To Len(aHeadSDE)
					If aHeadSDE[nxW][10] <> "V"
						SDE->(FieldPut(FieldPos(aHeadSDE[nxW][2]),aColsSDE[nxY][2][nxZ][nxW]))
					EndIf
				Next nxW
				SDE->DE_FILIAL  := xFilial("SDE")
				SDE->DE_ORIGEM  := "SM3M040"
				SDE->DE_CUSTO1  := (SD3->D3_CUSTO1*(SDE->DE_PERC/100))
				SDE->DE_ITEM    := StrZero(nCont,Len(SDE->DE_Item))
				SDE->DE_DOC     := SD3->D3_NUMSEQ
				SDE->DE_TIPO    := Space(Len(SDE->DE_TIPO))
				SDE->DE_PESSOA  := Space(Len(SDE->DE_PESSOA))
				SDE->DE_SERIE   := Space(Len(SDE->DE_SERIE))
				SDE->DE_EMISSAO := dDatabase()
				SDE->DE_CODCAT  := Space(Len(SDE->DE_CODCAT))
				SDE->DE_FILORIG := cFilAnt
				SDE->( MsUnLock() )
			EndIf
		Next nxZ
	EndIf
EndIf

dbSelectArea(cAliasAux)
Return

/*/{Protheus.doc} SmValOP

Inclui valor da movimentação a partir do custo medio do produto.

@author Paulo Barbosa
@since 26/02/2016
@version 1.0
/*/
Function SmValOP(cCodProd, cLocal, cLote, aValProd)
Local lRet      := .F.
Local aArea     := getArea()
Local aAreaSB2  := SB2->(getArea())
DbSelectArea("SB2")
DbSetOrder(1)

If DbSeek(xFilial("SB2")+cCodProd+cLocal+cLote)
	If SB2->(B2_CM1+B2_CM2+B2_CM3+B2_CM4+B2_CM5) > 0
		aadd(aValProd, SB2->B2_CM1)
		aadd(aValProd, SB2->B2_CM2)
		aadd(aValProd, SB2->B2_CM3)
		aadd(aValProd, SB2->B2_CM4)
		aadd(aValProd, SB2->B2_CM5)
		lRet := .T.
	EndIf
EndIf

RestArea(aAreaSB2)
RestArea(aArea)
Return lRet