#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPER012COL.CH"    

/*                                                                      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcion    ³GPER012COL³Autor  ³ Laura Medina         ³ Fecha ³06/08/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³ Reporte "parametrizado" de conceptos de nomina a Archivo   ³±± 
±±³           ³ Excel.                                                     ³±± 
±±³           ³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxis   ³ GPER012COL()                                               ³±±
±±³           ³                                                            ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ACTUALIZACIONES SUFRIDAS DESDE LA CONSTRUCCION INICIAL         ³±±                
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Fecha  ³ BOPS ³  Motivo de alteracion                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Hdez.  ³13/01/16³PCREQ-³Se paso a la v12 a partir del fuente de v11³±±
±±³            ³        ³7944  ³con la fecha 29/05/15                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GPER012COL()
Local aArea 	    := GetArea() 
Local oReport
Local cPerg		:= "GPER012COL"
Local aAdvSize   	:= {} 
Local aObjSize	    := {} 
Local aInfoAdvSize:= {}
Local aObjCoords  := {}
Local aButtons	    := {}
Local lVal 		:= .F.	
Local cMsg1     	:= STR0002 //"Rutina que permite generar un reporte de conceptos a un archivo Excel, dependiendo "
Local cMsg2     	:= STR0003 //"de los parámetros seleccionados. El archivo se guarda con el nombre de Conceptos en el "
Local cMsg3     	:= STR0004 //"spool. "
Local nOpcA         := 0


Private cLisSuc	:= "" //Lista de Sucursales
Private cLisMat	:= "" //Lista de matricula
Private cLisCT    := "" //Lista de Centros de Trabajo
Private cLisCC	    := "" //Lista de Centros de costos
Private cLisPro	:= "" //Lista de Procesos
Private cLisPrc	:= "" //Lista de Procedimientos
Private cPeriodo:= "" //Periodo
Private cNoPago   := "" //No. Pago
Private cLisSit	:= "" //Lista de situaciones   
Private cConcep	:= "" //Todos los conceptos? 1=Si;2=No
Private cCampos	:= "" //Campo que se imprimen? V=Valor;H=Horas;A=Ambos
Private cLisCon	:= "" //Lista de Conceptos 
Private aConceptos:= {} //Arreglo con los conceptos
Private oDlg
Private cTitulo := STR0001 //"Reporte de Conceptos de Nómina"
Private oBoton1,oBoton2,oBoton3
Private oProc, oNom, oRuta, cRuta   

//Pergunte(cPerg,.F.)
	
FormBatch(cTitulo,{OemToAnsi(cMsg1),OemToAnsi(cMsg2),OemToAnsi(cMsg3)},;
	{ { 5,.T.,{|o| Pergunte(cPerg,.T.) }},;
	{ 1,.T.,{|o| nOpcA := 1,o:oWnd:End()}},;
	{ 2,.T.,{|o| nOpca := 2,o:oWnd:End()}}})
    
  
If ( nOpcA==1 )
	IF TodoOK(cPerg)
	  Processa({||genReport()})
				
	Endif
EndIf


RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcion    ³ GenReport  ³ Autor ³ Laura Medina        ³ Fecha³07/08/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³ Funcion que genera el reporte de conceptos.                ³±± 
±±³           ³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ GPER012COL()                                               ³±±
±±³           ³                                                            ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GenReport()
Local cQuery     := ""  
Local cAliasTmp  := CriaTrab(Nil,.F.)  
Local cSRAName   := RetSqlName("SRA")
Local cSRCName   := RetSqlName("SRC")
Local cSRDName   := RetSqlName("SRD")   
Local oExcel     := FWMSEXCEL():New()  
Local cFile      := Substr(GetClientDir(),1,2)+__RelDir    //Grabar en la ruta configurada en el spool del usuario
Local nloop      := 0  
Local nloop1     := 0 
Local nTamCon    := 0  
Local nConcepto  := 0 
Local aRegistros :={} 
	Local cTitulo    := ""

If !ExistDir(cFile) 
			
			Aviso(STR0018,STR0021+GetClientDir(),{STR0019}) //#"Atencion" ##"No se encontro la carpeta SPOOL en el servidor, el archivo se creara en la ruta : " ##"OK"
	cFile:= GetClientDir()+STR0015+".xls"  //Grabar en la ruta del smartclient (cuando el path no exista)   
Else                                                 
	cFile +=STR0015+".xls" //+".xlsx"
Endif
                                                                                             
/*FWMsExcel():SetTitleBold(.T.) //Titulo en negritas  
FWMsExcel():SetBgColorHeader("#000000") //Color de encabezados 
FWMsExcel():SetTitleFrColor("#000000")  //Color del titulo   */
//oExcel:CBGCOLORHEADER:= "#000000"     //Relleno       
//oExcel:CBGCOLORTITLE:=  "#000000"     //Relleno
oExcel:CFRCOLORHEADER := "#000000"     
oExcel:CFRCOLORTITLE  := "#000000"
oExcel:CBGCOLORHEADER := "#FFFFFF"         
oExcel:CBGCOLORLINE   := "#FFFFFF" 
oExcel:CBGCOLOR2LINE  := "#FFFFFF"   
                                          
  
cQuery := "SELECT RA_FILIAL, RA_MAT, RA_CC, RA_NOME, RA_KEYLOC, RA_RG, RC_PD, SUM(RC_HORAS) RC_HORAS, SUM(RC_VALOR) RC_VALOR "
cQuery += " FROM " + cSRAName + " SRA, " + cSRCName + " SRC"
cQuery += " WHERE RA_FILIAL = RC_FILIAL "
cQuery += " AND RA_MAT = RC_MAT "
cQuery += " AND  SRA.D_E_L_E_T_ <> '*' "    
cQuery += " AND  SRC.D_E_L_E_T_ <> '*' "  
If  !Empty(cLisSuc)  //Sucursales
	cQuery += "   AND " +cLisSuc 
