#include "rwmake.ch"
#include "kexa100.ch"
/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Kexa100  ³ Autor ³ Marcos Quebralha      ³ Data ³ 20/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera todos os arquivos em formato texto                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±³          ³                                                            ³±±
±±³Alteracao ³ Kelly Christine Lopes - 27/09/2000                         ³±±
±±³          ³ Os Arquivos de Exportacao serao Gravados na Pasta          ³±±
±±³          ³ \AP5\ENVIAR.                                               ³±±
±±³          ³ Os Arquivos de Importacao serao Buscados na Pasta          ³±±
±±³          ³ \AP5\RECEBER.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracao ³ Jose Carlos da Rocha - 05/11/2004 - BOPS 75.293            ³±±
±±³          ³ Gerar e receber arquivos em formato DBF                    ³±±
±±³          ³                                                            ³±±
±±³Alteracao ³ Priscila Prado - 13/12/2004                                ³±±
±±³          ³ Geraçao de arquivo para Nicaragua.                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA100()

Local _cSX2Filtro := SX2->(DbFilter())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa 						   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetPrvt("cChave1,cVarArq,cArquivos,cCnt,cArqexp,lContinua,cChave,cArqori")
SetPrvt("nRadio,aRadio,oDlg,aHeader,cParam,lRet,aDirect,cArqEnv")
Private nOpc := 2
//lContinua:= "S"
nRadio  	:= 1
lRet		:= .T.
aRadio  	:= {STR007, STR008}  //"Gerar            ","Importar         "

//Cria um vetor com todos os arquivos que serao gerados os TXTs

cArquivos:= { }

AADD(cArquivos,{"SX5"})

AADD(cArquivos,{"SA1"})
AADD(cArquivos,{"SA2"})
AADD(cArquivos,{"SA3"})
AADD(cArquivos,{"SA4"})
AADD(cArquivos,{"SA5"})
AADD(cArquivos,{"SA6"})
AADD(cArquivos,{"SAD"})
AADD(cArquivos,{"SAE"})
AADD(cArquivos,{"SAF"})
AADD(cArquivos,{"SAH"})
AADD(cArquivos,{"SAL"})

AADD(cArquivos,{"SB0"})
AADD(cArquivos,{"SB1"})
AADD(cArquivos,{"SB2"})
AADD(cArquivos,{"SB3"})
AADD(cArquivos,{"SB4"})
AADD(cArquivos,{"SB5"})
AADD(cArquivos,{"SB6"})
AADD(cArquivos,{"SB7"})
AADD(cArquivos,{"SB8"})
AADD(cArquivos,{"SB9"})
AADD(cArquivos,{"SBD"})
AADD(cArquivos,{"SBI"})
AADD(cArquivos,{"SBF"})

AADD(cArquivos,{"SC1"})
AADD(cArquivos,{"SC2"})
AADD(cArquivos,{"SC5"})
AADD(cArquivos,{"SC6"})
AADD(cArquivos,{"SC7"})
AADD(cArquivos,{"SC9"})
AADD(cArquivos,{"SCR"})

AADD(cArquivos,{"SD1"})
AADD(cArquivos,{"SD2"})
AADD(cArquivos,{"SD3"})
AADD(cArquivos,{"SD4"})
AADD(cArquivos,{"SD5"})
AADD(cArquivos,{"SD7"})
AADD(cArquivos,{"SD8"})
AADD(cArquivos,{"SDB"})

AADD(cArquivos,{"SE1"})
AADD(cArquivos,{"SE2"})
AADD(cArquivos,{"SE3"})
AADD(cArquivos,{"SE4"})
AADD(cArquivos,{"SE5"})
AADD(cArquivos,{"SE8"})
AADD(cArquivos,{"SEA"})
AADD(cArquivos,{"SED"})
AADD(cArquivos,{"SEF"})
AADD(cArquivos,{"SEG"})
AADD(cArquivos,{"SEH"})
If cPaisLoc != "BRA"
	AADD(cArquivos,{"SEK"})  //Ordem de Pago
	AADD(cArquivos,{"SEL"})  //Recibo
EndIf
AADD(cArquivos,{"SES"})  //Tipos de Titulos

