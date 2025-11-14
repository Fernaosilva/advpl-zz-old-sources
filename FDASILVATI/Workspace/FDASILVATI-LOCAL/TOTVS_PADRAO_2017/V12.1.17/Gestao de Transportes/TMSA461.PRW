#Include 'TMSA461.ch'
#Include 'PROTHEUS.CH'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSA461  ³ Autor ³Vitor Raspa            ³ Data ³ 22.Nov.06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Conferencia de Coletas                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA461()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS - Gestao de Transporte                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA461()
Local aCores      := {}
Local aArea	     := GetArea()
SaveInter() //-- Salva Area

Private cCadastro := STR0001 //-- 'Conferencia de Coletas'
Private aRotina	  := MenuDef()

Aadd(aCores,{"DF6_QTDENF > DF6_QTDDIG",'BR_VERDE'}) 	// Em Aberto
Aadd(aCores,{"DF6_QTDENF == DF6_QTDDIG",'BR_VERMELHO'})	// Encerrado

//-- Atualiza os Helps da rotina
TMSA461Hlp()


MBrowse( ,,,,'DF6',,,,,,aCores)
RetIndex('DF6')
RestArea( aArea )
RestInter()
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA461Mnt³ Autor ³ Vitor Raspa           ³ Data ³ 22.Nov.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao do cadastro de Conferencia de Coletas           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAD20Mnt(cExpC1, nExpN1, nExpN2, aExpA1, lExpL1, lExpL2) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cExpC1 = Alias do arquivo                                   ³±±
±±³          ³nExpN1 = Numero do registro                                 ³±±
±±³          ³nExpN2 = Opcao selecionada                                  ³±±
±±³          ³aExpA2 = Array com a Estrutura de cAlias (cExpC1)           ³±±
±±³          ³lExpL1 = Processo para realizar a Liberacao Temporaria?     ³±±
±±³          ³lExpL2 = Exibe o botao 'Mais Detalhes' na Enchoice?         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA461Mnt( cAlias, nReg, nOpc ) 
Local lOk          := .F.
Local oEnchoice    := Nil
Local oDlg         := Nil
Local aCpos        := {'DF6_FILORI', 'DF6_VIAGEM'}
Local aAltCposEnch := {'DF6_FILORI', 'DF6_VIAGEM'}
Local aAltCposGetD := Nil
Local aNoFields    := {'DF6_FILORI', 'DF6_VIAGEM'}
Local aYesFields   := {}
Local aButtons     := Nil
Local nMaxLin      := 99
Local nCntFor		  := 0
Local aSize        := {}
Local aObjects     := {}
Local aInfo        := {}
Local aPosObj      := {}
Local aCposPE		  :={}
Local aArea	    	 := GetArea()
Local lTmA461Cpo   := ExistBlock('TMA461CPO') //-- Permite ao usuario, incluir campos na getdados

Private aHeader    := {}
Private aCols      := {}
Private aTela[0][0]
Private aGets[0]

