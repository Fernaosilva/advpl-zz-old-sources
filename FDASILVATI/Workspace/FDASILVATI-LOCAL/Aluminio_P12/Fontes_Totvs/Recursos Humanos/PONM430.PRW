#INCLUDE "TOTVS.CH" 
#INCLUDE "FWCOMMAND.CH"
#INCLUDE "PONM430.CH"

Static lPort1510 	:= Port1510() 	//Verifica se Portaria 1510/2009 esta em vigor.
Static cFilIni		:= ""
Static cFilAte		:= Replicate("Z",FWGETTAMFILIAL)

//-------------------------------------------------------------------
/*/{Protheus.doc} 


@author Marcelo Faria
@since 15/07/2011
/*/
//-------------------------------------------------------------------
Function PONM430()
	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Se Portaria estiver ativada, verifica se base esta OK		   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
	If lPort1510
		If !fVerBasePort()
			Break
		EndIf
	EndIf
	

	If !SuperGetMv("MV_TSREP", NIL, .F.)
		Alert(STR0002 + Chr(13) + STR0003) //"Rotina disponivel somente para integração TSREP" + Chr(13) + "Para utilizá-la, configure os parametros 'MV_TSREP' e 'MV_TSASERV'")
		Return
	EndIf
	If GetMv("MV_TSASERV") == ''
		Alert(STR0002 + Chr(13) + STR0003) //"**** Endereco do WebService nao informado!" + Chr(13) + "Para utilizá-la, configure o parametro 'MV_TSASERV'")
		Return
	EndIf
	
	AjustaSX()	
	
	Pergunte("PONM430", .F.)
	
	//Perguntas incluidas para possibilitar o processamento por filial
	If mv_par02 > mv_par03 .or. Empty(mv_par03)
		Alert(STR0029) //"Filial Até deve ser maior que Filial De"
		Return
	EndIf
	
	TNewProcess():New("PONM430", STR0001, {|oSelf| PONM430Process(oSelf)}, STR0004, "PONM430", NIL, NIL, NIL, NIL, .T., .F.)	//"Integração Ponto x TSREP" / "Esta rotina realiza a verificação de registros pendentes de integração!"
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} 

