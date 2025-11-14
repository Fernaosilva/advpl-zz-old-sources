#INCLUDE "FISA026.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "TopConn.ch"

#DEFINE _SEPARADOR ";"
#DEFINE _POSCGC    5
#DEFINE _POSDATINI 3
#DEFINE _POSDATFIN 4
#DEFINE _POSALQPER 9
#DEFINE _POSALQRET 9
#DEFINE _POSREG 1

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FISA026  ³ Autor ³ Ivan Haponczuk       ³ Data ³ 01.06.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Processa a partir de um arquivo TXT gerado pela AFIP        ³±±
±±³          ³ atualizando as aliquotas de percepcao/retencao na tabela    ³±±
±±³          ³ SFH (ingressos brutos).                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Uso      ³  Fiscal - Buenos Aires - Argentina                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³  BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Laura Medina  ³17/06/14³TPVX35 ³La AFIP modifico el archivo TXT (ahora  ³±±
±±³              ³        ³       ³genera: 1Reg para Percepcion y 1reg de  ³±±
±±³              ³        ³       ³para Retencion, se adecuo la funcionali-³±±
±±³              ³        ³       ³dad a este esquema.                     ³±±
±±³Laura Medina  ³30/06/14³TPVZ44 ³Error en Query.                         ³±±
±±³Emanuel V.V.  ³        ³TQNAU0 ³Correccion funcion donde se cicla si    ³±±
±±³              ³        ³       ³el DBMS es diferente de SQLServer.      ³±±
±±³              ³        ³       ³replica del llamado TQAWQ5              ³±±
±±³ Marco A. Glz.³13/02/17³MMI-260³Se realiza Replica para V12.1.14, la    ³±±
±±³              ³        ³       ³cual contiene la validacion para tomar  ³±±
±±³              ³        ³       ³en cuenta la situacion del Prov. (ARG)  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FISA026()

	Local cCombo	:= ""
	Local aCombo	:= {}
	Local oDlg		:= Nil
	Local oFld		:= Nil

	Private cMes	:= StrZero(Month(dDataBase),2)
	Private cAno	:= StrZero(Year(dDataBase),4)
	Private lRet	:= .T.
	Private lPer	:= .T.
	Private lPadrBA	:= AI0->(FieldPos("AI0_PADRBA")) > 0 .And. SA2->(FieldPos("A2_PADRBA")) > 0
	Private aQry := {}

	aAdd( aCombo, STR0002 ) //"1- Fornecedor"
	aAdd( aCombo, STR0003 ) //"2- Cliente"
	aAdd( aCombo, STR0004 ) //"3- Ambos"

	DEFINE MSDIALOG oDlg TITLE STR0005 FROM 0,0 TO 250,450 OF oDlg PIXEL //"Resolucao 70/07 para IIBB - Buenos Aires "

	@ 006,006 TO 040,170 LABEL STR0006 OF oDlg PIXEL //"Info. Preliminar"

	@ 011,010 SAY STR0007 SIZE 065,008 PIXEL OF oFld //"Arquivo :"
	@ 020,010 COMBOBOX oCombo VAR cCombo ITEMS aCombo SIZE 65,8 PIXEL OF oFld ON CHANGE ValidChk(cCombo)

	//+----------------------
	//| Campos Check-Up
	//+----------------------
	@ 10,115 SAY STR0008 SIZE 065,008 PIXEL OF oFld //"Imposto: "

	@ 020,115 CHECKBOX oChk1 VAR lPer PROMPT STR0009 SIZE 40,8 PIXEL OF oFld ON CHANGE ValidChk(cCombo)  //"Percepcao"
	@ 030,115 CHECKBOX oChk2 VAR lRet PROMPT STR0010 SIZE 40,8 PIXEL OF oFld ON CHANGE ValidChk(cCombo) //"Retencao"

	@ 041,006 FOLDER oFld OF oDlg PROMPT STR0011 PIXEL SIZE 165,075 //"&Importação de Arquivo TXT"

	//+----------------
	//| Campos Folder 2
	//+----------------
	@ 005,005 SAY STR0012 SIZE 150,008 PIXEL OF oFld:aDialogs[1] //"Esta opcao tem como objetivo atualizar o cadstro    "
	@ 015,005 SAY STR0013 SIZE 150,008 PIXEL OF oFld:aDialogs[1] //"Fornecedor / Cliente  x Imposto segundo arquivo TXT  "
	@ 025,005 SAY STR0014 SIZE 150,008 PIXEL OF oFld:aDialogs[1] //"disponibilizado pelo governo                         "
	@ 045,005 SAY STR0015 SIZE 150,008 PIXEL OF oFld:aDialogs[1] //"Informe o periodo:"
	@ 045,055 MSGET cMes PICTURE "@E 99" VALID !Empty(cMes) SIZE  015,008 PIXEL OF oFld:aDialogs[1]	                                          
	@ 045,070 SAY "/" SIZE  150, 8 PIXEL OF oFld:aDialogs[1]
	@ 045,075 MSGET cAno PICTURE "@E 9999" VALID !Empty(cMes) SIZE 020,008 PIXEL OF oFld:aDialogs[1]

	//+-------------------
	//| Boton de MSDialog
	//+-------------------
	@ 055,178 BUTTON STR0016 SIZE 036,016 PIXEL ACTION ImpArq(aCombo,cCombo) //"&Importar"
	@ 075,178 BUTTON STR0018 SIZE 036,016 PIXEL ACTION oDlg:End() //"&Sair"

	ACTIVATE MSDIALOG oDlg CENTER

Return Nil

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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ImpArq   ³ Autor ³ Ivan Haponczuk      ³ Data ³ 01.06.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inicializa a importacao do arquivo.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aPar01 - Variavel com as opcoes do combo cliente/fornec.   ³±±
±±³          ³ cPar01 - Variavel com a opcao escolhida do combo.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Buenos Aires Argentina                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpArq(aCombo,cCombo)

	Local   nPos     := 0
	Local   cLine    := ""
	Local   lVBanco  := "MSSQL" $ Upper(TCGetDB())
	Private  cFile    := ""
	Private dDataIni := ""
	Private dDataFim := ""
	Private lFor     := .F.
	Private lCli     := .F.
	Private lImp     := .F.

	nPos := aScan(aCombo,{|x| AllTrim(x) == AllTrim(cCombo)})
	If nPos == 1 // Fornecedor
		lFor := .T.
	ElseIf nPos == 2 // Cliente
		lCli := .T.
	ElseIf nPos == 3 // Ambos
		lFor := .T.
		lCli := .T.
	EndIf

	// Seleciona o arquivo
	cFile := FGetFile()
	If Empty(cFile)
		MsgStop(STR0047) //"Seleccione un archivo e intente nuevamente."
		Return Nil
	EndIf

	// Faz a importacao normal
	If !lVBanco
		If !File(cFile)
			MsgStop(STR0047) //"Seleccione un archivo e intente nuevamente."
			Return Nil
		EndIf
		FT_FUSE(cFile)

		If !(";" $ (FT_FREADLN()))
			MsgStop(STR0045) //"Ha ocurrido un error al procesar el archivo seleccionado. Verifique que el contenido del mismo sea correcto e intente nuevamente."
			Return Nil
		EndIf

		cLine := SubStr(Separa(FT_FREADLN(),_SEPARADOR)[_POSDATINI],3,6)
		If (cMes+cAno) <> cLine  
			MsgStop(STR0026+(SubStr(cLine,1,2)+"/"+SubStr(cLine,3,4))+")",STR0027) //" Periodo Informado nao corresponde ao periodo do arquivo. ("###"Periodo"
			Return Nil
		EndIf
		cLine := Separa(FT_FREADLN(),_SEPARADOR)[_POSDATINI]
		dDataIni := STOD(SubStr(cLine,5,4)+SubStr(cLine,3,2)+SubStr(cLine,1,2))
		cLine := Separa(FT_FREADLN(),_SEPARADOR)[_POSDATFIN]
		dDataFim := STOD(SubStr(cLine,5,4)+SubStr(cLine,3,2)+SubStr(cLine,1,2))
		FT_FUSE() 
		MsAguarde({|| Import(cFile)} ,STR0024,STR0025 ,.T.) //"Lendo Arquivo, Aguarde..."###"Atualizacao de aliquotas"
	Else
		If !File(cFile)
			Return Nil
		EndIf
		FT_FUSE(cFile)
		//Faz a importacao via banco de dados
		If TcSrvType() <> "AS/400" .and. "MSSQL" $ Upper(TCGetDB())
			MsAguarde({|| ImpASql(cFile,cCombo)} ,STR0024,STR0025 ,.T.) //"Lendo Arquivo, Aguarde..."###"Atualizacao de aliquotas"		
			If lImp
				MsAguarde({|| GeraSFH(cFile)}   ,STR0039,STR0040,.T.) //"Verificando clientes/fornecedores, Aguarde..."###"Criando registros"					
				MsAguarde({|| FilSFHSql()} ,STR0024,STR0025 ,.T.) //"Lendo Arquivo, Aguarde..."###"Atualizacao de aliquotas"
				TCDelFile("PADRONARBA")			
				aSize(aQry,0)
			Else
				TCDelFile("PADRONARBA")
				aSize(aQry,0)
				Return Nil
			EndIf
		Else
			MsgAlert(STR0042,"")//"Este tipo de importação suporta somente banco de dados MSSQL."
			Return Nil
		EndIf
	EndIf

	MsgAlert(STR0041,"") //"Arquivo importado!"
	aSize(aQry,0)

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

	oDlg01 := MSDialog():New(000,000,100,500,STR0043,,,,,,,,,.T.)//"Selecionar arquivo"

	oGet01 := TGet():New(010,010,{|u| If(PCount()>0,cRet:=u,cRet)},oDlg01,215,10,,,,,,,,.T.,,,,,,,,,,"cRet")
	oBtn01 := TBtnBmp2():New(017,458,025,028,"folder6","folder6",,,{|| FGetDir(oGet01)},oDlg01,STR0043,,.T.)//"Selecionar arquivo"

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
	
	cDir := cGetFile(,STR0043,,,.T.,GETF_LOCALFLOPPY+GETF_LOCALHARD+GETF_NETWORKDRIVE)//"Selecionar arquivo"
	If !Empty(cDir)
		oTGet:cText := cDir
		oTGet:Refresh()
	Endif
	oTGet:SetFocus()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ImpASql  ³ Autor ³ Ivan Haponczuk      ³ Data ³ 01.06.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Executa a importacao do arquivo atravez de comandos MSSQL. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cPar01 - Local e nome do arquivo a ser importado.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Buenos Aires Argentina - MSSQL                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpASql(cFiles,cCombo)

	Local cQry			:= ""
	Local cLine			:= "" 
	Local cCodeError	:= ""
	Local cCgc  :=SM0->M0_CGC
	If TCCanOpen("PADRONARBA")
		If !TCDelFile("PADRONARBA")
			UserException( "DROP table error PADRONARBA" + CRLF + TCSqlError() )
		EndIf
	EndIf

	cQry := "CREATE TABLE PADRONARBA "
	cQry += "(" 
	cQry += " REGIMEN varchar(1) , "
	cQry += " FECHA1 varchar(8) , "
	cQry += " FECHA2 varchar(8) , "
	cQry += " FECHA3 varchar(8) , "
	cQry += " CUIT varchar(11) , "
	cQry += " TIPO1 varchar(1) , "
	cQry += " TIPO2 varchar(1) , "
	cQry += " TIPO3 varchar(1) , "
	cQry += " ALIQUOTA varchar(6) , "
	cQry += " PORC  varchar(6)  "
	cQry += ")"

	If TCSqlExec(cQry) <> 0
		UserException( "Create table error PADRONARBA" + CRLF + TCSqlError())
	EndIf

	cQry := "BULK INSERT PADRONARBA FROM '" + AllTrim(cFiles) + "' WITH ( BATCHSIZE = 30000 , DATAFILETYPE = 'char', FIELDTERMINATOR = '"+_SEPARADOR+"',ROWTERMINATOR = '\n' )"
	
	If TCSqlExec(cQry) <> 0
		cCodeError := typeErrSQL(TCSqlError())
		
		If cCodeError == "4863"
			MsgStop(STR0045) //"Ha ocurrido un error al procesar el archivo seleccionado. Verifique que el contenido del mismo sea correcto e intente nuevamente."
			lImp := .F.
			Return Nil
		ElseIf cCodeError == "4860"
			MsgStop(STR0044) //"Este archivo no existe o el servidor SQL no puede abrirlo, utilice un archivo que esté en la maquina de su servidor SQL o una dirección de red que pueda accederse por el servidor SQL."
			lImp := .F.
			Return Nil
		Else
			MsgStop(STR0046) //"Ha ocurrido un error al procesar el archivo seleccionado, verifique que el archivo existe en el servidor de SQL así como su contenido e intente nuevamente."
			lImp := .F.
			Return Nil
		EndIf
	Else
		lImp := .T.
		IF  lCli .And. !lFor
			cQry := "DELETE ARBA FROM PADRONARBA ARBA WHERE NOT EXISTS (SELECT * FROM " + RetSqlName("SA1") + " SA1 WHERE RTRIM(lTRIM(SA1.A1_CGC)) = RTRIM(LTRIM(ARBA.CUIT)) AND SA1.D_E_L_E_T_<>'*' )"   
		Endif

		If TCSqlExec( cQry ) <> 0  
			lImp := .F.                                       
			Return Nil
		EndIf
	EndIf
	cQry :=""
	If lImp
		// Busca a data de vigência do arquivo
		If Subs(cCombo,1,1) $"2|3"
			cQry :=  "SELECT DISTINCT CUIT CUIT, FECHA2 FECHA2,FECHA3 FECHA3,TIPO1 TIPO1,REGIMEN REGIMEN,ALIQUOTA ALIQUOTA "
			cQry +=  "FROM PADRONARBA AS PADRON  INNER JOIN " + RetSqlName("SA1") +  " AS CLIENTE ON PADRON.CUIT = CLIENTE.A1_CGC" 
			If lRet  .And. !lPer 
				cQry +=  " WHERE REGIMEN='R' "
			ElseIf !lRet  .And. lPer
				cQry +=  " WHERE REGIMEN='P' "
			EndIf 
		EndIf
		If Subs(cCombo,1,1) $"3"	
			cQry +=  "UNION "
		EndIf
	
		If Subs(cCombo,1,1) $"1|3"
			cQry +=  "SELECT DISTINCT CUIT CUIT, FECHA2 FECHA2,FECHA3 FECHA3,TIPO1 TIPO1,REGIMEN REGIMEN,ALIQUOTA ALIQUOTA "
			cQry +=  "FROM PADRONARBA AS PADRON  INNER JOIN " + RetSqlName("SA2") + " AS PROV ON (PADRON.CUIT = PROV.A2_CGC  OR PADRON.CUIT =" + cCgc  + ")"
			If lRet  .And. !lPer 
				cQry +=  " WHERE REGIMEN='R' "
			ElseIf !lRet  .And. lPer
			 	cQry +=  " WHERE REGIMEN='P' "
			EndIf 
		EndIf
		cQry := ChangeQuery(cQry)                     
		TcQuery cQry New Alias "QRY"

		dbSelectAre("QRY")
		cLine := QRY->FECHA2
		dDataIni := STOD(SubStr(cLine,5,4)+SubStr(cLine,3,2)+SubStr(cLine,1,2))
		cLine := QRY->FECHA3
		dDataFim := STOD(SubStr(cLine,5,4)+SubStr(cLine,3,2)+SubStr(cLine,1,2))     

		Do While Qry->(!EOF())
	       Aadd(aQry,{QRY->CUIT,QRY->TIPO1,QRY->REGIMEN,QRY->ALIQUOTA})	       
			Qry->(dbSkip())    
		EndDo	
		QRY->(dbCloseAre())

		If Trim(SubStr(DTOS(dDataIni),1,6)) == ""  
			lImp := .F.
			Return Nil	                                               
		ElseIf (cAno+cMes) <> SubStr(DTOS(dDataIni),1,6)
			MsgStop(STR0026+(SubStr(cLine,3,2)+"/"+SubStr(cLine,5,4))+")",STR0027) //" Periodo Informado nao corresponde ao periodo do arquivo. ("###"Periodo"
			lImp := .F.
			Return Nil	 
		EndIf 

	EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FilSFHSql³ Autor ³ Ivan Haponczuk      ³ Data ³ 09.06.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Executa a atualizacao da tabela SFH de acordo com os dados ³±±
±±³          ³ da tabela do arquivo importado.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cPar01 - Local e nome do arquivo a ser importado.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Buenos Aires Argentina - MSSQL                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FilSFHSql()

	Local cQry	:= ""
	Local cCGC	:= ALLTRIM(SM0->M0_CGC)
	
	If (lCli .or. lFor) .and. (lPer .or. lRet)
		cQry := "BEGIN " + CRLF
		If lCli .and. lPer
			cQry += " UPDATE "+RetSqlName("SFH")+" SET FH_ALIQ = CAST(REPLACE(ALIQUOTA,',','.') AS float) " + CRLF
			cQry += " , FH_ISENTO = CASE CAST(REPLACE(ALIQUOTA,',','.') AS float) WHEN 0 THEN 'S' ELSE 'N' END " + CRLF
			cQry += " FROM "+RetSqlName("SFH")+" SFH, "+RetSqlName("SA1")+" SA1 INNER JOIN PADRONARBA ARBA ON RTRIM(LTRIM(ARBA.CUIT)) = RTRIM(LTRIM(SA1.A1_CGC))" + CRLF
			cQry +=  "LEFT JOIN " + RetSqlName("AI0") + " AI0 ON AI0_CODCLI = A1_COD AND AI0_LOJA = A1_LOJA" + CRLF
			cQry += " WHERE SFH.D_E_L_E_T_<>'*' AND SFH.FH_FILIAL='"+xFilial("SFH")+"' " + CRLF
			cQry += " AND SFH.FH_CLIENTE<>'' AND SFH.FH_IMPOSTO='IB2' " + CRLF
			cQry += " AND SA1.A1_FILIAL='"+xFilial("SA1")+"' AND SA1.A1_CGC<>'' AND SA1.A1_TIPO<>'E' " + IIf(lPadrBA, "AND AI0.AI0_PADRBA <> 'N'", "") + CRLF
			cQry += " AND SA1.D_E_L_E_T_<>'*' AND SA1.A1_COD=SFH.FH_CLIENTE AND SA1.A1_LOJA=SFH.FH_LOJA " + CRLF
		cQry += " AND ARBA.CUIT=SA1.A1_CGC AND SFH.FH_INIVIGE = '" + DToS(dDataIni) + "' AND SFH.FH_FIMVIGE = '" + DToS(dDataFim) + "'" + CRLF      		
			cQry += " AND UPPER(ARBA.REGIMEN) = 'P' " + CRLF
		EndIf

		If lFor
			If lPer
				cQry += " UPDATE "+RetSqlName("SFH")+" SET FH_ALIQ = CAST(REPLACE(ALIQUOTA,',','.') AS float) " + CRLF
				cQry += " , FH_ISENTO= CASE CAST(REPLACE(ALIQUOTA,',','.') AS float) WHEN 0 THEN 'S' ELSE 'N' END " + CRLF
				cQry += " FROM "+RetSqlName("SFH")+" SFH, "+RetSqlName("SA2")+" SA2 INNER JOIN PADRONARBA ARBA ON RTRIM(LTRIM(ARBA.CUIT)) = '" +  cCGC  + "'   " + CRLF
				cQry += " WHERE SFH.D_E_L_E_T_<>'*' AND SFH.FH_FILIAL='"+xFilial("SFH")+"' " + CRLF
				cQry += " AND SFH.FH_FORNECE<>'' AND SFH.FH_IMPOSTO='IB2' " + CRLF
				cQry += " AND SA2.A2_FILIAL='"+xFilial("SA2")+"' AND SA2.A2_CGC<>'' AND SA2.A2_TIPO<>'E' " + IIf(lPadrBA, "AND SA2.A2_PADRBA <> 'N'", "") + CRLF
				cQry += "	AND SA2.D_E_L_E_T_<>'*' AND SA2.A2_COD=SFH.FH_FORNECE AND SA2.A2_LOJA=SFH.FH_LOJA" + CRLF 
				cQry += " AND ARBA.CUIT='" +  cCGC  + "'  AND SFH.FH_INIVIGE = '" + DToS(dDataIni) + "' AND SFH.FH_FIMVIGE = '" + DToS(dDataFim) + "'" + CRLF      		      		
				cQry += " AND UPPER(ARBA.REGIMEN) = 'P' " + CRLF
			EndIf
			If lRet
				cQry += " UPDATE "+RetSqlName("SFH")+" SET FH_ALIQ = CAST(REPLACE(ALIQUOTA,',','.') AS float) " + CRLF
				cQry += " , FH_ISENTO= CASE CONVERT(float,Replace(ALIQUOTA,',','.')) WHEN 0 THEN 'S' ELSE 'N' END " + CRLF
				cQry += " FROM "+RetSqlName("SFH")+" SFH, "+RetSqlName("SA2")+" SA2, PADRONARBA ARBA " + CRLF
				cQry += " WHERE SFH.D_E_L_E_T_<>'*' AND SFH.FH_FILIAL='"+xFilial("SFH")+"' " + CRLF
				cQry += " AND SFH.FH_FORNECE<>'' AND SFH.FH_IMPOSTO='IBR' AND SFH.FH_ZONFIS='BA' " + CRLF
				cQry += " AND SA2.A2_FILIAL='"+xFilial("SA2")+"' AND SA2.A2_CGC<>'' AND SA2.A2_TIPO<>'E' " + IIf(lPadrBA, "AND SA2.A2_PADRBA <> 'N'", "") + CRLF
				cQry += " AND SA2.D_E_L_E_T_<>'*' AND SA2.A2_COD=SFH.FH_FORNECE AND SA2.A2_LOJA=SFH.FH_LOJA " + CRLF
				cQry += " AND ARBA.CUIT=SA2.A2_CGC AND SFH.FH_INIVIGE = '" + DToS(dDataIni) + "' AND SFH.FH_FIMVIGE = '" + DToS(dDataFim) + "'" + CRLF
				cQry += " AND UPPER(ARBA.REGIMEN) = 'R' " + CRLF
			EndIf
		EndIf
		cQry += "END"
	EndIf

	If TCSqlExec(cQry) <> 0
		UserException("Update table error " + RetSqlName("SFH") + CRLF + TCSqlError())
	EndIf

	If TCCanOpen("PADRONARBA")
		If TCSqlExec("DROP TABLE PADRONARBA") <> 0
			UserException("DROP table error PADRONARBA" + CRLF + TCSqlError())
		EndIf
	EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GeraSFH  ³ Autor ³ Ivan Haponczuk      ³ Data ³ 01.06.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gera os registros na SFH para todos os cliente/fornec.     ³±±
±±³          ³ cadastrados.                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Buenos Aires Argentina                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSFH()

	Local lFnd			:= .F.
	Local cChave		:= ""  
	Local nPos			:= 0
	Local lVBanco		:= "MSSQL" $ Upper(TCGetDB())
	Local lIntSynt 		:= SuperGetMV("MV_LJSYNT", , "0") == "1"	 // Informa se a integracao Synthesis esta ativa
	Local lPosFlag 		:= SA1->(FieldPos("A1_POSFLAG")) > 0
	Local lPosDtEx 		:= SA1->(FieldPos("A1_POSDTEX")) > 0
	Local cQuery		:= ""
	Local xFilialSA1	:= xFilial("SA1")
	Local cCGC:= ALLTRIM(SM0->M0_CGC    )
	Local nAliqP := ""
	local nRecnoSFH := 0
	Local lAchouReg := .F.
	If lCli .and. lPer
		cQuery := "SELECT A1_COD, A1_LOJA, A1_CGC, A1_NOME," + IIf(lPosFlag, " A1_POSFLAG, AI0_PADRBA", " AI0_PADRBA")
		cQuery += " FROM " + RetSqlName("SA1") + " SA1 INNER JOIN " + RetSqlName("AI0") + " AI0" + " ON A1_COD = AI0_CODCLI AND A1_LOJA = AI0_LOJA"
		cQuery += " WHERE A1_FILIAL = '" + xFilialSA1 + "' AND AI0_FILIAL = '" + xFilial("AI0") + "' AND"
		cQuery += " SA1.D_E_L_E_T_ <> '*' AND AI0.D_E_L_E_T_ <> '*'"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), "cTempSA1", .T., .T.)
		
		Do While cTempSA1->(!EOF())
			If (lPadrBA .And. cTempSA1->AI0_PADRBA <> "N") .Or. !lPadrBA
				dbSelectArea("SFH")
				SFH->(dbSetOrder(3))
				SFH->(dbGoTop())
				cAgentAnt:= ""
				lFnd := .F.
				cChave := xFilial("SFH")+cTempSA1->A1_COD+cTempSA1->A1_LOJA+"IB2"+"BA"    

				nPos := aScan(aQry, {|X| aLLTRIM(X[1]) == ALLTrim(cTempSA1->A1_CGC)})

				SFH->(dbSeek(cChave))
				Do While SFH->FH_FILIAL+SFH->FH_CLIENTE+SFH->FH_LOJA+SFH->FH_IMPOSTO+SFH->FH_ZONFIS == cChave .and. SFH->(!EOF())
					If SFH->FH_FILIAL+SFH->FH_CLIENTE+SFH->FH_LOJA+SFH->FH_IMPOSTO+SFH->FH_ZONFIS == cChave
						lFnd := .T.
						nRecnoSFH:= SFH->(Recno())
						cAgentAnt:=SFH->FH_AGENTE
					EndIf
					nRecnoSFH:= SFH->(Recno())
					cAgentAnt:=SFH->FH_AGENTE		
					SFH->(MsUnlock())		
					SFH->(dbSkip())
				EndDo
			
				If lFnd .And. nPos<>0
					SFH->(DbGoto(nRecnoSFH))
					If  Val(aQry[nPos][4])== SFH->FH_ALIQ
						RecLock("SFH",.F.)
						SFH->FH_FIMVIGE := dDataFim
						SFH->(MsUnlock())					
					Else
						lFnd := .F.	
					EndIf
				EndIf				
			
				If !lFnd .And. nPos <> 0
					If RecLock("SFH", .T.)
						SFH->FH_FILIAL	:=  xFilial("SFH")
						If cAgentAnt == "" 
							SFH->FH_AGENTE	:= "N"
						Else
							SFH->FH_AGENTE	:= cAgentAnt
						EndIf	
						SFH->FH_ZONFIS	:= "BA"
						SFH->FH_CLIENTE	:= cTempSA1->A1_COD
						SFH->FH_LOJA	:= cTempSA1->A1_LOJA
						SFH->FH_NOME	:= cTempSA1->A1_NOME
						SFH->FH_IMPOSTO	:= "IB2"
						SFH->FH_PERCIBI	:= "S"	
						SFH->FH_ISENTO	:= "N"
						SFH->FH_ALIQ	:= Val(strtran((aQry[nPos][4]),",","."))
						If SFH->FH_ALIQ == 0
							SFH->FH_PERCENT	:= 100
							SFH->FH_ISENTO	:= "N"
						Else	
							SFH->FH_PERCENT	:= 0
						EndIF	
						SFH->FH_APERIB	:= "S"
						SFH->FH_COEFMUL	:= 0
						SFH->FH_INIVIGE := dDataIni
						SFH->FH_FIMVIGE := dDataFim
						If aQry[nPos][2]=="C"
							SFH->FH_TIPO    := "V"
						Else 
							SFH->FH_TIPO    := "I"
						EndIf	
						SFH->(MsUnlock())

						If lIntSynt .AND. lPosFlag .AND. lPosDtEx //Envia o cliente e a SFH para Synthesis quando integracao Synthesis esta ativa				
							If cTempSA1->A1_POSFLAG == "1"
								DBSelectArea("SA1")
								SA1->(dbSetOrder(1))//A1_FILIAL+A1_COD+A1_LOJA
								SA1->(DBSeek(xFilialSA1+cTempSA1->A1_COD+cTempSA1->A1_LOJA))
								RecLock("SA1",.F.)
								SA1->A1_POSDTEX	:= ""
								SA1->(MsUnlock())
							EndIf
						EndIf		
					EndIf
				EndIf
			EndIf
			cTempSA1->(dbSkip())	
			SFH->(dbSkip())	
		EndDo
		cTempSA1->(dbCloseArea())
		SFH->(dbCloseArea())
	EndIf

	If lFor .and. (lRet .or. lPer)
		dbSelectArea("SA2")
		SA2->(dbSetOrder(1))
		SA2->(dbGoTop())
	  	If lPer
	  		nPosSMO:= aScan(aQry, {|X| aLLTRIM(X[1])+X[3] ==ALLTrim(SM0->M0_CGC)+"P"})
			If nPosSMO>0
				nAliqP:=  Val(strtran((aQry[nPosSMO][4]),",","."))		
			EndIf	   
		   	nPosCgc:= aScan(aQry, {|X| aLLTRIM(X[1]) ==ALLTrim(SM0->M0_CGC)}) 
		EndIf
		Do While SA2->(!EOF())
			If (lPadrBA .And. SA2->A2_PADRBA <> "N") .Or. !lPadrBA
				If lRet
					dbSelectArea("SFH")
					SFH->(dbSetOrder(1))
					SFH->(dbGoTop())
					lFnd := .F.
					cAgentAnt:= ""
					cChave := xFilial("SFH")+SA2->A2_COD+SA2->A2_LOJA+"IBR"+"BA"
					nPos := aScan(aQry, {|X| aLLTRIM(X[1]) ==ALLTrim(SA2->A2_CGC)})
					If SFH->(dbSeek(cChave))
						Do While SFH->FH_FILIAL+SFH->FH_FORNECE+SFH->FH_LOJA+SFH->FH_IMPOSTO+SFH->FH_ZONFIS == cChave .and. SFH->(!EOF())
							If SFH->FH_INIVIGE == dDataIni .and. SFH->FH_FIMVIGE == dDataFim .and. SFH->FH_IMPOSTO == "IBR"
								lFnd := .T.
								nRecnoSFH:= SFH->(Recno())
								cAgentAnt:=SFH->FH_AGENTE
							EndIf
							nRecnoSFH:= SFH->(Recno())
							cAgentAnt:=SFH->FH_AGENTE
							SFH->(dbSkip())
						EndDo
					EndIf
				If !lFnd .And. nPos<>0 .And. aQry[nPos][3] == "R" 
						If RecLock("SFH", .T.)
							SFH->FH_FILIAL  := xFilial("SFH")
							If cAgentAnt == ""
								SFH->FH_AGENTE  := "N"
							Else 
								SFH->FH_AGENTE  := cAgentAnt
							EndIf
							SFH->FH_ZONFIS  := "BA"
							SFH->FH_FORNECE := SA2->A2_COD
							SFH->FH_LOJA    := SA2->A2_LOJA
							SFH->FH_NOME    := SA2->A2_NOME
							SFH->FH_IMPOSTO := "IBR"	
							SFH->FH_PERCIBI := "S"	
							SFH->FH_ISENTO  := "N"
							SFH->FH_APERIB  := "N"
							SFH->FH_ALIQ    := Val(strtran((aQry[nPos][4]),",","."))
							If SFH->FH_ALIQ == 0
								SFH->FH_PERCENT	:= 100
								SFH->FH_ISENTO  := "N"
							Else	
								SFH->FH_PERCENT	:= 0
							EndIF
							SFH->FH_COEFMUL := 0
							SFH->FH_INIVIGE := dDataIni
							SFH->FH_FIMVIGE := dDataFim
							If aQry[nPos][2]=="C"
								SFH->FH_TIPO := "V"
							Else 
								SFH->FH_TIPO := "I"
							EndIf	
							MsUnlock()
						EndIf
					EndIf
				EndIf
				If lPer .And. SA2->A2_TIPROV <> "A"
					dbSelectArea("SFH")
					SFH->(dbSetOrder(1))
					SFH->(dbGoTop())
					lFnd := .F.
					lData:= .F.
					cAgentAnt:= ""
					cChave := xFilial("SFH")+SA2->A2_COD+SA2->A2_LOJA+"IB2"+"BA"
					nPos := aScan(aQry, {|X| aLLTRIM(X[1]) == ALLTrim(SA2->A2_CGC)})
					lAchouReg:= SFH->(dbSeek(cChave))
					dDtVig:=SFH->FH_FIMVIGE
					Do While SFH->FH_FILIAL+SFH->FH_FORNECE+SFH->FH_LOJA+SFH->FH_IMPOSTO+SFH->FH_ZONFIS == cChave .and. SFH->(!EOF())
						If SFH->FH_FILIAL+SFH->FH_FORNECE+SFH->FH_LOJA+SFH->FH_IMPOSTO+SFH->FH_ZONFIS == cChave
							If !Empty (SFH->FH_FIMVIGE) .and. SFH->FH_FIMVIGE >= dDtVig 
								lFnd := .T.
								nRecnoSFH:= SFH->(Recno())
								dDtVig:=SFH->FH_FIMVIGE
								cAgentAnt:=SFH->FH_AGENTE
							ElseIf Empty (SFH->FH_FIMVIGE) 
								lFnd := .F.
								nRecnoSFH:= SFH->(Recno())
								cAgentAnt:=SFH->FH_AGENTE
							EndIf
						EndIf		
						SFH->(MsUnlock())		
						SFH->(dbSkip())
						
					EndDo
					If  nPos<>0 .And. aQry[nPos][3] == "P" .and. lAchouReg										
					
						nALiq1:=Val(strtran((aQry[nPos][4]),",","."))
					
						If nPosCGC > 0 .and. nPos > 0
							nALiq1:=Val(strtran((aQry[nPosSMO][4]),",","."))
						EndIf
						If lFnd 
							SFH->(DbGoto(nRecnoSFH))
							If Empty (SFH->FH_FIMVIGE) 
								RecLock("SFH",.F.)							
								SFH->FH_FIMVIGE := dDataIni-1							
								SFH->(MsUnlock())						
							EndIf	
							If nALiq1 == SFH->FH_ALIQ
								RecLock("SFH",.F.)							
								SFH->FH_FIMVIGE := dDataFim							
								SFH->(MsUnlock())
							Else
								lFnd := .F.	
							EndIf
						EndIf	
						If nPosCGC<>0
							If !lFnd //.And. nALiq1 <> SFH->FH_ALIQ	 .And. nALiq1 <> 0 
								RecLock("SFH",.T.)
								SFH->FH_FILIAL	:= xFilial("SFH")
								SFH->FH_AGENTE	:= cAgentAnt
								SFH->FH_ZONFIS	:= "BA"
								SFH->FH_FORNECE	:= SA2->A2_COD
								SFH->FH_LOJA	:= SA2->A2_LOJA
								SFH->FH_NOME	:= SA2->A2_NOME
								SFH->FH_IMPOSTO	:= "IB2"	
								SFH->FH_PERCIBI	:= "S"	
								SFH->FH_ISENTO	:= "N"
								SFH->FH_APERIB	:= "S"
								SFH->FH_ALIQ	   := nALiq1
								If SFH->FH_ALIQ == 0
									SFH->FH_PERCENT	:= 100
									SFH->FH_ISENTO  := "N"
								Else	
									SFH->FH_PERCENT	:= 0
								EndIF
								SFH->FH_COEFMUL	:= 0
								SFH->FH_INIVIGE := dDataIni
								SFH->FH_FIMVIGE := dDataFim
								If aQry[nPos][2]=="C"
									SFH->FH_TIPO := "V"
								Else 
									SFH->FH_TIPO := "I"
								EndIf	
								MsUnlock()
							EndIf
							If	!lFnd .And. nALiq1 <> SFH->FH_ALIQ	 //.AND.  nALiq1 == 0 	 
								RecLock("SFH",.T.)
								SFH->FH_FILIAL	:= xFilial("SFH")
								SFH->FH_AGENTE	:= "N"
								SFH->FH_ZONFIS	:= "BA"
								SFH->FH_FORNECE	:= SA2->A2_COD
								SFH->FH_LOJA		:= SA2->A2_LOJA
								SFH->FH_NOME		:= SA2->A2_NOME
								SFH->FH_IMPOSTO	:= "IB2"	
								SFH->FH_PERCIBI	:= "S"	
								SFH->FH_ISENTO	:= "S"
								SFH->FH_ALIQ	   := nALiq1
								If SFH->FH_ALIQ== 0
									SFH->FH_PERCENT	:= 100
									SFH->FH_ISENTO	:= "N"
								Else	
									SFH->FH_PERCENT	:= 0
								EndIF
								SFH->FH_APERIB	:= "S"
								SFH->FH_COEFMUL	:= 0
								SFH->FH_INIVIGE  := dDataIni
								SFH->FH_FIMVIGE := dDataFim
								If aQry[nPos][2]=="C"
									SFH->FH_TIPO := "V"
								Else 
									SFH->FH_TIPO := "I"
								EndIf	
								MsUnlock()				
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf
			SA2->(dbSkip())	
		EndDo
		SA2->(dbCloseArea())
		SFH->(dbCloseArea())
	EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Import   ³ Autor ³ Ivan Haponczuk      ³ Data ³ 01.06.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Executa a importacao do arquivo e a atualizacao das        ³±±
