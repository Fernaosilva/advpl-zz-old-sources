#INCLUDE "Protheus.ch"
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"   
#DEFINE X3_OBRIGAT "Á€" 
#DEFINE X3_NAOOBRIGAT "šÀ" 

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDFATBOL ³ Autor ³Mauricio Canalle       ³ Data ³ 19/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualizacao da tabela AIG no Faturamento - BOLIVIA          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SigaFAT                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function UpdFATBOL()  //Para maiores detalhes sobre a utlizacao deste fonte leia o boletim
						  //"Calculo do Frete de Pauta".

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo("¿Desea actualizar el diccionario? ¡Esta rutina debe utilizarse en modo exclusivo! !Haga un backup de los diccionarios y de la base de datos antes de la actualizacion, debido a eventuales fallas de actualizacion que puedan ocurrir!", "¡Atencion !")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Actualizacion del diccionario"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| FATProc01(@lEnd)},"Espere","procesando preparacion de los archivos",.F.) , Final("Actualizacion realizada!")),oMainWnd:End())
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FATProc01 ³ Autor ³Kleber Dias Gomes      ³ Data ³01/12/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao dos arquivos            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao Faturamento                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function FATProc01(lEnd)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Archivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

ProcRegua(1)
IncProc("Verificando integridad de los diccionarios")
If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
		
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo := 05 //SIGAFAT
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)		
		
			ProcRegua(8)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza as perguntes de relatorios.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Actualizando el Parámetros...")
			cTexto += FATAtuSX1()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Actualizando los indices "+"Empresa : "+SM0->M0_CODIGO+" Sucursal : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME) 
			cTexto += FATAtuSIX()                                              
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			IncProc("Actualizando el diccionario de archivos")
			cTexto += FATAtuSX2()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Actualizando el diccionario de datos")
			cTexto += FATAtuSX3()							
						
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc("Actualizando las estructuras, espere ["+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Ocurrio un error desconocido durante la actualizacion de la tabla: "+ aArqUpd[nx] + ". Verifique la integridad del diccionario y de la tabla.",{"Continuar"},2)
					cTexto += "Ocurrio un error desconocido durante la actualizacion de la tabla: "+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
			Next nX		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona Help nos campos da tabela³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AtualHelp()
		   
		If lOpen
			
			cTexto := "Log de la actualizacion "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE "Actualizacion realizada." From 3,0 to 340,417 PIXEL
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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FATAtuSX2 ³ Autor ³Kleber Dias Gomes      ³ Data ³27/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do SX2 - Arquivos       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGAFAT                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FATAtuSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_UNICO","X2_PYME"}

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
SX2->(DbSetOrder(1))	
MsSeek("SC5")
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)

aadd(aSX2,{	"AIG",; 			//Chave
	cPath,;						//Path
	"AIG"+cNome,;				//Nome do Arquivo
	"Form. Declaracao Jurada",;			//Nome Port
	"Form. Declaracion Jurada",;			//Nome Esp
	"Form. Declaracao Jurada",;			//Nome Ing
	0,;							//Delete
	"C",;						//Modo - (C)Compartilhado ou (E)Exclusivo
	"",;						//TTS
	"",;						//Rotina
	"AIG_FILIAL+AIG_FORM+AIG_CODPRD+AIG_ANO",;	//Chave Unica
	"S"})						//Pyme
	
For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !SX2->(MsSeek(aSX2[i,1]))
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
			IncProc("Actualizando el diccionario de archivos") 
		EndIf
	EndIf
Next i

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FATAtuSX3 ³ Autor ³Kleber Dias Gomes      ³ Data ³27/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do SX3 - Campos         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGAFAT                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FATAtuSX3()
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := ''
Local cOrdem         := ''

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

//Criacao de novos campos em uma tabela nova, nao precisa verificar ordem - Tabela DW0
Aadd(aSX3,{"AIG",;				//Arquivo
	"01",;						//Ordem
	"AIG_FILIAL",;				//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Sucursal",;				//Titulo SPA
	"Branch",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Sucursal",;				//Descricao SPA
	"Branch of the system.",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_OBRIGAT,;				//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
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
	"N"})						//PYME