//-- Verifica se o agendamento está sendo utilizado por outro usuário no painel de agendamentos
If nOpc <> 2 .And. nOpc <> 3
	If !TMSAVerAge("6",,,,,,,,,,,,"2",.T.,.T.,,M->DF6_VIAGEM,)
		Return .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Configura variaveis da Enchoice³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory( cAlias, nOpc == 3 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Configura variaveis da GetDados Principal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TMSFillGetDados( 	nOpc, 'DF6', 1, xFilial( 'DF6' ) + M->(DF6_FILORI+DF6_VIAGEM) ,; 
					{ ||  DF6->(DF6_FILIAL + DF6_FILORI + DF6_VIAGEM ) },;
				 	{ || .T. }, aNoFields,	aYesFields )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenche o Numero do Item³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(GDFieldGet("DF6_SEQUEN",1))
	GDFieldPut("DF6_SEQUEN",StrZero(1,Len(DF6->DF6_SEQUEN)),1)
EndIf
	
If lTmA461Cpo
	aCposPE := ExecBlock("TMA461CPO",.F.,.F. )
	If ValType(aCposPE) =="A"
		For nCntFor:=1 to Len(aCposPE)
			AAdd(aNoFields,aCposPE[nCntFor]) 
			AAdd(aAltCposEnch,aCposPE[nCntFor])			
		Next nCntFor		
	EndIf
EndIf	
	
//-- Dimensoes padroes
aSize := MsAdvSize()
AAdd( aObjects, { 50, 50, .T., .T. } )
AAdd( aObjects, { 235, 235, .T., .T. } )
aInfo 	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
aPosObj	:= MsObjSize( aInfo, aObjects,.T.)

//-- Ajuste do Ponteiro da tabela da GetDados para nao 
//-- Trazer sujeira na adicao de novas linhas, quando a operacao for
//-- de alteracao de registro.
DF6->(DbGoTo(0))

DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL
oEnchoice := MsMGet():New( cAlias, nReg, nOpc,,,,aCpos, aPosObj[1],aAltCposEnch,3,,,,,,.T.)

oGetDados := MSGetDados():New(	aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],; 
								nOpc, 'TMSA461LOk','TMSA461TOk','+DF6_SEQUEN',;
								IIf((nOpc==3 .Or. nOpc==4),.T.,Nil),;
								aAltCposGetD,,,nMaxLin)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg,	{|| If(nOpc <> 2 .And. Obrigatorio(aGets,aTela) .And. oGetDados:TudoOk() .And. TMSA461TOk(), ( lOk := .T.,oDlg:End()), If(nOpc == 2, (lOk := .F., oDlg:End()), lOk := .F.) )} ,;
													{|| lOk := .F., oDlg:End()},,aButtons) CENTERED

If nOpc != 2 .And. lOk
	If nOpc == 5
		lOk := TMSA461ChkDel()
		If !lOk
			Help('',1,'TMSA46101') //-- 'Exclusao nao permitida, pois a Conferencia de Coleta possui Documento Informado'
		EndIf
	EndIf
	
	If lOk	
		TMSA461Grv( nOpc )
	EndIf
EndIf

//-- Limpa marcas dos agendamentos
If !IsInCallStack("TMSAF76")
	TMSALimAge(StrZero(ThreadId(),20))
EndIf

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA461LOk³ Autor ³ Vitor Raspa           ³ Data ³ 22.Nov.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacoes da linha da GetDados                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA461LOk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA461LOk()
Local lRet := .T.
Local aCpoCheck 	:= {'DF6_FILDOC','DF6_DOC','DF6_SERIE'}

If !GDDeleted(n) .And. (lRet:=MaCheckCols(aHeader,aCols,n))
	//-- Analisa se ha itens duplicados na GetDados.
	lRet := GDCheckKey(aCpoCheck,4)
EndIf 


Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA461TOk³ Autor ³ Vitor Raspa           ³ Data ³ 22.Nov.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tudo Ok da GetDados                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA461TOk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA461TOk()
Local lRet    := .T.

lRet := TMSA461LOk()


Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA461Grv ³ Autor ³ Vitor Raspa          ³ Data ³ 22.Nov.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravar dados                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA461Grv()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSA461Grv( nOpc )
Local nCntFor1   := 0
Local nCntFor2   := 0
Local cStatusDT5 := ''
Local cStatDUD   := ''
Local nQtdVol    := 0
Local nPeso      := 0
Local lRet       := .T.
Local lNewDF6    := .T.
Local aArea      := GetArea()
Local aAreaDTQ   := DTQ->(GetArea())
Local aAreaDUD   := DUD->(GetArea())
Local aAreaDF6   := ""

Private cOcorCol := ''

