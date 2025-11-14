#INCLUDE "totvs.ch"
//#INCLUDE "frameworkng.ch"
#include 'fileio.ch'
#include 'mntcontador.ch'

//redefined in frameworkng.ch **************
#DEFINE __VALID_OBRIGAT__  'O'
#DEFINE __VALID_UNIQUE__   'U'
#DEFINE __VALID_FIELDS__   'F'
#DEFINE __VALID_BUSINESS__ 'B'
#DEFINE __VALID_ALL__      'OUFB'
#DEFINE __VALID_NONE__     ''
//******************************************

#DEFINE   _BUSINESSOP_QUEBRA_        1
#DEFINE   _BUSINESSOP_VIRADA_        2

//------------------------------
// Força a publicação do fonte
//------------------------------
Function _MNTContador()
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTContador
Classe que realiza a manutenção dos contadores dos equipamentos tal como
lançamento, repasse para estruturas, quebra, virada, recálculo, validações,
entre outros.

@author Felipe Nathan Welter
@since 20/01/2017
@version P12
/*/
//---------------------------------------------------------------------
Class MNTContador FROM NGGenerico
	
	Method New() CONSTRUCTOR
	
	//METODOS PUBLICOS
	Method quebra()
	Method virada()
	
	//METODOS PRIVADOS
	Method validBusiness()
	
	//ATRIBUTOS PUBLICOS
	//--
	
	//ATRIBUTOS PRIVADOS
	Data lCont1	As Boolean //indica que realiza procedimentos com contador 1
	Data lCont2	As Boolean //indica que realiza procedimentos com contador 2
	
EndClass

//---------------------------------------------------------------------
/*/{Protheus.doc} New
Método inicializador da classe.
         
@author Felipe Nathan Welter
@since 20/01/2017
@version P12
@return Self O objeto criado.
/*/
//---------------------------------------------------------------------
Method New() Class MNTContador
		
	_Super:New()
	::SetAlias("STP")
	::SetAlias("TPP")
	::initFields(.T.)
	
	::setUniqueField("TP_FILIAL")
	::setUniqueField("TP_CODBEM")
	::setUniqueField("TP_DTLEITU")
	::setUniqueField("TP_HORA")
	
	::setUniqueField("TPP_FILIAL")
	::setUniqueField("TPP_CODBEM")
	::setUniqueField("TPP_DTLEIT")
	::setUniqueField("TPP_HORA")
	
	::setValidationType(__VALID_BUSINESS__)
	
	::cClassName := 'MNTContador'
	
Return Self

//---------------------------------------------------------------------
/*/{Protheus.doc} validBusiness
Método que realiza a validação da regra de negócio da classe.