±±³          ³ tabelas.                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cPar01 - Local e nome do arquivo a ser importado.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Buenos Aires Argentina - MSSQL                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Import(cFile, nAliqPer)

Local nAliq			:= 0
Local nAlqPer		:= 0
Local aLin			:= {}
Local cChave		:= ""
Local aLinP			:= {}
Local lIntSynt		:= SuperGetMV("MV_LJSYNT",,"0") == "1"	 // Informa se a integracao Synthesis esta ativa
Local lPosFlag		:= SA1->(FieldPos("A1_POSFLAG")) > 0
Local lPosDtEx		:= SA1->(FieldPos("A1_POSDTEX")) > 0
Local lAchou		:= .F.
Local lFnd			:= .F.
Local cQuery		:= ""
Local xFilialSA1	:= xFilial("SA1")

If lCli .and. lPer  
	cQuery := "SELECT A1_COD, A1_LOJA, A1_CGC, A1_NOME," + IIf(lPosFlag, " A1_POSFLAG, AI0_PADRBA", " AI0_PADRBA")
	cQuery += " FROM " + RetSqlName("SA1") + " SA1 INNER JOIN " + RetSqlName("AI0") + " AI0" + " ON A1_COD = AI0_CODCLI AND A1_LOJA = AI0_LOJA"
	cQuery += " WHERE A1_FILIAL = '" + xFilialSA1 + "' AND AI0_FILIAL = '" + xFilial("AI0") + "' AND"
	cQuery += " SA1.D_E_L_E_T_ <> '*' AND AI0.D_E_L_E_T_ <> '*'"
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), "cTempSA1", .T., .T.)
		
	Do While cTempSA1->(!EOF())
		If !Empty(cTempSA1->A1_CGC)
			If (lPadrBA .And. cTempSA1->AI0_PADRBA <> "N") .Or. !lPadrBA
				aLin := TXTSeek(cFile,cTempSA1->A1_CGC, "P")
				If Len(aLin) > 0
					If UPPER(aLin[1]) == 'P'  //Solo actualiza si el registro a procesar es P=Percepcion
						// Atualiza o cadastro de percepcao do cliente
						dbSelectArea("SFH")
						SFH->(dbSetOrder(3))
						SFH->(dbGoTop())
						cChave := xFilial("SFH")+cTempSA1->A1_COD+cTempSA1->A1_LOJA+"IB2"+"BA"
						lAchou := .F.
						nPos := aScan(aQry, {|X| aLLTRIM(X[1]) == ALLTrim(cTempSA1->A1_CGC)})								
						If SFH->(dbSeek(cChave))
							Do While SFH->FH_FILIAL+SFH->FH_CLIENTE+SFH->FH_LOJA+SFH->FH_IMPOSTO+SFH->FH_ZONFIS == cChave .and. SFH->(!EOF())
								If SFH->FH_INIVIGE == dDataIni .and. SFH->FH_FIMVIGE == dDataFim
									lAchou := .T.
									nAliq := Val(StrTran(aLin[_POSALQPER],",","."))
									If RecLock("SFH", .F.)
										SFH->FH_ALIQ := nAliq
										If (nAliq == 0)
											SFH->FH_ISENTO := "S"
										Else
											SFH->FH_ISENTO := "N"
										EndIf
										SFH->(MsUnlock())												
										If lIntSynt .AND. lPosFlag .AND. lPosDtEx //Envia o cliente e a SFH para Synthesis quando integracao Synthesis esta ativa				
											If cTempSA1->A1_POSFLAG == "1"
												RecLock("SA1",.F.)
												SA1->A1_POSDTEX	:= ""
												SA1->(MsUnlock())	
											EndIf
										EndIf																					
									EndIf
									SFH->(dbSkip())
								Else
									nAliq := Val(StrTran(aLin[_POSALQPER],",","."))
									RecLock("SFH", .F.)
									SFH->FH_FILIAL	:=  xFilial("SFH")
									SFH->FH_AGENTE	:= "S"
									SFH->FH_ZONFIS	:= "BA"
									SFH->FH_CLIENTE	:= cTempSA1->A1_COD
									SFH->FH_LOJA	:= cTempSA1->A1_LOJA
									SFH->FH_NOME	:= cTempSA1->A1_NOME
									SFH->FH_IMPOSTO	:= "IB2"
									SFH->FH_PERCIBI	:= "S"	
									SFH->FH_APERIB	:= "S"
									SFH->FH_ALIQ := nAliq
									If Val(StrTran(aLin[9],",","."))> 0
										SFH->FH_ISENTO	:= "N"
									Else
										SFH->FH_ISENTO	:= "S"
									EndIf
									SFH->FH_COEFMUL	:= 0
									SFH->FH_INIVIGE := dDataIni
									SFH->FH_FIMVIGE := dDataFim
									If aLin[6]=="C"
										SFH->FH_TIPO    := "V"
									Else 
										SFH->FH_TIPO    := "I"
									EndIf	
									SFH->(MsUnlock())
								EndIf
							EndDo
						EndIf
						If !lAchou
							If RecLock("SFH", .T.)
								SFH->FH_FILIAL	:=  xFilial("SFH")
								SFH->FH_AGENTE	:= "S"
								SFH->FH_ZONFIS	:= "BA"
								SFH->FH_CLIENTE	:= cTempSA1->A1_COD
								SFH->FH_LOJA	:= cTempSA1->A1_LOJA
								SFH->FH_NOME	:= cTempSA1->A1_NOME
								SFH->FH_IMPOSTO	:= "IB2"
								SFH->FH_PERCIBI	:= "S"	
								If Val(StrTran(aLin[9],",","."))> 0
									SFH->FH_ISENTO	:= "N"
								Else
									SFH->FH_ISENTO	:= "S"
								EndIf	
								SFH->FH_PERCENT	:= 0
								SFH->FH_APERIB	:= "S"
								SFH->FH_ALIQ	:= Val(StrTran(aLin[9],",","."))
								If SFH->FH_ALIQ== 0
									SFH->FH_PERCENT	:= 100
								Else	
									SFH->FH_PERCENT	:= 0
								EndIF

								SFH->FH_COEFMUL	:= 0
								SFH->FH_INIVIGE := dDataIni
								SFH->FH_FIMVIGE := dDataFim
								If aLin[6]=="C"
									SFH->FH_TIPO := "V"
								Else 
									SFH->FH_TIPO := "I"
								EndIf	
								SFH->(MsUnlock())
								If lIntSynt .AND. lPosFlag .AND. lPosDtEx //Envia o cliente e a SFH para Synthesis quando integracao Synthesis esta ativa				
									If cTempSA1->A1_POSFLAG == "1"
										DBSelectArea("SA1")
										SA1->(dbSetOrder(1))//A1_FILIAL+A1_COD+A1_LOJA
										SA1->(DBSeek(xFilialSA1+cTempSA1->A1_COD+cTempSA1->A1_LOJA))
										RecLock("SA1",.F.)
										SA1->A1_POSDTEX	:= ""
										SA1->(MsUnlock())
									EndIf
								EndIf
							EndIf
						EndIf
					EndIf
				EndIf
				SFH->(dbCloseArea())
			EndIf
		EndIf
		cTempSA1->(dbSkip())
	EndDo
	cTempSA1->(dbCloseArea())