Begin Transaction
	If nOpc == 3 .Or. nOpc == 4
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ INCLUSAO/ALTERACAO DA CONFERENCIA DE COLETA ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nCntFor1 := 1 To Len(aCols)
			If !GDDeleted( nCntFor1 )
				DF6->(DbSetOrder(1)) //-- DF6_FILIAL+DF6_FILORI+DF6_VIAGEM+DF6_SEQUEN		
				If DF6->( MsSeek(xFilial('DF6')+ M->(DF6_FILORI+DF6_VIAGEM) + GDFieldGet( 'DF6_SEQUEN', nCntFor1 ), .F. ) )
					lNewDF6 := .F.

					//-- Estorna o Reg. de Ocorrencia, caso a Qtde. de Notas tenha sido alterada
					//-- para uma quantidade maior que a quantidade jah digitada.
					If GDFieldGet('DF6_QTDENF',nCntFor1) <> DF6->DF6_QTDENF  
						//-- Obtem a Ocorrencia
						aAreaDF6:= DF6->(GetArea())
						If A050ApoCol()
							If GDFieldGet('DF6_QTDENF',nCntFor1) > DF6->DF6_QTDDIG
								lRet := A050EstCFec(	GDFieldGet('DF6_FILDOC',nCntFor1),;
														GDFieldGet('DF6_DOC',nCntFor1),;
														GDFieldGet('DF6_SERIE',nCntFor1),;
														M->DF6_FILORI,;
														M->DF6_VIAGEM 	)
								If lRet
									cStatusDT5 := StrZero(7,Len(DT5->DT5_STATUS)) //-- Em Conferencia
								EndIf

							ElseIf GDFieldGet('DF6_QTDENF',nCntFor1) == DF6->DF6_QTDDIG
								DTC->(DbSetOrder(8))
								If DTC->(MsSeek(xFilial('DTC') + M->DF6_FILORI + GDFieldGet('DF6_DOC',nCntFor1)))
									While DTC->(DTC_FILIAL+DTC_FILORI+DTC_NUMSOL) == xFilial('DTC') + M->DF6_FILORI + GDFieldGet('DF6_DOC',nCntFor1)
										nQtdVol := nQtdVol + DTC->DTC_QTDVOL
										nPeso   := nPeso + DTC->DTC_PESO
										DTC->(DbSkip())
									EndDo
								EndIf
								lRet := TMSA050CFec(DF6->DF6_FILDOC,;
													DF6->DF6_DOC,;
													DF6->DF6_SERIE,;
													nQtdVol,;
													nPeso,;
													GDFieldGet('DF6_DATCOL', nCntFor1),;
													GDFieldGet('DF6_HORCOL', nCntFor1),;
													'',;
													GDFieldGet('DF6_ODOCHG', nCntFor1),;
													GDFieldGet('DF6_DATCHG', nCntFor1),;
													GDFieldGet('DF6_HORCHG', nCntFor1),;
													GDFieldGet('DF6_DATSAI', nCntFor1),;
													GDFieldGet('DF6_HORSAI', nCntFor1)	)

								If lRet 
									cStatusDT5 := StrZero(5,Len(DT5->DT5_STATUS)) //-- Documento Informado
								EndIf							
							EndIf
						EndIf
						RestArea(aAreaDF6)
					Else 
						If  nOpc == 4 //Alteracao						
							DT5->(DbSetOrder(4)) //-- DT5_FILIAL+DT5_FILDOC+DT5_DOC+DT5_SERIE
							If DT5->(MsSeek(xFilial('DT5') + GDFieldGet('DF6_FILDOC',nCntFor1) +	GDFieldGet('DF6_DOC',nCntFor1) +	GDFieldGet('DF6_SERIE',nCntFor1)))
								cStatusDT5 := DT5->DT5_STATUS
							EndIf	
						EndIf	
					EndIf
				Else
					lNewDF6    := .T.
					If GDFieldGet('DF6_QTDDIG',nCntFor1) == GDFieldGet('DF6_QTDENF',nCntFor1)
						cStatusDT5 := StrZero(4,Len(DT5->DT5_STATUS)) //-- Encerrada
					Else
						cStatusDT5 := StrZero(7,Len(DT5->DT5_STATUS)) //-- Em Conferencia
					EndIf
				EndIf
				
				If lRet 
					RecLock('DF6', lNewDF6)
					DF6->DF6_FILIAL := xFilial('DF6')
					DF6->DF6_FILORI := M->DF6_FILORI
					DF6->DF6_VIAGEM := M->DF6_VIAGEM					
					For nCntFor2 := 1 To Len(aHeader)
						If	aHeader[nCntFor2,10] != 'V'
							FieldPut(FieldPos(aHeader[nCntFor2,2]), aCols[nCntFor1,nCntFor2])
						EndIf
					Next nCntFor2
					MsUnLock()
				EndIf 
			Else
				If DF6->( MsSeek(xFilial('DF6')+ M->(DF6_FILORI+DF6_VIAGEM) + GDFieldGet( 'DF6_SEQUEN', nCntFor1 ), .F. ) )
					RecLock('DF6',.F.)
					DF6->(DbDelete())
					MsUnLock()
				EndIf

				//-- Ajuste do Status do DT5
				cStatDUD := Posicione('DUD',1,xFilial('DUD') + DF6->(DF6_FILDOC + DF6_DOC + DF6_SERIE), 'DUD_STATUS')
				If cStatDUD == StrZero(1,Len(DUD->DUD_STATUS)) .Or. cStatDUD == StrZero(3,Len(DUD->DUD_STATUS))
					cStatusDT5 := StrZero(2,Len(DT5->DT5_STATUS)) //-- Indicado para Coleta
				ElseIf cStatDUD == StrZero(2,Len(DUD->DUD_STATUS))
					cStatusDT5 := StrZero(3,Len(DT5->DT5_STATUS)) //-- Em Transito
				EndIf
			EndIf		

			If lRet 
				//-- Atualiza o Status da Solicitacao de Coleta
				DT5->(DbSetOrder(4)) //-- DT5_FILIAL+DT5_FILDOC+DT5_DOC+DT5_SERIE
				If DT5->(MsSeek(xFilial('DT5') + GDFieldGet('DF6_FILDOC',nCntFor1) + GDFieldGet('DF6_DOC',nCntFor1) + GDFieldGet('DF6_SERIE',nCntFor1)))
					RecLock('DT5',.F.)
					DT5_STATUS := cStatusDT5
					MsUnLock()
				EndIf
			EndIf
		Next nCntFor1

	ElseIf nOpc == 5
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ EXCLUSAO DA CONFERENCIA DE COLETA ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DF6->(DbSetOrder(1))
		While lRet .And. DF6->( MsSeek(xFilial('DF6') + M->(DF6_FILORI+DF6_VIAGEM), .F. )) 
			cStatDUD := Posicione('DUD',1,xFilial('DUD') + DF6->(DF6_FILDOC + DF6_DOC + DF6_SERIE), 'DUD_STATUS')
			If cStatDUD == StrZero(1,Len(DUD->DUD_STATUS)) .Or. cStatDUD == StrZero(3,Len(DUD->DUD_STATUS))
				cStatusDT5 := StrZero(2,Len(DT5->DT5_STATUS)) //-- Indicado para Coleta
			ElseIf cStatDUD == StrZero(2,Len(DUD->DUD_STATUS))
				cStatusDT5 := StrZero(3,Len(DT5->DT5_STATUS)) //-- Em Transito
			EndIf

			//-- Atualiza o Status da Solicitacao de Coleta
			DT5->(DbSetOrder(4)) //-- DT5_FILIAL+DT5_FILDOC+DT5_DOC+DT5_SERIE
			If DT5->(MsSeek(xFilial('DT5') + DF6->(DF6_FILDOC + DF6_DOC + DF6_SERIE)))
				RecLock('DT5',.F.)
				DT5_STATUS := cStatusDT5
				MsUnLock()
			EndIf

			//-- Estorna a Ocorrencia
			If DF6->DF6_QTDENF == DF6->DF6_QTDDIG
				If A050ApoCol()
					A050EstCFec(DF6->DF6_FILDOC,;
								DF6->DF6_DOC,;
								DF6->DF6_SERIE,;
								DF6->DF6_FILORI,;
								DF6->DF6_VIAGEM )
				EndIf
			EndIf
			RecLock('DF6', .F.)
			DF6->(DbDelete())
			MsUnLock()
		EndDo
	EndIf
