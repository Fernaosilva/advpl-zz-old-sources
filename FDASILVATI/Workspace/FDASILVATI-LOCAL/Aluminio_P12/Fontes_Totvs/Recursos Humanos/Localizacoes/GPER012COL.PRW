#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPER012COL.CH"

/*/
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
±±³Jonathan Glz³15/05/15³TSIZ87³Modificaciones para Chile                  ³±±
±±³            ³        ³      ³1.- Se realiza la modificacion en funcion  ³±±
±±³            ³        ³      ³TodoOk() para Chile no llama la funcion    ³±±
±±³            ³        ³      ³AgregaCon() y en la funcion  GenReport().  ³±±
±±³            ³        ³      ³2.- Se agregan al query los filtros para   ³±±
±±³            ³        ³      ³tomar  valores de Hora <> 0 o Valor <> 0   ³±±
±±³            ³        ³      ³segun el parametros MV_PAR11.              ³±±
±±³            ³        ³      ³3.- Se modifica la manera de general las   ³±±
±±³            ³        ³      ³columnas del Excel se generan con Ref o    ³±±
±±³            ³        ³      ³Valor + Clave Concepto + Desc. Concepto.   ³±±
±±³            ³        ³      ³4.- Se agrega codigo del periodo y num pago³±±
±±³            ³        ³      ³al titulo de la informe de excel.          ³±±
±±³Alf. Medrano³01/08/16³TSIZ87³Se agrega las func ReOrdena(),BuscaCve() y ³±±
±±³            ³        ³      ³fCampSRA() para mostrar la consulta de los ³±±
±±³            ³        ³      ³campos de la SRA en pregunta MV_PAR14      ³±±
±±³            ³        ³      ³En Fun. AgregaCon() se agrega consulta para³±±
±±³            ³        ³      ³obtener conceptos de SRM. se agrega Func.  ³±±
±±³            ³        ³      ³ConvQry() obtiene Val. separados por comas.³±±
±±³            ³        ³      ³se agrega Func. fDesCam() para obtener Titu³±±
±±³            ³        ³      ³lo de Campos SRA. en la func TodoOK() se   ³±±
±±³            ³        ³      ³agrega las preguntas MV_PAR13 y MV_PAR14 y ³±±
±±³            ³        ³      ³llamada a la función Gpr012Cmp() que valida³±±
±±³            ³        ³      ³existencia de campos en SRA. En func.      ³±±
±±³            ³        ³      ³GenReport() ordenan conceptos por tipo y se³±±
±±³            ³        ³      ³muestra el encabezado y detalle de         ³±±
±±³            ³        ³      ³percepciones y deducciones y el valor neto ³±±
±±³            ³        ³      ³muestar los datos seleccionados de la SRA. ³±±
±±³            ³        ³      ³se agrega AjustaSXB() crea consulta CPSRA  ³±±
±±³            ³        ³      ³se agrega AjustaSx1()crea MV_PAR13 MV_PAR14³±±
±±³Alf. Medrano³24/08/16³TSIZ87³En func. GenReport para filtra el proceso  ³±±
±±³            ³        ³      ³se toman los campos RC_PROCES y RD_PROCES  ³±±
±±³Alf. Medrano³27/09/16³TVQXNJ³Se unifica Fuente. Se quita distinción de  ³±±
±±³            ³        ³      ³paises                                     ³±±
±±³Alf. Medrano³04/10/16³TVQXNJ³se agrega el grupo de preguntas GPER012COL ³±±
±±³            ³        ³      ³completo y sus helps en Func AjustaSx1()   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GPER012COL()
	Local aArea			:= GetArea()
	Local oReport
	Local cPerg			:= "GPER012COL"
	Local aAdvSize   	:= {}
	Local aObjSize    	:= {}
	Local aInfoAdvSize	:= {}
	Local aObjCoords		:= {}
	Local aButtons	   	:= {}
	Local lVal 			:= .F.
	Local cMsg1     		:= STR0002 //"Rutina que permite generar un reporte de conceptos a un archivo Excel, dependiendo "
	Local cMsg2     		:= STR0003 //"de los parámetros seleccionados. El archivo se guarda con el nombre de Conceptos en el "
	Local cMsg3     		:= STR0004 //"spool. "
	Local nOpcA        	:= 0
	
	Private aCmpSRA 		:= {}
	Private __cCmpSRa 	:= ""
	Private cLisSuc		:= "" //Lista de Sucursales
	Private cLisMat		:= "" //Lista de matricula
	Private cLisCT    	:= "" //Lista de Centros de Trabajo
	Private cLisCC	   := "" //Lista de Centros de costos
	Private cLisPro		:= "" //Lista de Procesos
	Private cLisPrc		:= "" //Lista de Procedimientos
	Private cPeriodo		:= "" //Periodo
	Private cNoPago   	:= "" //No. Pago
	Private cLisSit		:= "" //Lista de situaciones
	Private cConcep		:= "" //Todos los conceptos? 1=Si;2=No
	Private cCampos		:= "" //Campo que se imprimen? V=Valor;H=Horas;A=Ambos
	Private cLisCon		:= "" //Lista de Conceptos
	Private cLisCo2		:= "" //Lista de Conceptos
	Private cLisCam		:= "" //Lista de Campos SRA
	Private aConceptos	:= {} //Arreglo con los conceptos
	Private oDlg
	Private cTitulo := STR0001 //"Reporte de Conceptos de Nómina"
	Private oBoton1,oBoton2,oBoton3
	Private oProc, oNom, oRuta, cRuta
	

	dbselectarea("SRA")

	AjustaSx1()
	AjustaSXB()

		FormBatch(cTitulo,{OemToAnsi(cMsg1),OemToAnsi(cMsg2),OemToAnsi(cMsg3)},;
			{ { 5,.T.,{|o| Pergunte(cPerg,.T.) }},;
			{ 1,.T.,{|o| nOpcA := 1,o:oWnd:End()}},;
			{ 2,.T.,{|o| nOpca := 2,o:oWnd:End()}}})


		If ( nOpcA==1 )
			IF TodoOK(cPerg)
			  Processa({||genReport()})
			Else
				RestArea(aArea)
				GPER012COL()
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
	Local aArea		:= GetArea()
	Local cAliasTmp 	:= CriaTrab(Nil,.F.)
	Local cSRAName  	:= RetSqlName("SRA")
	Local cSRCName  	:= RetSqlName("SRC")
	Local cSRDName  	:= RetSqlName("SRD")
	Local cSRVName 	:= RetSqlName("SRV")
	Local oExcel    	:= FWMSEXCEL():New()
	Local cFile     	:= __RelDir  //Grabar en la ruta configurada en el spool
	Local nloop     	:= 0
	Local nloop1    	:= 0
	Local nTamCon   	:= 0
	Local nConcepto 	:= 0
	Local nPosTP		:= 0
	Local nPosTD		:= 0
	Local nPosN		:= 0
	local nTotM		:= 0
	Local nTCamp		:= 0
	Local nCon		:= 0
	Local nVPerc		:= 0
	Local nVDedu		:= 0
	Local nPosT		:= 0
	local nPosTpx		:= 0
	local nPosTdx		:= 0
	local nPosnx		:= 0
	Local nPosV		:= 0
	Local aRegistros	:= {}
	Local cTitulo		:= ""
	Local cTipP		:= ""
	Local cTipD		:= ""
	Local cCmpQ		:= ""
	Local cQuery   	:= ""

	
		If !ExistDir(cFile)
			//#"Atencion" ##"No se encontro la carpeta SPOOL en el servidor, el archivo se creara en la ruta : " ##"OK"
			Aviso(STR0018,STR0021+GetClientDir(),{STR0019})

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

		cQuery := "SELECT RC_FILIAL, RA_FILIAL, RA_MAT, RA_CC, RA_NOME, RA_KEYLOC, RA_RG, RC_PD, RV_TIPOCOD, SUM(RC_HORAS) RC_HORAS, SUM(RC_VALOR) RC_VALOR "
		cQuery += " FROM " + cSRAName + " SRA, " + cSRCName + " SRC, " + cSRVName + " SRV "
		cQuery += " WHERE RA_FILIAL = RC_FILIAL "
		cQuery += " AND RA_MAT = RC_MAT AND RC_PD=RV_COD AND SRV.D_E_L_E_T_<>'*' "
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
				cQuery += "   AND RC_PROCES IN ("+cLisPro+")"
		Endif
		cQuery += "   AND RC_PERIODO = '"+ cPeriodo+"'"  //Periodo
		If !Empty(cNoPago)  //No. de Pago
			cQuery += "   AND RC_SEMANA  = '"+ cNoPago+"'"
		Endif

		If  cCampos == 1    //1=Horas;2=Valor;3=Ambos
			cQuery += " AND RC_HORAS <> 0 "
		Elseif cCampos == 2
			cQuery += " AND RC_VALOR <> 0 "
		Elseif cCampos == 3
			cQuery += " AND ( RC_HORAS <> 0 OR  RC_VALOR <> 0 ) "
		Endif

		If  cConcep==2 .And. !Empty(cLisCon)     //Imprime conceptos? 1.Si; 2.No
			cQuery += "   AND " +cLisCon
		Endif
		cQuery += " GROUP BY RC_FILIAL, RA_FILIAL,RA_MAT,RA_CC,RA_NOME,RA_KEYLOC,RA_RG,RC_PD,RV_TIPOCOD "
		cQuery += " UNION "
		cQuery += " SELECT RD_FILIAL, RA_FILIAL, RA_MAT, RA_CC, RA_NOME, RA_KEYLOC, RA_RG, RD_PD RC_PD, RV_TIPOCOD, SUM(RD_HORAS) RC_HORAS, SUM(RD_VALOR) RC_VALOR "
		cQuery += " FROM " + cSRAName + " SRA, " + cSRDName + " SRD, " + cSRVName + " SRV "
		cQuery += " WHERE RA_FILIAL = RD_FILIAL "
		cQuery += " AND RA_MAT = RD_MAT AND RD_PD=RV_COD AND SRV.D_E_L_E_T_<>'*' "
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
				cQuery += "   AND RD_PROCES IN ("+cLisPro+")"
		Endif
		cQuery += "   AND RD_PERIODO = '"+ cPeriodo+"'"  //Periodo
		If !Empty(cNoPago)  //No. de Pago
			cQuery += "   AND RD_SEMANA  = '"+ cNoPago+"'"
		Endif
		If  cCampos == 1    //1=Horas;2=Valor;3=Ambos
			cQuery += " AND RD_HORAS <> 0 "
		Elseif cCampos == 2
			cQuery += " AND RD_VALOR <> 0 "
		Elseif cCampos == 3
			 cQuery  += " AND ( RD_HORAS <> 0 OR  RD_VALOR <> 0 ) "
		Endif
		If  cConcep==2 .And. !Empty(cLisCon)       //Imprime conceptos? 1.Si; 2.No
			cLisSRD := REPLACE(cLisCon,"RC_PD","RD_PD")
			cQuery += "   AND "+cLisSRD
		Endif
		cQuery += " GROUP BY RD_FILIAL, RA_FILIAL,RA_MAT,RA_CC,RA_NOME,RA_KEYLOC,RA_RG,RD_PD,RV_TIPOCOD "
		cQuery += " ORDER BY RA_FILIAL,RA_MAT,RV_TIPOCOD, RC_PD "

		cQuery := ChangeQuery(cQuery)

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliastmp,.T.,.T.)

		
		nTamCon := Iif (cCampos==1 .Or. cCampos==2,len(aConceptos),len(aConceptos)*2)    //3-Imprimir ambos (horas y valor)
		nBandera := 0

			nTCamp  := len(aCmpSRA) + 6
			nPosTP	:= Ascan(aConceptos,{|x| x[3]=='TP'} ) // posicion de Total Percepcion 
			nPosTD	:= Ascan(aConceptos,{|x| x[3]=='TD'} ) // posicion de Total Deduccion
			nPosN	:= Ascan(aConceptos,{|x| x[3]=='N'} ) // posicion del Neto
			
			nPosTpx:= nPosTP  
			nPosTdx:= nPosTD
			nPosnx	:= nPosN
			
			If cCampos == 3
				nPosTP:= (nPosTP * 2 ) - 1
				If nPosTP>0 
					nPosTD:= (nPosTD * 2) - 2
				Else
					nPosTD:= (nPosTD * 2) - 1
				EndIf

				If nPosTD >0 .and. nPosTP >0
					nPosN:= (nPosN * 2) - 3
				ElseIf (nPosTD <0 .and. nPosTP >0) .OR. (nPosTD >0 .and. nPosTP <0)  
					nPosN:= (nPosN * 2) - 2
				EndIf
				
				IIF(nPosTP> 0, nTotM++, )
				IIF(nPosTD> 0, nTotM++, )
				IIF(nPosN	> 0, nTotM++, )
				nTamCon:= nTamCon - nTotM
			EndIf
		

		If  !(cAliastmp)->(Eof())
			While !(cAliastmp)->(Eof())
				If  nBandera<1 .Or. (aScan(aRegistros,{|aDetReg| aDetReg[1]=(cAliastmp)->RA_FILIAL .And. aDetReg[2]=(cAliastmp)->RA_MAT })==0 )
					
					//Inicializar el primero registro para el filtro
					aAdd(aRegistros,Array(nTamCon+nTCamp))
					aRegistros[len(aRegistros),1]:=(cAliastmp)->RA_FILIAL
					aRegistros[len(aRegistros),2]:=(cAliastmp)->RA_MAT
					aRegistros[len(aRegistros),3]:=(cAliastmp)->RA_NOME
					aRegistros[len(aRegistros),4]:=(cAliastmp)->RA_RG
					aRegistros[len(aRegistros),5]:=(cAliastmp)->RA_CC
					aRegistros[len(aRegistros),6]:=(cAliastmp)->RA_KEYLOC
					
						If len(aCmpSRA)>0
							//agrega Campos de SRA
							For nCon := 1 to len(aCmpSRA)	
								aRegistros[len(aRegistros),6 + nCon ] := Posicione("SRA", 1, XFILIAL("SRA")+(cAliastmp)->RA_MAT, aCmpSRA[nCon])
							Next
						EndIf
				
					For nloop:=1 to nTamCon
						aRegistros[len(aRegistros),nloop+nTCamp] := 0.00
					Next

				Endif
			
				For nloop := 1 to len (aRegistros)
					If  (cAliastmp)->RA_FILIAL+(cAliastmp)->RA_MAT==aRegistros[nloop,1]+aRegistros[nloop,2] //Buscar la columna del concepto
						nConcepto:= Ascan(aConceptos,{|x| x[1]==(cAliastmp)->RC_PD} )   
						//HORAS
						If  nConcepto>0   //Solo actualiza si el concepto de SRC/SRD existe en SRV
						
							If  cCampos == 1    //1=Horas;2=Valor;3=Ambos
								aRegistros[nloop,nConcepto+nTCamp]:= (cAliastmp)->RC_HORAS
							Elseif cCampos == 2
								aRegistros[nloop,nConcepto+nTCamp]:= (cAliastmp)->RC_VALOR
							Elseif cCampos == 3

								If nConcepto < nPosTpx 
									nPosT := 1
									nPosV := 0 
								EndIf 
								If nConcepto > nPosTpx .And. nConcepto < nPosTdx 
									 nPosT := 2
									 nPosV := 1
								EndIf
								If nConcepto > nPosTdx .And. nConcepto < nPosnx
									nPosT := 3
									nPosV := 2
								EndIf
								If nConcepto > nPosnx 
									nPosT := 4
									nPosV := 3
								EndIf
									
							 	aRegistros[nloop,((nConcepto*2)- nPosT ) + nTCamp ]:= (cAliastmp)->RC_HORAS
							 	aRegistros[nloop,((nConcepto*2) - nPosV) + nTCamp ]    := (cAliastmp)->RC_VALOR
							 	
							Endif
							
								If nPosTP > 0 .And. aConceptos[nConcepto,3] == '1'
									aRegistros[nloop,nPosTP+nTCamp]:= aRegistros[nloop,nPosTP+nTCamp] +(cAliastmp)->RC_VALOR
								EndIf
								
								If nPosTD > 0 .And. aConceptos[nConcepto,3] == '2'
									aRegistros[nloop,nPosTD+nTCamp]:= aRegistros[nloop,nPosTD+nTCamp] +(cAliastmp)->RC_VALOR
								EndIf
								
								If nPosN > 0
									IIf(nPosTP > 0,nVPerc:=aRegistros[nloop,nPosTP+nTCamp] , nVPerc:=0 )
									IIf(nPosTD > 0,nVDedu:=aRegistros[nloop,nPosTD+nTCamp] , nVDedu:=0 )
									aRegistros[nloop,nPosN+nTCamp]:= nVPerc - nVDedu
								EndIf
						Endif
					Endif
				Next
				
			nBandera++

			(cAliastmp)->(dbskip())
			Enddo
			(cAliastmp)->( dbCloseArea())

			If  !Empty(aRegistros)
		 		oExcel:AddworkSheet(STR0006) // "Conceptos"

		    	nPosTP	:= Ascan(aConceptos,{|x| x[3]=='TP'} ) // posicion de Total Percepcion 
				nPosTD	:= Ascan(aConceptos,{|x| x[3]=='TD'} ) // posicion de Total Deduccion
				nPosN	:= Ascan(aConceptos,{|x| x[3]=='N'} ) // posicion del Neto
				
				For nloop := 0 to len(aRegistros)

				    If  nloop==0     //Titulos
				    	//Titulo de tabla
				    	oExcel:AddTable (STR0006,STR0005) //"Reporte de Conceptos de Nómina"

				    	//Titulo de columnas
				    	//AddColumn(< cWorkSheet >, < cTable >, < cColumn >, < nAlign >, < nFormat >, < lTotal >)
					   	oExcel:AddColumn(STR0006,STR0005,fDesCam('RC_FILIAL'),1,1) //"Conceptos","Reporte de Conceptos de Nómina","Sucursal"
						oExcel:AddColumn(STR0006,STR0005,fDesCam('RC_MAT'),1,1) //"Matricula"
						oExcel:AddColumn(STR0006,STR0005,fDesCam('RA_NOME'),1,1) //"Nombre"
						oExcel:AddColumn(STR0006,STR0005,fDesCam('RA_RG'),1,1) //"No. Id"
						oExcel:AddColumn(STR0006,STR0005,fDesCam('RC_CC'),1,1) //"C. Costos"
						oExcel:AddColumn(STR0006,STR0005,fDesCam('RA_KEYLOC'),1,1) //"C. Trabajo"
						
							If len(aCmpSRA)>0
								//agrega Campos de SRA
								For nCon := 1 to len(aCmpSRA)	
									oExcel:AddColumn(STR0006,STR0005,fDesCam(aCmpSRA[nCon]),1,1) 
								Next
							EndIf
						
						For nloop1:=1 to len(aConceptos)
							
							If  cCampos == 1   //1=Horas;2=Valor;3=Ambos
								IIf(nloop1 == nPosTP .OR.  nloop1 == nPosTD .OR. nloop1 == nPosN,cTipU:= aConceptos[nloop1,2] , cTipU:= STR0024 + " " +aConceptos[nloop1,1] + "-" +aConceptos[nloop1,2] )
								oExcel:AddColumn(STR0006,STR0005, cTipU ,1,2) //"U + Cod Concepto + Desc Concepto
							Elseif cCampos == 2
								IIf(nloop1 == nPosTP .OR.  nloop1 == nPosTD .OR. nloop1 == nPosN,cTipV:=aConceptos[nloop1,2] , cTipV:= STR0025 + " " +aConceptos[nloop1,1] + "-" + aConceptos[nloop1,2] )
								oExcel:AddColumn(STR0006,STR0005, cTipV ,1,2) //"V + Cod Concepto + Desc Concepto
							Elseif cCampos == 3
								If nloop1 == nPosTP  .OR.  nloop1 == nPosTD .OR. nloop1 == nPosN 
									cTipU:=  aConceptos[nloop1,2]
									oExcel:AddColumn(STR0006,STR0005,cTipU ,1,2) //"Ref "
								Else
									cTipU:= STR0024 + " "+ aConceptos[nloop1,1] + "-" + aConceptos[nloop1,2]
									cTipV:= STR0025 + " "+ aConceptos[nloop1,1] + "-" + aConceptos[nloop1,2]
									oExcel:AddColumn(STR0006,STR0005,cTipU ,1,2)
									oExcel:AddColumn(STR0006,STR0005,cTipv ,1,2)
								EndIf
							Endif
						Next
						
					Else
					    oExcel:AddRow(STR0006,STR0005,aRegistros[nloop])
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
	RestArea(aArea)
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
	cLisCam	:= MV_PAR14 //Lista Campos SRA

	makesqlExpr(cPerg)
	cLisPrc	:= Alltrim(MV_PAR06) //Lista de Procedimientos
	cLisSuc	:= MV_PAR01 //Lista de Sucursales
	cLisMat	:= MV_PAR02 //Lista de matricula
	cLisCT  	:= MV_PAR03 //Lista de Centros de Trabajo
	cLisCC		:= MV_PAR04 //Lista de Centros de costos
	cPeriodo	:= MV_PAR07 //Periodo
	cNoPago 	:= MV_PAR08 //No. Pago
	cLisSit	:= MV_PAR09 //Lista de situaciones
	cConcep	:= MV_PAR10 //Todos los conceptos? 1=Si;2=No
	cCampos	:= MV_PAR11 //Campo que se imprimen? V=Valor;H=Horas;A=AmbosStrTran( cMvpar , "*", " ")
	cLisCon	:= MV_PAR12 //Lista de Conceptos
	cLisCo2	:= MV_PAR13 //Lista de Conceptos 2
	cLisPro	:= Iif(!Empty(cLisPro),ConvQry(cLisPro,"RC_PROCES"),cLisPro)   //Procesos
	cLisSit	:= ConvQry(cLisSit,"RA_SITFOLH")//Lista de situaciones
	
		If !Gpr012Cmp(cLisCam)
			Return (.F.)
		EndIf
	
	If  cConcep!=1  // seleccionar conceptos
		If !Empty(cLisCon)
			If !Empty(cLisCo2)
				npos	:=	AT("N", cLisCo2) + 2
				cLisCo2 := Substr(cLisCo2,npos, len(cLisCo2) - npos - 1  )
				clisCon := Substr(cLisCon,1, len(cLisCon) - 2) + "," + cLisCo2 + "))"
			EndIf
		EndIf
	EndIf
	
	If !Empty(cLisCam)
		
		npos	:=	AT("N", cLisCam) + 2
		cLisCam := Substr(cLisCam,npos, len(cLisCam) - npos - 1  )
		cLisCam := StrTran( cLisCam , "'", " ")
		
	EndIf
	
	AgregaCon()  //Función para agregar los conceptos


Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ConvQry    ³ Autor ³ Alfredo Medrano     ³ Data ³28/07/2016  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Convierte a expreción sql un campo separado por comas         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ConvQry(cExp,cExp1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp: Cadena de caracteres que retorna el litbox             ³±±
±±³          ³ cExp1: Campo del diccionario de datos                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³  TodoOK()                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ConvQry(cLista,cCampo)

	Local cTxt   := ''
	Local nTamReg	:= TamSX3(cCampo)[1]
	Local nCont  := 0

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
	Local cQuery    	:= ""
	Local cAliasTmp 	:= CriaTrab(Nil,.F.)
	Local cSRVName  	:= RetSqlName("SRV")
	Local aCpyCon   	:= {}
	Local aConcp	   	:= {}
	Local cFilSRV		:= ""
	Local cTotal		:= ""
	Local cTipoC		:= '0'
	Local nCon		:= 0
	Local nPosP		:= 0
	Local nPosD		:= 0
	Local nBan		:= 0


			//Selecciona los valores de la tabla SRM
			cQuery := " SELECT  DISTINCT  RM_VERBA, RV_DESC, RV_TIPOCOD "
			cQuery += " 	FROM " + RetSqlName("SRM") + " SRM INNER JOIN "
			cQuery += 		cSRVName + " SRV ON RM_VERBA = RV_COD "
         	cQuery += "	WHERE SRM.D_E_L_E_T_<>'*' AND SRV.D_E_L_E_T_<>'*'
         	cQuery += "	AND RV_FILIAL = '"+ XFILIAL("SRV")+"'"
         	cQuery += "	AND RM_FILIAL = '"+ XFILIAL("SRM")+"'"
			
			If  cConcep!=1 .and. !Empty(cLisCon)   //Solo  unos conceptos
				cFilSRV:= REPLACE(cLisCon,"RC_PD","RV_COD")
				cQuery += " AND "+cFilSRV
			Endif
			
			If  !Empty(cLisPro) //Procesos
				cQuery += "   AND RM_PROCES IN ("+cLisPro+")"
			Endif
			
			If  !Empty(cLisPrc) //Procedimiento
				cQuery += " AND " + REPLACE(cLisPrc,"RC_ROTEIR","RM_CALCULO")
			Endif
			
			cQuery += " ORDER BY RV_TIPOCOD, RM_VERBA "
			cQuery := ChangeQuery(cQuery)
	
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliastmp,.T.,.T.)
	
			While !(cAliastmp)->(Eof())		  
				
				aAdd(aCpyCon,{(cAliastmp)->RM_VERBA, (cAliastmp)->RV_DESC, (cAliastmp)->RV_TIPOCOD})
				(cAliastmp)->(dbskip())

			Enddo
			
			(cAliastmp)->( dbCloseArea())
			
			nPosP := aScan(aCpyCon,{|x| x[3] = '1'}) //verifica si hay Percepciones
			nPosD := aScan(aCpyCon,{|x| x[3] = '2'}) //verifica si hay Deducciones
			
			For nCon:= 1 to len(aCpyCon)
			
				If (aCpyCon[ncon,3] != cTipoC .and. VAL(cTipoC) > 0 .and. VAL(cTipoC) <= 2) .OR. ((cTipoC == '1' .OR. cTipoC == '2')  .AND. nCon == len(aCpyCon) ) 
					nBan++
					If (cTipoC == '1') 
						cTotal := OemToAnsi(STR0033) //"Total Percep."
						cTipoT	:= "TP"
					ELseIf (cTipoC == '2') 
						cTotal := OemToAnsi(STR0034) //"Total Deducc."
						cTipoT	:= "TD"
					EndIf
					aAdd(aConcp,{"", cTotal,cTipoT }) // agrega espacio para totales de Percepcion y Deduccion
					If (nPosP > 0 .and. nPosD <= 1 .and. cTipoC == '1') .OR. (nPosD > 0 .and. cTipoC == '2')
						aAdd(aConcp,{"", OemToAnsi(STR0035), 'N'})	// "Neto"   agrega espacio para totales de neto
					EndIf
					
				EndIf	
				AADD(aConcp,{aCpyCon[ncon,1], aCpyCon[ncon,2], aCpyCon[ncon,3]}  )
			
				cTipoC :=  aCpyCon[ncon,3]
			next	
			
			
			If !Empty(aConcp)
				aConceptos:= aConcp
			Endif
		
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fCampSRA   ³ Autor ³ Alfredo Medrano       ³ Data ³28/07/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Genera dialogo para consulta Campos de  SRA                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fCampSRA()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NA                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ __cCmpSRa = Campos seleccionados                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ X1_F3 de MV_PAR14 Preg. GPER012COL                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fCampSRA()
	
	Local aArea 		:= getArea()
	Local cFiltro		:= "" 
	Local cCamp		:= ""
	Local cDesc		:= ""
	Local cNomCam		:= ""	
	Local cCampSRA 	:= ""   
	Local oDlgRec		:= NIL
	Local oBoton		:= NIL
	Local oBusca		:= NIL
	Local aCabec		:= {}
	Local aRCampo 	:= {}
	Local aOrdenes	:= {1}
	Local lRet		:= .T.
	Local nPos		:= 0
	Local nPosLbx		:= 0
	Local nCont		:= 0
	Local i,j       := 0 
	Local nOrd		:= 1
	Local cBusca		:= Space(80)
	Local cClave		:= MV_PAR14
	
	Private cIndx  	:= ""
	Private bLinea 	:= {||}
	Private aIndx	:= {}
	Private aItems 	:= {}
	Private oLbx		:= Nil
	
	cClave := rtrim(cClave)
	__cCmpSRa := cClave

		CursorWait()
		//-- Campos por los que hara las busquedas
		aAdd(aIndx, OemToAnsi(STR0026))  
		aAdd(aIndx, OemToAnsi(STR0027))
		cCampSRA:= fTablesBox(2, "SRA")
		//Se obtienen los campos 
		aRCampo := STRTOKARR(ALLTRIM(cCampSRA), ';')
		If Len(aRCampo) > 0 
			For nCont := 1 to Len(aRCampo)
				cCamp:= SUBSTR(aRCampo[nCont],1, AT("=",aRCampo[nCont])-1)
				cDesc:= SUBSTR(aRCampo[nCont],AT("=",aRCampo[nCont]) + 1, Len(aRCampo[nCont]) )
				AADD(aItems,{cCamp,cDesc } )
			Next
		EndIf
		CursorArrow()
					
		//Si no existen Campos se envía mensaje en pantalla
		If Valtype(aItems) <> 'A'//Len(aItems) == 0
			Aviso(OemToAnsi(STR0030),OemToAnsi(STR0031),{OemToAnsi(STR0032)})//"Atencion" "No hay informaci¢n para consultar." 'Ok'
			lRet:= .F.
			Return lRet
		ElseIf	 Len(aItems) == 0	
			Aviso(OemToAnsi(STR0030),OemToAnsi(STR0031),{OemToAnsi(STR0032)})//"Atencion" "No hay informaci¢n para consultar." 'Ok'
			lRet:= .F.
			RestArea(aArea)	
			Return lRet
		Endif
		
		bLinea := {|| {	aItems[oLbx1:nAt,1],;
							aItems[oLbx1:nAt,2]}}
		
		//-- Posicion en el arreglo donde esta la actual clave de producto
		If !Empty(cClave) 
			nPos := aScan(aItems,{|x| x[1] = cClave}) //posiciona en el producto contenid en el campo ReadVar
		EndIf
		
		//-- Despliega consulta
		DEFINE MSDIALOG oDlgRec Title OemToAnsi(STR0029) From 000,000 To 421,522 Pixel //"Campos SRA"
		
			@ 02,05 MSCOMBOBOX oIndx VAR cIndx ITEMS aIndx size 210,08 PIXEL OF oDlgRec
			oIndx:bChange := {|| (nOrd:=oIndx:nAt, Reordena(@oLbx1, aItems, nOrd)) }
			
			@ 02,220 BUTTON oBoton PROMPT OemToAnsi(STR0028) SIZE 35,10 ; //"Buscar"
					ACTION (oLbx1:nAT := BuscaCve(oLbx1, aItems, nOrd, aOrdenes, cBusca), ;
							oLbx1:bLine := bLinea, ;
							oLbx1:SetFocus());
					PIXEL OF oDlgRec
			@ 14,05 MSGET oBusca VAR cBusca PICTURE "@!" SIZE 210,08 PIXEL OF oDlgRec
			  
			@ 28,05 LISTBOX oLbx1 VAR nPosLbx FIELDS HEADER OemToAnsi(STR0026),  OemToAnsi(STR0027),; //"Campo","Descripción"
									 SIZE 255,149 OF oDlgRec PIXEL 
									 
			oLbx1:SetArray(aItems)
			
			If nPos > 0
				oLbx1:nAt := nPos
			Endif
			
			oLbx1:bLine:= if(len(aItems)>0,bLinea,{||})
			oLbx1:BlDblClick := {||(lRet:=.T.,nPos:=oLbx1:nAt,oDlgRec:End())}
			oLbx1:Refresh()
			
			DEFINE SBUTTON FROM 195, 05 TYPE 1 ENABLE OF oDlgRec ACTION (lRet:=.T.,nPos:=oLbx1:nAt,oDlgRec:End())
			DEFINE SBUTTON FROM 195, 36 TYPE 2 ENABLE OF oDlgRec ACTION (lRet:=.F.,nPos:=0,oDlgRec:End())
		
		ACTIVATE MSDIALOG oDlgRec CENTERED
		
	If lRet .and. nPos <> 0
		cNomCam:= aItems[nPos][1]	
	EndIf
		
	__cCmpSRa := cNomCam
	
	RestArea(aArea)			
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BuscaCve  ºAutor  ³Alfredo Medrano     º Data ³ 28/07/2016  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca la posición de una clave en el listbox y retorna      º±±
±±º          ³su posición                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³CTBA093                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BuscaCve(oLbx1, aItems, nOrd, aOrdenes, cBusca)
	Local nPos := 0
	Local nCol := aOrdenes[nOrd]
	
	cBusca := Upper(Trim(cBusca))
	nPos := ASCAN(aItems, {|aVal| aVal[nCol]=cBusca} ) 
	
	If nPos == 0
		nPos := oLbx1:nAt
	EndIf

Return nPos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReOrdena  ºAutor  ³Alfredo Medrano     º Data ³ 28/07/2016  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Re Ordena los elementos de un listbox según el índice.      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³CTBA093                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Reordena(oLbx1,aItems,nOrd)

	CursorWait()
	
	If nOrd == 1
		aItems := aSort(aItems,,,{|x,y| x[1]+x[2] <= y[1]+y[2] }) 
	ElseIf nOrd == 2
		aItems := aSort(aItems,,,{|x,y| x[2]+x[1] <= y[2]+y[1] }) 
	Endif
	
	oLbx1:SetArray(aItems)
	oLbx1:nAt := 1
	oLbx1:bLine := bLinea
	oLbx1:Refresh()
	
	CursorArrow()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fDesCam    ³ Autor ³ Alfredo Medrano       ³ Data ³27/07/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Obtiene el titulo de campo en SX3                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fDesCam(ExpC1)                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Campo                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Titulo de Campo                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GenReport()                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fDesCam(cCamX3)
	
	Local aArea 		:= getArea()
	Local cTitulo 	:= ""
	
	If !empty(cCamX3) 
		dbSelectArea("SX3")
		dbSetOrder(2)
		If dbSeek(cCamX3)   
			cTitulo := X3Titulo()
		EndIf
	EndIf
	RestArea(aArea)
	
Return cTitulo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Gpr012Cmp  ³ Autor ³ Alfredo Medrano       ³ Data ³27/07/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida que los campos existan en SRA                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gpr012Cmp(ExpC1)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Campo                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TodoOK() Y X1_VALID de MV_PAR14 Preg. GPER012COL              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gpr012Cmp(cLtaCam)
	Local aArea 		:= getArea()
	Local nCon 		:= 0
	Local lRet 		:= .T.
	Local 	cCpoSRA	:= ""
	Local cCmpRet 	:= ""
	
	aCmpSRA:={}
	If !Empty(cLtaCam)
		dbselectarea("SRA")
		aCmpSRA := STRTOKARR(ALLTRIM(cLtaCam), ';')
		For nCon := 1 to len(aCmpSRA)	
			If !Empty(aCmpSRA[nCon])
				cCpoSRA += aCmpSRA[nCon] + ","
				If FieldPos(aCmpSRA[nCon]) == 0
					cCmpRet += aCmpSRA[nCon] + ", " 
				EndIf
			EndIf
		Next
	
		If !Empty(cCmpRet)
			MSGALERT( OemToAnsi(STR0036) + cCmpRet + OemToAnsi(STR0037),  OemToAnsi(STR0018) ) // "Los campos" + " no existen en la Tabla SRA " +   "Atencion"
			lRet := .F.
		EndIf
	EndIf
	
	RestArea(aArea)	

return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ AjustaSx1  ³ Autor ³ Alfredo Medrano       ³ Data ³01/07/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Agrega PReguntas MV_PAR13 y MV_PAR14 en SX1                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AjustaSx1                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NA                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NA                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER012COL                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSx1() 

	Local aArea	:= GetArea()
	Local aEstrut   := {}
	Local aSX1      := {}
	Local aStruDic  := SX1->( dbStruct() )
	Local nI        := 0
	Local nJ        := 0
	Local nTam1     := Len( SX1->X1_GRUPO )
	Local nTam2     := Len( SX1->X1_ORDEM )
	Local aHelp1	:= {}
	Local aHelp2	:= {}
	Local aHelp3	:= {}
	Local aHelp4	:= {}
	Local aHelp5	:= {}
	Local aHelp6	:= {}
	Local aHelp7	:= {}
	Local aHelp8	:= {}
	Local aHelp9	:= {}
	Local aHelp10	:= {}
	Local aHelp11	:= {}
	Local aHelp12	:= {}
	Local aHelp13	:= {}
	Local aHelp14	:= {}



	aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"  }
	

//Helps

aAdd( aHelp1, 'Indique el intervalo de sucursales de' )
aAdd( aHelp1, 'las que se genera el informe. Si esta' )
aAdd( aHelp1, ' en blanco, todos se generaran.' )

aAdd( aHelp2, 'Indique el intervalo de matriculas de' )
aAdd( aHelp2, 'las que se genera el informe. Si esta' )
aAdd( aHelp2, ' en blanco, todos se generaran.' )

aAdd( aHelp3, 'Indique el intervalo de centros de' )
aAdd( aHelp3, 'trabajo los que se genera el informe.' )
aAdd( aHelp3, ' Si esta en blanco, todos se generaran.' )

aAdd( aHelp4, 'Indique el intervalo de centros de' )
aAdd( aHelp4, 'trabajo los que se genera el informe. ' )
aAdd( aHelp4, 'Si esta en blanco, todos se generaran.' )

aAdd( aHelp5, 'Indique los procesos con los que el' )
aAdd( aHelp5, 'informe se generara. Si esta en blanco,' )
aAdd( aHelp5, 'se generara con todos los procesos.' )

aAdd( aHelp6, 'Indique el intervalo de procedimiento' )
aAdd( aHelp6, 'de calculo del que se genera el informe.' )

aAdd( aHelp7, 'Indique el periodo del que el informe' )
aAdd( aHelp7, 'se generara.' )

aAdd( aHelp8, 'Indique el numero de pago del que el' )
aAdd( aHelp8, 'informe se generara. Si esta en blanco,' )
aAdd( aHelp8, 'se consideraran todos los numeros de' )
aAdd( aHelp8, 'pago.' )

aAdd( aHelp9, 'Indique las situaciones de las que el' )
aAdd( aHelp9, 'informe se generara.' )

aAdd( aHelp10, 'Indique si el informe se genera con' )
aAdd( aHelp10, 'todos los conceptos. En caso negativo' )
aAdd( aHelp10, 'significa que los conceptos que se' )
aAdd( aHelp10, 'desea imprimir seran capturados.' )

aAdd( aHelp11, 'Indique si solo se imprimira el campo' )
aAdd( aHelp11, 'de horas para cada concepto, el campo ' )
aAdd( aHelp11, ' de valor o ambos.' )

aAdd( aHelp12, 'Si no desea imprimir todos los' )
aAdd( aHelp12, 'conceptos, indique la lista de' )
aAdd( aHelp12, 'conceptos que imprimira.' )

aAdd( aHelp13, 'Si no desea imprimir todos los' )
aAdd( aHelp13, 'conceptos, indique la lista de' )
aAdd( aHelp13, 'conceptos que imprimira.' )

aAdd( aHelp14, 'Seleccionar los campos del empleado ' )
aAdd( aHelp14, 'que se requiere incluir en el ' )
aAdd( aHelp14, 'archivo de salida .' )

	
// Perguntas GPER012COL
//

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'¿Filial ?'																, ; //X1_PERGUNT
	'¿Sucursal ?'															, ; //X1_PERSPA
	'Branch ?'																, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_FILIAL'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'XM0'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL01.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'¿Matrícula ?'															, ; //X1_PERGUNT
	'¿Matricula ?'															, ; //X1_PERSPA
	'Registration ?'														, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_MAT'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRA'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL02.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'¿Centro de Trabalho ?'													, ; //X1_PERGUNT
	'¿Centro de trabajo ?'													, ; //X1_PERSPA
	'Work Center ?'															, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_KEYLOC'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RGC'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL03.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'¿Centro de Custos ?'													, ; //X1_PERGUNT
	'¿Centro de costos ?'													, ; //X1_PERSPA
	'Cost Center ?'															, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RA_CC'																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'CTT'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL04.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'¿Seleção do Processo ?'												, ; //X1_PERGUNT
	'¿Seleccion del proceso ?'												, ; //X1_PERSPA
	'Process Selection ?'													, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fListProc()'															, ; //X1_VALID
	'MV_PAR05'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL05.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'¿Procedimento ?'														, ; //X1_PERGUNT
	'¿Procedimiento ?'														, ; //X1_PERSPA
	'Procedure ?'															, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR06'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RC_ROTEIR'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRY'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL06.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'07'																	, ; //X1_ORDEM
	'¿Período ?'															, ; //X1_PERGUNT
	'¿Periodo ?'															, ; //X1_PERSPA
	'Period ?'																, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'FPeriodo(mv_par07)'													, ; //X1_VALID
	'MV_PAR07'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCH'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL07.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'08'																	, ; //X1_ORDEM
	'¿Número de Pagamento ?'												, ; //X1_PERGUNT
	'¿Numero de pago ?'														, ; //X1_PERSPA
	'Payment Number ?'														, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR08'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'RCH01'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL08.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'09'																	, ; //X1_ORDEM
	'¿Situações ?'															, ; //X1_PERGUNT
	'¿Situaciones ?'														, ; //X1_PERSPA
	'Statuses ?'															, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'fSituacao()'															, ; //X1_VALID
	'MV_PAR09'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL09.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'10'																	, ; //X1_ORDEM
	'¿Todas as verbas ?'													, ; //X1_PERGUNT
	'¿Todos los conceptos ?'												, ; //X1_PERSPA
	'All Payroll Items ?'													, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR10'																, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Nao'																	, ; //X1_DEF02
	'No'																	, ; //X1_DEFSPA2
	'No'																	, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL10.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'11'																	, ; //X1_ORDEM
	'¿Campos ?'																, ; //X1_PERGUNT
	'¿Campos ?'																, ; //X1_PERSPA
	'Fields ?'																, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR11'																, ; //X1_VAR01
	'Horas'																	, ; //X1_DEF01
	'Horas'																	, ; //X1_DEFSPA1
	'Hours'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Valor'																	, ; //X1_DEF02
	'Valor'																	, ; //X1_DEFSPA2
	'Amount'																, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	'Ambos'																	, ; //X1_DEF03
	'Ambos'																	, ; //X1_DEFSPA3
	'Both'																	, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL11.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'12'																	, ; //X1_ORDEM
	'¿Verbas a Listar ?'													, ; //X1_PERGUNT
	'¿Conceptos por listar ?'												, ; //X1_PERSPA
	'Payroll Items to List ?'												, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR12'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RC_PD'																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRV'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL12.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'13'																	, ; //X1_ORDEM
	'¿Verbas a Listar ?'													, ; //X1_PERGUNT
	'¿Conceptos por listar ?'												, ; //X1_PERSPA
	'Payroll Items to List ?'												, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	60																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR13'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'RC_PD'																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SRV'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL13.'																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GPER012COL'															, ; //X1_GRUPO
	'14'																	, ; //X1_ORDEM
	'Campos del Empleado?'													, ; //X1_PERGUNT
	'¿Campos del Empleado?'													, ; //X1_PERSPA
	'Fields Employed?'														, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	60																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	'Gpr012Cmp(mv_par14)'													, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'CPSRA'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.GPER012COL14.'																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

PutHelp( "P.GPER012COL01.", aHelp1 , aHelp1, aHelp1, .T. )	
PutHelp( "P.GPER012COL02.", aHelp2 , aHelp2, aHelp2, .T. )	
PutHelp( "P.GPER012COL03.", aHelp3 , aHelp3, aHelp3, .T. )	
PutHelp( "P.GPER012COL04.", aHelp4 , aHelp4, aHelp4, .T. )
PutHelp( "P.GPER012COL05.", aHelp5 , aHelp5, aHelp5, .T. )		
PutHelp( "P.GPER012COL06.", aHelp6 , aHelp6, aHelp6, .T. )	
PutHelp( "P.GPER012COL07.", aHelp7 , aHelp7, aHelp7, .T. )	
PutHelp( "P.GPER012COL08.", aHelp8 , aHelp8, aHelp8, .T. )	
PutHelp( "P.GPER012COL09.", aHelp9 , aHelp9, aHelp9, .T. )
PutHelp( "P.GPER012COL10.", aHelp10 , aHelp10, aHelp10, .T. )	
PutHelp( "P.GPER012COL11.", aHelp11 , aHelp11, aHelp11, .T. )	
PutHelp( "P.GPER012COL12.", aHelp12 , aHelp12, aHelp12, .T. )	
PutHelp( "P.GPER012COL13.", aHelp13 , aHelp13, aHelp13, .T. )	
PutHelp( "P.GPER012COL14.", aHelp14 , aHelp14, aHelp14, .T. )	
//
// Atualizando dicionário
//

nPosPerg:= aScan( aEstrut, "X1_GRUPO"   )
nPosOrd := aScan( aEstrut, "X1_ORDEM"   )

dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX1 )

	If !SX1->( dbSeek( PadR( aSX1[nI][nPosPerg], nTam1 ) + PadR( aSX1[nI][nPosOrd], nTam2 ) ) )
		RecLock( "SX1", .T. )
		
		For nJ := 1 To Len( aSX1[nI] )
			If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
				SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aSX1[nI][nJ] ) )
			EndIf
		Next nJ
	
		MsUnLock()

	
	EndIf

Next nI
	
RestArea(aArea)		
	
Return 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ AjustaSXB  ³ Autor ³ Alfredo Medrano       ³ Data ³01/07/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Agrega consulta Especifica SXB                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AjustaSXB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NA                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NA                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER012COL                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSXB()

	Local aArea		:= getArea()  
	Local aCampos 	:= {} 
	Local nX	 		:= 0	

	dbSelectArea("SXB")
	SXB->( DbSetorder(1) )
	
	IF ! SXB->( dbSeek( "CPSRA" ) )
	
		aAdd( aCampos, {"CPSRA","1","01","RE"	,"Campos de tabla SRA "	,"Campos de tabla SRA "	,"Campos de tabla SRA "	,"SRA"							,""})
		aAdd( aCampos, {"CPSRA","2","01","01"		,""						,""							,""							,"fCampSRA()"					,""})
		aAdd( aCampos, {"CPSRA","5","01",""		,""						,""							,""							,"__cCmpSRa"					,""})
		
		For nX := 1 To Len( aCampos )
			SXB->( reclock("SXB", .T.) )
			SXB->XB_ALIAS   := aCampos[nX, 1]
			SXB->XB_TIPO    := aCampos[nX, 2]
			SXB->XB_SEQ     := aCampos[nX, 3]
			SXB->XB_COLUNA  := aCampos[nX, 4]
			SXB->XB_DESCRI  := aCampos[nX, 5]
			SXB->XB_DESCSPA := aCampos[nX, 6]
			SXB->XB_DESCENG := aCampos[nX, 7]
			SXB->XB_CONTEM  := aCampos[nX, 8]
			SXB->XB_WCONTEM := aCampos[nX, 9]
			SXB->( msUnlock() )
		Next nX	
	
	EndIf
	
	RestArea(aArea)	
Return







  