Aadd(aSX3,{"AIG",;				//Arquivo
	"02",;						//Ordem
	"AIG_FORM",;				//Campo
	"C",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"Formulario",;					//Titulo
	"Formulario",;			   			//Titulo SPA
	"Formulario",;			      		//Titulo ENG
	"Numero do Formulario",;		//Descricao
	"Numero de Formulario",;						//Descricao SPA
	"Numero do Formulario",;						//Descricao ENG
	"@!",;						//Picture
	"",;		//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_OBRIGAT,;				//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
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
	
Aadd(aSX3,{"AIG",;				//Arquivo
	"03",;						//Ordem
	"AIG_CODPRD",;					//Campo
	"C",;						//Tipo
	15,;							//Tamanho
	0,;							//Decimal
	"Produto",;			//Titulo
	"Producto",;			   			//Titulo SPA
	"Produto",;			      		//Titulo ENG
	"Codigo de Produto",;	//Descricao
	"Codigo de Producto",;						//Descricao SPA
	"Codigo de Produto",;						//Descricao ENG
	"@!",;			//Picture
	'existcpo("SB1")',;				//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"SB1",;						//F3
	1,;							//NIVEL
	X3_OBRIGAT,;				//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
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

Aadd(aSX3,{"AIG",;				//Arquivo
	"04",;						//Ordem
	"AIG_ANO",;				//Campo
	"C",;						//Tipo
	4,;						//Tamanho
	0,;							//Decimal
	"Ano",;				//Titulo
	"Ano",;			   			//Titulo SPA
	"Ano",;			      		//Titulo ENG
	"Ano Declaracao",;	//Descricao
	"Ano Declaracion",;						//Descricao SPA
	"Ano Declaracao",;						//Descricao ENG
	"9999",;		//Picture
	'ExistChav("AIG",M->AIG_FORM+M->AIG_CODPRD+M->AIG_ANO)',;				//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	X3_OBRIGAT,;				//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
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

Aadd(aSX3,{"AIG",;						//Arquivo
	"05",;								//Ordem
	"AIG_VING01",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Ingresso 01",;						//Titulo
	"Ingreso 01",;	  					//Titulo SPA
	"Ingresso 01",;	     				//Titulo ENG
	"Valor Ingresso Mes 01",;			//Descricao
	"Valor Ingreso Mes 01",;			//Descricao SPA
	"Valor Ingresso Mes 01",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME   

Aadd(aSX3,{"AIG",;						//Arquivo
	"06",;								//Ordem
	"AIG_VIMP01",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Imposto 01",;						//Titulo
	"Impuesto 01",;	  					//Titulo SPA
	"Imposto 01",;	     				//Titulo ENG
	"Valor Imposto  Mes 01",;			//Descricao
	"Valor Impuesto Mes 01",;			//Descricao SPA
	"Valor Imposto  Mes 01",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME

Aadd(aSX3,{"AIG",;						//Arquivo
	"07",;								//Ordem
	"AIG_VING02",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Ingresso 02",;						//Titulo
	"Ingreso 02",;	  					//Titulo SPA
	"Ingresso 02",;	     				//Titulo ENG
	"Valor Ingresso Mes 02",;			//Descricao
	"Valor Ingreso Mes 02",;			//Descricao SPA
	"Valor Ingresso Mes 02",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME

Aadd(aSX3,{"AIG",;						//Arquivo
	"08",;								//Ordem
	"AIG_VIMP02",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Imposto 02",;						//Titulo
	"Impuesto 02",;	  					//Titulo SPA
	"Imposto 02",;	     				//Titulo ENG
	"Valor Imposto  Mes 02",;			//Descricao
	"Valor Impuesto Mes 02",;			//Descricao SPA
	"Valor Imposto  Mes 02",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME
                         
Aadd(aSX3,{"AIG",;						//Arquivo
	"09",;								//Ordem
	"AIG_VING03",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Ingresso 03",;						//Titulo
	"Ingreso 03",;	  					//Titulo SPA
	"Ingresso 03",;	     				//Titulo ENG
	"Valor Ingresso Mes 03",;			//Descricao
	"Valor Ingreso Mes 03",;			//Descricao SPA
	"Valor Ingresso Mes 03",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME   

Aadd(aSX3,{"AIG",;						//Arquivo
	"10",;								//Ordem
	"AIG_VIMP03",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Imposto 03",;						//Titulo
	"Impuesto 03",;	  					//Titulo SPA
	"Imposto 03",;	     				//Titulo ENG
	"Valor Imposto  Mes 03",;			//Descricao
	"Valor Impuesto Mes 03",;			//Descricao SPA
	"Valor Imposto  Mes 03",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME 

Aadd(aSX3,{"AIG",;						//Arquivo
	"11",;								//Ordem
	"AIG_VING04",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Ingresso 04",;						//Titulo
	"Ingreso 04",;	  					//Titulo SPA
	"Ingresso 04",;	     				//Titulo ENG
	"Valor Ingresso Mes 04",;			//Descricao
	"Valor Ingreso Mes 04",;			//Descricao SPA
	"Valor Ingresso Mes 04",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME  	

Aadd(aSX3,{"AIG",;						//Arquivo
	"12",;								//Ordem
	"AIG_VIMP04",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Imposto 04",;						//Titulo
	"Impuesto 04",;	  					//Titulo SPA
	"Imposto 04",;	     				//Titulo ENG
	"Valor Imposto  Mes 04",;			//Descricao
	"Valor Impuesto Mes 04",;			//Descricao SPA
	"Valor Imposto  Mes 04",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME   		

Aadd(aSX3,{"AIG",;						//Arquivo
	"13",;								//Ordem
	"AIG_VING05",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Ingresso 05",;						//Titulo
	"Ingreso 05",;	  					//Titulo SPA
	"Ingresso 05",;	     				//Titulo ENG
	"Valor Ingresso Mes 05",;			//Descricao
	"Valor Ingreso Mes 05",;			//Descricao SPA
	"Valor Ingresso Mes 05",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME 		

Aadd(aSX3,{"AIG",;						//Arquivo
	"14",;								//Ordem
	"AIG_VIMP05",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Imposto 05",;						//Titulo
	"Impuesto 05",;	  					//Titulo SPA
	"Imposto 05",;	     				//Titulo ENG
	"Valor Imposto  Mes 05",;			//Descricao
	"Valor Impuesto Mes 05",;			//Descricao SPA
	"Valor Imposto  Mes 05",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME   		

Aadd(aSX3,{"AIG",;						//Arquivo
	"15",;								//Ordem
	"AIG_VING06",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Ingresso 06",;						//Titulo
	"Ingreso 06",;	  					//Titulo SPA
	"Ingresso 06",;	     				//Titulo ENG
	"Valor Ingresso Mes 06",;			//Descricao
	"Valor Ingreso Mes 06",;			//Descricao SPA
	"Valor Ingresso Mes 06",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME   		

Aadd(aSX3,{"AIG",;						//Arquivo
	"16",;								//Ordem
	"AIG_VIMP06",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Imposto 06",;						//Titulo
	"Impuesto 06",;	  					//Titulo SPA
	"Imposto 06",;	     				//Titulo ENG
	"Valor Imposto  Mes 06",;			//Descricao
	"Valor Impuesto Mes 06",;			//Descricao SPA
	"Valor Imposto  Mes 06",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME   		

Aadd(aSX3,{"AIG",;						//Arquivo
	"17",;								//Ordem
	"AIG_VING07",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Ingresso 07",;						//Titulo
	"Ingreso 07",;	  					//Titulo SPA
	"Ingresso 07",;	     				//Titulo ENG
	"Valor Ingresso Mes 07",;			//Descricao
	"Valor Ingreso Mes 07",;			//Descricao SPA
	"Valor Ingresso Mes 07",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME  	

Aadd(aSX3,{"AIG",;						//Arquivo
	"18",;								//Ordem
	"AIG_VIMP07",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Imposto 07",;						//Titulo
	"Impuesto 07",;	  					//Titulo SPA
	"Imposto 07",;	     				//Titulo ENG
	"Valor Imposto  Mes 07",;			//Descricao
	"Valor Impuesto Mes 07",;			//Descricao SPA
	"Valor Imposto  Mes 07",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME

Aadd(aSX3,{"AIG",;						//Arquivo
	"19",;								//Ordem
	"AIG_VING08",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Ingresso 08",;						//Titulo
	"Ingreso 08",;	  					//Titulo SPA
	"Ingresso 08",;	     				//Titulo ENG
	"Valor Ingresso Mes 08",;			//Descricao
	"Valor Ingreso Mes 08",;			//Descricao SPA
	"Valor Ingresso Mes 08",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME  	

Aadd(aSX3,{"AIG",;						//Arquivo
	"20",;								//Ordem
	"AIG_VIMP08",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Imposto 08",;						//Titulo
	"Impuesto 08",;	  					//Titulo SPA
	"Imposto 08",;	     				//Titulo ENG
	"Valor Imposto  Mes 08",;			//Descricao
	"Valor Impuesto Mes 08",;			//Descricao SPA
	"Valor Imposto  Mes 08",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME    
                         
Aadd(aSX3,{"AIG",;						//Arquivo
	"21",;								//Ordem
	"AIG_VING09",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Ingresso 09",;						//Titulo
	"Ingreso 09",;	  					//Titulo SPA
	"Ingresso 09",;	     				//Titulo ENG
	"Valor Ingresso Mes 09",;			//Descricao
	"Valor Ingreso Mes 09",;			//Descricao SPA
	"Valor Ingresso Mes 09",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME    		

Aadd(aSX3,{"AIG",;						//Arquivo
	"22",;								//Ordem
	"AIG_VIMP09",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Imposto 09",;						//Titulo
	"Impuesto 09",;	  					//Titulo SPA
	"Imposto 09",;	     				//Titulo ENG
	"Valor Imposto  Mes 09",;			//Descricao
	"Valor Impuesto Mes 09",;			//Descricao SPA
	"Valor Imposto  Mes 09",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME    		

Aadd(aSX3,{"AIG",;						//Arquivo
	"23",;								//Ordem
	"AIG_VING10",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Ingresso 10",;						//Titulo
	"Ingreso 10",;	  					//Titulo SPA
	"Ingresso 10",;	     				//Titulo ENG
	"Valor Ingresso Mes 10",;			//Descricao
	"Valor Ingreso Mes 10",;			//Descricao SPA
	"Valor Ingresso Mes 10",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME	

Aadd(aSX3,{"AIG",;						//Arquivo
	"24",;								//Ordem
	"AIG_VIMP10",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Imposto 10",;						//Titulo
	"Impuesto 10",;	  					//Titulo SPA
	"Imposto 10",;	     				//Titulo ENG
	"Valor Imposto  Mes 10",;			//Descricao
	"Valor Impuesto Mes 10",;			//Descricao SPA
	"Valor Imposto  Mes 10",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME   	

Aadd(aSX3,{"AIG",;						//Arquivo
	"25",;								//Ordem
	"AIG_VING11",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Ingresso 11",;						//Titulo
	"Ingreso 11",;	  					//Titulo SPA
	"Ingresso 11",;	     				//Titulo ENG
	"Valor Ingresso Mes 11",;			//Descricao
	"Valor Ingreso Mes 11",;			//Descricao SPA
	"Valor Ingresso Mes 11",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME 	

Aadd(aSX3,{"AIG",;						//Arquivo
	"26",;								//Ordem
	"AIG_VIMP11",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Imposto 11",;						//Titulo
	"Impuesto 11",;	  					//Titulo SPA
	"Imposto 11",;	     				//Titulo ENG
	"Valor Imposto  Mes 11",;			//Descricao
	"Valor Impuesto Mes 11",;			//Descricao SPA
	"Valor Imposto  Mes 11",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME

Aadd(aSX3,{"AIG",;						//Arquivo
	"27",;								//Ordem
	"AIG_VING12",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Ingresso 12",;						//Titulo
	"Ingreso 12",;	  					//Titulo SPA
	"Ingresso 12",;	     				//Titulo ENG
	"Valor Ingresso Mes 12",;			//Descricao
	"Valor Ingreso Mes 12",;			//Descricao SPA
	"Valor Ingresso Mes 12",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME 	

Aadd(aSX3,{"AIG",;						//Arquivo
	"28",;								//Ordem
	"AIG_VIMP12",;						//Campo
	"N",;								//Tipo
	13,;									//Tamanho
	3,;									//Decimal
	"Imposto 12",;						//Titulo
	"Impuesto 12",;	  					//Titulo SPA
	"Imposto 12",;	     				//Titulo ENG
	"Valor Imposto  Mes 12",;			//Descricao
	"Valor Impuesto Mes 12",;			//Descricao SPA
	"Valor Imposto  Mes 12",;			//Descricao ENG
	"@e 999,999,999.999",;				//Picture
	'',;					//VALID
	X3_USADO_EMUSO,;					//USADO
	'',;								//RELACAO
	"",;								//F3
	1,;									//NIVEL
	X3_NAOOBRIGAT,;						//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLDUSER
	"",;	//CBOX
	"",;	//CBOX SPA
	"",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME  	

ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !SX3->(dbSeek(aSX3[i,3]))
			If Empty(aSX3[i,2])
				cOrdem		:= ProxOrdem(aSX3[i,1])
				aSX3[i,2] 	:= cOrdem
			EndIf
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc("Actualizando el diccionario de datos") 
		Endif
	EndIf
Next i

If lSX3
	cTexto := 'Cambiado las estructuras de los cuadros siguientes : '+cAlias+CHR(13)+CHR(10)	
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FATAtuSIX ³ Autor ³Kleber Dias Gomes      ³ Data ³27/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do SIX - Indices        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGAFAT                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FATAtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local cDelInd   := ''
Local lDelInd   := .F.

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

aadd(aSIX,{"AIG",;   			//Indice
	"1",;                 		//Ordem
	"AIG_FILIAL+AIG_FORM+AIG_CODPRD+AIG_ANO",;  	//Chave
	"Formulario+Produto+Ano",; 					//Descicao Port.
	"Formulario+Producto+Ano",;					//Descicao Spa.
	"Formulario+Produto+Ano",;					//Descicao Eng.
	"S",; 						//Proprietario
	"",;  						//F3
	"",;  						//NickName
	"S"}) 						//ShowPesq

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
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
			cTexto  += (aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
			If lDelInd
				#IFDEF TOP
					TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
				#ELSE
					cDelInd += aSix[i,1]+"/"
				#ENDIF
			
			Endif	
		EndIf
		IncProc("Actualizando indices...")
	EndIf
Next i

If lSix
	cTexto += "Indices actualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf
If !Empty(cDelInd)
	cTexto += "Borrar el indices de las tablas: "+cDelInd+CHR(13)+CHR(10)
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
	Aviso( "Atencion !", "No se puede abrir la tabla de operaciones de una exclusiva !", { "Ok" }, 2 ) 
EndIf                                 

Return( lOpen )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdem ºAutor  ³Kleber Dias Gomes   º Data ³  27/07/06   º±±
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
	MsSeek(cTabela)
	Do While SX3->X3_ARQUIVO == cTabela .And. !SX3->(Eof())
		cOrdem := SX3->X3_ORDEM
		SX3->(dbSkip())
	Enddo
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


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FATAtuSX1 ³ Autor ³Tatiana Maia Lusitano  ³ Data ³08/12/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos SX1                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FAT                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FATAtuSX1()
//				X1_GRUPO   X1_ORDEM   X1_PERGUNT X1_PERSPA X1_PERENG  X1_VARIAVL X1_TIPO    X1_TAMANHO X1_DECIMAL X1_PRESEL
//				X1_GSC     X1_VALID   X1_VAR01   X1_DEF01  X1_DEFSPA1 X1_DEFENG1 X1_CNT01   X1_VAR02   X1_DEF02
//				X1_DEFSPA2 X1_DEFENG2 X1_CNT02   X1_VAR03  X1_DEF03   X1_DEFSPA3 X1_DEFENG3 X1_CNT03   X1_VAR04   X1_DEF04
// 				X1_DEFSPA4 X1_DEFENG4 X1_CNT04   X1_VAR05  X1_DEF05   X1_DEFSPA5 X1_DEFENG5 X1_CNT05   X1_F3      X1_GRPSXG X1_PYME
Local aSX1   	:= {}
Local aEstrut	:= {}
Local nI      	:= 0
Local nJ      	:= 0
Local lSX1	 	:= .F.                              
Local cTexto 	:= ''
Local aHelpPor	:=	{}
Local aHelpEng	:=	{}
Local aHelpSpa	:=	{}
Local nTamSx1Grp:= Len(SX1->X1_GRUPO)

aEstrut:= {	"X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
	"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;
	"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;
	"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_GRPSXG","X1_PYME"}

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}

AADD(aHelpPor,"Data inicio de emissao dos dados     " )
AADD(aHelpSpa,"Fecha inicial de emision de datos    " )
AADD(aHelpEng,"Data inicio de emissao dos dados     " )

aAdd (aSx1, {PadR("MATRBOL4R3",nTamSx1Grp), "01", "Data de ? ", "¿De Fecha?", "Data de ? ",;	 
	        "mv_ch1", "D", 8, 0, 0,"G", "", "mv_par01", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MATRBOL4R301.",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}

AADD(aHelpPor,"Data final de emissao dos dados  " )
AADD(aHelpSpa,"Fecha final de emision de datos  " )
AADD(aHelpEng,"Data final de emissao dos dados  " )

aAdd (aSx1, {PadR("MATRBOL4R3",nTamSx1Grp), "02", "Data ate ? ", "¿A Fecha?", "Data ate ? ",;	 
	        "mv_ch2", "D", 8, 0, 0,"G", "", "mv_par02", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MATRBOL4R302.",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}

AADD(aHelpPor,"A partir do produto                  " )
AADD(aHelpSpa,"Del producto                         " )
AADD(aHelpEng,"A partir do produto                  " )

aAdd (aSx1, {PadR("MATRBOL4R3",nTamSx1Grp), "03", "Do Produto ? ", "¿De Producto ? ", "Do Produto ? ",;	 
	        "mv_ch3", "C", 15, 0, 0,"G", "", "mv_par03", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "SB1", "", "S" })
PutSX1Help("P.MATRBOL4R303.",aHelpPor,aHelpEng,aHelpSpa)


aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}

AADD(aHelpPor,"Ate o produto                  " )
AADD(aHelpSpa,"Al producto                    " )
AADD(aHelpEng,"Ate o produto                  " )

aAdd (aSx1, {PadR("MATRBOL4R3",nTamSx1Grp), "04", "Produto ate? ", "¿A Producto ? ", "Produto ate? ",;	 
	        "mv_ch4", "C", 15, 0, 0,"G", "", "mv_par04", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "SB1", "", "S" })
PutSX1Help("P.MATRBOL4R304.",aHelpPor,aHelpEng,aHelpSpa)


aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}

AADD(aHelpPor,"Folha que iniciara o relatorio  ")
AADD(aHelpSpa,"Hoja con la que iniciara el listado  ")
AADD(aHelpEng,"Folha que iniciara o relatorio  ")

aAdd (aSx1, {PadR("MATRBOL4R3",nTamSx1Grp), "05", "Pagina Inicial ?", "Pagina Inicial?", "Pagina Inicial ?",;	 
	        "mv_ch5", "N", 4, 0, 0,"G", "", "mv_par05", "", "",  "", "", "", "", "", "",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MATRBOL4R305.",aHelpPor,aHelpEng,aHelpSpa)


aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}

AADD(aHelpPor, "Unidade considerada para os produtos" )
AADD(aHelpSpa, "Unidad considerada para los productos" )
AADD(aHelpEng, "Unidade considerada para os produtos" )


aAdd (aSx1, {PadR("MATRBOL4R3",nTamSx1Grp), "06", "Unidade Medida", "Unidad Medida", "Unidade Medida",;	 
	        "mv_ch6", "C", 1, 0, 1,"C", "", "mv_par06", "Primeira", "Primera",  "Primeira", "", "", "Segunda", "Segunda", "Segunda",;
			"", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.MATRBOL4R306.",aHelpPor,aHelpEng,aHelpSpa) 

ProcRegua(Len(aSX1))

dbSelectArea("SX1")
dbSetOrder(1)
For nI:= 1 To Len(aSX1)
	If !Empty(aSX1[nI][1])
		If !dbSeek(aSX1[nI,1]+aSX1[nI,2])
			lSX1	:= .T.
			RecLock("SX1",.T.)

			For nJ:=1 To Len(aSX1[nI])
				If !Empty(FieldName(FieldPos(aEstrut[nJ])))
					FieldPut(FieldPos(aEstrut[nJ]),aSX1[nI,nJ])
				EndIf
			Next nJ

			dbCommit()
			MsUnLock()
			IncProc("Actualizando Preguntas del listado...")
		EndIf
	EndIf
Next nI

If lSX1
	cTexto += "Incluye nuevas preguntas sobre SX1."+CHR(13)+CHR(10)
EndIf
Return cTexto      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtualHelp ºAutor  ³Alessandro Santos   º Data ³  29/04/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz ajustes de help no sistema para a tabela AIG.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³UPDFATBOL                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtualHelp()
   
Local nI //Contador
Local aHelpPor	:= {} //Help Portugues
Local aHelpEng	:= {} //Help Espanhol
Local aHelpEsp	:= {} //Help Ingles

//Filial		
aHelpPor	:=	{"Filial do Sistema"}
aHelpEsp	:= {"Sucursal del Sistema"}
aHelpEng	:=	aHelpPor			
PutHelp("PAIG_FILIAL",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Formulario
aHelpPor	:=	{"Número do Formulário"}
aHelpEsp	:= {"Numero del Formulario"}
aHelpEng	:=	aHelpPor			
PutHelp("PAIG_FORM",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Codigo do Produto
aHelpPor	:=	{"Código do Produto que receberá",;
				 "os impostos"}
aHelpEsp	:= {"Codigo del Producto que recibira",; 
				 "los impuestos"} 
aHelpEng	:=	aHelpPor			
PutHelp("PAIG_CODPRD",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Ano da Tributacao
aHelpPor	:=	{"Ano referente a declaração"}
aHelpEsp	:= {"Ano referente a la declaracion"} 
aHelpEng	:=	aHelpPor			
PutHelp("PAIG_ANO",aHelpPor,aHelpEng,aHelpEsp,.T.)

For nI := 1 To 12 //Total de meses no ano
	//Valores dos Ingressos				
	If	nI < 10 //Condicional para tratamento do nome da tabela
		aHelpPor	:=	{"Valor do Ingresso para o mês 0" + CValToChar(nI)}
		aHelpEsp	:= {"Valor del Ingreso para el mes 0" + CValToChar(nI)} 
		aHelpEng	:=	aHelpPor		
		PutHelp("PAIG_VING0" + CValToChar(nI),aHelpPor,aHelpEng,aHelpEsp,.T.)
	Else
		aHelpPor	:=	{"Valor do Ingresso para o mês " + CValToChar(nI)}
		aHelpEsp	:= {"Valor del Ingreso para el mes " + CValToChar(nI)}
		aHelpEng	:=	aHelpPor	
		PutHelp("PAIG_VING" + CValToChar(nI),aHelpPor,aHelpEng,aHelpEsp,.T.)
	EndIf
	
	//Valores dos Impostos
	If	nI < 10 //Condicional para tratamento do nome da tabela
		aHelpPor	:=	{"Valor do Imposto para o mês 0" + CValToChar(nI)}
		aHelpEsp	:= {"Valor del Impuesto para el mes 0" + CValToChar(nI)}
		aHelpEng	:=	aHelpPor		
		PutHelp("PAIG_VIMP0" + CValToChar(nI),aHelpPor,aHelpEng,aHelpEsp,.T.)
	Else
		aHelpPor	:=	{"Valor do Imposto para o mês " + CValToChar(nI)}
		aHelpEsp	:= {"Valor del Impuesto para el mes " + CValToChar(nI)} 
		aHelpEng	:=	aHelpPor	
		PutHelp("PAIG_VIMP" + CValToChar(nI),aHelpPor,aHelpEng,aHelpEsp,.T.)
	EndIf		
Next    

Return()