@protected
@param nBOP Identificador da operação de negócio (_BUSINESSOP_QUEBRA_)
@author Felipe Nathan Welter
@since 20/01/2017
@version P12
@return lValid Validação ok.
@obs este método não é chamado diretamente.
/*/
//---------------------------------------------------------------------
Method validBusiness(nBOP) Class MNTContador
	
	Local lRet := .T., aRet := {.T.,''}
	Local cError := ''
	Local aArea := GetArea()
	Local cQuery, cAliasQry
	
	Local nOp := ::getOperation()
	
	//variaveis para virada
	Local nNewACUM, nNewVARD
	
	///001 - valida filtro ativo na ST9
	If !Empty(ST9->(dbFilter()))
		lRet := .F.
		cError := STR0001 //"Filtro ativo na tabela ST9 - pode apresentar inconsistência no repasse a estrutura."
	EndIf
	
	If nBOP == _BUSINESSOP_QUEBRA_
	
		If nOp == 3
			
			::lCont1 := !Empty(::getValue("TP_POSCONT")) .Or. !Empty(::getValue("TP_DTLEITU")) .Or. !Empty(::getValue("TP_HORA"))
			::lCont2 := !Empty(::getValue("TPP_POSCON")) .Or. !Empty(::getValue("TPP_DTLEIT")) .Or. !Empty(::getValue("TPP_HORA"))
			
			//103 - consiste campos obrigatórios (contador 1)
			//203 - consiste campos obrigatórios (contador 2)
			If !::lCont1 .And. !::lCont2
				lRet := .F.
				cError := STR0002 //"Nenhum campo de contador foi repassado para o registro da quebra."
			EndIf
			
			//-----------------------------------
			//Validações sobre equipamento (ST9)
			//-----------------------------------
			//001 - valida se equipamento está ativo
			
			dbSelectArea("ST9")
			dbSetOrder(01)
			dbSeek(xFilial("ST9")+ IIf( ::lCont1, ::getValue("TP_CODBEM"), ::getValue("TPP_CODBEM")))
			
			If lRet .And. ST9->T9_SITBEM <> 'A'
				lRet := .F.
				cError := STR0003 //"Equipamento não está ativo, portanto não pode receber quebra."
			EndIf

			//----------------------------------------
			//Validações sobre primeiro contador (STP)
			//----------------------------------------		
			If lRet .And. ::lCont1
				
				//102 - valida se equipamento tem contador próprio
				If ST9->T9_TEMCONT <> 'S'
					lRet := .F.
					cError := STR0004 //"Equipamento não tem contador próprio."
				EndIf
	
				//103 - consiste campos obrigatórios (contador 1)
				If lRet .And. Empty(::getValue("TP_CODBEM"))
					lRet := .F.
					cError := STR0005 + "TP_CODBEM" + STR0006 //"Campo " //" obrigatório."
				ElseIf lRet .And. Empty(::getValue("TP_POSCONT"))
					lRet := .F.
					cError := STR0005 + "TP_POSCONT" + STR0006 //"Campo " //" obrigatório."
				ElseIf lRet .And. Empty(::getValue("TP_DTLEITU"))
					lRet := .F.
					cError := STR0005 + "TP_DTLEITU" + STR0006 //"Campo " //" obrigatório."
				ElseIf lRet .And. Empty(::getValue("TP_HORA"))
					lRet := .F.
					cError := STR0005 + "TP_HORA" + STR0006 //"Campo " //" obrigatório."
				EndIf
				
				dbSelectArea("STP")
				dbSetOrder(05)
				//104 - consiste a existência de histórico para o contador 1 (ao menos um registro)
				If lRet .And. !dbSeek(xFilial("STP")+::getValue("TP_CODBEM"))
					lRet := .F.
					cError := STR0007 //'Histórico do bem sem lançamentos do contador 1.'
					
				//105 - verifica se não há registro com mesma data e hora (contador 1)
				ElseIf lRet .And. dbSeek(xFilial("STP") + ::getValue("TP_CODBEM") + DTOS(::getValue("TP_DTLEITU")) + ::getValue("TP_HORA"))
					lRet := .F.
					cError := STR0008 //'Registro de contador 1 já encontrado para chave filial + bem + dt.leitura + hora.'
				
				//106 - verifica a existência de registros posteriores, para garantir que a quebra seja o último lançamento (contador 1)
				ElseIf lRet
					cQuery := " SELECT COUNT(TP_CODBEM) AS TOTAL FROM " + RetSQLName("STP") + " STP"
					cQuery += " WHERE STP.TP_FILIAL = " + ValToSql(xFilial("STP"))
					cQuery += "   AND STP.TP_CODBEM = " + ValToSql(::getValue("TP_CODBEM"))
					cQuery += "   AND STP.TP_DTLEITU || STP.TP_HORA > " + ValToSql(DTOS(::getValue("TP_DTLEITU")) + ::getValue("TP_HORA"))
					cQuery += "   AND STP.D_E_L_E_T_ <> '*'"
					cQuery := ChangeQuery(cQuery)
					cAliasQry := GetNextAlias()
					dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
					If (cAliasQry)->TOTAL >= 1
						lRet := .F.
						cError := STR0009 //'Há registros posteriores ao lançamento da quebra (contador 1).'
					EndIf
					(cAliasQry)->(dbCloseArea())
				EndIf
			EndIf
			
			//----------------------------------------
			//Validações sobre segundo contador (TPE)
			//----------------------------------------		
			If lRet .And. ::lCont2
				dbSelectArea("TPE")
				dbSetOrder(01)
				If lRet .And. dbSeek(xFilial("TPE")+::getValue("TPP_CODBEM"))
				
					//202 - valida se segundo contador está ativo
					If FieldPos("TPE_SITUAC") > 0
						If TPE->TPE_SITUAC == '1'
							lRet := .F.
							cError := STR0010 //"Equipamento não tem contador 2 ativo."
						EndIf
					EndIf
					
					//203 - consiste campos obrigatórios (contador 2)
					If lRet .And. Empty(::getValue("TPP_CODBEM"))
						lRet := .F.
						cError := STR0005 + "TPP_CODBEM" + STR0006 //"Campo " //" obrigatório."
					ElseIf lRet .And. Empty(::getValue("TPP_POSCON"))
						lRet := .F.
						cError := STR0005 + "TPP_POSCON" + STR0006 //"Campo " //" obrigatório."
					ElseIf lRet .And. Empty(::getValue("TPP_DTLEIT"))
						lRet := .F.
						cError := STR0005 + "TPP_DTLEIT" + STR0006 //"Campo " //" obrigatório."
					ElseIf lRet .And. Empty(::getValue("TPP_HORA"))
						lRet := .F.
						cError := STR0005 + "TPP_HORA" + STR0006 //"Campo "  //" obrigatório."
					EndIf
				
					dbSelectArea("TPP")
					dbSetOrder(05)
					//204 - consiste a existência de histórico para o contador 2 (ao menos um registro)
					If lRet .And. !dbSeek(xFilial("TPP")+::getValue("TPP_CODBEM"))
						lRet := .F.
						cError := STR0011 //'Histórico do bem sem lançamentos do contador 2.'
						
					//205 - verifica se não há registro com mesma data e hora (contador 2)
					ElseIf lRet .And. dbSeek(xFilial("TPP") + ::getValue("TPP_CODBEM") + DTOS(::getValue("TPP_DTLEIT")) + ::getValue("TPP_HORA"))
						lRet := .F.
						cError := STR0012 //'Registro de contador 2 já encontrado para chave filial + bem + dt.leitura + hora.'
					
					//206 - verifica a existência de registros posteriores, para garantir que a quebra seja o último lançamento (contador 2)
					ElseIf lRet
						cQuery := " SELECT COUNT(TPP_CODBEM) AS TOTAL FROM " + RetSQLName("TPP") + " TPP"
						cQuery += " WHERE TPP.TPP_FILIAL = " + ValToSql(xFilial("TPP"))
						cQuery += "   AND TPP.TPP_CODBEM = " + ValToSql(::getValue("TPP_CODBEM"))
						cQuery += "   AND TPP.TPP_DTLEIT || TPP.TPP_HORA > " + ValToSql(DTOS(::getValue("TPP_DTLEIT")) + ::getValue("TPP_HORA"))
						cQuery += "   AND TPP.D_E_L_E_T_ <> '*'"
						cQuery := ChangeQuery(cQuery)
						cAliasQry := GetNextAlias()
						dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
						If (cAliasQry)->TOTAL >= 1
							lRet := .F.
							cError := STR0013 //'Há registros posteriores ao lançamento da quebra (contador 2).'
						EndIf
						(cAliasQry)->(dbCloseArea())
					EndIf
				
				EndIf
			EndIf
			
		ElseIf nOp == 4
		
		ElseIf nOp == 5
		
		EndIf
		
	ElseIf nBOP == _BUSINESSOP_VIRADA_
	
		If nOp == 3
		
			::lCont1 := !Empty(::getValue("TP_POSCONT")) .Or. !Empty(::getValue("TP_DTLEITU")) .Or. !Empty(::getValue("TP_HORA"))
			::lCont2 := !Empty(::getValue("TPP_POSCON")) .Or. !Empty(::getValue("TPP_DTLEIT")) .Or. !Empty(::getValue("TPP_HORA"))
			
			//303 - consiste campos obrigatórios (contador 1)
			//403 - consiste campos obrigatórios (contador 2)
			If !::lCont1 .And. !::lCont2
				lRet := .F.
				cError := STR0014 //"Nenhum campo de contador foi repassado para o registro da virada."
			EndIf
			
			//-----------------------------------
			//Validações sobre equipamento (ST9)
			//-----------------------------------
			//301 - valida se equipamento está ativo
			
			dbSelectArea("ST9")
			dbSetOrder(01)
			dbSeek(xFilial("ST9")+ IIf( ::lCont1, ::getValue("TP_CODBEM"), ::getValue("TPP_CODBEM")))
			
			If lRet .And. ST9->T9_SITBEM <> 'A'
				lRet := .F.
				cError := STR0015 //"Equipamento não está ativo, portanto não pode receber virada."
			EndIf
			
			//----------------------------------------
			//Validações sobre primeiro contador (STP)
			//----------------------------------------		
			If lRet .And. ::lCont1
				
				//102 - valida se equipamento tem contador próprio
				If lRet .And. ST9->T9_TEMCONT <> 'S'
					lRet := .F.
					cError := STR0004 //"Equipamento não tem contador próprio."
				EndIf
				
				//303 - consiste campos obrigatórios (contador 1)
				If lRet .And. Empty(::getValue("TP_CODBEM"))
					lRet := .F.
					cError := STR0005 + "TP_CODBEM" + STR0006 //"Campo " //" obrigatório."
				ElseIf lRet .And. Empty(::getValue("TP_POSCONT"))
					lRet := .F.
					cError := STR0005 + "TP_POSCONT" + STR0006 //"Campo " //" obrigatório."
				ElseIf lRet .And. Empty(::getValue("TP_DTLEITU"))
					lRet := .F.
					cError := STR0005 + "TP_DTLEITU" + STR0006 //"Campo " //" obrigatório."
				ElseIf lRet .And. Empty(::getValue("TP_HORA"))
					lRet := .F.
					cError := STR0005 + "TP_HORA" + STR0006 //"Campo " //" obrigatório."
				EndIf
				
				//304 - valida limite do contador 1
				If lRet
					aRet := CHKPOSLIM(::getValue("TP_CODBEM"), ::getValue("TP_POSCONT"), 1,Nil,.F.)
					lRet := aRet[1]
					cError := aRet[2]
				EndIf
				
				//305 - consistência da virada de contador 1
				If lRet 
					aRet := NGCHKVIRAD( ::getValue("TP_CODBEM"), ::getValue("TP_DTLEITU"), ::getValue("TP_POSCONT"), ::getValue("TP_HORA"), 1,Nil,.F.)
					lRet := aRet[1]
					cError := aRet[2]
				EndIf
				
				//306 - validação do limite da variação dia, contador 1
				If lRet 
					nNewACUM := (ST9->T9_LIMICON - ST9->T9_POSCONT) + ::getValue("TP_POSCONT") + ST9->T9_CONTACU
					nNewVARD := NGVARIADT( ::getValue("TP_CODBEM"), ::getValue("TP_DTLEITU"), 1, nNewACUM, .F., .T.)
					aRet := NGCHKLIMVAR( ST9->T9_CODBEM, ST9->T9_CODFAMI, 1, nNewVARD, .F., .F.)
					lRet := aRet[1]
					cError := aRet[2]
				EndIf
				
			EndIf
			
			If lRet .And. ::lCont2
			
				dbSelectArea("TPE")
				dbSetOrder(01)
				If lRet .And. dbSeek(xFilial("TPE")+::getValue("TPP_CODBEM"))
				
					//402 - valida se segundo contador está ativo
					If FieldPos("TPE_SITUAC") > 0
						If TPE->TPE_SITUAC == '1'
							lRet := .F.
							cError := STR0010 //"Equipamento não tem contador 2 ativo."
						EndIf
					EndIf
					
					//403 - consiste campos obrigatórios (contador 2)
					If lRet .And. Empty(::getValue("TPP_CODBEM"))
						lRet := .F.
						cError := STR0005 + "TPP_CODBEM" + STR0006 //"Campo " //" obrigatório."
					ElseIf lRet .And. Empty(::getValue("TPP_POSCON"))
						lRet := .F.
						cError := STR0005 + "TPP_POSCON" + STR0006 //"Campo " //" obrigatório."
					ElseIf lRet .And. Empty(::getValue("TPP_DTLEIT"))
						lRet := .F.
						cError := STR0005 + "TPP_DTLEIT" + STR0006 //"Campo " //" obrigatório."
					ElseIf lRet .And. Empty(::getValue("TPP_HORA"))
						lRet := .F.
						cError := STR0005 + "TPP_HORA" + STR0006 //"Campo "  //" obrigatório."
					EndIf
				EndIf
				
				//404 - valida limite do contador 2
				If lRet
					aRet := CHKPOSLIM(::getValue("TPP_CODBEM"), ::getValue("TPP_POSCON"), 2, Nil, .F.)
					lRet := aRet[1]
					cError := aRet[2]
				EndIf
				
				//405 - consistência da virada de contador 2			
				If lRet
					aRet := NGCHKVIRAD( ::getValue("TPP_CODBEM"), ::getValue("TPP_DTLEIT"), ::getValue("TPP_POSCON"), ::getValue("TPP_HORA"), 2,Nil,.F.)
					lRet := aRet[1]
					cError := aRet[2]
				EndIf
				
				//306 - validação do limite da variação dia, contador 2
				If lRet
					nNewACUM := (TPE->TPE_LIMICO - TPE->TPE_POSCON) + ::getValue("TPP_POSCON") + TPE->TPE_CONTAC
					nNewVARD := NGVARIADT( ::getValue("TPP_CODBEM"), ::getValue("TPP_DTLEIT"), 2, nNewACUM, .F., .T.)
					aRet := NGCHKLIMVAR( ST9->T9_CODBEM, ST9->T9_CODFAMI, 2, nNewVARD, .F., .F.)
					lRet := aRet[1]
					cError := aRet[2]
				EndIf
			
			EndIf
				
		
		ElseIf nOp == 4
		
		ElseIf nOp == 5
		
		EndIf
	
	
	EndIf
	
	
	
	If !lRet
		::addError(cError)
	EndIf
	
	RestArea(aArea)
	
Return lRet

//---------------------------------------------------------------------
/*/{Protheus.doc} quebra
Método para realizar a quebra de contador.

