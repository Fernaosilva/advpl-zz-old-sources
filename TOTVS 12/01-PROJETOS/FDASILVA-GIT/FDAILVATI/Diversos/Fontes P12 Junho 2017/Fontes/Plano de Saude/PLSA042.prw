#include "PLSA480.CH"
#include "PLSMGER.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA042 ³ Autor ³ Tulio Cesar          ³ Data ³ 14.12.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Porte dos Procedimentos Medicos                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Advanced Protheus                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA042

PRIVATE aRotina   := MenuDef()
PRIVATE cCadastro := Fundesc()
PRIVATE cAlias    := "BW4"
PRIVATE nRecBW4   := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama funcao de Browse...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BW4->(DbSetOrder(1))
BW4->(mBrowse(ndLinIni,ndColIni,ndLinFin,ndColFin,cAlias))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA042MOV ³ Autor ³ Tulio Cesar       ³ Data ³ 14.12.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Porte dos Procedimentos Medicos                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ PLSA042()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Padrao do mBrowse                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                   
Function PLSA042MOV(cAlias,nReg,nOpc)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis da rotina...                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nOpca  
Private INCLUI := .F.
Private ALTERA := .F.
Private EXCLUI := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa rotina padrao de manutencao da base...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*
If     nOpc == K_Incluir
       nOpca := AxInclui(cAlias)
ElseIf nOpc == K_Alterar
       nOpca := AxAltera(cAlias,nReg,nOpc)
ElseIf nOpc == K_Excluir
       nOpca := AxDeleta(cAlias,nReg,nOpc)
Endif
*/
If nOpc == K_Incluir
	//INCLUSAO
	INCLUI := .T.
	ALTERA := .F.
	EXCLUI := .F.
	
	nRet   := AxInclui(cAlias,nReg,K_Incluir,,,,"PlsChvBW4(cAlias,nReg,nOpc)")     
ElseIf nOpc == K_Alterar
	//ALTERACAO
	INCLUI := .F.
	ALTERA := .T.
	EXCLUI := .F.
	
	nRet   := AxAltera(cAlias,nReg,K_Alterar,,,,,"PlsChvBW4(cAlias,nReg,nOpc)")   
	
ElseIf nOpc == K_Excluir
   nOpca := AxDeleta(cAlias,nReg,nOpc)
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Darcio R. Sporl       ³ Data ³22/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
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
Private aRotina := {	{ STRPL01  ,'AxPesqui'    , 0 , K_Pesquisar		,0 ,.F.},; 
											{ STRPL02 ,'AxVisual'    , 0 , K_Visualizar	,0 ,Nil},; 
											{ STRPL03    ,'PLSA042MOV'  , 0 , K_Incluir			,0 ,Nil},; 
											{ STRPL04    ,'PLSA042MOV'  , 0 , K_Alterar			,0 ,Nil},; 
											{ STRPL05    ,'PLSA042MOV'  , 0 , K_Excluir			,0 ,Nil} }   
											
Return(aRotina)
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsChvBW4 ºAutor  ³Microsiga           º Data ³  17/09/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funca de validacao das datas de Vigencia, chamada no       º±±
±±º          ³ botao de OK da Rotina Porte de Procedimentos Medicos.      º±±
±±º          ³ e no valid dos campos de Vigencias, BW4_VIGINI e BW4_VIGFINº±±
±±º          ³ Tabela - BW4 - Porte Procedimentos Medicos. 				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PlsChvBW4(cAlias,nReg,nOpc)
Local lRet    := .T.  
Local cQuery  := ""
Local cCodInt := M->BW4_CODOPE
Local cCodTab := M->BW4_CODTAB
Local cCodPrt := M->BW4_PORTE
Local nRecno  := BW4->(Recno())

//BW4_FILIAL, BW4_CODOPE, BW4_CODTAB, BW4_PORTE

If !(BW4->( FieldPos("BW4_VIGINI") ) > 0 .And. BW4->( FieldPos("BW4_VIGFIN") ) > 0)
	ExistChav("BW4",M->BW4_CODOPE+M->BW4_CODTAB+AllTrim(M->BW4_PORTE),1)
	
