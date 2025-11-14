//#INCLUDE "PROTHEUS.CH"
#INCLUDE "FISA087.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FISA087  ³ Autor ³Mayra Camargo          ³ Data ³ 21/04/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Generación del archivo de Declaraciones Informativas de    ³±±
±±³          ³ operacioes con Terceros correspondients al 2014.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FISA087()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alf. Medrano³17/05/18³DMINA-2612³En Fun SELMOVCE8 por cada sucursal se ³±±
±±³            ³        ³          ³crea un query asignando UNION ALL para³±±
±±³            ³        ³          ³el uso de Xfilial en tablas con dif.  ³±± 
±±³            ³        ³          ³permisos SA2 vs CE8 (Exclusivas vs Com³±± 
±±³            ³        ³          ³-partidas) En Fun TodoOk se agrega    ³±±
±±³            ³        ³          ³Valid para Filial Null                ³±±
±±³Alf. Medrano³21/05/18³DMINA-3163³En fun SelMovCE8 se asigna Order by al³±±
±±³            ³        ³          ³Final de query para Union ALL         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function FISA087()   

Local aGetArea	:= GetArea()
Local aSays		:= { }
Local aButtons	:= { }                                                                                   
Local nOpca 		:= 0
Local cPerg     := "FISA087"
Local cCadastro := STR0001 	//"Generación del archivo de DIOT"
Private cMes    := ""
Private cAnio   := ""
Private cMesAno := ""
Private cSucur  := ""  
Private cArchivo:= ""     
Private cRuta   := ""
Private dFecIni :=ctod("  /  /  ")
Private dFecFin :=ctod("  /  /  ")  
Private aTmpMov := {}
Private aErrores:= {} 
Private nTotREg := 0 
Private cDirec  := ""       


AADD(aSays,OemToAnsi(STR0002) ) // "Esta rutina genera el archivo de Declaraciones Informativas de Operaciones con "
AADD(aSays,OemToAnsi(STR0003) ) // "Terceros correspondientes al 2008, con la versión del DIOT completa 2008. "

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } }  )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,IF(TodoOK(cPerg),FechaBatch(),nOpca:=0) }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
	
FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1 
	Processa({|| FS087GERA() },OemToAnsi(STR0004)) //"Procesando..." 
Endif

RestArea(aGetArea)
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS087GERA³ Autor ³ Mayra Camargo         ³ Data ³ 21/04/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcion para generar el proceso para obtencion de registros³±±  
±±³          ³ y generacion del archivo.                                  ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FS087GERA()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³ BOPS ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function FS087GERA
Local lRet := .T.  //(F=No se genero el archivo)
nTotREg := 0

//ProcRegua()
IncProc(STR0005)	// "Obteniendo informacion..."
aTmpMov := SelMovCE8()     

If !Empty(aTmpMov) 
	IncProc(STR0006) // "Generando archivo..."
	lRet := GenArch()     
Else 
    MSGINFO(STR0007) // "No encontro registros para generar el archivo!"
    lRet := .F.  
Endif
                                         
If  lRet 
	If len(aErrores)>0
	   If   msgyesno(STR0008) // "Errores encotrados, ¿Quiere verificar el LOG?"
		 	ImprimeLog()
	   Endif	 
	Else
	   Aviso(STR0009,STR0010 + alltrim(MV_PAR04) + alltrim(MV_PAR03) +".txt",{STR0011})    // "Atención" "Proceso concluido con éxito, se genero el archivo en la siguiente ruta: " "OK"
	   If   msgyesno(STR0012) // "¿Quiere verificar el LOG del Proceso?"
		 	ImprimeLog()
	   Endif 
	Endif 
Else
	MsgInfo(STR0013)     // "No se genero el archivo, proceso concluido!"
Endif
	