@author Marcelo Faria
@since 15/07/2011
/*/
//-------------------------------------------------------------------
Static Function PONM430Process(oProcess)   
	Local nOldSet 	 := SetVarNameLen(255)
	Local aArea		 := GetArea()
	Local aItems	 := {}
	Local lCancel	 := .F.
	Local nCount	 := 0

	Private aRetLog  := {}
	
	cFilDe 	:= mv_par02
	cFilAte	:= mv_par03
	
	
	If ("01" $ SubStr(MV_PAR01 , 1 , 2))
		AAdd(aItems, {STR0005, { || ProcP01(oProcess) } })			//"Empresa, Unidade e Lotacao" 
	EndIf
	If ("02" $ mv_par01)
		AAdd(aItems, {STR0011, { || ProcP07(oProcess) } })			//"Cargos e Funcoes"
	EndIf
	If ("03" $ mv_par01)
		AAdd(aItems, {STR0006, { || ProcP02(oProcess) } })			//"Sindicatos"
	EndIf
	If ("04" $ mv_par01)
		AAdd(aItems, {STR0007, { || ProcP03(oProcess) } })			//"Turnos de Trabalho e Escala"
	EndIf
	If ("05" $ mv_par01)
		AAdd(aItems, {STR0009, { || ProcP05(oProcess) } })		    //"Controle de Ausencias"
	EndIf
	If ("06" $ mv_par01)
		AAdd(aItems, {STR0012, { || ProcP08(oProcess) } })	  		//"Centros de Custo"
	EndIf
	If ("07" $ mv_par01)
		AAdd(aItems, {STR0013, { || ProcP09(oProcess) } })			//"Situacao de Afastamento"
	EndIf
	If ("08" $ mv_par01)
		AAdd(aItems, {STR0008, { || ProcP04(oProcess) } })			//"Funcionarios"
	EndIf
	If ("09" $ mv_par01)
		AAdd(aItems, {STR0014, { || ProcP10(oProcess) } }) 		//"Cadastro de Afastamento"
	EndIf
	If ("10" $ mv_par01)
		AAdd(aItems, {STR0010, { || ProcP06(oProcess) } })			//"Excecoes"
	EndIf
	If ("11" $ mv_par01)
		AAdd(aItems, {STR0015, { || ProcP11(oProcess) } })			//"Ferias Afastamentos"
	EndIf	
	
	oProcess:SetRegua1(Len(aItems))
	oProcess:SaveLog(STR0019)	//"Inicio de processamento"


	ConOUt(STR0024 + Time()) // Inicio da Carga
	For nCount:= 1 to Len(aItems)
		If (oProcess:lEnd)
			Break
		EndIf
				
		oProcess:IncRegua1(aItems[nCount, 1])
		oProcess:SetRegua2(0)
		oProcess:IncRegua2("")
		
		ConOUt(STR0025 + aItems[nCount , 1] + STR0027 + Time()) // Inicio do Processo : #  Hora : 
		Eval(aItems[nCount, 2])
		ConOut('')
		ConOUt(STR0026 + aItems[nCount , 1] + STR0027 + Time())
		ConOut('')
		
	Next
	
	ConOut(STR0028 + Time()) // " Fim da Carga : "

	oProcess:IncRegua1("")
	
	SetVarNameLen(nOldSet)			

	If !oProcess:lEnd
		Aviso(STR0001, STR0020, {"Ok"})		//"Integracao TSREP", "Fim do processamento!"
		oProcess:SaveLog(STR0020)			//"Fim do processamento"
	Else
		Aviso(STR0001, STR0021, {"Ok"})		//"Integracao TSREP", "Processamento cancelado pelo usuario!"
		oProcess:SaveLog(STR0021)			//"Processamento cancelado pelo usuario!"
	EndIf
		
	RestArea(aArea)
Return .T.                                     


//-------------------------------------------------------------------
/*/{Protheus.doc} 
@since 15/07/2011
/*/
//-------------------------------------------------------------------
Function ProcP01(oProcess)
	// Avaliacao "Empresa, Unidade e Lotacao"
	// PONXFUN1 - WSRHLegal() - SRA

	/* Servicos:
		WSLegal(1)		- PJ
		WSUnit(1)		- Unidades
		WSAllocation(1)	- Lotacao
		WSLocation(1)	- Lotacao
    */

	aRetLog := {}
	WSRHLegal(oProcess,cFilDe,cFilAte)
	ProcMail(aRetLog,STR0005,oProcess)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} 
@since 15/07/2011
/*/
//-------------------------------------------------------------------
Function ProcP02(oProcess)
	// Avaliacao "Sindicatos"
	// PONXFUN1 - WSRHSindicatoLegal() - RCE

	/* Servicos:
		WSSindicatoLegal(1) - Sindicato
    */

	aRetLog := {}
	WSRHSindicatoLegal(oProcess,cFilDe,cFilAte)
	ProcMail(aRetLog,STR0006,oProcess)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} 
@since 15/07/2011
/*/
//-------------------------------------------------------------------
Function ProcP03(oProcess)
	// Avaliacao "Turnos de Trabalho e Escala"
	// PONXFUN1 - WSRHShiftWork() - SR6

	/* Servicos:
		WSShiftWork(1)	- Turno de Trabalho
		WSScala(1)		- Escalas
    */
    
	aRetLog := {}
	WSRHShiftWork(oProcess,cFilDe,cFilAte)
	ProcMail(aRetLog,STR0007,oProcess)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} 
@since 15/07/2011
/*/
//-------------------------------------------------------------------
Function ProcP04(oProcess)
	// Avaliacao "Funcionarios"
	// PONXFUN1 - WSRHUser() - SRA

	/* Servicos:
		WSNatural(1)- Pessoa Fisica
		WSUser(1)	- Usuarios
    */
    
	aRetLog := {}
	WSRHUser(oProcess,cFilDe,cFilAte) //Inclusao-alteracao
	WSRHDUser(oProcess,cFilDe,cFilAte)
	WSRHTUser()
	ProcMail(aRetLog,STR0008,oProcess)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} 
