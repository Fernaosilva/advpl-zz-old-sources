/*/  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ DLGA080  ³ Autor ³ Renato ABPL           ³ Data ³ 05.12.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Tarefas x Atividades                           ³±±
±±³          ³                                                            ³±±
±±³          ³ Sequencia de endereco de apanha dos produtos no armazem    ³±±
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
±±³Mauro Paladini ³23/08/13³      ³Conversao da rotina para o padrao MVC  ³±±
±±³Mauro Paladini ³07/12/13³      ³Ajustes para o funcionamento do Mile   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function DLGA080(cCodPro)
AjustaSx3()
AjustaSx7()
AjustaSx9()
Return WMSA080()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ DLGA080  ºAutor  ³Flavio Luiz Vicco   º Data ³  22/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta os gatilhos da tabela DC6 SIGAWMS                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³DLGA080                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX7()

Local aArea    := GetArea()
Local aAreaSX7 := SX7->(GetArea())
Local nx       := 0
Local aCampos  := {"DCF_SERVIC","DC5_SERVIC","DC5_TAREFA","DC6_ATIVID","DC6_TAREFA","DC6_TPREC","DCL_ATIVID"}
dbSelectArea("SX7")
SX7->(dbSetOrder(1)) //X7_CAMPO+X7_SEQUENC
For nX := 1 To Len(aCampos)
	If	SX7->(dbSeek(aCampos[nX]) .And. AllTrim(X7_REGRA)=="SX5->X5_DESCRI")
		RecLock("SX7",.F.)
		SX7->X7_REGRA := "X5DESCRI()"
		MsUnLock()
	EndIf
Next nX
RestArea(aAreaSX7)
RestArea(aArea)

/*/----------------------------------------------------------------------------
Ajusta o dicionário excluindo as relaoões de integridade desnecessárias
----------------------------------------------------------------------------/*/
Static Function AjustaSX9()

Local aAreaAnt := GetArea()
Local aAreaSX9 := SX9->(GetArea())

DbSelectArea("SX9")
SX9->(dbSetOrder(2)) //X9_CDOM+X9_DOM
If SX9->(DbSeek("SDBDC6"))
	While SX9->(!Eof()) .And. SX9->X9_CDOM+SX9->X9_DOM == "SDBDC6"
		RecLock("SX9",.F.)
		SX9->(DbDelete())
		MsUnLock()
		SX9->(DbSkip())
	EndDo
EndIf

RestArea(aAreaSX9)
RestArea(aAreaAnt)

Return(.T.)

/*/----------------------------------------------------------------------------
Ajusta o dicionário
----------------------------------------------------------------------------/*/
Static Function AjustaSx3()
Local aAreaAnt := GetArea()
Local aAreaSX3 := SX3->(GetArea())

	SX3->(DbSetOrder(2))

	If SX3->(DbSeek('DC6_DESATI')) .And. (AllTrim(SX3->X3_RELACAO) != 'Iif(Inclui,"",DLGA80DESC(1))')
		RecLock('SX3')
		SX3->X3_RELACAO := 'Iif(Inclui,"",DLGA80DESC(1))'
		SX3->(MsUnlock())
	EndIf

	If SX3->(DbSeek('DC6_DESFUN')) .And. (AllTrim(SX3->X3_RELACAO) != 'Iif(Inclui,"",DLGA80DESC(2))')
		RecLock('SX3')
		SX3->X3_RELACAO := 'Iif(Inclui,"",DLGA80DESC(2))'
		SX3->(MsUnlock())
	EndIf

	If SX3->(DbSeek('DC6_TPREC')) .And. (SX3->X3_RESERV != 'š€')
		RecLock('SX3')
		SX3->X3_RESERV := 'š€'
		SX3->(MsUnlock())
	EndIf

	If SX3->(DbSeek('DC6_DESREC')) .And. (AllTrim(SX3->X3_RELACAO) != 'Iif(Inclui,"",DLGA80DESC(3))')
		RecLock('SX3')
		SX3->X3_RELACAO := 'Iif(Inclui,"",DLGA80DESC(3))'
		SX3->(MsUnlock())
	EndIf

	If SX3->(DbSeek('DC6_TPAGLU')) .And. (AllTrim(SX3->X3_VALID) != 'Pertence("123456")')
		RecLock('SX3')
		SX3->X3_VALID := 'Pertence("123456")'
		SX3->X3_CBOX  := '1=Nao Aglutina;2=Documento;3=Cliente/Fornecedor;4=Carga;5=Carga/Cliente;6=Produto'
		SX3->(MsUnlock())
	EndIf

	RestArea(aAreaSX3)
	RestArea(aAreaAnt)
Return

//------------------------------------------------------------------------//
//--------- Retorna descrição da atividade, do recurso humano e ----------//
//-------------------- do recurso fisico para o Grid ---------------------//
//------------------------------------------------------------------------//
Function DLGA80DESC(nCampo)

Local oModel    := FWLoadModel("WMSA080")
Local oModelDC6 := oModel:GetModel( 'MdGridIDC6' )
Local nLinha    := oModelDC6:GetQtdLine()
Local cRetorno  := ''

//Impede que a descrição apareça na inclusão de itens durante a alteração
If nLinha > 0
   cRetorno := ''
Else
   If nCampo == 1
      cRetorno := Tabela('L3',DC6->DC6_ATIVID,.F.)
   ElseIf nCampo == 2
      cRetorno := Posicione('SRJ',1,xFilial('SRJ')+DC6->DC6_FUNCAO,'RJ_DESC')
   ElseIf nCampo == 3
      cRetorno := Tabela('L1',DC6->DC6_TPREC,.F.)
   EndIf
EndIf

Return cRetorno