Endif                
If  !Empty(cLisMat)  //Matriculas 
	cQuery += "   AND " +cLisMat     
Endif       
If  !Empty(cLisCT)  //Centros de Trabajo  
	cQuery += "   AND " +cLisCT     
Endif
If  !Empty(cLisCC) //Centros de Costo  
	cQuery += "   AND " +cLisCC         
Endif
If  !Empty(cLisSit) //Situacion 
	cQuery += "   AND RA_SITFOLH IN ("+cLisSit+")"  
Endif           
If  !Empty(cLisPro) //Procesos  
	cQuery += "   AND RA_PROCES IN ("+cLisPro+")"         
Endif
cQuery += "   AND RC_PERIODO = '"+ cPeriodo+"'"  //Periodo
If !Empty(cNoPago)  //No. de Pago   
	cQuery += "   AND RC_SEMANA  = '"+ cNoPago+"'"   
Endif
//Se agregan los filtros para que solo se tomen conceptos con
//valores <> de Cero, dependiendo del parametros mv_par11
//esto solo aplica para chile
if  cPaisLoc == "CHI"
	If  cCampos == 1    //1=Horas;2=Valor;3=Ambos
		cQuery += " AND RC_HORAS <> 0 "
	Elseif cCampos == 2
		cQuery += " AND RC_VALOR <> 0 "
	Elseif cCampos == 3
	 	cQuery += " AND ( RC_HORAS <> 0 OR  RC_VALOR <> 0 ) "
	Endif
endif
If  cConcep==2     //Imprime conceptos? 1.Si; 2.No 
	cQuery += "   AND " +cLisCon 
Endif
cQuery += " GROUP BY RA_FILIAL,RA_MAT,RA_CC,RA_NOME,RA_KEYLOC,RA_RG,RC_PD "
cQuery += " UNION " 
cQuery += " SELECT RA_FILIAL, RA_MAT, RA_CC, RA_NOME, RA_KEYLOC, RA_RG, RD_PD RC_PD, SUM(RD_HORAS) RC_HORAS, SUM(RD_VALOR) RC_VALOR "
cQuery += " FROM " + cSRAName + " SRA, " + cSRDName + " SRD"
cQuery += " WHERE RA_FILIAL = RD_FILIAL "
cQuery += " AND RA_MAT = RD_MAT "
cQuery += " AND  SRA.D_E_L_E_T_ <> '*' "    
cQuery += " AND  SRD.D_E_L_E_T_ <> '*' "  
If  !Empty(cLisSuc)  //Sucursales
	cQuery += "   AND " +cLisSuc 
Endif                
If  !Empty(cLisMat)  //Matriculas 
	cQuery += "   AND " +cLisMat     
Endif       
If  !Empty(cLisCT)  //Centros de Trabajo  
	cQuery += "   AND " +cLisCT     
Endif
If  !Empty(cLisCC) //Centros de Costo  
	cQuery += "   AND " +cLisCC         
Endif
If  !Empty(cLisSit) //Situacion 
	cQuery += "   AND RA_SITFOLH IN ("+cLisSit+")"  
Endif           
If  !Empty(cLisPro) //Procesos  
	cQuery += "   AND RA_PROCES IN ("+cLisPro+")"         
