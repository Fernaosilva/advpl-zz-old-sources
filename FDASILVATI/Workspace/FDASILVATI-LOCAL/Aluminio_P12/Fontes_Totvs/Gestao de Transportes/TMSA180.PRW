#INCLUDE "Tmsa180.ch"
#include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSA180  ³ Autor ³ Patricia A. Salomao   ³ Data ³13.07.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Coleta automatica                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TmsA180( lTmsJob, lEnd )

Local aAreaAnt	:= GetArea()
Local aAreaDUE	:= {}
Local aDayStr	:= { 'DUE_COLDOM', 'DUE_COLSEG', 'DUE_COLTER', 'DUE_COLQUA', 'DUE_COLQUI', 'DUE_COLSEX', 'DUE_COLSAB' }
Local cCdrOri	:= GetMv('MV_CDRORI')
Local cCondicao := ''
Local cIndDUE	:= ''
Local cSeek		:= ''
Local lRet		:= .F.
Local nIndDUE	:= 0
Local nCntFor	:= 0
Local lNaoGera	:= .F.
Local lVer811	:= DT8->(FieldPos('DT8_CODPRO'))>0
Local cFilOld   := cFilAnt
Local cCdrOld  := cCdrOri
Local nSizeFil := 2       

//-- Pontos de entrada
Local lTmsA1801 := ExistBlock( 'TMSA1801' )		//-- Permite filtrar os contratos       
Local lTm180Fim := ExistBlock( 'TM180FIM' )
Local lTMA180FIL := ExistBlock( 'TMA180FIL' )

Private aPedido:= {}
Private Inclui	:= .T.

DEFAULT lTmsJob:= .F.
DEFAULT lEnd	:= .F.

aHeader := {}
aCols   := {}
AjustaHelp()
                    
If Empty(cCdrOri)
	Help("",1,"TMSA05009")  //-- O Parametro MV_CDRORI esta vazio
	Return .F.
EndIf
cCondicao += 'DUE_FILIAL == "'+xFilial("DUE")+'" .And. '
cCondicao += aDayStr[ DOW( dDataBase ) ] + ' == "1" .And. '
cCondicao += 'DUE_TIPCOL == "2"'

If	lTmsA1801
	cCondicao := ExecBlock('TMSA1801',.F.,.F.,cCondicao)
EndIf

DbSelectArea('DUE')
DbSetOrder( 1 )
cIndDUE := CriaTrab( Nil, .F. )
IndRegua('DUE', cIndDUE, IndexKey(), , cCondicao,STR0001 , !lTmsJob )  //'Selecionando Registros...'
nIndDUE := RetIndex('DUE')
DbSetOrder( nIndDUE + 1 )

If !lTmsJob
	ProcRegua( DUE->( RecCount() ) )
EndIf

If	lVer811
	SX3->(DbSetOrder(1))
	SX3->(MsSeek('DUM'))
	While SX3->( ! Eof() .And. SX3->X3_ARQUIVO == 'DUM' )
		If SX3->(X3USO(X3_USADO) .And. cNivel >= SX3->X3_NIVEL)
			AAdd(aHeader,{TRIM(SX3->(X3Titulo())), SX3->X3_CAMPO, SX3->X3_PICTURE,;
			SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VALID,;
			SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT } )
		EndIf
		SX3->(DbSkip())
	EndDo
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria a Trava com o Nome 'DT5'. Se algum usuario estiver incluindo Tabelas de     ³
//³ Coleta automatica, a rotina de 'Gera Coleta automatica' nao podera ser executada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LockByName("DT5",.T.,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se a rotina de 'Gera Coleta automatica' estiver sendo executada, nao sera permitida  ³
//³ a inclusao Coleta automatica                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !LockByName("DT5",.T.,.F.)
	Help("",1,"TMSA18001") //--A Inclusao de Coleta automatica nao podera ser efetuada, pois existe outro usuario gerando Coleta automatica
	UnLockByName("DT5",.T.,.F.) //-- Libera Lock
	Return( .F. )
EndIf

