#include 'totvs.ch'  
#define MSG_INFO     0
#define MSG_WARNING  1
#define MSG_ERROR    2
#define MSG_QUESTION 3
#define MSG_CUSTOM   4

//----------------------------------------------------
/*/{Protheus.doc} WMSDefaultClass
Classe padrão WMS servida de herança às demais classes
@author felipe.m
@since 21/10/2014
@version 1.0
/*/
//----------------------------------------------------
CLASS WMSDefaultClass FROM LongClassName
	DATA _cMessage	AS CHAR INIT ""
	DATA _cTitle		AS CHAR INIT "SIGAWMS"
	DATA _nTypeMsg	AS NUMERIC INIT 0
	DATA _lShowMsg	AS LOGIC INIT .T.
	//-- WMS MESSAGE
	METHOD SetShowMessage(lShow)
	METHOD GetLastMessage()
	METHOD GetLastTitle()
	METHOD GetMessageType()
	METHOD WMSQuestion(cMsg,cTitle)
	METHOD WmsMessage(cMsg,cTitle,nTipo,lExibe,aBtns)
	METHOD WmsFmtMsg(cMessage,aStrRepl)
	//-- WMS TEMP TABLE
	METHOD CriaTabTmp(aStrField,aIndexTab,cAliasTab)
	METHOD DelTabTmp(cAliasTab)
	METHOD MntCargDad(cAliasTab,ArrayDados,ArrayCampos)
	//-- WMS BUSCA SX3
	METHOD BuscarSX3(cCampo,cSTRTitulo,aColsSX3)
ENDCLASS

//------------------ WMS MESSAGE ---------------------//
//----------------------------------------------------
/*/{Protheus.doc} SetShowMessage
Setar se a mensagem é exibida em tela ou não
@author jackson.werka
@since 21/10/2014
@version 1.0
@param lShow, ${Logico}, Exibe (.T.) ou não (.F.) a mensagem
/*/
//----------------------------------------------------
METHOD SetShowMessage(lShow) CLASS WMSDefaultClass
Local lOldShow := Self:_lShowMsg
	If ValType(lShow) == 'L'
		Self:_lShowMsg := lShow
	EndIf
Return lOldShow

//----------------------------------------------------
/*/{Protheus.doc} GetLastMessage
Retorna a última mensagem setada
@author jackson.werka
@since 21/10/2014
@version 1.0
/*/
//----------------------------------------------------
METHOD GetLastMessage() CLASS WMSDefaultClass
Return Self:_cMessage

//----------------------------------------------------
/*/{Protheus.doc} GetLastTitle
Retorna o último titulo setado
@author jackson.werka
@since 21/10/2014
@version 1.0
/*/
//----------------------------------------------------
METHOD GetLastTitle() CLASS WMSDefaultClass
Return Self:_cTitle

//----------------------------------------------------
/*/{Protheus.doc} GetMessageType
Retorna o tipo da mensagem
@author jackson.werka
@since 21/10/2014
@version 1.0
/*/
//----------------------------------------------------
METHOD GetMessageType() CLASS WMSDefaultClass
Return Self:_nTypeMsg

//----------------------------------------------------
/*/{Protheus.doc} WmsQuestion
Mostra um pergunta em tela ao usuário
@author jackson.werka
@since 21/10/2014
@version 1.0
@param cMsg, character, Mensagem a ser apresentada ao usuário
@param cTitle, character, Título da mensagem questionada
/*/
//----------------------------------------------------
METHOD WmsQuestion(cMsg,cTitle) CLASS WMSDefaultClass
Default cTitle := "SIGAWMS"
Return Iif(!ISTelNet(),MsgYesNo(cMsg,cTitle),(DLVTAviso(cTitle,cMsg,{'Sim','Não'})==1))

