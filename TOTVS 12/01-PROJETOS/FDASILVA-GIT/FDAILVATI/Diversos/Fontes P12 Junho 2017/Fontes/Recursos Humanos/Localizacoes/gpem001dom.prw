#INCLUDE "Protheus.ch"
#INCLUDE "FileIO.ch"
#INCLUDE "GPEM001DOM.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GPEM001DOM³ Autor ³ Laura Medina Prado    ³    Data    ³   05/07/11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Generacion de Archivos de Autodeterminacion Mensual                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM001DOM()                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³      FNC      ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Laura Medina³31/08/11³               ³ Cambio para no considerar reingresos.    ³±±
±±³Christiane V³06/02/12³0000018871/2011³ Correção do error log                    ³±±
±±³Christiane V³08/02/12³0000018871/2011³ Correção para geração em ambiente DB2.   ³±±
±±³Mohanad Odeh³02/07/12³0000016814/2012³ Correção na impressão de valores no      ³±±
±±³            ³        ³         TFHBT9³cabeçalho e detalhe do arquivo.           ³±±
±±³  Marco A.  ³22/09/16³     TW5457    ³ Replica V12.1.7 a partir del llamado     ³±±
±±³            ³        ³               ³ TVQMZC para Republica Dominicana.        ³±±
±±³  Marco A.  ³27/10/16³    TWJZLB     ³ Se modifica la impresion de la columna   ³±±
±±³            ³        ³               ³ Salario Cotizable (RV_CODFOL = 0019) para³±±
±±³            ³        ³               ³ que se imprima en su lugar el valor del  ³±±
±±³            ³        ³               ³ RA_SALARIO por empleado. (DOM)           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GPEM001DOM()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³mv_par01 - ¿De Filial?                ³
	//³mv_par02 - ¿A Filial?                 ³
	//³mv_par03 - ¿De Proceso?               ³
	//³mv_par04 - ¿A Proceso?                ³
	//³mv_par05 - ¿De Matricula?             ³
	//³mv_par06 - ¿A Matricula?              ³
	//³mv_par07 - ¿Periodo Autodeterminacion?³
	//³mv_par08 - ¿Tipo Autodeterminacion?   ³
	//³mv_par09 - ¿Archivo?                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	Local aSays		:= { }
	Local aButtons	:= { }
	Local aGetArea	:= GetArea()
	Local cPerg		:= "GPM001DOM"                    
	Local nOpca		:= 0     

	Private cCadastro	:= OemtoAnsi(STR0001)//"Archivo de Autodeterminación"

	//Variables de entrada (parámetros)
	Private cFilIni		:= ""   //De Sucursal
	Private cFilFin		:= ""	//A Sucursal
	Private cProIni		:= ""   //De Proceso
	Private cProFin		:= ""   //A Proceso
	Private cMatIni		:= ""	//De Matricula
	Private cMatFin		:= ""	//A Matricula
	Private cPerAut		:= ""	//Periodo de autodeterminacion
	Private cTipAut		:= ""	//Tipo de autodeterminacion
	Private cArchivo	:= '' 
	Private cEOL		:= CHR(13)+CHR(10)

	Private lExisArc	:= .F.
	Private lError		:= .F.

	Private nMax		:= 0

	DBSelectArea("SRA")  //Empleados
	DBSelectArea("RG7")  //Historico de acumulados
	DBSelectArea("SRV")  //Conceptos 
	DBSelectArea("RCJ")  //Procesos
	DbSetOrder(1)

	aAdd(aSays, OemToAnsi(STR0002) ) //"Esta rutina genera los Archivos de Autodeterminación Mensual"	

	aAdd(aButtons, {5, .T., {|| Pergunte(cPerg, .T.)}})
	aAdd(aButtons, {1, .T., {|o| nOpca := 1, If(TodoOK(cPerg), FechaBatch(), nOpca := 0)}})
	aAdd(aButtons, {2, .T., {|o| FechaBatch()}})

	FormBatch(cCadastro, aSays, aButtons)

	If nOpca == 1 //Ejecuta el proceso
		Processa({|| GPM796GERA()})
		If lError
			Msgalert(STR0004) //"Hubo problemas durante el proceso, y el archivo generado puede tener inconsistencias!!"
		Else	                      
			If nMax == 0             
				If !lExisArc
					MsgInfo(STR0005)//"Proceso Finalizado! No encontro registros..."
				EndIf
			Else
				MsgInfo(STR0006 + cEOL + cArchivo)   //"Proceso Finalizado, Genero los archivos: "
			EndIf
		EndIf
	EndIf

	RestArea(aGetArea)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función    ³ GPM796GERA³ Autor ³ Laura Medina        ³ Data ³ 05/07/11 ³±±                
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripción³ Generacion de los archivos.                               ³±± 
±±³           ³                                                           ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ GPM796GERA()			                                  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±  
±±³Parametros ³  Ninguno                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ GPEM796                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GPM796GERA

	Local aAcumula := {}

	//Obtener los registros con los cuales se va a generar el archivo de Autodeterminacion
	aAcumula := ObtHisAcum()

	If !Empty(aAcumula)  //Encontro registros para procesar
		GenArch(aAcumula)  //Rutina que genera el archivo de autodeterminacion
	EndIf

