#Include "Protheus.ch"
#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		//Nao permite alteracao do campo
#DEFINE X3_RESER "þÀ"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDFEARG  ³ Autor ³Marcello               ³ Data ³22/06/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Programa de atualizacao de tabelas para o uso de farturas   ³±±
±±³          ³eletronicas - Agentina                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Facturas Electronicas                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UpdFEArg()

cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd

Set Dele On

lHistorico 	:= MsgYesNo("Desea actualizar las tablas para el uso de Facturas Electronicas ? Esta rutina debe ser utilizada en modo exclusivo ! Haga una copia de los diccionarios y de la base de Datos antes de actualizar los archivos para eventuales fallas de actualizacion !", "Atencion !")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Facturas Electronicas" BORDER SINGLE
ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| FISProc(@lEnd)},"Procesando","Espere, Preparando archivos",.F.), MsgAlert("Proceso efectuado.!","Atencion!"), oMainWnd:End() ), oMainWnd:End() )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FISProc   ³ Autor ³Marcello               ³ Data ³22/06/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao dos arquivos            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FisProc(lEnd)

Local cTexto    := ''
Local cFile     :=""
Local nRecno    := 0
Local nI        := 0
Local nX		:= 0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

ProcRegua(1)
IncProc("Verificando la integridad de los diccionarios....")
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
			cTexto := Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Verificando Diccionario de Datos...")
			cTexto += FISAtuSX3()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza tabelas genericas. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FISAtuSX5()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o arquivo de parametros ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Verificando Archivo de parametros...")
			cTexto += FISAtuSX6()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o arquivo de gatilhos ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FISAtuSX7()
			
			ProcRegua(Len(aArqUpd))
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc("Actualizando estructuras. Espere... ["+aArqUpd[nx]+"]"+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME)
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atencion!","Ocorrio un error en la actualizacion de la tabla : "+ aArqUpd[nx] + ". Verifique la integridad del diccionario y de la tabla.",{"Proseguir"},2)
					cTexto += "Ocorrio un error en la actualizacion de la tabla : "+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
			Next nX		
			cTexto := "Log de actualizacion de las FE's"+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
			DEFINE MSDIALOG oDlg TITLE "Proceso concluido" From 3,0 to 340,417 PIXEL
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			ACTIVATE MSDIALOG oDlg CENTERED
	
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 

		Next nI 

	Endif

Endif
Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FISAtuSX3 ³ Autor ³ Marcello              ³ Data ³22/06/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao do SX3                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FISAtuSX3()
Local aSX3   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''

aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER","X3_PYME"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SF2                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//CAE
Aadd(aSX3,{"SF2",;				//Arquivo
	"ZZ",;						//Ordem
	"F2_CAE",;					//Campo
	"C",;						//Tipo
	14,;						//Tamanho
	0,;							//Decimal
	"CAE",;						//Titulo
	"CAE",;						//Titulo SPA
	"CAE",;						//Titulo ENG
	"CAE",;						//Descricao
	"CAE",;						//Descricao SPA
	"CAE",;						//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"S"})						//PYME
//Vencimento do CAE
Aadd(aSX3,{"SF2","ZZ","F2_VCTOCAE","D",8,0,"Vcto CAE","Vcto CAE","Vcto CAE","Vencimento CAE","Fecha vcto CAE",;
	"Fecha Vcto CAE","@!","",X3_USADO_NAOUSADO,"","",1,"","","","","N","","","","","","","","","","","","","S"})
//Tipo Venta
Aadd(aSX3,{"SF2","ZZ","F2_TPVENT","C",1,0,"Tipo Venta","Tipo Venta","Tipo Venta","Tipo Venta - Factura Electronica","Tipo Venta - Factura Electronica",;
	"Tipo Venta - Factura Electronica","@!",'Pertence(" BS")',X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S","","","","","B=Venta de Bienes;S=Prestación de Servicios","B=Venta de Bienes;S=Prestación de Servicios","B=Venta de Bienes;S=Prestación de Servicios","","","","","","S"})
	aPHelpPor := {}
	aPHelpEng := {}
	aPHelpSpa := {"En este campo informe el tipo de ventas:",; 
                  "si se trata de la venta de un servicio  ",; 
                  "o si se trata de la venta de un bien.   ",; 
                  "Esta información és para la Factura     ",;
                  "Electronica de Argentina.               "}                       
	PutHelp("PF2_TPVENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//Fecha desde servicio 
Aadd(aSX3,{"SF2","ZZ","F2_FECDSE","D",8,0,"Fecha Ini Serv","Fecha Ini Serv","Fecha Ini Serv","Fecha Inicio del Servicio","Fecha Inicio del Servicio",;
	"Fecha Inicio del Servicio","@!","",X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S","","","","","","","","","","","","","S"})
	aPHelpPor := {}
	aPHelpEng := {}
	aPHelpSpa := {"En este campo informe la fecha de inicio",; 
                  "del servicio que se esta facturando.    ",; 
                  "Esta información és para la Factura     ",;
                  "Electronica de Argentina.               "}                       
	PutHelp("PF2_FECDSE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//Fecha hasta servicio 
Aadd(aSX3,{"SF2","ZZ","F2_FECHSE","D",8,0,"Fecha Fin Serv","Fecha Fin Serv","Fecha Fin Serv","Fecha Fin del Servicio","Fecha Fin del Servicio",;
	"Fecha Fin del Servicio","@!","",X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S","","","","","","","","","","","","","S"})
	aPHelpPor := {}
	aPHelpEng := {}
	aPHelpSpa := {"En este campo informe la fecha de fin   ",; 
                  "del servicio que se esta facturando.    ",; 
                  "Esta información és para la Factura     ",;
                  "Electronica de Argentina.               "}                       
	PutHelp("PF2_FECHSE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//Motivo rechazo
Aadd(aSX3,{"SF2","ZZ","F2_MOTIVO","C",14,0,"Motivo AFIP","Motivo AFIP","Motivo AFIP","Motivo Rechazo/Aprob AFIP","Motivo Rechazo/Aprob AFIP",;
	"Motivo Rechazo/Aprob AFIP","@!","",X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","N","","","","","","","","","","","","","S"})
	aPHelpPor := {}
	aPHelpEng := {}
	aPHelpSpa := {"Motivo de rechazo/aprobacion en la      ",; 
                  "recepcion de los archivos-respuesta     ",; 
                  "de AFIP                                 "}                       
	PutHelp("PF2_MOTIVO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SF1                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//CAE
Aadd(aSX3,{"SF1",;				//Arquivo
	"ZZ",;						//Ordem
	"F1_CAE",;					//Campo
	"C",;						//Tipo
	14,;						//Tamanho
	0,;							//Decimal
	"CAE",;						//Titulo
	"CAE",;						//Titulo SPA
	"CAE",;						//Titulo ENG
	"CAE",;						//Descricao
	"CAE",;						//Descricao SPA
	"CAE",;						//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"S"})						//PYME
//Vencimento do CAE
Aadd(aSX3,{"SF1",;				//Arquivo
	"ZZ",;						//Ordem
	"F1_VCTOCAE",;				//Campo
	"D",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Vcto CAE",;				//Titulo
	"Vcto CAE",;				//Titulo SPA
	"Vcto CAE",;				//Titulo ENG
	"Vencimento CAE",;			//Descricao
	"Fecha vcto CAE",;			//Descricao SPA
	"Fecha Vcto CAE",;			//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"S"})						//PYME 
//Tipo Venta
Aadd(aSX3,{"SF1","ZZ","F1_TPVENT","C",1,0,"Tipo Venta","Tipo Venta","Tipo Venta","Tipo Venta - Factura Electronica","Tipo Venta - Factura Electronica",;
	"Tipo Venta - Factura Electronica","@!",'Pertence(" BS")',X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S","","","","","B=Venta de Bienes;S=Prestación de Servicios","B=Venta de Bienes;S=Prestación de Servicios","B=Venta de Bienes;S=Prestación de Servicios","","","","","","S"})
	aPHelpPor := {}
	aPHelpEng := {}
	aPHelpSpa := {"En este campo informe el tipo de ventas:",; 
                  "si se trata de la venta de un servicio  ",; 
                  "o si se trata de la venta de un bien.   ",; 
                  "Esta información és para la Factura     ",;
                  "Electronica de Argentina.               "}                       
	PutHelp("PF1_TPVENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//Fecha desde servicio 
Aadd(aSX3,{"SF1","ZZ","F1_FECDSE","D",8,0,"Fecha Ini Serv","Fecha Ini Serv","Fecha Ini Serv","Fecha Inicio del Servicio","Fecha Inicio del Servicio",;
	"Fecha Inicio del Servicio","@!","",X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S","","","","","","","","","","","","","S"})
	aPHelpPor := {}
	aPHelpEng := {}
	aPHelpSpa := {"En este campo informe la fecha de inicio",; 
                  "del servicio que se esta facturando.    ",; 
                  "Esta información és para la Factura     ",;
                  "Electronica de Argentina.               "}                       
	PutHelp("PF1_FECDSE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//Fecha hasta servicio 
Aadd(aSX3,{"SF1","ZZ","F1_FECHSE","D",8,0,"Fecha Fin Serv","Fecha Fin Serv","Fecha Fin Serv","Fecha Fin del Servicio","Fecha Fin del Servicio",;
	"Fecha Fin del Servicio","@!","",X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S","","","","","","","","","","","","","S"})
	aPHelpPor := {}
	aPHelpEng := {}
	aPHelpSpa := {"En este campo informe la fecha de fin   ",; 
                  "del servicio que se esta facturando.    ",; 
                  "Esta información és para la Factura     ",;
                  "Electronica de Argentina.               "}                       
	PutHelp("PF1_FECHSE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//Motivo rechazo
Aadd(aSX3,{"SF1","ZZ","F1_MOTIVO","C",14,0,"Motivo AFIP","Motivo AFIP","Motivo AFIP","Motivo Rechazo/Aprob AFIP","Motivo Rechazo/Aprob AFIP",;
	"Motivo Rechazo/Aprob AFIP","@!","",X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","N","","","","","","","","","","","","","S"})
	aPHelpPor := {}
	aPHelpEng := {}
	aPHelpSpa := {"Motivo de rechazo/aprobacion en la      ",; 
                  "recepcion de los archivos-respuesta     ",; 
                  "de AFIP                                 "}                       
	PutHelp("PF1_MOTIVO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela SC5 - Cab. Pedido                       		               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Tipo Venta
Aadd(aSX3,{"SC5","ZZ","C5_TPVENT","C",1,0,"Tipo Venta","Tipo Venta","Tipo Venta","Tipo Venta - Factura Electronica","Tipo Venta - Factura Electronica",;
	"Tipo Venta - Factura Electronica","@!",'Pertence(" BS")',X3_USADO_EMUSO,"","",1,X3_RESER,"","S","S","S","","","","","B=Venta de Bienes;S=Prestación de Servicios","B=Venta de Bienes;S=Prestación de Servicios","B=Venta de Bienes;S=Prestación de Servicios","","","","","","S"})
	aPHelpPor := {}
	aPHelpEng := {}
	aPHelpSpa := {"En este campo informe el tipo de ventas:",; 
                  "si se trata de la venta de un servicio  ",; 
                  "o si se trata de la venta de un bien.   ",; 
                  "Esta información és para la Factura     ",;
                  "Electronica de Argentina.               "}                       
	PutHelp("PC5_TPVENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//Fecha desde servicio 
Aadd(aSX3,{"SC5","ZZ","C5_FECDSE","D",8,0,"Fecha Ini Serv","Fecha Ini Serv","Fecha Ini Serv","Fecha Inicio del Servicio","Fecha Inicio del Servicio",;
	"Fecha Inicio del Servicio","@!","",X3_USADO_EMUSO,"","",1,X3_RESER,"","S","S","S","","","","","","","","","","","","","S"})
	aPHelpPor := {}
	aPHelpEng := {}
	aPHelpSpa := {"En este campo informe la fecha de inicio",; 
                  "del servicio que se esta facturando.    ",; 
                  "Esta información és para la Factura     ",;
                  "Electronica de Argentina.               "}                       
	PutHelp("PC5_FECDSE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//Fecha hasta servicio 
Aadd(aSX3,{"SC5","ZZ","C5_FECHSE","D",8,0,"Fecha Fin Serv","Fecha Fin Serv","Fecha Fin Serv","Fecha Fin del Servicio","Fecha Fin del Servicio",;
	"Fecha Fin del Servicio","@!","",X3_USADO_EMUSO,"","",1,X3_RESER,"","S","S","S","","","","","","","","","","","","","S"})
	aPHelpPor := {}
	aPHelpEng := {}
	aPHelpSpa := {"En este campo informe la fecha de fin   ",; 
                  "del servicio que se esta facturando.    ",; 
                  "Esta información és para la Factura     ",;
                  "Electronica de Argentina.               "}                       
	PutHelp("PC5_FECHSE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela SC6 - Itens Pedido                       		               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Tipo Venta
Aadd(aSX3,{"SC6","ZZ","C6_TPVENT","C",1,0,"Tipo Venta","Tipo Venta","Tipo Venta","Tipo Venta - Factura Electronica","Tipo Venta - Factura Electronica",;
	"Tipo Venta - Factura Electronica","@!",'Pertence(" BS")',X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S","","","","","B=Venta de Bienes;S=Prestación de Servicios","B=Venta de Bienes;S=Prestación de Servicios","B=Venta de Bienes;S=Prestación de Servicios","","","","","","S"})
	aPHelpPor := {}
	aPHelpEng := {}
	aPHelpSpa := {"En este campo informe el tipo de ventas:",; 
                  "si se trata de la venta de un servicio  ",; 
                  "o si se trata de la venta de un bien.   ",; 
                  "Esta información és para la Factura     ",;
                  "Electronica de Argentina.               "}                       
	PutHelp("PC6_TPVENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//Fecha desde servicio 
Aadd(aSX3,{"SC6","ZZ","C6_FECDSE","D",8,0,"Fecha Ini Serv","Fecha Ini Serv","Fecha Ini Serv","Fecha Inicio del Servicio","Fecha Inicio del Servicio",;
	"Fecha Inicio del Servicio","@!","",X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S","","","","","","","","","","","","","S"})
	aPHelpPor := {}
	aPHelpEng := {}
	aPHelpSpa := {"En este campo informe la fecha de inicio",; 
                  "del servicio que se esta facturando.    ",; 
                  "Esta información és para la Factura     ",;
                  "Electronica de Argentina.               "}                       
	PutHelp("PC6_FECDSE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//Fecha hasta servicio 
Aadd(aSX3,{"SC6","ZZ","C6_FECHSE","D",8,0,"Fecha Fin Serv","Fecha Fin Serv","Fecha Fin Serv","Fecha Fin del Servicio","Fecha Fin del Servicio",;
	"Fecha Fin del Servicio","@!","",X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S","","","","","","","","","","","","","S"})
	aPHelpPor := {}
	aPHelpEng := {}
	aPHelpSpa := {"En este campo informe la fecha de fin   ",; 
                  "del servicio que se esta facturando.    ",; 
                  "Esta información és para la Factura     ",;
                  "Electronica de Argentina.               "}                       
	PutHelp("PC6_FECHSE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela SF3 - Livros Fiscais                    		               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//CAE
Aadd(aSX3,{"SF3",;				//Arquivo
	"ZZ",;						//Ordem
	"F3_CAE",;					//Campo
	"C",;						//Tipo
	14,;						//Tamanho
	0,;							//Decimal
	"CAE",;						//Titulo
	"CAE",;						//Titulo SPA
	"CAE",;						//Titulo ENG
	"CAE",;						//Descricao
	"CAE",;						//Descricao SPA
	"CAE",;						//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"",;						//FOLDER
	"S"})						//PYME
//Vencimento do CAE
Aadd(aSX3,{"SF3","ZZ","F3_VCTOCAE","D",8,0,"Vcto CAE","Vcto CAE","Vcto CAE","Vencimento CAE","Fecha vcto CAE",;
	"Fecha Vcto CAE","@!","",X3_USADO_NAOUSADO,"","",1,"","","","","N","","","","","","","","","","","","","S"})
//Tipo Venta
Aadd(aSX3,{"SF3","ZZ","F3_TPVENT","C",1,0,"Tipo Venta","Tipo Venta","Tipo Venta","Tipo Venta - Factura Electronica","Tipo Venta - Factura Electronica",;
	"Tipo Venta - Factura Electronica","@!",'Pertence(" BS")',X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S","","","","","B=Venta de Bienes;S=Prestación de Servicios","B=Venta de Bienes;S=Prestación de Servicios","B=Venta de Bienes;S=Prestación de Servicios","","","","","","S"})
	aPHelpPor := {}
	aPHelpEng := {}
	aPHelpSpa := {"En este campo informe el tipo de ventas:",; 
                  "si se trata de la venta de un servicio  ",; 
                  "o si se trata de la venta de un bien.   ",; 
                  "Esta información és para la Factura     ",;
                  "Electronica de Argentina.               "}                       
	PutHelp("PF3_TPVENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//NfeArg - Factura Importada
Aadd(aSX3,{"SF3","ZZ","F3_NFEARG","C",1,0,"Import NfeArg","Import NfeArg","Import NfeArg","Factura Elect Importada","Factura Elect Importada",;
	"Factura Elect Importada","@!","",X3_USADO_NAOUSADO,"","",1,"","","","","N","","","","","","","","","","","","","S"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela SA1 - Clientes                         		               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//RECE
Aadd(aSX3,{"SA1","ZZ","A1_RECE","C",1,0,"RECE","RECE","RECE","RECE - Factura Electronica","RECE - Factura Electronica",;
	"RECE - Factura Electronica","@!",'Pertence(" SN")',X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S","","","","","S=Si;N=No","S=Si;N=No","S=Si;N=No","","","","","","S"})
	aPHelpPor := {}
	aPHelpEng := {}
	aPHelpSpa := {"En este campo informe si el cliente esta",; 
                  "dentro del regimen de factura electronica"} 
	PutHelp("PA1_RECE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//AFIP
If dbSeek("A1_AFIP")
	RecLock("SX3",.F.) 
	SX3->X3_RESERV	:= X3_RESER
	SX3->X3_USADO 	:= X3_USADO_EMUSO
	SX3->X3_BROWSE 	:= "S" 	
	MsUnLock()
Else
	// A1_AFIP
	AADD(aSX3,{"SA1","ZZ","A1_AFIP","C",6,0,"Cod.AFIP","Cod.AFIP","Cod.AFIP",;
	"Código Doc. AFIP","Código Doc. AFIP","Código Doc. AFIP","@!","Vazio() .Or. ExistCpo('SX5','OC'+M->A1_AFIP)",X3_USADO_EMUSO,"","OC",1,;
	X3_RESER,"","","S","S","","","","",;
	"","","","","","","",""})
	
	aPHelpPor	:=	{"Codigos correspondientes a Documentos ",;
					 "de identificacion segun maestro    ",;
					 "entregado por AFIP.              "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PA1_AFIP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela SA2 - Cadastro de fornecedores                       		   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AADD(aSX3,{"SA2","ZZ","A2_REPRO","C",21,0,"Cod. Reproweb","Cod. Reproweb","Cod. Reproweb",;
			"Codigo Reproweb","Código electrónico Reproweb ","Código electrónico Reproweb","@!",;
		    "",X3_USADO_EMUSO,"","",1,;
			X3_RESER,"","","S","N","","","","",;
			"",;
			"",;
			"",;
			"","","","",""})
	aPHelpPor := 	{"Código eletrÔnico Reproweb.           "}
	aPHelpEng :=    {"Código electrónico Reproweb.           "}
	aPHelpSpa :=    {"Código electrónico Reproweb.           "}                        
	PutHelp("PA2_REPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
			
			

	AADD(aSX3,{"SA2","ZZ","A2_SITU","C",1,0,"Situação","Situación ","",;
			"situacao do fornecedor","Situación del proveedor ","","@!",;
			"",X3_USADO_EMUSO,"","",1,;
			X3_RESER,"","","S","N","","","","",;
			"",;
			"",;
			"",;
			"","","","",""})
	aPHelpPor := {"1- Retenção Geral Vigente R.G. 18 -    ",;
	             "O fornecedor não está inadimplente em    ",;
	             "relação às obrigações fiscais e/ou de    ",;
	             "previdência. (ficou faltando colocar:    ",;
	             "tanto informativas quanto determinativas)",;
	             "2- Retenção Substitutiva 100% R.G. 18 -  ",;
	             "O fornecedor está inadimplente em        ",;
	             "relação às obrigações fiscais e/ou de    ",;
	             "previdência. (ficou faltando colocar:    ",;
	             "tanto informativas quanto determinativas)",;
	             "3- Crédito Fiscal Não Computável -       ",;
	             "O fornecedor não é o responsável pelo    ",;
	             " imposto sobre o valor adicionado        ",;
	             "no mês de consulta.                      ",;
	             "4- Retenção Substitutiva 100% R.G. 18-   ",;
	             "Caso alguma irregularidade seja          ",;
	             "encontrada durante o processo de         ",;
	             "fiscalização em sua empresa, os          ",;
	             "fornecedores que tenham sidoenquadrados  ",;
	             " nessa categoria, permanecerão           ",;
	             " nela pelo período de TRÊS (3) meses     ",;
	             "calendário. A partir da fiscalização no  ",;
	             " terceiro mês, esses poderão ser         ",;
	             "enquadrados em quaisquer das categorias  ",;
	             " estabelecidas neste inciso. No caso de  ",;
	             "reincidência, será acrescido DOZE (12)   ",;
	             "meses calendário ao período anteriormente",;
	             " indicado.                               "}	
	aPHelpEng := {""}
	aPHelpSpa := {"1- Retención General Vigente R.G. 18    ",; 
                  "el proveedor no registra incumplimientos",; 
                  "en sus obligaciones fiscales y/o        ",; 
                  "previsionales, tanto informativas como  ",;
                  " determinativas.                        ",;
                  "2- Retención Sustitutiva 100% R.G. 18   ",;
                  "el proveedor registra incumplimientos   ",;
                  "en sus obligaciones fiscales y/o        ",;
                  "previsionales, tanto informativas       ",; 
                  "como determinativas.                    ",;
                  "3- Crédito Fiscal No Computable, el     ",; 
                  "proveedor no reviste el carácter de     ",;
                  "responsable inscrito en el impuesto al  ",;
                  "valor agregado al mes de consulta.      ",;
                  "4- Retención Sustitutiva 100% R.G. 18,  ",;
                  "si se registran como consecuencia de    ",;
                  "acciones de fiscalización               ",;
                  "irregularidades en la cadena de         ",;
                  "comercialización del proveedor          ",;
                  "consultado. Los proveedores             ",;
                  "que hayan sido encuadrados en esta      ",;
                  "categoría permanecerán en ella por el   ",;  
                  "lapso de TRES (3) meses calendario.     ",;
                  "A partir de la finalización del tercer  ",;
                  "mes podrán quedar alcanzadospor         ",;
                  "cualquiera de las categorías            ",;
                  "establecidas en este inciso. En el caso ",;
                  "de reincidencia, el período indicado    ",;
                  "anteriormente se incrementará a DOCE    ",;
                  "(12) meses calendario.                   "}                       
	PutHelp("PA2_SITU",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizacion del diccionario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
dbSetOrder(2)
For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If Ascan(aArqUpd,aSX3[i,1]) == 0
			cTexto += "Actualizacion de la tabla " + aSX3[i,1] + CRLF
			Aadd(aArqUpd,aSX3[i,1])
		Endif
		
		
		If !dbSeek(PadR(aSX3[i,3],Len(SX3->X3_CAMPO)))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³A ordem sera analisada no momento da gravacao visto que    ³
			//³a base pode conter alguns dos campos informados neste      ³
			//³fonte para gravacao. Neste caso, se definissemos a ordem   ³
			//³no momento da criacao do array aSX3, algumas ordem ficariam³
			//³perdidas no SX3.                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cOrdem		:= ProxOrdem(aSX3[i,1])
			aSX3[i,2] 	:= cOrdem
		
			RecLock("SX3",.T.)
			cTexto += "    Creacion del campo " + aSX3[i,3] + CRLF
		Else
			RecLock("SX3",.F.)
			cTexto += "    Actualizacion del campo " + aSX3[i,3] + CRLF
		Endif
		For j:=1 To Len(aSX3[i])
			If FieldPos(aEstrut[j])>0
				FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
	EndIf
	IncProc("Actualizando Diccionario de Datos...")
Next i
Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FISAtuSX5 ³ Autor ³Luciana Pires          ³ Data ³13/12/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FISAtuSX5()
Local aSX5   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
Local lSX5	 	:= .F.
Local cFilX5	:= xFilial("SX5")

aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tipo de responsables ante el IVA - tabla OD            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSx5,{cFilX5,'OD','R','03|IVA NO RESPONSABLE','03|IVA NO RESPONSABLE','03|IVA NO RESPONSABLE'})
AADD(aSx5,{cFilX5,'OD','L','10|IVA LIBERADO - LEY N 19.640','10|IVA LIBERADO - LEY N 19.640','10|IVA LIBERADO - LEY N 19.640'})
AADD(aSx5,{cFilX5,'OD','P','11|IVA RESPONSABLE INSCRIPTO - AGENTE DE PERCEPCION','11|IVA RESPONSABLE INSCRIPTO - AGENTE DE PERCEPCION','11|IVA RESPONSABLE INSCRIPTO - AGENTE DE PERCEPCION'})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabla de códigos de motivo - archivo respuesta AFIP    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSx5,{cFilX5,'00','MU','Tabla de códigos de motivo - AFIP - Factura Elect.    ','Tabla de códigos de motivo - AFIP - Factura Elect.    ','Tabla de códigos de motivo - AFIP - Factura Elect.    '})
AADD(aSx5,{cFilX5,'MU','01','La CUIT inf. no corresp. a un Resp. Inscripto en IVA  ','La CUIT inf. no corresp. a un Resp. Inscripto en IVA  ','La CUIT inf. no corresp. a un Resp. Inscripto en IVA  '})
AADD(aSx5,{cFilX5,'MU','02','La CUIT inf. no esta autor. a emitir Comp. Elec. Orig.','La CUIT inf. no esta autor. a emitir Comp. Elec. Orig.','La CUIT inf. no esta autor. a emitir Comp. Elec. Orig.'})
AADD(aSx5,{cFilX5,'MU','03','La CUIT inf. registra inconv. con el domicilio fiscal ','La CUIT inf. registra inconv. con el domicilio fiscal ','La CUIT inf. registra inconv. con el domicilio fiscal '})
AADD(aSx5,{cFilX5,'MU','04','El punto de venta inf. no se encuentra declarado      ','El punto de venta inf. no se encuentra declarado      ','El punto de venta inf. no se encuentra declarado      '})
AADD(aSx5,{cFilX5,'MU','05','La fecha del Comp. indicada no esta correcta - Art.29 ','La fecha del Comp. indicada no esta correcta - Art.29 ','La fecha del Comp. indicada no esta correcta - Art.29 '})
AADD(aSx5,{cFilX5,'MU','06','La CUIT inf. no esta autor. a emitir Comp. Clase A    ','La CUIT inf. no esta autor. a emitir Comp. Clase A    ','La CUIT inf. no esta autor. a emitir Comp. Clase A    '})
AADD(aSx5,{cFilX5,'MU','07','Para la clase solic. llenar el campo Cod. Doc. ID="80"','Para la clase solic. llenar el campo Cod. Doc. ID="80"','Para la clase solic. llenar el campo Cod. Doc. ID="80"'})
AADD(aSx5,{cFilX5,'MU','08','La CUIT indicada es invalida                          ','La CUIT indicada es invalida                          ','La CUIT indicada es invalida                          '})
AADD(aSx5,{cFilX5,'MU','09','La CUIT indicada no existe en el padrón único de cont.','La CUIT indicada no existe en el padrón único de cont.','La CUIT indicada no existe en el padrón único de cont.'})
AADD(aSx5,{cFilX5,'MU','10','La CUIT ind. en campo n. ID no corresp. a un Resp Insc','La CUIT ind. en campo n. ID no corresp. a un Resp Insc','La CUIT ind. en campo n. ID no corresp. a un Resp Insc'})
AADD(aSx5,{cFilX5,'MU','11','El n. Comp. desde inf. no corresp. al ultimo n. regis.','El n. Comp. desde inf. no corresp. al ultimo n. regis.','El n. Comp. desde inf. no corresp. al ultimo n. regis.'})
AADD(aSx5,{cFilX5,'MU','12','El rango inf. se encuentra autorizado con anterioridad','El rango inf. se encuentra autorizado con anterioridad','El rango inf. se encuentra autorizado con anterioridad'})
AADD(aSx5,{cFilX5,'MU','13','La CUIT ind. se encuentra comprendida reg. RG 2485    ','La CUIT ind. se encuentra comprendida reg. RG 2485    ','La CUIT ind. se encuentra comprendida reg. RG 2485    '})

ProcRegua(Len(aSX5))

dbSelectArea("SX5")
dbSetOrder(1)
For i:= 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
		If !dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3])
			lSX5	:= .T.
			RecLock("SX5",.T.)

			For j:=1 To Len(aSX5[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc("Atualizando Tabelas...")
		EndIf
	EndIf
Next i
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FISAtuSX6 ³ Autor ³ Marcello              ³ Data ³11/01/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao do SX6                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FISAtuSX6()
Local aEstrut := {}
Local aSX6   := {}
Local i      := 0
Local j      := 0
Local cTexto := ''

aEstrut :=	{	"X6_FIL",;
				"X6_VAR",;
				"X6_TIPO",;
				"X6_DESCRIC",;
				"X6_DESC1",;
				"X6_DESC2",;
				"X6_DSCSPA",;
				"X6_DSCSPA1",;
				"X6_DSCSPA2",;
				"X6_DSCENG",;
				"X6_DSCENG1",;
				"X6_DSCENG2",;
				"X6_CONTEUD",;
				"X6_CONTSPA",;
				"X6_CONTENG",;
				"X6_PROPRI",;
				"X6_PYME"}

cTexto += "Actualizacion del archivo de parametros" + CRLF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³MV_NFEARG1                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX6,{	"  ",;
			"MV_NFEARG1",;
			"C",;
			"Indica as especies de notas fiscais validas para ",;
			"geracao da Nota Fiscal Eletronica - Argentina ",;
			"conforme legislacao.",;
			"Indica las especies de facturas validas para",;
			"generacion de Facturas Electronicas - Argentina",;
			"de acuerdo con la legislacion.",;
			"Indica las especies de facturas validas para",;
			"generacion de Facturas Electronicas - Argentina",;
			"de acuerdo con la legislacion.",;
			"NF/NDC/NCC",;
			"NF/NDC/NCC",;
			"NF/NDC/NCC",;
			"S",;
			"S"})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³MV_NFEARG2                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX6,{	"  ",;
			"MV_NFEARG2",;
			"C",;
			"Indica as series de notas fiscais validas para ",;
			"geracao da Nota Fiscal Eletronica - Argentina, ",;
			"conforme legislacao.",;
			"Indica las series de facturas validas para la  ",;
			"generacion de Facturas Electronicas - Argentina, ",;
			"de acuerdo con la legislacion.",;
			"Indica las series de facturas validas para la  ",;
			"generacion de Facturas Electronicas - Argentina, ",;
			"de acuerdo con la legislacion.",;
			"A/B",;
			"A/B",;
			"A/B",;
			"S",;
			"S"})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³MV_NFEARG3                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX6,{	"  ",;
			"MV_NFEARG3",;
			"N",;
			"Valor limite para geracao por lote das notas ",;
			"fiscais serie B, para geracao da Nota Fiscal ",;
			"Eletronica - Argentina.",;
			"Valor limite para generacion de lote de facturas ",;
			"serie B, para generacion de Factura Eletronica - ",;
			"Argentina.",;
			"Valor limite para generacion de lote de facturas ",;
			"serie B, para generacion de Factura Eletronica - ",;
			"Argentina.",;
			"1000",;
			"1000",;
			"1000",;
			"S",;
			"S"})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizacion de los parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX6")
ProcRegua(Len(aSX6))
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !dbSeek(aSX6[i,1]+aSX6[i,2])
		RecLock("SX6",.T.)
		cTexto += "    Creacion del parametro " + AllTrim(aSX6[i,2]) + CRLF
	Else
		RecLock("SX6",.F.)
		cTexto += "    Actualizacion del parametro " + AllTrim(aSX6[i,2]) + CRLF
	Endif
	For j:=1 To Len(aSX6[i])
		If FieldPos(aEstrut[j])>0
			FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
		EndIf
	Next j
	dbCommit()
	MsUnLock()
	IncProc("Actualizando parametros...")
Next i
Return (cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FISAtuSX7 ³ Autor ³Luciana Pires          ³ Data ³12/12/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FISAtuSX7()
Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}

aAdd(aSX7,{"C5_TPVENT","001","SC5->C5_TPVENT","C6_TPVENT","P","N","",0,"","S",""})
aAdd(aSX7,{"C5_FECDSE","001","SC5->C5_FECDSE","C6_FECDSE","P","N","",0,"","S",""})
aAdd(aSX7,{"C5_FECHSE","001","SC5->C5_FECHSE","C6_FECHSE","P","N","",0,"","S",""})

ProcRegua(Len(aSX7))

dbSelectArea("SX7")
dbSetOrder(1)
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !dbSeek(aSX7[i,1]+aSX7[i,2])
			RecLock("SX7",.T.)

			For j:=1 To Len(aSX7[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			DbSelectArea("SX3")
			dbSetOrder(2)
			If MsSeek(aSX7[i,1])
				RecLock("SX3")
				SX3->X3_TRIGGER := "S"          				
				dbCommit()
			    MsUnLock()
			EndIf
			DbSelectArea("SX3")
			dbSetOrder(1)			
			IncProc("Actualizando Gatillos...") //
		EndIf
	EndIf
	dbSelectArea("SX7")
Next i
Return(.T.)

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
	Aviso( "Atencion !", "No fue posible abrir la tabla de empresas de forma exclusiva !", { "Ok" }, 2 ) 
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
