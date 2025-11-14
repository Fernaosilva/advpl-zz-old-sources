#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSCTBR   ºAutor  ³IP Saude            º Data ³  13/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Programa para alteracao da competencia dos lancamentos con- º±±
±±º          ³tabeis de faturamento, conforme necessidade.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteracoes³Estruturacao para config. de datas, checagem e parametriza- º±±
±±º          ³coes da rotina. Roger Cangianeli - 02/05/06.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Contabilizacao ANS                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLSCTBR()

// Inicializa variaveis
Local nTpContab, nTpCart, cMsg, cMsg1, cMsg2, cMsg3, nCtbFil, cCadastro, nOpca

// Variaveis fixas utilizadas para o reprocessamento
Local aSays		:= {}
Local aButtons	:= {}
LOCAL cDbTipo  := AllTrim(TCGetDB())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³INICIALIZA PARAMETROS:                                                                    ³
//³MV_YCTPL12 -> Parametro dos lancamentos / sequencias que serao modificados com a nova data³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Private cLanctos	:= GetNewPar('MV_YCTPL12','P01/001;P01/004')

Private cMoeda	:= '01'
Private cTpSald	:= '1'
Private lMoedaEsp	:= .T.
Private _dNewDate	:= dDataBase
Private _lExisLct	:= .F.
Private _dDataDe, _dDataAte, _dIniProc, _dFimProc, aArea, aAreaCT2, cFilDe, cFilAte
Private LanceiCtb	:= .F.		// Necessário declarar para acionamento da FA370Processa() - 27/03/08

// Obs: este array aRotina foi inserido apenas para permitir o
// funcionamento das rotinas internas do advanced.
Private aRotina:={ 	{ 'Localizar',"AxPesqui" , 0 , 1},;  //"Localizar"
{ 'Pagar',"fA100Pag" , 0 , 3},;  //"Pagar"
{ 'Receber',"fA100Rec" , 0 , 3},;  //"Receber"
{ 'Excluir',"fA100Can" , 0 , 5},;  //"Excluir"
{ 'Transferir',"fA100Tran", 0 , 3},;  //"Transferir"
{ 'Classificar',"fA100Clas", 0 , 5} }  //"Classificar"
ITEM		:= ""
aArea	:= GetArea()
aAreaCT2:= CT2->(GetArea())

cMsg 	:= 'Esta rotina é para a contabilização de contas a receber e a pagar '
cMsg1	:= 'de títulos do PLS, revertendo a competência destes.'
cMsg2	:= 'Deseja continuar?'

If Aviso('Contabilização Off Line',cMsg+cMsg1+cMsg2,{"Prosseguir","Cancelar"},1,"Escolha") == 2	// !MsgYesNo(cMsg+cMsg1+cMsg2+cMsg3)
	Return
EndIf