Return                  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función    ³ GPM796GERA³ Autor ³ Laura Medina        ³ Data ³ 05/07/11 ³±±                
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripción³ Generacion de los archivos.                               ³±± 
±±³           ³                                                           ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ ObtHisAcum()  		                                      ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³  Ninguno                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ GPEM796                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ObtHisAcum()       
	
	Local cAliasTmp		:= CriaTrab(Nil,.F.)	   
	Local cSRAName		:= InitSqlName("SRA")    
	Local cRG7Name		:= InitSqlName("RG7")
	Local cSRVName		:= InitSqlName("SRV") 
	Local cQuery		:= ""   
	Local aHistoric		:= {}    
	Local nReg			:= 0   
	Local cMes			:= StrZero(Val(SubStr(cPerAut, 1, 2)), 2)
	Local cAno			:= SubStr(cPerAut, 3, 6)    
	Local cCriterio		:= '01'  
	Local cCodFol		:= "'0019','1040','0015','0084','1118','0544','0477','1179'"       
	Local cEmpleado		:= Space(TamSX3("RA_FILIAL")[1] + TamSX3("RA_MAT")[1])

	/*
	ID de Calculo	Descripcion
	1040			Aporte Ordinario Voluntario
	0019			Salario SS
	0015			Salario ISR
	0084			Otras remuneraciones del trabajador en el mes aplicables ISR
	1118			Remuneraciones de otros empleados
	0544			Ingresos exentos de ISR
	0477			Saldo a favor del periodo
	*/
	
	cQuery := "SELECT RA_FILIAL, RA_MAT, RA_NUMINSC, RA_CIC, RA_PASSPOR, RA_PRINOME, RA_SALARIO,"
	cQuery += " RA_SECNOME, RA_PRISOBR, RA_SECSOBR, RA_SEXO, RA_NASC, RV_CODFOL, RA_TIPOADM," 
	cQuery += " RG7_ACUM" + cMes + " RA_ACUMXX " 
	cQuery += "FROM " + cSRAName + " SRA, " + cRG7Name + " RG7, " + cSRVName + " SRV "
	cQuery += "WHERE"
	cQuery += "	RG7_FILIAL BETWEEN '" + cFilIni + "' AND '" + cFilFin + "'"  
	cQuery += "	AND RA_MAT BETWEEN '" + cMatIni + "' AND '" + cMatFin + "'"
	cQuery += "	AND RG7_PROCES BETWEEN '" + cProIni + "' AND '" + cProFin + "'"
	cQuery += "	AND RA_MAT = RG7_MAT"
	cQuery += "	AND RG7_ANOINI = '" + cAno + "'" 
	cQuery += "	AND RG7_CODCRI = '" + cCriterio + "'" 
	cQuery += "	AND RG7_PD = RV_COD" 
	cQuery += "	AND RV_CODFOL IN (" + cCodFol + ")" 
	cQuery += " AND SRA.D_E_L_E_T_ = ' '"   
	cQuery += " AND SRV.D_E_L_E_T_ = ' '"   
	cQuery += " AND RG7.D_E_L_E_T_ = ' ' "   
	cQuery += "ORDER BY RA_FILIAL, RA_NUMINSC, RA_MAT"    
	cQuery := ChangeQuery(cQuery)      

	DBUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cAliasTmp, .T., .T.)  
	
	Count To nReg
	(cAliasTmp)->(DBGoTop())
	ProcRegua(nReg)
	   
	While (cAliasTmp)->(!EOF())
		IncProc()
		If cEmpleado != (cAliasTmp)->RA_CIC+(cAliasTmp)->RA_PASSPOR+(cAliasTmp)->RA_NUMINSC
			aAdd(aHistoric,{(cAliasTmp)->RA_FILIAL,;
			(cAliasTmp)->RA_MAT,;
			(cAliasTmp)->RA_NUMINSC,;   
			(cAliasTmp)->RA_CIC,;
			(cAliasTmp)->RA_PASSPOR,;     
			(cAliasTmp)->RA_PRINOME,; 
			(cAliasTmp)->RA_SECNOME,; 
			(cAliasTmp)->RA_PRISOBR,; 
			(cAliasTmp)->RA_SECSOBR,; 
			(cAliasTmp)->RA_SEXO,; 
			(cAliasTmp)->RA_NASC,; 
			(cAliasTmp)->RA_TIPOADM,;
			(cAliasTmp)->RV_CODFOL,;
			(cAliasTmp)->RA_SALARIO,;
			IIf((cAliasTmp)->RV_CODFOL == '1040', (cAliasTmp)->RA_ACUMXX, 0) ,;
			IIf((cAliasTmp)->RV_CODFOL == '0015', (cAliasTmp)->RA_ACUMXX, 0) ,;
			IIf((cAliasTmp)->RV_CODFOL == '0084', (cAliasTmp)->RA_ACUMXX, 0) ,;
			IIf((cAliasTmp)->RV_CODFOL == '1118', (cAliasTmp)->RA_ACUMXX, 0) ,;
			IIf((cAliasTmp)->RV_CODFOL == '0544', (cAliasTmp)->RA_ACUMXX, 0) ,;
			IIf((cAliasTmp)->RV_CODFOL == '0477', (cAliasTmp)->RA_ACUMXX, 0) ,;
			IIf((cAliasTmp)->RV_CODFOL == '1179', (cAliasTmp)->RA_ACUMXX, 0) ,;
			}) 
		Else
			//Grabar ID de Calculo
			aHistoric[Len(aHistoric), 14] := (cAliasTmp)->RA_SALARIO
			
			If (cAliasTmp)->RV_CODFOL == '1040' 	  
				aHistoric[Len(aHistoric), 15] := (cAliasTmp)->RA_ACUMXX 
			ElseIf (cAliasTmp)->RV_CODFOL == '0015'
				aHistoric[Len(aHistoric), 16] := (cAliasTmp)->RA_ACUMXX  
			ElseIf (cAliasTmp)->RV_CODFOL == '0084'                   
				aHistoric[Len(aHistoric), 17] := (cAliasTmp)->RA_ACUMXX 
			ElseIf (cAliasTmp)->RV_CODFOL == '1118'                   
				aHistoric[Len(aHistoric), 18] := (cAliasTmp)->RA_ACUMXX 
			ElseIf (cAliasTmp)->RV_CODFOL == '0544'                   
				aHistoric[Len(aHistoric), 19] := (cAliasTmp)->RA_ACUMXX 
			ElseIf (cAliasTmp)->RV_CODFOL == '0477'                  
				aHistoric[Len(aHistoric), 20] := (cAliasTmp)->RA_ACUMXX 
			ElseIf (cAliasTmp)->RV_CODFOL == '1179' 
				aHistoric[Len(aHistoric), 21] := (cAliasTmp)->RA_ACUMXX 
			EndIf
		EndIf 
		cEmpleado := (cAliasTmp)->RA_CIC+(cAliasTmp)->RA_PASSPOR+(cAliasTmp)->RA_NUMINSC
		(cAliasTmp)->(DBSkip())
	EndDo
	(cAliasTmp)->(DBCloseArea())
	 	 	
