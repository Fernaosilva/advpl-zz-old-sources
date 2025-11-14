#INCLUDE "Mdtr701.ch"
#INCLUDE "MSOLE.CH"
#Include "Protheus.ch"

#DEFINE _nVERSAO 2//Versao do fonte
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDTR701  ³ Autor ³	 Jackson Machado    ³ Data ³15/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatorio de PPP so com dados cadastrais                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTR701()        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK) 				  		  	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

PRIVATE cPerg := "MDT701    "

Private lMdtUnix := If( GetRemoteType() == 2 .or. isSRVunix() , .T. , .F. ) //Verifica se servidor ou estacao é Linux

If !MDT210UPD()//Verifica Aplicacao de Update
	NGRETURNPRM(aNGBEGINPRM)
	Return .F.
Endif

lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )
cCliMdtps := ""

/* Perguntas
MDT701    ¦01      ¦Funcionario ?
MDT701    ¦02      ¦Impressao ?
MDT701    ¦03      ¦Arquivo Saida ?
*/

If lSigaMdtps
	
	/* Perguntas
	MDT555    ¦01      ¦Cliente ?
	MDT555    ¦02      ¦Loja
	
	MDT701    ¦03      ¦Funcionario ?
	MDT701    ¦04      ¦Impressao ?
	MDT701    ¦05      ¦Arquivo Saida ?
	*/
	
	cPerg    :=  "MDT701PS  "
   
	DbSelectArea("SX1")
	DbSetOrder(01)
	If !dbSeek(cPerg+"01")
		Reclock('SX1',.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "01"
		SX1->X1_VARIAVL := "mv_ch1"
		SX1->X1_PERGUNT := STR0001 //"Cliente ?"
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := If((TAMSX3("A1_COD")[1]) < 1,6,(TAMSX3("A1_COD")[1]))
		SX1->X1_DECIMAL := 0
		SX1->X1_GSC     := "G"
		SX1->X1_VAR01   := "mv_par01"
		SX1->X1_F3      := "SA1"
		SX1->X1_HELP	 := "MDTR701_01"
		SX1->X1_VALID   := "MDT701CLI(1)"
		SX1->(MsUnLock())
		NgHelp("MDTR701_01",STR0002)
	EndIf
	
	If !dbSeek(cPerg+"02")
		Reclock('SX1',.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "02"
		SX1->X1_VARIAVL := "mv_ch2"
		SX1->X1_PERGUNT := STR0003 //"Loja ?"
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := If((TAMSX3("A1_LOJA")[1]) < 1,2,(TAMSX3("A1_LOJA")[1]))	
		SX1->X1_DECIMAL := 0
		SX1->X1_GSC     := "G"
		SX1->X1_VAR01   := "mv_par02"
		SX1->X1_HELP	 := "MDTR701_02"
		SX1->X1_VALID   := "MDT701CLI(3)"
		SX1->(MsUnLock())
		NgHelp("MDTR701_02",STR0004)
	EndIf
	
	If !dbSeek(cPerg+"03")
		Reclock('SX1',.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "03"
		SX1->X1_VARIAVL := "mv_ch3"
		SX1->X1_PERGUNT := STR0005 //"Matrícula?"
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := 6
		SX1->X1_DECIMAL := 0
		SX1->X1_GSC     := "G"
		SX1->X1_VALID   := "ExCpoMDT('SRA',Mv_par03,,,.F.) .and. MDTMATVAL(mv_par03,cCliMdtps)"
		SX1->X1_VAR01   := "mv_par03"
		SX1->X1_F3      := "MDTPS1"
		SX1->X1_HELP	 := "MDTR701_03"
		SX1->(MsUnLock())
		NgHelp("MDTR701_03",STR0006)
	Else
		If !( "ExCpoMDT('SRA',Mv_par03,,,.F.)" $ SX1->X1_VALID )
			RecLock( "SX1" , .F. )
			SX1->X1_VALID := "ExCpoMDT('SRA',Mv_par03,,,.F.) .and. MDTMATVAL(mv_par03,cCliMdtps)"
			SX1->(MsUnLock())
		EndIf
	EndIf
	
	If !dbSeek(cPerg+"04")
		Reclock('SX1',.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "04"
		SX1->X1_VARIAVL := "mv_ch4"
		SX1->X1_PERGUNT := STR0007 //"Impressao?"
		SX1->X1_TIPO    := "N"
		SX1->X1_TAMANHO := 1
		SX1->X1_DECIMAL := 0
		SX1->X1_GSC     := "G"
		SX1->X1_VALID   := "NaoVazio()"
		SX1->X1_VAR01   := "mv_par04"
		SX1->X1_PRESEL  := 2
		SX1->X1_DEF01   := STR0020
		SX1->X1_DEF02   := STR0021
		SX1->X1_HELP	 := "MDTR701_04"
		SX1->(MsUnLock())
		NgHelp("MDTR701_04",STR0008)
	EndIf
	
	If !dbSeek(cPerg+"05")
		Reclock('SX1',.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "05"
		SX1->X1_VARIAVL := "mv_ch5"
		SX1->X1_PERGUNT := STR0009 //"Arquivo Saída ?"
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := 30
		SX1->X1_DECIMAL := 0
		SX1->X1_GSC     := "G"
		SX1->X1_VAR01   := "mv_par05"
		SX1->X1_CNT01   := "PPP.doc"
		SX1->X1_HELP	 := "MDTR701_05"
		SX1->(MsUnLock())
		NgHelp("MDTR701_05",STR0010)
	EndIf
	
	If !dbSeek(cPerg+"06")
		Reclock('SX1',.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "06"
		SX1->X1_VARIAVL := "mv_ch6"
		SX1->X1_PERGUNT := STR0016 //"Imprimir comprovante?"
		SX1->X1_TIPO    := "N"
		SX1->X1_TAMANHO := 1
		SX1->X1_GSC     := "C"
		SX1->X1_PRESEL  := 2
		SX1->X1_DEF01   := STR0017
		SX1->X1_DEF02   := STR0018
		SX1->X1_VAR01   := "mv_par06"
		SX1->X1_HELP	 := "MDTR701_06"
		SX1->(MsUnLock())
		NgHelp("MDTR701_06",STR0019)
	EndIf
	
	If !dbSeek(cPerg+"07")
		Reclock('SX1',.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "07"
		SX1->X1_VARIAVL := "mv_ch7"
		SX1->X1_PERGUNT := STR0022 //"Termo de Responsabilidade: "
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := 6
		SX1->X1_DECIMAL := 0
		SX1->X1_GSC     := "G"
		SX1->X1_VALID   := "If(!Empty(mv_par07),ExistCpo('TMZ',Mv_par07),.T.)"
		SX1->X1_VAR01   := "mv_par07"
		SX1->X1_F3      := "TMZ"
		SX1->X1_HELP	 := "MDTR701_07"
		SX1->(MsUnLock())
		NgHelp("MDTR701_07",STR0023)
	EndIf
	
	If Pergunte(cPerg,.t.) .and. ExCpoMDT('SRA',Mv_par03,/*nOrd*/,/*lMsgem*/,.F.)
		FIMP701()
	Endif
	
Else
	
	DbSelectArea("SX1")
	DbSetOrder(01)
	If !dbSeek(cPerg+"01")
		Reclock('SX1',.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "01"
		SX1->X1_VARIAVL := "mv_ch1"
		SX1->X1_PERGUNT := STR0005 //"Matrícula ?"
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := 6
		SX1->X1_DECIMAL := 0
		SX1->X1_GSC     := "G"
		SX1->X1_VALID   := "ExCpoMDT('SRA',Mv_par01,,,.F.)"
		SX1->X1_VAR01   := "mv_par01"
		SX1->X1_F3      := "SRA"
		SX1->X1_HELP	 := "MDTR701_01"
		SX1->(MsUnLock())
		NgHelp("MDTR701_01",STR0006)
	Else
		If !( "ExCpoMDT('SRA',Mv_par01,,,.F.)" $ SX1->X1_VALID )
			RecLock( "SX1" , .F. )
			SX1->X1_VALID := "ExCpoMDT('SRA',Mv_par01,,,.F.)"
			SX1->(MsUnLock())
		EndIf
	EndIf
	
	If !dbSeek(cPerg+"02")
		Reclock('SX1',.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "02"
		SX1->X1_VARIAVL := "mv_ch2"
		SX1->X1_PERGUNT := STR0007 //"Impressão ?"
		SX1->X1_TIPO    := "N"
		SX1->X1_TAMANHO := 1
		SX1->X1_DECIMAL := 0
		SX1->X1_GSC     := "C"
		SX1->X1_VALID   := "NaoVazio()"
		SX1->X1_VAR01   := "mv_par02"
		SX1->X1_PRESEL  := 2
		SX1->X1_DEF01   := STR0020
		SX1->X1_DEF02   := STR0021
		SX1->X1_HELP	 := "MDTR701_02"
		SX1->(MsUnLock())
		NgHelp("MDTR701_02",STR0008)
	EndIf
	
		If !dbSeek(cPerg+"03")
		Reclock('SX1',.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "03"
		SX1->X1_VARIAVL := "mv_ch3"
		SX1->X1_PERGUNT := STR0009 //"Arquivo Saída ?"
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := 30
		SX1->X1_DECIMAL := 0
		SX1->X1_GSC     := "G"
		SX1->X1_VAR01   := "mv_par03"
		SX1->X1_CNT01   := "PPP.doc"
		SX1->X1_HELP	 := "MDTR701_03"
		SX1->(MsUnLock())
		NgHelp("MDTR701_03",STR0010)
	EndIf
	
	If !dbSeek(cPerg+"04")
		Reclock('SX1',.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "04"
		SX1->X1_VARIAVL := "mv_ch4"
		SX1->X1_PERGUNT := STR0016 //"Imprimir comprovante?"
		SX1->X1_TIPO    := "N"
		SX1->X1_TAMANHO := 1
		SX1->X1_GSC     := "C"
		SX1->X1_PRESEL  := 2
		SX1->X1_DEF01   := STR0017
		SX1->X1_DEF02   := STR0018
		SX1->X1_VAR01   := "mv_par04"
		SX1->X1_HELP	 := "MDTR701_04"
		SX1->(MsUnLock())
		NgHelp("MDTR701_04",STR0019)
	EndIf
	
	If !dbSeek(cPerg+"05")
		Reclock('SX1',.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "05"
		SX1->X1_VARIAVL := "mv_ch5"
		SX1->X1_PERGUNT := STR0022 //	"Termo de Responsabilidade: "
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := 6
		SX1->X1_DECIMAL := 0
		SX1->X1_GSC     := "G"
		SX1->X1_VALID   := "If(!Empty(mv_par05),ExistCpo('TMZ',Mv_par05),.T.)"
		SX1->X1_VAR01   := "mv_par05"
		SX1->X1_F3      := "TMZ"
		SX1->X1_HELP	 := "MDTR701_05"
		SX1->(MsUnLock())
		NgHelp("MDTR701_05",STR0023)
	EndIf
	
	If Pergunte(cPerg,.t.) .and. ExCpoMDT('SRA',Mv_par01,/*nOrd*/,/*lMsgem*/,.F.)
		FIMP701()
	Endif
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve variaveis armazenadas (NGRIGHTCLICK)                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)

Return .t.    
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  FIMP70  ³ Autor ³	 Jackson Machado    ³ Data ³15/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao do relatório	   				                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FIMP701()                

Local cArqDot  := "PPP.dot"							// Nome do arquivo modelo do Word (Tem que ser .DOT)
Local cArqComp := "comprovante_PPP.dot"
Local cPathDot := Alltrim(GetMv("MV_DIRACA"))			// Path do arquivo modelo do Word
Local cPathCom := Alltrim(GetMv("MV_DIRACA"))
Local cPathEst := Alltrim(GetMv("MV_DIREST")) 			// PATH DO ARQUIVO A SER ARMAZENADO NA ESTACAO DE TRABALHOZ
Local cBarraRem := "\"
Local cBarraSrv := "\"
Local cBarras    := If(isSRVunix(),"/","\")
Local cRootPath  := Alltrim(GetSrvProfString("RootPath",cBarras))
Local lComprovante := .F.
Local lImp := .F.

If GetRemoteType() == 2  //estacao com sistema operacional unix
	cBarraRem := "/"
Endif
If isSRVunix()  //servidor eh da familia Unix (linux, solaris, free-bsd, hp-ux, etc.)
	cBarraSrv := "/"
Endif

cPathDot += If(Substr(cPathDot,len(cPathDot),1) != cBarraSrv,cBarraSrv,"") + cArqDot
cPathCom += If(Substr(cPathCom,len(cPathCom),1) != cBarraSrv,cBarraSrv,"") + cArqComp
cPathEst += If(Substr(cPathEst,len(cPathEst),1) != cBarraRem,cBarraRem,"")

//Cria diretorio se nao existir
MontaDir(cPathEst)

//Se existir .dot na estacao, apaga!
If File( cPathEst + cArqDot )
	Ferase( cPathEst + cArqDot )
EndIf
If !File(cPathDot)
	MsgStop(STR0013+chr(10)+STR0014,STR0012) // "O arquivo PPP.DOT não foi encontrado no servidor."###"Verificar parâmetro 'MV_DIRACA'."###"ATENÇÃO"
	Return
EndIf
If !File(cPathCom)
	MsgStop(STR0024+chr(10)+STR0014,STR0012) // "O arquivo comprovante_PPP.DOT não foi encontrado no servidor."###"Verificar parâmetro 'MV_DIRACA'."###"ATENÇÃO"
	Return
EndIf
CpyS2T(cPathDot,cPathEst,.T.) 	// Copia do Server para o Remote, eh necessario
CpyS2T(cPathCom,cPathEst,.T.) 	// Copia do Server para o Remote, eh necessario
// para que o wordview e o proprio word possam preparar o arquivo para impressao e
// ou visualizacao .... copia o DOT que esta no ROOTPATH Protheus para o PATH da
// estacao , por exemplo C:\WORDTMP

Private cCNPJ, cNomEmp, nSizeCNAE, cCNAE, cBRPD, cRegime

lImp := .T.
If lSigaMdtPs
	lImpress	:= If(mv_par04 == 1,.t.,.f.)	//Verifica se a saida sera em Tela ou Impressora
	cArqSaida	:= If(Empty(mv_par05),"Documento1",AllTrim(mv_par05))	// Nome do arquivo de saida
Else
	lImpress	:= If(mv_par02 == 1,.t.,.f.)	//Verifica se a saida sera em Tela ou Impressora
	cArqSaida	:= If(Empty(mv_par03),"Documento1",AllTrim(mv_par03))	// Nome do arquivo de saida
Endif	

oWord := OLE_CreateLink('TMsOleWord97')//Cria link como Word   

If lImpress //Impressao via Impressora
	OLE_SetProperty(oWord,oleWdVisible,  .F.)
	OLE_SetProperty(oWord,oleWdPrintBack,.T.)
Else //Impressao na Tela(Arquivo)	
	OLE_SetProperty(oWord,oleWdVisible,  .F.)
	OLE_SetProperty(oWord,oleWdPrintBack,.F.)
EndIf	
cType := "PPP| *.DOT"
OLE_NewFile(oWord,cPathEst + cArqDot) //Abrindo o arquivo modelo automaticamente	

If lSigaMdtps
	If !Empty(SA1->A1_CGC)
		cCNPJ := Transform(SA1->A1_CGC,"@R 99.999.999/9999-99")
	Endif
Else
	If !Empty(SM0->M0_CGC)
		If SM0->M0_TPINSC != 2 
			cCNPJ := Transform(SM0->M0_CGC,"@R 99.999.99999/99")
		Else
			cCNPJ := Transform(SM0->M0_CGC,"@R 99.999.999/9999-99")
		Endif
	Endif
Endif

If lSigaMdtps
	cNomEmp := Substr(SA1->A1_NOME,1,40)
Else
	cNomEmp := Substr(SM0->M0_NOMECOM,1,40)
Endif

If lSigaMdtps
	If !Empty(SA1->A1_ATIVIDA)
		nSizeCNAE := Len(alltrim(SA1->A1_ATIVIDA))
		If nSizeCNAE > 5
			cCNAE := Transform(SA1->A1_ATIVIDA,"@R 99.99-9/99")
		Else
			cCNAE := Transform(SA1->A1_ATIVIDA,"@R 99.99-9")
		Endif
	Endif
Else
	If !Empty(SM0->M0_CNAE)
		nSizeCNAE := Len(alltrim(SM0->M0_CNAE))
		If nSizeCNAE > 5
			cCNAE := Transform(SM0->M0_CNAE,"@R 99.99-9/99")
		Else
			cCNAE := Transform(SM0->M0_CNAE,"@R 99.99-9")
		EndIf
	Endif
Endif
               
                                                   
//Dados Empresa
OLE_SetDocumentVar(oWord,"Emp_Nome",cNomEmp)
OLE_SetDocumentVar(oWord,"Emp_cnpj",cCNPJ)
OLE_SetDocumentVar(oWord,"Emp_cnae",cCNAE)

Dbselectarea("SRA")
Dbsetorder(1)

If lSigaMdtPs
	Dbseek(xFilial("SRA")+Mv_par03)
Else
	Dbseek(xFilial("SRA")+Mv_par01)
Endif

cBRPDH := "NA"
If SRA->RA_BRPDH == "1"
	cBRPDH := "BR"
Elseif SRA->RA_BRPDH == "2"
	cBRPDH := "PDH"
Endif

//Dados Funcionario
OLE_SetDocumentVar(oWord,"Fun_Nome",SRA->RA_NOME)
OLE_SetDocumentVar(oWord,"Fun_mat",SRA->RA_MAT)
OLE_SetDocumentVar(oWord,"Fun_pis",Transform(SRA->RA_PIS,"@R 999.99999.99-9"))
OLE_SetDocumentVar(oWord,"Fun_ctps",SRA->RA_NUMCP+" / "+SRA->RA_SERCP+" - "+SRA->RA_UFCP)
OLE_SetDocumentVar(oWord,"Fun_brpdh",cBRPDH) 
OLE_SetDocumentVar(oWord,"Fun_Admissao",SRA->RA_ADMISSA)
OLE_SetDocumentVar(oWord,"Fun_Sexo",SRA->RA_SEXO)
OLE_SetDocumentVar(oWord,"Fun_Nasc",SRA->RA_NASC)
Dbselectarea("SR6")
Dbsetorder(1)
Dbseek(xFilial("SR6")+SRA->RA_TNOTRAB)

If !EMPTY(Substr(SR6->R6_REVEZAM,1,20))
	cRegime :=	Substr(SR6->R6_REVEZAM,1,20)
Else
	cRegime := "NA"
Endif
OLE_SetDocumentVar(oWord,"Fun_Reg",cRegime)

If lSigaMdtPs
	If mv_par06 == 1
		lComprovante := .T.
	Endif
Else
	If mv_par04 == 1
		lComprovante := .T.
	Endif
Endif

If lComprovante
	OLE_SetDocumentVar(oWord,"dir",cPathEst)
	OLE_SetDocumentVar(oWord,"doc",cArqComp)
	OLE_ExecuteMacro(oWord,"NewPage")
	OLE_ExecuteMacro(oWord,"CopyPaste")
	OLE_SetDocumentVar(oWord,"matricula",SRA->RA_MAT)
	
	dbSelectArea("CTT")
	dbSetOrder(1)
	dbSeek(xFilial("CTT")+SRA->RA_CC)
	OLE_SetDocumentVar(oWord,"cc",CTT->CTT_DESC01)
	
	dbSelectArea("SRJ")
	dbSetOrder(1)
	dbSeek(xFilial("SRJ")+SRA->RA_CODFUNC)
	OLE_SetDocumentVar(oWord,"func",SRJ->RJ_DESC)
	
	dbSelectArea("TMZ")
	dbSetOrder(1)
	If lSigaMdtPs
		dbSeek(xFilial("TMZ")+mv_par07)
	Else
		dbSeek(xFilial("TMZ")+mv_par05)
	Endif
	cMemo := TMZ->TMZ_DESCRI
	
	cMemo := StrTran(cMemo,  Chr(13)+Chr(10) , "#*" )
	cMemo := StrTran(cMemo,  Chr(13) , "#*" )
	cMemo := Alltrim(cMemo)  
	
	If SubStr(cMemo,Len(cMemo)-1,2) == "#*"
	   cMemo := SubStr(cMemo,1,Len(cMemo)-2)
	Endif
	//cMemo := StrTran(cMemo,  Chr(9) , " " )
	
	OLE_SetDocumentVar(oWord,"termo",cMemo)
	OLE_ExecuteMacro(oWord,"ImpTermo")
	
	OLE_SetDocumentVar(oWord,"cidade",SA1->A1_MUN)
	OLE_SetDocumentVar(oWord,"dia",Day(dDataBase))
	OLE_SetDocumentVar(oWord,"mes",MesExtenso(dDataBase))
	OLE_SetDocumentVar(oWord,"ano",Year(dDataBase))
Endif 

OLE_ExecuteMacro(oWord,"Atualiza") //Executa a macro que atualiza os campos do documento
OLE_ExecuteMacro(oWord,"Begin_Text") //Posiciona o cursor no inicio do documento

cRootPath := GetPvProfString( GetEnvServer(), "RootPath", "ERROR", GetADV97() )
cRootPath := IF( RIGHT(cRootPath,1) == cBarraSrv,SubStr(cRootPath,1,Len(cRootPath)-1), cRootPath)

IF lImpress //Impressao via Impressora
	OLE_SetProperty( oWord, '208', .F. ) ; OLE_PrintFile( oWord, "ALL",,, 1 )
Else //Impressao na Tela(Arquivo)
	OLE_SetProperty(oWord,oleWdVisible,.t.)
	OLE_ExecuteMacro(oWord,"Maximiza_Tela")
	If !lMdtUnix
		If DIRR701(cPathEst)
			OLE_SaveAsFile(oWord,cPathEst+cArqSaida,,,.f.,oleWdFormatDocument)
		Endif
	Endif
	MsgInfo(STR0011) //"Alterne para o programa do Ms-Word para visualizar o documento ou clique no botao para fechar."
EndIF
OLE_CloseFile(oWord) //Fecha o documento
OLE_CloseLink(oWord) //Fecha o documento


If !lImp
	MsgStop(STR0015, STR0012)//"Não existem dados para imprimr."##"Atenção"
Endif
Return .t.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DIRR701  ³ Autor ³     Jackson Machado   ³ Data ³15/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se o diretorio existe.                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                      
Function DIRR701(cCaminho)

Local lDir := .F.
Local cBARRAS   := If(isSRVunix(),"/","\")
Local cBARRAD := If(isSRVunix(),"//","\\")

If !empty(cCaminho) .and. !(cBARRAD$cCaminho)
	cCaminho := alltrim(cCaminho)
	if Right(cCaminho,1) == cBARRAS
		cCaminho := SubStr(cCaminho,1,len(cCaminho)-1)
	Endif
	lDir :=(Ascan( Directory(cCaminho,"D"),{|_Vet | "D" $ _Vet[5] } ) > 0)
EndIf
Return lDir

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDT701CLI³ Autor ³    Jackson Machado    ³ Data ³15/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza a variavel cCliMdtps                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT701CLI(nPar)
Local nTa1 := If((TAMSX3("A1_COD")[1]) < 1,6,(TAMSX3("A1_COD")[1]))
Local nTa1L := If((TAMSX3("A1_LOJA")[1]) < 1,2,(TAMSX3("A1_LOJA")[1]))
Default nPar := 1

If ValCli(nPar,mv_par01,'mv_par02',mv_par01,'mv_par02',nTa1,nTa1L)
	cCliMdtps := mv_par01+mv_par02
Else
	Return .F.
Endif

Return .T.