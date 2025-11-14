#INCLUDE "PROTHEUS.CH"
#INCLUDE "FISA091.CH"
#INCLUDE "REPORT.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ FISA091  ³ Autor ³Raul Ortiz				³ Data ³13/08/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ IIBB - Padrón de Riesgo Fiscal San Juan.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function FISA091()
	Local aArea		:= GetArea()
	Local cTitulo		:= STR0001 //"Padron de Riesgo Fiscal de la Provincia de San Juan"
	Local cMsg1		:= STR0002 //"Este programa lee el archivo del Padron de Riesgo Fiscal - Provincia de San Juan y en base "
	Local cMsg2		:= STR0003 //"a este archivo actualiza la informacion en el sistema. Se deben indicar los parametros "
	Local cMsg3		:= STR0004 //"necesarios. "
	Local cMsg4     	:= STR0009 //"Fecha de Ultima Vigencia: "
	Local nOpcA		:= 0
	Local cPerg		:= "FISA091"
	Private dFchPro := Substr(DTOC(dDataBase),7) + Substr(DTOC(dDataBase),4,2)
	Private cFile   := ""
	Private cTabAct := ""
	Private aProvAct:= {}
	Private dFecPr	  := GetMv("MV_R121914",,"")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da Interface com o usuario                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AjustaSX1(cPerg,dFchPro)
	Pergunte(cPerg,.F.)

	FormBatch(cTitulo,{OemToAnsi(cMsg1),OemToAnsi(cMsg2),OemToAnsi(cMsg3),OemToAnsi(cMsg4)+ " " + dFecPr},;
		{ { 5,.T.,{|o| Pergunte(cPerg,.T.) }},;
		{ 1,.T.,{|o| nOpcA := 1,o:oWnd:End()}},;
		{ 2,.T.,{|o| nOpca := 2,o:oWnd:End()}}})

	If ( nOpcA==1 )
		dFchPro := MV_PAR03
		ProcArc()
		UpdData(dFchPro)
	Endif
      
	RestArea(aArea)
Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ProcArc  ³ Autor ³ Raul Ortiz          ³ Data ³ 14/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Procesa archivo y modifica datos				              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³												    		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Buenos Aires Argentina 			                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ProcArc()
	Local nPos 	:= 0
	Local cLine 	:= ""
	Local cFile 	:= ""
	Local cTmp		:= GetNextAlias() //Equivalente a tabla cib
	Local cArq		:= ""
	Local aStru	:= {}
	Local nOpc
	Local lImp		:= .F.
	Local lAct     := .F.
	Local cTitulo 	:= ""
	
	cFile   := MV_PAR01
	//dbselectarea("CGF")
	
	IF  File(cFile) .And. !Empty(cFile)
	//creamos la tabla temporal
		AADD(aStru,{ "CUIT"    , "C",  11, 0})
		AADD(aStru,{ "DENOM", "C",  80, 0})
		AADD(aStru,{ "NO_INSCR"    , "C"	,   10, 0})
		
		cArq := CriaTrab(aStru,.T.)
		dbUseArea(.T.,__LocalDriver,cArq,cTmp,.T.)
		
	//Indice de la tabla temporal TRD
		IndRegua( cTmp,cArq,"CUIT")
		
	// "Procesando archivo padrón..."				
		Processa( {|| lImp:=LeeArch(cFile,cTmp)}, STR0005,STR0006, .T. )
		
		If lImp // Si el archivo fue procesado
			Processa( {|| lAct:=RunProc(cTmp)}, STR0014,STR0014, .T. )
		End IF
		                             	 
	Endif

	If  lAct
		MsgInfo(STR0010)  //"Proceso finalizado con éxito!"
		ImpReport(STR0012,aProvAct)         //Reporte con los Proveedores Actualizados
	Else
		MsgAlert(STR0011)  //"El proceso no finalizo correctamente, verifique el archivo."
	EndIf
	
Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ LeeArch  ³ Autor ³ Raul Ortiz	      ³ Data ³ 14/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Procesa el archivo de texto -Padron- y coloca su contenido ³±±
±±³          ³ en la tabla temporal.                        	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oFile - Objeto TGet que ira receber o local e o arquivo    ³±±
±±³          ³         selecionado.                                       ³±±
±±³          ³ cAlias - Nombre de la tabla temporal usada                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - San Juan Argentina - MSSQL                    	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LeeArch(cFile,cAlias)

	Local cBuffer	:= ""
	Local nFor		:= 0
	Local nHandle
	Local nX		:= 0
	Local lRet      := .F.
	Local aLinea    := {}
	Local nloop     := 0
	Local ctemp	:= ""
	Local cTipo	:= ""
	
	dbSelectArea(cAlias)
	(cAlias)->(dbGoTop())

	nHandle := FT_FUse(cFile)
