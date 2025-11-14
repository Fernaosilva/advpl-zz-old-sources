#INCLUDE "Protheus.ch"
#INCLUDE "tmsa450.ch"
Static Function MenuDef()
Return StaticCall(MATXATU,MENUDEF)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSA450  ³ Autor ³Patricia A. Salomao    ³ Data ³02.07.2002  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro de Solicitantes                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA450()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS - Gestao de Transporte                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Comentario³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          Atualizacoes efetuadas desde a codificacao inicial             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³xx/xx/xx³xxxxxx³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA450(aRotAuto,nOpcAuto)

Default nOpcAuto := 3
Private l450Auto := aRotAuto <> NIL

AjustaSXB()
AjustaSx3()
Tmsa450Hlp()

AxCadastro('DUL',STR0001,,'TMSA450TudOk()',/*aRotAdic*/,/*bPre*/,/*bOK*/,;
           /*bTTS*/,{|nOpc|TMSA450Pos(nOpc)},aRotAuto,nOpcAuto,/*aButtons*/,/*aACS*/)  //'Endereco de Solicitantes'

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMSA450Seq³ Autor ³ Patricia A. Salomao   ³ Data ³02.07.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Calcula Sequencia de Endereco                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA450Seq()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS - Gestao de Transporte                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMSA450Seq()
Local cSeekDUL := ""

FreeUsedCode() //-- Semaforo: Liberacao de nomes reservados

If !Empty(M->DUL_CODCLI)
	cSeekDUL := xFilial("DUL")+M->DUL_CODCLI+M->DUL_LOJCLI
	DUL->(dbSetOrder(2)) //DUL_FILIAL+DUL_CODCLI+DUL_LOJCLI+DUL_SEQEND
	DUL->(MsSeek(cSeekDUL+"zz",.T.))
	DUL->(dbSkip(- 1))
	If DUL->(Eof()) .Or. DUL->(DUL_CODCLI+DUL_LOJCLI) <> M->DUL_CODCLI+M->DUL_LOJCLI
		M->DUL_SEQEND := StrZero(1,Len(DUL->DUL_SEQEND))
	Else
		M->DUL_SEQEND := Soma1(DUL->DUL_SEQEND)
	EndIf
Else
	cSeekDUL := xFilial("DUL")+M->DUL_DDD+M->DUL_TEL
	DUL->(dbSetOrder(1)) //DUL_FILIAL+DUL_DDD+DUL_TEL+DUL_SEQEND
	DUL->(MsSeek(cSeekDUL+"zz",.T.))
	DUL->(dbSkip(-1))
	If DUL->(Eof()) .Or. DUL->(DUL_DDD+DUL_TEL) <> M->DUL_DDD+M->DUL_TEL
		M->DUL_SEQEND := StrZero(1,Len(DUL->DUL_SEQEND))
	Else
		M->DUL_SEQEND := Soma1(DUL->DUL_SEQEND)
	EndIf
EndIf

//-- Semaforo: Verifica nomes reservados sequencia na inclusao de dois usuarios simultaneos
While !MayIUseCode(cSeekDUL+M->DUL_SEQEND)
	M->DUL_SEQEND := Soma1(M->DUL_SEQEND)
EndDo

//-- Semaforo: Efetua reserva sequencia na inclusao de dois usuarios simultaneos
FreeForUse("DUL",cSeekDUL)

Return M->DUL_SEQEND

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMSA450Tud³ Autor ³ Patricia A. Salomao   ³ Data ³09.07.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao Geral da Tela                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA450TudOk()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS - Gestao de Transporte                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA450TudOk()
Local lRet :=.T.
Local lTm450Tok := ExistBlock("TM450TOK")
l450Auto := If (Type("l450Auto") == "U",.F.,l450Auto)
DUE->(DbSetOrder(1))
DUE->(MsSeek(xFilial('DUE')+M->DUL_DDD+M->DUL_TEL) )
If DUE->DUE_TIPCOL == '2'  .And. Empty(M->DUL_CEP)
	Help('',1,"OBRIGAT2",,RetTitle('DUE_CEP'),04,01)
	lRet := .F.
EndIf
If lTm450Tok
	lRet := ExecBlock("TM450TOK",.F.,.F., )
	If ValType(lRet) <> 'L'
		lRet := .T.
	EndIf
EndIf

//-- Atualizacao do movimento de viagem
If lRet .And. Altera
	If M->DUL_CEP <> DUL->DUL_CEP
		Begin Transaction
			If !l450Auto
				MsgRun(STR0002,,{|| TmsCEPDUD(M->DUL_CEP,,,DUL->DUL_DDD,DUL->DUL_TEL,DUL->DUL_SEQEND) })  // "Aguarde, Atualizando movimento de viagem." 
			Else
				TmsCEPDUD(M->DUL_CEP,,,DUL->DUL_DDD,DUL->DUL_TEL,DUL->DUL_SEQEND)
			EndIf
		End Transaction
	EndIf