EndIf

If lFor .and. (lRet .or. lPer)
	nAlqPer	:= 0
	dbSelectArea("SA2")
	SA2->(dbSetOrder(3))
	SA2->(dbGoTop())
	aLin := TXTSeek(cFile, SM0->M0_CGC, "P")
	lAchouP := .F.
	If Len(aLin)>0
		nAlqPer := Val(StrTran(aLin[9],",","."))
		lAchouP := .T.
	EndiF
	Do While SA2->(!EOF())
		If (lPadrBA .And. SA2->A2_PADRBA <> "N") .Or. !lPadrBA
			// Atualiza cadastro de percepcao do fornecedor
			If lPer
				aLinP := TXTSeek(cFile, SM0->M0_CGC, "P")
				If Len(aLinP) > 0  
					If !lAchouP
						nAliq := Val(StrTran(aLinP[_POSALQRET],",","."))
					Else
						nAliq := nAlqPer
					EndIf
					If UPPER(aLinP[1]) == 'P'  //Solo actualiza si el registro a procesar es P=Percepcion
						dbSelectArea("SFH")
						SFH->(dbSetOrder(1))
						SFH->(dbGoTop())
						cChave := xFilial("SFH")+SA2->A2_COD+SA2->A2_LOJA+"IB2"+"BA"
						lAchou := .F.
						If SFH->(dbSeek(cChave))
							Do While SFH->FH_FILIAL+SFH->FH_FORNECE+SFH->FH_LOJA+SFH->FH_IMPOSTO+SFH->FH_ZONFIS == cChave .and. SFH->(!EOF())
								If SFH->FH_INIVIGE == dDataIni .and. SFH->FH_FIMVIGE == dDataFim 
									lAchou := .T.
									If RecLock("SFH", .F.)
										SFH->FH_ALIQ := nAliq
										If (nAlqPer == 0)
											SFH->FH_ISENTO := "S"
										Else
											SFH->FH_ISENTO := "N"
										EndIf
										MsUnlock()
									EndIf
								EndIf
								SFH->(dbSkip())
							EndDo
						EndIf
					Endif
					If !lAchou
						If Len(aLinP) > 0 .and. Len(aLin) > 0
							If RecLock("SFH", .T.)
								SFH->FH_FILIAL	:= xFilial("SFH")
								SFH->FH_AGENTE	:= "S"
								SFH->FH_ZONFIS	:= "BA"
								SFH->FH_FORNECE	:= SA2->A2_COD
								SFH->FH_LOJA	:= SA2->A2_LOJA
								SFH->FH_NOME	:= SA2->A2_NOME
								SFH->FH_IMPOSTO	:= "IB2"	
								SFH->FH_PERCIBI	:= "S"	
								SFH->FH_ISENTO	:= "N"
								SFH->FH_APERIB	:= "S"
								SFH->FH_ALIQ	:= nAliq
								If SFH->FH_ALIQ== 0
									SFH->FH_PERCENT	:= 100
								Else	
									SFH->FH_PERCENT	:= 0
								EndIF
								SFH->FH_COEFMUL	:= 0
								SFH->FH_INIVIGE := dDataIni
								SFH->FH_FIMVIGE := dDataFim
								If	aLinP[6]=="C"
									SFH->FH_TIPO := "V"
								Else 
									SFH->FH_TIPO := "I"
								EndIf	
								MsUnlock()
							EndIf
						Elseif Len(aLinP) > 0
							If RecLock("SFH", .T.)
								SFH->FH_FILIAL	:= xFilial("SFH")
								SFH->FH_AGENTE	:= "S"
								SFH->FH_ZONFIS	:= "BA"
								SFH->FH_FORNECE	:= SA2->A2_COD
								SFH->FH_LOJA	:= SA2->A2_LOJA
								SFH->FH_NOME	:= SA2->A2_NOME
								SFH->FH_IMPOSTO	:= "IB2"	
								SFH->FH_PERCIBI	:= "S"	
								SFH->FH_ISENTO	:= "S"
								SFH->FH_APERIB	:= "S"
								SFH->FH_ALIQ	:= nAliq
								If SFH->FH_ALIQ== 0
									SFH->FH_PERCENT	:= 100
								Else	
									SFH->FH_PERCENT	:= 0
								EndIF
								If Val(StrTran(aLinP[9],",","."))> 0
									SFH->FH_ISENTO	:= "N"
								Else
									SFH->FH_ISENTO	:= "S"
								EndIf
								SFH->FH_COEFMUL	:= 0
								SFH->FH_INIVIGE := dDataIni
								SFH->FH_FIMVIGE := dDataFim
								If	aLinP[6]=="C"
									SFH->FH_TIPO := "V"
								Else 
									SFH->FH_TIPO := "I"
								EndIf	
								MsUnlock()
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf
			// Atuliza cadastro de retencao do fornecedor
			If !Empty(SA2->A2_CGC)
				If lRet
					aLin := TXTSeek(cFile, SA2->A2_CGC,"R")
					If Len(aLin) > 0      
						dbSelectArea("SFH")
						SFH->(dbSetOrder(1))
						SFH->(dbGoTop())
						cChave := xFilial("SFH")+SA2->A2_COD+SA2->A2_LOJA+"IBR"+"BA"
						lAchou := .F.
						If SFH->(dbSeek(cChave))
							Do While SFH->FH_FILIAL+SFH->FH_FORNECE+SFH->FH_LOJA+SFH->FH_IMPOSTO+SFH->FH_ZONFIS == cChave .and. SFH->(!EOF())
								If SFH->FH_INIVIGE == dDataIni .and. SFH->FH_FIMVIGE == dDataFim
									nAliq := Val(StrTran(aLin[_POSALQRET],",","."))
									If RecLock("SFH", .F.)
										SFH->FH_ALIQ := nAliq
										If (nAliq == 0)
											SFH->FH_ISENTO := "S"
										Else
											SFH->FH_ISENTO := "N"
										EndIf
									EndIf
								EndIf
								SFH->(dbSkip())
							EndDo
						EndIf
						SFH->(dbCloseArea()) 
						If RecLock("SFH", .T.)
							SFH->FH_FILIAL  := xFilial("SFH")
							SFH->FH_AGENTE  := "N"
							SFH->FH_ZONFIS  := "BA"
							SFH->FH_FORNECE := SA2->A2_COD
							SFH->FH_LOJA    := SA2->A2_LOJA
							SFH->FH_NOME    := SA2->A2_NOME
							SFH->FH_IMPOSTO := "IBR"	
							SFH->FH_PERCIBI := "S"	
							If Val(StrTran(aLin[9],",","."))> 0
								SFH->FH_ISENTO	:= "N"
							Else
								SFH->FH_ISENTO	:= "S"
							EndIf
							SFH->FH_APERIB  := "N"
							SFH->FH_ALIQ    := Val(StrTran(aLin[9],",","."))
							If SFH->FH_ALIQ== 0
								SFH->FH_PERCENT	:= 100
							Else	
								SFH->FH_PERCENT	:= 0
							EndIF
							SFH->FH_COEFMUL := 0
							SFH->FH_INIVIGE := dDataIni
							SFH->FH_FIMVIGE := dDataFim
							If aLin[6] =="C"
								SFH->FH_TIPO := "V"
							Else 
								SFH->FH_TIPO := "I"
							EndIf	
							MsUnlock()
						EndIf
					EndIf
				EndIf
			Endif
		EndIf
		SA2->(dbSkip())
	EndDo
	SA2->(dbCloseArea())