Return                     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SelMovCE8 ³ Autor ³ Mayra Camargo         ³ Data ³ 21/04/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcion para seleccionar los movimientos de la tabla CE8,  ³±±  
±±³          ³ acuerdo a los parámetros de entrada.                       ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SelMovCE8()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³ BOPS ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SelMovCE8()       
Local cAliasTmp := CriaTrab(Nil,.F.)	 
Local cCE8Name  := InitSqlName("CE8")   
Local cSA2Name  := InitSqlName("SA2") 
Local cQuery    := ""   
Local aTmpMov   := {}    
Local nReg 		:= 0
local cConcep	:= ''
Local aConcep	:= {}         
Local cParaEmpl := ""
Local cParaEmpr := ""
Local aMovimien := {}
Local aFils		:= {}
Local nTamFil	:= 0
Local cXfils	:= ""
Local nCont		:= 0


If !Empty(cSucur)
	aFils := STRTOKARR(cSucur, ',')
	nTamFil := len(aFils)
	For nCont := 1 to nTamFil

		If nCont > 1
			cQuery += " UNION ALL "
		else
			cQuery := " " 
		EndIf
		
		cXfils = aFils[nCont] 
		
		cQuery += "Select CE8_TIPTER, CE8_TIPOPE, CE8_RFC, CE8_IDFISC, A2_NOME, CE8_PAIS,  CE8_PROV, CE8_TIENDA, "
		cQuery += "        SUM(CE8_BA1516) CE8_BA1516, SUM(CE8_BASE15) CE8_BASE15, SUM(CE8_BA1011) CE8_BA1011, SUM(CE8_BASE10) CE8_BASE10,"
		cQuery += "        SUM(CE8_BI1516) CE8_BI1516, SUM(CE8_BI1011) CE8_BI1011, SUM(CE8_BASIEX) CE8_BASIEX, SUM(CE8_BASE0) CE8_BASE0,"
		cQuery += "        SUM(CE8_BASEEX) CE8_BASEEX, SUM(CE8_IVARET) CE8_IVARET, SUM(CE8_IVADEV) CE8_IVADEV  " 
		cQuery += " From "  + cCE8Name + " CE8, " + cSA2Name + " SA2 "
		cQuery += " WHERE " 
		cQuery += " CE8_MESANO = '" + cMesAno+ "'"  
		cQuery += " AND CE8_FILIAL = " + cXfils + "  AND  A2_FILIAL = '" + xFilial("SA2" , STRTRAN( aFils[nCont], "'", "")) + "'"
		cQuery += " AND CE8_PROV = A2_COD " 
		cQuery += " AND CE8_TIENDA = A2_LOJA "                      
		cQuery += " AND CE8.D_E_L_E_T_=' '"   
		cQuery += " AND SA2.D_E_L_E_T_=' '"   
		cQuery += " GROUP BY CE8_TIPTER,CE8_RFC,CE8_TIPOPE,CE8_IDFISC,A2_NOME,CE8_PAIS,CE8_PROV,CE8_TIENDA"
		
		
		If nCont == nTamFil
			cQuery += " ORDER BY CE8_TIPTER,CE8_RFC,CE8_TIPOPE,CE8_IDFISC,A2_NOME,CE8_PAIS,CE8_PROV,CE8_TIENDA "
		EndIf
	Next
	
Endif

cQuery := ChangeQuery(cQuery)      
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T.)  
Count to nTotREg     
	
(cAliasTmp)->(dbgotop())
ProcRegua(nTotREg)  

