#Include "PROTHEUS.CH"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QlyUpdate ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 25.11.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Compatibilizador de Versao	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QlyUpdate - Para execucao a partir do Ap?Rmt               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Quality                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QlyUpdate()

cArqEmp 	:= "SigaMat.Emp"
nModulo		:= 36
__cInterNet := Nil

Set Dele On

OpenSm0()
DbGoTop()

DEFINE MSDIALOG oMainWnd FROM 0,0 TO 01,30 TITLE "Compatilizador de versao - Quality"
	
ACTIVATE MSDIALOG oMainWnd CENTERED ON INIT (QlUpdSm0(), oMainWnd:End()) 
																		
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QlUpdSm0  ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 22.02.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Varre o SM0 e atualiza SXs de todas as empresas            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtUpdSm0()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Qlyaupd                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QlUpdSm0

Local nRecno := 0

While ! SM0->(Eof())
	RpcSetType(3)
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,,,, { })
	QlyaUpd()
	SM0->(DbSeek(Soma1(SM0->M0_CODIGO), .T.))
	nRecno := SM0->(Recno())
	RpcClearEnv()
	OpenSm0()
	SM0->(DbGoTo(nRecno))
EndDo

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QlyAUPD   ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 25.11.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Compatibilizador de Versao	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QlyaUpd()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Ctbaupd                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QlyAUPD

Processa({|lEnd| QlyUpdProc()}, "Verificando Sx's - Empresa " + SM0->M0_NOME  )

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QlyUpdProc³ Autor ³ Wagner Mobile Costa   ³ Data ³ 25.11.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Compatibilizador de Versao	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QlyUpdProc()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QlyaUpd()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QlyUpdProc

Local aDiff, nHdl, nGerados := 0, cFuncao := "9"

//nAltera := MsFCreate("QlyAUpdA.Prw")	// Geracao do fonte do temporario

If File("QlyUpd" + SM0->M0_CODIGO + ".Txt")
	nHdl := FOpen("QlyUpd" + SM0->M0_CODIGO + ".Txt", 2)
	FSeek(nHdl, 0, 2)
	FWrite(nHdl, Repl("*", 200) + Chr(13) + Chr(10))
Else
	nHdl := MsFCreate("QlyUpd" + SM0->M0_CODIGO + ".Txt")
Endif
If nHdl > 0
	FWrite(nHdl, "Log de alteracoes - Data " + Dtoc(Date()) + " - Hora " + Time() + Chr(13) + Chr(10))
Else
	Return
Endif

DbCreate("SX3DIFF", SX3->(DbStruct()))
dbUseArea( .t., , "SX3DIFF", "SX3DIFF", .f., .f. )
IndRegua( "SX3DIFF", "SX3DIFF", "X3_CAMPO", , , "Selecionando registros ..." )

QlyUpdSX3()
QlyUpdSX3A()
QlyUpdSX3B()
QlyUpdSX3C()
QlyUpdSX3D()
QlyUpdSX3E()
QlyUpdSX3F()
QlyUpdSX3G()
QlyUpdSX3H()
QlyUpdSX3I()
QlyUpdSX3J()
QlyUpdSX3L()
QlyUpdSX3M()
QlyUpdSX3N()
QlyUpdSX3O()

//FWrite(nAltera, "/*/" + Chr(13) + Chr(10))
/*/
FWrite(nAltera, "±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±" + Chr(13) + Chr(10))
FWrite(nAltera, "±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±" + Chr(13) + Chr(10))
FWrite(nAltera, "±±³Fun‡…o    ³QlyUpdSx3 ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 26.11.02 ³±±" + Chr(13) + Chr(10))
FWrite(nAltera, "±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±" + Chr(13) + Chr(10))
FWrite(nAltera, "±±³Descri‡„o ³ Gera o SX3 temporario para comparacao                      ³±±" + Chr(13) + Chr(10))
FWrite(nAltera, "±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±" + Chr(13) + Chr(10))
FWrite(nAltera, "±±³Sintaxe   ³ QlyUpdSx3()                                                ³±±" + Chr(13) + Chr(10))
FWrite(nAltera, "±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±" + Chr(13) + Chr(10))
FWrite(nAltera, "±±³Retorno   ³ Nenhum                                                     ³±±" + Chr(13) + Chr(10))
FWrite(nAltera, "±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±" + Chr(13) + Chr(10))
FWrite(nAltera, "±±³ Uso      ³ QlyaUpd()                                                  ³±±" + Chr(13) + Chr(10))
FWrite(nAltera, "±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±" + Chr(13) + Chr(10))
FWrite(nAltera, "±±³Parametros³ Nenhum                                                     ³±±" + Chr(13) + Chr(10))
FWrite(nAltera, "±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±" + Chr(13) + Chr(10))
FWrite(nAltera, "±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±" + Chr(13) + Chr(10))
FWrite(nAltera, "ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß" + Chr(13) + Chr(10))
/*/
//FWrite(nAltera, "/*/" + Chr(13) + Chr(10))
/*/
FWrite(nAltera, Chr(13) + Chr(10))
FWrite(nAltera, "Function QlyUpdSX3" + Chr(13) + Chr(10))
FWrite(nAltera, Chr(13) + Chr(10))
/*/

DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("Q")
While Left(X3_ARQUIVO, 1) = "Q" .And. ! Eof()
	If SX3DIFF->(DbSeek(SX3->X3_CAMPO))
		aDiff := {}
		cTabSx3 := X3_ARQUIVO
		cCpoSx3 := X3_CAMPO
		For nCampos := 1 To FCount()
			cCampo := FieldName(nCampos)
			If 	SX3->(FieldPos(cCampo)) > 0 .And.;
				&cCampo # &("SX3DIFF->" + cCampo)
				If cCampo $ "X3_VALID,X3_RELACAO,X3_WHEN,X3_TAMANHO"
					Aadd(aDiff, { cCampo, &("SX3DIFF->" + cCampo) })
				Endif
			Endif
		Next
	
		If Len(aDiff) > 0
			RecLock("SX3", .F.)
			For nCampos := 1 To Len(aDiff)
				cConteudo := If(ValType(aDiff[nCampos][2]) = "N",;
								Str(aDiff[nCampos][2], 2), AllTRim(aDiff[nCampos][2]))
				FWrite(nHdl, 	"Tabela - " + cTabSx3 + " - Campo - " +;
								cCpoSx3 + " - " + aDiff[nCampos][1] + " = " +;
								cConteudo + If(aDiff[nCampos][1] = "X3_TAMANHO",;
								" [Alterar]", " [Alterado]") + Chr(13) + Chr(10))
				If aDiff[nCampos][1] <> "X3_TAMANHO"
					Replace &(aDiff[nCampos][1]) With aDiff[nCampos][2]
				Endif
			Next
			MsUnLock()
		Endif
	Endif

/*/
	nGerados ++
	
	cBuffer := 'ImportaReg("SX3DIFF", {{'
	For nCampos := 1 To FCount()
		cCampo := FieldName(nCampos)
		If ValType(&cCampo) = "N"
			cBuffer += Str(&cCampo, 3)
		Else
			If At("'", &cCampo) > 0
				cBuffer += '"' + AllTrim(&cCampo) + '"'
			Else
				cBuffer += "'" + AllTrim(&cCampo) + "'"
			Endif
		Endif
		If nCampos <> FCount()
			cBuffer += ","
		Endif
	Next
	
	cBuffer += "}})" + Chr(13) + Chr(10)
	FWrite(nAltera, cBuffer)

	If nGerados > 208
		FWrite(nAltera, Chr(13) + Chr(10))
		FWrite(nAltera, "Return " + Chr(13) + Chr(10))
		FWrite(nAltera, Chr(13) + Chr(10))
		cFuncao := Soma1(cFuncao)
/*/
//		FWrite(nAltera, "/*/" + Chr(13) + Chr(10))
/*/
		FWrite(nAltera, "±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±" + Chr(13) + Chr(10))
		FWrite(nAltera, "±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±" + Chr(13) + Chr(10))
		FWrite(nAltera, "±±³Fun‡…o    ³QlyUpdSx3" + cFuncao + "³ Autor ³ Wagner Mobile Costa   ³ Data ³ 26.11.02 ³±±" + Chr(13) + Chr(10))
		FWrite(nAltera, "±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±" + Chr(13) + Chr(10))
		FWrite(nAltera, "±±³Descri‡„o ³ Gera o SX3 temporario para comparacao                      ³±±" + Chr(13) + Chr(10))
		FWrite(nAltera, "±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±" + Chr(13) + Chr(10))
		FWrite(nAltera, "±±³Sintaxe   ³ QlyUpdSx3" + cFuncao + "()                                               ³±±" + Chr(13) + Chr(10))
		FWrite(nAltera, "±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±" + Chr(13) + Chr(10))
		FWrite(nAltera, "±±³Retorno   ³ Nenhum                                                     ³±±" + Chr(13) + Chr(10))
		FWrite(nAltera, "±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±" + Chr(13) + Chr(10))
		FWrite(nAltera, "±±³ Uso      ³ QlyaUpd()                                                  ³±±" + Chr(13) + Chr(10))
		FWrite(nAltera, "±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±" + Chr(13) + Chr(10))
		FWrite(nAltera, "±±³Parametros³ Nenhum                                                     ³±±" + Chr(13) + Chr(10))
		FWrite(nAltera, "±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±" + Chr(13) + Chr(10))
		FWrite(nAltera, "±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±" + Chr(13) + Chr(10))
		FWrite(nAltera, "ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß" + Chr(13) + Chr(10))
/*/
//		FWrite(nAltera, "/*/" + Chr(13) + Chr(10))
/*/
		FWrite(nAltera, Chr(13) + Chr(10))
		FWrite(nAltera, "Function QlyUpdSX3" + cFuncao + Chr(13) + Chr(10))
		FWrite(nAltera, Chr(13) + Chr(10))
		
		nGerados := 0
	Endif
/*/
	DbSkip()