// Se hay error al abrir el archivo
	If  nHandle = -1
		MsgAlert(STR0007 + cFile + STR0008)  //"El archivo" padron "no puede abrirse."
	return .F.
	Endif
	// Se posiciona en la primera línea
	FT_FGoTop()
	
	nFor := FT_FLastRec()
	
	ProcRegua(nFor)
	
	While !FT_FEOF()
		nX++
	
		nRecno 	:= FT_FRecno()
		IncProc(STR0006 + str(nX))  //"Procesando archivo..."
		cBuffer := FT_FReadLn() // lee cada línea del archivo
		cBuffer := Alltrim(cBuffer)
		aLinea  := {}

		If subStr(cBuffer,len(cBuffer),1) != "	"
			cBuffer += "	"
		EndIf
	
		For nloop=1 to len(cBuffer)
			aAdd(aLinea,allTrim(substr(cBuffer,1,at("	",cBuffer)-1)))
			cBuffer := substr(cBuffer,at("	",cBuffer)+1,len(cBuffer)-at("	",cBuffer))
			If  Len(cBuffer) == 0
				Exit
			EndIf
		Next nloop
	
		If  len(aLinea)<3
			aAdd(aLinea," ")
		Endif

		If  !Empty(aLinea) //.And. (Substr(aLinea[1],3,1)=="-" .And. Substr(aLinea[1],12,1)=="-") //Solo procesa CUITS validos
			Reclock(cAlias,.T.)
			(cAlias)->CUIT    := aLinea[1]
			(cAlias)->DENOM    := aLinea[2]
			(cAlias)->NO_INSCR:= REPLACE(aLinea[3],"-","")
			lRet := .T.
		Endif
	      		 
		FT_FSKIP() // Salta a siguiente línea

	End
	
	Count to nCont
	(cAlias)->(dbGoTop())
		
// Fecha o Arquivo
	FT_FUSE()
		
Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ RunProc  ³ Autor ³ Raul Ortiz          ³ Data ³ 14/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcion que realiza el proceso para reducir el padrón    vs³±±
±±³          ³ los proveedores y clientes existentes (SA2).               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias - Nombre de la tabla temporal usada                 ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Buenos Aires Argentina - MSSQL                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function RunProc(cAlias)
	Local aArea := GetArea()
	Local nOpc :=  ""
	
	nOpc := MV_PAR02
	
	If nOpc == 1 .or. nOpc == 3
		LoadSA("SA1", cAlias)
	EndIf 
	If nOpc == 2 .or. nOpc == 3
		LoadSA("SA2", cAlias)
	EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ LoadSA   ³ Autor ³ Raul Ortiz          ³ Data ³ 14/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcion para cargar datos de las tablas SA1, SA2           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cTabla - Idica si es tabla de clientes/proveedores(SA1/SA2)³±±