End Transaction

RestArea(aArea)
RestArea(aAreaDTQ)
RestArea(aAreaDUD)
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA461Vld ³ Autor ³ Vitor Raspa          ³ Data ³ 22.Nov.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao de Campos                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA461Vld()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA461Vld()
Local lRet      := .T.
Local cCampo    := ReadVar()
Local cFilDoc   := ''
Local cDoc      := ''
Local cSerie    := ''
Local aDocto    := {}
Local cAtivSai  := SuperGetMV('MV_ATIVSAI',,'')
Local cAtivChg  := SuperGetMV('MV_ATIVCHG',,'')

Local aArea     := GetArea()


If cCampo $ 'M->DF6_FILORI|M->DF6_VIAGEM'	
	If	lRet .And. M->DF6_FILORI <> cFilAnt
		lRet := .F.
	EndIf
	If lRet .And. !ExistChav("DF6",M->DF6_FILORI+M->DF6_VIAGEM) .Or. !ExistCpo("DTQ",M->DF6_FILORI+AllTrim(M->DF6_VIAGEM),2)
		lRet := .F. 
	EndIf

ElseIf cCampo == 'M->DF6_FILDOC' .Or. cCampo == 'M->DF6_DOC' .Or. cCampo == 'M->DF6_SERIE'
	//-- Se um dos campos estiverem vazios nao faz a validacao
	If (cCampo == 'M->DF6_FILDOC' .And. (Empty(GDFieldGet( 'DF6_DOC'   , n )) .Or. Empty(GDFieldGet( 'DF6_SERIE', n )) ) ) .Or. ;
		(cCampo == 'M->DF6_DOC'   .And. (Empty(GDFieldGet( 'DF6_FILDOC', n )) .Or. Empty(GDFieldGet( 'DF6_SERIE', n )) ) ) .Or. ;
		(cCampo == 'M->DF6_SERIE' .And. (Empty(GDFieldGet( 'DF6_FILDOC', n )) .Or. Empty(GDFieldGet( 'DF6_DOC'  , n )) ) )
		lRet := .T.
	Else
		//-- Verifica se a Filial Documento + Documento + Serie ja foram Informados
		If cCampo == 'M->DF6_FILDOC'
			cFilDoc := IF(!Empty(M->DF6_FILDOC), M->DF6_FILDOC, GDFieldGet('DF6_FILDOC',n))
			cDoc    := GDFieldGet( 'DF6_DOC', n ) 
			cSerie  := GDFieldGet( 'DF6_SERIE', n )
		ElseIf cCampo == 'M->DF6_DOC'
			cFilDoc := GDFieldGet( 'DF6_FILDOC', n ) 
			cDoc    := IF(!Empty(M->DF6_DOC), M->DF6_DOC, GDFieldGet('DF6_DOC',n))
			cSerie  := GDFieldGet( 'DF6_SERIE', n )
		ElseIf cCampo == 'M->DF6_SERIE'
			cFilDoc := GDFieldGet( 'DF6_FILDOC', n ) 
			cDoc    := GDFieldGet( 'DF6_DOC', n ) 
			cSerie  := IF(!Empty(M->DF6_SERIE), M->DF6_SERIE, GDFieldGet('DF6_SERIE'))
		EndIf

		aDocto := TMSA461SelDoc( .T., cFilDoc, cDoc, cSerie )
		If Len(aDocto) > 0
			lRet := .T.
		Else
			Help('',1,'TMSA46102') //-- 'O Documento informado nao existe'
			lRet := .F.
		EndIf
	EndIf

