#INCLUDE "PROTHEUS.CH"
#INCLUDE "RHUPDNEW.CH"

// DATA DA ULTIMA ATUALIZACAO REALIZADA
//#define CMP_LAST_UPDATED "26/01/2009"			//-01-"Ajuste - Solicitacao de Postos"
//#define CMP_LAST_UPDATED "04/01/2011"           //-02-"Ajuste - Solicitacao de Postos"
//#define CMP_LAST_UPDATED "13/03/2014"           //-03-"Ajuste - Substituicao de Postos"
//#define CMP_LAST_UPDATED "17/11/2014"           //-04-"Criacao do parametro MV_APRPOST"
#define CMP_LAST_UPDATED "29/06/2016"           //-05-Ajuste na consulta padrão RD4FIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³RHUpdOrg  ³ Autor ³ Rogerio Ribeiro               ³ Data ³ 06/08/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualizacao dos dicionarios para Arquitetura Organizacional        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RHUpdOrg  - Para execucao a partir do Remote                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL               ³±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programador  ³ Data     ³ Chamado  ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Alceu P.     ³04/01/2011³30100/2010³Criacao da consulta padrao RB0602 retorno  ³±±
±±³             ³          ³          ³Tabela e Nivel.                            ³±±
±±³M. Silveira  ³21/03/2013³    TGSVYI³Ajuste no UPD1 p/tratar Gestao Corporativa.³±±
±±³Mohanad      ³18/04/2014³M_RH003   ³Criacao de campo RBX_AFAST e parametro     ³±±
±±³             ³          ³315504    ³MV_ORGSUB                                  ³±±
±±³Gustavo M.   ³08/12/2014³TRFEZO    ³Criacao do parametro MV_APRPOST.		      ³±±
±±³             ³          ³          ³				                              ³±±
±±³Raquel Hager ³29/06/2016³TVHVF1    ³Inclusão da função Rd4CarEmp no F3 RD4FIL. ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
MAIN FUNCTION RHUpdOrg()
	Local cMsg := ""
	Private cTitTop := OemToAnsi(STR0001)	//"Atualizacao de Dados"

	cArqEmp := "SIGAMAT.EMP"
	nModulo	:= 70
	__cInterNet := Nil

	#IFDEF TOP
		TCInternal(5, '*OFF') //-- Desliga Refresh no Lock do Top
	#ENDIF

	SET DELETED ON

	//ABERTURA DO SIGAMAT
	OpenSm0()
	DbGoTop()	

	//VERIFICA SE A ROTINA ESTAH SENDO EXECUTADA VIA MENU
	IF ( Type( "oMainWnd" ) == "O" )
		cMsg := OemToAnsi(STR0002) + CRLF	//"Esta rotina nao Pode ser Executada a Partir do Menu."
		cMsg += CRLF
		cMsg += OemToAnsi(STR0003)	//"Devera ser executada via IDE ou atraves do SIGAADV."
		MsgInfo( OemToAnsi(cMsg) , OemToAnsi(STR0011) )	//"Atencao !"
		Return( NIL )
	EndIF

	//  DEVIDO O MODO DE ATUALIZACAO RHUPDORG TER MUDADO PARA SER EXECUTADO VIA RHUPDMOD, ESTAREMOS
	//  DESCONTINUANDO ESTA FUNCAO ORGMFUNC(), APRESENTANDO UMA MENSAGEM DE ALERTA E FORCANDO O USO 
	//  DA FUNCAO RHUPDMOD.                                                                         
	cLanguage := GetSrvProfString("RpoLanguage","")
	If Upper(cLanguage) == "PORTUGUESE"
		MsgAlert("Por favor, use a funcao RHUPDMOD !")
	ElseIf Upper(cLanguage) == "SPANISH"
		MsgAlert("Por favor, use la funciÃ³n RHUPDMOD !")
	ElseIf Upper(cLanguage) == "ENGLISH"
		MsgAlert("Please, use the function RHUPDMOD !")
	EndIf
Return

//-----------------------------------------------------------------------------
//<summary>
//		
//</summary>
//<remarks></remarks>
//<history>
// 	<change date="07/08/2008" user="rogerio.ribeiro">Criacao da funcao.</change>
//</history>
//-----------------------------------------------------------------------------                     
Function ORGUpdField(cAlias, nOrder, cIndexKey, cField, cNewValue, cTestValue, bBlockValue, cLog)
	Local aArea := (cAlias)->(GetArea())
	Local lRet := .F.
	Local nFieldPos := 0
	Default cLog:= ""

	dbSelectArea(cAlias)
	(cAlias)->(dbSetOrder(nOrder))
	
	// verifica se o registro existe no alias
	If !(cAlias)->(dbSeek(cIndexKey))
		RestArea(aArea)
		Return lRet
	EndIf
	
	// verificar se o campo existe no alias
	nFieldPos := (cAlias)->(FieldPos(cField))
	
	If nFieldPos == 0
		RestArea(aArea)
		Return lRet
	EndIf

	//aAdd(aLog,"      Modificacao de Dicionario Forcada:"+cAlias+" "+cField)
	//aAdd(aLog,"                             Antes.....:"+AllTrim(Upper(ValXType((cAlias)->(FieldGet(nFieldPos))))))
	//aAdd(aLog,"                             Depois....:"+AllTrim(Upper(ValXType(cNewValue))))

	If bBlockValue == Nil		
		// teste por valor
		If cTestValue == Nil			
			// se o teste nao existe altera o valor
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, cNewValue))
			MsUnlock()
			
			RestArea(aArea)
			lRet := .T.
		Else
			
			// se o teste existe, testa e altera o valor
			If AllTrim(Upper(cTestValue)) == AllTrim(Upper((cAlias)->(FieldGet(nFieldPos))))
				RecLock(cAlias, .F.)
				(cAlias)->(FieldPut(nFieldPos, cNewValue))
				MsUnlock()
				
				RestArea(aArea)
				lRet := .T.
			EndIf
		EndIf
	Else		
		// teste por bloco - nao implementado
		RestArea(aArea)
		Return lRet
	EndIf
	     
	cLog += "   " + OemToAnsi(STR0067) + " - " + OemToAnsi(STR0077) + ": " + cIndexKey + CRLF			//"Campo"
	
	RestArea(aArea)