±±³          ³ cAliasP - Nombre de tabla temporal del padron              ³±±
±±³          ³        												      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - San Juan Argentina - MSSQL                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LoadSA(cTabla, cAliasP)

	Local cQuery := ""
	Local cSA := InitSqlName(cTabla)
	Local cSAId := Iif(cTabla=="SA1", "A1","A2")
	Local cTmp := GetNextAlias()
	Local cOrig := Iif(cTabla=="SA1", "C","P")
	Local nX := 0
	Local aCuit := {}
	Local lExistEmp := .F.
	
	cQuery := "SELECT " + cSAId + "_CGC CUIT, " + cSAId + "_COD CODIGO, " + cSAId + "_LOJA LOJA "
	cQuery += "FROM "
	cQuery += cSA + " " + cTabla + " "
	cQuery += "WHERE "
	cQuery += cSAId + "_MSBLQL <> '1'  AND "
	cQuery += cSAId + "_CGC <> ' ' AND "
	//cQuery += cSAId + "_EST = 'SJ' AND "
	cQuery += "D_E_L_E_T_ = ' ' "
	cQuery	+= "ORDER BY " + cSAId + "_CGC "
		
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cTmp,.T.,.T.)
	
	Count to nCont
	(cTmp)->(dbGoTop())
	
	If cTabla == "SA2"
		lExistEmp := ProcEmp(cAliasP) 
	EndIF
	 
	ProcRegua(nCont)
	DbSelectArea(cAliasP)
	(cAliasP)->(dbSetOrder(1))
	(cAliasP)->(dbGoTop())
	
	While (cTmp)->(!eof())
		nX ++
		If(cTabla == "SA1")
			IncProc(STR0016 + str(nX))
		Else
			IncProc(STR0015 + str(nX))
		EndIf
		
		If (cAliasP)->(!DbSeek(Left((cTmp)->CUIT,11)))
			UpdSFH(cOrig, (cTmp)->CODIGO, "N", Left((cTmp)->CUIT,11), (cTmp)->LOJA)
			If lExistEmp
				UpdSFH("E", (cTmp)->CODIGO, "N", Left((cTmp)->CUIT,11), (cTmp)->LOJA)
			EndIf		
		Else
			UpdSFH(cOrig, (cTmp)->CODIGO, "S", Left((cTmp)->CUIT,11), (cTmp)->LOJA)
			If lExistEmp 
				UpdSFH("E", (cTmp)->CODIGO, "S", Left((cTmp)->CUIT,11), (cTmp)->LOJA)
			EndIf
		EndIf
		(cTmp)->(DbSkip())
	Enddo
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ProcEmp  ³ Autor ³ Raul Ortiz          ³ Data ³ 25/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Busca el cuit de las empresas dentro del padron			  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAliasP - Nombre de la tabla temporal del padron            ³±±
±±³          ³          									              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - San Juan Argentina - MSSQL                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcEmp(cAliasP) 

