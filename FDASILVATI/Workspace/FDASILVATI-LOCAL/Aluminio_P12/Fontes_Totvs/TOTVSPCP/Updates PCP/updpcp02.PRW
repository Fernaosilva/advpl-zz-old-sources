#INCLUDE "Protheus.ch"
#INCLUDE "UPDPCP01.ch" //usa o mesmo do 01 pois sao os mesmos textos
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDPCP02 	³ Autor ³Andre Anjos		    ³ Data ³18/03/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de atualizacao de dicionarios do PCP			      ³±±
±±³			 ³ 18/03/08 - Implementado tratamento para micro e 	          ³±±
±±³			 ³ macronutrientes											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PCP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UpdPCP02()

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo(OemToAnsi(STR0001),OemToAnsi(STR0002))
lEmpenho	:= .F.
lAtuMnu	:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi(STR0003)

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| PCPProc(@lEnd)},OemToAnsi(STR0004),OemToAnsi(STR0005),.F.) , Final(OemToAnsi(STR0006))),oMainWnd:End())
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCPProc   ³ Autor ³Andre Anjos	   	    ³ Data ³18/03/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PCP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PCPProc(lEnd)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := OemToAnsi(STR0007)+" (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

ProcRegua(1)
IncProc(OemToAnsi(STR0008))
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
			nModulo := 10 //SIGAPCP
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += OemToAnsi(STR0010)+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
		                    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0018))
			cTexto += PCPAtuSX3()
			
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(OemToAnsi(STR0012)+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(OemToAnsi(STR0002),OemToAnsi(STR0013)+ aArqUpd[nx] + OemToAnsi(STR0014),{OemToAnsi(STR0015)},2)
					cTexto += OemToAnsi(STR0013)+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
			Next nX		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			cTexto := OemToAnsi(STR0016)+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0017) From 3,0 to 340,417 PIXEL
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
±±³Fun‡…o    ³PCPAtuSX3 ³ Autor ³Andre Anjos		    ³ Data ³18/03/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PCP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PCPAtuSX3()
Local aSX3         := {}
Local aEstrut      := {}
Local i            := 0
Local j            := 0
Local lSX3	       := .F.
Local cTexto       := ''
Local cAlias       := ''
Local cReserv      := ''
Local cUsado       := ''
Local cOrdem       := 0
Local nI           := 0
Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

dbSelectArea("SX3")
SX3->(DbSetOrder(2))

If SX3->(MsSeek("B1_LE")) 
	For nI := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(nI))
			cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(nI))
			cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
	Next 							
EndIf		

//Cria campos do SB1
SX3->(DbSetOrder(1))
SX3->(MsSeek("SB1"+"Z",.T.))
SX3->(dbSkip(-1))
cOrdem  := Soma1(SX3->X3_ORDEM)

//Criacao do Campo B1_PMACNUT
Aadd(aSX3,{"SB1",;		//Arquivo
		cOrdem,;				//Ordem
		"B1_PMACNUT",;			//Campo
		"N",;					//Tipo
		6,;						//Tamanho
		2,;						//Decimal
		"% Macronutr.",;			//Titulo
		"% Macronutr.",;			   		//Titulo SPA
		"% Macronutr.",;			      	//Titulo ENG
		"Perc. de Macronutrientes",; //Descricao
		"Porc. de Macronutrientes",;					//Descricao SPA
		"Perc. of Macronutrient",;					//Descricao ENG
		"@E 999.99",;				    //Picture
		"Positivo()",;	    //VALID
		cUsado,;				//USADO
		"",;					//RELACAO
		"",;					//F3
		1,;						//NIVEL
		cReserv,;				//RESERV
		"",;					//CHECK
		"",;					//TRIGGER
		"",;					//PROPRI
		"N",;					//BROWSE
		"A",;					//VISUAL
		"",;					//CONTEXT
		"",;					//OBRIGAT
		"",;					//VLDUSER
		"",;				    //CBOX
		"",;					//CBOX SPA
		"",;					//CBOX ENG
		"",;					//PICTVAR
		"",;					//WHEN
		"",;					//INIBRW
		"",;					//SXG
		"",;					//FOLDER
		"N"})					//PYME 	

