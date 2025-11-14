#Include 'Protheus.ch'
#Include 'FISA067.ch'
#Include 'topconn.ch'
//-------------------------------------------------------------------
/* {Protheus.doc} 


@author Mayra L. Camargo 
@since 22/03/2013
@version P11
@cambios Alf. Medrano 27/12/16  SERINN001-543
creación de tablas temporales se asigna FWTemporaryTable en func. ImpArq
Alf. Medrano 12/01/17  SERINN001-543 merge Main vs 12.1.15
/*/
//-------------------------------------------------------------------
#DEFINE _SEPARADOR ";"
Function FISA067()
	

	Local	oFld   		:= Nil
	Local   aCombo := {}
	Private cPerVig		:= Space(6) 	
	Private oGet		:= Nil
	Private oDlg   		:= Nil
	Private lAct		:= .F.
	Private cMes   := StrZero(Month(dDataBase),2)
	Private cAno   := StrZero(Year(dDataBase),4)
	Private lRet   := .T.
	Private lPer   := .T.
	Private cCombo := ""
	Private aLinea := {}
	Private cTipoRG := ""
	Private cTitulo1 := ""
	Private cInfo1   := 1
	Private cInfo2   := 1
	Private lVBanco	:= "MSSQL"$Upper(TCGetDB())
	Private aSucEmp  := {}
	
	Public aQry := {}
	aAdd( aCombo, "1.- RES 816-14 | Padrón Alicuotas Diferenciales y Otros" )
	aAdd( aCombo, "2.- RES 364-16 | Padrón Regímenes Generales" )

	DEFINE MSDIALOG oDlg TITLE STR0005 FROM 0,0 TO 125,450 OF oDlg PIXEL

	@ 006,006 TO 040,170 LABEL STR0034 OF oDlg PIXEL
	@ 020,010 COMBOBOX oCombo VAR cCombo ITEMS aCombo SIZE 155,8 PIXEL OF oFld
	@ 005,175 BUTTON STR0035 SIZE 036,016 PIXEL ACTION {|| VldTipoRG(Val(Subs(cCombo,1,1))), oDlg:End(), aCombo := {}} //"&Importar"
	@ 025,175 BUTTON STR0014 SIZE 036,016 PIXEL ACTION oDlg:End() //"&Sair"
	
	ACTIVATE MSDIALOG oDlg CENTER
	
	If !Empty(cTipoRG)
		
		aAdd( aCombo, STR0002 ) //"1- Fornecedor"
		aAdd( aCombo, STR0003 ) //"2- Cliente"
		aAdd( aCombo, STR0004 ) //"3- Ambos"


		DEFINE MSDIALOG oDlg TITLE cTitulo1 FROM 0,0 TO 250,450 OF oDlg PIXEL //"Porcentaje de Exención de Percepción y Retención del IVA"
	
		@ 006,006 TO 040,170 LABEL STR0006 OF oDlg PIXEL //"Info. Preliminar"
		@ 020,010 COMBOBOX oCombo VAR cCombo ITEMS aCombo SIZE 65,8 PIXEL OF oFld ON CHANGE ValidChk(cCombo)
	
		//+----------------------
		//| Campos Check-Up
		//+----------------------
		@ 10,115 SAY STR0027 SIZE 065,008 PIXEL OF oFld //"Imposto: "
		@ 020,115 CHECKBOX oChk1 VAR lPer PROMPT STR0028 SIZE 40,8 PIXEL OF oFld ON CHANGE ValidChk(cCombo)  //"Percepcao"
		@ 030,115 CHECKBOX oChk2 VAR lRet PROMPT STR0029 SIZE 40,8 PIXEL OF oFld ON CHANGE ValidChk(cCombo) //"Retencao"
		@ 041,006 FOLDER oFld OF oDlg PROMPT STR0008 PIXEL SIZE 165,075 //"&Importação de Arquivo TXT"
		
		//+----------------
		//| Campos Folder 2
		//+----------------
		@ 005,005 SAY cInfo1 SIZE 150,008 PIXEL OF oFld:aDialogs[1] //"Esta opcao tem como objetivo atualizar o cadstro    "
		@ 015,005 SAY cInfo2 SIZE 150,008 PIXEL OF oFld:aDialogs[1] //"Fornecedor / Cliente  x Imposto segundo arquivo TXT  "                    "
		@ 045,005 SAY STR0030 SIZE 150,008 PIXEL OF oFld:aDialogs[1] //"Informe o periodo:"
		@ 045,055 MSGET cAno PICTURE "@E 9999" VALID !Empty(cMes) SIZE 020,008 PIXEL OF oFld:aDialogs[1]	                                          
		@ 045,080 SAY "/" SIZE  150, 8 PIXEL OF oFld:aDialogs[1]
		@ 045,085 MSGET cMes PICTURE "@E 99" VALID !Empty(cMes) SIZE  015,008 PIXEL OF oFld:aDialogs[1]
	
	
		//+-------------------
		//| Boton de MSDialog
		//+-------------------
		@ 055,178 BUTTON STR0013 SIZE 036,016 PIXEL ACTION ImpArq(Val(Subs(cCombo,1,1))) //"&Importar"
		@ 075,178 BUTTON STR0014 SIZE 036,016 PIXEL ACTION oDlg:End() //"&Sair"
	
		ACTIVATE MSDIALOG oDlg CENTER
	EndIf
		

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ImpArq ³ Autor ³ Mayra Camargo         ³ Data ³ 09.06.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Procesa archivo y modifica datos				              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Buenos Aires Argentina 			                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ImpArq(nOpc)

	Local nPos     	:= 0
	Local cLine    	:= ""
	Local cFile    	:= ""
	Local cTmpSA1     := ""//Criatrab(nil,.F.)
	Local cTmpSA2     := ""//Criatrab(nil,.F.)
	Local cArq 		:= ""
	Local aStru		:= {}
	Local lImp		:= .F. 
	Local nI      := 0
	Local nJ      := 0
	
	Private _cCont		:= 0
	Private dDataIni	:= ""
	Private dDataFim 	:= ""
	Private lAct		:= .F.
	Private lExistEmp := .F.
	Private nPerEmp  := 0
	private oTmpTable
	Private aEstSFH := SFH->(DBSTRUCT())
	Private dIniVige  := CTOD("//")
	Private dFinVige  := CTOD("//")
	Private cTmpTRD := Criatrab(Nil,.F.)
	
	// Seleciona o arquivo
	cFile := FGetFile()
		
	IF File(cFile) .And. !Empty(cFile)
	
		oTmpTable:= FWTemporaryTable():New("TRD") 
		oTmpTable:SetFields( aStru ) 
		oTmpTable:AddIndex("T1ORD1", {'CUIT'})
		//Creacion de la tabla
		oTmpTable:Create()
		     
		If lVBanco
			Processa( {|| lImp:=ImpASql(cFile)}, STR0015,STR0015, .T. )
		EndIf
		If !lImp
			If CreaTabla()
				Processa( {|| lImp:=ImpFile(cFile)}, STR0015,STR0015, .T. )
			EndIf
		End IF
		If lImp
			
			Processa( {|| lExistEmp := ProcEmp()} , STR0015,STR0019, .T. )
			
			For nI := 1 To Len(aSucEmp)
				For nJ := 1 To Len(aSucEmp[nI][1])
				
					lExistEmp :=  aSucEmp[nI][3]
					nPerEmp   := aSucEmp[nI][4]
					
					If (nOpc == 2 .Or. nOpc == 3) .And. lPer //Percepcion Clientes
						Processa( {|| PadReduc(@cTmpSA1, "A1", aSucEmp[nI][1][nJ])}, STR0015,STR0015, .T. )
						Processa( {|| ProcRegs(.T.,.T.,cTmpSA1, aSucEmp[nI][1][nJ])}, STR0015,STR0020, .T. ) //Clientes    Percepciones	
						
						If Select(cTmpSA1) <> 0
							(cTmpSA1)->(dbCloseArea()) 
							FErase(cTmpSA1 + GetDBExtension())
							FErase(cTmpSA1 + OrdBagExt())
						EndIf
					EndIf
					If nOpc == 1 .Or. nOpc == 3
						Processa( {|| PadReduc(@cTmpSA2, "A2", aSucEmp[nI][1][nJ])}, STR0015,STR0015, .T. )
						If lPer
							Processa( {|| ProcRegs(.F.,.T.,cTmpSA2, aSucEmp[nI][1][nJ])}, STR0015,STR0021, .T. )    //Proveedores Percepciones
						EndIf
						If lRet
							Processa( {|| ProcRegs(.F.,.F.,cTmpSA2, aSucEmp[nI][1][nJ])}, STR0019,STR0021, .T. ) //Proveedores Retenciones
						EndIf
						
						If Select(cTmpSA2) <> 0
							(cTmpSA2)->(dbCloseArea()) 
							FErase(cTmpSA2 + GetDBExtension())
							FErase(cTmpSA2 + OrdBagExt())
						EndIf
					EndIf
				Next
			Next
			If Select(cTmpTRD) <> 0
				(cTmpTRD)->(dbCloseArea())
			EndIf
			DelTab()	
		EndIf

	Else
		Return Nil
	EndIf
	
	If lAct
		MsgAlert(STR0023)
	Else
		MsgAlert(STR0024)
	End If         	
	oDlg:End()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Excluindo o arquivo temporario criado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If oTmpTable <> Nil  
		oTmpTable:Delete() 	
		oTmpTable := Nil 
	Endif	
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FGetFile ³ Autor ³ Ivan Haponczuk      ³ Data ³ 09.06.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Tela de seleção do arquivo txt a ser importado.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cRet - Diretori e arquivo selecionado.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Buenos Aires Argentina - MSSQL                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FGetFile()

	Local cRet := Space(50)
	
	oDlg01 := MSDialog():New(000,000,100,500,STR0018,,,,,,,,,.T.)//"Selecionar arquivo"
	
		oGet01 := TGet():New(010,010,{|u| If(PCount()>0,cRet:=u,cRet)},oDlg01,215,10,,{||ValExtFile(cRet)},,,,,,.T.,,,,,,,,,,"cRet")
		oBtn01 := TBtnBmp2():New(017,458,025,028,"folder6","folder6",,,{|| FGetDir(oGet01)},oDlg01,STR0018,,.T.)//"Selecionar arquivo"
		
		oBtn02 := SButton():New(035,185,1,{|| oDlg01:End() }         ,oDlg01,.T.,,)
		oBtn03 := SButton():New(035,215,2,{|| cRet:="",oDlg01:End() },oDlg01,.T.,,)
	
	oDlg01:Activate(,,,.T.,,,)

Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FGetDir  ³ Autor ³ Ivan Haponczuk      ³ Data ³ 09.06.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Tela para procurar e selecionar o arquivo nos diretorios   ³±±
±±³          ³ locais/servidor/unidades mapeadas.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oPar1 - Objeto TGet que ira receber o local e o arquivo    ³±±
±±³          ³         selecionado.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Buenos Aires Argentina - MSSQL                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FGetDir(oTGet)

	Local cDir := ""
	
	cDir := cGetFile(,STR0019,,,.T.,GETF_LOCALFLOPPY+GETF_LOCALHARD+GETF_NETWORKDRIVE)//"Selecionar arquivo"
	If !Empty(cDir)
		oTGet:cText := cDir
		oTGet:Refresh()
	Endif
	oTGet:SetFocus()

