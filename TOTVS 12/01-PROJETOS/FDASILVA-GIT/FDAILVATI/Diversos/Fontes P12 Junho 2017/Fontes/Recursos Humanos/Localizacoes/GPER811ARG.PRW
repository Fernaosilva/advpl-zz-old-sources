#Include "PROTHEUS.ch"
#Include "RWMAKE.ch"
#Include "TOPCONN.ch"
#Include "XMLXFUN.ch"
#Include "TBICONN.CH"
#Include "FILEIO.ch"
#Include "GPER811ARG.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออหออออออออออหอออออออหออออออออออออออออออออหออออออหอออออออออออออปฑฑ
ฑฑบPrograma  บGPER811ARGบAutor  บLuis Samaniego      บFecha บ  13/10/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออสออออออออออออออออออออสออออออสอออออออออออออนฑฑ
ฑฑบDesc.     บImportacion de formulario F572 Web                          บฑฑ
ฑฑบ          บ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       บ SIGAGPE                                                    บฑฑ
ฑฑฬออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             บฑฑ
ฑฑฬออออออออออออหออออออออหอออออออหอออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบProgramador บ Data   บLlamadoบ  Motivo da Alteracao                    บฑฑ
ฑฑฬออออออออออออลออออออออลอออออออลอออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ            บ        บ       บ                                         บฑฑ
ฑฑศออออออออออออสออออออออสอออออออสอออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GPER811ARG()
Local cPerg       := "TTOMX8"
Local nOpcA       := 0
Local aSays       := {}
Local aButtons    := {}

Private cRutaSrv  := Curdir()
Private cRutaLoc  := ""
Private cCvlTbls  := SuperGetMv("MV_GPEF572",,"")
Private cCvlTblF  := ""
Private nArchImp   := 0
Private nArchErr   := 0

	Pergunte( cPerg, .F. )
	aAdd(aSays,OemToAnsi( STR0001) ) 
	aAdd(aButtons, { 5,.T.,{ || Pergunte(cPerg,.T. ) } } )
	aAdd(aButtons, { 1,.T.,{ |o| IIf(VldParam(), (nOpcA := 1, o:oWnd:End()),)}} )
	aAdd(aButtons, { 2,.T.,{ |o| nOpca := 2, o:oWnd:End() }} )             
	FormBatch( oemtoansi(STR0002), aSays , aButtons )	
	
	If nOpcA == 1
		ObtClvTbl()
		cRutaLoc := Alltrim(MV_PAR01)
		Processa({ || ObtArchXML() })
		
		If nArchImp == 1 .And. nArchErr == 1
			Aviso( OemToAnsi(STR0002), OemToAnsi(Str(nArchImp) + " " + STR0014 + CRLF + Str(nArchErr) + " " + STR0015), {STR0004})
		ElseIf nArchImp == 1 .And. nArchErr > 1
			Aviso( OemToAnsi(STR0002), OemToAnsi(Str(nArchImp) + " " + STR0014 + CRLF + Str(nArchErr) + " " + STR0013), {STR0004})
		ElseIf nArchImp > 1 .And. nArchErr == 1
			Aviso( OemToAnsi(STR0002), OemToAnsi(Str(nArchImp) + " " + STR0012 + CRLF + Str(nArchErr) + " " + STR0015), {STR0004})
		Else
			Aviso( OemToAnsi(STR0002), OemToAnsi(Str(nArchImp) + " " + STR0012 + CRLF + Str(nArchErr) + " " + STR0013), {STR0004})
		EndIf
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณObtArchXML      บAutor  ณLuis Samaniego      บ Data ณ  13/10/15   บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Procesa los archivos XML F572 Web                                บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGPE                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ObtArchXML()
Local nLoop        := 0

