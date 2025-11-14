#INCLUDE "PROTHEUS.CH"

#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"   
#DEFINE X3_OBRIG "Á€" 
#DEFINE X3_RESER "þÀ"  
#DEFINE X3_RESER_NUMERICO "øÇ"    
#DEFINE X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		//Nao permite alteracao do campo

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdMex    ³ Autor ³Mary C. Hergert        ³ Data ³ 15/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Compatibilizador do Dicionario de Dados para a localizacao  ³±±
±±³          ³Mexico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Mexico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UpdMex()         

cArqEmp 	:= "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil

PRIVATE aArqUpd	 		:= {}
PRIVATE aREOPEN	 		:= {}

PRIVATE cMessage

PRIVATE oMainWnd 

PRIVATE lMsFinalAuto 	:= .F.
PRIVATE lOpen			:= .F.

Set Dele On

lHistorico 	:= MsgYesNo(OemToAnsi("¿Desea actualizar el diccionario? ¡Esta rutina debe utilizarse en modo exclusivo! !Haga un backup de los diccionarios y de la base de datos antes de la actualizacion, debido a eventuales fallas de actualizacion que puedan ocurrir!"), OemToAnsi("¡Atencion !"))
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi("Actualizacion del diccionario")

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| MexProc(@lEnd,@lOpen)},OemToAnsi("Procesando"),OemToAnsi("Espere, procesando preparacion de los archivos"),.F.) ,If(lOpen,Final(OemToAnsi("¡Actualizacion realizada!")),oMainWnd:End())),oMainWnd:End())

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MexProc   ³ Autor ³Mary C. Hergert        ³ Data ³ 15/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao dos arquivos            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MexProc(lEnd,lOpen)

Local aRecnoSM0 := {}     

Local cTexto    := ""
Local cFile     := ""
Local cMask     := OemToAnsi("Archivos Texto (*.TXT) |*.txt|")
Local cCodigo   := "DM"

Local nRecno    := 0
Local nI        := 0
Local nX		:= 0

ProcRegua(1)
IncProc(OemToAnsi("Verificando integridad de los diccionarios"))