ElseIf BW4->( FieldPos("BW4_VIGINI") ) > 0 .And. BW4->( FieldPos("BW4_VIGFIN") ) > 0
	
	If nOpc == K_Incluir
		cQuery  := " SELECT  BW4_CODOPE, BW4_CODTAB, BW4_PORTE, "
		cQuery  += " BW4_VLRREA, BW4_VIGINI, BW4_VIGFIN , BW4.R_E_C_N_O_ AS REC  "
		cQuery  += " FROM "
		cQuery  +=  RetSqlName("BW4")+ " BW4 "
		cQuery  += " WHERE "
		cQuery  += "     BW4.BW4_FILIAL = '" + xFilial("BW4") + "' "
		cQuery  += " AND BW4.BW4_CODOPE = '" + cCodInt + "' "
		cQuery  += " AND BW4.BW4_CODTAB = '" + cCodTab + "' "
		cQuery  += " AND BW4.BW4_PORTE = '" + cCodPrt + "' "
		cQuery += "  AND BW4.D_E_L_E_T_ =' ' "
		
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),"TRBBW4",.T.,.T.)
		
	ElseIf nOpc == K_Alterar
		cQuery := " SELECT  BW4_CODOPE, BW4_CODTAB, BW4_PORTE, "
		cQuery += " BW4_VLRREA, BW4_VIGINI, BW4_VIGFIN, BW4.R_E_C_N_O_ AS REC "
		cQuery += " FROM "
		cQuery +=  RetSqlName("BW4")+ " BW4 "
		cQuery += " WHERE "
		cQuery += "     BW4.BW4_FILIAL = '" + xFilial("BW4") + "' "
		cQuery += " AND BW4.BW4_CODOPE = '" + cCodInt + "' "
		cQuery += " AND BW4.BW4_CODTAB = '" + cCodTab + "' "
		cQuery += " AND BW4.BW4_PORTE = '" + cCodPrt + "' "
		cQuery += " AND BW4.D_E_L_E_T_ =' ' "
		
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),"TRBBW4",.T.,.T.)
		
	EndIf
	
	If nOpc == K_Incluir
		
		While TRBBW4->(!EOF())
			If M->BW4_VIGINI == CTOD(" / / ") .And. M->BW4_VIGFIN == CTOD(" / / ")
				If M->BW4_CODTAB == TRBBW4->BW4_CODTAB .And. M->BW4_CODTAB == TRBBW4->BW4_CODTAB .And.;
					M->BW4_PORTE == TRBBW4->BW4_PORTE .And. Empty(TRBBW4->BW4_VIGINI) .And. Empty(TRBBW4->BW4_VIGFIN)
					ExistChav("BW4",M->BW4_CODOPE+M->BW4_CODTAB+AllTrim(M->BW4_PORTE),1)
					TRBBW4->(dbCloseArea())
					Return .F.
				Endif
			Endif
			TRBBW4->(dbSkip())
		EndDo

		TRBBW4->(dbGoTop())
		If TRBBW4->(EOF())
			If !M->BW4_VIGFIN == STOD(" / / ") .And. M->BW4_VIGINI > M->BW4_VIGFIN
				Aviso(STR0020,STR0021,{STR0022},2) //"Vigência Inicial"###"A vigência inicial deve ser menor ou igual a vigência final."###"Ok"
				lRet := .F.
				TRBBW4->(dbCloseArea())
				Return .F.
			EndIf
		Else
			While TRBBW4->(!EOF())

				If !M->BW4_VIGINI == STOD(" / / ") .OR. REC = nRecno
					If M->BW4_VIGINI <= STOD(TRBBW4->BW4_VIGFIN)  .OR. Empty(TRBBW4->BW4_VIGFIN  )   .AND. !Empty(M->BW4_VIGINI)
						Aviso(STR0020,STR0025,{STR0022},2) //"Vigência Inicial"###"A Data Incial da Nova Vigência Precisa ser Maior que a Data Final da Ultima Vigência!"###"Ok"
						lRet := .F.
						TRBBW4->(dbCloseArea())
						Return .F.
					EndIf
				EndIf
				
				If !M->BW4_VIGFIN == STOD(" / / ") .And. M->BW4_VIGINI > M->BW4_VIGFIN   
					Aviso(STR0020,STR0021,{STR0022},2) //"Vigência Inicial"###"A Vigência Inicial deve ser menor ou igual a Vigência Final."###"Ok"
					lRet := .F.
					TRBBW4->(dbCloseArea())
					Return .F.
				EndIf
				
				If !M->BW4_VIGINI == STOD(" / / ")
					If TRBBW4->BW4_CODOPE == cCodInt .And. TRBBW4->BW4_CODTAB == cCodTab .And. TRBBW4->BW4_PORTE == cCodPrt .And.;
						M->BW4_VIGINI >= STOD(TRBBW4->BW4_VIGINI) .And. M->BW4_VIGINI <= STOD(TRBBW4->BW4_VIGFIN)
						Aviso(STR0026,STR0027,{STR0022},2) //"Vigência Informada"###"Já existe um intervalo de data que compreende a data selecionada!"###"Ok"
						lRet := .F.
						TRBBW4->(dbCloseArea())
						Return .F.
					Endif
				Endif
				    
				If !M->BW4_VIGINI == STOD(" / / ")
					If TRBBW4->BW4_CODOPE == cCodInt .And. TRBBW4->BW4_CODTAB == cCodTab .And. TRBBW4->BW4_PORTE == cCodPrt .And.;
						(!Empty(TRBBW4->BW4_VIGINI) .AND. Empty(TRBBW4->BW4_VIGFIN)) /*.And. (Empty(TRBBW4->BW4_VIGFIN)*/ .Or. /*STOD(TRBBW4->BW4_VIGFIN) >= dDataBase) .OR.*/ (M->BW4_VIGINI < STOD(TRBBW4->BW4_VIGFIN))
						Aviso(STR0023,STR0024,{STR0022},2) //"Vigência em Aberto"###"Já existe uma Vigência em Aberto!"###"Ok"
						lRet := .F.
						TRBBW4->(dbCloseArea())
						Return .F.
					Endif
				Endif
				
				TRBBW4->(dbSkip())
			EndDo
			
		Endif
		
	ElseIf nOpc == K_Alterar
		
		While TRBBW4->(!EOF())
			If M->BW4_VIGINI == CTOD(" / / ") .And. M->BW4_VIGFIN == CTOD(" / / ")
				If M->BW4_CODTAB == TRBBW4->BW4_CODTAB .And. M->BW4_CODTAB == TRBBW4->BW4_CODTAB .And.;
					M->BW4_PORTE == TRBBW4->BW4_PORTE .And. Empty(TRBBW4->BW4_VIGINI) .And. Empty(TRBBW4->BW4_VIGFIN) .AND. REC <> nRecno 
					ExistChav("BW4",M->BW4_CODOPE+M->BW4_CODTAB+AllTrim(M->BW4_PORTE),1)
					TRBBW4->(dbCloseArea())
					
					Return .F.
				Endif
			Endif
			TRBBW4->(dbSkip())
		EndDo
		
		TRBBW4->(dbGoTop())
		While TRBBW4->(!EOF())
			If !Empty(TRBBW4->BW4_VIGINI) .And. !M->BW4_VIGINI == STOD(" / / ")
				If (Empty(TRBBW4->BW4_VIGFIN) /*.Or. M->BW4_VIGFIN >= dDataBase)*/ .And. REC <> nRecno)
					Aviso(STR0023,STR0024,{STR0022},2) //"Vigência em Aberto"###"Já existe uma Vigência em Aberto!"###"Ok"
					lRet := .F.
					TRBBW4->(dbCloseArea())
					Return .F.
				EndIf
			EndIf
			
			If !M->BW4_VIGINI == STOD(" / / ")
				If M->BW4_VIGINI <= STOD(TRBBW4->BW4_VIGFIN) .And. REC <> nRecno
					Aviso(STR0020,STR0025,{STR0022},2) //"Vigência Inicial"###"A Data Incial da Nova Vigência Precisa ser Maior que a Data Final da Ultima Vigência!"###"Ok"
					lRet := .F.
					TRBBW4->(dbCloseArea())
					Return .F.
				EndIf
			EndIf
			
			If !M->BW4_VIGFIN == STOD(" / / ") .And. M->BW4_VIGINI > M->BW4_VIGFIN
				Aviso(STR0020,STR0021,{STR0022},2) //"Vigência Inicial"###"A vigência inicial deve ser menor ou igual a vigência final."###"Ok"
				lRet := .F.
				TRBBW4->(dbCloseArea())
				Return .F.
			EndIf
			
			If !M->BW4_VIGINI == STOD(" / / ").And. REC <> nRecno
				If TRBBW4->BW4_CODOPE == cCodInt .And. TRBBW4->BW4_CODTAB == cCodTab .And. TRBBW4->BW4_PORTE == cCodPrt .And.;
					M->BW4_VIGINI >= STOD(TRBBW4->BW4_VIGINI) .And. M->BW4_VIGINI <= STOD(TRBBW4->BW4_VIGFIN)
					Aviso(STR0026,STR0027,{STR0022},2) //"Vigência Informada"###"Já existe um intervalo de data que compreende a data selecionada!"###"Ok"
					lRet := .F.
					TRBBW4->(dbCloseArea())
					Return .F.
				Endif
			Endif
			
			If !M->BW4_VIGINI == STOD(" / / ")
				If TRBBW4->BW4_CODOPE == cCodInt .And. TRBBW4->BW4_CODTAB == cCodTab .And.;
					TRBBW4->BW4_PORTE == cCodPrt .And. REC <> nRecno .And.;
					!Empty(TRBBW4->BW4_VIGINI) .And. (Empty(TRBBW4->BW4_VIGFIN) /*.Or. STOD(TRBBW4->BW4_VIGFIN) >= dDataBase*/)
					Aviso(STR0023,STR0024,{STR0022},2) //"Vigência em Aberto"###"Já existe uma Vigência em Aberto!"###"Ok"
					lRet := .F.
					TRBBW4->(dbCloseArea())
					Return .F.
				Endif
			Endif
			
			TRBBW4->(dbSkip())
		EndDo
	EndIf
EndIf

If Select("TRBBW4") > 0
	TRBBW4->( DbcloseArea())
EndIf

Return(lRet) 