AADD(cArquivos,{"SF1"})
AADD(cArquivos,{"SF2"})
AADD(cArquivos,{"SF3"})
AADD(cArquivos,{"SF4"})
AADD(cArquivos,{"SF5"})
AADD(cArquivos,{"SF9"})
AADD(cArquivos,{"SFA"})
If cPaisLoc <> "BRA"
	AADD(cArquivos,{"SFB"})
	AADD(cArquivos,{"SFC"})
	AADD(cArquivos,{"SFF"})
	If cPaisLoc $ "ARG|DOM|EUA|MEX|PAR|POR|URU|COL|GUA|NIC"
		AADD(cArquivos,{"SFE"})
		If cPaisLoc != "COL"
			AADD(cArquivos,{"SFH"})
			AADD(cArquivos,{"SFZ"})
		EndIf
	EndIf
EndIf

AADD(cArquivos,{"SG1"})

AADD(cArquivos,{"SI1"})
AADD(cArquivos,{"SI2"})
AADD(cArquivos,{"SI5"})
AADD(cArquivos,{"SI6"})
AADD(cArquivos,{"SI7"})
AADD(cArquivos,{"SI8"})

AADD(cArquivos,{"SL1"})
AADD(cArquivos,{"SL2"})
AADD(cArquivos,{"SL4"})
AADD(cArquivos,{"SL5"})
AADD(cArquivos,{"SLA"})
AADD(cArquivos,{"SLB"})
AADD(cArquivos,{"SLC"})
AADD(cArquivos,{"SLF"})
AADD(cArquivos,{"SLK"})
If cPaisLoc == "POR"
	AADD(cArquivos,{"SLO"})  //Lay-Away
	AADD(cArquivos,{"SLP"})
EndIf

AADD(cArquivos,{"SM2"})

AADD(cArquivos,{"QEK"})
AADD(cArquivos,{"QE6"})
AADD(cArquivos,{"QE7"})

AADD(cArquivos,{"SN1"})
AADD(cArquivos,{"SN2"})
AADD(cArquivos,{"SN3"})
AADD(cArquivos,{"SN4"})
AADD(cArquivos,{"SN5"})
AADD(cArquivos,{"SY1"})
AADD(cArquivos,{"SYP"})
AADD(cArquivos,{"SYP"})
AADD(cArquivos,{"SYP"})

DbselectArea("SX2")
Set Filter to
dbgotop()
while !eof()
	If substr(SX2->X2_CHAVE,1,1) = "P"
		AADD(cArquivos,{SX2->X2_CHAVE})
	Endif
	dbskip()
Enddo


@ 100,050 TO 305,450 DIALOG oDlg TITLE STR001    //"Rotina de Recriacao de filiais"
@ 005,005 SAY STR002 SIZE 160,7  //"Esta rotina gera uma copia de todos os arquivos do sistema"
@ 015,005 SAY STR003 SIZE 160,7  //"para com isso permitir a recriacao da base de dados "
@ 025,005 SAY STR004 SIZE 160,7  //"da filial escolhida no inicio do programa, Esta rotina"
@ 035,005 SAY STR005 SIZE 160,7  //"devera ser executada sem nenhum usuario no sistema"

@ 055,005 SAY STR006 SIZE 160,7   //"Por favor, selecione a operacao:"
@ 055,095 RADIO aRadio VAR nRadio

@ 085,100 BMPBUTTON TYPE 01 ACTION (nOpc := 1,oDlg:End())
@ 085,135 BMPBUTTON TYPE 02 ACTION (nOpc := 2,oDlg:End())		//, lContinua:= "N")
ACTIVATE DIALOG oDlg CENTERED

//If lContinua== "N"
If nOpc == 2
	DbSelectArea("SX2")
	Set Filter to &(_cSX2Filtro)
	Return
Endif

IF nRadio == 1
	Processa({||Gertxt()})		//gerar nova loja
Else
	Processa({||Imptxt()})		//importar loja
Endif

DbSelectArea("SX2")
Set Filter to &(_cSX2Filtro)