//----------------------------------------------------
/*/{Protheus.doc} WmsMessage
Apresenta mensagem em tela ao usuário
@author jackson.werka
@since 21/10/2014
@version 1.0
@param cMsg, character, Mensagem a ser apresentada ao usuário
@param cTitle, character, Título da mensagem
@param nTipo, numérico, Tipo de exibição
@param lExibe, ${Logico}, Exibe (.T.) ou não (.F.) a mensagem
@param aBtns, array, Array de botões
/*/
//----------------------------------------------------
METHOD WmsMessage(cMsg,cTitle,nTipo,lExibe,aBtns) CLASS WMSDefaultClass
Default cTitle := "SIGAWMS"
Default nTipo := MSG_INFO
Default lExibe := Self:_lExibeMsg
Default aBtns := Iif(ISTelNet(),Nil,{"OK"})
   
	Self:_cMessage := cMsg
	Self:_cTitle   := cTitle
	Self:_nTipoMsg := nTipo
   
	If !lExibe
		Return Nil
	EndIf 
   
	If ISTelNet()
		If nTipo == MSG_QUESTION
			aBtns := {'Sim','Não'}
		EndIf 
		Return DLVTAviso(cTitle,cMsg,aBtns)
	Else 
		If nTipo == MSG_INFO
			MsgInfo(cMsg,cTitle)
		ElseIf nTipo == MSG_WARNING
			MsgAlert(cMsg,cTitle)
		ElseIf nTipo == MSG_ERROR
			MsgStop(cMsg,cTitle)
		ElseIf nTipo == MSG_QUESTION
			Return MsgYesNo(cMsg,cTitle)
		Else
			Return Aviso(cTitle,cMsg,aBtns)
		EndIf 
	EndIf
Return Nil

//----------------------------------------------------
/*/{Protheus.doc} WmsFmtMsg
(long_description)
@author jackson.werka
@since 21/10/2014
@version 1.0
@param cMessage, character, (Descrição do parâmetro)
@param aStrRepl, array, (Descrição do parâmetro)
/*/
//----------------------------------------------------
METHOD WmsFmtMsg(cMessage,aStrRepl) CLASS WMSDefaultClass
Local nI := 0
Local cRetMsg := cMessage

	For nI := 1 To Len(aStrRepl)
		If ValType(aStrRepl[nI]) == "A" .And. Len(aStrRepl[nI]) == 2
			cRetMsg := StrTran(cRetMsg,aStrRepl[nI][1],AllTrim(aStrRepl[nI][2]))
		EndIf
	Next
Return cRetMsg

//------------------ WMS TEMP TABLE ---------------------//
//-------------------------------------------------------
/*/{Protheus.doc} CriaTabTmp
Criação de tabela temporária
@author alexsander.correa
@since 21/10/2014
@version 1.0
@param aStrField, array, Array com os campo
@param aIndexTab, array, Array com os indices
@param cAliasTab, character, Alias da tabela
/*/
//-------------------------------------------------------
METHOD CriaTabTmp(aStrField,aIndexTab,cAliasTab) CLASS WMSDefaultClass
Local cFileTab := CriaTrab(aStrField) // Cria o arquivo físico da tabela temporária com base na estrutura
Local aAlfa := {"A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z"}
Local nI := 0

Default cAliasTab  := GetNextAlias() // Obtem o alias para a tabela temporária

	// Disponibiliza a tabela temporária para uso pelo programa
	dbUseArea(.T.,,cFileTab,(cAliasTab),.F.)

	// Cria o arquivo de indice para a tabela temporaria
	For nI := 1 to len(aIndexTab)
	  IndRegua(cAliasTab, Left(cFileTab,7) + aAlfa[nI], aIndexTab[nI],,,'...')
	Next nI

	// Cria o arquivo de indice para a tabela temporaria
	(cAliasTab)->( dbClearIndex() )

	For nI := 1 to len(aIndexTab)
	  dbSetIndex(Left(cFileTab,7) + aAlfa[nI] + OrdBagExt())
	Next nI

Return cAliasTab

