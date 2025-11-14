#INCLUDE "PROTHEUS.CH"
#INCLUDE "FISA088.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FISA088    ³ Autor ³ Mayra.Camargo             ³ Data ³ 21/04/14   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Generación de informacion para DIOT                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FISA088()                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS        ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Jonathan Glz³25/09/17³TSSERMI01-142³Se migran todos los cambios pendientes de  ³±±
±±³            ³        ³             ³version 12.1.07 .                          ³±±
±±³LuisEnriquez³12/12/17³DMINA-378    ³Defecto DMINA-1338 Se modifica la funcion  ³±±
±±³            ³        ³             ³FS88ImpOP para llenar en arreglo aDocums el³±±
±±³            ³        ³             ³tipo y fecha de datos de tabla SEK. (MEX)  ³±±
±±³Alf. Medrano³17/05/18³DMINA-2612   ³En Fun TodoOk agrega Valid para Filial Null³±±
±±³            ³        ³             ³En F088GERA se inicializan Variab(array) de³±±
±±³            ³        ³             ³Pagos por cada Filial procesada. se Utiliza³±± 
±±³            ³        ³             ³Xfilial para asignar filiales a CDX y CE8. ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FISA088
Local aGetArea  := GetArea()
Local aSays     := { }
Local aButtons  := { }
Local nOpca     := 0
Local cPerg     := "FISA088"
Local cCadastro := STR0001 // "Generación de la Declaración Informativa de Operaciones con Terceros"

Private cMes    := ''
Private cAnio   := ''
Private cMesAno := ''
Private cSucur  := ''
Private dFecIni := ctod("  /  /  ")
Private dFecFin := ctod("  /  /  ")

	AADD(aSays,STR0002) // "Esta rutina genera la información necesaria para la presentación de  DIOT."
	AADD(aSays,STR0003) // "Después de este proceso, se podrá ejecutar la Generación del Archivo y los Informes"
	AADD(aSays,STR0004) // "necesarios."

	AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|o| nOpca := 1,IF(TodoOK(cPerg),FechaBatch(),nOpca:=0) }} )
	AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

	FormBatch( cCadastro, aSays, aButtons )

	If nOpca == 1 //Ejecuta el proceso
		Processa({|| FS088GERA() },OemToAnsi(STR0005)) //"Procesando..."
	Endif

RestArea(aGetArea)

RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³TodoOK    ºAutor  ³M.Camargo           º Data ³  21/04/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacion de los datos antes de Ejecutar el proceso        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TodoOK(cPerg)
Pergunte(cPerg,.F.)

cMesAno := MV_PAR01
cSucur  := MV_PAR02
cMes    := StrZero(Val(Left(CMESANO,2)),2)
cAnio   := Right(CMESANO,4)
cLisSuc := AllTrim(cSucur)


	If Val(cMes)< 1 .Or. Val(cMes) > 12
		MsgInfo(STR0006) // "El mes debe ser de 1 a 12!"
		Return .f.
	Endif

	If Val(cAnio) < 1900
		Msginfo(STR0007) // "El año debe ser mayor a 1900!"
		Return .f.
	Endif

	If !Empty(cLisSuc)
	    cSucur:=FS088Traduce(cLisSuc)
	Else
		Msginfo(STR0035) // "Seleccione al menos una sucursal "
		Return .f.
	Endif

	dFecIni := Ctod("01/"+ cmes+ "/" +Substr(cAnio,3,2)+"/")
	dFecFin := Ctod(StrZero(f_UltDia(dFecIni),02)+ "/"+cMes+"/"+substr(cAnio,3,2))

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³FS088GERA ºAutor  ³Gpe Santacruz       º Data ³  21/04/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Proceso                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS088GERA
Local cFilCDX := XFILIAL("CDX")
Local cFilCE8 := XFILIAL("CE8")
Local cFilSA2 := XFILIAL("SA2")
Local nTamFil := len(cFilAnt)
Local nx      := 0
Local nk      := 0
Local lInf    := .F.
Local aArrFil := Separa(strtran(cSucur,"'",""),",")

