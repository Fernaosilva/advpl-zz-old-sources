#include "rwmake.ch"
#include "protheus.ch"
#include "UPDGPEMI.ch"          
     
//Fecha de la ultima actualizacion realizada  
#define CMP_LAST_UPDATED "07/01/2015" 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³LdLtGPEMI ³ Autor ³ Laura Medina        ³ Fecha ³ 06/01/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³Carga la lista de actualizaciones para Merc. Internacional.³±±   
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ UPDMODMI                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                        ACTUALIZACIONES                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Fecha  ³ Comentario                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ³        ³                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LdLtGPEMI()
Local cEtiqueta:=STR0001     

	Do Case
		Case cPaisLoc== "ARG"
			aAdd(aLista, { .F., "01", OemToAnsi(Replace(cEtiqueta,"tamano","tamaño")), Ctod("07/01/2015"), Ctod('/ /') })  //Actualizacion del formato del campo R8_DURACAO  
			aAdd(aLista, { .F., "02", OemToAnsi(STR0002), Ctod("20/04/2015"), Ctod('/ /') }) // Campos para Empresas de Servicios Eventuales. Decreto 342/92
			aAdd(aLista, { .F., "03", Substr(OemToAnsi(STR0002),1,7) + "RA_RGOIAG/RA_SDORGO", Ctod("21/07/2015"), Ctod('/ /') }) //Campos RA_RGOIAG/RA_SDORGO
			aAdd(aLista, { .F., "04", Substr(OemToAnsi(STR0002),1,7) + "RA_JORNRED/RJ_SALMIN", Ctod("24/07/2015"), Ctod('/ /') }) //Campos RA_RGOIAG/RA_SDORGO
			aAdd(aLista, { .F., "05", OemToAnsi(STR0005), Ctod("23/12/2015"), Ctod('/ /') }) //Campos RA_RGOIAG/RA_SDORGO
			aAdd(aLista, { .F., "06", OemToAnsi(STR0003), Ctod("31/12/2015"), Ctod('/ /') }) //Ley 20.744 - Provision de vacaciones
			aAdd(aLista, { .F., "07", OemToAnsi(STR0004), Ctod("04/01/2016"), Ctod('/ /') })//Libro de Sueldo Digital
			aAdd(aLista, { .F., "08", OemToAnsi(STR0008), Ctod("19/07/2016"), Ctod('/ /') })//AFIP - Liquidación de Impuesto a las Ganancias 
			aAdd(aLista, { .F., "09", OemToAnsi(STR0012), Ctod("23/01/2017"), Ctod('/ /') })//AFIP - RG 3976
		Case cPaisLoc== "BOL"
			aAdd(aLista, { .F., "01", OemToAnsi(STR0006), Ctod("01/06/2016"), Ctod('/ /') })//Cierre de Periodos
			aAdd(aLista, { .F., "02", OemToAnsi(STR0009), Ctod("10/11/2016"), Ctod('/ /') })//Planilla de Aguinaldo
			aAdd(aLista, { .F., "03", OemToAnsi(STR0010), Ctod("17/11/2016"), Ctod('/ /') })//Reporte AFP
		Case cPaisLoc== "PAR"
			aAdd(aLista, { .F., "01", OemToAnsi(STR0007), Ctod("20/06/2016"), Ctod('/ /') })//Cierre de Periodos
		Case cPaisLoc== "MEX"
			aAdd(aLista, { .F., "01", OemToAnsi(STR0011), Ctod("12/12/2016"), Ctod('/ /') }) //01 - Recibos de nomina CFDi Version 1.2i 
	End Case
	
	