Private aArchXML   := {}
Private aErrLog    := {} /*Log*/

	aArchXML := Directory( cRutaLoc + "*.xml" )
	
	If Len(aArchXML) == 0
		Aviso( OemToAnsi(STR0002), OemToAnsi(STR0003), {STR0004})
	Else
		dbSelectArea("SRA")
		dbSelectArea("SRB")
		dbSelectArea("RG1")
		dbSelectArea("SX5")
		SRA->(DBSetOrder(RETORDEM("SRA","RA_FILIAL+RA_CIC")))
		SRB->(DBSetOrder(RETORDEM("SRB","RB_FILIAL+RB_MAT")))
		RG1->(DBSetOrder(RETORDEM("RG1","RG1_FILIAL+RG1_MAT+RG1_ORDEM+RG1_PD")))
		SX5->(DBSetOrder(RETORDEM("SX5","X5_FILIAL+X5_TABELA+X5_CHAVE")))
		
		ProcRegua(Len(aArchXML))
		For nLoop := 1 to Len(aArchXML)
			If !("PROCESADO" $ aArchXML[nLoop][1])
				IncProc(STR0005 + " " + aArchXML[nLoop][1])
				__CopyFile( cRutaLoc + aArchXML[nLoop][1], cRutaSrv + aArchXML[nLoop][1])
				LeerXML(aArchXML[nLoop][1])
				FErase(cRutaSrv + aArchXML[nLoop][1])
			EndIf
		Next
		
		If Len(aErrLog) != 0
			GrabaLog()
		EndIf
		
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณLeerXML         บAutor  ณLuis Samaniego      บ Data ณ  13/10/15   บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Lee el archivo XML                                               บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGPE                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LeerXML(cArchivo)
Local oXML     := Nil
Local cError   := ""
Local cDetalle := ""
Local cArchXML := cRutaSrv + cArchivo

	If Substr(cArchXML,1,1) == IIf( IsSrvUnix() , "/" , "\" )
		cArchXML := Substr(cArchXML,2)
	Endif
	
	If File(cArchXML)
		oXml := XmlParserFile( cArchXML , "", @cError, @cDetalle)
	EndIf
	
	If ValType(oXml) == "O"
		ObtInfXML(oXml, cArchivo)
	Else
		aAdd(aErrLog, {cArchivo, STR0008})
		nArchErr += 1
	EndIf
	
	oXML := Nil
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณObtInfXML       บAutor  ณLuis Samaniego      บ Data ณ  13/10/15   บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Obtiene informacion del archivo XML                              บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGPE                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ObtInfXML(oXml, cArchivo)
Local nLoop      := 0
/*Variables por empleado*/
Local aEmp       := {}
Local cFchPres   := ""
/*Variables por dependiente*/
Local aDepFam    := {}
Local dFchNacF   := ("//")
Local cFchNacF   := ""
Local cNomFam    := ""
Local cApeFam    := ""
Local cTipFam    := ""
Local cMesIniF   := ""
Local cMesFinF   := ""
Local cCUITFam   := ""
/*Variables para Deducciones*/
Local aDed       := {}
Local cTipDed    := 0
Local nTotDed    := 0
/*Variables para Retenciones*/
Local aRet       := {}
Local cTipRet    := "00"
Local nTotRet    := 0

/*Variables por empleado*/
Private dFchPres   := ("//")
Private cCuitEmp   := ""
Private cMatEmp    := ""
Private cRACC      := ""
Private nAnio      := 0
/*Variables por dependiente*/
Private cValGrp    := ""
Private cValDep    := ""
/*Variables para Deducciones*/
Private cConcDed    := ""
/*Variables para Retenciones*/
Private cConcRet   := ""


	/*Nodo Presentacion*/
	If ObtUidXML(oXml:_PRESENTACION, "PERIODO")
		nAnio := Val(oXml:_PRESENTACION:_PERIODO:TEXT)
	EndIf
	If ObtUidXML(oXml:_PRESENTACION, "FECHAPRESENTACION")
		cFchPres := oXml:_PRESENTACION:_FECHAPRESENTACION:TEXT
		dFchPres := STOD(Substr(cFchPres,1,4) + Substr(cFchPres,6,2) + Substr(cFchPres,9,2))
	EndIf
	
	/*Nodo Empleado*/
	If ObtUidXML(oXml:_PRESENTACION:_EMPLEADO, "CUIT")
		cCuitEmp := oXml:_PRESENTACION:_EMPLEADO:_CUIT:TEXT
		ObtInfEmp(cCuitEmp) //Obtener informacion del Empleado
		
		aAdd(aEmp, {{'PERIODO', nAnio}, {'FECHAPRESENTACION', dFchPres}, {'CUIT', cCuitEmp}, {'MATRICULA', cMatEmp}})
		
		If !VldAtrbXML(aEmp, cArchivo)
			Return
		EndIf
	EndIf
	
	/*Nodo CargasFamilia*/
	If ObtUidXML(oXml:_PRESENTACION:_CARGASFAMILIA, "CARGAFAMILIA")
		If ValType(oXml:_PRESENTACION:_CARGASFAMILIA:_CARGAFAMILIA) <> "O"
			For nLoop := 1 To Len(oXml:_PRESENTACION:_CARGASFAMILIA:_CARGAFAMILIA)
				cApeFam  := oXml:_PRESENTACION:_CARGASFAMILIA:_CARGAFAMILIA[nLoop]:_APELLIDO:TEXT
				cNomFam  := oXml:_PRESENTACION:_CARGASFAMILIA:_CARGAFAMILIA[nLoop]:_NOMBRE:TEXT
				cFchNacF := oXml:_PRESENTACION:_CARGASFAMILIA:_CARGAFAMILIA[nLoop]:_FECHANAC:TEXT
				cTipFam  := oXml:_PRESENTACION:_CARGASFAMILIA:_CARGAFAMILIA[nLoop]:_PARENTESCO:TEXT
				cMesIniF := oXml:_PRESENTACION:_CARGASFAMILIA:_CARGAFAMILIA[nLoop]:_MESDESDE:TEXT
				cMesFinF := oXml:_PRESENTACION:_CARGASFAMILIA:_CARGAFAMILIA[nLoop]:_MESHASTA:TEXT
				cCUITFam := oXml:_PRESENTACION:_CARGASFAMILIA:_CARGAFAMILIA[nLoop]:_NRODOC:TEXT
				
				dFchNacF := STOD(Substr(cFchNacF,1,4) + Substr(cFchNacF,6,2) + Substr(cFchNacF,9,2))
				
				ObtInfAdc(cTipFam) //Obtener valor grupo y tipo dependiente
				
				aAdd(aDepFam, {{'APELLIDO', cApeFam}, {'NOMBRE', cNomFam}, {'FECHANAC', dFchNacF}, {'VALGRUPO', cValGrp},;
								{'PARENTESCO', cValDep}, {'MESDESDE', cMesIniF}, {'MESHASTA', cMesFinF}, {'NRODOC', cCUITFam}})

			Next
		Else
			cApeFam  := oXml:_PRESENTACION:_CARGASFAMILIA:_CARGAFAMILIA:_APELLIDO:TEXT
			cNomFam  := oXml:_PRESENTACION:_CARGASFAMILIA:_CARGAFAMILIA:_NOMBRE:TEXT
			cFchNacF := oXml:_PRESENTACION:_CARGASFAMILIA:_CARGAFAMILIA:_FECHANAC:TEXT
			cTipFam  := oXml:_PRESENTACION:_CARGASFAMILIA:_CARGAFAMILIA:_PARENTESCO:TEXT
			cMesIniF := oXml:_PRESENTACION:_CARGASFAMILIA:_CARGAFAMILIA:_MESDESDE:TEXT
			cMesFinF := oXml:_PRESENTACION:_CARGASFAMILIA:_CARGAFAMILIA:_MESHASTA:TEXT
			cCUITFam := oXml:_PRESENTACION:_CARGASFAMILIA:_CARGAFAMILIA:_NRODOC:TEXT	
			
			dFchNacF := STOD(Substr(cFchNacF,1,4) + Substr(cFchNacF,6,2) + Substr(cFchNacF,9,2))
				
			ObtInfAdc(cTipFam) //Obtener valor grupo y tipo dependiente
				
			aAdd(aDepFam, {{'APELLIDO', cApeFam}, {'NOMBRE', cNomFam}, {'FECHANAC', dFchNacF}, {'VALGRUPO', cValGrp},;
							{'PARENTESCO', cValDep}, {'MESDESDE', cMesIniF}, {'MESHASTA', cMesFinF}, {'NRODOC', cCUITFam}})
							
		EndIf
		If !VldAtrbXML(aDepFam, cArchivo)
			Return
		EndIf
	EndIf
	
	/*Nodo Deducciones*/
	If ObtUidXML(oXml:_PRESENTACION:_DEDUCCIONES, "DEDUCCION")
		If ValType(oXml:_PRESENTACION:_DEDUCCIONES:_DEDUCCION) <> "O"
			For nLoop := 1 To Len(oXml:_PRESENTACION:_DEDUCCIONES:_DEDUCCION)
				cTipDed := oXml:_PRESENTACION:_DEDUCCIONES:_DEDUCCION[nLoop]:_TIPO:TEXT
				nTotDed := Val(oXml:_PRESENTACION:_DEDUCCIONES:_DEDUCCION[nLoop]:_MONTOTOTAL:TEXT)
				
				cConcDed := ObtConSRV(cTipDed) //Obtener concepto de SRV
				
				aAdd(aDed, {{'MONTOTOTAL', nTotDed}, {'CONCEPTO',cConcDed}})
				
			Next
		Else
			cTipDed := oXml:_PRESENTACION:_DEDUCCIONES:_DEDUCCION:_TIPO:TEXT
			nTotDed := Val(oXml:_PRESENTACION:_DEDUCCIONES:_DEDUCCION:_MONTOTOTAL:TEXT)
			
			cConcDed := ObtConSRV(cTipDed) //Obtener concepto de SRV
			
			aAdd(aDed, {{'MONTOTOLTALDED', nTotDed}, {'CONCEPTODED',cConcDed}})
			
		EndIf
		If !VldAtrbXML(aDed, cArchivo)
			Return
		EndIf		
	EndIf
	
	/*Nodo Retencciones*/
	If ObtUidXML(oXml:_PRESENTACION:_RETPERPAGOS, "RETPERPAGO")
		If ValType(oXml:_PRESENTACION:_RETPERPAGOS:_RETPERPAGO) <> "O"
			For nLoop := 1 To Len(oXml:_PRESENTACION:_RETPERPAGOS:_RETPERPAGO)
				nTotRet += Val(oXml:_PRESENTACION:_RETPERPAGOS:_RETPERPAGO[nLoop]:_MONTOTOTAL:TEXT)
			Next
		Else
			nTotRet := Val(oXml:_PRESENTACION:_RETPERPAGOS:_RETPERPAGO:_MONTOTOTAL:TEXT)	
		EndIf
		If nTotRet <> 0
			cConcRet := ObtConSRV(cTipRet) //Obtener concepto de SRV
			aAdd(aRet, {{'MONTOTOTALDED', nTotRet}, {'CONCEPTORET', cConcRet}})
			
			If !VldAtrbXML(aDed, cArchivo)
				Return
			EndIf
		EndIf
	EndIf
					
	GPEGraba(cArchivo, aDepFam, aDed, aRet)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGPEGraba        บAutor  ณLuis Samaniego      บ Data ณ  13/10/15   บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Graba informacion en el sistema                                  บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGPE                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPEGraba(cArchivo, aDepFam, aDed, aRet)
Local nI      := 0
Local nJ      := 0
Local nK      := 0
Local nL      := 0
Local aFam    := {}
Local aRG1    := {}
Local nSeqSRB := ObtCodSRB()
Local nOrdRG1 := ObtCodRG1()
	
	
	Begin Transaction
		/*Actualiza tabla SRA - Empleados*/
		If SRA->(MsSeek(xFilial("SRA") + cCuitEmp))
			RecLock("SRA",.F.)  
				Replace SRA->RA_F572WEB With "S"
				Replace SRA->RA_WEBFECH With dFchPres
			MsUnLock()	
		EndIf
		
		/*Obtiene CUIT dependientes*/
		If SRB->(MsSeek(xFilial("SRB") + cMatEmp))
			Do While !SRB->(EOF()) .And. SRB->(RB_FILIAL + RB_MAT) == xFilial("SRB") + cMatEmp
				RecLock("SRB",.F.) 
					Replace SRB->RB_TIPIR With '4'
				MsUnLock()
				aAdd(aFam, {Alltrim(SRB->RB_CIC), SRB->(RECNO())})	
				SRB->(dbSkip())
			EndDo
		EndIf
		
		/*Actualiza tabla SRB - Dependientes*/
		For nI := 1 To Len(aDepFam)
			nPos := aScan( aFam,{|x| x[1] == Alltrim(aDepFam[nI][8][2])})
			If nPos > 0
				SRB->(dbGoTo(aFam[nPos][2]))
				RecLock("SRB",.F.) 
					Replace SRB->RB_NOME 	With Upper(aDepFam[nI][1][2] + " " + aDepFam[nI][2][2])
					Replace SRB->RB_DTNASC 	With aDepFam[nI][3][2]
					Replace SRB->RB_GRAUPAR 	With aDepFam[nI][4][2]
					Replace SRB->RB_TIPIR 	With aDepFam[nI][5][2]
					Replace SRB->RB_TIPSF 	With "4"
					Replace SRB->RB_DATAINI 	With CTOD('01/' + aDepFam[nI][6][2] + '/' +  Str(nAnio))
					Replace SRB->RB_DTBAIXA 	With CTOD('30/' + aDepFam[nI][7][2] + '/' +  Str(nAnio))
				MsUnLock()
			Else
				RecLock("SRB",.T.) 
					Replace SRB->RB_FILIAL 	With xFilial("SRB")
					Replace SRB->RB_MAT 		With cMatEmp
					Replace SRB->RB_COD 		With Strzero(nSeqSRB, 2)
					Replace SRB->RB_NOME 	With Upper(aDepFam[nI][1][2] + " " + aDepFam[nI][2][2])
					Replace SRB->RB_DTNASC 	With aDepFam[nI][3][2]
					Replace SRB->RB_SEXO 	With "M"
					Replace SRB->RB_GRAUPAR 	With aDepFam[nI][4][2]
					Replace SRB->RB_TIPIR 	With aDepFam[nI][5][2]
					Replace SRB->RB_TIPSF 	With "4"
					Replace SRB->RB_DATAINI 	With CTOD('01/' + aDepFam[nI][6][2] + '/' +  Str(nAnio))
					Replace SRB->RB_DTBAIXA 	With CTOD('30/' + aDepFam[nI][7][2] + '/' +  Str(nAnio))
					Replace SRB->RB_CIC 		With aDepFam[nI][8][2]
					Replace SRB->RB_PREPAGA 	With '2' //Pendiente	por confirmar valor
				MsUnLock()
				
				nSeqSRB += 1		
			EndIf
		Next
		
		/*Obtiene Concepto de Tabla - RG1 Asientos Fijos*/
		If RG1->(MsSeek(xFilial("RG1") + cMatEmp))
			Do While !RG1->(EOF()) .And. RG1->(RG1_FILIAL + RG1_MAT) == xFilial("RG1") + cMatEmp
				RecLock("RG1",.F.) 
					Replace RG1->RG1_DFIMPG With CTOD('31/01/' +  Str(nAnio))
				MsUnLock()
				aAdd(aRG1, {Alltrim(RG1->RG1_PD), RG1->(RECNO()), ""})	
				RG1->(dbSkip())
			EndDo
		EndIf		
		
		/*Actualiza tabla RG1 - Asientos Fijos (Deducciones)*/
		For nI := 1 To Len(aDed)
			nPos := aScan( aRG1,{|x| x[1] == Alltrim(aDed[nI][2][2]) .And. x[3] == ""})
			If nPos > 0
				RG1->(dbGoTo(aRG1[nPos][2]))
				RecLock("RG1",.F.)
					Replace RG1->RG1_VALOR 	With aDed[nI][1][2]
					Replace RG1->RG1_DFIMPG 	With CTOD('31/12/' + Str(nAnio))
				MsUnLock()
				aRG1[nPos][3] := "Actualizado"
			Else
				RecLock("RG1",.T.) 
					Replace RG1->RG1_FILIAL 	With xFilial("RG1")
					Replace RG1->RG1_MAT 	With cMatEmp
					Replace RG1->RG1_AUTOM 	With "1"
					Replace RG1->RG1_ORDEM 	With Strzero(nOrdRG1, 2)
					Replace RG1->RG1_TPCALC 	With "1"
					Replace RG1->RG1_PD 		With aDed[nI][2][2]
					Replace RG1->RG1_VALOR 	With aDed[nI][1][2]
					Replace RG1->RG1_CC 		With cRACC
					Replace RG1->RG1_DINIPG 	With CTOD('01/01/' + Str(nAnio))
					Replace RG1->RG1_LIBPAG 	With CTOD('01/01/' + Str(nAnio))
					Replace RG1->RG1_DFIMPG 	With CTOD('31/12/' + Str(nAnio))
				MsUnLock()
				
				nOrdRG1 += 1		
			EndIf
		Next 
		
		/*Actualiza tabla RG1 - Asientos Fijos (Retenciones)*/
		For nI := 1 To Len(aRet)
			nPos := aScan( aRG1,{|x| x[1] == Alltrim(aRet[nI][2][2]) .And. x[3] == ""})
			If nPos > 0
				RG1->(dbGoTo(aRG1[nPos][2]))
				RecLock("RG1",.F.)
					Replace RG1->RG1_VALOR 	With aRet[nI][1][2]
					Replace RG1->RG1_DFIMPG 	With CTOD('31/12/' + Str(nAnio))
				MsUnLock()
				aRG1[nPos][3] := "Actualizado"
			Else
				RecLock("RG1",.T.) 
					Replace RG1->RG1_FILIAL 	With xFilial("RG1")
					Replace RG1->RG1_MAT 	With cMatEmp
					Replace RG1->RG1_AUTOM 	With "1"
					Replace RG1->RG1_ORDEM 	With Strzero(nOrdRG1, 2)
					Replace RG1->RG1_TPCALC 	With "1"
					Replace RG1->RG1_PD 		With aRet[nI][2][2]
					Replace RG1->RG1_VALOR 	With aRet[nI][1][2]
					Replace RG1->RG1_CC 		With cRACC
					Replace RG1->RG1_DINIPG 	With CTOD('01/01/' + Str(nAnio))
					Replace RG1->RG1_LIBPAG 	With CTOD('01/01/' + Str(nAnio))
					Replace RG1->RG1_DFIMPG 	With CTOD('31/12/' + Str(nAnio))
				MsUnLock()
				
				nOrdRG1 += 1		
			EndIf
		Next
		
	End Transaction
	
	aAdd(aErrLog, {cArchivo, STR0011})
	ArchProc(cArchivo)
	
	nArchImp += 1
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณObtInfEmp       บAutor  ณLuis Samaniego      บ Data ณ  13/10/15   บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Obtener matricula del empleado                                   บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGPE                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ObtInfEmp(cCUIT)
	If	SRA->(MsSeek(xFilial("SRA") + cCUIT))
		cMatEmp := Alltrim(SRA->RA_MAT)
		cRACC   := Alltrim(SRA->RA_CC)
	Else
		cMatEmp := ""
		cRACC   := ""		
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณObtConSRV       บAutor  ณLuis Samaniego      บ Data ณ  13/10/15   บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Obtener concepto de tabla SRV                                    บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGPE                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ObtConSRV(cCodigo)
Local cQuery   := ""
Local cConc    := ""
Local cArchTmp := CriaTrab(Nil, .F.)
Local nNumRegs := 0

	cQuery := " SELECT * "
	cQuery += " FROM " + RetSqlName("SRV")
	cQuery += " WHERE RV_PDF572W = '" + cCodigo + "'"
	cQuery += " AND D_E_L_E_T_ <> '*'"
	cQuery += " ORDER BY RV_COD"
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cArchTmp,.T.,.T.)
	
	Count To nNumRegs
	
	If nNumRegs > 0
		(cArchTmp)->(dbGoTop())
		cConc := Alltrim((cArchTmp)->RV_COD)
	EndIf
	
	GPEDelArea(cArchTmp)