//Criacao do Campo B1_PMICNUT
cOrdem  := Soma1(cOrdem)
Aadd(aSX3,{"SB1",;		//Arquivo
		cOrdem,;				//Ordem
		"B1_PMICNUT",;			//Campo
		"N",;					//Tipo
		6,;						//Tamanho
		2,;						//Decimal
		"% Micronutr.",;				//Titulo
		"% Micronutr.",;			   		//Titulo SPA
		"% Micronutr.",;			      	//Titulo ENG
		"Perc. de Micronutrientes",; //Descricao
		"Porc. de Micronutrientes",;					//Descricao SPA
		"Perc. of Micronutrient",;					//Descricao ENG
		"@E 999.99",;				    //Picture
		"Positivo()",;				    //VALID
		cUsado,;				//USADO
		"",;					//RELACAO
		"",;					//F3
		1,;						//NIVEL
		cReserv,;				//RESERV
		"",;					//CHECK
		"",;					//TRIGGER
		"",;					//PROPRI
		"N",;					//BROWSE
		"A",;					//VISUAL
		"",;					//CONTEXT
		"",;					//OBRIGAT
		"",;					//VLDUSER
		"",;				    //CBOX
		"",;					//CBOX SPA
		"",;					//CBOX ENG
		"",;					//PICTVAR
		"",;					//WHEN
		"",;					//INIBRW
		"",;					//SXG
		"",;					//FOLDER
		"N"})					//PYME 	

//Criacao dos campos do SD3
SX3->(DbSetOrder(1))
SX3->(MsSeek("SD3"+"Z",.T.))
SX3->(dbSkip(-1))
cOrdem  := Soma1(SX3->X3_ORDEM)

//Criacao do Campo D3_PMACNUT
Aadd(aSX3,{"SD3",;		//Arquivo
		cOrdem,;				//Ordem
		"D3_PMACNUT",;			//Campo
		"N",;					//Tipo
		6,;						//Tamanho
		2,;						//Decimal
		"% Macronutr.",;			//Titulo
		"% Macronutr.",;			   		//Titulo SPA
		"% Macronutr.",;			      	//Titulo ENG
		"Perc. de Macronutrientes",; //Descricao
		"Porc. de Macronutrientes",;					//Descricao SPA
		"Perc. of Macronutrient",;					//Descricao ENG
		"@E 999.99",;				    //Picture
		"Positivo()",;	    //VALID
		cUsado,;				//USADO
		"",;					//RELACAO
		"",;					//F3
		1,;						//NIVEL
		cReserv,;				//RESERV
		"",;					//CHECK
		"",;					//TRIGGER
		"",;					//PROPRI
		"N",;					//BROWSE
		"A",;					//VISUAL
		"",;					//CONTEXT
		"",;					//OBRIGAT
		"",;					//VLDUSER
		"",;				    //CBOX
		"",;					//CBOX SPA
		"",;					//CBOX ENG
		"",;					//PICTVAR
		"",;					//WHEN
		"",;					//INIBRW
		"",;					//SXG
		"",;					//FOLDER
		"N"})					//PYME 	

//Criacao do Campo D3_PMICNUT
cOrdem  := Soma1(cOrdem)
Aadd(aSX3,{"SD3",;		//Arquivo
		cOrdem,;				//Ordem
		"D3_PMICNUT",;			//Campo
		"N",;					//Tipo
		6,;						//Tamanho
		2,;						//Decimal
		"% Micronutr.",;				//Titulo
		"% Micronutr.",;			   		//Titulo SPA
		"% Micronutr.",;			      	//Titulo ENG
		"Perc. de Micronutrientes",; //Descricao
		"Porc. de Micronutrientes",;					//Descricao SPA
		"Perc. of Micronutrient",;					//Descricao ENG
		"@E 999.99",;				    //Picture
		"Positivo()",;				    //VALID
		cUsado,;				//USADO
		"",;					//RELACAO
		"",;					//F3
		1,;						//NIVEL
		cReserv,;				//RESERV
		"",;					//CHECK
		"",;					//TRIGGER
		"",;					//PROPRI
		"N",;					//BROWSE
		"A",;					//VISUAL
		"",;					//CONTEXT
		"",;					//OBRIGAT
		"",;					//VLDUSER
		"",;				    //CBOX
		"",;					//CBOX SPA
		"",;					//CBOX ENG
		"",;					//PICTVAR
		"",;					//WHEN
		"",;					//INIBRW
		"",;					//SXG
		"",;					//FOLDER
		"N"})					//PYME 	

