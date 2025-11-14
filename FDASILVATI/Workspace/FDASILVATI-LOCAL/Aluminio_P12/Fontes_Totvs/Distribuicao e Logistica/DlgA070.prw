/*/  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ DLGA070  ³ Autor ³ Denilson              ³ Data ³ 20.12.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro dos Sevicos x Tarefa                              ³±±
±±³          ³                                                            ³±±
±±³          ³ A tabela Servico Tarefa (Ser_Tar) e resultante das tabelas ³±±
±±³          ³ Servico e Tarefas. Permite ao usuario cadastrar as tarefas ³±±
±±³          ³ geradas por um determinado servico no armazem , bem como   ³±±
±±³          ³ indica a ordem de execucao das tarefas dentro de um servico³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador    ³ Data   ³ BOPS ³  Motivo da Alteracao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Mauro Paladini ³28/08/13³      ³Conversao da rotina para o padrao MVC.  ³±±
±±³Mauro Paladini ³06/12/13³ XXXX ³Ajustes para o funcionamento do Mile   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function DLGA070(cCodServ,nRotina)
AjustaSX3()
AjustaSX5()
AjustaSXB()
AjustaHelp()
Return WMSA070(cCodServ,nRotina)
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AjustaSXB ³ Autor ³ Rodolfo k. Rosseto    ³ Data ³22.07.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ajusta o SXB devido a diferenca depois da publicacao do CD ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function AjustaSXB()

SXB->(DbSetOrder(1))
If SXB->(MsSeek(Left("DLK"+Space(Len(SXB->XB_ALIAS)),Len(SXB->XB_ALIAS)) + "3")) .And. !("DLGA070XBI" $ SXB->XB_CONTEM)
	RecLock("SXB",.F.)
	SXB->XB_CONTEM := "01#DLGA070XBI#DLGA070XBV"
	MsUnlock()
EndIf

Return Nil

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AjustaSX3 ³ Autor ³ Eduardo de Souza      ³ Data ³31.08.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ajusta o SX3 devido a validacao da tabela de seguros TMS   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function AjustaSX3()
Local aAreaAnt := GetArea()
Local aAreaSX3 := SX3->(GetArea())

SX3->(DbSetOrder(2))
If SX3->(MsSeek("DC5_SEROPE"))
	RecLock("SX3",.F.)
	SX3->X3_VALID := "Vazio() .Or. StaticCall(WMSA070,ValidField,A,B,C)"
	MsUnlock()
EndIf
If SX3->(MsSeek("DC5_TABSEG"))
	RecLock("SX3",.F.)
	SX3->X3_VALID := "StaticCall(WMSA070,ValidField,A,B,C)"
	MsUnlock()
EndIf
If SX3->(MsSeek("DC5_TPTSEG"))
	RecLock("SX3",.F.)
	SX3->X3_VALID := "StaticCall(WMSA070,ValidField,A,B,C)"
	MsUnlock()
EndIf
If SX3->(MsSeek("DC5_FUNEXE"))
	RecLock("SX3",.F.)
	SX3->X3_VALID := "Vazio() .Or. StaticCall(WMSA070,ValidField,A,B,C)"
	MsUnlock()
EndIf
If SX3->(MsSeek("DC5_BLQLOT"))
	RecLock("SX3",.F.)
	SX3->X3_VALID := "Vazio() .Or. StaticCall(WMSA070,ValidField,A,B,C)"
	MsUnlock()
EndIf

If SX3->(DbSeek('DC5_DESTAR'))
	RecLock('SX3')
	SX3->X3_RELACAO := "StaticCall(WMSA070,GetDesField,A,B)"
	MsUnlock()
EndIf

// Retira obrigatoriedade
If SX3->(MsSeek("DC5_SERTMS"))
	RecLock("SX3",.F.)
		SX3->X3_USADO  := '€€€€€€À€€€€€€€ˆ'
		SX3->X3_RESERV := '†€'
	MsUnlock()
EndIf

If SX3->(MsSeek("DC5_TIPTRA"))
	RecLock("SX3",.F.)
		SX3->X3_USADO  := '€€€€€€À€€€€€€€ˆ'
		SX3->X3_RESERV := '†€'
	MsUnlock()
EndIf

If SX3->(MsSeek("DC5_CATSER"))
	RecLock("SX3",.F.)
		SX3->X3_USADO  := '€€€€€€À€€€€€€€ˆ'
		SX3->X3_RESERV := '†€'
	MsUnlock()
EndIf
If SX3->(DbSeek('DC5_SERVIC'))
	RecLock('SX3')
		SX3->X3_USADO  := '€€€€€€€€€€€€€€°'
		SX3->X3_RESERV := '—€'
	MsUnlock()
EndIf
If SX3->(DbSeek('DC5_ORDEM'))
	RecLock('SX3')
		SX3->X3_USADO  := '€€€€€€€€€€€€€€ '
		SX3->X3_RESERV := '—€'
	MsUnlock()
EndIf
If SX3->(DbSeek('DC5_TAREFA'))
	RecLock('SX3')
		SX3->X3_USADO  := '€€€€€€€€€€€€€€°'
		SX3->X3_RESERV := '—€'
	MsUnlock()
EndIf
//-- Muda os campos para uso somente do WMS e OMS
If SX3->(DbSeek('DC5_TIPO'))
	RecLock('SX3')
		SX3->X3_USADO  := '€€€€€‰€€€€€€€€€'
		SX3->X3_RESERV := '†A'
	MsUnlock()
EndIf
If SX3->(DbSeek('DC5_TPEXEC'))
	RecLock('SX3')
		SX3->X3_USADO  := '€€€€€‰€€€€€€€€€'
		SX3->X3_RESERV := '†A'
	MsUnlock()
EndIf
If SX3->(DbSeek('DC5_FUNEXE'))
	RecLock('SX3')
		SX3->X3_USADO  := '€€€€€‰€€€€€€€€€'
		SX3->X3_RESERV := '†A'
	MsUnlock()
EndIf
If SX3->(DbSeek('DC5_BLQLOT'))
	RecLock('SX3')
		SX3->X3_USADO  := '€€€€€‰€€€€€€€€€'
		SX3->X3_RESERV := '†A'
		SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf
If SX3->(DbSeek('DC5_COFEXP'))
	RecLock('SX3')
		SX3->X3_USADO  := '€€€€€‰€€€€€€€€€'
		SX3->X3_RESERV := '†A'
	MsUnlock()
EndIf
If SX3->(DbSeek('DC5_LIBPED'))
	RecLock('SX3')
		SX3->X3_USADO  := '€€€€€‰€€€€€€€€€'
		SX3->X3_RESERV := '†A'
	MsUnlock()
EndIf
If SX3->(DbSeek('DC5_MNTVOL'))
	RecLock('SX3')
		SX3->X3_USADO  := '€€€€€‰€€€€€€€€€'
		SX3->X3_RESERV := '†A'
	MsUnlock()
EndIf
//-- Altera para não usado
If SX3->(DbSeek('DC5_TPSELE'))
	RecLock('SX3')
		SX3->X3_USADO  := '€€€€€€€€€€€€€€ˆ'
		SX3->X3_RESERV := '†€'
		SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf

RestArea(aAreaSX3)
RestArea(aAreaAnt)
Return Nil


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³AjustaHelp ³Autor ³VICCO                 ³ Data ³ 01/12/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Ajusta Help's da Rotina                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³DLGA070                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaHelp()

Local aHelpPor :={}
Local aHelpEng :={}
Local aHelpSpa :={}

aHelpPor := {"Produto não poderá ser excluído."}
aHelpSpa := {"Producto no puede ser borrado.  "}
aHelpEng := {"Product cannot be deleted.      "}
PutHelp("PWM230WMS",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor := {"Verificar o cadastro de", "Produtos x Serviços do WMS."}
aHelpSpa := {"Verificar el archivo de", "ProductosxUbicación del WMS."}
aHelpEng := {"Check WMS Product x Services file."}
PutHelp("SWM230WMS",aHelpPor,aHelpEng,aHelpSpa,.F.)

PutHelp("PDLGA070SEG",{"Tabela de Seguro nao localizada."},{},{},.F.)
PutHelp("PDC5_NATURE",{"Efetua gravação de uma nova natureza,","desconsiderando o parametro MV_1DUPNAT","Porem deve-se configurar o parametro,","para sua execução."},{},{},.T.)
PutHelp("PDLGA070COT",{"O servico encontra-se vinculado a um","Contrato."},{},{},.T.)

aHelpPor := {"Utiliza SUBSÉRIE no Conhecimento."}
aHlpIng  := {}
aHlpEsp  := {}
PutHelp("PDC5_UTSUBS", aHelpPor, aHlpIng, aHlpEsp, .T.)

aHelpPor := {"Utiliza SÉRIE do documento CTRC original."}
aHlpIng  := {}
aHlpEsp  := {}
PutHelp("PDC5_UTISDC", aHelpPor, aHlpIng, aHlpEsp, .T.)

Return

//Ajusta a rotina de tabelas, criando os serviços não existentes
Static Function AjustaSX5()
Local aAreaAnt  := GetArea()
Local lFoundSai := .F.
Local lFoundEnt := .F.
Local lFoundDef := .F.
Local cChave    := ""
	DbSelectArea("SX5")
	SX5->(DbSetOrder(1))
	SX5->(DbSeek(xFilial("SX5")+"L6"))
	While SX5->(!Eof()) .And. SX5->(X5_FILIAL+X5_TABELA) == xFilial("SX5")+"L6"
		If "DLCONFSAI" $ Upper(SX5->X5_DESCRI)
			lFoundSai := .T.
		EndIf
		If "DLCONFENT" $ Upper(SX5->X5_DESCRI)
			lFoundEnt := .T.
		EndIf
		If "DLDESFRAG" $ Upper(SX5->X5_DESCRI)
			lFoundDef := .T.
		EndIf
		cChave := SX5->X5_CHAVE
		SX5->(DbSkip())
	EndDo
	If !lFoundSai
		cChave := Soma1(cChave)
		RecLock("SX5",.T.)
		X5_FILIAL  := xFilial("SX5")
		X5_TABELA  := "L6"
		X5_CHAVE   := cChave
		X5_DESCRI  := "DLConfSai()"
		X5_DESCSPA := "DLConfSai()"
		X5_DESCENG := "DLConfSai()"
		SX5->(MsUnlock())
	EndIf
	If !lFoundEnt
		cChave := Soma1(cChave)
		RecLock("SX5",.T.)
		X5_FILIAL  := xFilial("SX5")
		X5_TABELA  := "L6"
		X5_CHAVE   := cChave
		X5_DESCRI  := "DLConfEnt()"
		X5_DESCSPA := "DLConfEnt()"
		X5_DESCENG := "DLConfEnt()"
		SX5->(MsUnlock())
	EndIf
	If !lFoundDef
		cChave := Soma1(cChave)
		RecLock("SX5",.T.)
		X5_FILIAL  := xFilial("SX5")
		X5_TABELA  := "L6"
		X5_CHAVE   := cChave
		X5_DESCRI  := "DLDesfrag()"
		X5_DESCSPA := "DLDesfrag()"
		X5_DESCENG := "DLDesfrag()"
		SX5->(MsUnlock())
	EndIf
	RestArea(aAreaAnt)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³WMSA070XBI   ³ Autor ³Patricia A. Salomao ³ Data ³ 04/04/2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chama a rotina de Inclusao de Servicos x Tarefa              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Consulta SXB - DC5                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function DLGA070XBI()

Local lGetD  := Type("n")=="N"
Local nLinha := 0

	If lGetD
		nLinha := n
		n := 1
	EndIf

	DLGA070(,3)

	If lGetD
		n := nLinha
	EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³WMSA070XBV   ³ Autor ³Patricia A. Salomao ³ Data ³ 04/04/2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chama a rotina de Visualizacao de Servicos x Tarefa          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Consulta SXB - DC5                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function DLGA070XBV()

Local lGetD  := Type("n")=="N"
Local nLinha := 0

	If lGetD
		nLinha := n
		n := 1
	EndIf

	DLGA070(,2)

	If lGetD
		n := nLinha
	EndIf

Return