Local lRet := .F.

	SM0->(dbGoTop())
	While SM0->(!eof()) .and. !lRet
		DbSelectArea(cAliasP)
		(cAliasP)->(dbSetOrder(1))
		(cAliasP)->(dbGoTop())
		If (cAliasP)->(DbSeek(SM0->M0_CGC))
        	lRet := .T.

		EndIf
		SM0->(DbSkip())
	Enddo 

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UpdSFH   ³ Autor ³ Raul Ortiz          ³ Data ³ 14/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcion para actualizar la tabla de Ingresos Brutos - SFH  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cOrigen - Determina si es cliente/proveedor                 ³±±
±±³          ³cClipro - Codigo de cliente/proveedor                       ³±±
±±³          ³cMarca - Indica si tiene situacion de riesgo                ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - San Juan Argentina - MSSQL                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSFH(cOrigen, cClipro, cMarca, cCuit,cLoja)
 	Local cQuery := ""
 	Local cTemp := "updSFH"
 	Local cSFH := InitSqlName("SFH")
 	Local nReg := ""
 	Local aSFH := {}
    
    cQuery := "SELECT * FROM " + cSFH + " SFH "
    cQuery += "WHERE "
   	cQuery += Iif(cOrigen == "C", "FH_CLIENTE = '", "FH_FORNECE = '") +  cClipro + "' AND "
   	If cOrigen == "C" .or. cOrigen == "E"
   		cQuery +=  "FH_IMPOSTO = 'IBN' AND "
   	Else
   		cQuery +=  "FH_IMPOSTO = 'IBR' AND "
   	EndIf
   	If cMarca == "N" 
   		cQuery +=  "FH_SITUACA = '2' AND "
   	EndIf                           
	cQuery +=  "FH_LOJA = '"+ cLoja +"' AND "
   	cQuery +=  "FH_ZONFIS = 'SJ' AND "
   	cQuery += "D_E_L_E_T_ = ' ' "
   	cQuery += " ORDER BY FH_FIMVIGE DESC"
   	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cTemp,.T.,.T.)
	
	Count to nCont 
	
	If nCont > 0
		(cTemp)->(dbGoTop())
		nReg := (cTemp)->R_E_C_N_O_
		If cMarca == "S"
			//Actualizar campos
			If (cTemp)->FH_SITUACA == "2"
				SFH->(DBGOTO(nReg))
				If  SFH->(!EOF())
					Reclock("SFH",.F.)
					SFH->FH_FIMVIGE := CTOD(RetFecha(dFchPro) + "/" +  Substr(dFchPro,5) + "/" + Substr(dFchPro,1,4))
					MsUnlock()
					aAdd(aProvAct,{cOrigen,cClipro,cCuit,cMarca})
				EndIf	
			ElseIf (cTemp)->FH_SITUACA <> "2"  
			   	SFH->(DBGOTO(nReg))
				If  SFH->(!EOF())
					If((cTemp)->FH_INIVIGE >= DTOS(CTOD(("01" + "/" +  Substr(dFchPro,5) + "/" + Substr(dFchPro,1,4)))) .and. (cTemp)->FH_FIMVIGE <= DTOS(CTOD((RetFecha(dFchPro) + "/" +  Substr(dFchPro,5) + "/" + Substr(dFchPro,1,4)))))
						RecLock("SFH",.F.)
							SFH->FH_INIVIGE := CTOD("01" + "/" +  Substr(dFchPro,5) + "/" + Substr(dFchPro,1,4))
			 				SFH->FH_FIMVIGE := CTOD(RetFecha(dFchPro) + "/" +  Substr(dFchPro,5) + "/" + Substr(dFchPro,1,4))
			 		   		SFH->FH_SITUACA := "2"
			 			MsUnlock()
						aAdd(aProvAct,{cOrigen,cClipro,cCuit,cMarca})		
					Else
					    aAdd(aSFH,{SFH->FH_FILIAL, SFH->FH_AGENTE, SFH->FH_ZONFIS, SFH->FH_CLIENTE, SFH->FH_FORNECE, SFH->FH_LOJA, SFH->FH_NOME, SFH->FH_IMPOSTO,; 
					    SFH->FH_PERCIBI, SFH->FH_ISENTO, SFH->FH_PERCENT, SFH->FH_APERIB, SFH->FH_ALIQ, SFH->FH_DECRETO, SFH->FH_SITUACA, SFH->FH_COEFMUL, SFH->FH_ITEM,;
					    SFH->FH_INIVIGE, SFH->FH_FIMVIGE, SFH->FH_TIPO, SFH->FH_REGIME, SFH->FH_CONCEP, SFH->FH_CLAPROD, SFH->FH_DTINI, SFH->FH_DTFIM})				    
					        
				     	If (cTemp)->FH_INIVIGE <= DTOS(CTOD(("01" + "/" +  Substr(dFchPro,5) + "/" + Substr(dFchPro,1,4)))) .and. ((cTemp)->FH_FIMVIGE >= DTOS(CTOD((RetFecha(dFchPro) + "/" +  Substr(dFchPro,5) + "/" + Substr(dFchPro,1,4)))) .or.;
						 ((cTemp)->FH_FIMVIGE >= DTOS(CTOD(("01/" +  Substr(dFchPro,5) + "/" + Substr(dFchPro,1,4)))) .and. (cTemp)->FH_FIMVIGE <= DTOS(CTOD((RetFecha(dFchPro) + "/" +  Substr(dFchPro,5) + "/" + Substr(dFchPro,1,4))))))
							RecLock("SFH",.F.)
						 		SFH->FH_FIMVIGE := CTOD("01" + "/" +  Substr(dFchPro,5) + "/" + Substr(dFchPro,1,4)) - 1
						 	MsUnlock()
						EndIf
						
						Reclock("SFH",.T.)
						SFH->FH_FILIAL := aSFH[1][1]
						SFH->FH_AGENTE := aSFH[1][2]
						SFH->FH_ZONFIS := aSFH[1][3]
						SFH->FH_CLIENTE := aSFH[1][4]
						SFH->FH_FORNECE := aSFH[1][5]
						SFH->FH_LOJA := aSFH[1][6] 
						SFH->FH_NOME := aSFH[1][7]     
						SFH->FH_IMPOSTO := aSFH[1][8]
						SFH->FH_PERCIBI := aSFH[1][9]
						SFH->FH_ISENTO := aSFH[1][10]
						SFH->FH_PERCENT := aSFH[1][11]
						SFH->FH_APERIB := aSFH[1][12]
						SFH->FH_ALIQ := aSFH[1][13]
						SFH->FH_DECRETO := aSFH[1][14]
						SFH->FH_SITUACA :="2"
						SFH->FH_COEFMUL := aSFH[1][16]
						SFH->FH_ITEM := aSFH[1][17]                 
						SFH->FH_INIVIGE := CTOD("01" + "/" +  Substr(dFchPro,5) + "/" + Substr(dFchPro,1,4))
						SFH->FH_FIMVIGE := CTOD(RetFecha(dFchPro) + "/" +  Substr(dFchPro,5) + "/" + Substr(dFchPro,1,4))
						SFH->FH_TIPO := aSFH[1][20] 
						SFH->FH_REGIME := aSFH[1][21]
						SFH->FH_CONCEP := aSFH[1][22]
						SFH->FH_CLAPROD := aSFH[1][23]
						SFH->FH_DTINI := aSFH[1][24]
						SFH->FH_DTFIM := aSFH[1][25]
						MsUnlock()
						aAdd(aProvAct,{cOrigen,cClipro,cCuit,cMarca})
					EndIf
						
				EndIf
			EndIf
		ElseIf cMarca == "N"
			If ((cTemp)->FH_FIMVIGE > DTOS(CTOD(("01" + "/" +  Substr(dFchPro,5) + "/" + Substr(dFchPro,1,4))))) .or. (Empty((cTemp)->FH_FIMVIGE)) .or. ((cTemp)->	FH_FIMVIGE == Nil)
				SFH->(DBGOTO(nReg))
				If  SFH->(!EOF())
				 	RecLock("SFH",.F.)
				 		SFH->FH_FIMVIGE := CTOD("01" + "/" +  Substr(dFchPro,5) + "/" + Substr(dFchPro,1,4)) - 1
				 	MsUnlock()
				 	aAdd(aProvAct,{cOrigen,cClipro,cCuit,cMarca})
				EndIf
			EndIf
			 
		EndIf
	Else
		//Insertar
		If cOrigen == "C" .and. cMarca == "S"     //Valida sea cliente y tenga una situacion de riesto segun el padron
			Reclock("SFH",.T.)
				SFH->FH_FILIAL := xFilial("SA1")
				SFH->FH_CLIENTE := cClipro
				SFH->FH_NOME := POSICIONE("SA1",1,xFilial("SA1")+cClipro,"A1_NOME")
				SFH->FH_TIPO := "I"
				SFH->FH_LOJA := cLoja      
				SFH->FH_PERCIBI := "S"
				SFH->FH_ZONFIS := "SJ"    
				SFH->FH_IMPOSTO := "IBN"
				SFH->FH_SITUACA := "2"
				SFH->FH_INIVIGE := CTOD("01" + "/" +  Substr(dFchPro,5) + "/" + Substr(dFchPro,1,4))
				SFH->FH_FIMVIGE := CTOD(RetFecha(dFchPro) + "/" +  Substr(dFchPro,5) + "/" + Substr(dFchPro,1,4))
				SFH->FH_AGENTE	:= "S"
				SFH->FH_ISENTO	:= "N"
				SFH->FH_APERIB	:= "S"
				aAdd(aProvAct,{cOrigen,cClipro,cCuit,cMarca})
			MsUnlock()
		ElseIf cOrigen == "P" .and. cMarca == "S"//Valida sea proveedor y tenga una situacion de riesto segun el padron
			Reclock("SFH",.T.)
				SFH->FH_FILIAL := xFilial("SA2")
				SFH->FH_FORNECE := cClipro
				SFH->FH_NOME := POSICIONE("SA2",1,xFilial("SA2")+cClipro,"A2_NOME")
				SFH->FH_TIPO := "I"
				SFH->FH_LOJA := cLoja
				SFH->FH_PERCIBI := "S"
				SFH->FH_ZONFIS := "SJ"
				SFH->FH_IMPOSTO := "IBR"
				SFH->FH_SITUACA := "2"
				SFH->FH_INIVIGE := CTOD("01" + "/" +  Substr(dFchPro,5) + "/" + Substr(dFchPro,1,4))
				SFH->FH_FIMVIGE := CTOD(RetFecha(dFchPro) + "/" +  Substr(dFchPro,5) + "/" + Substr(dFchPro,1,4))
				SFH->FH_AGENTE	:= "N"
				SFH->FH_ISENTO	:= "N"
				SFH->FH_APERIB	:= "S"
				aAdd(aProvAct,{cOrigen,cClipro,cCuit,cMarca})
			MsUnlock()
		EndIf 
	EndIf

	(cTemp)->(dbCloseArea())
	