//Criacao dos campos do SC2
dbSelectArea("SX3")
SX3->(DbSetOrder(2))

If SX3->(MsSeek("C2_VATU1")) 
	For nI := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(nI))
			cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(nI))
			cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
	Next 							
EndIf	

SX3->(DbSetOrder(1))
SX3->(MsSeek("SC2"+"Z",.T.))
SX3->(dbSkip(-1))
cOrdem  := Soma1(SX3->X3_ORDEM)

//Criacao do Campo C2_PMACNUT
Aadd(aSX3,{"SC2",;		//Arquivo
		cOrdem,;				//Ordem
		"C2_PMACNUT",;			//Campo
		"N",;					//Tipo
		6,;						//Tamanho
		2,;						//Decimal
		"% Macronutr.",;			//Titulo
		"% Macronutr.",;			   		//Titulo SPA
		"% Macronutr.",;			      	//Titulo ENG
		"Perc. de Macronutrientes",; //Descricao
		"Porc. de Macronutrientes",;					//Descricao SPA
		"Perc. of Macronutrient",;					//Descricao ENG
		"@E 999.99",;				    //Picture
		"Positivo()",;	    //VALID
		cUsado,;				//USADO
		"",;					//RELACAO
		"",;					//F3
		1,;						//NIVEL
		cReserv,;				//RESERV
		"",;					//CHECK
		"",;					//TRIGGER
		"",;					//PROPRI
		"N",;					//BROWSE
		"A",;					//VISUAL
		"",;					//CONTEXT
		"",;					//OBRIGAT
		"",;					//VLDUSER
		"",;				    //CBOX
		"",;					//CBOX SPA
		"",;					//CBOX ENG
		"",;					//PICTVAR
		"",;					//WHEN
		"",;					//INIBRW
		"",;					//SXG
		"",;					//FOLDER
		"N"})					//PYME 	

//Criacao do Campo C2_PMICNUT
cOrdem  := Soma1(cOrdem)
Aadd(aSX3,{"SC2",;		//Arquivo
		cOrdem,;				//Ordem
		"C2_PMICNUT",;			//Campo
		"N",;					//Tipo
		6,;						//Tamanho
		2,;						//Decimal
		"% Micronutr.",;				//Titulo
		"% Micronutr.",;			   		//Titulo SPA
		"% Micronutr.",;			      	//Titulo ENG
		"Perc. de Micronutrientes",; //Descricao
		"Porc. de Micronutrientes",;					//Descricao SPA
		"Perc. of Micronutrient",;					//Descricao ENG
		"@E 999.99",;				    //Picture
		"Positivo()",;				    //VALID
		cUsado,;				//USADO
		"",;					//RELACAO
		"",;					//F3
		1,;						//NIVEL
		cReserv,;				//RESERV
		"",;					//CHECK
		"",;					//TRIGGER
		"",;					//PROPRI
		"N",;					//BROWSE
		"A",;					//VISUAL
		"",;					//CONTEXT
		"",;					//OBRIGAT
		"",;					//VLDUSER
		"",;				    //CBOX
		"",;					//CBOX SPA
		"",;					//CBOX ENG
		"",;					//PICTVAR
		"",;					//WHEN
		"",;					//INIBRW
		"",;					//SXG
		"",;					//FOLDER
		"N"})					//PYME 	
		

ProcRegua(Len(aSX3))

SX3->(DbSetOrder(2))	

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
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
			IncProc("Atualizando Dicionario de Dados...") //
		Endif
	EndIf