Return lRet


//-----------------------------------------------------------------------------
//<summary>
//		
//</summary>
//<remarks></remarks>
//<history>
// 	<change date="07/08/2008" user="rogerio.ribeiro">Criacao da funcao.</change>
//</history>
//-----------------------------------------------------------------------------
Function ValXType(cVar,cRetTip)
	Local cRet	:=''
	Local aRet	:={}
	
	Default cRetTip := "C"
	
	cTip:=Valtype(cVar)
	If cTip="C"
		aRet:={cVar,Val(cVar),cToD(cVar)}
	ElseIf cTip="N"
		aRet:={If(cVar<>0,Str(cVar),''),cVar,cToD("")}
	ElseIf cTip="D"
		aRet:={dToc(cVar),0,cVar}
	EndIf
	cRet:=aRet[If(cRetTip="C",1,If(cRetTip="N",2,3))]
Return cRet
 
//-----------------------------------------------------------------------------
//<summary>
//		
//</summary>
//<remarks></remarks>
//<history>
// 	<change date="07/08/2008" user="rogerio.ribeiro">Criacao da funcao.</change>
//</history>
//-----------------------------------------------------------------------------
Function OrgUpdTables()
	Local cText:= CRLF + OemToAnsi(STR0075) + CRLF		//"ATUALIZACAO DA BASE DE DADOS"
	Local aTables:= {"RBU", "RBT", "RBX", "RBV", "RBZ", "RCX", "RD4", "RH0", "RH1"}
	Local i      := 0
	
	For i := 1 To Len(aTables)
		GPIncProc(OemToAnsi(STR0024) + "["+aTables[i]+"]")	//"Atualizando estruturas. Aguarde..."
		
		If Select(aTables[i])>0
			dbSelecTArea(aTables[i])
			dbCloseArea()
		EndIf
		
		X31UpdTable(aTables[i])
		
		If __GetX31Error()
			Alert(__GetX31Trace())
			Aviso(	OemToAnsi(STR0011), ;					//"Atencao !"
					OemToAnsi(STR0025)+ aTables[i] +;		//"Ocorreu um erro desconhecido durante a atualizacao da tabela : "
					OemToAnsi(STR0026), ;					//". Verifique a integridade do dicionÃ¡rio e da tabela."
					{OemToAnsi(STR0027)},2)					//"Continuar"
				
			cText += OemToAnsi(STR0025)+aTables[i] + CRLF	//"Ocorreu um erro desconhecido durante a atualizacao da tabela : "										
		Else
			cText += "   " + OemToAnsi(STR0076) + " - " + aTables[i] + CRLF			//"Tabela Atualizada"
		EndIf
	Next nCont
Return cText

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CMPUpdFIELD³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza um determinado campo de uma tabela                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada              ³±±
±±|          ³ cIndexKey   - índice de pesquisa utilizado                  ³±±
±±|          ³ cField      - campo a ser atualizado                        ³±±
±±|          ³ uNewValue   - novo valor a ser gravado                      ³±±
±±|          ³ uTestValue  - valor de teste                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CMPUpdField(cAlias, nOrder, cIndexKey, cField, uNewValue, uTestValue)

Local aArea       := (cAlias)->(GetArea())
Local lRet        := .F.
Local nFieldPos   := 0
Local aStruct     := {}
Local nPosField   := 0
Local uValueField := 0                

	dbSelectArea(cAlias)
	(cAlias)->(dbSetOrder(nOrder))

	// verifica se o registro existe no alias
	If !(cAlias)->(dbSeek(cIndexKey))
		RestArea(aArea)
		Return lRet	
	EndIf
	
	// verificar se o campo existe no alias
	nFieldPos := (cAlias)->(FieldPos(cField))
	
	If nFieldPos == 0
		RestArea(aArea)
		Return lRet
	EndIf

	// teste por valor
	If uTestValue == Nil
		// se o teste nao existe altera o valor
		RecLock(cAlias, .F.)
		(cAlias)->(FieldPut(nFieldPos, uNewValue))
		MsUnlock()
		
		IF Alltrim(cField) == "X3_TAMANHO"  // Se Alterar o Tamanho do campo atualiza a estrutura da Tabela
			X31UpdTable(SX3->X3_ARQUIVO)
			If __GetX31Error()
				Alert(__GetX31Trace())
			Endif		
		Endif 
		
		RestArea(aArea)							
		lRet := .T.
	Else
 
		uValueField := (cAlias)->(FieldGet(nFieldPos))
			
		aStruct := (cAlias)->(dbStruct())
		nPosFIELD := aScan( aStruct ,{|aField|Alltrim(Upper(aField[1])) == Alltrim(Upper(cField)) } )
		If nPosFIELD >0 
			
			// se for caracter deve retirar os brancos e maiusculas antes de comparar.
			If aStruct[nPosFIELD][2] == "C"
				uValueField := AllTrim(Upper(uValueField))
				uTestValue  := AllTrim(Upper(uTestValue))
			EndIf
		EndIf
			
		// se o teste existe, testa e altera o valor  		
		If uTestValue == uValueField
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uNewValue))
			MsUnlock()

			RestArea(aArea)							
			lRet := .T.
		EndIf
	EndIf
	RestArea(aArea)
Return lRet

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Funcao    ³LoadListOrg³ Autor ³Igor Franzoi           ³ Data ³26/01/2009³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descricao ³Carrega a lista de atualizacoes do SIGAORG					 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³LoadListOrg													 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ RHUPDMOD													 ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function LoadListOrg()

