#INCLUDE "AE_FINAN_AP6.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AE_FINAN_AP6ºAutor  ³Willy / Armando     º Data ³  09/06/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Mbrowse da efetivação da Solicitação no Depto de Viagem.    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³AP6                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function AE_FINAN()

Local aOpcAdc		:= {}

Private aCores		:= {}
Private cCadastro	:= ""
Private _cPerg 	:= "FINAN1    "
Private _cFilSOl 	:= ""
Private _aIndexLHP	:= {}
Private bFiltraBrw := {|| Nil}
Private aRotina 	:= MenuDef()

ChkTemplate("CDV")

cCadastro := STR0001 //"Departamento de Viagem"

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
			{ 'LHP_Flag1 = "D"', 'BR_VERDE'   	},;
			{ 'LHP_Flag1 = "I"', 'BR_AMARELO' 	},;
			{ 'LHP_Flag1 = "A"', 'BR_AZUL'    	},;
			{ 'LHP_Flag1 = "P"', 'BR_PRETO'   	},;
			{ 'LHP_Flag1 = "E"', 'BR_LARANJA' 	},;
			{ 'LHP_Flag1 = "K"', 'BR_PINK'		},;
			{ 'LHP_Flag1 = "B"', 'BR_BRANCO'  	},;
			{ 'LHP_Flag1 = "C"', 'BR_VERMELHO'	},;
			{ 'LHP_Flag1 = "Z"', 'BR_CINZA'   	} }

dbSelectArea("LHP")

If ExistBlock("AE_FNMENU")
	aOpcAdc := ExecBlock("AE_FNMENU",.F.,.F.)
	If ValType(aOpcAdc) == "A"
		If !Empty(aOpcAdc) .AND. Len(aOpcAdc) >= 4
			aAdd(aRotina, aOpcAdc)
		Endif
	Endif
Endif

CriaSX1()

If Pergunte(_cPerg,.T.)
	dbSelectArea('LHP')
	dbSetOrder(1)
	If Mv_Par01 == 1
		_cFilSOl := 'LHP->LHP_Flag1 == "D".And.'
	ElseIf Mv_Par01 == 2
		_cFilSOl := 'LHP->LHP_Flag1 == "I".And.'
	ElseIf Mv_Par01 == 3
		_cFilSOl := 'LHP->LHP_Flag1 == "A".And.'
	ElseIf Mv_Par01 == 4
		_cFilSOl := 'LHP->LHP_Flag1 == "E".And.'
	Endif
	_cFilSOl += 'dTos(LHP_EMISS)>="'+dTos(Mv_PAR02)+'" .And. dTos(LHP_EMISS)<="'+dTos(Mv_PAR03)+'" .And.'
	_cFilSOl += 'dTos(LHP_SAIDA)>="'+dTos(Mv_PAR04)+'" .And. dTos(LHP_SAIDA)<="'+dTos(Mv_PAR05)+'"'
	
	MsAguarde({ || LHPFilter() }, "Selecionando Viagens ...")
	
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


*--------------------------------------------------------------------------------------
Static Function LHPFilter()
*--------------------------------------------------------------------------------------

bFiltraBrw	:= {|| FilBrowse("LHP",@_aIndexLHP,@_cFilSOl)}
Eval(bFiltraBrw)

Return(.T.)
*--------------------------------------------------------------------------------------


*--------------------------------------------------------------------------------------
Static Function CriaSX1()
*--------------------------------------------------------------------------------------

Local _aArSX1 := GetArea()
Local aPerg  := {}, _ni


Aadd(aPerg,{"01",STR0002,"mv_ch1","N",01,00,"C","mv_par01",STR0003,STR0004,STR0005,STR0006,STR0007,""}) //"Filtra já Emitidas ?"###"Para Aprovação"###"Aguardando Ap."###"Aprovadas"###"Encaminhadas"###"Sem Filtro"
Aadd(aPerg,{"02",STR0008,"mv_ch2","D",08,00,"G","mv_par02","","","","","",""}) //"Da Emissão         ?"
Aadd(aPerg,{"03",STR0009,"mv_ch3","D",08,00,"G","mv_par03","","","","","",""}) //"Ate Emissão        ?"
Aadd(aPerg,{"04",STR0010,"mv_ch4","D",08,00,"G","mv_par04","","","","","",""}) //"Da Partida         ?"
Aadd(aPerg,{"05",STR0011,"mv_ch5","D",08,00,"G","mv_par05","","","","","",""}) //"Ate Partida        ?"

DbSelectArea("SX1")
DbSetOrder(1)
For _nI := 1 to Len(aPerg)
	If !MsSeek(_cPerg + aPerg[_nI][1])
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
*--------------------------------------------------------------------------------------


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Ana Paula N. Silva     ³ Data ³08/12/06 ³±±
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
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados     ³±±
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

aRotina := {{STR0012		,'PesqBrw'				,0, 1},; //"Pesquisa"
			{STR0013		,'T_AE_SV001(0)'		,0, 2},; //"Visualiza"
			{STR0014		,'T_AE_SV003(.F.)'		,0, 2},; //"Imprimir"
			{STR0015		,'T_AE_SV001(4)'		,0, 4},; //"Aprovação"
			{STR0016		,'T_AE_FV001(_cFilSOl)'	,0, 4},; //"Encaminhar"
			{STR0017		,'T_Cancela("D")'		,0, 4},; //"Cancelar"
			{STR0018		,'T_AE_AprovFin()'     	,0, 4},; //"Parametros"
			{STR0019		,'T_AE_FV002'			,0, 2, ,.F.} } //"Legenda"
			
Return(aRotina)                                                                                                   