// Solicita parametros para a contabilizacao
Pergunte("FIN370",.T.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Esta rotina especifica deve ser utilizada somente para contabilizacao³
//³de contas a receber, contabilizando pela data de emissao.            ³
//³Se nao atender essas parametrizacoes, será informado e abortado o    ³
//³processamento.                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// MV_PAR01 - Mostra lanctos? - NAO UTILIZADO
// MV_PAR02 - Aglutina lanctos? - NAO UTILIZADO
nTpContab	:= MV_PAR03		// Contabiliza: 1-> pela emissao / 2-> pela database
_dDataDe	:= MV_PAR04		// Data de?
_dDataAte	:= MV_PAR05		// Data ate?
nTpCart		:= MV_PAR06		// Tipo de Carteira: 1-> Receber / 2-> Pagar / 3-> Cheque / 4-> Todas
// MV_PAR07 - Contabiliza baixas - NAO UTILIZADO
nCtbFil		:= MV_PAR08		// Considera filiais: 1-> Sim / 2-> Nao
cFilDe		:= MV_PAR09		// Filial de?
cFilAte		:= MV_PAR10		// Filial Ate?
// MV_PAR11 - Atualiza sinteticas - NAO UTILIZADO
// MV_PAR12 - Separa por? - NAO UTILIZADO
// MV_PAR13 - Contabiliza Bordero? - NAO UTILIZADO

// Verifica e aborta o processo, se for o caso
If nTpContab <> 1 .or. nTpCart > 2
	Aviso('Contabilização Off Line',cMsg,{"Cancelar"},1,"Configuração Inadequada")
	Return
EndIf

// Verifica e anula parametrizacao de filiais, se for o caso
If nCtbFil == 1
	cFilDe	:= ''
	cFilAte	:= 'ZZ'
EndIf

cCadastro	:= 'Contabilizando faturamento...'
nOpca		:= 0
// Executa a rotina de contabilizacao diretamente, evitando que o usuario
// altere as parametrizacoes.
AADD(aSays,cMsg)
AADD(aSays,cMsg1)
AADD(aSays,cMsg2)
//AADD(aSays,cMsg3)
//AADD(aButtons, { 5,.T.,{|| Pergunte("FIN370",.T. ) } } ) - Botao desabilitado
AADD(aButtons, { 1,.T.,{|o| nOpca:= 1,o:oWnd:End()}} )
AADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }} )
FormBatch( cCadastro, aSays, aButtons )

If nOpcA == 1
	//	SaveInter()
	Processa({|lEnd| FA370Processa()})  // Chamada da funcao de Contabilizacao Off-Line
	MsAguarde({|| fProc1(_dDataDe, _dDataAte) }, "Checando existência de lançamentos a reverter...", "", .T.)
	//	RestInter()
EndIf

RestArea(aAreaCT2)
RestArea(aArea)
Return()


// Função estática que verifica se existe lançamentos a reverter, e aciona a reversão se existir.
Static Function fProc1(_dDataDe, _dDataAte)

Local cQuery

MsProcTxt("Selecionando registros... ")
ProcessMessages()

// Executa query para verificar se existe dados a alterar
cQuery	:= "SELECT CT2_DATA FROM "+RetSqlName("CT2")+" "
//cQuery	+= "WHERE D_E_L_E_T_ = '' AND SUBSTRING(CT2_ORIGEM,1,7) IN ("+FormatIn(cLanctos,';')+") "
cQuery	+= "WHERE D_E_L_E_T_ = ' ' AND CT2_ATIVCR = 'REVERTEPLS' "
cQuery	+= "AND CT2_ORIGEM LIKE '%"+Subs(cUsuario,7,15)+"%' "
cQuery	+= "AND CT2_DATA >= '"+DtoS(_dDataDe)+"' AND CT2_DATA <= '"+DtoS(_dDataAte)+"' "
cQuery	:= ChangeQuery(cQuery)
PlsQuery(cQuery,'TRB')

dbSelectArea('TRB')
dbGoTop()
If EOF()
	dbCloseArea()
	RestArea(aAreaCT2)
	RestArea(aArea)
	Return
EndIf
dbCloseArea()

// Chama tela para pergunta de data do lancamento
_dNewDate	:= fPergData()

MsProcTxt("Atualizando registros... ")
ProcessMessages()

// Verifica se abortou ou se deve reverter lançamentos
If _dNewDate == CtoD('')
	// Executa query para atualizacao do campo controle de reversão para não reverter futuramente
	cQuery	:= "UPDATE "+RetSqlName("CT2")+" SET CT2_ATIVCR = 'NAO REVERTIDO PLS' "
	cQuery	+= "WHERE D_E_L_E_T_ = ' ' AND CT2_ATIVCR = 'REVERTEPLS' "
	cQuery	+= "AND CT2_ORIGEM LIKE '%"+Subs(cUsuario,7,15)+"%' "
	cQuery	+= "AND CT2_DATA >= '"+DtoS(_dDataDe)+"' AND CT2_DATA <= '"+DtoS(_dDataAte)+"' "
	TcSqlExec(cQuery)
	