EndIf
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMSA450Vld³ Autor ³ Eduardo de Souza      ³ Data ³ 05/07/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao dos campos                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA450Vld()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA450                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA450Vld()

Local cCampo := ReadVar()
Local lRet   := .T.

If cCampo $ "M->DUL_CODCLI;M->DUL_LOJCLI"
	If !Empty(M->DUL_CODCLI)
		If ( lRet := ExistCpo("SA1",M->DUL_CODCLI+AllTrim(M->DUL_LOJCLI) ,1) )
			If !Empty(M->DUL_CODCLI) .And. !Empty(M->DUL_LOJCLI)
				Posicione("SA1",1,xFilial("SA1")+M->DUL_CODCLI+AllTrim(M->DUL_LOJCLI),"A1_DDD")
				If Empty(SA1->A1_DDD) .Or. Empty(SA1->A1_TEL)
					Help(" ",1,"TMSA45001") // "Nao foram informados os campo DDD e/ou Telefone para o Cliente."
					lRet := .F.
				Else
					M->DUL_DDD := SA1->A1_DDD
					M->DUL_TEL := SA1->A1_TEL
					M->DUL_EST := SA1->A1_EST
					If DUL->(FieldPos("DUL_CDRDES")) > 0
						M->DUL_CDRDES := SA1->A1_CDRDES
						M->DUL_MUN    := Posicione("DUY",1,xFilial("DUY")+M->DUL_CDRDES,"DUY_DESCRI")
					EndIf
					TMSA450Seq() //-- Atualiza Sequencia
				EndIf
			EndIf
		EndIf
	Else
		M->DUL_DDD    := Space(Len(DUL->DUL_DDD))
		M->DUL_TEL    := Space(Len(DUL->DUL_TEL))
		M->DUL_LOJCLI := Space(Len(DUL->DUL_LOJCLI))
		M->DUL_SEQEND := Space(Len(DUL->DUL_SEQEND))
	EndIf
ElseIf cCampo $ "M->DUL_DDD;M->DUL_TEL"
	If ( lRet := ExistCpo("DUE",M->DUL_DDD+AllTrim(M->DUL_TEL)) )
		If !Empty(M->DUL_CODCLI) .Or. !Empty(M->DUL_LOJCLI)
			Help(" ",1,"TMSA45002") // "Somente podera ser informado o DDD/Telefone quando o campo Cliente/Loja nao estiverem preenchidos."
			lRet := .F.
		Else
			M->DUL_EST := DUE->DUE_EST
			If DUL->(FieldPos("DUL_CDRDES")) > 0
				M->DUL_CDRDES := DUE->DUE_CDRSOL
				M->DUL_MUN    := Posicione("DUY",1,xFilial("DUY")+M->DUL_CDRDES,"DUY_DESCRI")
			EndIf
			TMSA450Seq() //-- Atualiza Sequencia
		EndIf
	EndIf
ElseIf cCampo == "M->DUL_CDRDES"
	M->DUL_MUN := Posicione("DUY",1,xFilial("DUY")+M->DUL_CDRDES,"DUY_DESCRI")
	       
	If Empty(M->DUL_MUN) //Valida codigo da regiao
		Help(" ",1,"REGNOIS")
		lRet := .F.
	Else
		M->DUL_EST := DUY->DUY_EST
	EndIf
	
ElseIf cCampo $ "M->DUL_CODRED;M->DUL_LOJRED"
	If !Empty(M->DUL_CODRED)
		If ( lRet := ExistCpo("SA1",M->DUL_CODRED+AllTrim(M->DUL_LOJRED),1) )
			If !Empty(M->DUL_CODRED) .And. !Empty(M->DUL_LOJRED)
				SA1->( dbSetOrder ( 1 ) )
				If SA1->( dbSeek ( xFilial("SA1")+M->DUL_CODRED+M->DUL_LOJRED ) )
					M->DUL_NOMRED  := SA1->A1_NOME
					M->DUL_INSCR   := SA1->A1_INSCR
					M->DUL_CGC     := SA1->A1_CGC
					M->DUL_END     := SA1->A1_END
					M->DUL_BAIRRO  := SA1->A1_BAIRRO
					M->DUL_MUN     := SA1->A1_MUN
					M->DUL_EST     := SA1->A1_EST
					M->DUL_CEP     := SA1->A1_CEP
					M->DUL_CDRDES  := SA1->A1_CDRDES
				EndIf
			EndIf
		EndIf
	Else
		M->DUL_NOMRED  := CriaVar("A1_NOME",.F.) 
		M->DUL_INSCR   := CriaVar("A1_INSCR",.F.)
		M->DUL_CGC     := CriaVar("A1_CGC",.F.)
		M->DUL_END     := CriaVar("A1_END",.F.)
		M->DUL_BAIRRO  := CriaVar("A1_BAIRRO",.F.)
		M->DUL_MUN     := CriaVar("A1_MUN",.F.)
		M->DUL_EST     := CriaVar("A1_EST",.F.)
		M->DUL_CEP     := CriaVar("A1_CEP",.F.)
		M->DUL_CDRDES  := CriaVar("A1_CDRDES",.F.)
	EndIf
