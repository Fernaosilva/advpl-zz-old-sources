#include 'totvs.ch'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSSNTBENE

Funcao criada para Sintetizar as Despesas na tabela XML_SIP(B3M)
Função que deve ser utilizada para criação do Schedule de entetização

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSSNTBENE()
PRIVATE __cError := ""
PRIVATE __cCallStk := ""

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSDESPSNT

Funcao criada para Sintetizar as Despesas na tabela XML_SIP(B3M) pelo menu

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSBENESNT(cCodComp,cTipo,lTela)
	Local aSay     := {}
	Local aButton  := {}
	Local nOpc     := 0
	Local Titulo   := 'Sintetização de Beneficiários SIP'
	Local cDesc1   := 'Esta rotina fará a sintetização de beneficiários já validados no SIP '
	Local cDesc2   := ''
	Local cDesc3   := ''
	Local lOk      := .T.
	PRIVATE __cError := ""
	PRIVATE __cCallStk := ""
	Default cCodComp	:= ""
	Default cTipo		:= "1"
	Default lTela		:= .T.

	If cTipo <> "1"
		MsgInfo("Selecione um compromisso de uma obrigacao do tipo SIP!")
	Else

		If lTela

			aAdd( aSay, cDesc1 )
			aAdd( aSay, cDesc2 )
			aAdd( aSay, cDesc3 )

			aAdd( aButton, { 1, .T., { || nOpc := 1, FechaBatch() } } )
			aAdd( aButton, { 2, .T., { || FechaBatch()            } } )

			FormBatch( Titulo, aSay, aButton )

			If nOpc == 1

				Processa( { || lOk := SintetizaBenef(cCodComp) },'Aguarde','Processando...',.F.)
				If lOk
					MsgInfo("Sintetizacao dos beneficiarios concluida!")
				Else
					MsgInfo("Nenhum beneficiario encontrado para sintetizacao!")
				EndIf

			EndIf
		Else
			SintetizaBenef(cCodComp)
		EndIf

	EndIf

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SintetizaBenef

Funcao de sintetização de beneficiários no NIO

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SintetizaBenef(cCodComp)
Local cMes	:= ""
Local nArquivo	:= 0 //handle do arquivo/semaforo
Local nRegPro	:= 0 //Contador de registros processados
Local aArea	:= GetArea()
Local lRet	:= .F.
Default cCodComp	:= ''