Return Nil

/*/-----------------------------------------------------------------------------------
//|	ImpFile: Procesa el archivo csv y coloca su contenido en tabla temporal TRD
//------------------------------------------------------------------------------------*/
Static Function ImpFile(cFile)

	Local cBuffer	 	:= ""
	Local nFor			:= 0
	Local nHandle		
	Local nX			:= 0
	Local lRet 			:= .F.
	Local cCuit			:= Space(TamSX3("A2_CGC")[1])
	Local nPosI			:= 0
	Local nPosF			:= 0
	Local cAux			:= ""
	
	dbSelectArea(cTmpTRD)
	(cTmpTRD)->(dbGoTop())	
	
	nHandle := FT_FUse(cFile)
	// Se hay error al abrir el archivo
	If nHandle = -1  
		MsgAlert(STR0016 + cFile + STR0017)	// El archivo	no puede abrirse.
		return .F.	
	Else
		// Se posiciona en la primera línea
		FT_FGoTop()
		
		nFor := FT_FLastRec()
		
		ProcRegua(nFor)
		
		While !FT_FEOF()   
			nX++
		
			nRecno 	:= FT_FRecno()
			IncProc(STR0006 + str(nX))  //"Procesando archivo..."
			cBuffer := FT_FReadLn() // lee cada línea del archivo
			cBuffer := Alltrim(cBuffer)
			aLinea  := {}
			
			aLinea := Separa(cBuffer, _SEPARADOR, .T.)
			
			If (cAno+cMes) != (SubStr(aLinea[2], 5, 4) + SubStr(aLinea[2], 3, 2))
				MsgAlert(STR0025)
				Return .F.
			EndIf
			
			If  !Empty(aLinea) //.And. (Substr(aLinea[1],3,1)=="-" .And. Substr(aLinea[1],12,1)=="-") //Solo procesa CUITS validos
				Reclock(cTmpTRD,.T.)
				(cTmpTRD)->CUIT		:= aLinea[4]
				(cTmpTRD)->FCHPUB    	:= aLinea[1]
				(cTmpTRD)->INIVIGE		:= aLinea[2] 
				(cTmpTRD)->FINVIGE 	:= aLinea[3]
				(cTmpTRD)->TIPO		:= aLinea[5]
				(cTmpTRD)->ALTA 		:= aLinea[6]
				(cTmpTRD)->MARCALIC 	:= aLinea[7]
				(cTmpTRD)->ALICPERC 	:= Replace(aLinea[8], ',', '.')
				(cTmpTRD)->ALICRETE 	:= Replace(aLinea[9], ',', '.')
				(cTmpTRD)->GRPPERC 	:= aLinea[10]
				(cTmpTRD)->GRPRETE 	:= aLinea[11]
				(cTmpTRD)->RAZONSOC  	:= REPLACE(aLinea[12],'"',"")
				(cTmpTRD)->(MsUnlock())
				lRet := .T.
			Endif
		    dIniVige := STOD(FormatDate((cTmpTRD)->INIVIGE))
			dFinVige := STOD(FormatDate((cTmpTRD)->FINVIGE))  		 
			FT_FSKIP() // Salta a siguiente línea
		EndDo
		
		// Fecha o Arquivo
		FT_FUSE()
		
	EndIf
				
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ProcRegs ³ Autor ³ M.Camargo		      ³ Data ³ 31.07.2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Tela para procurar e selecionar o arquivo nos diretorios   ³±±
±±³          ³ locais/servidor/unidades mapeadas.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oPar1 - Objeto TGet que ira receber o local e o arquivo    ³±±
±±³          ³         selecionado.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Buenos Aires Argentina - MSSQL                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcRegs(lCli,lPer,cTabla, cSucProc)

	Local aArea		:= getArea()
	Local cQuery	:= ""	
	Local cSA		:= ""
	Local cTmp		:= ""                              
  	Local aTmp		:= {}
  	Local nReg		:= 0
  	Local nI		:= 0
  	Local cClave	:= ""
  	Local cPref		:= IIF(lCli,"A1","A2")
  	Local lExiste	:= .F.
	Local cMsg		:= IIF(lCli,STR0020,STR0022)
	
	// Seleccionar clientes  que no estén bloqueados cuyo CUIT no esté vacío y no hayan sido eliminados
	// para todas las filiales
	
	cSA 	:= IIF(lCli,InitSqlName("SA1"),InitSqlName("SA2"))
	cTmp 	:= criatrab(nil,.F.)    
	cQuery := "SELECT " + cPref + "_COD ," 
	cQuery +=			  cPref + "_LOJA,"
	cQuery +=			  cPref + "_CGC,  "
	cQuery +=			  cPref + "_NOME "
	cQuery += "FROM "
	cQuery +=		cSA + " S"+ cPref + " " 
	cQuery += 	"WHERE "
	//cQuery +=  	"A1_MSBLQL <> '1'  AND "
	cQuery += 		cPref + "_CGC <> ' ' AND "
	cQuery += cPref + "_FILIAL = '" + xFilial("S"+cPref, cSucProc) + "' AND "
	cQuery +=	"D_E_L_E_T_ = ' ' "
	cQuery	+=	"ORDER BY " + cPref + "_CGC "
	
	cQuery := ChangeQuery(cQuery)                    

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cTmp,.T.,.T.) 
 
	Count to nCont
	(cTmp)->(dbGoTop())
        
   ProcRegua(nCont) 
	While (cTmp)->(!eof())      //Clientes/Proveedores
		nI++
    	IncProc(cMsg + str(nI))
    	cClave := (cTmp)->&(cPref+"_CGC")
		cClave := Replace(cClave, "-", "")
    	dbSelectArea(cTabla)
    	dbSetOrder(1)
    	
    	// Se realiza la busqueda por CUIT en la tabla Temporal 
    	If (cTabla)->(dbSeek(cClave))
    		lExiste := .T.	  					
    	End If    	
    	
    	BuscaSFH(cTmp,lCli,lPer,lExiste,cTabla,cSucProc)
    	  		
  		lExiste := .F.
    	(cTmp)->(dbSkip())	    
    End Do
    (cTmp)->(dbCloseArea()) 
      
    RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ BuscaSFH ³ Autor ³ M.Camargo		      ³ Data ³ 3.07.2013  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Busca y actualiza registros en SFH 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias - Tabla temp con los registros obtenidos de SA1/SA2 ³±±