aAdd(aLista, { .F., "01"  , OemToAnsi(STR0001)	, Ctod("26/01/2009"), Ctod("//") }) //"Atualização de Dados"
aAdd(aLista, { .F., "02"  , OemToAnsi(STR0002)	, Ctod("04/01/2010"), Ctod("//") }) //"Consulta Padrao - Q3_TABELA"
aAdd(aLista, { .F., "03"  , OemToAnsi(STR0084)	, Ctod("13/03/2014"), Ctod("//") }) //"Ajuste - Substituicao de Postos"
aAdd(aLista, { .F., "04"  , OemToAnsi(STR0085)	, Ctod("17/11/2014"), Ctod("//") }) //"Ajuste - Solicitação de Postos"
Aadd(aLista, { .F., "05"  , OemToAnsi(STR0086)  , Ctod("29/06/2016"), Ctod("//") }) //"Ajuste no SXB - Consulta RD4FIL

Return (Nil)

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Funcao    ³LoadUpdOrg ³ Autor ³Igor Franzoi           ³ Data ³26/01/2009³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descricao ³Carrega as atualizacoes do SIGAORG por pais			 		 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³LoadUpdOrg													 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ RHUPDMOD												 	 ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function LoadUpdOrg( cAtu )

Local cPath	:= ""

DEFAULT cAtu := ""