Next i

Aadd(aHelpPor,"Indica o percentual de macronutrientes ")
Aadd(aHelpPor,"na composição do produto.")

Aadd(aHelpSpa,"Indica el porcentual de macronutrientes ")
Aadd(aHelpSpa,"en la composición del producto.")

Aadd(aHelpEng,"It indicates the percentage of the ")
Aadd(aHelpEng,"macronutrient on the product's composition.")

PutSX1Help("PB1_PMACNUT",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

Aadd(aHelpPor,"Indica o percentual de micronutrientes ")
Aadd(aHelpPor,"na composição do produto.")

Aadd(aHelpSpa,"Indica el porcentual de micronutrientes ")
Aadd(aHelpSpa,"en la composición del producto.")

Aadd(aHelpEng,"It indicates the percentage of the ")
Aadd(aHelpEng,"micronutrient on the product's composition.")

PutSX1Help("PB1_PMICNUT",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

Aadd(aHelpPor,"Indica o percentual de macronutrientes ")
Aadd(aHelpPor,"na composição do produto requisitado para ")
Aadd(aHelpPor,"uma OP. Quando zero, será válido o percent. ")
Aadd(aHelpPor,"do cadastro do produto.")

Aadd(aHelpPor,"Indica el porcentual de macronutrientes en ")
Aadd(aHelpPor,"la composición del producto requisado para ")
Aadd(aHelpPor,"una OP. Cuando cero, será válido el porcentual ")
Aadd(aHelpPor,"del registro del producto.")

Aadd(aHelpPor,"It indicates the percentage of the ")
Aadd(aHelpPor,"macronutrient on the product's composition ")
Aadd(aHelpPor,"wich is requested to a PO. If zero, will be ")
Aadd(aHelpPor,"loaded from the product's file.")

PutSX1Help("PD3_PMACNUT",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

Aadd(aHelpPor,"Indica o percentual de micronutrientes ")
Aadd(aHelpPor,"na composição do produto requisitado para ")
Aadd(aHelpPor,"uma OP. Quando zero, será válido o percent. ")
Aadd(aHelpPor,"do cadastro do produto.")

Aadd(aHelpPor,"Indica el porcentual de micronutrientes en ")
Aadd(aHelpPor,"la composición del producto requisado para ")
Aadd(aHelpPor,"una OP. Cuando cero, será válido el porcentual ")
Aadd(aHelpPor,"del registro del producto.")

Aadd(aHelpPor,"It indicates the percentage of the ")
Aadd(aHelpPor,"micronutrient on the product's composition ")
Aadd(aHelpPor,"wich is requested to a PO. If zero, will be ")
Aadd(aHelpPor,"loaded from the product's file.")

PutSX1Help("PD3_PMICNUT",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

Aadd(aHelpPor,"Indica o percentual de macronutrientes ")
Aadd(aHelpPor,"na composição da OP.")

Aadd(aHelpPor,"Indica el porcentual de macronutrientes en ")
Aadd(aHelpPor,"la composición de la OP.")

Aadd(aHelpPor,"It indicates the percentage of the ")
Aadd(aHelpPor,"macronutrient on the PO's composition.")

PutSX1Help("PC2_PMACNUT",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

Aadd(aHelpPor,"Indica o percentual de micronutrientes ")
Aadd(aHelpPor,"na composição da OP.")

Aadd(aHelpPor,"Indica el porcentual de micronutrientes en ")
Aadd(aHelpPor,"la composición de la OP.")

Aadd(aHelpPor,"It indicates the percentage of the ")
Aadd(aHelpPor,"micronutrient on the PO's composition.")

PutSX1Help("PC2_PMICNUT",aHelpPor,aHelpEng,aHelpSpa,.T.)

If lSX3
	cTexto := OemToAnsi(STR0019)+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PCP                                            ³±±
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
	Aviso(OemToAnsi(STR0002),OemToAnsi(STR0020), { "Ok" }, 2 ) 
EndIf                                 

Return( lOpen ) 