±±³          ³ lCli   - Si .T. está procesando Clientes					  ³±±
±±³          ³ 			Si .F. está procesandoProveedores				  ³±±
±±³          ³ lExiste- Si .T. se encuentra CUIT de Cliente/Prov en 	  ³±±
±±³          ³ 			archivo excel 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Argentina 			                  			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function BuscaSFH(cAlias,lCli,lPer,lExiste,cTabla,cSucProc)

	Local aArea		:= getArea()
	Local cQuery	:= ""	
	Local cSFH		:= ""
	Local cTmp		:= ""                              
  	Local aTmp		:= {}
  	Local nReg		:= 0
  	Local cPref		:= IIF(lCli,"A1","A2")
  	Local j		:= 0
  	Local cPerAux	:= ""
  	Local lAliqP    := IIF(Val(Replace((cTabla)->ALICPERC, ',', '.')) == 0, .T., .F.)
  	Local lAliqR    := IIF(Val(Replace((cTabla)->ALICRETE, ',', '.')) == 0, .T., .F.)
  	Local aSFH      := {} 
  	Local dFecha    := RetFecha()
  	Local nAliq     := 0  	 	
  	nYear := YEAR(STOD(cPerVig+"01"))
	
	cSFH 	:= InitSqlName("SFH")
	cTmp 	:= criatrab(nil,.F.)  
	
		//Seleccionar cliente o proveedor de SFH  
		cQuery := "SELECT * "
		cQuery += "FROM "
		cQuery +=		cSFH + " SFH " 
		cQuery += 	"WHERE "
		cQuery += 	"FH_FILIAL ='" + xFilial("SFH", cSucProc)			+ "' AND "
		If lCli		
			cQuery +=  	"FH_CLIENTE='" + (cAlias)->A1_COD	  	+ "' AND "
			cQuery += 	"FH_LOJA   ='" + (cAlias)->A1_LOJA   	+ "' AND "
		Else
			cQuery +=  	"FH_FORNECE='" + (cAlias)->A2_COD		+ "' AND "
			cQuery += 	"FH_LOJA   ='" + (cAlias)->A2_LOJA   	+ "' AND "
		End IF
		
		If lPer
			cQuery +=	"FH_IMPOSTO='IBP' AND "
		Else	//	Retenciones a Proveedores
			cQuery +=	"FH_IMPOSTO='IBR' AND "
			cQuery += 	"FH_ZONFIS='CF' AND " 
		End If 
		
		cQuery +=	"D_E_L_E_T_ = ' ' "
		cQuery += "ORDER BY FH_FIMVIGE DESC"  
	
	cQuery := ChangeQuery(cQuery)                    
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cTmp,.T.,.T.)
	TCSetField(cTmp,"FH_INIVIGE","D",8,0)
	TCSetField(cTmp,"FH_FIMVIGE","D",8,0) 
 	 
   	Count to nCont
   (cTmp)->(dbGoTop())
       
	If nCont > 1
		(cTmp)->(dbSkip(nCont - 1))
		If !Empty((cTmp)->FH_FIMVIGE)
			(cTmp)->(dbGoTop())
		EndIf
	EndIf
    
    If (lCli .And. lPer)
    	nAliq := Val(Replace((cTabla)->ALICPERC, ',', '.'))
    ElseIf (!lCli .And. !lPer)
    	nAliq := Val(Replace((cTabla)->ALICRETE, ',', '.'))
    ElseIf !lCli .And. lPer 
    	nAliq := nPerEmp
    	lAliqP    := IIF(nPerEmp == 0, .T., .F.)
    EndIf
    
    nReg  := (cTmp)->R_E_C_N_O_ 
	If cTipoRG == "RES816-14"
	  

	    If (((lPer .And. lAliqP) .And. (lCli .Or. (!lCli .And. lExistEmp))) .Or. ((!lPer .And. lAliqR) .And. !lCli))
			If (nCont > 0 .and. lExiste) .Or. (nCont > 0 .And. !lCli .And. lPer .And. lExistEmp)
				If ((cTmp)->FH_ALIQ == 0 .And. (cTmp)->FH_PERCENT == 100)				
				SFH->(DBGOTO(nReg))
					If  SFH->(!EOF())
						Reclock("SFH",.F.)
							SFH->FH_FIMVIGE := dFinVige
							If SFH->FH_SITUACA $ "1|2" .OR. empty(SFH->FH_SITUACA)
								SFH->FH_SITUACA := "5"
							EndIf
							lAct := .T.
						SFH->(MsUnlock())
					EndIf
				ElseIf (((cTmp)->FH_ALIQ <> 0 .Or. (cTmp)->FH_PERCENT <> 100 ).And. ((cTmp)->FH_FIMVIGE < dFinVige) .Or. Empty((cTmp)->FH_FIMVIGE))
					SFH->(DBGOTO(nReg))
					actRegSFH(dIniVige)
					Reclock("SFH",.F.)
						If lPer
							SFH->FH_IMPOSTO   := "IBP"
							SFH->FH_ALIQ      := IIf(lCli, nAliq, nPerEmp)
						Else
							SFH->FH_IMPOSTO   := "IBR"
							SFH->FH_ALIQ      := nAliq	
						EndIf
						SFH->FH_PERCENT  := 100
						SFH->FH_PERCIBI  := "N"
						SFH->FH_APERIB   := "N"
						SFH->FH_ISENTO   := "N"
						SFH->FH_SITUACA  := "5"
						SFH->FH_INIVIGE  := dIniVige
						SFH->FH_FIMVIGE  := dFinVige
					SFH->(MsUnlock())
				ElseIf (((cTmp)->FH_ALIQ <> 0 .Or. (cTmp)->FH_PERCENT <> 100 ) .And. (cTmp)->FH_FIMVIGE == dFinVige)
					SFH->(DBGOTO(nReg))
					If  SFH->(!EOF())
						Reclock("SFH",.F.)
							If lPer
								SFH->FH_IMPOSTO 	    := "IBP"
								SFH->FH_ALIQ		    := IIf(lCli, nAliq, nPerEmp)
							Else
								SFH->FH_IMPOSTO 	    := "IBR"
								SFH->FH_ALIQ		    := nAliq	
							EndIf
							If SFH->FH_SITUACA $ "1|2" .OR. empty(SFH->FH_SITUACA)
								SFH->FH_SITUACA := "5"
							EndIf
							SFH->FH_PERCENT		:= 100
							SFH->FH_PERCIBI		:= "N"
							SFH->FH_ISENTO		:= "N"
							SFH->FH_APERIB		:= "N"
							SFH->FH_TIPO			:= Iif(Alltrim((cTabla)->TIPO)=="D","I","V")
							lAct := .T.
						SFH->(MsUnlock())
					EndIf
				EndIf 
			ElseIf nCont == 0 .And. (!lCli .And. lPer .And. lExistEmp)  //.And. !((cTmp)->FH_FIMVIGE = '')
				Reclock("SFH",.T.)
					SFH->FH_FILIAL		:= xFilial("SFH", cSucProc)
					SFH->FH_AGENTE       := "N"
					If lCli
						SFH->FH_CLIENTE		:= (cAlias)->A1_COD
					Else  
						SFH->FH_FORNECE	:=	(cAlias)->A2_COD
					EndIf
					SFH->FH_LOJA		    := (cAlias)->&(cPref+"_LOJA")
					SFH->FH_NOME         := (cAlias)->&(cPref+"_NOME")
					If lPer
						SFH->FH_IMPOSTO 	    := "IBP"
						SFH->FH_ALIQ		    := IIf(lCli, nAliq, nPerEmp)
					Else
						SFH->FH_IMPOSTO 	    := "IBR"
						SFH->FH_ALIQ		    := nAliq	
					EndIf
					SFH->FH_PERCIBI		:= "N"
					SFH->FH_ISENTO		:= "N"
					SFH->FH_APERIB		:= "N"
					SFH->FH_ZONFIS		:= "CF"
					SFH->FH_TIPO		    := Iif(Alltrim((cTabla)->TIPO)=="D","I","V")
					SFH->FH_PERCENT		:= 100
					SFH->FH_INIVIGE		:= dIniVige
					SFH->FH_FIMVIGE		:= dFinVige
					SFH->FH_SITUACA      := "5"
					lAct := .T.
				SFH->(MsUnlock())
			ElseIf nCont == 0 .And. lExiste  .And. !(!lCli .And. lPer)  //Percepcion Clientes/Retencion a Proveedores: Alicuota cero en el padron (No existe el registro en SFH)
					Reclock("SFH",.T.)
					SFH->FH_FILIAL		:= xFilial("SFH", cSucProc)
					SFH->FH_AGENTE      := "N"
					If lCli
						SFH->FH_CLIENTE	:= (cAlias)->A1_COD
					Else  
						SFH->FH_FORNECE	:=	(cAlias)->A2_COD
					EndIf
					SFH->FH_LOJA	 	:= (cAlias)->&(cPref+"_LOJA")
					SFH->FH_NOME        := (cAlias)->&(cPref+"_NOME")
					If lPer
						SFH->FH_IMPOSTO	:= "IBP"
						SFH->FH_ALIQ	:= nAliq
					Else
						SFH->FH_IMPOSTO	:= "IBR"
						SFH->FH_ALIQ	:= nAliq	
					EndIf
					SFH->FH_PERCIBI		:= "N"
					SFH->FH_ISENTO		:= "N"
					SFH->FH_APERIB		:= "N"
					SFH->FH_ZONFIS		:= "CF"   
					SFH->FH_SITUACA		:= "5"
					SFH->FH_TIPO			:= Iif(Alltrim((cTabla)->TIPO)=="D","I","V")
					SFH->FH_PERCENT		:= 100
					SFH->FH_INIVIGE		:= dIniVige
					SFH->FH_FIMVIGE		:= dFinVige
					lAct := .T.
				SFH->(MsUnlock())	
			ElseIf nCont > 0 .And. ((!lExiste .And. (lCli .Or. (!lCli .And. !lPer))) .Or. (!lCli .And. lPer .And. !lExistEmp))
				SFH->(DBGOTO(nReg))
				If  SFH->(!EOF())
					If SFH->FH_FIMVIGE > dFecha .Or. Empty(SFH->FH_FIMVIGE)
						Reclock("SFH",.F.)
							SFH->FH_FIMVIGE := dFecha
							lAct := .T.
						SFH->(MsUnlock())
					EndIf
				EndIf	
			EndIf
		ElseIf (lCli .And. !lAliqP .And. lPer) .Or. (!lCli .And. !lAliqR .And. !lPer) .Or. (!lCli .And. !lAliqP .And. lPer .And. lExistEmp)
			If (nCont > 0 .and. lExiste) .Or. (nCont > 0 .And. !lCli .And. lPer .And. lExistEmp)
				If ((lPer .And. (cTmp)->FH_ALIQ == nAliq) .Or. (!lPer .And. (cTmp)->FH_ALIQ == nAliq))         
					SFH->(DBGOTO(nReg))
					If  SFH->(!EOF())
						Reclock("SFH",.F.)
							SFH->FH_FIMVIGE := dFinVige
							If SFH->FH_SITUACA $ "1|2" .OR. empty(SFH->FH_SITUACA)
								SFH->FH_SITUACA := "5"
							EndIf
							lAct := .T.
						SFH->(MsUnlock())
					EndIf
				ElseIf ((lPer .And. (cTmp)->FH_ALIQ != nAliq) .Or. (!lPer .And. (cTmp)->FH_ALIQ != nAliq))
					If  (cTmp)->FH_FIMVIGE == dFinVige  
						SFH->(DBGOTO(nReg))
						If  SFH->(!EOF())
							Reclock("SFH",.F.)
							If lPer
								SFH->FH_ALIQ		:= IIf(lCli, nAliq, nPerEmp)
							Else
								SFH->FH_ALIQ		:= nAliq
							EndIf  
							If SFH->FH_SITUACA $ "1|2" .OR. empty(SFH->FH_SITUACA)
								SFH->FH_SITUACA := "5"
							EndIf 
							SFH->FH_PERCENT		:= 0
							SFH->FH_PERCIBI		:= IIf(lPer, "S", "N")
							SFH->FH_APERIB		:= IIf(lPer, "S", "N")					
							SFH->FH_ISENTO		:= "N"
							SFH->FH_TIPO			:= Iif(Alltrim((cTabla)->TIPO)=="D","I","V")
							lAct := .T.
							SFH->(MsUnlock())
						EndIf
					Elseif   ((cTmp)->FH_FIMVIGE < dFinVige .OR. Empty((cTmp)->FH_FIMVIGE)) 
						SFH->(DBGOTO(nReg))
						actRegSFH(dIniVige)
						Reclock("SFH",.F.)
							If lPer
								SFH->FH_IMPOSTO   := "IBP"
								SFH->FH_ALIQ      := IIf(lCli, nAliq, nPerEmp)
							Else
								SFH->FH_IMPOSTO   := "IBR"
								SFH->FH_ALIQ      := nAliq	
							EndIf
							SFH->FH_AGENTE		:= "S"
							SFH->FH_PERCENT      := 0
							SFH->FH_SITUACA      := "5"
							SFH->FH_PERCIBI		:= IIf(lPer, "S", "N")
							SFH->FH_APERIB		:= IIf(lPer, "S", "N")
							SFH->FH_ISENTO		:= "N"
							SFH->FH_INIVIGE      := dIniVige
							SFH->FH_FIMVIGE      := dFinVige
						SFH->(MsUnlock())
						lAct := .T.
					EndIf
				EndIf
			ElseIf nCont > 0 .And. !lExiste
					SFH->(DBGOTO(nReg))
					If  SFH->(!EOF())
						If SFH->FH_FIMVIGE > dFecha .Or. Empty(SFH->FH_FIMVIGE)
							Reclock("SFH",.F.)
								SFH->FH_FIMVIGE := dFecha
								lAct := .T.
							SFH->(MsUnlock())
						EndIf
					EndIf	
			ElseIf (nCont == 0 .And. lExiste) .And. ((lCli .And. !lAliqP) .Or. (!lCli .And. !lAliqR .And. !lPer))
				Reclock("SFH",.T.)
					SFH->FH_AGENTE        := "S"
					If lCli
						SFH->FH_FILIAL		:= xFilial("SFH", cSucProc)
						SFH->FH_CLIENTE		:= (cAlias)->A1_COD
					Else
						SFH->FH_FILIAL		:= xFilial("SFH", cSucProc)  
						SFH->FH_FORNECE	:=	(cAlias)->A2_COD
					EndIf
					SFH->FH_LOJA		    := (cAlias)->&(cPref+"_LOJA")
					SFH->FH_NOME         := (cAlias)->&(cPref+"_NOME")
					If lPer
						SFH->FH_IMPOSTO 	    := "IBP"
						SFH->FH_ALIQ		    := nAliq
					Else
						SFH->FH_IMPOSTO 	    := "IBR"
						SFH->FH_ALIQ		    := nAliq	
					EndIf
					SFH->FH_PERCIBI		:= IIf(lPer, "S", "N")
					SFH->FH_ISENTO		:= "N"
					SFH->FH_APERIB		:= IIf(lPer, "S", "N")
					SFH->FH_ZONFIS		:= "CF"
					SFH->FH_TIPO		    := Iif(Alltrim((cTabla)->TIPO)=="D","I","V")
					SFH->FH_INIVIGE		:= dIniVige
					SFH->FH_FIMVIGE		:= dFinVige
					SFH->FH_SITUACA      := "5"
					lAct := .T.
				SFH->(MsUnlock())	
			EndIf
		ElseIf nCont > 0 .And. ((!lExiste .And. (lCli .Or. (!lCli .And. !lPer))) .Or. (!lCli .And. lPer .And. !lExistEmp))
			SFH->(DBGOTO(nReg))
			If  SFH->(!EOF())
				If SFH->FH_FIMVIGE > dFecha .Or. Empty(SFH->FH_FIMVIGE)
					Reclock("SFH",.F.)
						SFH->FH_FIMVIGE := dFecha
						lAct := .T.
					SFH->(MsUnlock())
				EndIf
			EndIf
		EndIf
		
	ElseIf cTipoRG == "RES364-16"
		
		//(Cliente, Percepcion y Aliq Cero) o (Proveedor, Percepcion, Aliq Cero y Existe CUIT de Emp) o (Proveedor, Retencion y Aliq Cero)
		If ((lCli .And. lPer .And. lAliqP) .Or. (!lCli .And. lPer .And. lAliqP .And. lExistEmp) .Or. (!lCli .And. !lPer .And. lAliqR))
			If (nCont > 0 .and. lExiste) .Or. (!lCli .And. lPer .And. lAliqP .And. lExistEmp .And. nCont > 0)
				If ((!((cTmp)->FH_SITUACA $ "2|3|5") .And. (cTmp)->FH_ISENTO <> "S") .Or. ((cTmp)->FH_FIMVIGE <=  dIniVige) .And. !Empty((cTmp)->FH_FIMVIGE))
					If ((cTmp)->FH_ALIQ == 0 .And. (cTmp)->FH_PERCENT == 100)
						SFH->(DBGOTO(nReg))
						If  SFH->(!EOF())
							Reclock("SFH",.F.)
								SFH->FH_FIMVIGE := dFinVige
								SFH->FH_SITUACA := "1"
								lAct := .T.
							SFH->(MsUnlock())
						EndIf
					ElseIf (((cTmp)->FH_ALIQ <> 0 .Or. (cTmp)->FH_PERCENT <> 100 ).And. ((cTmp)->FH_FIMVIGE < dFinVige) .Or. Empty((cTmp)->FH_FIMVIGE))
							SFH->(DBGOTO(nReg))
							actRegSFH(dIniVige)
							Reclock("SFH",.F.)
								If lPer
									SFH->FH_IMPOSTO   := "IBP"
									SFH->FH_ALIQ      := IIf(lCli, nAliq, nPerEmp)
								Else
									SFH->FH_IMPOSTO   := "IBR"
									SFH->FH_ALIQ      := nAliq	
								EndIf
								SFH->FH_PERCENT  := 100
								SFH->FH_PERCIBI  := "N"
								SFH->FH_APERIB   := "N"
								SFH->FH_ISENTO   := "N"
								SFH->FH_SITUACA  := "1"
								SFH->FH_INIVIGE  := dIniVige
								SFH->FH_FIMVIGE  := dFinVige
							SFH->(MsUnlock())
							lAct := .T.
					ElseIf (((cTmp)->FH_ALIQ <> 0 .Or. (cTmp)->FH_PERCENT <> 100 ) .And. (cTmp)->FH_FIMVIGE == dFinVige)
						SFH->(DBGOTO(nReg))
						If  SFH->(!EOF())
							Reclock("SFH",.F.)
								If lPer
									SFH->FH_IMPOSTO   := "IBP"
									SFH->FH_ALIQ      := IIf(lCli, nAliq, nPerEmp)
								Else
									SFH->FH_IMPOSTO   := "IBR"
									SFH->FH_ALIQ      := nAliq	
								EndIf
								SFH->FH_PERCENT		:= 100
								SFH->FH_PERCIBI		:= "N"
								SFH->FH_APERIB		:= "N"
								SFH->FH_ISENTO		:= "N"
								SFH->FH_SITUACA      := "1"
								SFH->FH_INIVIGE  := dIniVige
								SFH->FH_FIMVIGE  := dFinVige
								lAct := .T.
							SFH->(MsUnlock())
						EndIf
					EndIf
				EndIf
			ElseIf  (nCont == 0 .And. lExiste) .Or. (!lCli .And. lPer .And. lAliqP .And. lExistEmp)
				Reclock("SFH",.T.)
					SFH->FH_FILIAL		:= xFilial("SFH", cSucProc)
					SFH->FH_AGENTE       := "N"
					If lCli
						SFH->FH_CLIENTE		:= (cAlias)->A1_COD
					Else  
						SFH->FH_FORNECE	:=	(cAlias)->A2_COD
					EndIf
					SFH->FH_LOJA		    := (cAlias)->&(cPref+"_LOJA")
					SFH->FH_NOME         := (cAlias)->&(cPref+"_NOME")
					If lPer
						SFH->FH_IMPOSTO 	    := "IBP"
						SFH->FH_ALIQ		    := IIf(lCli, nAliq, nPerEmp)
					Else
						SFH->FH_IMPOSTO 	    := "IBR"
						SFH->FH_ALIQ		    := nAliq	
					EndIf
					SFH->FH_PERCIBI		:= "N"
					SFH->FH_ISENTO		:= "N"
					SFH->FH_APERIB		:= "N"
					SFH->FH_ZONFIS		:= "CF"
					SFH->FH_TIPO		    := Iif(Alltrim((cTabla)->TIPO)=="D","I","V")
					SFH->FH_PERCENT		:= 100
					SFH->FH_INIVIGE		:= dIniVige
					SFH->FH_FIMVIGE		:= dFinVige
					SFH->FH_SITUACA      := "1"
					lAct := .T.
				SFH->(MsUnlock())
			ElseIf nCont > 0 .And. !lExiste
				SFH->(DBGOTO(nReg))
				If  SFH->(!EOF())
					If SFH->FH_FIMVIGE > dFecha .Or. Empty(SFH->FH_FIMVIGE)
						Reclock("SFH",.F.)
							SFH->FH_FIMVIGE := dFecha
							lAct := .T.
						SFH->(MsUnlock())
					EndIf
				EndIf
			EndIf
		//(Cliente, Percepcion y Aliq <> Cero) o (Proveedor, Percepcion, Aliq Cero y Existe CUIT de Emp) o (Proveedor, Retencion y Aliq Cero)
		ElseIf ((lCli .And. lPer .And. !lAliqP) .Or. (!lCli .And. lPer .And. !lAliqP .And. lExistEmp) .Or. (!lCli .And. !lPer .And. !lAliqR))
			If (nCont > 0 .and. lExiste) .Or. (!lCli .And. lPer .And. !lAliqP .And. lExistEmp .And. nCont > 0)
				If ((!((cTmp)->FH_SITUACA $ "2|3|5") .And. (cTmp)->FH_ISENTO <> "S") .Or. ((cTmp)->FH_FIMVIGE <=  dIniVige) .And. !Empty((cTmp)->FH_FIMVIGE))
					If ((cTmp)->FH_ALIQ == nAliq)
						SFH->(DBGOTO(nReg))
						If  SFH->(!EOF())
							Reclock("SFH",.F.)
								SFH->FH_FIMVIGE := dFinVige
								SFH->FH_SITUACA := "1"
								lAct := .T.
							SFH->(MsUnlock())
						EndIf
					ElseIf (((cTmp)->FH_ALIQ <> nAliq).And. ((cTmp)->FH_FIMVIGE < dFinVige) .Or. Empty((cTmp)->FH_FIMVIGE))
							SFH->(DBGOTO(nReg))
							actRegSFH(dIniVige)
							Reclock("SFH",.F.)
								If lPer
									SFH->FH_IMPOSTO   := "IBP"
									SFH->FH_ALIQ      := IIf(lCli, nAliq, nPerEmp)
								Else
									SFH->FH_IMPOSTO   := "IBR"
									SFH->FH_ALIQ      := nAliq	
								EndIf
								SFH->FH_AGENTE		:= "S"
								SFH->FH_PERCENT      := 0
								SFH->FH_SITUACA      := "1"
								SFH->FH_PERCIBI		:= IIf(lPer, "S", "N")
								SFH->FH_APERIB		:= IIf(lPer, "S", "N")
								SFH->FH_ISENTO		:= "N"
								SFH->FH_INIVIGE      := dIniVige
								SFH->FH_FIMVIGE      := dFinVige
							SFH->(MsUnlock())
							lAct := .T.
					ElseIf (((cTmp)->FH_ALIQ <> nAliq) .And. (cTmp)->FH_FIMVIGE == dFinVige)
						SFH->(DBGOTO(nReg))
						If  SFH->(!EOF())
							Reclock("SFH",.F.)
								If lPer
									SFH->FH_IMPOSTO   := "IBP"
									SFH->FH_ALIQ      := IIf(lCli, nAliq, nPerEmp)
								Else
									SFH->FH_IMPOSTO   := "IBR"
									SFH->FH_ALIQ      := nAliq	
								EndIf
								SFH->FH_AGENTE		:= "S"
								SFH->FH_PERCENT		:= 0
								SFH->FH_SITUACA      := "1"
								SFH->FH_PERCIBI		:= IIf(lPer, "S", "N")
								SFH->FH_APERIB		:= IIf(lPer, "S", "N")
								SFH->FH_ISENTO		:= "N"
								SFH->FH_INIVIGE      := dIniVige
								SFH->FH_FIMVIGE      := dFinVige
								lAct := .T.
							SFH->(MsUnlock())
						EndIf
					EndIf
				EndIf
			ElseIf  nCont == 0 .And. lExiste .And. !(!lCli .And. lPer)//.And. !((cTmp)->FH_FIMVIGE = '')
				Reclock("SFH",.T.)
					SFH->FH_FILIAL		:= xFilial("SFH", cSucProc)
					SFH->FH_AGENTE       := "S"
					If lCli
						SFH->FH_CLIENTE		:= (cAlias)->A1_COD
					Else  
						SFH->FH_FORNECE	:=	(cAlias)->A2_COD
					EndIf
					SFH->FH_LOJA		    := (cAlias)->&(cPref+"_LOJA")
					SFH->FH_NOME         := (cAlias)->&(cPref+"_NOME")
					If lPer
						SFH->FH_IMPOSTO 	    := "IBP"
						SFH->FH_ALIQ		    := IIf(lCli, nAliq, nPerEmp)
					Else
						SFH->FH_IMPOSTO 	    := "IBR"
						SFH->FH_ALIQ		    := nAliq	
					EndIf
					SFH->FH_PERCIBI		:= IIf(lPer, "S", "N")
					SFH->FH_APERIB		:= IIf(lPer, "S", "N")
					SFH->FH_ISENTO		:= "N"
					SFH->FH_ZONFIS		:= "CF"
					SFH->FH_TIPO		    := Iif(Alltrim((cTabla)->TIPO)=="D","I","V")
					SFH->FH_PERCENT		:= 0
					SFH->FH_INIVIGE		:= dIniVige
					SFH->FH_FIMVIGE		:= dFinVige
					SFH->FH_SITUACA      := "1"
					lAct := .T.
				SFH->(MsUnlock())
			ElseIf nCont > 0 .And. !lExiste
				SFH->(DBGOTO(nReg))
				If  SFH->(!EOF())
					If SFH->FH_FIMVIGE > dFecha .Or. Empty(SFH->FH_FIMVIGE)
						Reclock("SFH",.F.)
							SFH->FH_FIMVIGE := dFecha
							lAct := .T.
						SFH->(MsUnlock())
					EndIf
				EndIf
			EndIf
		ElseIf nCont > 0 .And. (!lCli .And. lPer .And. !lExistEmp)
			SFH->(DBGOTO(nReg))
			If  SFH->(!EOF())
				If SFH->FH_FIMVIGE > dFecha .Or. Empty(SFH->FH_FIMVIGE)
					Reclock("SFH",.F.)
						SFH->FH_FIMVIGE := dFecha
						lAct := .T.
					SFH->(MsUnlock())
				EndIf
		
		
			EndIf			
		EndIf
		
	EndIf
	
	(cTmp)->(dbCloseArea())
	RestArea(aArea)