Return (Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³LdUpGPEMI ³ Autor ³ Laura Medina        ³ Fecha ³07/01/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³Carga las actualizaciones del modulo SIGAGPE               ³±±   
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ UPDGPEMI                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                        ACTUALIZACIONES                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Fecha  ³ Comentario                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ³        ³                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LdUpGPEMI( cAtu ) 

	Local aArea		:= GetArea()
	Local cOrd		:= ""	
	Local aOrden    := {{0,""},{0,""},{0,""}}
	Local nOrden    := 0       
	Local aHelpSpa	:= {}
	Local aHelpEng	:= {}
	Local aHelpPor	:= {}
	Local nTamProc  := TamSx3("RA_PROCES")[1]
	Local nTamMat   := TamSx3("RA_MAT")[1]
	Local nTamDepto := TamSx3("RA_DEPTO")[1]
	Local cOrdenSXA := ""
	Local lFolderSXA := .F.
	DEFAULT cAtu 	:= ""
	
	Do Case 
	
		Case cPaisLoc == "ARG"
				
			If ( cAtu == "01" )
			 
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³ Alterar campo en SR8								                                          ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				*/		
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))     
				
				If  SX3->(dbSeek("R8_DURACAO"))
					RecLock("SX3",.F.)	
					SX3->X3_TAMANHO:= 5
					SX3->X3_DECIMAL:= 0 
					SX3->X3_PICTURE:= "@E 99999"
					MsUnLock("SX3") 
					dbCommit()					
												
					//Recrea la tabla SR8
					X31UpdTable("SR8")
					If __GetX31Error()
						Alert(__GetX31Trace())
					Endif	
					If  ASCAN(aSX3Upds,{|x| x[1]=="R8_DURACAO"})== 0
						aAdd(aSX3Upds,{"R8_DURACAO"})  
					Endif
				End If 
			EndIf			
			If ( cAtu == "02" )
				nOrden		:= ProxOrdem("SRA") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RA_CODPRO",10)))
					aAdd(aSX3Cpos,{	"SRA"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"RA_CODPRO"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									TamSx3("A2_COD")[1],;			// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Código Prov",;						// X3_TITULO
									"Código Prov",;						// X3_TITSPA
									"Código Prov",; 			   		// X3_TITENG
									"Código de Proveedor",;				// X3_DESCRIC
									"Código de Proveedor",;				// X3_DESCSPA
									"Código de Proveedor",;				// X3_DESCENG
									"@!"		,;						// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""	,;							// X3_RELACAO
									"SA2PRO"	,;						// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Proveedor de Servicio de Personal Eventual.")
					AADD(aHelpSpa,"Proveedor de Servicio de Personal Eventual.")
					AADD(aHelpEng,"Proveedor de Servicio de Personal Eventual.")

					PutSX1Help("P"+"RA_CODPRO", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RA_LOJPRO",10)))
					aAdd(aSX3Cpos,{	"SRA"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"RA_LOJPRO"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									TamSx3("A2_LOJA")[1],;			// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Tienda",;						// X3_TITULO
									"Tienda",;						// X3_TITSPA
									"Tienda",; 			    		// X3_TITENG
									"Tienda del Proveedor",;				// X3_DESCRIC
									"Tienda del Proveedor",;				// X3_DESCSPA
									"Tienda del Proveedor",;				// X3_DESCENG
									"@!"		,;						// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Tienda del Proveedor de Servicio de Personal Eventual.")
					AADD(aHelpSpa,"Tienda del Proveedor de Servicio de Personal Eventual.")
					AADD(aHelpEng,"Tienda del Proveedor de Servicio de Personal Eventual.")

					PutSX1Help("P"+"RA_LOJPRO", aHelpPor,aHelpEng,aHelpSpa)
				Endif
			
				nOrden		:= ProxOrdem("SRV") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RV_REMEVE",10)))
					aAdd(aSX3Cpos,{	"SRV"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"RV_REMEVE"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									1			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Remuneración",;					// X3_TITULO
									"Remuneración",;					// X3_TITSPA
									"Remuneración",; 			    	// X3_TITENG
									"Remuneración Eventual",;				// X3_DESCRIC
									"Remuneración Eventual",;				// X3_DESCSPA
									"Remuneración Eventual",;				// X3_DESCENG
									""		,;						// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"S=Si;N=No"	,;					// X3_CBOX
									"S=Si;N=No"	,;					// X3_CBOXSPA
									"S=Si;N=No"	,;					// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									"2"	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Remuneración Personal Eventual.")
					AADD(aHelpSpa,"Remuneración Personal Eventual.")
					AADD(aHelpEng,"Remuneración Personal Eventual.")

					PutSX1Help("P"+"RV_REMEVE", aHelpPor,aHelpEng,aHelpSpa)
				Endif
				
				dbSelectArea("SXB")
				dbSetOrder(1)
				If !SXB->(dbSeek(PADR("SA2PRO", Len(SXB->XB_ALIAS))))		
					aAdd(aSXBCpos,{'SA2PRO',		"1",		"01",		"DB",			"Prov. Personal Event",	"Prov. Personal Event",	"Prov. Personal Event",	"SA2"})
					aAdd(aSXBCpos,{"SA2PRO", 		"2", 	"01",   		"01", 			"Codigo + Loja", 		"Codigo + Tienda",		"Supplier + Unit",		"" })	
					aAdd(aSXBCpos,{"SA2PRO", 		"4",		"01",		"01", 			"Codigo",				"Codigo",				"Codigo",				"A2_COD" })
					aAdd(aSXBCpos,{"SA2PRO", 		"4",		"01",		"02", 			"Razao Social",			"Razon Social",			"Company Name",			"A2_NOME" })
					aAdd(aSXBCpos,{"SA2PRO", 		"5",		"01",		"", 				"",						"",				"",					"SA2->A2_COD" })
				EndIf
			EndIf
			
			If ( cAtu == "03" )
				nOrden		:= ProxOrdem("SRA") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RA_RGOIAG",10)))
					aAdd(aSX3Cpos,{	"SRA"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"RA_RGOIAG"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									1,;								// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Rango IAG",;						// X3_TITULO
									"Rango IAG",;						// X3_TITSPA
									"Rango IAG",; 			   			// X3_TITENG
									"Rango para IAG",;					// X3_DESCRIC
									"Rango para IAG",;					// X3_DESCSPA
									"Rango para IAG",;					// X3_DESCENG
									"@!"		,;						// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€"	,;				// X3_USADO
									"'1'"	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"1=Rango1;2=Rango2;3=Rango3 "	,;		// X3_CBOX
									"1=Rango1;2=Rango2;3=Rango3 "	,;		// X3_CBOXSPA
									"1=Rango1;2=Rango2;3=Rango3 "	,;		// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									"2"	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Indicar el rango al cual pertence el ")
					AADD(aHelpPor,"el cálculo del impuesto a las ganancias ")
					AADD(aHelpPor,"Rango 1 Sdo < 15000")
					AADD(aHelpSpa,"Indicar el rango al cual pertence el ")
					AADD(aHelpSpa,"el cálculo del impuesto a las ganancias ")
					AADD(aHelpSpa,"Rango 1 Sdo < 15000")
					AADD(aHelpEng,"Indicar el rango al cual pertence el ")
					AADD(aHelpEng,"el cálculo del impuesto a las ganancias ")
					AADD(aHelpEng,"Rango 1 Sdo < 15000")

					PutSX1Help("P"+"RA_RGOIAG", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RA_SDORGO",10)))
					aAdd(aSX3Cpos,{	"SRA"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"RA_SDORGO"	,;					// X3_CAMPO
									"N"			,;					// X3_TIPO
									12,;								// X3_TAMANHO
									2			,;					// X3_DECIMAL
									"Sdo P/Rango",;						// X3_TITULO
									"Sdo P/Rango",;						// X3_TITSPA
									"Sdo P/Rango",; 			    	// X3_TITENG
									"Sueldo para rango I.A.G.",;			// X3_DESCRIC
									"Sueldo para rango I.A.G.",;			// X3_DESCSPA
									"Sueldo para rango I.A.G.",;			// X3_DESCENG
									"@E 999,999,999.99"		,;			// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€"	,;				// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									"2"	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Indicar el sueldo que se tomo para el ")
					AADD(aHelpPor,"cálculo del rango para el impuesto a ")
					AADD(aHelpPor,"las ganancias.")
					AADD(aHelpSpa,"Indicar el sueldo que se tomo para el ")
					AADD(aHelpSpa,"cálculo del rango para el impuesto a ")
					AADD(aHelpSpa,"las ganancias.")
					AADD(aHelpEng,"Indicar el sueldo que se tomo para el ")
					AADD(aHelpEng,"cálculo del rango para el impuesto a ")
					AADD(aHelpEng,"las ganancias.")

					PutSX1Help("P"+"RA_SDORGO", aHelpPor,aHelpEng,aHelpSpa)
				Endif
			EndIf
			
			If ( cAtu == "04" )
				nOrden		:= ProxOrdem("SRA") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RA_JORNRED",10)))
					aAdd(aSX3Cpos,{	"SRA"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"RA_JORNRED"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									1,;								// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Jorn. Reduc.",;						// X3_TITULO
									"Jorn. Reduc.",;						// X3_TITSPA
									"Jorn. Reduc.",; 			   			// X3_TITENG
									"Jornada Reducida",;					// X3_DESCRIC
									"Jornada Reducida",;					// X3_DESCSPA
									"Jornada Reducida",;					// X3_DESCENG
									"@!"		,;						// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€"	,;				// X3_USADO
									"'2'"	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"1=Si;2=No",;					// X3_CBOX
									"1=Si;2=No"	,;				// X3_CBOXSPA
									"1=Si;2=No"	,;				// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									"2"	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Indicar si el trabajador estara bajo la ")
					AADD(aHelpPor,"modalidad de Jornada Reducida")
					AADD(aHelpSpa,"Indicar si el trabajador estara bajo la ")
					AADD(aHelpSpa,"modalidad de Jornada Reducida")
					AADD(aHelpEng,"Indicar si el trabajador estara bajo la ")
					AADD(aHelpEng,"modalidad de Jornada Reducida")

					PutSX1Help("P"+"RA_JORNRED", aHelpPor,aHelpEng,aHelpSpa)
				Endif
				
				
				nOrden		:= ProxOrdem("SRJ") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RJ_SALMIN",10)))
					aAdd(aSX3Cpos,{	"SRJ"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"RJ_SALMIN"	,;					// X3_CAMPO
									"N"			,;					// X3_TIPO
									12,;								// X3_TAMANHO
									2			,;					// X3_DECIMAL
									"Sdo. Min p/OS",;						// X3_TITULO
									"Sdo. Min p/OS",;						// X3_TITSPA
									"Sdo. Min p/OS",; 			    	// X3_TITENG
									"Sdo Minimo p/Aporte O.S.",;			// X3_DESCRIC
									"Sdo Minimo p/Aporte O.S.",;			// X3_DESCSPA
									"Sdo Minimo p/Aporte O.S.",;			// X3_DESCENG
									"@E 999,999,999.99"		,;			// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€"	,;				// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Indicar el valor del sueldo minimo ")
					AADD(aHelpPor,"para el aporte de la Obra Social.")
					AADD(aHelpSpa,"Indicar el valor del sueldo minimo ")
					AADD(aHelpSpa,"para el aporte de la Obra Social.")
					AADD(aHelpEng,"Indicar el valor del sueldo minimo ")
					AADD(aHelpEng,"para el aporte de la Obra Social.")

					PutSX1Help("P"+"RJ_SALMIN", aHelpPor,aHelpEng,aHelpSpa)
				Endif							
			EndIf
			If ( cAtu == "05" )
				nOrden		:= ProxOrdem("SRV") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RV_CODIGR2",10)))
					aAdd(aSX3Cpos,{	"SRV"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"RV_CODIGR2"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									3			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Cod Imp Gan2",;					// X3_TITULO
									"Cod Imp Gan2",;					// X3_TITSPA
									"Cod Imp Gan2",; 			    	// X3_TITENG
									"Codigo Imposto Ganancia2",;				// X3_DESCRIC
									"Codigo Imposto Ganancia2",;				// X3_DESCSPA
									"Codigo Imposto Ganancia2",;				// X3_DESCENG
									"@!"		,;						// X3_PICTURE
									'vazio() .or. ValidRCC("S030", M-> RV_CODIGR2,1,3)',; 						// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""	,;							// X3_RELACAO
									"S30AR2"	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									"U"	,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;					// X3_CBOX
									""	,;					// X3_CBOXSPA
									""	,;					// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									"C"	,;							// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Si se utiliza el concepto en el Informe F649, informe el codigo de su columna, donde el concepto se utilizara para componer el valor. Pulse [F3] para consultar.")
					AADD(aHelpSpa,"Si se utiliza el concepto en el Informe F649, informe el codigo de su columna, donde el concepto se utilizara para componer el valor. Pulse [F3] para consultar.")
					AADD(aHelpEng,"Si se utiliza el concepto en el Informe F649, informe el codigo de su columna, donde el concepto se utilizara para componer el valor. Pulse [F3] para consultar.")
					PutSX1Help("P"+"RV_CODIGR2", aHelpPor,aHelpEng,aHelpSpa)
					
					
				dbSelectArea("SXB")
				dbSetOrder(1)
				If !SXB->(dbSeek(PADR("S30AR2", Len(SXB->XB_ALIAS))))		
					aAdd(aSXBCpos,{'S30AR2',		"1",		"01",		"DB",			"Afip F649_2",	"Afip F649_2",	"Afip F649_2",	"RCC"})
					aAdd(aSXBCpos,{"S30AR2", 	"2", 		"01",   	"01", 			"Codigo", 		"Codigo",		"Code",		"" })	
					aAdd(aSXBCpos,{"S30AR2", 	"4", 		"01",   	"01", 			"Codigo", 		"Codigo",		"Code",		"SUBSTR(RCC->RCC_CONTEU,1,3)" })	
					aAdd(aSXBCpos,{"S30AR2", 	"4",		"01",		"02", 			"Descricao",			"Descripcion",			"Description",			"SUBSTR(RCC->RCC_CONTEU,4,20)" })
					aAdd(aSXBCpos,{"S30AR2", 	"5",		"01",		"", 				"",						"",				"",					"SUBSTR(RCC->RCC_CONTEU,1,3)" })
					aAdd(aSXBCpos,{"S30AR2", 	"6",		"01",		"", 				"",						"",				"",					'RCC->RCC_CODIGO = "S030" .AND. VAL(SUBSTR(RCC->RCC_CONTEU,1,3))  > 400' })
				EndIf
					
				Endif
			EndIf
			
			If ( cAtu == "06" )
			
				nOrden		:= ProxOrdem("SRA") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RA_DVACANT",10)))
					aAdd(aSX3Cpos,{	"SRA"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"RA_DVACANT"	,;					// X3_CAMPO
									"N"			,;					// X3_TIPO
									6,;								// X3_TAMANHO
									1			,;					// X3_DECIMAL
									"Vac Per Ant.",;						// X3_TITULO
									"Vac Per Ant.",;						// X3_TITSPA
									"Vac Per Ant.",; 			   			// X3_TITENG
									"Vac Periodos Ant.",;					// X3_DESCRIC
									"Vac Periodos Ant.",;					// X3_DESCSPA
									"Vac Periodos Ant.",;					// X3_DESCENG
									"@E 9,999.9"		,;						// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€"	,;				// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"V"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"",;					// X3_CBOX
									""	,;				// X3_CBOXSPA
									""	,;				// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Vacaciones pendientes de períodos ")
					AADD(aHelpPor,"anteriores.")
					AADD(aHelpSpa,"Vacaciones pendientes de períodos ")
					AADD(aHelpSpa,"anteriores.")
					AADD(aHelpEng,"Vacaciones pendientes de períodos ")
					AADD(aHelpEng,"anteriores.")

					PutSX1Help("P"+"RA_DVACANT", aHelpPor,aHelpEng,aHelpSpa)
					
					nOrden += 1
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RA_DVACACT",10)))
					aAdd(aSX3Cpos,{	"SRA"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"RA_DVACACT"	,;					// X3_CAMPO
									"N"			,;					// X3_TIPO
									6,;								// X3_TAMANHO
									1			,;					// X3_DECIMAL
									"Vac Per Act.",;						// X3_TITULO
									"Vac Per Act.",;						// X3_TITSPA
									"Vac Per Act.",; 			   			// X3_TITENG
									"Vac Periodo Act.",;					// X3_DESCRIC
									"Vac Periodo Act.",;					// X3_DESCSPA
									"Vac Periodo Act.",;					// X3_DESCENG
									"@E 9,999.9"		,;						// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€"	,;				// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"V"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"",;					// X3_CBOX
									""	,;				// X3_CBOXSPA
									""	,;				// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Vacaciones pendientes del período ")
					AADD(aHelpPor,"actual.")
					AADD(aHelpSpa,"Vacaciones pendientes del período ")
					AADD(aHelpSpa,"actual.")
					AADD(aHelpEng,"Vacaciones pendientes del período ")
					AADD(aHelpEng,"actual.")

					PutSX1Help("P"+"RA_DVACACT", aHelpPor,aHelpEng,aHelpSpa)
					
					nOrden += 1
				Endif
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor, "Informe el proceso a considerar.")
				AADD(aHelpEng, "Informe el proceso a considerar.")
				AADD(aHelpSpa, "Informe el proceso a considerar.")
				PutSX1Help("P"+".GPEA0151.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor, "Informe el rango de matriculas ")
				AADD(aHelpPor, "a procesar.")
				AADD(aHelpEng, "Informe el rango de matriculas ")
				AADD(aHelpEng, "a procesar.")
				AADD(aHelpSpa, "Informe el rango de matriculas ")
				AADD(aHelpSpa, "a procesar.")
				PutSX1Help("P"+".GPEA0152.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor, "Informe el rango de sucursales ")
				AADD(aHelpPor, "a procesar.")
				AADD(aHelpEng, "Informe el rango de sucursales ")
				AADD(aHelpEng, "a procesar.")
				AADD(aHelpSpa, "Informe el rango de sucursales ")
				AADD(aHelpSpa, "a procesar.")
				PutSX1Help("P"+".GPEA0153.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor, "Informe el rango de departamentos ")
				AADD(aHelpPor, "a procesar.")
				AADD(aHelpEng, "Informe el rango de departamentos ")
				AADD(aHelpEng, "a procesar.")
				AADD(aHelpSpa, "Informe el rango de departamentos ")
				AADD(aHelpSpa, "a procesar.")
				PutSX1Help("P"+".GPEA0154.",aHelpPor,aHelpEng,aHelpSpa)
				
				//				"X1_GRUPO",	"X1_ORDEM",	"X1_PERGUNT",				"X1_PERSPA",				"X1_PERENG",				"X1_VARIAVL",		"X1_TIPO",		"X1_TAMANHO",		"X1_DECIMAL",		"X1_PRESEL",		"X1_GSC",		"X1_VALID",				"X1_VAR01",		"X1_DEF01",		"X1_DEFSPA1",		"X1_DEFENG1",		"X1_CNT01",		"X1_VAR02",		"X1_DEF02",		"X1_DEFSPA2",		"X1_DEFENG2",		"X1_CNT02",		"X1_VAR03",		"X1_DEF03",		"X1_DEFSPA3",		"X1_DEFENG3",		"X1_CNT03",		"X1_VAR04",		"X1_DEF04",		"X1_DEFSPA4",		"X1_DEFENG4",		"X1_CNT04",		"X1_VAR05",		"X1_DEF05",		"X1_DEFSPA5",		"X1_DEFENG5",		"X1_CNT05",		"X1_F3",		"X1_PYME",		"X1_GRPSXG",		"X1_HELP",			"X1_PICTURE"
				Aadd(aSX1Cpos,{"GPEA015",		"01",			"¿Proceso?",				"¿Proceso?",				"¿Proceso?",				"MV_CH1",			"C",			nTamProc,			0,					0,					"G",			"Gpr040Valid(MV_PAR01)",	"MV_PAR01",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"RCJ",			"S",			"",					".GPEA0151.",		""})
				Aadd(aSX1Cpos,{"GPEA015",		"02",			"¿De Matricula?",			"¿De Matricula?",			"¿De Matricula?",			"MV_CH2",			"C",			nTamMat,			0,					0,					"G",			"",							"MV_PAR02",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"SRA02",		"S",			"",					".GPEA0152.",		""})
				Aadd(aSX1Cpos,{"GPEA015",		"03",			"¿A Matricula?",			"¿A Matricula?",			"¿A Matricula?",			"MV_CH3",			"C",			nTamMat,			0,					0,					"G",			"NaoVazio()",				"MV_PAR03",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"SRA02",		"S",			"",					".GPEA0152.",		""})
				Aadd(aSX1Cpos,{"GPEA015",		"04",			"¿De Sucursal?",			"¿De Sucursal?",			"¿De Sucursal?",			"MV_CH4",			"C",			FWGETTAMFILIAL,	0,					0,					"G",			"",							"MV_PAR04",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"XM0",			"S",			"",					".GPEA0153.",		""})
				Aadd(aSX1Cpos,{"GPEA015",		"05",			"¿A Sucursal?",			"¿A Sucursal?",			"¿A Sucursal?",			"MV_CH5",			"C",			FWGETTAMFILIAL,	0,					0,					"G",			"NaoVazio()",				"MV_PAR05",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"XM0",			"S",			"",					".GPEA0153.",		""})
				Aadd(aSX1Cpos,{"GPEA015",		"06",			"¿De departamento?",		"¿De departamento?",		"¿De departamento?",		"MV_CH6",			"C",			nTamDepto,			0,					0,					"G",			"",							"MV_PAR06",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"SQB",			"S",			"",					".GPEA0154.",		""})
				Aadd(aSX1Cpos,{"GPEA015",		"07",			"¿A Departamento?",		"¿A Departamento?",		"¿A Departamento?",		"MV_CH7",			"C",			nTamDepto,			0,					0,					"G",			"NaoVazio()",				"MV_PAR07",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"SQB",			"S",			"",					".GPEA0154.",		""})
				
			EndIf
			
			If ( cAtu == "07" )
				/*CREA NUEVO GRUPO DE PREGUNTAS SX1*/
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor, "Ingresar el nombre del archivo.")
				AADD(aHelpEng, "Ingresar el nombre del archivo.")
				AADD(aHelpSpa, "Ingresar el nombre del archivo.")
				PutSX1Help("P"+".GPER015A1.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor, "Carpeta donde será creado el archivo.")
				AADD(aHelpEng, "Carpeta donde será creado el archivo.")
				AADD(aHelpSpa, "Carpeta donde será creado el archivo.")
				PutSX1Help("P"+".GPER015A2.",aHelpPor,aHelpEng,aHelpSpa)
				
				//				"X1_GRUPO",		"X1_ORDEM",	"X1_PERGUNT",				"X1_PERSPA",				"X1_PERENG",				"X1_VARIAVL",		"X1_TIPO",		"X1_TAMANHO",		"X1_DECIMAL",		"X1_PRESEL",		"X1_GSC",		"X1_VALID",				"X1_VAR01",		"X1_DEF01",		"X1_DEFSPA1",		"X1_DEFENG1",		"X1_CNT01",		"X1_VAR02",		"X1_DEF02",		"X1_DEFSPA2",		"X1_DEFENG2",		"X1_CNT02",		"X1_VAR03",		"X1_DEF03",		"X1_DEFSPA3",		"X1_DEFENG3",		"X1_CNT03",		"X1_VAR04",		"X1_DEF04",		"X1_DEFSPA4",		"X1_DEFENG4",		"X1_CNT04",		"X1_VAR05",		"X1_DEF05",		"X1_DEFSPA5",		"X1_DEFENG5",		"X1_CNT05",		"X1_F3",		"X1_PYME",		"X1_GRPSXG",		"X1_HELP",			"X1_PICTURE"
				Aadd(aSX1Cpos,{"GPER015A",		"01",			"¿Nombre del Archivo?",	"¿Nombre del Archivo?",	"¿Nombre del Archivo?",	"MV_CH1",			"C",			60,					0,					0,					"G",			"NaoVazio()",				"MV_PAR01",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"S",			"",					".GPER015A1.",		""})
				Aadd(aSX1Cpos,{"GPER015A",		"02",			"¿Ruta Archivo?",			"¿Ruta Archivo?",			"¿Ruta Archivo?",			"MV_CH2",			"C",			60,					0,					0,					"G",			"GPER015Dir(1)",			"MV_PAR02",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"S",			"",					".GPER015A2.",		""})
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor, "Tipo de liquidación.")
				AADD(aHelpPor, "M = 30; Q = 15; S = 07")
				AADD(aHelpEng, "Tipo de liquidación.")
				AADD(aHelpEng, "M = 30; Q = 15; S = 07")
				AADD(aHelpSpa, "Tipo de liquidación.")
				AADD(aHelpSpa, "M = 30; Q = 15; S = 07")
				PutSX1Help("P"+".GPER015B1.",aHelpPor,aHelpEng,aHelpSpa)
				
				//				"X1_GRUPO",		"X1_ORDEM",	"X1_PERGUNT",				"X1_PERSPA",				"X1_PERENG",				"X1_VARIAVL",		"X1_TIPO",		"X1_TAMANHO",		"X1_DECIMAL",		"X1_PRESEL",		"X1_GSC",		"X1_VALID",														"X1_VAR01",		"X1_DEF01",		"X1_DEFSPA1",		"X1_DEFENG1",		"X1_CNT01",		"X1_VAR02",		"X1_DEF02",		"X1_DEFSPA2",		"X1_DEFENG2",		"X1_CNT02",		"X1_VAR03",		"X1_DEF03",		"X1_DEFSPA3",		"X1_DEFENG3",		"X1_CNT03",		"X1_VAR04",		"X1_DEF04",		"X1_DEFSPA4",		"X1_DEFENG4",		"X1_CNT04",		"X1_VAR05",		"X1_DEF05",		"X1_DEFSPA5",		"X1_DEFENG5",		"X1_CNT05",		"X1_F3",		"X1_PYME",		"X1_GRPSXG",		"X1_HELP",			"X1_PICTURE"
				Aadd(aSX1Cpos,{"GPER015B",		"01",			"¿Procedimiento?",		"¿Procedimiento?",		"¿Procedimiento?",		"MV_CH1",			"C",			3,					0,					0,					"G",			'NaoVazio() .and. ExistCPO("SRY",MV_PAR01,1)',				"MV_PAR01",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"SRY",			"S",			"",					".RHROT.",			""})
				Aadd(aSX1Cpos,{"GPER015B",		"02",			"¿Proceso?",				"¿Proceso?",				"¿Proceso?",				"MV_CH2",			"C",			5,					0,					0,					"G",			'NaoVazio() .And. ExistCpo("RCJ",MV_PAR02,1)',				"MV_PAR02",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"RCJ",			"S",			"",					".RHPRO.",			""})
				Aadd(aSX1Cpos,{"GPER015B",		"03",			"¿Periodo?",				"¿Periodo?",				"¿Periodo?",				"MV_CH3",			"C",			6,					0,					0,					"G",			"NaoVazio() .And. VldPerLiq(1)",								"MV_PAR03",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"RCH",			"S",			"",					".RHPRO.",			""})
				Aadd(aSX1Cpos,{"GPER015B",		"04",			"¿Num de pago?",			"¿Num de pago?",			"¿Num de pago?",			"MV_CH4",			"C",			2,					0,					0,					"G",			"NaoVazio() .And. VldNPgLiq(1)",								"MV_PAR04",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"RCH01",		"S",			"",					".RHNPA.",			""})
				Aadd(aSX1Cpos,{"GPER015B",		"05",			"¿Tipo liquidacion?",	"¿Tipo liquidacion?",	"¿Tipo liquidacion?",	"MV_CH5",			"C",			1,					0,					0,					"C",			"",																	"MV_PAR05",		"M=Mensual",		"M=Mensual",		"M=Mensual",		"",					"",					"Q=Quincenal",	"Q=Quincenal",	"Q=Quincenal",	"",					"",					"S=Semanal",		"S=Semanal",		"S=Semanal",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"S",			"",					".GPER015B1.",	""})
				Aadd(aSX1Cpos,{"GPER015B",		"06",			"¿Nombre del Archivo?",	"¿Nombre del Archivo?",	"¿Nombre del Archivo?",	"MV_CH6",			"C",			60,					0,					0,					"G",			"NaoVazio()",														"MV_PAR06",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"S",			"",					".GPER015A1.",	""})
				Aadd(aSX1Cpos,{"GPER015B",		"07",			"¿Ruta Archivo?",			"¿Ruta Archivo?",			"¿Ruta Archivo?",			"MV_CH7",			"C",			60,					0,					0,					"G",			"GPER015Dir(2)",													"MV_PAR07",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"S",			"",					".GPER015A2.",	""})
				
				/*CREA NUEVA FOLDER SXA*/
				nOrden      := ProxOrdSXA("SRV") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := If(nOrden >= 10, CHR(65 + (nOrden-10)) , RetAsc(aOrden[1,1],2,.T.))
				cOrdenSXA   := aOrden[1,2]
				
				dbSelectArea("SXA")
				dbSetOrder(1)
				If MsSeek("SRV")
					Do While SXA->XA_ALIAS == "SRV"  .And. !SXA->(Eof())
						If Alltrim(SXA->XA_DESCSPA) == "Libro de Sueldo Digital"
							lFolderSXA := .T.
						EndIf
						SXA->(dbSkip())
					Enddo
				EndIf
				
				If !lFolderSXA
					//				 "XA_ALIAS",  "XA_ORDEM",  "XA_DESCRIC",               "XA_DESCSPA",               "XA_DESCENG",              "XA_PROPRI"
					Aadd(aSXACpos,{"SRV", 		cOrdenSXA,   "Libro de Sueldo Digital",  "Libro de Sueldo Digital",  "Libro de Sueldo Digital", "S"})
				EndIf
				
				dbSelectArea("SXB")
				dbSetOrder(1)
				If !SXB->(dbSeek(PADR("S41ARG", Len(SXB->XB_ALIAS))))		
							//		"XB_ALIAS",	"XB_TIPO",		"XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",			"XB_DESCSPA",			"XB_DESCENG",			"XB_CONTEM"
					aAdd(aSXBCpos,{"S41ARG",		"1", 			"01", 		"RE",			"Concepto AFIP", 		"Concepto AFIP", 		"Concepto AFIP", 		"RCC" })
					aAdd(aSXBCpos,{"S41ARG", 	"2", 			"01",   	"01", 			"", 					"",						"",						'GP310SXB("S041","Codigo")' })		
					aAdd(aSXBCpos,{"S41ARG", 	"5",			"01",		"", 			"",						"",						"",						"VAR_IXB" })
				EndIf
	
				/*CREA NUEVOS CAMPOS SX3*/
				nOrden		:= ProxOrdem("SRV") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RV_CONAFIP",10)))
					aAdd(aSX3Cpos,{	"SRV" ,;									// X3_ARQUIVO
									aOrden[1,2] ,;								// X3_ORDEM
									"RV_CONAFIP" ,;								// X3_CAMPO
									"C" ,;											// X3_TIPO
									6 ,;											// X3_TAMANHO
									0 ,;											// X3_DECIMAL
									"Codigo AFIP" ,;								// X3_TITULO
									"Codigo AFIP" ,;								// X3_TITSPA
									"Codigo AFIP" ,;								// X3_TITENG
									"Cod. concepto AFIP" ,;						// X3_DESCRIC
									"Cod. concepto AFIP" ,;						// X3_DESCSPA
									"Cod. concepto AFIP" ,;						// X3_DESCENG
									"" ,;											// X3_PICTURE
									'ValidRCC("S041",M->RV_CONAFIP,1,6)' ,;	// X3_VALID
									"€€€€€€€€€€€€€€" ,;							// X3_USADO
									"" ,;											// X3_RELACAO
									"S41ARG" ,;									// X3_F3
									1 ,;											// X3_NIVEL
									"þA" ,;										// X3_RESERV
									"" ,;											// X3_CHECK
									"" ,;											// X3_TRIGGER
									"" ,;											// X3_PROPRI
									"S" ,;											// X3_BROWSE
									"A" ,;											// X3_VISUAL
									"R" ,;											// X3_CONTEXT
									"" ,;											// X3_OBRIGAT
									"" ,;											// X3_VLDUSER
									"" ,;											// X3_CBOX
									"" ,;											// X3_CBOXSPA
									"" ,;											// X3_CBOXENG
									"" ,;											// X3_PICTVAR
									"" ,;											// X3_WHEN
									"" ,;											// X3_INIBRW
									"" ,;											// X3_GRPSXG
									cOrdenSXA ,;									// X3_FOLDER
									""} )											// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código de concepto de sueldo AFIP.")
					AADD(aHelpSpa,"Código de concepto de sueldo AFIP.")
					AADD(aHelpEng,"Código de concepto de sueldo AFIP.")

					PutSX1Help("P"+"RV_CONAFIP", aHelpPor,aHelpEng,aHelpSpa)
					
					nOrden += 1
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RV_SIPAPOR",10)))
					aAdd(aSX3Cpos,{	"SRV" ,;				// X3_ARQUIVO
									aOrden[1,2] ,;			// X3_ORDEM
									"RV_SIPAPOR" ,;			// X3_CAMPO
									"C" ,;						// X3_TIPO
									1 ,;						// X3_TAMANHO
									0 ,;						// X3_DECIMAL
									"SIPA Ap." ,;				// X3_TITULO
									"SIPA Ap." ,;				// X3_TITSPA
									"SIPA Ap." ,; 			// X3_TITENG
									"SIPA Aportes" ,;			// X3_DESCRIC
									"SIPA Aportes" ,;			// X3_DESCSPA
									"SIPA Aportes" ,;			// X3_DESCENG
									"" ,;						// X3_PICTURE
									'Pertence("SN")' ,;		// X3_VALID
									"€€€€€€€€€€€€€€" ,;		// X3_USADO
									"" ,;						// X3_RELACAO
									"" ,;						// X3_F3
									1 ,;						// X3_NIVEL
									"þA" ,;					// X3_RESERV
									"" ,;						// X3_CHECK
									"" ,;						// X3_TRIGGER
									"" ,;						// X3_PROPRI
									"S" ,;						// X3_BROWSE
									"A" ,;						// X3_VISUAL
									"R"	 ,;						// X3_CONTEXT
									"" ,;						// X3_OBRIGAT
									"" ,;						// X3_VLDUSER
									"S=Si;N=No" ,;			// X3_CBOX
									"S=Si;N=No" ,;			// X3_CBOXSPA
									"S=Si;N=No" ,;			// X3_CBOXENG
									"" ,;						// X3_PICTVAR
									"" ,;						// X3_WHEN
									"" ,;						// X3_INIBRW
									"" ,;						// X3_GRPSXG
									cOrdenSXA	,;				// X3_FOLDER
									""} )						// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"SIPA - Aportes.")
					AADD(aHelpSpa,"SIPA - Aportes.")
					AADD(aHelpEng,"SIPA - Aportes.")

					PutSX1Help("P"+"RV_SIPAPOR", aHelpPor,aHelpEng,aHelpSpa)
					
					nOrden += 1
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RV_SIPACON",10)))
					aAdd(aSX3Cpos,{	"SRV" ,;				// X3_ARQUIVO
									aOrden[1,2] ,;			// X3_ORDEM
									"RV_SIPACON" ,;			// X3_CAMPO
									"C" ,;						// X3_TIPO
									1 ,;						// X3_TAMANHO
									0 ,;						// X3_DECIMAL
									"SIPA Cont." ,;			// X3_TITULO
									"SIPA Cont." ,;			// X3_TITSPA
									"SIPA Cont." ,; 			// X3_TITENG
									"SIPA Contrib." ,;		// X3_DESCRIC
									"SIPA Contrib." ,;		// X3_DESCSPA
									"SIPA Contrib." ,;		// X3_DESCENG
									"" ,;						// X3_PICTURE
									'Pertence("SN")' ,;		// X3_VALID
									"€€€€€€€€€€€€€€" ,;		// X3_USADO
									"" ,;						// X3_RELACAO
									"" ,;						// X3_F3
									1 ,;						// X3_NIVEL
									"þA" ,;					// X3_RESERV
									"" ,;						// X3_CHECK
									"" ,;						// X3_TRIGGER
									"" ,;						// X3_PROPRI
									"S" ,;						// X3_BROWSE
									"A" ,;						// X3_VISUAL
									"R"	 ,;						// X3_CONTEXT
									"" ,;						// X3_OBRIGAT
									"" ,;						// X3_VLDUSER
									"S=Si;N=No" ,;			// X3_CBOX
									"S=Si;N=No" ,;			// X3_CBOXSPA
									"S=Si;N=No" ,;			// X3_CBOXENG
									"" ,;						// X3_PICTVAR
									"" ,;						// X3_WHEN
									"" ,;						// X3_INIBRW
									"" ,;						// X3_GRPSXG
									cOrdenSXA	,;				// X3_FOLDER
									""} )						// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"SIPA - Contribuciones.")
					AADD(aHelpSpa,"SIPA - Contribuciones.")
					AADD(aHelpEng,"SIPA - Contribuciones.")

					PutSX1Help("P"+"RV_SIPACON", aHelpPor,aHelpEng,aHelpSpa)
					
					nOrden += 1
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RV_INSSPOR",10)))
					aAdd(aSX3Cpos,{	"SRV" ,;				// X3_ARQUIVO
									aOrden[1,2] ,;			// X3_ORDEM
									"RV_INSSPOR" ,;			// X3_CAMPO
									"C" ,;						// X3_TIPO
									1 ,;						// X3_TAMANHO
									0 ,;						// X3_DECIMAL
									"INSSJyP Ap." ,;			// X3_TITULO
									"INSSJyP Ap." ,;			// X3_TITSPA
									"INSSJyP Ap." ,; 			// X3_TITENG
									"INSSJyP Aportes." ,;		// X3_DESCRIC
									"INSSJyP Aportes." ,;		// X3_DESCSPA
									"INSSJyP Aportes." ,;		// X3_DESCENG
									"" ,;						// X3_PICTURE
									'Pertence("SN")' ,;		// X3_VALID
									"€€€€€€€€€€€€€€" ,;		// X3_USADO
									"" ,;						// X3_RELACAO
									"" ,;						// X3_F3
									1 ,;						// X3_NIVEL
									"þA" ,;					// X3_RESERV
									"" ,;						// X3_CHECK
									"" ,;						// X3_TRIGGER
									"" ,;						// X3_PROPRI
									"S" ,;						// X3_BROWSE
									"A" ,;						// X3_VISUAL
									"R"	 ,;						// X3_CONTEXT
									"" ,;						// X3_OBRIGAT
									"" ,;						// X3_VLDUSER
									"S=Si;N=No" ,;			// X3_CBOX
									"S=Si;N=No" ,;			// X3_CBOXSPA
									"S=Si;N=No" ,;			// X3_CBOXENG
									"" ,;						// X3_PICTVAR
									"" ,;						// X3_WHEN
									"" ,;						// X3_INIBRW
									"" ,;						// X3_GRPSXG
									cOrdenSXA	,;				// X3_FOLDER
									""} )						// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"INSSJyP - Aportes.")
					AADD(aHelpSpa,"INSSJyP - Aportes.")
					AADD(aHelpEng,"INSSJyP - Aportes.")

					PutSX1Help("P"+"RV_INSSPOR", aHelpPor,aHelpEng,aHelpSpa)
					
					nOrden += 1
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RV_INSSCON",10)))
					aAdd(aSX3Cpos,{	"SRV" ,;				// X3_ARQUIVO
									aOrden[1,2] ,;			// X3_ORDEM
									"RV_INSSCON" ,;			// X3_CAMPO
									"C" ,;						// X3_TIPO
									1 ,;						// X3_TAMANHO
									0 ,;						// X3_DECIMAL
									"INSSJyP Co." ,;			// X3_TITULO
									"INSSJyP Co." ,;			// X3_TITSPA
									"INSSJyP Co." ,; 			// X3_TITENG
									"INSSJyP Contr." ,;		// X3_DESCRIC
									"INSSJyP Contr." ,;		// X3_DESCSPA
									"INSSJyP Contr." ,;		// X3_DESCENG
									"" ,;						// X3_PICTURE
									'Pertence("SN")' ,;		// X3_VALID
									"€€€€€€€€€€€€€€" ,;		// X3_USADO
									"" ,;						// X3_RELACAO
									"" ,;						// X3_F3
									1 ,;						// X3_NIVEL
									"þA" ,;					// X3_RESERV
									"" ,;						// X3_CHECK
									"" ,;						// X3_TRIGGER
									"" ,;						// X3_PROPRI
									"S" ,;						// X3_BROWSE
									"A" ,;						// X3_VISUAL
									"R"	 ,;						// X3_CONTEXT
									"" ,;						// X3_OBRIGAT
									"" ,;						// X3_VLDUSER
									"S=Si;N=No" ,;			// X3_CBOX
									"S=Si;N=No" ,;			// X3_CBOXSPA
									"S=Si;N=No" ,;			// X3_CBOXENG
									"" ,;						// X3_PICTVAR
									"" ,;						// X3_WHEN
									"" ,;						// X3_INIBRW
									"" ,;						// X3_GRPSXG
									cOrdenSXA	,;				// X3_FOLDER
									""} )						// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"INSSJyP – Contribuciones.")
					AADD(aHelpSpa,"INSSJyP – Contribuciones.")
					AADD(aHelpEng,"INSSJyP – Contribuciones.")

					PutSX1Help("P"+"RV_INSSCON", aHelpPor,aHelpEng,aHelpSpa)
					
					nOrden += 1
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RV_OBRSPOR",10)))
					aAdd(aSX3Cpos,{	"SRV" ,;				// X3_ARQUIVO
									aOrden[1,2] ,;			// X3_ORDEM
									"RV_OBRSPOR" ,;			// X3_CAMPO
									"C" ,;						// X3_TIPO
									1 ,;						// X3_TAMANHO
									0 ,;						// X3_DECIMAL
									"Obr Soc Ap." ,;			// X3_TITULO
									"Obr Soc Ap." ,;			// X3_TITSPA
									"Obr Soc Ap." ,; 			// X3_TITENG
									"Obra soc. Aportes" ,;	// X3_DESCRIC
									"Obra soc. Aportes" ,;	// X3_DESCSPA
									"Obra soc. Aportes" ,;	// X3_DESCENG
									"" ,;						// X3_PICTURE
									'Pertence("SN")' ,;		// X3_VALID
									"€€€€€€€€€€€€€€" ,;		// X3_USADO
									"" ,;						// X3_RELACAO
									"" ,;						// X3_F3
									1 ,;						// X3_NIVEL
									"þA" ,;					// X3_RESERV
									"" ,;						// X3_CHECK
									"" ,;						// X3_TRIGGER
									"" ,;						// X3_PROPRI
									"S" ,;						// X3_BROWSE
									"A" ,;						// X3_VISUAL
									"R"	 ,;						// X3_CONTEXT
									"" ,;						// X3_OBRIGAT
									"" ,;						// X3_VLDUSER
									"S=Si;N=No" ,;			// X3_CBOX
									"S=Si;N=No" ,;			// X3_CBOXSPA
									"S=Si;N=No" ,;			// X3_CBOXENG
									"" ,;						// X3_PICTVAR
									"" ,;						// X3_WHEN
									"" ,;						// X3_INIBRW
									"" ,;						// X3_GRPSXG
									cOrdenSXA	,;				// X3_FOLDER
									""} )						// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Obra social - Aportes.")
					AADD(aHelpSpa,"Obra social - Aportes.")
					AADD(aHelpEng,"Obra social - Aportes.")

					PutSX1Help("P"+"RV_OBRSPOR", aHelpPor,aHelpEng,aHelpSpa)
					
					nOrden += 1
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RV_OBRSCON",10)))
					aAdd(aSX3Cpos,{	"SRV" ,;				// X3_ARQUIVO
									aOrden[1,2] ,;			// X3_ORDEM
									"RV_OBRSCON" ,;			// X3_CAMPO
									"C" ,;						// X3_TIPO
									1 ,;						// X3_TAMANHO
									0 ,;						// X3_DECIMAL
									"Obr Soc Co." ,;			// X3_TITULO
									"Obr Soc Co." ,;			// X3_TITSPA
									"Obr Soc Co." ,; 			// X3_TITENG
									"Obra social Contr." ,;	// X3_DESCRIC
									"Obra social Contr." ,;	// X3_DESCSPA
									"Obra social Contr." ,;	// X3_DESCENG
									"" ,;						// X3_PICTURE
									'Pertence("SN")' ,;		// X3_VALID
									"€€€€€€€€€€€€€€" ,;		// X3_USADO
									"" ,;						// X3_RELACAO
									"" ,;						// X3_F3
									1 ,;						// X3_NIVEL
									"þA" ,;					// X3_RESERV
									"" ,;						// X3_CHECK
									"" ,;						// X3_TRIGGER
									"" ,;						// X3_PROPRI
									"S" ,;						// X3_BROWSE
									"A" ,;						// X3_VISUAL
									"R"	 ,;						// X3_CONTEXT
									"" ,;						// X3_OBRIGAT
									"" ,;						// X3_VLDUSER
									"S=Si;N=No" ,;			// X3_CBOX
									"S=Si;N=No" ,;			// X3_CBOXSPA
									"S=Si;N=No" ,;			// X3_CBOXENG
									"" ,;						// X3_PICTVAR
									"" ,;						// X3_WHEN
									"" ,;						// X3_INIBRW
									"" ,;						// X3_GRPSXG
									cOrdenSXA	,;				// X3_FOLDER
									""} )						// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Obra social - Contribuciones.")
					AADD(aHelpSpa,"Obra social - Contribuciones.")
					AADD(aHelpEng,"Obra social - Contribuciones.")

					PutSX1Help("P"+"RV_OBRSCON", aHelpPor,aHelpEng,aHelpSpa)
					
					nOrden += 1
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RV_FONSPOR",10)))
					aAdd(aSX3Cpos,{	"SRV" ,;				// X3_ARQUIVO
									aOrden[1,2] ,;			// X3_ORDEM
									"RV_FONSPOR" ,;			// X3_CAMPO
									"C" ,;						// X3_TIPO
									1 ,;						// X3_TAMANHO
									0 ,;						// X3_DECIMAL
									"F Solid Ap." ,;			// X3_TITULO
									"F Solid Ap." ,;			// X3_TITSPA
									"F Solid Ap." ,; 			// X3_TITENG
									"Fondo Solid Aport." ,;	// X3_DESCRIC
									"Fondo Solid Aport." ,;	// X3_DESCSPA
									"Fondo Solid Aport." ,;	// X3_DESCENG
									"" ,;						// X3_PICTURE
									'Pertence("SN")' ,;		// X3_VALID
									"€€€€€€€€€€€€€€" ,;		// X3_USADO
									"" ,;						// X3_RELACAO
									"" ,;						// X3_F3
									1 ,;						// X3_NIVEL
									"þA" ,;					// X3_RESERV
									"" ,;						// X3_CHECK
									"" ,;						// X3_TRIGGER
									"" ,;						// X3_PROPRI
									"S" ,;						// X3_BROWSE
									"A" ,;						// X3_VISUAL
									"R"	 ,;						// X3_CONTEXT
									"" ,;						// X3_OBRIGAT
									"" ,;						// X3_VLDUSER
									"S=Si;N=No" ,;			// X3_CBOX
									"S=Si;N=No" ,;			// X3_CBOXSPA
									"S=Si;N=No" ,;			// X3_CBOXENG
									"" ,;						// X3_PICTVAR
									"" ,;						// X3_WHEN
									"" ,;						// X3_INIBRW
									"" ,;						// X3_GRPSXG
									cOrdenSXA	,;				// X3_FOLDER
									""} )						// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Fondo Solidario de Redistribución.")
					AADD(aHelpPor,"Aportes.")
					AADD(aHelpSpa,"Fondo Solidario de Redistribución.")
					AADD(aHelpPor,"Aportes.")
					AADD(aHelpEng,"Fondo Solidario de Redistribución.")
					AADD(aHelpPor,"Aportes.")

					PutSX1Help("P"+"RV_FONSPOR", aHelpPor,aHelpEng,aHelpSpa)
					
					nOrden += 1
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RV_FONSCON",10)))
					aAdd(aSX3Cpos,{	"SRV" ,;				// X3_ARQUIVO
									aOrden[1,2] ,;			// X3_ORDEM
									"RV_FONSCON" ,;			// X3_CAMPO
									"C" ,;						// X3_TIPO
									1 ,;						// X3_TAMANHO
									0 ,;						// X3_DECIMAL
									"F Sol Cont." ,;			// X3_TITULO
									"F Sol Cont." ,;			// X3_TITSPA
									"F Sol Cont." ,; 			// X3_TITENG
									"Fondo Solid Contr." ,;	// X3_DESCRIC
									"Fondo Solid Contr." ,;	// X3_DESCSPA
									"Fondo Solid Contr." ,;	// X3_DESCENG
									"" ,;						// X3_PICTURE
									'Pertence("SN")' ,;		// X3_VALID
									"€€€€€€€€€€€€€€" ,;		// X3_USADO
									"" ,;						// X3_RELACAO
									"" ,;						// X3_F3
									1 ,;						// X3_NIVEL
									"þA" ,;					// X3_RESERV
									"" ,;						// X3_CHECK
									"" ,;						// X3_TRIGGER
									"" ,;						// X3_PROPRI
									"S" ,;						// X3_BROWSE
									"A" ,;						// X3_VISUAL
									"R"	 ,;						// X3_CONTEXT
									"" ,;						// X3_OBRIGAT
									"" ,;						// X3_VLDUSER
									"S=Si;N=No" ,;			// X3_CBOX
									"S=Si;N=No" ,;			// X3_CBOXSPA
									"S=Si;N=No" ,;			// X3_CBOXENG
									"" ,;						// X3_PICTVAR
									"" ,;						// X3_WHEN
									"" ,;						// X3_INIBRW
									"" ,;						// X3_GRPSXG
									cOrdenSXA	,;				// X3_FOLDER
									""} )						// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Fondo Solidario de Redistribución.")
					AADD(aHelpPor,"Contribuciones.")
					AADD(aHelpSpa,"Fondo Solidario de Redistribución.")
					AADD(aHelpPor,"Contribuciones.")
					AADD(aHelpEng,"Fondo Solidario de Redistribución.")
					AADD(aHelpPor,"Contribuciones.")

					PutSX1Help("P"+"RV_FONSCON", aHelpPor,aHelpEng,aHelpSpa)
					
					nOrden += 1
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RV_RENAPOR",10)))
					aAdd(aSX3Cpos,{	"SRV" ,;				// X3_ARQUIVO
									aOrden[1,2] ,;			// X3_ORDEM
									"RV_RENAPOR" ,;			// X3_CAMPO
									"C" ,;						// X3_TIPO
									1 ,;						// X3_TAMANHO
									0 ,;						// X3_DECIMAL
									"RENATEA Ap." ,;			// X3_TITULO
									"RENATEA Ap." ,;			// X3_TITSPA
									"RENATEA Ap." ,; 			// X3_TITENG
									"RENATEA Aportes." ,;	// X3_DESCRIC
									"RENATEA Aportes." ,;	// X3_DESCSPA
									"RENATEA Aportes." ,;	// X3_DESCENG
									"" ,;						// X3_PICTURE
									'Pertence("SN")' ,;		// X3_VALID
									"€€€€€€€€€€€€€€" ,;		// X3_USADO
									"" ,;						// X3_RELACAO
									"" ,;						// X3_F3
									1 ,;						// X3_NIVEL
									"þA" ,;					// X3_RESERV
									"" ,;						// X3_CHECK
									"" ,;						// X3_TRIGGER
									"" ,;						// X3_PROPRI
									"S" ,;						// X3_BROWSE
									"A" ,;						// X3_VISUAL
									"R"	 ,;						// X3_CONTEXT
									"" ,;						// X3_OBRIGAT
									"" ,;						// X3_VLDUSER
									"S=Si;N=No" ,;			// X3_CBOX
									"S=Si;N=No" ,;			// X3_CBOXSPA
									"S=Si;N=No" ,;			// X3_CBOXENG
									"" ,;						// X3_PICTVAR
									"" ,;						// X3_WHEN
									"" ,;						// X3_INIBRW
									"" ,;						// X3_GRPSXG
									cOrdenSXA	,;				// X3_FOLDER
									""} )						// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"RENATEA - Aportes")
					AADD(aHelpSpa,"RENATEA - Aportes")
					AADD(aHelpEng,"RENATEA - Aportes")

					PutSX1Help("P"+"RV_RENAPOR", aHelpPor,aHelpEng,aHelpSpa)
					
					nOrden += 1
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RV_RENACON",10)))
					aAdd(aSX3Cpos,{	"SRV" ,;				// X3_ARQUIVO
									aOrden[1,2] ,;			// X3_ORDEM
									"RV_RENACON" ,;			// X3_CAMPO
									"C" ,;						// X3_TIPO
									1 ,;						// X3_TAMANHO
									0 ,;						// X3_DECIMAL
									"RENATEA Co." ,;			// X3_TITULO
									"RENATEA Co." ,;			// X3_TITSPA
									"RENATEA Co." ,; 			// X3_TITENG
									"RENATEA Contribución." ,;	// X3_DESCRIC
									"RENATEA Contribución." ,;	// X3_DESCSPA
									"RENATEA Contribución." ,;	// X3_DESCENG
									"" ,;						// X3_PICTURE
									'Pertence("SN")' ,;		// X3_VALID
									"€€€€€€€€€€€€€€" ,;		// X3_USADO
									"" ,;						// X3_RELACAO
									"" ,;						// X3_F3
									1 ,;						// X3_NIVEL
									"þA" ,;					// X3_RESERV
									"" ,;						// X3_CHECK
									"" ,;						// X3_TRIGGER
									"" ,;						// X3_PROPRI
									"S" ,;						// X3_BROWSE
									"A" ,;						// X3_VISUAL
									"R"	 ,;						// X3_CONTEXT
									"" ,;						// X3_OBRIGAT
									"" ,;						// X3_VLDUSER
									"S=Si;N=No" ,;			// X3_CBOX
									"S=Si;N=No" ,;			// X3_CBOXSPA
									"S=Si;N=No" ,;			// X3_CBOXENG
									"" ,;						// X3_PICTVAR
									"" ,;						// X3_WHEN
									"" ,;						// X3_INIBRW
									"" ,;						// X3_GRPSXG
									cOrdenSXA	,;				// X3_FOLDER
									""} )						// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"RENATEA - Contribuciones")
					AADD(aHelpSpa,"RENATEA - Contribuciones")
					AADD(aHelpEng,"RENATEA - Contribuciones")

					PutSX1Help("P"+"RV_RENACON", aHelpPor,aHelpEng,aHelpSpa)
					
					nOrden += 1
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RV_ASIGCON",10)))
					aAdd(aSX3Cpos,{	"SRV" ,;				// X3_ARQUIVO
									aOrden[1,2] ,;			// X3_ORDEM
									"RV_ASIGCON" ,;			// X3_CAMPO
									"C" ,;						// X3_TIPO
									1 ,;						// X3_TAMANHO
									0 ,;						// X3_DECIMAL
									"Asig Fam Con" ,;			// X3_TITULO
									"Asig Fam Con" ,;			// X3_TITSPA
									"Asig Fam Con" ,; 			// X3_TITENG
									"Asig Fam Contr" ,;	// X3_DESCRIC
									"Asig Fam Contr" ,;	// X3_DESCSPA
									"Asig Fam Contr" ,;	// X3_DESCENG
									"" ,;						// X3_PICTURE
									'Pertence("SN")' ,;		// X3_VALID
									"€€€€€€€€€€€€€€" ,;		// X3_USADO
									"" ,;						// X3_RELACAO
									"" ,;						// X3_F3
									1 ,;						// X3_NIVEL
									"þA" ,;					// X3_RESERV
									"" ,;						// X3_CHECK
									"" ,;						// X3_TRIGGER
									"" ,;						// X3_PROPRI
									"S" ,;						// X3_BROWSE
									"A" ,;						// X3_VISUAL
									"R"	 ,;						// X3_CONTEXT
									"" ,;						// X3_OBRIGAT
									"" ,;						// X3_VLDUSER
									"S=Si;N=No" ,;			// X3_CBOX
									"S=Si;N=No" ,;			// X3_CBOXSPA
									"S=Si;N=No" ,;			// X3_CBOXENG
									"" ,;						// X3_PICTVAR
									"" ,;						// X3_WHEN
									"" ,;						// X3_INIBRW
									"" ,;						// X3_GRPSXG
									cOrdenSXA	,;				// X3_FOLDER
									""} )						// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Asignaciones Familiares.")
					AADD(aHelpPor,"Contribuciones.")
					AADD(aHelpSpa,"Asignaciones Familiares.")
					AADD(aHelpSpa,"Contribuciones.")
					AADD(aHelpEng,"Asignaciones Familiares.")
					AADD(aHelpEng,"Contribuciones.")

					PutSX1Help("P"+"RV_ASIGCON", aHelpPor,aHelpEng,aHelpSpa)
					
					nOrden += 1
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RV_FNECON",10)))
					aAdd(aSX3Cpos,{	"SRV" ,;				// X3_ARQUIVO
									aOrden[1,2] ,;			// X3_ORDEM
									"RV_FNECON" ,;			// X3_CAMPO
									"C" ,;						// X3_TIPO
									1 ,;						// X3_TAMANHO
									0 ,;						// X3_DECIMAL
									"F Nac Emp" ,;			// X3_TITULO
									"F Nac Emp" ,;			// X3_TITSPA
									"F Nac Emp" ,; 			// X3_TITENG
									"Fondo Nac Empleo" ,;	// X3_DESCRIC
									"Fondo Nac Empleo" ,;	// X3_DESCSPA
									"Fondo Nac Empleo" ,;	// X3_DESCENG
									"" ,;						// X3_PICTURE
									'Pertence("SN")' ,;		// X3_VALID
									"€€€€€€€€€€€€€€" ,;		// X3_USADO
									"" ,;						// X3_RELACAO
									"" ,;						// X3_F3
									1 ,;						// X3_NIVEL
									"þA" ,;					// X3_RESERV
									"" ,;						// X3_CHECK
									"" ,;						// X3_TRIGGER
									"" ,;						// X3_PROPRI
									"S" ,;						// X3_BROWSE
									"A" ,;						// X3_VISUAL
									"R"	 ,;						// X3_CONTEXT
									"" ,;						// X3_OBRIGAT
									"" ,;						// X3_VLDUSER
									"S=Si;N=No" ,;			// X3_CBOX
									"S=Si;N=No" ,;			// X3_CBOXSPA
									"S=Si;N=No" ,;			// X3_CBOXENG
									"" ,;						// X3_PICTVAR
									"" ,;						// X3_WHEN
									"" ,;						// X3_INIBRW
									"" ,;						// X3_GRPSXG
									cOrdenSXA	,;				// X3_FOLDER
									""} )						// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Fondo Nacional de Empleo.")
					AADD(aHelpPor,"Contribuciones.")
					AADD(aHelpSpa,"Fondo Nacional de Empleo.")
					AADD(aHelpSpa,"Contribuciones.")
					AADD(aHelpEng,"Fondo Nacional de Empleo.")
					AADD(aHelpEng,"Contribuciones.")

					PutSX1Help("P"+"RV_FNECON", aHelpPor,aHelpEng,aHelpSpa)
					
					nOrden += 1
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RV_ARTCON",10)))
					aAdd(aSX3Cpos,{	"SRV" ,;				// X3_ARQUIVO
									aOrden[1,2] ,;			// X3_ORDEM
									"RV_ARTCON" ,;			// X3_CAMPO
									"C" ,;						// X3_TIPO
									1 ,;						// X3_TAMANHO
									0 ,;						// X3_DECIMAL
									"Ley Riesgo" ,;			// X3_TITULO
									"Ley Riesgo" ,;			// X3_TITSPA
									"Ley Riesgo" ,; 			// X3_TITENG
									"Ley de Riesgo" ,;	// X3_DESCRIC
									"Ley de Riesgo" ,;	// X3_DESCSPA
									"Ley de Riesgo" ,;	// X3_DESCENG
									"" ,;						// X3_PICTURE
									'Pertence("SN")' ,;		// X3_VALID
									"€€€€€€€€€€€€€€" ,;		// X3_USADO
									"" ,;						// X3_RELACAO
									"" ,;						// X3_F3
									1 ,;						// X3_NIVEL
									"þA" ,;					// X3_RESERV
									"" ,;						// X3_CHECK
									"" ,;						// X3_TRIGGER
									"" ,;						// X3_PROPRI
									"S" ,;						// X3_BROWSE
									"A" ,;						// X3_VISUAL
									"R"	 ,;						// X3_CONTEXT
									"" ,;						// X3_OBRIGAT
									"" ,;						// X3_VLDUSER
									"S=Si;N=No" ,;			// X3_CBOX
									"S=Si;N=No" ,;			// X3_CBOXSPA
									"S=Si;N=No" ,;			// X3_CBOXENG
									"" ,;						// X3_PICTVAR
									"" ,;						// X3_WHEN
									"" ,;						// X3_INIBRW
									"" ,;						// X3_GRPSXG
									cOrdenSXA	,;				// X3_FOLDER
									""} )						// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Ley de Riesgos del Trabajo.")
					AADD(aHelpPor,"Contribuciones.")
					AADD(aHelpSpa,"Ley de Riesgos del Trabajo.")
					AADD(aHelpSpa,"Contribuciones.")
					AADD(aHelpEng,"Ley de Riesgos del Trabajo.")
					AADD(aHelpEng,"Contribuciones.")

					PutSX1Help("P"+"RV_ARTCON", aHelpPor,aHelpEng,aHelpSpa)
					
					nOrden += 1
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RV_REDIPOR",10)))
					aAdd(aSX3Cpos,{	"SRV" ,;				// X3_ARQUIVO
									aOrden[1,2] ,;			// X3_ORDEM
									"RV_REDIPOR" ,;			// X3_CAMPO
									"C" ,;						// X3_TIPO
									1 ,;						// X3_TAMANHO
									0 ,;						// X3_DECIMAL
									"Reg Dif" ,;			// X3_TITULO
									"Reg Dif" ,;			// X3_TITSPA
									"Reg Dif" ,; 			// X3_TITENG
									"Reg. Diferen." ,;	// X3_DESCRIC
									"Reg. Diferen." ,;	// X3_DESCSPA
									"Reg. Diferen." ,;	// X3_DESCENG
									"" ,;						// X3_PICTURE
									'Pertence("SN")' ,;		// X3_VALID
									"€€€€€€€€€€€€€€" ,;		// X3_USADO
									"" ,;						// X3_RELACAO
									"" ,;						// X3_F3
									1 ,;						// X3_NIVEL
									"þA" ,;					// X3_RESERV
									"" ,;						// X3_CHECK
									"" ,;						// X3_TRIGGER
									"" ,;						// X3_PROPRI
									"S" ,;						// X3_BROWSE
									"A" ,;						// X3_VISUAL
									"R"	 ,;						// X3_CONTEXT
									"" ,;						// X3_OBRIGAT
									"" ,;						// X3_VLDUSER
									"S=Si;N=No" ,;			// X3_CBOX
									"S=Si;N=No" ,;			// X3_CBOXSPA
									"S=Si;N=No" ,;			// X3_CBOXENG
									"" ,;						// X3_PICTVAR
									"" ,;						// X3_WHEN
									"" ,;						// X3_INIBRW
									"" ,;						// X3_GRPSXG
									cOrdenSXA	,;				// X3_FOLDER
									""} )						// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Regímenes diferenciales - Aportes.")
					AADD(aHelpSpa,"Regímenes diferenciales - Aportes.")
					AADD(aHelpEng,"Regímenes diferenciales - Aportes.")

					PutSX1Help("P"+"RV_REDIPOR", aHelpPor,aHelpEng,aHelpSpa)
					
					nOrden += 1
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RV_REESPOR",10)))
					aAdd(aSX3Cpos,{	"SRV" ,;				// X3_ARQUIVO
									aOrden[1,2] ,;			// X3_ORDEM
									"RV_REESPOR" ,;			// X3_CAMPO
									"C" ,;						// X3_TIPO
									1 ,;						// X3_TAMANHO
									0 ,;						// X3_DECIMAL
									"Reg Espec." ,;			// X3_TITULO
									"Reg Espec." ,;			// X3_TITSPA
									"Reg Espec." ,; 			// X3_TITENG
									"Reg. Especial." ,;	// X3_DESCRIC
									"Reg. Especial." ,;	// X3_DESCSPA
									"Reg. Especial." ,;	// X3_DESCENG
									"" ,;						// X3_PICTURE
									'Pertence("SN")' ,;		// X3_VALID
									"€€€€€€€€€€€€€€" ,;		// X3_USADO
									"" ,;						// X3_RELACAO
									"" ,;						// X3_F3
									1 ,;						// X3_NIVEL
									"þA" ,;					// X3_RESERV
									"" ,;						// X3_CHECK
									"" ,;						// X3_TRIGGER
									"" ,;						// X3_PROPRI
									"S" ,;						// X3_BROWSE
									"A" ,;						// X3_VISUAL
									"R"	 ,;						// X3_CONTEXT
									"" ,;						// X3_OBRIGAT
									"" ,;						// X3_VLDUSER
									"S=Si;N=No" ,;			// X3_CBOX
									"S=Si;N=No" ,;			// X3_CBOXSPA
									"S=Si;N=No" ,;			// X3_CBOXENG
									"" ,;						// X3_PICTVAR
									"" ,;						// X3_WHEN
									"" ,;						// X3_INIBRW
									"" ,;						// X3_GRPSXG
									cOrdenSXA	,;				// X3_FOLDER
									""} )						// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Regímenes especiales - Aportes.")
					AADD(aHelpSpa,"Regímenes especiales - Aportes.")
					AADD(aHelpEng,"Regímenes especiales - Aportes.")

					PutSX1Help("P"+"RV_REESPOR", aHelpPor,aHelpEng,aHelpSpa)
					
					nOrden += 1
				Endif
			EndIf
			If ( cAtu == "08" )
								dbSelectArea("SXB")
				dbSetOrder(1)
				If !SXB->(dbSeek(PADR("S43ARG", Len(SXB->XB_ALIAS))))		
					aAdd(aSXBCpos,{'S43ARG',		"1",		"01",		"DB",			"Cod ImpGan3",	"Cod ImpGan3",	"Cod ImpGan3",	"RCC"})
					aAdd(aSXBCpos,{"S43ARG", 	"2", 		"01",   	"01", 			"Codigo", 		"Codigo",		"Code",		"" })	
					aAdd(aSXBCpos,{"S43ARG", 	"4", 		"01",   	"01", 			"Codigo", 		"Codigo",		"Code",		"SUBSTR(RCC->RCC_CONTEU,1,3)" })	
					aAdd(aSXBCpos,{"S43ARG", 	"4",		"01",		"02", 			"Descricao",			"Descripcion",			"Description",			"SUBSTR(RCC->RCC_CONTEU,4,20)" })
					aAdd(aSXBCpos,{"S43ARG", 	"5",		"01",		"", 				"",						"",				"",					"SUBSTR(RCC->RCC_CONTEU,1,3)" })
					aAdd(aSXBCpos,{"S43ARG", 	"6",		"01",		"", 				"",						"",				"",					'RCC->RCC_CODIGO = "S043"' })
				EndIf			
			
				nOrden		:= ProxOrdem("SRV") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RV_CODIGRN",10)))
					aAdd(aSX3Cpos,{	"SRV"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"RV_CODIGRN"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									3			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Cod Imp Gan3",;					// X3_TITULO
									"Cod Imp Gan3",;					// X3_TITSPA
									"Cod Imp Gan3",; 			    	// X3_TITENG
									"Codigo Imposto Ganancia",;				// X3_DESCRIC
									"Codigo Imposto Ganancia",;				// X3_DESCSPA
									"Codigo Imposto Ganancia",;				// X3_DESCENG
									"@!"		,;						// X3_PICTURE
									'Naovazio() .or. ValidRCC("S043", M-> RV_CODIGRN,1,3)',; 						// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""	,;							// X3_RELACAO
									"S43ARG"	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									"U"	,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;					// X3_CBOX
									""	,;					// X3_CBOXSPA
									""	,;					// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									"C"	,;							// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código de impuesto para formulario anual de ganancias.")
					AADD(aHelpSpa,"Código de impuesto para formulario anual de ganancias.")
					AADD(aHelpEng,"Código de impuesto para formulario anual de ganancias.")

					PutSX1Help("P"+"RV_CODIGRN", aHelpPor,aHelpEng,aHelpSpa)
				Endif
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor, "Lugar que el usuario desea que figure en el Formulario.")
				AADD(aHelpEng, "Lugar que el usuario desea que figure en el Formulario.")
				AADD(aHelpSpa, "Lugar que el usuario desea que figure en el Formulario.")
				PutSX1Help("P"+".GPEM8831.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor, "Fecha que el usuario desea que figure en el Formulario.")
				AADD(aHelpEng, "Fecha que el usuario desea que figure en el Formulario.")
				AADD(aHelpSpa, "Fecha que el usuario desea que figure en el Formulario.")
				PutSX1Help("P"+".GPEM8832.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor, "Cargo y Nombre representante Legal que el usuario desea que figure en el Formulario.")
				AADD(aHelpEng, "Cargo y Nombre representante Legal que el usuario desea que figure en el Formulario.")
				AADD(aHelpSpa, "Cargo y Nombre representante Legal que el usuario desea que figure en el Formulario.")
				PutSX1Help("P"+".GPEM8833.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor, "Declaración jurada A=Anual o F=Final.")
				AADD(aHelpEng, "Declaración jurada A=Anual o F=Final.")
				AADD(aHelpSpa, "Declaración jurada A=Anual o F=Final.")
				PutSX1Help("P"+".GPEM8834.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor, "Tipo declaración O=Original o R=Rectificativa.")
				AADD(aHelpEng, "Tipo declaración O=Original o R=Rectificativa.")
				AADD(aHelpSpa, "Tipo declaración O=Original o R=Rectificativa.")
				PutSX1Help("P"+".GPEM8835.",aHelpPor,aHelpEng,aHelpSpa)
				
				//				"X1_GRUPO",	"X1_ORDEM",	"X1_PERGUNT",											"X1_PERSPA",											"X1_PERENG",									"X1_VARIAVL",		"X1_TIPO",		"X1_TAMANHO",		"X1_DECIMAL",		"X1_PRESEL",		"X1_GSC",		"X1_VALID",				"X1_VAR01",		"X1_DEF01",		"X1_DEFSPA1",		"X1_DEFENG1",		"X1_CNT01",		"X1_VAR02",		"X1_DEF02",		"X1_DEFSPA2",		"X1_DEFENG2",		"X1_CNT02",		"X1_VAR03",		"X1_DEF03",		"X1_DEFSPA3",		"X1_DEFENG3",		"X1_CNT03",		"X1_VAR04",		"X1_DEF04",		"X1_DEFSPA4",		"X1_DEFENG4",		"X1_CNT04",		"X1_VAR05",		"X1_DEF05",		"X1_DEFSPA5",		"X1_DEFENG5",		"X1_CNT05",		"X1_F3",		"X1_PYME",		"X1_GRPSXG",		"X1_HELP",			"X1_PICTURE"
				
				Aadd(aSX1Cpos,{"GPEM883",		"01",			"¿Proceso?",										"¿Proceso?",										"¿Proceso?",										"MV_CH1",			"C",			05,					0,					0,					"G",			"Naovazio()",				"MV_PAR01",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"RCJ",			"S",			"",					".RHPRO.",			""})
				Aadd(aSX1Cpos,{"GPEM883",		"02",			"¿Procedimiento?",								"¿Procedimiento?",								"¿Procedimiento?",								"MV_CH2",			"C",			03,					0,					0,					"G",			"Naovazio()",				"MV_PAR02",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"SRY",			"S",			"",					".RHROT.",			""})
				Aadd(aSX1Cpos,{"GPEM883",		"03",			"¿Periodo?",										"¿Periodo?",										"¿Periodo?",										"MV_CH3",			"C",			06,					0,					0,					"G",			"NaoVazio()",				"MV_PAR03",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"RCH",			"S",			"",					".RHPRO.",			""})
				Aadd(aSX1Cpos,{"GPEM883",		"04",			"¿Numero de Pago?",								"¿Numero de Pago?",								"¿Numero de Pago?",								"MV_CH4",			"C",			02,					0,					0,					"G",			"NaoVazio()",				"MV_PAR04",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"RCH01",		"S",			"",					".RHNPA.",			""})
				Aadd(aSX1Cpos,{"GPEM883",		"05",			"¿De Matricula?",									"¿De Matricula?",									"¿De Matricula?",									"MV_CH5",			"C",			06,					0,					0,					"G",			"",							"MV_PAR02",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"SRA02",		"S",			"",					".RHMATD.",		""})
				Aadd(aSX1Cpos,{"GPEM883",		"06",			"¿A Matricula?",									"¿A Matricula?",									"¿A Matricula?",									"MV_CH6",			"C",			06,					0,					0,					"G",			"NaoVazio()",				"MV_PAR03",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"SRA02",		"S",			"",					".RHMATA.",		""})
				Aadd(aSX1Cpos,{"GPEM883",		"07",			"¿Lugar?",											"¿Lugar?",											"¿Lugar?",											"MV_CH7",			"C",			30,					0,					0,					"G",			"",							"MV_PAR02",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"S",			"",					".GPEM8831.",		""})
				Aadd(aSX1Cpos,{"GPEM883",		"08",			"¿Fecha?",											"¿Fecha?",											"¿Fecha?",											"MV_CH8",			"D",			08,					0,					0,					"G",			"",							"MV_PAR02",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"S",			"",					".GPEM8832.",		""})
				Aadd(aSX1Cpos,{"GPEM883",		"09",			"Cargo y Nombre del representante legal.",	"Cargo y Nombre del representante legal.",	"Cargo y Nombre del representante legal.",	"MV_CH9",			"C",			40,					0,					0,					"G",			"",							"MV_PAR02",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"S",			"",					".GPEM8833.",		""})
				Aadd(aSX1Cpos,{"GPEM883",		"10",			"Declaración jurada.",							"Declaración jurada.",							"Declaración jurada.",							"MV_CHA",			"C",			01,					0,					0,					"C",			"",							"MV_PAR02",		"A=Anual",			"A=Anual",			"A=Anual",			"",					"",					"F=Final",			"F=Final",			"F=Final",			"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"S",			"",					".GPEM8834.",		""})
				Aadd(aSX1Cpos,{"GPEM883",		"11",			"Tipo declaración jurada.",						"Tipo declaración jurada.",						"Tipo declaración jurada.",						"MV_CHB",			"C",			01,					0,					0,					"C",			"",							"MV_PAR02",		"O=Original",		"O=Original",		"O=Original",		"",					"",				"R=Rectificativa","R=Rectificativa",	"R=Rectificativa","",				"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"S",			"",					".GPEM8835.",		""})
				
			EndIf
			
			If ( cAtu == "09" )
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))     
				
				If  SX3->(dbSeek("RB_TIPIR"))
					RecLock("SX3",.F.)	
					X3_VALID := 'Pertence("134")'
					SX3->X3_CBOX:= "1=Sin límite Edad;3=Hasta 18 años;4=No es Dep"
					SX3->X3_CBOXSPA:= "1=Sin límite Edad;3=Hasta 18 años;4=No es Dep"
					SX3->X3_CBOXENG:= "1=Sin límite Edad;3=Hasta 18 años;4=No es Dep"
					MsUnLock("SX3") 
					dbCommit()					
												
					//Recrea la tabla SR8
					X31UpdTable("SRB")
					If __GetX31Error()
						Alert(__GetX31Trace())
					Endif	
					If  ASCAN(aSX3Upds,{|x| x[1]=="RB_TIPIR"})== 0
						aAdd(aSX3Upds,{"RB_TIPIR"})  
					Endif
			
				EndIF
			EndIF
			
							
		Case cPaisLoc== "BOL"
			If ( cAtu == "01" )
			
				nOrden		:= ProxOrdem("RCJ") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0 
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RCJ_VIGVAC",10)))
					aAdd(aSX3Cpos,{	"RCJ" ,;				// X3_ARQUIVO
									aOrden[1,2] ,;			// X3_ORDEM
									"RCJ_VIGVAC" ,;			// X3_CAMPO
									"N" ,;						// X3_TIPO
									9 ,;						// X3_TAMANHO
									5 ,;						// X3_DECIMAL
									"Vig. Ferias " ,;			// X3_TITULO
									"Vig.Vacacion" ,;			// X3_TITSPA
									"Vacation Per" ,; 			// X3_TITENG
									"Vigencia de Ferias" ,;	// X3_DESCRIC
									"Vigencia de Vacaciones" ,;	// X3_DESCSPA
									"Vacation Period" ,;	// X3_DESCENG
									"@E 999.99999" ,;						// X3_PICTURE
									"" ,;		// X3_VALID
									"€€€€€€€€€€€€€€ " ,;		// X3_USADO
									"" ,;						// X3_RELACAO
									"" ,;						// X3_F3
									1 ,;						// X3_NIVEL
									"‡A" ,;					// X3_RESERV
									"" ,;						// X3_CHECK
									"" ,;						// X3_TRIGGER
									"" ,;						// X3_PROPRI
									"N" ,;						// X3_BROWSE
									"A" ,;						// X3_VISUAL
									"R"	 ,;						// X3_CONTEXT
									"" ,;						// X3_OBRIGAT
									"" ,;						// X3_VLDUSER
									"" ,;			// X3_CBOX
									"" ,;			// X3_CBOXSPA
									"" ,;			// X3_CBOXENG
									"" ,;						// X3_PICTVAR
									"" ,;						// X3_WHEN
									"" ,;						// X3_INIBRW
									"" ,;						// X3_GRPSXG
									""	,;				// X3_FOLDER
									""} )						// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Vigencia de Ferias.")
					AADD(aHelpSpa,"Vigencia de Vacaciones.")
					AADD(aHelpEng,"Vacation Period.")

					PutSX1Help("P"+"RCJ_VIGVAC", aHelpPor,aHelpEng,aHelpSpa)
					
					nOrden += 1
				Endif
				
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+ "MV_VACPRO"))
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;					// "X6_FIL"
					"MV_VACPRO",;													//"X6_VAR"
					"C",;															//"X6_TIPO"
					"1=Se calculan proporcionales;",;							//"X6_DESCRIC"
					"1=Se calculan proporcionales;",;							//"X6_DSCSPA"
					"1=Se calculan proporcionales;",;							//"X6_DSCENG"
					"2=No se calculan proporcionales",;						//"X6_DESC2"
					"2=No se calculan proporcionales",;						//"X6_DSCSPA2"
					"2=No se calculan proporcionales",;						//"X6_DSCENG2"
					'',;															//"X6_DESC3"
					'',;															//"X6_DSCSPA3"
					'',;															//"X6_DSCENG3"
					"1",;															//"X6_CONTEUD"
					"1",;															//"X6_CONTSPA"
					"1",;															//"X6_CONTENG"
					"U",;															//"X6_PROPRI"
					""	})															//	"X6_PYME"
				Endif
			EndIf
			If ( cAtu == "02" )
			
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor, "Año para el cual se va a generar la")
				AADD(aHelpPor, "planilla de aguinaldo.")
				AADD(aHelpEng, "Año para el cual se va a generar la")
				AADD(aHelpEng, "planilla de aguinaldo.")
				AADD(aHelpSpa, "Año para el cual se va a generar la")
				AADD(aHelpSpa, "planilla de aguinaldo.")
				PutSX1Help("P"+".GPER8831.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor, "Orden a utilizar en la impresión de la")
				AADD(aHelpPor, "planilla de aguinaldo.")
				AADD(aHelpEng, "Orden a utilizar en la impresión de la")
				AADD(aHelpEng, "planilla de aguinaldo.")
				AADD(aHelpSpa, "Orden a utilizar en la impresión de la")
				AADD(aHelpSpa, "planilla de aguinaldo.")
				PutSX1Help("P"+".GPER8832.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor, "Fecha que el usuario desea que figure")
				AADD(aHelpPor, "en la planilla de aguinaldo.")
				AADD(aHelpEng, "Fecha que el usuario desea que figure")
				AADD(aHelpEng, "en la planilla de aguinaldo.")
				AADD(aHelpSpa, "Fecha que el usuario desea que figure")
				AADD(aHelpSpa, "en la planilla de aguinaldo.")
				PutSX1Help("P"+".GPER8833.",aHelpPor,aHelpEng,aHelpSpa)
			
				Aadd(aSX1Cpos,{"GPER883",		"01",			"¿Proceso?",										"¿Proceso?",										"¿Proceso?",										"MV_CH1",			"C",			05,					0,					0,					"G",			'ExistCpo("RCJ")',				"MV_PAR01",		"",						"",						"",						"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"RCJ",			"S",			"",					".RHPRO.",			""})
				Aadd(aSX1Cpos,{"GPER883",		"02",			"¿De Matricula?",									"¿De Matricula?",									"¿De Matricula?",									"MV_CH2",			"C",			06,					0,					0,					"G",			"",									"MV_PAR02",		"",						"",						"",						"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"SRA02",		"S",			"",					".RHMATD.",		""})
				Aadd(aSX1Cpos,{"GPER883",		"03",			"¿A Matricula?",									"¿A Matricula?",									"¿A Matricula?",									"MV_CH3",			"C",			06,					0,					0,					"G",			"NaoVazio()",						"MV_PAR03",		"",						"",						"",						"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"SRA02",		"S",			"",					".RHMATA.",		""})
				Aadd(aSX1Cpos,{"GPER883",		"04",			"¿Año?",											"¿Año?",											"¿Año?",											"MV_CH4",			"N",			04,					0,					0,					"G",			"NaoVazio()",						"MV_PAR04",		"1=Filial+Matric",   "1=Filial+Matric",	"1=Filial+Matric",	"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"S",			"",					".GPER8831.",		""})
				Aadd(aSX1Cpos,{"GPER883",		"05",			"¿Orden?",											"¿Orden?",											"¿Orden?",											"MV_CH5",			"N",			01,					0,					0,					"C",			"NaoVazio()",						"MV_PAR05",		"1=Filial+Matric",   "1=Filial+Matric",	"1=Filial+Matric",	"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"S",			"",					".GPER8832.",		""})
				Aadd(aSX1Cpos,{"GPER883",		"06",			"¿Fecha?",											"¿Fecha?",											"¿Fecha?",											"MV_CH6",			"D",			08,					0,					0,					"G",			"NaoVazio()",						"MV_PAR06",		"",						"",						"",						"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"S",			"",					".GPER8833.",		""})
				
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+ "MV_PERAGUI"))
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;			//"X6_FIL"
					"MV_PERAGUI",;										//"X6_VAR"
					"C",;													//"X6_TIPO"
					"Periodos que seran considerados en la",;				//"X6_DESCRIC"
					"Periodos que seran considerados en la",;				//"X6_DSCSPA"
					"Periodos que seran considerados en la",;				//"X6_DSCENG"
					"planilla de aguinaldo",;						//"X6_DESC2"
					"planilla de aguinaldo",;						//"X6_DSCSPA2"
					"planilla de aguinaldo",;						//"X6_DSCENG2"
					'',;													//"X6_DESC3"
					'',;													//"X6_DSCSPA3"
					'',;													//"X6_DSCENG3"
					"",;													//"X6_CONTEUD"
					"",;													//"X6_CONTSPA"
					"",;													//"X6_CONTENG"
					"",;													//"X6_PROPRI"
					""	})													//"X6_PYME"
				Endif
				
			EndIf
			If ( cAtu == "03" )
			
				nOrden		:= ProxOrdem("SRA") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0 
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RA_ALFANUM",10)))
					aAdd(aSX3Cpos,{	"SRA" ,;				// X3_ARQUIVO
									aOrden[1,2] ,;			// X3_ORDEM
									"RA_ALFANUM" ,;			// X3_CAMPO
									"C" ,;						// X3_TIPO
									3 ,;						// X3_TAMANHO
									0 ,;						// X3_DECIMAL
									"Alf. Carnet" ,;			// X3_TITULO
									"Alf. Carnet" ,;			// X3_TITSPA
									"Alf. Carnet" ,; 			// X3_TITENG
									"Alfanumérico de Carnet" ,;	// X3_DESCRIC
									"Alfanumérico de Carnet" ,;	// X3_DESCSPA
									"Alfanumérico de Carnet" ,;	// X3_DESCENG
									"@!" ,;						// X3_PICTURE
									"" ,;						// X3_VALID
									"€€€€€€€€€€€€€€ " ,;		// X3_USADO
									"" ,;						// X3_RELACAO
									"" ,;						// X3_F3
									1 ,;						// X3_NIVEL
									"€€" ,;					// X3_RESERV
									"" ,;						// X3_CHECK
									"" ,;						// X3_TRIGGER
									"" ,;						// X3_PROPRI
									"S" ,;						// X3_BROWSE
									"A" ,;						// X3_VISUAL
									"R"	 ,;						// X3_CONTEXT
									"N" ,;						// X3_OBRIGAT
									"" ,;						// X3_VLDUSER
									"" ,;						// X3_CBOX
									"" ,;						// X3_CBOXSPA
									"" ,;						// X3_CBOXENG
									"" ,;						// X3_PICTVAR
									"" ,;						// X3_WHEN
									"" ,;						// X3_INIBRW
									"" ,;						// X3_GRPSXG
									""	,;						// X3_FOLDER
									""} )						// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Alfanumérico de Carnet.")
					AADD(aHelpSpa,"Alfanumérico de Carnet.")
					AADD(aHelpEng,"Alfanumérico de Carnet.")

					PutSX1Help("P"+"RA_ALFANUM", aHelpPor,aHelpEng,aHelpSpa)
					
					nOrden += 1
				Endif
			
			EndIf
		case cPaisLoc== "PAR"
			IF cAtu == "01"
						
				Aadd(aSX1Cpos,{"GPEM882","01",				"Periodo a Informar","Periodo a Informar","Periodo a Informar" ,				 "mv_ch1","C",04,0,0,"G","NaoVazio()"												   ,"mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""   ,"","S","",""})
				Aadd(aSX1Cpos,{"GPEM882","02",				"Filial De ?"	    	, "De Sucursal ?"            ,"Filial De ?"             , "mv_ch2","C",08,0,0,"G",""                                      	   ,"mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","XM0","","S","",""})
				Aadd(aSX1Cpos,{"GPEM882","03",				"Filial Ate ?"          , "A Sucursal ?"             ,"Filial Ate ?"            , "mv_ch3","C",08,0,0,"G","naovazio()"  							   ,"mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","XM0","","S","",""})
				Aadd(aSX1Cpos,{"GPEM882","04",				"Matricula De ?"        , "De Matricula ?"           ,"Matricula De ?"          , "mv_ch4","C",06,0,0,"G",""            							   ,"mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SRA","","S","",""})
				Aadd(aSX1Cpos,{"GPEM882","05",				"Matricula Ate ?"       , "A Matricula ?"            ,"Matricula Ate ?"         , "mv_ch5","C",06,0,0,"G","NaoVazio()"  							   ,"mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SRA","","S","",""})
				Aadd(aSX1Cpos,{"GPEM882","06",				"Situacoes a Imprimir ?", "Situaciones por Imprimir ?","Situacoes a Imprimir ?" , "mv_ch6","C",05,0,0,"G","fSituacao()" 							   ,"mv_par06","","","","","","","","","","","","","","","","","","","","","","","","",""   ,"","S","",""})
				Aadd(aSX1Cpos,{"GPEM882","07",				"Categorias a Imprimir ?","Categoria por Imprimir ? ","Categorias a Imprimir ?" , "mv_ch7","C",15,0,0,"G","fCategoria()"							   ,"mv_par07","","","","","","","","","","","","","","","","","","","","","","","","",""   ,"","S","",""})
				Aadd(aSX1Cpos,{"GPEM882","08","Seleccione la Ruta ?","Seleccione la Ruta ? ","Seleccione la Ruta ?" , "mv_ch8","C",50,0,0,"G","GetDirGPEM()","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","",""   ,"","S","",""})
						
				nOrden		:= ProxOrdem("SRA") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RA_TIEMPL",10)))
					aAdd(aSX3Cpos,{	"SRA"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"RA_TIEMPL"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									1 ,;			// X3_TAMANHO
									0 ,;					// X3_DECIMAL
									"Tipo Emplead",;						// X3_TITULO
									"Tipo Emplead",;						// X3_TITSPA
									"Tipo Emplead",; 			   		// X3_TITENG
									"Tipo de Empleado",;				// X3_DESCRIC
									"Tipo de Empleado",;				// X3_DESCSPA
									"Tipo de Empleado",;				// X3_DESCENG
									"@!"		,;						// X3_PICTURE
									'Pertence("12")'			,;		// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""	,;							// X3_RELACAO
									""	,;						// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"€" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"1=Dependiente;2=Independiente"	,;							// X3_CBOX
									"1=Dependiente;2=Independiente"	,;							// X3_CBOXSPA
									"1=Dependiente;2=Independiente"	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									"1"	,;							// X3_FOLDER
									""})							// X3_PYME
				EndIf
			EndIf
			//---- inicio
		case cPaisLoc== "MEX"	
			If  cAtu == "01"

				/* RA_TIPREG */
				SX3-> (dbSelectArea("SX3")) //Seleccionar definicion de campos -SX3
				SX3-> (dbSetOrder(2)) //Ordenar por indice No. 2
				  			
				nOrden := ProxOrdem("SRA") //Buscar el siguiente consecutivo para agregar los campos a la tabla SRA
				aOrden[1,1] := AllTrim(Str(nORden)) //Convertir a caracter el valor de consecutivo
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.) //Convertir de 100-> A0       
			
				If !SX3->(dbSeek("RA_TIPREG")) // Validar si ya existe un campo con el nombre RA_TIPREG
				
					//         X3_ARQUIVO,	X3_ORDEM,	X3_CAMPO,	X3_TIPO, X3_TAMANHO, X3_DECIMAL, X3_TITULO,		X3_TITSPA,		X3_TITENG,		X3_DESCRIC,		X3_DESCSPA,		X3_DESCENG,		X3_PICTURE,	X3_VALID,						X3_USADO, 		X3_RELACAO,		X3_F3,		X3_NIVEL,	X3_RESERV,		X3_CHECK,	X3_TRIGGER,	X3_PROPRI,	X3_BROWSE,	X3_VISUAL,	X3_CONTEXT,	X3_OBRIGAT,	X3_VLDUSER,	X3_CBOX,	X3_CBOXSPA,		X3_CBOXENG,		X3_PICTVAR,	X3_WHEN,	X3_INIBRW,	X3_GRPSXG,	X3_FOLDER,	X3_PYME})
					aAdd(aSX3Cpos,{"SRA",		aOrden[1,2],	"RA_TIPREG", "C",		 2,			 0,			 "Tipo Regimen",	"Tipo Regimen",	"Tipo Regimen",	"Típo Régimen",	"Típo Régimen",	"Típo Régimen",	"@!",		'ValidRCC("S027",M->RA_TIPREG,1,2)',	"€€€€€€€€€€€€€€ ",	"",				"S27MEX",		0, 			"þA",			"",			"",			"",			"S",			"A",			"R",			"€",			"",			"",			"",				"",				"",			"",			"",			"",			"",			"S"} )
					
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					
					AADD(aHelpPor,"Indicar el tipo de régimen por el cual ")
					AADD(aHelpPor,"se tiene contratado al trabajador, con")
					AADD(aHelpPor,"forme al código publicado en el portal")
					AADD(aHelpPor," del SAT en internet.")
					
					AADD(aHelpSpa,"Indicar el tipo de régimen por el cual ")
					AADD(aHelpSpa,"se tiene contratado al trabajador, con")
					AADD(aHelpSpa,"forme al código publicado en el portal")
					AADD(aHelpSpa," del SAT en internet.")
					
					AADD(aHelpEng,"Indicar el tipo de régimen por el cual ")
					AADD(aHelpEng,"se tiene contratado al trabajador, con")
					AADD(aHelpEng,"forme al código publicado en el portal")
					AADD(aHelpEng," del SAT en internet.")
					
				                                                                                                                    
					PutSX1Help("P"+"RA_TIPREG", aHelpPor,aHelpEng,aHelpSpa)
					nOrden+=1
				EndIF
	 	
			 	/* RA_CLABE */
				aOrden[1,1] := AllTrim(Str(nOrden)) //Convertir a caracter el valor de consecutivo
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.) //Convertir de 100-> A0

				If !SX3->(dbSeek("RA_CLABE")) // Validar si ya existe un campo con el nombre RA_CLABE
				
					//         X3_ARQUIVO,	X3_ORDEM,	X3_CAMPO,	X3_TIPO, X3_TAMANHO, X3_DECIMAL, X3_TITULO,	X3_TITSPA,	X3_TITENG,	X3_DESCRIC,				X3_DESCSPA,				X3_DESCENG,				X3_PICTURE,	X3_VALID,	X3_USADO, 				X3_RELACAO,		X3_F3,	X3_NIVEL,	X3_RESERV,	X3_CHECK,	X3_TRIGGER,	X3_PROPRI,	X3_BROWSE,	X3_VISUAL,	X3_CONTEXT,	X3_OBRIGAT,	X3_VLDUSER,	X3_CBOX,	X3_CBOXSPA,		X3_CBOXENG,		X3_PICTVAR,	X3_WHEN,	X3_INIBRW,	X3_GRPSXG,	X3_FOLDER,	X3_PYME})
					aAdd(aSX3Cpos,{"SRA",		aOrden[1,2],	"RA_CLABE", "C",		 18,			 0,			 "CLABE",		"CLABE",		"CLABE",		"CLABE depósito bancario",	"CLABE depósito bancario",	"CLABE depósito bancario",	"@!",		"",			"€€€€€€€€€€€€€€ ",			"",				"",		0, 			"þA",		"",			"",			"",			"N",			"A",			"R",			"",			"",			"",			"",				"",				"",			"",			"",			"",			"",			"S"} )
					
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					
					AADD(aHelpPor,"Indicar la CLABE para el depósito banc")
					AADD(aHelpPor,"ario, adicional a la cuenta de depósit")
					AADD(aHelpPor,"o.")
					
					AADD(aHelpSpa,"Indicar la CLABE para el depósito banc")
					AADD(aHelpSpa,"ario, adicional a la cuenta de depósit")
					AADD(aHelpSpa,"o.")
					
					AADD(aHelpEng,"Indicar la CLABE para el depósito banc")
					AADD(aHelpEng,"ario, adicional a la cuenta de depósit")
					AADD(aHelpEng,"o.")
				                                                                                                                    
					PutSX1Help("P"+"RA_CLABE", aHelpPor,aHelpEng,aHelpSpa)
					nOrden+=1
				EndIF
		
				/* RA_TIPCON */
				aOrden[1,1] := AllTrim(Str(nOrden)) //Convertir a caracter el valor de consecutivo
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.) //Convertir de 100-> A0
				
				If !SX3->(dbSeek("RA_TIPCON")) // Validar si ya existe un campo con el nombre RA_TIPCON
				
					//         X3_ARQUIVO,	X3_ORDEM,	X3_CAMPO,	X3_TIPO, X3_TAMANHO, X3_DECIMAL, X3_TITULO,		X3_TITSPA,		X3_TITENG,		X3_DESCRIC,			X3_DESCSPA,			X3_DESCENG,			X3_PICTURE,	X3_VALID,										X3_USADO, 				X3_RELACAO,		X3_F3,		X3_NIVEL,	X3_RESERV,	X3_CHECK,	X3_TRIGGER,	X3_PROPRI,	X3_BROWSE,	X3_VISUAL,	X3_CONTEXT,	X3_OBRIGAT,	X3_VLDUSER,	X3_CBOX,	X3_CBOXSPA,		X3_CBOXENG,		X3_PICTVAR,	X3_WHEN,	X3_INIBRW,	X3_GRPSXG,	X3_FOLDER,	X3_PYME})
					aAdd(aSX3Cpos,{"SRA",		aOrden[1,2],	"RA_TIPCON", "C",		 2,			 0,			 "Tipo Contrat",	"Tipo Contrat",		"Tipo Contrat",		"Tipo Contrato SAT",		"Tipo Contrato SAT",		"Tipo Contrato SAT",		"@!",		'VALIDRCC("S028",M->RA_TIPCON,1,2) .AND. NAOVAZIO()',	"€€€€€€€€€€€€€€ ",			"",				"S28MEX",		0, 			"þA",			"",			"",			"",			"S",			"A",			"R",			"",			"",			"",			"",				"",				"",			"",			"",			"",			"",			"S"} )
					
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					
					AADD(aHelpPor,"Indicar el Tipo de Contrato de acuerdo")
					AADD(aHelpPor," al código publicado en el portal del ")
					AADD(aHelpPor,"SAT in internet.")
					
					AADD(aHelpSpa,"Indicar el Tipo de Contrato de acuerdo")
					AADD(aHelpSpa," al código publicado en el portal del ")
					AADD(aHelpSpa,"SAT in internet.")
					
					AADD(aHelpEng,"Indicar el Tipo de Contrato de acuerdo")
					AADD(aHelpEng," al código publicado en el portal del ")
					AADD(aHelpEng,"SAT in internet.")
				                                                                                                                    
					PutSX1Help("P"+"RA_TIPCON", aHelpPor,aHelpEng,aHelpSpa)
					nOrden+=1
				EndIf

				/* RA_PAIS */
				aOrden[1,1] := AllTrim(Str(nOrden)) //Convertir a caracter el valor de consecutivo
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.) //Convertir de 100-> A0
				
				If !SX3->(dbSeek("RA_PAIS")) // Validar si ya existe un campo con el nombre RA_PAIS
				
					//         X3_ARQUIVO,	X3_ORDEM,	X3_CAMPO,	X3_TIPO, X3_TAMANHO, X3_DECIMAL, X3_TITULO,		X3_TITSPA,		X3_TITENG,		X3_DESCRIC,		X3_DESCSPA,		X3_DESCENG,		X3_PICTURE,	X3_VALID,						X3_USADO, 				X3_RELACAO,		X3_F3,		X3_NIVEL,	X3_RESERV,	X3_CHECK,	X3_TRIGGER,	X3_PROPRI,	X3_BROWSE,	X3_VISUAL,	X3_CONTEXT,	X3_OBRIGAT,	X3_VLDUSER,	X3_CBOX,	X3_CBOXSPA,		X3_CBOXENG,		X3_PICTVAR,	X3_WHEN,	X3_INIBRW,	X3_GRPSXG,	X3_FOLDER,	X3_PYME})
					aAdd(aSX3Cpos,{"SRA",		aOrden[1,2],	"RA_PAIS", 	"C",		 3,			 0,			 "País",	  		"País",			"País",			"País",			"País",			"País",			"@!",		'EXISTCPO("SX5","BH"+M->RA_PAIS) ',	"€€€€€€€€€€€€€€ ",			"",				"BH",		0, 			"þA",		"",			"",			"",			"N",			"A",			"R",			"€",			"",			"",			"",				"",				"",			"",			"",			"",			"1",			"S"} )
					
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					
					AADD(aHelpPor,"Indicar el país en el que vive el traba")
					AADD(aHelpPor,"jador")
								
					AADD(aHelpSpa,"Indicar el país en el que vive el traba")
					AADD(aHelpSpa,"jador")
					
					AADD(aHelpEng,"Indicar el país en el que vive el traba")
					AADD(aHelpEng,"jador")
				                                                                                                                    
					PutSX1Help("P"+"RA_PAIS", aHelpPor,aHelpEng,aHelpSpa)
					nOrden+=1
				EndIf
		
		 		/* RA_PORSUB */
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				If  !SX3->(dbseek(PADR("RA_PORSUB",10)))
					aAdd(aSX3Cpos,{	"SRA"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"RA_PORSUB"	,;					// X3_CAMPO
									"N"			,;					// X3_TIPO
									6			,;					// X3_TAMANHO
									2			,;					// X3_DECIMAL
									"% Subcontrat",;					// X3_TITULO
									"% Subcontrat",;					// X3_TITSPA
									"% Subcontrat",; 			    	// X3_TITENG
									"Porcentaje Subcontratacio",;				// X3_DESCRIC
									"Porcentaje Subcontratacio",;				// X3_DESCSPA
									"Porcentaje Subcontratacio",;				// X3_DESCENG
									"999.99"		,;						// X3_PICTURE
									"IIf(M->RA_PORSUB >= 0 .And. M->RA_PORSUB <= 100, .T., .F.)"			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;					// X3_CBOX
									""	,;					// X3_CBOXSPA
									""	,;					// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Remuneración Personal Eventual.")
					AADD(aHelpSpa,"Remuneración Personal Eventual.")
					AADD(aHelpEng,"Remuneración Personal Eventual.")

					PutSX1Help("P"+"RA_PORSUB", aHelpPor,aHelpEng,aHelpSpa)
					nOrden+=1									
				Endif
				
				/* RA_RFCLAB */				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				If  !SX3->(dbseek(PADR("RA_RFCLAB",10)))
					aAdd(aSX3Cpos,{	"SRA"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"RA_RFCLAB"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									13			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"RFC Subcontratante",;			// X3_TITULO
									"RFC Subcontratante",;			// X3_TITSPA
									"RFC Subcontratante",; 			// X3_TITENG
									"RFC Subcontratante",;			// X3_DESCRIC
									"RFC Subcontratante",;			// X3_DESCSPA
									"RFC Subcontratante",;			// X3_DESCENG
									"@!"		,;						// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									0	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;					// X3_CBOX
									""	,;					// X3_CBOXSPA
									""	,;					// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					
					AADD(aHelpPor,"En caso de que el empleado este sub")
					AADD(aHelpPor,"contratado por otra empresa, indica")
					AADD(aHelpPor,"r el RF de esta empresa. Si el empl")
					AADD(aHelpPor,"eado labora para la misma empresa ")
					AADD(aHelpPor,"emisora del recibo, hay que poner ")
					AADD(aHelpPor,"el RFC del patrón.")
					
					AADD(aHelpSpa,"En caso de que el empleado este sub")
					AADD(aHelpSpa,"contratado por otra empresa, indica")
					AADD(aHelpSpa,"r el RF de esta empresa. Si el empl")
					AADD(aHelpSpa,"eado labora para la misma empresa ")
					AADD(aHelpSpa,"emisora del recibo, hay que poner ")
					AADD(aHelpSpa,"el RFC del patrón.")
					
					AADD(aHelpEng,"En caso de que el empleado este sub")
					AADD(aHelpEng,"contratado por otra empresa, indica")
					AADD(aHelpEng,"r el RF de esta empresa. Si el empl")
					AADD(aHelpEng,"eado labora para la misma empresa ")
					AADD(aHelpEng,"emisora del recibo, hay que poner ")
					AADD(aHelpEng,"el RFC del patrón.")
					
					PutSX1Help("P"+"RA_RFCLAB", aHelpPor,aHelpEng,aHelpSpa)
					nOrden+=1
				EndIf
					
				/* RCJ_PERIOD */
				aOrden      := {{0,""},{0,""},{0,""}}
				nOrden      := 0  
				            
				nOrden := ProxOrdem("RCJ") //Buscar el siguiente consecutivo para agregar los campos a la tabla RCJ
				aOrden[1,1] := AllTrim(Str(nORden)) //Convertir a caracter el valor de consecutivo
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.) //Convertir de 100-> A0
					
				If !SX3->(dbSeek("RCJ_PERIOD")) // Validar si ya existe un campo con el nombre RCJ_PERIOD
				
					//         X3_ARQUIVO,	X3_ORDEM,	X3_CAMPO,		X3_TIPO, X3_TAMANHO, X3_DECIMAL, X3_TITULO,		X3_TITSPA,		X3_TITENG,		X3_DESCRIC,		X3_DESCSPA,		X3_DESCENG,		X3_PICTURE,	X3_VALID,							X3_USADO, 			X3_RELACAO,		X3_F3,		X3_NIVEL,	X3_RESERV,		X3_CHECK,	X3_TRIGGER,	X3_PROPRI,	X3_BROWSE,	X3_VISUAL,	X3_CONTEXT,	X3_OBRIGAT,	X3_VLDUSER,	X3_CBOX,	X3_CBOXSPA,		X3_CBOXENG,		X3_PICTVAR,	X3_WHEN,	X3_INIBRW,	X3_GRPSXG,	X3_FOLDER,	X3_PYME})
					aAdd(aSX3Cpos,{"RCJ",		aOrden[1,2],	"RCJ_PERIOD", 	"C",		 2,			 0,			 "Periodicidad",	"Periodicidad",		"Periodicidad",		"Periodicidad",		"Periodicidad",		"Periodicidad",		"@!",		'ValidRCC("S029",M->RCJ_PERIOD,1,2)',		"€€€€€€€€€€€€€€ ",		"",				"S29MEX",		0, 			"þA",			"",			"",			"",			"S",			"A",			"R",			"€",			"",			"",			"",				"",				"",			"",			"",			"",			"",			"S"} )
					
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					
					AADD(aHelpPor,"Forma en que se establece el pago del ")
					AADD(aHelpPor,"salario: diario, semanal, quincenal, ")
					AADD(aHelpPor,"catorcenal, mensual, bimestral, unidad")
					AADD(aHelpPor," de obra, comisión, precio alzado, etc")
					AADD(aHelpPor,". conforme al código publicado en el p")
					AADD(aHelpPor,"ortal del SAT en internet.")
					
					AADD(aHelpSpa,"Forma en que se establece el pago del ")
					AADD(aHelpSpa,"salario: diario, semanal, quincenal, ")
					AADD(aHelpSpa,"catorcenal, mensual, bimestral, unidad")
					AADD(aHelpSpa," de obra, comisión, precio alzado, etc")
					AADD(aHelpSpa,". conforme al código publicado en el p")
					AADD(aHelpSpa,"ortal del SAT en internet.")
					
					AADD(aHelpEng,"Forma en que se establece el pago del ")
					AADD(aHelpEng,"salario: diario, semanal, quincenal, ")
					AADD(aHelpEng,"catorcenal, mensual, bimestral, unidad")
					AADD(aHelpEng," de obra, comisión, precio alzado, etc")
					AADD(aHelpEng,". conforme al código publicado en el p")
					AADD(aHelpEng,"ortal del SAT en internet.")
					                                                                                                               
					PutSX1Help("P"+"RCJ_PERIOD", aHelpPor,aHelpEng,aHelpSpa)
					nOrden+=1
				EndIF

				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
					
				If  !SX3->(dbseek(PADR("RCJ_ORIREC",10)))
				aAdd(aSX3Cpos,{	"RCJ"		,;					// X3_ARQUIVO
								aOrden[1,2]	,;					// X3_ORDEM
								"RCJ_ORIREC"	,;					// X3_CAMPO
								"C"			,;					// X3_TIPO
								2			,;					// X3_TAMANHO
								0			,;					// X3_DECIMAL
								"Origen Recurso",;					// X3_TITULO
								"Origen Recurso",;					// X3_TITSPA
								"Origen Recurso",; 			    	// X3_TITENG
								"Origen Recursos",;				// X3_DESCRIC
								"Origen Recursos",;				// X3_DESCSPA
								"Origen Recursos",;				// X3_DESCENG
								"@!"		,;						// X3_PICTURE
								'Vazio() .Or. ValidRCC("S035",M->RCJ_ORIREC,1,2)',;	// X3_VALID
								"€€€€€€€€€€€€€€ "	,;				// X3_USADO
								""	,;							// X3_RELACAO
								"S35MEX"	,;							// X3_F3
								0	,;							// X3_NIVEL
								"þA",;							// X3_RESERV
								""	,;							// X3_CHECK
								""	,;							// X3_TRIGGER
								""	,;							// X3_PROPRI
								"N" ,;							// X3_BROWSE
								"A"	,;							// X3_VISUAL
								"R"	,;							// X3_CONTEXT
								"" 	,;							// X3_OBRIGAT
								""	,;							// X3_VLDUSER
								""	,;					// X3_CBOX
								""	,;					// X3_CBOXSPA
								""	,;					// X3_CBOXENG
								""	,;							// X3_PICTVAR
								""	,;							// X3_WHEN
								""	,;							// X3_INIBRW
								""	,;							// X3_GRPSXG
								""	,;							// X3_FOLDER
								""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					//35 caracteres
					AADD(aHelpPor,"")
					AADD(aHelpSpa,"")
					AADD(aHelpEng,"")
					
					PutSX1Help("P"+"RCJ_ORIREC", aHelpPor,aHelpEng,aHelpSpa)
					nOrden += 1
				Else
					If SX3->X3_VALID != 'Vazio() .Or. ValidRCC("S035",M->RCJ_ORIREC,1,2)'
						RecLock("SX3",.F.)          
							SX3->X3_VALID:= 'Vazio() .Or. ValidRCC("S035",M->RCJ_ORIREC,1,2)'
						MsUnLock("SX3") 
						dbCommit()
					EndIf
				EndIf
					
				/* RJ_RIESGO */
				aOrden      := {{0,""},{0,""},{0,""}}
				nOrden      := 0 
			
				nOrden := ProxOrdem("SRJ") //Buscar el siguiente consecutivo para agregar los campos a la tabla SRJ
				aOrden[1,1] := AllTrim(Str(nORden)) //Convertir a caracter el valor de consecutivo
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.) //Convertir de 100-> A0
			
				If !SX3->(dbSeek("RJ_RIESGO")) // Validar si ya existe un campo con el nombre RJ_RIESGO
				
					//         X3_ARQUIVO,	X3_ORDEM,	X3_CAMPO,	X3_TIPO, X3_TAMANHO, X3_DECIMAL, X3_TITULO,		X3_TITSPA,		X3_TITENG,		X3_DESCRIC,			X3_DESCSPA,			X3_DESCENG,			X3_PICTURE,	X3_VALID,							X3_USADO, 			X3_RELACAO,		X3_F3,		X3_NIVEL,	X3_RESERV,		X3_CHECK,	X3_TRIGGER,	X3_PROPRI,	X3_BROWSE,	X3_VISUAL,	X3_CONTEXT,	X3_OBRIGAT,	X3_VLDUSER,	X3_CBOX,	X3_CBOXSPA,		X3_CBOXENG,		X3_PICTVAR,	X3_WHEN,	X3_INIBRW,	X3_GRPSXG,	X3_FOLDER,	X3_PYME})
					aAdd(aSX3Cpos,{"SRJ",		aOrden[1,2],	"RJ_RIESGO", 	"C",		 1,			 0,			 "Riesgo",		"Riesgo",			"Riesgo",			"Riesgo del puesto",		"Riesgo del puesto",		"Riesgo del puesto ",	"@!",		'ValidRCC("S030",M->RJ_RIESGO,1,1)',		"€€€€€€€€€€€€€€ ",		"",				"S30MEX",		0, 			"þA",			"",			"",			"",			"S",			"A",			"R",			"",			"",			"",			"",				"",				"",			"",			"",			"",			"",			"S"} )
					
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					
					AADD(aHelpPor,"Clave conforme a la Clase en que deben")
					AADD(aHelpPor," inscribirse los patrones, de acuerdo a")
					AADD(aHelpPor," las actividades que desempeñan sus tra")
					AADD(aHelpPor,"bajadores, según lo previsto en el art")
					AADD(aHelpPor,"ículo 196 del Reglamento en Materia de")
					AADD(aHelpPor," Afiliación Clasificación de Empresas, ")
					AADD(aHelpPor,"Recaudación y Fiscalización. Catálogo ")
					AADD(aHelpPor,"conforme al código publicado en el por")
					AADD(aHelpPor," tal del SAT en internet.")
					
					AADD(aHelpSpa,"Clave conforme a la Clase en que deben")
					AADD(aHelpSpa," inscribirse los patrones, de acuerdo a")
					AADD(aHelpSpa," las actividades que desempeñan sus tra")
					AADD(aHelpSpa,"bajadores, según lo previsto en el art")
					AADD(aHelpSpa,"ículo 196 del Reglamento en Materia de")
					AADD(aHelpSpa," Afiliación Clasificación de Empresas, ")
					AADD(aHelpSpa,"Recaudación y Fiscalización. Catálogo ")
					AADD(aHelpSpa,"conforme al código publicado en el por")
					AADD(aHelpSpa," tal del SAT en internet.")
					
					AADD(aHelpEng,"Clave conforme a la Clase en que deben")
					AADD(aHelpEng," inscribirse los patrones, de acuerdo a")
					AADD(aHelpEng," las actividades que desempeñan sus tra")
					AADD(aHelpEng,"bajadores, según lo previsto en el art")
					AADD(aHelpEng,"ículo 196 del Reglamento en Materia de")
					AADD(aHelpEng," Afiliación Clasificación de Empresas, ")
					AADD(aHelpEng,"Recaudación y Fiscalización. Catálogo ")
					AADD(aHelpEng,"conforme al código publicado en el por")
					AADD(aHelpEng," tal del SAT en internet.")
						                                                                                                                    
					PutSX1Help("P"+"RJ_RIESGO", aHelpPor,aHelpEng,aHelpSpa)
					nOrden += 1
				EndIF

				/* RV_TIPSAT */
				aOrden      := {{0,""},{0,""},{0,""}}
				nOrden      := 0  
			 	
				nOrden := ProxOrdem("SRV") //Buscar el siguiente consecutivo para agregar los campos a la tabla SRV
				aOrden[1,1] := AllTrim(Str(nORden)) //Convertir a caracter el valor de consecutivo
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.) //Convertir de 100-> A0
			
				If !SX3->(dbSeek("RV_TIPSAT")) // Validar si ya existe un campo con el nombre RJ_RIESGO
				
					//         X3_ARQUIVO,	X3_ORDEM,	X3_CAMPO,	X3_TIPO, X3_TAMANHO, X3_DECIMAL, X3_TITULO,		X3_TITSPA,		X3_TITENG,		X3_DESCRIC,			X3_DESCSPA,			X3_DESCENG,			X3_PICTURE,	X3_VALID,							X3_USADO, 			X3_RELACAO,		X3_F3,		X3_NIVEL,	X3_RESERV,		X3_CHECK,	X3_TRIGGER,	X3_PROPRI,	X3_BROWSE,	X3_VISUAL,	X3_CONTEXT,	X3_OBRIGAT,	X3_VLDUSER,	X3_CBOX,	X3_CBOXSPA,		X3_CBOXENG,		X3_PICTVAR,	X3_WHEN,	X3_INIBRW,	X3_GRPSXG,	X3_FOLDER,	X3_PYME})
					aAdd(aSX3Cpos,{"SRV",		aOrden[1,2],	"RV_TIPSAT", 	"C",		 4,			 0,			 "Tipo SAT",		"Tipo SAT",		"Tipo SAT",		"Tipo Concepto SAT",	"Tipo Concepto SAT",	"Tipo Concepto SAT",	"@!",		'ValidRCC("S031",M->RV_TIPSAT,1,4)',		"€€€€€€€€€€€€€€ ",		"",				"S31MEX",		0, 			"þA",			"",			"",			"",			"S",			"A",			"R",			"",			"",			"",			"",				"",				"",			"",			"",			"",			"",			"S"} )
					
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					
					AADD(aHelpPor,"Clave agrupadora del concepto conforme")
					AADD(aHelpPor," al código publicado en el portal del ")
					AADD(aHelpPor,"SAT en internet.")
					
					AADD(aHelpSpa,"Clave agrupadora del concepto conforme")
					AADD(aHelpSpa," al código publicado en el portal del ")
					AADD(aHelpSpa,"SAT en internet.")
					
					AADD(aHelpEng,"Clave agrupadora del concepto conforme")
					AADD(aHelpEng," al código publicado en el portal del ")
					AADD(aHelpEng,"SAT en internet.")
				                                                                                                                    
					PutSX1Help("P"+"RV_TIPSAT", aHelpPor,aHelpEng,aHelpSpa)
					nOrden += 1
				EndIF
		
				/* RCM_TIPSAT */
				aOrden      := {{0,""},{0,""},{0,""}}
				nOrden      := 0

				nOrden := ProxOrdem("RCM") //Buscar el siguiente consecutivo para agregar los campos a la tabla RCM
				aOrden[1,1] := AllTrim(Str(nORden)) //Convertir a caracter el valor de consecutivo
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.) //Convertir de 100-> A0
				
				If !SX3->(dbSeek("RCM_TIPSAT")) // Validar si ya existe un campo con el nombre RCM_TIPSAT
				
					//          X3_ARQUIVO,	  X3_ORDEM,	   X3_CAMPO,		X3_TIPO, X3_TAMANHO, X3_DECIMAL, X3_TITULO,		X3_TITSPA,		X3_TITENG,		X3_DESCRIC,			X3_DESCSPA,			X3_DESCENG,			X3_PICTURE,	X3_VALID,							X3_USADO, 			X3_RELACAO,		X3_F3,		X3_NIVEL,	X3_RESERV,		X3_CHECK,	X3_TRIGGER,	X3_PROPRI,	X3_BROWSE,	X3_VISUAL,	X3_CONTEXT,	X3_OBRIGAT,	X3_VLDUSER,	X3_CBOX,	X3_CBOXSPA,		X3_CBOXENG,		X3_PICTVAR,	X3_WHEN,	X3_INIBRW,	X3_GRPSXG,	X3_FOLDER,	X3_PYME})
					aAdd(aSX3Cpos,{"RCM",		aOrden[1,2],	"RCM_TIPSAT", 	"C",		 2,			 0,			 "Tipo SAT",		"Tipo SAT",		"Tipo SAT",		"Tipo Ausentismo SAT",	"Tipo Ausentismo SAT",	"Tipo Ausentismo SAT",	"@!",		'ValidRCC("S032",M->RCM_TIPSAT,1,2)',		"€€€€€€€€€€€€€€ ",		"",				"S32MEX",		0, 			"þA",			"",			"",			"",			"S",			"A",			"R",			"",			"",			"",			"",				"",				"",			"",			"",			"",			"",			"S"} )
						
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					
					AADD(aHelpPor,"Clave agrupadora del ausentismo confor")
					AADD(aHelpPor,"me al código publicado en el portal de")
					AADD(aHelpPor,"l SAT en internet.")
					
					AADD(aHelpSpa,"Clave agrupadora del ausentismo confor")
					AADD(aHelpSpa,"me al código publicado en el portal de")
					AADD(aHelpSpa,"l SAT en internet.")
					
					AADD(aHelpEng,"Clave agrupadora del ausentismo confor")
					AADD(aHelpEng,"me al código publicado en el portal de")
					AADD(aHelpEng,"l SAT en internet.")
				                                                                                                                    
					PutSX1Help("P"+"", aHelpPor,aHelpEng,aHelpSpa)
					nOrden += 1
				Else
					If SX3->X3_TAMANHO != 2
		                RecLock("SX3",.F.)          
		                	SX3->X3_TAMANHO:= 2
		                	SX3->X3_VALID  := 'ValidRCC("S032",M->RCM_TIPSAT,1,2)'
		                MsUnLock("SX3") 
		                dbCommit()                                                                     
		                                                                                                                                                            
		                //Recrea la tabla RCM
		                X31UpdTable("RCM")
		                If __GetX31Error()
		                	Alert(__GetX31Trace())
		                Endif     
		                If  ASCAN(aSX3Upds,{|x| x[1]=="RCM_TIPSAT"})== 0
		                	aAdd(aSX3Upds,{"RCM_TIPSAT"})  
		                Endif
					EndIf
		        EndIf
				
				/* A6_TIPSAT */
				SX3-> (dbSelectArea("SX3"))
				SX3-> (dbSetOrder(2)) //Ordenar por indice No. 2
				
				aOrden      := {{0,""},{0,""},{0,""}}
				nOrden      := 0
				
				nOrden := ProxOrdem("SA6") //Buscar el siguiente consecutivo para agregar los campos a la tabla SA6
				aOrden[1,1] := AllTrim(Str(nORden)) //Convertir a caracter el valor de consecutivo
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.) //Convertir de 100-> A0
		
				If !SX3->(dbSeek("A6_TIPSAT")) // Validar si ya existe un campo con el nombre A6_TIPSAT
				
					//         X3_ARQUIVO,	X3_ORDEM,	X3_CAMPO,	X3_TIPO, X3_TAMANHO, X3_DECIMAL, X3_TITULO,		X3_TITSPA,		X3_TITENG,		X3_DESCRIC,		X3_DESCSPA,		X3_DESCENG,		X3_PICTURE,	X3_VALID,							X3_USADO, 			X3_RELACAO,		X3_F3,		X3_NIVEL,	X3_RESERV,		X3_CHECK,	X3_TRIGGER,	X3_PROPRI,	X3_BROWSE,	X3_VISUAL,	X3_CONTEXT,	X3_OBRIGAT,	X3_VLDUSER,	X3_CBOX,	X3_CBOXSPA,		X3_CBOXENG,		X3_PICTVAR,	X3_WHEN,	X3_INIBRW,	X3_GRPSXG,	X3_FOLDER,	X3_PYME})
					aAdd(aSX3Cpos,{"SA6",		aOrden[1,2],	"A6_TIPSAT", 	"C",		 3,			 0,			 "Tipo SAT",		"Tipo SAT",		"Tipo SAT",		"Tipo Banco SAT",	"Tipo Banco SAT",	"Tipo Banco SAT",	"@!",		'ValidRCC("S033",M->A6_TIPSAT,1,3)	',		"€€€€€€€€€€€€€€ ",		"",				"S33MEX",		0, 			"þA",			"",			"",			"",			"S",			"A",			"R",			"€",			"",			"",			"",				"",				"",			"",			"",			"",			"",			"S"} )
					
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					
					AADD(aHelpPor,"Clave agrupadora del banco conforme al ")
					AADD(aHelpPor,"código publicado en el portal del SAT")
					AADD(aHelpPor," en internet.")
					
					AADD(aHelpSpa,"Clave agrupadora del banco conforme al ")
					AADD(aHelpSpa,"código publicado en el portal del SAT")
					AADD(aHelpSpa," en internet.")
					
					AADD(aHelpEng,"Clave agrupadora del banco conforme al ")
					AADD(aHelpEng,"código publicado en el portal del SAT")
					AADD(aHelpEng," en internet.")
				                                                                                                                    
					PutSX1Help("P"+"A6_TIPSAT", aHelpPor,aHelpEng,aHelpSpa)
					nOrden += 1
				EndIF	

				/* RCH_STATUS */
				nOrden := ProxOrdem("RCH") //Buscar el siguiente consecutivo para agregar los campos a la tabla SA6
				aOrden[1,1] := AllTrim(Str(nORden)) //Convertir a caracter el valor de consecutivo
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.) //Convertir de 100-> A0
				If  SX3->(dbSeek("RCH_STATUS")) // Validar si ya existe un campo con el nombre A6_TIPSAT
					If (Alltrim(SX3->X3_VALID) != 'Pertence ("0123456")') .Or. (SX3->X3_TAMANHO != 1)
						reclock("SX3",.F.)
						SX3->X3_TAMANHO := 1
						SX3->X3_VALID   := 'Pertence ("0123456")'
						SX3->X3_CBOX    := "0=Normal;1=Cerrado Previamente;2=Utilizado por otro usuario;3=Recibos ya impresos;4=En Proceso de Cierre;5=Cerrado;6=RecTimbrado"
						SX3->X3_CBOXSPA  := "0=Normal;1=Cerrado Previamente;2=Utilizado por otro usuario;3=Recibos ya impresos;4=En Proceso de Cierre;5=Cerrado;6=RecTimbrado" 
						SX3->X3_CBOXENG := "0=Normal;1=Cerrado Previamente;2=Utilizado por otro usuario;3=Recibos ya impresos;4=En Proceso de Cierre;5=Cerrado;6=RecTimbrado"  			
						SX3->(MSUNLOCK())
						dbCommit()
						
						//Recrea la tabla RCM
						X31UpdTable("RCH")
						If __GetX31Error()
							Alert(__GetX31Trace())
						Endif     
						If  ASCAN(aSX3Upds,{|x| x[1]=="RCH_STATUS"})== 0
							aAdd(aSX3Upds,{"RCH_STATUS"})  
						Endif
					EndIf
				EndIF	
		
				/* R6_TIPJOR */	
				SX3-> (dbSelectArea("SX3"))
				SX3-> (dbSetOrder(2)) //Ordenar por indice No. 2
				
				nOrden		:= ProxOrdem("SR6") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
					
				If  !SX3->(dbseek(PADR("R6_TIPJOR",10)))
					aAdd(aSX3Cpos,{	"SR6"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"R6_TIPJOR"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									2			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Tipo Jornada",;					// X3_TITULO
									"Tipo Jornada",;					// X3_TITSPA
									"Tipo Jornada",; 			    	// X3_TITENG
									"Tipo Jornada SAT",;				// X3_DESCRIC
									"Tipo Jornada SAT",;				// X3_DESCSPA
									"Tipo Jornada SAT",;				// X3_DESCENG
									"@!"		,;						// X3_PICTURE
									'ValidRCC("S034",M->R6_TIPJOR,1,2)',;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""	,;							// X3_RELACAO
									"S34MEX"	,;							// X3_F3
									0	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"€" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;					// X3_CBOX
									""	,;					// X3_CBOXSPA
									""	,;					// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME
	
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					//35 caracteres
					AADD(aHelpPor,"Clave del Tipo de Jornada publicado")
					AADD(aHelpPor," en el portal del SAT en internet.")
									
					AADD(aHelpSpa,"Clave del Tipo de Jornada publicado")
					AADD(aHelpSpa," en el portal del SAT en internet.")
					
					AADD(aHelpEng,"Clave del Tipo de Jornada publicado")
					AADD(aHelpEng," en el portal del SAT en internet.")
					
					PutSX1Help("P"+"R6_TIPJOR", aHelpPor,aHelpEng,aHelpSpa)
					
					nOrden += 1
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Agregar grupo de preguntas en SX1                   				                    	  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
				dbSelectArea("SX1") 
				dbSetOrder(1)
				
					//		"X1_GRUPO", 	"X1_ORDEM",				"X1_PERGUNT",			"X1_PERSPA",			"X1_PERENG",		"X1_VARIAVL",	"X1_TIPO",	"X1_TAMANHO",		"X1_DECIMAL",	"X1_PRESEL",	"X1_GSC",	"X1_VALID",											"X1_VAR01",		"X1_DEF01",		"X1_DEFSPA1",	"X1_DEFENG1",	"X1_CNT01",		"X1_VAR02",		"X1_DEF02",		"X1_DEFSPA2",	"X1_DEFENG2",	"X1_CNT02",		"X1_VAR03",		"X1_DEF03",		"X1_DEFSPA3",	"X1_DEFENG3",	"X1_CNT03",		"X1_VAR04",		"X1_DEF04",		"X1_DEFSPA4",	"X1_DEFENG4",	"X1_CNT04",		"X1_VAR05",		"X1_DEF05",		"X1_DEFSPA5",	"X1_DEFENG5",	"X1_CNT05",		"X1_F3",	"X1_PYME",	"X1_GRPSXG",	"X1_HELP",		"X1_PICTURE"
					//		Grupo 	  		Ordem Pergunta 			Portugues    			Pergunta Espanhol		Pergunta Ingles		Variavel 	    Tipo       	Tamanho   	 		Decimal       	Presel       	GSC		 	Valid		    									Var01			Def01			DefSPA1			DefEng1			Cnt01			Var02			Def02		 	DefSpa2 	  	DefEng2 	   	Cnt02			Var03			Def03		  	DefSpa3 		DefEng3 	  	Cnt03 			Var04 			Def04 		   	DefSpa4 		DefEng4 		Cnt04			Var05			Def05			DefSpa5			DefEng5			Cnt05			XF3 		cPyme  		cGrpSxg 	  	CHelp   		cPicture
							
				Aadd(aSX1Cpos,{"GPER884",		"01",						"Processo ?",				"¿Proceso ?",				"Process ?",			"MV_CH1", 		"C", 			05, 					0, 				0, 				"G", 		"Gpr040Valid(MV_PAR01)",								"MV_PAR01", 		"",				"",				"", 				"",				"",				"",				"",				"",				"",				"",				"", 				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"RCJ",	 	"",			"S", 				".RHPROCES.",		"@!"})
				Aadd(aSX1Cpos,{"GPER884",		"02",						"Roteiro ?",				"¿Procedimiento ?",			"Procedure ?",			"MV_CH2", 		"C", 			03, 					0, 				0, 				"G", 		"Existcpo('SRY') .and. fSetVarPer(,,,,,,'cRot',MV_PAR02 )",			"MV_PAR02", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"SRY", 		"", 			"S", 				".RHROTEIR.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"03",						"Periodo ?",				"¿Periodo ?",				"Period ?"	,			"MV_CH3", 		"C", 			06, 					0, 				0, 				"G", 		"Gpr040Valid(MV_PAR01 + MV_PAR02 + MV_PAR03)",			"MV_PAR03", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"RCH", 		"", 			"S", 				".RHPERPAG.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"04",						"Numero de Pagamento ?",	"¿Numero de Pago ?",		"Payment number ?",	"MV_CH4", 		"C", 			02, 					0, 				0, 				"G", 		"Gpr040Valid(MV_PAR01 + MV_PAR02 + MV_PAR03 + MV_PAR04)",	"MV_PAR04", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"RCH01", 		"", 			"S", 				".RHSEMAN.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"05",						"Pre Imp/Mail ?",			"¿Pre-imp/Mail ?",			"Pre-prnt/Mail ?",		"MV_CH5", 		"C", 			01, 					0, 				0, 				"C", 			"",													"MV_PAR05", 		"Impresso",		"Impreso"	, 		"Printed", 		"", 				"", 				"e-mail", 			"e-mail", 			"e-mail", 			"", 				"", 				"", 				"",	 			"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"", 			"", 			"S", 				".RHTPREL.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"06",						"Filial De ?",				"¿De Sucursal ?",			"From branch ?",		"MV_CH6", 		"C", 			FWGETTAMFILIAL,			0, 				0, 				"G", 		"",													"MV_PAR06", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"XM0", 		"033", 		"S", 				".RHFILDE.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"07",						"Filial Ate ?",				"¿A Sucursal ?",				"To branch ?",			"MV_CH7", 		"C", 			FWGETTAMFILIAL,			0, 				0, 				"G", 		"NaoVazio()",											"MV_PAR07", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"XM0", 		"033", 		"S", 				".RHFILAT.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"08",						"Matricula De ?",			"¿De Matricula ?",			"From registration ?",	"MV_CH8", 		"C", 			06, 					0, 				0, 				"G", 		"",													"MV_PAR08", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"SRA02", 		"", 			"S", 				".RHMATD.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"09",						"Matricula Ate ?",			"¿A Matricula ?",			"To registration ?",		"MV_CH9", 		"C", 			06, 					0, 				0, 				"G", 		"NaoVazio()",											"MV_PAR09", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"SRA02", 		"", 			"S", 				".RHMATA.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"10",						"Nome De ?",				"¿De Nombre ?",			"From name ?"	,		"MV_CHA", 		"C", 			30, 					0, 				0, 				"G", 		"",													"MV_PAR10", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"", 			"", 			"S", 				".RHNOMED.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"11",						"Nome Ate ?",				"¿A Nombre ?",				"To name ?",			"MV_CHB", 		"C", 			30, 					0, 				0, 				"G", 		"NaoVazio()",											"MV_PAR11", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"", 			"", 			"S", 				".RHNOMEA.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"12",						"Chapa De ?",				"¿De Nº de Tarj. sin Rel. ?",	"?",					"MV_CHC", 		"C", 			05, 					0, 				0, 				"G", 		"",													"MV_PAR12", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"", 			"", 			"S", 				".RHCHAPAD.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"13",						"Chapa Ate ?",				"¿A Nº de Tarj. sin Rel. ?",		"?",					"MV_CHD", 		"C", 			05, 					0, 				0, 				"G", 		"",													"MV_PAR13", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"", 			"", 			"S", 				".RHCHAPAT.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"14",						"Centro de Custo De ?",		"¿De Centro de Costo ?",		"From Cost center ?"	,	"MV_CHE", 		"C", 			09, 					0, 				0, 				"G", 		"",													"MV_PAR14", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"CTT", 		"004", 		"S", 				".RHCCDE.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"15",						"Centro de Custo Ate ?",		"¿A Centro de Costo ? ",		"To Cost center ?",		"MV_CHF", 		"C", 			09, 					0, 				0, 				"G", 		"NaoVazio()",											"MV_PAR15", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"CTT", 		"004", 		"S", 				".RHCCAT.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"16",						"Departamento De ?",		"¿De Departamento?",		"From Departament?",	"MV_CHG", 		"C", 			09, 					0, 				0, 				"G", 		"",													"MV_PAR16", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"SQB", 		"025", 		"S", 				".RHDEPTO.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"17",						"Departamento Ate ?",		"¿A Departamento? ",		"To Departament?",		"MV_CHH", 		"C", 			09, 					0, 				0, 				"G", 		"NaoVazio()",											"MV_PAR17", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"SQB", 		"025", 		"S", 				".RHDEPTO.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"18",						"Situacoes a Impr. ?"	,		"¿Situaciones por Impr. ?",	"Status to print ?",		"MV_CHI", 		"C", 			05, 					0, 				0, 				"G", 		"fSituacao()",											"MV_PAR18", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"", 			"", 			"S", 				".RHSITUA.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"19",						"Categorias a Impr. ?",		"¿Categorias por Impr. ?",		"Categories to print ?",	"MV_CHJ", 		"C", 			15, 					0, 				0, 				"G", 		"fCategoria()",											"MV_PAR19", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"", 			"", 			"S", 				".RHCATEG.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"20",						"Mensagem 1 ?",			"¿Mensaje 1 ?",				"Message 1 ?",			"MV_CHK", 		"C", 			03, 					0, 				0, 				"G", 		"",													"MV_PAR20", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"X06", 		"", 			"S", 				".RHMSG.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"21",						"Mensagem 2 ?",			"¿Mensaje 2 ?",				"Message 2 ?",			"MV_CHL", 		"C", 			03, 					0, 				0, 				"G", 		"",													"MV_PAR21", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"X06", 		"", 			"S", 				".RHMSG.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"22",						"Mensagem 3 ?",			"¿Mensaje 3 ?",				"Message 3 ?",			"MV_CHM", 		"C", 			03, 					0, 				0, 				"G", 		"",													"MV_PAR22", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"X06", 		"", 			"S", 				".RHMSG.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"23",						"Mensagem Rodape ?",		"¿Mensaje Pie de Pag. ?",		"Footnote ?",			"MV_CHN", 		"C", 			04, 					0, 				0, 				"G", 		"",													"MV_PAR23", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"S018", 		"", 			"S", 				".RHMSGRDP.",		"@!" })	
				Aadd(aSX1Cpos,{"GPER884",		"24",						"Local de Pagto De ?",		"¿De Local Pago ?",			" ?",					"MV_CHO", 		"C", 			04, 					0, 				0, 				"G", 		"",													"MV_PAR24", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"RGC", 		"", 			"S", 				".RHLOCPGD.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"25",						"Local de Pagto Ate ?",		"¿A Local Pago ?",			" ?",					"MV_CHP", 		"C", 			04, 					0, 				0, 				"G", 		"",													"MV_PAR25", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"", 				"",				"RGC", 		"", 			"S", 				".RHLOCPGA.",		"@!" })
				Aadd(aSX1Cpos,{"GPER884",		"26",						"Sumariza Verbas ?",			"¿Sumariza Concepto ?",		" ?",					"MV_CHQ", 		"C", 			01, 					0, 				0, 				"C", 			"",													"MV_PAR26", 		"Sim", 			"Si", 			"Yes", 			"", 				"", 				"Não", 			"No", 			"No"	, 			"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"", 			"", 			"S", 				".RHSUMVB.",		"@!" })	
				Aadd(aSX1Cpos,{"GPER884",		"27",						"Envia Timbrar?",			"¿Envia Timbrar?",			"Envia Timbrar?",		"MV_CHR", 		"C", 			01, 					0, 				0, 				"C", 			"",													"MV_PAR27", 		"Sim", 			"Si", 			"Yes", 			"", 				"", 				"Não", 			"No", 			"No"	, 			"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"", 			"", 			"S", 				"",				"@!" })	
		
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Agregar grupo de parametros en SX6					                    	         		           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		  
		  		// MV_CFDSMAR
		        dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDSMAR"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",					"X6_DSCSPA2",				"X6_DSCENG2",				"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDSMAR",	"C",			"CFDi: Carpeta local en donde se procesaran las fac",	"CFDi: Carpeta local en donde se procesaran las fac",	"CFDi: Carpeta local en donde se procesaran las fac",	"turas para generar el timbre.",		"turas para generar el timbre.",		"turas para generar el timbre.",		"",				"",				"",				"GetClientDir()",		"GetClientDir()",	"GetClientDir()",	"U",				""	})										// "X6_PYME"
				Endif
				
				// MV_CFDRECN
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDRECN"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",										"X6_DSCSPA2",									"X6_DSCENG2",									"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",							"X6_CONTSPA",							"X6_CONTENG",							"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDRECN",	"C",			"CFDi: Complemento recibo de nómina, ruta del almac",	"CFDi: Complemento recibo de nómina, ruta del almac",	"CFDi: Complemento recibo de nómina, ruta del almac",	"én de recibos de nómina (\Protheus_data\System\)",		"én de recibos de nómina (\Protheus_data\System\)",		"én de recibos de nómina (\Protheus_data\System\)",		"",				"",				"",				"GetSrvProfString('startpath','')+'\cfd\recibos\'",	"GetSrvProfString('startpath','')+'\cfd\recibos\'",	"GetSrvProfString('startpath','')+'\cfd\recibos\'",	"U",				""	})										
				Endif
				
				// MV_CFDI_US
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_US"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",						"X6_DSCSPA2",					"X6_DSCENG2",					"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_US",		"C",			"CFDi: Complemento recibo de nómina, usuario para c",	"CFDi: Complemento recibo de nómina, usuario para c",	"CFDi: Complemento recibo de nómina, usuario para c",	"onectarse al Servicio Web de PAC",		"onectarse al Servicio Web de PAC",		"onectarse al Servicio Web de PAC",		"",				"",				"",				"",					"",				"",				"U",				""	})										
				Endif
				
				// MV_CFDI_CO
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_CO"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",						"X6_DSCSPA2",					"X6_DSCENG2",					"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_CO",	"C",			"CFDi: Complemento recibo de nómina, contraseña par",	"CFDi: Complemento recibo de nómina, contraseña par",	"CFDi: Complemento recibo de nómina, contraseña par",	"a conectarse al Servicio Web del PAC",	"a conectarse al Servicio Web del PAC",	"a conectarse al Servicio Web del PAC",	"",				"",				"",				"",					"",				"",				"U",				""	})										
				Endif
				
				// MV_CFDI_PA
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_PA"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",								"X6_DSCSPA2",							"X6_DSCENG2",							"X6_DESC3",			"X6_DSCSPA3",		"X6_DSCENG3",		"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_PA",		"C",			"CFDi: Complemento recibo de nómina, nombre del ser",		"CFDi: Complemento recibo de nómina, nombre del ser",		"CFDi: Complemento recibo de nómina, nombre del ser",		"vicio web a utilizar: Ateb, Edicom, DaySoft, Digit",	"vicio web a utilizar: Ateb, Edicom, DaySoft, Digit",	"vicio web a utilizar: Ateb, Edicom, DaySoft, Digit",	"alFactura, FormasDig",	"alFactura, FormasDig",	"alFactura, FormasDig",	"",					"",				"",				"U",				""	})										
				Endif
				
				// MV_CFDI_AM
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_AM"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",									"X6_DSCSPA2",								"X6_DSCENG2",								"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",		"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_AM",	"C",			"CFDi: Complemento recibo de nómina, ambiente de tr",		"CFDi: Complemento recibo de nómina, ambiente de tr",		"CFDi: Complemento recibo de nómina, ambiente de tr",		"abajo con el PAC: T=(Teste) Pruebas, P=Producción",	"abajo con el PAC: T=(Teste) Pruebas, P=Producción",	"abajo con el PAC: T=(Teste) Pruebas, P=Producción",	"",				"",				"",					"T",					"T",				"T",				"U",				""	})										
				Endif
				
				// MV_CFDI_CE
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_CE"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",						"X6_DSCSPA2",					"X6_DSCENG2",					"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_CE",		"C",			"CFDi: Complemento recibo de nómina, nombre y exten",	"CFDi: Complemento recibo de nómina, nombre y exten",	"CFDi: Complemento recibo de nómina, nombre y exten",	"sión del archivo del certificado (.cer)",	"sión del archivo del certificado (.cer)",	"sión del archivo del certificado (.cer)",	"",				"",				"",				"",					"",				"",				"U",				""	})										
				Endif
				
				// MV_CFDI_PR
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_PR"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",								"X6_DSCSPA2",							"X6_DSCENG2",							"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_PR",		"C",			"CFDi: Complemento recibo de nómina, nombre y exten",	"CFDi: Complemento recibo de nómina, nombre y exten",	"CFDi: Complemento recibo de nómina, nombre y exten",	"sión del archivo de la llave privada (.key/.pfx)",	"sión del archivo de la llave privada (.key/.pfx)",	"sión del archivo de la llave privada (.key/.pfx)",	"",				"",				"",				"",					"",				"",				"U",				""	})										
				Endif
				
				// MV_CFDI_CL
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_CL"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",						"X6_DSCSPA2",				"X6_DSCENG2",				"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_CL",		"C",			"CFDi: Complemento recibo de nómina, clave de auten",		"CFDi: Complemento recibo de nómina, clave de auten",		"CFDi: Complemento recibo de nómina, clave de auten",		"ticación o de la llave privada",			"ticación o de la llave privada",		"ticación o de la llave privada",		"",				"",				"",				"",					"",				"",				"U",				""	})										
				Endif
				
				// MV_PROXYSR
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PROXYSR"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",		"X6_DSCSPA2",	"X6_DSCENG2",	"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PROXYSR",	"L",			"CFDi: Proxy Server para consumo de servicios web?",		"CFDi: Proxy Server para consumo de servicios web?",		"CFDi: Proxy Server para consumo de servicios web?",		"",				"",				"",				"",				"",				"",				".F.",					".F.",				".F.",				"U",				""	})										
				Endif
				
				// MV_PROXYIP
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PROXYIP"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",				"X6_DSCSPA",				"X6_DSCENG",				"X6_DESC2",		"X6_DSCSPA2",	"X6_DSCENG2",	"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PROXYIP",	"C",			"CFDi: IP del Proxy Server",		"CFDi: IP del Proxy Server",		"CFDi: IP del Proxy Server",		"",				"",				"",				"",				"",				"",				"",					"",				"",				"U",				""	})										
				Endif
				
				// MV_PROXYPT
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PROXYPT"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",				"X6_DSCSPA",				"X6_DSCENG",					"X6_DESC2",		"X6_DSCSPA2",	"X6_DSCENG2",	"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PROXYPT",	"N",			"CFDi: Puerto del Proxy Server",	"CFDi: Puerto del Proxy Server",	"CFDi: Puerto del Proxy Server",		"",				"",				"",				"",				"",				"",				"",					"",				"",				"U",				""	})										
				Endif
				
				// MV_PROXYAW
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PROXYAW"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",									"X6_DESC2",			"X6_DSCSPA2",		"X6_DSCENG2",		"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PROXYAW",	"L",			"CFDi: Autenticación al Proxy Server con credencial",	"CFDi: Autenticación al Proxy Server con credencial",	"CFDi: Autenticación al Proxy Server con credencial",		"es de Windows?",		"es de Windows?",		"es de Windows?",		"",				"",				"",				".F.",					".F.",				".F.",				"U",				""	})										
				Endif
				
				// MV_PROXYUR
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PROXYUR"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",		"X6_DSCSPA2",	"X6_DSCENG2",		"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PROXYUR",	"C",			"CFDi: Usuario para autenticación al Proxy Server",		"CFDi: Usuario para autenticación al Proxy Server",		"CFDi: Usuario para autenticación al Proxy Server",		"",				"",				"",					"",				"",				"",				"",					"",				"",				"U",				""	})										
				Endif
				
				// MV_PROXYPW
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PROXYPW"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",		"X6_DSCSPA2",	"X6_DSCENG2",		"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PROXYPW",	"C",			"CFDi: Contraseña para autenticación al Proxy Serve",	"CFDi: Contraseña para autenticación al Proxy Serve",	"CFDi: Contraseña para autenticación al Proxy Serve",	"r",				"r",				"r",					"",				"",				"",				"",					"",				"",				"U",				""	})										
				Endif
				
				// MV_PROXYDM
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PROXYDM"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",		"X6_DSCSPA2",	"X6_DSCENG2",		"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PROXYDM",	"C",			"CFDi: Dominio para autenticación al Proxy Server",		"CFDi: Dominio para autenticación al Proxy Server",		"CFDi: Dominio para autenticación al Proxy Server",		"",				"",				"",					"",				"",				"",				"",					"",				"",				"U",				""	})										
				Endif
				
				// MV_CFDDIRS 
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDDIRS"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",							"X6_DESC2",					"X6_DSCSPA2",				"X6_DSCENG2",			"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",							"X6_CONTSPA",							"X6_CONTENG",							"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDDIRS",		"C",			"CFDi: Ruta donde se ubican los archivos de ",	"CFDi: Ruta donde se ubican los archivos de ",		"CFDi: Ruta donde se ubican los archivos de ",		"certificados.",		"certificados.",		"certificados.",	"",				"",				"",				"GetSrvProfString('startpath','')+'\cfd\llaves\'",		"GetSrvProfString('startpath','')+'\cfd\llaves\'",		"GetSrvProfString('startpath','')+'\cfd\llaves\'",		"S",				"N"	})										
				Endif
				
				// MV_CFDI_CS 
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_CS"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",										"X6_DESC2",				"X6_DSCSPA2",			"X6_DSCENG2",			"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",		"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_CS",		"C",			"CFDi: Complemento recibo de nómina, número de cert",	"CFDi: Complemento recibo de nómina, número de cert",	"CFDi: Complemento recibo de nómina, número de cert",		"ificado de sello digital",		"ificado de sello digital",		"ificado de sello digital",		"",				"",				"",				"'",				"'",				"'",					"",				""	})										
				Endif
				
				// MV_CFDI_CP       
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_CP"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",							"X6_DSCSPA2",						"X6_DSCENG2",						"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",		"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_CP",		"C",			"CFDi: Complemento recibo de nómina, nombre y exten",	"CFDi: Complemento recibo de nómina, nombre y exten",	"CFDi: Complemento recibo de nómina, nombre y exten",	"sión del archivo del certificado (.PEM)",		"sión del archivo del certificado (.PEM)",		"sión del archivo del certificado (.PEM)",		"",				"",				"",				"",				"",				"",					"",				""	})										
				Endif
			
				// MV_CFDI_KP   
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_KP"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",								"X6_DSCSPA2",							"X6_DSCENG2",							"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",		"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_KP",		"C",			"CFDi: Complemento recibo de nómina, nombre y exten",	"CFDi: Complemento recibo de nómina, nombre y exten",	"CFDi: Complemento recibo de nómina, nombre y exten",	"sión del archivo de la llave privada (.PEM)",		"sión del archivo de la llave privada (.PEM)",		"sión del archivo de la llave privada (.PEM)",		"",				"",				"",				"",				"",				"",					"",				""	})										
				Endif
				
				// MV_SRVPORT        
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_SRVPORT"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",							"X6_DSCSPA",							"X6_DSCENG",							"X6_DESC2",		"X6_DSCSPA2",		"X6_DSCENG2",		"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",		"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_SRVPORT",	"N",			"CFDi: Puerto de salida de servidor de correo",		"CFDi: Puerto de salida de servidor de correo",		"CFDi: Puerto de salida de servidor de correo",		"",				"",					"",					"",				"",				"",				"'",				"'",				"'",					"",				""	})										
				Endif 
				
				// MV_CFDI_DT: Concepto Dias Pagados (Aplica hasta Marzo/2014)
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_DT"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",		"X6_DSCSPA2",		"X6_DSCENG2",		"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",		"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_DT",		"C",			"CDFi: Concepto para num. dias Pagados (solo aplica",		"CDFi: Concepto para num. dias Pagados (solo aplica",		"CDFi: Concepto para num. dias Pagados (solo aplica",		" hasta el ultimo periodo de marzo/2014)."," hasta el ultimo periodo de marzo/2014)."," hasta el ultimo periodo de marzo/2014).","","","",				"",			"",			"",				"U",				""	})										
				Endif 
				
				// MV_CFDI_PG: Concepto Total Gravado 142 (Aplica hasta Marzo/2014)
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_PG"))
		        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",		"X6_DSCSPA2",		"X6_DSCENG2",		"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",		"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_PG",		"C",			"CDFi: Concepto para Total Gravado-142 (solo aplica",		"CDFi: Concepto para Total Gravado-142 (solo aplica",		"CDFi: Concepto para Total Gravado-142 (solo aplica",		" hasta el ultimo periodo de marzo/2014)."," hasta el ultimo periodo de marzo/2014)."," hasta el ultimo periodo de marzo/2014).","","","",				"",			"",			"",				"U",				""	})										
				Endif
				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Agregar consultas estandar SXB					                    	  					  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
				dbSelectArea("SXB")
				dbSetOrder(1)
				If !SXB->(dbSeek(PADR("S27MEX", Len(SXB->XB_ALIAS))))		
						//		"XB_ALIAS",	"XB_TIPO",	"XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",		"XB_DESCSPA",		"XB_DESCENG",		"XB_CONTEM"
					aAdd(aSXBCpos,{"S27MEX",		"1", 			"01", 		"RE",				"Tipo Régimen SAT", 	"Tipo Régimen SAT", 	"Tipo Régimen SAT", 	"RCC" })
					aAdd(aSXBCpos,{"S27MEX", 	"2", 			"01",   		"01", 			"", 					"",					"",					'GP310SXB("S027","Clave")' })		
					aAdd(aSXBCpos,{"S27MEX", 	"5",			"01",			"", 				"",					"",					"",					"VAR_IXB" })
				EndIf	
			
				dbSelectArea("SXB")
				dbSetOrder(1)
				If !SXB->(dbSeek(PADR("S28MEX", Len(SXB->XB_ALIAS))))		
						//		"XB_ALIAS",	"XB_TIPO",	"XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",		"XB_DESCSPA",		"XB_DESCENG",		"XB_CONTEM"
					aAdd(aSXBCpos,{"S28MEX",		"1", 			"01", 		"RE",				"Tipo Contrato SAT", 	"Tipo Contrato SAT", 	"Tipo Contrato SAT", 	"RCC" })
					aAdd(aSXBCpos,{"S28MEX", 	"2", 			"01",   		"01", 			"", 					"",					"",					'GP310SXB("S028","Clave")' })		
					aAdd(aSXBCpos,{"S28MEX", 	"5",			"01",			"", 				"",					"",					"",					"VAR_IXB" })
				EndIf	
				
				dbSelectArea("SXB")
				dbSetOrder(1)
				If !SXB->(dbSeek(PADR("S29MEX", Len(SXB->XB_ALIAS))))		
						//		"XB_ALIAS",	"XB_TIPO",	"XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",		"XB_DESCSPA",		"XB_DESCENG",		"XB_CONTEM"
					aAdd(aSXBCpos,{"S29MEX",		"1", 			"01", 		"RE",				"Periodicidad SAT", 		"Periodicidad SAT", 		"Periodicidad SAT",		"RCC" })
					aAdd(aSXBCpos,{"S29MEX", 	"2", 			"01",   		"01", 			"", 					"",					"",					'GP310SXB("S029","Clave")' })		
					aAdd(aSXBCpos,{"S29MEX", 	"5",			"01",			"", 				"",					"",					"",					"VAR_IXB" })
				EndIf	
				
				dbSelectArea("SXB")
				dbSetOrder(1)
				If !SXB->(dbSeek(PADR("S30MEX", Len(SXB->XB_ALIAS))))		
						//		"XB_ALIAS",	"XB_TIPO",	"XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",		"XB_DESCSPA",		"XB_DESCENG",		"XB_CONTEM"
					aAdd(aSXBCpos,{"S30MEX",		"1", 			"01", 		"RE",				"Riesgo Puesto SAT", 	"Riesgo Puesto SAT", 	"Riesgo Puesto SAT",		"RCC" })
					aAdd(aSXBCpos,{"S30MEX", 	"2", 			"01",   		"01", 			"", 					"",					"",					'GP310SXB("S030","Clave")' })		
					aAdd(aSXBCpos,{"S30MEX", 	"5",			"01",			"", 				"",					"",					"",					"VAR_IXB" })
				EndIf	
				
				dbSelectArea("SXB")
				dbSetOrder(1)
				If !SXB->(dbSeek(PADR("S31MEX", Len(SXB->XB_ALIAS))))		
						//		"XB_ALIAS",	"XB_TIPO",	"XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",		"XB_DESCSPA",		"XB_DESCENG",		"XB_CONTEM"
					aAdd(aSXBCpos,{"S31MEX",		"1", 			"01", 		"RE",				"Tipo Concepto SAT", 	"Tipo Concepto SAT", 	"Tipo Concepto SAT",	"RCC" })
					aAdd(aSXBCpos,{"S31MEX", 	"2", 			"01",   		"01", 			"", 					"",					"",					'GP310SXB("S031","Clave")' })		
					aAdd(aSXBCpos,{"S31MEX", 	"5",			"01",			"", 				"",					"",					"",					"VAR_IXB" })
				EndIf	
				
				dbSelectArea("SXB")
				dbSetOrder(1)
				If !SXB->(dbSeek(PADR("S32MEX", Len(SXB->XB_ALIAS))))		
						//		"XB_ALIAS",	"XB_TIPO",	"XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",		"XB_DESCSPA",		"XB_DESCENG",		"XB_CONTEM"
					aAdd(aSXBCpos,{"S32MEX",		"1", 			"01", 		"RE",				"Tipo Incapacidad SAT", 	"Tipo Incapacidad SAT", 	"Tipo Incapacidad SAT",	"RCC" })
					aAdd(aSXBCpos,{"S32MEX", 	"2", 			"01",   		"01", 			"", 					"",					"",					'GP310SXB("S032","Clave")' })		
					aAdd(aSXBCpos,{"S32MEX", 	"5",			"01",			"", 				"",					"",					"",					"VAR_IXB" })
				EndIf	
				
				dbSelectArea("SXB")
				dbSetOrder(1)
				If !SXB->(dbSeek(PADR("S33MEX", Len(SXB->XB_ALIAS))))		
						//		"XB_ALIAS",	"XB_TIPO",	"XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",		"XB_DESCSPA",		"XB_DESCENG",		"XB_CONTEM"
					aAdd(aSXBCpos,{"S33MEX",		"1", 			"01", 		"RE",				"Tipo Banco SAT", 		"Tipo Banco SAT", 		"Tipo Banco SAT",		"RCC" })
					aAdd(aSXBCpos,{"S33MEX", 	"2", 			"01",   		"01", 			"", 					"",					"",					'GP310SXB("S033","Clave")' })		
					aAdd(aSXBCpos,{"S33MEX", 	"5",			"01",			"", 				"",					"",					"",					"VAR_IXB" })
				EndIf
				
				//nuevas consultas
				
				dbSelectArea("SXB")
				dbSetOrder(1)
				If !SXB->(dbSeek(PADR("S34MEX", Len(SXB->XB_ALIAS))))		
						//		"XB_ALIAS",	"XB_TIPO",	      "XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",		"XB_DESCSPA",		    "XB_DESCENG",	        	"XB_CONTEM"
					aAdd(aSXBCpos,{"S34MEX",	"1", 			"01", 		"RE",		"Tipo Jornada", 		   "Tipo Jornada", 		"Tipo Jornada",		           	"RCC" })
					aAdd(aSXBCpos,{"S34MEX", 	"2", 			"01",   	"01", 			"", 					"",					"",					    'GP310SXB("S034","Clave")' })		
					aAdd(aSXBCpos,{"S34MEX", 	"5",			"01",		"", 			"",				     	"",				    "",				     	"VAR_IXB" })
				EndIf
		
			
				dbSelectArea("SXB")
				dbSetOrder(1)
				If !SXB->(dbSeek(PADR("S35MEX", Len(SXB->XB_ALIAS))))		
						//		"XB_ALIAS",	"XB_TIPO",	      "XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",		"XB_DESCSPA",		           		"XB_DESCENG",	        	"XB_CONTEM"
					aAdd(aSXBCpos,{"S35MEX",	"1", 			"01", 		"RE",		"Origen Recurso SAT", 		       "Origen Recurso SAT", 		"Origen Recurso SAT",		"RCC" })
					aAdd(aSXBCpos,{"S35MEX", 	"2", 			"01",   	"01", 		"Origen Recurso SAT", 			"Origen Recurso SAT",		"Origen Recurso SAT",		'GP310SXB("S035","Clave")' })		
					aAdd(aSXBCpos,{"S35MEX", 	"5",			"01",		"", 			"",				     		"",				            "",				         	"VAR_IXB" })
				EndIf
	
			EndIf	
						
		End Case
	
	RestArea(aArea)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdem ºAutor  ³Laura Medina        º Data ³  24/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a proxima orden en la SX3 para la creación de nue- º±±