Else
	// Atualiza o campo CT2_DATA a partir do campo criado no CT2
	MsAguarde({|| fProc2() }, "Ajustando datas de competencia...", "", .T.)
	
EndIf

_dIniProc	:= IIf( (IIf(_dNewDate < _dDataDe, _dNewDate, _dDataDe )) < _dDataAte, (IIf(_dNewDate < _dDataDe, _dNewDate, _dDataDe )), _dDataAte )
_dFimProc	:= IIf( (IIf(_dNewDate > _dDataDe, _dNewDate, _dDataDe )) > _dDataAte, (IIf(_dNewDate > _dDataDe, _dNewDate, _dDataDe )), _dDataAte )

Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcao de processamento para regravacao da data nos lancamentos contabeis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function fProc2()

Local cSQL, aDocs, nInd, cDoc, aDocMud, cIdent, cItNew

aDocs := {}
aDocMud	:= {}			// Documentos que foram modificados (RC)

cSql 	:= "SELECT CT2_FILIAL, CT2_DATA, CT2_LOTE, CT2_SBLOTE, CT2_DOC, R_E_C_N_O_ AS RECCT2 "
cSql	+= "FROM " + RetSQLName("CT2") +" "
cSql	+= "WHERE D_E_L_E_T_ = ' ' AND CT2_ATIVCR = 'REVERTEPLS' "
cSql	+= "AND CT2_ORIGEM LIKE '%"+Subs(cUsuario,7,15)+"%' "
cSql	+= "AND CT2_DATA >= '"+DtoS(_dDataDe)+"' AND CT2_DATA <= '"+DtoS(_dDataAte)+"' "
cSql	:= ChangeQuery(cSql)
PlsQuery(cSql, "TrbCT2")

// Altera indice do CT2 para pesquisa e utilizacao na query
CT2->(dbSetOrder(1))