Endif
cQuery += "   AND RD_PERIODO = '"+ cPeriodo+"'"  //Periodo
If !Empty(cNoPago)  //No. de Pago   
	cQuery += "   AND RD_SEMANA  = '"+ cNoPago+"'"   
Endif
//Se agregan los filtros para que solo se tomen conceptos con
//valores <> de Cero, dependiendo del parametros mv_par11
//esto solo aplica para chile
if  cPaisLoc == "CHI"
	If  cCampos == 1    //1=Horas;2=Valor;3=Ambos
		cQuery += " AND RD_HORAS <> 0 "
	Elseif cCampos == 2
		cQuery += " AND RD_VALOR <> 0 "
	Elseif cCampos == 3
	 	cQuery  += " AND ( RD_HORAS <> 0 OR  RD_VALOR <> 0 ) "
	Endif
endif
If  cConcep==2     //Imprime conceptos? 1.Si; 2.No 
	cLisSRD := REPLACE(cLisCon,"RC_PD","RD_PD")  
	cQuery += "   AND "+cLisSRD
Endif
cQuery += " GROUP BY RA_FILIAL,RA_MAT,RA_CC,RA_NOME,RA_KEYLOC,RA_RG,RD_PD "      
cQuery += " ORDER BY RA_FILIAL,RA_MAT, RC_PD "

cQuery := ChangeQuery(cQuery)  
             
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliastmp,.T.,.T.) 
		//Se agregan los conceptos que estan siendo utilizados y tienen
		//valores <> de Cero esto solo aplica para chile
		if cPaisLoc == "CHI"
			While !(cAliastmp)->(Eof())
				IF aScan(aConceptos,{|x| x[1] = (cAliastmp)->RC_PD}) == 0
					aAdd(aConceptos,{(cAliastmp)->RC_PD})
				endif
					(cAliastmp)->(dbskip())
			Enddo
			(cAliastmp)->( dbgotop() )
		endif

nTamCon := Iif (cCampos==1 .Or. cCampos==2,len(aConceptos),len(aConceptos)*2)    //3-Imprimir ambos (horas y valor)
nBandera := 0