Return


/*/-----------------------------------------------------------------------------------
//|	Procesa empresas
//------------------------------------------------------------------------------------*/
Static Function ProcEmp()//lPadRed
		
		
	Local aFils    := {}
	Local nPosEmp  := 0
	Local nPosFil  := 0
	Local lRet     := .F.
	Local aArea	 := getArea()
	Local cGrpComp := Alltrim(FwGrpCompany())
	
	dbSelectArea("SM0")
	dbSetOrder(1)
	SM0->(dbgotop())
	
	While SM0->(!EOF()) //Se recorre SM0

	
		If !Empty(SM0->M0_CGC) .And. Alltrim(SM0->M0_CODIGO) ==cGrpComp
						
			nPosEmp := aScan( aSucEmp,{|x| x[2] == Alltrim(SM0->M0_CGC)} )
			If nPosEmp == 0
				lRet := VldCuitEmp(Alltrim(SM0->M0_CGC))
				
				
				aAdd(aSucEmp, {{}, Alltrim(SM0->M0_CGC), lRet, nPerEmp})
				
				nPosFil := aScan( aFils,{|x| x == xFilial("SFH", SM0->M0_CODFIL)} )
				If nPosFil == 0
					aAdd(aSucEmp[Len(aSucEmp)][1], SM0->M0_CODFIL)
					aAdd(aFils, xFilial("SFH", SM0->M0_CODFIL))
				ElseIf Len(aSucEmp[Len(aSucEmp)][1]) == 0
					aAdd(aSucEmp[Len(aSucEmp)][1], SM0->M0_CODFIL)
				EndIf
			Else
				nPosFil := aScan( aFils,{|x| x == xFilial("SFH", SM0->M0_CODFIL)} )
				If nPosFil == 0
					aAdd(aSucEmp[nPosEmp][1], SM0->M0_CODFIL)
					aAdd(aFils, xFilial("SFH", SM0->M0_CODFIL))
				EndIf
			EndIf
		EndIf
		SM0->(DbSkip())
	EndDo



	






	If cTipoRG == "RES816-14"
		dbSelectArea("CCO")
		CCO->(dbSetOrder(1))
		

		If CCO->(dbseek(XFILIAL("CCO")+"CF")) .and. lRet
			RecLock("CCO",.F.)
				CCO->CCO_TIPO:= "X"
			CCO->(MsUnlock())
			lAct := .T.



		ElseIf 	CCO->(dbseek(XFILIAL("CCO")+"CF")) .and. !lRet 
			
			If CCO->CCO_TIPO == "X" 
				RecLock("CCO",.F.)
					CCO->CCO_TIPO:= "I"
				CCO->(MsUnlock())
				lAct := .T.
			EndIf
		EndIf
	EndIf

	RestArea(aArea)

