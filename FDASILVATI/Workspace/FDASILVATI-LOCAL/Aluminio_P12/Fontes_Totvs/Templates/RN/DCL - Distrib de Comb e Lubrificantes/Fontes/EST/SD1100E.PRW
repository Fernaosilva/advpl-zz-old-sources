#Include "rwmake.ch"
#Include "TOPCONN.CH"

/*/ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Sd1100E  ³ Autor ³ ANTONIO CORDEIRO MOURA ³ Data ³ JUN/2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto de entrada exclusao de nota fiscal , estorna mov.int. ³±±
±±³          ³ DE , gerado na inclusao da nota fiscal                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template DCL                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/

Template Function Sd1100E()

Local _aArea 		:= GetArea()
Local _aAreaSF5 	:= SF5->(GetArea())
Local _aAreaSB1 	:= SB1->(GetArea())
Local cTipo         := "BO"
Local lContinua		:= .T.
Private lMsErroAuto :=.F.

SetPrvt("CMSDALIAS,NMSDINDEX,NMSDRECNO,_LENTROU,_LFEZ,_QUANT")
SetPrvt("_TM,_EMISSAO,_COD,_UM,_TANQUE,_CF")
SetPrvt("_CLIENTE,_LOJA,_LOCAL,_NREDUZ,_DOC,_GRUPO")
SetPrvt("_CUSTO1,_NUMSEQ,_SEGUM,_QTSEGUM,_TIPO,_ESTORNO")
SetPrvt("_CHAVE,_DIF,_MENS,_DIFER,I,CTES")
SetPrvt("NQUANT,_CNUMFA,")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa o processamento para produtos de estoque zero               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If HasTemplate("DCLEST")
	lContinua := T_PrcEstZero(2)
	If !lContinua
		Help(,,"DCL-ESTZERO",,'Exclusão do documento não realizada.',1,0)
		DisarmTransaction()
		Break
	EndIf
EndIf

If HasTemplate("DCLEST") .And. SD1->(FieldPos('D1_X_ATUTQ')) > 0 .And. lContinua

	If SD1->D1_X_ATUTQ=='S'

		SB1->(msSeek(xFilial("SB1")+SD1->D1_COD))
		If	(SF1->F1_TIPO == "N" .OR. SF1->F1_TIPO == "D") .AND.;   //SO NOTAS DEVOLUCAO E NORMAL
			! Empty(SD1->D1_X_ENT) .AND. ;                          //SO DATA ENTREGA PREENCHIDA
			SB1->B1_X_REQUI <> "S" .AND.;                           //SO PRODUTOS APROPRIACAO DIRETA PRODUTO ACABADO
			! Empty(SD1->D1_X_TQ)                                   //SO TANQUE PREENCHIDO
			
			LBZ->(DBSETORDER(2))
			IF LBZ->(DBSEEK(SD1->D1_FILIAL+SUBSTR(SD1->D1_T_DPROV,1,4)))
				cTipo:=LBZ->LBZ_TIPO
			ENDIF
			
			If  SD1->D1_X_VIA =="02"   //NOTA NAO ACOMPANHA PRODUTO
				
				If (SD1->D1_X_QTD1-SD1->D1_QUANT)<>0
					_QUANT:=SD1->D1_X_QTD1-SD1->D1_QUANT
					SF5->(dbOrderNickName("DCLSF5_01"))
					SF5->(msSeek(xFilial("SF5")+Iif(Trim(SF1->F1_BOMDES)=="NFEB",cTipo,"DE")+"D"))
					_TMD:=SF5->F5_CODIGO
					SF5->(msSeek(xFilial("SF5")+Iif(Trim(SF1->F1_BOMDES)=="NFEB",cTipo,"DE")+"R"))
					_TMR:=SF5->F5_CODIGO
					SF5->(dbSetOrder(1))
					lMsErroAuto:=.F.
					dbSelectArea("SD3")
					dbOrderNickName("DCLSD3_01")
					If dbSeek(XFILIAL("SD3")+SD1->D1_T_DPROV+Iif(Trim(SF1->F1_BOMDES)=="NFEB",cTipo,"DE")+" ")
						_NUMSEQ:=SD3->D3_NUMSEQ
						lMsErroAuto:=.F.

						aVetor:={	{"D3_NUMSEQ",SD3->D3_NUMSEQ,NIL},;
									{"D3_CHAVE",SD3->D3_CHAVE,NIL},;
									{"D3_COD",SD3->D3_COD,NIL},;
						            {"INDEX",4,NIL}}  // {"INDEX",Ordem,NIL}

						MSExecAuto({|x,y| mata240(x,y)},aVetor,5) //Estorno 

						If lMsErroAuto
							MOSTRAERRO()
							Aviso(OemToAnsi("DCL - Aviso"),OemToAnsi("A exclusão do Documento de Entrada não será concluida devido aos erros apresentados."),{"Ok"}) 
							lContDCL := .F.
							Return()
						Endif
					Else
						aVetor := GetMovPro()
						Aadd(aVetor,{"D3_TM"	,IIF(_QUANT < 0,_TMD,_TMR)		,NIL})
						Aadd(aVetor,{"D3_QUANT"	,IIF(_QUANT < 0,-_QUANT,_QUANT)	,NIL})
						Aadd(aVetor,{"D3_LOCAL"	,GETMV("MV_X_LBASE")			,NIL})
						
						If SD3->(FieldPos("D3_X_CLI")) > 0
							Aadd(aVetor,{"D3_X_CLI"  ,SD1->D1_FORNECE			,NIL})
							Aadd(aVetor,{"D3_X_LOJA" ,SD1->D1_LOJA				,NIL})
						EndIf
						If SD3->(FieldPos("D3_X_TQ")) > 0
							Aadd(aVetor,{"D3_X_TQ"   ,SD1->D1_X_TQ				,NIL})
						EndIf
						If SD3->(FieldPos("D3_X_NF")) > 0
							Aadd(aVetor,{"D3_X_NF"   ,SD1->D1_T_DPROV			,NIL})
						EndIf

						MSExecAuto({|x,y| mata240(x,y)},aVetor,3) //Inclusao

						If lMsErroAuto
							MOSTRAERRO()
							Aviso(OemToAnsi("DCL - Aviso"),OemToAnsi("A exclusão do Documento de Entrada não será concluida devido aos erros apresentados."),{"Ok"}) 
							lContDCL := .F.
							Return()
						EndIf
					EndIf
				EndIf
				
				If SD1->D1_X_QTD1<>0
					SF5->(dbOrderNickName("DCLSF5_01"))
					SF5->(msSeek(xFilial("SF5")+"PR"+"D"))
					_TMD := SF5->F5_CODIGO
					SF5->(msSeek(xFilial("SF5")+"PR"+"R"))
					_TMR := SF5->F5_CODIGO
					SF5->(dbSetOrder(1))
					lMsErroAuto:=.F.
					
					aVetor := GetMovPro()
					Aadd(aVetor,{"D3_TM"	,_TMD				,NIL})
					Aadd(aVetor,{"D3_QUANT"	,SD1->D1_X_QTD1		,NIL})
					Aadd(aVetor,{"D3_LOCAL"	,SD1->D1_LOCAL		,NIL})
					If SD3->(FieldPos("D3_X_CLI")) > 0
						Aadd(aVetor,{"D3_X_CLI"  ,SD1->D1_FORNECE	,NIL})
						Aadd(aVetor,{"D3_X_LOJA" ,SD1->D1_LOJA		,NIL})
					EndIf
					If SD3->(FieldPos("D3_X_TQ")) > 0
						Aadd(aVetor,{"D3_X_TQ"   ,SD1->D1_X_TQ		,NIL})
					EndIf
					If SD3->(FieldPos("D3_X_NF")) > 0
						Aadd(aVetor,{"D3_X_NF"   ,SD1->D1_T_DPROV	,NIL})
					EndIf
					
					MSExecAuto({|x,y| mata240(x,y)},aVetor,3) //Inclusao

					If lMsErroAuto
						MOSTRAERRO()
						Aviso(OemToAnsi("DCL - Aviso"),OemToAnsi("A exclusão do Documento de Entrada não será concluida devido aos erros apresentados."),{"Ok"}) 
						lContDCL := .F.
						Return()
					Else
						RECLOCK("SD3",.F.)
							SD3->D3_T_TEMPT:=SD1->D1_T_TEMPT
							SD3->D3_T_TEMPA:=SD1->D1_T_TEMPA
							SD3->D3_T_DENSA:=SD1->D1_T_DENSA
							SD3->D3_T_FATCO:=SD1->D1_X_FAT	
							SD3->D3_T_QTAMB:=SD1->D1_X_APUR	
						MSUNLOCK()			
					EndIf
				EndIf
			ElseIf  SD1->D1_X_VIA == "01"

				SF5->(dbOrderNickName("DCLSF5_01"))
				SF5->(msSeek(xFilial("SF5")+"DE"+"R"))
				_TMR:=SF5->F5_CODIGO
				SF5->(msSeek(xFilial("SF5")+"DE"+"D"))
				_TMD:=SF5->F5_CODIGO
				SF5->(dbSetOrder(1))
				dbSelectArea("SD3")
				DBORDERNICKNAME("DCLSD3_01")
				If dbSeek(XFILIAL("SD3")+SD1->D1_DOC+"DE"+" ")
					While SD3->D3_FILIAL == xFilial("SD3") .AND.;
						SD1->D1_DOC    == SD3->D3_X_NF .AND.;
						SD3->D3_X_TMT    == "DE" .AND.;
						SD3->D3_ESTORNO == " "
						If  SD3->D3_COD  == SD1->D1_COD .AND.;
							SD3->D3_LOCAL == SD1->D1_LOCAL .AND.;
							SD3->D3_X_CLI == SD1->D1_FORNECE .AND.;
							SD3->D3_X_LOJA== SD1->D1_LOJA
							_NUMSEQ:=SD3->D3_NUMSEQ
							lMsErroAuto:=.F.
					
							aVetor:={	{"D3_NUMSEQ",SD3->D3_NUMSEQ,NIL},;
										{"D3_CHAVE",SD3->D3_CHAVE,NIL},;
										{"D3_COD",SD3->D3_COD,NIL},;
							            {"INDEX",4,NIL}}  // {"INDEX",Ordem,NIL}
							            
							MSExecAuto({|x,y| mata240(x,y)},aVetor,5) //Estorno

							If lMsErroAuto
								MOSTRAERRO()
								Aviso(OemToAnsi("DCL - Aviso"),OemToAnsi("A exclusão do Documento de Entrada não será concluida devido aos erros apresentados."),{"Ok"}) 
								lContDCL := .F.
								Return()
							Endif
							Exit
						EndIf
						dbSkip()
					EndDo
				EndIf
			EndIf
		EndIf
	EndIf
	
EndIf
SB1->(RestArea(_aAreaSB1))
SF5->(RestArea(_aAreaSF5))
RestArea(_aArea)

Return()

/*/ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GetMovPro³ Autor ³ TOTVS                  ³ Data ³ Dez/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados da digitacao do Bombeio para gerar o movi. ³±±
±±³          ³ provisorio conforme LBZ. Gravacao conforme TDCEA010.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template DCL                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function GetMovPro()

Local aRet			:= {}
Local aArea			:= GetArea()
Local aAreaLBZ		:= LBZ->(GetArea())

dbSelectArea("LBZ")
LBZ->(dbSetOrder(2))

If LBZ->(dbSeek(xFilial("LBZ") + SubStr(SD1->D1_T_DPROV,1,Len(LBZ->LBZ_CODIGO)) ))

	aRet	:=	{	{"D3_COD"		,LBZ->LBZ_COD					,NIL},;
					{"D3_DOC"  		,LBZ->LBZ_CODIGO				,NIL},;
					{"D3_EMISSAO"	,LBZ->LBZ_DATA					,NIL},;
					{"D3_OBS"		,LBZ->LBZ_OBS					,NIL}}

EndIf

RestArea(aAreaLBZ)
RestArea(aArea)
		
Return aRet