TrbCT2->(DbGoTop())
Do While !TrbCT2->(Eof())
	
	MsProcTxt("Processando " + StrZero(TrbCT2->RECCT2, 6, 0) + "... ")
	ProcessMessages()
	
	nInd := aScan(aDocs, { |x| x[1] == TrbCT2->CT2_FILIAL .And. DtoS(x[2]) == DtoS(TrbCT2->CT2_DATA) .And. ;
	x[3] == TrbCT2->CT2_LOTE .And. x[4] == TrbCT2->CT2_SBLOTE  })
	
	If nInd == 0
		If CT2->(dbSeek(TrbCT2->CT2_FILIAL+DtoS(TrbCT2->CT2_DATA)+TrbCT2->CT2_LOTE+TrbCT2->CT2_SBLOTE,.F.))
			// Query de resposta do ultimo documento
			cSql 	:= "SELECT MAX(CT2_DOC) AS MAXIMO "
			cSql	+= "FROM " + RetSQLName("CT2") + " WHERE D_E_L_E_T_ = ' ' AND CT2_DATA = '"+DtoS(TrbCT2->CT2_DATA) +"' "
			cSql	+= "AND CT2_FILIAL = '"+TrbCT2->CT2_FILIAL+"' AND CT2_LOTE = '"+TrbCT2->CT2_LOTE+"' "
			cSql	+= "AND CT2_SBLOTE = '"+TrbCT2->CT2_SBLOTE+"' "
			cSql	:= ChangeQuery(cSql)
			PlsQuery(cSql, "TB2CT2")
			cDoc   := SomaIt(TB2CT2->MAXIMO)
			dbCloseArea()
		Else
			cDoc   := "000001"
		EndIf
		
		aAdd(aDocs, { TrbCT2->CT2_FILIAL, TrbCT2->CT2_DATA, TrbCT2->CT2_LOTE, TrbCT2->CT2_SBLOTE, cDoc, "000" })
		nInd := Len(aDocs)
		
	ElseIf aDocs[nInd, 6] > '998'
		aDocs[nInd, 5]	:= SomaIt(aDocs[nInd, 5])
		cDoc			:= aDocs[nInd, 5]
		aDocs[nInd, 6]	:= '000'
		
	EndIf
	
	CT2->(DbGoTo(TrbCT2->RECCT2))
	
	// Tratamento a documentos que foram modificados - Roger C. - 17/05/06
	If CT2->CT2_DOC <> aDocs[nInd, 5] .OR. CT2->CT2_DATA <> aDocs[nInd, 2]
		
		// Acrescento numeracao de linha
		aDocs[nInd, 6]   := SomaIt(aDocs[nInd, 6])
		
		// Adiciono documento modificado
		If aScan( aDocMud, CT2->CT2_FILIAL+DTOS(CT2->CT2_DATA)+CT2->(CT2_LOTE+CT2_SBLOTE+CT2_DOC)) == 0
			aAdd( aDocMud, CT2->CT2_FILIAL+DTOS(CT2->CT2_DATA)+CT2->(CT2_LOTE+CT2_SBLOTE+CT2_DOC) )
		EndIf
		
		cIdent	:= CT2->(CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC)
		cItNew	:= SomaIt(CT2->CT2_LINHA)
		cSeqLan	:= CT2->CT2_SEQLAN
		// Executa gravacao
		RecLock("CT2", .F.)
		CT2->CT2_DATA    := aDocs[nInd, 2]
		CT2->CT2_DOC     := aDocs[nInd, 5]
		CT2->CT2_LINHA   := aDocs[nInd, 6]
		CT2->CT2_ATIVCR	 := 'REVERTIDO PLS'
		CT2->(MsUnlock())
		
		CT2->(dbSeek(cIdent+cItNew, .F.))
		While !CT2->(Eof()) .and. CT2->CT2_DC == '4' ;
			.and. cIdent == CT2->(CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC) ;
			.and. cSeqlan == CT2->CT2_SEQLAN
			
			// Acrescento numeracao de linha para o novo documento
			aDocs[nInd, 6]   := SomaIt(aDocs[nInd, 6])
			// Executa gravacao
			RecLock("CT2", .F.)
			CT2->CT2_DATA    := aDocs[nInd, 2]
			CT2->CT2_DOC     := aDocs[nInd, 5]
			CT2->CT2_LINHA   := aDocs[nInd, 6]
			CT2->CT2_ATIVCR	 := 'REVERTIDO PLS'
			CT2->(MsUnlock())
			CT2->(dbSkip())
		EndDo
		
	EndIf
	
	TrbCT2->(DbSkip())
	
EndDo

TrbCT2->(DbCloseArea())


// Corrige sequencial dos documentos modificados
If Len(aDocMud) > 0
	MsAguarde({|| fProc3(aDocMud) }, "Ajustando sequencia de lancamentos...", "", .T.)
EndIf

Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcao estatica para correcao da sequencia dos documentos que foram³
//³modificados.                                                       ³
//³Roger Cangianeli - 17/05/06                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function fProc3(aDocMud)

Local nVez, cFil, cDoc, cData, cLote, cSLote		//, nSeq

dbSelectArea('CT2')
dbSetOrder(1)