Return lRet


/*/+------------------------------------------------------------------------------------+
///|Valida Formato de Fecha de vigencia AAAAMMM al ser introducido						|
///+------------------------------------------------------------------------------------+*/

Static Function ValidaVige()

	Local lRet	:= .T.
	Local dPer	:= STOD(cPerVig + "01")
	
	If !(YEAR(dPer)<>0)
		MsgAlert(STR0025)
		lRet:= .F.
	End If

Return lRet

Static Function ValExtFile(cNomeFile)
	Local lRet := .T.
	Local cExt	:= Substr(cNomeFile,len(cNomeFile)-2)//Substr(cNomeFile,at(".",cNomeFile)+1)
	
	If Empty(UPPER(cNomeFile)) .or. !(cExt $"csv|CSV|txt|TXT")
		MsgAlert(STR0026)
		lRet := .F.
	End If

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ValidChk ³ Autor ³ Paulo Augusto       ³ Data ³ 30.03.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Programa que impede o uso do check de retencao para        ³±±
±±³          ³ clientes.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cPar01 - Variavel com o valor escolhido no combo.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet - .T. se validado ou .F. se incorreto                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Buenos Aires Argentina                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static function ValidChk(cCombo)
		
	If lRet == .T. .and. Subs(cCombo,1,1) $ "2"    // Cliente nao tem retenção
		lRet :=.F.
	EndIf	
	oChk2:Refresh()

