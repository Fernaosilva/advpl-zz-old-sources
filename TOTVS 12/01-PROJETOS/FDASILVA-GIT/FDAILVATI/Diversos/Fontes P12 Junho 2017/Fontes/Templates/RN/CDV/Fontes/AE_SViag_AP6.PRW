#INCLUDE "AE_SViag_AP6.ch"
#INCLUDE "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AE_SVIAG  ºAutor  ³Armando / Willy     º Data ³  09/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Mbrowse da Solicitação de Viagem Nacional e Internacional.º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function AE_SViag()

Local lLHPFIL := ExistBlock("LHPFIL")
Local cFil := "" 
Local aOpcAdc		:= {}

Private aCores,cCadastro

chktemplate("CDV")

// D - Verde     -> Montando Solicitacao
// I - Amarela   -> Encaminhado para Aprocação via Workflow
// A - AZUL      -> Solicitacao Aprovada
// P - PRETO     -> Solicitacao Reprovada
// M - MARROM    -> Aguardando Depto de Viagens
// E - Laranja   -> Liberado para Prestação de Contas
// B - BRANCO    -> Prestação de Contas sem Solicitacao
// C - Vermelho  -> Respectivo acerto Concluido
// Z - Cinza     -> Fechamento da Viagem


aCores := {	{ 'LHP_Flag = "D" ', 'BR_VERDE'   	},;
			{ 'LHP_Flag = "I" ', 'BR_AMARELO' 	},;
			{ 'LHP_Flag = "A" ', 'BR_AZUL'    	},;
			{ 'LHP_Flag = "P" ', 'BR_PRETO'   	},;
			{ 'LHP_Flag = "M" ', 'BR_MARROM'  	},;
			{ 'LHP_Flag = "E" ', 'BR_LARANJA' 	},;
			{ 'LHP_Flag = "B" ', 'BR_BRANCO'  	},;
			{ 'LHP_Flag = "C" ', 'BR_VERMELHO'	},;
			{ 'LHP_Flag = "K" ', 'BR_PINK'	  	},;
			{ 'LHP_Flag = "Z" ', 'BR_CINZA'   	} }

Private aRotina := MenuDef()

cCadastro := STR0001 //"Solicitação de Viagem"

//Ajustar consultas padrao, caso necessario
AjustaSXB("LHT","LHTAPR","(LHT->LHT_SITFOL <> 'D' .OR. LHT->LHT_SITFOL <> 'T') .AND. (LHT->LHT_FLAGAP = '1' .OR. LHT->LHT_APFIN = '1')")

If ExistBlock("AE_SVMENU")
	aOpcAdc := ExecBlock("AE_SVMENU",.F.,.F.,{aRotina})
	If ValType(aOpcAdc) == "A" .And. Len(aOpcAdc) > 0
		aRotina := aClone(aOpcAdc)
	Endif
Endif

dbSelectArea('LHP')
LHP->(DbSetOrder(2))

If lLHPFIL 
	cFil := Execblock("LHPFIL",.F.,.F.,__cUserID)
	If !Empty(cFil)
		DbSetFilter({||&(cFil)},cFil)
	EndIf	
EndIf

mBrowse(6, 1, 22, 75, "LHP",,,,,, aCores)

If lLHPFIL 
	DBClearFilter()
EndIf

Return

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

Local aRotina := {	{STR0002, 	'AxPesqui',        	0, 1},; //"Pesquisa"
				{STR0003,	'T_AE_SV001(0)',	0, 2},; //"Visualiza"
				{STR0004,  	'T_AE_SV001(1)',    0, 3},; //"Incluir"
				{STR0005,  	'T_AE_SV001(2)', 	0, 4},; //"Alterar"
				{STR0006,  	'T_AE_SV001(3)',   	0, 5},; //"Excluir"
				{STR0007, 	'T_AE_SV003(.T.)', 	0, 6},; //"Imprimir"
				{STR0008,	'T_AE_SV001(4)',    0, 7},; //"Aprovação"
				{STR0009,   	'T_AE_SV001(5)', 	0, 8},; //"Copiar"
				{STR0010,   	'T_Cancela("S")', 	0, 9},; //"Cancelar"
				{STR0011,  	'T_AE_SV005',      	0, 10, ,.F.}} //"Legenda"

Return(aRotina)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjusteSXB ºAutor ³Pablo Gollan Carrerasº Data ³  26/01/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³AE_SVIAG                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSXB(cAliasOr,cAliasDest,cFiltro)

Local aAreaXB	:= SXB->(GetArea())
Local lRet		:= .T.
Local aCampos	:= {}
Local ni		:= 0       
Local aStru		:= {}
Local nPos		:= 0
Local nRecno	:= 0

dbSelectArea("SXB")
SXB->(dbSetOrder(1))
If !SXB->(dbSeek(cAliasDest))
	If SXB->(dbSeek(cAliasOr))
		//Montando a lista de campos / valores
		aStru := SXB->(dbStruct())
		Do While !SXB->(Eof()) .AND. AllTrim(SXB->XB_ALIAS) == cAliasOr
			nRecno := SXB->(Recno())
			aCampos := Array(0)
			For ni := 1 to Len(aStru)
				aAdd(aCampos,{aStru[ni][1],SXB->(FieldGet(FieldPos(aStru[ni][1])))})
			Next ni	
			Do Case 
				Case SXB->XB_TIPO == "6" //Filtro       
					Reclock("SXB",.T.,.T.)
					SXB->XB_ALIAS := cAliasDest					
					For ni := 2 to Len(aCampos)
						nPos := SXB->(FieldPos(aCampos[ni][1]))
						If aCampos[ni][1] == "XB_CONTEM"
							FieldPut(nPos,cFiltro)
						Else
							FieldPut(nPos,aCampos[ni][2])
						Endif
					Next ni  
					MsUnlock()
				Otherwise
					Reclock("SXB",.T.,.T.)
					SXB->XB_ALIAS := cAliasDest				
					For ni := 2 to Len(aCampos)
						nPos := SXB->(FieldPos(aCampos[ni][1]))
						FieldPut(nPos,aCampos[ni][2])
					Next ni
					MsUnlock()
			EndCase               
			SXB->(dbGoto(nRecno))
			SXB->(dbSkip())
		EndDo
	Endif
Else
	//Verificar filtro
	If SXB->(dbSeek(cAliasDest + "6"))
		If SXB->XB_CONTEM # cFiltro
			Reclock("SXB",.F.,.T.)
			SXB->XB_CONTEM := cFiltro
			MsUnlock()
		Endif
	Endif
Endif                                      
RestArea(aAreaXB)

Return lRet
				