@since 15/07/2011
/*/
//-------------------------------------------------------------------
Function ProcP05(oProcess)
	// Avaliacao "Controle de Ausencias"
	// PONXFUN1 - WSRHDayNotWorked() - SP3

	/* Servicos:
		WSDayNotWorked(1) - Dias nao trabalhados
    */
    
	aRetLog := {}
	WSRHDayNotWorked(oProcess,cFilDe,cFilAte)
	ProcMail(aRetLog,STR0009,oProcess)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} 
@since 15/07/2011
/*/
//-------------------------------------------------------------------
Function ProcP06(oProcess)
	// Avaliacao "Excecoes"
	// PONXFUN1 - WSRHEDayNotWorked() - SP2

	/* Servicos:
		WSDayNotWorked(4) - Excecoes
    */
    
	aRetLog := {}
	WSRHEDayNotWorked(oProcess,cFilDe,cFilAte)
	ProcMail(aRetLog,STR0010,oProcess)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} 
@since 15/07/2011
/*/
//-------------------------------------------------------------------
Function ProcP07(oProcess)
	// Avaliacao "Cargos e Funcoes"
	// PONXFUN1 - WSRHPositionLevel() - SRJ

	/* Servicos:
		WSPositionLevel(1) - Cargos e Funcoes
    */

	aRetLog := {}
	WSRHPositionLevel(oProcess,cFilDe,cFilAte)
	ProcMail(aRetLog,STR0011,oProcess)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} 
@since 15/07/2011
/*/
//-------------------------------------------------------------------
Function ProcP08(oProcess)
	// Avaliacao "Centro de Custo"
	// PONXFUN1 - WSRHCostCenter() - CTT

	/* Servicos:
		WSCostCenter(1) - Centro de Custo
    */
    
	aRetLog := {}
	WSRHCostCenter(oProcess,cFilDe,cFilAte)
	ProcMail(aRetLog,STR0012,oProcess)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} 
@since 15/07/2011
/*/
//-------------------------------------------------------------------
Function ProcP09(oProcess)
	// Avaliacao "Situacao de Afastamento"
	// PONXFUN1 - WSRHAbsenceReason() - SX5

	/* Servicos:
		WSAbsenceReason(1) - Situacao de Afastamento
    */
      
	aRetLog := {}
	WSRHAbsenceReason(oProcess,cFilDe,cFilAte)
	ProcMail(aRetLog,STR0013,oProcess)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} 
@since 15/07/2011
/*/
//-------------------------------------------------------------------
Function ProcP10(oProcess)
	// Avaliacao "Cadastro de Afastamento"
	// PONXFUN1 - WSRHAbsenceReason() - SR8

	/* Servicos:
		WSAbsenceReason(5) - Cadastro de Afastamento
    */
      
	aRetLog := {}
	WSRHUserAbsence(oProcess,cFilDe,cFilAte)
	ProcMail(aRetLog,STR0014,oProcess)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} 
@since 15/07/2011
/*/
//-------------------------------------------------------------------
Function ProcP11(oProcess)
	// Avaliacao "Ferias Afastamento"
	// PONXFUN1 - WSRHAbsenceReason() - SRH

	/* Servicos:
		WSAbsenceReason(7) - Ferias Afastamento
    */
      
	aRetLog := {}
	WSRHUserVacationAbsence(oProcess,cFilDe,cFilAte)
	ProcMail(aRetLog,STR0015,oProcess)
Return