If  !(cAliastmp)->(Eof())   
	While !(cAliastmp)->(Eof())     
		If  nBandera<1 .Or. (aScan(aRegistros,{|aDetReg| aDetReg[1]=(cAliastmp)->RA_FILIAL .And. aDetReg[2]=(cAliastmp)->RA_MAT })==0 )
			//Inicializar el primero registro para el filtro  		
			aAdd(aRegistros,Array(nTamCon+6))   
			aRegistros[len(aRegistros),1]:=(cAliastmp)->RA_FILIAL
			aRegistros[len(aRegistros),2]:=(cAliastmp)->RA_MAT
			aRegistros[len(aRegistros),3]:=(cAliastmp)->RA_NOME
			aRegistros[len(aRegistros),4]:=(cAliastmp)->RA_RG
			aRegistros[len(aRegistros),5]:=(cAliastmp)->RA_CC
			aRegistros[len(aRegistros),6]:=(cAliastmp)->RA_KEYLOC 
			For nloop:=1 to nTamCon   
				aRegistros[len(aRegistros),nloop+6]:=0.00				
			Next 											
		Endif  
		
		For nloop:=1 to len (aRegistros)   
			If  (cAliastmp)->RA_FILIAL+(cAliastmp)->RA_MAT==aRegistros[nloop,1]+aRegistros[nloop,2] //Buscar la columna del concepto   
				nConcepto := Ascan(aConceptos,{|x| x[1]==(cAliastmp)->RC_PD} ) 
				//HORAS     
				If  nConcepto>0   //Solo actualiza si el concepto de SRC/SRD existe en SRV
					If  cCampos == 1    //1=Horas;2=Valor;3=Ambos				
						aRegistros[nloop,nConcepto+6]:= (cAliastmp)->RC_HORAS   
					Elseif cCampos == 2 
						aRegistros[nloop,nConcepto+6]:= (cAliastmp)->RC_VALOR
					Elseif cCampos == 3  
					 	aRegistros[nloop,((nConcepto*2)-1)+6]:= (cAliastmp)->RC_HORAS 
					 	aRegistros[nloop,(nConcepto*2)+6]    := (cAliastmp)->RC_VALOR
					Endif
				Endif
			Endif
		Next   
	nBandera++
	
	(cAliastmp)->(dbskip())
	Enddo        
	(cAliastmp)->( dbCloseArea()) 
                                                                                       
	If  !Empty(aRegistros)
 		oExcel:AddworkSheet(STR0006) // "Conceptos" 
	
		    	//Titulo de tabla
		    	if cPaisLoc == "CHI"
		    		cTitulo := OemToAnsi(STR0005) + OemToAnsi(STR0022) + cPeriodo + OemToAnsi(STR0023)+ cNoPago
		    	endif

		For nloop := 0 to len(aRegistros)
		    If  nloop==0     //Titulos
			    		//Titulo de tabla
		    			oExcel:AddTable (STR0006,STR0005) //"Conceptos","Reporte de Conceptos de Nómina"
		    			//Titulo de columnas
		    			//AddColumn(< cWorkSheet >, < cTable >, < cColumn >, < nAlign >, < nFormat >, < lTotal >)
					   	oExcel:AddColumn(STR0006,IIF (cPaisLoc == "CHI",cTitulo,STR0005),STR0007,1,1) //"Conceptos","Reporte de Conceptos de Nómina","Sucursal"
						oExcel:AddColumn(STR0006,IIF (cPaisLoc == "CHI",cTitulo,STR0005),STR0008,1,1) //"Matricula"
						oExcel:AddColumn(STR0006,IIF (cPaisLoc == "CHI",cTitulo,STR0005),STR0009,1,1) //"Nombre"
						oExcel:AddColumn(STR0006,IIF (cPaisLoc == "CHI",cTitulo,STR0005),STR0010,1,1) //"No. Id"
						oExcel:AddColumn(STR0006,IIF (cPaisLoc == "CHI",cTitulo,STR0005),STR0011,1,1) //"C. Costos"
						oExcel:AddColumn(STR0006,IIF (cPaisLoc == "CHI",cTitulo,STR0005),STR0012,1,1) //"C. Trabajo"
						For nloop1:=1 to len(aConceptos)
							If  cCampos == 1   //1=Horas;2=Valor;3=Ambos
								if cPaisLoc == "CHI" //PAra Chile imprime Ref + Cod Concepto + Desc Concepto
									oExcel:AddColumn(STR0006,cTitulo,STR0013 + " - "+ aConceptos[nloop1,1] + " " + Posicione("SRV", 1, XFILIAL("SRV")+aConceptos[nloop1,1], "RV_DESC"),1,2) //"Ref "
								else
									oExcel:AddColumn(STR0006,STR0005,STR0013+aConceptos[nloop1,1],1,2) //"Ref "
								endif
							Elseif cCampos == 2
								if cPaisLoc == "CHI"//PAra Chile imprime Valor + Cod Concepto + Desc Concepto
									oExcel:AddColumn(STR0006,cTitulo,STR0014 + " - "+ aConceptos[nloop1,1] + " " + Posicione("SRV", 1, XFILIAL("SRV")+aConceptos[nloop1,1], "RV_DESC"),1,2) //"Valor "
								else
									oExcel:AddColumn(STR0006,STR0005,STR0014+aConceptos[nloop1,1],1,2) //"Valor "
								endif
							Elseif cCampos == 3
								if cPaisLoc == "CHI"	//PAra Chile imprime Ref + Cod Concepto + Desc Concepto
													   	//PAra Chile imprime valor + Cod Concepto + Desc Concepto
									oExcel:AddColumn(STR0006,cTitulo,STR0013 + " - "+ aConceptos[nloop1,1] + " " + Posicione("SRV", 1, XFILIAL("SRV")+aConceptos[nloop1,1], "RV_DESC"),1,2) //"Ref "
									oExcel:AddColumn(STR0006,cTitulo,STR0014 + " - "+ aConceptos[nloop1,1] + " " + Posicione("SRV", 1, XFILIAL("SRV")+aConceptos[nloop1,1], "RV_DESC"),1,2) //"Valor "
								else
									oExcel:AddColumn(STR0006,STR0005,STR0013+aConceptos[nloop1,1],1,2) //"Ref "
									oExcel:AddColumn(STR0006,STR0005,STR0014+aConceptos[nloop1,1],1,2) //"Valor "
								endif
							Endif
	
						Next                                                                  
			Else           
					    oExcel:AddRow(STR0006,IIF (cPaisLoc == "CHI",cTitulo,STR0005),aRegistros[nloop])
	    	Endif
		Next
		oExcel:Activate()
		oExcel:GetXMLFile(cFile)
		If File(cFile) 
			Aviso(STR0018,STR0016+cFile,{STR0019})   //"Atención","Archivo generado con éxito en la ruta: ","OK"
		Else
			Aviso(STR0018,STR0017,{STR0019})   //"Atención","No se creo el archivo, verifique los parámetros!!","OK"
		Endif
	Endif    
