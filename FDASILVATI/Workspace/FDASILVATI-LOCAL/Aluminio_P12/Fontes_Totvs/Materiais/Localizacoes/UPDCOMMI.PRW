#Include 'Protheus.ch'
#Include 'updcommi.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³UPDCOMMI³ Autor ³ Jesus Peñaloza        ³ Fecha ³ 25/11/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³Carga las actualizaciones del SIGACOM			              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ UPDCOMMI                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                        ACTUALIZACIONES                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Fecha  ³ Comentario                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³M.Camargo    ³01/06/15|Se agregan funciones   LdUpCOMMI y LdLsCOMMI    ³±±
±±³             ³PCREQ-  ³Para ser llamados desde UPDMODMI y realizar     ³±±
±±³             ³4087    ³la actualizacion de Diccionario de Datos        ³±±
±±³             ³        ³                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Hdez.   ³06/11/15|Se agrego menú "03" para la creación de indice  ³±±
±±³             ³TTSUD5  ³(A5_FILIAL + A5_FORNECE + A5_LOJA + A5_CODPRF)  ³±±
±±³             ³        ³ para la tabla SA5                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³GSantacru    ³14/01/16|El opcion "03" para Mex, se agreo el campo      ³±±
±±³             ³        ³A2_ADDENDA y se elimino la pregunta 02, del gpo.³±±
±±³             ³        ³ de preguntas MATA458.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alf. Medrano ³07/03/16|se agrega CPQ_SEGUR, CPQ_DESPES y CPQ_VALFR,    ³±±
±±³             ³TUGIIM  ³CPQ_LOTECT,CPQ_DTVALI,CPQ_LOCALI.Gatillo CPQ_COD³±±
±±³             ³        ³sec 003 para Almacen y CPQ_DESC 002.            ³±±
±±³             ³        ³Obligatorio campo CPQ_LOCAL                     ³±±
±±³             ³29/03/16³se elimina CPP_ITEM, se actualiza Valid de campo³±±
±±³             ³        | CPQ_SEGUR, CPQ_DESPES y CPQ_VALFR              ³±±
±±³             ³05/04/16³se corrige array para los campos agragados a CPQ³±±
±±³             ³08/04/16³se corrigen helps de CRP, CPQ y CPP             ³±±
±±³             ³13/04/16³se corrigen gatillo CPQ_DESC sec 002            ³±±
±±³             ³26/04/16³se agrega valid al campo CPQ_DESC               ³±±
±±³Alf. Medrano ³20/09/16|se agrega F1_VALADI y D1_VALADI. se actualiza   ³±±
±±³             ³TVVMJM  ³Grupo de pregunta MT010N pregunta 01 MEX        ³±±
±±³             ³23/09/16³Se quitan comillas simples en Valid de D1_VALADI³±±
±±³M.Camargo    ³10/10/16|Se agrega List para Perú                        ³±±
±±³             ³TVMWSK  ³"Comprobantes de Retención Signature/TSS Perú." ³±±
±±³             ³        ³Se agrega llamada dunción: UPDCREPER            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³LdUpCOMMI ³ Autor ³ mAYRA cAMARGO        ³ Fecha ³23/05/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³Carga las lista de actualizaciones del SIGACOM.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ UPDMODMI                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LdLtCOMMI()

	Do Case
		case	 cPaisLoc == "MEX"
			aAdd(aLista, { .F., "01", STR0007, Ctod("25/06/2015"), Ctod("/ /") }) //"Interface NF-E XML México"
			aAdd(aLista, { .F., "02", STR0015 + "F1_UUID, F1_FECTIMB, F1_TIMBRE y F1_RUTDOC", Ctod("25/06/2015"), Ctod("/ /") }) //Creacion del campo F1_UUID, F1_FECTIMB, F1_TIMBRE y F1_RUTDOC
			aAdd(aLista, { .F., "03", STR0017, Ctod("04/11/2015"), Ctod("/ /") }) //"Crear el indice por codigo del prod. del proveedor (A5_FILIAL+A5_FORNECE+A5_LOJA+A5_CODPRF) de la tabla SA5 "
			aAdd(aLista, { .F., "04", STR0018, Ctod("20/09/2016"), Ctod("/ /") }) //"Factura de Entrada Anticipos."
		case	 cPaisLoc == "EQU"
			aAdd(aLista, { .F., "01", STR0016, Ctod("01/06/2015"), Ctod('/ /')}) //"Comprobantes de Retención Signature/TSS Ecuador."
        case	 cPaisLoc == "PER"
			aAdd(aLista, { .F., "01", STR0019, Ctod("10/10/2016"), Ctod('/ /')}) //"Comprobantes de Retención Signature/TSS Perú."		

		case	cPaisLoc == "ARG" 
			aAdd(aLista, { .F., "01", STR0020 + "D2_RATEIO", Ctod("10/10/2016"), Ctod("/ /") }) //"Modificación del campo D2_RATEIO"
	End Case