EndIf

aSize(aLin,0) 
aSize(aLinP,0)
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ TXTSeek  ³ Autor ³ Ivan Haponczuk      ³ Data ³ 16.06.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Faz a busca do CGC informado no arquivo tambem informado   ³±±
±±³          ³ atraves do metodo de busca binaria, para a utilizacao      ³±±
±±³          ³ desse metodo de busca o arquivo deve estar ordenado por    ³±±
±±³          ³ CGC em ordem crescente.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cPar01 - Local e nome do arquivo a ser feita a busca.      ³±±
±±³          ³ cPar02 - CGC a ser buscado no arquivo.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRet - Vetor contendo as informacoes da linha encontrada   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Buenos Aires Argentina                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TXTSeek(cFile, cCGC, cRegimen)

Local nPri    := 0
Local nUlt    := 0
Local nMeio   := 0
Local nCGC    := 0
Local aLin    := {}
Local lFnd    := .F.
Local nReg1   := 0
Local nReg2   := 0 
Local aLinIni := 0
Local aLinFin := 0

nCGC := Val(cCGC)
FT_FUSE(cFile)
nPri := 1
nUlt := FT_FLASTREC()

//Excepcion: Que el CUIT no este en el archivo
ft_FSkip(0)   
aLinIni := Separa(FT_FREADLN(),_SEPARADOR)  
ft_FSkip(nUlt-1)
aLinFin := Separa(FT_FREADLN(),_SEPARADOR)   
If nCGC < Val(aLinIni[_POSCGC]) .Or. nCGC > Val(aLinFin[_POSCGC]) 
	Return aLin
