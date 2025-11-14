/*  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ DLGA020  ³ Autor ³ Equipe ABPL           ³ Data ³05.12.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Norma                                          ³±±
±±³          ³                                                            ³±±
±±³          ³ Definicao da Norma de Paletizacao dos produtos, lastro e   ³±±
±±³          ³ camada, normalmente feita pelo Controle de Estoque e       ³±±
±±³          ³ disponibilizada ao armazem para o recebimento do produto.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function DLGA020()
	AjustaSX3()
	AjustaHelp()
Return WMSA020()

Static Function MenuDef()
Return StaticCall(WMSA020,MenuDef)

Static Function AjustaSX3()
	SX3->(DbSetOrder(2))
	If SX3->(MsSeek("DC2_LASTRO"))
		RecLock("SX3",.F.)
		SX3->X3_VALID := "" //"Positivo().And.StaticCall(WMSA020,ValidField,A,B,C)"
		MsUnlock()
	EndIf
	If SX3->(MsSeek("DC2_CAMADA"))
		RecLock("SX3",.F.)
		SX3->X3_VALID := "" //"Positivo().And.StaticCall(WMSA020,ValidField,A,B,C)"
		MsUnlock()
	EndIf
Return Nil

Static Function AjustaHelp()
	Local aHelpPor :={}
	Local aHelpEng :={}
	Local aHelpSpa :={}

	aHelpPor := {"Nao e possivel alterar o lastro e camada"," de uma norma que ja possua saldo em"," estoque."}
	aHelpSpa := {"No se puede cambiar lo lastre y estrato","de una norma que ya tenga saldo"," disponible."}
	aHelpEng := {"Can not change the ballast and layer for"," a standard that already has balance in"," stock."}
	PutHelp("PDLGA020H02",aHelpPor,aHelpEng,aHelpSpa,.F.)

	aHelpPor := {"Cadastre uma nova norma com lastro x ","camada diferente ou espere o saldo de ","estoque relacionado com a sequencia de ","abastecimento que utiliza esta norma ser"," consumido ou revertido."}
	aHelpSpa := {"Registrar una nueva norma con lastre x ","estrato diferente o esperar a que el ","saldo del inventario en relacion con la ","secuencia de abastecimiento que utiliza ","esta norma ser consumido o invertido."}
	aHelpEng := {"Register a new standard with ballast x ","layer different or wait for the balance ","of inventory related to the supply ","sequence that uses this standard to be"," consumed or reversed."}
	PutHelp("SDLGA020H02",aHelpPor,aHelpEng,aHelpSpa,.F.)
Return