±±º          ³vos campos.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGACTB                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProxOrdem(cTabSA2,cOrden)

Local nProxOrdem:= 0
Local aAreaSX3  := SX3->(GetArea())
Local nOrden    := 0

Default cOrden	:= ""

// Verificando a ultima ordem utilizada
If  Empty(cOrden)
	dbSelectArea("SX3")
	dbSetOrder(1)
	If MsSeek(cTabSA2)
		Do While SX3->X3_ARQUIVO == cTabSA2  .And. !SX3->(Eof())
			cOrden := SX3->X3_ORDEM
			SX3->(dbSkip())
		Enddo
	Else
		cOrden := "00"
	EndIf
Endif

SX3->(RestArea(aAreaSX3))

nOrden    := RetAsc(cOrden,3,.F.)   //A0 -> 100
nProxOrdem:= VAL(nOrden)+ 1

Return nProxOrdem

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdSXAºAutor  ³Luis Samaniego      º Data ³  24/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a proxima orden en la SXA para la creación de nue- º±±
±±º          ³vo folder.                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGACTB                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProxOrdSXA(cTblSXA,cOrden)
Local nProxOrdem:= 0
Local aAreaSXA  := SXA->(GetArea())
Local nOrden    := 0

Default cOrden	:= ""

// Verificando a ultima ordem utilizada
If  Empty(cOrden)
	dbSelectArea("SXA")
	dbSetOrder(1)
	If MsSeek(cTblSXA)
		Do While SXA->XA_ALIAS == cTblSXA  .And. !SXA->(Eof())
			cOrden := SXA->XA_ORDEM
			SXA->(dbSkip())
		Enddo
	Else
		cOrden := "00"
	EndIf
Endif

SXA->(RestArea(aAreaSXA))

nOrden    := RetAsc(cOrden,3,.F.)   //A0 -> 100
nProxOrdem:= VAL(nOrden)+ 1

Return nProxOrdem