Return aHistoric

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GenArch  ³ Autor ³ Laura Medina          ³ Data ³ 06/07/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcion que va a generar los registros para el archivo TXT ³±±  
±±³          ³ dependiendo de los paráetros selecccionados.               ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GenArch(aExp1)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³  aExp1.-Registros que se colocaran en el archivo de salida ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPM796GERA                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Static Function GenArch(aAcumula)       
	
	Local nloop		:= 0   
	Local lRet		:= .T.
	Local nArchivo	:= 0 
	Local cCedula	:= ""
	Local nIdx		:= 1 //Solo va a existir un registro     
	Local cTipoDoc	:= " "
	Local cDocto	:= ""    
	Local lCedula	:= .F.
	
	cArchivo	:= IIf(At(".txt", cArchivo) > 0, cArchivo, Alltrim(cArchivo) + '.txt')
	lExisArc	:= .F.
	cCedula		:= If(nIdx > 0, fTabela("S012", nIdx, 5), "")

	If File(cArchivo)  //Si el archivo ya existe
		If MsgYesNo(OemToAnsi(STR0008 + Alltrim(cArchivo) + STR0009))   //"El archivo "+XXX+" ya existe, ¿Desea eliminarlo?"
			FErase(cArchivo) 		
		Else 
			lRet     := .F.   
			lExisArc := .T.  
			fClose(nArchivo) 
		EndIf 
	EndIf     

	If lRet
		//Creacion de archivo
		nArchivo  := MSfCreate(cArchivo,0)
		
		ProcRegua(Len(aAcumula))    

		For nloop := 1 To Len(aAcumula) 
			IncProc()           
			lCedula	:= .F.
			
			//Genere encabezado 
			If nloop == 1          
				FWrite(nArchivo, "E" + IIf(cTipAut == 1, "AM", "AR") + PADR(cCedula, 11) + cPerAut + cEOL)
			EndIf         

			//Validar si es Cedula de identidad/No. Pasaporte                      
			If !Empty(aAcumula[nloop, 4])
				cDocto		:= aAcumula[nloop, 4] //Cedula
				cTipoDoc	:= 'C'  
				lCedula		:= .T.
			ElseIf !Empty(aAcumula[nloop, 5])
				cDocto		:= aAcumula[nloop, 5] //Pasaporte
				cTipoDoc	:= 'P'
			EndIf
			
			FWrite(nArchivo, "D" + aAcumula[nloop, 3] + cTipoDoc + PADL(cDocto, 25) +;
			IIf(lCedula, PADR("", 50), PADR(Alltrim(aAcumula[nloop, 6]) + " " + Alltrim(aAcumula[nloop,7]),50)) +;
			IIf(lCedula, PADR("", 40), PADR(aAcumula[nloop, 8] , 40)) +; 
			IIf(lCedula, PADR("", 40), PADR(aAcumula[nloop, 9], 40)) +; 
			IIf(lCedula, PADR("", 1 ), PADR(aAcumula[nloop, 10], 1 )) +; 
			IIf(lCedula, PADR("", 8 ), PADR(aAcumula[nloop, 11], 8 )) +; 
			SubStr(StrZero((Val(Transform(aAcumula[nloop, 14], "9999999999999.99")) * 100), 15), 1 , 13) + "." +;
			SubStr(StrZero((Val(Transform(aAcumula[nloop, 14], "9999999999999.99")) * 100), 15), 14, 15) +; // Salario Cotizable SS - RA_SALARIO
			SubStr(StrZero((Val(Transform(aAcumula[nloop, 15], "9999999999999.99")) * 100), 15), 1 , 13) + "." +;
			SubStr(StrZero((Val(Transform(aAcumula[nloop, 15], "9999999999999.99")) * 100), 15), 14, 15) +; // Aporte voluntario - RV_CODFOL = 1040
			SubStr(StrZero((Val(Transform(aAcumula[nloop, 16], "9999999999999.99")) * 100), 15), 1 , 13) + "." +;
			SubStr(StrZero((Val(Transform(aAcumula[nloop, 16], "9999999999999.99")) * 100), 15), 14, 15) +; // Salario ISR - RV_CODFOL = 0015
			SubStr(StrZero((Val(Transform(aAcumula[nloop, 17], "9999999999999.99")) * 100), 15), 1 , 13) + "." +;
			SubStr(StrZero((Val(Transform(aAcumula[nloop, 17], "9999999999999.99")) * 100), 15), 14, 15) +; // Remuneraciones extras al ISR - RV_CODFOL = 0084
			PADR("", 11) +;
			SubStr(StrZero((Val(Transform(aAcumula[nloop, 18], "9999999999999.99")) * 100), 15), 1 , 13) + "." +;
			SubStr(StrZero((Val(Transform(aAcumula[nloop, 18], "9999999999999.99")) * 100), 15), 14, 15) +; // Remuneraciones de otros empleadores - RV_CODFOL = 1118
			SubStr(StrZero((Val(Transform(aAcumula[nloop, 19], "9999999999999.99")) * 100), 15), 1 , 13) + "." +;
			SubStr(StrZero((Val(Transform(aAcumula[nloop, 19], "9999999999999.99")) * 100), 15), 14, 15) +; // Ingresos exentos de ISR - RV_CODFOL = 0544
			SubStr(StrZero((Val(Transform(aAcumula[nloop, 20], "9999999999999.99")) * 100), 15), 1 , 13) + "." +;
			SubStr(StrZero((Val(Transform(aAcumula[nloop, 20], "9999999999999.99")) * 100), 15), 14, 15) +; // Saldo a favor del periodo - RV_CODFOL = 0477
			SubStr(StrZero((Val(Transform(aAcumula[nloop, 21], "9999999999999.99")) * 100), 15), 1 , 13) + "." +;
			SubStr(StrZero((Val(Transform(aAcumula[nloop, 21], "9999999999999.99")) * 100), 15), 14, 15) +; // Salario cotizable INFOTEP - RV_CODFOL = 1179
			IIf(ObtAusen(aAcumula[nloop, 4],aAcumula[nloop, 2]), '0004', aAcumula[nloop, 12]) + cEOL)
					
		Next nloop

		//Para cerrar el archivo creado
		If Len(aAcumula) > 0  
			//Registro sumario
			FWrite(nArchivo, "S" + StrZero(Len(aAcumula), 6) + cEOL)
			fClose(nArchivo)  
			nMax := Len(aAcumula)   
		EndIf         
	EndIf            

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ TodoOK   ³ Autor ³ Laura Medina          ³ Data ³ 06/07/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcion que valida los parámetros de entrada para la obten-³±±  
±±³          ³ ción de la informacion.                                    ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TodoOK(cExp1)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³  cExp1.-Nombre de grupo de pregunta                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPM796GERA                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Static Function TodoOK(cPerg)
	
	Local lRet := .T.             
	Local cAno := ""  
	
	Pergunte(cPerg, .F.)

	cFilIni   := MV_PAR01   //De Sucursal
	cFilFin   := MV_PAR02	//A Sucursal
	cProIni   := MV_PAR03   //De Proceso
	cProFin   := MV_PAR04   //A Proceso
	cMatIni   := MV_PAR05   //De Matricula
	cMatFin   := MV_PAR06   //A Matricula
	cPerAut   := StrZero(MV_PAR07,6)   //Periodo de autodeterminacion
	cTipAut   := MV_PAR08   //Tipo de autodeterminacion
	cArchivo  := MV_PAR09   //Ubicacion del archivo de salida

	If Empty(cArchivo)
		MsgInfo(STR0007) //"Debe proporcionar la ruta y nombre del archivo!"
		lRet := .F.  
	ElseIf Empty(cPerAut)  
		MsgInfo(STR0010) //"Debe proporcionar la ruta y nombre del archivo!"
		lRet := .F. 
	Else
		cAno := SubStr(StrZero(MV_PAR07, 6), 3, 6)
		If Len(cAno) != 4
			MsgInfo(STR0012) //"Debe proporcionar un año valido"
			lRet := .F. 
		EndIf
	EndIf	  

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ObtAusen ³ Autor ³ Laura Medina          ³ Data ³ 06/07/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcion que valida los parámetros de entrada para la obten-³±±  
±±³          ³ ción de la informacion.                                    ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ObtAusen(cExp1,cExp2)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³  cExp1.- CIC del empleado.                                 ³±±
±±³          ³  cExp2.- Matricula del empleado.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPM796GERA                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Static Function ObtAusen(cCICEmp, cMatEmp)
	
	Local cAliasAus	:= CriaTrab(Nil,.F.)
	Local cAliasEmp	:= ""	   
	Local cSR8Name	:= InitSqlName("SR8")     
	Local cSRAName	:= InitSqlName("SRA") 
	Local cQuery	:= ""      
	Local nRegSR8	:= 0
	Local nRegSRA	:= 0    
	Local lRet		:= .F.                                                                               
	Local cUltDia	:= SubStr(DTOC(LastDay(CTOD('01/' + StrZero(Val(SubStr(cPerAut, 1, 2)), 2) + '/' + SubStr(cPerAut, 3, 6)))), 1, 2)
	Local cIniMes	:= DTOS(CTOD('01/' + StrZero(Val(SubStr(cPerAut, 1, 2)), 2) + '/' + SubStr(cPerAut, 3, 6)))
	Local cFinMes	:= DTOS(CTOD(cUltDia + '/' + StrZero(Val(SubStr(cPerAut, 1, 2)), 2) + '/' + SubStr(cPerAut, 3, 6)))      

	cQuery := "SELECT R8_FILIAL, R8_MAT "
	cQuery += "FROM " + cSR8Name + " SR8, " + cSRAName + " SRA "
	cQuery += "WHERE"
	cQuery += "	RA_CIC = '" + cCICEmp + "'"
	cQuery += " AND R8_FILIAL = '" + xFilial("SR8", SRA->RA_FILIAL) + "'"
	cQuery += "	AND R8_FILIAL = RA_FILIAL"
	cQuery += "	AND R8_MAT = RA_MAT"
	cQuery += "	AND ((R8_DATAINI BETWEEN '" + cIniMes + "' AND '" + cFinMes + "')"
	cQuery += "	OR (R8_DATAFIM BETWEEN '" + cIniMes + "' AND '" + cFinMes + "'))"
	cQuery += "	AND R8_STATUS  = 'C'"
	cQuery += " AND SRA.D_E_L_E_T_= ' '"
	cQuery += " AND SR8.D_E_L_E_T_= ' '"
	cQuery := ChangeQuery(cQuery)      

	DBUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasAus,.T.,.T.)  
	Count To nRegSR8        

	//Hubo algun ausentismo 
	If nRegSR8 > 0
		lRet := .T.
		(cAliasAus)->(DbCloseArea())
	Else
		(cAliasAus)->(DbCloseArea())
		
		cAliasEmp := CriaTrab(Nil,.F.)
		
		cQuerySRA := "SELECT RA_MAT, RA_CIC, RA_PASSPOR "
		cQuerySRA += "FROM " + cSRAName + " SRA "
		cQuerySRA += "WHERE"
		cQuerySRA += " RA_CIC = '" + cCICEmp + "'" + " AND RA_MAT = '" + cMatEmp + "'"
		cQuerySRA += " AND ((RA_ADMISSA BETWEEN '" + cIniMes + "' AND '" + cFinMes + "')"
		cQuerySRA += " OR (RA_FECREI BETWEEN '" + cIniMes + "' AND '" + cFinMes + "')"
		cQuerySRA += " OR (RA_DEMISSA BETWEEN '" + cIniMes + "' AND '" + cFinMes + "'))"
		cQuerySRA += " AND SRA.D_E_L_E_T_= ' '"
		cQuerySRA := ChangeQuery(cQuerySRA)      
	
		DBUseArea(.T., "TOPCONN", TcGenQry( , , cQuerySRA), cAliasEmp, .T., .T.)  
		Count To nRegSRA
		        
	  If nRegSRA > 0
	  	lRet := .T.
	  EndIf
	  
	  (cAliasEmp)->(DbCloseArea())	  
	  
	EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³GPM01DOM01³ Autor ³ Laura Medina          ³ Data ³ 06/07/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcion que valida el mes del periodo de los parametros de ³±±  
±±³          ³ entrada.                                                   ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPM01DOM01()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPM01DOM01                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Function GPM01DOM01() 

	Local cMes := SubStr(StrZero(MV_PAR07, 6), 1, 2)

	If  Val(cMes) < 1 .Or. Val(cMes) > 13
		MsgInfo(STR0011) //"Debe proporcionar un mes valido"
		Return .F.
	EndIf                  

Return (.T.)