DUE->( DbGoTop() )
While	DUE->( ! Eof() .And. ! lEnd )

	If lTMA180FIL   
		If FindFunction("FWSizeFilial")
			nSizeFil := FWSizeFilial()
		EndIf
		
		cRetPE:= ExecBlock('TMA180FIL',.F.,.F.,DUE->DUE_CDRSOL)
		If !Empty(cRetPE) .And. Valtype(cRetPE) == "C"
			cFilAnt:= Substr(cRetPE,1,nSizeFil)
               
			If Len(AllTrim(cRetPE)) > nSizeFil
				cCdrOri:= Substr(cRetPE ,(nSizeFil+1),Len(DUE->DUE_CDRSOL))		
			EndIf 
		EndIf	
	EndIf

	If !lTmsJob
		IncProc()
	EndIf
		
	//-- Nao permite incluir mais de uma Coleta por dia do mesmo solicitante
	DT5->(dbSetOrder(2))
	If DT5->(dbSeek(xFilial("DT5")+DUE->DUE_DDD+DUE->DUE_TEL+DTOS(dDataBase) ))
		Do While !Eof() .And. DT5->(DT5_FILIAL+DT5_DDD+DT5_TEL+DTOS(DT5_DATSOL) ) == ;
				DUE->(xFilial('DT5')+DUE_DDD+DUE->DUE_TEL+DTOS(dDataBase) )
		    If DT5->DT5_STATUS == '9'
		       DT5->(dbSkip())
	    	   Loop
		    EndIf  
		    lNaoGera := .T.    
		    Exit
		EndDo       
		If lNaoGera 
			DUE->(dbSkip())
			Loop	
		EndIf	
	EndIf
	lRet := .T. 

	aAreaDUE := DUE->( GetArea() )
	
	//-- Grava status da solicitacao de frete
	RegToMemory('DT5',.T.)
	
	If !(TMSA460PrvCol()) // Calcula a data/hora de previsao de coleta.
		Exit
	EndIf

	M->DT5_TIPCOL 	:= StrZero( 2, Len( DUE->DUE_TIPCOL ) )
	M->DT5_DDD	  	:= DUE->DUE_DDD
	M->DT5_TEL		:= DUE->DUE_TEL
	M->DT5_CDRORI 	:= cCdrOri
	M->DT5_TIPTRA 	:= DUE->DUE_TIPTRA

	If	! lVer811
		M->DT5_CODPRO 	:= DUE->DUE_CODPRO
		M->DT5_CODEMB 	:= DUE->DUE_CODEMB
    
		aHeader := {}
		aCols   := {}

		TMSFillGetDados( 3, 'DUM', 1, xFilial('DUM') + M->DT5_FILORI + M->DT5_NUMSOL, { || DUM->DUM_FILIAL + DUM->DUM_FILORI + DUM->DUM_NUMSOL } )
    
		aEval(aCols, {|x| x[Len(x)] := .T. }) //Deletar os Itens do aCols para nao Gerar DUM
	Else
		aCols	:= {}
		DVJ->(DbSetOrder(1))
		DVJ->(MsSeek(cSeek := xFilial('DVJ')+DUE->DUE_DDD+DUE->DUE_TEL))
		While DVJ->( ! Eof() .And. DVJ->DVJ_FILIAL+DVJ->DVJ_DDD+DVJ->DVJ_TEL == cSeek )
			//-- Inserir uma linha em branco no aCols
			AAdd(aCols,Array(Len(aHeader)+1))
			For nCntFor := 1 To Len(aHeader)
				aCols[Len(aCols),nCntFor] := CriaVar(aHeader[nCntFor,2])
			Next
			aCols[Len(aCols),Len(aHeader)+1] := .F.
			//-- Inserir no aCols os Produtos informados no Cadastro de Solicitantes
			GdFieldPut('DUM_ITEM'	,StrZero(Len(aCols),Len(DUM->DUM_ITEM)),Len(aCols))
			GdFieldPut('DUM_CODPRO'	,DVJ->DVJ_CODPRO,Len(aCols))
			GdFieldPut('DUM_CODEMB'	,DVJ->DVJ_CODEMB,Len(aCols))
			DVJ->(dbSkip())
		EndDo
	EndIf
	
	//-- Rotina de gravacao da solicitacao de coleta.
	TmsA460Grava( 3, .T. )
	
	RestArea( aAreaDUE )
	
	If lTMA180FIL
		cFilAnt := cFilOld
		cCdrOri := cCdrOld
	EndIf	
	
	DUE->( DbSkip() )                                                    