While  (cAliasTmp)->(!EOF())
	IncProc()
	//Estructura del array de movimientos
	          
	//+-------------------------+
	//| 1.- Tipo de tercero		|
	//| 2.- tipo Operacion		|
	//| 3.- RFC					|
	//| 4.- ID FISCAL PROV EXTR	|
	//| 5.- Nombre				| 
	//| 6.- Pais					|
	//| 7.- nacionalidad   		|
	//| 8.- Base 15/16 nac		|
	//| 9.- Base 15				|
	//|10.- base 10/11 nac		|
	//|11.- Base 10 				|
	//|12.- Base Imp 15/16		|
	//|13.- Base Imp 10/11		|
	//|14.- Base imp Exenta		|
	//|15.- Base 0				|
	//|16.- base Excenta			|
	//|17.- Iva retención		|
	//|18.- Iva devuelto			|
	//|19.- Documento				|
	//|20.- Serie					|
	//|21.- Proveedor				|
	//|22.- Tienda				|
	//+-------------------------+  

		aAdd(aMovimien,{(cAliasTmp)->CE8_TIPTER,;
				(cAliasTmp)->CE8_TIPOPE,;
				(cAliasTmp)->CE8_RFC,;    
				Alltrim((cAliasTmp)->CE8_IDFISC),; 
				Alltrim((cAliasTmp)->A2_NOME),; 
				Alltrim(POSICIONE("SYA",1,XFILIAL("SYA")+(cAliasTmp)->CE8_PAIS,"SYA->YA_SGLMEX")),;//(cAliasTmp)->CE8_PAIS,; 
				Alltrim(POSICIONE("SYA",1,XFILIAL("SYA")+(cAliasTmp)->CE8_PAIS,"YA_NASCIO")),;   
				(cAliasTmp)->CE8_BA1516,;
				(cAliasTmp)->CE8_BASE15,;
				(cAliasTmp)->CE8_BA1011,;
				(cAliasTmp)->CE8_BASE10,;
				(cAliasTmp)->CE8_BI1516,;
				(cAliasTmp)->CE8_BI1011,;
				(cAliasTmp)->CE8_BASIEX,;
				(cAliasTmp)->CE8_BASE0,;
				(cAliasTmp)->CE8_BASEEX,;
				(cAliasTmp)->CE8_IVARET,;
				(cAliasTmp)->CE8_IVADEV,;
				'',;//(cAliasTmp)->CE8_NUMDOC,;
				'',;//(cAliasTmp)->CE8_SERIE,;
				Alltrim((cAliasTmp)->CE8_PROV),;
				Alltrim((cAliasTmp)->CE8_TIENDA)})
	 	      
 	(cAliasTmp)->(dbSkip())
	Enddo
	(cAliasTmp)->( dbCloseArea()) 	
	
Return aMovimien
      