EndDo

/*/
FWrite(nAltera, Chr(13) + Chr(10))
FWrite(nAltera, "Return " + Chr(13) + Chr(10))
FClose(nAltera)
/*/

FClose(nHdl)

Return

/*/   
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImportaReg   ³ Autor ³ Wagner Mobile Costa	³ Data ³ 12/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Importa registros gerados para base do dicionario              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ImportaReg( cAlias, aRegistros )                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ CtbaUpd                                                    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias para importacao da matriz                    	  ³±±
±±³          ³ ExpA1 = Array na mesma ordem dos campos (gerado p/Delimitador) ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ImportaReg(cAlias, aRegistros)

Local aEstrutura, nRegs, nCpos
Local lAppend, cPath

DbSelectArea(cAlias)

If cAlias = "SIX"
	aEstrutura := { "INDICE", "ORDEM", "CHAVE", "DESCRICAO", "DESCSPA", "DESCENG",;
					"PROPRI","F3", "NICKNAME" }
ElseIf cAlias = "SX2"
	aEstrutura := {  "X2_CHAVE", "X2_PATH", "X2_ARQUIVO", "X2_NOME", "X2_NOMESPA",;
					 "X2_NOMEENG", "X2_DELET", "X2_MODO", "X2_TTS", "X2_ROTINA" }
	DbSeek("CT2")
	cPath := X2_PATH
ElseIf cAlias = Left("SX3", 3)
	aEstrutura := {  "X3_ARQUIVO", "X3_ORDEM", "X3_CAMPO", "X3_TIPO", "X3_TAMANHO",;
	  				 "X3_DECIMAL", "X3_TITULO", "X3_TITSPA", "X3_TITENG", "X3_DESCRIC",;
	  				 "X3_DESCSPA", "X3_DESCENG", "X3_PICTURE", "X3_VALID", "X3_USADO",;
	  				 "X3_RELACAO", "X3_F3", "X3_NIVEL", "X3_RESERV", "X3_CHECK",;
	  				 "X3_TRIGGER", "X3_PROPRI", "X3_BROWSE", "X3_VISUAL", "X3_CONTEXT",;
	  				 "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX", "X3_CBOXSPA", "X3_CBOXENG",;
	  				 "X3_PICTVAR", "X3_WHEN", "X3_INIBRW", "X3_GRPSXG", "X3_FOLDER",;
	  				 "X3_PYME" }
Endif

For nRegs := 1 To Len(aRegistros)
	lAppend := .T.
	If cAlias = "SIX"
		lAppend := ! DbSeek(aRegistros[nRegs][1] + aRegistros[nRegs][2])
		If lAppend .And. Select(aRegistros[nRegs][1]) > 0
			(aRegistros[nRegs][1])->(DbCloseArea())
		Endif
	ElseIf cAlias = "SX2"
		lAppend := ! DbSeek(aRegistros[nRegs][1])
	ElseIf Left(cAlias, 3) = "SX3"
		lAppend := ! DbSeek(aRegistros[nRegs][3])
	Endif
	If lAppend
		DbAppend()
		For nCpos := 1 To Len(aEstrutura)
			If aEstrutura[nCpos] = "X2_PATH"
				Replace X2_PATH With cPath
			ElseIf aEstrutura[nCpos] = "X2_ARQUIVO"
				Replace X2_ARQUIVO With X2_CHAVE + SM0->M0_CODIGO + "0"
			Else
				Replace &(aEstrutura[nCpos]) With aRegistros[nRegs][nCpos]
			Endif
		Next
	Endif
Next

Return .T.