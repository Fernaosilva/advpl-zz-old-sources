#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "rwmake.ch"
#Include "gpem882.ch"

#DEFINE CGETF_TYPE  GETF_LOCALHARD, GETF_LOCALFLOPPY, GETF_RETDIRECTORY 
Function gpem882()
	
	Local nOpcA	:=	2
	Local aSays 	:={}
	Local aButtons := {}
	Private cPerg   	:= "GPEM882"
	
	Pergunte( cPerg, .F. )
	aAdd(aSays,OemToAnsi(STR0011) ) 
	aAdd(aButtons, { 5,.T.,{ || Pergunte(cPerg,.T. ) } } )
	aAdd(aButtons, { 1,.T.,{ |o| nOpcA := 1, o:oWnd:End()}} )
	aAdd(aButtons, { 2,.T.,{ |o| nOpca := 2,o:oWnd:End() }} )             
	FormBatch( oemtoansi("GPEM882"), aSays , aButtons )
	
	If nOpcA == 1
	gpmConfi (mv_par01,mv_par02,mv_par03,mv_par04,mv_par05,mv_par06,mv_par07,mv_par08)
	Endif
Return 

Static Function gpmConfi(cPeriodo,cDeFilial,cAfilial,cDemat,cAmat,cSitua,cCatego,cRuta)
	Local cCgc 	:= Alltrim(SM0->M0_CGC)
	Local cPerio  := cPeriodo
	Local aTabs   := {}
	Local cQuery  := ""
	Local aNome	:={}
	Local nHandle	 := 0
	Local cLinea 	:=""
	Local nregs	:= 0
	Local nSuma	:= 0
	Local aSucur  := {}
	Local nI		:= 0
	Local aSitu	:= {}
	Local aCate	:= {}
	Local cArch	:= ""
	Default cSitua := ""
	Default cCatego := ""
	
	cArch := allTrim(cRuta)+cCgc+"_IRP_"+cPerio+".txt"
	nHandle 	:= FCreate(cArch)

	for nI= 1 to len(cSitua)
		aAdd(aSitu,substr(cSitua,nI,1))	
	Next nI
	
	for nI= 1 to len(cCatego)
		aAdd(aCate,substr(cCatego,nI,1))	
	Next nI
	
	cQuery := "SELECT RA_RG RUC,RA_NOME NOME,RA_TIPOPGT TIPOPA,RA_TIEMPL,"
	cQuery += "(SELECT SUM(RD_VALOR) FROM "+RetSqlName("SRV")+" SRV INNER JOIN "+RetSqlName("SRD")+" SRD ON RD_PD = RV_COD AND SRV.D_E_L_E_T_=' ' "
	cQuery += "WHERE  SRD.D_E_L_E_T_=' ' AND RD_MAT = RA_MAT  AND RV_TIPOCOD = '1' AND RV_IR = 'S' AND RD_DATARQ LIKE ('%"+cPerio+"%') AND RD_FILIAL = RA_FILIAL ) MONBRU,"
	cQuery += "(SELECT SUM (RD_VALOR) FROM "
	cQuery += ""+RetSqlName("SRV")+" SRV INNER JOIN "+RetSqlName("SRD")+" SRD ON RD_PD = RV_COD AND SRV.D_E_L_E_T_=' '  "
	cQuery += "WHERE  SRD.D_E_L_E_T_=' ' AND RD_MAT = RA_MAT AND RV_CODFOL ='0064' AND RD_DATARQ LIKE ('%"+cPerio+"%')
	cQuery += "AND RD_FILIAL = RA_FILIAL ) JUBILA, "
	cQuery += "(SELECT SUM (RD_VALOR) FROM "
	cQuery += ""+RetSqlName("SRV")+" SRV INNER JOIN "+RetSqlName("SRD")+" SRD ON RD_PD = RV_COD AND SRV.D_E_L_E_T_=' ' "
	cQuery += "WHERE  SRD.D_E_L_E_T_=' ' AND RD_MAT = RA_MAT AND RV_CODFOL ='0064' AND RD_DATARQ LIKE ('%"+cPerio+"%')" 
	cQuery += "AND RD_FILIAL = RA_FILIAL ) SEGURO,"
	cQuery += "(SELECT SUM(RD_VALOR) FROM "+RetSqlName("SRV")+" SRV INNER JOIN "+RetSqlName("SRD")+" SRD ON RD_PD = RV_COD AND SRV.D_E_L_E_T_=' '  "
	cQuery += "WHERE  SRD.D_E_L_E_T_=' ' AND RD_MAT =  RA_MAT  AND RV_TIPOCOD = '2' AND RV_IR = 'S' AND RD_DATARQ LIKE ('%"+cPerio+"%')"
	cQuery += " AND RD_FILIAL = RA_FILIAL ) OTROS, "
	cQuery += "(SELECT SUM (RD_VALOR) FROM "
	cQuery += ""+RetSqlName("SRV")+" SRV INNER JOIN "+RetSqlName("SRD")+" SRD ON RD_PD = RV_COD AND SRV.D_E_L_E_T_=' '  "
	cQuery += "WHERE  SRD.D_E_L_E_T_=' ' AND RD_MAT = RA_MAT AND (RV_CODFOL ='0021'  OR RV_CODFOL ='0022' OR RV_CODFOL ='0024' )" 
	cQuery += " AND RD_DATARQ LIKE ('%"+cPerio+"%') AND RD_FILIAL = RA_FILIAL ) AGUINAL, "
	cQuery += "RA_EMAIL,RA_DEPIR,RA_BAIRRO,RA_MUNICIP,(RA_ENDEREC) DIRECCION,RA_TELEFON FROM "+RetSqlName("SRA")+" SRA WHERE  SRA.D_E_L_E_T_=' '"
	cQuery += "AND RA_FILIAL BETWEEN '"+cDeFilial+"' AND '"+cAFilial+"'"
	cQuery += "AND RA_MAT BETWEEN '"+cDemat+"' AND '"+cAmat+"' AND ("
	for nI= 1 to len(aSitu)
		if nI == 1
			cQuery += "RA_SITFOLH ='"+aSitu[nI]+"' " //Situacion
		Else
			cQuery += " OR RA_SITFOLH ='"+aSitu[nI]+"' " //Situacion
		EndIF	
	Next nI
	cQuery += " )AND ( "
	for nI= 1 to len(aCate)
		If nI == 1
			cQuery += "RA_CATFUNC='"+aCate[nI]+"' " //Categoria
		Else
			cQuery += " OR RA_CATFUNC='"+aCate[nI]+"' " //Categoria
		EndIF
	Next nI
	cQuery += " )"
	cIMPREP := ChangeQuery(cQuery)
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cIMPREP ) ,"IMPREP", .T., .F.)
	COUNT TO nRegs
	DbSelectArea("IMPREP")
	IMPREP->(dbGoTop())
	
	WHILE IMPREP->(!Eof())
		nSuma += IMPREP->MONBRU
		IMPREP->(dbskip())
	End	
	
	cLinea := "1;" + cCgc + ";" + cPerio + ";" + cValToChar(nRegs) + ";" + cValToChar(nSuma)
	FWrite(nHandle,cLinea + CRLF)
	IMPREP->(dbGoTop())	
	WHILE IMPREP->(!Eof())
		aNome := Separa(IMPREP->NOME,' ',.f.)
		cLinea:=""
		cLinea += "2;"
		cLinea +=	alltrim(IIF(RAT("-",IMPREP->RUC)>0,SUBSTR(IMPREP->RUC,1,RAT("-",IMPREP->RUC)-1),alltrim(IMPREP->RUC)))+";"
		cLinea +=	alltrim(IIF(RAT("-",IMPREP->RUC)>0,ALLTRIM(SUBSTR(IMPREP->RUC,RAT("-",IMPREP->RUC)+1,LEN(IMPREP->RUC))),""))+";"		
		cLinea +=	Iif(len(aNome)>=4,aNome[3],aNome[2]) + ";"
		cLinea +=	Iif(len(aNome)>=4,aNome[4],iIf(len(aNome)==2,"",aNome[3])) + ";"
		cLinea +=	alltrim(aNome[1])+";"
		cLinea +=	Iif(len(aNome)>=4,aNome[2],"")+ ";"
		cLinea +=	alltrim(IMPREP->TIPOPA)+";"
		cLinea +=	IIF(ALLTRIM(IMPREP->TIPOPA) == "9","0;", alltrim(cValToChar(IMPREP->MONBRU))+";")
		cLinea +=	IIF(ALLTRIM(IMPREP->TIPOPA) == "9","0;",alltrim(cValToChar(IMPREP->JUBILA))+";")
		cLinea +=	IIF(ALLTRIM(IMPREP->TIPOPA) == "9","0;",alltrim(cValToChar(IMPREP->SEGURO))+";")
		cLinea +=	IIF(ALLTRIM(IMPREP->TIPOPA) == "9","0;",alltrim(cValToChar(IMPREP->OTROS))+";")
		cLinea +=	IIF(ALLTRIM(IMPREP->TIPOPA) == "9","0;",alltrim(cValToChar(IMPREP->AGUINAL))+";")
		cLinea +=	alltrim(IMPREP->RA_EMAIL)+";"
		cLinea +=	alltrim(IMPREP->RA_DEPIR)+";"
		cLinea +=	alltrim(IMPREP->RA_BAIRRO)+";"
		cLinea +=	alltrim(IMPREP->RA_MUNICIP)+";"
		cLinea +=	alltrim(IMPREP->DIRECCION)+";"
		cLinea +=	alltrim(substr(cValToChar(IMPREP->RA_TELEFON),1,2))+";"
		cLinea +=	alltrim(substr(cValToChar(IMPREP->RA_TELEFON),3))+";"
		cLinea +=	alltrim(substr(cValToChar(IMPREP->RA_TELEFON),1,2))+";"
		cLinea +=	alltrim(substr(cValToChar(IMPREP->RA_TELEFON),3))+";"
		cLinea +=	alltrim(RA_TIEMPL)
		FWrite(nHandle, cLinea + CRLF)

		IMPREP->(dbskip())
	END
	IMPREP->(dbCloseArea())
	If File(cArch)
		MsGalert(STR0005)
	EndIf
	FClose(nHandle)	
	
Return

Function GetDirGPEM()
Local lRuta := .F.
Local cRuta := ""
            cRuta := cGetFile( '|(*.*)|' , 'Seleccione Directorio', 0 , "C:\ (file:///C:/)", .F., GETF_LOCALHARD + GETF_LOCALFLOPPY + GETF_RETDIRECTORY  )
            
            If !Empty(cRuta)
                        MV_PAR08 := cRuta
                        lRuta := .T.
            EndIf
Return lRuta