Return 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³RetFecha  ³ Autor ³ Raul Ortiz	      ³ Data ³ 18/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcion para actualizar la tabla de Ingresos Brutos - SFH  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cFecha - Fecha del proceso                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Ultimo día del mes correspondiente                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Buenos Aires Argentina - MSSQL                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetFecha(cFecha)
	Local cDia := 0
	Local cMes := ""
	Local nAnio := 0
    
	cMes := Substr(cFecha,5)
	nAnio := Val(Substr(cFecha,1,4))
		
	Do case
	Case cMes == "02"
   		If (nAnio%4) == 0
   		    If (nAnio%100) == 0 
   		    	If (nAnio%400) == 0
	   				cDia := "29"
	   			Else
		   			cDia := "28"
	   			EndIf
   		    Else
   		     	cDia := "29"	
   		    EndIf	
   		Else
			cDia := "28"
		EndIf 	
	Case cMes $ "04|06|09|11"
		cDia := "30"
	Case cMes $ "01|03|05|07|08|10|12"
		cDia := "31"		
	EndCase
	

Return cDia


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UpdData  ³ Autor ³ Raul Ortiz          ³ Data ³ 18/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Para actualizar los parámetros necesarios para el proceso  ³±±
±±³          ³ de la importacion del padrón.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - San Juan Argentina - MSSQL                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdData(dFchPro)

	dbselectarea("SX6")
	dbSetOrder(1)
