#INCLUDE "AE_APVSOL.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AE_APVSOL_AP6ºAutor  ³Marcel Borges       º Data ³  26/12/07 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Mbrowse da Aprovacao da Solicitação de Viagem.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³AP6                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function AE_APVSOL()

Local cUsLogin		:= Alltrim(Substr(UsrRetName(__cUserID),1,TamSX3("LHT_LOGIN")[1]))
Local cCodUsr		:= ""
Private aCores
Private aRotina
Private cCadastro
Private _cPerg 	:= "VIA002"
Private _cFilSOl 	:= ""
Private _aIndexLHP	:= {}
Private bFiltraBrw	:= {|| Nil}

ChkTemplate("CDV")

// M - Marrom    -> Solicitação Iniciada
// D - Verde     -> Para Aprovação
// I - Amarela   -> Aguardando Aprovacao
// A - AZUL      -> Solicitação Aprovada
// P - PRETO     -> Solicitação Reprovada
// E - Laranja   -> Encaminhado
// B - Branco    -> Prestação de Contas sem Solicitação
// C - Vermelho  -> Respectivo acerto concluido
// Z - Cinza     -> Fechamento da Viagem

aCores := {	{ 'LHP_Flag1 = "M"', 'BR_MARROM'  	},;
			{ 'LHP_Flag = "D" .or. LHP_Flag1 = "D"', 'BR_VERDE'   	},;
			{ 'LHP_Flag = "I" .or. LHP_Flag1 = "I"', 'BR_AMARELO' 	},;
			{ 'LHP_Flag1 = "A"', 'BR_AZUL'    	},;
			{ 'LHP_Flag1 = "P"', 'BR_PRETO'   	},;
			{ 'LHP_Flag1 = "E"', 'BR_LARANJA' 	},;
			{ 'LHP_Flag1 = "K"', 'BR_PINK'		},;
			{ 'LHP_Flag1 = "B"', 'BR_BRANCO'  	},;
			{ 'LHP_Flag1 = "C"', 'BR_VERMELHO'	},;
			{ 'LHP_Flag1 = "Z"', 'BR_CINZA'   	} }

dbSelectArea('LHP')

aRotina := {{STR0001	,'PesqBrw'			,0, 1},; //"Pesquisa"
			{STR0002	,'T_AE_SV001(0)'	,0, 2},; //"Visualiza"
			{STR0003	,'T_AE_SV003(.F.)'	,0, 2},; //"Imprimir"
			{STR0004	,'T_AE_SV006(1)'	,0, 4},; //"Aprovador  1"
			{STR0005   	,'T_AE_SV006(2)'	,0, 5},; //"Aprovador  2"
			{STR0006	,'T_Cancela("D")'	,0, 6},; //"Cancelar"
			{STR0007	,'T_AE_AprovFin()'  ,0, 7},; //"Parametros"
			{STR0008	,'T_AE_FV002'		,0, 2} } //"Legenda"
cCadastro := STR0009  //"Departamento de Viagem"

CriaSX1()

dbSelectArea("LHT")
LHT->(dbSetOrder(4))
If LHT->(dbSeek(xFilial("LHT")+ cUsLogin))
	cCodUsr := LHT->LHT_CODMAT
Else
	Msgalert(STR0010)      //"Usuário não cadastrado como Colaborador/Aprovador"
    Return
Endif

If Pergunte(_cPerg,.T.)
	dbSelectArea("LHP")
	LHP->(dbSetOrder(1))
	If Mv_Par01 == 1 //"Para Aprovação"
		_cFilSOl := '(LHP->LHP_Flag == "D" .or. LHP->LHP_Flag1 == "D").And.'
	ElseIf Mv_Par01 == 2 //"Aguardando Ap."
		_cFilSOl := '(LHP->LHP_Flag == "I" .or. LHP->LHP_Flag1 == "I").And.'
	ElseIf Mv_Par01 == 3// "Aprovadas"
		_cFilSOl := 'LHP->LHP_Flag1 == "A".And.'
	ElseIf Mv_Par01 == 4 //"Encaminhadas"
		_cFilSOl := 'LHP->LHP_Flag1 == "E".And.'
	Endif
	_cFilSOl += '(dTos(LHP_EMISS)>="' + dTos(Mv_PAR02) + '" .And. dTos(LHP_EMISS)<="' + dTos(Mv_PAR03) + '" ).And.'
	_cFilSOl += '(dTos(LHP_SAIDA)>="' + dTos(Mv_PAR04) + '" .And. dTos(LHP_SAIDA)<="' + dTos(Mv_PAR05) + '" ).And.'
	_cFilSOl += '(Alltrim(LHP->LHP_SUPIMD) $ "' + AllTrim(cCodUsr) +  '" .OR. AllTrim(LHP->LHP_DGRAR)$ "' + AllTrim(cCodUsr) + '")'

	MsAguarde({ || LHPFilter() }, STR0011) //"Selecionando Viagens ..."
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	mBrowse(6, 1, 22, 75, "LHP",,,,,, aCores)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Finaliza o uso da funcao FilBrowse e retorna os indices padroes.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	EndFilBrw("LHP",_aIndexLHP)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Restaura a condicao de Entrada                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
EndIf	                       