Return cConc

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณObtCodSRB       บAutor  ณLuis Samaniego      บ Data ณ  13/10/15   บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Obtiene el consecutivo del campo RB_COD                          บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGPE                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ObtCodSRB()
Local cQuery   := ""
Local nOrden   := ""
Local cArchTmp := CriaTrab(Nil, .F.)
Local nNumRegs := 0

	cQuery := " SELECT MAX(RB_COD) RB_COD"
	cQuery += " FROM " + RetSqlName("SRB")
	cQuery += " WHERE RB_MAT = '" + cMatEmp + "'"
	cQuery += " AND D_E_L_E_T_ <> '*'"
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cArchTmp,.T.,.T.)
	
	Count To nNumRegs
	
	If nNumRegs > 0
		(cArchTmp)->(dbGoTop())
		nOrden := Val((cArchTmp)->RB_COD) + 1
	Else
		nOrden := 1
	EndIf
	
	GPEDelArea(cArchTmp)
Return nOrden

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณObtCodRG1       บAutor  ณLuis Samaniego      บ Data ณ  13/10/15   บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Obtiene el consecutivo del campo RG1_ORDEM                       บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGPE                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ObtCodRG1()
Local cQuery   := ""
Local nOrden     := ""
Local cArchTmp := CriaTrab(Nil, .F.)
Local nNumRegs := 0

	cQuery := " SELECT MAX(RG1_ORDEM) RG1_ORDEM"
	cQuery += " FROM " + RetSqlName("RG1")
	cQuery += " WHERE RG1_MAT = '" + cMatEmp + "'"
	cQuery += " AND D_E_L_E_T_ <> '*'"
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cArchTmp,.T.,.T.)
	
	Count To nNumRegs
	
	If nNumRegs > 0
		(cArchTmp)->(dbGoTop())
		nOrden := Val((cArchTmp)->RG1_ORDEM) + 1
	Else
		nOrden := 1
	EndIf
	
	GPEDelArea(cArchTmp)