Return lRet

Static Function FormatDate(cDate)
Local cFecha := 0
	cFecha := SubStr(cDate, 5, 4) + SubStr(cDate, 3, 2) + SubStr(cDate, 1, 2)
Return cFecha


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³RetFecha  ³ Autor ³ Raul Ortiz	      ³ Data ³ 18/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcion para actualizar la tabla de Ingresos Brutos - SFH  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cFecha - Fecha del proceso                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Ultimo día del mes correspondiente                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Buenos Aires Argentina - MSSQL                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetFecha()
	Local cDia := 0
	Local cMesAnt := ""
	Local nAnio := 0
	Local dFecha := CTOD("//")
    
	cMesAnt := IIF(cMes $ "01", "12", StrZero(Val(cMes) - 1, 2))
	nAnio := IIf(cMesAnt == "12", Val(cAno) - 1, Val(cAno))
		
	Do case
	Case cMesAnt == "02"
   		If (nAnio%4) == 0
   		    If (nAnio%100) == 0 
   		    	If (nAnio%400) == 0
	   				cDia := "29"
	   			Else
		   			cDia := "28"
	   			EndIf
   		    Else
   		     	cDia := "29"	
   		    EndIf	
   		Else
			cDia := "28"
		EndIf 	
	Case cMesAnt $ "04|06|09|11"
		cDia := "30"
	Case cMesAnt $ "01|03|05|07|08|10|12"
		cDia := "31"		
	EndCase
	
	dFecha := STOD(Alltrim(STR(nAnio)) + cMesAnt + cDia)
