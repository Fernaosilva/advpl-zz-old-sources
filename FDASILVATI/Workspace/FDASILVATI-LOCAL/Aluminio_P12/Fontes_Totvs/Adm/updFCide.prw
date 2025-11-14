#INCLUDE "Protheus.ch"


//UpdFCIDE
//----------------------------------


User Function UpdFCIDE() //Para maiores detalhes sobre o uso deste fonte leia o Boletim
                         //Calculo do SEST/SENAT no Financeiro
cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo("Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atenção")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualização do Dicionário"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| CIDEProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.) , Final("Atualização efetuada!")),oMainWnd:End())
	
Return

//CIDEProc
//---------------------------

Static Function CideProc(lEnd)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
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
			nModulo		 := 22 //SIGAFIN	
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += CideAtSX3()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os parametros.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Parametros...")
			cTexto += CideAtSX6()
			
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
			Next nX		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			
			cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL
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


//CideAtSX3
//-------------------------------


Static Function CideAtSX3()
Local aSX3         := {}
Local aEstrut      := {}
Local i            := 0
Local j            := 0
Local lSX3	       := .F.
Local cTexto       := ''
Local cAlias       := ''
Local cReserv      := ''
Local cUsado       := ''
Local lRet         := .F.
Local cOrdem       := 0
Local nI           := 0

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

dbSelectArea("SX3")
SX3->(DbSetOrder(2))

If SX3->(MsSeek("A2_BAIRRO"))
	For nI := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(nI))
			cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(nI))
			cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
	Next 							
EndIf		