ElseIf cCampo == 'M->DF6_QTDENF'
	If M->DF6_QTDENF < GDFieldGet('DF6_QTDDIG',n)
		Help('',1,'TMSA46103') //-- 'A quantidade de Notas Fiscais informada e inferior ao numero de Notas Fiscais digitadas. Alteracao nao permitida.'
		lRet := .F.
	EndIf

ElseIf cCampo == 'M->DF6_DATCOL' .Or. cCampo == 'M->DF6_HORCOL'
	DTW->(DbSetOrder(4))

	If DTW->(MsSeek(xFilial('DTW') + M->(DF6_FILORI+DF6_VIAGEM) + cAtivSai))
		If (cCampo == 'M->DF6_DATCOL' .And. M->DF6_DATCOL < DTW->DTW_DATREA) .Or.;
			(cCampo == 'M->DF6_HORCOL' .And. M->DF6_DATCOL == DTW->DTW_DATREA .And.  HoraToInt(Transform(M->DF6_HORCOL,"@R 99:99")) < HoraToInt(Transform(DTW->DTW_HORREA,"@R 99:99")) )
			Help('',1,'TMSA46106') //"Hora invalida e/ou data invalida em relaçao a saida da viagem"
			lRet := .F.
		EndIf
	EndIf

	If lRet .And. cCampo $ 'M->DF6_HORCOL'
		lRet := AtVldHora(M->DF6_HORCOL)
	EndIf

	If lRet .And. DTW->(MsSeek(xFilial('DTW') + M->(DF6_FILORI+DF6_VIAGEM) + cAtivChg))
		If (cCampo == 'M->DF6_DATCOL' .And. M->DF6_DATCOL > DTW->DTW_DATREA) .Or.;
			(cCampo == 'M->DF6_HORCOL' .And. M->DF6_DATCOL == DTW->DTW_DATREA .And.  HoraToInt(Transform(M->DF6_HORCOL,"@R 99:99")) > HoraToInt(Transform(DTW->DTW_HORREA,"@R 99:99")) )
			Help('',1,'TMSA46106') //"Hora invalida e/ou data invalida em relaçao a saida da viagem"
			lRet := .F.
		EndIf
	EndIf