Else  
		Aviso(STR0018,STR0020,{STR0019}) //"No se encontraron registros con los parámetros seleccionados."
Endif


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcion    ³ TodoOK     ³ Autor ³ Laura Medina        ³ Fecha³07/08/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³ Funcion que valida las preguntas.                          ³±± 
±±³           ³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ GPER012COL()                                               ³±±
±±³           ³                                                            ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function TodoOK(cPerg)

Pergunte(cPerg,.F.)

cLisPro	:= Alltrim(MV_PAR05) //Lista de Procesos
cLisPrc	:= Alltrim(MV_PAR06) //Lista de Procedimientos 

makesqlExpr(cPerg)

cLisSuc	:= MV_PAR01 //Lista de Sucursales
cLisMat	:= MV_PAR02 //Lista de matricula
cLisCT  := MV_PAR03 //Lista de Centros de Trabajo
cLisCC	:= MV_PAR04 //Lista de Centros de costos
cPeriodo:= MV_PAR07 //Periodo
cNoPago := MV_PAR08 //No. Pago
cLisSit	:= MV_PAR09 //Lista de situaciones   
cConcep	:= MV_PAR10 //Todos los conceptos? 1=Si;2=No
cCampos	:= MV_PAR11 //Campo que se imprimen? V=Valor;H=Horas;A=Ambos      
cLisCon	:= MV_PAR12 //Lista de Conceptos    

	//Cuando se trata de Chile genera el archivo con los conceptos de la
	//tabla SRC y SRD, y para otros paises hace el archivo con todos los
	//conceptos de la tabla SRV.
if cPaisLoc <> "CHI"
	AgregaCon()  //Función para agregar los conceptos
EndIf

cLisPro	:= Iif(!Empty(cLisPro),ConvQry(cLisPro,"RC_PROCES"),cLisPro)   //Procesos
cLisSit	:= ConvQry(cLisSit,"RA_SITFOLH")//Lista de situaciones 


Return (.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ConvQry   ºAutor  ³Microsiga           º Data ³  27/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descri‡„o ³Convierte a expreción sql un campo informado con un listbox ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³   ConvQry(cExp,cExp1)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³    cExp: Cadena de caracteres que retorna el litbox        ³±±
±±³          ³    cExp1: Campo del diccionario de datos                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³  GPER920                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ConvQry(cLista,cCampo)

Local cTxt    := ''
Local nTamReg := TamSX3(cCampo)[1]
Local nCont   := 0
/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Genera texto para usar  para usar despues en Query             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/                 

For nCont := 1 To Len( cLista ) Step nTamReg
    cTxt += "'" + SubStr( cLista , nCont , nTamReg ) + "',"
Next       

cTxt := Substr(cTxt,1, Len(cTxt)-1)                                   

Return ( cTxt )      



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcion    ³ AgregaCon  ³ Autor ³ Laura Medina        ³ Fecha³12/08/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³ Funcion que agrega los conceptos a un arreglo para presen- ³±± 
±±³           ³ tarlos en el archivo de excel.                             ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ GPER012COL()                                               ³±±
±±³           ³                                                            ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AgregaCon()   
Local cQuery     := ""  
Local cAliasTmp  := CriaTrab(Nil,.F.)  
Local cSRVName   := RetSqlName("SRV")  
Local aCpyCon    := {}   
Local cFilSRV    := ""

cQuery := " SELECT RV_COD, RV_DESC  "
cQuery += "        FROM " + cSRVName + " SRV "   
cQuery += " WHERE RV_FILIAL = '"+ XFILIAL("SRV")+"'"   
If  cConcep!=1   //Solo  unos conceptos   
	cFilSRV:= REPLACE(cLisCon,"RC_PD","RV_COD")        
	cQuery += " AND "+cFilSRV
Endif 
cQuery += " AND SRV.D_E_L_E_T_ <> '*' " 
cQuery += " ORDER BY RV_COD "
	
cQuery := ChangeQuery(cQuery)  
	             
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliastmp,.T.,.T.) 
	
	While !(cAliastmp)->(Eof())  
			       aAdd(aCpyCon,{(cAliastmp)->RV_COD, (cAliastmp)->RV_DESC})
	(cAliastmp)->(dbskip())
	Enddo        
	(cAliastmp)->( dbCloseArea()) 
	

If !Empty(aCpyCon)    
	aConceptos:= aCpyCon
Endif

Return

                                        