//"Ajuste - Solicitacao de Postos"
If ( cAtu == "01" )

	//--Solicitacao de postos	
	aAdd( aSX3Cpos, { "RBT","30","RBT_TIPOR","C",1,0,"Tip. Origem","Tip. Origen","Type Origin","Origem da Solicitacao","Origen de ","","@!","Pertence('12')","€€€€€€€€€€€€€€ ","","",1,"","","","","N","V","R","","","1=SolicitaÃ§Ã£o;2=Aumento","1=Solicitar;2=Aumentar","1=Request;2=Increase","","","","","","S","","" } )
	aAdd( aSX3Cpos, { "RBT","31","RBT_CODPOS","C",9,0,"Cod. Posto","Cod. Puesto","Cod. Position","CÃ³digo de Posto","Codigo de Puesto","Code Position","@!","","€€€€€€€€€€€€€€ ","","",1,"","","","","N","V","R","","","","","","","","","","","S","","" } )
	aAdd( aSX3Cpos, { "RBU","31","RBU_NPOSTO","N",5,0,"Qtde. Max.","Cantid. Max.","Max. Qty.","Qtde. Maxima de Ocupantes","Cantid. Maxima Ocupantes","Max. Qty. of Occupants","99999","","Â€Â€Â€Â€Â€Â€Â€Â€Â€Â€Â€Â€Â€Â€Â¨","1","",1,"Â‡Â€","","","","N","V","R","","","","","","","","","","","S","","" } )
	aAdd( aSX3Cpos, { "RBX","30","RBX_TIPOR","C",1,0,"Tip. Origem","Tip. Origen","Type Origin","Origem da SolicitaÃ§Ã£o","Origen de ","","@!","Pertence('12')","€€€€€€€€€€€€€€ ","","",1,"","","","","N","V","R","","","1=SolicitaÃ§Ã£o;2=Aumento","1=Solicitar;2=Aumentar","1=Request;2=Increase","","","","","","S","","" } )	
	aAdd( aSX3Cpos, { "RBX","31","RBX_CODPOS","C",9,0,"Cod. Posto","Cod. Puesto","Cod. Position","CÃ³digo de Posto","Codigo de Puesto","Code Position","@!","","€€€€€€€€€€€€€€ ","","",1,"","","","","N","V","R","","","","","","","","","","","S","","" } )   

	//--RHUPDORG
	Aadd(aSiXCpos, {"RBV", "2", "RBV_FILIAL+RBV_CODGRP+RBV_EMPVIS+RBV_FILVIS+RBV_CODVIS+RBV_TIPO+RBV_ACAO",	"Cod. Grupo + Emp. Visao + Fil. Visao + Cod. Visao + Tipo + Acao",		"Cod. Grupo + Emp. Vision + Suc. Vision + Cod. Vision + Tipo + Accion",	"Group Code + View Comp. + View Br. + View Code + Type + Action",	"S", "", "", "S"})
	Aadd(aSiXCpos, {"RBZ", "2", "RBZ_FILIAL+RBZ_CODUSR+RBZ_EMPVIS+RBZ_FILVIS+RBZ_CODVIS+RBZ_TIPO+RBZ_ACAO",	"Cod. Usuario + Emp. Visao + Fil. Visao + Cod. Visao + Tipo + Acao",	"Cod. Usu. + Emp. Vision + Suc. Vision + Cod. Vision + Tipo + Accion",	"User Code + View Comp. + View Br. + View Code + Type + Action", 	"S", "", "", "S"})
	Aadd(aSiXCpos, {"RCX", "1", "RCX_FILIAL+RCX_POSTO+RCX_FILOCU+RCX_CODOCU", 			  					"Cod. Posto + Fil. Pessoa + Cod. Pessoa", 								"Cod. Puesto + Suc. Persona + Cod. Persona", 							"Pos. Code + Pers.Branch + Person Code", 							"S", "", "", "S"})
	Aadd(aSiXCpos, {"RCX", "2", "RCX_FILIAL+RCX_POSTO+RCX_FILFUN+RCX_MATFUN", 								"Cod. Posto + Fil. Func. + Mat. Func.", 								"Cod. Puesto + Suc. Emp. + Mat. Empl.", 								"Pos. Code + Emp. Branch + Emp. Reg.", 								"S", "", "", "S"})
	Aadd(aSiXCpos, {"RCX", "3", "RCX_FILIAL+RCX_FILOCU+RCX_CODOCU+RCX_POSTO", 								"Fil. Pessoa + Cod. Pessoa + Cod. Posto", 								"Suc. Persona + Cod. Persona + Cod. Puesto", 							"Pers.Branch + Person Code + Pos. Code", 							"S", "", "", "S"})
	Aadd(aSiXCpos, {"RCX", "4", "RCX_FILIAL+RCX_FILFUN+RCX_MATFUN+RCX_POSTO", 								"Fil. Func. + Mat. Func. + Cod. Posto", 								"Suc. Emp. + Mat. Empl. + Cod. Puesto", 								"Emp. Branch + Emp. Reg. + Pos. Code", 								"S", "", "", "S"})
	Aadd(aSiXCpos, {"RCX", "5", "RCX_FILIAL+RCX_FILOCU+RCX_CODOCU+RCX_FILFUN+RCX_MATFUN",					"Fil. Pessoa + Cod. Pessoa + Fil. Func. + Mat. Func.",					"Suc. Persona + Cod. Persona + Suc. Emp. + Mat. Empl.",					"Pers.Branch + Person Code + Emp. Branch + Emp. Reg.",				"S", "", "", "S"})
	Aadd(aSiXCpos, {"RD4", "5", "RD4_FILIAL+RD4_CODIGO+RD4_CODIDE", 										"Codigo + Cod. Ident.", 							  					"Codigo + Cod. Ident.", 												"Code + Ident.Code", 												"S", "", "", "S"})	
	Aadd(aSiXCpos, {"RD4", "6", "RD4_FILIAL+RD4_EMPIDE+RD4_FILIDE+RD4_CODIDE", 								"Emp. Ident. + Filial Ident + Cod. Ident.", 		  					"Emp. Ident. + Sucursal Id. + Cod. Ident.",								"Ident.Cia + Ident.Branch + Ident.Code",							"S", "", "", "S"})
	Aadd(aSiXCpos, {"RD4", "7", "RD4_FILIAL+RD4_CODIGO+RD4_EMPIDE+RD4_FILIDE+RD4_CODIDE",					"Codigo + Emp. Ident. + Filial Ident + Cod. Ident.",  	   				"Codigo + Emp. Ident. + Sucursal Id. + Cod. Ident.",					"Code + Ident.Cia + Ident.Branch + Ident.Code", 					"S", "", "", "S"})
	Aadd(aSiXCpos, {"RH0", "1", "RH0_FILIAL+RH0_CODIGO+RH0_SEGMEN", 										"Codigo + Segmento",													"Codigo + Segmento",													"Code + Segment",													"S", "", "", "S"})
	Aadd(aSiXCpos, {"RH1", "1", "RH1_FILIAL+RH1_CODIGO", 													"Codigo", 																"Codigo", 																"Code", 															"S", "", "", "S"})
	Aadd(aSiXCpos, {"RH1", "2", "RH1_FILIAL+RH1_TABELA+RH1_CAMPO", 											"Tabela + Campo",														"Tabla + Campo", 														"Table + Field",													"S", "", "", "S"})

	#IFNDEF TOP
		cPath	:= "\DATA\"
	#ENDIF

	Aadd(aSX2Cpos, {"RCX", cPath, "RCX" + SM0->M0_CODIGO + "0", "Ocupantes do posto",		"Ocupantes del puesto",			"Position Employees",	"", "E", 0, "", "", 								"N"})
	Aadd(aSX2Cpos, {"RH0", cPath, "RH0" + SM0->M0_CODIGO + "0", "Itens de Segmentos",		"Itens de Segmentos",			"Segment Items", 		"", "C", 0, "", "RH0_FILIAL+RH0_CODIGO+RH0_SEGMEN",	"N"})
	Aadd(aSX2Cpos, {"RH1", cPath, "RH1" + SM0->M0_CODIGO + "0", "Definicao de Segmentos",	"Definicacion de Segmentos", 	"Segment Definitions", 	"", "C", 0, "", "RH1_FILIAL+RH1_CODIGO",			"N"})

	CMPUpdField("SX3", 2, "RBU_ESTRUT",	"X3_ORDEM",	"30")
	CMPUpdField("SX3", 2, "RBT_REMUNE",	"X3_USADO",	"€€€€€€€€€€€€€€ ")
	CMPUpdField("SX3", 2, "RBT_FGTS",	"X3_USADO",	"€€€€€€€€€€€€€€ ")	
	CMPUpdField("SX3", 2, "RBX_JUSTIF",	"X3_F3",	"JP")		

	Aadd(aSX3Cpos, {"RBU", "29", "RBU_SUBST",	"C",  1, 				0, "Substituto",	"Sustituto",	"Substitute",	"Substituto",				"Sustituto",				"Substitute",				"@!",	"",					"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "","", 1, "Ã¤Ã‡", "", "", "", "N", "V", "R", "", "", "1=Sim;2=NÃ£o", "1=Si;2=No", "1=Yes;2=No", "", "", "", "", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RCX", "01", "RCX_FILIAL",	"C",  FWGETTAMFILIAL, 	0, "Filial",		"Sucursal",		"Branch",		"Filial", 					"Sucursal",					"Branch", 					"@!",	"",	 				"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "", 				"SM0",	1, "Ã¤Ã‡", "", "", "", "N", "V", "R", "", "", "", "", "", "", "", "", "033", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RCX", "02", "RCX_POSTO",	"C",  9, 				0, "Cod. Posto",	"Cod. Puesto",	"Pos. Code",	"Codigo do Posto",			"Codigo del Puesto",		"Position Code", 			"@!",	"",					"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "", 				"RCL",	1, "Ã¤Ã‡", "", "", "", "S", "A", "R", "", "", "", "", "", "", "", "", "026", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RCX", "03", "RCX_TIPOCU",	"C",  1, 				0, "Tipo Ocup.",	"Tipo Ocup.",	"Occ. Type",	"Tipo Ocupante",			"Tipo Ocupante",			"Occ. Type",				"@!",	"NaoVazio()",		"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "'1'", 			"",		1, "Ã¤Ã‡", "", "", "", "S", "A", "R", "", "", "1=Funcionario;2=Pessoa", "1=Empleado;2=Persona", "1=Employee;2=Person", "", "", "", "", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RCX", "04", "RCX_DTINI",	"D",  8, 				0, "Data Inicio",	"Fecha Inicio",	"Init. Date",	"Data Inicial da OcupaÃ§Ã£o",	"Fecha Inicial Ocupacion",	"Initial Occupation Date",	"@D",	"NaoVazio()",		"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "dDataBase", 	"",		1, "Ã Ã‡", "", "", "", "N", "A", "R", "", "", "", "", "", "", "", "", "", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RCX", "05", "RCX_DTFIM",	"D",  8, 				0, "Data Final",	"Fecha Final",	"Final Date",	"Data Final da OcupaÃ§Ã£o",	"Fecha Final de Ocupacion", "Final Occupation Date",	"@D",	"", 				"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "", 				"",		1, "Ã¤Ã‡", "", "", "", "S", "A", "R", "", "", "", "", "", "", "", "", "", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RCX", "06", "RCX_FILFUN",	"C",  FWGETTAMFILIAL,	0, "Fil. Func.",	"Suc. Emp.",	"Emp. Branch",	"Filial do Funcionario",	"Sucursal del Empleado",	"Employee Branch",			"@!",	"",					"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "", 				"SM0",	1, "Ã¤Ã‡", "", "", "", "S", "A", "R", "", "", "", "", "", "", "", "", "033", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RCX", "07", "RCX_MATFUN",	"C",  6,			 	0, "Mat. Func.",	"Mat. Empl.",	"Emp. Reg.",	"Matricula do Funcionario",	"Matricula del Empleado",	"Employee Registration",	"@!",	"RCXMatVld()",		"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "", 				"SRA",	1, "Ã¤Ã‡", "", "S", "", "S", "A", "R", "", "", "", "", "", "", "", "", "", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RCX", "08", "RCX_NOMFUN",	"C", 30, 				0, "Nom. Func.",	"Nom. Emp.",	"Empl. Name",	"Nome do Funcionario",		"Nombre del Empleado",		"Employee Name", 			"@!",	"", 				"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "RCXNFunIni()",	"",		1, "Ã¤Ã‡", "", "", "", "S", "V", "V", "", "", "", "", "", "", "", "", "", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RCX", "09", "RCX_FILOCU",	"C",  FWGETTAMFILIAL,	0, "Fil. Pessoa",	"Suc. Persona",	"Pers.Branch",	"Filial da Pessoa",			"Sucursal de la Persona",	"Person Branch", 			"@!",	"", 				"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "", 				"SM0",	1, "Ã¤Ã‡", "", "", "", "S", "A", "R", "", "", "", "", "", "", "", "", "033", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RCX", "10", "RCX_CODOCU",	"C",  6, 				0, "Cod. Pessoa",	"Cod. Persona",	"Person Code",	"Codigo da Pessoa",			"Codigo de la Persona",		"Person Code", 				"@!",	"RCXOcuVld()", 		"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "", 				"RD0",	1, "Ã¤Ã‡", "", "S", "", "S", "A", "R", "", "", "", "", "", "", "", "", "", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RCX", "11", "RCX_NOMOCU",	"C", 30, 				0, "Nome Pessoa",	"Nomb Persona",	"Name",			"Nome do Ocupante",			"Nombre del Ocupante",		"Occup. Name", 				"@!",	"", 				"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "RCXNOcuIni()",	"",		1, "Ã¤Ã‡", "", "", "", "S", "V", "V", "", "", "", "", "", "", "", "", "", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RCX", "12", "RCX_SUBST",	"C",  1, 				0, "Substituto",	"Sustituto",	"Substitute",	"Substituto", 				"Sustituto",				"Substitute", 				"@!",	"RCXSubsVld()", 	"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "'2'",			"",		1, "Ã¤Ã‡", "", "", "", "S", "A", "R", "", "", "1=Sim;2=NÃ£o", "1=Si;2=No", "1=Yes;2=No", "", "", "", "", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RCX", "13", "RCX_CODMOV",	"C", 10, 				0, "Cod. Mvto.",	"Cod. Mvto.",	"Trans. Code",	"Codigo do Movimento",		"Codigo del Movimiento",	"Transaction Code", 		"@!",	"", 				"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "",				"",		1, "Ã Ã‡", "", "", "", "N", "V", "R", "", "", "", "", "", "", "", "", "", "", "N", "", "", "N", "N", "N"})	
	Aadd(aSX3Cpos, {"RH0", "01", "RH0_FILIAL",	"C",  FWGETTAMFILIAL,	0, "Filial",		"Sucursal", 	"Branch", 		"Filial", 					"Sucursal",					"Branch",					"@!",	"",					"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡", "",				"",		1, "Ã¤Ã‡", "", "", "", "N", "V", "R", "", "", "", "", "", "", "", "", "033", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RH0", "02", "RH0_CODIGO",	"C",  2, 				0, "Codigo",		"Codigo", 		"Code",			"Codigo", 					"Codigo",					"Code",						"@9",	"",					"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Â¦", "",				"",		1, "Ã Ã‡", "", "", "", "N", "V", "R", "", "", "", "", "", "", "", "", "", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RH0", "03", "RH0_SEGMEN",	"C",  2, 				0, "Segmento",		"Segmento", 	"Segment",		"Segmento",					"Segmento",					"Segment",					"99",	"",					"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "",				"",		1, "Ã Ã‡", "", "", "", "S", "V", "R", "", "", "", "", "", "", "", "", "", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RH0", "04", "RH0_DIGITO",	"C",  2, 				0, "Qt. Digitos",	"Ct. Digitos",	"No. Digit", 	"Quantidade de Digitos",	"Cantidad de digitos",		"Number of Digits",			"99",	"OR040Dig()",		"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "",				"",		1, "Ã Ã‡", "", "", "", "S", "A", "R", "", "", "", "", "", "", "", "", "", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RH0", "05", "RH0_DESC", 	"C", 30,				0, "DescriÃ¾Ã’o",	"Descripcion",	"Description", 	"DescriÃ¾Ã’o do Segmento",	"Descripcion del Segmento",	"Segment Description",		"",		"",					"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "",				"",		1, "Ã¤Ã‡", "", "", "", "S", "A", "R", "", "", "", "", "", "", "", "", "", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RH0", "06", "RH0_SEPARA",	"C",  1,				0, "Separador",	"Separador",	"Separator", 	"Caracter Separador",		"Caracter Separador",		"Separator Char",			"@!",	"OR040Sep()",		"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "",				"",		1, "Ã¤Ã‡", "", "", "", "S", "A", "R", "", "", "", "", "", "", "", "", "", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RH0", "07", "RH0_VALID",	"C", 60, 				0, "ValidaÃ¾Ã’o",	"Validacion",	"Validation",	"ValidaÃ¾Ã’o",				"Validacion",				"Validation",				"",		"",					"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "",				"",		1, "Ã¤Ã‡", "", "", "", "S", "A", "R", "", "", "", "", "", "", "", "", "", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RH0", "08", "RH0_CONPAD",	"C",  6, 				0, "Cons. PadrÃ’o",	"Cons. Estand",	"Std. Query", 	"Consulta PadrÃ’o",			"Consulta Estandar",		"Standard Query",			"@!",	"",					"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "",				"",		1, "Ã¤Ã‡", "", "", "", "S", "A", "R", "", "", "", "", "", "", "", "", "", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RH1", "01", "RH1_FILIAL",	"C",  FWGETTAMFILIAL,	0, "Filial",		"Sucursal",		"Branch", 		"Filial", 					"Sucursal",					"Branch",					"@!",	"",					"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡", "",				"",		1, "Ã‡Ã‡", "", "", "", "N", "V", "R", "", "", "", "", "", "", "", "", "033", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RH1", "02", "RH1_CODIGO",	"C",  2, 				0, "Codigo",		"Codigo",		"Code",			"Codigo", 					"Codigo",					"Code",						"",		"",					"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "",				"",		1, "Ã²Ã‡", "", "", "", "N", "V", "R", "", "", "", "", "", "", "", "", "", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RH1", "03", "RH1_TABELA",	"C",  3, 				0, "Tabela",		"Tabla",		"Table",		"Tabela", 					"Tabla",					"Table",					"",		"",					"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Â¦", "",				"",		1, "Ã Ã‡", "", "", "", "S", "A", "R", "", "", "", "", "", "", "", "", "", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RH1", "04", "RH1_CAMPO",	"C", 10, 				0, "Campo",		"Campo",		"Field", 		"Campo", 					"Campo",					"Field",					"",		"",					"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Â¦", "",				"",		1, "Ã Ã‡", "", "", "", "S", "A", "R", "", "", "", "", "", "", "", "", "", "", "N", "", "", "N", "N", "N"})
	Aadd(aSX3Cpos, {"RH1", "05", "RH1_STATUS",	"C",  1, 				0, "Status",		"Status",		"Status", 		"Status", 					"Status",					"Status",					"9",	"Pertence('12')",	"Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã‡Ã¡", "'1'",			"",		1, "Ã Ã‡", "", "", "", "N", "V", "R", "", "", "1=NÃ’o Aplicado;2=Aplicado", "1=No Aplicado;2=Aplicado", "1=Not Applyed;2=Aplicado", "", "", "", "", "", "N", "", "", "N", "N", "N"})

	AAdd(aSX5Cpos, {xFilial("SX5"), "00", "JP", "Justificativa de movimentaÃ§Ã£o do departamento",	"Justificacion de movimiento del departamento",	""})
	AAdd(aSX5Cpos, {xFilial("SX5"), "JP", "01", "Autorizado",										"Autorizado", 									""})
	AAdd(aSX5Cpos, {xFilial("SX5"), "JP", "02", "NÃ£o planejado",									"No planificado",								""})

	Aadd(aSX7cPos, {"RBT_DEPTO ", "001", "SQB->QB_DESCRIC",	"RBT_DDEPTO",	"P", "S", "SQB", 1, "xFilial('SQB')+M->RBT_DEPTO",	"", "S" })
	Aadd(aSX7cPos, {"RBT_DEPTO ", "002", "SQB->QB_CC",		"RBT_CC",		"P", "N", "SQB", 0, "", 							"", "S" })
	Aadd(aSX7cPos, {"RBT_DEPTO ", "003", "CTT->CTT_DESC01",	"RBT_DCC",		"P", "S", "CTT", 1, "xFilial('CTT')+M->RBT_CC",		"", "S" })
	Aadd(aSX7cPos, {"RCX_CODOCU", "001", "RD0->RD0_NOME",	"RCX_NOMOCU",	"P", "S", "RD0", 1, "M->RCX_FILOCU+M->RCX_CODOCU",	"", "S" })
	Aadd(aSX7cPos, {"RCX_MATFUN", "001", "SRA->RA_NOME",	"RCX_NOMFUN",	"P", "S", "SRA", 1, "M->RCX_FILFUN+M->RCX_MATFUN",	"", "S" })

	Aadd(aSXBCpos, {"RCLORG", "1", "01", "DB", "Postos VisÃ£o", 		"Postos VisÃ£o",			"Postos VisÃ£o", 		"RCL"})
	Aadd(aSXBCpos, {"RCLORG", "2", "01", "01", "Departamento + Codig",	"Departamento + Codig", "Departamento + Codig",	""})
	Aadd(aSXBCpos, {"RCLORG", "4", "01", "01", "CÃ³digo Posto", 		"CÃ³digo Posto",			"CÃ³digo Posto", 		"RCL->RCL_POSTO"})
	Aadd(aSXBCpos, {"RCLORG", "4", "01", "02", "CÃ³digo Depto", 		"CÃ³digo Depto",			"CÃ³digo Depto",			"RCL->RCL_DEPTO"})
	Aadd(aSXBCpos, {"RCLORG", "4", "01", "03", "Departamento",			"Departamento",			"Departamento",			"FDesc('SQB', RCL->RCL_DEPTO, 'QB_DESCRIC')"})
	Aadd(aSXBCpos, {"RCLORG", "4", "01", "04", "CÃ³digo Cargo",			"CÃ³digo Cargo",			"CÃ³digo Cargo",			"RCL->RCL_CARGO"})
	Aadd(aSXBCpos, {"RCLORG", "4", "01", "05", "Cargo",				"Cargo",				"Cargo",				"FDesc('SQ3', RCL->RCL_CARGO, 'Q3_DESCSUM')"})
	Aadd(aSXBCpos, {"RCLORG", "4", "01", "06", "CÃ³digo FunÃ§Ã£o",		"CÃ³digo FunÃ§Ã£o",		"CÃ³digo FunÃ§Ã£o",		"RCL->RCL_FUNCAO"})
	Aadd(aSXBCpos, {"RCLORG", "4", "01", "07", "FunÃ§Ã£o", 				"FunÃ§Ã£o", 				"FunÃ§Ã£o",				"FDesc('SRJ', RCL->RCL_FUNCAO, 'RJ_DESC')"})
	Aadd(aSXBCpos, {"RCLORG", "5", "01", "", 	"",						"",						"",						"RCL->RCL_POSTO"})
	Aadd(aSXBCpos, {"RCLORG", "5", "02", "",	"",						"",						"",						"Rd4RetDesc()"})
	Aadd(aSXBCpos, {"RCLORG", "7", "01", "",	"",						"",						"",						"Rd4SetFil()"})
	Aadd(aSXBCpos, {"RCLORG", "7", "02", "",	"",	   					"",						"",						"Rd4SetFil()"})  
	Aadd(aSXBCpos, {"RD4ORG", "1", "01", "DB", "Departamentos",		"Departamentos",		"Departamentos",		"RD4"})
	Aadd(aSXBCpos, {"RD4ORG", "2", "01", "01", "Departamento", 		"Departamento", 		"Departamento",			""})
	Aadd(aSXBCpos, {"RD4ORG", "4", "01", "01", "Codigo", 				"Codigo", 				"Code",					"RD4->RD4_CODIDE"})
	Aadd(aSXBCpos, {"RD4ORG", "4", "01", "02", "DescriÃ§Ã£o",			"DescripciÃ³n",			"Description",			"RD4->RD4_DESC"})
	Aadd(aSXBCpos, {"RD4ORG", "5", "01", "",	"",						"",						"",						"RD4->RD4_CODIDE"})
	Aadd(aSXBCpos, {"RD4ORG", "6", "01", "",	"",						"",						"",						"@#gpRD4Filtro()"})
	Aadd(aSXBCpos, {"RD4RCL", "1", "01", "DB",	"Itens de Visoes", 		"Items de Visiones", 	"Vision Items", 		"RD4"})
	Aadd(aSXBCpos, {"RD4RCL", "2", "01", "03",	"Descricao", 			"Descripcion", 			"Description", 			""})
	Aadd(aSXBCpos, {"RD4RCL", "4", "01", "01",	"Cod. Posto", 			"Cod. Posto", 			"Position Code", 		"RD4->RD4_CODIDE"})
	Aadd(aSXBCpos, {"RD4RCL", "4", "01", "02",	"Descricao", 			"Descripcion", 			"Description", 			"RD4->RD4_DESC"})
	Aadd(aSXBCpos, {"RD4RCL", "4", "01", "03",	"Cod. Departamento",	"Cod. Departamento",	"Cod. Departamento",	"FDesc('RCL', RD4->RD4_CODIDE, 'RCL_DEPTO', NIL, RD4->RD4_FILIDE, 2)"})
	Aadd(aSXBCpos, {"RD4RCL", "4", "01", "04",	"Departamento", 		"Departamento", 		"Departamento", 		"FDesc('SQB', RCL->RCL_DEPTO, 'QB_DESCRIC')"})
	Aadd(aSXBCpos, {"RD4RCL", "5", "01", "",	"",						"", 					"", 					"RD4->RD4_ITEM"})
	Aadd(aSXBCpos, {"RD4RCL", "6", "01", "",	"",				   		"", 					"", 					"((RD4->RD4_CODIGO == RDK->RDK_CODIGO) .AND. RD4CnPdFilter(RD4->RD4_ITEM))"})
	Aadd(aSXBCpos, {"RD4SQB", "1", "01", "DB",	"Itens de Visoes",		"Items de Visiones",	"Vision Items", 		"RD4"})
	Aadd(aSXBCpos, {"RD4SQB", "2", "01", "03",	"Descricao", 			"Descripcion",			"Description", 			""})
	Aadd(aSXBCpos, {"RD4SQB", "4", "01", "01",	"Codigo", 				"Codigo",	  			"Code", 				"RD4->RD4_CODIDE"})
	Aadd(aSXBCpos, {"RD4SQB", "4", "01", "02",	"Descricao", 			"Descripcion",			"Description", 			"RD4->RD4_DESC"})
	Aadd(aSXBCpos, {"RD4SQB", "5", "01", "",	"", 					"",						"", 	   				"RD4->RD4_ITEM"})
	Aadd(aSXBCpos, {"RD4SQB", "6", "01", "",	"", 					"", 					"", 					"((RD4->RD4_CODIGO==RDK->RDK_CODIGO) .AND. RD4CnPdFilter(RD4->RD4_ITEM))"})
	Aadd(aSXBCpos, {"SGTEST", "1", "01", "RE",	"Segmento do depto.",	"Segmento del depto.",	"Segment of dept.", 	"RH0"})
	Aadd(aSXBCpos, {"SGTEST", "2", "01", "01",	"", 					"", 					"",						"ConsultaSegmento()"})
	Aadd(aSXBCpos, {"SGTEST", "5", "01", "",	"", 					"", 					"", 					"M->RETURNVAL"})

ElseIf ( cAtu == "02" ) //Criacao de consulta padrao da tabela salarial que retorna Tabela e Nivel.
	         //{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"            ,"XB_DESCSPA"           ,"XB_DESCENG"           ,"XB_CONTEM"}
	Aadd(aSXBCpos,{"RB602","1"      ,"01"    ,"DB"       ,"Tabela Salarial"      ,"Tabla Salarial"       ,"Salary Table"         ,"RB6"})                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
	Aadd(aSXBCpos,{"RB602","2"      ,"01"    ,"01"       ,"Cod.tabela + Nivel T" ,"Cod. Tabla + Nivel T" ,"Cod. Tabla + Nivel T" ," "})                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  
	Aadd(aSXBCpos,{"RB602","4"      ,"01"    ,"01"       ,"Cod.Tabela"           ,"Cod. Tabla"           ,"Table Code"           ,"RB6_TABELA"})                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         
	Aadd(aSXBCpos,{"RB602","4"      ,"01"    ,"02"       ,"Nivel Tabela"         ,"Nivel Tabla"          ,"Table Level"          ,"RB6_NIVEL"})                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       
	Aadd(aSXBCpos,{"RB602","4"      ,"01"    ,"03"       ,"Nome Tabela"          ,"Nombre Tabla"         ,"Table Name"           ,"RB6_DESCTA"})                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        
	Aadd(aSXBCpos,{"RB602","4"      ,"01"    ,"04"       ,"Faixa Nivel"          ,"Banda Nivel"          ,"Level Range"          ,"RB6_FAIXA" })
	Aadd(aSXBCpos,{"RB602","4"      ,"01"    ,"05"       ,"Valor"                ,"Valor"                ,"Value"                ,'Transform(RB6->RB6_VALOR,"@R 999999999.99")'})
	Aadd(aSXBCpos,{"RB602","5"      ,"01"    ,"  "       ,"                    " ,"                    " ,"                    " ,"RB6->RB6_TABELA"})                                                                                                                                                                                                                                                                                                                                                                                                                                                              	 
    Aadd(aSXBCpos,{"RB602","5"      ,"02"    ,"  "       ,"                    " ,"                    " ,"                    " ,"RB6->RB6_NIVEL"})                                                                                                                                                                                                                                                                                                                                                                                                                                                              	 
    Aadd(aSXBCpos,{"RB602","6"      ,"01"    ,"  "       ,"                    " ,"                    " ,"                    " ,"@#GP010F3RB6()"})                                                                                                                                                                                                                                                                                                                                                                                                                                                              	     

//"Ajuste - Substituicao de Postos"
ElseIf ( cAtu == "03" )

     //             "ARQ","ORD", "CAMPO",    "TIPO", "TAM", "DEC", "TITULO",     "TITSPA",      "TITENG",    "DESCRIC",                   "DESCSPA",                  "DESCENG",                  "PICTURE", "VALID",       "USADO",           "RELACAO", "F3", NIVEL, RESERV, CHECK, TRIGGER, PROPRI, BROWSE, VISUAL, CONTEXT, OBRIGAT, VLDUSER, CBOX                                                                           ,"CBOXSPA"                                                                     	,CBOXENG  	  		  							 	,PICTVAR,WHEN		  			,INIBRW ,GRPSXG	,FOLDER ,PYME   ,"CONDSQL"   ,"CHKSQL"}

	Aadd(aSX3Cpos, {"RCX", "14", "RCX_AFAST",	"C",    1,     0,     "Subs.Afast.","Subs.Afast.","Subs.Afast.","Substituto no Afastamento","Substituto no Afastamento","Substituto no Afastamento","@!",	     "Pertence('12'”)","€€€€€€€€€€€€€€€", "'2'",     "",   1,     "â‚¬â‚¬â‚¬â‚¬â‚¬â‚¬â‚¬â‚¬â‚¬â‚¬â‚¬â‚¬â‚¬â‚¬â‚¬",   "",    "",      "",     "N",   "",      "",      "",     "",      "1=Sim;2=NÃ£o", "1=Si;2=No", "1=Yes;2=No", "", "", "", "", "", "N", "", "", "N", "N", "N"})


		//Atualiza Help do campo RCX_AFAST
		aHelpPor	:= {}
		aHelpEng	:= {}
		aHelpSpa	:= {}

		AADD(aHelpPor,"Informa se o substituto foi cadastrado ")
		AADD(aHelpPor,"no afastamento do titular do posto, a  ")
       AADD(aHelpPor,"través da rotina Afastamentos (GPEA240)")
       AADD(aHelpPor,"do módulo SIGAGPE.                     ")
	    AADD(aHelpPor,"1-Sim                                  ")
	    AADD(aHelpPor,"2-Não                                  ")

        aHelpEng := aHelpPor
        aHelpSpa := aHelpPor
		 PutSX1Help("P"+"RCX_AFAST"	,aHelpPor,aHelpEng,aHelpSpa)


	//		 	     "X6_FIL"        ,"X6_VAR"     ,"X6_TIPO"  ,"X6_DESCRIC"                                   		,"X6_DSCSPA"                                         	,"X6_DSCENG"                           	,"X6_DESC1"    ,"X6_DSCSPA1"    ,                 "X6_DSCENG1"   ,"X6_DESC2",                         "X6_DSCSPA2",     "X6_DSCENG2",      "X6_CONTEUD",        "X6_CONTSPA",       "X6_CONTENG","X6_PROPRI",           "X6_PYME"}
	Aadd(aSX6Cpos,{xFilial("SX6")   ,"MV_ORGSUB" ,"C"       ,"Informe os tipos de afastamentos a serem considera"	,"Informe os tipos de afastamentos a serem considera"	,"Informe os tipos de afastamentos a serem considera"	,"dos para a substituicao de posto, separados por "	,"dos para a substituicao de posto, separados por "	,"vírgula."        ,"vírgula."          ,"vírgula."          ,""         ,""         ,""         ,""        ,"S" })
//"Ajuste - Solicitação de Postos"
ElseIf ( cAtu == "04" )

	//		 	   "X6_FIL"         ,"X6_VAR"     ,"X6_TIPO"  ,"X6_DESCRIC"                                   		,"X6_DSCSPA"                                         	,"X6_DSCENG"                           					,"X6_DESC1"    										,"X6_DSCSPA1"    									,"X6_DSCENG1"   									,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
	Aadd(aSX6Cpos,{xFilial("SX6")   ,"MV_APRPOST" ,"C"       ,"Informe se a aprovação deve ser feita pela rotina "	,"Informe se a aprovação deve ser feita pela rotina "	,"Informe se a aprovação deve ser feita pela rotina "	,"de movimentação de departamento. Padrão: 'S'. "  	,"de movimentação de departamento. Padrão: 'S'. "	,"de movimentação de departamento. Padrão: 'S'. "	,""        ,""          ,""          ,"S"         ,"S"         ,"S"         ,"S"        ,"S" })

ElseIf ( cAtu == "05" ) //Ajuste na consulta padrão RD4FIL
	aAdd( aSXBCpos, {"RD4FIL" ,"5" ,"01", "" ,"","","","Rd4CarEmp(SM0->M0_CODFIL)"})
EndIf

Return (Nil) 