Return
/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GerTXT   ³ Autor ³ Marcos Quebralha      ³ Data ³ 20/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera em modo texto, todos os arquivos definidos no array.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION GERTXT()
Local cArqTmp :=""
Local lUsaMsFil  := .F.  
Local _aEstruArq := {}
Local _lMsFil    := .F.  
Local cArqMsFil := "SE1/SE2/SE5"  // arquivos que devem ser exportados usando o campo MSFIL
Local _nC
Local cCnt

VerDir(1)
ProcRegua(LEN(cArquivos))
For cCnt:= 1 to Len(cArquivos)
	cArqori:=cArquivos[cCnt,1]
	Incproc(STR012+cArqori)  //"Gerando Arquivo: "
	dbSelectarea(cArqori)
	//   cArqexp:= OemtoAnsi(STR017)+cArqori+".TXT" 	// "\ENVIAR\"
	//	JCR(05/11/04) - Inicio
	cArqexp:= OemtoAnsi(STR017)+cArqori+".DBF" 	// "\ENVIAR\"
	//	JCR(05/11/04) - Final
	
	lUsaMsFil := Alltrim(cArqori) $ cArqMsFil  // verifica se importa via xfilial ou msfil
	_lMsFil   := .F.
	
	if substr(cArqori,1,1)="P"
		cVarArq:= cArqori+"->"+cArqori+"_FILIAL"
	else
		cVarArq:= cArqori+"->"+SubStr(cArqori,2,2)+"_FILIAL"
	Endif
	
	dbSelectArea(cArqori)
	cArqTmp:= cArqori+"TMP.DBF"
	Copy stru to &cArqTmp
	Use &cArqTmp  Alias TRB New
	
	If lUsaMsFil
		// Pega a estrutura do Arquivo
		_aEstruArq := DbStruct()
		
		// Verifica se tabela tem o campo MSFIL
		For _nC := 1 To Len(_aEstruArq)
			If "MSFIL" $ AllTrim(_aEstruArq[_nC,1])
				_lMsFil := .T.
				if substr(cArqori,1,1)="P"
					cVarArq:= cArqori+"->"+cArqori+"_MSFIL"
				else
					cVarArq:= cArqori+"->"+SubStr(cArqori,2,2)+"_MSFIL"
				Endif
				
				exit
			Endif
		Next
	Endif
	
	If  cArqori == "SM2"
		Append From &cArqori
	Else
		If lUsaMsFil .and. _lMsFil //arquivo compatilhado e existe o campo msfil
			Append From &cArqori for &cVarArq == SM0->M0_CODFIL
		Else
			Append From &cArqori for XFILIAL() == &cVarArq
		Endif
	Endif
	
	DbselectArea("TRB")
	//   Copy To &cArqexp SDF
	//	JCR(05/11/04) - Inicio
	Copy To &cArqexp
	//	JCR(05/11/04) - Final
	
	TRB->(DbCloseArea())
	Ferase(cArqTmp)
	
Next

MsgAlert(STR011,STR000) //FIM DA GERACAO,ATENCAO
// lContinua:= "N"

FIMTXT()

Return
/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ImpTXT   ³ Autor ³ Marcos Quebralha      ³ Data ³ 20/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta funcao faz a importacao dos arquivos TXTs gerados.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION IMPTXT()
            
Local cnt , cCnt

VerDir(2)

If !lRet
	Return
Endif

ProcRegua(LEN(cArquivos))

