// #########################################################################################
// Projeto: EFD CONTRIBUIÇÕES
// Modulo : SIGAPLS
// Fonte  : PLSA014
// ---------+-------------------+-----------------------------------------------------------
// Data     | ROGER C.          | Descricao
// ---------+-------------------+-----------------------------------------------------------
// 11/04/16 | TOTVS | Developer Studio | Gerado pelo Assistente de Código
// ---------+-------------------+-----------------------------------------------------------

#include "RwMake.ch"
#include "Protheus.ch"

Function PLSA014()
local cVldAlt := ".T." // Operacao: ALTERACAO
local cVldExc := ".T." // Operacao: EXCLUSAO
local cAlias
Private cCadastro := OemToAnsi("Cadastro de Configuração do EFD Contribuições")
	
cAlias := "B0I"
chkFile(cAlias)
dbSelectArea(cAlias)
dbSetOrder(1)
	
aRotina := {;
		{ 'Pesquisar'	,"AxPesqui", 0, 1},;
		{ 'Visualizar'	,"AxVisual", 0, 2},;
		{ 'Incluir'		,"AxInclui", 0, 3},;
		{ 'Alterar'		,"AxAltera", 0, 4},;
		{ 'Excluir'		,"AxDeleta", 0, 5},;
		{ 'Rel.Conf.'	,"PLSR014()", 0, 3},;
		{ 'Proc.Ctb'	,"PLA014Ctb()", 0, 3},;
		{ 'Consolida'	,"PLA014Con()", 0, 3},;
		{ 'Importar'	,"PLA014Imp()", 0, 3} }

dbSelectArea(cAlias)
mBrowse( 6, 1, 22, 75, cAlias)
	
Return


// Chamada da rotina de importação
Function PLA014Imp()
Local cFile

If MsgYesNo('Deseja Limpar o Arquivo de Configuração antes de Importar?')
	If MsgYesNo('Confirma a remoção dos Registros do arquivo de Configuração?')
		B0I->(dbGoTop())
		While !B0I->(EOF())
			RecLock('B0I',.F.)
			B0I->(dbDelete())
			B0I->(msUnlock())
			B0I->(dbSkip())
		EndDo
	EndIf
EndIf

cFile := cGetFile("Arquivos Texto|*.TXT",OemToAnsi("Arquivo a Importar:"))
If !Empty(cFile)
	Processa({|| fRun014Imp(cFile) }, "Importando arquivo...", "", .T.)
EndIf

Return

// Processamento da rotina de Importação
Static Function fRun014Imp(cFile)
Local nHandle	:= 0
Local cTexto	:= '' 
Local cTpReg	:= ''
Local cCST 		:= ''
Local nAlqPis	:= 0
Local nAlqCof	:= 0
Local nSeq2		:= 0 	// Sequencial para o I200
Local nSeq3		:= 0 	// Sequencial para o I300
//Local cNatRec	:= ''
//Local cCNatRe	:= ''
//Local cGrpNat	:= ''
//Local dDtFimN	:= CtoD('')
Local cIdCmp	:= ''
Local cBlocoI	:= ''
Local cConta	:= ''
Local cInfo		:= ''
Local aCampos	:= {}
Local cIdPai1	:= ''
Local cIdPai2	:= ''

Default cFile	:= ''

// Retorna o número de linhas do arquivo nLast := FT_FLastRec()    
// cLine  := FT_FReadLn() Retorna a linha corrente  
// nRecno := FT_FRecno() Retorna o recno da Linha  MsgAlert( "Linha: " + cLine + " - Recno: " + StrZero(nRecno,3) )    
// Pula para próxima linha  FT_FSKIP() 
// Fecha o Arquivo FT_FUSE()

nHandle	:= FT_FUse(cFile)
If nHandle == -1
	MsgStop(OemToAnsi('Não foi possível abrir o arquivo '+cFile))
	Return
EndIf

ProcRegua(FT_FLastRec())
FT_FGoTop()
While !FT_FEof()
	cTexto	:= FT_FReadLn()
	cTpReg	:= Subs(cTexto,2,4)
	IncProc(cTpReg)

	// Processa cada grupo no Bloco I
	If cTpReg == 'I100'