Return nOrden

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณObtClvTbl       บAutor  ณLuis Samaniego      บ Data ณ  13/10/15   บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Obtiene clave de tabla generica                                  บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGPE                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ObtClvTbl()
Local aCvlTbl := {}
Local nLoop   := 0

	If subStr(cCvlTbls,len(cCvlTbls),1) != "|"
		cCvlTbls += "|"
	EndIf
	If cCvlTbls != "|"
		For nLoop := 1 To Len(cCvlTbls)
			aAdd(aCvlTbl, AllTrim(Substr(cCvlTbls, 1, At("|", cCvlTbls) -1)))
			cCvlTbls := Substr(cCvlTbls, At("|", cCvlTbls) +1, Len(cCvlTbls) -At("|", cCvlTbls))
			If Len(cCvlTbls) == 0
				Exit
			EndIf
		Next nLoop
	EndIF
	If Len(aCvlTbl) = 2
		cCvlTblF := aCvlTbl[1] //Clave de tabla 'Parentesco'
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณObtInfAdc       บAutor  ณLuis Samaniego      บ Data ณ  13/10/15   บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Obtiene Grupo y tipo de parentesco                               บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGPE                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ObtInfAdc(cTipo)
Local cDescCod := ""
Local nLoop    := 0
Local aCods    := {}

	If SX5->(MsSeek(xFilial("SX5") + cCvlTblF + cTipo))
		cDescCod := Alltrim(SX5->X5_DESCRI) 
		
		If subStr(cDescCod,Len(cDescCod),1) != "|"
			cDescCod += "|"
		EndIf
		For nLoop := 1 To Len(cDescCod)
			aAdd(aCods, Alltrim(Substr(cDescCod, 1, At("|", cDescCod) -1)))
			cDescCod := Substr(cDescCod, At("|", cDescCod) +1, Len(cDescCod) -At("|", cDescCod))
			If Len(cDescCod) == 0
				Exit
			EndIf
		Next Loop			
	EndIf
	If Len(aCods) == 3
		cValGrp := aCods[1] //Valor grupo
		cValDep := aCods[2] //Tipo de dependiente
	Else
		cValGrp := "" //Valor grupo
		cValDep := "" //Tipo de dependiente	
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณObtUidXML       บAutor  ณLuis Samaniego      บ Data ณ  13/10/15   บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida que exista el nodo a consultar en el XML                  บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGPE                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ObtUidXML(oNodo,cNodo)
Local cXML     := ""      
Local lRet     := .F.
	
	If valType(oNodo) == "O"
		SAVE oNodo XMLSTRING cXML
		
		If At( Upper(cNodo) , Upper(cXml) ) > 0
			lRet := .T. 
		Endif
	Endif
	