/*                  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GenArch  ³ Autor ³ Mayra Camargo         ³ Data ³ 25/04/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcion que va a generar los registros para el archivo de  ³±±  
±±³          ³ texto plano.                                               ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GenArch()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/   
Static Function GenArch()       
Local nloop   	:= 0   
Local cArcDIOT  := ""   
Local lRet      := .T.
Local nArchivo  := 0     
Local nEnter    := Chr(13)+Chr(10)  

cRuta:= Alltrim(cRuta)

cRuta:= Iif(substr(cRuta,len(cRuta),1)=="\",cRuta,cRuta+"\") 

cArcDIOT  := cRuta+Alltrim(cArchivo)+".txt"   //Nombre_archivo.txt

If File(cArcDIOT)  //Si el archivo ya existe
  	If  MsgYesNo(oemtoansi(STR0014 + Alltrim(cArcDIOT) + STR0015))   //"El archivo "+XXX+" ya existe, ¿Desea eliminarlo?"
		FErase(cArchivo) 		
	Else 
		lRet := .F.   
	EndIf  
Endif   

If  lRet
	nArchivo  := MSfCreate(cArcDIOT,0)
  
	ProcRegua(len(aTmpMov))    
	
	For nloop:=1 to len(aTmpMov) 
		IncProc()   
		If Empty(aTmpMov[nloop][2])
			Aadd(aErrores,{aTmpMov[nloop][19]+" "+aTmpMov[nloop][20]+" "+aTmpMov[nloop][21]+"-"+aTmpMov[nloop][22]+ STR0030})  // "      CE8_TIPOPE - Tipo de operación vacio"
			loop 
		Endif		 
		If Empty(aTmpMov[nloop][3]) .and. aTmpMov[nloop][1]=='04'
				Aadd(aErrores,{aTmpMov[nloop][19]+" "+aTmpMov[nloop][20]+" "+aTmpMov[nloop][21]+"-"+aTmpMov[nloop][22]+ STR0031})// "      A2_CGC - R.F.C. Vacio"
				loop 
		Endif		 
	    If  !Empty(aTmpMov[nloop][4])
			If  !vldCaract(aTmpMov[nloop][4],1) 
				Aadd(aErrores,{aTmpMov[nloop][19]+" "+aTmpMov[nloop][20]+" "+aTmpMov[nloop][21]+"-"+aTmpMov[nloop][22]+ STR0032})//  "      CE8_IDFISC - Contiene caracteres no permitidos"
				loop	 
			Endif 
		Endif 
		If  !Empty(aTmpMov[nloop][5])
			If  !vldCaract(aTmpMov[nloop][5],2)
				Aadd(aErrores,{aTmpMov[nloop][19]+" "+aTmpMov[nloop][20]+" "+aTmpMov[nloop][21]+"-"+aTmpMov[nloop][22]+ STR0033})//"      A2_NOME - Contiene caracteres no permitidos"
				loop 
			Endif   
		else
			IF aTmpMov[nloop][5] .and.	aTmpMov[nloop][1]=='05'
				Aadd(aErrores,{aTmpMov[nloop][19]+" "+aTmpMov[nloop][20]+" "+aTmpMov[nloop][21]+"-"+aTmpMov[nloop][22]+ STR0034 })// "      A2_NOME - Nombre extranjero obligatorio para tipo tercero 05"
				loop 
			EndIf
		Endif                        
		If  !Empty(aTmpMov[nloop][7])
			If  !vldCaract(aTmpMov[nloop][7],3)
				Aadd(aErrores,{aTmpMov[nloop][19]+" "+aTmpMov[nloop][20]+" "+aTmpMov[nloop][21]+"-"+aTmpMov[nloop][22]+ STR0035})// "      A2_NASCIO - Contiene caracteres no permitidos"
				loop 
			Endif
		Endif		 
		IF empty(aTmpMov[nloop][6]) .and. aTmpMov[nloop][1]=='05'
				Aadd(aErrores,{aTmpMov[nloop][19]+" "+aTmpMov[nloop][20]+" "+aTmpMov[nloop][21]+"-"+aTmpMov[nloop][22]+ STR0036})// "      CE8_PAIS - Pais obliagtorio para tipo tercero 05"
				loop 
		EndIf


		IF empty(aTmpMov[nloop][7]) .and. !empty(aTmpMov[nloop][5]) .and. aTmpMov[nloop][1]=='05'
				Aadd(aErrores,{aTmpMov[nloop][19]+" "+aTmpMov[nloop][20]+" "+aTmpMov[nloop][21]+"-"+aTmpMov[nloop][22]+ "      YA_NASCIO - Nacionalidad obliagtorio Si hay nombre extranjero"})// "      A2_PAIS - Nacionalidad obliagtorio Si hay nombre extranjero"
				loop 
		EndIf
		       
		cLinea:= Alltrim(aTmpMov[nloop][1])+"|" //CE8_TIPTER
		cLinea+= Alltrim(aTmpMov[nloop][2])+"|" //CE8_TIPOPE
		cLinea+= Alltrim(aTmpMov[nloop][3])+"|" //CE8_RFC
		cLinea+= Alltrim(aTmpMov[nloop][4])+"|" //CE8_IDFISC
		cLinea+= IIF(aTmpMov[nloop][1]=='05',Alltrim(aTmpMov[nloop][5]),'')+"|" //A2_NOME
		cLinea+= Alltrim(aTmpMov[nloop][6])+"|" //CE8_PAIS
		cLinea+= Alltrim(aTmpMov[nloop][7])+"|" //A2_PAIS
		cLinea+= IIF(aTmpMov[nloop][8]>0, Alltrim(str(round(aTmpMov[nloop][8],0))),'')+"|" //CE8_BA1516
		cLinea+= IIF(aTmpMov[nloop][9]>0, Alltrim(str(round(aTmpMov[nloop][9],0))),'')+"|" //CE8_BASE15
		cLinea+= ""+"|" //No-Aplica
		cLinea+= IIF(aTmpMov[nloop][10]>0,Alltrim(str(round(aTmpMov[nloop][10],0))),'')+"|" //CE8_BA1110
		cLinea+= IIF(aTmpMov[nloop][11]>0,Alltrim(str(round(aTmpMov[nloop][11],0))),'')+"|" //CE8_BASE10 
		cLinea+= ""+"|" //No-Aplica
		cLinea+= IIF(aTmpMov[nloop][12]>0,Alltrim(str(round(aTmpMov[nloop][12],0))),'')+"|" //CE8_BI1516
		cLinea+= ""+"|" //No-Aplica 
		cLinea+= IIF(aTmpMov[nloop][13]>0,Alltrim(str(round(aTmpMov[nloop][13],0))),'')+"|" //CE8_BI1011
		cLinea+= ""+"|" //No-Aplica 
		cLinea+= IIF(aTmpMov[nloop][14]>0,Alltrim(str(round(aTmpMov[nloop][14],0))),'')+"|" //CE8_BASIEX
		cLinea+= IIF(aTmpMov[nloop][15]>0,Alltrim(str(round(aTmpMov[nloop][15],0))),'')+"|" //CE8_BASE0
		cLinea+= IIF(aTmpMov[nloop][16]>0,Alltrim(str(round(aTmpMov[nloop][16],0))),'')+"|" //CE8_BASEEX
		cLinea+= IIF(aTmpMov[nloop][17]>0,Alltrim(str(round(aTmpMov[nloop][17],0))),'')+"|" //CE8_IVARET
		cLinea+= IIF(aTmpMov[nloop][18]>0,Alltrim(str(round(aTmpMov[nloop][18],0))),'')+"|" //CE8_IVADEV	
		FWrite(nArchivo,cLinea+nEnter)
    Next nloop
    
   	//Para cerrar el archivo creado
	If  Len(aTmpMov)>0 
		fClose(nArchivo)  	
	Endif         
Endif    

Return lRet




/**********************************************************************************************************************************************************
                                                          V  A  L  I  D  A  C  I  O  N  E  S
***********************************************************************************************************************************************************/ 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³TodoOK    ºAutor  ³M.Camargo           º Data ³  21/04/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacion de los datos antes de Ejecutar el proceso        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TodoOK(cPerg)
Local nloop := 0