Return

*--------------------------------------------------------------------------------------
Static Function LHPFilter()
*--------------------------------------------------------------------------------------

bFiltraBrw	:= {|| FilBrowse("LHP",@_aIndexLHP,@_cFilSOl)}
Eval(bFiltraBrw)

Return(.T.)

*--------------------------------------------------------------------------------------
Static Function CriaSX1()
*--------------------------------------------------------------------------------------

Local _aArSX1 := GetArea()
Local aPerg  := {}, _ni

Aadd(aPerg,{"01",STR0012,"mv_ch1","N",01,00,"C","mv_par01",STR0013,STR0014,STR0015,STR0016,STR0017,""}) //"Filtra já Emitidas ?"###"Para Aprovação"###"Aguardando Ap."###"Aprovadas"###"Encaminhadas"###"Sem Filtro"
Aadd(aPerg,{"02",STR0018,"mv_ch2","D",08,00,"G","mv_par02","","","","","",""}) //"Da Emissão         ?"
Aadd(aPerg,{"03",STR0019,"mv_ch3","D",08,00,"G","mv_par03","","","","","",""}) //"Ate Emissão        ?"
Aadd(aPerg,{"04",STR0020,"mv_ch4","D",08,00,"G","mv_par04","","","","","",""}) //"Da Partida         ?"
Aadd(aPerg,{"05",STR0021,"mv_ch5","D",08,00,"G","mv_par05","","","","","",""}) //"Ate Partida        ?"

DbSelectArea("SX1")
SX1->(dbSetOrder(1))
For _nI := 1 to Len(aPerg)
	If !MsSeek(SubStr(Alltrim(_cPerg) + Space(Len(SX1->X1_GRUPO)),1,Len(SX1->X1_GRUPO)) + aPerg[_nI][1])
		RecLock("SX1",.T.)
		SX1->X1_GRUPO    := _cPerg         // Chave de vinculo com o relatorio
		SX1->X1_ORDEM    := aPerg[_nI][1]  // Sequencia das perguntas no arquivo
		SX1->X1_PERGUNT  := aPerg[_nI][2]  // Pergunta por extenso
		SX1->X1_VARIAVL  := aPerg[_nI][3]  // Sequencia para perguntar na execussao
		SX1->X1_TIPO     := aPerg[_nI][4]  // Tipo do campo. Ex Numerico, Caracter, Data
		SX1->X1_TAMANHO  := aPerg[_nI][5]  // Tamanho do campo ate 20 posicoes
		SX1->X1_DECIMAL  := aPerg[_nI][6]  // Casas decimais se numerico
		SX1->X1_GSC      := aPerg[_nI][7]  // Get, Say, Combo
		SX1->X1_VAR01    := aPerg[_nI][8]  // Variavel que traz o valor do parametro
		SX1->X1_DEF01    := aPerg[_nI][9]  // Opcoes do combo com 15 posicoes
		SX1->X1_DEF02    := aPerg[_nI][10] // Opcoes do combo com 15 posicoes
		SX1->X1_DEF03    := aPerg[_nI][11] // Opcoes do combo com 15 posicoes
		SX1->X1_DEF04    := aPerg[_nI][12] // Opcoes do combo com 15 posicoes
		SX1->X1_DEF05    := aPerg[_nI][13] // Opcoes do combo com 15 posicoes
		SX1->X1_F3       := aPerg[_nI][14] // Alias da Pesquisa do F3. Ex "SA1"
		MsUnLock()
	EndIf
Next
RestArea(_aArSX1)

Return
