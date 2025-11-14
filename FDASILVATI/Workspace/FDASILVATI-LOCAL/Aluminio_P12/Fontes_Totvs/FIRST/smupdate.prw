#INCLUDE "smupdate.ch"
#Include "Protheus.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SMUpdate ³ Autor ³ Edson Maricate        ³ Data ³ 14.11.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao update da versao Small 7 para a versao First 8        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SMUpdate()
Local cDirAtu	:= SPACE(254)
Local nOpc		:= 0
Local lContinua := .T.

If  !File("SMUPD.DAT")
	If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
		lContinua := .F.
	EndIF
	
	If lContinua
		DEFINE MSDIALOG oDlg FROM 102,98  TO 355,584 TITLE STR0001 PIXEL  //"SmallERP AP7"
		DEFINE FONT oBold NAME "Arial" SIZE 0, -14 BOLD
		
		@ 13 ,43  TO 15 ,270 LABEL '' OF oDlg PIXEL
		@ 0, 0 BITMAP oBmp RESNAME "PROJETOAP" oF oDlg SIZE 40,140 NOBORDER WHEN .F. PIXEL
		@ 5  ,47  SAY STR0002 FONT oBold Of oDlg PIXEL SIZE 184,9  //"Assistente de atualização SmallERP AP7"
		@ 22 ,47  SAY STR0003 Of oDlg PIXEL SIZE 182,40 //"Bem Vindo ao assistente de atualização do SmallERP AP7. Esta rotina permite que todos os dados e as configurações da versao SmallERP AP6 sejam importados para a versao SmallERP AP7. Para prosseguir com a atualização informe o diretório onde foram gerados os pacotes de atualização do SmallERP AP6."
		
		@ 66 ,47  SAY STR0012 Of oDlg PIXEL SIZE 37 ,9  //"Diretorio"
		@ 65 ,74  MSGET cDirAtu  OF oDlg PIXEL SIZE 95 ,9
		
		@ 64,168 BUTTON STR0004 SIZE 28 ,12   FONT oDlg:oFont ACTION  {|| cDirAtu := cGetFile("",;  //"Procurar"
		STR0005,0,"",.T.,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY)  } OF oDlg PIXEL    //"Selecione o Arquivo"
		
		
		@113,50 BUTTON STR0013 SIZE 65 ,11  FONT oDlg:oFont ACTION (oDlg:End())  OF oDlg PIXEL   //"Importar mais &tarde"
		@113,118 BUTTON STR0014 SIZE 70 ,11  FONT oDlg:oFont ACTION (nOpc:=1,oDlg:End())  OF oDlg PIXEL   //"Nao perguntar novamente"
		@113,190 BUTTON STR0015 SIZE 45 ,11  FONT oDlg:oFont ACTION If(ChkDir(cDirAtu),(nOpc:=2,oDlg:End()),Nil)  OF oDlg PIXEL   //"&Continuar >>"
		
		ACTIVATE MSDIALOG oDlg CENTERED
	Else
		nOpc := 1
	EndIf
	
	
	If nOpc == 2
		Processa({||UpdImport(cDirAtu)})
		cFile			:= STR0006 //"IMPORTACAO SMALL 6 NAO APAGAR"
		nHandFile	:= MSfCreate("SMUPD.DAT")
		fWrite(nHandFile,cFile,Len(cFile))
		fClose(nHandFile)
		Final(STR0007) //"Importacao efetuada com sucesso."
	EndIf
	If nOpc == 1
		cFile			:= STR0008 //"IMPORTACAO SMALL 6 CANCELADA NAO APAGAR"
		nHandFile	:= MSfCreate("SMUPD.DAT")
		fWrite(nHandFile,cFile,Len(cFile))
		fClose(nHandFile)
	EndIf
EndIf
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdImport ³ Autor ³ Edson Maricate       ³ Data ³ 14.11.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de importacao do Small Update da versao 6 para 7.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function UpdImport(cDirAtu)
/*						
Local aArqImp	:= {	"SA1",;
							"SA6",;
							"SED",;
							"SA2",;
							"SE1",;
							"SE2",;
							"SEP",;
							"SM2",;
							"SE5",;
							"SE9",;
							"SA7",;
							"SE8",;
							"SB1",;
							"SAH",;
							"SBM",;
							"SE6",;
							"SC0",;
							"SC1",;
							"SC7",;
							"SC8",;
							"SB2",;
							"SF1",;
							"SD1",;
							"SF4",;
							"SFF",;
							"SFC",;
							"SD3",;
							"SF5",;
							"SB9",;
							"SD2",;
							"SC5",;
							"SC6",;
							"SEA",;
							"SFB",;
							"SEK",;
							"SEL",;
							"SFE",;
							"SFG",;
							"SFH",;
							"SF2",;
							"SG1",;
							"SF7",;
							"SA8",;
							"SC2",;
							"SD4",;
							"SFI",;
							"SAA",;
							"SEB",;
							"SEC",;
							"SEE",;
							"SEF"}
*/				
Local aArqImp 	:= SmallDic()
Local aStru
Local aEmpresa := { "Company",;
					"License",;
					"M0_CNPJ",; 
					"M0_IE",;
					"M0_LE_END",;
					"M0_LE_EST",;
					"M0_LE_CEP",;
					"M0_LE_TEL",;
					"M0_LE_FAX",;
					"M0_LC_END",;
					"M0_LC_EST",;
					"M0_LC_CEP",;
					"M0_LC_TEL",;
					"M0_LC_FAX",;
					"OCCURS"}