//Fecha de proceso (ejecucion)
	If SX6->(DBSEEK(XFILIAL("SX6")+"MV_R121914"))
		Reclock("SX6",.F.)
		SX6->X6_CONTEUD := dFchPro
		SX6->X6_CONTSPA := dFchPro
		SX6->X6_CONTENG := dFchPro
		Msunlock()
	EndIF


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ImpReport³ Autor ³ Laura Medina        ³ Data ³ 25/11/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Función para imprimir el reporte de los proveedores actua- ³±±
±±³          ³ lizados.                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal -  San Juan Argentina - MSSQL                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static Function ImpReport(cTitulo,aProvAct)
	Local oReport
	Local aArea		 := GetArea()
	Private cPergu 	 := ""
	Private aOrd	 := {}
 
	oReport :=LOCARGLOG(cTitulo,aProvAct)
	oReport:PrintDialog()
	RestArea( aArea )

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LocArgLog ºAutor  ³Marcos Kato         º Data ³  16/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Estrtura do Relatorio em TREPORT                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LOCARGLOG(cTitulo,aLogArq)
	Local oReport
	Local oSection
	Local cDesc	   := cTitulo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao dos componentes de impressao                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE REPORT oReport NAME cTitulo TITLE "" PARAMETER cPergu ACTION {|oReport| LocArgImp(oReport,aLogArq)} DESCRIPTION cDesc TOTAL IN COLUMN
	oReport:SetPortrait(.T.)//Impressao Retrato
 
   	//oReport:DisableOrientation()//Desabilita a mudanca de impressao
   	//-------------------------------------------------------------------------------------------------------
	// oSection = usado para montar o cabeçalho do relatorio
	//-------------------------------------------------------------------------------------------------------
	DEFINE SECTION oSection OF oReport TITLE OemToAnsi(cTitulo) ORDERS aOrd TABLE "" TOTAL IN COLUMN
		//oSection1:SetLineStyle()	// Impressao da descricao e conteudo do campo na mesma linha      
	//DEFINE CELL NAME STR0015 OF oSection TITLE STR0016  SIZE 200
	DEFINE CELL NAME "D1" OF oSection TITLE ""  SIZE 4 Picture "9999" 
	DEFINE CELL NAME "D2" OF oSection TITLE "Codigo"  SIZE 6
	DEFINE CELL NAME "D3" OF oSection TITLE "CUIT"  SIZE 11
	DEFINE CELL NAME "D4" OF oSection TITLE "Origen"  SIZE 5	
	DEFINE CELL NAME "D5" OF oSection TITLE "Riesgo"  SIZE 5
		                