Return lRet  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGrabaLog        บAutor  ณLuis Samaniego      บ Data ณ  13/10/15   บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Graba Log                                                        บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGPE                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GrabaLog()
Local cArchLog := "F572W_" + DTOS(Date()) + Strtran(Time(), ":") + ".log"
Local nLoop    := 0
Local nHdle    := FCreate(cRutaLoc + cArchLog, 0)
Local lRet		 := .F.
	
	If !(nHdle == -1)
		For nLoop := 1 To Len(aErrLog)
			FWrite(nHdle, aErrLog[nLoop][1] + " - " + aErrLog[nLoop][2] + CRLF)
		Next
		FClose (nHdle)
		lRet := .T.
	Else
		Aviso( OemToAnsi(STR0002), OemToAnsi(STR0010 + cArchLog), {STR0004})
	EndIf   
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณArchProc        บAutor  ณLuis Samaniego      บ Data ณ  13/10/15   บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Renombra archivos procesados y sin errores                       บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGPE                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ArchProc(cArch)
Local lRet := .F.
Local nLen  := At( "." , cArch ) - 1

	If File(cRutaLoc + cArch)
		Frename( cRutaLoc + cArch , cRutaLoc + Substr(cArch, 1, nLen) + "_PROCESADO.xml" )
	EndIf

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGetDirF572      บAutor  ณLuis Samaniego      บ Data ณ  13/10/15   บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Selecciona directorio donde se almacenan los archivos XML        บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGPE                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GetDirF572()
Local lRuta := .F.
Local cRuta := ""

	cRuta := cGetFile( '|(*.*)|' , 'Seleccione Diret๓rio', 0 , "C:\", .F., GETF_LOCALHARD + GETF_LOCALFLOPPY + GETF_RETDIRECTORY )
	
	If !Empty(cRuta)
		MV_PAR01 := cRuta
		lRuta := .T.
	EndIf
Return lRuta

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณVldParam        บAutor  ณLuis Samaniego      บ Data ณ  13/10/15   บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida que sea informada la ruta de los archivos XML             บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGPE                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VldParam()
Local lOK := .T.
	If Empty(MV_PAR01)
		Aviso( OemToAnsi(STR0002), OemToAnsi(STR0006), {STR0004})
		lOK := .F.
	EndIf
	If Empty(cCvlTbls)
		Aviso( OemToAnsi(STR0002), OemToAnsi(STR0007), {STR0004})
		lOK := .F.
	EndIf
Return lOK

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณVldAtrbXML      บAutor  ณLuis Samaniego      บ Data ณ  13/10/15   บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Se valida atributo y crea log                                    บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGPE                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function VldAtrbXML(aAtrb, cArchivo)
Local nI := 0
Local nJ := 0
	
	For nI := 1 To Len(aAtrb)
		For nJ := 1 To Len(aAtrb[nI])
			If Valtype(aAtrb[nI][nJ][2]) == "C"
				If Empty(aAtrb[nI][nJ][2])
					aAdd(aErrLog, {cArchivo, Replace(STR0009, '#valor#', aAtrb[nI][nJ][1])})
					nArchErr += 1
					Return .F.
				EndIf
			ElseIf Valtype(aAtrb[nI][nJ][2]) == "N"
				If Empty(Str(aAtrb[nI][nJ][2]))
					aAdd(aErrLog, {cArchivo, Replace(STR0009, '#valor#', aAtrb[nI][nJ][1])})
					nArchErr += 1
					Return .F.
				EndIf
			ElseIf Valtype(aAtrb[nI][nJ][2]) == "D"
				If Empty(DTOS(aAtrb[nI][nJ][2]))
					aAdd(aErrLog, {cArchivo, Replace(STR0009, '#valor#', aAtrb[nI][nJ][1])})
					nArchErr += 1
					Return .F.
				EndIf
			EndIf	
		Next
	Next
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGPEDelArea      บAutor  ณLuis Samaniego      บ Data ณ  13/10/15   บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Elimina tablas temporales                                        บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGPE                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPEDelArea(cArchTmp)
	(cArchTmp)->(dbCloseArea())
	FErase(AllTrim(cArchTmp)+GetDBExtension())
Return