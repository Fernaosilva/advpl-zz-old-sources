
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AE_DESP   ºAutor  ³Armando / Willy     º Data ³  09/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Manutenção do Cadastro de Despesas.                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function AE_Desp()

Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
Local cVldExc := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.

ChkTemplate("CDV")

AjustaSX3()

AxCadastro('LHS','Cadastro de Despesas',cVldAlt,cVldExc)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX3 ºAutor  ³ Pedro Pereira Lima  º Data ³  09/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta os campos do SX3 da tabela LHS                        º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³CDV - AE_DV001_AP6                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                   
Static Function AjustaSX3()
Local aAreaSX3	:= SX3->(GetArea())
Local nI			:= 0               
Local nZ			:= 0
Local aCmpAlt	:= {}
Local aHelpPor	:= {}
Local aHelpSpa	:= {}
Local aHelpEng	:= {}

aCmpAlt := {{"LHS_TIPO",{{"X3_VLDUSER","Pertence('NE')"},{"X3_CBOX","N=NORMAL;E=ESTORNO"},{"X3_CBOXSPA","N=NORMAL;E=ESTORNO"},{"X3_CBOXENG","N=NORMAL;E=ESTORNO"}}},;
				{"LHS_TIPCAL",{{"X3_F3","IK"}}}}

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
For nI := 1 To Len(aCmpAlt)
	If SX3->(DbSeek(aCmpAlt[nI][1]))
		RecLock("SX3")
		For nZ := 1 To Len(aCmpAlt[nI][2])
			&(aCmpAlt[nI][2][nZ][1]) := aCmpAlt[nI][2][nZ][2]
		Next nZ
		SX3->(MsUnlock())
	Endif
Next nI	

aHelpPor := {"Código da despesa"}                       
aHelpSpa	:= {""}
aHelpEng	:= {""}
PutHelp("PLHS_CODIGO",aHelpPor,aHelpSpa,aHelpEng,.T.)

aHelpPor := {"Tipo da despesa: N = Normal; E = Estorno"}
aHelpSpa	:= {""}
aHelpEng	:= {""}
PutHelp("PLHS_TIPO",aHelpPor,aHelpSpa,aHelpEng,.T.)
/*
aHelpPor := {"Descrição da despesa. Por exemplo: Lavan"}
*/
aHelpPor := {"Descrição da despesa. Por exemplo: ","Lavanderia"}
aHelpSpa	:= {""}
aHelpEng	:= {""}
PutHelp("PLHS_DESCRI",aHelpPor,aHelpSpa,aHelpEng,.T.)

aHelpPor := {"Define a regra de calculo que deverá ",;
				 "ser considerada na prestação de contas"}
aHelpSpa	:= {""}
aHelpEng	:= {""}
PutHelp("PLHS_TIPCAL",aHelpPor,aHelpSpa,aHelpEng,.T.)

aHelpPor := {"Define se a despesa respeita o Limite ",;
				 "diário utilizado no cálculo do",;
				 "adiantamento. Por exemplo: No cadastro",;
				 "de cargos foi definido que o valor para",;
				 " diárias nacionais com pernoite é ",;
				 "R$ 45,00. Se esse campo possuir o valor",;
				 "'SIM', na prestação de contas, ao ",;
				 "apontar essa despesa ela entrará na ",;
				 "somatória de despesas diárias. ",;
				 "Ultrapassando o valor estipulado, o ",;
				 "excedente fica por conta do viajante"}
aHelpSpa	:= {""}
aHelpEng	:= {""}
PutHelp("PLHS_LIMDIA",aHelpPor,aHelpSpa,aHelpEng,.T.)

aHelpPor := {"Define se a despesa possui limite ",;
				 "diário"}
aHelpSpa	:= {""}
aHelpEng	:= {""}
PutHelp("PLHS_TEMLIM",aHelpPor,aHelpSpa,aHelpEng,.T.)

aHelpPor := {"Limite diário para despesa nacional"}
aHelpSpa	:= {""}
aHelpEng	:= {""}
PutHelp("PLHS_LIMITE",aHelpPor,aHelpSpa,aHelpEng,.T.)

aHelpPor := {"Limite diário para despesa",;
				 "internacional"}
aHelpSpa	:= {""}
aHelpEng	:= {""}
PutHelp("PLHS_LIMINT",aHelpPor,aHelpSpa,aHelpEng,.T.)

RestArea(aAreaSX3)

Return Nil