If CarregaCompromisso(cCodComp)
	
	B3H->(DbSetOrder(1))
	B3M->(DbSetOrder(1))
	B3K->(DbSetOrder(1))
	
	PlsAtuMonitor(1,"PLSSNTBENE")
	
	While !TRBCOM->(Eof())
		cComp := TRBCOM->(B3D_CODOPE+B3D_CDOBRI+B3D_ANO+B3D_CODIGO)
		PlsAtuMonitor(1,"PLSSNTBENE: Compromisso=" + cComp)
		//abrir semaforo
		nArquivo := Semaforo('A',0, cComp)
		
		//bBlock := ErrorBlock( { |e| ChecErro(e) } )
		//BEGIN SEQUENCE

		BEGIN TRANSACTION
		If nArquivo > 0 

			//Carrega os dados dos beneficiários
			If CarregaBenef()
			
				While !TRBBEN->(Eof())

					lRet := .T.				
					nRegPro++
					//B3M_FILIAL+B3M_CODOPE+B3M_SAZONA+B3M_TRIREC+B3M_TRIOCO+B3M_UF+B3M_ITEM+B3M_FORCON+B3M_SEGMEN
					cCodOpe	:= TRBCOM->B3D_CODOPE
					cSazona	:= TRBCOM->B3A_SZNLDD
					cTriRec	:= TRBCOM->B3D_ANO + SubStr(TRBCOM->B3D_CODIGO,2,2)
					If SubStr(TRBCOM->B3D_CODIGO,3,1) > "1"
						cMes := PADL(AllTrim(Str(Val(SubStr(TRBCOM->B3D_CODIGO,3,1))-1)),2,'0') 
					Else
						cMes := SubStr(TRBCOM->B3D_CODIGO,2,2)
					EndIf
					cTriOco	:= TRBCOM->B3D_ANO + cMes
					cEstado	:= TRBBEN->B3K_UF
					cItem		:= PADR(AllTrim(TRBBEN->B3O_ITEM),tamSX3("B3M_ITEM")[1])
					cTipCon	:= TRBBEN->B3J_FORCON
					cSeg		:= TRBBEN->B3J_SEGMEN
					
					If nRegPro % 1000 == 0
						PlsAtuMonitor(@nRegPro,"PLSSNTBENE: " + cCodOpe+cTipCon+cSeg+cEstado+cItem+cTriRec)
					EndIf
 	
					If ExisteB3M(cCodOpe,cSazona,cTriRec,cTriRec,cEstado,cItem,cTipCon,cSeg)//ocorrencia no trimestre de reconhecimento
						lInclui := .F.		
						GravaB3M(lInclui,cCodOpe,TRBCOM->B3A_SZNLDD,cTipCon,cSeg,cEstado,cItem,cTriRec,cTriRec,0,int(TRBBEN->QTDEZZZ),0,0)				
					Else		
						lInclui := .T.
						GravaB3M(lInclui,cCodOpe,TRBCOM->B3A_SZNLDD,cTipCon,cSeg,cEstado,cItem,cTriRec,cTriRec,0,int(TRBBEN->QTDEZZZ),0,0)
					EndIf	
		
					If ExisteB3M(cCodOpe,cSazona,cTriRec,cTriOco,cEstado,cItem,cTipCon,cSeg)//ocorrencia no trimestre anterior
						lInclui := .F.		
						GravaB3M(lInclui,cCodOpe,TRBCOM->B3A_SZNLDD,cTipCon,cSeg,cEstado,cItem,cTriRec,cTriOco,0,int(TRBBEN->QTDEZZZ),0,0)
					Else
						lInclui := .T.
						GravaB3M(lInclui,cCodOpe,TRBCOM->B3A_SZNLDD,cTipCon,cSeg,cEstado,cItem,cTriRec,cTriOco,0,int(TRBBEN->QTDEZZZ),0,0)
					EndIf			
					
					TRBBEN->(DbSkip())	

				EndDo
			
				//Informa que a carência foi sintetizada
				B3D->(DbGoto(TRBCOM->RECNO))
				If B3D->B3D_SNTBEN <> '2'
					Reclock("B3D",.F.)
					B3D->B3D_SNTBEN 	:= '2'
					B3D->(MsUnlock())
				EndIf

			EndIf
			
			TRBBEN->(dbCloseArea())
			
		EndIf
		
		END TRANSACTION
		
		//RECOVER
			//disarmTransaction()	
			//Cria um registro na tabela de log de erros
			//PObrInErro()
			
		//END SEQUENCE
		//ErrorBlock(bBlock)

		nArquivo := Semaforo('F',nArquivo,cComp)
		TRBCOM->(DbSkip())

	EndDo
	
EndIf

TRBCOM->(dbCloseArea())

MsUnlockAll()

RestArea(aArea)

Return lRet
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ChecErro

Funcao criada para capturar o erro as variáveis __cError e __cCallStk sao private e precisam ser criadas 
na rotina que ira ter o controle SEQUENCE que chama esta funcao

@param e		Referencia ao erro
@param nThread	Numero da thread em execucao

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
STATIC FUNCTION ChecErro(e)

__cError := e:Description
__cCallStk := e:ErrorStack

BREAK

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PObrInErro

Funcao criada para incluir registros na tabela de erros da Central de Obrigacoes

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PObrInErro()

cAlias := Alltrim(Alias())
nRecno := IIF(!Empty(cAlias),&(cAlias)->(Recno()),0)
RecLock("B3P",.T.)
					
	B3P->B3P_FILIAL	:= xFilial("B3P")
	B3P->B3P_ALIAS	:= cAlias
	B3P->B3P_RECNO	:= nRecno
	B3P->B3P_DESCRI	:= __cError
	B3P->B3P_CSTACK	:= __cCallStk
	B3P->B3P_DATA	:= Date()
	B3P->B3P_HORA	:= Time()
	B3P->B3P_LOGIN 	:= __cUserId + " - " + cUserName

B3P->(MsUnlock())
FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "Central de Obrigações Erro: " +  __cError + " - " + __cCallStk , 0, 0, {})

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Semaforo

Funcao criada para abrir e fechar semaforo em arquivo

@param cOpcao		A-abrir; F-Fechar
@param nArquivo		Handle do arquivo no disco
@param cComp		Codigo do compromisso