For nVez := 1 to Len(aDocMud)
	
	//	nSeq	:= 0
	cSeq	:= StrZero( 0, Len(CT2->CT2_LINHA) )
	cFil 	:= Subs(aDocMud[nVez],01,02)
	cData	:= Subs(aDocMud[nVez],03,08)
	dData	:= Stod(cData)
	cLote	:= Subs(aDocMud[nVez],11,06)
	cSLote	:= Subs(aDocMud[nVez],17,03)
	cDoc	:= Subs(aDocMud[nVez],20,06)
	
	If dbSeek(cFil+cData+cLote+cSLote+cDoc, .F.)
		While !Eof() .and. CT2->CT2_FILIAL == cFil .and. CT2->CT2_DATA == dData .and.;
			CT2->(CT2_LOTE+CT2_SBLOTE+CT2_DOC) == cLote+cSLote+cDoc
			cSeq	:= SomaIt(cSeq)
			MsProcTxt("Renumerando " + cDoc + '/' + cSeq +"... ")
			ProcessMessages()
			If cSeq <> CT2->CT2_LINHA
				RecLock('CT2', .F.)
				CT2->CT2_LINHA	:= cSeq
				msUnlock()
			EndIf
			dbSkip()
		EndDo
	EndIf
Next

Return




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcao estatica para perguntar a nova data dos lancamentos contabeis   ³
//³que irao para a competencia do ultimo dia do mes anterior ao da geracao³
//³da fatura.                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function fPergData()

LOCAL bCancel  := { || _dNewDate:=CtoD(''),_oDlg:End() }

_dNewDate	:= fVoltaDt(_dDataDe)


DEFINE MSDIALOG _oDlg TITLE OemtoAnsi("Reclassificação de Lançamentos") FROM C(178),C(181) TO C(343),C(450) PIXEL

// Cria Componentes Padroes do Sistema
@ C(006),C(012) Say "Foram contabilizados lançamentos no seguinte período:" Size C(133),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(015),C(012) Say "Data de:" Size C(022),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(015),C(040) MsGet oEdit1 Var _dDataDe 	Size C(060),C(009) COLOR CLR_BLACK PIXEL OF _oDlg Picture "@D" When .F.
@ C(028),C(012) Say "Data Até:" Size C(024),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(028),C(040) MsGet oEdit2 Var _dDataAte	Size C(060),C(009) COLOR CLR_BLACK PIXEL OF _oDlg Picture "@D" When .F.
@ C(041),C(012) Say "Nova data de competência para os lançamentos" Size C(117),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(050),C(012) Say "contábeis:" Size C(026),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(050),C(040) MsGet oEdit3 Var _dNewDate	Size C(060),C(009) COLOR CLR_BLACK PIXEL OF _oDlg Picture "@D" Valid _dNewDate <= _dDataAte

DEFINE SBUTTON FROM C(065),C(035) TYPE 1 ENABLE OF _oDlg ACTION (_oDlg:End())
DEFINE SBUTTON FROM C(065),C(075) TYPE 2 ENABLE OF _oDlg ACTION ( Eval(bCancel) )

ACTIVATE MSDIALOG _oDlg CENTERED

Return(_dNewDate)



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄT¿
//³Funcao estatica que retorna o ultimo dia do mes anterior a data inicial.³
//³Roger Cangianeli - 23/05/2006.                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄTÙ
Static Function fVoltaDt(_dNewDate)
_dNewDate	:= Ctod( '01/'+StrZero(Month(_dNewDate),2)+'/'+StrZero(Year(_dNewDate),4) )
_dNewDate	:= _dNewDate--
Return(_dNewDate)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³   C()      ³ Autor ³ Norbert Waage Junior  ³ Data ³10/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
±±³           ³ resolução horizontal do Monitor do Usuario.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function C(nTam)
Local nHRes	:=	oMainWnd:nClientWidth	//Resolucao horizontal do monitor
Do Case
	Case nHRes == 640	//Resolucao 640x480
		nTam *= 0.8
	Case nHRes == 800	//Resolucao 800x600
		nTam *= 1
	OtherWise			//Resolucao 1024x768 e acima
		nTam *= 1.28
EndCase
If "MP8" $ oApp:cVersion
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento para tema "Flat"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (Alltrim(GetTheme()) == "FLAT").Or. SetMdiChild()
		nTam *= 0.90
	EndIf
EndIf
Return Int(nTam)