Pergunte(cPerg,.F.)
cMesAno := MV_PAR01
cSucur  := MV_PAR02    
cArchivo:= Alltrim(MV_PAR03)
cRuta   := MV_PAR04

cMes	:= StrZero(Val(Left(CMESANO,2)),2)
cAnio	:= Right(CMESANO,4)
cLisSuc	:= AllTrim(cSucur)
   	
If Val(cMes)< 1 .Or. Val(cMes) > 12
	MsgInfo(STR0016) // "El mes debe ser de 1 a 12!"
	Return .f.
Endif  

If  Empty(cMesAno)
	Msginfo(STR0017) // "Debe indicar el Mes y Año!"
	Return .f.
Endif		             

If Val(cAnio) < 1900
	Msginfo(STR0018) // "El año debe ser mayor a 1900!"
	Return .f.
Endif	             
      
If  Empty(cArchivo) 
	Msginfo(STR0019) // "Debe indicar nombre del archivo!"
	Return .f.
Endif    
   
For nloop:=1 to len(cArchivo)    
	If  substr(cArchivo,nloop,1) $"@/%/'/!/./$/&/¿/?/¡/Ñ/,/ /" 
		Msginfo(STR0020) // "El nombre del archivo contiene caracteres que no son validos!"
		Return .f.
	Endif     
Next nloop

If  Empty(cRuta) 
	Msginfo(STR0020) // "La Ruta esta vacia, verifique!"
	Return .f.
Endif
If !ExistDir(cRuta)
	Msginfo(STR0022) // "Atención" "La Ruta seleccionada no existe" "OK"
	Return .F.
Endif  

If !Empty(cLisSuc)
    cSucur:=FS088Traduce(cLisSuc)
Else
    Msginfo(STR0038) // "Seleccione al menos una sucursal"
    Return .F.