@return nArquivo	Handle do arquivo criado o zero quando fechar

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function Semaforo(cOpcao,nArquivo,cComp)
Local cArquivo		:= 'sintet_benef_sip_'+ cComp +'.smf'
Default nArquivo	:= 0
Default cOpcao		:= 'A'

Do Case

Case cOpcao == 'A' //Vou criar/abrir o semaforo/arquivo

	nArquivo := FOPEN(cArquivo,2)
	if nArquivo = -1 
		nArquivo := FCreate(cArquivo,0)
	EndIf

Case cOpcao == 'F' //Vou apagar/fechar o semaforo/arquivo

	If FClose(nArquivo)
		nArquivo := 0
	EndIf

EndCase

Return nArquivo
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CarregaCompromisso

Verifica se um beneficiario ja se encontra cadastrado na tabela B3K

@param cCodComp		Chave do compromisso

@return lRet		Retorna .T. se o beneficiario ja existe, senao retorna .F.

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function CarregaCompromisso(cCodComp)
Local lRet	:= .T.
Local cSql	:= ""

cSql := " SELECT "
cSql += "	B3D_CODOPE, B3D_CDOBRI, B3D_ANO, B3D_CODIGO, B3A_SZNLDD," + RetSqlName('B3D') + ".R_E_C_N_O_ RECNO " 
cSql += " FROM "
cSql += "	" + RetSqlName('B3D') + ", " + RetSqlName('B3A')//compromisso, obrigacoes
cSql += " WHERE "
cSql += "	B3A_FILIAL = '" + xFilial('B3A') + "' "
cSql += "	AND B3D_FILIAL = '" + xFilial('B3D') + "' "
cSql += "	AND B3D_CODOPE = B3A_CODOPE "
cSql += "	AND B3D_CDOBRI = B3A_CODIGO "
cSql += "	AND B3D_TIPOBR = '1' "
cSql += "	AND B3D_STATUS <= '3' "
//cSql += "	AND B3D_SNTBEN = '1' "
cSql += "	AND " + RetSqlName('B3D') + ".D_E_L_E_T_ = ' ' "

//Verifico se deve ser processado um compromisso específico
If !Empty(cCodComp)
	cSql += "	AND B3D_CODOPE || B3D_CDOBRI || B3D_ANO || B3D_CODIGO = '" + cCodComp + "' " 	
EndIf

cSql += " ORDER BY "
cSql += "	B3D_CODOPE, B3D_CDOBRI, B3D_ANO, B3D_CODIGO, B3D_VCTO "

cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCOM",.F.,.T.)

If !TRBCOM->(Eof())
	lRet := .T.
Else
	lRet := .F.
EndIf

Return lRet
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CarregaBenef

Funcao criada para carregar a quantidade de dias coberto por item, contratacao e segmentacao por beneficiario valido

@return lRet	Retorna .T. se encontrou registros , senao .F.

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function CarregaBenef()
Local lRet	:= .T.
Local cSql	:= ""

cSql := "SELECT "
cSql += "	B3O_ITEM, B3J_FORCON, B3J_SEGMEN, B3K_UF, " 
If AllTrim( TCGetDB() ) == "ORACLE"
	cSql += "	SUM(TO_NUMBER(B3O_DIACOB,'999999999.999')) / 90 QTDEZZZ "
Else
	cSql += "	SUM(convert(NUMERIC(9,3),B3O_DIACOB)) / 90 QTDEZZZ "
EndIf
cSql += "FROM "
cSql += "	" + RetSqlName('B3O') + ", " + RetSqlName('B3K') + ", " + RetSqlName('B3J') + " "//Expostos, beneficiarios e produto
cSql += "WHERE "
cSql += "	B3O_FILIAL = '" + xFilial('B3O') + "' "
cSql += "AND B3J_FILIAL = '" + xFilial('B3J') + "' "
cSql += "AND B3K_FILIAL = '" + xFilial('B3K') + "' "
cSql += "AND B3K_STATUS = '2' "
cSql += "AND B3J_CODIGO = B3K_CODPRO "
cSql += "AND B3O_MATRIC = B3K_MATRIC "
cSql += "AND B3O_CODOPE = '" + TRBCOM->B3D_CODOPE + "' "
cSql += "AND B3O_CDOBRI = '" + TRBCOM->B3D_CDOBRI + "' "
cSql += "AND B3O_ANO  = '" + TRBCOM->B3D_ANO + "' "
cSql += "AND B3O_CDCOMP = '" + TRBCOM->B3D_CODIGO + "' "
cSql += "AND " + RetSqlName('B3O') + ".D_E_L_E_T_ = ' ' "
cSql += "AND " + RetSqlName('B3J') + ".D_E_L_E_T_ = ' ' "
cSql += "AND " + RetSqlName('B3K') + ".D_E_L_E_T_ = ' ' "
cSql += "GROUP BY "
cSql += "	B3O_ITEM, B3J_FORCON, B3J_SEGMEN, B3K_UF "

cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBBEN",.F.,.T.)

If !TRBBEN->(Eof())
	lRet := .T.
Else
	lRet := .F.
EndIf

Return lRet
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SchedDef

Funcao criada para definir o pergunte do schedule

@return aParam		Parametros para a pergunta do schedule 

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SchedDef()
Local aOrdem := {}
Local aParam := {}

aParam := { "P",;
			"SIPSDE",;
			,;
			aOrdem,;
			""}


Return aParam
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlsAtuMonitor

Funcao criada para atualizar mensagem de observacao no servidor

@param nQtdeReg		Quantidade de registros processados
@param cMsg			Mensagem informativa 

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PlsAtuMonitor(nTerminal,cMsg)
Default nTerminal	:= 0
Default cMsg		:= ""

	If nTerminal % 500 == 0

		PtInternal(1,AllTrim(cMsg))
	
	EndIf

Return Nil

Static Function ExisteB3M(cCodOpe,cSazona,cTriRec,cTriOco,cEstado,cItem,cTipCon,cSeg)
Local lRetorno		:= .F.
Local cSql			:= ''

cSql := "SELECT R_E_C_N_O_ RECB3M FROM " + RETSQLNAME('B3M') + " WHERE B3M_FILIAL='" + XFILIAL('B3M') + "' AND B3M_CODOPE='" + cCodOpe + "' AND B3M_SAZONA='" + cSazona + "' "
cSql += "AND B3M_TRIREC='" + cTriRec + "' AND B3M_TRIOCO='" + cTriOco + "' AND B3M_UF='" + cEstado + "' AND B3M_ITEM='" + citem + "' AND B3M_FORCON='" + ctipcon + "' "
cSql += "AND B3M_SEGMEN='" + cSeg + "' AND D_E_L_E_T_ = ' '"

cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBB3M",.F.,.T.)

If !TRBB3M->(Eof())
	lRetorno := .T.
	B3M->(dbGoTo(TRBB3M->RECB3M))
Else
	lRetorno := .F.
EndIf

TRBB3M->(DBCLOSEAREA())

Return lRetorno

Static Function GravaB3M(lInclui,cCodOpe,cSazona,cTipCon,cSeg,cEstado,cItem,cTriRec,cTriOco,nqtdeve,nqtdben,nvlrtot,nvlrrat)
Default lInclui	:= .T.
Default cCodOpe	:= '000000'
Default cSazona	:= '0'
Default cTipCon	:= '0'
Default cSeg		:= '0'
Default cEstado	:= 'XX' 
Default cItem		:= 'X' 
Default cTriRec	:= '000000'
Default cTriOco	:= '000000'
Default nqtdeve	:= 0
Default nqtdben	:= 0
Default nvlrtot	:= 0
Default nvlrrat	:= 0

RecLock("B3M",lInclui)
B3M->B3M_FILIAL	:= xFilial("B3H")
B3M->B3M_CODOPE	:= cCodOpe
B3M->B3M_SAZONA	:= cSazona
B3M->B3M_FORCON	:= cTipCon
B3M->B3M_SEGMEN	:= cSeg
B3M->B3M_UF			:= cEstado
B3M->B3M_ITEM		:= cItem
B3M->B3M_TRIREC	:= cTriRec
B3M->B3M_TRIOCO	:= cTriOco
//B3M->B3M_QTDEVE	:= nqtdeve
B3M->B3M_QTDBEN	:= nqtdben					
//B3M->B3M_VLRTOT	:= nvlrtot
//B3M->B3M_VLRRAT  := nvlrrat		
B3M->(MsUnlock())	

Return