Endif
ft_FGoTop()                                

Do While !lFnd

		// Verifica se e o ultimo
	ft_FGoTop()
	ft_FSkip(nUlt-1)
	nReg1:= nUlt-1 
	aLin := Separa(FT_FREADLN(),_SEPARADOR)
	If nCGC == Val(aLin[_POSCGC]) .And. ( cRegimen == Alltrim(aLin[_POSREG]) .oR. Empty(cRegimen))
		lFnd := .T.
	EndIf

	// Verifica se e maior ou menor
	If !lFnd
		nMeio := Round(((nUlt-(nPri-1))/2),0)
		nMeio += (nPri-1)
		ft_FGoTop()
		ft_FSkip(nMeio-1)
		nReg2:= nMeio-1 			
		aLin := Separa(FT_FREADLN(),_SEPARADOR)
		If nCGC == Val(aLin[_POSCGC]) .And. cRegimen == Alltrim(aLin[_POSREG])
			lFnd := .T.
		Else
			If nCGC <= Val(aLin[_POSCGC])
				nUlt := nMeio
			Else
				nPri := nMeio
			EndIf
		EndIf
	EndIf

		// Se nao existir no arquivo
	If !lFnd .And. (nMeio == 1 .Or. ((nCGC > Val(aLin[_POSCGC]) .And. (nReg1-nReg2) == 1) .Or. (nReg1-nReg2) == 0))
		aLin := {}
		Exit
	EndIf
EndDo
FT_FUSE()

Return aLin

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³typeErrSQL³ Autor ³ Marco A. Gonzalez   ³ Data ³ 24/02/2017 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Procesa el tipo de error retornado al utilizar la funcion  ³±±
±±³          ³ TCSqlError().                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ N/A                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cTypeError - Retorna el tipo de error retornado por SQL    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Buenos Aires Argentina                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function typeErrSQL(cTypeError)

Local cCodeError	:= ""
	
cCodeError := AllTrim(SubStr(cTypeError, 9, 5))

Return cCodeError