Endif       

  
dFecIni := Ctod("01/"+ cmes+ "/" +Substr(cAnio,3,2)+"/")
dFecFin := Ctod(StrZero(f_UltDia(dFecIni),02)+ "/"+cMes+"/"+substr(cAnio,3,2))

Return .T.


Function VldRuta() 
Local lRet := .T.
 
cPath := MV_PAR03

If !ExistDir(cPath)
	Aviso(STR0009,STR0022,{STR0011}) // "Atención" "La Ruta seleccionada no existe" "OK"
	lRet:= .F.
Endif     
                      
Return lRet  
               

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³TodoOK    ºAutor  ³M.Camargo           º Data ³  21/04/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacion de los datos antes de Ejecutar el proceso        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function vldCaract(cPalabra,nOpc) 
Local nLoop   := 0  
Local lRet    := .T.    
Local cCaract := Iif(nOpc==1,"@/%/'/!/./$/&/¿/?/¡/Ñ",Iif(nOpc==2,"@%'!$&¿?¡Ñ","'/&/Ñ"))
      
For nloop:=1 to len(cPalabra)    
	If  substr(cPalabra,nloop,1) $ cCaract
		lRet := .F.
		Exit
	Endif     
Next nloop	       

Return lRet       


/**********************************************************************************************************************************************************
                                                L  O  G     D  E     E  R  R  O  R  E  S
***********************************************************************************************************************************************************/ 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ImprimeLog  ³ Autor ³GSANTACRUZ          ³ Data ³ 21/04/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ejecuta rutina para Visualizar/Imprimir log del proceso.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³      													           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 

Static Function ImprimeLog()

Local aReturn	:= {"xxxx", 1, "yyy", 2, 2, 1, "",1 }	//"Zebrado"###"Administra‡„o"
Local cTamanho	:= "M"
Local cTitulo	:= STR0028 // "LOG  de DIOT"
Local cDet		:= ""
Local nX		:= 1
Local aNewLog	:= {}
Local nTamLog	:= 0
Local aLogTitle	:={}  
Local aLog		:={}

aadd(aLog,STR0023 + Alltrim(str(len(aTmpMov)))) 					//"Registros procesados: " 
aadd(aLog,STR0024 + Alltrim(str(len(aTmpMov)-len(aErrores)))) 	//"Registros cargados: "
aadd(aLog,STR0025 + Alltrim(str(len(aErrores))))   				//"Registros con error: "
aadd(aLog,"")
aadd(aLog,"")
aadd(aLog,STR0026) // "Detalle de los registros con error:" 
aadd(aLog,"")
aadd(aLog,"Prov/Tienda  Observacion ") // "Prov/Tienda  Observacion "

for nx:=1 to len(aErrores)                                            
    aadd(aLog,aErrores[nx,1])
next

aNewLog		:= aClone(aLog)
nTamLog		:= Len( aLog)

aLog := {}

If !Empty( aNewLog )
	aAdd( aLog , aClone( aNewLog ) )
Endif

/*
1 -	aLogFile 	//Array que contem os Detalhes de Ocorrencia de Log
2 -	aLogTitle	//Array que contem os Titulos de Acordo com as Ocorrencias
3 -	cPerg		//Pergunte a Ser Listado
4 -	lShowLog	//Se Havera "Display" de Tela
5 -	cLogName	//Nome Alternativo do Log
6 -	cTitulo		//Titulo Alternativo do Log
7 -	cTamanho	//Tamanho Vertical do Relatorio de Log ("P","M","G")
8 -	cLandPort	//Orientacao do Relatorio ("P" Retrato ou "L" Paisagem )
9 -	aRet		//Array com a Mesma Estrutura do aReturn
10-	lAddOldLog	//Se deve Manter ( Adicionar ) no Novo Log o Log Anterior
*/


MsAguarde( { ||fMakeLog( aLog ,aLogTitle , , .T. , FunName() , cTitulo , cTamanho , "P" , aReturn, .F. )},STR0029) // "Generando Log de errores..."

Return 