//-------------------------------------------------------------------
Function TSREPJobOpcoes()
	Local MvPar
	Local MvParDef := ""	
	Local aItems := {}	
	Local aArea := GetArea()
	
	MvPar := &(Alltrim(ReadVar()))		 // Carrega Nome da Variavel do Get em Questao
	MvRet := Alltrim(ReadVar())			 // Iguala Nome da Variavel ao Nome variavel de Retorno
	
	AAdd(aItems, "01 - " + STR0005)		//"Empresa, Unidade e Lotacao"
	AAdd(aItems, "02 - " + STR0011)		//"Cargos e Funcoes"
	AAdd(aItems, "03 - " + STR0006)		//"Sindicatos"
	AAdd(aItems, "04 - " + STR0007)		//"Turnos de Trabalho e Escala"
	AAdd(aItems, "05 - " + STR0009)		//"Controle de Ausencias"
	AAdd(aItems, "06 - " + STR0012)		//"Centros de Custo"
	AAdd(aItems, "07 - " + STR0013)		//"Situacao de Afastamento"
	AAdd(aItems, "08 - " + STR0008)		//"Funcionarios"
	AAdd(aItems, "09 - " + STR0014)		//"Cadastro de Afastamento"
	AAdd(aItems, "10 - " + STR0010)		//"Excecoes"
	AAdd(aItems, "11 - " + STR0015)		//"Ferias Afastamentos"

	MvParDef := "0102030405060708091011"

	IF f_Opcoes(@MvPar, STR0017, aItems, MvParDef, 11, 47, .F., 2)  // "Opcoes"
		&MvRet := MvPar                                             // Devolve Resultado
	EndIF	
	
	RestArea(aArea) 						   					 	// Retorna Alias
Return MvParDef


//-------------------------------------------------------------------
/*/{Protheus.doc} 
	Static Functions
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
	Local aRotina := {}
	aAdd(aRotina, {STR0016,	"PONM430",	0, 3, 0, NIL}) //"Processar"
Return aRotina

Static Function AjustaSX()
	Local aSX1Fields := {"X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE"}
	Local aSX1Values := {}
	Local nRow, nField
	
	Aadd(aSX1Values, {"PONM430   ", "01", "Itens a enviar?", "Itens a enviar?", "Itens a enviar?", "MV_CH0", "C", 22, 0, 0, "G", "TSREPJobOpcoes()", "MV_PAR01", "", "", "", "0102030405060708091011", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "N", "", "", ""})
	Aadd(aSX1Values, {"PONM430   ", "02", "Filial De?", "Filial De?", "Filial De?", "MV_CH1", "C", FWGETTAMFILIAL, 0, 0, "G", "", "MV_PAR02", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "SM0", "N", "", "", ""})
	Aadd(aSX1Values, {"PONM430   ", "03", "Filial Até?", "Filial Até?", "Filial Até?", "MV_CH2", "C", FWGETTAMFILIAL, 0, 0, "G", "NaoVazio()", "MV_PAR03", "", "", "", "ZZZZZZZZZ", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "SM0", "N", "", "", ""})
	
	
	dbSelectArea("SX1")
	dbSetOrder(1)
	
	For nRow := 1 To Len(aSX1Values)
		If !dbSeek(aSX1Values[nRow, 1]+ aSX1Values[nRow, 2])
			RecLock("SX1",.T.)
			
			For nField := 1 To Len(aSX1Fields)
				FieldPut(FieldPos(aSX1Fields[nField]), aSX1Values[nRow, nField])			
			Next

			MsUnLock("SX1")
			dbCommit()
		EndIf
	Next

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} 
@since 15/07/2011
/*/
//-------------------------------------------------------------------
Static Function ProcMail(aRet, cServico, oProcess)
	Local cHead	   := ""
	Local cBody    := ""
	Local nCount   := 0
	Local oObjMail := PTSREPOBJ():New()	
	
	cBody := STR0022 +CRLF 		  		  //"As mensagens abaixo foram identificadas no processo de carga "
	cBody += STR0023 +cServico +CRLF+CRLF //"e atualização para o web-service:"
	cHead	:= cBody
	For nCount:= 1 to Len(aRet)
		oProcess:SaveLog(aRet[nCount])
		cBody += aRet[nCount] +CRLF				
		IF Len(cBody) >  30000 //Verifica se a variavel caracter eh maior +- que 30K para evitar StringOverflow 
			oObjMail:WSSendMail(cServico , cBody)
			cBody:= cHead 
		Endif		
	Next

	If Len(aRet) > 0
	   oObjMail:WSSendMail(cServico , cBody)
	EndIf
Return
