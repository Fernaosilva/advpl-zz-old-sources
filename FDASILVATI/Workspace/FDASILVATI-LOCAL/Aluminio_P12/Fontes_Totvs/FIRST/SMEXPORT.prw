#INCLUDE "SMEXPORT.ch"
#Include "Protheus.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SMEXPORT ³ Autor ³ Paulo Carnelossi      ³ Data ³ 19.05.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que exporta dados da versao Small p/ Master/Pyme      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SMEXPORT()
Local cDirAtu	:= SPACE(254)
Local nOpc		:= 0

	DEFINE MSDIALOG oDlg FROM 102,98  TO 355,584 TITLE STR0001 PIXEL  //"SmallERP"
	   DEFINE FONT oBold NAME "Arial" SIZE 0, -14 BOLD
	
	   @ 13 ,43  TO 15 ,270 LABEL '' OF oDlg PIXEL
	   @ 0, 0 BITMAP oBmp RESNAME "PROJETOAP" oF oDlg SIZE 40,140 NOBORDER WHEN .F. PIXEL
	   @ 5  ,47  SAY STR0002 FONT oBold Of oDlg PIXEL SIZE 184,9   //"Assistente de Exportação"
	   @ 22 ,47  SAY STR0003 Of oDlg PIXEL SIZE 182,40  //"Bem Vindo ao assistente de Exportação dos dados do SmallERP. Esta rotina permite que todos os dados e as configurações da versao SmallERP sejam exportadas para a versao Master ou PyME. Para prosseguir com a exportação informe o diretório onde os pacotes de exportaçãp do SmallERP serão gravados."
	
	
	   @ 66 ,47  SAY STR0004 Of oDlg PIXEL SIZE 37 ,9   //"Diretorio"
	   @ 65 ,74  MSGET cDirAtu  OF oDlg PIXEL SIZE 95 ,9
	
		@ 64,168 BUTTON STR0005 SIZE 28 ,12   FONT oDlg:oFont ACTION  {|| cDirAtu := cGetFile("",;   //"Procurar"
		STR0006,0,"",.T.,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY)  } OF oDlg PIXEL  //"Selecione o Arquivo"
	
	
		@113,140 BUTTON STR0007 SIZE 45 ,11  FONT oDlg:oFont ACTION (nOpc:=1,oDlg:End())  OF oDlg PIXEL    //"<< C&ancelar"
		@113,190 BUTTON STR0008 SIZE 45 ,11  FONT oDlg:oFont ACTION If(ChkDir(cDirAtu),(nOpc:=2,oDlg:End()),Nil)  OF oDlg PIXEL   //"&Continuar >>"
	    
	ACTIVATE MSDIALOG oDlg CENTERED
	
	If nOpc == 2
		Processa({||UpdExport(cDirAtu)})
	EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdExport ³ Autor ³ Edson Maricate       ³ Data ³ 14.11.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de importacao do Small Update da versao 6 para 7.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function UpdExport(cDirAtu)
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
						"SD3",;
						"SF5",;
						"SB9",;
						"SD2",;
						"SC5",;
						"SC6",;
						"SEA",;
						"SF2",;
						"SG1",;
						"SA8",;
						"SC2",;
						"SD4",;
						"SAA",;
						"SEB",;
						"SEC",;
						"SEE",;
						"SEF",;
						"SX6"}
*/                 

Local aArqImp 	:= SmallDic()
Local nX 		:= 0
Local aNewStru, cNewArq
          
cDirAtu := alltrim(cDirAtu)

If !Empty(cDirAtu)
	ProcRegua(Len(aArqImp)+3)
	IncProc()
	__CopyFile( "SMALL.PSS",cDirAtu+"SMPSS.PAK" )
	For nx := 1 to Len(aArqImp)
		//If Select(aArqImp[nx]) > 0
			dbSelectArea(aArqImp[nx][1])
			IncProc()
			aNewStru := dbStruct()
			cNewArq := aArqImp[nx][1]+"IMP.PAK"
			//COPY TO (aArqImp[nx][1]+"IMP.PAK")
			dbCreate(cNewArq, aNewStru, 'DBFCDXADS')
			dbUseArea(.t.,'DBFCDXADS',cNewArq,cNewArq, .F., .F.)
			dbSelectArea(cNewArq)
			Append From &(aArqImp[nx][1])
			dbCloseArea()
			__CopyFile( aArqImp[nx][1]+"IMP.PAK",cDirAtu+aArqImp[nx][1]+"IMP.PAK" )
			If Ascan(aNewStru,{|x|x[2]=="M"}) > 0
				__CopyFile( aArqImp[nx][1]+"IMP.FPT",cDirAtu+aArqImp[nx][1]+"IMP.FPT" )
				Ferase(aArqImp[nx][1]+"IMP.FPT")
			EndIf
			Ferase(aArqImp[nx][1]+"IMP.PAK")
		//EndIf
	Next
	cWrite := ""
	cWrite += Padr(CompanyName(.T.),100)+CHR(13)+CHR(10)
	cWrite += Padr(GetLicense(),50)+CHR(13)+CHR(10)
	cWrite += Padr(CompanyInfo("M0_CNPJ"),100)+CHR(13)+CHR(10)
	cWrite += Padr(CompanyInfo("M0_IE"),100)+CHR(13)+CHR(10)
	cWrite += Padr(CompanyInfo("M0_LE_END"),100)+CHR(13)+CHR(10)
	cWrite += Padr(CompanyInfo("M0_LE_EST"),100)+CHR(13)+CHR(10)
	cWrite += Padr(CompanyInfo("M0_LE_CEP"),100)+CHR(13)+CHR(10)
	cWrite += Padr(CompanyInfo("M0_LE_TEL"),100)+CHR(13)+CHR(10)
	cWrite += Padr(CompanyInfo("M0_LE_FAX"),100)+CHR(13)+CHR(10)
	cWrite += Padr(CompanyInfo("M0_LC_END"),100)+CHR(13)+CHR(10)
	cWrite += Padr(CompanyInfo("M0_LC_EST"),100)+CHR(13)+CHR(10)
	cWrite += Padr(CompanyInfo("M0_LC_CEP"),100)+CHR(13)+CHR(10)
	cWrite += Padr(CompanyInfo("M0_LC_TEL"),100)+CHR(13)+CHR(10)
	cWrite += Padr(CompanyInfo("M0_LC_FAX"),100)+CHR(13)+CHR(10)
	cWrite += Padr(CompanyInfo("OCCURS"),100)
	MemoWrit("SM0IMP.PAK",cWrite)
	__CopyFile( "SM0IMP.PAK",cDirAtu+"SM0IMP.PAK" )
	IncProc()	
	Ferase("SM0IMP.PAK")
	If File("LGRL.BMP")
		__CopyFile( "LGRL.BMP",cDirAtu+"LOGIMP.PAK" )	
	EndIf
	IncProc()
EndIf

Return


Static Function ChkDir(cDirAtu)

If Empty(cDirAtu)
	Help(2,"DIRERRO",STR0009,STR0010) //"Diretorio ou caminho inválido."###"Verifique o diretorio informado."
	Return .F.
EndIf

Return .T.