ElseIf cCampo == "M->DUL_CGC"
	                                                     
	//Nao possui campo para distinguir de Pessoa Juridica ou Fisica. Permite CNPJ ou CPF.
	lRet := CGC(M->DUL_CGC)
EndIf

Return lRet


/*/{Protheus.doc} TMSA450Pos
Responsável por processos pós gravação do end.solicitante no banco de dados
@author siegklenes.beulke
@since 27/11/2015
@version 1.0
/*/

Function TMSA450Pos(nOpc)

	If (nOpc == 3 .Or. nOpc == 4) .And. SuperGetMv("MV_CPLINT",.F.,"2") == "1" .And. SuperGetMv("MV_CPLSOE",.F.,"2") == "1";
		.And. ( SuperGetMv("MV_CPLEX",.F.,"2") == "1" .Or. DUL->DUL_EST $ OMSXCPLGUf("C"))
		OMSXJOBCAD("DUL", 4)
	EndIf
	
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMSA450Hlp³ Autor ³ Katia                 ³ Data ³11.01.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ajusta Help                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSA450Hlp()

Local aSolPor:= {}
Local aSolIng:= {}
Local aSolEsp:= {}

AAdd(aSolPor, "Verifique o Cadastro do Cliente.")
AAdd(aSolIng, "Check the customer's registration.")
AAdd(aSolEsp, "Verifique el Registro de Cliente.")

PutHelp("STMSA45001",aSolPor,aSolIng,aSolEsp,.F.)

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSXB ³ Autor ³ SUSTENTACAO - DL      ³ Data ³20.05.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ajusta Consulta padrao (F3)                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSXB()
Local aAreaSXB := SXB->(GetArea())
Local cSeek    := ""
Local cCont    := ""
Local aSXB     := {}
Local aEstrut  := {}
Local i        := 0
Local j        := 0

aEstrut := { "XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

dbSelectArea("SXB")
SXB->(DbSetOrder(1)) //-- XB_ALIAS+XB_TIPO+XB_SEQ+XB_COLUNA
If !SXB->(dbSeek(cSeek:=PADR("CC2DL2",Len(SXB->XB_ALIAS))))
	If SXB->(dbSeek(cSeek:=PADR("CC2SA1",Len(SXB->XB_ALIAS))))
		While SXB->(!Eof() .And. XB_ALIAS == cSeek)
			cCont := If("M->A1_EST"$XB_CONTEM,"CC2->CC2_EST==M->DUL_EST",XB_CONTEM)
			SXB->(AAdd(aSXB,{"CC2DL2", XB_TIPO, XB_SEQ, XB_COLUNA, XB_DESCRI, XB_DESCSPA, XB_DESCENG, cCont}))
			SXB->(DbSkip())
		EndDo
	EndIf
	//-- Cria nova consulta
	If Len(aSXB) > 0
		ProcRegua(Len(aSXB))
		For i := 1 To Len(aSXB)
			If !Empty(aSXB[i][2])
				If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
					RecLock("SXB",.T.)
					For j := 1 To Len(aSXB[i])
						If !Empty(FieldName(FieldPos(aEstrut[j])))
							FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
						EndIf
					Next j
					dbCommit()
					MsUnLock()
					IncProc("Atualizando Parametros...")
				EndIf
			EndIf
		Next i
	EndIf
EndIf

RestArea(aAreaSXB)

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX3 ³ Autor ³ Sustentacao / DL      ³ Data ³29/12/11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Ajusta o SX3                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSx3()
Local aArea	:= GetArea()

SX3->(DbSetOrder(2))
//-- Incluir consulta F3
If SX3->(dbSeek("DUL_CODRED")) .And. SX3->X3_F3 <> "SA1"
	RecLock("SX3",.F.)
	SX3->X3_F3 := "SA1"
	MsUnLock()
EndIf

//-- Incluir Grupo de Campos SA1
If SX3->(dbSeek("DUL_CODRED")) .And. SX3->X3_GRPSXG <> "001"
	RecLock("SX3",.F.)
	SX3->X3_GRPSXG := "001"
	MsUnLock()
EndIf

If SX3->(dbSeek("DUL_LOJRED")) .And. SX3->X3_GRPSXG <> "002"
	RecLock("SX3",.F.)
	SX3->X3_GRPSXG := "002"
	MsUnLock()
EndIf

//-- Altera F3 do campo
If SX3->(MsSeek("DUL_CODMUN") .And. X3_F3=="CC2SA1")
	RecLock("SX3",.F.)
	SX3->X3_F3 := "CC2DL2"
	MsUnLock()
EndIf

//Adiciona Validacao do CPF/CNPJ    
If SX3->(MsSeek("DUL_CGC") .And. X3_VALID <> "Vazio() .Or. TMSA450Vld()")
	RecLock("SX3",.F.)
	SX3->X3_VALID := "Vazio() .Or. TMSA450Vld()"
	MsUnLock()
EndIf

RestArea(aArea)

Return Nil