Local nX := 0
Local nPos := 0

cDirAtu := alltrim(cDirAtu)
														
If !Empty(cDirAtu)

	// verifica se existe a tabela SX6, em caso positivo deve excluir pois a mesma
	// tem um tratamento especial.
	nPos := aScan(aArqImp,{|aTabela| aTabela[1] = "SX6" })
	If nPos > 0 
		aDel( aArqImp ,nPos )
		aSize( aArqImp ,len(aArqImp)-1 )
	EndIf
	
	ProcRegua(Len(aArqImp)+3)
	IncProc()
	If File(cDirAtu+"SMPSS.PAK")
		__CopyFile( cDirAtu+"SMPSS.PAK", "SMALL.PSS" )
//		CpyS2S( cDirAtu+"SMPSS.PAK", "SMALL.PSS", .T. )
//		cFile			:= LoadFile(cDirAtu+"SMPSS.PAK")
//		nHandFile	:= MSfCreate("SMALL.PSS")
//		fWrite(nHandFile,cFile,Len(cFile))
//		fClose(nHandFile)
	EndIf
	For nx := 1 to Len(aArqImp)
		IncProc()
		If File(cDirAtu+aArqImp[nx][1]+"IMP.PAK") 
			__CopyFile( cDirAtu+aArqImp[nx][1]+"IMP.PAK", aArqImp[nx][1]+"IMP.PAK" )
			dbSelectArea(aArqImp[nx][1])//NAO RETIRAR ESTA INSTRUCAO
			dbCloseArea() //NAO RETIRAR ESTA INSTRUCAO
			dbSelectArea(aArqImp[nx][1])
			aStru := dbStruct()
			If Ascan(aStru,{|x|x[2]=="M"}) > 0
				__CopyFile( cDirAtu+aArqImp[nx][1]+"IMP.FPT", aArqImp[nx][1]+"IMP.FPT" )
			EndIf
			dbCloseArea()
			ChkFile(aArqImp[nx][1],.T.)
			Zap
			Pack
			Append From &(aArqImp[nx][1]+"IMP.PAK") VIA 'DBFCDXADS'
//			Ferase(aArqImp[nx]+"IMP.PAK")
		EndIf
	Next
	
	// faz a importacao da tabela SX6, atualiza somente os registros que já existem emtre SX6 e SX6IM.PAK.
	If File(cDirAtu+"SX6IMP.PAK")
		IncProc()
		__CopyFile( cDirAtu+"SX6IMP.PAK", "SX6IMP.PAK" )
		dbSelectArea("SX6")
		aStru := dbStruct()
		cNomArq := CriaTrab(aStru,.T.)
		DbUseArea(.T.,,cNomArq,"TRB",.F.,.F.)
		IndRegua("TRB",cNomArq,"X6_FIL+X6_VAR")
		Append From &("SX6IMP.PAK") VIA 'DBFCDXADS'
		dbSelectArea("TRB")
		xFilial("TRB")
		While TRB->RB_FILIAL == xFilial("TRB") .And. !Eof()
			If SX6->(dbSeek(xFilial("SX6")+TRB->X6_FIL+TRB->X6_VAR))
				RecLock("SX6",.F.)
				SX6->X6_CONTEUD := TRB->X6_CONTEUD
				SX6->X6_CONTSPA := TRB->X6_CONTSPA
				SX6->X6_CONTENG := TRB->X6_CONTENG
				MsUnlock()
			EndIf
			dbSelectArea("TRB")
			dbSkip()
		End
		dbSelectArea("TRB")
		dbCloseArea()
		Ferase("SX6IMP.PAK")
		Ferase(cNomArq+".DBF")
		Ferase(cNomArq+OrdBagExt())
	EndIf
	If File(cDirAtu+"SM0IMP.PAK")	
		IncProc()	
		__CopyFile( cDirAtu+"SM0IMP.PAK", "SM0IMP.PAK" )
		nHandle := FT_FUse("SM0IMP.PAK")
		FT_FGOTOP()
		nCount := 1
		While !FT_FEOF()
			WriteCompInfo(aEmpresa[nCount],AllTrim(FT_FREADLN()))
			nCount++
			FT_FSKIP()
		End		
		FT_FUSE()
		Ferase("SM0IMP.PAK")
	EndIf
	If File(cDirAtu+"LOGIMP.PAK")
		IncProc()	
		__CopyFile( cDirAtu+"LOGIMP.PAK", "LGRL.BMP" )
	EndIf
EndIf

Return



Function LoadFile(cFile)

Local cRet	:= ''

nFile := FOpen(cFile)
nMax := fSeek(nFile,0,2)
fSeek(nFile,0,0)
FRead(nFile,@cRet,nMax)

fClose(nFile)

Return cRet	

Static Function ChkDir(cDirAtu)

If Empty(cDirAtu)
	Help(2,"DIRERRO",STR0009,STR0010)  //"Diretorio ou caminho inválido."###"Verifique o diretorio informado."
	Return .F.
EndIf

If !File(cDirAtu+"SMPSS.PAK")
	Help(2,"ARQERRO",STR0009,STR0011)  //"Diretorio ou caminho inválido."###"Os arquivos para importação não foram encontrados neste diretório. Verifique o diretório informado."
	Return .F.
EndIf

Return .T.