// |I100|19956170,14|01|0|15906441,44|4049728,7|0,65|26323,23|4049728,7|4|161989,14|PRE PAGAMENTO - INTERCÂMBIO - CO Referente Ato Cooperativo Principal|
		aCampos	:= fTrfCamp(cTexto) 
		cCST 	:= aCampos[03]
		nAlqPis	:= Val( IIf( At(',',aCampos[07])>0, Stuff( aCampos[07], At(',',aCampos[07]), 1, '.' ), aCampos[07] ) )
		nAlqCof	:= Val( IIf( At(',',aCampos[10])>0, Stuff( aCampos[10], At(',',aCampos[10]), 1, '.' ), aCampos[10] ) )
		cInfo	:= aCampos[12]
		RecLock('B0I',.T.)
		B0I->B0I_FILIAL	:= xFilial('B0I')
		B0I->B0I_ID		:= GETSXENUM("B0I","B0I_ID",,1)
		B0I->B0I_TPREG	:= '1'
		B0I->B0I_CST	:= cCST
		B0I->B0I_ALQPIS	:= nAlqPis
		B0I->B0I_ALQCOF	:= nAlqCof
		B0I->B0I_INFO	:= cInfo
		B0I->B0I_IDPAI	:= B0I->B0I_ID
		B0I->B0I_SEQ	:= B0I->B0I_ID+'01'
		B0I->(msUnlock())
		B0I->(ConfirmSX8())
		cIdPai1	:= B0I->B0I_ID
		nSeq2	:= 0
		nSeq3	:= 0
	
	ElseIf cTpReg == 'I200'
// |I200|02|R0501|12444922,84|3111111|Individual / Familiar|
		aCampos	:= fTrfCamp(cTexto) 
		cIdCmp	:= IIf(aCampos[02]=='02','1', IIf(aCampos[02]=='04','2','3') )
		cBlocoI	:= aCampos[03]
		cConta	:= aCampos[05]
		cInfo	:= aCampos[06]
		nSeq2	++
		nSeq3	:= 0
		RecLock('B0I',.T.)
		B0I->B0I_FILIAL	:= xFilial('B0I')
		B0I->B0I_ID		:= GETSXENUM("B0I","B0I_ID",,1)
		B0I->B0I_TPREG	:= '2'
		B0I->B0I_IDPAI	:= cIdPai1
		B0I->B0I_IDCMP	:= cIdCmp
		B0I->B0I_CST	:= cCST
		B0I->B0I_ALQPIS	:= nAlqPis
		B0I->B0I_ALQCOF	:= nAlqCof
		B0I->B0I_DEBCRE	:= IIf(Subs(cBlocoI,1,1)=='D','2','1')
		B0I->B0I_BLOCOI	:= cBlocoI
		B0I->B0I_CONTA	:= cConta
		B0I->B0I_INFO	:= cInfo
		B0I->B0I_SEQ	:= cIdPai1+'02'+StrZero(nSeq2,3)
		B0I->(msUnlock())
		B0I->(ConfirmSX8())
		cIdPai2	:= B0I->B0I_ID

	ElseIf cTpReg == 'I300'
// |I300|R0501010|109026,25|3111111110101|Individual / Familiar|
		aCampos	:= fTrfCamp(cTexto) 
		cBlocoI	:= aCampos[02]
		nValor	:= Val( IIf( At(',',aCampos[03])>0, Stuff( aCampos[03], At(',',aCampos[03]), 1, '.' ), aCampos[03] ) )
		cConta	:= aCampos[04]
		cInfo	:= aCampos[05]
		nSeq3	++
		RecLock('B0I',.T.)
		B0I->B0I_FILIAL	:= xFilial('B0I')
		B0I->B0I_ID		:= GETSXENUM("B0I","B0I_ID",,1)
		B0I->B0I_TPREG	:= '3'
		B0I->B0I_IDPAI	:= cIdPai2
		B0I->B0I_IDCMP	:= cIdCmp
		If cIdCmp=='1' 
			B0I->B0I_VALOR	:= nValor
		ElseIf cIdCmp=='2'	
			B0I->B0I_VDEGER	:= nValor
		Else
			B0I->B0I_VDEESP	:= nValor
		EndIf	
		B0I->B0I_CST	:= cCST
		B0I->B0I_ALQPIS	:= nAlqPis
		B0I->B0I_ALQCOF	:= nAlqCof
		B0I->B0I_DEBCRE	:= IIf(Subs(cBlocoI,1,1)=='D','2','1')
		B0I->B0I_BLOCOI	:= cBlocoI	
		B0I->B0I_CONTA	:= cConta
		B0I->B0I_INFO	:= cInfo
		B0I->B0I_SEQ	:= cIdPai1+'02'+StrZero(nSeq2,3)+cIdPai2+'03'+StrZero(nSeq3,3)
		B0I->(msUnlock())
		B0I->(ConfirmSX8())
			
	EndIf
	
	If cTpReg == 'I990'
		Exit
	EndIf

	FT_FSkip()