Private _CLISIVAS := ALLTRIM(GETMV("MV_LISIVAS" ))
Private _civaexe  := substr(_CLISIVAS,1,(at(",",_CLISIVAS)-1))
Private _CIMPRET  := ALLTRIM(GETMV("MV_IVARET" )) //Numero de libro fiscal de Impuesto Retenido
Private cIEPS     := SubStr(GetNewPar("MV_IEPS ",""),1,3) //codigo de impuesto del IEPS
Private _cCpoIEP  := ''
Private _cCpoIVC  := ''
Private aPagos    := {}
Private aPgosDIOT := {}
Private aPgoDet   := {}
Private aNCP      := {}
Private aError    := {}
Private lEsImport := EsImporta()
	/*
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³aPgoDet                              ³
	//³                                     ³
	//³1 - Factura                          ³
	//³2 - Serie                            ³
	//³3 - Nunero de parcialidad            ³
	//³4 - Proveedor                        ³
	//³5 - Tienda                           ³
	//³6 - Fecha emision                    ³
	//³7 - Num de OP o docto con que sepago ³
	//³8 - Tipo de documento con que se pago³
	//³9 - Fecha de pago                    ³
	//³10 - Importe de pago                 ³
	//³11 - Tipo de pago                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/
	DBSELECTAREA("CDX")
	DBSELECTAREA("CE8")

	DbSelectArea("SFB")
	DbSetOrder(1) //FB_FILIAL + FB_CODIGO

	SFB->(DbSeek(xFilial("SFB")+"IVC"))
	_cCpoIVC :=  AllTrim(SFB->FB_CPOLVRO)

	SFB->(DbSeek(xFilial("SFB")+cIEPS))
	_cCpoIEP := ALLTRIM(SFB->FB_CPOLVRO)

	ProcRegua(3+len(aArrFil))

	FOR nk:=1 to len(aArrFil)
	 	aPagos		:= {}
		aPgosDIOT 	:= {}
	 	aPgoDet   	:= {}
	 	aNCP 	  	:= {}
		cFilAnt := aArrFil[nk]//StrZero(nk,nTamFil)
		If nk == 1
			IncProc(STR0008 + aArrFil[nk]) // "Limpia movimientos del periodo de la filial : "
			FS088LIMPIA()
		EndIf
		IncProc(STR0009 + aArrFil[nk]) // "Generando Deducciones: "

		FS088DEDUCC()
		IncProc(STR0010 + aArrFil[nk]) // "Calculando proporciones de Deducciones de la filial: "
		FS088SE2()

		IF lEsImport //Si hay modulo de impotacion analiza las facturas de impuestos
			FS88FACIMP()
			FS88EXTRA () //Pedimentos de extraccion por pedimento
		Endif

		IncProc(STR0011+aArrFil[nk]) // "Calculando impuestos de Notas de Credito de la filial: "
		FS088NCP()

		IncProc(STR0012 + aArrFil[nk]) // "Grabando en tablas de la filial: "
		FS088RECPAIS() //Obtiene clave del pais
		dbselectarea("CE8")
		FOR NX:=1 To Len(aPgosDIOT)
			RECLOCK("CE8",.T.)
				CE8->CE8_FILIAL:=XFILIAL("CE8")
				CE8->CE8_MESANO:=cMes+cAnio
				CE8->CE8_NUMDOC:=aPgosDIOT[NX,2]
				CE8->CE8_SERIE :=aPgosDIOT[NX,3]
				CE8->CE8_PARCEL:=aPgosDIOT[NX,4]
				CE8->CE8_PROV  :=aPgosDIOT[NX,5]
				CE8->CE8_TIENDA:=aPgosDIOT[NX,6]
				CE8->CE8_FECDOC:=aPgosDIOT[NX,13]
				CE8->CE8_RFC   :=aPgosDIOT[NX,24]  //OBLIGATORIO SI TIPOTER = 04
				CE8->CE8_IDFISC:=aPgosDIOT[NX,25]
				CE8->CE8_TIPTER:=aPgosDIOT[NX,26]
				CE8->CE8_TIPOPE:=aPgosDIOT[NX,27]
				CE8->CE8_PAIS  :=aPgosDIOT[NX,28] //Obligatorio cuando el tipo de tercero sea igual a: 05
				CE8->CE8_VALTOT:=aPgosDIOT[NX,8]
				CE8->CE8_BI1516:=aPgosDIOT[NX,22]
				CE8->CE8_BASE15:=aPgosDIOT[NX,18]
				CE8->CE8_BA1011:=aPgosDIOT[NX,17]
				CE8->CE8_BASE10:=aPgosDIOT[NX,16]
				CE8->CE8_BA1516:=aPgosDIOT[NX,19]
				CE8->CE8_BI1011:=aPgosDIOT[NX,21]
				CE8->CE8_BASIEX:=aPgosDIOT[NX,20]
				CE8->CE8_BASE0 :=aPgosDIOT[NX,15]
				CE8->CE8_BASEEX:=aPgosDIOT[NX,14]
				CE8->CE8_IVARET:=aPgosDIOT[NX,23]
				CE8->CE8_TIPO  :=aPgosDIOT[NX,29]
				CE8->CE8_IVAPAG:=aPgosDIOT[NX,30]
				CE8->CE8_IVPAGI:=aPgosDIOT[NX,31]
				CE8->CE8_FECREG:=DDATABASE
			CE8->(MSUNLOCK())
			lInf := .T.
		NEXT

		DBSELECTAREA("CDX")
		for nx:=1 to len(aPgoDet)
			RECLOCK("CDX",.T.)
				cdx->CDX_FILIAL	:= XFILIAL("CDX")
				cdx->CDX_MESANO	:=cMes+cAnio
				cdx->CDX_NUMDOC	:=aPgoDet[NX,1]
				cdx->CDX_SERIE 	:=aPgoDet[NX,2]
				cdx->CDX_PARCEL	:=aPgoDet[NX,3]
				cdx->CDX_PROV  	:=aPgoDet[NX,4]
				cdx->CDX_TIENDA	:=aPgoDet[NX,5]
				cdx->CDX_FECEMI	:=aPgoDet[NX,6]
				cdx->CDX_DOCPGO	:=aPgoDet[NX,7]
				cdx->CDX_TIPPGO	:=aPgoDet[NX,8]
				cdx->CDX_FECDOC	:=aPgoDet[NX,9]
				cdx->CDX_IMPPGO	:=aPgoDet[NX,10]
				cdx->CDX_TIPO 	:=aPgoDet[NX,11]
			cdx->(MSUNLOCK())
		next

		FOR NX:=1 To Len(aNCP)
			cRFC := ''
			cID  := ''
			cPai := ''
			cTipT:= ''
			cTipO:= ''

			IF SA2->(DBSEEK(XFILIAL("SA2")+ aNCP[NX,3]+aNCP[NX,4]	))
				cRFC:=SA2->A2_CGC
				cID:=SA2->A2_IDFISCA
				cTipT:=SA2->A2_TIPOTER
				cTipO:=SA2->A2_TPOPER
				cPai:=SA2->A2_PAIS//FS088PAIS(SA2->A2_PAIS)
			endif

			if VldRegistro(aNCP[NX,3]+" "+aNCP[NX,4],cRfc,cID,cTipT,CTipO,CPai)
				DBSELECTAREA("CE8")
				RECLOCK("CE8",.T.)
					CE8->CE8_FILIAL := XFILIAL("CE8")
					CE8->CE8_MESANO := cMes+cAnio
					CE8->CE8_NUMDOC	:= aNCP[NX,1]
					CE8->CE8_SERIE	:= aNCP[NX,2]
					CE8->CE8_PROV	:= aNCP[NX,3]
					CE8->CE8_TIENDA	:= aNCP[NX,4]
					CE8->CE8_FECDOC	:= aNCP[NX,5]
					CE8->CE8_RFC 	:= cRFC   //OBLIGATORIO SI TIPOTER = 04
					CE8->CE8_IDFISC	:= cID
					CE8->CE8_TIPTER	:= cTipT
					CE8->CE8_TIPOPE	:= cTipO
					CE8->CE8_PAIS	:= cPai //Obligatorio cuando el tipo de tercero sea igual a: 05
					CE8->CE8_IVADEV	:= aNCP[NX,6]
					CE8->CE8_FECREG	:= DDATABASE
					CE8->CE8_TIPO 	:= "NCP"
				CE8->(MSUNLOCK())
			endif
		NEXT
	NEXT

	if len(aError)>0
		IF msgyesno(STR0013) // "Errores encotrados, ¿Quiere verificar el LOG?"
			ImprimeLog()
		ENDIF
	elseIf !lInf
		MSGINFO(STR0034) // "No encontro registros para generar información."
	Else
		MSGINFO(STR0014) // "Proceso finalizado sin Errores!"
	endif

Return

Static function VldRegistro(CPrvTda,cRfc,cID,cTipT,CTipO,CPai)
Local lRet:= .t.

	if empty(cRFC) .and. cTipT=='04'
		aadd(aError,{STR0015+CPrvTda+ STR0016}) // "Prov.:"  " El RFC del proveedor esta vacío!"
		lRet:= .f.
	endif
	if empty(cPai) .and. cTipT=='05'
		aadd(aError,{STR0015+CPrvTda+STR0017}) // "Prov.:"  " El Pais del proveedor esta vacío!"
		lRet:= .f.
	endif
	if empty(cTipT)
		aadd(aError,{STR0015+CPrvTda+STR0018}) // " El Tipo proveedore (terceros) esta vacío!"
		lRet:= .f.
	endif
	if empty(cTipO)
		aadd(aError,{STR0015+CPrvTda+STR0019}) // " El Tipo operación esta vacío!"
		lRet:= .f.
	endif

Return .T.//lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FS088LIMPIA  ³Autor ³ Gpe Santacruz        ³Data³21/04/14  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Limpia los movimientos del periodo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FS088GERA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function FS088LIMPIA
Local lRet:= .t.
Local cQueryDel:=''

	dbSelectArea("CDX")

	cQueryDel := "DELETE FROM " + RetSqlName("CDX")
	cQueryDel += " WHERE CDX_FILIAL IN ("+cSucur+") "
	cQueryDel += " AND CDX_MESANO =  '" + cMes+cAnio+"' "

	If (TcSqlExec( cQueryDel ) ) <> 0
		MsgAlert(TcSqlError())
		lRet:= .f.
	Endif

	dbSelectArea("CE8")

	cQueryDel := "DELETE FROM " + RetSqlName("CE8")
	cQueryDel += " WHERE CE8_FILIAL IN ("+cSucur+") "
	cQueryDel += " AND CE8_MESANO =  '" +cMes+ cAnio+"' "

	If (TcSqlExec( cQueryDel ) ) <> 0
		MsgAlert(TcSqlError())
		lRet:= .f.
	Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FS088SE2  	³Autor ³ Gpe Santacruz        ³Data³21/04/14  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ obtiene la parte proporcional pagada respecto al titulo    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ fs088GERA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function FS088SE2
Local nx           := 0
Local nPorcion     := 0
Local nTC          := 0
Local ny           := 0
Local nBase        := 0
Local cIMP         := ''
Local CFILSA2      := xfilial("SA2")
Local CFILRSC      := ''
Local nj           := 0
Local nBasExe      := 0
Local aArea        := getArea()
Local nTamTip      := TamSX3("E2_TIPO")[1]
Local nTamPar      := TamSX3("E2_PARCELA")[1]
Local lImportacion := .f.
Local cFilRSE      := ''
Local cFilSD1      := ''
Local asd1         := {}

	DBSELECTAREA("SA2")
	SA2->(DBSETORDER(1)) //A2_FILIAL + A2_COD + A2_LOJA

	if lEsImport
		cFilRSE:=XFILIAL("RSE")
		cFilSD1:=XFILIAL("SD1")
		CFILRSC:=xfilial("RSC")
		DBSELECTAREA("RSE")
	 	RSE->(DBSETORDER(3)) //RSE_FILIAL + RSE_FACT + RSE_SERIE + RSE_PROV + RSE_TDA
		DBSELECTAREA("RSC") //RSC_FILIAL + RSC_NUMPED
		RSC->(DBSETORDER(1))
	ENDIF

	ProcRegua(len(aPagos)) // Número de registros a procesar
	DBSELECTAREA("SD1")
	SD1->(DBSETORDER(1)) //D1_FILIAL + D1_DOC + D1_SERIE + D1_FORNECE + D1_LOJA + D1_COD + D1_ITEM 

	SE2->(DBSETORDER(6)) //E2_FILIAL + E2_FORNECE + E2_LOJA + E2_PREFIXO + E2_NUM + E2_PARCELA + E2_TIPO
	DBSELECTAREA("SF1")
	SF1->(DBSETORDER(1)) //F1_FILIAL + F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA + F1_TIPO

	For nx:=1 to len(aPagos)
		lImportacion:= .f.
		IF lEsImport
			//Verifica que no sea un pago a una facturas de importacion, Solo si existe el modulo de importaciones Mexico
			IF RSE->(DBSEEK(CFILRSE+aPagos[nx,1]+aPagos[nx,2]+aPagos[nx,4]+aPagos[nx,5]))
				IF RSE->RSE_TIPO $ "1/3" //Si es mercancia o gastos extranjeros
					lImportacion:= .t.
				ENDIF
			ELSE    //Verifica que no sea factura de impuestos
				IF SD1->(DBSEEK(CFILSD1+aPagos[nx,1]+aPagos[nx,2]+aPagos[nx,4]+aPagos[nx,5]))
					IF !EMPTY(SD1->D1_PEDIM)
						IF RSC->(DBSEEK(CFILRSC+SD1->D1_PEDIM))
							IF aPagos[nx,1]+aPagos[nx,2] == RSC->RSC_FACIMP+RSC->RSC_SERIMP
								lImportacion:= .t.
							ENDIF
						ENDIF
					ENDIF
				ENDIF
			ENDIF
		ENDIF

		IF !lImportacion
			SE2->(DBSEEK(XFILIAL("SE2")+aPagos[nx,4]+aPagos[nx,5]+aPagos[nx,2]+aPagos[nx,1]+PADR(aPagos[nx,3],nTamPar," ")+PADR(aPagos[nx,8],nTamTip," ")))
			
				IF SF1->(DBSEEK(XFILIAL("SF1")+aPagos[nx,1]+aPagos[nx,2]+aPagos[nx,4]+aPagos[nx,5]))
					nTC := 1
					IF sf1->f1_MOEDA <> 1
						nTC := sf1->f1_TXMOEDA
					ENDIF
	
					nPorcion := aPagos[nx,6]/(SF1->F1_VALBRUT*nTC)
					cRFC:=''; cID:=''; cTipT:=''; cTipO:=''; cPai:=''
					IF SA2->(DBSEEK(CFILSA2+ aPagos[nx,4]+aPagos[nx,5]	))
						cRFC  := SA2->A2_CGC
						cID   := SA2->A2_IDFISCA
						cTipT := SA2->A2_TIPOTER 
						cTipO := SA2->A2_TPOPER
						cPai  := SA2->A2_PAIS
					ENDIF
	
					//Obtiene las bases e impuestos del detalles de la factura
					asd1:={}
					aExe:={}
					cFILSD1:=xfilial("SD1")
					SD1->(DBSETORDER(1)) //D1_FILIAL + D1_DOC + D1_SERIE + D1_FORNECE + D1_LOJA + D1_COD + D1_ITEM
					SD1->(DbSeek(cFILSD1 + aPagos[nx,1]+aPagos[nx,2]+aPagos[nx,4]+aPagos[nx,5]))
	
					DO WHILE !SD1->(EOF()) .AND. cFILSD1+aPagos[nx,1]+aPagos[nx,2]+aPagos[nx,4]+aPagos[nx,5]==sd1->d1_filial+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA
	
						nTotal := sd1->d1_TOTAL-SD1->D1_VALDESC+SD1->D1_DESPESA+SD1->D1_VALFRE+SD1->D1_SEGURO //*nTC*nPorcion
						cTes   := SD1->D1_TES
						aImpD1 := DefImposto(cTes) //DefImposto ubicada en LOCXNF, Retorna el contenido de cada impuesto de la TES
	
						For ny:=1 to len(aImpD1)
							cImp    := SUBSTR(aImpD1[NY,7],7,1)
							nBase   := &("SD1->D1_"+ aImpD1[ny,7])*nTC*nPorcion
							nValImp := &("SD1->D1_"+ aImpD1[ny,2])*nTC*nPorcion
							nImpImp := &("SD1->D1_"+ aImpD1[ny,8])
							nPosSD1 := Ascan(asd1,{|X| X[1]+X[6] == cImp+'' })
	
							if nPosSD1==0
								AADD(asd1,{cImp,nBase,nValImp,nImpImp,0,''})
							else
								aSD1[nPosSd1,2] += nBase
								aSD1[nPosSd1,3] += nValImp
							endif
						Next
	
						if len(aImpD1)==0 //VerSiExento(cTes)
							cImp    := _civaexe
							nPosSD1 := Ascan(asd1,{|X| X[1]+X[6] == cImp+'E' })
							if nPosSD1 == 0
								AADD(asd1,{cImp,0,0,0,nTotal*nTC*nPorcion,'E'})
							else
								aSD1[nPosSd1,5] += ntotal*nTC*nPorcion
							endif
						ENDIF
	
						SD1->(DBSKIP())
					ENDDO
	
					//Organiza por tipo de impuesto
					for ny:=1 to len(aSD1)
						nBase   := asd1[ny,2]
						nValImp := asd1[ny,3]
						nImpImp := asd1[ny,4]
						cImp    := asd1[ny,1]
	
						IF  ALLTRIM(CIMP) $ _CIMPRET      // RETENCIONES SUBSTR(FB_CODIGO,1,2)=="RI" .Or. FB_CODIGO == "REF"
							nPos := Ascan(aPgosDIOT,{|X| X[1]+X[2]+X[3]+X[4]+X[5]+X[6] == ""+aPagos[nx,1]+aPagos[nx,2]+aPagos[nx,3]+aPagos[nx,4]+aPagos[nx,5] })
							if npos == 0
								AADD(aPgosDIOT,{"",aPagos[nx,1],aPagos[nx,2],aPagos[nx,3],aPagos[nx,4],aPagos[nx,5],aPagos[nx,7],nBase,aPagos[nx,8],aPagos[nx,9],aPagos[nx,10],aPagos[nx,11],se2->e2_Emissao,0,0,0,0,0,0,0,0,0,0,cRFC,cID,cTipT,cTipO,cPai,SE2->E2_TIPO,0,0})
								nPosD := len(aPgosDIOT)
							else
								nPosD := nPos
							endif
							aPgosDIOT[nPosD,23] += nValImp
						ELSE
							IF ALLTRIM(CIMP) $ _CLISIVAS
								nPos := Ascan(aPgosDIOT,{|X| X[1]+X[2]+X[3]+X[4]+X[5]+X[6] == ""+aPagos[nx,1]+aPagos[nx,2]+aPagos[nx,3]+aPagos[nx,4]+aPagos[nx,5] })
								if npos == 0
									AADD(aPgosDIOT,{"",aPagos[nx,1],aPagos[nx,2],aPagos[nx,3],aPagos[nx,4],aPagos[nx,5],aPagos[nx,7],nBase,aPagos[nx,8],aPagos[nx,9],aPagos[nx,10],aPagos[nx,11],se2->e2_Emissao,0,0,0,0,0,0,0,0,0,0,cRFC,cID,cTipT,cTipO,cPai,SE2->E2_TIPO,0,0})
									nPosD := len(aPgosDIOT)
								else
									nPosD := nPos
								endif
								IF  nBase <> 0
									DO CASE
										CASE nImpImp==0  //IVA 0%
											aPgosDIOT[nPosD,15]+=nbase
	
										CASE nImpImp==10	.AND. YEAR(aPagos[nx,9])<2010 .AND. cTipT $ '04|15' 	//IVA 10 ANTES DEL 2010
											aPgosDIOT[nPosD,16]+=nbase
	
										CASE (nImpImp==11 .OR. nImpImp==10) .AND. YEAR(aPagos[nx,9])>=2010 .AND. cTipT $ '04|15'//IVA 11
											aPgosDIOT[nPosD,17]+=nbase
	
										CASE nImpImp==15 .AND. YEAR(aPagos[nx,9])<2010 .AND. cTipT $ '04|15' //IVA 15 ANTES DE 2010
											aPgosDIOT[nPosD,18]+=nbase
	
										CASE (nImpImp==16 .OR. nImpImp==15) .AND. YEAR(aPagos[nx,9])>=2010.AND. cTipT $ '04|15' //IVA 16
											aPgosDIOT[nPosD,19]+=nbase
	
										CASE (nImpImp==10 .OR. nImpImp==11) .AND. cTipT=='05'  //10 U 11 Y ES IMPORTACION
											aPgosDIOT[nPosD,21]+=nbase
	
										CASE(nImpImp==15 .OR. nImpImp==16) .AND. cTipT=='05'   //15 O 16 Y ES IMPORTACION
											aPgosDIOT[nPosD,22]+=nbase
									ENDCASE
	
									if cTipT == '05'
										aPgosDIOT[nPosD,31]+=nValImp
									Else
										aPgosDIOT[nPosD,30]+=nValImp
									EndIF
	
								ELSE
									if asd1[ny,6] == 'E'
										nBasExe := asd1[ny,5]
										IF  cTipT == '04'  //IVA EXENTO nacional
											aPgosDIOT[nPosD,14] += nBasExe
										ELSE //IVA EXENTO extranjero
											aPgosDIOT[nPosD,20] += nBasExe
										ENDIF
									endif
								ENDIF	 //De Base<>0
							ENDIF //ALLTRIM(STR(NY)) $ _CLISIVAS
						ENDIF //aLTRIM(STR(NY)) $ _CIMPRET
					next
	
					//Se saca del ciclo para que no se registre n veces.
					aadd(aPgoDet,{aPagos[nx,1],aPagos[nx,2],aPagos[nx,3],aPagos[nx,4],aPagos[nx,5],se2->e2_Emissao,if (!EMPTY(aPagos[nx,7]),aPagos[nx,7],aPagos[nx,10]),if (!EMPTY(aPagos[nx,7]),"OP",aPagos[nx,10]),aPagos[nx,9],aPagos[nx,6],,cID,cTipT,cTipO,cPai,SE2->E2_TIPO})
				ELSE
					aadd(aError,{STR0031 + aPagos[nx,4]+" - "+aPagos[nx,5]+ STR0032 + aPagos[nx,2]+" "+aPagos[nx,1]+PADR(aPagos[nx,3],nTamPar," ")}	) // "NO ENCONTRO EN CXP EL PROVEDOR :" " Y FACTURA :"
				ENDIF
			
		ENDIF //de lImportacion
		IncProc()
	NEXT

RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS088Traduce      ³ Gpe Santacruz         ³ Data ³21/04/14  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Convierte las variables de las preguntas que son de tipo   ³±±
±±³          ³ rango, a expresiones para usarse en querys.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FS088Traduce (cExp1 )                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp1.-Parametro de la pregunta                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FISA088                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FS088Traduce(cVari)
Local aMats	:= {}
Local nx	:=0

	If  ";" $ cVari
		aMats := Separa(Alltrim(cVari),";")
		cVari := ''
		For nx := 1 To Len(aMats)
			If !Empty(aMats[nx])
				cVari += "'" + aMats[nx] + "',"
			Endif
		Next
		cVari := substr(cVari,1,Len(cVari)-1)
	Else
		If "-" $ cVari
			aMats := Separa(Alltrim(cVari),"-")
			cVari := "'" + aMats[1] + "' AND '" + aMats[2]+"'"
		Endif
	Endif

Return 	cVari

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS088RECPAIS      ³ Gpe Santacruz         ³ Data ³21/04/14  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Actualiza los paises con las siglas y nacional. SAT        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FS088RECPAIS                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FISA088                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION FS088RECPAIS
DbSelectArea("SYA")
SYA->(DbSetOrder(1)) //YA_FILIAL + YA_CODGI
SYA->(dbGoTop())

	If SYA->(FieldPos("YA_SGLMEX")) > 0 .And. SYA->(FieldPos("YA_NASCIO")) > 0
		If SYA->(DbSeek(xFilial("SYA")+"013")) .And. Empty(SYA->YA_SGLMEX)
			Do While !SYA->(Eof())
				cCod := SYA->YA_CODGI
				RecLock("SYA",.F.)
					Do Case
						Case cCod == "013" //"Afganistán"
							SYA->YA_SGLMEX 	:= "AD"
							SYA->YA_NASCIO	:= "Afganistán"
						Case cCod == "023" //"Alemania"
							SYA->YA_SGLMEX 	:= "DD"
							SYA->YA_NASCIO	:= "Alemania"
						Case cCod == "017" //"República de Albania"
							SYA->YA_SGLMEX 	:= "AL"
							SYA->YA_NASCIO	:= "República de Albania"
						Case cCod == "037" //"Principado de Andorra"
							SYA->YA_SGLMEX 	:= "AD"
							SYA->YA_NASCIO	:= "Principado de Andorra"
						Case cCod == "040" //República de Angola
							SYA->YA_SGLMEX 	:= "AO"
							SYA->YA_NASCIO	:= "República de Angola"
						Case cCod == "041" //Isla Anguilla
							SYA->YA_SGLMEX 	:= "AI"
							SYA->YA_NASCIO	:= "Isla Anguilla"
						Case cCod == "043" //Antigua y Bermuda
							SYA->YA_SGLMEX 	:= "AG"
							SYA->YA_NASCIO	:= "Antigua y Bermuda"
						Case cCod == "047" //Antillas Neerlandesas
							SYA->YA_SGLMEX 	:= "AN"
							SYA->YA_NASCIO	:= "Antillas Neerlandesas"
						Case cCod == "053" //Arabia Saudita
							SYA->YA_SGLMEX 	:= "SA"
							SYA->YA_NASCIO	:= "Arabia Saudita"
						Case cCod == "059" //Argelia
							SYA->YA_SGLMEX 	:= "DZ"
							SYA->YA_NASCIO	:= "Argelia"
						Case cCod == "063" //Argentina
							SYA->YA_SGLMEX 	:= "AR"
							SYA->YA_NASCIO	:= "Argentina"
						Case cCod == "065" //Aruba
							SYA->YA_SGLMEX 	:= "AW"
							SYA->YA_NASCIO	:= "Aruba"
						Case cCod == "069" //Australia
							SYA->YA_SGLMEX 	:= "AU"
							SYA->YA_NASCIO	:= "Australia"
						Case cCod == "072" //Austria
							SYA->YA_SGLMEX 	:= "AT"
							SYA->YA_NASCIO	:= "Austria"
						Case cCod == "077" //Commonwealth de las Bahamas
							SYA->YA_SGLMEX 	:= "BS"
							SYA->YA_NASCIO	:= "Commonwealth de las Bahamas"
						Case cCod == "080" //Estado de Bahrein
							SYA->YA_SGLMEX 	:= "BH"
							SYA->YA_NASCIO	:= "Estado de Bahrein"
						Case cCod == "081" //Bangladesh
							SYA->YA_SGLMEX 	:= "BD"
							SYA->YA_NASCIO	:= "Bangladesh"
						Case cCod == "083" //Barbados
							SYA->YA_SGLMEX 	:= "BB"
							SYA->YA_NASCIO	:= "Barbados"
						Case cCod == "087" //Bélgica
							SYA->YA_SGLMEX 	:= "BE"
							SYA->YA_NASCIO	:= "Bélgica"
						Case cCod == "088" //Belice
							SYA->YA_SGLMEX 	:= "BL"
							SYA->YA_NASCIO	:= "Belice"
						Case cCod == "229" //Benin
							SYA->YA_SGLMEX 	:= "BJ"
							SYA->YA_NASCIO	:= "Benin"
						Case cCod == "090" //Bermudas
							SYA->YA_SGLMEX 	:= "BM"
							SYA->YA_NASCIO	:= "Bermudas"
						Case cCod == "097" //Bolivia
							SYA->YA_SGLMEX 	:= "BO"
							SYA->YA_NASCIO	:= "Bolivia"
						Case cCod == "101" //Botswana
							SYA->YA_SGLMEX 	:= "BW"
							SYA->YA_NASCIO	:= "Botswana"
						Case cCod == "105" //Brasil
							SYA->YA_SGLMEX 	:= "BR"
							SYA->YA_NASCIO	:= "Brasil"
						Case cCod == "108" //Brunei Darussalam
							SYA->YA_SGLMEX 	:= "BN"
							SYA->YA_NASCIO	:= "Brunei Darussalam"
						Case cCod == "108" //Brunei Darussalam
							SYA->YA_SGLMEX 	:= "BN"
							SYA->YA_NASCIO	:= "Brunei Darussalam"
						Case cCod == "111" //Bulgaria
							SYA->YA_SGLMEX 	:= "BG"
							SYA->YA_NASCIO	:= "Bulgaria"
						Case cCod == "031" .Or. cCod == "310" //Burkina Faso
							SYA->YA_SGLMEX 	:= "BF"
							SYA->YA_NASCIO	:= "Burkina Faso"
						Case cCod == "115" //Burundi
							SYA->YA_SGLMEX 	:= "BI"
							SYA->YA_NASCIO	:= "Burundi"
						Case cCod == "119" //Buthan
							SYA->YA_SGLMEX 	:= "BT"
							SYA->YA_NASCIO	:= "Buthan"
						Case cCod == "127" //República de Cabo Verde
							SYA->YA_SGLMEX 	:= "CV"
							SYA->YA_NASCIO	:= "República de Cabo Verde"
						Case cCod == "145" //Camerún
							SYA->YA_SGLMEX 	:= "CM"
							SYA->YA_NASCIO	:= "Camerún"
						Case cCod == "149" //Canadá
							SYA->YA_SGLMEX 	:= "CA"
							SYA->YA_NASCIO	:= "Canadá"
						Case cCod == "151" //Islas Canarias
							SYA->YA_SGLMEX 	:= "CD"
							SYA->YA_NASCIO	:= "Islas Canarias"
						Case cCod == "137" //Islas Caimán
							SYA->YA_SGLMEX 	:= "KY"
							SYA->YA_NASCIO	:= "Islas Caimán"
						Case cCod == "788" //Chad
							SYA->YA_SGLMEX 	:= "TD"
							SYA->YA_NASCIO	:= "Chad"
						Case cCod == "158" //Chile
							SYA->YA_SGLMEX 	:= "CL"
							SYA->YA_NASCIO	:= "Chile"
						Case cCod == "160" //China
							SYA->YA_SGLMEX 	:= "CN"
							SYA->YA_NASCIO	:= "China"
						Case cCod == "163" //República de Chipre
							SYA->YA_SGLMEX 	:= "CY"
							SYA->YA_NASCIO	:= "República de Chipre"
						Case cCod == "163" //República de Chipre
							SYA->YA_SGLMEX 	:= "CY"
							SYA->YA_NASCIO	:= "República de Chipre"
						Case cCod == "511" //Isla de Christmas
							SYA->YA_SGLMEX 	:= "CE"
							SYA->YA_NASCIO	:= "Isla de Christmas"
						Case cCod == "165" //Isla de Cocos o Kelling
							SYA->YA_SGLMEX 	:= "CC"
							SYA->YA_NASCIO	:= "Isla de Cocos o Kelling"
						Case cCod == "169" //Colombia
							SYA->YA_SGLMEX 	:= "CO"
							SYA->YA_NASCIO	:= "Colombia"
						Case cCod == "173" //Comoros
							SYA->YA_SGLMEX 	:= "KM"
							SYA->YA_NASCIO	:= "Comoros"
						Case cCod == "888" .Or. cCod == "177" //Congo
							SYA->YA_SGLMEX 	:= "CG"
							SYA->YA_NASCIO	:= "Congo"
						Case cCod == "183" //Islas Cook
							SYA->YA_SGLMEX 	:= "CK"
							SYA->YA_NASCIO	:= "Islas Cook"
						Case cCod == "187" //República Democrática de Corea
							SYA->YA_SGLMEX 	:= "KP
							SYA->YA_NASCIO	:= "República Democrática de Corea"
						Case cCod == "190" //República de Corea
							SYA->YA_SGLMEX 	:= "KR"
							SYA->YA_NASCIO	:= "República de Corea"
						Case cCod == "193" //Costa de Marfil
							SYA->YA_SGLMEX 	:= "CI"
							SYA->YA_NASCIO	:= "Costa de Marfil"
						Case cCod == "196" //República de Costa Rica
							SYA->YA_SGLMEX 	:= "CR"
							SYA->YA_NASCIO	:= "República de Costa Rica"
						Case cCod == "199" //Cuba
							SYA->YA_SGLMEX 	:= "CU"
							SYA->YA_NASCIO	:= "Cuba"
						Case cCod == "232" //Dinamarca
							SYA->YA_SGLMEX 	:= "DK"
							SYA->YA_NASCIO	:= "Dinamarca"
						Case cCod == "783" //República de Djibouti
							SYA->YA_SGLMEX 	:= "DJ"
							SYA->YA_NASCIO	:= "República de Djibouti"
						Case cCod == "235" //Commonwealth de Dominica
							SYA->YA_SGLMEX 	:= "DN"
							SYA->YA_NASCIO	:= "Commonwealth de Dominica"
						Case cCod == "240" //Egipto
							SYA->YA_SGLMEX 	:= "EG"
							SYA->YA_NASCIO	:= "Egipto"
						Case cCod == "687" //El Salvador
							SYA->YA_SGLMEX 	:= "SV"
							SYA->YA_NASCIO	:= "El Salvador"
						Case cCod == "244" //Emiratos Arabes Unidos
							SYA->YA_SGLMEX 	:= "AE"
							SYA->YA_NASCIO	:= "Emiratos Arabes Unidos"
						Case cCod == "239" //Ecuador
							SYA->YA_SGLMEX 	:= "EC"
							SYA->YA_NASCIO	:= "Ecuador"
						Case cCod == "247" .Or. cCod == "791" .Or. cCod == "790" //República Checa y República Eslovaca
							SYA->YA_SGLMEX 	:= "CS"
							SYA->YA_NASCIO	:= "República Checa y República Eslovaca"
						Case cCod == "245" //España
							SYA->YA_SGLMEX 	:= "ES"
							SYA->YA_NASCIO	:= "España"
						Case cCod == "249" //Estados Unidos de América
							SYA->YA_SGLMEX 	:= "US"
							SYA->YA_NASCIO	:= "Estados Unidos de América"
						Case cCod == "253" //Etiopía
							SYA->YA_SGLMEX 	:= "ET"
							SYA->YA_NASCIO	:= "Etiopía"
						Case cCod == "255" //Islas Malvinas
							SYA->YA_SGLMEX 	:= "FK"
							SYA->YA_NASCIO	:= "Islas Malvinas"
						Case cCod == "870" //Fiji
							SYA->YA_SGLMEX 	:= "FJ"
							SYA->YA_NASCIO	:= "Fiji"
						Case cCod == "267" //Filipinas
							SYA->YA_SGLMEX 	:= "PH"
							SYA->YA_NASCIO	:= "Filipinas"
						Case cCod == "271" //Finlandia
							SYA->YA_SGLMEX 	:= "FI"
							SYA->YA_NASCIO	:= "Finlandia"
						Case cCod == "271" //Finlandia
							SYA->YA_SGLMEX 	:= "FI"
							SYA->YA_NASCIO	:= "Finlandia"
						Case cCod == "161" //Taiwán
							SYA->YA_SGLMEX 	:= "TW"
							SYA->YA_NASCIO	:= "Taiwán"
						Case cCod == "275" //Francia
							SYA->YA_SGLMEX 	:= "FR"
							SYA->YA_NASCIO	:= "Francia"
						Case cCod == "281" //Gabón
							SYA->YA_SGLMEX 	:= "GA"
							SYA->YA_NASCIO	:= "Gabón"
						Case cCod == "285" //Gambia
							SYA->YA_SGLMEX 	:= "GM"
							SYA->YA_NASCIO	:= "Gambia"
						Case cCod == "289" //Ghana
							SYA->YA_SGLMEX 	:= "GH"
							SYA->YA_NASCIO	:= "Ghana"
						Case cCod == "293" //Gibraltar
							SYA->YA_SGLMEX 	:= "GI"
							SYA->YA_NASCIO	:= "Gibraltar"
						Case cCod == "297" //Granada
							SYA->YA_SGLMEX 	:= "GD"
							SYA->YA_NASCIO	:= "Granada"
						Case cCod == "297" //Granada
							SYA->YA_SGLMEX 	:= "GD"
							SYA->YA_NASCIO	:= "Granada"
						Case cCod == "301" //Grecia
							SYA->YA_SGLMEX 	:= "GR"
							SYA->YA_NASCIO	:= "Grecia"
						Case cCod == "305" //Groenlandia
							SYA->YA_SGLMEX 	:= "GJ"
							SYA->YA_NASCIO	:= "Groenlandia"
						Case cCod == "309" //Guadalupe
							SYA->YA_SGLMEX 	:= "GP"
							SYA->YA_NASCIO	:= "Guadalupe"
						Case cCod == "313" //Guam
							SYA->YA_SGLMEX 	:= "GU"
							SYA->YA_NASCIO	:= "Guam"
						Case cCod == "317" //Guatemala
							SYA->YA_SGLMEX 	:= "GT"
							SYA->YA_NASCIO	:= "Guatemala"
						Case cCod == "337" //República de Guyana
							SYA->YA_SGLMEX 	:= "GY"
							SYA->YA_NASCIO	:= "República de Guyana"
						Case cCod == "325" //Guyana Francesa
							SYA->YA_SGLMEX 	:= "GF"
							SYA->YA_NASCIO	:= "Guyana Francesa"
						Case cCod == "329" //Guinea
							SYA->YA_SGLMEX 	:= "GN"
							SYA->YA_NASCIO	:= "Guinea"
						Case cCod == "334" //Guinea Bissau
							SYA->YA_SGLMEX 	:= "GW"
							SYA->YA_NASCIO	:= "Guinea Bissau"
						Case cCod == "331" //Guinea Ecuatorial
							SYA->YA_SGLMEX 	:= "GQ"
							SYA->YA_NASCIO	:= "Guinea Ecuatorial"
						Case cCod == "341" //Haití
							SYA->YA_SGLMEX 	:= "HT"
							SYA->YA_NASCIO	:= "Haití"
						Case cCod == "345" //República de Honduras
							SYA->YA_SGLMEX 	:= "HN"
							SYA->YA_NASCIO	:= "República de Honduras"
						Case cCod == "351" //Hong Kong
							SYA->YA_SGLMEX 	:= "HK"
							SYA->YA_NASCIO	:= "Hong Kong"
						Case cCod == "355" //Hungría
							SYA->YA_SGLMEX 	:= "HU"
							SYA->YA_NASCIO	:= "Hungría"
						Case cCod == "357" .Or. cCod == "358" //Yemen Democrática
							SYA->YA_SGLMEX 	:= "YD"
							SYA->YA_NASCIO	:= "Yemen Democrática"
						Case cCod == "357" //Madeira
							SYA->YA_SGLMEX 	:= "MD"
							SYA->YA_NASCIO	:= "Madeira"
						Case cCod == "361" //India
							SYA->YA_SGLMEX 	:= "IN"
							SYA->YA_NASCIO	:= "India"
						Case cCod == "365" //Indonesia
							SYA->YA_SGLMEX 	:= "ID"
							SYA->YA_NASCIO	:= "Indonesia"
						Case cCod == "372" //Irán
							SYA->YA_SGLMEX 	:= "IR"
							SYA->YA_NASCIO	:= "Irán"
						Case cCod == "369" //Iraq
							SYA->YA_SGLMEX 	:= "IQ"
							SYA->YA_NASCIO	:= "Iraq"
						Case cCod == "375" //Irlanda
							SYA->YA_SGLMEX 	:= "IE"
							SYA->YA_NASCIO	:= "Irlanda"
						Case cCod == "379" //Islandia
							SYA->YA_SGLMEX 	:= "IS"
							SYA->YA_NASCIO	:= "Islandia"
						Case cCod == "383" //Israel
							SYA->YA_SGLMEX 	:= "IL"
							SYA->YA_NASCIO	:= "Israel"
						Case cCod == "386" //Italia
							SYA->YA_SGLMEX 	:= "IT"
							SYA->YA_NASCIO	:= "Italia"
						Case cCod == "388" .Or. cCod == "449" //Países de la Ex - Yugoslavia
							SYA->YA_SGLMEX 	:= "YU"
							SYA->YA_NASCIO	:= "Países de la Ex - Yugoslavia"
						Case cCod == "391" //Jamaica
							SYA->YA_SGLMEX 	:= "JM"
							SYA->YA_NASCIO	:= "Jamaica"
						Case cCod == "399" //Japón
							SYA->YA_SGLMEX 	:= "JP"
							SYA->YA_NASCIO	:= "Japón"
						Case cCod == "150" //Islas de Jersey (Islas del Canal)
							SYA->YA_SGLMEX 	:= "GZ"
							SYA->YA_NASCIO	:= "Islas de Jersey (Islas del Canal)"
						Case cCod == "403" //Reino Hachemita de Jordania
							SYA->YA_SGLMEX 	:= "JO"
							SYA->YA_NASCIO	:= "Reino Hachemita de Jordania"
						Case cCod == "411" //Kiribati
							SYA->YA_SGLMEX 	:= "KI"
							SYA->YA_NASCIO	:= "Kiribati"
						Case cCod == "420" //República Democrática de Laos
							SYA->YA_SGLMEX 	:= "LA"
							SYA->YA_NASCIO	:= "República Democrática de Laos"
						Case cCod == "426" //Lesotho
							SYA->YA_SGLMEX 	:= "LS"
							SYA->YA_NASCIO	:= "Lesotho"
						Case cCod == "431" //Líbano
							SYA->YA_SGLMEX 	:= "LB"
							SYA->YA_NASCIO	:= "Líbano"
						Case cCod == "434" //República de Liberia
							SYA->YA_SGLMEX 	:= "LR"
							SYA->YA_NASCIO	:= "República de Liberia"
						Case cCod == "438" //Libia
							SYA->YA_SGLMEX 	:= "LY"
							SYA->YA_NASCIO	:= "Libia"
						Case cCod == "440" //Principado de Liechtenstein
							SYA->YA_SGLMEX 	:= "LI"
							SYA->YA_NASCIO	:= "Principado de Liechtenstein"
						Case cCod == "445" //Gran Ducado de Luxemburgo
							SYA->YA_SGLMEX 	:= "LU"
							SYA->YA_NASCIO	:= "Gran Ducado de Luxemburgo"
						Case cCod == "447" //Macao
							SYA->YA_SGLMEX 	:= "MO"
							SYA->YA_NASCIO	:= "Macao"
						Case cCod == "450" //Madagascar
							SYA->YA_SGLMEX 	:= "MG"
							SYA->YA_NASCIO	:= "Madagascar"
						Case cCod == "455" //Malasia
							SYA->YA_SGLMEX 	:= "MY"
							SYA->YA_NASCIO	:= "Malasia"
						Case cCod == "458" //Malawi
							SYA->YA_SGLMEX 	:= "MW"
							SYA->YA_NASCIO	:= "Malawi"
						Case cCod == "461" //República de Maldivas
							SYA->YA_SGLMEX 	:= "MV"
							SYA->YA_NASCIO	:= "República de Maldivas"
						Case cCod == "464" //Malí
							SYA->YA_SGLMEX 	:= "ML"
							SYA->YA_NASCIO	:= "Malí"
						Case cCod == "467" //Malta
							SYA->YA_SGLMEX 	:= "MT"
							SYA->YA_NASCIO	:= "Malta"
						Case cCod == "472" //Islas Marianas del Noreste
							SYA->YA_SGLMEX 	:= "MP"
							SYA->YA_NASCIO	:= "Islas Marianas del Noreste"
						Case cCod == "474" //Marruecos
							SYA->YA_SGLMEX 	:= "MA"
							SYA->YA_NASCIO	:= "Marruecos"
						Case cCod == "476" //República de las Islas Marshall
							SYA->YA_SGLMEX 	:= "MH"
							SYA->YA_NASCIO	:= "República de las Islas Marshall"
						Case cCod == "477" //Martinica
							SYA->YA_SGLMEX 	:= "MQ"
							SYA->YA_NASCIO	:= "Martinica"
						Case cCod == "485" //República de Mauricio
							SYA->YA_SGLMEX 	:= "MU"
							SYA->YA_NASCIO	:= "República de Mauricio"
						Case cCod == "488" //Mauritania
							SYA->YA_SGLMEX 	:= "MR"
							SYA->YA_NASCIO	:= "Mauritania"
						Case cCod == "499" //Micronesia
							SYA->YA_SGLMEX 	:= "FM"
							SYA->YA_NASCIO	:= "Micronesia"
						Case cCod == "505" //Mozambique
							SYA->YA_SGLMEX 	:= "MZ"
							SYA->YA_NASCIO	:= "Mozambique"
						Case cCod == "497" //Mongolia
							SYA->YA_SGLMEX 	:= "MN"
							SYA->YA_NASCIO	:= "Mongolia"
						Case cCod == "501" //Monserrat
							SYA->YA_SGLMEX 	:= "MS"
							SYA->YA_NASCIO	:= "Monserrat"
						Case cCod == "507" //República de Namibia
							SYA->YA_SGLMEX 	:= "NA"
							SYA->YA_NASCIO	:= "República de Namibia"
						Case cCod == "508" //República de Nauru
							SYA->YA_SGLMEX 	:= "NR"
							SYA->YA_NASCIO	:= "República de Nauru"
						Case cCod == "517" //Nepal
							SYA->YA_SGLMEX 	:= "NP"
							SYA->YA_NASCIO	:= "Nepal"
						Case cCod == "521" //Nicaragua
							SYA->YA_SGLMEX 	:= "NI"
							SYA->YA_NASCIO	:= "Nicaragua"
						Case cCod == "525" //Níger
							SYA->YA_SGLMEX 	:= "NE"
							SYA->YA_NASCIO	:= "Níger"
						Case cCod == "528" //Nigeria
							SYA->YA_SGLMEX 	:= "NG"
							SYA->YA_NASCIO	:= "Nigeria"
						Case cCod == "531" //Niue
							SYA->YA_SGLMEX 	:= "NU"
							SYA->YA_NASCIO	:= "Niue"
						Case cCod == "535" //Isla de Norfolk
							SYA->YA_SGLMEX 	:= "NF"
							SYA->YA_NASCIO	:= "Isla de Norfolk"
						Case cCod == "538" //Noruega
							SYA->YA_SGLMEX 	:= "NO"
							SYA->YA_NASCIO	:= "Noruega"
						Case cCod == "542" //Nueva Caledonia
							SYA->YA_SGLMEX 	:= "NC"
							SYA->YA_NASCIO	:= "Nueva Caledonia"
						Case cCod == "548" //Nueva Zelandia
							SYA->YA_SGLMEX 	:= "NZ"
							SYA->YA_NASCIO	:= "Nueva Zelandia"
						Case cCod == "556" //Sultanía de Omán
							SYA->YA_SGLMEX 	:= "OM"
							SYA->YA_NASCIO	:= "Sultanía de Omán"
						Case cCod == "566" //Islas Pacífico
							SYA->YA_SGLMEX 	:= "IP"
							SYA->YA_NASCIO	:= "Islas Pacífico"
						Case cCod == "573" //Holanda
							SYA->YA_SGLMEX 	:= "NL"
							SYA->YA_NASCIO	:= "Holanda"
						Case cCod == "575" //Palau
							SYA->YA_SGLMEX 	:= "PW"
							SYA->YA_NASCIO	:= "Palau"
						Case cCod == "580" .Or. cCod == "895" //República de Panamá
							SYA->YA_SGLMEX 	:= "PA"
							SYA->YA_NASCIO	:= "República de Panamá"
						Case cCod == "583" .Or. cCod == "545" //Papúa Nueva Guinea
							SYA->YA_SGLMEX 	:= "PG"
							SYA->YA_NASCIO	:= "Papúa Nueva Guinea"
						Case cCod == "576"  //Pakistán
							SYA->YA_SGLMEX 	:= "PK"
							SYA->YA_NASCIO	:= "Pakistán"
						Case cCod == "586"  //Paraguay
							SYA->YA_SGLMEX 	:= "PY"
							SYA->YA_NASCIO	:= "Paraguay"
						Case cCod == "589"  //Perú
							SYA->YA_SGLMEX 	:= "PE"
							SYA->YA_NASCIO	:= "Perú"
						Case cCod == "593"  //Pitcairn
							SYA->YA_SGLMEX 	:= "PN"
							SYA->YA_NASCIO	:= "Pitcairn"
						Case cCod == "599"  //Polinesia Francesa
							SYA->YA_SGLMEX 	:= "PF"
							SYA->YA_NASCIO	:= "Polinesia Francesa"
						Case cCod == "603"  //Polonia
							SYA->YA_SGLMEX 	:= "PL"
							SYA->YA_NASCIO	:= "Polonia"
						Case cCod == "611"  //Estado Libre Asociado de Puerto Rico
							SYA->YA_SGLMEX 	:= "PR"
							SYA->YA_NASCIO	:= "Estado Libre Asociado de Puerto Rico"
						Case cCod == "607"  //Portugal
							SYA->YA_SGLMEX 	:= "PT"
							SYA->YA_NASCIO	:= "Portugal"
						Case cCod == "495"  //Principado de Mónaco
							SYA->YA_SGLMEX 	:= "MC"
							SYA->YA_NASCIO	:= "Principado de Mónaco"
						Case cCod == "623"  //Kenia
							SYA->YA_SGLMEX 	:= "KE"
							SYA->YA_NASCIO	:= "Kenia"
						Case cCod == "628"  //  REINO UNIDO
						    SYA->YA_SGLMEX := "GB"
							SYA->YA_NASCIO := " Gran Bretaña (Reino Unido)"
						Case cCod == "640"  // REPUBLICA CENTRO-AFRICANA
						    SYA->YA_SGLMEX := "CF"
							SYA->YA_NASCIO := "República Centro Africana"
						Case cCod == "647"  // REPUBLICA DOMINICANA
						    SYA->YA_SGLMEX := "DM"
							SYA->YA_NASCIO := "República Dominicana"
						Case cCod == "660"  // Reunión
						    SYA->YA_SGLMEX := "RE"
							SYA->YA_NASCIO := "Reunión"
						Case cCod == "670"  //  ROMENIA
						    SYA->YA_SGLMEX := "RO"
							SYA->YA_NASCIO := "Rumania"
						Case cCod == "675"  // RUANDA
						    SYA->YA_SGLMEX := "RW"
							SYA->YA_NASCIO := " Rhuanda"
						Case cCod == "685"  //  SAARA OCIDENTAL
						    SYA->YA_SGLMEX := "EH"
							SYA->YA_NASCIO := " Sahara del Oeste"
						Case cCod == "678"  // SAINT KITTS E NEVIS
						    SYA->YA_SGLMEX := "KN"
							SYA->YA_NASCIO := "San Kitts"
						Case cCod == "677" // SALOMAO, ILHAS
						    SYA->YA_SGLMEX := "SB"
							SYA->YA_NASCIO := "Islas Salomón"
						Case cCod == "690"  //  Estado Independiente de Samoa Occidental
						    SYA->YA_SGLMEX := "EO"
							SYA->YA_NASCIO := "Estado Independiente de Samoa Occidental"
						Case cCod == "691"  //  SAMOA AMERICANA
						    SYA->YA_SGLMEX := "AS"
							SYA->YA_NASCIO := "Samoa Americana"
						Case cCod == "697"  //  Serenísima República de San Marino
						    SYA->YA_SGLMEX := "SM"
							SYA->YA_NASCIO := "Serenísima República de San Marino"
						Case cCod == "710"  // SANTA HELENA
						    SYA->YA_SGLMEX := "SH"
							SYA->YA_NASCIO := "Santa Elena"
						Case cCod == "715"  //  SANTA LUCIA
						    SYA->YA_SGLMEX := "LC"
							SYA->YA_NASCIO := "Santa Lucía"
						Case cCod == "700"  // SAO PEDRO E MIQUELON
						    SYA->YA_SGLMEX := "PM"
							SYA->YA_NASCIO := "Isla de San Pedro y Miguelón"
						Case cCod == "720"  // SAO TOME E PRINCIPE, ILHA
						    SYA->YA_SGLMEX := "ST"
							SYA->YA_NASCIO := "Sao Tome and Príncipe"
						Case cCod == "705"  // SAO VICENTE E GRANADINAS
						    SYA->YA_SGLMEX := "VC"
							SYA->YA_NASCIO := " San Vicente y Las Granadinas"
						Case cCod == "728"  // SENEGAL
						    SYA->YA_SGLMEX := "SN"
							SYA->YA_NASCIO := "Senegal"
						Case cCod == "735"  //  SERRA LEOA
						    SYA->YA_SGLMEX := "SL"
							SYA->YA_NASCIO := "Sierra Leona"
						Case cCod == "731"  // SEYCHELLES
						    SYA->YA_SGLMEX := "SC"
							SYA->YA_NASCIO := "Seychelles Islas"
						Case cCod == "744"  //  SIRIA, REPUBLICA ARABE DA
						    SYA->YA_SGLMEX := "SY"
							SYA->YA_NASCIO := "Siria"
						Case cCod == "748"  // SOMALIA
						    SYA->YA_SGLMEX := "SO"
							SYA->YA_NASCIO := "Somalia"
						Case cCod == "750" // SRI LANKA
						    SYA->YA_SGLMEX := "LK"
							SYA->YA_NASCIO := "República Socialista Democrática de Sri Lanka"
						Case cCod == "754"   // SUAZILANDIA
						    SYA->YA_SGLMEX := "SZ"
							SYA->YA_NASCIO := "Reino de Swazilandia"
						Case cCod == "759" // SUDAO
						    SYA->YA_SGLMEX := "SD"
							SYA->YA_NASCIO := "Sudán"
						Case cCod == "764"  // SUECIA
						    SYA->YA_SGLMEX := "SE"
							SYA->YA_NASCIO := "Suecia"
						Case cCod == "767"  //  SUICA
						    SYA->YA_SGLMEX := "CH"
							SYA->YA_NASCIO := "Suiza"
						Case cCod == "770"  // SURINAME
						    SYA->YA_SGLMEX := "SR"
							SYA->YA_NASCIO := "Surinam"
						Case cCod == "776"  // TAILANDIA
						    SYA->YA_SGLMEX := "TH"
							SYA->YA_NASCIO := "Thailandia"
						Case cCod == "780"  // TANZANIA, REP.UNIDA DA
						    SYA->YA_SGLMEX := "TZ"
							SYA->YA_NASCIO := "Tanzania"
						Case cCod == "782"  // TERRITORIO BRIT.OC.INDICO
						    SYA->YA_SGLMEX := "IO"
							SYA->YA_NASCIO := "Territorio Británico en el Océano Indico"
						Case cCod == "795" // TIMOR LESTE
						    SYA->YA_SGLMEX := "TP"
							SYA->YA_NASCIO := "Timor Este"
						Case cCod == "800" // TOGO
						    SYA->YA_SGLMEX := "TG"
							SYA->YA_NASCIO := "Togo"
						Case cCod == "810"   // TONGA
						    SYA->YA_SGLMEX := "TO"
							SYA->YA_NASCIO := "Reino de Tonga"
						Case cCod == "805"   //Tokelau
						    SYA->YA_SGLMEX := "TK"
							SYA->YA_NASCIO := "Tokelau"
						Case cCod == "815"  // TRINIDAD E TOBAGO
						    SYA->YA_SGLMEX := "TT"
							SYA->YA_NASCIO := "República de Trinidad y Tobago"
						Case cCod == "823"   // TURCAS E CAICOS,ILHAS
						    SYA->YA_SGLMEX := "TC"
							SYA->YA_NASCIO := "Islas Turcas y Caicos"
						Case cCod == "827"   // TURQUIA
						    SYA->YA_SGLMEX := "TU"
							SYA->YA_NASCIO := "Turquía"
						Case cCod == "828" // TUVALU
						    SYA->YA_SGLMEX := "TV"
							SYA->YA_NASCIO := "Tuvalu"
						Case cCod == "831"  // UCRANIA
						    SYA->YA_SGLMEX := "UA"
							SYA->YA_NASCIO := "Ucrania"
						Case cCod == "833"  // UGANDA
						    SYA->YA_SGLMEX := "UG"
							SYA->YA_NASCIO := "Uganda"
						Case cCod == "840" .Or. cCod == "676" // URSS / RUSSIA
						    SYA->YA_SGLMEX := "SU"
							SYA->YA_NASCIO := "Países de la Ex -U.R.S.S., excepto Ucrania y Bielorusia"
						Case cCod == "845"  // URUGUAI
						    SYA->YA_SGLMEX := "UY"
							SYA->YA_NASCIO := "República Oriental del Uruguay"
						Case cCod == "551"  // República de Vanuatu
						    SYA->YA_SGLMEX := "VU"
							SYA->YA_NASCIO := "República de Vanuatu"
						Case cCod == "848"  // El Vaticano
						    SYA->YA_SGLMEX := "VA"
							SYA->YA_NASCIO := "El Vaticano"
						Case cCod == "850"  // VENEZUELA
						    SYA->YA_SGLMEX := "VE"
							SYA->YA_NASCIO := "Venezuela"
						Case cCod == "858"  // VIETNA
						    SYA->YA_SGLMEX := "VN"
							SYA->YA_NASCIO := "Vietnam"
						Case cCod == "863" // VIRGENS,ILHAS (BRITANICAS)
						    SYA->YA_SGLMEX := "VG"
							SYA->YA_NASCIO := "Islas Vírgenes Británicas"
						Case cCod == "866"  // VIRGENS,ILHAS (E.U.A.)
						    SYA->YA_SGLMEX := "VI"
							SYA->YA_NASCIO := "Islas Vírgenes de Estados Unidos de América"
						Case cCod == "875"  // WALLIS E FUTUNA, ILHAS
						    SYA->YA_SGLMEX := "WF"
							SYA->YA_NASCIO := "Islas Wallis y Funtuna"
						Case cCod == "890" // ZAMBIA
						    SYA->YA_SGLMEX := "ZM"
							SYA->YA_NASCIO := "Zambia"
						Case cCod == "665" // ZIMBABUE
							SYA->YA_SGLMEX := "ZW"
							SYA->YA_NASCIO := "Zimbawe"
						Case cCod == "756" // Sudáfrica
							SYA->YA_SGLMEX := "ZA"
							SYA->YA_NASCIO := "Sudáfrica"
						Case cCod == "259" // Islas Faroe
							SYA->YA_SGLMEX := "FO"
							SYA->YA_NASCIO := "Islas Faroe"
						Case cCod == "423" // Labuán
							SYA->YA_SGLMEX := "LN"
							SYA->YA_NASCIO := "Labuán"
						Case cCod == "359" // Isla del Hombre
							SYA->YA_SGLMEX := "IH"
							SYA->YA_NASCIO := "Isla del Hombre"
						Case cCod == "741" // Singapur
							SYA->YA_SGLMEX := "SG"
							SYA->YA_NASCIO := "Singapur"
						Case cCod == "154" // Estado de Quatar
							SYA->YA_SGLMEX := "QA"
							SYA->YA_NASCIO := "Estado de Quatar"
					EndCase
				MsUnLock()
				SYA->(DbSkip())
			EndDo
		EndIf
	Endif

RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ImprimeLog  ³ Autor ³GSANTACRUZ          ³ Data ³21/04/14  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ejecuta rutina para Visualizar/Imprimir log del proceso.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImprimeLog()
Local aReturn	:= {"xxxx", 1, "yyy", 2, 2, 1, "",1 }	//"Zebrado"###"Administra‡„o"
Local cTamanho	:= "M"
Local cTitulo	:= STR0020 // "LOG  de DIOT"
Local nX		:= 1
Local aNewLog	:= {}
Local nTamLog	:= 0
Local aLogTitle	:= {}
Local aLog		:= {}

	for nx := 1 to len(aError)
		aadd(aLog,aError[nx,1])
	next

	aNewLog := aClone(aLog)
	nTamLog := Len( aLog)
	aLog    := {}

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
	MsAguarde( { ||fMakeLog( aLog ,aLogTitle , , .T. , FunName() , cTitulo , cTamanho , "P" , aReturn, .F. )},STR0021) // "Generando Log de errores..."

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³FS088NCP  ºAutor  ³Gpe Santacruz       º Data ³  21/04/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Proceso                                                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS088NCP
Local cQuery   := ""
Local cQryAux  := ""
Local cAlias  := ""
Local cFilSE5  := xFilial("SE5")
Local aArea    := getArea()
Local cFilUsr  := ""
Local ny       := 0
Local nPos     := 0
Local nPosD    := 0
Local nValTit  := 0
Local nPorcion := 0
Local cFilSE2  := xFilial("SE2")
Local nImpues  := 0

	SA6->(DbSetORder(1)) //A6_FILIAL + A6_COD + A6_AGENCIA + A6_NUMCON
	SE2->(DbSetOrder(6)) //E2_FILIAL + E2_FORNECE + E2_LOJA + E2_PREFIXO + E2_NUM + E2_PARCELA + E2_TIPO

	cQuery := "select E5_TIPODOC,E5_VALOR,E5_MOEDA,E5_DATA,E5_VLMOED2,E5_NUMERO,E5_PREFIXO,E5_PARCELA,E5_LOJA,E5_CLIFOR,E5_BANCO,E5_AGENCIA,E5_CONTA from " + RetSqlName("SE5")
	cQuery += " where"
	cQuery += " D_E_L_E_T_=''"
	cQuery += " and E5_FILIAL = '" + cFilSE5 + "'"
	cQuery += " and ("

	cQryAux := "( E5_DATA BETWEEN '" + Dtos(dFecIni) + "' and  '" + Dtos(dFecFin) + "' "
	cQryAux += " and E5_TIPO = 'NCP')"

	cQuery += cQryAux + ")"

	cAlias := GetNextAlias()
	cQuery  := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	TCSetField(cAlias,"E5_DATA","D",8,0)

	Count TO nMax
	ProcRegua(nMax)
	dbSelectArea(cAlias)
	(cAlias)->(DbGotop())

	While !((cAlias)->(Eof()))
		SA6->(DbSeek(xFilial("SA6") + (cAlias)->E5_BANCO + (cAlias)->E5_AGENCIA + (cAlias)->E5_CONTA))
		nMoedaBco := If(SA6->A6_MOEDAP>0,SA6->A6_MOEDAP,SA6->A6_MOEDA)
		nValTit := xMoeda((cAlias)->E5_VALOR,nMoedaBco,1,(cAlias)->E5_DATA,MsDecimais(1))

		IF SE2->(DbSeek(cFilSE2 + (cAlias)->E5_CLIFOR + (cAlias)->E5_LOJA +(cAlias)->E5_PREFIXO+(cAlias)->E5_NUMERO  ))
			nTC:=1
			IF se2->E2_MOEDA <>1
				nTC:=se2->E2_TXMOEDA
			ENDIF

			nPorcion:=nValTit/(SE2->E2_VALOR*nTC)
			FOR NY:=1 TO 10
				nImpues := 0
				CIMP    := ALLTRIM(STR(NY))
				IF (SE2->(FieldPos("E2_VALIMP"+CIMP)) > 0)
					IF _cCpoIVC  == CIMP .OR. _cCpoIEP  == CIMP   //IVA INCLUIDO O IEPS
						nImpues := (&("SE2->E2_VALIMP"+CIMP)*nTC*nPorcion) * (-1)
					ELSE
						nImpues := &("SE2->E2_VALIMP"+CIMP)*nTC*nPorcion
					ENDIF
				ENDIF

				IF nImpues > 0 //NUMERO+PREFIJO+PROVE+LOJA
					nPos := Ascan (aNCP,{|X| X[1]+X[2]+X[3]+X[4] == (cAlias)->E5_NUMERO + (cAlias)->E5_PREFIXO+(cAlias)->E5_CLIFOR + (cAlias)->E5_LOJA   })
					if npos == 0
						AADD(aNCP,{(cAlias)->E5_NUMERO,(cAlias)->E5_PREFIXO,(cAlias)->E5_CLIFOR,(cAlias)->E5_LOJA,se2->e2_Emissao,0,0})
						nPosD := len(aNCP)
					else
						nPosD := nPos
					endif

					DO CASE
						CASE !cIMP $  _CIMPRET //	Solo que no sea impuesto retenido
							If (cAlias)->E5_TIPODOC == "ES"
								aNCP[nPosD,6] -= nImpues
							Else
								aNCP[nPosD,6] += nImpues
							Endif
						CASE cIMP == _CIMPRET
							aNCP[nPosD,6] += nImpues
					ENDCASE
				ENDIF
			NEXT
		ENDIF
		IncProc()
		(cAlias)->(DbSkip())
	Enddo
	(cAlias)->(DbCloseArea())

RestArea(aArea)
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FS088SM0     ³Autor ³ Gpe Santacruz        ³Data³21/04/14  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consulta de Sucursales en la pregunta                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ preguntas FISA087, FISA088, FISR088                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS088SM0
Local nTamFil  := TamSx3("A1_FILIAL")[1]//len(cFilAnt)
Local cTitulo  := STR0022 // "Filiales"
Local MvPar
Local MvParDef := ""
Local cc       := ''
Local cc1      := ''
Local nj       := 0

Private aFils  := {}

	MvPar := &(Alltrim(ReadVar())) // Carrega Nome da Variavel do Get em Questao
	MvRet := Alltrim(ReadVar())    // Iguala Nome da Variavel ao Nome variavel de Retorno

	dbSelectArea("SM0")
	SM0->(DBGOTOP())
	While !SM0->(Eof() )
		IF !Empty(SM0->M0_CODFIL) .And. aScan(aFils, {|x| SUBSTR(alltrim(x),1,nTamFil) == alltrim(SM0->M0_CODFIL)}) == 0
			Aadd(aFils,Substr(SM0->M0_CODFIL,1,nTamfil) + " - " + Alltrim(SM0->M0_NOMECOM))
			MvParDef+= Substr(SM0->M0_CODFIL,1,nTamfil)//SM0->M0_CODFIL
		ENDIF
		SM0->(dbSkip())
	Enddo

	if f_Opcoes(@MvPar,cTitulo,aFils,MvParDef,,,.f.,nTamfil)
		cc  := StrTran(mvpar,"*","")	//regresa resultado eliminando todos los asteriscos
		cc1 := ''
		nj  := 1
		do while .t.
		   cc := substr(cc,nj,len(cc))
		   if empty(cc)
		       exit
		   endif
		   cc1 += substr(cc,1,ntamfil)+";"
		   nj := nj+ntamfil
		enddo
		&MvRet := cc1
	EndIF

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ EsImporta³ Autor ³ Laura Medina          ³ Data ³ 21/04/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcion que valida si esta instalado el modulo de importa- ³±±
±±³          ³ ciones y si la tabla RSC-Pedimentos de registro existe.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ EsImporta()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FISA088                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EsImporta()
lImporta := .F.

	ChkFile("RSC")
	If  FindFunction("MATA447") .And. Select("RSC")<>0 //Verificar si existe la funcion de Importacion en el RPO y la tabla RSC
		lImporta := .T.
	Endif

Return lImporta

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS88FACIMP       ³ gSantacruz 		    | Data ³21/04/14  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Extrae el DIOT de las facturas de impuestos generadas por  ³±±
±±³          ³ los pedimentos de imoprtacion.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FS88FACIMP()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FISA088                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS88FACIMP
Local aArea      := getArea()
Local cTESmovI   := GETMV("MV_MXTESIM")//Codigo de TES de factura de impuestos de importacion
Local cAliFacs   := CriaTrab(Nil,.F.)
Local CFILRSC    := XFILIAL("RSC")
Local CFILRSE    := XFILIAL("RSE")
Local CFILRSH    := XFILIAL("RSH")
Local CFILRSF    :=	 XFILIAL("RSF")
Local CFILDB9    := XFILIAL("DB9")
Local CFILSA2    := XFILIAL("SA2")
Local CFILSD1    :=	 XFILIAL("SD1")
Local CFILRSI    := XFILIAL("RSI")
Local CFILSE2    := XFILIAL("SE2")
Local cQryFacImp := ''
Local cTmpFac    := ''
Local cQry       := ''
Local nImpImp    := 0
Local nBase      := 0
Local nPosD      := 0
Local nPos       := 0
Local nMax       := 0
Local nX         := 0
Local aImpD1     := {}
Local cFact      := ''
Local cSer       := ''
Local cPrv       := ''
Local cTda       := ''
Local dFecP      := ctod("  /  /  ")
Local nTamFac    := TamSX3("RSE_FACT")[1]
Local nTc        := 0
Local nPorcion   := 0

	CursorWait()
		DBSELECTAREA("RSC")
		DBSELECTAREA("RSE")
		DBSELECTAREA("RSF")
		DBSELECTAREA("RSH")
		RSH->(DBSETORDER(1)) //RSH_FILIAL + RSH_NUMPED + RSH_FACT + RSH_SERIE + RSH_PROV + RSH_TDA + RSH_ITEM + RSH_SECC + RSH_IMPUES

		DBSELECTAREA("DB9")
		DBSELECTAREA("SF4")
		DBSELECTAREA("SFC")
		DBSELECTAREA("SFB")
		DBSELECTAREA("RSI")
		RSH->(DBSETORDER(1)) //RSH_FILIAL + RSH_NUMPED + RSH_FACT + RSH_SERIE + RSH_PROV + RSH_TDA + RSH_ITEM + RSH_SECC + RSH_IMPUES

		DBSELECTAREA("RSG")
		RSG->(DBSETORDER(1)) //RSG_FILIAL + RSG_NUMPED + RSG_FACT + RSG_SERIE + RSG_PROV + RSG_TDA + RSG_ITEM + RSG_SECC

		IF !SF4->(DBSEEK(XFILIAL("SF4")+cTESmovI))
		    aadd(aerror, {STR0023 + cTESmovI + STR0024 }) // "No existe la TES " "' Necesaria para generara el DIOT de facturas de impuestos de IMPORTACION"
		    return
		endif
		IF !SFC->(DBSEEK(XFILIAL("SFC")+SF4->F4_CODIGO))
		    aadd(aerror, {STR0025 + SF4->F4_CODIGO + STR0026 +cTESmovI + STR0027}) // "No existe la IMPUESTO " "' asociado a la TES " " Necesario para generara el DIOT de facturas de impuestos de IMPORTACION"
			return
		ENDIF
		IF !SFB->(DBSEEK(XFILIAL("SFB")+SFC->FC_IMPOSTO))
		    aadd(aerror, {STR0025 + SFC->FC_IMPOSTO + STR0026 +cTESmovI + STR0027})// "No existe la IMPUESTO " "' asociado a la TES " " Necesario para generara el DIOT de facturas de impuestos de IMPORTACION"
			return
		ENDIF

		//Qry para extraer las pedimentos que continen facturas de impuestos de importacion PAGADAS
		cQryFacImp := " (SELECT   DISTINCT(RSC_NUMPED)  FROM  "+RetSqlName("RSC")+" RSC , "+RetSqlName("SE2")+" SE2, "+RetSqlName("DB9")+" DB9"
		cQryFacImp += " WHERE RSC_FACIMP=E2_NUM AND RSC_SERIMP=E2_PREFIXO AND RSC_AGENTE=DB9_COD AND DB9_PROV=E2_FORNECE AND  DB9_TDA=E2_LOJA "
		cQryFacImp += " AND RSC_FILIAL='"+CFILRSC+"' AND E2_FILIAL='"+CFILSE2+"' AND DB9_FILIAL='"+CFILDB9+"' "

		cQryFacImp += " AND E2_BAIXA  BETWEEN '" + Dtos(dFecIni) + "' and  '" + Dtos(dFecFin) + "' AND E2_TIPO='NF '"
		cQryFacImp += " AND RSC_STATUS='2' " //AND RSC_CVEPED NOT IN("+cPedExt+") "
		cQryFacImp += " AND RSC.D_E_L_E_T_='' AND DB9.D_E_L_E_T_='' AND SE2.D_E_L_E_T_='' ) "

		cQry := " SELECT RSE_NUMPED,RSE_PROV,RSE_TDA,RSE_FACT,RSE_SERIE,RSF_ITEM,RSF_PRODUC,RSE_TIPO,RSC_TC,DB9_PROV,DB9_TDA,"
		cQry += " RSC_FACIMP,RSC_SERIMP,RSC_FCHPGO, A2_CGC,A2_IDFISCA,A2_TIPOTER,A2_TPOPER,A2_PAIS,RSE_VALMER"
		cQry += " FROM "+RetSqlName("RSE")+" RSE, "+RetSqlName("RSF")+" RSF, "+RetSqlName("RSC")+" RSC, "
		cQry += RetSqlName("DB9")+" DB9, "+RetSqlName("SA2")+" SA2  WHERE  "
		cQry += " RSE_NUMPED=RSF_NUMPED AND RSE_ITEM  =RSF_ITEDOC "
		cQry += " AND RSE_TIPO IN('1','3')  AND RSC_NUMPED=RSE_NUMPED "
		cQry += " AND RSC.D_E_L_E_T_=''     AND RSE.D_E_L_E_T_='' AND RSF.D_E_L_E_T_=''  AND  DB9.D_E_L_E_T_='' AND SA2.D_E_L_E_T_=''  "
		cQry += " AND RSC_AGENTE=DB9_COD    AND DB9_PROV=A2_COD 							 AND DB9_TDA    = A2_LOJA "
		cQry += " AND RSE_NUMPED IN "+cQryFacImp
		cQry += " AND RSC_FILIAL='"+CFILRSC+"' AND RSE_FILIAL='"+CFILRSE+"' AND RSF_FILIAL='"+CFILRSF+"' AND  DB9_FILIAL='"+CFILDB9+"' AND A2_FILIAL='"+CFILSA2+"' "
		cQry += " ORDER BY RSE_NUMPED,RSC_FACIMP,RSC_SERIMP,DB9_PROV,DB9_TDA,RSE_FACT,RSE_SERIE,RSE_PROV,RSE_TDA,RSF_ITEM,RSF_PRODUC"
		cQry := ChangeQuery(cQry)

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),cAliFacs,.T.,.T.)
		TCSetField(cAliFacs,"RSC_FCHPGO","D",8,0)
	cursorarrow()

	Count TO nMax
	ProcRegua(nMax)
	dbSelectArea(cAliFacs)
	(cAliFacs)->(DbGotop())

	DO WHILE !(cAliFacs)->(EOF())
	   IF !SD1->(DBSEEK(CFILSD1+(cAliFacs)->RSC_FACIMP+(cAliFacs)->RSC_SERIMP+(cAliFacs)->DB9_PROV+(cAliFacs)->DB9_TDA))
			// "No encontro factura de impuestos " " del pedimento " " y no se proceso!"
			AADD(AERROR,{STR0028+(cAliFacs)->RSC_FACIMP+" "+(cAliFacs)->RSC_SERIMP+STR0029+(cAliFacs)->RSE_NUMPED+STR0030})
	   		cTmpFac :=(cAliFacs)->RSE_NUMPED+(cAliFacs)->RSC_FACIMP+(cAliFacs)->RSC_SERIMP+(cAliFacs)->DB9_PROV
			DO WHILE !(cAliFacs)->(EOF()) .AND. 	cTmpFac==(cAliFacs)->RSE_NUMPED+(cAliFacs)->RSC_FACIMP+(cAliFacs)->RSC_SERIMP+(cAliFacs)->DB9_PROV
				(cAliFacs)->(dbSkip())
			ENDDO
	        LOOP
	    ENDIF
		    nImpImp := 0
	    	aImpD1  := DefImposto(SD1->D1_TES)
	   		For nX := 1 To Len(aImpD1)
				nImpImp:=&("SD1->D1_"+ aImpD1[nX][8])
			Next

			cTmpFac  := (cAliFacs)->RSE_NUMPED+(cAliFacs)->RSC_FACIMP+(cAliFacs)->RSC_SERIMP+(cAliFacs)->DB9_PROV+(cAliFacs)->DB9_TDA+(cAliFacs)->RSE_FACT+(cAliFacs)->RSE_SERIE+(cAliFacs)->RSE_PROV+(cAliFacs)->RSE_TDA
			nBase    := 0 //(cAliFacs)->F1_VALMERC*(cAliFacs)->RSC_TC
	      	cRFC     := (cAliFacs)->A2_CGC
			cID      := (cAliFacs)->A2_IDFISCA
			cTipT    := (cAliFacs)->A2_TIPOTER
			cTipO    := (cAliFacs)->A2_TPOPER
			cPai     := (cAliFacs)->A2_PAIS//FS088PAIS((cAliFacs)->A2_PAIS)
			cFact    := (cAliFacs)->RSE_FACT
			cSer     := (cAliFacs)->RSE_SERIE
			cPrv     := (cAliFacs)->RSE_PROV
			cTda     := (cAliFacs)->RSE_TDA
			dFecP    := (cAliFacs)->RSC_FCHPGO
			cFacImp  := (cAliFacs)->RSC_FACIMP
			cSerImp  := (cAliFacs)->RSC_SERIMP
			cProvImp := (cAliFacs)->DB9_PROV
			cTdaImp  := (cAliFacs)->DB9_TDA
			nBase    := (cAliFacs)->RSE_VALMER*(cAliFacs)->RSC_TC //VALOR FACTURA

			DO WHILE !(cAliFacs)->(EOF()) .AND. cTmpFac ==(cAliFacs)->RSE_NUMPED+(cAliFacs)->RSC_FACIMP+(cAliFacs)->RSC_SERIMP+(cAliFacs)->DB9_PROV+(cAliFacs)->DB9_TDA+(cAliFacs)->RSE_FACT+(cAliFacs)->RSE_SERIE+(cAliFacs)->RSE_PROV+(cAliFacs)->RSE_TDA
				IF RSI->(DBSEEK(CFILRSI+(cAliFacs)->RSE_NUMPED+(cAliFacs)->RSE_FACT+(cAliFacs)->RSE_SERIE+(cAliFacs)->RSE_PROV+(cAliFacs)->RSE_TDA+(cAliFacs)->RSF_ITEM))
					DO WHILE !RSI->(EOF()) .AND. RSI->RSI_FILIAL+ RSI->RSI_NUMPED+RSI->RSI_FACT+ RSI->RSI_SERIE+ RSI->RSI_PROV+ RSI->RSI_TDA+ RSI->RSI_ITEM==CFILRSI+(cAliFacs)->RSE_NUMPED+(cAliFacs)->RSE_FACT+(cAliFacs)->RSE_SERIE+(cAliFacs)->RSE_PROV+(cAliFacs)->RSE_TDA+(cAliFacs)->RSF_ITEM
						nBase += RSI->RSI_INCREM //VALOR MAS INCREMENTBALES, NO COSIDERA VALOR DE GASTOS INTERNACIONALES POR QUE SE REFLEJAN POR FACTURA
						RSI->(DBSKIP())
					ENDDO
				ENDIF
				IF RSH->(DBSEEK(CFILRSH+(cAliFacs)->RSE_NUMPED+(cAliFacs)->RSE_FACT+(cAliFacs)->RSE_SERIE+(cAliFacs)->RSE_PROV+(cAliFacs)->RSE_TDA+(cAliFacs)->RSF_ITEM))
					DO WHILE !RSH->(EOF()) .AND. RSH->RSH_FILIAL+ RSH->RSH_NUMPED+RSH->RSH_FACT+ RSH->RSH_SERIE+ RSH->RSH_PROV+ RSH->RSH_TDA+ RSH->RSH_ITEM==CFILRSH+(cAliFacs)->RSE_NUMPED+(cAliFacs)->RSE_FACT+(cAliFacs)->RSE_SERIE+(cAliFacs)->RSE_PROV+(cAliFacs)->RSE_TDA+(cAliFacs)->RSF_ITEM
						nBase += RSH->RSH_IMPPAG // impuestos que aplican por item
						RSH->(DBSKIP())
					ENDDO
				ENDIF
				(cAliFacs)->(DBSKIP())
			ENDDO

			cFactOri:=cFact
			if  "FLETE" $ UPPER(cFact)  //Verifica factura que contiene un flete incluido
			   nPos:=AT("FLETE",cFact)
			   cFact:= padr(substr(cFact,1,NPOS-1),nTamFac,' ')
			ENDIF
			nPos := Ascan(aPgosDIOT,{|X| X[1]+X[2]+X[3]+X[4]+X[5]+X[6] == ""+cFact+cSer+cPrv+cTda })

			if npos==0
				AADD(aPgosDIOT,{"",cFact,cSer,'',cPrv,cTda,nbase,nbase,'','','','',dFecP,0,0,0,0,0,0,0,0,0,0,cRFC,cID,cTipT,cTipO,cPai,"NF",0,0})
				nPosD:=len(aPgosDIOT)
			ELSE
				nPosD:=nPos
			endif

			DO CASE
				CASE nBase == 0 .AND. nImpImp == 0 //IVA EXENTO
					aPgosDIOT[nPosD,20] += nBase
				CASE nImpImp == 10//AND. YEAR((cAliFacs)->RSC_FCHPGO)<2010 	//IVA 10 ANTES DEL 2010
					aPgosDIOT[nPosD,21] += nbase
				CASE nImpImp == 11 //IVA 11
					aPgosDIOT[nPosD,21] += nbase
				CASE nImpImp == 15 //.AND. YEAR((cAliFacs)->RSC_FCHPGO)<2010  //IVA 15 ANTES DE 2010
					aPgosDIOT[nPosD,22] += nbase
				CASE nImpImp == 16  //IVA 16
					aPgosDIOT[nPosD,22] += nbase
			ENDCASE
			aPgosDIOT[nPosD,31] += (nImpImp/100)*nbase


			//Busca el pago y saca la parte en porporcion al pago efectuado
			nx := aScan(aPagos, {|x| x[1] == cFacImp .and.  x[2] == cSerImp .and.   x[4] == cProvImp.and.  x[5] == cTdaImp})
			if nx>0
				SE2->(DBSETORDER(6)) //E2_FILIAL + E2_FORNECE + E2_LOJA + E2_PREFIXO + E2_NUM + E2_PARCELA + E2_TIPO
				IF SE2->(DbSeek(CFILSE2 +  cProvImp+ cTdaImp+cSerImp+cFacImp ))
					nTC:=1
					IF se2->E2_MOEDA <>1
						nTC:=se2->E2_TXMOEDA
					ENDIF
					nPorcion:=aPagos[nx,6]/(SE2->E2_VALOR*nTC)
					aadd(aPgoDet,{cFactOri,cSer,'',cPrv,cTda,sd1->d1_Emissao,if (!EMPTY(aPagos[nx,7]),aPagos[nx,7],aPagos[nx,10]),if (!EMPTY(aPagos[nx,7]),"OP",aPagos[nx,10]),aPagos[nx,9],nbase*NPORCION,''})
				ENDIF
			endif
					/*
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³aPgoDet                              ³
					//³1 - Factura                          ³
					//³2 - Serie                            ³
					//³3 - Nunero de parcialidad            ³
					//³4 - Proveedor                        ³
					//³5 - Tienda                           ³
					//³6 - Fecha emision                    ³
					//³7 - Num de OP o docto con que sepago ³
					//³8 - Tipo de documento con que se pago³
					//³9 - Fecha de pago                    ³
					//³10 - Importe de pago                 ³
					//³11 - Tipo de pago                    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					*/
	ENDDO
	(cAliFacs)->(dbclosearea())

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS88EXTRA        ³ gSantacruz            | Data ³ 21/04/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Extrae el DIOT de las facturas de empuestos generadas por  ³±±
±±³          ³ los pedimentos de imoprtacion y que sos extraccion por     ³±±
±±³          ³ pedimento.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FS88EXTRA()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FISA088                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS88EXTRA
Local aArea      := getArea()
Local cTESmovI   := GETMV("MV_MXTESIM")//Codigo de TES de factura de impuestos de importacion
Local cAliFacs   := CriaTrab(Nil,.F.)
Local CFILRSC    := XFILIAL("RSC")
Local CFILRSE    := XFILIAL("RSE")
Local CFILRSH    := XFILIAL("RSH")
Local CFILRSF    := XFILIAL("RSF")
Local CFILDB9    := XFILIAL("DB9")
Local CFILSA2    := XFILIAL("SA2")
Local CFILSD1    := XFILIAL("SD1")
Local CFILSE2    := XFILIAL("SE2")
Local CFILRSI    := XFILIAL("RSI")
Local cQryFacImp := ''
Local cTmpFac    := ''
Local cQry       := ''
Local nImpImp    := 0
Local nBase      := 0
Local nPosD      := 0
Local nPos       := 0
Local nMax       := 0
Local nX         := 0
Local aImpD1     := {}
Local cFact      := ''
Local cSer       := ''
Local cPrv       := ''
Local cTda       := ''
Local dFecP      := ctod("  /  /  ")
Local nTamFac    := TamSX3("RSE_FACT")[1]
Local cPedExt    := GETMV("MV_MXEXTRA") //Pedimentos de Extraccion de almacen fiscal
Local nTc        := 0
Local nPorcion   := 0
Local cTmp       := ''

	IF !EMPTY(cPedExt)
		cPedExt := ALLTRIM(cPedExt)
		cTmp    := cPedExt
		nx      := 1
		cNewExp := ''
		do while  nx <= len(cPedExt)
			cNewExp := cNewExp+"'"+substr(cTmp,1,2)+"',"
			cTmp    := substr(cTmp,4,len(cTmp))
			nx      := nx+3
		enddo
		cPedExt := substr(cNewExp,1,len(cNewExp)-1)
	ENDIF

	CursorWait()
		DBSELECTAREA("RSC")
		DBSELECTAREA("RSE")
		DBSELECTAREA("RSF")
		DBSELECTAREA("RSH")
		RSH->(DBSETORDER(1)) //RSH_FILIAL + RSH_NUMPED + RSH_FACT + RSH_SERIE + RSH_PROV + RSH_TDA + RSH_ITEM + RSH_SECC + RSH_IMPUES

		DBSELECTAREA("DB9")
		DBSELECTAREA("SF4")
		DBSELECTAREA("SFC")
		DBSELECTAREA("SFB")
		DBSELECTAREA("RSI")
		RSH->(DBSETORDER(1)) //RSH_FILIAL + RSH_NUMPED + RSH_FACT + RSH_SERIE + RSH_PROV + RSH_TDA + RSH_ITEM + RSH_SECC + RSH_IMPUES

		DBSELECTAREA("SE2")
		SE2->(DBSETORDER(6)) //E2_FILIAL + E2_FORNECE + E2_LOJA + E2_PREFIXO + E2_NUM + E2_PARCELA + E2_TIPO

		IF !SF4->(DBSEEK(XFILIAL("SF4")+cTESmovI))
			aadd(aerror, {STR0023 + cTESmovI + STR0024}) // "No existe la TES " "' Necesaria para generar el DIOT de facturas de impuestos de IMPORTACION"
		    return
		endif
		IF !SFC->(DBSEEK(XFILIAL("SFC")+SF4->F4_CODIGO))
		    aadd(aerror, {STR0025 + SF4->F4_CODIGO + STR0026 + cTESmovI + STR0027}) // "No existe el IMPUESTO " "' asociado a la TES " " Necesario para generar el DIOT de facturas de impuestos de IMPORTACION"
			return
		ENDIF
		IF !SFB->(DBSEEK(XFILIAL("SFB")+SFC->FC_IMPOSTO))
		    aadd(aerror, {STR0025 + SFC->FC_IMPOSTO + STR0026 + cTESmovI+ STR0027}) // "No existe el IMPUESTO " "' asociado a la TES " " Necesario para generar el DIOT de facturas de impuestos de IMPORTACION"
			return
		ENDIF

		//Qry para extraer las pedimentos que continen facturas de impuestos de importacion PAGADAS
		cQryFacImp := " (SELECT   DISTINCT(RSC_NUMPED)  FROM  "+RetSqlName("RSC")+" RSC , "+RetSqlName("SE2")+" SE2, "+RetSqlName("DB9")+" DB9"
		cQryFacImp += " WHERE RSC_FACIMP=E2_NUM AND RSC_SERIMP=E2_PREFIXO AND RSC_AGENTE=DB9_COD AND DB9_PROV=E2_FORNECE AND  DB9_TDA=E2_LOJA "
		cQryFacImp += " AND RSC_FILIAL='"+CFILRSC+"' AND E2_FILIAL='"+CFILSE2+"' AND DB9_FILIAL='"+CFILDB9+"' "
		cQryFacImp += " AND E2_BAIXA  BETWEEN '" + Dtos(dFecIni) + "' and  '" + Dtos(dFecFin) + "' AND E2_TIPO='NF '"
		cQryFacImp += " AND RSC_STATUS='2' AND RSC_CVEPED  IN("+cPedExt+") "
		cQryFacImp += " AND RSC.D_E_L_E_T_='' AND DB9.D_E_L_E_T_='' AND SE2.D_E_L_E_T_='' ) "

		cQry := " SELECT RSI_NUMPED,RSI_PROV,RSI_TDA,RSI_FACT,RSI_SERIE,RSI_ITEM,RSI_PROD,RSI_CIF,RSC_TC,DB9_PROV,DB9_TDA,"
		cQry += " RSC_FACIMP,RSC_SERIMP,RSC_FCHPGO, A2_CGC,A2_IDFISCA,A2_TIPOTER,A2_TPOPER,A2_PAIS"
		cQry += " FROM "+RetSqlName("RSI")+" RSI, "+RetSqlName("RSC")+" RSC, "
		cQry += RetSqlName("DB9")+" DB9, "+RetSqlName("SA2")+" SA2  WHERE  "
		cQry += " RSI_NUMPED=RSC_NUMPED "
		cQry += " AND RSI.D_E_L_E_T_=''     AND RSC.D_E_L_E_T_=''  AND  DB9.D_E_L_E_T_='' AND SA2.D_E_L_E_T_=''  "
		cQry += " AND RSC_AGENTE=DB9_COD    AND DB9_PROV=A2_COD 							 AND DB9_TDA    = A2_LOJA "
		cQry += " AND RSI_NUMPED IN "+cQryFacImp
		cQry += " AND RSC_FILIAL='"+CFILRSC+"' AND RSI_FILIAL='"+CFILRSI+"'  AND  DB9_FILIAL='"+CFILDB9+"' AND A2_FILIAL='"+CFILSA2+"' "
		cQry += " ORDER BY RSI_NUMPED,RSC_FACIMP,RSC_SERIMP,DB9_PROV,DB9_TDA,RSI_FACT,RSI_SERIE,RSI_PROV,RSI_TDA"
		cQry := ChangeQuery(cQry)

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),cAliFacs,.T.,.T.)
		TCSetField(cAliFacs,"RSC_FCHPGO","D",8,0)
	cursorarrow()

	Count TO nMax
	ProcRegua(nMax)
	dbSelectArea(cAliFacs)
	(cAliFacs)->(DbGotop())

	DO WHILE !(cAliFacs)->(EOF())
		IF !SD1->(DBSEEK(CFILSD1+(cAliFacs)->RSC_FACIMP+(cAliFacs)->RSC_SERIMP+(cAliFacs)->DB9_PROV+(cAliFacs)->DB9_TDA))
			// "No encontro factura de impuestos " " del pedimento " " y no se proceso!"
			AADD(AERROR,{STR0028 + (cAliFacs)->RSC_FACIMP +" "+ (cAliFacs)->RSC_SERIMP+ STR0029 +(cAliFacs)->RSI_NUMPED+ STR0030})
			cTmpFac := (cAliFacs)->RSI_NUMPED+(cAliFacs)->RSC_FACIMP+(cAliFacs)->RSC_SERIMP+(cAliFacs)->DB9_PROV
			DO WHILE !(cAliFacs)->(EOF()) .AND. cTmpFac == (cAliFacs)->RSI_NUMPED+(cAliFacs)->RSC_FACIMP+(cAliFacs)->RSC_SERIMP+(cAliFacs)->DB9_PROV
				(cAliFacs)->(dbSkip())
			ENDDO
			LOOP
		ENDIF
		nImpImp:=0

		aImpD1 := DefImposto(SD1->D1_TES)
		For nX := 1 To Len(aImpD1)
			nImpImp:=&("SD1->D1_"+ aImpD1[nX][8])
		Next

		cTmpFac  := (cAliFacs)->RSI_NUMPED+(cAliFacs)->RSC_FACIMP+(cAliFacs)->RSC_SERIMP+(cAliFacs)->DB9_PROV+(cAliFacs)->DB9_TDA+(cAliFacs)->RSI_FACT+(cAliFacs)->RSI_SERIE+(cAliFacs)->RSI_PROV+(cAliFacs)->RSI_TDA
		nBase    := 0
		cRFC     := (cAliFacs)->A2_CGC
		cID      := (cAliFacs)->A2_IDFISCA
		cTipT    := (cAliFacs)->A2_TIPOTER
		cTipO    := (cAliFacs)->A2_TPOPER
		cPai     := (cAliFacs)->A2_PAIS//FS088PAIS((cAliFacs)->A2_PAIS)
		cFact    := (cAliFacs)->RSI_FACT
		cSer     := (cAliFacs)->RSI_SERIE
		cPrv     := (cAliFacs)->RSI_PROV
		cTda     := (cAliFacs)->RSI_TDA
		dFecP    := (cAliFacs)->RSC_FCHPGO
		cFacImp  := (cAliFacs)->RSC_FACIMP
		cSerImp  := (cAliFacs)->RSC_SERIMP
		cProvImp := (cAliFacs)->DB9_PROV
		cTdaImp  := (cAliFacs)->DB9_TDA

		DO WHILE !(cAliFacs)->(EOF()) .AND. 	cTmpFac ==(cAliFacs)->RSI_NUMPED+(cAliFacs)->RSC_FACIMP+(cAliFacs)->RSC_SERIMP+(cAliFacs)->DB9_PROV+(cAliFacs)->DB9_TDA+(cAliFacs)->RSI_FACT+(cAliFacs)->RSI_SERIE+(cAliFacs)->RSI_PROV+(cAliFacs)->RSI_TDA
			nBase+=(cAliFacs)->RSI_CIF
			IF RSH->(DBSEEK(CFILRSH+(cAliFacs)->RSI_NUMPED+(cAliFacs)->RSI_FACT+(cAliFacs)->RSI_SERIE+(cAliFacs)->RSI_PROV+(cAliFacs)->RSI_TDA+(cAliFacs)->RSI_ITEM))
				DO WHILE !RSH->(EOF()) .AND. RSH->RSH_FILIAL+ RSH->RSH_NUMPED+RSH->RSH_FACT+ RSH->RSH_SERIE+ RSH->RSH_PROV+ RSH->RSH_TDA+ RSH->RSH_ITEM==CFILRSH+(cAliFacs)->RSI_NUMPED+(cAliFacs)->RSI_FACT+(cAliFacs)->RSI_SERIE+(cAliFacs)->RSI_PROV+(cAliFacs)->RSI_TDA+(cAliFacs)->RSI_ITEM
					nBase+=RSH->RSH_IMPPAG // impuestos que aplican por item
					RSH->(DBSKIP())
				ENDDO
			ENDIF
			(cAliFacs)->(DBSKIP())
		ENDDO

		nPos := Ascan(aPgosDIOT,{|X| X[1]+X[2]+X[3]+X[4]+X[5]+X[6] == ""+cFact+cSer+cPrv+cTda })
		if npos == 0
			AADD(aPgosDIOT,{"",cFact,cSer,'',cPrv,cTda,nbase,nbase,'','','','',dFecP,0,0,0,0,0,0,0,0,0,0,cRFC,cID,cTipT,cTipO,cPai,"NF",0,0})
			nPosD := len(aPgosDIOT)
		ELSE
			nPosD := nPos
		endif

		DO  CASE
			CASE nBase=0 .AND. nImpImp==0 //IVA EXENTO
				aPgosDIOT[nPosD,20]+=nBase
			CASE nImpImp==10//AND. YEAR((cAliFacs)->RSC_FCHPGO)<2010 	//IVA 10 ANTES DEL 2010
				aPgosDIOT[nPosD,21]+=nbase
			CASE nImpImp==11 //IVA 11
				aPgosDIOT[nPosD,21]+=nbase
			CASE nImpImp==15 //.AND. YEAR((cAliFacs)->RSC_FCHPGO)<2010  //IVA 15 ANTES DE 2010
				aPgosDIOT[nPosD,22]+=nbase
			CASE nImpImp==16  //IVA 16
				aPgosDIOT[nPosD,22]+=nbase
		ENDCASE
		aPgosDIOT[nPosD,31]+=NBASE*(nImpImp/100)

		//Busca el pago y saca la parte en porporcion al pago efectuado
		//VERIFICAR QUE GRABE BIEN LOS PAGOS EN CDX
		nx := aScan(aPagos, {|x| x[1] == cFacImp .and.  x[2] == cSerImp .and.   x[4] == cProvImp.and.  x[5] == cTdaImp})
		if nx > 0
			SE2->(DBSETORDER(6)) //E2_FILIAL + E2_FORNECE + E2_LOJA + E2_PREFIXO + E2_NUM + E2_PARCELA + E2_TIPO
			IF SE2->(DbSeek(CFILSE2 +  cProvImp+ cTdaImp+cSerImp+cFacImp ))
				nTC := 1
				IF se2->E2_MOEDA <>1
					nTC := se2->E2_TXMOEDA
				ENDIF
				nPorcion := aPagos[nx,6]/(SE2->E2_VALOR*nTC)
				aadd(aPgoDet,{cFact,cSer,'',cPrv,cTda,sd1->d1_Emissao,if (!EMPTY(aPagos[nx,7]),aPagos[nx,7],aPagos[nx,10]),if (!EMPTY(aPagos[nx,7]),"OP",aPagos[nx,10]),aPagos[nx,9],nbase*NPORCION,''})
			ENDIF
		endif
	ENDDO
	(cAliFacs)->(dbclosearea())

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FS088DEDUCC  ³Autor ³ Gpe Santacruz        ³Data³25/05/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Genera deducciones                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FS088GERA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function FS088DEDUCC
Local cQuery   := ''
Local cQryAux  := ''
Local cAlias  := ''
Local nPos     := 0
Local lGraba   := .t.
Local nLenDoc  := TamSX3("E2_NUM")[1]
Local cDocumen := ''
Local cOrdPago := ""
Local cNumOrPg := ""
Local aArea    := getArea()

	cQuery := "select  E5_DATA,E5_TIPO,E5_TIPODOC,E5_VALOR,E5_MOEDA,E5_VLMOED2,E5_ORDREC,E5_MOTBX,E5_DTDISPO,E5_NUMERO,E5_PREFIXO,E5_PARCELA,E5_FORNECE,E5_CLIENTE,E5_LOJA,E5_DOCUMEN,E5_CLIFOR,E5_TXMOEDA,E5_MOEDA,E5_RECPAG,R_E_C_N_O_ from " + RetSqlName("SE5")+" SE5 "
	cQuery += " where"
	cQuery += " D_E_L_E_T_=''"
	cQuery += " and E5_FILIAL = '" + XFILIAL("SE5") + "' AND  E5_SITUACA <> 'C' "
	cQuery += " and E5_DATA BETWEEN '" + Dtos(dFecIni) + "' and  '" + Dtos(dFecFin) + "' "

	cQryAux += " AND (E5_MOTBX='CMP' OR E5_MOTBX='NOR') "
	cQryAux += " AND  (  (E5_TIPODOC IN ('VL','BA','CP') AND E5_RECPAG='P') OR (E5_TIPODOC='ES' and E5_RECPAG='R'))"
	cQryAux += " AND E5_DOCUMEN<>''"

	/*	Ponto de entrada para alteracao do filtro */
	If ExistBlock("IETUFILP")
		cFilUsr	:=	ExecBlock("IETUFILP",.F.,.F.,{cQryAux})
		If !Empty(cFilUsr)
			cQryAux := cFilUsr
		Endif
	Endif
	cQuery += cQryAux

	cAlias := CriaTrab(Nil,.F.)
	cQuery  := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	TCSetField(cAlias,"E5_DATA","D",8,0)

	Count TO nMax
	DbSelectArea("SE2")
	SE2->(dbSetOrder(1)) //E2_FILIAL + E2_PREFIXO + E2_NUM + E2_PARCELA + E2_TIPO + E2_FORNECE + E2_LOJA

	ProcRegua(nMax) // Número de registros a procesar
	(cAlias)->(dbgotop())

	DO WHILE !(cAlias)->(EOF())
		lGraba   := .f.
		cDocumen := Substr((cAlias)->E5_DOCUMEN ,1 , 3 + nLenDoc + 1 + 3)
		cOrdPago := ""
		SE2->(dbGoTop())
		IF (cAlias)->E5_MOTBX='CMP'
			If (cAlias)->E5_TIPODOC == "ES"  //SI ES CANCELACION
				If (cAlias)->E5_TIPO == "NF "  //SI ES FACTURA
					if SE2->(DbSeek(xFilial("SE2")+(cAlias)->E5_PREFIXO+	(cAlias)->E5_NUMERO+	(cAlias)->E5_PARCELA+(cAlias)->E5_TIPO+(cAlias)->E5_CLIFOR+(cAlias)->E5_LOJA  ,.f.))
						If Empty((cAlias)->E5_MOEDA) .Or. (!(cAlias)->E5_VALOR==(cAlias)->E5_VLMOED2 .And. !(cAlias)->E5_VLMOED2==0)
							nValTit := xMoeda((cAlias)->E5_VLMOED2,SE2->E2_MOEDA,1,(cAlias)->E5_DATA,MsDecimais(1),SE2->E2_TXMOEDA)
						EndIF
					ENDIF
				Else
					If(DbSeek(xFilial("SE2") +	cDocumen ,.f.))
						If Empty((cAlias)->E5_MOEDA) .Or. (!(cAlias)->E5_VALOR==(cAlias)->E5_VLMOED2 .And. !(cAlias)->E5_VLMOED2==0)
							nValTit := xMoeda((cAlias)->E5_VLMOED2,SE2->E2_MOEDA,1,(cAlias)->E5_DATA,MsDecimais(1),SE2->E2_TXMOEDA)
						EndIf
					EndIf
				EndIf
				nValTit := nValTit*(-1)
				lGraba := .t.
			Else
				If (cAlias)->E5_TIPO == "NF "
					SE2->(DbSeek(xFilial("SE2") + (cAlias)->E5_PREFIXO + (cAlias)->E5_NUMERO + (cAlias)->E5_PARCELA + (cAlias)->E5_TIPO + (cAlias)->E5_CLIFOR + (cAlias)->E5_LOJA , .f.))
					If !(cAlias)->E5_VALOR==(cAlias)->E5_VLMOED2 .And. !(cAlias)->E5_VLMOED2==0
						nTaxaSEK := Round( (cAlias)->E5_VALOR / (cAlias)->E5_VLMOED2 , MsDecimais(1) )
						nValTit := xMoeda((cAlias)->E5_VLMOED2,SE2->E2_MOEDA,1,(cAlias)->E5_DATA,MsDecimais(1),nTaxaSEK)
					Else
						nValTit := xMoeda((cAlias)->E5_VLMOED2,SE2->E2_MOEDA,1,(cAlias)->E5_DATA,MsDecimais(1),SE2->E2_TXMOEDA)
					Endif
				Else
					If(SE2->(DbSeek(xFilial("SE2") +	cDocumen ,.f.)))
						nValTit := xMoeda((cAlias)->E5_VLMOED2,SE2->E2_MOEDA,1,(cAlias)->E5_DATA,MsDecimais(1),SE2->E2_TXMOEDA)
					EndIf
				EndIf
				lGraba:=.t.
			Endif
			if lGraba
				aadd(aPagos,{(cAlias)->E5_NUMERO,(cAlias)->E5_PREFIXO,(cAlias)->E5_PARCELA,(cAlias)->E5_FORNECE,(cAlias)->E5_LOJA,nValTit,"",(cAlias)->E5_TIPO,(cAlias)->E5_DATA,substr((cAlias)->E5_DOCUMEN,11,9),SUBSTR((cAlias)->E5_DOCUMEN,11,3)})
			endif
		ELSE
			If (cAlias)->E5_TIPO == "CH "
				if se2->(DbSeek(xFilial("SE2") +(cAlias)->E5_PREFIXO+(cAlias)->E5_NUMERO+(cAlias)->E5_PARCELA+(cAlias)->E5_TIPO+(cAlias)->E5_CLIFOR+(cAlias)->E5_LOJA))
					cOrdPago := SE2->E2_ORDPAGO
					FS88ImpOP(cOrdPago,cAlias)
				else
					aadd(aError,{STR0033+(cAlias)->E5_PREFIXO+(cAlias)->E5_NUMERO})// "Error: No encontro el cheque "
				endif
			Else
				If ALLTRIM((cAlias)->E5_TIPO) <> "PA"
					If cNumOrPg != (cAlias)->E5_ORDREC
						cOrdPago := AllTrim((cAlias)->E5_ORDREC)
						FS88ImpOP(cOrdPago,cAlias)
					ENDIF
					cNumOrPg := (cAlias)->E5_ORDREC
				ENDIF
			Endif
		ENDIF
		incproc()
		(cAlias)->(DBSKIP())
	ENDDO
	(cAlias)->(dbCLOSEAREA())

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FS88ImpOP 	³Autor ³ Gpe Santacruz        ³Data³22/04/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Extrae los titulos de la Orden de Pago                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FS088GERA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS88ImpOP(cOrdPago,cAlias)
Local cFilSEK  := XFILIAL("SEK")
Local nTtlTits := 0
Local nTtlPgo  := 0
Local aDocums  := {}
Local nx       := 0
Local aArea    := getArea()
Local lLoop    := .t.
Local lAnt     := .f.

	SEK->(DBSETORDER(1)) //EK_FILIAL + EK_ORDPAGO + EK_TIPODOC + EK_PREFIXO + EK_NUM + EK_PARCELA + EK_TIPO + EK_SEQ 
	SEK->(DbSeek(cFilSEK + cOrdPago))
	//CH 	= Cheque
	//EF 	= Efectivo
	//TF	= Transferencia
	//NCP 	= Nota Crédito Proveedor
	//NDI	= Nota Débito Interna
	//PA	= Pago Anticipado
	//NF	= Factura
	//NDC	= Nota Débito Cliente
	//NDP	= Nota Débito Proveedor
	While !(SEK->(Eof())) .And. SEK->EK_FILIAL == cFilSEK .And. SEK->EK_ORDPAGO == cOrdPago
		If ALLTRIM(SEK->EK_TIPO) $ "CH|EF|TF|NCP|NDI|PA"
			If ALLTRIM(SEK->EK_TIPO) $ "NCP|NDI|PA"
				If ALLTRIM(SEK->EK_TIPO) $ "PA"
					lAnt:= .t. //detecta que la OP es de anticipos
					nTtlPgo:=0
				EndIf
				nTtlPgo += SEK->EK_VLMOED1
			Else
				If SEK->EK_TIPO == "CH "
					SE2->(dbSetOrder(1)) //E2_FILIAL + E2_PREFIXO + E2_NUM + E2_PARCELA + E2_TIPO + E2_FORNECE + E2_LOJA 
					SE2->(DbSeek(xFilial("SE2") + SEK->EK_PREFIXO + SEK->EK_NUM + SEK->EK_PARCELA + SEK->EK_TIPO + SEK->EK_FORNECE + SEK->EK_LOJA))
					//verifica si el cheque est debitado
					If  !(dFecIni<=SE2->E2_BAIXA .And. dFecFin>=SE2->E2_BAIXA)
						SEK->(DbSkip())
						lLoop := .T.
						Loop
					Endif
					nTtlPgo += SEK->EK_VLMOED1
				Else
					If lAnt == .F.
						nTtlPgo += SEK->EK_VLMOED1
					EndIf
				Endif
			Endif
		Else
			If ALLTRIM(SEK->EK_TIPO) $ "NF|NDC|NDP"
				nTtlTits += SEK->EK_VLMOED1
				AADD(aDocums,{SEK->EK_NUM,SEK->EK_PREFIXO,SEK->EK_PARCELA,SEK->EK_FORNECE,SEK->EK_LOJA,SEK->EK_VLMOED1,0,SEK->EK_TIPO,SEK->EK_EMISSAO})
			Endif
		Endif
		SEK->(DbSkip())
	EndDo

	//Extrae la parte proporcional del pago en la ordena cada titulo
	For nx:=1 to len(aDocums)
		aDocums[nx,7]:=(aDocums[nx,6]/nTtlTits) *nTtlPgo
	Next

	For nx:=1 to len(aDocums)
		aadd(aPagos,{aDocums[nx,1],aDocums[nx,2],aDocums[nx,3],aDocums[nx,4],aDocums[nx,5],aDocums[nx,7],cOrdPago,aDocums[nx,8],aDocums[nx,9],(cAlias)->E5_DOCUMEN,""})
	Next

RestArea(aArea)
Return

static function VerSiExento(cTes)
Local lExcento := .f.

	SF4->(DBSETORDER(1)) //F4_FILIAL + F4_CODIGO
	IF SF4->(DBSEEK(XFILIAL("SF4")+cTes))
		SFC->(DBSETORDER(2)) //FC_FILIAL + FC_TES + FC_IMPOSTO 
	    IF !SFC->(DBSEEK(XFILIAL("SFC")+cTes))
			lExcento:= .T.
		ENDIF
	ENDIF

Return lExcento