Return (Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³LdUpCOMMI³ Autor ³ mAYRA cAMARGO        ³ Fecha ³23/05/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³Carga las actualizaciones del SIGACOM.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ UPDMODMI                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

 Function LdUpCOMMI( cAtu )

	Local aArea		:= GetArea()
	//Local _aCpos	:= {}
//	Local cOrd		:= ""
//	Local cOrdAux	:= ""
//	Local nCont		:= 0
	Local aHelpSpa	:= {}
	Local aHelpEng	:= {}
	Local aHelpPor	:= {}
	Local aOrden   := {{0,""}}
	DEFAULT cAtu 	:= ""


	Do Case

		Case cPaisLoc == "EQU"

			If ( cAtu == "01" )
				UPDCREECU() // "Comprobantes de Retención Signature/TSS Ecuador."
			End If
		Case cPaisLoc == "PER"
			If ( cAtu == "01" )
				UPDCREPER() // "Comprobantes de Retención Signature/TSS Ecuador."
			End If		
		Case cPaisLoc == "MEX"
			If ( cAtu == "01" )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Campos nuevos en Encabezado de Fact. de Entrada  (SF1) 	F1_UUID, F1_FECTIMB y F1_TIMBRE       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//F1_UUID
				nOrden		:= ProxOrdem("SF1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1  100 -> A0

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
									"€€€€€€€€€€€€€€"	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þÀ",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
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
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0
					aAdd(aSX3Cpos,{	"SF1"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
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
									"€€€€€€€€€€€€€€"	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þÀ",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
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
					AADD(aHelpPor,"Fecha de timbrado CFDi")
					AADD(aHelpSpa,"Fecha de timbrado CFDi")
					AADD(aHelpEng,"Fecha de timbrado CFDi")

					PutSX1Help("P"+"F1_FECTIMB", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//F1_TIMBRE
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_TIMBRE",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{	"SF1"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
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
									"€€€€€€€€€€€€€€"	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þÀ",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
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
					AADD(aHelpPor,"Certificado del SAT")
					AADD(aHelpSpa,"Certificado del SAT")
					AADD(aHelpEng,"Certificado del SAT")

					PutSX1Help("P"+"F1_TIMBRE", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

                //F1_RUTDOC
            	SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_RUTDOC",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{	"SF1"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"F1_RUTDOC"	,;					// X3_CAMPO
									"M"			,;					// X3_TIPO
									10			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Ruta Docto."	,;				// X3_TITULO
									"Ruta Docto."	,;				// X3_TITSPA
									"Ruta Docto."	,; 			    // X3_TITENG
									"Ruta del documento anexo",;	// X3_DESCRIC
									"Ruta del documento anexo",;	// X3_DESCSPA
									"Ruta del documento anexo",;	// X3_DESCENG
									""		,;						// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€"	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þÀ",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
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
					AADD(aHelpPor,"Ruta del documento anexo")
					AADD(aHelpSpa,"Ruta del documento anexo")
					AADD(aHelpEng,"Ruta del documento anexo")

					PutSX1Help("P"+"FI_RUTDOC", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				If !RETORDEM("SF1","F1_FILIAL+F1_UUID") > 1

					nOrden		:= ProxOrdemSIX("SF1") //Buscar el siguiente consecutivo para agregar Indices
					aOrden[1,1] := If(nOrden >= 10, CHR(65 + (nOrden-10)) ,CHR(49 + (nOrden - 1)))

					aadd(aSiXCpos,{"SF1",;								//"INDICE"
						   			aOrden[1,1],;									//"ORDEM"
						   			"F1_FILIAL+F1_UUID",;			//"CHAVE"
						   			"Filial + Folio fiscal" ,;					//"DESCRICAO"
						   			"Filial + Folio fiscal",;					//"DESCSPA"
						   			"Filial + Folio fiscal",;					//"DESCENG"
						   			"U",;									//"PROPRI"
						   			"",;									//"F3"
						   			"",;									//"NICKNAME"
						   			"S"})									//"SHOWPESQ"
				EndIf


				//**********************************Tabla CPO - ADENDA POR PROVEEDOR
				SX2->(dbselectarea("SX2"))
				SX2->(DbSetOrder(1))
				If  !SX2->(dbseek("CPO"))

					aadd(aSX2Cpos,{"CPO",;								//"X2_CHAVE"
									"",;								//"X2_PATH"
									"CPO",;         					//"X2_ARQUIVO"
									"ADENDA POR PROVEEDOR",;			//"X2_NOME"
									"ADENDA POR PROVEEDOR",;			//"X2_NOMESPA"
									"ADENDA POR PROVEEDOR",;			//"X2_NOMEENG"
									"",;								//"X2_ROTINA"
									"E",;								//"X2_MODO"
									0,;									//"X2_DELET"
									"",;								//"X2_TTS"
									"",;								//"X2_UNICO"
									"S",;								//"X2_PYME"
									"E",;								//"X2_MODO"
									"E"})								//"X2_MODO"

					aadd(aSiXCpos,{"CPO",;									//"INDICE"
						   			"1",;								//"ORDEM"
						   			"CPO_FILIAL+CPO_CONFIG+CPO_CAMPO",;			//"CHAVE"
						   			"CPO_FILIAL+CPO_CONFIG+CPO_CAMPO" ,;			//"DESCRICAO"
						   			"CPO_FILIAL+CPO_CONFIG+CPO_CAMPO",;			//"DESCSPA"
						   			"CPO_FILIAL+CPO_CONFIG+CPO_CAMPO",;			//"DESCENG"
						   			"U",;								//"PROPRI"
						   			"",;									//"F3"
						   			"",;									//"NICKNAME"
						   			"N"})								//"SHOWPESQ"
				Endif

				//Campos CPO
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPO_FILIAL",10)))
					aAdd(aSX3Cpos,{"CPO"      ,;				// X3_ARQUIVO
								"01",;							// X3_ORDEM
								"CPO_FILIAL",;					// X3_CAMPO
								"C"     	,;					// X3_TIPO
								FWGETTAMFILIAL,;				// X3_TAMANHO
								0           ,;					// X3_DECIMAL
								"Filial",;						// X3_TITULO
								"Sucursal",;					// X3_TITSPA
								"Branch",;						// X3_TITENG
								"Filial do Sistema",;			// X3_DESCRIC
								"Sucursal",;					// X3_DESCSPA
								"Branch of the System",;		// X3_DESCENG
								"@!"        	,;				// X3_PICTURE
								"",; 							// X3_VALID
								"€€€€€€€€€€€€€€€"	,;			// X3_USADO
								""   	,;				        // X3_RELACAO
								"",;							// X3_F3
								1	,;							// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"" ,;							// X3_PROPRI
								"N" ,;							// X3_BROWSE
								""	,;							// X3_VISUAL
								""	,;							// X3_CONTEXT
								"" 	,;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								""  ,;							// X3_PICTVAR
								""  ,;							// X3_WHEN
								""	,;							// X3_INIBRW
								"033"  ,;	  				    // X3_GRPSXG
								"1" ,;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código de identificação da filial do sistema")
					AADD(aHelpSpa,"Codigo de identificacion de la sucursal del sistema")
					AADD(aHelpEng,"System branch identification code")
					PutSX1Help("P"+"CPO_FILIAL", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPO_CONFIG",10)))
					aAdd(aSX3Cpos,{"CPO",;						// X3_ARQUIVO
								"02",;							// X3_ORDEM
								"CPO_CONFIG",;					// X3_CAMPO
								"C",;							// X3_TIPO
								6,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Cod. Config",;					// X3_TITULO
								"Cod. Config",;					// X3_TITSPA
								"Cod. Config",;					// X3_TITENG
								"Código de configuración",;		// X3_DESCRIC
								"Código de configuración",;		// X3_DESCSPA
								"Código de configuración",;		// X3_DESCENG
								"999999",;						// X3_PICTURE
								"",; 		    				// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"CPR->CPR_CONFIG",;		    	// X3_RELACAO
								"",;							// X3_F3
								1,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Codigo de configuracion.")
					AADD(aHelpSpa,"Codigo de configuracion.")
					AADD(aHelpEng,"Codigo de configuracion.")
					PutSX1Help("P"+"CPO_CONFIG", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPO_CAMPO",10)))
					aAdd(aSX3Cpos,{"CPO",;						// X3_ARQUIVO
								"03",;							// X3_ORDEM
								"CPO_CAMPO",;					// X3_CAMPO
								"C",;							// X3_TIPO
								10,;				   			// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Campo",;						// X3_TITULO
								"Campo",;						// X3_TITSPA
								"Campo",;						// X3_TITENG
								"Campo de la Factura",;			// X3_DESCRIC
								"Campo de la Factura",;			// X3_DESCSPA
								"Campo de la Factura",;			// X3_DESCENG
								"@!",;							// X3_PICTURE
								"MT28CAMPO()",;    				// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"SX3FIL",;						// X3_F3
								1,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Nome do campo localizado na tabela CPP ou CP1")
					AADD(aHelpSpa,"Nombre del campo localizado en la tabla CPP o CP1")
					AADD(aHelpEng,"Name of field located on CPP or CP1 table")
					PutSX1Help("P"+"CPO_CAMPO", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPO_ELEMEN",10)))
					aAdd(aSX3Cpos,{"CPO",;						// X3_ARQUIVO
								"04",;							// X3_ORDEM
								"CPO_ELEMEN",;					// X3_CAMPO
								"M",;							// X3_TIPO
								10,;				   			// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Adenda",;						// X3_TITULO
								"Adenda",;						// X3_TITSPA
								"Adenda",;						// X3_TITENG
								"Elemento de Adenda",;			// X3_DESCRIC
								"Elemento de Adenda",;			// X3_DESCSPA
								"Elemento de Adenda",;			// X3_DESCENG
								"",;							// X3_PICTURE
								"",;    			   			// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								1,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Descrição do elemento no XML")
					AADD(aHelpSpa,"Descripcion del elemento en el XML")
					AADD(aHelpEng,"XML element description")
					PutSX1Help("P"+"CPO_ELEMEN", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPO_OBLIGA",10)))
					aAdd(aSX3Cpos,{"CPO",;						// X3_ARQUIVO
								"05",;							// X3_ORDEM
								"CPO_OBLIGA",;					// X3_CAMPO
								"C",;							// X3_TIPO
								1,;				   			// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Obligatorio",;					// X3_TITULO
								"Obligatorio",;					// X3_TITSPA
								"Obligatorio",;					// X3_TITENG
								"Obligatorio",;					// X3_DESCRIC
								"Obligatorio",;					// X3_DESCSPA
								"Obligatorio",;					// X3_DESCENG
								"",;							// X3_PICTURE
								'Pertence("12")',;    			// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								'"2"',;		    				// X3_RELACAO
								"",;							// X3_F3
								1,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								'Pertence("12")',;				// X3_VLDUSER
								"1=Si;2=No",; 					// X3_CBOX
								"1=Si;2=No",; 					// X3_CBOXSPA
								"1=Si;2=No",; 					// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Obrigatorio")
					AADD(aHelpSpa,"Obligatorio")
					AADD(aHelpEng,"Compulsory")
					PutSX1Help("P"+"CPO_OBLIGA", aHelpPor,aHelpEng,aHelpSpa)
				Endif


				//**********************************Tabla CPP - PRE-FECTURA ENCABEZADO
				SX2->(dbselectarea("SX2"))
				SX2->(DbSetOrder(1))
				If  !SX2->(dbseek("CPP"))

					aadd(aSX2Cpos,{"CPP",;								//"X2_CHAVE"
									"",;								//"X2_PATH"
									"CPP",;         					//"X2_ARQUIVO"
									"PRE-FECTURA ENCABEZADO",;			//"X2_NOME"
									"PRE-FECTURA ENCABEZADO",;			//"X2_NOMESPA"
									"PRE-FECTURA ENCABEZADO",;			//"X2_NOMEENG"
									"",;								//"X2_ROTINA"
									"E",;								//"X2_MODO"
									0,;									//"X2_DELET"
									"",;								//"X2_TTS"
									"",;								//"X2_UNICO"
									"S",;								//"X2_PYME"
									"E",;								//"X2_MODO"
									"E"})								//"X2_MODO"

					aAdd( aSiXCpos, { 'CPP', ; 									//INDICE
								'1', ; 											//ORDEM
								'CPP_FILIAL+CPP_FORNEC+CPP_LOJA+CPP_DOC+CPP_SERIE', ; 	//CHAVE
								'FILIAL+PROVEEDOR+TIENDA+PRODUCTO+SERIE', ; 			//DESCRICAO
								'FILIAL+PROVEEDOR+TIENDA+PRODUCTO+SERIE', ; 			//DESCSPA
								'FILIAL+PROVEEDOR+TIENDA+PRODUCTO+SERIE', ; 			//DESCENG
								'U', ; 											//PROPRI
								'', ; 											//F3
								'', ; 											//NICKNAME
								'N'} ) 											//SHOWPESQ

					aAdd( aSiXCpos, { 'CPP', ; 					//INDICE
								'2', ; 							//ORDEM
								'CPP_FILIAL+CPP_UUID', ; 			//CHAVE
								'FILIAL+FOLIO FISCAL', ; 			//DESCRICAO
								'FILIAL+FOLIO FISCAL', ; 			//DESCSPA
								'FILIAL+FOLIO FISCAL', ; 			//DESCENG
								'U', ; 							//PROPRI
								'', ; 							//F3
								'', ; 							//NICKNAME
								'N'} ) 							//SHOWPESQ
				Endif

				//Campos CPP
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPP_FILIAL",10)))
					aAdd(aSX3Cpos,{"CPP"      ,;				// X3_ARQUIVO
								"01",;							// X3_ORDEM
								"CPP_FILIAL",;					// X3_CAMPO
								"C"     	,;					// X3_TIPO
								FWGETTAMFILIAL,;				// X3_TAMANHO
								0           ,;					// X3_DECIMAL
								"Filial",;						// X3_TITULO
								"Sucursal",;					// X3_TITSPA
								"Branch",;						// X3_TITENG
								"Filial do Sistema",;			// X3_DESCRIC
								"Sucursal",;					// X3_DESCSPA
								"Branch of the System",;		// X3_DESCENG
								"@!"        	,;				// X3_PICTURE
								"",; 							// X3_VALID
								"€€€€€€€€€€€€€€€"	,;			// X3_USADO
								""   	,;				        // X3_RELACAO
								"",;							// X3_F3
								1	,;							// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"" ,;							// X3_PROPRI
								"N" ,;							// X3_BROWSE
								""	,;							// X3_VISUAL
								""	,;							// X3_CONTEXT
								"" 	,;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								""  ,;							// X3_PICTVAR
								""  ,;							// X3_WHEN
								""	,;							// X3_INIBRW
								"033"  ,;	  				    // X3_GRPSXG
								"1" ,;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código de identificação da filial do    ")
					AADD(aHelpPor,"tema                                    ")
					AADD(aHelpSpa,"Codigo de identificacion de la sucursal  ")
					AADD(aHelpSpa," del sistema                             ")
					AADD(aHelpEng,"System branch identification code")
					PutSX1Help("P"+"CPP_FILIAL", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPP_FORNEC",10)))
					aAdd(aSX3Cpos,{"CPP",;						// X3_ARQUIVO
								"02",;							// X3_ORDEM
								"CPP_FORNEC",;					// X3_CAMPO
								"C",;							// X3_TIPO
								6,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Proveedor",;					// X3_TITULO
								"Proveedor",;					// X3_TITSPA
								"Proveedor",;					// X3_TITENG
								"Código del Proveedor",;		// X3_DESCRIC
								"Código del Proveedor",;		// X3_DESCSPA
								"Código del Proveedor",;		// X3_DESCENG
								"@!",;							// X3_PICTURE
								"",; 		    				// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"SA2",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"V",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código do Fornecedor")
					AADD(aHelpSpa,"Codigo del Proveedor")
					AADD(aHelpEng,"Supplier Code")
					PutSX1Help("P"+"CPP_FORNEC", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPP_LOJA",10)))
					aAdd(aSX3Cpos,{"CPP",;						// X3_ARQUIVO
								"03",;							// X3_ORDEM
								"CPP_LOJA",;					// X3_CAMPO
								"C",;							// X3_TIPO
								2,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Tienda",;						// X3_TITULO
								"Tienda",;						// X3_TITSPA
								"Tienda",;						// X3_TITENG
								"Código de tienda",;			// X3_DESCRIC
								"Código de tienda",;			// X3_DESCSPA
								"Código de tienda",;			// X3_DESCENG
								"@!",;							// X3_PICTURE
								"",;    						// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"SA2",;					   		// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"V",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código da Loja")
					AADD(aHelpSpa,"Codigo de la Tienda")
					AADD(aHelpEng,"Store Code")
					PutSX1Help("P"+"CPP_LOJA", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPP_DOC",10)))
					aAdd(aSX3Cpos,{"CPP",;						// X3_ARQUIVO
								"04",;							// X3_ORDEM
								"CPP_DOC",;					// X3_CAMPO
								"C",;							// X3_TIPO
								20,;				   			// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Num. Doc.",;						// X3_TITULO
								"Num. Doc",;						// X3_TITSPA
								"Num Doc",;						// X3_TITENG
								"Número de Documento",;			// X3_DESCRIC
								"Número de Documento",;			// X3_DESCSPA
								"Número de Documento",;			// X3_DESCENG
								"@!",;							// X3_PICTURE
								"",;    			   			// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Numero de Factura")
					AADD(aHelpSpa,"Numero de Factura")
					AADD(aHelpEng,"Numero de Factura")
					PutSX1Help("P"+"CPP_DOC", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPP_SERIE",10)))
					aAdd(aSX3Cpos,{"CPP",;						// X3_ARQUIVO
								"05",;							// X3_ORDEM
								"CPP_SERIE",;					// X3_CAMPO
								"C",;							// X3_TIPO
								3,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Serie",;						// X3_TITULO
								"Serie",;						// X3_TITSPA
								"Serie",;						// X3_TITENG
								"Serie",;						// X3_DESCRIC
								"Serie",;						// X3_DESCSPA
								"Serie",;						// X3_DESCENG
								"@!",;							// X3_PICTURE
								"",;			    			// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 				   			// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Série")
					AADD(aHelpSpa,"Serie")
					AADD(aHelpEng,"Series")
					PutSX1Help("P"+"CPP_SERIE", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPP_EMISSA",10)))
					aAdd(aSX3Cpos,{"CPP",;						// X3_ARQUIVO
								"06",;							// X3_ORDEM
								"CPP_EMISSA",;					// X3_CAMPO
								"D",;							// X3_TIPO
								8,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Fch. Emision",;				// X3_TITULO
								"Fch. Emision",;				// X3_TITSPA
								"Fch. Emision",;				// X3_TITENG
								"Fecha de Emisión",;	   		// X3_DESCRIC
								"Fecha de Emisión",;	   		// X3_DESCSPA
								"Fecha de Emisión",;	   		// X3_DESCENG
								"",;							// X3_PICTURE
								"",; 		    				// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Data da nota fiscal")
					AADD(aHelpSpa,"Fecha de la factura")
					AADD(aHelpEng,"Invoice date")
					PutSX1Help("P"+"CPP_EMISSA", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPP_TXMOED",10)))
					aAdd(aSX3Cpos,{"CPP",;						// X3_ARQUIVO
								"07",;							// X3_ORDEM
								"CPP_TXMOED",;					// X3_CAMPO
								"N",;							// X3_TIPO
								11,;				   			// X3_TAMANHO
								4,;								// X3_DECIMAL
								"Tasa Moneda",;					// X3_TITULO
								"Tasa Moneda",;					// X3_TITSPA
								"Tasa Moneda",;					// X3_TITENG
								"Tipo de cambio de la mone",;	// X3_DESCRIC
								"Tipo de cambio de la mone",;	// X3_DESCSPA
								"Tipo de cambio de la mone",;	// X3_DESCENG
								"@E 999,999.9999",;				// X3_PICTURE
								"",;    						// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;					   		// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Tipo de cambio de la moneda")
					AADD(aHelpSpa,"Tipo de cambio de la moneda")
					AADD(aHelpEng,"Tipo de cambio de la moneda")
					PutSX1Help("P"+"CPP_TXMOED", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPP_DATDIG",10)))
					aAdd(aSX3Cpos,{"CPP",;						// X3_ARQUIVO
								"08",;							// X3_ORDEM
								"CPP_DATDIG",;					// X3_CAMPO
								"D",;							// X3_TIPO
								8,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Fecha Digit",;					// X3_TITULO
								"Fecha Digit",;					// X3_TITSPA
								"Fecha Digit",;					// X3_TITENG
								"Fecha de registro",;			// X3_DESCRIC
								"Fecha de registro",;			// X3_DESCSPA
								"Fecha de registro",;			// X3_DESCENG
								"",;							// X3_PICTURE
								"",;    			   			// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"V",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Data de registro")
					AADD(aHelpSpa,"Fecha de registro")
					AADD(aHelpEng,"Register date")
					PutSX1Help("P"+"CPP_DATDIG", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPP_CONPGO",10)))
					aAdd(aSX3Cpos,{"CPP",;						// X3_ARQUIVO
								"09",;							// X3_ORDEM
								"CPP_CONPGO",;					// X3_CAMPO
								"C",;							// X3_TIPO
								3,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Cond. Pago",;					// X3_TITULO
								"Cond. Pago",;					// X3_TITSPA
								"Cond. Pago",;					// X3_TITENG
								"Condicion de pago",;			// X3_DESCRIC
								"Condicion de pago",;			// X3_DESCSPA
								"Condicion de pago",;			// X3_DESCENG
								"",;							// X3_PICTURE
								"",;			    			// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"SE4",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 				   			// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código de condição de pagamento")
					AADD(aHelpSpa,"Codigo de condicion de pago")
					AADD(aHelpEng,"Payment term code")
					PutSX1Help("P"+"CPP_CONPGO", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPP_DESPES",10)))
					aAdd(aSX3Cpos,{"CPP",;						// X3_ARQUIVO
								"10",;							// X3_ORDEM
								"CPP_DESPES",;					// X3_CAMPO
								"N",;							// X3_TIPO
								15,;				   				// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Vlr. Gastos",;					// X3_TITULO
								"Vlr. Gastos",;					// X3_TITSPA
								"Vlr. Gastos",;					// X3_TITENG
								"Valor de los Gastos",;			// X3_DESCRIC
								"Valor de los Gastos",;			// X3_DESCSPA
								"Valor de los Gastos",;	   		// X3_DESCENG
								"@E 999,999,999,999.99",;		// X3_PICTURE
								'MT458VLR("NF_DESPESA",M->CPP_DESPES)',; 	// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Valor total das despesas do documento")
					AADD(aHelpSpa,"Valor total de los gastos del documento")
					AADD(aHelpEng,"Total value of document expenses")
					PutSX1Help("P"+"CPP_DESPES", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPP_FRETE",10)))
					aAdd(aSX3Cpos,{"CPP",;						// X3_ARQUIVO
								"11",;							// X3_ORDEM
								"CPP_FRETE",;					// X3_CAMPO
								"N",;							// X3_TIPO
								15,;				   			// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Vlr. Flete",;					// X3_TITULO
								"Vlr. Flete",;					// X3_TITSPA
								"Vlr. Flete",;					// X3_TITENG
								"Valor del flete",;				// X3_DESCRIC
								"Valor del flete",;				// X3_DESCSPA
								"Valor del flete",;				// X3_DESCENG
								"@E 999,999,999,999.99",;		// X3_PICTURE
								'MT458VLR("NF_FRETE",M->CPP_FRETE)',;    // X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;					   		// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Valor total do frete do documento")
					AADD(aHelpSpa,"Valor total del flete del documento")
					AADD(aHelpEng,"Total value of document freight")
					PutSX1Help("P"+"CPP_FRETE", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPP_SEGURO",10)))
					aAdd(aSX3Cpos,{"CPP",;						// X3_ARQUIVO
								"12",;							// X3_ORDEM
								"CPP_SEGURO",;					// X3_CAMPO
								"N",;							// X3_TIPO
								15,;				   			// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Vlr. Seguro",;					// X3_TITULO
								"Vlr. Seguro",;					// X3_TITSPA
								"Vlr. Seguro",;					// X3_TITENG
								"Valor del seguro",;			// X3_DESCRIC
								"Valor del seguro",;			// X3_DESCSPA
								"Valor del seguro",;			// X3_DESCENG
								"@E 999,999,999,999.99",;		// X3_PICTURE
								'MT458VLR("NF_SEGURO",M->CPP_SEGURO)',; // X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Valor total do seguro do documento")
					AADD(aHelpSpa,"Valor total del seguro del documento")
					AADD(aHelpEng,"Total value of document insurance")
					PutSX1Help("P"+"CPP_SEGURO", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPP_DESCON",10)))
					aAdd(aSX3Cpos,{"CPP",;						// X3_ARQUIVO
								"13",;							// X3_ORDEM
								"CPP_DESCON",;					// X3_CAMPO
								"N",;							// X3_TIPO
								14,;				   				// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Descuento",;					// X3_TITULO
								"Descuento",;					// X3_TITSPA
								"Descuento",;					// X3_TITENG
								"Valor del descuento",;			// X3_DESCRIC
								"Valor del descuento",;			// X3_DESCSPA
								"Valor del descuento",;			// X3_DESCENG
								"@E 99,999,999,999.99",;		// X3_PICTURE
								'MT458VLR("NF_DESCONTO",M->CPP_DESCON)',;// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 				   			// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Valor  do desconto (não inclui descontos")
					AADD(aHelpPor,"dos itens)                              ")
					AADD(aHelpSpa,"Valor del descuento (no incluye         ")
					AADD(aHelpSpa,"descuento de los items)                 ")
					AADD(aHelpEng,"Discount value (does not include        ")
					AADD(aHelpEng,"item discounts)                         ")
					PutSX1Help("P"+"CPP_DESCON", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPP_VALMER",10)))
					aAdd(aSX3Cpos,{"CPP",;						// X3_ARQUIVO
								"14",;							// X3_ORDEM
								"CPP_VALMER",;					// X3_CAMPO
								"N",;							// X3_TIPO
								14,;			   				// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Vl Mercancia",;				// X3_TITULO
								"Vl Mercancia",;				// X3_TITSPA
								"Vl Mercancia",;				// X3_TITENG
								"Valor de la mercancía",;		// X3_DESCRIC
								"Valor de la mercancía",;		// X3_DESCSPA
								"Valor de la mercancía",;		// X3_DESCENG
								"@E 99,999,999,999.99",;		// X3_PICTURE
								"",; 		    				// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"V",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}

					AADD(aHelpPor,"Valor da mercadoria já com desconto por  ")
					AADD(aHelpPor,"item                                     ")
					AADD(aHelpSpa,"Valor de la mercaderia ya con descuento  ")
					AADD(aHelpSpa,"por item                                 ")
					AADD(aHelpEng,"Goods value already with discount by item ")
					PutSX1Help("P"+"CPP_VALMER", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPP_VALBRU",10)))
					aAdd(aSX3Cpos,{"CPP",;						// X3_ARQUIVO
								"15",;							// X3_ORDEM
								"CPP_VALBRU",;					// X3_CAMPO
								"N",;							// X3_TIPO
								14,;				   			// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Vlr. Bruto",;					// X3_TITULO
								"Vlr. Bruto",;					// X3_TITSPA
								"Vlr. Bruto",;					// X3_TITENG
								"Valor bruto de la factura",;	// X3_DESCRIC
								"Valor bruto de la factura",;	// X3_DESCSPA
								"Valor bruto de la factura",;	// X3_DESCENG
								"@E 99,999,999,999.99",;		// X3_PICTURE
								"",;    						// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;					   		// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"V",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Valor bruto da nota fiscal")
					AADD(aHelpSpa,"Valor bruto de la factura")
					AADD(aHelpEng,"Invoice gross amount")
					PutSX1Help("P"+"CPP_VALBRU", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPP_STATUS",10)))
					aAdd(aSX3Cpos,{"CPP",;						// X3_ARQUIVO
								"16",;							// X3_ORDEM
								"CPP_STATUS",;					// X3_CAMPO
								"C",;							// X3_TIPO
								1,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Status",;						// X3_TITULO
								"Status",;						// X3_TITSPA
								"Status",;						// X3_TITENG
								"Status",;						// X3_DESCRIC
								"Status",;						// X3_DESCSPA
								"Status",;						// X3_DESCENG
								"@!",;							// X3_PICTURE
								"",;    			   			// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"‘’ – Não gerou Nota Fiscal,   1 – Nota   ")
					AADD(aHelpPor,"Fiscal gerada                            ")
					AADD(aHelpSpa,"‘’ – No genero Factura, 1 – Factura      ")
					AADD(aHelpSpa,"generada                                 ")
					AADD(aHelpEng,"´ – It did not print Invoice, 1 – Invoice")
					AADD(aHelpEng,"generated                                ")
					PutSX1Help("P"+"CPP_STATUS", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPP_MOEDA",10)))
					aAdd(aSX3Cpos,{"CPP",;						// X3_ARQUIVO
								"17",;							// X3_ORDEM
								"CPP_MOEDA",;					// X3_CAMPO
								"C",;							// X3_TIPO
								2,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Moneda",;						// X3_TITULO
								"Moneda",;						// X3_TITSPA
								"Moneda",;						// X3_TITENG
								"Moneda de la factura",;		// X3_DESCRIC
								"Moneda de la factura",;		// X3_DESCSPA
								"Moneda de la factura",;		// X3_DESCENG
								"@!",;							// X3_PICTURE
								"",;			    			// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"#MAT458MOED()",; 				// X3_CBOX
								"#MAT458MOED()",; 				// X3_CBOXSPA
								"#MAT458MOED()",; 	   			// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Moeda")
					AADD(aHelpSpa,"Moneda")
					AADD(aHelpEng,"Currency")
					PutSX1Help("P"+"CPP_MOEDA", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPP_UUID",10)))
					aAdd(aSX3Cpos,{"CPP",;						// X3_ARQUIVO
								"18",;							// X3_ORDEM
								"CPP_UUID",;					// X3_CAMPO
								"C",;							// X3_TIPO
								36,;				   			// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Folio fiscal",;				// X3_TITULO
								"Folio fiscal",;				// X3_TITSPA
								"Folio fiscal",;				// X3_TITENG
								"Folio fiscal",;				// X3_DESCRIC
								"Folio fiscal",;				// X3_DESCSPA
								"Folio fiscal",;				// X3_DESCENG
								"@!",;							// X3_PICTURE
								"",; 		    				// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"V",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Folha fiscal")
					AADD(aHelpSpa,"Folio fiscal")
					AADD(aHelpEng,"Tax payroll")
					PutSX1Help("P"+"CPP_UUID", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPP_TIPO",10)))
					aAdd(aSX3Cpos,{"CPP",;						// X3_ARQUIVO
								"19",;							// X3_ORDEM
								"CPP_TIPO",;					// X3_CAMPO
								"C",;							// X3_TIPO
								1,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Tipo Factura",;						// X3_TITULO
								"Tipo Factura",;						// X3_TITSPA
								"Tipo Factura",;						// X3_TITENG
								"Tipo Factura",;			// X3_DESCRIC
								"Tipo Factura",;			// X3_DESCSPA
								"Tipo Factura",;			// X3_DESCENG
								"@!",;							// X3_PICTURE
								"",;    						// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;					   		// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"V",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"1=Normal;2=Benef.;3=Gastos import.;4=Conoc. Flete",; // X3_CBOX
								"1=Normal;2=Benef.;3=Gastos import.;4=Conoc. Flete",; // X3_CBOXSPA
								"1=Normal;2=Benef.;3=Gastos import.;4=Conoc. Flete",; // X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Tipo Nota Fiscal")
					AADD(aHelpSpa,"Tipo Factura")
					AADD(aHelpEng,"Invoice Type")
					PutSX1Help("P"+"CPP_TIPO", aHelpPor,aHelpEng,aHelpSpa)
				Endif



				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPP_RUTDOC",10)))
					aAdd(aSX3Cpos,{"CPP",;						// X3_ARQUIVO
								"21",;							// X3_ORDEM
								"CPP_RUTDOC",;					// X3_CAMPO
								"M",;							// X3_TIPO
								10,;				   			// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Ruta Documen",;				// X3_TITULO
								"Ruta Documen",;				// X3_TITSPA
								"Ruta Documen",;				// X3_TITENG
								"Ruta documento",;				// X3_DESCRIC
								"Ruta documento",;				// X3_DESCSPA
								"Ruta documento",;				// X3_DESCENG
								"",;							// X3_PICTURE
								"",;			    			// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 				   			// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Rota onde estará guardado o XML da nota  ")
					AADD(aHelpPor,"fiscal.                                  ")
					AADD(aHelpSpa,"Ruta donde se guardara el XML de la factura.")
					AADD(aHelpEng,"Route where invoice XML is kept.")
					PutSX1Help("P"+"CPP_RUTDOC", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPP_FECTIM",10)))
					aAdd(aSX3Cpos,{"CPP",;						// X3_ARQUIVO
								"22",;							// X3_ORDEM
								"CPP_FECTIM",;					// X3_CAMPO
								"D",;							// X3_TIPO
								8,;				   			// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Fech. timbra",;				// X3_TITULO
								"Fech. timbra",;				// X3_TITSPA
								"Fech. timbra",;				// X3_TITENG
								"Fecha Timbrado",;				// X3_DESCRIC
								"Fecha Timbrado",;				// X3_DESCSPA
								"Fecha Timbrado",;				// X3_DESCENG
								"",;							// X3_PICTURE
								"",;			    			// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 				   			// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Fecha Timbrado")
					AADD(aHelpSpa,"Fecha Timbrado")
					AADD(aHelpEng,"Fecha Timbrado")
					PutSX1Help("P"+"CPP_FECTIM", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				//**********************************Tabla CPQ - PRE-FACTURA DETALLES
				SX2->(dbselectarea("SX2"))
				SX2->(DbSetOrder(1))
				If  !SX2->(dbseek("CPQ"))

					aadd(aSX2Cpos,{"CPQ",;								//"X2_CHAVE"
									"",;								//"X2_PATH"
									"CPQ",;         					//"X2_ARQUIVO"
									"PREFACTURA DETALLES",;				//"X2_NOME"
									"PRE-FACTURA DETALLES",;			//"X2_NOMESPA"
									"PREFACTURA DETALLES",;		   		//"X2_NOMEENG"
									"",;								//"X2_ROTINA"
									"E",;								//"X2_MODO"
									0,;									//"X2_DELET"
									"",;								//"X2_TTS"
									"",;								//"X2_UNICO"
									"S",;								//"X2_PYME"
									"E",;								//"X2_MODO"
									"E"})								//"X2_MODO"

					aAdd( aSiXCpos, { 'CPQ', ; //INDICE
						'1', ; 															//ORDEM
						'CPQ_FILIAL+CPQ_FORNEC+CPQ_LOJA+ CPQ_DOC+CPQ_SERIE+CPQ_ITEM+CPQ_COD'	, ; //CHAVE
						'FILIAL+PROVEEDOR+TIENDA+PRODUCTO+SERIE+ITEM+PRODUCTO', ; 				//DESCRICAO
						'FILIAL+PROVEEDOR+TIENDA+PRODUCTO+SERIE+ITEM+PRODUCTO', ; 				//DESCSPA
						'FILIAL+PROVEEDOR+TIENDA+PRODUCTO+SERIE+ITEM+PRODUCTO', ; 				//DESCENG
						'U', ; 															//PROPRI
						'', ; 															//F3
						'', ; 															//NICKNAME
						'N'} ) 															//SHOWPESQ

					aAdd( aSiXCpos, {'CPQ'	, ; 					//INDICE
						'2', ; 									//ORDEM
						'CPQ_FILIAL+CPQ_UUID+CPQ_ITEM', ; 			//CHAVE
						'FILIAL+FOLIO FISCAL+ITEM', ;				//DESCRICAO
						'FILIAL+FOLIO FISCAL+ITEM', ; 				//DESCSPA
						'FILIAL+FOLIO FISCAL+ITEM', ; 				//DESCENG
						'U', ; 									//PROPRI
						'', ; 									//F3
						'', ; 									//NICKNAME
						'N'} )									//SHOWPESQ
				Endif

				//Campos CPQ
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_FILIAL",10)))
					aAdd(aSX3Cpos,{"CPQ"      ,;				// X3_ARQUIVO
								"01",;							// X3_ORDEM
								"CPQ_FILIAL",;					// X3_CAMPO
								"C"     	,;					// X3_TIPO
								FWGETTAMFILIAL,;				// X3_TAMANHO
								0           ,;					// X3_DECIMAL
								"Filial",;						// X3_TITULO
								"Sucursal",;					// X3_TITSPA
								"Branch",;						// X3_TITENG
								"Filial do Sistema",;			// X3_DESCRIC
								"Sucursal",;					// X3_DESCSPA
								"Branch of the System",;		// X3_DESCENG
								"@!"        	,;				// X3_PICTURE
								"",; 							// X3_VALID
								"€€€€€€€€€€€€€€€"	,;			// X3_USADO
								""   	,;				        // X3_RELACAO
								"",;							// X3_F3
								1	,;							// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"U" ,;							// X3_PROPRI
								"N" ,;							// X3_BROWSE
								""	,;							// X3_VISUAL
								""	,;							// X3_CONTEXT
								"" 	,;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								""  ,;							// X3_PICTVAR
								""  ,;							// X3_WHEN
								""	,;							// X3_INIBRW
								"033"  ,;	  				    // X3_GRPSXG
								"1" ,;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código de identificação da filial do    ")
					AADD(aHelpPor,"sistema                                 ")
					AADD(aHelpSpa,"Codigo de identificacion de la sucursal ")
					AADD(aHelpSpa,"del sistema                             ")
					AADD(aHelpEng,"System branch identification code")
					PutSX1Help("P"+"CPQ_FILIAL", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_FORNEC",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"02",;							// X3_ORDEM
								"CPQ_FORNEC",;					// X3_CAMPO
								"C",;							// X3_TIPO
								6,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Proveedor",;					// X3_TITULO
								"Proveedor",;					// X3_TITSPA
								"Proveedor",;					// X3_TITENG
								"Código del Proveedor",;		// X3_DESCRIC
								"Código del Proveedor",;		// X3_DESCSPA
								"Código del Proveedor",;		// X3_DESCENG
								"@!",;							// X3_PICTURE
								"",; 		    				// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código do Fornecedor")
					AADD(aHelpSpa,"Codigo del Proveedor")
					AADD(aHelpEng,"Supplier Code")
					PutSX1Help("P"+"CPQ_FORNEC", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_LOJA",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"03",;							// X3_ORDEM
								"CPQ_LOJA",;					// X3_CAMPO
								"C",;							// X3_TIPO
								2,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Tienda",;						// X3_TITULO
								"Tienda",;						// X3_TITSPA
								"Tienda",;						// X3_TITENG
								"Código de tienda",;			// X3_DESCRIC
								"Código de tienda",;			// X3_DESCSPA
								"Código de tienda",;			// X3_DESCENG
								"@!",;							// X3_PICTURE
								"",;    						// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;					   		// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código da loja do fornecedor")
					AADD(aHelpSpa,"Codigo de la tienda del proveedor")
					AADD(aHelpEng,"Supplier store code.")
					PutSX1Help("P"+"CPQ_LOJA", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_DOC",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"04",;							// X3_ORDEM
								"CPQ_DOC",;				   		// X3_CAMPO
								"C",;							// X3_TIPO
								20,;				   			// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Documento",;					// X3_TITULO
								"Documento",;					// X3_TITSPA
								"Documento",;					// X3_TITENG
								"Num del Doc/Factura",;			// X3_DESCRIC
								"Num del Doc/Factura",;			// X3_DESCSPA
								"Num del Doc/Factura",;			// X3_DESCENG
								"@!",;							// X3_PICTURE
								"",;    			   			// X3_VALID
								"€€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"V",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Numero de documento")
					AADD(aHelpSpa,"Numero de documento")
					AADD(aHelpEng,"Numero de documento")
					PutSX1Help("P"+"CPQ_DOC", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_SERIE",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"05",;							// X3_ORDEM
								"CPQ_SERIE",;					// X3_CAMPO
								"C",;							// X3_TIPO
								3,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Serie",;						// X3_TITULO
								"Serie",;						// X3_TITSPA
								"Serie",;						// X3_TITENG
								"Serie de la factura",;			// X3_DESCRIC
								"Serie de la factura",;			// X3_DESCSPA
								"Serie de la factura",;			// X3_DESCENG
								"@!",;							// X3_PICTURE
								"",;			    			// X3_VALID
								"€€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 				   			// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Serie de la factura")
					AADD(aHelpSpa,"Serie de la factura")
					AADD(aHelpEng,"Serie de la factura")
					PutSX1Help("P"+"CPQ_SERIE", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_ITEM",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"06",;							// X3_ORDEM
								"CPQ_ITEM",;					// X3_CAMPO
								"C",;							// X3_TIPO
								4,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Item",;			   			// X3_TITULO
								"Item",;			   			// X3_TITSPA
								"Item",;			   			// X3_TITENG
								"Item",;	   	  				// X3_DESCRIC
								"Item",;	   	 				// X3_DESCSPA
								"Item",;	   	  				// X3_DESCENG
								"",;							// X3_PICTURE
								"",; 		    				// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"V",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Item del documento")
					AADD(aHelpSpa,"Item del documento")
					AADD(aHelpEng,"Item del documento")
					PutSX1Help("P"+"CPQ_ITEM", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_COD",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"07",;							// X3_ORDEM
								"CPQ_COD",;					// X3_CAMPO
								"C",;							// X3_TIPO
								15,;				   			// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Producto",;					// X3_TITULO
								"Producto",;					// X3_TITSPA
								"Producto",;					// X3_TITENG
								"Código del Producto",;	// X3_DESCRIC
								"Código del Producto",;	// X3_DESCSPA
								"Código del Producto",;	// X3_DESCENG
								"@!",;				// X3_PICTURE
								"",;    						// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"SB1",;					   		// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"S",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Codigo del producto")
					AADD(aHelpSpa,"Codigo del producto")
					AADD(aHelpEng,"Codigo del producto")
					PutSX1Help("P"+"CPQ_COD", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_UM",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"08",;							// X3_ORDEM
								"CPQ_UM",;					// X3_CAMPO
								"C",;							// X3_TIPO
								3,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Unidad",;					// X3_TITULO
								"Unidad",;					// X3_TITSPA
								"Unidad",;					// X3_TITENG
								"Unidad de medida",;			// X3_DESCRIC
								"Unidad de medida",;			// X3_DESCSPA
								"Unidad de medida",;			// X3_DESCENG
								"@!",;							// X3_PICTURE
								"",;    			   			// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"V",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Unidad de medida")
					AADD(aHelpSpa,"Unidad de medida")
					AADD(aHelpEng,"Unidad de medida")
					PutSX1Help("P"+"CPQ_UM", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_QUANT",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"09",;							// X3_ORDEM
								"CPQ_QUANT",;					// X3_CAMPO
								"N",;							// X3_TIPO
								11,;				   			// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Cantidad",;					// X3_TITULO
								"Cantidad",;					// X3_TITSPA
								"Cantidad",;					// X3_TITENG
								"Cantidad del producto",;		// X3_DESCRIC
								"Cantidad del producto",;		// X3_DESCSPA
								"Cantidad del producto",;		// X3_DESCENG
								"@E 99,999,999.99",;			// X3_PICTURE
								'Positivo().And. MAT458Quant(M->CPQ_QUANT) .AND. MaFisRef("IT_QUANT","MT100",M->CPQ_QUANT)',;// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"S",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 				   			// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Cantidad del Producto")
					AADD(aHelpSpa,"Cantidad del Producto")
					AADD(aHelpEng,"Cantidad del Producto")
					PutSX1Help("P"+"CPQ_QUANT", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_VUNIT",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"10",;							// X3_ORDEM
								"CPQ_VUNIT",;					// X3_CAMPO
								"N",;							// X3_TIPO
								14,;				   			// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Valor unit.",;					// X3_TITULO
								"Valor unit.",;					// X3_TITSPA
								"Valor unit.",;					// X3_TITENG
								"Valor unitario",;				// X3_DESCRIC
								"Valor unitario",;				// X3_DESCSPA
								"Valor unitario",;	   			// X3_DESCENG
								"@E 99,999,999,999.99",;		// X3_PICTURE
								'Positivo() .and. MAT458PRC(M->CPQ_VUNIT) .AND. MaFisRef("IT_PRCUNI","MT100",M->CPQ_VUNIT)',; 	// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"S",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Precio unitario")
					AADD(aHelpSpa,"Precio unitario")
					AADD(aHelpEng,"Precio unitario")
					PutSX1Help("P"+"CPQ_VUNIT", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_TOTAL",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"11",;							// X3_ORDEM
								"CPQ_TOTAL",;					// X3_CAMPO
								"N",;							// X3_TIPO
								14,;				   			// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Val. Total",;					// X3_TITULO
								"Val. Total",;					// X3_TITSPA
								"Val. Total",;					// X3_TITENG
								"Valor total",;			   		// X3_DESCRIC
								"Valor total",;			   		// X3_DESCSPA
								"Valor total",;			  		// X3_DESCENG
								"@E 99,999,999,999.99",;		// X3_PICTURE
								'MaFisRef("IT_VALMERC","MT100",M->CPQ_TOTAL)',;    // X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;					   		// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Valor Total")
					AADD(aHelpSpa,"Valor Total")
					AADD(aHelpEng,"Valor Total")
					PutSX1Help("P"+"CPQ_TOTAL", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_SEGUM",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"12",;							// X3_ORDEM
								"CPQ_SEGUM",;					// X3_CAMPO
								"C",;							// X3_TIPO
								3,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Segunda UM",;					// X3_TITULO
								"Segunda UM",;					// X3_TITSPA
								"Segunda UM",;					// X3_TITENG
								"Segunda Unidad de Medida",;	// X3_DESCRIC
								"Segunda Unidad de Medida",;	// X3_DESCSPA
								"Segunda Unidad de Medida",;	// X3_DESCENG
								"@!",;							// X3_PICTURE
								"",; 							// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"V",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Segunda Unidad de medida")
					AADD(aHelpSpa,"Segunda Unidad de medida")
					AADD(aHelpEng,"Segunda Unidad de medida")
					PutSX1Help("P"+"CPQ_SEGUM", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_QTSEGU",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"13",;							// X3_ORDEM
								"CPQ_QTSEGU",;					// X3_CAMPO
								"N",;							// X3_TIPO
								11,;				   			// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Ctd 2da UM",;					// X3_TITULO
								"Ctd 2da UM",;					// X3_TITSPA
								"Ctd 2da UM",;					// X3_TITENG
								"Cantidad 2da.Unidad Medid",;	// X3_DESCRIC
								"Cantidad 2da.Unidad Medid",;	// X3_DESCSPA
								"Cantidad 2da.Unidad Medid",;	// X3_DESCENG
								"@E 99,999,999.99",;			// X3_PICTURE
								'MAT458SegUm()',;				// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"V",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 				   			// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Cantidad 2da Unidad Medida")
					AADD(aHelpSpa,"Cantidad 2da Unidad Medida")
					AADD(aHelpEng,"Cantidad 2da Unidad Medida")
					PutSX1Help("P"+"CPQ_QTSEGU", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_LOCAL",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"14",;							// X3_ORDEM
								"CPQ_LOCAL",;					// X3_CAMPO
								"C",;							// X3_TIPO
								2,;			   			   		// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Almacén",;						// X3_TITULO
								"Almacén",;			   			// X3_TITSPA
								"Almacén",;			   			// X3_TITENG
								"Código del Almacén",;			// X3_DESCRIC
								"Código del Almacén",;	   		// X3_DESCSPA
								"Código del Almacén",;			// X3_DESCENG
								"@!",;		// X3_PICTURE
								'ExistCpo("NNR") .And. A100Local()',; 		    				// X3_VALID
								Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
								Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
								Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
								"",;		    				// X3_RELACAO
								"NNR",;							// X3_F3
								0,;								// X3_NIVEL
								Chr(254) + Chr(192),;		// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								'€',;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Codigo del almacen")
					AADD(aHelpSpa,"Codigo del almacen")
					AADD(aHelpEng,"Codigo del almacen")
					PutSX1Help("P"+"CPQ_LOCAL", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_TES",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"15",;							// X3_ORDEM
								"CPQ_TES",;						// X3_CAMPO
								"C",;							// X3_TIPO
								3,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Tipo entrada",;				// X3_TITULO
								"Tipo entrada",;				// X3_TITSPA
								"Tipo entrada",;				// X3_TITENG
								"Tipo entrada",;				// X3_DESCRIC
								"Tipo entrada",;				// X3_DESCSPA
								"Tipo entrada",;				// X3_DESCENG
								"@9",;							// X3_PICTURE
								'Existcpo("SF4").And.MaAvalTes("E",M->CPQ_TES).And.MaFisRef("IT_TES","MT100",M->CPQ_TES)',; // X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"SF4",;					   		// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Codigo de TES del documento")
					AADD(aHelpSpa,"Codigo de TES del documento")
					AADD(aHelpEng,"Codigo de TES del documento")
					PutSX1Help("P"+"CPQ_TES", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_CC",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"16",;							// X3_ORDEM
								"CPQ_CC",;				   		// X3_CAMPO
								"C",;							// X3_TIPO
								9,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Ctro. Costo",;					// X3_TITULO
								"Ctro. Costo",;					// X3_TITSPA
								"Ctro. Costo",;					// X3_TITENG
								"Centro de costo",;				// X3_DESCRIC
								"Centro de costo",;				// X3_DESCSPA
								"Centro de costo",;				// X3_DESCENG
								"@!",;							// X3_PICTURE
								'Vazio() .Or. Ctb105CC()',;    			   			// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"CTT",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Codigo del centro de costo")
					AADD(aHelpSpa,"Codigo del centro de costo")
					AADD(aHelpEng,"Codigo del centro de costo")
					PutSX1Help("P"+"CPQ_CC", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_VALDES",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"17",;							// X3_ORDEM
								"CPQ_VALDES",;					// X3_CAMPO
								"N",;							// X3_TIPO
								12,;				   				// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Vl Descuento",;				// X3_TITULO
								"Vl Descuento",;				// X3_TITSPA
								"Vl Descuento",;				// X3_TITENG
								"Valor Descuento en item",;		// X3_DESCRIC
								"Valor Descuento en item",;		// X3_DESCSPA
								"Valor Descuento en item",;		// X3_DESCENG
								"@E 999,999,999.99",;			// X3_PICTURE
								'Positivo().And. MA458VDESC() .AND. MaFisRef("IT_DESCONTO","MT100",M->CPQ_VALDES)',;// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"S",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 			   				// X3_CBOXSPA
								"",; 	   		   				// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Valor de descuento en el item")
					AADD(aHelpSpa,"Valor de descuento en el item")
					AADD(aHelpEng,"Valor de descuento en el item")
					PutSX1Help("P"+"CPQ_VALDES", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_DESC",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"18",;							// X3_ORDEM
								"CPQ_DESC",;					// X3_CAMPO
								"N",;							// X3_TIPO
								5,;				   		   		// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Desc.Item",;			   		// X3_TITULO
								"Desc.Item",;					// X3_TITSPA
								"Desc.Item",;					// X3_TITENG
								"Descuento en el Item",;		// X3_DESCRIC
								"Descuento en el Item",;		// X3_DESCSPA
								"Descuento en el Item",;		// X3_DESCENG
								"@E 99.99",;				    // X3_PICTURE
								"MA458ENC()",; 		    	// X3_VALID
								"€€€€€€€€€€€€€€",;			// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"S",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Descuento en el Item")
					AADD(aHelpSpa,"Descuento en el Item")
					AADD(aHelpEng,"Descuento en el Item")
					PutSX1Help("P"+"CPQ_DESC", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_CLVL",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"19",;							// X3_ORDEM
								"CPQ_CLVL",;					// X3_CAMPO
								"C",;							// X3_TIPO
								9,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Clase Valor",;					// X3_TITULO
								"Clase Valor",;					// X3_TITSPA
								"Clase Valor",;					// X3_TITENG
								"Clase valor contable",;		// X3_DESCRIC
								"Clase valor contable",;		// X3_DESCSPA
								"Clase valor contable",;		// X3_DESCENG
								"@!",;							// X3_PICTURE
								'Vazio() .Or. Ctb105CLVL()'	,; 	// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"CTH",;					   		// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Clase valor contable")
					AADD(aHelpSpa,"Clase valor contable")
					AADD(aHelpEng,"Clase valor contable")
					PutSX1Help("P"+"CPQ_CLVL", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_CONTA",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"20",;							// X3_ORDEM
								"CPQ_CONTA",;					// X3_CAMPO
								"C",;							// X3_TIPO
								21,;				   			// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Cta.Contable",;				// X3_TITULO
								"Cta.Contable",;				// X3_TITSPA
								"Cta.Contable",;				// X3_TITENG
								"Código cuenta contable",;		// X3_DESCRIC
								"Código cuenta contable",;		// X3_DESCSPA
								"Código cuenta contable",;		// X3_DESCENG
								"@!",;							// X3_PICTURE
								'Vazio() .Or. Ctb105Cta()',;   	// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"CT1",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Codigo de la cuenta contable")
					AADD(aHelpSpa,"Codigo de la cuenta contable")
					AADD(aHelpEng,"Codigo de la cuenta contable")
					PutSX1Help("P"+"CPQ_CONTA", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_ITEMCTC",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"21",;							// X3_ORDEM
								"CPQ_ITEMCT",;					// X3_CAMPO
								"C",;							// X3_TIPO
								9,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Item Cuenta",;				  	// X3_TITULO
								"Item Cuenta",;				  	// X3_TITSPA
								"Item Cuenta",;					// X3_TITENG
								"Item de cuenta contable",;		// X3_DESCRIC
								"Item de cuenta contable",;		// X3_DESCSPA
								"Item de cuenta contable",;		// X3_DESCENG
								"@!",;							// X3_PICTURE
								'Vazio() .Or. Ctb105Item()'	,;	// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"CTD",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 				   			// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Item de la cuenta contable")
					AADD(aHelpSpa,"Item de la cuenta contable")
					AADD(aHelpEng,"Item de la cuenta contable")
					PutSX1Help("P"+"CPQ_ITEMCT", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_PEDIDO",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"22",;							// X3_ORDEM
								"CPQ_PEDIDO",;					// X3_CAMPO
								"C",;							// X3_TIPO
								6,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Num Pedido",;			  		// X3_TITULO
								"Num Pedido",;					// X3_TITSPA
								"Num Pedido",;					// X3_TITENG
								"Pedido de compra",;			// X3_DESCRIC
								"Pedido de compra",;			// X3_DESCSPA
								"Pedido de compra",;			// X3_DESCENG
								"@!",;							// X3_PICTURE
								"",;			    			// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"V",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 				   			// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Numero del pedido de compra")
					AADD(aHelpSpa,"Numero del pedido de compra")
					AADD(aHelpEng,"Numero del pedido de compra")
					PutSX1Help("P"+"CPQ_PEDIDO", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_ITEMPC",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"23",;							// X3_ORDEM
								"CPQ_ITEMPC",;					// X3_CAMPO
								"C",;							// X3_TIPO
								4,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Item Pedido",;			  		// X3_TITULO
								"Item Pedido",;					// X3_TITSPA
								"Item Pedido",;					// X3_TITENG
								"Item del Pedido de compra",;	// X3_DESCRIC
								"Item del Pedido de compra",;	// X3_DESCSPA
								"Item del Pedido de compra",;	// X3_DESCENG
								"@!",;							// X3_PICTURE
								"",;			    			// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"V",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 				   			// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Numero del item en el pedido de compra")
					AADD(aHelpSpa,"Numero del item en el pedido de compra")
					AADD(aHelpEng,"Numero del item en el pedido de compra")
					PutSX1Help("P"+"CPQ_ITEMPC", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_UUID",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"24",;							// X3_ORDEM
								"CPQ_UUID",;				   	// X3_CAMPO
								"C",;							// X3_TIPO
								36,;				   			// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Folio fiscal",;					// X3_TITULO
								"Folio fiscal",;					// X3_TITSPA
								"Folio fiscal",;					// X3_TITENG
								"Folio fiscal",;			// X3_DESCRIC
								"Folio fiscal",;			// X3_DESCSPA
								"Folio fiscal",;			// X3_DESCENG
								"@!",;							// X3_PICTURE
								"",;    			   			// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Folio Fiscal")
					AADD(aHelpSpa,"Folio Fiscal")
					AADD(aHelpEng,"Folio Fiscal")
					PutSX1Help("P"+"CPQ_UUID", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_BASIM1",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"25",;							// X3_ORDEM
								"CPQ_BASIM1",;					// X3_CAMPO
								"N",;							// X3_TIPO
								14,;				   			// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Base Imp1",;					// X3_TITULO
								"Base Imp1",;					// X3_TITSPA
								"Base Imp1",;					// X3_TITENG
								"Base calculo Impuesto 1",;		// X3_DESCRIC
								"Base calculo Impuesto 1",;		// X3_DESCSPA
								"Base calculo Impuesto 1",;		// X3_DESCENG
								"@E 99,999,999,999.99",;		// X3_PICTURE
								'MaFisRef("IT_BASEIV1","MT100",M->CPQ_BASIM1)',;			    			// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 				   			// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Base calculo impuesto 1")
					AADD(aHelpSpa,"Base calculo impuesto 1")
					AADD(aHelpEng,"Base calculo impuesto 1")
					PutSX1Help("P"+"CPQ_BASIM1", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_VALIM1",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"26",;							// X3_ORDEM
								"CPQ_VALIM1",;					// X3_CAMPO
								"N",;							// X3_TIPO
								14,;			   				// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Valor Imp1",;			   		// X3_TITULO
								"Valor Imp1",;			   		// X3_TITSPA
								"Valor Imp1",;			   		// X3_TITENG
								"Valor Impuesto 1",;	   		// X3_DESCRIC
								"Valor Impuesto 1",;	   		// X3_DESCSPA
								"Valor Impuesto 1",;	   		// X3_DESCENG
								'@E 99,999,999,999.99',;		// X3_PICTURE
								'MaFisRef("IT_VALIV1","MT100",M->CPQ_VALIM1)',; 		    				// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Valor del impuesto 1")
					AADD(aHelpSpa,"Valor del impuesto 1")
					AADD(aHelpEng,"Valor del impuesto 1")
					PutSX1Help("P"+"CPQ_VALIM1", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_ALQIM1",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"27",;							// X3_ORDEM
								"CPQ_ALQIM1",;					// X3_CAMPO
								"N",;							// X3_TIPO
								6,;				   				// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Alic. Imp1",;					// X3_TITULO
								"Alic. Imp1",;					// X3_TITSPA
								"Alic. Imp1",;					// X3_TITENG
								"Alicuota del Impuesto 1",;		// X3_DESCRIC
								"Alicuota del Impuesto 1",;		// X3_DESCSPA
								"Alicuota del Impuesto 1",;		// X3_DESCENG
								"@E 999.99",;					// X3_PICTURE
								'MaFisRef("IT_ALIQIV1","MT100",M->CPQ_ALQIM1)',;// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;					   		// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Alicuota del impuesto 1")
					AADD(aHelpSpa,"Alicuota del impuesto 1")
					AADD(aHelpEng,"Alicuota del impuesto 1")
					PutSX1Help("P"+"CPQ_ALQIM1", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_BASIM2",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"28",;							// X3_ORDEM
								"CPQ_BASIM2",;					// X3_CAMPO
								"N",;							// X3_TIPO
								14,;				   			// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Base Imp 2",;					// X3_TITULO
								"Base Imp 2",;					// X3_TITSPA
								"Base Imp 2",;					// X3_TITENG
								"Base Impuesto 2",;				// X3_DESCRIC
								"Base Impuesto 2",;				// X3_DESCSPA
								"Base Impuesto 2",;				// X3_DESCENG
								"@E 99,999,999,999.99",;		// X3_PICTURE
								'MaFisRef("IT_BASEIV2","MT100",M->CPQ_BASIM2)',; // X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Base calculo impuesto 2")
					AADD(aHelpSpa,"Base calculo impuesto 2")
					AADD(aHelpEng,"Base calculo impuesto 2")
					PutSX1Help("P"+"CPQ_BASIM2", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_VALIM2",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"29",;							// X3_ORDEM
								"CPQ_VALIM2",;					// X3_CAMPO
								"N",;							// X3_TIPO
								14,;				   			// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Valor Imp 2",;					// X3_TITULO
								"Valor Imp 2",;					// X3_TITSPA
								"Valor Imp 2",;					// X3_TITENG
								"Valor Impuesto 2",;		// X3_DESCRIC
								"Valor Impuesto 2",;		// X3_DESCSPA
								"Valor Impuesto 2",;		// X3_DESCENG
								"@E 99,999,999,999.99",;			// X3_PICTURE
								'MaFisRef("IT_VALIV2","MT100",M->CPQ_VALIM2)',;// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 				   			// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Valor del impuesto 2")
					AADD(aHelpSpa,"Valor del impuesto 2")
					AADD(aHelpEng,"Valor del impuesto 2")
					PutSX1Help("P"+"CPQ_VALIM2", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_ALQIM2",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"30",;							// X3_ORDEM
								"CPQ_ALQIM2",;					// X3_CAMPO
								"N",;							// X3_TIPO
								6,;				   				// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Alic. Imp 2",;					// X3_TITULO
								"Alic. Imp 2",;					// X3_TITSPA
								"Alic. Imp 2",;					// X3_TITENG
								"Alícuota del Impuesto 2",;		// X3_DESCRIC
								"Alícuota del Impuesto 2",;		// X3_DESCSPA
								"Alícuota del Impuesto 2",;	   	// X3_DESCENG
								"@E 999.99",;					// X3_PICTURE
								'MaFisRef("IT_ALIQIV2","MT100",M->CPQ_ALQIM2)',;// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Alicuota del impuesto 2")
					AADD(aHelpSpa,"Alicuota del impuesto 2")
					AADD(aHelpEng,"Alicuota del impuesto 2")
					PutSX1Help("P"+"CPQ_ALQIM2", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_BASIM3",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"31",;							// X3_ORDEM
								"CPQ_BASIM3",;					// X3_CAMPO
								"N",;							// X3_TIPO
								14,;				   			// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Base Imp 3",;					// X3_TITULO
								"Base Imp 3",;					// X3_TITSPA
								"Base Imp 3",;					// X3_TITENG
								"Base Impuesto 3",;			   	// X3_DESCRIC
								"Base Impuesto 3",;			   	// X3_DESCSPA
								"Base Impuesto 3",;			  	// X3_DESCENG
								"@E 99,999,999,999.99",;		// X3_PICTURE
								'MaFisRef("IT_BASEIV3","MT100",M->CPQ_BASIM3)',;    // X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;					   		// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Base calculo impuesto 3")
					AADD(aHelpSpa,"Base calculo impuesto 3")
					AADD(aHelpEng,"Base calculo impuesto 3")
					PutSX1Help("P"+"CPQ_BASIM3", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_VALIM3",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"32",;							// X3_ORDEM
								"CPQ_VALIM3",;					// X3_CAMPO
								"N",;							// X3_TIPO
								14,;				   			// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Valor Imp 3",;					// X3_TITULO
								"Valor Imp 3",;					// X3_TITSPA
								"Valor Imp 3",;					// X3_TITENG
								"Valor Impuesto 3",;			// X3_DESCRIC
								"Valor Impuesto 3",;			// X3_DESCSPA
								"Valor Impuesto 3",;			// X3_DESCENG
								"@E 99,999,999,999.99",;		// X3_PICTURE
								'MaFisRef("IT_VALIV3","MT100",M->CPQ_VALIM3)',; // X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Valor del impuesto 3")
					AADD(aHelpSpa,"Valor del impuesto 3")
					AADD(aHelpEng,"Valor del impuesto 3")
					PutSX1Help("P"+"CPQ_VALIM3", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_ALQIM3",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"33",;							// X3_ORDEM
								"CPQ_ALQIM3",;					// X3_CAMPO
								"N",;							// X3_TIPO
								6,;				   		   		// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Alic. Imp 3",;					// X3_TITULO
								"Alic. Imp 3",;					// X3_TITSPA
								"Alic. Imp 3",;					// X3_TITENG
								"Alícuota del Impuesto 3",;		// X3_DESCRIC
								"Alícuota del Impuesto 3",;		// X3_DESCSPA
								"Alícuota del Impuesto 3",;		// X3_DESCENG
								"@E 999.99",;					// X3_PICTURE
								'MaFisRef("IT_ALIQIV3","MT100",M->CPQ_ALQIM3)',;// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 				   			// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Alicuota del impuesto 3")
					AADD(aHelpSpa,"Alicuota del impuesto 3")
					AADD(aHelpEng,"Alicuota del impuesto 3")
					PutSX1Help("P"+"CPQ_ALQIM3", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_BASIM4",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"34",;							// X3_ORDEM
								"CPQ_BASIM4",;					// X3_CAMPO
								"N",;							// X3_TIPO
								14,;			   			   		// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Base Imp 4",;						// X3_TITULO
								"Base Imp 4",;			   			// X3_TITSPA
								"Base Imp 4",;			   			// X3_TITENG
								"Base Impuesto 4",;			// X3_DESCRIC
								"Base Impuesto 4",;	   		// X3_DESCSPA
								"Base Impuesto 4",;			// X3_DESCENG
								"@E 99,999,999,999.99",;		// X3_PICTURE
								'MaFisRef("IT_BASEIV4","MT100",M->CPQ_BASIM4)',; 		    				// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Base calculo impuesto 4")
					AADD(aHelpSpa,"Base calculo impuesto 4")
					AADD(aHelpEng,"Base calculo impuesto 4")
					PutSX1Help("P"+"CPQ_BASIM4", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_VALIM4",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"35",;							// X3_ORDEM
								"CPQ_VALIM4",;					// X3_CAMPO
								"N",;							// X3_TIPO
								14,;				   			// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Valor Imp 4",;					// X3_TITULO
								"Valor Imp 4",;					// X3_TITSPA
								"Valor Imp 4",;					// X3_TITENG
								"Valor Impuesto 4",;			// X3_DESCRIC
								"Valor Impuesto 4",;			// X3_DESCSPA
								"Valor Impuesto 4",;			// X3_DESCENG
								"@E 99,999,999,999.99",;		// X3_PICTURE
								'MaFisRef("IT_VALIV4","MT100",M->CPQ_VALIM4)',; // X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;					   		// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Valor del impuesto 4")
					AADD(aHelpSpa,"Valor del impuesto 4")
					AADD(aHelpEng,"Valor del impuesto 4")
					PutSX1Help("P"+"CPQ_VALIM4", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_ALQIM4",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"36",;							// X3_ORDEM
								"CPQ_ALQIM4",;				   	// X3_CAMPO
								"N",;							// X3_TIPO
								6,;				   				// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Alic. Imp 4",;					// X3_TITULO
								"Alic. Imp 4",;					// X3_TITSPA
								"Alic. Imp 4",;					// X3_TITENG
								"Alícuota del Impuesto 4",;		// X3_DESCRIC
								"Alícuota del Impuesto 4",;		// X3_DESCSPA
								"Alícuota del Impuesto 4",;		// X3_DESCENG
								"@E 999.99",;					// X3_PICTURE
								'MaFisRef("IT_ALIQIV4","MT100",M->CPQ_ALQIM4)',; // X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Alicuota del impuesto 4")
					AADD(aHelpSpa,"Alicuota del impuesto 4")
					AADD(aHelpEng,"Alicuota del impuesto 4")
					PutSX1Help("P"+"CPQ_ALQIM4", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_BASIM5",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"37",;							// X3_ORDEM
								"CPQ_BASIM5",;					// X3_CAMPO
								"N",;							// X3_TIPO
								14,;				   			// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Base Imp 5",;					// X3_TITULO
								"Base Imp 5",;					// X3_TITSPA
								"Base Imp 5",;					// X3_TITENG
								"Base Impuesto 5",;				// X3_DESCRIC
								"Base Impuesto 5",;				// X3_DESCSPA
								"Base Impuesto 5",;				// X3_DESCENG
								"@E 99,999,999,999.99",;		// X3_PICTURE
								'MaFisRef("IT_BASEIV5","MT100",M->CPQ_BASIM5)',;// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"S",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 			   				// X3_CBOXSPA
								"",; 	   		   				// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Base calculo impuesto 5")
					AADD(aHelpSpa,"Base calculo impuesto 5")
					AADD(aHelpEng,"Base calculo impuesto 5")
					PutSX1Help("P"+"CPQ_BASIM5", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_VALIM5",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"38",;							// X3_ORDEM
								"CPQ_VALIM5",;					// X3_CAMPO
								"N",;							// X3_TIPO
								14,;				   		   	// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Valor Imp 5",;			   		// X3_TITULO
								"Valor Imp 5",;					// X3_TITSPA
								"Valor Imp 5",;					// X3_TITENG
								"Valor Impuesto 5",;			// X3_DESCRIC
								"Valor Impuesto 5",;			// X3_DESCSPA
								"Valor Impuesto 5",;			// X3_DESCENG
								"@E 99,999,999,999.99",;		// X3_PICTURE
								'MaFisRef("IT_VALIV5","MT100",M->CPQ_VALIM5)',;// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Valor del impuesto 5")
					AADD(aHelpSpa,"Valor del impuesto 5")
					AADD(aHelpEng,"Valor del impuesto 5")
					PutSX1Help("P"+"CPQ_VALIM5", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_ALQIM5",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"39",;							// X3_ORDEM
								"CPQ_ALQIM5",;					// X3_CAMPO
								"N",;							// X3_TIPO
								6,;				   				// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Alic. Imp 5",;					// X3_TITULO
								"Alic. Imp 5",;					// X3_TITSPA
								"Alic. Imp 5",;					// X3_TITENG
								"Alícuota del Impuesto 5",;		// X3_DESCRIC
								"Alícuota del Impuesto 5",;		// X3_DESCSPA
								"Alícuota del Impuesto 5",;		// X3_DESCENG
								"@E 999.99",;					// X3_PICTURE
								'MaFisRef("IT_ALIQIV5","MT100",M->CPQ_ALQIM5)',; // X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;					   		// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Alicuota del impuesto 5")
					AADD(aHelpSpa,"Alicuota del impuesto 5")
					AADD(aHelpEng,"Alicuota del impuesto 5")
					PutSX1Help("P"+"CPQ_ALQIM5", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_BASIM6",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"40",;							// X3_ORDEM
								"CPQ_BASIM6",;					// X3_CAMPO
								"N",;							// X3_TIPO
								14,;				   			// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Base Imp 6",;					// X3_TITULO
								"Base Imp 6",;					// X3_TITSPA
								"Base Imp 6",;					// X3_TITENG
								"Base Impuesto 6",;				// X3_DESCRIC
								"Base Impuesto 6",;				// X3_DESCSPA
								"Base Impuesto 6",;				// X3_DESCENG
								"@E 99,999,999,999.99",;		// X3_PICTURE
								'MaFisRef("IT_BASEIV6","MT100",M->CPQ_BASIM6)',;// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Base calculo impuesto 6")
					AADD(aHelpSpa,"Base calculo impuesto 6")
					AADD(aHelpEng,"Base calculo impuesto 6")
					PutSX1Help("P"+"CPQ_BASIM6", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_VALIM6",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"41",;							// X3_ORDEM
								"CPQ_VALIM6",;					// X3_CAMPO
								"N",;							// X3_TIPO
								14,;				   			// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Valor Imp 6",;				  	// X3_TITULO
								"Valor Imp 6",;				  	// X3_TITSPA
								"Valor Imp 6",;					// X3_TITENG
								"Valor Impuesto 6",;	   		// X3_DESCRIC
								"Valor Impuesto 6",;	   		// X3_DESCSPA
								"Valor Impuesto 6",;	   		// X3_DESCENG
								"@E 99,999,999,999.99",;		// X3_PICTURE
								'MaFisRef("IT_VALIV6","MT100",M->CPQ_VALIM6)',;	// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 				   			// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Valor del impuesto 6")
					AADD(aHelpSpa,"Valor del impuesto 6")
					AADD(aHelpEng,"Valor del impuesto 6")
					PutSX1Help("P"+"CPQ_VALIM6", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_ALQIM6",10)))
					aAdd(aSX3Cpos,{"CPQ",;						// X3_ARQUIVO
								"42",;							// X3_ORDEM
								"CPQ_ALQIM6",;					// X3_CAMPO
								"N",;							// X3_TIPO
								6,;				   				// X3_TAMANHO
								2,;								// X3_DECIMAL
								"Alic. Imp 6",;			  		// X3_TITULO
								"Alic. Imp 6",;					// X3_TITSPA
								"Alic. Imp 6",;					// X3_TITENG
								"Alícuota del Impuesto 6",;		// X3_DESCRIC
								"Alícuota del Impuesto 6",;		// X3_DESCSPA
								"Alícuota del Impuesto 6",;		// X3_DESCENG
								"@E 999.99",;					// X3_PICTURE
								'MaFisRef("IT_ALIQIV6","MT100",M->CPQ_ALQIM6)',;// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"",;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 				   			// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Alicuota del impuesto 6")
					AADD(aHelpSpa,"Alicuota del impuesto 6")
					AADD(aHelpEng,"Alicuota del impuesto 6")
					PutSX1Help("P"+"CPQ_ALQIM6", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_DESPES",10)))
					aAdd( aSX3Cpos, {'CPQ', ; //X3_ARQUIVO
							'42', ; //X3_ORDEM
							'CPQ_DESPES', ; //X3_CAMPO
							'N', ; //X3_TIPO
							14, ; //X3_TAMANHO
							2, ; //X3_DECIMAL
							'Vlr. Despesa', ; //X3_TITULO
							'Valor Gastos', ; //X3_TITSPA
							'Expenses Vl.', ; //X3_TITENG
							'Valor das Despesas', ; //X3_DESCRIC
							'Valor de los gastos', ; //X3_DESCSPA
							'Expenses Value', ; //X3_DESCENG
							'@E 99,999,999,999.99', ; //X3_PICTURE
							'MA458ENC().AND. MaFisRef("IT_DESPESA","MT100",M->CPQ_DESPES)', ; //X3_VALID
							Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
							Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
							Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
							'', ; //X3_RELACAO
							'', ; //X3_F3
							0 , ; //X3_NIVEL
							Chr(254) + Chr(192), ; //X3_RESERV
							'', ; //X3_CHECK
							'', ; //X3_TRIGGER
							'U', ; //X3_PROPRI
							'N', ; //X3_BROWSE
							'A', ; //X3_VISUAL
							'R', ; //X3_CONTEXT
							'', ; //X3_OBRIGAT
							'', ; //X3_VLDUSER
							'', ; //X3_CBOX
							'', ; //X3_CBOXSPA
							'', ; //X3_CBOXENG
							'', ; //X3_PICTVAR
							'', ; //X3_WHEN
							'', ; //X3_INIBRW
							'', ; //X3_GRPSXG
							'', ; //X3_FOLDER
							'' } ) //X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Valor das despesas acessorias ")
					AADD(aHelpSpa ,"Valor de los Gastos          ")
					AADD(aHelpEng,"Accessory expenses value      ")
					PutSX1Help("P"+"CPQ_DESPES", aHelpPor,aHelpEng,aHelpSpa)
				Endif


				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_SEGUR",10)))
					aAdd( aSX3Cpos, { ;
							'CPQ', ; //X3_ARQUIVO
							'43', ; //X3_ORDEM
							'CPQ_SEGUR', ; //X3_CAMPO
							'N', ; //X3_TIPO
							14, ; //X3_TAMANHO
							2, ; //X3_DECIMAL
							'Vlr. Seguro', ; //X3_TITULO
							'Valor Seguro', ; //X3_TITSPA
							'insur. Value', ; //X3_TITENG
							'Valor do seguro do item', ; //X3_DESCRIC
							'Valor de seguro de Item', ; //X3_DESCSPA
							'item insurance Value', ; //X3_DESCENG
							'@E 99,999,999,999.99', ; //X3_PICTURE
							'MA458ENC().AND. MaFisRef("IT_SEGURO","MT100",M->CPQ_SEGUR)', ; //X3_VALID
							Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
							Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
							Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
							'', ; //X3_RELACAO
							'', ; //X3_F3
							0, ; //X3_NIVEL
							Chr(254) + Chr(192), ; //X3_RESERV
							''	, ; //X3_CHECK
							''	, ; //X3_TRIGGER
							'U'	, ; //X3_PROPRI
							'N'	, ; //X3_BROWSE
							'A'	, ; //X3_VISUAL
							'R'	, ; //X3_CONTEXT
							''	, ; //X3_OBRIGAT
							''	, ; //X3_VLDUSER
							''	, ; //X3_CBOX
							''	, ; //X3_CBOXSPA
							''	, ; //X3_CBOXENG
							''	, ; //X3_PICTVAR
							''	, ; //X3_WHEN
							''	, ; //X3_INIBRW
							''	, ; //X3_GRPSXG
							''	, ; //X3_FOLDER
							''} ) //X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Valor do Seguro        ")
					AADD(aHelpSpa,"Valor del Seguro       ")
					AADD(aHelpEng,"Security value         ")
					PutSX1Help("P"+"CPQ_SEGUR", aHelpPor,aHelpEng,aHelpSpa)
				Endif


				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_VALFR",10)))
					aAdd( aSX3Cpos, { ;
							'CPQ', ; //X3_ARQUIVO
							'44', ; //X3_ORDEM
							'CPQ_VALFR', ; //X3_CAMPO
							'N', ; //X3_TIPO
							14, ; //X3_TAMANHO
							2, ; //X3_DECIMAL
							'Vlr. Frete', ; //X3_TITULO
							'Vlr. Flete', ; //X3_TITSPA
							'Freight Vl', ; //X3_TITENG
							'Valor do Frete', ; //X3_DESCRIC
							'Valor del Flete', ; //X3_DESCSPA
							'Freight Value', ; //X3_DESCENG
							'@E 99,999,999,999.99', ; //X3_PICTURE
							'MA458ENC().AND. MaFisRef("IT_FRETE","MT100",M->CPQ_VALFR)', ; //X3_VALID
							Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
							Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
							Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
							'', ; //X3_RELACAO
							'', ; //X3_F3
							0 , ; //X3_NIVEL
							Chr(254) + Chr(192), ; //X3_RESERV
							'', ; //X3_CHECK
							'' , ; //X3_TRIGGER
							'U', ; //X3_PROPRI
							'N', ; //X3_BROWSE
							'A', ; //X3_VISUAL
							'R', ; //X3_CONTEXT
							'', ; //X3_OBRIGAT
							'', ; //X3_VLDUSER
							'', ; //X3_CBOX
							'', ; //X3_CBOXSPA
							'', ; //X3_CBOXENG
							'', ; //X3_PICTVAR
							'', ; //X3_WHEN
							'', ; //X3_INIBRW
							'', ; //X3_GRPSXG
							'', ; //X3_FOLDER
							''} ) //X3_PYME


					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Valor do frete         ")
					AADD(aHelpSpa,"Valor del flete        ")
					AADD(aHelpEng,"Freight value          ")
					PutSX1Help("P"+"CPQ_VALFR", aHelpPor,aHelpEng,aHelpSpa)
				Endif


				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_LOTECT",10)))
					aAdd( aSX3Cpos, { ;
						'CPQ', ; //X3_ARQUIVO
						'45', ; //X3_ORDEM
						'CPQ_LOTECT', ; //X3_CAMPO
						'C'	, ; //X3_TIPO
						10	, ; //X3_TAMANHO
						0, ; //X3_DECIMAL
						'Lote', ; //X3_TITULO
						'Lote', ; //X3_TITSPA
						'Lot', ; //X3_TITENG
						'Lote', ; //X3_DESCRIC
						'Lote', ; //X3_DESCSPA
						'Lot', ; //X3_DESCENG
						'@!', ; //X3_PICTURE
						'', ; //X3_VALID
						Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
						Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
						Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
						'', ; //X3_RELACAO
						'', ; //X3_F3
						0, ; //X3_NIVEL
						Chr(254) + Chr(192), ; //X3_RESERV
						'', ; //X3_CHECK
						'', ; //X3_TRIGGER
						'U', ; //X3_PROPRI
						'N', ; //X3_BROWSE
						'A', ; //X3_VISUAL
						'R'	, ; //X3_CONTEXT
						'', ; //X3_OBRIGAT
						'', ; //X3_VLDUSER
						'', ; //X3_CBOX
						'', ; //X3_CBOXSPA
						'', ; //X3_CBOXENG
						'', ; //X3_PICTVAR
						'', ; //X3_WHEN
						'', ; //X3_INIBRW
						'', ; //X3_GRPSXG
						'', ; //X3_FOLDER
						''} ) //X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Numeração do Lote criada pelo")
					AADD(aHelpPor," próprio usuário.")
					AADD(aHelpSpa,"Numeración del sublote creada")
					AADD(aHelpSpa," por el propio usuario")
					AADD(aHelpEng,"Lot numbering created by the")
					AADD(aHelpEng," user himself.")
					PutSX1Help("P"+"CPQ_LOTECT", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_DTVALI",10)))
					aAdd( aSX3Cpos, { ;
						'CPQ', ; //X3_ARQUIVO
						'46', ; //X3_ORDEM
						'CPQ_DTVALI', ; //X3_CAMPO
						'D'	, ; //X3_TIPO
						8, ; //X3_TAMANHO
						0, ; //X3_DECIMAL
						'Valid. Lote', ; //X3_TITULO
						'Validez Lote', ; //X3_TITSPA
						'Lot Validity', ; //X3_TITENG
						'Validade do Lote inform.'	, ; //X3_DESCRIC
						'Validez de Lote informado', ; //X3_DESCSPA
						'Informed Lot Validity', ; //X3_DESCENG
						'', ; //X3_PICTURE
						'', ; //X3_VALID
						Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
						Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
						Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
						'CTOD("  /  /  ")', ; //X3_RELACAO
						'', ; //X3_F3
						0, ; //X3_NIVEL
						Chr(254) + Chr(192), ; //X3_RESERV
						''	, ; //X3_CHECK
						''	, ; //X3_TRIGGER
						'U'	, ; //X3_PROPRI
						'N'	, ; //X3_BROWSE
						'A'	 , ; //X3_VISUAL
						'R' , ; //X3_CONTEXT
						''	, ; //X3_OBRIGAT
						''	, ; //X3_VLDUSER
						''	, ; //X3_CBOX
						''	, ; //X3_CBOXSPA
						''	, ; //X3_CBOXENG
						''	, ; //X3_PICTVAR
						''	, ; //X3_WHEN
						''	, ; //X3_INIBRW
						''	, ; //X3_GRPSXG
						''	, ; //X3_FOLDER
						''} ) //X3_PYME
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Data de validade do Lote ")
					AADD(aHelpSpa,"Fecha de validez del Sublote")
					AADD(aHelpEng,"Date of Lot validity   ")
					PutSX1Help("P"+"CPQ_DTVALI", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPQ_LOCALI",10)))
					aAdd( aSX3Cpos, { ;
						'CPQ', ; //X3_ARQUIVO
						'47', ; //X3_ORDEM
						'CPQ_LOCALI', ; //X3_CAMPO
						'C'	, ; //X3_TIPO
						15	, ; //X3_TAMANHO
						0	, ; //X3_DECIMAL
						'Morada', ; //X3_TITULO
						'Direccion', ; //X3_TITSPA
						'Address', ; //X3_TITENG
						'Morada do Artigo', ; //X3_DESCRIC
						'Direccion del Producto'	, ; //X3_DESCSPA
						'Product Address'	, ; //X3_DESCENG
						'@!', ; //X3_PICTURE
						"Vazio().Or.ExistCpo('SBE', M->CPQ_LOCALI, 9)", ; //X3_VALID
						Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
						Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
						Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
						'', ; //X3_RELACAO
						'SBE', ; //X3_F3
						0, ; //X3_NIVEL
						Chr(254) + Chr(192), ; //X3_RESERV
						'', ; //X3_CHECK
						'', ; //X3_TRIGGER
						'U'	, ; //X3_PROPRI
						'S'	, ; //X3_BROWSE
						'A', ; //X3_VISUAL
						'R'	, ; //X3_CONTEXT
						'', ; //X3_OBRIGAT
						'', ; //X3_VLDUSER
						'', ; //X3_CBOX
						'', ; //X3_CBOXSPA
						'', ; //X3_CBOXENG
						'', ; //X3_PICTVAR
						'', ; //X3_WHEN
						'', ; //X3_INIBRW
						'', ; //X3_GRPSXG
						'', ; //X3_FOLDER
						''} ) //X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Data de validade do Lote ")
					AADD(aHelpSpa,"Fecha de validez del Sublote")
					AADD(aHelpEng,"Date of Lot validity   ")
					PutSX1Help("P"+"CPQ_LOCALI", aHelpPor,aHelpEng,aHelpSpa)
				Endif



				//**********************************Tabla CPR - CONFIG. DE ADENDAS
				SX2->(dbselectarea("SX2"))
				SX2->(DbSetOrder(1))
				If  !SX2->(dbseek("CPR"))

					aadd(aSX2Cpos,{"CPR",;								//"X2_CHAVE"
									"",;								//"X2_PATH"
									"CPR",;          					//"X2_ARQUIVO"
									"CONFIG. DE ADENDAS",;				//"X2_NOME"
									"CONFIG. DE ADENDAS",;				//"X2_NOMESPA"
									"CONFIG. DE ADENDAS",;		   		//"X2_NOMEENG"
									"",;								//"X2_ROTINA"
									"E",;								//"X2_MODO"
									0,;									//"X2_DELET"
									"",;								//"X2_TTS"
									"",;								//"X2_UNICO"
									"S",;								//"X2_PYME"
									"E",;								//"X2_MODO"
									"E"})								//"X2_MODO"

					aAdd( aSiXCpos, { 'CPR', ;					//INDICE
								'1', ; 						//ORDEM
								'CPR_FILIAL+CPR_CONFIG', ; 	//CHAVE
								'CPR_FILIAL+CPR_CONFIG', ; 	//DESCRICAO
								'CPR_FILIAL+CPR_CONFIG', ; 	//DESCSPA
								'CPR_FILIAL+CPR_CONFIG', ; 	//DESCENG
								'U', ; 						//PROPRI
								'', ; 						//F3
								'', ; 						//NICKNAME
								'N'} ) 						//SHOWPESQ
				 Endif


				//Funcion Verifica si existe el indice y si no lo crea para la tabla SA5, Indice A5_FILIAL + A5_FORNECE + A5_LOJA + A5_CODPRF.
				CreaInd()


				 				//Campos CPR
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPR_FILIAL",10)))
					aAdd(aSX3Cpos,{"CPR"      ,;				// X3_ARQUIVO
								"01",;							// X3_ORDEM
								"CPR_FILIAL",;					// X3_CAMPO
								"C"     	,;					// X3_TIPO
								FWGETTAMFILIAL,;				// X3_TAMANHO
								0           ,;					// X3_DECIMAL
								"Filial",;						// X3_TITULO
								"Sucursal",;					// X3_TITSPA
								"Branch",;						// X3_TITENG
								"Filial do Sistema",;			// X3_DESCRIC
								"Sucursal",;					// X3_DESCSPA
								"Branch of the System",;		// X3_DESCENG
								"@!"        	,;				// X3_PICTURE
								"",; 							// X3_VALID
								"€€€€€€€€€€€€€€€"	,;			// X3_USADO
								""   	,;				        // X3_RELACAO
								"",;							// X3_F3
								1	,;							// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"U" ,;							// X3_PROPRI
								"N" ,;							// X3_BROWSE
								""	,;							// X3_VISUAL
								""	,;							// X3_CONTEXT
								"" 	,;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								""  ,;							// X3_PICTVAR
								""  ,;							// X3_WHEN
								""	,;							// X3_INIBRW
								"033"  ,;	  				    // X3_GRPSXG
								"1" ,;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código de identificação da filial do    ")
					AADD(aHelpPor," sistema                                ")
					AADD(aHelpSpa,"Codigo de identificacion de la sucursal ")
					AADD(aHelpSpa," del sistema                            ")
					AADD(aHelpEng,"System branch identification code        ")
					PutSX1Help("P"+"CPR_FILIAL", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPR_CONFIG",10)))
					aAdd(aSX3Cpos,{"CPR",;						// X3_ARQUIVO
								"02",;							// X3_ORDEM
								"CPR_CONFIG",;					// X3_CAMPO
								"C",;							// X3_TIPO
								6,;				   				// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Cod Config.",;					// X3_TITULO
								"Cod Config.",;					// X3_TITSPA
								"Cod Config.",;					// X3_TITENG
								"Código de configuración",;		// X3_DESCRIC
								"Código de configuración",;		// X3_DESCSPA
								"Código de configuración",;		// X3_DESCENG
								"@!",;							// X3_PICTURE
								'IIf (INCLUI, EXISTCHAV("CPR"), .T. )',; 		    				// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								'IIF(INCLUI,.T.,.F.)',;			// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código de configuração do tipo de Adenda")
					AADD(aHelpSpa,"Codigo de configuracion del             ")
					AADD(aHelpSpa,"tipo de Adenda                          ")
					AADD(aHelpEng,"Configuration code Schedule type")
					PutSX1Help("P"+"CPR_CONFIG", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPR_DESCRI",10)))
					aAdd(aSX3Cpos,{"CPR",;						// X3_ARQUIVO
								"03",;							// X3_ORDEM
								"CPR_DESCRI",;					// X3_CAMPO
								"C",;							// X3_TIPO
								30,;				   			// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Descripcion",;					// X3_TITULO
								"Descripcion",;					// X3_TITSPA
								"Descripcion",;					// X3_TITENG
								"Desc. de la configuracion",;	// X3_DESCRIC
								"Desc. de la configuracion",;	// X3_DESCSPA
								"Desc. de la configuracion",;	// X3_DESCENG
								"@!",;							// X3_PICTURE
								"",;    						// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;					   		// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}



					AADD( aHelpPor,	"Descrição da configuração de adenda    ")
					aAdd( aHelpSpa, 	"Descripcion de la configuracion        ")
					aAdd( aHelpSpa,	"de adenda                              ")
					AADD( aHelpEng,	"Addenda configuration description      ")
					PutSX1Help("P"+"CPR_DESCRI", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CPR_DETADD",10)))
					aAdd(aSX3Cpos,{"CPR",;						// X3_ARQUIVO
								"04",;							// X3_ORDEM
								"CPR_DETADD",;				   	// X3_CAMPO
								"M",;							// X3_TIPO
								10,;				   			// X3_TAMANHO
								0,;								// X3_DECIMAL
								"Det. Addenda",;				// X3_TITULO
								"Det. Addenda",;				// X3_TITSPA
								"Det. Addenda",;				// X3_TITENG
								"Detalle de la Addenda",;		// X3_DESCRIC
								"Detalle de la Addenda",;		// X3_DESCSPA
								"Detalle de la Addenda",;		// X3_DESCENG
								"",;							// X3_PICTURE
								"",;    			   			// X3_VALID
								"€€€€€€€€€€€€€€",;				// X3_USADO
								"",;		    				// X3_RELACAO
								"",;							// X3_F3
								0,;								// X3_NIVEL
								"þÀ",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"U",;							// X3_PROPRI
								"N",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"",;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					aAdd( aHelpSpa, "Nodo dentro de la factura XML en dónde" )
					aAdd( aHelpSpa, " se ubica el detalle(items) de la factura" )
					aAdd( aHelpSpa, " dentro de la sección de Addenda.     " )
					aAdd( aHelpSpa, "Es importante que informe este campo  " )
					aAdd( aHelpSpa, "para la obtención de la información de" )
					aAdd( aHelpSpa, " los ítems de la factura en la rutina ")
					aAdd( aHelpSpa, "de Pre-factura (MATA458), de no ser   ")
					aAdd( aHelpSpa, "informado este campo, la carga de la  ")
					aAdd( aHelpSpa, "pre-factura no se llevará a cabo.     ")
					aAdd( aHelpSpa, " Ejemplo de adenda en XML:            " )
					aAdd( aHelpSpa, "<cfdi:Addenda>                        " )
					aAdd( aHelpSpa, "<t_InfAdicional>                      " )
					aAdd( aHelpSpa, "<Detalle código=’01’ cant=’1’         " )
					aAdd( aHelpSpa, "item=’01’ TES=’501’ />  ...           " )
					aAdd( aHelpSpa, "</t_InfAdicional>                     " )
					aAdd( aHelpSpa, "</cfdi:Addenda>                       " )
					aAdd( aHelpSpa, "Entonces el valor que debe colocarse  " )
					aAdd( aHelpSpa, "en este campo el valor:               " )
					aAdd( aHelpSpa, "_CFDI_COMPROBANTE:_CFDI_ADDENDA:      " )
					aAdd( aHelpSpa, "_T_INFADICIONAL:_DETALLE              " )

					aHelpPor:= ACLONE(aHelpSpa)
					aHelpEng:= ACLONE(aHelpSpa)

					PutSX1Help("P"+"CPR_DETADD", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				If  !SX3->(dbseek(PADR("A2_ADDENDA",6)))
					nOrden		:= ProxOrdem("SA2") //Buscar el siguiente consecutivo para agregar los campos a la tabla Sa5
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{	"SA2"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"A2_ADDENDA",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									6			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Cod Addenda",;				// X3_TITULO
									"Cod Addenda",;				// X3_TITSPA
									"Cod Addenda",; 			    // X3_TITENG
									"Cod Addenda",;		// X3_DESCRIC
									"Cod Addenda",;		// X3_DESCSPA
									"Cod Addenda",;		// X3_DESCENG
									""			,;					// X3_PICTURE
									"IF (!EMPTY(M->A2_ADDENDA),ExistCpo('CPR'),.T.)",;// X3_VALID
									"€€€€€€€€€€€€€€"	,;			// X3_USADO
									""	,;							// X3_RELACAO
									"CPR"	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þÀ",;							// X3_RESERV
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
					AADD(aHelpSpa,"Codigo de adenda de acuerdo a la opción ")
					AADD(aHelpSpa,"de Configuracion de Adenda por Proveedor")
					aHelpPor:= ACLONE(aHelpSpa)
					aHelpEng:= ACLONE(aHelpSpa)
					PutSX1Help("P"+"A2_ADDENDA", aHelpPor,aHelpEng,aHelpSpa)

				Endif


				If !RETORDEM("SA5","A5_FILIAL+A5_FORNECE+A5_LOJA+A5_CODPRF") > 1

					nOrden		:= ProxOrdemSIX("SA5") //Buscar el siguiente consecutivo para agregar Indices
					aOrden[1,1] := If(nOrden >= 10, CHR(65 + (nOrden-10)) ,CHR(49 + (nOrden - 1)))

					aadd(aSiXCpos,{"SA5",;                                                //"INDICE"
						  			aOrden[1,1],;                                           //"ORDEM"
						   			"A5_FILIAL + A5_FORNECE + A5_LOJA + A5_CODPRF",;        //"CHAVE"
						   			"Proveedor + Tienda + Codprod.prov"  ,;                 //"DESCRICAO"
						   			"Proveedor + Tienda + Codprod.prov"  ,;                 //"DESCSPA"
						   			"Proveedor + Tienda + Codprod.prov"  ,;                 //"DESCENG"
						   			"U",;                                                   //"PROPRI"
						   			"" ,;                                                   //"F3"
						  			"" ,;                                                   //"NICKNAME"
						   			"S"})                                                   //"SHOWPESQ"


				EndIf

				//Parámetros
				dbSelectArea("SX6")
        		dbSetOrder(1)
        		If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_DIRCSD"))
        			aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;			// "X6_FIL"
        				"MV_DIRCSD",;									// "X6_VAR"
        				"C",;										// "X6_TIPO"
        				"Directorio dentro del Protheus_data, donde se",;		// "X6_DESCRIC"
        				"Directorio dentro del Protheus_data, donde se",;		// "X6_DSCSPA"
        				"Directorio dentro del Protheus_data, donde se",;		// "X6_DSCENG"
        				"depositara el archivo TXT.",;						// "X6_DESC2"
        				"depositara el archivo TXT.",;						// "X6_DSCSPA2"
        				"depositara el archivo TXT.",;						// "X6_DSCENG2"
        				"",;											// "X6_DESC3"
        				"",;											// "X6_DSCSPA3"
        				"",;											// "X6_DSCENG3"
        				"\DATA\",;									// "X6_CONTEUD"
        				"\DATA\",;									// "X6_CONTSPA"
        				"\DATA\",;									// "X6_CONTENG"
        				"",;											// "X6_PROPRI"
        				""})											// "X6_PYME"
				Endif

				dbSelectArea("SX6")
        		dbSetOrder(1)
        		If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_DIRXML"))
        			aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;			// "X6_FIL"
        				"MV_DIRXML",;									// "X6_VAR"
        				"C",;										// "X6_TIPO"
        				"Directorio donde se encuentran las facturas XML",;		// "X6_DESCRIC"
        				"Directorio donde se encuentran las facturas XML",;		// "X6_DSCSPA"
        				"Directorio donde se encuentran las facturas XML",;		// "X6_DSCENG"
        				"",;											// "X6_DESC2"
        				"",;											// "X6_DSCSPA2"
        				"",;											// "X6_DSCENG2"
        				"",;											// "X6_DESC3"
        				"",;											// "X6_DSCSPA3"
        				"",;											// "X6_DSCENG3"
        				"\DIRXML",;									// "X6_CONTEUD"
        				"\DIRXML",;									// "X6_CONTSPA"
        				"\DIRXML",;									// "X6_CONTENG"
        				"U",;										// "X6_PROPRI"
        				""})											// "X6_PYME"
				Endif

				dbSelectArea("SX6")
        		dbSetOrder(1)
        		If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_XMLPRO"))
        			aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;			// "X6_FIL"
        				"MV_XMLPRO",;									// "X6_VAR"
        				"C",;										// "X6_TIPO"
        				"Directorio donde se ubican la factura de los ",;		// "X6_DESCRIC"
        				"Directorio donde se ubican la factura de los ",;		// "X6_DSCSPA"
        				"Directorio donde se ubican la factura de los ",;		// "X6_DSCENG"
        				"proveedores en formato XML",;						// "X6_DESC2"
        				"proveedores en formato XML",;						// "X6_DSCSPA2"
        				"proveedores en formato XML",;						// "X6_DSCENG2"
        				"",;											// "X6_DESC3"
        				"",;											// "X6_DSCSPA3"
        				"",;											// "X6_DSCENG3"
        				"\FACXML",;									// "X6_CONTEUD"
        				"\FACXML",;									// "X6_CONTSPA"
        				"\FACXML",;									// "X6_CONTENG"
        				"U",;											// "X6_PROPRI"
        				""})											// "X6_PYME"
				Endif

				dbSelectArea("SX6")
        		dbSetOrder(1)
        		If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_FTPSAT"))
        			aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;			// "X6_FIL"
        				"MV_FTPSAT",;									// "X6_VAR"
        				"C",;										// "X6_TIPO"
        				"Dirección IP del servidor FTP del SAT",;				// "X6_DESCRIC"
        				"Dirección IP del servidor FTP del SAT",;				// "X6_DSCSPA"
        				"Dirección IP del servidor FTP del SAT",;				// "X6_DSCENG"
        				"",;											// "X6_DESC2"
        				"",;											// "X6_DSCSPA2"
        				"",;											// "X6_DSCENG2"
        				"",;											// "X6_DESC3"
        				"",;											// "X6_DSCSPA3"
        				"",;											// "X6_DSCENG3"
        				"200.33.74.102",;								// "X6_CONTEUD"
        				"200.33.74.102",;								// "X6_CONTSPA"
        				"200.33.74.102",;								// "X6_CONTENG"
        				"U",;										// "X6_PROPRI"
        				""})											// "X6_PYME"
				Endif

				dbSelectArea("SX6")
        		dbSetOrder(1)
        		If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_DIRSAT"))
        			aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;			// "X6_FIL"
        				"MV_DIRSAT",;									// "X6_VAR"
        				"C",;										// "X6_TIPO"
        				"Directorio en el servidor FTP del SAT ",;			// "X6_DESCRIC"
        				"Directorio en el servidor FTP del SAT ",;			// "X6_DSCSPA"
        				"Directorio en el servidor FTP del SAT ",;			// "X6_DSCENG"
        				"donde se encuentran el archivo CSD.TXT",;			// "X6_DESC2"
        				"donde se encuentran el archivo CSD.TXT",;			// "X6_DSCSPA2"
        				"donde se encuentran el archivo CSD.TXT",;			// "X6_DSCENG2"
        				"",;											// "X6_DESC3"
        				"",;											// "X6_DSCSPA3"
        				"",;											// "X6_DSCENG3"
        				"agti_ftp/cfds_ftp",;							// "X6_CONTEUD"
        				"agti_ftp/cfds_ftp",;							// "X6_CONTSPA"
        				"agti_ftp/cfds_ftp",;							// "X6_CONTENG"
        				"U",;											// "X6_PROPRI"
        				""})											// "X6_PYME"
				Endif

				//Disparadores
				// Campo CPQ_COD
				SX7->(dbselectarea("SX7"))
				SX7->(DbGoTop())
				SX7->(DbSetOrder(1))
				If  !SX7->(dbseek(PADR("CPQ_COD",10)+"001"))
					aAdd(aSX7Cpos,{"CPQ_COD"      ,;					// X7_CAMPO
								"001"					,;		// X7_SEQUENC
								"SB1->B1_UM",;						// X7_REGRA
								"CPQ_UM"     		,;				// X7_CDOMIN
								"P"           		,;			// X7_TIPO
								"S"           		,;			// X7_SEEK
								"SB1"						,;	// X7_ALIAS
								1						,;		// X7_ORDEM
								"XFILIAL("+"'SB1'"+")+M->CPQ_COD",;			// X7_CHAVE
								""						,;		// X7_CONDIC
								"U"} )							// X7_PROPRI

					aAdd(aSX7Cpos,{"CPQ_COD"      ,;					// X7_CAMPO
								"002"			,;				// X7_SEQUENC
								"SB1->B1_SEGUM",;					// X7_REGRA
								"CPQ_SEGUM"     		,;			// X7_CDOMIN
								"P"           		,;			// X7_TIPO
								"S"           		,;			// X7_SEEK
								"SB1"						,;	// X7_ALIAS
								1						,;		// X7_ORDEM
								"XFILIAL("+"'SB1'"+") +M->CPQ_COD",;			// X7_CHAVE
								""						,;		// X7_CONDIC
								"U"} )		// X7_PROPRI

					aAdd(aSX7Cpos,{"CPQ_COD"      ,;					// X7_CAMPO
								"003"			,;				// X7_SEQUENC
								"SB1->B1_LOCPAD",;					// X7_REGRA
								"CPQ_LOCAL"     		,;			// X7_CDOMIN
								"P"           		,;			// X7_TIPO
								"S"           		,;			// X7_SEEK
								"SB1"						,;	// X7_ALIAS
								1						,;		// X7_ORDEM
								"XFILIAL("+"'SB1'"+") +M->CPQ_COD",;			// X7_CHAVE
								""						,;		// X7_CONDIC
								"U"} )		// X7_PROPRI

				EndIf

				// Campo CPQ_DESC
				SX7->(dbselectarea("SX7"))
				SX7->(DbGoTop())
				SX7->(DbSetOrder(1))
				If  !SX7->(dbseek(PADR("CPQ_DESC",10)+"001"))
					aAdd(aSX7Cpos,{"CPQ_DESC"      ,;					// X7_CAMPO
								"001"					,;		// X7_SEQUENC
								"M->CPQ_VALDES := NoRound(M->CPQ_TOTAL*M->CPQ_DESC/100,TamSx3("+"'CPQ_VALDES'"+")[2])",;						// X7_REGRA
								"CPQ_VALDES"     		,;			// X7_CDOMIN
								"P"           		,;			// X7_TIPO
								"N"           		,;			// X7_SEEK
								""						,;		// X7_ALIAS
								0						,;		// X7_ORDEM
								"",;								// X7_CHAVE
								""						,;		// X7_CONDIC
								"S"} )							// X7_PROPRI

					aAdd(aSX7Cpos,{"CPQ_DESC"      ,;				// X7_CAMPO
								"002"			,;				// X7_SEQUENC
								"M->CPQ_VALDES := If(A103Trigger('CPQ_VALDES'),M->CPQ_VALDES,0)",;		// X7_REGRA
								"CPQ_VALDES"     		,;			// X7_CDOMIN
								"P"           		,;			// X7_TIPO
								"N"           		,;			// X7_SEEK
								""						,;		// X7_ALIAS
								0						,;		// X7_ORDEM
								"",;								// X7_CHAVE
								""						,;		// X7_CONDIC
								"S"} )							// X7_PROPRI
				EndIf

				// Campo CPQ_QUANT
				SX7->(dbselectarea("SX7"))
				SX7->(DbGoTop())
				SX7->(DbSetOrder(1))
				If  !SX7->(dbseek(PADR("CPQ_QUANT",10)+"002"))
					aAdd(aSX7Cpos,{"CPQ_QUANT"      ,;				// X7_CAMPO
								"002"					,;		// X7_SEQUENC
								"M->CPQ_QUANT*M->CPQ_VUNIT",;			// X7_REGRA
								"CPQ_TOTAL"     		,;			// X7_CDOMIN
								"P"           		,;			// X7_TIPO
								"N"           		,;			// X7_SEEK
								""						,;		// X7_ALIAS
								0						,;		// X7_ORDEM
								"",;								// X7_CHAVE
								""						,;		// X7_CONDIC
								"U"} )							// X7_PROPRI

					aAdd(aSX7Cpos,{"CPQ_QUANT"      ,;				// X7_CAMPO
								"003"			,;				// X7_SEQUENC
								"M->CPQ_QUANT * SB1->B1_CONV",;			// X7_REGRA
								"CPQ_QTSEGU"     		,;			// X7_CDOMIN
								"P"           		,;			// X7_TIPO
								"N"           		,;			// X7_SEEK
								""						,;		// X7_ALIAS
								1						,;		// X7_ORDEM
								"XFILIAL("+"'SB1'"+")+M->CPQ_COD",;			// X7_CHAVE
								""						,;		// X7_CONDIC
								"U"} )							// X7_PROPRI
				EndIf

				// Campo CPQ_VALDES
				SX7->(dbselectarea("SX7"))
				SX7->(DbGoTop())
				SX7->(DbSetOrder(1))
				If  !SX7->(dbseek(PADR("CPQ_VALDES",10)+"001"))
					aAdd(aSX7Cpos,{"CPQ_VALDES"      ,;				// X7_CAMPO
								"001"					,;		// X7_SEQUENC
								"M->CPQ_DESC := 0",;			// X7_REGRA
								"CPQ_DESC"     		,;			// X7_CDOMIN
								"P"           		,;			// X7_TIPO
								"N"           		,;			// X7_SEEK
								""						,;		// X7_ALIAS
								0						,;		// X7_ORDEM
								"",;								// X7_CHAVE
								""						,;		// X7_CONDIC
								"U"} )							// X7_PROPRI
				EndIf

				// Campo CPQ_VUNIT
				SX7->(dbselectarea("SX7"))
				SX7->(DbGoTop())
				SX7->(DbSetOrder(1))
				If  !SX7->(dbseek(PADR("CPQ_VUNIT",10)+"001"))
					aAdd(aSX7Cpos,{"CPQ_VUNIT"      ,;				// X7_CAMPO
								"001"					,;		// X7_SEQUENC
								"M->CPQ_QUANT*CPQ_VUNIT",;			// X7_REGRA
								"CPQ_TOTAL"     		,;			// X7_CDOMIN
								"P"           		,;			// X7_TIPO
								"N"           		,;			// X7_SEEK
								""						,;		// X7_ALIAS
								0						,;		// X7_ORDEM
								"",;								// X7_CHAVE
								""						,;		// X7_CONDIC
								"U"} )							// X7_PROPRI
				EndIf

				//SXB
				// Consulta B1VPLS
				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek(PADR("CPR",6)+"101DB"))
					aAdd( aSXBCpos, {	'CPR', ; 					//XB_ALIAS
								'1', ; 							//XB_TIPO
								'01'	, ; 						//XB_SEQ
								'DB', ; 							//XB_COLUNA
								"Configuración Adenda", ; 			//XB_DESCRI
								'Configuración Adenda', ; 			//XB_DESCSPA
								'Configuración Adenda', ; 			//XB_DESCENG
								'CPR'} ) 						//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek(PADR("CPR",6)+"20101"))
					aAdd( aSXBCpos, {'CPR', ; 						//XB_ALIAS
								'2', ; 							//XB_TIPO
								'01', ; 							//XB_SEQ
								'01', ; 							//XB_COLUNA
								'Cpr_filial+cpr_confi', ; 			//XB_DESCRI
								'Cpr_filial+cpr_confi', ; 			//XB_DESCSPA
								'Cpr_filial+cpr_confi', ; 			//XB_DESCENG
								''} ) 							//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek(PADR("CPR",6)+"40101"))
					aAdd( aSXBCpos, {'CPR', ; 						//XB_ALIAS
								'4', ; 							//XB_TIPO
								'01', ; 							//XB_SEQ
								'01', ; 							//XB_COLUNA
								'Cod Config.', ; 					//XB_DESCRI
								'Cod Config.', ; 					//XB_DESCSPA
								'Cod Config.', ; 					//XB_DESCENG
								'CPR_CONFIG'} ) 					//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek(PADR("CPR",6)+"40102"))
					aAdd( aSXBCpos, {'CPR', ; 						//XB_ALIAS
								'4', ; 							//XB_TIPO
								'01', ; 							//XB_SEQ
								'02', ; 							//XB_COLUNA
								'Descripcion', ; 					//XB_DESCRI
								'Descripcion', ; 					//XB_DESCSPA
								'Descripcion', ; 					//XB_DESCENG
								'CPR_DESCRI'} ) 					//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek(PADR("CPR",6)+"50102"))
					aAdd( aSXBCpos, {'CPR', ; 						//XB_ALIAS
								'5', ; 							//XB_TIPO
								'01'	, ; 						//XB_SEQ
								'02'	, ; 						//XB_COLUNA
								'', ; 							//XB_DESCRI
								'', ; 							//XB_DESCSPA
								'', ; 							//XB_DESCENG
								'CPR->CPR_CONFIG'} ) 				//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek("SA2CGC101DB"))
					aAdd( aSXBCpos, {'SA2CGC', ; 						//XB_ALIAS
								'1', ; 							//XB_TIPO
								'01', ; 							//XB_SEQ
								'DB', ; 							//XB_COLUNA
								'RFC Proveedor', ; 				//XB_DESCRI
								'RFC Proveedor', ; 				//XB_DESCSPA
								'RFC Proveedor', ; 				//XB_DESCENG
								'SA2'} ) 						//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek("SA2CGC20101"))
					aAdd( aSXBCpos, {'SA2CGC', ; 						//XB_ALIAS
								'2', ; 							//XB_TIPO
								'01', ; 							//XB_SEQ
								'01', ; 							//XB_COLUNA
								'Codigo + Loja', ; 				//XB_DESCRI
								'Codigo + Tienda', ; 				//XB_DESCSPA
								'Supplier + Unit', ; 				//XB_DESCENG
								''} ) 							//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek("SA2CGC20203"))
					aAdd( aSXBCpos, {'SA2CGC', ; 						//XB_ALIAS
								'2', ; 							//XB_TIPO
								'02', ; 							//XB_SEQ
								'03', ; 							//XB_COLUNA
								'Rfc', ; 						//XB_DESCRI
								'Rfc', ; 						//XB_DESCSPA
								'Rfc', ; 						//XB_DESCENG
								''} ) 							//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek("SA2CGC40101"))
					aAdd( aSXBCpos, {'SA2CGC', ; 						//XB_ALIAS
								'4', ; 							//XB_TIPO
								'01', ; 							//XB_SEQ
								'01', ; 							//XB_COLUNA
								'Codigo', ; 						//XB_DESCRI
								'Codigo', ; 						//XB_DESCSPA
								'Supplier', ; 					//XB_DESCENG
								'A2_COD'} ) 						//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek("SA2CGC40102"))
					aAdd( aSXBCpos, {'SA2CGC', ; 						//XB_ALIAS
								'4', ; 							//XB_TIPO
								'01', ; 							//XB_SEQ
								'02', ; 							//XB_COLUNA
								'Loja', ; 						//XB_DESCRI
								'Tienda', ; 						//XB_DESCSPA
								'Unit', ; 						//XB_DESCENG
								'A2_LOJA'} )						//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek("SA2CGC40103"))
					aAdd( aSXBCpos, {'SA2CGC', ; 						//XB_ALIAS
								'4', ; 							//XB_TIPO
								'01', ; 							//XB_SEQ
								'03', ; 							//XB_COLUNA
								'Razao Social', ; 				//XB_DESCRI
								'Razao Social', ; 				//XB_DESCSPA
								'Company Name', ; 				//XB_DESCENG
								'A2_NOME'} ) 						//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek("SA2CGC40104"))
					aAdd( aSXBCpos, {'SA2CGC', ; 						//XB_ALIAS
								'4', ; 							//XB_TIPO
								'01', ;							//XB_SEQ
								'04', ; 							//XB_COLUNA
								'RFC', ; 						//XB_DESCRI
								'RFC', ; 						//XB_DESCSPA
								'RFC', ; 						//XB_DESCENG
								'A2_CGC'} ) 						//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek("SA2CGC40201"))
					aAdd( aSXBCpos, {'SA2CGC', ; 						//XB_ALIAS
								'4', ; 							//XB_TIPO
								'02', ; 							//XB_SEQ
								'01', ; 							//XB_COLUNA
								'Codigo', ; 						//XB_DESCRI
								'Codigo', ; 						//XB_DESCSPA
								'Supplier', ; 					//XB_DESCENG
								'A2_COD'} ) 						//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek("SA2CGC40202"))
					aAdd( aSXBCpos, {'SA2CGC', ; 						//XB_ALIAS
								'4', ; 							//XB_TIPO
								'02', ; 							//XB_SEQ
								'02', ; 							//XB_COLUNA
								'Loja', ; 						//XB_DESCRI
								'Tienda', ; 						//XB_DESCSPA
								'Unit', ; 						//XB_DESCENG
								'A2_LOJA'} ) 						//XB_CONTEM
				EndIf

				// Consulta CBW
				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek("SA2CGC40203"))
					aAdd( aSXBCpos, {'SA2CGC', ; 						//XB_ALIAS
								'4', ; 							//XB_TIPO
								'02', ; 							//XB_SEQ
								'03', ; 							//XB_COLUNA
								'Razao Social', ; 				//XB_DESCRI
								'Razon Social', ; 				//XB_DESCSPA
								'Company Name', ; 				//XB_DESCENG
								'A2_NOME'} ) 						//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek("SA2CGC40204"))
					aAdd( aSXBCpos, {'SA2CGC', ; 						//XB_ALIAS
								'4', ; 							//XB_TIPO
								'02', ; 							//XB_SEQ
								'04', ; 							//XB_COLUNA
								'RFC', ; 						//XB_DESCRI
								'RFC', ; 						//XB_DESCSPA
								'RFC', ; 						//XB_DESCENG
								'A2_CGC'} ) 						//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek("SA2CGC501"))
					aAdd( aSXBCpos, {'SA2CGC', ; 						//XB_ALIAS
								'5', ; 							//XB_TIPO
								'01', ; 							//XB_SEQ
								'', ; 							//XB_COLUNA
								'', ; 							//XB_DESCRI
								'', ; 							//XB_DESCSPA
								'', ; 							//XB_DESCENG
								'SA2->A2_CGC'} ) 					//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek(PADR("DIR",6)+"101RE"))
					aAdd( aSXBCpos, {'DIR', ; 						//XB_ALIAS
								'1', ; 							//XB_TIPO
								'01', ; 							//XB_SEQ
								'RE', ; 							//XB_COLUNA
								'Selecione o arquivo', ; 			//XB_DESCRI
								'Seleccione archivo', ; 			//XB_DESCSPA
								'Select File', ; 					//XB_DESCENG
								'SX5'} ) 						//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek(PADR("DIR",6)+"20101"))
					aAdd( aSXBCpos, {'DIR', ; 						//XB_ALIAS
								'2', ; 							//XB_TIPO
								'01', ; 							//XB_SEQ
								'01', ; 							//XB_COLUNA
								'', ; 							//XB_DESCRI
								'', ; 							//XB_DESCSPA
								'', ; 							//XB_DESCENG
								'AdmPath()'} ) 					//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek(PADR("DIR",6)+"501"))
					aAdd( aSXBCpos, {'DIR', ; 						//XB_ALIAS
								'5', ; 							//XB_TIPO
								'01', ;							//XB_SEQ
								'', ; 							//XB_COLUNA
								'', ; 							//XB_DESCRI
								'', ; 							//XB_DESCSPA
								'', ; 							//XB_DESCENG
								'AdmArq()'} ) 					//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek("SX3FIL101RE"))
					aAdd( aSXBCpos, {'SX3FIL', ; 						//XB_ALIAS
								'1', ; 							//XB_TIPO
								'01', ; 							//XB_SEQ
								'RE', ; 							//XB_COLUNA
								'Campos SX3 CPP/CPQ', ; 			//XB_DESCRI
								'Campos SX3 CPP/CPQ', ; 			//XB_DESCSPA
								'Campos SX3 CPP/CPQ', ; 			//XB_DESCENG
								''} ) 							//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek("SX3FIL20101"))
					aAdd( aSXBCpos, {'SX3FIL', ; 						//XB_ALIAS
								'2', ; 							//XB_TIPO
								'01', ; 							//XB_SEQ
								'01', ; 							//XB_COLUNA
								'', ; 							//XB_DESCRI
								'', ; 							//XB_DESCSPA
								'', ; 							//XB_DESCENG
								'MT28SX3()'} ) 					//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek("SX3FIL501"))
					aAdd( aSXBCpos, {'SX3FIL', ; 						//XB_ALIAS
								'5', ; 							//XB_TIPO
								'01', ; 							//XB_SEQ
								'', ; 							//XB_COLUNA
								'', ; 							//XB_DESCRI
								'', ; 							//XB_DESCSPA
								'', ; 							//XB_DESCENG
								'SX3->X3_CAMPO'} ) 				//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek("DIRSAT101RE"))
					aAdd( aSXBCpos, {'DIRSAT', ; 						//XB_ALIAS
								'1', ; 							//XB_TIPO
								'01', ; 							//XB_SEQ
								'RE', ; 							//XB_COLUNA
								'Seleccion Pasta', ; 				//XB_DESCRI
								'Seleccion Carpeta', ; 			//XB_DESCSPA
								'Select Folder', ; 				//XB_DESCENG
								'SX5'} ) 						//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek("DIRSAT20101"))
					aAdd( aSXBCpos, {'DIRSAT', ; 						//XB_ALIAS
								'2', ; 							//XB_TIPO
								'01', ; 							//XB_SEQ
								'01', ; 							//XB_COLUNA
								'', ; 							//XB_DESCRI
								'', ; 							//XB_DESCSPA
								'', ; 							//XB_DESCENG
								'MATA029DIR()'} ) 				//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek("DIRSAT501"))
					aAdd( aSXBCpos, {'DIRSAT', ; 						//XB_ALIAS
								'5', ; 							//XB_TIPO
								'01', ; 							//XB_SEQ
								'', ; 							//XB_COLUNA
								'', ; 							//XB_DESCRI
								'', ; 							//XB_DESCSPA
								'', ; 							//XB_DESCENG
								'MATA029RET()'} ) 				//XB_CONTEM
				EndIf

				//SX1
				SX1->(dbselectarea("SX1"))
				SX1->(DbGoTop())
				SX1->(DbSetOrder(1))
				If  !SX1->(dbseek(PADR("MATA458",10)+"01"))
					aAdd( aSX1Cpos, {'MATA458'															, ; //X1_GRUPO
								'01'																, ; //X1_ORDEM
								'Archivo XML'														, ; //X1_PERGUNT
								'Archivo XML'														, ; //X1_PERSPA
								'Archivo XML'														, ; //X1_PERENG
								'MV_CH0'															, ; //X1_VARIAVL
								'C'																, ; //X1_TIPO
								99																, ; //X1_TAMANHO
								0																, ; //X1_DECIMAL
								0																, ; //X1_PRESEL
								'G'																, ; //X1_GSC
								'!Vazio()'														, ; //X1_VALID
								'MV_PAR01'														, ; //X1_VAR01
								''																, ; //X1_DEF01
								''																, ; //X1_DEFSPA1
								''																, ; //X1_DEFENG1
								'c:\temp\nf_a_fact9-1cdetp.xml'										, ; //X1_CNT01
								''																, ; //X1_VAR02
								''																, ; //X1_DEF02
								''																, ; //X1_DEFSPA2
								''																, ; //X1_DEFENG2
								''																, ; //X1_CNT02
								''																, ; //X1_VAR03
								''																, ; //X1_DEF03
								''																, ; //X1_DEFSPA3
								''																, ; //X1_DEFENG3
								''																, ; //X1_CNT03
								''																, ; //X1_VAR04
								''																, ; //X1_DEF04
								''																, ; //X1_DEFSPA4
								''																, ; //X1_DEFENG4
								''																, ; //X1_CNT04
								''																, ; //X1_VAR05
								''																, ; //X1_DEF05
								''																, ; //X1_DEFSPA5
								''																, ; //X1_DEFENG5
								''																, ; //X1_CNT05
								'DIR'															, ; //X1_F3
								''																, ; //X1_PYME
								''																, ; //X1_GRPSXG
								'Ruta donde se localiza el archivo xml en el servidor'					, ; //X1_HELP
								''																} ) //X1_PICTURE
				EndIf
					//
					// Perguntas MATA459
					//
				SX1->(dbselectarea("SX1"))
				SX1->(DbGoTop())
				SX1->(DbSetOrder(1))
				If  !SX1->(dbseek(PADR("MATA459",10)+"01"))
					aAdd( aSX1Cpos, {'MATA459'															, ; //X1_GRUPO
								'01'																, ; //X1_ORDEM
								'¿De Numero?'														, ; //X1_PERGUNT
								'¿De Numero?'														, ; //X1_PERSPA
								'¿De Numero?'														, ; //X1_PERENG
								'MV_CH0'															, ; //X1_VARIAVL
								'C'																, ; //X1_TIPO
								20																, ; //X1_TAMANHO
								0																, ; //X1_DECIMAL
								0																, ; //X1_PRESEL
								'G'																, ; //X1_GSC
								''																, ; //X1_VALID
								'MV_PAR01'														, ; //X1_VAR01
								''																, ; //X1_DEF01
								''																, ; //X1_DEFSPA1
								''																, ; //X1_DEFENG1
								'1'																, ; //X1_CNT01
								''																, ; //X1_VAR02
								''																, ; //X1_DEF02
								''																, ; //X1_DEFSPA2
								''																, ; //X1_DEFENG2
								''																, ; //X1_CNT02
								''																, ; //X1_VAR03
								''																, ; //X1_DEF03
								''																, ; //X1_DEFSPA3
								''																, ; //X1_DEFENG3
								''																, ; //X1_CNT03
								''																, ; //X1_VAR04
								''																, ; //X1_DEF04
								''																, ; //X1_DEFSPA4
								''																, ; //X1_DEFENG4
								''																, ; //X1_CNT04
								''																, ; //X1_VAR05
								''																, ; //X1_DEF05
								''																, ; //X1_DEFSPA5
								''																, ; //X1_DEFENG5
								''																, ; //X1_CNT05
								''																, ; //X1_F3
								''																, ; //X1_PYME
								''																, ; //X1_GRPSXG
								'Documentos con numero mayor o igual a este  '						, ; //X1_HELP
								''																} ) //X1_PICTURE
				EndIf

				SX1->(dbselectarea("SX1"))
				SX1->(DbGoTop())
				SX1->(DbSetOrder(1))
				If  !SX1->(dbseek(PADR("MATA459",10)+"02"))
					aAdd( aSX1Cpos, {'MATA459'															, ; //X1_GRUPO
								'02'																, ; //X1_ORDEM
								'¿A Numero?'														, ; //X1_PERGUNT
								'¿A Numero?'														, ; //X1_PERSPA
								'¿A Numero?'														, ; //X1_PERENG
								'MV_CH0'															, ; //X1_VARIAVL
								'C'																, ; //X1_TIPO
								20																, ; //X1_TAMANHO
								0																, ; //X1_DECIMAL
								0																, ; //X1_PRESEL
								'G'																, ; //X1_GSC
								'naovazio()'														, ; //X1_VALID
								'MV_PAR02'														, ; //X1_VAR01
								''																, ; //X1_DEF01
								''																, ; //X1_DEFSPA1
								''																, ; //X1_DEFENG1
								'5000337084'														, ; //X1_CNT01
								''																, ; //X1_VAR02
								''																, ; //X1_DEF02
								''																, ; //X1_DEFSPA2
								''																, ; //X1_DEFENG2
								''																, ; //X1_CNT02
								''																, ; //X1_VAR03
								''																, ; //X1_DEF03
								''																, ; //X1_DEFSPA3
								''																, ; //X1_DEFENG3
								''																, ; //X1_CNT03
								''																, ; //X1_VAR04
								''																, ; //X1_DEF04
								''																, ; //X1_DEFSPA4
								''																, ; //X1_DEFENG4
								''																, ; //X1_CNT04
								''																, ; //X1_VAR05
								''																, ; //X1_DEF05
								''																, ; //X1_DEFSPA5
								''																, ; //X1_DEFENG5
								''																, ; //X1_CNT05
								''																, ; //X1_F3
								''																, ; //X1_PYME
								''																, ; //X1_GRPSXG
								'Documentos con numero menor o igual a este'							, ; //X1_HELP
								''																} ) //X1_PICTURE
				EndIf

				SX1->(dbselectarea("SX1"))
				SX1->(DbGoTop())
				SX1->(DbSetOrder(1))
				If  !SX1->(dbseek(PADR("MATA459",10)+"03"))
					aAdd( aSX1Cpos, {'MATA459'															, ; //X1_GRUPO
								'03'																, ; //X1_ORDEM
								'¿De Serie?'														, ; //X1_PERGUNT
								'¿De Serie?'														, ; //X1_PERSPA
								'¿De Serie?'														, ; //X1_PERENG
								'MV_CH0'															, ; //X1_VARIAVL
								'C'																, ; //X1_TIPO
								3																, ; //X1_TAMANHO
								0																, ; //X1_DECIMAL
								0																, ; //X1_PRESEL
								'G'																, ; //X1_GSC
								''																, ; //X1_VALID
								'MV_PAR03'														, ; //X1_VAR01
								''																, ; //X1_DEF01
								''																, ; //X1_DEFSPA1
								''																, ; //X1_DEFENG1
								''																, ; //X1_CNT01
								''																, ; //X1_VAR02
								''																, ; //X1_DEF02
								''																, ; //X1_DEFSPA2
								''																, ; //X1_DEFENG2
								''																, ; //X1_CNT02
								''																, ; //X1_VAR03
								''																, ; //X1_DEF03
								''																, ; //X1_DEFSPA3
								''																, ; //X1_DEFENG3
								''																, ; //X1_CNT03
								''																, ; //X1_VAR04
								''																, ; //X1_DEF04
								''																, ; //X1_DEFSPA4
								''																, ; //X1_DEFENG4
								''																, ; //X1_CNT04
								''																, ; //X1_VAR05
								''																, ; //X1_DEF05
								''																, ; //X1_DEFSPA5
								''																, ; //X1_DEFENG5
								''																, ; //X1_CNT05
								''																, ; //X1_F3
								''																, ; //X1_PYME
								''																, ; //X1_GRPSXG
								'Documentos con serie mayor o igual a esta'							, ; //X1_HELP
								''																} ) //X1_PICTURE
				EndIf

				SX1->(dbselectarea("SX1"))
				SX1->(DbGoTop())
				SX1->(DbSetOrder(1))
				If  !SX1->(dbseek(PADR("MATA459",10)+"04"))
					aAdd( aSX1Cpos, {'MATA459'															, ; //X1_GRUPO
								'04'																, ; //X1_ORDEM
								'¿A Serie?'														, ; //X1_PERGUNT
								'¿A Serie?'														, ; //X1_PERSPA
								'¿A Serie?'														, ; //X1_PERENG
								'MV_CH0'															, ; //X1_VARIAVL
								'C'																, ; //X1_TIPO
								3																, ; //X1_TAMANHO
								0																, ; //X1_DECIMAL
								0																, ; //X1_PRESEL
								'G'																, ; //X1_GSC
								'naovazio()'														, ; //X1_VALID
								'MV_PAR04'														, ; //X1_VAR01
								''																, ; //X1_DEF01
								''																, ; //X1_DEFSPA1
								''																, ; //X1_DEFENG1
								'ZZZ'															, ; //X1_CNT01
								''																, ; //X1_VAR02
								''																, ; //X1_DEF02
								''																, ; //X1_DEFSPA2
								''																, ; //X1_DEFENG2
								''																, ; //X1_CNT02
								''																, ; //X1_VAR03
								''																, ; //X1_DEF03
								''																, ; //X1_DEFSPA3
								''																, ; //X1_DEFENG3
								''																, ; //X1_CNT03
								''																, ; //X1_VAR04
								''																, ; //X1_DEF04
								''																, ; //X1_DEFSPA4
								''																, ; //X1_DEFENG4
								''																, ; //X1_CNT04
								''																, ; //X1_VAR05
								''																, ; //X1_DEF05
								''																, ; //X1_DEFSPA5
								''																, ; //X1_DEFENG5
								''																, ; //X1_CNT05
								''																, ; //X1_F3
								''																, ; //X1_PYME
								''																, ; //X1_GRPSXG
								'Documentos con serie menor o igual a esta'							, ; //X1_HELP
								''																} ) //X1_PICTURE
				EndIf

				SX1->(dbselectarea("SX1"))
				SX1->(DbGoTop())
				SX1->(DbSetOrder(1))
				If  !SX1->(dbseek(PADR("MATA459",10)+"05"))
					aAdd( aSX1Cpos, {'MATA459'															, ; //X1_GRUPO
								'05'																, ; //X1_ORDEM
								'¿De Proveedor?'													, ; //X1_PERGUNT
								'¿De Proveedor?'													, ; //X1_PERSPA
								'¿De Proveedor?'													, ; //X1_PERENG
								'MV_CH0'															, ; //X1_VARIAVL
								'C'																, ; //X1_TIPO
								6																, ; //X1_TAMANHO
								0																, ; //X1_DECIMAL
								0																, ; //X1_PRESEL
								'G'																, ; //X1_GSC
								''																, ; //X1_VALID
								'MV_PAR05'														, ; //X1_VAR01
								''																, ; //X1_DEF01
								''																, ; //X1_DEFSPA1
								''																, ; //X1_DEFENG1
								''																, ; //X1_CNT01
								''																, ; //X1_VAR02
								''																, ; //X1_DEF02
								''																, ; //X1_DEFSPA2
								''																, ; //X1_DEFENG2
								''																, ; //X1_CNT02
								''																, ; //X1_VAR03
								''																, ; //X1_DEF03
								''																, ; //X1_DEFSPA3
								''																, ; //X1_DEFENG3
								''																, ; //X1_CNT03
								''																, ; //X1_VAR04
								''																, ; //X1_DEF04
								''																, ; //X1_DEFSPA4
								''																, ; //X1_DEFENG4
								''																, ; //X1_CNT04
								''																, ; //X1_VAR05
								''																, ; //X1_DEF05
								''																, ; //X1_DEFSPA5
								''																, ; //X1_DEFENG5
								''																, ; //X1_CNT05
								'SA2'															, ; //X1_F3
								''																, ; //X1_PYME
								''																, ; //X1_GRPSXG
								'Documentos con codigo de proveedor mayor o igual a este'				, ; //X1_HELP
								''																} ) //X1_PICTURE
				EndIf

				SX1->(dbselectarea("SX1"))
				SX1->(DbGoTop())
				SX1->(DbSetOrder(1))
				If  !SX1->(dbseek(PADR("MATA459",10)+"06"))
					aAdd( aSX1Cpos, {'MATA459'															, ; //X1_GRUPO
								'06'																, ; //X1_ORDEM
								'¿A Proveedor?'													, ; //X1_PERGUNT
								'¿A Proveedor?'													, ; //X1_PERSPA
								'¿A Proveedor?'													, ; //X1_PERENG
								'MV_CH0'															, ; //X1_VARIAVL
								'C'																, ; //X1_TIPO
								6																, ; //X1_TAMANHO
								0																, ; //X1_DECIMAL
								0																, ; //X1_PRESEL
								'G'																, ; //X1_GSC
								'naovazio()'														, ; //X1_VALID
								'MV_PAR06'														, ; //X1_VAR01
								''																, ; //X1_DEF01
								''																, ; //X1_DEFSPA1
								''																, ; //X1_DEFENG1
								'ZZZZZZ'															, ; //X1_CNT01
								''																, ; //X1_VAR02
								''																, ; //X1_DEF02
								''																, ; //X1_DEFSPA2
								''																, ; //X1_DEFENG2
								''																, ; //X1_CNT02
								''																, ; //X1_VAR03
								''																, ; //X1_DEF03
								''																, ; //X1_DEFSPA3
								''																, ; //X1_DEFENG3
								''																, ; //X1_CNT03
								''																, ; //X1_VAR04
								''																, ; //X1_DEF04
								''																, ; //X1_DEFSPA4
								''																, ; //X1_DEFENG4
								''																, ; //X1_CNT04
								''																, ; //X1_VAR05
								''																, ; //X1_DEF05
								''																, ; //X1_DEFSPA5
								''																, ; //X1_DEFENG5
								''																, ; //X1_CNT05
								'SA2'															, ; //X1_F3
								''																, ; //X1_PYME
								''																, ; //X1_GRPSXG
								'Documentos con codigo de proveedor menor o igual a este'				, ; //X1_HELP
								''																} ) //X1_PICTURE
				EndIf

				SX1->(dbselectarea("SX1"))
				SX1->(DbGoTop())
				SX1->(DbSetOrder(1))
				If  !SX1->(dbseek(PADR("MATA459",10)+"07"))
					aAdd( aSX1Cpos, {'MATA459'															, ; //X1_GRUPO
								'07'																, ; //X1_ORDEM
								'¿De Tienda?'														, ; //X1_PERGUNT
								'¿De Tienda?'														, ; //X1_PERSPA
								'¿De Tienda?'														, ; //X1_PERENG
								'MV_CH0'															, ; //X1_VARIAVL
								'C'																, ; //X1_TIPO
								2																, ; //X1_TAMANHO
								0																, ; //X1_DECIMAL
								0																, ; //X1_PRESEL
								'G'																, ; //X1_GSC
								''																, ; //X1_VALID
								'MV_PAR07'														, ; //X1_VAR01
								''																, ; //X1_DEF01
								''																, ; //X1_DEFSPA1
								''																, ; //X1_DEFENG1
								''																, ; //X1_CNT01
								''																, ; //X1_VAR02
								''																, ; //X1_DEF02
								''																, ; //X1_DEFSPA2
								''																, ; //X1_DEFENG2
								''																, ; //X1_CNT02
								''																, ; //X1_VAR03
								''																, ; //X1_DEF03
								''																, ; //X1_DEFSPA3
								''																, ; //X1_DEFENG3
								''																, ; //X1_CNT03
								''																, ; //X1_VAR04
								''																, ; //X1_DEF04
								''																, ; //X1_DEFSPA4
								''																, ; //X1_DEFENG4
								''																, ; //X1_CNT04
								''																, ; //X1_VAR05
								''																, ; //X1_DEF05
								''																, ; //X1_DEFSPA5
								''																, ; //X1_DEFENG5
								''																, ; //X1_CNT05
								''																, ; //X1_F3
								''																, ; //X1_PYME
								''																, ; //X1_GRPSXG
								'Documentos con codigo de tienda mayor o igual a este'					, ; //X1_HELP
								''																} ) //X1_PICTURE
				EndIf

				SX1->(dbselectarea("SX1"))
				SX1->(DbGoTop())
				SX1->(DbSetOrder(1))
				If  !SX1->(dbseek(PADR("MATA459",10)+"08"))
					aAdd( aSX1Cpos, {'MATA459'															, ; //X1_GRUPO
								'08'																, ; //X1_ORDEM
								'¿A Tienda?'														, ; //X1_PERGUNT
								'¿A Tienda?'														, ; //X1_PERSPA
								'¿A Tienda?'														, ; //X1_PERENG
								'MV_CH0'															, ; //X1_VARIAVL
								'C'																, ; //X1_TIPO
								2																, ; //X1_TAMANHO
								0																, ; //X1_DECIMAL
								0																, ; //X1_PRESEL
								'G'																, ; //X1_GSC
								'naovazio()'														, ; //X1_VALID
								'MV_PAR08'														, ; //X1_VAR01
								''																, ; //X1_DEF01
								''																, ; //X1_DEFSPA1
								''																, ; //X1_DEFENG1
								'ZZ'																, ; //X1_CNT01
								''																, ; //X1_VAR02
								''																, ; //X1_DEF02
								''																, ; //X1_DEFSPA2
								''																, ; //X1_DEFENG2
								''																, ; //X1_CNT02
								''																, ; //X1_VAR03
								''																, ; //X1_DEF03
								''																, ; //X1_DEFSPA3
								''																, ; //X1_DEFENG3
								''																, ; //X1_CNT03
								''																, ; //X1_VAR04
								''																, ; //X1_DEF04
								''																, ; //X1_DEFSPA4
								''																, ; //X1_DEFENG4
								''																, ; //X1_CNT04
								''																, ; //X1_VAR05
								''																, ; //X1_DEF05
								''																, ; //X1_DEFSPA5
								''																, ; //X1_DEFENG5
								''																, ; //X1_CNT05
								''																, ; //X1_F3
								''																, ; //X1_PYME
								''																, ; //X1_GRPSXG
								'Documentos con codigo de tienda menor o igual a este'					, ; //X1_HELP
								''																} ) //X1_PICTURE
				EndIf

				SX1->(dbselectarea("SX1"))
				SX1->(DbGoTop())
				SX1->(DbSetOrder(1))
				If  !SX1->(dbseek(PADR("MATA459",10)+"09"))
					aAdd( aSX1Cpos, {'MATA459'															, ; //X1_GRUPO
								'09'																, ; //X1_ORDEM
								'¿De Fecha?'														, ; //X1_PERGUNT
								'¿De Fecha?'														, ; //X1_PERSPA
								'¿De Fecha?'														, ; //X1_PERENG
								'MV_CH0'															, ; //X1_VARIAVL
								'D'																, ; //X1_TIPO
								8																, ; //X1_TAMANHO
								0																, ; //X1_DECIMAL
								0																, ; //X1_PRESEL
								'G'																, ; //X1_GSC
								''																, ; //X1_VALID
								'MV_PAR09'														, ; //X1_VAR01
								''																, ; //X1_DEF01
								''																, ; //X1_DEFSPA1
								''																, ; //X1_DEFENG1
								''																, ; //X1_CNT01
								''																, ; //X1_VAR02
								''																, ; //X1_DEF02
								''																, ; //X1_DEFSPA2
								''																, ; //X1_DEFENG2
								''																, ; //X1_CNT02
								''																, ; //X1_VAR03
								''																, ; //X1_DEF03
								''																, ; //X1_DEFSPA3
								''																, ; //X1_DEFENG3
								''																, ; //X1_CNT03
								''																, ; //X1_VAR04
								''																, ; //X1_DEF04
								''																, ; //X1_DEFSPA4
								''																, ; //X1_DEFENG4
								''																, ; //X1_CNT04
								''																, ; //X1_VAR05
								''																, ; //X1_DEF05
								''																, ; //X1_DEFSPA5
								''																, ; //X1_DEFENG5
								''																, ; //X1_CNT05
								''																, ; //X1_F3
								''																, ; //X1_PYME
								''																, ; //X1_GRPSXG
								'Documentos con fecha de emision mayor o igual a esta fecha'			, ; //X1_HELP
								''																} ) //X1_PICTURE
				EndIf

				SX1->(dbselectarea("SX1"))
				SX1->(DbGoTop())
				SX1->(DbSetOrder(1))
				If  !SX1->(dbseek(PADR("MATA459",10)+"10"))
					aAdd( aSX1Cpos, {'MATA459'															, ; //X1_GRUPO
								'10'																, ; //X1_ORDEM
								'¿A Fecha?'														, ; //X1_PERGUNT
								'¿A Fecha?'														, ; //X1_PERSPA
								'¿A Fecha?'														, ; //X1_PERENG
								'MV_CH1'															, ; //X1_VARIAVL
								'D'																, ; //X1_TIPO
								8																, ; //X1_TAMANHO
								0																, ; //X1_DECIMAL
								0																, ; //X1_PRESEL
								'G'																, ; //X1_GSC
								'Naovazio() .AND. MV_PAR10 >=  MV_PAR09'								, ; //X1_VALID
								'MV_PAR10'														, ; //X1_VAR01
								''																, ; //X1_DEF01
								''																, ; //X1_DEFSPA1
								''																, ; //X1_DEFENG1
								'20140402'														, ; //X1_CNT01
								''																, ; //X1_VAR02
								''																, ; //X1_DEF02
								''																, ; //X1_DEFSPA2
								''																, ; //X1_DEFENG2
								''																, ; //X1_CNT02
								''																, ; //X1_VAR03
								''																, ; //X1_DEF03
								''																, ; //X1_DEFSPA3
								''																, ; //X1_DEFENG3
								''																, ; //X1_CNT03
								''																, ; //X1_VAR04
								''																, ; //X1_DEF04
								''																, ; //X1_DEFSPA4
								''																, ; //X1_DEFENG4
								''																, ; //X1_CNT04
								''																, ; //X1_VAR05
								''																, ; //X1_DEF05
								''																, ; //X1_DEFSPA5
								''																, ; //X1_DEFENG5
								''																, ; //X1_CNT05
								''																, ; //X1_F3
								''																, ; //X1_PYME
								''																, ; //X1_GRPSXG
								'Documentos con fecha de emision menor o igual a esta fecha'			, ; //X1_HELP
								''																} )//X1_PICTURE
				EndIf

			EndIf

			If ( cAtu == "02" )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Campos nuevos en Encabezado de Fact. de Entrada  (SF1) 	F1_UUID, F1_FECTIMB y F1_TIMBRE       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//F1_UUID
				nOrden		:= ProxOrdem("SF1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1  100 -> A0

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
									"€€€€€€€€€€€€€€"	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þÀ",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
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
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0
					aAdd(aSX3Cpos,{	"SF1"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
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
									"€€€€€€€€€€€€€€"	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þÀ",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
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
					AADD(aHelpPor,"Fecha de timbrado CFDi")
					AADD(aHelpSpa,"Fecha de timbrado CFDi")
					AADD(aHelpEng,"Fecha de timbrado CFDi")

					PutSX1Help("P"+"F1_FECTIMB", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				//F1_TIMBRE
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_TIMBRE",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{	"SF1"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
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
									"€€€€€€€€€€€€€€"	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þÀ",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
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
					AADD(aHelpPor,"Certificado del SAT")
					AADD(aHelpSpa,"Certificado del SAT")
					AADD(aHelpEng,"Certificado del SAT")

					PutSX1Help("P"+"F1_TIMBRE", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

                //F1_RUTDOC
            	SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_RUTDOC",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{	"SF1"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"F1_RUTDOC"	,;					// X3_CAMPO
									"M"			,;					// X3_TIPO
									10			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Ruta Docto."	,;				// X3_TITULO
									"Ruta Docto."	,;				// X3_TITSPA
									"Ruta Docto."	,; 			    // X3_TITENG
									"Ruta del documento anexo",;	// X3_DESCRIC
									"Ruta del documento anexo",;	// X3_DESCSPA
									"Ruta del documento anexo",;	// X3_DESCENG
									""		,;						// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€"	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þÀ",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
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
					AADD(aHelpPor,"Ruta del documento anexo")
					AADD(aHelpSpa,"Ruta del documento anexo")
					AADD(aHelpEng,"Ruta del documento anexo")

					PutSX1Help("P"+"FI_RUTDOC", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				If !RETORDEM("SF1","F1_FILIAL+F1_UUID") > 1

					nOrden		:= ProxOrdemSIX("SF1") //Buscar el siguiente consecutivo para agregar Indices
					aOrden[1,1] := If(nOrden >= 10, CHR(65 + (nOrden-10)) ,CHR(49 + (nOrden - 1)))

					aadd(aSiXCpos,{"SF1",;								//"INDICE"
						   			aOrden[1,1],;									//"ORDEM"
						   			"F1_FILIAL+F1_UUID",;			//"CHAVE"
						   			"Filial + Folio fiscal" ,;					//"DESCRICAO"
						   			"Filial + Folio fiscal",;					//"DESCSPA"
						   			"Filial + Folio fiscal",;					//"DESCENG"
						   			"U",;									//"PROPRI"
						   			"",;									//"F3"
						   			"",;									//"NICKNAME"
						   			"S"})									//"SHOWPESQ"
				EndIf

				dbSelectArea("SX6")
        		dbSetOrder(1)
        		If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_XMLPRO"))
        			aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;			// "X6_FIL"
        				"MV_XMLPRO",;									// "X6_VAR"
        				"C",;										// "X6_TIPO"
        				"Directorio donde se ubican la factura de los ",;		// "X6_DESCRIC"
        				"Directorio donde se ubican la factura de los ",;		// "X6_DSCSPA"
        				"Directorio donde se ubican la factura de los ",;		// "X6_DSCENG"
        				"proveedores en formato XML",;						// "X6_DESC2"
        				"proveedores en formato XML",;						// "X6_DSCSPA2"
        				"proveedores en formato XML",;						// "X6_DSCENG2"
        				"",;											// "X6_DESC3"
        				"",;											// "X6_DSCSPA3"
        				"",;											// "X6_DSCENG3"
        				"\FACXML",;									// "X6_CONTEUD"
        				"\FACXML",;									// "X6_CONTSPA"
        				"\FACXML",;									// "X6_CONTENG"
        				"U",;											// "X6_PROPRI"
        				""})											// "X6_PYME"
				Endif

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek(PADR("UUID",6)+"101RE"))
					aAdd( aSXBCpos, {'UUID', ; 						//XB_ALIAS
								'1', ; 							//XB_TIPO
								'01', ; 							//XB_SEQ
								'RE', ; 							//XB_COLUNA
								'Folio Fiscal', ; 							//XB_DESCRI
								'Folio Fiscal', ; 							//XB_DESCSPA
								'Folio Fiscal', ; 							//XB_DESCENG
								'SF1'} ) 					//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek(PADR("UUID",6)+"20101"))
					aAdd( aSXBCpos, {'UUID', ; 					//XB_ALIAS
								'2', ; 							//XB_TIPO
								'01', ; 							//XB_SEQ
								'01', ; 							//XB_COLUNA
								'', ; 							//XB_DESCRI
								'', ; 							//XB_DESCSPA
								'', ; 							//XB_DESCENG
								'F3_UUID()'} ) 					//XB_CONTEM
				EndIf

				SXB->(dbselectarea("SXB"))
				SXB->(DbGoTop())
				SXB->(DbSetOrder(1))
				If  !SXB->(dbseek(PADR("UUID",6)+"501"))
					aAdd( aSXBCpos, {'UUID', ; 					//XB_ALIAS
								'5', ; 							//XB_TIPO
								'01', ; 							//XB_SEQ
								'', ; 							//XB_COLUNA
								'', ; 							//XB_DESCRI
								'', ; 							//XB_DESCSPA
								'', ; 							//XB_DESCENG
								'M->F1_UUID'} ) 					//XB_CONTEM
				EndIf

				//Disparadores
				// Campo F1_FORNECE
				SX7->(dbselectarea("SX7"))
				SX7->(DbGoTop())
				SX7->(DbSetOrder(1))
				If  !SX7->(dbseek(PADR("F1_FORNECE",10)+"001"))
					aAdd(aSX7Cpos,{"F1_FORNECE"      ,;				// X7_CAMPO
								"001"					,;			// X7_SEQUENC
								"M->F1_TIMBRE:=''",;					// X7_REGRA
								"F1_TIMBRE"     		,;				// X7_CDOMIN
								"P"           		,;			// X7_TIPO
								"N"           		,;			// X7_SEEK
								""						,;		// X7_ALIAS
								0						,;		// X7_ORDEM
								"",;								// X7_CHAVE
								""						,;		// X7_CONDIC
								"U"} )							// X7_PROPRI

					aAdd(aSX7Cpos,{"F1_FORNECE"      ,;					// X7_CAMPO
								"002"			,;				// X7_SEQUENC
								"M->F1_UUID:=''",;					// X7_REGRA
								"F1_UUID"     		,;			// X7_CDOMIN
								"P"           		,;			// X7_TIPO
								"N"           		,;			// X7_SEEK
								""						,;		// X7_ALIAS
								0						,;		// X7_ORDEM
								"",;								// X7_CHAVE
								""						,;		// X7_CONDIC
								"U"} )							// X7_PROPRI

					aAdd(aSX7Cpos,{"F1_FORNECE"      ,;				// X7_CAMPO
								"003"			,;				// X7_SEQUENC
								"M->F1_FECTIMB:=CTOD('/ /')",;			// X7_REGRA
								"F1_FECTIMB"     		,;			// X7_CDOMIN
								"P"           		,;			// X7_TIPO
								"N"           		,;			// X7_SEEK
								""						,;		// X7_ALIAS
								0						,;		// X7_ORDEM
								"",;								// X7_CHAVE
								""						,;		// X7_CONDIC
								"U"} )							// X7_PROPRI

					aAdd(aSX7Cpos,{"F1_LOJA"      ,;				// X7_CAMPO
								"001"					,;			// X7_SEQUENC
								"M->F1_TIMBRE:=''",;					// X7_REGRA
								"F1_TIMBRE"     		,;				// X7_CDOMIN
								"P"           		,;			// X7_TIPO
								"N"           		,;			// X7_SEEK
								""						,;		// X7_ALIAS
								0						,;		// X7_ORDEM
								"",;								// X7_CHAVE
								""						,;		// X7_CONDIC
								"U"} )							// X7_PROPRI

					aAdd(aSX7Cpos,{"F1_LOJA"      ,;					// X7_CAMPO
								"002"			,;				// X7_SEQUENC
								"M->F1_UUID:=''",;					// X7_REGRA
								"F1_UUID"     		,;			// X7_CDOMIN
								"P"           		,;			// X7_TIPO
								"N"           		,;			// X7_SEEK
								""						,;		// X7_ALIAS
								0						,;		// X7_ORDEM
								"",;								// X7_CHAVE
								""						,;		// X7_CONDIC
								"U"} )							// X7_PROPRI

					aAdd(aSX7Cpos,{"F1_LOJA"      ,;				// X7_CAMPO
								"003"			,;				// X7_SEQUENC
								"M->F1_FECTIMB:=CTOD('/ /')",;			// X7_REGRA
								"F1_FECTIMB"     		,;			// X7_CDOMIN
								"P"           		,;			// X7_TIPO
								"N"           		,;			// X7_SEEK
								""						,;		// X7_ALIAS
								0						,;		// X7_ORDEM
								"",;								// X7_CHAVE
								""						,;		// X7_CONDIC
								"U"} )							// X7_PROPRI
				EndIf

	        EndIf

			if ( cAtu == "03" )
				CreaInd()
			Endif

			if ( cAtu == "04" )//Factura de Entrada Anticipos

				_lFMx := .T.
				nOrden		:= ProxOrdem("SF1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1  100 -> A0
				 //F1_VALADI
            	SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_VALADI",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{	"SF1"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"F1_VALADI"	,;					// X3_CAMPO
									"N"			,;						// X3_TIPO
									16			,;						// X3_TAMANHO
									2			,;						// X3_DECIMAL
									"Adiantamento"	,;				// X3_TITULO
									"Anticipo"	,;						// X3_TITSPA
									"Advance"	,; 			    		// X3_TITENG
									"Valor de Adiantamento",;	// X3_DESCRIC
									"Valor de Anticipo",;		// X3_DESCSPA
									"Advance Value",;				// X3_DESCENG
									"@E 9,999,999,999,999.99",;	// X3_PICTURE
									""			,;					// X3_VALID
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),; //X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									0	,;							// X3_NIVEL
								   Chr(254) + Chr(192),; 		//X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									"U"	,; 							//X3_PROPRI
									"N",; 							//X3_BROWSE
									"A"	,; 							//X3_VISUAL
									"R"	,; 							//X3_CONTEXT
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
					AADD(aHelpSpa,"Valor total del anticipo")
					AADD(aHelpSpa,"vinculado afactura de  .")
					AADD(aHelpSpa,"anticipo.")
					aHelpPor	:= aclone(aHelpSpa)
					aHelpEng := aclone(aHelpSpa)

					PutSX1Help("P"+"F1_VALADI", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				EndIf
				nOrden		:= ProxOrdem("SD1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SD1  100 -> A0
				 //D1_VALADI
            	SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("D1_VALADI",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{	"SD1"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"D1_VALADI"	,;					// X3_CAMPO
									"N"			,;						// X3_TIPO
									16			,;						// X3_TAMANHO
									2			,;						// X3_DECIMAL
									"Adiantamento"	,;				// X3_TITULO
									"Anticipo"	,;						// X3_TITSPA
									"Advance"	,; 			    		// X3_TITENG
									"Valor de Adiantamento",;	// X3_DESCRIC
									"Valor de Anticipo",;		// X3_DESCSPA
									"Advance Value",;				// X3_DESCENG
									"@E 9,999,999,999,999.99",;	// X3_PICTURE
									'LxVldItAnt() .AND. MaFisRef("IT_ADIANT","MT100",M->D1_VALADI)',; //X3_VALID
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									0	,;							// X3_NIVEL
								   Chr(254) + Chr(192),; 		//X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									"U"	,; 							//X3_PROPRI
									"N"	,; 							//X3_BROWSE
									"A"	,; 							//X3_VISUAL
									"R",; 							//X3_CONTEXT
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
					AADD(aHelpSpa,"Valor del Anticipo      ")
					AADD(aHelpSpa,"vinculado al item de la ")
					AADD(aHelpSpa,"Factura de Anticipo .")
					aHelpPor	:= aclone(aHelpSpa)
					aHelpEng := aclone(aHelpSpa)

					PutSX1Help("P"+"D1_VALADI", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				EndIf
				//SX1 MT101N
				SX1->(dbselectarea("SX1"))
				SX1->(DbGoTop())
				SX1->(DbSetOrder(1))
				//If  !SX1->(dbseek(PADR("MT101N",10)+"01"))
					aAdd( aSX1Cpos, {'MT101N'												, ; //X1_GRUPO
								'01'															, ; //X1_ORDEM
								'Tipo de nota ?'												, ; //X1_PERGUNT
								'¿Tipo de factura ?'											, ; //X1_PERSPA
								'Invoice type ?'												, ; //X1_PERENG
								'MV_CH0'														, ; //X1_VARIAVL
								'N'																, ; //X1_TIPO
								1																, ; //X1_TAMANHO
								0																, ; //X1_DECIMAL
								1																, ; //X1_PRESEL
								'C'																, ; //X1_GSC
								''																, ; //X1_VALID
								'MV_PAR01'														, ; //X1_VAR01
								'Normal'														, ; //X1_DEF01
								'Normal'														, ; //X1_DEFSPA1
								'Normal'														, ; //X1_DEFENG1
								''																, ; //X1_CNT01
								''																, ; //X1_VAR02
								'Benef.'														, ; //X1_DEF02
								'Benef.'														, ; //X1_DEFSPA2
								'Benef.'														, ; //X1_DEFENG2
								''																, ; //X1_CNT02
								''																, ; //X1_VAR03
								'Despesas Imp.'												, ; //X1_DEF03
								'Gastos Import.'												, ; //X1_DEFSPA3
								'Imp. Expenses'												, ; //X1_DEFENG3
								''																, ; //X1_CNT03
								''																, ; //X1_VAR04
								'Conhec. frete'												, ; //X1_DEF04
								'Conoc. flete'												, ; //X1_DEFSPA4
								'Waybill'														, ; //X1_DEFENG4
								''																, ; //X1_CNT04
								''																, ; //X1_VAR05
								'Adiantamento'												, ; //X1_DEF05
								'Anticipo'														, ; //X1_DEFSPA5
								'Advance'														, ; //X1_DEFENG5
								''																, ; //X1_CNT05
								''																, ; //X1_F3
								''																, ; //X1_PYME
								''																, ; //X1_GRPSXG
								'Indicar si la factura que sera digitada es Normal, de Beneficiacion, de Gastos de Importación o de flete', ; //X1_HELP
								''																} ) //X1_PICTURE
				//EndIf

			Endif
		Case cPaisLoc == "ARG"
			If ( cAtu == "01" )
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If SX3->(dbseek(PADR("D2_RATEIO",10)))
					RecLock("SX3",.F.)
						Replace X3_VALID With "Pertence('12').And.NCPRATCC(M->D2_RATEIO)"
					MsUnLock()
				EndIf
			EndIf
		End Case

	RestArea(aArea)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CreaInd   ºAutor  ³Alex Hernandez      º Data ³ 04/11/15    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica si existe el indice y si no lo crea para la tabla  º±±
±±º          ³SA5, Indice A5_FILIAL + A5_FORNECE + A5_LOJA + A5_CODPRF.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SigaCom                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CreaInd
	Local nOrden := 0
	Local aOrden := {{0,""}}

	If !RETORDEM("SA5","A5_FILIAL+A5_FORNECE+A5_LOJA+A5_CODPRF") > 1

		nOrden		:= ProxOrdemSIX("SA5") //Buscar el siguiente consecutivo para agregar Indices
		aOrden[1,1] := If(nOrden >= 10, CHR(65 + (nOrden-10)) ,CHR(49 + (nOrden - 1)))

		aadd(aSiXCpos,{"SA5",;                                                //"INDICE"
			  			aOrden[1,1],;                                           //"ORDEM"
			   			"A5_FILIAL + A5_FORNECE + A5_LOJA + A5_CODPRF",;        //"CHAVE"
			   			"Proveedor + Tienda + Codprod.prov"  ,;                 //"DESCRICAO"
			   			"Proveedor + Tienda + Codprod.prov"  ,;                 //"DESCSPA"
			   			"Proveedor + Tienda + Codprod.prov"  ,;                 //"DESCENG"
			   			"U",;                                                   //"PROPRI"
			   			"" ,;                                                   //"F3"
			  			"" ,;                                                   //"NICKNAME"
			   			"S"})                                                   //"SHOWPESQ"

			 cTexto+="Se creo el indice A5_FILIAL + A5_FORNECE + A5_LOJA + A5_CODPRF" + CHR(13) + CHR(10)
	EndIf

	If  !SX3->(dbseek(PADR("A2_ADDENDA",6)))
					nOrden		:= ProxOrdem("SA2") //Buscar el siguiente consecutivo para agregar los campos a la tabla Sa5
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{	"SA2"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"A2_ADDENDA",;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									6			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Cod Addenda",;				// X3_TITULO
									"Cod Addenda",;				// X3_TITSPA
									"Cod Addenda",; 			    // X3_TITENG
									"Cod Addenda",;		// X3_DESCRIC
									"Cod Addenda",;		// X3_DESCSPA
									"Cod Addenda",;		// X3_DESCENG
									""			,;					// X3_PICTURE
									"IF (!EMPTY(M->A2_ADDENDA),ExistCpo('CPR'),.T.)",;// X3_VALID
									"€€€€€€€€€€€€€€"	,;			// X3_USADO
									""	,;							// X3_RELACAO
									"CPR"	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þÀ",;							// X3_RESERV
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
					AADD(aHelpPor,"Codigo de adenda de acuerdo a la opción de Configuracion de Adenda por Proveedor")
					AADD(aHelpSpa,"Codigo de adenda de acuerdo a la opción de Configuracion de Adenda por Proveedor")
					AADD(aHelpEng,"Codigo de adenda de acuerdo a la opción de Configuracion de Adenda por Proveedor")

					PutSX1Help("P"+"A2_ADDENDA", aHelpPor,aHelpEng,aHelpSpa)
					 cTexto+="Se creo el campo A2_DDENDA" + CHR(13) + CHR(10)
				Endif
				SX1->(DBSETORDER(1))
				IF SX1->(DBSEEK("MATA458   "+'02'))
				   SX1->(RECLOCK("SX1",.F.))
				   SX1->(DBDELETE())
				   SX1->(UNLOCK())
				   cTexto+="Se borro el parametro 02 de la pregunta MATA458" + CHR(13) + CHR(10)
				ENDIF
				IF SX1->(DBSEEK("MATA458   "+'03'))
				   SX1->(RECLOCK("SX1",.F.))
				   SX1->(DBDELETE())
				   SX1->(UNLOCK())
				   cTexto+="Se borro el parametro 03 de la pregunta MATA458" + CHR(13) + CHR(10)
				ENDIF







Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdem ºAutor  ³Laura Medina        º Data ³ 15/04/15    º±±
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
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdemSIX ºAutor  ³Luis Samaniego   º Data ³  24/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a proxima orden en la SIX para la creación de nue- º±±
±±º          ³vos Indices.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGACTB                                                     º±±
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