For cCnt:= 1 to Len(cArquivos)
	Incproc(STR014+cArquivos[cCnt,1])    //"Importando Arquivo: "
	
	// Localiza no sindex a chave principal dos arquivos
	
	cArqori:= cArquivos[cCnt,1]
	dbSelectarea("SIX")
	dbSetorder(1)
	dbSeek(cArqori+"1")
	cChave:= chave
	
	// Nome dos arquivos TXTs que serao lidos do disco
	
	//   cArqtxt:=(OemToAnsi(STR019)+cArqori+".TXT") // \RECEBER\
	//	JCR(05/11/04) - Inicio
	cArqtxt:=(OemToAnsi(STR019)+cArqori+".DBF") // \RECEBER\
	//	JCR(05/11/04) - Final
	
	//Gera os arquivos temporarios atraves dos TXTs
	If File(cArqTxt)  //Verifica se existe o arquivo no diretorio \RECEBER\
		
		dbSelectArea(cArqori)
		cArqdbf:= cArqori+"BKP.DBF"
		Copy stru to &cArqdbf
		dbusearea(.T.,,cArqdbf,"TRB",.F.,.F.)
		//	   Append From &cArqtxt SDF
		//	JCR(05/11/04) - Inicio
		Append From &cArqtxt
		//	JCR(05/11/04) - Final
		
		//Verifica no SX3 todos os campos que compoe o arquivo em processamento
		
		aHeader := {}
		Dbselectarea("TRB")
		For cnt:= 1 to fcount()
			cCampo:= Fieldname(cnt)
			AADD(aHeader,cCampo)
		Next
		
		//Verifica no arquivo principal se ja existe o registro, se nao existir, inclui
		
		Dbselectarea("TRB")
		dbGotop()
		While !eof()
			cChave1:= &cChave
			Dbselectarea(cArqori)
			Dbsetorder(1)
			IF !dbseek(cchave1) .and. cArqori <> "SX5"
				reclock(cArqori,.T.)
				For cnt:= 1 to len(aheader)
					Field->&(aheader[cnt]):= TRB->&(aheader[cnt])
				Next
				Msunlock()
			Endif
			
			//Se for o arquivo SX5
			IF cArqori == "SX5"
				If !dbseek(cchave1)
					reclock(cArqori,.T.)
				ELSE
					reclock(cArqori,.F.)
				Endif
				For cnt:= 1 to len(aheader)
					Field->&(aheader[cnt]):= TRB->&(aheader[cnt])
				Next
				Msunlock()
			Endif
			
			DBselectarea("TRB")
			dbSKIP()
		Enddo
		
		dbCLosearea("TRB")
	Else
		MsgAlert(OemToAnsi(STR016)+cArqTxt,OemToAnsi(STR000)) //"Nao existe o arquivo ","Atencao!"
	EndIf
Next

MsgAlert(STR015,STR000) //FIM DA GERACAO,ATENCAO
fimtxt()
//lContinua:= "N"

Return
/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FimTXT   ³ Autor ³ Marcos Quebralha      ³ Data ³ 20/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta funcao finaliza o programa.									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION FIMTXT()

//lContinua:= "N"
dbCloseAll()
OpenFile(SubStr(cNumEmp,1,2))

Return(nil)        // incluido pelo assistente de conversao do AP5 IDE em 18/07/00
/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ VerDir   ³ Autor ³ Marcos Quebralha      ³ Data ³ 20/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica e cria se nao existir o diretorio "ENVIAR" no \AP5³±±
±±³          ³                                                            ³±±
±±³          ³ Parametros: 1 - Importacao                                 ³±±
±±³          ³             2 - Exportacao                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerDir(cParam)

If cParam == 1 // Exportacao
	If !File(OemToAnsi(STR017)) 		// \ENVIAR\
		MontaDir(OemToAnsi(STR018)) 	// \ENVIAR
	EndIf
Else 	// Importacao
	aDirect := Directory("\*.","D")
	If ASCAN(aDirect,{|x| ALLTRIM(x[1]) == OemToAnsi(STR021)}) == 0 // Receber
		MsgInfo(OemToAnsi(STR020))
		//	A Pasta \AP5\RECEBER nao foi Encontrada. Nao e possivel Efetuar a Importacao via Email. Verifique.
		lRet := .F.
	Else
		//	   cArqEnv:=(OemToAnsi(STR019)+"*.TXT") // \RECEBER\
		//	JCR(05/11/04) - Inicio
		cArqEnv:=(OemToAnsi(STR019)+"*.DBF") // \RECEBER\
		//	JCR(05/11/04) - Final
		If !File(cArqEnv)
			MsgInfo(OemToAnsi(STR022))
			//	Nao existem arquivos na Pasta \AP5\RECEBER. Nao e possivel Efetuar a Importacao via Email. Verifique.
			lRet := .F.
		Endif
	EndIf
Endif

Return