@author Felipe Nathan Welter
@since 20/01/2017
@version P12
/*/
//---------------------------------------------------------------------
Method quebra() Class MNTContador
	
	Local aArea	:= GetArea()
	Local lRet	:= .F., nX
	
	If ::validBusiness(_BUSINESSOP_QUEBRA_)
		lRet := .T.
	EndIf
	
	If lRet
		
		BeginTran()
		
		If ::lCont1
			//carrega toda a estrutura que recebe contador
			aSTC := NGESTCSTC(::getValue("TP_CODBEM"))
			aAdd(aSTC,::getValue("TP_CODBEM"))  
			
			//para cada componente da estrutura...
			For nX := 1 To Len(aSTC)
				
				dbSelectArea("ST9")
				dbSetOrder(01)
				If dbSeek(xFilial("ST9") + aSTC[nX])
					
					//101 - atualiza informações do cadastro de bens
					RecLock("ST9",.F.)
					ST9->T9_POSCONT := ::getValue("TP_POSCONT")
					If ::getValue("TP_DTLEITU") > ST9->T9_DTULTAC
						ST9->T9_DTULTAC := ::getValue("TP_DTLEITU")
					EndIf
					MsUnlock()
					
					//102 - grava registro de histórico na STP
					NGGRAVAHIS(ST9->T9_CODBEM,::getValue("TP_POSCONT"),ST9->T9_VARDIA,::getValue("TP_DTLEITU"),;
							   ST9->T9_CONTACU,ST9->T9_VIRADAS,::getValue("TP_HORA"),1,"Q")
					
				EndIf
			Next nX
		EndIf
			
		//--------------------------------------
		
		If ::lCont2
			//carrega toda a estrutura que recebe contador
			aSTC := NGESTCSTC(::getValue("TPP_CODBEM"))
			aAdd(aSTC,::getValue("TPP_CODBEM"))  
			
			//para cada componente da estrutura...
			For nX := 1 To Len(aSTC)
				dbSelectArea("TPE")
				dbSetOrder(01)
				If dbSeek(xFilial("TPE") + aSTC[nX])
				
					//201 - atualiza informações do segundo contador
					RecLock("TPE",.F.)
					TPE->TPE_POSCON := ::getValue("TPP_POSCON")
					If ::getValue("TPP_DTLEIT") > TPE->TPE_DTULTA 
						TPE->TPE_DTULTA := ::getValue("TPP_DTLEIT")
					EndIf   
					MsUnlock()
					
					//202 - grava registro de histórico na TPP
					NGGRAVAHIS(TPE->TPE_CODBEM,::getValue("TPP_POSCON"),TPE->TPE_VARDIA,::getValue("TPP_DTLEIT"),;
							   TPE->TPE_CONTAC,TPE->TPE_VIRADA,::getValue("TPP_HORA"),2,"Q")    
					
				EndIf
			Next nX
		EndIf

		EndTran()
		
	EndIf
	
	RestArea(aArea)
	
Return lRet



//---------------------------------------------------------------------
/*/{Protheus.doc} virada
Método para realizar a virada de contador.

@author Felipe Nathan Welter
@since 03/02/2017
@version P12
/*/
//---------------------------------------------------------------------
Method virada() Class MNTContador
	
	Local aArea	:= GetArea()
	Local lRet	:= .F., nX
	
	If ::validBusiness(_BUSINESSOP_VIRADA_)
		lRet := .T.
	EndIf
	
	If lRet
		
		BeginTran()
		
		If ::lCont1
			//301 - grava registro de histórico de contador 1 pela NGRETCON
			NGTRETCON( ::getValue("TP_CODBEM"), ::getValue("TP_DTLEITU"), ::getValue("TP_POSCONT"), ::getValue("TP_HORA"), 1, Nil, .T., "V")
		EndIf
			
		//--------------------------------------
		
		If ::lCont2
			//401 - grava registro de histórico de contador 2 pela NGRETCON
			NGTRETCON( ::getValue("TPP_CODBEM"), ::getValue("TPP_DTLEIT"), ::getValue("TPP_POSCON"), ::getValue("TPP_HORA"), 2, Nil, .T., "V")
		EndIf

		EndTran()
		
	EndIf
	
	RestArea(aArea)
	
Return lRet