Return dFecha

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³RetFecha  ³ Autor ³ Raul Ortiz	      ³ Data ³ 18/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcion para actualizar la tabla de Ingresos Brutos - SFH  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cFecha - Fecha del proceso                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Ultimo día del mes correspondiente                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Buenos Aires Argentina - MSSQL                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldTipoRG(nTipoProc)
	If nTipoProc == 1
		cTipoRG := "RES816-14" //Padron Alicuotas Diferenciales y Otros (TRKDBT)
		cTitulo1 := STR0005
		cInfo1   := STR0009
		cInfo2   := STR0010
	ElseIf nTipoProc == 2
		cTipoRG := "RES364-16" //Padron Regimenes Generales (TVYLAK)
		cTitulo1 := STR0031
		cInfo1   := STR0032
		cInfo2   := STR0033
	EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³RetFecha  ³ Autor ³ Raul Ortiz	      ³ Data ³ 18/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcion para actualizar la tabla de Ingresos Brutos - SFH  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cFecha - Fecha del proceso                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Ultimo día del mes correspondiente                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Buenos Aires Argentina - MSSQL                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function actRegSFH(dFchPro)
Local i := 0
Local j := 0
Local aSFHTemp := {}

	aSFHTemp := {}
	
	For i:=1 to len(aEstSFH)
		aADD(aSFHTemp,{aEstSFH[i],SFH->&(aEstSFH[i][1])}) 
	Next i
	
	Reclock("SFH",.F.)
		SFH->FH_FIMVIGE    :=  dFchPro-1
	SFH->(MsUnlock())
	
	Reclock("SFH",.T.)
		For j := 1 to Len(aSFHTemp)
			SFH->&(aSFHTemp[j][1][1]) := aSFHTemp[j][2]
		Next j
	SFH->(MsUnlock())
							
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CreaTabla ³ Autor ³ Luis Samaniego      ³ Data ³ 11/10/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Crea tabla en base de datos                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CreaTabla()
Local cIndex	:= ""
Local aStru		:= {}
Local lCrea := .F.
	
		If Select(cTmpTRD) <> 0
			(cTmpTRD)->(dbCloseArea()) 
		EndIf
	
		If ( !MsFile(cTmpTRD,,__cRdd) )
			lCrea := .T.
		Else
			lCrea := DelTab()
		Endif
		
		If lCrea
			AADD(aStru,{ "FCHPUB",	"C",  8, 0})
			AADD(aStru,{ "INIVIGE",	"C",  8, 0})
			AADD(aStru,{ "FINVIGE",	"C",  8, 0})
			AADD(aStru,{ "CUIT",		"C",  14, 0})
			AADD(aStru,{ "TIPO",		"C",  1, 0})
			AADD(aStru,{ "ALTA",		"C",  1, 0})
			AADD(aStru,{ "MARCALIC",	"C",  1, 0})
			AADD(aStru,{ "ALICPERC",	"C",  6, 0})
			AADD(aStru,{ "ALICRETE",	"C",  6, 0})
			AADD(aStru,{ "GRPPERC",	"C",  6, 0})
			AADD(aStru,{ "GRPRETE",	"C",  6, 0})
			AADD(aStru,{ "RAZONSOC",	"C",  100, 0})
			MsCreate(cTmpTRD,aStru,__cRdd)
		EndIf
		
		DbUseArea(.T.,__cRdd,cTmpTRD,cTmpTRD,.T.)

		cIndex := cTmpTRD+"1"
		If ( !MsFile(cTmpTRD,cIndex, __cRdd) )
			// Crear indice x CUIT
			DbCreateInd(cIndex,"CUIT",{|| "CUIT" })
		EndIf
		Set Index to (cIndex)