ElseIf cCampo == 'M->DF6_DATCHG' .Or. cCampo == 'M->DF6_HORCHG'
	DTW->(DbSetOrder(4))

	If DTW->(MsSeek(xFilial('DTW') + M->(DF6_FILORI+DF6_VIAGEM) + cAtivSai))
		If (cCampo == 'M->DF6_DATCHG' .And. M->DF6_DATCHG < DTW->DTW_DATREA) .Or.;
			(cCampo == 'M->DF6_HORCHG' .And. M->DF6_DATCHG == DTW->DTW_DATREA .And.  HoraToInt(Transform(M->DF6_HORCHG,"@R 99:99")) < HoraToInt(Transform(DTW->DTW_HORREA,"@R 99:99")) )
			Help('',1,'TMSA46106') //"Hora invalida e/ou data invalida em relaçao a saida da viagem"
			lRet := .F.
		EndIf
	EndIf

	If lRet .And. cCampo $ 'M->DF6_HORCHG'
		lRet := AtVldHora(M->DF6_HORCHG)
	EndIf

	If lRet .And. DTW->(MsSeek(xFilial('DTW') + M->(DF6_FILORI+DF6_VIAGEM) + cAtivChg))
		If (cCampo == 'M->DF6_DATCHG' .And. M->DF6_DATCHG > DTW->DTW_DATREA) .Or.;
			(cCampo == 'M->DF6_HORCHG' .And. M->DF6_DATCHG == DTW->DTW_DATREA .And.  HoraToInt(Transform(M->DF6_HORCHG,"@R 99:99")) > HoraToInt(Transform(DTW->DTW_HORREA,"@R 99:99")) )
			Help('',1,'TMSA46106') //"Hora invalida e/ou data invalida em relaçao a saida da viagem"
			lRet := .F.
		EndIf
	EndIf

ElseIf cCampo == 'M->DF6_DATSAI' .Or. cCampo == 'M->DF6_HORSAI'
	DTW->(DbSetOrder(4))

	If DTW->(MsSeek(xFilial('DTW') + M->(DF6_FILORI+DF6_VIAGEM) + cAtivSai))
		If (cCampo == 'M->DF6_DATSAI' .And. M->DF6_DATSAI < DTW->DTW_DATREA) .Or.;
			(cCampo == 'M->DF6_HORSAI' .And. M->DF6_DATSAI == DTW->DTW_DATREA .And.  HoraToInt(Transform(M->DF6_HORSAI,"@R 99:99")) < HoraToInt(Transform(DTW->DTW_HORREA,"@R 99:99")) )
			Help('',1,'TMSA46106') //"Hora invalida e/ou data invalida em relaçao a saida da viagem"
			lRet := .F.
		EndIf
	EndIf

	If lRet .And. cCampo $ 'M->DF6_HORSAI'
		lRet := AtVldHora(M->DF6_HORSAI)
	EndIf                             

	If lRet .And. DTW->(MsSeek(xFilial('DTW') + M->(DF6_FILORI+DF6_VIAGEM) + cAtivChg))
		If (cCampo == 'M->DF6_DATSAI' .And. M->DF6_DATSAI > DTW->DTW_DATREA) .Or.;
			(cCampo == 'M->DF6_HORSAI' .And. M->DF6_DATSAI == DTW->DTW_DATREA .And.  HoraToInt(Transform(M->DF6_HORSAI,"@R 99:99")) > HoraToInt(Transform(DTW->DTW_HORREA,"@R 99:99")) )
			Help('',1,'TMSA46106') //"Hora invalida e/ou data invalida em relaçao a saida da viagem"
			lRet := .F.
		EndIf
	EndIf