EndDo
// Fecha o Arquivo
FT_FUse()

MsgAlert('Processamento Finalizado')

Return


// Função de separação da string dos campos para um array 
Static Function fTrfCamp(cTexto)
Local aCampos	:= {}
Local nPos		:= 0
Default cTexto	:= ''
If !Empty(cTexto)
	For nPos := 1 to Len(AllTrim(cTexto))	
		If Subs(cTexto,nPos,1) == '|'
			If AT("|", Substr(cTexto,nPos+1)) > 0			
				aAdd(aCampos, SUBSTR(cTexto, nPos+1, AT("|", Substr(cTexto,nPos+1) ) -1 ) )
			EndIf
		EndIf
	Next
Else
	aCampos	:= Array(15)
EndIf
Return(aCampos)


// Chamada da rotina de valorização contábil
Function PLA014Ctb()
Local cMsg	
Local cPerg	:= 'PLA014'
cMsg	:= 'Consolidação Contábil.'+CHR(13)
cMsg	+= 'Deseja recalcular o saldo das contas contábeis para os'+CHR(13)
cMsg	+= 'Registros I300 e consolidar os saldos para depois gerar'+CHR(13)
cMsg	+= 'o EFD Contribuições? ' 

If Pergunte(cPerg) .and. MsgYesNo(cMsg)
	Processa({|| fRun014Ctb() }, "Processando saldos contábeis...", "", .T.)
EndIf
Return


// Processamento da rotina de valorização contábil
Static Function fRun014Ctb()
Local aMovimento	:= {}
Local nValor		:= 0

ProcRegua(B0I->(RecCount()))
B0I->(dbGoTop())
While !B0I->(EOF())
	IncProc(B0I->B0I_ID)
	If !B0I->B0I_TPREG == '3'
		B0I->(dbSkip())
		Loop
	EndIf
	
	nValor	:= ABS( MovConta( B0I->B0I_CONTA, MV_PAR01, MV_PAR02, "01", "1", 3 ) )
	// Efeito: Retorna o movimento do mês para a conta contábil "2101", partindo do primeiro dia do 
	// mês corrente, até o último dia do mês corrente, para a moeda "01", tipo de saldo "1",
	// em qual tipo de saldo: [1] Movimento Devedor / [2] Movimento Credor / 
	// [3] Movimento do Mes / [4] Saldo Final

	RecLock('B0I',.F.)
	B0I->B0I_VALOR	:= IIf( B0I->B0I_IDCMP =='1', nValor, 0 )
	B0I->B0I_VDEGER	:= IIf( B0I->B0I_IDCMP =='2', nValor, 0 )
	B0I->B0I_VDEESP	:= IIf( B0I->B0I_IDCMP =='3', nValor, 0 )
	B0I->(msUnlock())

	B0I->(dbSkip())
EndDo

PLA014Con(.T.)

MsgAlert('Processamento Finalizado')

Return


// Chamada da rotina de consolidação, em modo de processamento ou chamada via tela
Function PLA014Con(lProc)
Local cMsg	
Default lProc	:= .F.

cMsg	:= 'Consolidação de Saldos.'+CHR(13)
cMsg	+= 'Deseja recalcular a valorização dos campos para os Registros'+CHR(13)
cMsg	+= 'do tipo I100 e I200 para depois gerar o EFD Contribuições?'+CHR(13)
If lProc .or. MsgYesNo(cMsg) 
	Processa({|| fRun014Con(lProc) }, "Recalculando Totais...", "", .T.)
EndIf
Return