EndDo

If lTMA180FIL
	cFilAnt := cFilOld
	cCdrOri := cCdrOld
EndIf	

If	File( cIndDUE + OrdBagExt() )
	DbSelectArea('DUE')
	DbClearFilter()
	Ferase( cIndDUE + OrdBagExt() )
EndIf
RetIndex('DUE')

If	lTmsJob
	If	lRet
		Conout(repl('-',80))
		Conout(STR0002) 	 //'Ordens de Coleta geradas com sucesso ...'
		Conout(repl('-',80))
	ElseIf	! lRet
		Conout(repl('-',80))
		Conout(STR0003) 			 //'Nao foi gerada nenhuma Ordem de Coleta ...'
		Conout(repl('-',80))
	EndIf
Else
	If	lRet
		Aviso( STR0004,STR0002,{'Ok'})  //'Atencao'###'Ordens de Coleta geradas com sucesso ...'
	Else
		Aviso( STR0004,STR0003,{'Ok'}) //'Atencao'###'Nao foi gerada nenhuma Ordem de Coleta ...'
	EndIf
EndIf
                                 
If lTm180Fim
	ExecBlock('TM180FIM',.F.,.F.)
EndIf

UnLockByName("DT5",.T.,.F.) //-- Libera Lock
RestArea( aAreaAnt )
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSA180A ³ Autor ³Patricia A. Salomao    ³ Data ³13.07.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Coleta automatica - Chamado do menu do sistema TMS         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TmsA180A()

Local aSays			:= {}
Local aButtons		:= {}
Local lRet			:= .T.

Private cCadastro	:= STR0005 //'Coleta Automatica'

Aadd( aSays, STR0006 )  //'Este programa tem como objetivo, gerar ordens de coleta baseando-se no Tipo de'
Aadd( aSays, STR0007 )  //'Coleta e nos dias informados na pasta ( Coleta ) no cadastro de Solicitantes.'

Aadd( aButtons, { 1, .T., {|o| lRet := TmsA180Prc(), o:oWnd:End() } } )
Aadd( aButtons, { 2, .T., {|o| o:oWnd:End() } } )

FormBatch( cCadastro, aSays, aButtons )
	
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsA180Prc³ Autor ³ Patricia A. Salomao   ³ Data ³13.07.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Executa o processamento da rotina                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TmsA180Prc()

Local lRet	:= .T.

Processa( {|lEnd| lRet := TmsA180( .F., @lEnd ) }, cCadastro, STR0008 , .T. )  //'Aguarde...'

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSA180B ³ Autor ³ Patricia A. Salomao   ³ Data ³13.07.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Coleta automatica - Chamado via JOB                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TmsA180B()

Return( TmsA180( .T. ) )
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao:    ³ AjustaHelp   ³ Autor:³ Alex Amaral          ³Data: ³19/06/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao: ³Ajusta os Helps                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³AjustaHelp()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros:³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno:   ³Nenhum                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaHelp()
//-- Estrutura para aHelp e aSolucao:
//-- Elemento 1 = Portugues
//-- Elemento 2 = Ingles
//-- Elemento 3 = Espanhol
Local aHelp := {}

//-- Help's:
AAdd( aHelp,{"A Inclusao de Coleta automatica nao", "podera ser efetuada, pois existe outro", "usuario gerando Coleta automatica"})
AAdd( aHelp,{"A Inclusao de Coleta automatica nao", "podera ser efetuada, pois existe outro", "usuario gerando Coleta automatica"} )
AAdd( aHelp,{"A Inclusao de Coleta automatica nao", "podera ser efetuada, pois existe outro", "usuario gerando Coleta automatica"} )
PutHelp('PTMSA18001', aHelp[1], aHelp[2], aHelp[3], .F.)

Return