Endif

RestArea(aArea)
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA461ChkDel³ Autor ³Vitor Rasp          ³ Data ³ 26.Nov.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se pode processar a exclusao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA461ChkDel()                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSA461ChkDel()
Local lRet     := .T.
Local nCntFor  := 0
Local aArea    := GetArea()
Local aAreaDT5 := DT5->(GetArea())

For nCntFor := 1 To Len(aCols)
	DT5->(DbSetOrder(4))
	If DT5->(MsSeek(xFilial('DT5') + GDFieldGet('DF6_FILDOC',nCntFor) + GDFieldGet('DF6_DOC',nCntFor) + GDFieldGet('DF6_SERIE',nCntFor)))
		If DT5->DT5_STATUS == StrZero(5,Len(DT5->DT5_STATUS)) //-- Documento Informado
			lRet := .F.
		EndIf
	EndIf
Next nCntFor	

RestArea(aArea)
RestArea(aAreaDT5)
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA461Leg³ Autor ³Vitor Raspa            ³ Data ³ 22.Nov.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe a legenda                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA461Leg()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA461Leg()
BrwLegenda( cCadastro, STR0008,; //"Status"
				{{ "BR_VERDE"		, STR0009},;	//'Em Aberto'
				 { "BR_VERMELHO"	, STR0010} } )	//'Encerrada'

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA461Hlp³ Autor ³Vitor Raspa            ³ Data ³ 26.Nov.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao dos Helps da Rotina                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA461Hlp()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSA461Hlp()

PutHelp('PTMSA46101', {'Exclusão não permitida, pois a',' Conferência de Coleta possui Documento',' Informado'},{''},{''},.T.)
PutHelp('PTMSA46102', {'O Documento informado não existe'},{''},{''},.T.)
PutHelp('PTMSA46103', {'A quantidade de Notas Fiscais informada',' é inferior ao numero de Notas Fiscais',' digitadas. Alteração não permitida.'},{''},{''},.T.)
PutHelp('PTMSA46104', {'É necessário informar a viagem para',' realização da consulta'},{''},{''},.T.)
PutHelp('PTMSA46105', {'Não existem documentos para seleção',' nesta viagem'},{''},{''},.T.)
PutHelp("PTMSA46106", {"Hora invalida e/ou data invalida "," em relaçao a saida da viagem."},{''},{''},.F.)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA461Doc³ Autor ³Vitor Raspa            ³ Data ³ 26.Nov.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para retornar as Solic. de Coleta da Viagem         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA461Doc()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA461Doc()
Local aCpos   := {}
Local aDoctos := {}
Local cTitulo := STR0011 //-- Solicitacoes de Coleta
Local nItem   := 0
Local lRet    := .F.

Local oDoctosBrw
Local oDoctosDlg
Local oBtnOK
Local oBtnCancel


If Empty(M->DF6_FILORI) .Or. Empty(M->DF6_VIAGEM)
	Help('',1,'TMSA46104') //-- 'E necessario informar a viagem para realizacao da consulta'
	lRet := .F.
Else

	//-- Cabecalho
	AAdd( aCpos, RetTitle('DF6_FILDOC') )
	AAdd( aCpos, RetTitle('DF6_DOC') )
	AAdd( aCpos, RetTitle('DF6_SERIE') )

    //-- Itens
	aDoctos := TMSA461SelDoc()

	If Len(aDoctos) > 0

		DEFINE MSDIALOG oDoctosDlg TITLE cTitulo From 09,00 To 20,60 OF oMainWnd 
	
		oDoctosBrw := TWBrowse():New( 0.4,1,185,70,, aCpos,,oDoctosDlg,,,,,,,,,,,,.T. )
		oDoctosBrw:SetArray( aDoctos )
		oDoctosBrw:bLine := { || aDoctos[ oDoctosBrw:nAT ] }
		oDoctosBrw:bLDblClick := { || ( lRet := .T., nItem := oDoctosBrw:nAt, oDoctosDlg:End() ) }

		DEFINE SBUTTON oBtnOK FROM  4.0,200 TYPE  1 ACTION (lRet := .T., nItem := oDoctosBrw:nAt, oDoctosDlg:End()) ENABLE OF oDoctosDlg
		DEFINE SBUTTON oBtnCancel FROM 18.5,200 TYPE  2 ACTION (lRet := .F.,oDoctosDlg:End()) ENABLE OF oDoctosDlg
	
		ACTIVATE MSDIALOG oDoctosDlg CENTERED
	Else
		Help('',1,'TMSA46105') //-- 'Nao existem documentos para selecao nesta viagem'
		lRet := .F.
	EndIf