Return oReport
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LocArgImp ºAutor  ³Marcos Kato         º Data ³  16/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao do Detalhe do Relatorio em TREPORT                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LocArgImp(oReport,aLogArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Declaracao de variaveis                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local oSection := oReport:Section(1)
	//Local nOrdem   := oSection:GetOrder()
	Local nCont    := 0
	//Local cDetalle := "" 
	oSection:Init()
	For nCont:=1 To Len(aLogArq)
		oReport:IncMeter()
		If oReport:Cancel()
			Exit
		EndIf
		//oSection:Cell("LISTA"):SetBlock({||aLogArq[nCont]})
		
		oSection:Cell("D1"):SetValue(nCont) 
		oSection:Cell("D2"):SetValue(aLogArq[nCont,2]) // Codigo
		oSection:Cell("D3"):SetValue(aLogArq[nCont,3]) // CUIT 
		oSection:Cell("D4"):SetValue(aLogArq[nCont,1]) // RIESGO
		oSection:Cell("D5"):SetValue(aLogArq[nCont,4]) // Origen
		oSection:PrintLine()
	End
	oSection:Finish()
Return Nil 
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao     ³ AjustaSX1 ³ Autor ³ Laura Medina        ³ Data ³ 15/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripción³ Generación del grupo de preguntas (SX1).                  ³±± 
±±³           ³                                                           ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ AjustaSX1()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/     
Static Function AjustaSX1(cPerg, dFchPro)
	Local _sAlias := Alias()
	Local i    := 0
	Local j    := 0

	cursorwait()
	dbSelectArea("SX1")
	dbSetOrder(1)
	cPerg  := PADR(cPerg,10)
	aRegs  :={}                                                        //G=Edit S=Texto C=Combo el siguiente parametro es para el Valid
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³            Grupo  Ordem  Pergunta Portugues    	Pergunta Espanhol  	  		Pergunta Ingles 	 Variavel   Tipo 	Tamanho 	Decimal 	Format  GSC 	Valid                 Var01      Def01          	DefSPA1         DefEng1  	Cnt01        Var02  		Def02    		DefSpa2		DefEng2	Cnt02  	Var03 		Def03   	DefSpa3 DefEng3  Cnt03  	Var04  		Def04     	DefSpa4    	DefEng4 Cnt04  			Var05  		Def05	 	DefSpa5 DefEng5 Cnt05   XF3     GrgSxg   	cPyme	 	aHelpPor	 aHelpEng	 aHelpSpa    cHelp            ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/	
	aAdd(aRegs,{cPerg,  "01", "Archivo Padron?",       "¿Archivo Padrón?" ,        "Archivo Padron?",        "MV_CH1","C",  90,        0,           0,    "G",     "SelArch()",         "MV_PAR01","",                "",              "",         "",          "",          "",              "",         "",    "",     "",         "",         "",     "",      "",        "",        "",         "",         "",     "",             "",         "",        "",     "",     "",    "",   ""})
	aAdd(aRegs,{cPerg,  "02", "Modulo?",       "¿Modulo?" ,        "Modulo?",        "MV_CH2","N",  1,        0,           0,    "C",     "",         "MV_PAR02","Clientes",                "Clientes",              "Clients",         "",          "",          "Fornecedores",              "Proveedores",         "Suppliers",    "",     "",         "Ambos",         "Ambos",     "Both",      "",        "",        "",         "",         "",     "",             "",         "",        "",     "",     "",    "",   ""})	
	aAdd(aRegs,{cPerg,  "03", "Fecha Vigencia? AAAAMM",       "Fecha Vigencia? AAAAMM" ,        "Fecha Vigencia? AAAAMM",        "MV_CH3","C",  6,        0,           0,    "G",     "",         "MV_PAR03","",                "",              "",         dFchPro,          "",          "",              "",         "",    "",     "",         "",         "",     "",      "",        "",        "",         "",         "",     "",             "",         "",        "",     "",     "",    "",   ""})	
	For i:=1 to Len(aRegs)
		If !dbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j <= Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next
	dbSelectArea(_sAlias)
	cursorarrow()

Return