#include "rwmake.ch"
#include "protheus.ch"
#include "UPDFATMI.ch"

//Fecha de la ultima  actualizacion realizada
#define CMP_LAST_UPDATED "21/06/2013"  // "Actualización del campo F2_CLIENTE, anexo de consulta estándar SA1 en el diccionario de datos. "

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³LdUpFINMI ³ Autor ³ mAYRA cAMARGO       ³ Fecha ³23/05/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³Carga las actualizaciones del SIGAGPE.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ UPDMODMI                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                        ACTUALIZACIONES                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Fecha  ³ Comentario                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ GSantacruz  ³10/03/15³  Se agrego update para factura elect Ecuador   ³±±
±±³ Marco A. Glz³07/04/16³  Se agrego update para Automat. de TES para COL³±±
±±³ Jonathan Glz³07/04/16³  Se agrego update para Tipo Actividad Economica³±±
±±³ M.Camargo   ³20/04/16³  Se agrego update para Factura Elect de Chile  ³±±
±±³ Jonathan Glz³01/07/16³  Cambio update colombia, se realiza adecuacion ³±±
±±³             ³        ³  al los campos para Tipo Actividad Economica.  ³±±
±±³             ³        ³  Cambio de tamaño, valid y se borra tabla XZ.  ³±±
±±³ M.Camargo   ³01/06/16³  Se agrego update para Factura Elect de Perú   ³±±
±±³ L.Enriquez  ³12/10/16³  Se agrego update para Factura Elect de Perú   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LdLtFATMI()


	Do Case
		case  cPaisLoc == "ARG"
			aAdd(aLista, { .F., "01", OemToAnsi(STR0001), Ctod("21/06/2013"), Ctod('/ /') })
			aAdd(aLista, { .F., "02", OemToAnsi(Substr(STR0001,1,24)) + "D2_PROVENT y D2_COD", Ctod("23/06/2016"), Ctod('/ /') })
			aAdd(aLista, { .F., "03", OemToAnsi(STR0010), Ctod("11/07/2016"), Ctod('/ /') })
			aAdd(aLista, { .F., "04", OemToAnsi(STR0011), Ctod("03/08/2016"), Ctod('/ /') })	
		case	 cPaisLoc == "MEX"
			aAdd(aLista, { .F., "01", OemToAnsi(Substr(STR0001, 1, At(STR0001,"F2_CLIENTE") - 1)) + "F1_UUID/F2_UUID, F1_FECTIMB/F2_FECTIMB, F1_FECANTF/F2_FECANTF, F1_TIMBRE/F2_TIMBRE", Ctod("05/05/2014"), Ctod('/ /') })
			aAdd(aLista, { .F., "02", OemToAnsi(Substr(STR0001, 1, At(STR0001,"F2_CLIENTE") - 1)) + "Creación de Campo A1_Mpago, Parámetro MV_CTBMPAG, Catálogo de Métodos de Pago", Ctod("01/06/2016"), Ctod('/ /') })
			aAdd(aLista, { .F., "03", STR0008,Ctod("16/06/2016"), Ctod('/ /')}) //CFDI – Complemento Comercio Exterior para México.
			aAdd(aLista, { .F., "04", STR0012,Ctod("09/08/2016"), Ctod('/ /')}) //CFDI – Complemento Comercio Exterior para México. Pedido de Venta
		case	 cPaisLoc == "EQU"
			aAdd(aLista, { .F., "01", STR0003,Ctod("10/03/2015"), Ctod('/ /')}) //"Configuración  de NF, NCC, NCA Electronico"
		case	 cPaisLoc == "COL"
			aAdd(aLista, { .F., "01", STR0006,Ctod("11/04/2016"), Ctod('/ /')}) // "Automatización de Uso de TES para Colombia"
			aAdd(aLista, { .F., "02", STR0007,Ctod("11/04/2016"), Ctod('/ /')}) // "Tipo Actividad Economica en documentos de procesos de venta  para Colombia"
		case cPaisLoc == "CHI"
			aAdd(aLista, { .F., "01", STR0003,Ctod("10/03/2015"), Ctod('/ /')}) //"Configuración  de NF, NCC, NCA Electronico"
		case cPaisLoc == "PER"
			aAdd(aLista, { .F., "01", STR0003,Ctod("01/06/2016"), Ctod('/ /')}) //"Configuración  de NF, NCC, NCA Electronico"
			aAdd(aLista, { .F., "02", STR0013,Ctod("12/10/2016"), Ctod('/ /')}) //"Creación de  campos YSERIE"
	End Case