If MyOpenSm0Ex()

	dbSelectArea("SM0")
	dbGotop()
	While !Eof()
		Aadd(aRecnoSM0,SM0->(RECNO()))
		dbSkip()
	EndDo
		
	For nI := 1 To Len(aRecnoSM0)
		SM0->(dbGoto(aRecnoSM0[nI]))
		RpcSetType(2) 
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit 
		EndIf 
	Next nI
	         
	If lOpen
	
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += OemToAnsi("Empresa: ")+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)

			ProcRegua(1)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Actualizando el diccionario de archivos")
			cTexto += MexAtuSX2()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza indices                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Actualizando el diccionario de indices")
			cTexto += MexAtuSIX()			

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi("Actualizando el diccionario de datos"))
			cTexto += MexAtuSX3()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza tabelas genericas. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi("Analizando las Tablas Genericas"))
			cTexto += MexAtuSX5()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza parametros         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi("Actualizando el diccionario de parametros"))
			cTexto += MexAtuSX6()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza as consultas padroes ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Actualizando las consultas estandar")
			cTexto += MexAtuSXB()	

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualizando o banco de dados³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(OemToAnsi("Actualizando las estructuras, espere")+"["+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(OemToAnsi("¡Atencion !"),OemToAnsi("Ocurrio un error desconocido durante la actualizacion de la tabla: ")+aArqUpd[nx]+OemToAnsi(". Verifique la integridad del diccionario y de la tabla."),{OemToAnsi("Continuar")},2)
					cTexto += OemToAnsi("Ocurrio un error desconocido durante la actualizacion de la tabla: ")+aArqUpd[nx]+CHR(13)+CHR(10)
				EndIf
			Next nX		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			
			cTexto := OemToAnsi("Log de la actualizacion")+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
			DEFINE MSDIALOG oDlg TITLE OemToAnsi("Actualizacion concluida") From 3,0 to 340,417 PIXEL
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
	EndIf
		
EndIf 	
	
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MexAtuSX3 ³ Autor ³ Mary C. Hergert       ³ Data ³15/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao do SX3                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MexAtuSX3()

//Local aHelpPor	:= {}
//Local aHelpSpa	:= {}
//Local aHelpEng	:= {}
Local aSX3		:= {}
Local aEstrut	:= {}
Local aAlterTb	:=	{}

Local cTexto 	:= ""
Local cAlias 	:= ""
Local cOrdem	:= ""
Local cTitulo	:= ""         
Local cDescri	:= ""
Local cCombo	:= ""

Local i      	:= 0
Local j      	:= 0

Local lSX3	 	:= .F.

aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"}

dbSelectArea("SX3")
dbSetOrder(2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³CCI - Grupos IETU³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTitulo	:= "Sucursal"
cDescri	:= "Sucursal"
cCombo	:= ""
Aadd(aSX3,{"CCI",;				//Arquivo
	cOrdem,;					//Ordem
	"CCI_FILIAL",;				//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER
	
	
If dbSeek("F2_HORA")
		RecLock("SX3")
		SX3->X3_TAMANHO := 8	
		SX3->X3_PICTURE	:= "99:99:99"
		MsUnLock()  
EndIf
	
cTitulo	:= "Codigo grupo"
cDescri	:= "Codigo de grupo IETU"
Aadd(aSX3,{"CCI",;				//Arquivo
	cOrdem,;					//Ordem
	"CCI_CODGRP",;				//Campo
	"C",;						//Tipo
	4,;							//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER

cTitulo	:= "Desc. grupo"
cDescri	:= "Descripción grupo IETU"
Aadd(aSX3,{"CCI",;				//Arquivo
	cOrdem,;					//Ordem
	"CCI_DESC",;				//Campo
	"C",;						//Tipo
	20,;						//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER

cTitulo	:= "Tipo grupo"
cDescri	:= "Tipo de grupo IETU"
cCombo	:= "I=Ingreso;E=Egreso;C=Comercialización"
Aadd(aSX3,{"CCI",;				//Arquivo
	cOrdem,;					//Ordem
	"CCI_TIPO",;				//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³CDJ - Saldo Acumulado por Grupo IETU³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTitulo	:= "Sucursal"
cDescri	:= "Sucursal"
cCombo	:= ""
Aadd(aSX3,{"CDJ",;				//Arquivo
	cOrdem,;					//Ordem
	"CDJ_FILIAL",;				//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

cTitulo	:= "Fecha Cierre"
cDescri	:= "Mes y año del cierre"
cCombo	:= ""
Aadd(aSX3,{"CDJ",;				//Arquivo
	cOrdem,;					//Ordem
	"CDJ_FECHA",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@999999",;					//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER

cTitulo	:= "Gpo IETU"
cDescri	:= "Grupo IETU"
cCombo	:= ""
Aadd(aSX3,{"CDJ",;				//Arquivo
	cOrdem,;					//Ordem
	"CDJ_GPIETU",;				//Campo
	"C",;						//Tipo
	4,;							//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER

cTitulo	:= "Cierre anter"
cDescri	:= "Fecha de cierre anterior"
cCombo	:= ""
Aadd(aSX3,{"CDJ",;				//Arquivo
	cOrdem,;					//Ordem
	"CDJ_CIEANT",;				//Campo
	"D",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER


If dbSeek("CDJ_TOTEGR") .And. SX3->X3_TIPO == 'C'
		RecLock("SX3")
		SX3->X3_TIPO := "N"	
		MsUnLock()   
		aAdd(aAlterTb,"CDJ")
Else
	cTitulo	:= "Total egreso"
	cDescri	:= "Total de egresos"
	cCombo	:= ""
	Aadd(aSX3,{"CDJ",;				//Arquivo
		cOrdem,;					//Ordem
		"CDJ_TOTEGR",;				//Campo
		"N",;						//Tipo
		14,;						//Tamanho
		2,;							//Decimal
		cTitulo,;					//Titulo
		cTitulo,;					//Titulo SPA
		cTitulo,;					//Titulo ENG
		cDescri,;					//Descricao
		cDescri,;					//Descricao SPA
		cDescri,;					//Descricao ENG
		"@E 999,999,999.99",;		//Picture
		"",;						//VALID
		X3_USADO_EMUSO,;			//USADO
		"",;						//RELACAO
		"",;						//F3
		1,;							//NIVEL
		X3_RESER,;					//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"U",;						//PROPRI
		"S",;						//BROWSE
		"R",;						//VISUAL
		"A",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		cCombo,;					//CBOX
		cCombo,;					//CBOX SPA
		cCombo,;					//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"1"})						//FOLDER
EndIf

cTitulo	:= "Total ingres"
cDescri	:= "Total de ingreso"
cCombo	:= ""
Aadd(aSX3,{"CDJ",;				//Arquivo
	cOrdem,;					//Ordem
	"CDJ_TOTING",;				//Campo
	"N",;						//Tipo
	14,;						//Tamanho
	2,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@E 999,999,999.99",;		//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³CDK - Los movimientos por titulo Cobrado o Pagado para efectos de IETU³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTitulo	:= "Sucursal"
cDescri	:= "Sucursal"
cCombo	:= ""
Aadd(aSX3,{"CDK",;				//Arquivo
	cOrdem,;					//Ordem
	"CDK_FILIAL",;				//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

cTitulo	:= "Año y mes"
cDescri	:= "Año y mes para base IETU"
cCombo	:= ""
Aadd(aSX3,{"CDK",;				//Arquivo
	cOrdem,;					//Ordem
	"CDK_FECHA",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@999999",;					//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER

cTitulo	:= "Gpo IETU"
cDescri	:= "Grupo IETU"
cCombo	:= ""
Aadd(aSX3,{"CDK",;				//Arquivo
	cOrdem,;					//Ordem
	"CDK_GPIETU",;				//Campo
	"C",;						//Tipo
	4,;							//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER

cTitulo	:= "Fech. RecCob"
cDescri	:= "Fecha del pago o recibo"
cCombo	:= ""
Aadd(aSX3,{"CDK",;				//Arquivo
	cOrdem,;					//Ordem
	"CDK_DTCOPG",;				//Campo
	"D",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER

cTitulo	:= "Recibo/cobro"
cDescri	:= "Numero de recibo/cobro"
cCombo	:= ""
Aadd(aSX3,{"CDK",;				//Arquivo
	cOrdem,;					//Ordem
	"CDK_RECPAG",;				//Campo
	"C",;						//Tipo
	6,;						//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER

cTitulo	:= "Serie rec/pg"
cDescri	:= "Serie de recibo o pago"
cCombo	:= ""
Aadd(aSX3,{"CDK",;				//Arquivo
	cOrdem,;					//Ordem
	"CDK_SERECP",;				//Campo
	"C",;						//Tipo
	3,;		  					//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER

cTitulo	:= "Documento"
cDescri	:= "Documento"
cCombo	:= ""
Aadd(aSX3,{"CDK",;				//Arquivo
	cOrdem,;					//Ordem
	"CDK_DOC",;					//Campo
	"C",;						//Tipo
	TamSX3("F2_DOC")[1],; 		//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER

cTitulo	:= "Serie"
cDescri	:= "Serie del documento"
cCombo	:= ""
Aadd(aSX3,{"CDK",;				//Arquivo
	cOrdem,;					//Ordem
	"CDK_SERIE",;				//Campo
	"C",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER

cTitulo	:= "Cliente/prov"
cDescri	:= "Cliente o proveedor"
cCombo	:= ""
Aadd(aSX3,{"CDK",;				//Arquivo
	cOrdem,;					//Ordem
	"CDK_CLIFOR",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER

cTitulo	:= "Tienda"
cDescri	:= "Tienda del cliente/proved"
cCombo	:= ""
Aadd(aSX3,{"CDK",;				//Arquivo
	cOrdem,;					//Ordem
	"CDK_LOJA",;				//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER

cTitulo	:= "Base de doc."
cDescri	:= "Base del documento"
cCombo	:= ""
Aadd(aSX3,{"CDK",;				//Arquivo
	cOrdem,;					//Ordem
	"CDK_BASE",;				//Campo
	"N",;						//Tipo
	14,;						//Tamanho
	2,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@E 999,999,999.99",;		//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER
	
cTitulo	:= "Rc/Op"
cDescri	:= "Recibo cobro/orden pago"
cCombo	:= ""
Aadd(aSX3,{"CDK",;				//Arquivo
	cOrdem,;					//Ordem
	"CDK_RP",;					//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER
	
cTitulo	:= "Tipo"
cDescri	:= "Tipo do documento"
cCombo	:= ""
Aadd(aSX3,{"CDK",;				//Arquivo
	cOrdem,;					//Ordem
	"CDK_TIPO",;				//Campo
	"C",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER
	
	
cTitulo	:= "Documento"
cDescri	:= "Documento baja"
cCombo	:= ""
Aadd(aSX3,{"CDK",;				//Arquivo
	cOrdem,;					//Ordem
	"CDK_DOCBX",;				//Campo
	"C",;						//Tipo
	20,;						//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER
	
	
cTitulo	:= "Grupo IETU"
cDescri	:= "Codigo de grupo IETU"
cCombo	:= ""
Aadd(aSX3,{"SB1",;				//Arquivo
	cOrdem,;					//Ordem
	"B1_GPIETU",;				//Campo
	"C",;						//Tipo
	4,;							//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"CCI",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER
	
// Tabela SF4 - F4_CLAVPG - Utilizado no arquivo magnetico DIR
cTitulo	:= "Clave Pago"
cDescri	:= "Clave del Pago"
cCombo	:= ""
Aadd(aSX3,{"SF4",;				//Arquivo
	cOrdem,;					//Ordem
	"F4_CLAVPG",;				//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	cTitulo,;					//Titulo
	cTitulo,;					//Titulo SPA
	cTitulo,;					//Titulo ENG
	cDescri,;					//Descricao
	cDescri,;					//Descricao SPA
	cDescri,;					//Descricao ENG
	"@!",;						//Picture
	'Vazio() .or. ExistCpo("SX5","ZH"+M->F4_CLAVPG)',;	//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"CCK",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	cCombo,;					//CBOX
	cCombo,;					//CBOX SPA
	cCombo,;					//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER	

/*	
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Campos para DICP                    ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
//SA1 - CLientes
//nome paterno
Aadd(aSX3,{"SA1",;				//Arquivo
	cOrdem,;					//Ordem
	"A1_NOMEPAT",;				//Campo
	"C",;						//Tipo
	20,;						//Tamanho
	0,;							//Decimal
	"Nome paterno",;			//Titulo
	"Apellido paterno",;		//Titulo SPA
	"Apellido paterno",;		//Titulo ENG
	"Nome paterno",;			//Descricao
	"Apellido paterno",;		//Descricao SPA
	"Apellido paterno",;		//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER	
	
//nome materno
Aadd(aSX3,{"SA1",;				//Arquivo
	cOrdem,;					//Ordem
	"A1_NOMEMAT",;				//Campo
	"C",;						//Tipo
	20,;						//Tamanho
	0,;							//Decimal
	"Nome materno",;			//Titulo
	"Apellido materno",;		//Titulo SPA
	"Apellido materno",;		//Titulo ENG
	"Nome materno",;			//Descricao
	"Apellido materno",;		//Descricao SPA
	"Apellido materno",;		//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER		

//nome pessoa fisica
Aadd(aSX3,{"SA1",;				//Arquivo
	cOrdem,;					//Ordem
	"A1_NOMEPES",;				//Campo
	"C",;						//Tipo
	20,;						//Tamanho
	0,;							//Decimal
	"Nome pessoa fis.",;		//Titulo
	"Nombre Pers.Fis.",;		//Titulo SPA
	"Nombre Pers.Fis.",;		//Titulo ENG
	"Nome pessoa fis.",;		//Descricao
	"Nombre Pers.Fis.",;		//Descricao SPA
	"Nombre Pers.Fis.",;		//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER	

//numero externo
Aadd(aSX3,{"SA1",;				//Arquivo
	cOrdem,;					//Ordem
	"A1_NR_END",;				//Campo
	"C",;						//Tipo
	15,;						//Tamanho
	0,;							//Decimal
	"Numero externo",;			//Titulo
	"Numero externo",;			//Titulo SPA
	"Numero externo",;			//Titulo ENG
	"Numero externo",;			//Descricao
	"Numero externo",;			//Descricao SPA
	"Numero externo",;			//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER	

//numero interno
Aadd(aSX3,{"SA1",;				//Arquivo
	cOrdem,;					//Ordem
	"A1_NROINT",;				//Campo
	"C",;						//Tipo
	15,;						//Tamanho
	0,;							//Decimal
	"Numero interno",;			//Titulo
	"Numero interno",;			//Titulo SPA
	"Numero interno",;			//Titulo ENG
	"Numero interno",;			//Descricao
	"Numero interno",;			//Descricao SPA
	"Numero interno",;			//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER	

//SA2 - Fornecedores
//nome paterno
Aadd(aSX3,{"SA2",;				//Arquivo
	cOrdem,;					//Ordem
	"A2_NOMEPAT",;				//Campo
	"C",;						//Tipo
	20,;						//Tamanho
	0,;							//Decimal
	"Nome paterno",;			//Titulo
	"Apellido paterno",;		//Titulo SPA
	"Apellido paterno",;		//Titulo ENG
	"Nome paterno",;			//Descricao
	"Apellido paterno",;		//Descricao SPA
	"Apellido paterno",;		//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER	
	
//nome materno
Aadd(aSX3,{"SA2",;				//Arquivo
	cOrdem,;					//Ordem
	"A2_NOMEMAT",;				//Campo
	"C",;						//Tipo
	20,;						//Tamanho
	0,;							//Decimal
	"Nome materno",;			//Titulo
	"Apellido materno",;		//Titulo SPA
	"Apellido materno",;		//Titulo ENG
	"Nome materno",;			//Descricao
	"Apellido materno",;		//Descricao SPA
	"Apellido materno",;		//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER		

//nome pessoa fisica
Aadd(aSX3,{"SA2",;				//Arquivo
	cOrdem,;					//Ordem
	"A2_NOMEPES",;				//Campo
	"C",;						//Tipo
	20,;						//Tamanho
	0,;							//Decimal
	"Nome pessoa fis.",;		//Titulo
	"Nombre Pers.Fis.",;		//Titulo SPA
	"Nombre Pers.Fis.",;		//Titulo ENG
	"Nome pessoa fis.",;		//Descricao
	"Nombre Pers.Fis.",;		//Descricao SPA
	"Nombre Pers.Fis.",;		//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER	

//numero interno
Aadd(aSX3,{"SA2",;				//Arquivo
	cOrdem,;					//Ordem
	"A2_NROINT",;				//Campo
	"C",;						//Tipo
	15,;						//Tamanho
	0,;							//Decimal
	"Numero interno",;			//Titulo
	"Numero interno",;			//Titulo SPA
	"Numero interno",;			//Titulo ENG
	"Numero interno",;			//Descricao
	"Numero interno",;			//Descricao SPA
	"Numero interno",;			//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_RESER,;					//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"N",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"1"})						//FOLDER	

ProcRegua(Len(aSX3))
	
dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			cOrdem		:= ProxOrdem(aSX3[i,1])
			aSX3[i,2] 	:= cOrdem
			lSX3		:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			RecLock("SX3",.T.)                    
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(OemToAnsi("Actualizando el diccionario de datos"))
		EndIf
	EndIf
Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ALTERACAO DA ORDEM NO CADASTRO  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ FP_LOTE                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If dbSeek("FP_LOTE")
	RecLock("SX3")
	SX3->X3_ORDEM 	:= "02"
	MsUnLock()
Endif
 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica entre os campos que nao sao novos, quais tiveram alteracao de tamanho         ³
//³O parametro passado em aAlterTb é o nome da tabela que contem o campo que foi alterado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i:= 1 to len(aAlterTb)
	If !(aAlterTb[i]$cAlias)
		lSX3 := .T.
		cAlias += aAlterTb[i]+"/"
		aAdd(aArqUpd,aAlterTb[i])
	EndIf
Next i

If lSX3
	cTexto := OemToAnsi("Se modificaron las estructuras de las siguientes tablas: ")+cAlias+CHR(13)+CHR(10)
EndIf

Return(cTexto)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MexAtuSX5 ³ Autor ³ Mary C. Hergert       ³ Data ³15/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao Mexico                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MexAtuSX5()

Local aSX5   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
Local lSX5	 	:= .F.
Local cTexto 	:= ""
Local cAlias 	:= ""
Local cFilX5	:= xFilial("SX5")

aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}

AADD(aSx5,{cFilX5,'ZH','A1','SERVICIOS PROFESIONALES','SERVICIOS PROFESIONALES','SERVICIOS PROFESIONALES'})
AADD(aSx5,{cFilX5,'ZH','A2','REGALIAS POR DERECHOS DE AUTOR','REGALIAS POR DERECHOS DE AUTOR','REGALIAS POR DERECHOS DE AUTOR'})
AADD(aSx5,{cFilX5,'ZH','A3','AUTOTRANSPORTE TERRESTRE DE CARGA','AUTOTRANSPORTE TERRESTRE DE CARGA','AUTOTRANSPORTE TERRESTRE DE CARGA'})
AADD(aSx5,{cFilX5,'ZH','A4','SERVICIOS PRESTADOS POR COMISIONISTAS','SERVICIOS PRESTADOS POR COMISIONISTAS','SERVICIOS PRESTADOS POR COMISIONISTAS'})
AADD(aSx5,{cFilX5,'ZH','B1','ARRENDAMIENTO','ARRENDAMIENTO','ARRENDAMIENTO'})
AADD(aSx5,{cFilX5,'ZH','B2','ARRENDAMIENTO EN FIDEICOMISO','ARRENDAMIENTO EN FIDEICOMISO','ARRENDAMIENTO EN FIDEICOMISO'})
AADD(aSx5,{cFilX5,'ZH','B1','ARRENDAMIENTO','ARRENDAMIENTO','ARRENDAMIENTO'})
AADD(aSx5,{cFilX5,'ZH','C1','ENAJENACION DE ACCIONES','ENAJENACION DE ACCIONES','ENAJENACION DE ACCIONES'})
AADD(aSx5,{cFilX5,'ZH','C2','ENAJENACION DE BIENES OBJETO DE LA LIEPS','ENAJENACION DE BIENES OBJETO DE LA LIEPS','ENAJENACION DE BIENES OBJETO DE LA LIEPS'})
AADD(aSx5,{cFilX5,'ZH','C3','ENAJENACION DE OTROS BIENES, NO CONSIGNADA EN ESCRITURA PUBLICA','ENAJENACION DE OTROS BIENES, NO CONSIGNADA EN ESCRITURA PUBLICA','ENAJENACION DE OTROS BIENES, NO CONSIGNADA EN ESCRITURA PUBLICA'})
AADD(aSx5,{cFilX5,'ZH','D1','ADQUISICION DE DESPERDICIOS INDUSTRIALES','ADQUISICION DE DESPERDICIOS INDUSTRIALES','ADQUISICION DE DESPERDICIOS INDUSTRIALES'})
AADD(aSx5,{cFilX5,'ZH','D2','ADQUISICION DE OTROS BIENES, NO CONSIGNADA EN ESCRITURA PUBLICA','ADQUISICION DE OTROS BIENES, NO CONSIGNADA EN ESCRITURA PUBLICA','ADQUISICION DE OTROS BIENES, NO CONSIGNADA EN ESCRITURA PUBLICA'})
AADD(aSx5,{cFilX5,'ZH','E1','INTERESES','INTERESES','INTERESES'})
AADD(aSx5,{cFilX5,'ZH','E2','OPERACIONES FINANCIERAS DERIVADAS','OPERACIONES FINANCIERAS DERIVADAS','OPERACIONES FINANCIERAS DERIVADAS'})
AADD(aSx5,{cFilX5,'ZH','F1','PREMIOS','PREMIOS','PREMIOS'})
AADD(aSx5,{cFilX5,'ZH','G1','OTROS','OTROS','OTROS'})

//DICP - Tabela com os codigos dos estados para geracao do arquivo magnetico - Mexico
Aadd(aSX5,{cFilX5,"00","ES","Codigo dos estados","Clave de los estados","Clave de los estados"})
Aadd(aSX5,{cFilX5,"ES","AGS   ","01","01","01"})
Aadd(aSX5,{cFilX5,"ES","BC    ","02","02","02"})
Aadd(aSX5,{cFilX5,"ES","BCS   ","03","03","03"})
Aadd(aSX5,{cFilX5,"ES","CAMP  ","04","04","04"})
Aadd(aSX5,{cFilX5,"ES","COAH  ","05","05","05"})
Aadd(aSX5,{cFilX5,"ES","COL   ","06","06","06"})
Aadd(aSX5,{cFilX5,"ES","CHIS  ","07","07","07"})
Aadd(aSX5,{cFilX5,"ES","CHIH  ","08","08","08"})
Aadd(aSX5,{cFilX5,"ES","DF    ","09","09","09"})
Aadd(aSX5,{cFilX5,"ES","DUR   ","10","10","10"})
Aadd(aSX5,{cFilX5,"ES","GTO   ","11","11","11"})
Aadd(aSX5,{cFilX5,"ES","GRO   ","12","12","12"})
Aadd(aSX5,{cFilX5,"ES","HGO   ","13","13","13"})
Aadd(aSX5,{cFilX5,"ES","JAL   ","14","14","14"})
Aadd(aSX5,{cFilX5,"ES","MEX   ","15","15","15"})
Aadd(aSX5,{cFilX5,"ES","MICH  ","16","16","16"})
Aadd(aSX5,{cFilX5,"ES","MOR   ","17","17","17"})
Aadd(aSX5,{cFilX5,"ES","NAY   ","18","18","18"})
Aadd(aSX5,{cFilX5,"ES","NL    ","19","19","19"})
Aadd(aSX5,{cFilX5,"ES","OAX   ","20","20","20"})
Aadd(aSX5,{cFilX5,"ES","PUE   ","21","21","21"})
Aadd(aSX5,{cFilX5,"ES","QRO   ","22","22","22"})
Aadd(aSX5,{cFilX5,"ES","QR    ","23","23","23"})
Aadd(aSX5,{cFilX5,"ES","SLP   ","24","24","24"})
Aadd(aSX5,{cFilX5,"ES","SIN   ","25","25","25"})
Aadd(aSX5,{cFilX5,"ES","SON   ","26","26","26"})
Aadd(aSX5,{cFilX5,"ES","TAB   ","27","27","27"})
Aadd(aSX5,{cFilX5,"ES","TAMP  ","28","28","28"})
Aadd(aSX5,{cFilX5,"ES","TLAX  ","29","29","29"})
Aadd(aSX5,{cFilX5,"ES","VER   ","30","30","30"})
Aadd(aSX5,{cFilX5,"ES","YUC   ","31","31","31"})
Aadd(aSX5,{cFilX5,"ES","ZAC   ","32","32","32"})
Aadd(aSX5,{cFilX5,"ES","EX    ","33","33","33"})

ProcRegua(Len(aSX5))

dbSelectArea("SX5")
dbSetOrder(1)
For i:= 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
		If !dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3])
			lSX5	:= .T.
			If !(aSX5[i,1]$cAlias)
				cAlias += aSX5[i,1]+"/"
				aAdd(aArqUpd,aSX5[i,1])
			EndIf

			RecLock("SX5",.T.)

			For j:=1 To Len(aSX5[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
		IncProc(OemToAnsi("Actualizando las Tablas Genericas"))
		EndIf
	EndIf
Next i

If lSX5
	cTexto := OemToAnsi("Se incluyeron las siguientes tablas genericas: ")+cAlias+CHR(13)+CHR(10)
EndIf

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MexAtuSX6 ³ Autor ³Mary C. Hergert        ³ Data ³22/10/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao UpdMex                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MexAtuSX6()

Local aSX6   	:= {}
Local aEstrut	:= {}

Local i      	:= 0
Local j      	:= 0
Local lSX6	 	:= .F.
Local cAlias 	:= ''
Local cTexto	:= ""

aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
	"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

AADD(aSx6,{"  ","MV_IEPS","C",;
				"Tipo de TES para el IEPS",;
				"Tipo de TES para el IEPS",;
				"Tipo de TES para el IEPS",;
                "",;
                "",;
                "",;
                "",;
                "",;
                "",;
                "IEI",;
                "IEI",;
                "IEI",;
                "S","S"})

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc("Actualizando el diccionario de las tablas genericas")
		EndIf
	EndIf
Next i                                 

If lSX6
	cTexto := 'Incluidos nuevos parametros. Verifique sus configuraciones y funcionalidades: '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MexAtuSX2 ³ Autor ³Mary C. Hergert        ³ Data ³15/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MexAtuSX2()

Local aSX2   := {}
Local aEstrut:= {}

Local cAlias := ''
Local cPath
Local cNome
Local cTexto := ''

Local i      := 0
Local j      := 0

Local lSX2	 := .F.


aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CCI - Grupos IETU³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX2,{"CCI","","","Grupos IETU","Grupos IETU","Grupos IETU",0,"C","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CDJ - Cierres IETU³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX2,{"CDJ","","","Cierres IETU","Cierres IETU","Cierres IETU",0,"E","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CDK - Detalle para IETU mensual³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX2,{"CDK","","","Detalle para IETU mensual","Detalle para IETU mensual","Detalle para IETU mensual",0,"E","",""})

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("AF8")
cPath := SX2->X2_PATH
cNome := cEmpAnt+"0"

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !dbSeek(aSX2[i,1])
			lSX2	:= .T.
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
			EndIf
			RecLock("SX2",.T.)
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->X2_PATH := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Dicionario de Arquivos...")
		EndIf
	EndIf
Next i

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MexAtuSIX ³ Autor ³Mary C. Hergert        ³ Data ³15/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MexAtuSIX()

Local aSix      := {}
Local aEstrut   := {}
Local aOld      := {}

Local cAlias    := ''
Local cTexto    := ''
Local cDelInd   := ''

Local lDelInd   := .F.
Local lSix      := .F.

Local nOld      := 0
Local i         := 0
Local j         := 0

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

Aadd(aSIX,{"CCI",;
	"1",;
	"CCI_FILIAL+CCI_CODGRP",;
	"Codigo grupo",;
	"Codigo grupo",;
	"Codigo grupo",;
	"S",;
	"",;
	"",;
	"S"})
	
Aadd(aSIX,{"CDJ",;
	"1",;
	"CDJ_FILIAL+CDJ_FECHA+CDJ_GPIETU",;
	"Fecha cierre+Gpo IETU",;
	"Fecha cierre+Gpo IETU",;
	"Fecha cierre+Gpo IETU",;
	"S",;
	"",;
	"",;
	"S"})

Aadd(aSIX,{"CDJ",;
	"2",;
	"CDJ_FILIAL+CDJ_GPIETU+CDJ_FECHA",;
	"Gpo IETU+Fecha cierre",;
	"Gpo IETU+Fecha cierre",;
	"Gpo IETU+Fecha cierre",;
	"S",;
	"",;
	"",;
	"S"})
                          
Aadd(aSIX,{"CDK",;
	"1",;
	"CDK_FILIAL+CDK_FECHA+CDK_GPIETU+CDK_RECPAG+CDK_SERECP+CDK_DOC+CDK_SERIE",;
	"Ano y mes+Grupo IETU+Recibo/Cobro+Serie reg/pg+Documento+Serie",;
	"Ano y mes+Grupo IETU+Recibo/Cobro+Serie reg/pg+Documento+Serie",;
	"Ano y mes+Grupo IETU+Recibo/Cobro+Serie reg/pg+Documento+Serie",;
	"S",;
	"",;
	"",;
	"S"})

Aadd(aSIX,{"CDK",;
	"2",;
	"CDK_FILIAL+CDK_RP+CDK_FECHA+CDK_GPIETU+DTOS(CDK_DTCOPG)",;
	"Recibo pago+Ano y mes+Grupo IETU+Fech.RecCob",;
	"Recibo pago+Ano y mes+Grupo IETU+Fech.RecCob",;
	"Recibo pago+Ano y mes+Grupo IETU+Fech.RecCob",;
	"S",;
	"",;
	"",;
	"S"})

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If MsSeek(aSIX[i,1]+aSIX[i,2])
			If SIX->PROPRI<>"S"
				aOld := {}
				While !Eof() .And. SIX->INDICE==aSIX[i,1]				
					aadd(aOld,SIX->(RecNo()))						
					dbSelectArea("SIX")
					dbSkip()
				EndDo
				For nOld := 1 To Len(aOld)
					SIX->(MsGoto(aOld[nOld]))
					RecLock("SIX")
					SIX->ORDEM := Soma1(SIX->ORDEM,Len(SIX->ORDEM))
					MsUnLock()
				Next nOld
		    EndIf
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		Else
			lDelInd := .F.
	    EndIf
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
		Else
			RecLock("SIX",.F.)
		EndIf		
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			If lDelInd
				#IFDEF TOP
					TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
				#ELSE
					cDelInd += aSix[i,1]+"/"
				#ENDIF
			Endif	
		EndIf
		IncProc("Actualizando indices")
	EndIf
Next i

If lSix
	cTexto += "Indices actualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf
If !Empty(cDelInd)
	cTexto += "Borrar los indices: "+cDelInd+CHR(13)+CHR(10)
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MexAtuSXB ³ Autor ³Mary C. Hergert        ³ Data ³15/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MexAtuSXB()

Local aSXB   	:= {}
Local aEstrut	:= {}
Local cAlias	:= "" 
Local cTexto	:= ""
Local i      	:= 0
Local j      	:= 0
Local lSXB		:= .F.

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

Aadd(aSXB,{"CCI","1","01","DB","Grupos IETU","Grupos IETU","Grupos IETU","CCI"})
Aadd(aSXB,{"CCI","2","01","01","Codigo Grupo","Codigo Grupo","Codigo Grupo",""})
Aadd(aSXB,{"CCI","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01"})
Aadd(aSXB,{"CCI","4","01","01","Codigo Grupo","Codigo Grupo","Codigo Grupo","CCI_CODGRP"})
Aadd(aSXB,{"CCI","4","01","02","Desc grupo","Desc grupo","Desc grupo","CCI_DESC"})
Aadd(aSXB,{"CCI","4","01","03","Tipo grupo","Tipo grupo","Tipo grupo","CCI_TIPO"})
Aadd(aSXB,{"CCI","5","01","","","","","CCI->CCI_CODGRP"})

Aadd(aSXB,{"CCK","1","01","DB","Clave del Pago","Clave del Pago","Clave del Pago","SX5"})
Aadd(aSXB,{"CCK","2","01","01","Clave del Pago","Clave del Pago","Clave del Pago",""})
Aadd(aSXB,{"CCK","4","01","01","Clave del Pago","Clave del Pago","Clave del Pago","X5_CHAVE"})
Aadd(aSXB,{"CCK","4","01","02","Desc Clave del Pago","Desc Clave del Pago","Desc Clave del Pago","X5_DESCSPA"})
Aadd(aSXB,{"CCK","5","01","","","","","LEFT(SX5->X5_CHAVE,2)"})
Aadd(aSXB,{"CCK","6","01","01","","","","ZH"})

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(Padr(aSXB[i,1],Len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
			lSXB := .T.
			RecLock("SXB",.T.)

			If !(aSXB[i,1]$cAlias)
				cAlias += aSXB[i,1]+"/"
			Endif

			For j:=1 To Len(aSXB[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc("Actualizando las consultas estandar")
		EndIf
	EndIf
Next i

If lSXB
	cTexto := 'Consultas estandar : '+cAlias+CHR(13)+CHR(10)
EndIf

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MyOpenSM0Ex()
                  
Local lOpen := .F. 
Local nLoop := 0 

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	If !Empty( Select( "SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep( 500 ) 
Next nLoop 

If !lOpen
	Aviso( OemToAnsi("¡Atencion !"), OemToAnsi("¡No fue posible abrir la tabla de empresas de forma exclusiva!"), { "Ok" }, 2 )
EndIf                                 

Return( lOpen ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdem ºAutor  ³Mary C. Hergert     º Data ³  10/07/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a proxima ordem no SX3 para criacao de novos camposº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Sigafis                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProxOrdem(cTabela,cOrdem)

Local aOrdem	:= {"0","1","2","3","4","5","6","7","8","9","A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","X","W","Y","Z"}
Local cProxOrdem:= ""
Local nX		:= 0
Local aAreaSX3 := SX3->(GetArea())

Default cOrdem	:= ""

// Verificando a ultima ordem utilizada
If Empty(cOrdem)
	dbSelectArea("SX3")
	dbSetOrder(1)
	If MsSeek(cTabela)
		Do While SX3->X3_ARQUIVO == cTabela .And. !SX3->(Eof())
			cOrdem := SX3->X3_ORDEM
			SX3->(dbSkip())
		Enddo
	Else
		cOrdem := "00"
	EndIf
Endif

// Criando a nova ordem para o cadastro do novo campo
If Val(SubStr(cOrdem,2,1)) < 9
	cProxOrdem 	:= SubStr(cOrdem,1,1) + Str((Val(SubStr(cOrdem,2,1))+1),1)
Else
	For nX := 1 To Len(aOrdem)
		If aOrdem[nX] == SubStr(cOrdem,1,1)
			Exit
		Endif
	Next
	cProxOrdem 	:= aOrdem[nX+1] + "0"
Endif

SX3->(RestArea(aAreaSX3))

Return cProxOrdem