Return lCrea

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³DelTab    ³ Autor ³ Luis Samaniego      ³ Data ³ 11/10/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Elimina tabla temporal de la base de datos                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DelTab()
Local cQuery 	:= ""
Local lRet 	:= .T.
	
	If TCCanOpen(cTmpTRD)
	   	cQuery := "DROP TABLE " + cTmpTRD           
		If TcSqlExec(cQuery) <> 0
			MsgAlert(STR0036)
			lRet := .F.
		EndIf
	EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ImpASql   ³ Autor ³ Luis Samaniego      ³ Data ³ 11/10/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inserta padron en tabla de base de datos MSSQL             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpASql(cFile)
Local lImpSql := .T.
Local cQry  := ""

	cQry := "CREATE TABLE dbo." + cTmpTRD
	cQry += "(" 
	cQry += " FCHPUB		varchar(8) , "	//Fecha Vigencia Desde
	cQry += " INIVIGE		varchar(8) , "	//Fecha Vigencia Hasta
	cQry += " FINVIGE		varchar(8) , " 	//Numero de Cuit
	cQry += " CUIT 		varchar(14) , "	//Fecha de Publicacion
	cQry += " TIPO		varchar(1) , "	//Tipo-Contr_Insc
	cQry += " ALTA		varchar(1) , "	//Marca-alta-sujeto
	cQry += " MARCALIC	varchar(1) , "	//Marca-alicuota
	cQry += " ALICPERC	varchar(6) , "	//Alicuota- Percepcion
	cQry += " ALICRETE	varchar(6) , "	//Alicuota- Retencion
	cQry += " GRPPERC		varchar(6) , "	//Nro-Grupo-Percepcion
	cQry += " GRPRETE		varchar(6) , "	//Nro-Grupo-Retencion
	cQry += " RAZONSOC	varchar(60) "	//Razon Social
	cQry += ")"
	
	If TCSqlExec( cQry ) <> 0
		UserException( "Error en la creacion de tabla FISA067" + CRLF + TCSqlError() )
	Else 
		lImpSql := .T.
	EndIf
	
	cQry := "BULK INSERT dbo." + cTmpTRD + " FROM '" + cFile + "' WITH ( BATCHSIZE = 30000 , DATAFILETYPE = 'char', FIELDTERMINATOR = '"+_SEPARADOR+"',ROWTERMINATOR = '\n' )"
	
	
	If  TCSqlExec( cQry ) <> 0
		lImpSql := .F.
	Endif 

Return lImpSql

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PadReduc  ³ Autor ³ Luis Samaniego      ³ Data ³ 11/10/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Crea Padron Reducido                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PadReduc(cTmpSA, cTabla, cSucProc)
Local lImpSql := .F.
Local cQry    := ""
Local aStru   := {}
	
	AADD(aStru,{ "FCHPUB" ,   "C",  8, 0})
	AADD(aStru,{ "INIVIGE" ,  "C",  8, 0})
	AADD(aStru,{ "FINVIGE" ,  "C",  8, 0})
	AADD(aStru,{ "CUIT" ,     "C",  14, 0})
	AADD(aStru,{ "TIPO" ,     "C",  1, 0})
	AADD(aStru,{ "ALTA" ,     "C",  1, 0})
	AADD(aStru,{ "MARCALIC" , "C",  1, 0})
	AADD(aStru,{ "ALICPERC" , "C",  6, 0})
	AADD(aStru,{ "ALICRETE" , "C",  6, 0})
	AADD(aStru,{ "GRPPERC" ,  "C",  6, 0})
	AADD(aStru,{ "GRPRETE" ,  "C",  6, 0})
	AADD(aStru,{ "RAZONSOC" , "C",  100, 0})
	
	cTmpSA := CriaTrab(aStru,.T.)
	dbUseArea(.T.,__LOCALDRIVER,cTmpSA,cTmpSA,.T.,.F.)
	IndRegua(cTmpSA,cTmpSA,"CUIT")
	
	cQry := " SELECT * FROM " + cTmpTRD + ", " + InitSqlName("S"+cTabla) + " " + "S"+cTabla
	cQry += " WHERE " + cTmpTRD + ".CUIT = " + "S"+cTabla + "." + cTabla + "_CGC AND "
	cQry += "S" +cTabla + "." + cTabla + "_FILIAL = '" + xFilial("S" + cTabla, cSucProc) + "'"
	cQry += " AND " + "S"+cTabla + ".D_E_L_E_T_ = ' ' "
	cQry += " ORDER BY " + cTmpTRD + ".CUIT "
	
	cQry := ChangeQuery(cQry)      
	SqlToTrb(cQry,aStru,cTmpSA)
	dbSelectArea(cTmpSA)
	(cTmpSA)->(dbSetOrder(1))
	(cTmpSA)->(dbGoTop())  
	 
	If(cTmpSA)->(!EOF())    
		dIniVige := STOD(FormatDate((cTmpSA)->INIVIGE))
		dFinVige := STOD(FormatDate((cTmpSA)->FINVIGE))
	EndIf
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VldCuitEmp³ Autor ³ Luis Samaniego      ³ Data ³ 11/10/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida si existe CUIT de empresa en padron                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldCuitEmp(cCuitEmp)
Local lImpSql := .F.
Local cQry    := ""
Local cTmpSM0 := Criatrab(nil,.F.)
	
	cQry := " SELECT * FROM " + cTmpTRD + " WHERE CUIT = '" + cCuitEmp + "'"
	
	cQry := ChangeQuery(cQry)                    
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),cTmpSM0,.T.,.T.)
	
	If (cTmpSM0)->(!EOF())
		lImpSql := .T.
		nPerEmp := Val(Replace((cTmpSM0)->ALICPERC, ',', '.'))
		dIniVige := STOD(FormatDate((cTmpSM0)->INIVIGE))
		dFinVige := STOD(FormatDate((cTmpSM0)->FINVIGE))
	Else
		nPerEmp := 0
	EndIf
	
	If Select(cTmpSM0) <> 0
		(cTmpSM0)->(dbCloseArea()) 
	EndIf
Return lImpSql