Static Function fRun014Con(lProc)
Default lProc	:= .F.

dbSelectArea('B0I')
dbSetOrder(1)	// B0I_FILIAL+B0I_ID

// SOMATÓRIA DOS REGISTROS TIPO I300 PARA OS REGISTROS DO TIPO I200
cSql	:= "SELECT B0I_IDPAI AS ID, SUM(B0I_VALOR) AS VALOR, SUM(B0I_VDEGER) AS VALGER, SUM(B0I_VDEESP) AS VALESP "
cSql	+= "FROM "+RetSqlName('B0I')+" "
cSql	+= "WHERE B0I_FILIAL = '"+xFilial('B01')+"' "
cSql	+= "AND B0I_TPREG = '3' "
cSql	+= "AND D_E_L_E_T_ = ' ' "
cSql	+= "GROUP BY B0I_FILIAL, B0I_TPREG, B0I_IDPAI "
// 		"B0I_FILIAL+B0I_TPREG+B0I_IDPAI+B0I_ID"   <- CHAVE DE INDICE 3

cSql	:= ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB",.F.,.T.)
TcSetField("TRB", "VALOR",	"N", 16, 02 )
TcSetField("TRB", "VALGER",	"N", 16, 02 )
TcSetField("TRB", "VALESP",	"N", 16, 02 )

ProcRegua(TRB->(LastRec()))
TRB->(dbGoTop())
While !TRB->(EOF())
	IncProc(TRB->ID)
	If B0I->( dbSeek(xFilial('B0I')+TRB->ID,.F.) )
		RecLock('B0I',.F.)
		B0I->B0I_VALOR	:= TRB->VALOR
		B0I->B0I_VDEGER	:= TRB->VALGER
		B0I->B0I_VDEESP	:= TRB->VALESP
		B0I->B0I_BCPIS	:= B0I->(B0I_VALOR-(B0I_VDEGER+B0I_VDEESP))
		B0I->B0I_BCCOF	:= B0I->B0I_BCPIS
//		B0I->B0I_VLRCOF	:= B0I->B0I_BCCOF * (B0I->B0I_ALQCOF/100)
		B0I->(msUnlock())
	EndIf	
	TRB->(dbSkip())
EndDo
TRB->(dbCloseArea())


// SOMATÓRIA DOS REGISTROS TIPO I200 PARA OS REGISTROS DO TIPO I100
cSql	:= "SELECT B0I_IDPAI AS ID, SUM(B0I_VALOR) AS VALOR, SUM(B0I_VDEGER) AS VALGER, SUM(B0I_VDEESP) AS VALESP "
cSql	+= "FROM "+RetSqlName('B0I')+" "
cSql	+= "WHERE B0I_FILIAL = '"+xFilial('B01')+"' "
cSql	+= "AND B0I_TPREG = '2' "
cSql	+= "AND D_E_L_E_T_ = ' ' "
cSql	+= "GROUP BY B0I_FILIAL, B0I_TPREG, B0I_IDPAI "
// 		"B0I_FILIAL+B0I_TPREG+B0I_IDPAI+B0I_ID"   <- CHAVE DE INDICE 3

cSql	:= ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB",.F.,.T.)
TcSetField("TRB", "VALOR",	"N", 16, 02 )
TcSetField("TRB", "VALGER",	"N", 16, 02 )
TcSetField("TRB", "VALESP",	"N", 16, 02 )

ProcRegua(TRB->(LastRec()))
TRB->(dbGoTop())
While !TRB->(EOF())
	IncProc(TRB->ID)
	If B0I->( dbSeek(xFilial('B0I')+TRB->ID,.F.) )
		RecLock('B0I',.F.)
		B0I->B0I_VALOR	:= TRB->VALOR
		B0I->B0I_VDEGER	:= TRB->VALGER
		B0I->B0I_VDEESP	:= TRB->VALESP
		B0I->B0I_BCPIS	:= B0I->(B0I_VALOR-(B0I_VDEGER+B0I_VDEESP))
		B0I->B0I_BCCOF	:= B0I->B0I_BCPIS
		B0I->(msUnlock())
	EndIf	
	TRB->(dbSkip())
EndDo
TRB->(dbCloseArea())

If !lProc
	MsgAlert('Processamento Finalizado')
EndIf

Return
		