lRet := .F.
SX3->(DbSetOrder(1))
SX3->(MsSeek("SA2"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SA2"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
EndIf
If lRet
	SX3->(DbSetOrder(2))
	If !SX3->(MsSeek("A2_RECCIDE"))
		Aadd(aSX3,{"SA2",;		//Arquivo
			cOrdem,;					//Ordem
			"A2_RECCIDE",;			//Campo
			"C",;						//Tipo
			1,;						//Tamanho
			0,;						//Decimal
			"Recolhe CIDE",;		//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Recolhe CIDE",;		//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",;				   //Picture
			"Vazio() .Or. Pertence('12')",;	//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"1=Sim;2=Não",;				//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME
	Else
		RecLock( "SX3", .F. )
		SX3->X3_USADO	:= cUsado			//USADO
		SX3->X3_RESERV	:= cReserv			//RESERV
		SX3->X3_CBOX	:= "1=Sim;2=Não"	//CBOX
		SX3->X3_VISUAL	:= "A"				//VISUAL
		SX3->X3_CONTEXT	:= "R"				//CONTEXT
		SX3->( MsUnlock() )
	EndIf		
Endif	

lRet := .F.
SX3->(DbSetOrder(1))
SX3->(MsSeek("SE2"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SE2"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
EndIf
If lRet
	SX3->(DbSetOrder(2))
	If !SX3->( MsSeek( "E2_CIDE" ) )
		Aadd(aSX3,{"SE2",;		//Arquivo
			cOrdem,;					//Ordem
			"E2_CIDE",;				//Campo
			"N",;						//Tipo
			14,;						//Tamanho
			2,;						//Decimal
			"CIDE",;    			//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"CIDE",;			//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@E 999,999,999.99",;//Picture
			"Positivo() .And. FA050Cide()",;	//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;						//NIVEL
			cReserv,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"M->E2_MULTNAT != '1'",;//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME 	
	Else
		RecLock( "SX3", .F. )
		SX3->X3_VALID	:= "Positivo() .And. FA050Cide()"	//VALID
		SX3->X3_USADO	:= cUsado		//USADO
		SX3->X3_RESERV	:= cReserv		//RESERV
		SX3->X3_VISUAL	:= "A"			//VISUAL
		SX3->X3_CONTEXT	:= "R"			//CONTEXT
		SX3->X3_WHEN	:= "M->E2_MULTNAT != '1'"	//WHEN
		SX3->( MsUnlock() )
	EndIf
	If !SX3->( MsSeek( "E2_PARCCID" ) )
		cOrdem := Soma1(cOrdem)                     
		Aadd(aSX3,{"SE2",;		//Arquivo
			cOrdem,;					//Ordem
			"E2_PARCCID",;			//Campo
			"C",;						//Tipo
			1,;						//Tamanho
			0,;						//Decimal
			"Parc.CIDE",;			//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Parcela do CIDE",;	//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",;					//Picture
			"",;						//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;						//NIVEL
			cReserv,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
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
			"N"})						//PYME
	Else
		RecLock( "SX3", .F. )
		SX3->X3_USADO	:= cUsado		//USADO
		SX3->X3_RESERV	:= cReserv		//RESERV
		SX3->X3_VISUAL	:= "A"			//VISUAL
		SX3->X3_CONTEXT	:= "R"			//CONTEXT
		SX3->( MsUnlock() )	
	EndIf		
Endif

lRet := .F.
SX3->(DbSetOrder(1))
SX3->(MsSeek("SED"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SED"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
EndIf
If lRet
	SX3->(DbSetOrder(2))
	If !SX3->(MsSeek("ED_CALCCID"))
		Aadd(aSX3,{"SED",;			//Arquivo
			cOrdem,;				//Ordem
			"ED_CALCCID",;			//Campo
			"C",;					//Tipo
			1,;						//Tamanho
			0,;						//Decimal
			"Calc.CIDE",;			//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Calcula CIDE",;		//Descricao
			"",;					//Descricao SPA
			"",;					//Descricao ENG
			"@!",;					//Picture
			"Pertence('SN')",;		//VALID
			cUsado,;				//USADO
			"'N'",;					//RELACAO
			"",;					//F3
			1,;						//NIVEL
			cReserv,;				//RESERV
			"",;					//CHECK
			"",;					//TRIGGER
			"S",;					//PROPRI
			"N",;					//BROWSE
			"A",;					//VISUAL
			"R",;					//CONTEXT
			"",;					//OBRIGAT
			"",;					//VLDUSER
			"S=Sim;N=Não",;	  		//CBOX
			"",;					//CBOX SPA
			"",;					//CBOX ENG
			"",;					//PICTVAR
			"",;					//WHEN
			"",;					//INIBRW
			"",;					//SXG
			"",;					//FOLDER
			"N"})					//PYME 	
	Else
		RecLock( "SX3", .F. )
		SX3->X3_CBOX	:= "S=Sim;N=Não"	//CBOX
		SX3->X3_USADO	:= cUsado			//USADO
		SX3->X3_RESERV	:= cReserv			//RESERV
		SX3->X3_RELACAO	:= "'N'"			//RELACAO
		SX3->X3_VISUAL	:= "A"				//VISUAL
		SX3->X3_CONTEXT	:= "R"				//CONTEXT
		SX3->( MsUnlock() )
	Endif
	
	SX3->(DbSetOrder(2))
	If !SX3->(MsSeek("ED_BASECID"))
		cOrdem := Soma1(cOrdem)
		Aadd(aSX3,{"SED",;		//Arquivo
			cOrdem,;					//Ordem
			"ED_BASECID",;			//Campo
			"N",;						//Tipo
			5,;						//Tamanho
			2,;						//Decimal
			"Base CIDE",;			//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Base Calc. CIDE",;	//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@E 99.99",;			//Picture
			"",;						//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;						//NIVEL
			cReserv,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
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
			"N"})						//PYME 	
	Else
		RecLock( "SX3", .F. )
		SX3->X3_USADO	:= cUsado
		SX3->X3_RESERV	:= cReserv
		SX3->X3_VISUAL	:= "A"
		SX3->X3_CONTEXT	:= "R"
		SX3->( MsUnlock() )
	EndIf		

	SX3->(DbSetOrder(2))
	If !SX3->(MsSeek("ED_PERCCID"))
		cOrdem := Soma1(cOrdem)
		Aadd(aSX3,{"SED",;		//Arquivo
			cOrdem,;					//Ordem
			"ED_PERCCID",;			//Campo
			"N",;						//Tipo
			5,;						//Tamanho
			2,;						//Decimal
			"Porc CIDE",;			//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Porcentagem CIDE",;	//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@E 99.99",;			//Picture
			"",;						//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;						//NIVEL
			cReserv,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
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
			"N"})						//PYME		
	Else
		RecLock("SX3",.F.)
		SX3->X3_USADO	:= cUsado
		SX3->X3_RESERV	:= cReserv
		SX3->X3_VISUAL	:= "A"
		SX3->X3_CONTEXT	:= "R"
		SX3->( MsUnlock() )
	EndIf
Endif

//--------------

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

If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto


//CideAtSX6
//-----------------------


Static Function CideAtSX6()

Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
	"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
	
	aadd(aSX6,{	Space(2),; 													//Filial
		"MV_FORCIDE",;	    													//Variavel
		"C",;																		//Tipo
		"Código do fornecedor padrão dos títulos de CIDE.",;
		"",;
		"",;
		"",;       		
		"",;
		"",;
		"",;
		"",;
		"",;
		"CIDE",;
		"CIDE",;
		"CIDE",;
		"S",;
		"N"})
    
	aadd(aSX6,{	Space(2),; 													//Filial
		"MV_CIDE",;	    														//Variavel
		"C",;																		//Tipo
		"Código da natureza padrão dos títulos de CIDE.",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"CIDE",;
		"CIDE",;
		"CIDE",;
		"S",;
		"N"})
    
	aadd(aSX6,{	Space(2),; 													//Filial
		"MV_RATCIDE",;	    												//Variavel
		"L",;																//Tipo
		"Indica se devera ser efetuado o Rateio do CIDE/",;
		"",;
		"",;
		"SENAT.",;       		
		"",;
		"",;
		"",;
		"",;
		"",;
		"T",;
		"T",;
		"T",;
		"S",;
		"N"})

ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+SPACE(len(X6_FIL) - len(aSX6[i,1])) + aSX6[i,2])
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
			IncProc("Atualizando Parametros...") //
		EndIf
	EndIf
Next i

If lSX6
	cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto


//MyOpenSM0Ex
//----------------------------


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
	Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
EndIf                                 

Return( lOpen ) 