EndIf

If lRet
	GDFieldPut('DF6_FILDOC', aDoctos[nItem,1], n)
	GDFieldPut('DF6_DOC', aDoctos[nItem,2], n)
	GDFieldPut('DF6_SERIE', aDoctos[nItem,3], n)
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMS461SelDoc³ Autor ³Vitor Raspa          ³ Data ³ 26.Nov.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para Validar as Solic. de coleta da viagem          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA461SelDoc()                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSA461SelDoc( lValida, cFilDoc, cDoc, cSerie )
Local aArea     := GetArea()
Local cQuery    := ''
Local cAliasQry := ''
Local aRet      := {}
Default lValida := .F.

cQuery := "SELECT DUD.DUD_FILORI,DUD.DUD_VIAGEM,DUD.DUD_FILDOC,DUD.DUD_DOC,DUD.DUD_SERIE,DT5.DT5_STATUS "
cQuery += "FROM " + RetSQLName('DUD') + " DUD, " + RetSQLName('DT5') + " DT5 "
cQuery += "WHERE DUD.DUD_FILIAL = '" + xFilial("DUD") + "' AND "
cQuery += "DUD.DUD_FILORI = '" + M->DF6_FILORI + "' AND "
cQuery += "DUD.DUD_VIAGEM = '" + M->DF6_VIAGEM + "' AND "

If lValida
	cQuery += "DUD.DUD_FILDOC = '" + cFilDoc + "' AND "
	cQuery += "DUD.DUD_DOC = '" + cDoc + "' AND "
	cQuery += "DUD.DUD_SERIE = '" + cSerie + "' AND "
EndIf

cQuery += "DT5.DT5_FILIAL = '" + xFilial("DT5") + "' AND "
cQuery += "DT5.DT5_FILDOC = DUD.DUD_FILDOC AND "
cQuery += "DT5.DT5_DOC = DUD.DUD_DOC AND "
cQuery += "DT5.DT5_SERIE = DUD.DUD_SERIE AND "
cQuery += "DT5.DT5_STATUS IN ('2','3') AND "
cQuery += "DUD.D_E_L_E_T_ = '' AND DT5.D_E_L_E_T_ = ''"
cQuery += "AND NOT EXISTS ( SELECT DF1.R_E_C_N_O_ FROM " + RetSQLName('DF1') + " DF1 WHERE DF1.DF1_FILDOC = DT5.DT5_FILDOC AND DF1.DF1_DOC = DT5.DT5_DOC AND DF1.DF1_SERIE = DT5.DT5_SERIE AND DF1.D_E_L_E_T_ = '')"


cAliasQry := GetNextAlias()
cQuery    := ChangeQuery(cQuery)	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry)

While !(cAliasQry)->(EoF())
	AAdd(aRet,{	(cAliasQry)->DUD_FILDOC,;
				(cAliasQry)->DUD_DOC,;
				(cAliasQry)->DUD_SERIE } )
	(cAliasQry)->(DbSkip())
EndDo
(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return(aRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Vitor Raspa           ³ Data ³ 27.Fev.07³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³    1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef()     
Private aRotina	  := {	{ STR0002,'AxPesqui'  ,0,1,0,.F.},; //'Pesquisar'
						{ STR0003,'TMSA461Mnt',0,2,0,NIL},; //'Visualizar'
						{ STR0004,'TMSA461Mnt',0,3,0,NIL},; //'Incluir'
						{ STR0005,'TMSA461Mnt',0,4,0,NIL},; //'Alterar'
						{ STR0006,'TMSA461Mnt',0,5,0,NIL},; //'Excluir'
						{ STR0007,'TMSA461Leg',0,5,0,.F.}}  //'Legenda'


If ExistBlock("TMA461MNU")
	ExecBlock("TMA461MNU",.F.,.F.)
EndIf

Return(aRotina)