Return (Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³LdUpFINMI³ Autor ³ mAYRA cAMARGO        ³ Fecha ³23/05/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³Carga las actualizaciones del SIGAFIN.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ UPDMODMI                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LdUpFATMI( cAtu )

	Local aArea		:= GetArea()
	Local _aCpos	:= {}
	Local aSX5	:= {}
	Local aSYJ	:= {}
	Local aEstrut := {}
	Local cOrd		:= ""
	Local cOrdAux	:= ""
	Local cTblMpago := "ZM"
	Local cTblUMA := "XK"
	Local nCont		:= 0
	Local nI := 0
	Local nJ := 0
	Local aHelpSpa	:= {}
	Local aHelpEng	:= {}
	Local aHelpPor	:= {}
	Local aOrden   := {{0,""},{0,""},{0,""},{0,""},{0,""},{0,""},{0,""},{0,""}}
	Local cQuery := ""
	DEFAULT cAtu 	:= ""
	
	aSX6Cpos := {}
	
	Do Case

		Case cPaisLoc == "ARG"//If ( cAtu == "01" )

			If ( cAtu == "01" ) // "Actualización del campo F2_CLIENTE, anexo de consulta estándar SA1 en el diccionario de datos. "


				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Campos modificados en SF2   				                                             	  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				DbSelectArea("SX3")
				SX3->(dbSetOrder(2))

				If SX3->(dbSeek("F2_CLIENTE"))
					RecLock("SX3",.F.)
						SX3->X3_F3 := "CLT"
					MsUnLock()
					If AsCan(aSX3Upds,{|x| ALLTRIM(x[1]) == "F2_CLIENTE"}) == 0
						AADD(aSX3Upds,{"F2_CLIENTE"})
					End IF
				End If
			End If

			If ( cAtu == "02" )

				dbSelectArea("SX3")
				dbSetOrder(2)
				If dbSeek("D2_PROVENT")
					RecLock("SX3",.F.)
						SX3->X3_RESERV := "þA"
					MsUnLock()
				EndIf

				If dbSeek("D2_COD")
					RecLock("SX3",.F.)
						SX3->X3_VALID := 'vazio().or.(ExistCpo("SB1").And.ALocPrdGrd(.F.).And.MaFisRef("IT_PRODUTO","MT100",M->D2_COD)) .And. .T.'
					MsUnLock()
				EndIf
			EndIf
			
			If cAtu == "03"
				If RETORDEM("SD1","D1_FILIAL+D1_SERIORI+D1_NFORI") <= 1
				
					nOrden:= ProxOrdemSIX("SD1") //Buscar el siguiente consecutivo para agregar Indices
					aOrden[1,1] := If(nOrden >= 10, CHR(65 + (nOrden-10)) ,CHR(49 + (nOrden - 1)))
					
					aadd(aSiXCpos,{"SD1",;								//"INDICE"
									aOrden[1,1],;							//"ORDEM"
									"D1_FILIAL+D1_SERIORI+D1_NFORI",;	//"CHAVE"
									"Filial + Serie Origen + NF Origen",;//"DESCRICAO"
									"Filial + Serie Origen + NF Origen",;//"DESCSPA"
									"Filial + Serie Origen + NF Origen",;//"DESCENG"
									"U",;									//"PROPRI"
									"",;									//"F3"
									"",;									//"NICKNAME"
									"S"})									//"SHOWPESQ"
				EndIf
				
				If RETORDEM("SD1","D1_FILIAL+D1_SERIREM+D1_REMITO") <= 1
				
					nOrden += 1 //Buscar el siguiente consecutivo para agregar Indices
					aOrden[1,1] := If(nOrden >= 10, CHR(65 + (nOrden-10)) ,CHR(49 + (nOrden - 1)))
					
					aadd(aSiXCpos,{"SD1",;								//"INDICE"
									aOrden[1,1],;							//"ORDEM"
									"D1_FILIAL+D1_SERIREM+D1_REMITO",;	//"CHAVE"
									"Filial + Serie Remito + Remito",;	//"DESCRICAO"
									"Filial + Serie Remito + Remito",;	//"DESCSPA"
									"Filial + Serie Remito + Remito",;	//"DESCENG"
									"U",;									//"PROPRI"
									"",;									//"F3"
									"",;									//"NICKNAME"
									"S"})									//"SHOWPESQ"
				EndIf
				
				If RETORDEM("SD2","D2_FILIAL+D2_SERIREM+D2_REMITO") <= 1
				
					nOrden:= ProxOrdemSIX("SD2") //Buscar el siguiente consecutivo para agregar Indices
					aOrden[1,1] := If(nOrden >= 10, CHR(65 + (nOrden-10)) ,CHR(49 + (nOrden - 1)))
					
					aadd(aSiXCpos,{"SD2",;								//"INDICE"
									aOrden[1,1],;							//"ORDEM"
									"D2_FILIAL+D2_SERIREM+D2_REMITO",;	//"CHAVE"
									"Filial + Serie Remito + Remito",;	//"DESCRICAO"
									"Filial + Serie Remito + Remito",;	//"DESCSPA"
									"Filial + Serie Remito + Remito",;	//"DESCENG"
									"U",;									//"PROPRI"
									"",;									//"F3"
									"",;									//"NICKNAME"
									"S"})									//"SHOWPESQ"
				EndIf
				
			EndIf
			
			If cAtu == "04"
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				
				nOrden		:= ProxOrdem("SF2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF2

				If  !SX3->(dbseek(PADR("F2_OBSERV",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{	"SF2",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"F2_OBSERV",;					// X3_CAMPO
									"C",;							// X3_TIPO
									30,;							// X3_TAMANHO
									0,;								// X3_DECIMAL
									"Observac.",;					// X3_TITULO
									"Observac.",;					// X3_TITSPA
									"Observac.",;					// X3_TITENG
									"Mensaje en Libro Fiscal",;	// X3_DESCRIC
									"Mensaje en Libro Fiscal",;	// X3_DESCSPA
									"Mensaje en Libro Fiscal",;	// X3_DESCENG
									"@!",;							// X3_PICTURE
									"",;							// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									"",;							// X3_RELACAO
									"",;							// X3_F3
									1,;								// X3_NIVEL
									"þA",;							// X3_RESERV
									"",;							// X3_CHECK
									"",;							// X3_TRIGGER
									"",;							// X3_PROPRI
									"N",;							// X3_BROWSE
									"A",;							// X3_VISUAL
									"R",;							// X3_CONTEXT
									"N",;							// X3_OBRIGAT
									"",;							// X3_VLDUSER
									"",;							// X3_CBOX
									"",;							// X3_CBOXSPA
									"",;							// X3_CBOXENG
									"",;							// X3_PICTVAR
									"",;							// X3_WHEN
									"",;							// X3_INIBRW
									"",;							// X3_GRPSXG
									"",;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Mensaje en Libro Fiscal.")
					AADD(aHelpSpa,"Mensaje en Libro Fiscal.")
					AADD(aHelpEng,"Mensaje en Libro Fiscal.")

					PutSX1Help("P"+"F2_OBSERV", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				If  !SX3->(dbseek(PADR("F2_DTCANC",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{	"SF2",;						// X3_ARQUIVO
									aOrden[1,2],;						// X3_ORDEM
									"F2_DTCANC",;						// X3_CAMPO
									"D",;								// X3_TIPO
									8,;									// X3_TAMANHO
									0,;									// X3_DECIMAL
									"Fch Anulac.R",;					// X3_TITULO
									"Fch Anulac.R",;					// X3_TITSPA
									"Fch Anulac.R",; 			    	// X3_TITENG
									"Fecha de Anulación Remito",;	// X3_DESCRIC
									"Fecha de Anulación Remito",;	// X3_DESCSPA
									"Fecha de Anulación Remito",;	// X3_DESCENG
									"",;								// X3_PICTURE
									"",;								// X3_VALID
									"€€€€€€€€€€€€€€ ",;				// X3_USADO
									"",;								// X3_RELACAO
									"",;								// X3_F3
									1,;									// X3_NIVEL
									"þA",;								// X3_RESERV
									"",;								// X3_CHECK
									"",;								// X3_TRIGGER
									"",;								// X3_PROPRI
									"N",;								// X3_BROWSE
									"A",;								// X3_VISUAL
									"R",;								// X3_CONTEXT
									"N",;								// X3_OBRIGAT
									"",;								// X3_VLDUSER
									"",;								// X3_CBOX
									"",;								// X3_CBOXSPA
									"",;								// X3_CBOXENG
									"",;								// X3_PICTVAR
									"",;								// X3_WHEN
									"",;								// X3_INIBRW
									"",;								// X3_GRPSXG
									"",;								// X3_FOLDER
									""} )								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Fecha de Anulación del Remito.")
					AADD(aHelpSpa,"Fecha de Anulación del Remito.")
					AADD(aHelpEng,"Fecha de Anulación del Remito.")

					PutSX1Help("P"+"F2_DTCANC", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
			EndIf
			
		Case cPaisLoc == "MEX"

			If ( cAtu == "01" )

		   		//CAMPOS SF1 - ENCABEZADO DE FACTURA DE ENTRADA

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Campos nuevos en Encabezado de Fact. de Entrada  (SF1) 	F1_UUID, F1_FECTIMB y SF1_ FECANTF:   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//F1_UUID
				nOrden		:= ProxOrdem("SF1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1

				  //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_UUID",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{	"SF1"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"F1_UUID"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									36			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Folio Fiscal",;				// X3_TITULO
									"Folio Fiscal",;				// X3_TITSPA
									"Folio Fiscal",; 			    // X3_TITENG
									"Folio fiscal",;				// X3_DESCRIC
									"Folio fiscal",;				// X3_DESCSPA
									"Folio fiscal",;				// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"V"	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Folio fiscal de timbrado CFDi.")
					AADD(aHelpSpa,"Folio fiscal de timbrado CFDi.")
					AADD(aHelpEng,"Folio fiscal de timbrado CFDi.")

					PutSX1Help("P"+"F1_UUID", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//F1_FECTIMB


				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_FECTIMB",10)))
				aOrden[2,1] := Alltrim(Str(nOrden))
				aOrden[2,2] := RetAsc(aOrden[2,1],2,.T.)  //100 -> A0
					aAdd(aSX3Cpos,{	"SF1"		,;					// X3_ARQUIVO
									aOrden[2,2]	,;					// X3_ORDEM
									"F1_FECTIMB",;					// X3_CAMPO
									"D"			,;					// X3_TIPO
									8			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Fecha timbre",;				// X3_TITULO
									"Fecha timbre",;				// X3_TITSPA
									"Fecha timbre",; 			    // X3_TITENG
									"Fecha de timbrado CFDi",;		// X3_DESCRIC
									"Fecha de timbrado CFDi",;		// X3_DESCSPA
									"Fecha de timbrado CFDi",;		// X3_DESCENG
									""			,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"V"	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Fecha de timbrado CFDi")
					AADD(aHelpSpa,"Fecha de timbrado CFDi")
					AADD(aHelpEng,"Fecha de timbrado CFDi")

					PutSX1Help("P"+"F1_FECTIMB", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//F1_FECANTF


				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_FECANTF",10)))
				aOrden[3,1] := Alltrim(Str(nOrden))
				 aOrden[3,2] := RetAsc(aOrden[3,1],2,.T.)  //100 -> A0
					aAdd(aSX3Cpos,{	"SF1"		,;					// X3_ARQUIVO
									aOrden[3,2]	,;					// X3_ORDEM
									"F1_FECANTF",;					// X3_CAMPO
									"D"			,;					// X3_TIPO
									8			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Fch Canc Tim",;				// X3_TITULO
									"Fch Canc Tim",;				// X3_TITSPA
									"Fch Canc Tim",;  		    	// X3_TITENG
									"Fecha cancelacion timbre",;	// X3_DESCRIC
									"Fecha cancelacion timbre",;	// X3_DESCSPA
									"Fecha cancelacion timbre",;	// X3_DESCENG
									""			,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"V"	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Fecha de cancelacion del timbre CFDi")
					AADD(aHelpSpa,"Fecha de cancelacion del timbre CFDi")
					AADD(aHelpEng,"Fecha de cancelacion del timbre CFDi")

					PutSX1Help("P"+"F1_FECANTF", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//F1_TIMBRE

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_TIMBRE",10)))
					aOrden[4,1] := Alltrim(Str(nOrden))
					aOrden[4,2] := RetAsc(aOrden[4,1],2,.T.)
					aAdd(aSX3Cpos,{	"SF1"		,;					// X3_ARQUIVO
									aOrden[4,2]	,;					// X3_ORDEM
									"F1_TIMBRE"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									20			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Cert. SAT"	,;					// X3_TITULO
									"Cert. SAT"	,;					// X3_TITSPA
									"Cert. SAT"	,;	 			    // X3_TITENG
									"Certificado SAT",;				// X3_DESCRIC
									"Certificado SAT",;				// X3_DESCSPA
									"Certificado SAT",;				// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"V"	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Certificado del SAT")
					AADD(aHelpSpa,"Certificado del SAT")
					AADD(aHelpEng,"Certificado del SAT")

					PutSX1Help("P"+"F1_TIMBRE", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//CAMPOS SF2 - ENCABEZADO DE FACTURA DE SALIDA

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Campos nuevos en Encabezado de Fact. de SALIDA  (SF2) 	F2_UUID, F2_FECTIMB y SF2_ FECANTF:    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				//F2_UUID
				nOrden		:= ProxOrdem("SF2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F2_UUID",10)))
				aOrden[5,1] := Alltrim(Str(nOrden))
				aOrden[5,2] := RetAsc(aOrden[5,1],2,.T.)  //100 -> A0
					aAdd(aSX3Cpos,{	"SF2"		,;					// X3_ARQUIVO
									aOrden[5,2]	,;					// X3_ORDEM
									"F2_UUID"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									36			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Folio Fiscal"	,;				// X3_TITULO
									"Folio Fiscal"	,;				// X3_TITSPA
									"Folio Fiscal"	,; 			    // X3_TITENG
									"Folio fiscal"	,;				// X3_DESCRIC
									"Folio fiscal"	,;				// X3_DESCSPA
									"Folio fiscal"	,;				// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"V"	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Folio fiscal de timbrado CFDi")
					AADD(aHelpSpa,"Folio fiscal de timbrado CFDi")
					AADD(aHelpEng,"Folio fiscal de timbrado CFDi")

					PutSX1Help("P"+"F2_UUID", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif

				//F2_FECTIMB


				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F2_FECTIMB",10)))
				aOrden[6,1] := Alltrim(Str(nOrden))
				aOrden[6,2] := RetAsc(aOrden[6,1],2,.T.)  //100 -> A0
					aAdd(aSX3Cpos,{	"SF2"		,;					// X3_ARQUIVO
									aOrden[6,2]	,;					// X3_ORDEM
									"F2_FECTIMB",;					// X3_CAMPO
									"D"			,;					// X3_TIPO
									8			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Fecha Timbre"	,;				// X3_TITULO
									"Fecha Timbre"	,;				// X3_TITSPA
									"Fecha Timbre"	,; 			    // X3_TITENG
									"Fecha de timbrado CFDi"	,;	// X3_DESCRIC
									"Fecha de timbrado CFDi"	,;	// X3_DESCSPA
									"Fecha de timbrado CFDi"	,;	// X3_DESCENG
									""			,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"V"	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Fecha de timbrado CFDi")
					AADD(aHelpSpa,"Fecha de timbrado CFDi")
					AADD(aHelpEng,"Fecha de timbrado CFDi")

					PutSX1Help("P"+"F2_FECTIMB", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif

				//F2_FECANTF

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F2_FECANTF",10)))
				aOrden[7,1] := Alltrim(Str(nOrden))
				aOrden[7,2] := RetAsc(aOrden[7,1],2,.T.)  //100 -> A0
					aAdd(aSX3Cpos,{	"SF2"		,;					// X3_ARQUIVO
									aOrden[7,2]	,;					// X3_ORDEM
									"F2_FECANTF",;					// X3_CAMPO
									"D"			,;					// X3_TIPO
									8			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Fch Canc Tim"	,;				// X3_TITULO
									"Fch Canc Tim"	,;				// X3_TITSPA
									"Fch Canc Tim"	,; 		    	// X3_TITENG
									"Fecha cancelacion timbre"	,;	// X3_DESCRIC
									"Fecha cancelacion timbre"	,;	// X3_DESCSPA
									"Fecha cancelacion timbre"	,;	// X3_DESCENG
									""			,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"V"	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Fecha de cancelacion del timbre CFDi")
					AADD(aHelpSpa,"Fecha de cancelacion del timbre CFDi")
					AADD(aHelpEng,"Fecha de cancelacion del timbre CFDi")

					PutSX1Help("P"+"F2_FECANTF", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif


				//F2_TIMBRE

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F2_TIMBRE",10)))
					aOrden[4,1] := Alltrim(Str(nOrden))
					aOrden[4,2] := RetAsc(aOrden[4,1],2,.T.)
					aAdd(aSX3Cpos,{	"SF2"		,;					// X3_ARQUIVO
									aOrden[4,2]	,;					// X3_ORDEM
									"F2_TIMBRE"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									20			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Cert. SAT"	,;					// X3_TITULO
									"Cert. SAT"	,;					// X3_TITSPA
									"Cert. SAT"	,;	 			    // X3_TITENG
									"Certificado SAT"	,;			// X3_DESCRIC
									"Certificado SAT"	,;			// X3_DESCSPA
									"Certificado SAT"	,;			// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"V"	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Certificado del SAT")
					AADD(aHelpSpa,"Certificado del SAT")
					AADD(aHelpEng,"Certificado del SAT")

					PutSX1Help("P"+"F2_TIMBRE", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//CAMPOS SF2 - ENCABEZADO DE FACTURA DE SALIDA

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Agrega nuevos parametros MV_PROXYSR, MV_PROXYIP, MV_PROXYPT, MV_PROXYAW, MV_PROXYUR, MV_PROXYPW, MV_PROXYDM   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				//MV_PROXYSR
				aAdd(aSX6Cpos,{ "",;													//	"X6_FIL"
								"MV_PROXYSR",;											//	"X6_VAR"
								"L"		,;												//	"X6_TIPO"
								"Empleo de Proxy Server",;								// 	"X6_DESCRIC"
								"Empleo de Proxy Server",;								// 	"X6_DSCSPA"
								"Empleo de Proxy Server",;								// 	"X6_DSCENG"
								"",;													// 	"X6_DESC1"
								"",;													// 	"X6_DSCSPA1"
								"",;													// 	"X6_DSCENG1"
								"",;													//	"X6_DESC2"
								"",;													//	"X6_DSCSPA2"
								"",;													//	"X6_DSCENG2"
								".F.",;													//	"X6_CONTEUD"
								".F.",;													//	"X6_CONTSPA"
								".F.",;													//	"X6_CONTENG"
								"U",;													//	"X6_PROPRI"
								"" })

				//MV_PROXYIP
				aAdd(aSX6Cpos,{ "",;													//	"X6_FIL"
								"MV_PROXYIP",;											//	"X6_VAR"
								"C"		,;												//	"X6_TIPO"
								"IP del Proxy Server",;									// 	"X6_DESCRIC"
								"IP del Proxy Server",;									// 	"X6_DSCSPA"
								"IP del Proxy Server",;									// 	"X6_DSCENG"
								"",;													// 	"X6_DESC1"
								"",;													// 	"X6_DSCSPA1"
								"",;													// 	"X6_DSCENG1"
								"",;													//	"X6_DESC2"
								"",;													//	"X6_DSCSPA2"
								"",;													//	"X6_DSCENG2"
								"",;													//	"X6_CONTEUD"
								"",;													//	"X6_CONTSPA"
								"",;													//	"X6_CONTENG"
								"U",;													//	"X6_PROPRI"
								"" })

				//MV_PROXYPT
				aAdd(aSX6Cpos,{ "",;													//	"X6_FIL"
								"MV_PROXYPT",;											//	"X6_VAR"
								"N"		,;												//	"X6_TIPO"
								"Puerto del Proxy Server",;								// 	"X6_DESCRIC"
								"Puerto del Proxy Server",;								// 	"X6_DSCSPA"
								"Puerto del Proxy Server",;								// 	"X6_DSCENG"
								"",;													// 	"X6_DESC1"
								"",;													// 	"X6_DSCSPA1"
								"",;													// 	"X6_DSCENG1"
								"",;													//	"X6_DESC2"
								"",;													//	"X6_DSCSPA2"
								"",;													//	"X6_DSCENG2"
								"0",;													//	"X6_CONTEUD"
								"0",;													//	"X6_CONTSPA"
								"0",;													//	"X6_CONTENG"
								"U",;													//	"X6_PROPRI"
								"" })

				//MV_PROXYAW
				aAdd(aSX6Cpos,{ "",;													//	"X6_FIL"
								"MV_PROXYAW",;											//	"X6_VAR"
								"L"		,;												//	"X6_TIPO"
								"Autenticación en Proxy con credenciales Windows",;		// 	"X6_DESCRIC"
								"Autenticación en Proxy con credenciales Windows",;		// 	"X6_DSCSPA"
								"Autenticación en Proxy con credenciales Windows",;		// 	"X6_DSCENG"
								"",;													// 	"X6_DESC1"
								"",;													// 	"X6_DSCSPA1"
								"",;													// 	"X6_DSCENG1"
								"",;													//	"X6_DESC2"
								"",;													//	"X6_DSCSPA2"
								"",;													//	"X6_DSCENG2"
								".F.",;													//	"X6_CONTEUD"
								".F.",;													//	"X6_CONTSPA"
								".F.",;													//	"X6_CONTENG"
								"U",;													//	"X6_PROPRI"
								"" })

				//MV_PROXYUR
				aAdd(aSX6Cpos,{ "",;													//	"X6_FIL"
								"MV_PROXYUR",;											//	"X6_VAR"
								"C"		,;												//	"X6_TIPO"
								"Usuario para autenticar Proxy Server",;				// 	"X6_DESCRIC"
								"Usuario para autenticar Proxy Server",;				// 	"X6_DSCSPA"
								"Usuario para autenticar Proxy Server",;				// 	"X6_DSCENG"
								"",;													// 	"X6_DESC1"
								"",;													// 	"X6_DSCSPA1"
								"",;													// 	"X6_DSCENG1"
								"",;													//	"X6_DESC2"
								"",;													//	"X6_DSCSPA2"
								"",;													//	"X6_DSCENG2"
								"",;													//	"X6_CONTEUD"
								"",;													//	"X6_CONTSPA"
								"",;													//	"X6_CONTENG"
								"U",;													//	"X6_PROPRI"
								"" })

				//MV_PROXYPW
				aAdd(aSX6Cpos,{ "",;													//	"X6_FIL"
								"MV_PROXYPW",;											//	"X6_VAR"
								"C"		,;												//	"X6_TIPO"
								"Clave para autenticar Proxy Server",;					// 	"X6_DESCRIC"
								"Clave para autenticar Proxy Server",;					// 	"X6_DSCSPA"
								"Clave para autenticar Proxy Server",;					// 	"X6_DSCENG"
								"",;													// 	"X6_DESC1"
								"",;													// 	"X6_DSCSPA1"
								"",;													// 	"X6_DSCENG1"
								"",;													//	"X6_DESC2"
								"",;													//	"X6_DSCSPA2"
								"",;													//	"X6_DSCENG2"
								"",;													//	"X6_CONTEUD"
								"",;													//	"X6_CONTSPA"
								"",;													//	"X6_CONTENG"
								"U",;													//	"X6_PROPRI"
								"" })

				//MV_PROXYDM
				aAdd(aSX6Cpos,{ "",;													//	"X6_FIL"
								"MV_PROXYDM",;											//	"X6_VAR"
								"C"		,;												//	"X6_TIPO"
								"Dominio para autenticar Proxy Server",;				// 	"X6_DESCRIC"
								"Dominio para autenticar Proxy Server",;				// 	"X6_DSCSPA"
								"Dominio para autenticar Proxy Server",;				// 	"X6_DSCENG"
								"",;													// 	"X6_DESC1"
								"",;													// 	"X6_DSCSPA1"
								"",;													// 	"X6_DSCENG1"
								"",;													//	"X6_DESC2"
								"",;													//	"X6_DSCSPA2"
								"",;													//	"X6_DSCENG2"
								"",;													//	"X6_CONTEUD"
								"",;													//	"X6_CONTSPA"
								"",;													//	"X6_CONTENG"
								"U",;													//	"X6_PROPRI"
								"" })

			EndIf

			If ( cAtu == "02" )

				IF SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CTBMPAG"))
					cTblMpago := SuperGetmv( "MV_CTBMPAG" )
				Else

					If !ValParamE(@cTblMpago)
						Return
					EndIf
					aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;
					"MV_CTBMPAG",;
					"C",;
					"Tabla generica de metodos de pago del SAT         ",;
					"Tabla generica de metodos de pago del SAT         ",;
					"Tabla generica de metodos de pago del SAT         ",;
					'',;
					'',;
					'',;
					'',;
					'',;
					'',;
					cTblMpago,;
					cTblMpago,;
					cTblMpago,;
					"U",;
					""	})
				EndIf
				
				dbSelectArea("SX5")
				SX5->( dbSetOrder( 1 ) )
				IF dbSeek(xFilial("SX5")+cTblMpago+'01')
					while SX5->X5_TABELA == cTblMpago
						reclock("SX5",.F.)
						SX5->(DBDELETE())
						MsUnLock()
						SX5->(dbskip())
					End
				EndIf	      
		       
						aEstrut := { "X5_FILIAL", "X5_TABELA", "X5_CHAVE", "X5_DESCRI", "X5_DESCSPA", "X5_DESCENG" }
						DbSelectArea("SX5")
						SX5->(DbSetOrder(1))
						IF !dbSeek(xFilial("SX5")+"00"+cTblMpago)
							aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), "00", cTblMpago, "Metodos de Pago", "Metodos de Pago", "Metodos de Pago" })
						EndIf
						aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblMpago, "01", "Efectivo", "Efectivo", "Efectivo"})
						aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblMpago, "02", "Cheque Nominativo", "Cheque Nominativo", "Cheque Nominativo"})
						aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblMpago, "03", "Transferencia electrónica de fondos", "Transferencia electrónica de fondos", "Transferencia electrónica de fondos"})
						aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblMpago, "04", "Tarjeta de crédito", "Tarjeta de crédito", "Tarjeta de crédito"})
						aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblMpago, "05", "Monedero electrónico", "Monedero electrónico", "Monedero electrónico"})
						aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblMpago, "06", "Dinero electrónico", "Dinero electrónico", "Dinero electrónico"})
						aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblMpago, "08", "Vales de despensa", "Vales de despensa", "Vales de despensa"})
						aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblMpago, "28", "Tarjeta de débito", "Tarjeta de débito", "Tarjeta de débito"})
						aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblMpago, "29", "Tarjeta de Servicio", "Tarjeta de Servicio", "Tarjeta de Servicio"})
						aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblMpago, "99", "Otros", "Otros", "Otros"})

						For nI := 1 To Len( aSX5 )
								RecLock( "SX5", .T. )
								For nJ := 1 To Len( aSX5[nI] )
									If FieldPos( aEstrut[nJ] ) > 0
										FieldPut( FieldPos( aEstrut[nJ] ), aSX5[nI][nJ] )
									EndIf
								Next nJ
								MsUnLock()
						Next nI

				dbSelectArea("SXB")
				dbSetOrder(1)
				If !SXB->(dbSeek(PADR("MPAGO", Len(SXB->XB_ALIAS))))
					aAdd(aSXBCpos,{"MPAGO",      "1",         "01",        "RE",        "Metodo de Pago",    "Metodo de Pago",        "Metodo de Pago",   "SX5"  })
					aAdd(aSXBCpos,{"MPAGO",      "2",         "01",        "01",          ""        ,        ""      ,            ""      ,   "MPAGO()"})
					aAdd(aSXBCpos,{"MPAGO",      "5",         "01",        "",            ""        ,        ""      ,            ""      ,   "M->A1_MPAGO"})
				EndIf


				dbSelectArea("SX3")
		       dbSetOrder(2)
				IF dbSeek("A1_MPAGO")
					RecLock("SX3",.F.)
					dbDelete()
					MsUnLock()
				EndIf
					cOrd 	:= ProxOrdem("SA1")
					ncont 	:= Alltrim(Str(cOrd))
					cOrdAux	:= RetAsc(ncont,2,.T.)

					aAdd(aSX3Cpos,{	"SA1" 		,;					// X3_ARQUIVO
									cOrdAux      ,;					// X3_ORDEM
									"A1_MPAGO",;					// X3_CAMPO
									"C"     	,;					// X3_TIPO
									40          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Metodo Pago" 	,;				// X3_TITULO
									"Metodo Pago" 	,;				// X3_TITSPA
									"Metodo Pago"	,;		// X3_TITENG
									"Metodo de Pago",;	// X3_DESCRIC
									"Metodo de Pago",;	// X3_DESCSPA
									"Metodo de Pago",;	// X3_DESCENG
									"!@"       		,;				// X3_PICTURE
									"",;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									"" 	,;							// X3_RELACAO
									"MPAGO"	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"€" 	,;							// X3_OBRIGAT
									"" 	,;	// X3_VLDUSER
									"" 		,;						// X3_CBOX
									""		,;						// X3_CBOXSPA
									""		,;						// X3_CBOXENG
									""     	,;						// X3_PICTVAR
									""     	,;						// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;						// X3_GRPSXG
									"3"    	,;						// X3_FOLDER
									"S"} )							// X3_PYME
			EndIf

			If cAtu == "03"

				//Validación
				IF SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_FATUMA"))
					cTblUMA := SuperGetmv("MV_FATUMA")
				Else
					If !ValParCFDI(@cTblUMA)
						Return
					EndIf

					aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;
					"MV_FATUMA",;
					"C",;
					"Tabla generica de unidades de medida para Comercio Internacional",;
					"Tabla generica de unidades de medida para Comercio Internacional",;
					"Tabla generica de unidades de medida para Comercio Internacional",;
					'',;
					'',;
					'',;
					'',;
					'',;
					'',;
					cTblUMA,;
					cTblUMA,;
					cTblUMA,;
					"U",;
					""	})
				EndIf


				//Creación de tabla de fracciones arancelarias
				If  !SX2->(dbseek("RSB"))
			        //        {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME",                  "X2_NOMESPA",     "X2_NOMEENG",  "X2_ROTINA",  "X2_MODO", "X2_DELET", "X2_TTS",        "X2_UNICO",						"X2_PYME","X2_MODOUN", "X2_MODOEMP"}
					aadd(aSX2Cpos,{"RSB","","RSB","Fracciones Arancelarias","Fracciones Arancelarias","Fracciones Arancelarias",   "",           "C",        0,         "", 				"RSB_FILIAL+RSB_FRACC+RSB_PAIS", 	"N",			"C",			"C"})
					//             "INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"
					aadd(aSiXCpos,{"RSB",   "1",   "RSB_FILIAL+RSB_FRACC+RSB_PAIS", "Fracción+País", "Fracción+País", "Fracción+País", "S", "", "", "S"})
					aadd(aSiXCpos,{"RSB",   "2",   "RSB_FILIAL+RSB_PAIS+RSB_FRACC", "País+Fracc", "País+Fracc", "País+Fracc", "S", "", "", "S"})
				EndIf

				//RSB_FILIAL
				nOrden	:= ProxOrdem("RSB") //Buscar el siguiente consecutivo para agregar los campos a la tabla RSB //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RSB_FILIAL",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"RSB",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"RSB_FILIAL",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									TAMSX3("F1_FILIAL")[1],;		// X3_TAMANHO
									TAMSX3("F1_FILIAL")[2],;		// X3_DECIMAL
									"Filial.",;				// X3_TITULO
									"Filial.",;				// X3_TITSPA
									"Filial.",; 				// X3_TITENG
									"Filial.",;		// X3_DESCRIC
									"Filial.",;		// X3_DESCSPA
									"Filial.",;		// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									"",;// X3_VALID
									""	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									""	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									"N"	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"",;// X3_CBOX
									"",;// X3_CBOXSPA
									"",;// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME
					nOrden ++
				Endif


				//RSB_FRACC
				nOrden	:= ProxOrdem("RSB") //Buscar el siguiente consecutivo para agregar los campos a la tabla RSB //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RSB_FRACC",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"RSB",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"RSB_FRACC",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									10,;		// X3_TAMANHO
									0,;		// X3_DECIMAL
									"Fracción",;				// X3_TITULO
									"Fracción",;				// X3_TITSPA
									"Fracción",; 				// X3_TITENG
									"Fracción.",;		// X3_DESCRIC
									"Fracción.",;		// X3_DESCSPA
									"Fracción.",;		// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									"IIF(INCLUI,MTA446FracVld(),)",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S"	,;							// X3_BROWSE
									""	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									"S"	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"",;// X3_CBOX
									"",;// X3_CBOXSPA
									"",;// X3_CBOXENG
									""	,;							// X3_PICTVAR
									"INCLUI"	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código homologado para OMA.")
					AADD(aHelpSpa,"Código homologado para OMA.")
					AADD(aHelpEng,"Código homologado para OMA.")

					PutSX1Help("P"+"RSB_FRACC", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//RSB_PAIS
				nOrden	:= ProxOrdem("RSB") //Buscar el siguiente consecutivo para agregar los campos a la tabla RSB //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RSB_PAIS",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"RSB",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"RSB_PAIS",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									3,;		// X3_TAMANHO
									0,;		// X3_DECIMAL
									"Cod. País",;				// X3_TITULO
									"Cod. País",;				// X3_TITSPA
									"Cod. País",; 				// X3_TITENG
									"Código País.",;		// X3_DESCRIC
									"Código País.",;		// X3_DESCSPA
									"Código País.",;		// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									"IIF(INCLUI,MTA446FracVld(),) .And. ExistCpo('SYA', M->RSB_PAIS)",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									"SYA"	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S"	,;							// X3_BROWSE
									""	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									"S"	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"",;// X3_CBOX
									"",;// X3_CBOXSPA
									"",;// X3_CBOXENG
									""	,;							// X3_PICTVAR
									"INCLUI"	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código país origen de la mercancía.")
					AADD(aHelpSpa,"Código país origen de la mercancía.")
					AADD(aHelpEng,"Código país origen de la mercancía.")

					PutSX1Help("P"+"RSB_PAIS", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//RSB_DESC
				nOrden	:= ProxOrdem("RSB") //Buscar el siguiente consecutivo para agregar los campos a la tabla RSB //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RSB_DESC",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"RSB",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"RSB_DESC",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									20,;		// X3_TAMANHO
									0,;		// X3_DECIMAL
									"Descripción",;				// X3_TITULO
									"Descripción",;				// X3_TITSPA
									"Descripción",; 				// X3_TITENG
									"Descripción.",;		// X3_DESCRIC
									"Descripción.",;		// X3_DESCSPA
									"Descripción.",;		// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									"",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S"	,;							// X3_BROWSE
									""	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									"S"	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"",;// X3_CBOX
									"",;// X3_CBOXSPA
									"",;// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Descripción de la fracción.")
					AADD(aHelpSpa,"Descripción de la fracción.")
					AADD(aHelpEng,"Descripción de la fracción.")

					PutSX1Help("P"+"RSB_DESC", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//RSB_TASA
				nOrden	:= ProxOrdem("RSB") //Buscar el siguiente consecutivo para agregar los campos a la tabla RSB //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RSB_TASA",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"RSB",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"RSB_TASA",;					// X3_CAMPO
									"N"			,;					// X3_TIPO
									8,;		// X3_TAMANHO
									4,;		// X3_DECIMAL
									"% Tasa",;				// X3_TITULO
									"% Tasa",;				// X3_TITSPA
									"% Tasa",; 				// X3_TITENG
									"% Tasa.",;		// X3_DESCRIC
									"% Tasa.",;		// X3_DESCSPA
									"% Tasa.",;		// X3_DESCENG
									"@E 999.9999"		,;					// X3_PICTURE
									"",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S"	,;							// X3_BROWSE
									""	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									"N"	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"",;// X3_CBOX
									"",;// X3_CBOXSPA
									"",;// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Porcentaje que se aplica al valor ")
					AADD(aHelpPor,"aduanal de la mercancía.")
					AADD(aHelpSpa,"Porcentaje que se aplica al valor ")
					AADD(aHelpSpa,"aduanal de la mercancía.")
					AADD(aHelpEng,"Porcentaje que se aplica al valor ")
					AADD(aHelpEng,"aduanal de la mercancía.")

					PutSX1Help("P"+"RSB_TASA", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//RSB_UMT
				nOrden	:= ProxOrdem("RSB") //Buscar el siguiente consecutivo para agregar los campos a la tabla RSB //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RSB_UMT",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"RSB",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"RSB_UMT",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									2,;		// X3_TAMANHO
									0,;		// X3_DECIMAL
									"UMT",;				// X3_TITULO
									"UMT",;				// X3_TITSPA
									"UMT",; 				// X3_TITENG
									"Unidades de medida TIGIE.",;		// X3_DESCRIC
									"Unidades de medida TIGIE.",;		// X3_DESCSPA
									"Unidades de medida TIGIE.",;		// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									"ExistCpo('SAH', M->RSB_UMT)",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									"SAH"	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S"	,;							// X3_BROWSE
									""	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									"S"	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"",;// X3_CBOX
									"",;// X3_CBOXSPA
									"",;// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Unidades de Medida TIGIE.")
					AADD(aHelpSpa,"Unidades de Medida TIGIE.")
					AADD(aHelpEng,"Unidades de Medida TIGIE.")

					PutSX1Help("P"+"RSB_UMT", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//RSB_IVA
				nOrden	:= ProxOrdem("RSB") //Buscar el siguiente consecutivo para agregar los campos a la tabla RSB //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("RSB_IVA",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"RSB",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"RSB_IVA",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									1,;		// X3_TAMANHO
									0,;		// X3_DECIMAL
									"Tipo IVA",;				// X3_TITULO
									"Tipo IVA",;				// X3_TITSPA
									"Tipo IVA",; 				// X3_TITENG
									"Unidad Tipo de IVA.",;		// X3_DESCRIC
									"Unidad Tipo de IVA.",;		// X3_DESCSPA
									"Unidad Tipo de IVA.",;		// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									"",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									"SAH"	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									""	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									"S"	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"1=16;2=Cero",;// X3_CBOX
									"1=16;2=Cero",;// X3_CBOXSPA
									"1=16;2=Cero",;// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Tasa de IVA que se aplica al importe ")
					AADD(aHelpPor,"del impuesto a pagar por la mercancía.")
					AADD(aHelpSpa,"Tasa de IVA que se aplica al importe ")
					AADD(aHelpSpa,"del impuesto a pagar por la mercancía.")
					AADD(aHelpEng,"Tasa de IVA que se aplica al importe ")
					AADD(aHelpEng,"del impuesto a pagar por la mercancía.")

					PutSX1Help("P"+"RSB_IVA", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//CAMPOS SF1 - FACTURA DE ENTRADA

				//F1_TIPOPE
				nOrden		:= ProxOrdem("SF1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_TIPOPE",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SF1",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"F1_TIPOPE",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									1			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Tipo Opera.",;				// X3_TITULO
									"Tipo Opera.",;				// X3_TITSPA
									"Tipo Opera.",; 				// X3_TITENG
									"Tipo de operación.",;		// X3_DESCRIC
									"Tipo de operación.",;		// X3_DESCSPA
									"Tipo de operación.",;		// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									"Vazio() .Or. (Pertence('A2') .And. ValTipoOpe(1))",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"A=Exportación de servicios;2=Exportación",;// X3_CBOX
									"A=Exportación de servicios;2=Exportación",;// X3_CBOXSPA
									"A=Exportación de servicios;2=Exportación",;// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Tipo de operación de comercio ")
					AADD(aHelpPor,"exterior que se realiza.")
					AADD(aHelpSpa,"Tipo de operación de comercio ")
					AADD(aHelpSpa,"exterior que se realiza.")
					AADD(aHelpEng,"Tipo de operación de comercio ")
					AADD(aHelpEng,"exterior que se realiza.")

					PutSX1Help("P"+"F1_TIPOPE", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//F1_CVEPED
				nOrden	:= ProxOrdem("SF1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_CVEPED",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SF1",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"F1_CVEPED",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									2			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Clv. Ped.",;					// X3_TITULO
									"Clv. Ped.",;					// X3_TITSPA
									"Clv. Ped.",; 			    // X3_TITENG
									"Clave de pedimento.",;		// X3_DESCRIC
									"Clave de pedimento.",;		// X3_DESCSPA
									"Clave de pedimento.",;		// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Clave de pedimento que se haya declarado.")
					AADD(aHelpSpa,"Clave de pedimento que se haya declarado.")
					AADD(aHelpEng,"Clave de pedimento que se haya declarado.")

					PutSX1Help("P"+"F1_CVEPED", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//F1_CERORI
				nOrden	:= ProxOrdem("SF1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_CERORI",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SF1",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"F1_CERORI",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									1			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Cer. Origen.",;				// X3_TITULO
									"Cer. Origen.",;				// X3_TITSPA
									"Cer. Origen.",; 			    // X3_TITENG
									"Certificado de origen.",;	// X3_DESCRIC
									"Certificado de origen.",;	// X3_DESCSPA
									"Certificado de origen.",;	// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									"Vazio() .Or. Pertence('01')",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"0=No Funge como certificado de origen;1=Funge como certificado de origen",;// X3_CBOX
									"0=No Funge como certificado de origen;1=Funge como certificado de origen",;// X3_CBOXSPA
									"0=No Funge como certificado de origen;1=Funge como certificado de origen",;// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Certificados de Origen de los Tratados ")
					AADD(aHelpPor,"de Libre Comercio que tiene México ")
					AADD(aHelpPor,"con diversos países.")
					AADD(aHelpSpa,"Certificados de Origen de los Tratados ")
					AADD(aHelpSpa,"de Libre Comercio que tiene México ")
					AADD(aHelpSpa,"con diversos países.")
					AADD(aHelpEng,"Certificados de Origen de los Tratados ")
					AADD(aHelpEng,"de Libre Comercio que tiene México ")
					AADD(aHelpEng,"con diversos países.")

					PutSX1Help("P"+"F1_CERORI", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//F1_NUMCER
				nOrden	:= ProxOrdem("SF1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_NUMCER",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SF1",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"F1_NUMCER",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									40			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"No. Cer. Or.",;				// X3_TITULO
									"No. Cer. Or.",;				// X3_TITSPA
									"No. Cer. Or.",; 			    // X3_TITENG
									"Cert. origen o folio.",;	// X3_DESCRIC
									"Cert. origen o folio.",;	// X3_DESCSPA
									"Cert. origen o folio.",;	// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Folio del certificado de origen o el ")
					AADD(aHelpPor,"folio fiscal del CFDI con el que se pagó ")
					AADD(aHelpPor,"la expedición del certificado de origen.")
					AADD(aHelpSpa,"Folio del certificado de origen o el ")
					AADD(aHelpSpa,"folio fiscal del CFDI con el que se pagó ")
					AADD(aHelpSpa,"la expedición del certificado de origen.")
					AADD(aHelpEng,"Folio del certificado de origen o el ")
					AADD(aHelpEng,"folio fiscal del CFDI con el que se pagó ")
					AADD(aHelpEng,"la expedición del certificado de origen.")

					PutSX1Help("P"+"F1_NUMCER", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//F1_EXPCONF
				nOrden	:= ProxOrdem("SF1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_EXPCONF",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SF1",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"F1_EXPCONF",;				// X3_CAMPO
									"C"			,;					// X3_TIPO
									50			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"No. Exporta.",;			// X3_TITULO
									"No. Exporta.",;			// X3_TITSPA
									"No. Exporta.",; 			// X3_TITENG
									"No. exportador confiable.",;// X3_DESCRIC
									"No. exportador confiable.",;// X3_DESCSPA
									"No. exportador confiable.",;// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Número de exportador confiable.")
					AADD(aHelpSpa,"Número de exportador confiable.")
					AADD(aHelpEng,"Número de exportador confiable.")

					PutSX1Help("P"+"F1_EXPCONF", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//F1_INCOTER
				nOrden	:= ProxOrdem("SF1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_INCOTER",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SF1",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"F1_INCOTER",;				// X3_CAMPO
									"C"			,;					// X3_TIPO
									3			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Incoterm",;					// X3_TITULO
									"Incoterm",;					// X3_TITSPA
									"Incoterm",; 			    	// X3_TITENG
									"Clave del INCOTERM de la factura.",;// X3_DESCRIC
									"Clave del INCOTERM de la factura.",;// X3_DESCSPA
									"Clave del INCOTERM de la factura.",;// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									"SYJ"	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Clave del INCOTERM aplicable a la factura.")
					AADD(aHelpSpa,"Clave del INCOTERM aplicable a la factura.")
					AADD(aHelpEng,"Clave del INCOTERM aplicable a la factura.")

					PutSX1Help("P"+"F1_INCOTER", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//F1_SUBDIV
				nOrden	:= ProxOrdem("SF1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_SUBDIV",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SF1",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"F1_SUBDIV",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									1			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Subdivisión",;				// X3_TITULO
									"Subdivisión",;				// X3_TITSPA
									"Subdivisión",; 			    // X3_TITENG
									"Factura subdivisión.",;		// X3_DESCRIC
									"Factura subdivisión.",;		// X3_DESCSPA
									"Factura subdivisión.",;		// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									"Vazio() .Or. Pertence('01')",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"0=No tiene Subdivisión;1=Sí tiene Subdivisión",;// X3_CBOX
									"0=No tiene Subdivisión;1=Sí tiene Subdivisión",;// X3_CBOXSPA
									"0=No tiene Subdivisión;1=Sí tiene Subdivisión",;// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Factura tiene o no subdivisión.")
					AADD(aHelpSpa,"Factura tiene o no subdivisión.")
					AADD(aHelpEng,"Factura tiene o no subdivisión.")

					PutSX1Help("P"+"F1_SUBDIV", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//F1_OBSERV
				nOrden	:= ProxOrdem("SF1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_OBSERV",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SF1",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"F1_OBSERV",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									300			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Obs.",;						// X3_TITULO
									"Obs.",;						// X3_TITSPA
									"Obs.",; 			    		// X3_TITENG
									"Observaciones.",;			// X3_DESCRIC
									"Observaciones.",;			// X3_DESCSPA
									"Observaciones.",;			// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Observaciones.")
					AADD(aHelpSpa,"Observaciones.")
					AADD(aHelpEng,"Observaciones.")

					PutSX1Help("P"+"F1_OBSERV", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//F1_TCUSD
				nOrden	:= ProxOrdem("SF1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_TCUSD",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SF1",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"F1_TCUSD",;					// X3_CAMPO
									"N"			,;					// X3_TIPO
									11			,;					// X3_TAMANHO
									4			,;					// X3_DECIMAL
									"Cambio USD",;				// X3_TITULO
									"Cambio USD",;				// X3_TITSPA
									"Cambio USD",;				// X3_TITENG
									"Tipo cambio USD.",;			// X3_DESCRIC
									"Tipo cambio USD.",;			// X3_DESCSPA
									"Tipo cambio USD.",;			// X3_DESCENG
									"@E 999,999.9999",;			// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Número de pesos mexicanos que equivalen ")
					AADD(aHelpPor,"a un dólar de Estados Unidos.")
					AADD(aHelpSpa,"Número de pesos mexicanos que equivalen ")
					AADD(aHelpSpa,"a un dólar de Estados Unidos.")
					AADD(aHelpEng,"Número de pesos mexicanos que equivalen ")
					AADD(aHelpEng,"a un dólar de Estados Unidos.")

					PutSX1Help("P"+"F1_TCUSD", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//F1_TOTUSD
				nOrden	:= ProxOrdem("SF1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_TOTUSD",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SF1",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"F1_TOTUSD",;					// X3_CAMPO
									"N"			,;					// X3_TIPO
									14			,;					// X3_TAMANHO
									2			,;					// X3_DECIMAL
									"Total USD",;					// X3_TITULO
									"Total USD",;					// X3_TITSPA
									"Total USD",;					// X3_TITENG
									"Total USD.",;				// X3_DESCRIC
									"Total USD.",;				// X3_DESCSPA
									"Total USD.",;				// X3_DESCENG
									"@E 99,999,999,999.99",;		// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Importe total del comprobante en ")
					AADD(aHelpPor,"dólares de Estados Unidos.")
					AADD(aHelpSpa,"Importe total del comprobante en ")
					AADD(aHelpSpa,"dólares de Estados Unidos.")
					AADD(aHelpEng,"Importe total del comprobante en ")
					AADD(aHelpEng,"dólares de Estados Unidos.")

					PutSX1Help("P"+"F1_TOTUSD", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//CAMPOS SF2 - FACTURA DE SALIDA

				//F2_TIPOPE
				nOrden		:= ProxOrdem("SF2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF2 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F2_TIPOPE",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SF2",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"F2_TIPOPE",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									1			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Tipo Opera.",;				// X3_TITULO
									"Tipo Opera.",;				// X3_TITSPA
									"Tipo Opera.",; 				// X3_TITENG
									"Tipo de operación.",;		// X3_DESCRIC
									"Tipo de operación.",;		// X3_DESCSPA
									"Tipo de operación.",;		// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									"Vazio() .Or. (Pertence('A2') .And. ValTipoOpe(2))",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"A=Exportación de servicios;2=Exportación",;// X3_CBOX
									"A=Exportación de servicios;2=Exportación",;// X3_CBOXSPA
									"A=Exportación de servicios;2=Exportación",;// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Tipo de operación de comercio ")
					AADD(aHelpPor,"exterior que se realiza.")
					AADD(aHelpSpa,"Tipo de operación de comercio ")
					AADD(aHelpSpa,"exterior que se realiza.")
					AADD(aHelpEng,"Tipo de operación de comercio ")
					AADD(aHelpEng,"exterior que se realiza.")

					PutSX1Help("P"+"F2_TIPOPE", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//F2_CVEPED
				nOrden	:= ProxOrdem("SF2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF2 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F2_CVEPED",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SF2",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"F2_CVEPED",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									2			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Clv. Ped.",;					// X3_TITULO
									"Clv. Ped.",;					// X3_TITSPA
									"Clv. Ped.",; 			    // X3_TITENG
									"Clave de pedimento.",;		// X3_DESCRIC
									"Clave de pedimento.",;		// X3_DESCSPA
									"Clave de pedimento.",;		// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Clave de pedimento que se haya declarado.")
					AADD(aHelpSpa,"Clave de pedimento que se haya declarado.")
					AADD(aHelpEng,"Clave de pedimento que se haya declarado.")

					PutSX1Help("P"+"F2_CVEPED", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//F2_CERORI
				nOrden	:= ProxOrdem("SF2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF2 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F2_CERORI",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SF2",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"F2_CERORI",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									1			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Cer. Origen.",;				// X3_TITULO
									"Cer. Origen.",;				// X3_TITSPA
									"Cer. Origen.",; 			    // X3_TITENG
									"Certificado de origen.",;	// X3_DESCRIC
									"Certificado de origen.",;	// X3_DESCSPA
									"Certificado de origen.",;	// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									"Vazio() .Or. Pertence('01')",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"0=No Funge como certificado de origen;1=Funge como certificado de origen",;// X3_CBOX
									"0=No Funge como certificado de origen;1=Funge como certificado de origen",;// X3_CBOXSPA
									"0=No Funge como certificado de origen;1=Funge como certificado de origen",;// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Certificados de Origen de los Tratados ")
					AADD(aHelpPor,"de Libre Comercio que tiene México ")
					AADD(aHelpPor,"con diversos países.")
					AADD(aHelpSpa,"Certificados de Origen de los Tratados ")
					AADD(aHelpSpa,"de Libre Comercio que tiene México ")
					AADD(aHelpSpa,"con diversos países.")
					AADD(aHelpEng,"Certificados de Origen de los Tratados ")
					AADD(aHelpEng,"de Libre Comercio que tiene México ")
					AADD(aHelpEng,"con diversos países.")

					PutSX1Help("P"+"F2_CERORI", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//F2_NUMCER
				nOrden	:= ProxOrdem("SF2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF2 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F2_NUMCER",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SF2",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"F2_NUMCER",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									40			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"No. Cer. Or.",;				// X3_TITULO
									"No. Cer. Or.",;				// X3_TITSPA
									"No. Cer. Or.",; 			    // X3_TITENG
									"Cert. origen o folio.",;	// X3_DESCRIC
									"Cert. origen o folio.",;	// X3_DESCSPA
									"Cert. origen o folio.",;	// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Folio del certificado de origen o el ")
					AADD(aHelpPor,"folio fiscal del CFDI con el que se pagó ")
					AADD(aHelpPor,"la expedición del certificado de origen.")
					AADD(aHelpSpa,"Folio del certificado de origen o el ")
					AADD(aHelpSpa,"folio fiscal del CFDI con el que se pagó ")
					AADD(aHelpSpa,"la expedición del certificado de origen.")
					AADD(aHelpEng,"Folio del certificado de origen o el ")
					AADD(aHelpEng,"folio fiscal del CFDI con el que se pagó ")
					AADD(aHelpEng,"la expedición del certificado de origen.")

					PutSX1Help("P"+"F2_NUMCER", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//F2_EXPCONF
				nOrden	:= ProxOrdem("SF2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF2 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F2_EXPCONF",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SF2",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"F2_EXPCONF",;				// X3_CAMPO
									"C"			,;					// X3_TIPO
									50			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"No. Exporta.",;			// X3_TITULO
									"No. Exporta.",;			// X3_TITSPA
									"No. Exporta.",; 			// X3_TITENG
									"No. exportador confiable.",;// X3_DESCRIC
									"No. exportador confiable.",;// X3_DESCSPA
									"No. exportador confiable.",;// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Número de exportador confiable.")
					AADD(aHelpSpa,"Número de exportador confiable.")
					AADD(aHelpEng,"Número de exportador confiable.")

					PutSX1Help("P"+"F2_EXPCONF", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//F2_INCOTER
				nOrden	:= ProxOrdem("SF2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF2 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F2_INCOTER",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SF2",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"F2_INCOTER",;				// X3_CAMPO
									"C"			,;					// X3_TIPO
									3			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Incoterm",;					// X3_TITULO
									"Incoterm",;					// X3_TITSPA
									"Incoterm",; 			    	// X3_TITENG
									"Clave del INCOTERM.",;		// X3_DESCRIC
									"Clave del INCOTERM.",;		// X3_DESCSPA
									"Clave del INCOTERM.",;		// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									"SYJ"	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Clave del INCOTERM aplicable a la factura.")
					AADD(aHelpSpa,"Clave del INCOTERM aplicable a la factura.")
					AADD(aHelpEng,"Clave del INCOTERM aplicable a la factura.")

					PutSX1Help("P"+"F2_INCOTER", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//F2_SUBDIV
				nOrden	:= ProxOrdem("SF2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF2 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F2_SUBDIV",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SF2",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"F2_SUBDIV",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									1			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Subdivisión",;				// X3_TITULO
									"Subdivisión",;				// X3_TITSPA
									"Subdivisión",;				// X3_TITENG
									"Factura subdivisión.",;		// X3_DESCRIC
									"Factura subdivisión.",;		// X3_DESCSPA
									"Factura subdivisión.",;		// X3_DESCENG
									"@!",;							// X3_PICTURE
									"Vazio() .Or. Pertence('01')",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"0=No tiene Subdivisión;1=Sí tiene Subdivisión",;// X3_CBOX
									"0=No tiene Subdivisión;1=Sí tiene Subdivisión",;// X3_CBOXSPA
									"0=No tiene Subdivisión;1=Sí tiene Subdivisión",;// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Factura tiene o no subdivisión.")
					AADD(aHelpSpa,"Factura tiene o no subdivisión.")
					AADD(aHelpEng,"Factura tiene o no subdivisión.")

					PutSX1Help("P"+"F2_SUBDIV", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//F2_OBSERV
				nOrden	:= ProxOrdem("SF2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF2 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F2_OBSERV",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SF2",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"F2_OBSERV",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									300			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Obs.",;						// X3_TITULO
									"Obs.",;						// X3_TITSPA
									"Obs.",; 			    		// X3_TITENG
									"Observaciones.",;			// X3_DESCRIC
									"Observaciones.",;			// X3_DESCSPA
									"Observaciones.",;			// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Observaciones.")
					AADD(aHelpSpa,"Observaciones.")
					AADD(aHelpEng,"Observaciones.")

					PutSX1Help("P"+"F2_OBSERV", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//F2_TCUSD
				nOrden	:= ProxOrdem("SF2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF2 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F2_TCUSD",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SF2",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"F2_TCUSD",;					// X3_CAMPO
									"N"			,;					// X3_TIPO
									11			,;					// X3_TAMANHO
									4			,;					// X3_DECIMAL
									"Cambio USD",;				// X3_TITULO
									"Cambio USD",;				// X3_TITSPA
									"Cambio USD",;				// X3_TITENG
									"Tipo cambio USD.",;			// X3_DESCRIC
									"Tipo cambio USD.",;			// X3_DESCSPA
									"Tipo cambio USD.",;			// X3_DESCENG
									"@E 999,999.9999",;			// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Número de pesos mexicanos que equivalen ")
					AADD(aHelpPor,"a un dólar de Estados Unidos.")
					AADD(aHelpSpa,"Número de pesos mexicanos que equivalen ")
					AADD(aHelpSpa,"a un dólar de Estados Unidos.")
					AADD(aHelpEng,"Número de pesos mexicanos que equivalen ")
					AADD(aHelpEng,"a un dólar de Estados Unidos.")

					PutSX1Help("P"+"F2_TCUSD", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//F2_TOTUSD
				nOrden	:= ProxOrdem("SF2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF2 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F2_TOTUSD",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SF2",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"F2_TOTUSD",;					// X3_CAMPO
									"N"			,;					// X3_TIPO
									14			,;					// X3_TAMANHO
									2			,;					// X3_DECIMAL
									"Total USD",;					// X3_TITULO
									"Total USD",;					// X3_TITSPA
									"Total USD",;					// X3_TITENG
									"Total USD.",;				// X3_DESCRIC
									"Total USD.",;				// X3_DESCSPA
									"Total USD.",;				// X3_DESCENG
									"@E 99,999,999,999.99 ",;		// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Importe total del comprobante en ")
					AADD(aHelpPor,"dólares de Estados Unidos.")
					AADD(aHelpSpa,"Importe total del comprobante en ")
					AADD(aHelpSpa,"dólares de Estados Unidos.")
					AADD(aHelpEng,"Importe total del comprobante en ")
					AADD(aHelpEng,"dólares de Estados Unidos.")

					PutSX1Help("P"+"F2_TOTUSD", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//CAMPOS SA1 - Catálogos de clientes.

				//A1_REFER
				nOrden	:= ProxOrdem("SA1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SA1 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A1_REFER",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SA1",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"A1_REFER",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									250			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Referencia",;				// X3_TITULO
									"Referencia",;				// X3_TITSPA
									"Referencia",; 			    // X3_TITENG
									"Referencia geográfica.",;	// X3_DESCRIC
									"Referencia geográfica.",;	// X3_DESCSPA
									"Referencia geográfica.",;	// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Referencia geográfica para ubicar el ")
					AADD(aHelpPor,"domicilio del destinatario.")
					AADD(aHelpSpa,"Referencia geográfica para ubicar el ")
					AADD(aHelpSpa,"domicilio del destinatario.")
					AADD(aHelpEng,"Referencia geográfica para ubicar el ")
					AADD(aHelpEng,"domicilio del destinatario.")

					PutSX1Help("P"+"A1_REFER", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//A1_IDFIS
				nOrden	:= ProxOrdem("SA1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SA1 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A1_IDFIS",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SA1",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"A1_IDFIS",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									40			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"NumRegIdTrib",;				// X3_TITULO
									"NumRegIdTrib",;				// X3_TITSPA
									"NumRegIdTrib",; 			    // X3_TITENG
									"Número identificación.",;	// X3_DESCRIC
									"Número identificación.",;	// X3_DESCSPA
									"Número identificación.",;	// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Número de identificación o registro ")
					AADD(aHelpPor,"fiscal del país de residencia para ")
					AADD(aHelpPor,"efectos fiscales del receptor del CFDI.")
					AADD(aHelpSpa,"Número de identificación o registro ")
					AADD(aHelpSpa,"fiscal del país de residencia para ")
					AADD(aHelpSpa,"efectos fiscales del receptor del CFDI.")
					AADD(aHelpEng,"Número de identificación o registro ")
					AADD(aHelpEng,"fiscal del país de residencia para ")
					AADD(aHelpEng,"efectos fiscales del receptor del CFDI.")

					PutSX1Help("P"+"A1_IDFIS", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//CAMPOS SB1 - Catálogos de productos.

				//B1_MARCA
				nOrden	:= ProxOrdem("SB1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SB1 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("B1_MARCA",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SB1",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"B1_MARCA",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									15			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Marca",;						// X3_TITULO
									"Marca",;						// X3_TITSPA
									"Marca",; 			    		// X3_TITENG
									"Marca.",;						// X3_DESCRIC
									"Marca.",;						// X3_DESCSPA
									"Marca.",;						// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Marca de la mercancía.")
					AADD(aHelpSpa,"Marca de la mercancía.")
					AADD(aHelpEng,"Marca de la mercancía.")

					PutSX1Help("P"+"B1_MARCA", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//B1_SUBMOD
				nOrden	:= ProxOrdem("SB1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SB1 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("B1_SUBMOD",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SB1",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"B1_SUBMOD",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									15			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Submodelo",;					// X3_TITULO
									"Submodelo",;					// X3_TITSPA
									"Submodelo",; 			    // X3_TITENG
									"Submodelo.",;				// X3_DESCRIC
									"Submodelo.",;				// X3_DESCSPA
									"Submodelo.",;				// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Submodelo de la mercancía.")
					AADD(aHelpSpa,"Submodelo de la mercancía.")
					AADD(aHelpEng,"Submodelo de la mercancía.")

					PutSX1Help("P"+"B1_SUBMOD", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//B1_IDENT
				nOrden	:= ProxOrdem("SB1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SB1 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("B1_IDENT",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SB1",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"B1_IDENT",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									100			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"No. Ident.",;				// X3_TITULO
									"No. Ident.",;				// X3_TITSPA
									"No. Ident.",; 			    // X3_TITENG
									"Número identificación.",;	// X3_DESCRIC
									"Número identificación.",;	// X3_DESCSPA
									"Número identificación.",;	// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Número de parte, la clave de identifi")
					AADD(aHelpPor,"cación que asigna la empresa o el no. ")
					AADD(aHelpPor,"de serie de la mercancía exportada.")
					AADD(aHelpSpa,"Número de parte, la clave de identifi")
					AADD(aHelpSpa,"cación que asigna la empresa o el no. ")
					AADD(aHelpSpa,"de serie de la mercancía exportada.")
					AADD(aHelpEng,"Número de parte, la clave de identifi")
					AADD(aHelpEng,"cación que asigna la empresa o el no. ")
					AADD(aHelpEng,"de serie de la mercancía exportada.")

					PutSX1Help("P"+"B1_IDENT", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//CAMPOS SD1 - Ítems de facturas de entrada

				//D1_FRACCA
				nOrden	:= ProxOrdem("SD1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SD1 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("D1_FRACCA",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SD1",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"D1_FRACCA",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									8			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Frac. arancelaria",;		// X3_TITULO
									"Frac. arancelaria",;		// X3_TITSPA
									"Frac. arancelaria",; 		// X3_TITENG
									"Fracción arancelaria.",;	// X3_DESCRIC
									"Fracción arancelaria.",;	// X3_DESCSPA
									"Fracción arancelaria.",;	// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									"RSB"	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Fracción arancelaria correspondiente a ")
					AADD(aHelpPor,"la descripción de la mercancía exportad")
					AADD(aHelpPor,"a. Es requerido cuando se cuente con él")
					AADD(aHelpPor,"o se esté obligado legalmente.")
					AADD(aHelpSpa,"Fracción arancelaria correspondiente a ")
					AADD(aHelpSpa,"la descripción de la mercancía exportad")
					AADD(aHelpSpa,"a. Es requerido cuando se cuente con él")
					AADD(aHelpSpa,"o se esté obligado legalmente.")
					AADD(aHelpEng,"Fracción arancelaria correspondiente a ")
					AADD(aHelpEng,"la descripción de la mercancía exportad")
					AADD(aHelpEng,"a. Es requerido cuando se cuente con él")
					AADD(aHelpEng,"o se esté obligado legalmente.")

					PutSX1Help("P"+"D1_FRACCA", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//D1_CANADU
				nOrden	:= ProxOrdem("SD1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SD1 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("D1_CANADU",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SD1",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"D1_CANADU",;					// X3_CAMPO
									"N"			,;					// X3_TIPO
									14			,;					// X3_TAMANHO
									3			,;					// X3_DECIMAL
									"Cant. Aduana",;				// X3_TITULO
									"Cant. Aduana",;				// X3_TITSPA
									"Cant. Aduana",; 			    // X3_TITENG
									"Cantidad bienes.",;			// X3_DESCRIC
									"Cantidad bienes.",;			// X3_DESCSPA
									"Cantidad bienes.",;			// X3_DESCENG
									"@E 9,999,999,999.999",;		// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Cantidad de bienes en la aduana conform")
					AADD(aHelpPor,"e a la Unidad Adua. Cuando en el nodo ")
					AADD(aHelpPor,"Comprobante:Conceptos:Concepto se ")
					AADD(aHelpPor,"registró información comercial.")
					AADD(aHelpSpa,"Cantidad de bienes en la aduana conform")
					AADD(aHelpSpa,"e a la Unidad Adua. Cuando en el nodo ")
					AADD(aHelpSpa,"Comprobante:Conceptos:Concepto se ")
					AADD(aHelpSpa,"registró información comercial.")
					AADD(aHelpEng,"Cantidad de bienes en la aduana conform")
					AADD(aHelpEng,"e a la Unidad Adua. Cuando en el nodo ")
					AADD(aHelpEng,"Comprobante:Conceptos:Concepto se ")
					AADD(aHelpEng,"registró información comercial.")

					PutSX1Help("P"+"D1_CANADU", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//D1_UNIADU
				nOrden	:= ProxOrdem("SD1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SD1 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("D1_UNIADU",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SD1",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"D1_UNIADU",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									2			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Unidad Adua.",;				// X3_TITULO
									"Unidad Adua.",;				// X3_TITSPA
									"Unidad Adua.",;				// X3_TITENG
									"Unidad de medida aduana.",;// X3_DESCRIC
									"Unidad de medida aduana.",;// X3_DESCSPA
									"Unidad de medida aduana.",;// X3_DESCENG
									"@!",;							// X3_PICTURE
									"Vazio() .Or. EXISTCPO('SX5','" + cTblUMA + "'+M->D1_UNIADU)",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									cTblUMA,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Unidad de medida aplicable para la ")
					AADD(aHelpPor,"cantidad expresada en la mercancía en ")
					AADD(aHelpPor,"la aduana.")
					AADD(aHelpSpa,"Unidad de medida aplicable para la ")
					AADD(aHelpSpa,"cantidad expresada en la mercancía en ")
					AADD(aHelpSpa,"la aduana.")
					AADD(aHelpEng,"Unidad de medida aplicable para la ")
					AADD(aHelpEng,"cantidad expresada en la mercancía en ")
					AADD(aHelpEng,"la aduana.")

					PutSX1Help("P"+"D1_UNIADU", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//D1_VALADU
				nOrden	:= ProxOrdem("SD1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SD1 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("D1_VALADU",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SD1",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"D1_VALADU",;					// X3_CAMPO
									"N"			,;					// X3_TIPO
									14			,;					// X3_TAMANHO
									2			,;					// X3_DECIMAL
									"Val. Aduana",;				// X3_TITULO
									"Val. Aduana",;				// X3_TITSPA
									"Val. Aduana",; 			   	// X3_TITENG
									"Valor aduana en USD.",;		// X3_DESCRIC
									"Valor aduana en USD.",;		// X3_DESCSPA
									"Valor aduana en USD.",;		// X3_DESCENG
									"@E 99,999,999,999.99",;		// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Valor o precio unitario del bien ")
					AADD(aHelpPor,"en la aduana en USD.")
					AADD(aHelpSpa,"Valor o precio unitario del bien ")
					AADD(aHelpSpa,"en la aduana en USD.")
					AADD(aHelpEng,"Valor o precio unitario del bien ")
					AADD(aHelpEng,"en la aduana en USD.")

					PutSX1Help("P"+"D1_VALADU", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//D1_USDADU
				nOrden	:= ProxOrdem("SD1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SD1 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("D1_USDADU",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SD1",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"D1_USDADU",;					// X3_CAMPO
									"N"			,;					// X3_TIPO
									14			,;					// X3_TAMANHO
									2			,;					// X3_DECIMAL
									"Valor USD",;					// X3_TITULO
									"Valor USD",;					// X3_TITSPA
									"Valor USD",; 			   	// X3_TITENG
									"Valor total en USD.",;		// X3_DESCRIC
									"Valor total en USD.",;		// X3_DESCSPA
									"Valor total en USD.",;		// X3_DESCENG
									"@E 99,999,999,999.99",;		// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Valor total en USD.")
					AADD(aHelpSpa,"Valor total en USD.")
					AADD(aHelpEng,"Valor total en USD.")

					PutSX1Help("P"+"D1_USDADU", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//CAMPOS SD2 - Ítems de facturas de salida

				//D2_FRACCA
				nOrden	:= ProxOrdem("SD2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SD2 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("D2_FRACCA",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SD2",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"D2_FRACCA",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									8		,;						// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Frac. arancelaria",;		// X3_TITULO
									"Frac. arancelaria",;		// X3_TITSPA
									"Frac. arancelaria",; 		// X3_TITENG
									"Fracción arancelaria.",;	// X3_DESCRIC
									"Fracción arancelaria.",;	// X3_DESCSPA
									"Fracción arancelaria.",;	// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									"RSB"	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Fracción arancelaria correspondiente a ")
					AADD(aHelpPor,"la descripción de la mercancía exportad")
					AADD(aHelpPor,"a. Es requerido cuando se cuente con él")
					AADD(aHelpPor,"o se esté obligado legalmente.")
					AADD(aHelpSpa,"Fracción arancelaria correspondiente a ")
					AADD(aHelpSpa,"la descripción de la mercancía exportad")
					AADD(aHelpSpa,"a. Es requerido cuando se cuente con él")
					AADD(aHelpSpa,"o se esté obligado legalmente.")
					AADD(aHelpEng,"Fracción arancelaria correspondiente a ")
					AADD(aHelpEng,"la descripción de la mercancía exportad")
					AADD(aHelpEng,"a. Es requerido cuando se cuente con él")
					AADD(aHelpEng,"o se esté obligado legalmente.")

					PutSX1Help("P"+"D2_FRACCA", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//D2_CANADU
				nOrden	:= ProxOrdem("SD2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SD2 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("D2_CANADU",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SD2",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"D2_CANADU",;					// X3_CAMPO
									"N"			,;					// X3_TIPO
									14			,;					// X3_TAMANHO
									3			,;					// X3_DECIMAL
									"Cant. Aduana",;				// X3_TITULO
									"Cant. Aduana",;				// X3_TITSPA
									"Cant. Aduana",; 			    // X3_TITENG
									"Cantidad bienes.",;			// X3_DESCRIC
									"Cantidad bienes.",;			// X3_DESCSPA
									"Cantidad bienes.",;			// X3_DESCENG
									"@E 9,999,999,999.999",;		// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Cantidad de bienes en la aduana conform")
					AADD(aHelpPor,"e a la Unidad Adua. Cuando en el nodo ")
					AADD(aHelpPor,"Comprobante:Conceptos:Concepto se ")
					AADD(aHelpPor,"registró información comercial.")
					AADD(aHelpSpa,"Cantidad de bienes en la aduana conform")
					AADD(aHelpSpa,"e a la Unidad Adua. Cuando en el nodo ")
					AADD(aHelpSpa,"Comprobante:Conceptos:Concepto se ")
					AADD(aHelpSpa,"registró información comercial.")
					AADD(aHelpEng,"Cantidad de bienes en la aduana conform")
					AADD(aHelpEng,"e a la Unidad Adua. Cuando en el nodo ")
					AADD(aHelpEng,"Comprobante:Conceptos:Concepto se ")
					AADD(aHelpEng,"registró información comercial.")

					PutSX1Help("P"+"D2_CANADU", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//D2_UNIADU
				nOrden	:= ProxOrdem("SD2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SD2 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("D2_UNIADU",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SD2",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"D2_UNIADU",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									2			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Unidad Adua.",;				// X3_TITULO
									"Unidad Adua.",;				// X3_TITSPA
									"Unidad Adua.",; 			   // X3_TITENG
									"Unidad de medida aduana.",;// X3_DESCRIC
									"Unidad de medida aduana.",;// X3_DESCSPA
									"Unidad de medida aduana.",;// X3_DESCENG
									"@!",;							// X3_PICTURE
									"Vazio() .Or. EXISTCPO('SX5','" + cTblUMA + "'+M->D2_UNIADU)",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									cTblUMA,;						// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Unidad de medida aplicable para la ")
					AADD(aHelpPor,"cantidad expresada en la mercancía en ")
					AADD(aHelpPor,"la aduana.")
					AADD(aHelpSpa,"Unidad de medida aplicable para la ")
					AADD(aHelpSpa,"cantidad expresada en la mercancía en ")
					AADD(aHelpSpa,"la aduana.")
					AADD(aHelpEng,"Unidad de medida aplicable para la ")
					AADD(aHelpEng,"cantidad expresada en la mercancía en ")
					AADD(aHelpEng,"la aduana.")

					PutSX1Help("P"+"D2_UNIADU", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//D2_VALADU
				nOrden	:= ProxOrdem("SD2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SD2 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("D2_VALADU",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SD2",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"D2_VALADU",;					// X3_CAMPO
									"N"			,;					// X3_TIPO
									14			,;					// X3_TAMANHO
									2			,;					// X3_DECIMAL
									"Val. Aduana",;				// X3_TITULO
									"Val. Aduana",;				// X3_TITSPA
									"Val. Aduana",; 			   	// X3_TITENG
									"Valor aduana en USD.",;		// X3_DESCRIC
									"Valor aduana en USD.",;		// X3_DESCSPA
									"Valor aduana en USD.",;		// X3_DESCENG
									"@E 99,999,999,999.99",;		// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Valor o precio unitario del bien ")
					AADD(aHelpPor,"en la aduana en USD.")
					AADD(aHelpSpa,"Valor o precio unitario del bien ")
					AADD(aHelpSpa,"en la aduana en USD.")
					AADD(aHelpEng,"Valor o precio unitario del bien ")
					AADD(aHelpEng,"en la aduana en USD.")

					PutSX1Help("P"+"D2_VALADU", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//D2_USDADU
				nOrden	:= ProxOrdem("SD2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SD2 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("D2_USDADU",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SD2",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"D2_USDADU",;					// X3_CAMPO
									"N"			,;					// X3_TIPO
									14			,;					// X3_TAMANHO
									2			,;					// X3_DECIMAL
									"Valor USD",;					// X3_TITULO
									"Valor USD",;					// X3_TITSPA
									"Valor USD",; 			   	// X3_TITENG
									"Valor total en USD.",;		// X3_DESCRIC
									"Valor total en USD.",;		// X3_DESCSPA
									"Valor total en USD.",;		// X3_DESCENG
									"@E 99,999,999,999.99",;		// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Valor total en USD.")
					AADD(aHelpSpa,"Valor total en USD.")
					AADD(aHelpEng,"Valor total en USD.")

					PutSX1Help("P"+"D2_USDADU", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//SYA - Países

				//YA_CCESAT
				nOrden	:= ProxOrdem("SYA") //Buscar el siguiente consecutivo para agregar los campos a la tabla SYA //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("YA_CCESAT",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SYA",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"YA_CCESAT",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									3			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"País SAT",;					// X3_TITULO
									"País SAT",;					// X3_TITSPA
									"País SAT",;	 			   	// X3_TITENG
									"Clave País SAT.",;			// X3_DESCRIC
									"Clave País SAT.",;			// X3_DESCSPA
									"Clave País SAT.",;			// X3_DESCENG
									"@!",;							// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Clave país para Complemento ")
					AADD(aHelpPor,"Comercio Exterior.")
					AADD(aHelpSpa,"Clave país para Complemento ")
					AADD(aHelpSpa,"Comercio Exterior.")
					AADD(aHelpEng,"Clave país para Complemento ")
					AADD(aHelpEng,"Comercio Exterior.")

					PutSX1Help("P"+"YA_CCESAT", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				//Borrado y llenado de la tabla SYJ
				DBSelectArea("SYJ")
				cQuery := "DELETE FROM " + RetSqlName("SYJ")
				If TcSqlExec(cQuery) <> 0
				   MsgAlert(TcSqlError())
				Endif

				aEstrut := { "YJ_FILIAL", "YJ_COD", "YJ_DESCR", "YJ_CLFRETE", "YJ_CLSEGUR", "YJ_FRPPCC" }
				DbSelectArea("SYJ")
				SYJ->(DbSetOrder(1))
				aAdd( aSYJ, { Space(Len(SYJ->YJ_FILIAL)), "CFR", "COSTE Y FLETE (PUERTO DE DESTINO CONVENIDO).", "1", "1", "CC"})
				aAdd( aSYJ, { Space(Len(SYJ->YJ_FILIAL)), "CIF", "COSTE, SEGURO Y FLETE (PUERTO DE DESTINO CONVENIDO).", "1", "1", "CC"})
				aAdd( aSYJ, { Space(Len(SYJ->YJ_FILIAL)), "CPT", "TRANSPORTE PAGADO HASTA (EL LUGAR DE DESTINO CONVENIDO).", "1", "1", "CC"})
				aAdd( aSYJ, { Space(Len(SYJ->YJ_FILIAL)), "CIP", "TRANSPORTE Y SEGURO PAGADOS HASTA (LUGAR DE DESTINO CONVENIDO).", "1", "1", "CC"})
				aAdd( aSYJ, { Space(Len(SYJ->YJ_FILIAL)), "DAF", "ENTREGADA EN FRONTERA (LUGAR CONVENIDO).", "1", "1", "CC"})
				aAdd( aSYJ, { Space(Len(SYJ->YJ_FILIAL)), "DAP", "ENTREGADA EN LUGAR.", "1", "1", "CC"})
				aAdd( aSYJ, { Space(Len(SYJ->YJ_FILIAL)), "DAT", "ENTREGADA EN TERMINAL.", "1", "1", "CC"})
				aAdd( aSYJ, { Space(Len(SYJ->YJ_FILIAL)), "DES", "ENTREGADA SOBRE BUQUE (PUERTO DE DESTINO CONVENIDO).", "1", "1", "CC"})
				aAdd( aSYJ, { Space(Len(SYJ->YJ_FILIAL)), "DEQ", "ENTREGADA EN MUELLE (PUERTO DE DESTINO CONVENIDO).", "1", "1", "CC"})
				aAdd( aSYJ, { Space(Len(SYJ->YJ_FILIAL)), "DDU", "ENTREGADA DERECHOS NO PAGADOS (LUGAR DE DESTINO CONVENIDO).", "1", "1", "CC"})
				aAdd( aSYJ, { Space(Len(SYJ->YJ_FILIAL)), "DDP", "ENTREGADA DERECHOS PAGADOS (LUGAR DE DESTINO CONVENIDO).", "1", "1", "CC"})
				aAdd( aSYJ, { Space(Len(SYJ->YJ_FILIAL)), "EXW", "EN FABRICA (LUGAR CONVENIDO).", "1", "1", "CC"})
				aAdd( aSYJ, { Space(Len(SYJ->YJ_FILIAL)), "FCA", "FRANCO TRANSPORTISTA (LUGAR DESIGNADO).", "1", "1", "CC"})
				aAdd( aSYJ, { Space(Len(SYJ->YJ_FILIAL)), "FAS", "FRANCO AL COSTADO DEL BUQUE (PUERTO DE CARGA CONVENIDO).", "1", "1", "CC"})
				aAdd( aSYJ, { Space(Len(SYJ->YJ_FILIAL)), "FOB", "FRANCO A BORDO (PUERTO DE CARGA CONVENIDO).", "1", "1", "CC"})

				For nI := 1 To Len( aSYJ )
					RecLock( "SYJ", .T. )
					For nJ := 1 To Len( aSYJ[nI] )
						If FieldPos( aEstrut[nJ] ) > 0
							FieldPut( FieldPos( aEstrut[nJ] ), aSYJ[nI][nJ] )
						EndIf
					Next nJ
					MsUnLock()
				Next nI


				//Parámetrosad

				IF !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDIEXP"))
					//MV_CFDIEXP
					aAdd(aSX6Cpos,{ "",;													//	"X6_FIL"
									"MV_CFDIEXP",;										//	"X6_VAR"
									"L"		,;												//	"X6_TIPO"
									"¿Genera Complemento de Comercio Exterior en CFDI?",;// "X6_DESCRIC"
									"¿Genera Complemento de Comercio Exterior en CFDI?",;// "X6_DSCSPA"
									"¿Genera Complemento de Comercio Exterior en CFDI?",;// "X6_DSCENG"
									"",;													// 	"X6_DESC1"
									"",;													// 	"X6_DSCSPA1"
									"",;													// 	"X6_DSCENG1"
									"",;													//	"X6_DESC2"
									"",;													//	"X6_DSCSPA2"
									"",;													//	"X6_DSCENG2"
									".F.",;												//	"X6_CONTEUD"
									".F.",;												//	"X6_CONTSPA"
									".F.",;												//	"X6_CONTENG"
									"U",;													//	"X6_PROPRI"
									"" })
				EndIf

				//Creación tabla genérica
				dbSelectArea("SX5")
		       dbSetOrder(1)
				IF !dbSeek(xFilial("SX5")+"00"+cTblUMA)
					aEstrut := { "X5_FILIAL", "X5_TABELA", "X5_CHAVE", "X5_DESCRI", "X5_DESCSPA", "X5_DESCENG" }
					DbSelectArea("SX5")
					SX5->(DbSetOrder(1))
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), "00", cTblUMA, "Unidades de Medida Aduana", "Unidades de Medida Aduana", "Unidades de Medida Aduana" })
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "1", "KILO", "KILO", "KILO"})
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "2", "GRAMO", "GRAMO", "GRAMO"})
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "3", "METRO LINEAL", "METRO LINEAL", "METRO LINEAL"})
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "4", "METRO CUADRADO", "METRO CUADRADO", "METRO CUADRADO"})
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "5", "METRO CUBICO", "METRO CUBICO", "METRO CUBICO"})
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "6", "PIEZA", "PIEZA", "PIEZA"})
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "7", "CABEZA", "CABEZA", "CABEZA"})
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "8", "LITRO", "LITRO", "LITRO"})
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "9", "PAR", "PAR", "PAR"})
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "10", "KILOWATT", "KILOWATT", "KILOWATT"})
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "11", "MILLAR", "MILLAR", "MILLAR"})
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "12", "JUEGO", "JUEGO", "JUEGO"})
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "13", "KILOWATT/HORA", "KILOWATT/HORA", "KILOWATT/HORA"})
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "14", "TONELADA", "TONELADA", "TONELADA"})
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "15", "BARRIL", "BARRIL", "BARRIL"})
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "16", "GRAMO NETO", "GRAMO NETO", "GRAMO NETO"})
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "17", "DECENAS", "DECENAS", "DECENAS"})
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "18", "CIENTOS", "CIENTOS", "CIENTOS"})
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "19", "DOCENAS", "DOCENAS", "DOCENAS"})
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "20", "CAJA", "CAJA", "CAJA"})
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "21", "BOTELLA", "BOTELLA", "BOTELLA"})
					aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTblUMA, "99", "SERVICIOS", "SERVICIOS", "SERVICIOS"})

					For nI := 1 To Len( aSX5 )
						RecLock( "SX5", .T. )
						For nJ := 1 To Len( aSX5[nI] )
							If FieldPos( aEstrut[nJ] ) > 0
								FieldPut( FieldPos( aEstrut[nJ] ), aSX5[nI][nJ] )
							EndIf
						Next nJ
						MsUnLock()
					Next nI
				EndIf


				dbSelectArea("SXB")
				dbSetOrder(1)
				If !SXB->(dbSeek(PADR("RSB", Len(SXB->XB_ALIAS))))
					aAdd(aSXBCpos,{"RSB",      "1",         "01",        "DB",        "Fracción Arancel",    	"Fracción Arancel",    	"Fracción Arancel",  "RSB"})
					aAdd(aSXBCpos,{"RSB",      "2",         "01",        "01",        "Código"        ,        "Código"      ,         	"Código"      ,   	""})
					aAdd(aSXBCpos,{"RSB",      "4",         "01",        "01",        "Código"        ,        "Código"      ,         	"Código"      ,   	"RSB_FRACC"})
					aAdd(aSXBCpos,{"RSB",      "4",         "01",        "02",        "Descripción"        ,   "Descripción",         	"Descripción"      , "RSB_DESC"})
					aAdd(aSXBCpos,{"RSB",      "5",         "01",        "",          ""        ,        		""      ,           		""      ,   			"RSB->RSB_FRACC"})
				EndIf
			EndIf
			
			If cAtu == "04"
				//CAMPOS SC5 - FACTURA DE ENTRADA
				//C5_TIPOPE
				nOrden		:= ProxOrdem("SC5") //Buscar el siguiente consecutivo para agregar los campos a la tabla SC5 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("C5_TIPOPE",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SC5",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"C5_TIPOPE",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									1			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Tipo Opera.",;				// X3_TITULO
									"Tipo Opera.",;				// X3_TITSPA
									"Tipo Opera.",; 				// X3_TITENG
									"Tipo de operación.",;		// X3_DESCRIC
									"Tipo de operación.",;		// X3_DESCSPA
									"Tipo de operación.",;		// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									"Vazio() .Or. (Pertence('A2') .And. ValTipoOpe(3))",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"A=Exportación de servicios;2=Exportación",;// X3_CBOX
									"A=Exportación de servicios;2=Exportación",;// X3_CBOXSPA
									"A=Exportación de servicios;2=Exportación",;// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Tipo de operación de comercio ")
					AADD(aHelpPor,"exterior que se realiza.")
					AADD(aHelpSpa,"Tipo de operación de comercio ")
					AADD(aHelpSpa,"exterior que se realiza.")
					AADD(aHelpEng,"Tipo de operación de comercio ")
					AADD(aHelpEng,"exterior que se realiza.")
					
					PutSX1Help("P"+"C5_TIPOPE", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				//C5_CVEPED
				nOrden	:= ProxOrdem("SC5") //Buscar el siguiente consecutivo para agregar los campos a la tabla SC5 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("C5_CVEPED",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SC5",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"C5_CVEPED",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									2			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Clv. Ped.",;					// X3_TITULO
									"Clv. Ped.",;					// X3_TITSPA
									"Clv. Ped.",; 			    // X3_TITENG
									"Clave de pedimento.",;		// X3_DESCRIC
									"Clave de pedimento.",;		// X3_DESCSPA
									"Clave de pedimento.",;		// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Clave de pedimento que se haya declarado.")
					AADD(aHelpSpa,"Clave de pedimento que se haya declarado.")
					AADD(aHelpEng,"Clave de pedimento que se haya declarado.")
					
					PutSX1Help("P"+"C5_CVEPED", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				//C5_CERORI
				nOrden	:= ProxOrdem("SC5") //Buscar el siguiente consecutivo para agregar los campos a la tabla SC5 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("C5_CERORI",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SC5",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"C5_CERORI",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									1			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Cer. Origen.",;				// X3_TITULO
									"Cer. Origen.",;				// X3_TITSPA
									"Cer. Origen.",; 			    // X3_TITENG
									"Certificado de origen.",;	// X3_DESCRIC
									"Certificado de origen.",;	// X3_DESCSPA
									"Certificado de origen.",;	// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									"Vazio() .Or. Pertence('01')",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"0=No Funge como certificado de origen;1=Funge como certificado de origen",;// X3_CBOX
									"0=No Funge como certificado de origen;1=Funge como certificado de origen",;// X3_CBOXSPA
									"0=No Funge como certificado de origen;1=Funge como certificado de origen",;// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Certificados de Origen de los Tratados ")
					AADD(aHelpPor,"de Libre Comercio que tiene México ")
					AADD(aHelpPor,"con diversos países.")
					AADD(aHelpSpa,"Certificados de Origen de los Tratados ")
					AADD(aHelpSpa,"de Libre Comercio que tiene México ")
					AADD(aHelpSpa,"con diversos países.")
					AADD(aHelpEng,"Certificados de Origen de los Tratados ")
					AADD(aHelpEng,"de Libre Comercio que tiene México ")
					AADD(aHelpEng,"con diversos países.")
					
					PutSX1Help("P"+"C5_CERORI", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				//C5_NUMCER
				nOrden	:= ProxOrdem("SC5") //Buscar el siguiente consecutivo para agregar los campos a la tabla SC5 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("C5_NUMCER",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SC5",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"C5_NUMCER",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									40			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"No. Cer. Or.",;				// X3_TITULO
									"No. Cer. Or.",;				// X3_TITSPA
									"No. Cer. Or.",; 			    // X3_TITENG
									"Cert. origen o folio.",;	// X3_DESCRIC
									"Cert. origen o folio.",;	// X3_DESCSPA
									"Cert. origen o folio.",;	// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Folio del certificado de origen o el ")
					AADD(aHelpPor,"folio fiscal del CFDI con el que se pagó ")
					AADD(aHelpPor,"la expedición del certificado de origen.")
					AADD(aHelpSpa,"Folio del certificado de origen o el ")
					AADD(aHelpSpa,"folio fiscal del CFDI con el que se pagó ")
					AADD(aHelpSpa,"la expedición del certificado de origen.")
					AADD(aHelpEng,"Folio del certificado de origen o el ")
					AADD(aHelpEng,"folio fiscal del CFDI con el que se pagó ")
					AADD(aHelpEng,"la expedición del certificado de origen.")
					
					PutSX1Help("P"+"C5_NUMCER", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				//C5_EXPCONF
				nOrden	:= ProxOrdem("SC5") //Buscar el siguiente consecutivo para agregar los campos a la tabla SC5 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("C5_EXPCONF",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SC5",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"C5_EXPCONF",;				// X3_CAMPO
									"C"			,;					// X3_TIPO
									50			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"No. Exporta.",;			// X3_TITULO
									"No. Exporta.",;			// X3_TITSPA
									"No. Exporta.",; 			// X3_TITENG
									"No. exportador confiable.",;// X3_DESCRIC
									"No. exportador confiable.",;// X3_DESCSPA
									"No. exportador confiable.",;// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Número de exportador confiable.")
					AADD(aHelpSpa,"Número de exportador confiable.")
					AADD(aHelpEng,"Número de exportador confiable.")
					
					PutSX1Help("P"+"C5_EXPCONF", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				//C5_INCOTER
				nOrden	:= ProxOrdem("SC5") //Buscar el siguiente consecutivo para agregar los campos a la tabla SC5 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("C5_INCOTER",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SC5",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"C5_INCOTER",;				// X3_CAMPO
									"C"			,;					// X3_TIPO
									3			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Incoterm",;					// X3_TITULO
									"Incoterm",;					// X3_TITSPA
									"Incoterm",; 			    	// X3_TITENG
									"Clave del INCOTERM de la factura.",;// X3_DESCRIC
									"Clave del INCOTERM de la factura.",;// X3_DESCSPA
									"Clave del INCOTERM de la factura.",;// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									"SYJ"	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Clave del INCOTERM aplicable a la factura.")
					AADD(aHelpSpa,"Clave del INCOTERM aplicable a la factura.")
					AADD(aHelpEng,"Clave del INCOTERM aplicable a la factura.")
					
					PutSX1Help("P"+"C5_INCOTER", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				//C5_SUBDIV
				nOrden	:= ProxOrdem("SC5") //Buscar el siguiente consecutivo para agregar los campos a la tabla SC5 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("C5_SUBDIV",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SC5",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"C5_SUBDIV",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									1			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Subdivisión",;				// X3_TITULO
									"Subdivisión",;				// X3_TITSPA
									"Subdivisión",; 			    // X3_TITENG
									"Factura subdivisión.",;		// X3_DESCRIC
									"Factura subdivisión.",;		// X3_DESCSPA
									"Factura subdivisión.",;		// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									"Vazio() .Or. Pertence('01')",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"0=No tiene Subdivisión;1=Sí tiene Subdivisión",;// X3_CBOX
									"0=No tiene Subdivisión;1=Sí tiene Subdivisión",;// X3_CBOXSPA
									"0=No tiene Subdivisión;1=Sí tiene Subdivisión",;// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Factura tiene o no subdivisión.")
					AADD(aHelpSpa,"Factura tiene o no subdivisión.")
					AADD(aHelpEng,"Factura tiene o no subdivisión.")
					
					PutSX1Help("P"+"C5_SUBDIV", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				//C5_OBSERV
				nOrden	:= ProxOrdem("SC5") //Buscar el siguiente consecutivo para agregar los campos a la tabla SC5 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("C5_OBSERV",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SC5",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"C5_OBSERV",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									300			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Obs.",;						// X3_TITULO
									"Obs.",;						// X3_TITSPA
									"Obs.",; 			    		// X3_TITENG
									"Observaciones.",;			// X3_DESCRIC
									"Observaciones.",;			// X3_DESCSPA
									"Observaciones.",;			// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Observaciones.")
					AADD(aHelpSpa,"Observaciones.")
					AADD(aHelpEng,"Observaciones.")
					
					PutSX1Help("P"+"C5_OBSERV", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				//C5_TCUSD
				nOrden	:= ProxOrdem("SC5") //Buscar el siguiente consecutivo para agregar los campos a la tabla SC5 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("C5_TCUSD",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SC5",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"C5_TCUSD",;					// X3_CAMPO
									"N"			,;					// X3_TIPO
									11			,;					// X3_TAMANHO
									4			,;					// X3_DECIMAL
									"Cambio USD",;				// X3_TITULO
									"Cambio USD",;				// X3_TITSPA
									"Cambio USD",;				// X3_TITENG
									"Tipo cambio USD.",;			// X3_DESCRIC
									"Tipo cambio USD.",;			// X3_DESCSPA
									"Tipo cambio USD.",;			// X3_DESCENG
									"@E 999,999.9999",;			// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Número de pesos mexicanos que equivalen ") 
					AADD(aHelpPor,"a un dólar de Estados Unidos.")
					AADD(aHelpSpa,"Número de pesos mexicanos que equivalen ") 
					AADD(aHelpSpa,"a un dólar de Estados Unidos.")
					AADD(aHelpEng,"Número de pesos mexicanos que equivalen ") 
					AADD(aHelpEng,"a un dólar de Estados Unidos.")
					
					PutSX1Help("P"+"C5_TCUSD", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				//C5_TOTUSD
				nOrden	:= ProxOrdem("SC5") //Buscar el siguiente consecutivo para agregar los campos a la tabla SC5 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("C5_TOTUSD",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SC5",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"C5_TOTUSD",;					// X3_CAMPO
									"N"			,;					// X3_TIPO
									14			,;					// X3_TAMANHO
									2			,;					// X3_DECIMAL
									"Total USD",;					// X3_TITULO
									"Total USD",;					// X3_TITSPA
									"Total USD",;					// X3_TITENG
									"Total USD.",;				// X3_DESCRIC
									"Total USD.",;				// X3_DESCSPA
									"Total USD.",;				// X3_DESCENG
									"@E 99,999,999,999.99",;		// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Importe total del comprobante en ") 
					AADD(aHelpPor,"dólares de Estados Unidos.")
					AADD(aHelpSpa,"Importe total del comprobante en ") 
					AADD(aHelpSpa,"dólares de Estados Unidos.") 
					AADD(aHelpEng,"Importe total del comprobante en ") 
					AADD(aHelpEng,"dólares de Estados Unidos.")
					
					PutSX1Help("P"+"C5_TOTUSD", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				//CAMPOS SC6 - Ítems de facturas de entrada
				
				//C6_FRACCA
				nOrden	:= ProxOrdem("SC6") //Buscar el siguiente consecutivo para agregar los campos a la tabla SC6 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("C6_FRACCA",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SC6",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"C6_FRACCA",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									8			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Frac. arancelaria",;		// X3_TITULO
									"Frac. arancelaria",;		// X3_TITSPA
									"Frac. arancelaria",; 		// X3_TITENG
									"Fracción arancelaria.",;	// X3_DESCRIC
									"Fracción arancelaria.",;	// X3_DESCSPA
									"Fracción arancelaria.",;	// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									"RSB"	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Fracción arancelaria correspondiente a ")
					AADD(aHelpPor,"la descripción de la mercancía exportad")
					AADD(aHelpPor,"a. Es requerido cuando se cuente con él")
					AADD(aHelpPor,"o se esté obligado legalmente.")
					AADD(aHelpSpa,"Fracción arancelaria correspondiente a ")
					AADD(aHelpSpa,"la descripción de la mercancía exportad")
					AADD(aHelpSpa,"a. Es requerido cuando se cuente con él")
					AADD(aHelpSpa,"o se esté obligado legalmente.")
					AADD(aHelpEng,"Fracción arancelaria correspondiente a ")
					AADD(aHelpEng,"la descripción de la mercancía exportad")
					AADD(aHelpEng,"a. Es requerido cuando se cuente con él")
					AADD(aHelpEng,"o se esté obligado legalmente.") 
					
					PutSX1Help("P"+"C6_FRACCA", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				
				//C6_CANADU
				nOrden	:= ProxOrdem("SC6") //Buscar el siguiente consecutivo para agregar los campos a la tabla SC6 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("C6_CANADU",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SC6",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"C6_CANADU",;					// X3_CAMPO
									"N"			,;					// X3_TIPO
									14			,;					// X3_TAMANHO
									3			,;					// X3_DECIMAL
									"Cant. Aduana",;				// X3_TITULO
									"Cant. Aduana",;				// X3_TITSPA
									"Cant. Aduana",; 			    // X3_TITENG
									"Cantidad bienes.",;			// X3_DESCRIC
									"Cantidad bienes.",;			// X3_DESCSPA
									"Cantidad bienes.",;			// X3_DESCENG
									"@E 9,999,999,999.999",;		// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Cantidad de bienes en la aduana conform")
					AADD(aHelpPor,"e a la Unidad Adua. Cuando en el nodo ")
					AADD(aHelpPor,"Comprobante:Conceptos:Concepto se ")
					AADD(aHelpPor,"registró información comercial.")
					AADD(aHelpSpa,"Cantidad de bienes en la aduana conform")
					AADD(aHelpSpa,"e a la Unidad Adua. Cuando en el nodo ")
					AADD(aHelpSpa,"Comprobante:Conceptos:Concepto se ")
					AADD(aHelpSpa,"registró información comercial.")
					AADD(aHelpEng,"Cantidad de bienes en la aduana conform")
					AADD(aHelpEng,"e a la Unidad Adua. Cuando en el nodo ")
					AADD(aHelpEng,"Comprobante:Conceptos:Concepto se ")
					AADD(aHelpEng,"registró información comercial.")
					
					PutSX1Help("P"+"C6_CANADU", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				//C6_UNIADU
				nOrden	:= ProxOrdem("SC6") //Buscar el siguiente consecutivo para agregar los campos a la tabla SC6 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("C6_UNIADU",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SC6",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"C6_UNIADU",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									2			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Unidad Adua.",;				// X3_TITULO
									"Unidad Adua.",;				// X3_TITSPA
									"Unidad Adua.",;				// X3_TITENG
									"Unidad de medida aduana.",;// X3_DESCRIC
									"Unidad de medida aduana.",;// X3_DESCSPA
									"Unidad de medida aduana.",;// X3_DESCENG
									"@!",;							// X3_PICTURE
									"Vazio() .Or. EXISTCPO('SX5','" + cTblUMA + "'+M->C6_UNIADU)",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									cTblUMA,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Unidad de medida aplicable para la ")
					AADD(aHelpPor,"cantidad expresada en la mercancía en ")
					AADD(aHelpPor,"la aduana.")
					AADD(aHelpSpa,"Unidad de medida aplicable para la ")
					AADD(aHelpSpa,"cantidad expresada en la mercancía en ")
					AADD(aHelpSpa,"la aduana.")
					AADD(aHelpEng,"Unidad de medida aplicable para la ")
					AADD(aHelpEng,"cantidad expresada en la mercancía en ")
					AADD(aHelpEng,"la aduana.")
					
					PutSX1Help("P"+"C6_UNIADU", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				
				//C6_VALADU
				nOrden	:= ProxOrdem("SC6") //Buscar el siguiente consecutivo para agregar los campos a la tabla SC6 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("C6_VALADU",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SC6",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"C6_VALADU",;					// X3_CAMPO
									"N"			,;					// X3_TIPO
									14			,;					// X3_TAMANHO
									2			,;					// X3_DECIMAL
									"Val. Aduana",;				// X3_TITULO
									"Val. Aduana",;				// X3_TITSPA
									"Val. Aduana",; 			   	// X3_TITENG
									"Valor aduana en USD.",;		// X3_DESCRIC
									"Valor aduana en USD.",;		// X3_DESCSPA
									"Valor aduana en USD.",;		// X3_DESCENG
									"@E 99,999,999,999.99",;		// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Valor o precio unitario del bien ")
					AADD(aHelpPor,"en la aduana en USD.")
					AADD(aHelpSpa,"Valor o precio unitario del bien ")
					AADD(aHelpSpa,"en la aduana en USD.")
					AADD(aHelpEng,"Valor o precio unitario del bien ")
					AADD(aHelpEng,"en la aduana en USD.")
					
					PutSX1Help("P"+"C6_VALADU", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				
				//C6_USDADU
				nOrden	:= ProxOrdem("SC6") //Buscar el siguiente consecutivo para agregar los campos a la tabla SC6 //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("C6_USDADU",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SC6",;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"C6_USDADU",;					// X3_CAMPO
									"N"			,;					// X3_TIPO
									14			,;					// X3_TAMANHO
									2			,;					// X3_DECIMAL
									"Valor USD",;					// X3_TITULO
									"Valor USD",;					// X3_TITSPA
									"Valor USD",; 			   	// X3_TITENG
									"Valor total en USD.",;		// X3_DESCRIC
									"Valor total en USD.",;		// X3_DESCSPA
									"Valor total en USD.",;		// X3_DESCENG
									"@E 99,999,999,999.99",;		// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Valor total en USD.")
					AADD(aHelpSpa,"Valor total en USD.")
					AADD(aHelpEng,"Valor total en USD.")
					
					PutSX1Help("P"+"C6_USDADU", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				
			EndIf
			
		Case cPaisLoc == "EQU"
			If ( cAtu == "01" )
				UPDNFECU() //NF NCA NCC Electronica Ecuador
			End If

		Case cPaisLoc == "COL"

			If (cAtu == "01")

				//Tabla SB1 - Descripcion Generica del Producto

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Campos nuevos en Descripcion Generica del Producto (SB1): ³
				//³ B1_TE2, B1_TS2, B1_CFO, B1_CFO2, B1_CFO3 y B1_CFO4        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//

				nOrden	:= ProxOrdem("SB1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SB1

				//100 -> A0

				// B1_TE2

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("B1_TE2",10)))
					aOrden[7,1] := Alltrim(Str(nOrden))
					aOrden[7,2] := RetAsc(aOrden[7,1],2,.T.)		// 100 -> A0
					aAdd(aSX3Cpos,{	"SB1"		,;					// X3_ARQUIVO
									aOrden[7,2]	,;					// X3_ORDEM
									"B1_TE2"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									3			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"TE Simplif"	,;				// X3_TITULO
									"TE Simplif"	,;				// X3_TITSPA
									"TE Simplif"	,;	 		    // X3_TITENG
									"TE Simplificada"	,;			// X3_DESCRIC
									"TE Simplificada"	,;			// X3_DESCSPA
									"TE Simplificada"	,;			// X3_DESCENG
									""					,;			// X3_PICTURE
									"Vazio() .Or. ExistCPO('SF4') .And. M->B1_TE2 < '501'",; 	// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""		,;						// X3_RELACAO
									"SF4"	,;						// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									"1"	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código de TE para Compras de")
					AADD(aHelpPor," régimen simplificado.")
					AADD(aHelpSpa,"Código de TE para compras de")
					AADD(aHelpSpa," Régimen Simplificado.")
					AADD(aHelpEng,"Código de TE para compras de")
					AADD(aHelpEng," Régimen Simplificado.")

					PutSX1Help("P"+"B1_TE2", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif

				// B1_TS2

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("B1_TS2",10)))
					aOrden[7,1] := Alltrim(Str(nOrden))
					aOrden[7,2] := RetAsc(aOrden[7,1],2,.T.)		// 100 -> A0
					aAdd(aSX3Cpos,{	"SB1"		,;					// X3_ARQUIVO
									aOrden[7,2]	,;					// X3_ORDEM
									"B1_TS2"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									3			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"TS Simplif"	,;				// X3_TITULO
									"TS Simplif"	,;				// X3_TITSPA
									"TS Simplif"	,;				// X3_TITENG
									"TS Simplificada"	,;			// X3_DESCRIC
									"TS Simplificada"	,;			// X3_DESCSPA
									"TS Simplificada"	,;			// X3_DESCENG
									""					,;			// X3_PICTURE
									"Vazio() .Or. ExistCPO('SF4') .And. M->B1_TS2 > '500'",; 	// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""		,;						// X3_RELACAO
									"SF4"	,;						// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									"1"	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código de TS para Ventas de")
					AADD(aHelpPor," Régimen Simplificado.")
					AADD(aHelpSpa,"Código de TS para Ventas de")
					AADD(aHelpSpa," Régimen Simplificado.")
					AADD(aHelpEng,"Código de TS para Ventas de")
					AADD(aHelpEng," Régimen Simplificado.")

					PutSX1Help("P"+"B1_TS2", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif

				// B1_CFO

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("B1_CFO",10)))
					aOrden[7,1] := Alltrim(Str(nOrden))
					aOrden[7,2] := RetAsc(aOrden[7,1],2,.T.)			// 100 -> A0
					aAdd(aSX3Cpos,{	"SB1"		,;						// X3_ARQUIVO
									aOrden[7,2]	,;						// X3_ORDEM
									"B1_CFO"	,;						// X3_CAMPO
									"C"			,;						// X3_TIPO
									5			,;						// X3_TAMANHO
									0			,;						// X3_DECIMAL
									"CF Com p/Dec"	,;					// X3_TITULO
									"CF Com p/Dec"	,;					// X3_TITSPA
									"CF Com p/Dec"	,;					// X3_TITENG
									"CF Compras p/Declarante"	,;		// X3_DESCRIC
									"CF Compras p/Declarante"	,;		// X3_DESCSPA
									"CF Compras p/Declarante"	,;		// X3_DESCENG
									"@!"						,;		// X3_PICTURE
									"Vazio() .Or. ExistCPO('SX5','13'+M->B1_CFO) .And. M->B1_CFO < '501'",; 	// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""		,;							// X3_RELACAO
									"13"	,;							// X3_F3
									1	,;								// X3_NIVEL
									"þA",;								// X3_RESERV
									""	,;								// X3_CHECK
									""	,;								// X3_TRIGGER
									""	,;								// X3_PROPRI
									"N"	,;								// X3_BROWSE
									"A"	,;								// X3_VISUAL
									"R"	,;								// X3_CONTEXT
									""	,;								// X3_OBRIGAT
									""	,;								// X3_VLDUSER
									""	,;								// X3_CBOX
									""	,;								// X3_CBOXSPA
									""	,;								// X3_CBOXENG
									""	,;								// X3_PICTVAR
									""	,;								// X3_WHEN
									""	,;								// X3_INIBRW
									""	,;								// X3_GRPSXG
									"1"	,;								// X3_FOLDER
									""} )								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código Fiscal para Compras")
					AADD(aHelpPor," de Declarantes.")
					AADD(aHelpSpa,"Código Fiscal para Compras")
					AADD(aHelpSpa," de Declarantes.")
					AADD(aHelpEng,"Código Fiscal para Compras")
					AADD(aHelpEng," de Declarantes.")

					PutSX1Help("P"+"B1_CFO", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif

				// B1_CFO2

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("B1_CFO2",10)))
					aOrden[7,1] := Alltrim(Str(nOrden))
					aOrden[7,2] := RetAsc(aOrden[7,1],2,.T.)				// 100 -> A0
					aAdd(aSX3Cpos,{	"SB1"		,;							// X3_ARQUIVO
									aOrden[7,2]	,;							// X3_ORDEM
									"B1_CFO2"	,;							// X3_CAMPO
									"C"			,;							// X3_TIPO
									5			,;							// X3_TAMANHO
									0			,;							// X3_DECIMAL
									"CF Com p/N D"	,;						// X3_TITULO
									"CF Com p/N D"	,;						// X3_TITSPA
									"CF Com p/N D"	,;						// X3_TITENG
									"CF Compras p/No Declarante"	,;		// X3_DESCRIC
									"CF Compras p/No Declarante"	,;		// X3_DESCSPA
									"CF Compras p/No Declarante"	,;		// X3_DESCENG
									"@!"							,;		// X3_PICTURE
									"Vazio() .Or. ExistCPO('SX5','13'+M->B1_CFO2) .And. M->B1_CFO2 < '501'",; 	// X3_VALID
									"€€€€€€€€€€€€€€ "	,;					// X3_USADO
									""		,;								// X3_RELACAO
									"13"	,;								// X3_F3
									1	,;									// X3_NIVEL
									"þA",;									// X3_RESERV
									""	,;									// X3_CHECK
									""	,;									// X3_TRIGGER
									""	,;									// X3_PROPRI
									"N"	,;									// X3_BROWSE
									"A"	,;									// X3_VISUAL
									"R"	,;									// X3_CONTEXT
									""	,;									// X3_OBRIGAT
									""	,;									// X3_VLDUSER
									""	,;									// X3_CBOX
									""	,;									// X3_CBOXSPA
									""	,;									// X3_CBOXENG
									""	,;									// X3_PICTVAR
									""	,;									// X3_WHEN
									""	,;									// X3_INIBRW
									""	,;									// X3_GRPSXG
									"1"	,;									// X3_FOLDER
									""} )									// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código Fiscal para Compras")
					AADD(aHelpPor," de No Declarantes.")
					AADD(aHelpSpa,"Código Fiscal para Compras")
					AADD(aHelpSpa," de No Declarantes.")
					AADD(aHelpEng,"Código Fiscal para Compras")
					AADD(aHelpEng," de No Declarantes.")

					PutSX1Help("P"+"B1_CFO2", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif

				// B1_CFO3

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("B1_CFO3",10)))
					aOrden[7,1] := Alltrim(Str(nOrden))
					aOrden[7,2] := RetAsc(aOrden[7,1],2,.T.)			// 100 -> A0
					aAdd(aSX3Cpos,{	"SB1"		,;						// X3_ARQUIVO
									aOrden[7,2]	,;						// X3_ORDEM
									"B1_CFO3"	,;						// X3_CAMPO
									"C"			,;						// X3_TIPO
									5			,;						// X3_TAMANHO
									0			,;						// X3_DECIMAL
									"CF Ven p/Dec"	,;					// X3_TITULO
									"CF Ven p/Dec"	,;					// X3_TITSPA
									"CF Ven p/Dec"	,;					// X3_TITENG
									"CF Ventas p/Declarante"	,;		// X3_DESCRIC
									"CF Ventas p/Declarante"	,;		// X3_DESCSPA
									"CF Ventas p/Declarante"	,;		// X3_DESCENG
									"@!"						,;		// X3_PICTURE
									"Vazio() .Or. ExistCPO('SX5','13'+M->B1_CFO3) .And. M->B1_CFO3 > '500'",; 	// X3_VALID
									"€€€€€€€€€€€€€€ "			,;		// X3_USADO
									""		,;							// X3_RELACAO
									"13"	,;							// X3_F3
									1	,;								// X3_NIVEL
									"þA",;								// X3_RESERV
									""	,;								// X3_CHECK
									""	,;								// X3_TRIGGER
									""	,;								// X3_PROPRI
									"N"	,;								// X3_BROWSE
									"A"	,;								// X3_VISUAL
									"R"	,;								// X3_CONTEXT
									""	,;								// X3_OBRIGAT
									""	,;								// X3_VLDUSER
									""	,;								// X3_CBOX
									""	,;								// X3_CBOXSPA
									""	,;								// X3_CBOXENG
									""	,;								// X3_PICTVAR
									""	,;								// X3_WHEN
									""	,;								// X3_INIBRW
									""	,;								// X3_GRPSXG
									"1"	,;								// X3_FOLDER
									""} )								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código Fiscal para Ventas")
					AADD(aHelpPor," de Declarantes.")
					AADD(aHelpSpa,"Código Fiscal para Ventas")
					AADD(aHelpSpa," de Declarantes.")
					AADD(aHelpEng,"Código Fiscal para Ventas")
					AADD(aHelpEng," de Declarantes.")

					PutSX1Help("P"+"B1_CFO3", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif

				// B1_CFO4

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("B1_CFO4",10)))
					aOrden[7,1] := Alltrim(Str(nOrden))
					aOrden[7,2] := RetAsc(aOrden[7,1],2,.T.)			// 100 -> A0
					aAdd(aSX3Cpos,{	"SB1"		,;						// X3_ARQUIVO
									aOrden[7,2]	,;						// X3_ORDEM
									"B1_CFO4"	,;						// X3_CAMPO
									"C"			,;						// X3_TIPO
									5			,;						// X3_TAMANHO
									0			,;						// X3_DECIMAL
									"CF Ven p/N D"	,;					// X3_TITULO
									"CF Ven p/N D"	,;					// X3_TITSPA
									"CF Ven p/N D"	,;					// X3_TITENG
									"CF Ventas p/No Declarante"	,;		// X3_DESCRIC
									"CF Ventas p/No Declarante"	,;		// X3_DESCSPA
									"CF Ventas p/No Declarante"	,;		// X3_DESCENG
									"@!"						,;		// X3_PICTURE
									"Vazio() .Or. ExistCPO('SX5','13'+M->B1_CFO3) .And. M->B1_CFO4 > '500'",; 	// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""		,;							// X3_RELACAO
									"13"	,;							// X3_F3
									1	,;								// X3_NIVEL
									"þA",;								// X3_RESERV
									""	,;								// X3_CHECK
									""	,;								// X3_TRIGGER
									""	,;								// X3_PROPRI
									"N"	,;								// X3_BROWSE
									"A"	,;								// X3_VISUAL
									"R"	,;								// X3_CONTEXT
									""	,;								// X3_OBRIGAT
									""	,;								// X3_VLDUSER
									""	,;								// X3_CBOX
									""	,;								// X3_CBOXSPA
									""	,;								// X3_CBOXENG
									""	,;								// X3_PICTVAR
									""	,;								// X3_WHEN
									""	,;								// X3_INIBRW
									""	,;								// X3_GRPSXG
									"1"	,;								// X3_FOLDER
									""} )								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código Fiscal para Ventas")
					AADD(aHelpPor," de No Declarantes.")
					AADD(aHelpSpa,"Código Fiscal para Ventas")
					AADD(aHelpSpa," de No Declarantes.")
					AADD(aHelpEng,"Código Fiscal para Ventas")
					AADD(aHelpEng," de No Declarantes.")

					PutSX1Help("P"+"B1_CFO4", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif

				//Tabla SA1 - Clientes

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Campos nuevos en Clientes (SA1): ³
				//³ A1_TS, A1_TE y A1_DECLAR         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//

				nOrden	:= ProxOrdem("SA1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SA1

				//100 -> A0

				// A1_TS

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A1_TS",10)))
					aOrden[7,1] := Alltrim(Str(nOrden))
					aOrden[7,2] := RetAsc(aOrden[7,1],2,.T.)			// 100 -> A0
					aAdd(aSX3Cpos,{	"SA1"		,;						// X3_ARQUIVO
									aOrden[7,2]	,;						// X3_ORDEM
									"A1_TS"		,;						// X3_CAMPO
									"C"			,;						// X3_TIPO
									3			,;						// X3_TAMANHO
									0			,;						// X3_DECIMAL
									"TS de Expor"	,;					// X3_TITULO
									"TS de Expor"	,;					// X3_TITSPA
									"TS de Expor"	,;					// X3_TITENG
									"TS de Exportación"	,;				// X3_DESCRIC
									"TS de Exportación"	,;				// X3_DESCSPA
									"TS de Exportación"	,;				// X3_DESCENG
									""					,;				// X3_PICTURE
									"Vazio() .Or. ExistCPO('SF4') .And. M->A1_TS > '500'",; 	// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""		,;							// X3_RELACAO
									"SF4"	,;							// X3_F3
									1	,;								// X3_NIVEL
									"þA",;								// X3_RESERV
									""	,;								// X3_CHECK
									""	,;								// X3_TRIGGER
									""	,;								// X3_PROPRI
									"N"	,;								// X3_BROWSE
									"A"	,;								// X3_VISUAL
									"R"	,;								// X3_CONTEXT
									""	,;								// X3_OBRIGAT
									""	,;								// X3_VLDUSER
									""	,;								// X3_CBOX
									""	,;								// X3_CBOXSPA
									""	,;								// X3_CBOXENG
									""	,;								// X3_PICTVAR
									""	,;								// X3_WHEN
									""	,;								// X3_INIBRW
									""	,;								// X3_GRPSXG
									"2"	,;								// X3_FOLDER
									""} )								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código de TS para Ventas")
					AADD(aHelpPor," a Clientes Extranjeros.")
					AADD(aHelpSpa,"Código de TS para Ventas")
					AADD(aHelpSpa," a Clientes Extranjeros.")
					AADD(aHelpEng,"Código de TS para Ventas")
					AADD(aHelpEng," a Clientes Extranjeros.")

					PutSX1Help("P"+"A1_TS", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif

				// A1_TE

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A1_TE",10)))
					aOrden[7,1] := Alltrim(Str(nOrden))
					aOrden[7,2] := RetAsc(aOrden[7,1],2,.T.)			// 100 -> A0
					aAdd(aSX3Cpos,{	"SA1"		,;						// X3_ARQUIVO
									aOrden[7,2]	,;						// X3_ORDEM
									"A1_TE"		,;						// X3_CAMPO
									"C"			,;						// X3_TIPO
									3			,;						// X3_TAMANHO
									0			,;						// X3_DECIMAL
									"TE de Expor"	,;					// X3_TITULO
									"TE de Expor"	,;					// X3_TITSPA
									"TE de Expor"	,;					// X3_TITENG
									"TE de Exportación"	,;				// X3_DESCRIC
									"TE de Exportación"	,;				// X3_DESCSPA
									"TE de Exportación"	,;				// X3_DESCENG
									""					,;				// X3_PICTURE
									"Vazio() .Or. ExistCPO('SF4') .And. M->A1_TE < '500'",; 	// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""		,;							// X3_RELACAO
									"SF4"	,;							// X3_F3
									1	,;								// X3_NIVEL
									"þA",;								// X3_RESERV
									""	,;								// X3_CHECK
									""	,;								// X3_TRIGGER
									""	,;								// X3_PROPRI
									"N"	,;								// X3_BROWSE
									"A"	,;								// X3_VISUAL
									"R"	,;								// X3_CONTEXT
									""	,;								// X3_OBRIGAT
									""	,;								// X3_VLDUSER
									""	,;								// X3_CBOX
									""	,;								// X3_CBOXSPA
									""	,;								// X3_CBOXENG
									""	,;								// X3_PICTVAR
									""	,;								// X3_WHEN
									""	,;								// X3_INIBRW
									""	,;								// X3_GRPSXG
									"2"	,;								// X3_FOLDER
									""} )								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código de TE para Notas de Crédito")
					AADD(aHelpPor," a Clientes Extranjeros.")
					AADD(aHelpSpa,"Código de TE para Notas de Crédito")
					AADD(aHelpSpa," a Clientes Extranjeros.")
					AADD(aHelpEng,"Código de TE para Notas de Crédito")
					AADD(aHelpEng," a Clientes Extranjeros.")

					PutSX1Help("P"+"A1_TE", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif

				// A1_DECLAR

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A1_DECLAR",10)))
					aOrden[7,1] := Alltrim(Str(nOrden))
					aOrden[7,2] := RetAsc(aOrden[7,1],2,.T.)			// 100 -> A0
					aAdd(aSX3Cpos,{	"SA1"		,;						// X3_ARQUIVO
									aOrden[7,2]	,;						// X3_ORDEM
									"A1_DECLAR"	,;						// X3_CAMPO
									"C"			,;						// X3_TIPO
									1			,;						// X3_TAMANHO
									0			,;						// X3_DECIMAL
									"¿Declarante?"	,;					// X3_TITULO
									"¿Declarante?"	,;					// X3_TITSPA
									"¿Declarante?"	,;					// X3_TITENG
									"¿Declarante?"	,;					// X3_DESCRIC
									"¿Declarante?"	,;					// X3_DESCSPA
									"¿Declarante?"	,;					// X3_DESCENG
									""				,;					// X3_PICTURE
									"Pertence('DN')"	,;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""	,;								// X3_RELACAO
									""	,;								// X3_F3
									1	,;								// X3_NIVEL
									"þA",;								// X3_RESERV
									""	,;								// X3_CHECK
									""	,;								// X3_TRIGGER
									""	,;								// X3_PROPRI
									"N"	,;								// X3_BROWSE
									"A"	,;								// X3_VISUAL
									"R"	,;								// X3_CONTEXT
									""	,;								// X3_OBRIGAT
									""	,;								// X3_VLDUSER
									"D=Declarante;N=No declarante"	,;	// X3_CBOX
									"D=Declarante;N=No declarante"	,;	// X3_CBOXSPA
									"D=Declarante;N=No declarante"	,;	// X3_CBOXENG
									""	,;								// X3_PICTVAR
									""	,;								// X3_WHEN
									""	,;								// X3_INIBRW
									""	,;								// X3_GRPSXG
									"2"	,;								// X3_FOLDER
									""} )								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Régimen del cliente, que puede")
					AADD(aHelpPor," ser Declarante o No Declarante.")
					AADD(aHelpPor," Sirve para determinar el porcentaje de")
					AADD(aHelpPor," retención en la fuente que le")
					AADD(aHelpPor," corresponde.")
					AADD(aHelpSpa,"Régimen del cliente, que puede")
					AADD(aHelpSpa," ser Declarante o No Declarante.")
					AADD(aHelpSpa," Sirve para determinar el porcentaje de")
					AADD(aHelpSpa," retención en la fuente que le")
					AADD(aHelpSpa," corresponde.")
					AADD(aHelpEng,"Régimen del cliente, que puede")
					AADD(aHelpEng," ser Declarante o No Declarante.")
					AADD(aHelpEng," Sirve para determinar el porcentaje de")
					AADD(aHelpEng," retención en la fuente que le")
					AADD(aHelpEng," corresponde.")

					PutSX1Help("P"+"A1_DECLAR", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif

				//Tabla SA2 - Proveedores

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Campos nuevos en Proveedores (SA2): ³
				//³ A2_TE, A2_TS y A2_DECLAR            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//

				nOrden	:= ProxOrdem("SA2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SA2

				//100 -> A0

				// A2_TE

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A2_TE",10)))
					aOrden[7,1] := Alltrim(Str(nOrden))
					aOrden[7,2] := RetAsc(aOrden[7,1],2,.T.)  			// 100 -> A0
					aAdd(aSX3Cpos,{	"SA2"		,;						// X3_ARQUIVO
									aOrden[7,2]	,;						// X3_ORDEM
									"A2_TE"		,;						// X3_CAMPO
									"C"			,;						// X3_TIPO
									3			,;						// X3_TAMANHO
									0			,;						// X3_DECIMAL
									"TE de Impor"	,;					// X3_TITULO
									"TE de Impor"	,;					// X3_TITSPA
									"TE de Impor"	,;					// X3_TITENG
									"TE de Importación"	,;				// X3_DESCRIC
									"TE de Importación"	,;				// X3_DESCSPA
									"TE de Importación"	,;				// X3_DESCENG
									""					,;				// X3_PICTURE
									"Vazio() .Or. ExistCPO('SF4') .And. M->A2_TE < '501'",; 	// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""		,;							// X3_RELACAO
									"SF4"	,;							// X3_F3
									1	,;								// X3_NIVEL
									"þA",;								// X3_RESERV
									""	,;								// X3_CHECK
									""	,;								// X3_TRIGGER
									""	,;								// X3_PROPRI
									"N"	,;								// X3_BROWSE
									"A"	,;								// X3_VISUAL
									"R"	,;								// X3_CONTEXT
									""	,;								// X3_OBRIGAT
									""	,;								// X3_VLDUSER
									""	,;								// X3_CBOX
									""	,;								// X3_CBOXSPA
									""	,;								// X3_CBOXENG
									""	,;								// X3_PICTVAR
									""	,;								// X3_WHEN
									""	,;								// X3_INIBRW
									""	,;								// X3_GRPSXG
									"2"	,;								// X3_FOLDER
									""} )								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código de TE para Compras")
					AADD(aHelpPor," a Proveedores Extranjeros.")
					AADD(aHelpSpa,"Código de TE para Compras")
					AADD(aHelpSpa," a Proveedores Extranjeros.")
					AADD(aHelpEng,"Código de TE para Compras")
					AADD(aHelpEng," a Proveedores Extranjeros.")

					PutSX1Help("P"+"A2_TE", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif

				// A2_TS

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A2_TS",10)))
					aOrden[7,1] := Alltrim(Str(nOrden))
					aOrden[7,2] := RetAsc(aOrden[7,1],2,.T.)  			// 100 -> A0
					aAdd(aSX3Cpos,{	"SA2"		,;						// X3_ARQUIVO
									aOrden[7,2]	,;						// X3_ORDEM
									"A2_TS"		,;						// X3_CAMPO
									"C"			,;						// X3_TIPO
									3			,;						// X3_TAMANHO
									0			,;						// X3_DECIMAL
									"TS de Impor"	,;					// X3_TITULO
									"TS de Impor"	,;					// X3_TITSPA
									"TS de Impor"	,;					// X3_TITENG
									"TS de Importación"	,;				// X3_DESCRIC
									"TS de Importación"	,;				// X3_DESCSPA
									"TS de Importación"	,;				// X3_DESCENG
									""					,;				// X3_PICTURE
									"Vazio() .Or. ExistCPO('SF4') .And. M->A2_TS > '501'",; 	// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""		,;							// X3_RELACAO
									"SF4"	,;							// X3_F3
									1	,;								// X3_NIVEL
									"þA",;								// X3_RESERV
									""	,;								// X3_CHECK
									""	,;								// X3_TRIGGER
									""	,;								// X3_PROPRI
									"N"	,;								// X3_BROWSE
									"A"	,;								// X3_VISUAL
									"R"	,;								// X3_CONTEXT
									""	,;								// X3_OBRIGAT
									""	,;								// X3_VLDUSER
									""	,;								// X3_CBOX
									""	,;								// X3_CBOXSPA
									""	,;								// X3_CBOXENG
									""	,;								// X3_PICTVAR
									""	,;								// X3_WHEN
									""	,;								// X3_INIBRW
									""	,;								// X3_GRPSXG
									"2"	,;								// X3_FOLDER
									""} )								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código de TS para Notas de Crédito")
					AADD(aHelpPor," a Proveedores Extranjeros.")
					AADD(aHelpSpa,"Código de TS para Notas de Crédito")
					AADD(aHelpSpa," a Proveedores Extranjeros.")
					AADD(aHelpEng,"Código de TS para Notas de Crédito")
					AADD(aHelpEng," a Proveedores Extranjeros.")

					PutSX1Help("P"+"A2_TS", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif

				// A2_DECLAR

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A2_DECLAR",10)))
					aOrden[7,1] := Alltrim(Str(nOrden))
					aOrden[7,2] := RetAsc(aOrden[7,1],2,.T.)			// 100 -> A0
					aAdd(aSX3Cpos,{	"SA2"		,;						// X3_ARQUIVO
									aOrden[7,2]	,;						// X3_ORDEM
									"A2_DECLAR"	,;						// X3_CAMPO
									"C"			,;						// X3_TIPO
									1			,;						// X3_TAMANHO
									0			,;						// X3_DECIMAL
									"¿Declarante?"		,;				// X3_TITULO
									"¿Declarante?"		,;				// X3_TITSPA
									"¿Declarante?"		,;				// X3_TITENG
									"¿Declarante?"		,;				// X3_DESCRIC
									"¿Declarante?"		,;				// X3_DESCSPA
									"¿Declarante?"		,;				// X3_DESCENG
									""					,;				// X3_PICTURE
									"Pertence('DN')"	,;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""	,;								// X3_RELACAO
									""	,;								// X3_F3
									1	,;								// X3_NIVEL
									"þA",;								// X3_RESERV
									""	,;								// X3_CHECK
									""	,;								// X3_TRIGGER
									""	,;								// X3_PROPRI
									"N"	,;								// X3_BROWSE
									"A"	,;								// X3_VISUAL
									"R"	,;								// X3_CONTEXT
									""	,;								// X3_OBRIGAT
									""	,;								// X3_VLDUSER
									"D=Declarante;N=No declarante"	,;	// X3_CBOX
									"D=Declarante;N=No declarante"	,;	// X3_CBOXSPA
									"D=Declarante;N=No declarante"	,;	// X3_CBOXENG
									""	,;								// X3_PICTVAR
									""	,;								// X3_WHEN
									""	,;								// X3_INIBRW
									""	,;								// X3_GRPSXG
									"2"	,;								// X3_FOLDER
									""} )								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Régimen del Proveedor, que puede")
					AADD(aHelpPor," ser Declarante o No Declarante.")
					AADD(aHelpPor," Sirve para determinar el porcentaje")
					AADD(aHelpPor," de retención en la fuente que le")
					AADD(aHelpPor," corresponde.")
					AADD(aHelpSpa,"Régimen del Proveedor, que puede")
					AADD(aHelpSpa," ser Declarante o No Declarante.")
					AADD(aHelpSpa," Sirve para determinar el porcentaje")
					AADD(aHelpSpa," de retención en la fuente que le")
					AADD(aHelpSpa," corresponde.")
					AADD(aHelpEng,"Régimen del Proveedor, que puede")
					AADD(aHelpEng," ser Declarante o No Declarante.")
					AADD(aHelpEng," Sirve para determinar el porcentaje")
					AADD(aHelpEng," de retención en la fuente que le")
					AADD(aHelpEng," corresponde.")

					PutSX1Help("P"+"A2_DECLAR", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Disparadores ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//

				// Campo C6_PRODUTO

				SX7->(dbselectarea("SX7"))
				SX7->(DbGoTop())
				SX7->(DbSetOrder(1))
				If  !SX7->(dbseek(PADR("C6_PRODUTO",10)+"005"))
					aAdd(aSX7Cpos,{"C6_PRODUTO"		,;		// X7_CAMPO
								"005"				,;		// X7_SEQUENC
								"LXTESAUTOCOL(M->C5_CLIENTE, M->C5_LOJACLI, M->C6_PRODUTO, 'CF')"	,;	// X7_REGRA
								"C6_CF"				,;		// X7_CDOMIN
								"P"					,;		// X7_TIPO
								"N"					,;		// X7_SEEK
								""					,;		// X7_ALIAS
								0					,;		// X7_ORDEM
								""					,;		// X7_CHAVE
								""					,;		// X7_CONDIC
								"U"} )						// X7_PROPRI
				EndIf

				If  !SX7->(dbseek(PADR("C6_PRODUTO",10)+"006"))
					aAdd(aSX7Cpos,{"C6_PRODUTO"		,;		// X7_CAMPO
								"006"				,;		// X7_SEQUENC
								"LXTESAUTOCOL(M->C5_CLIENTE, M->C5_LOJACLI, M->C6_PRODUTO, 'TES')"	,;	// X7_REGRA
								"C6_TES"			,;		// X7_CDOMIN
								"P"					,;		// X7_TIPO
								"N"					,;		// X7_SEEK
								""					,;		// X7_ALIAS
								0					,;		// X7_ORDEM
								""					,;		// X7_CHAVE
								""					,;		// X7_CONDIC
								"U"} )						// X7_PROPRI
				EndIf

				// Campo C7_PRODUTO

				If  !SX7->(dbseek(PADR("C7_PRODUTO",10)+"002"))
					aAdd(aSX7Cpos,{"C7_PRODUTO"		,;		// X7_CAMPO
								"002"				,;		// X7_SEQUENC
								"LXTESAUTOCOL(cA120Forn, cA120loj, M->C7_PRODUTO, 'TES')"	,;	// X7_REGRA
								"C7_TES"			,;		// X7_CDOMIN
								"P"					,;		// X7_TIPO
								"N"					,;		// X7_SEEK
								""					,;		// X7_ALIAS
								0					,;		// X7_ORDEM
								""					,;		// X7_CHAVE
								""					,;		// X7_CONDIC
								"U"} )						// X7_PROPRI
				EndIf

				// Campo C7_QUANT

				If  !SX7->(dbseek(PADR("C7_QUANT",10)+"004"))
					aAdd(aSX7Cpos,{"C7_QUANT"		,;		// X7_CAMPO
								"004"				,;		// X7_SEQUENC
								"LXTESAUTOCOL(cA120Forn, cA120loj, M->C7_PRODUTO, 'TES')"	,;	// X7_REGRA
								"C7_TES"			,;		// X7_CDOMIN
								"P"					,;		// X7_TIPO
								"N"					,;		// X7_SEEK
								""					,;		// X7_ALIAS
								0					,;		// X7_ORDEM
								""					,;		// X7_CHAVE
								""					,;		// X7_CONDIC
								"U"} )						// X7_PROPRI
				EndIf

				// Campo C7_PRECO

				If  !SX7->(dbseek(PADR("C7_PRECO",10)+"003"))
					aAdd(aSX7Cpos,{"C7_PRECO"		,;		// X7_CAMPO
								"003"				,;		// X7_SEQUENC
								"LXTESAUTOCOL(cA120Forn, cA120loj, M->C7_PRODUTO, 'TES')"	,;	// X7_REGRA
								"C7_TES"			,;		// X7_CDOMIN
								"P"					,;		// X7_TIPO
								"N"					,;		// X7_SEEK
								""					,;		// X7_ALIAS
								0					,;		// X7_ORDEM
								""					,;		// X7_CHAVE
								""					,;		// X7_CONDIC
								"U"} )						// X7_PROPRI
				EndIf

				// Campo D1_COD

				If  !SX7->(dbseek(PADR("D1_COD",10)+"004"))
					aAdd(aSX7Cpos,{"D1_COD"			,;		// X7_CAMPO
								"004"				,;		// X7_SEQUENC
								"LXTESAUTOCOL(M->F1_FORNECE, M->F1_LOJA, M->D1_COD, 'TES', 'SD1')"	,;	// X7_REGRA
								"D1_TES"			,;		// X7_CDOMIN
								"P"					,;		// X7_TIPO
								"N"					,;		// X7_SEEK
								""					,;		// X7_ALIAS
								0					,;		// X7_ORDEM
								""					,;		// X7_CHAVE
								""					,;		// X7_CONDIC
								"U"} )						// X7_PROPRI
				EndIf

				If  !SX7->(dbseek(PADR("D1_COD",10)+"005"))
					aAdd(aSX7Cpos,{"D1_COD"			,;		// X7_CAMPO
								"005"				,;		// X7_SEQUENC
								"LXTESAUTOCOL(M->F1_FORNECE, M->F1_LOJA, M->D1_COD, 'CF', 'SD1')"	,;	// X7_REGRA
								"D1_CF"				,;		// X7_CDOMIN
								"P"					,;		// X7_TIPO
								"N"					,;		// X7_SEEK
								""					,;		// X7_ALIAS
								0					,;		// X7_ORDEM
								""					,;		// X7_CHAVE
								""					,;		// X7_CONDIC
								"U"} )						// X7_PROPRI
				EndIf

				// D1_QUANT

				If  !SX7->(dbseek(PADR("D1_QUANT",10)+"001"))
					aAdd(aSX7Cpos,{"D1_QUANT"		,;		// X7_CAMPO
								"001"				,;		// X7_SEQUENC
								"LXTESAUTOCOL(M->F1_FORNECE, M->F1_LOJA, M->D1_COD, 'CF', 'SD1')",;	// X7_REGRA
								"D1_CF"				,;		// X7_CDOMIN
								"P"					,;		// X7_TIPO
								"N"					,;		// X7_SEEK
								""					,;		// X7_ALIAS
								0					,;		// X7_ORDEM
								""					,;		// X7_CHAVE
								""					,;		// X7_CONDIC
								"U"} )						// X7_PROPRI
				EndIf

				// D1_VUNIT

				If  !SX7->(dbseek(PADR("D1_VUNIT",10)+"001"))
					aAdd(aSX7Cpos,{"D1_VUNIT"		,;		// X7_CAMPO
								"001"				,;		// X7_SEQUENC
								"LXTESAUTOCOL(M->F1_FORNECE, M->F1_LOJA, M->D1_COD, 'CF', 'SD1')",;	// X7_REGRA
								"D1_CF"				,;		// X7_CDOMIN
								"P"					,;		// X7_TIPO
								"N"					,;		// X7_SEEK
								""					,;		// X7_ALIAS
								0					,;		// X7_ORDEM
								""					,;		// X7_CHAVE
								""					,;		// X7_CONDIC
								"U"} )						// X7_PROPRI
				EndIf

				// D1_TOTAL

				If  !SX7->(dbseek(PADR("D1_TOTAL",10)+"001"))
					aAdd(aSX7Cpos,{"D1_TOTAL"		,;		// X7_CAMPO
								"001"				,;		// X7_SEQUENC
								"LXTESAUTOCOL(M->F1_FORNECE, M->F1_LOJA, M->D1_COD, 'TES', 'SD1')",;	// X7_REGRA
								"D1_TES"			,;		// X7_CDOMIN
								"P"					,;		// X7_TIPO
								"N"					,;		// X7_SEEK
								""					,;		// X7_ALIAS
								0					,;		// X7_ORDEM
								""					,;		// X7_CHAVE
								""					,;		// X7_CONDIC
								"U"} )						// X7_PROPRI
				EndIf

				If  !SX7->(dbseek(PADR("D1_TOTAL",10)+"002"))
					aAdd(aSX7Cpos,{"D1_TOTAL"		,;		// X7_CAMPO
								"002"				,;		// X7_SEQUENC
								"LXTESAUTOCOL(M->F1_FORNECE, M->F1_LOJA, M->D1_COD, 'CF', 'SD1')",;	// X7_REGRA
								"D1_CF"				,;		// X7_CDOMIN
								"P"					,;		// X7_TIPO
								"N"					,;		// X7_SEEK
								""					,;		// X7_ALIAS
								0					,;		// X7_ORDEM
								""					,;		// X7_CHAVE
								""					,;		// X7_CONDIC
								"U"} )						// X7_PROPRI
				EndIf

				// Campo D2_COD

				If  !SX7->(dbseek(PADR("D2_COD",10)+"006"))
					aAdd(aSX7Cpos,{"D2_COD"			,;		// X7_CAMPO
								"006"				,;		// X7_SEQUENC
								"LXTESAUTOCOL(M->F2_CLIENTE, M->F2_LOJA, M->D2_COD, 'TES', 'SD2')"	,;	// X7_REGRA
								"D2_TES"			,;		// X7_CDOMIN
								"P"					,;		// X7_TIPO
								"N"					,;		// X7_SEEK
								""					,;		// X7_ALIAS
								0					,;		// X7_ORDEM
								""					,;		// X7_CHAVE
								""					,;		// X7_CONDIC
								"U"} )						// X7_PROPRI
				EndIf

				If  !SX7->(dbseek(PADR("D2_COD",10)+"007"))
					aAdd(aSX7Cpos,{"D2_COD"			,;		// X7_CAMPO
								"007"				,;		// X7_SEQUENC
								"LXTESAUTOCOL(M->F2_CLIENTE, M->F2_LOJA, M->D2_COD, 'CF', 'SD2')"	,;	// X7_REGRA
								"D2_CF"				,;		// X7_CDOMIN
								"P"					,;		// X7_TIPO
								"N"					,;		// X7_SEEK
								""					,;		// X7_ALIAS
								0					,;		// X7_ORDEM
								""					,;		// X7_CHAVE
								""					,;		// X7_CONDIC
								"U"} )						// X7_PROPRI
				EndIf

				// Campo D2_QUANT

				If  !SX7->(dbseek(PADR("D2_QUANT",10)+"001"))
					aAdd(aSX7Cpos,{"D2_QUANT"		,;		// X7_CAMPO
								"001"				,;		// X7_SEQUENC
								"LXTESAUTOCOL(M->F2_CLIENTE, M->F2_LOJA, M->D2_COD, 'CF', 'SD2')",;	// X7_REGRA
								"D2_CF"				,;		// X7_CDOMIN
								"P"					,;		// X7_TIPO
								"N"					,;		// X7_SEEK
								""					,;		// X7_ALIAS
								0					,;		// X7_ORDEM
								""					,;		// X7_CHAVE
								""					,;		// X7_CONDIC
								"U"} )						// X7_PROPRI
				EndIf

				If  !SX7->(dbseek(PADR("D2_QUANT",10)+"002"))
					aAdd(aSX7Cpos,{"D2_QUANT"		,;		// X7_CAMPO
								"002"				,;		// X7_SEQUENC
								"LXTESAUTOCOL(M->F2_CLIENTE, M->F2_LOJA, M->D2_COD, 'TES', 'SD2')"	,;	// X7_REGRA
								"D2_TES"			,;		// X7_CDOMIN
								"P"					,;		// X7_TIPO
								"N"					,;		// X7_SEEK
								""					,;		// X7_ALIAS
								0					,;		// X7_ORDEM
								""					,;		// X7_CHAVE
								""					,;		// X7_CONDIC
								"U"} )						// X7_PROPRI
				EndIf

				// Campo D2_PRCVEN

				If  !SX7->(dbseek(PADR("D2_PRCVEN",10)+"001"))
					aAdd(aSX7Cpos,{"D2_PRCVEN"		,;		// X7_CAMPO
								"001"				,;		// X7_SEQUENC
								"LXTESAUTOCOL(M->F2_CLIENTE, M->F2_LOJA, M->D2_COD, 'CF', 'SD2')",;	// X7_REGRA
								"D2_CF"				,;		// X7_CDOMIN
								"P"					,;		// X7_TIPO
								"N"					,;		// X7_SEEK
								""					,;		// X7_ALIAS
								0					,;		// X7_ORDEM
								""					,;		// X7_CHAVE
								""					,;		// X7_CONDIC
								"U"} )						// X7_PROPRI
				EndIf

				If  !SX7->(dbseek(PADR("D2_PRCVEN",10)+"002"))
					aAdd(aSX7Cpos,{"D2_PRCVEN"		,;		// X7_CAMPO
								"002"				,;		// X7_SEQUENC
								"LXTESAUTOCOL(M->F2_CLIENTE, M->F2_LOJA, M->D2_COD, 'TES', 'SD2')"	,;	// X7_REGRA
								"D2_TES"			,;		// X7_CDOMIN
								"P"					,;		// X7_TIPO
								"N"					,;		// X7_SEEK
								""					,;		// X7_ALIAS
								0					,;		// X7_ORDEM
								""					,;		// X7_CHAVE
								""					,;		// X7_CONDIC
								"U"} )						// X7_PROPRI
				EndIf

				// Campo D2_TOTAL

				If  !SX7->(dbseek(PADR("D2_TOTAL",10)+"001"))
					aAdd(aSX7Cpos,{"D2_TOTAL"		,;		// X7_CAMPO
								"001"				,;		// X7_SEQUENC
								"LXTESAUTOCOL(M->F2_CLIENTE, M->F2_LOJA, M->D2_COD, 'TES', 'SD2')",;	// X7_REGRA
								"D2_TES"			,;		// X7_CDOMIN
								"P"					,;		// X7_TIPO
								"N"					,;		// X7_SEEK
								""					,;		// X7_ALIAS
								0					,;		// X7_ORDEM
								""					,;		// X7_CHAVE
								""					,;		// X7_CONDIC
								"U"} )						// X7_PROPRI
				EndIf

				If  !SX7->(dbseek(PADR("D2_TOTAL",10)+"002"))
					aAdd(aSX7Cpos,{"D2_TOTAL"		,;		// X7_CAMPO
								"002"				,;		// X7_SEQUENC
								"LXTESAUTOCOL(M->F2_CLIENTE, M->F2_LOJA, M->D2_COD, 'CF', 'SD2')",;	// X7_REGRA
								"D2_CF"				,;		// X7_CDOMIN
								"P"					,;		// X7_TIPO
								"N"					,;		// X7_SEEK
								""					,;		// X7_ALIAS
								0					,;		// X7_ORDEM
								""					,;		// X7_CHAVE
								""					,;		// X7_CONDIC
								"U"} )						// X7_PROPRI
				EndIf

			EndIf

			If ( cAtu == "02" )
				UPDTPACTIV() //"Tipo Actividad Economica en documentos de procesos de venta  para Colombia"
			End If


		Case cPaisLoc == "CHI"
			If ( cAtu == "01" )
				UPDNFCHI() //NF NCA NCC Electronica Chile
			End If
		Case cPaisLoc == "PER"
			If ( cAtu == "01" ) 
				UPDNFPER() //NF NCA NCC Electronica Chile
			End If		
			If ( cAtu == "02" ) //Creación de  campos YSERIE
			
				//Tabla SF1 - Encabezado de Fact. de Entrada

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Campo nuevos en Encabezado de Fact. de Entrada (SF1): ³
				//³ F1_YSERIE                                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//

				nOrden	:= ProxOrdem("SF1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1

				//100 -> A0

				// F1_YSERIE

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_YSERIE",10)))
					aOrden[7,1] := Alltrim(Str(nOrden))
					aOrden[7,2] := RetAsc(aOrden[7,1],2,.T.)		// 100 -> A0
					aAdd(aSX3Cpos,{	"SF1"		,;					// X3_ARQUIVO
									aOrden[7,2]	,;					// X3_ORDEM
									"F1_YSERIE"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									15			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Serie 3"	,;					// X3_TITULO
									"Serie 3"	,;					// X3_TITSPA
									"Serie 3"	,;	 		    	// X3_TITENG
									"Serie 3"	,;					// X3_DESCRIC
									"Serie 3"	,;					// X3_DESCSPA
									"Serie 3"	,;					// X3_DESCENG
									"@!"					,;		// X3_PICTURE
									"",; 	// X3_VALID 
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""		,;						// X3_RELACAO
									""	,;							// X3_F3
									0	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									"U"	,;							// X3_PROPRI
									"S"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Informe serie 3")
					AADD(aHelpSpa,"Informe serie 3")
					AADD(aHelpEng,"Informe serie 3")

					PutSX1Help("P"+"F1_YSERIE", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				EndIf
				
				//Tabla SF2 - Encabezado de Fact. de Salida

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Campo nuevos en Encabezado de Fact. de Salida (SF2):      ³
				//³ F2_YSERIE                                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//

				nOrden	:= ProxOrdem("SF2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF2

				//100 -> A0

				// F1_YSERIE

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F2_YSERIE",10)))
					aOrden[7,1] := Alltrim(Str(nOrden))
					aOrden[7,2] := RetAsc(aOrden[7,1],2,.T.)		// 100 -> A0
					aAdd(aSX3Cpos,{	"SF2"		,;					// X3_ARQUIVO
									aOrden[7,2]	,;					// X3_ORDEM
									"F2_YSERIE"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									20			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Serie 3"	,;					// X3_TITULO
									"Serie 3"	,;					// X3_TITSPA
								    "Serie 3"	,;	 		    	// X3_TITENG
									"Serie 3"	,;					// X3_DESCRIC
									"Serie 3"	,;					// X3_DESCSPA
									"Serie 3"	,;					// X3_DESCENG
									"@!"					,;		// X3_PICTURE
									"",; 	                        // X3_VALID 
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""		,;						// X3_RELACAO
									""	,;							// X3_F3
									0	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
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
					AADD(aHelpPor,"Informe serie 3")
					AADD(aHelpSpa,"Informe serie 3")
					AADD(aHelpEng,"Informe serie 3")

					PutSX1Help("P"+"F2_YSERIE", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				EndIf								
			End If				
		End Case

	RestArea(aArea)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdem ºAutor  ³                    º Data ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a proxima orden en la SX3 para la creación de nue- º±±
±±º          ³vos campos.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Sigafat                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProxOrdem(cTabla,cOrden)

Local nProxOrdem:= 0
Local aAreaSX3  := SX3->(GetArea())
Local nOrden    := 0

Default cOrden	:= ""

// Verificando a ultima ordem utilizada
If  Empty(cOrden)
	dbSelectArea("SX3")
	dbSetOrder(1)
	If MsSeek(cTabla)
		Do While SX3->X3_ARQUIVO == cTabla  .And. !SX3->(Eof())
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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDTPACTIV³ Autor ³ Jonathan Gonzalez     ³ Data ³07.04.2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Update Tpo Activ. Economica en doctos procesos de venta Col³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ UPDTPACTIV                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Ninguno                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDFATMI                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador   ³ Data   ³ BOPS/FNC  ³  Motivo da Alteracao              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³           |                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UPDTPACTIV

	FSAtuSX3()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FSAtuSX3  ³ Autor ³ Jonathan Gonzalez     ³ Data ³07.04.2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Generacion de los campos en SX3                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FSAtuSX3()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDTPACTIV                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX3()

//TABLA SC5
//CAMPO C5_TPACTIV
aAdd( aSX3Cpos, { 'SC5',; //X3_ARQUIVO
	 '99'																,; //X3_ORDEM
	 'C5_TPACTIV'														,; //X3_CAMPO
	 'C'																,; //X3_TIPO
	 TamSx3('CCN_CIIU')[1]												,; //X3_TAMANHO
	 0																	,; //X3_DECIMAL
	 'Tp Actividad'														,; //X3_TITULO
	 'Tp Actividad'														,; //X3_TITSPA
	 'Tp Actividad'														,; //X3_TITENG
	 'Tipo Actividad Economica '										,; //X3_DESCRIC
	 'Tipo Actividad Economica '										,; //X3_DESCSPA
	 'Tipo Actividad Economica '										,; //X3_DESCENG
	 '@!'																,; //X3_PICTURE
	 'IIF(!EMPTY(M->C5_TPACTIV),ExistCpo("CCN",M->C5_TPACTIV,2) .AND. MaFisRef("NF_TPACTIV","MT100",M->C5_TPACTIV),Naovazio())' ,; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	       		,; //X3_USADO
	 ''																	,; //X3_RELACAO
	 'CCNCII'															,; //X3_F3
	 0																	,; //X3_NIVEL
	 Chr(254) + Chr(192)												,; //X3_RESERV
	 ''																	,; //X3_CHECK
	 ''																	,; //X3_TRIGGER
	 ''																	,; //X3_PROPRI
	 'N'																,; //X3_BROWSE
	 'A'																,; //X3_VISUAL
	 'R'																,; //X3_CONTEXT
	 ''																	,; //X3_OBRIGAT
	 ''																	,; //X3_VLDUSER
	 ''																	,; //X3_CBOX
	 ''																	,; //X3_CBOXSPA
	 ''																	,; //X3_CBOXENG
	 ''																	,; //X3_PICTVAR
	 ''																	,; //X3_WHEN
	 ''																	,; //X3_INIBRW
	 ''																	,; //X3_GRPSXG
	 ''																	,; //X3_FOLDER
	 'S'																,; //X3_PYME
	 ''																	} ) //X3_AGRUP

//TABLA SF2
//CAMPO F3_TPACTIV
aAdd( aSX3Cpos, { 'SF2',; //X3_ARQUIVO
	 'E6'																,; //X3_ORDEM
	 'F2_TPACTIV'														,; //X3_CAMPO
	 'C'																,; //X3_TIPO
	 TamSx3('CCN_CIIU')[1]												,; //X3_TAMANHO
	 0																	,; //X3_DECIMAL
	 'Tp Actividad'														,; //X3_TITULO
	 'Tp Actividad'														,; //X3_TITSPA
	 'Tp Actividad'														,; //X3_TITENG
	 'Tipo Actividad Economica '										,; //X3_DESCRIC
	 'Tipo Actividad Economica '										,; //X3_DESCSPA
	 'Tipo Actividad Economica '										,; //X3_DESCENG
	 '@!'																,; //X3_PICTURE
	 'IIF(!EMPTY(M->F2_TPACTIV),ExistCpo("CCN",M->F2_TPACTIV,2) .AND. MaFisRef("NF_TPACTIV","MT100",M->F2_TPACTIV),Naovazio())' ,; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	       		,; //X3_USADO
	 ''																	,; //X3_RELACAO
	 'CCNCII'															,; //X3_F3
	 0																	,; //X3_NIVEL
	 Chr(254) + Chr(192)												,; //X3_RESERV
	 ''																	,; //X3_CHECK
	 ''																	,; //X3_TRIGGER
	 ''																	,; //X3_PROPRI
	 'N'																,; //X3_BROWSE
	 'A'																,; //X3_VISUAL
	 'R'																,; //X3_CONTEXT
	 ''																	,; //X3_OBRIGAT
	 ''																	,; //X3_VLDUSER
	 ''																	,; //X3_CBOX
	 ''																	,; //X3_CBOXSPA
	 ''																	,; //X3_CBOXENG
	 ''																	,; //X3_PICTVAR
	 ''																	,; //X3_WHEN
	 ''																	,; //X3_INIBRW
	 ''																	,; //X3_GRPSXG
	 ''																	,; //X3_FOLDER
	 'S'																,; //X3_PYME
	 ''																	} ) //X3_AGRUP

//TABLA SF1
//CAMPO F1_TPACTIV
aAdd( aSX3Cpos, { 'SF1',; //X3_ARQUIVO
	 'C8'																,; //X3_ORDEM
	 'F1_TPACTIV'														,; //X3_CAMPO
	 'C'																,; //X3_TIPO
	 TamSx3('CCN_CIIU')[1]												,; //X3_TAMANHO
	 0																	,; //X3_DECIMAL
	 'Tp Actividad'														,; //X3_TITULO
	 'Tp Actividad'														,; //X3_TITSPA
	 'Tp Actividad'														,; //X3_TITENG
	 'Tipo Actividad Economica '										,; //X3_DESCRIC
	 'Tipo Actividad Economica '										,; //X3_DESCSPA
	 'Tipo Actividad Economica '										,; //X3_DESCENG
	 '@!'																,; //X3_PICTURE
	 'IIF(!EMPTY(M->F1_TPACTIV),ExistCpo("CCN",M->F1_TPACTIV,2) .AND. MaFisRef("NF_TPACTIV","MT100",M->F1_TPACTIV),Naovazio())'	,; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +;
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				,; //X3_USADO
	 ''																	,; //X3_RELACAO
	 'CCNCII'															,; //X3_F3
	 0																	,; //X3_NIVEL
	 Chr(254) + Chr(192)												,; //X3_RESERV
	 ''																	,; //X3_CHECK
	 ''																	,; //X3_TRIGGER
	 ''																	,; //X3_PROPRI
	 'N'																,; //X3_BROWSE
	 'A'																,; //X3_VISUAL
	 'R'																,; //X3_CONTEXT
	 ''																	,; //X3_OBRIGAT
	 ''																	,; //X3_VLDUSER
	 ''																	,; //X3_CBOX
	 ''																	,; //X3_CBOXSPA
	 ''																	,; //X3_CBOXENG
	 ''																	,; //X3_PICTVAR
	 ''																	,; //X3_WHEN
	 ''																	,; //X3_INIBRW
	 ''																	,; //X3_GRPSXG
	 ''																	,; //X3_FOLDER
	 'S'																,; //X3_PYME
	 ''																	} ) //X3_AGRUP

Return NIL


//Obtiene Codigo de Tablas Genericas
Static Function ValParamE(cTblMpago)
Local cTitulo := "Codigos para catalogos de Métodos SAT"
Local nOpcA := 0
Local cMPagSAT := cTblMpago
Local lOK := .F.
Private oDlg

Define msDialog oDlg Title cTitulo From 00,00 To 100, 380 Pixel

@ 020,015 Say "Metodos de pago SAT" Size 070,8 Pixel Of oDlg
@ 020,085 msGet cMPagSAT Picture "@!" Size 040,8 Pixel Of oDlg

Activate msDialog oDlg On Init EnchoiceBar(oDlg, {||nOpcA := 1, oDlg:End()}, {||oDlg:End()}) Centered

	If nOpcA == 1 .And. !Empty(cMPagSAT)
		cTblMpago := cMPagSAT
		lOk := .T.
	EndIf

Return lOK

//Obtiene Codigo de Tablas Genericas CFDI
Static Function ValParCFDI(cTblUMA)
Local cTitulo := STR0008
Local nOpcA := 0
Local cMPagSAT := cTblUMA
Local lOK := .F.
Private oDlg

Define msDialog oDlg Title cTitulo From 00,00 To 100, 520 Pixel

@ 020,015 Say STR0009 Size 070,8 Pixel Of oDlg
@ 020,085 msGet cMPagSAT Picture "@!" Size 040,8 Pixel Of oDlg

Activate msDialog oDlg On Init EnchoiceBar(oDlg, {||nOpcA := 1, oDlg:End()}, {||oDlg:End()}) Centered

	If nOpcA == 1 .And. !Empty(cMPagSAT)
		cTblUMA := cMPagSAT
		lOk := .T.
	EndIf

Return lOK

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdemSIX ºAutor  ³Luis Samaniego   º Data ³  24/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a proxima orden en la SIX para la creación de nue- º±±
±±º          ³vos Indices.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAFAT                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProxOrdemSIX(cTabSA2,cOrden)

Local nProxOrdem:= 0
Local aAreaSX3  := SIX->(GetArea())
Local nOrden    := 0

Default cOrden	:= ""

// Verificando a ultima ordem utilizada
If  Empty(cOrden)
	dbSelectArea("SIX")
	dbSetOrder(1)
	If MsSeek(cTabSA2)
		Do While SIX->INDICE == cTabSA2  .And. !SIX->(Eof())
			cOrden := SIX->ORDEM
			SIX->(dbSkip())
		Enddo
	Else
		cOrden := "00"
	EndIf
Endif

SX3->(RestArea(aAreaSX3))

nOrden    := RetAsc(cOrden,3,.F.)   //A0 -> 100
nProxOrdem:= VAL(nOrden)+ 1

Return nProxOrdem