//-------------------------------------------------------
/*/{Protheus.doc} DelTabTmp
Deleta a tabela temporaria criada
@author alexsander.correa
@since 21/10/2014
@version 1.0
@param cAliasTab, character, Nome da tabela a ser deletada
/*/
//-------------------------------------------------------
METHOD DelTabTmp(cAliasTab) CLASS WMSDefaultClass
Local cFileTab
Local nQtdInd
Local aFileInd := {} // Armazena os nomes completos dos arquivos de indice
Local nI

	// Valores do parâmetro de dbOrderInfo
	// 7  - Retorna o nome do arquivo de índice
	// 9  - Retorna a quantidade de índices do alias corrente
	// 20 - Retorna o nome completo (caminho e extensão) do arquivo de índices

	If Select(cAliasTab) > 0
		dbSelectArea(cAliasTab)
		cFileTab := dbInfo(DBI_FULLPATH)
		nQtdInd  := dbOrderInfo(9 /* DBOI_ORDERCOUNT */)

		// Em ambientes com LocalFiles=CTREE, dbOrderInfo(9) considera um índice a mais nas tabelas,
		// correspondente à ordem de inserção na tabela. Quando LocalFiles=ADS, este índice não é contado.
		// LocalFiles é uma opção do arquivo AppServer.ini, informada na sessão correspondente ao ambiente
		// que se quer utilizar.
		if ("CTREE"$RealRDD())
			nQtdInd--
		EndIf

		For nI := 1 to nQtdInd
			dbSetOrder(nI)
			aAdd(aFileInd, dbOrderInfo(20 /* DBOI_FULLPATH */))
		Next nI

		// Fecha e elimina o arquivo correspondente à tabela temporária
		USE
		FErase(cFileTab)

		// Elimina os arquivos de índice da tabela temporária
		For nI := 1 to nQtdInd
			FErase(aFileInd[nI])
		Next nI
	EndIf

Return .T.

//-------------------------------------------------------
/*/{Protheus.doc} MntCargDad
Carrega a tabela temporária criada
@author felipe.m
@since 21/10/2014
@version 1.0
@param cAliasTab, character, Nome tabela temporária
@param ArrayDados, ${param_type}, Array com os os dados a serem incluídos
@param ArrayCampos, ${param_type}, Array com os campos da tabela temposíaria
/*/
//-------------------------------------------------------
METHOD MntCargDad(cAliasTab,ArrayDados,ArrayCampos) CLASS WMSDefaultClass
Local nCont := 0
Local nCont1 := 0

	//-------------------------------------------------------------------
	// Limpa tabela temporária
	//-------------------------------------------------------------------
	dbSelectArea(cAliasTab)
	(cAliasTab)->( dbSetOrder(1) )
	ZAP

	//-------------------------------------------------------------------
	// Carga de dados
	//-------------------------------------------------------------------
	For nCont := 1 To Len(ArrayDados)
		RecLock(cAliasTab,.T.)
		For nCont1 := 1 To Len(ArrayCampos)
			(cAliasTab)->&(arrayCampo[nCont1,1]) := ArrayDados[nCont,nCont1]
		Next
		MsUnLock(cAliasTab)
	Next
	dbGoTop()
Return cAliasTab

//------------------ WMS BUSCA SX3 ---------------------//
//------------------------------------------------------
/*/{Protheus.doc} BuscarSX3
Busca as informações Sx3 de determinado campo
@author alexsander.correa
@since 21/10/2014
@version 1.0
@param cCampo, character, Campo a ser pesquisado
@param cSTRTitulo, character, Título a ser considerado para o campo
@param aColsSX3, array, Array de retorno dos dados
/*/
//------------------------------------------------------
METHOD BuscarSX3(cCampo,cSTRTitulo,aColsSX3) CLASS WMSDefaultClass
Default aColsSX3 := {}

	dbSelectArea('SX3')
	SX3->( dbSetOrder(2) )
	If SX3->( dbSeek(cCampo) )
		aColsSX3 := {SX3->X3_TITULO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_TIPO,SX3->X3_VALID,SX3->X3_F3}
		If cSTRTitulo <> Nil
			aColsSX3[1] := cSTRTitulo
		EndIf
	EndIf
Return aColsSX3[1]
