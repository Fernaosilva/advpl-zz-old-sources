#INCLUDE "UPDLOJ86.ch"
#INCLUDE "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ UPDLOJ86()	 ºAutor  ³MICROSIGA           º Data ³  11/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³UpDate (SIX) Ref. a funcao GrvBatch    	                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
User Function UPDLOJ86() 
Local clMsg := ""

cArqEmp := "SigaMAT.Emp"
__cInterNet := Nil                                               

Private cMessage
Private aArqUpd	 := {}
Private aREOPEN	 := {}
Private oMainWnd

Set Dele On

clMsg += STR0001 //"Este programa tem como objetivo ajustar os dicionários de dados para a "
clMsg += STR0002 //"implementação da melhoria relacionada a função GrvBatch. "

oMainWnd := MSDIALOG():Create()
oMainWnd:cName 		:= "oMainWnd"
oMainWnd:cCaption 	:= STR0003 //"Implementando melhoria no GrvBatch. "
oMainWnd:nLeft 		:= 0
oMainWnd:nTop 		:= 0
oMainWnd:nWidth 	:= 640
oMainWnd:nHeight 	:= 460
oMainWnd:lShowHint 	:= .F.
oMainWnd:lCentered 	:= .T.
oMainWnd:bInit 		:= {|| If( Aviso( STR0004, clMsg, {STR0005, STR0006}, 2 ) == 2 , ( Processa({|lEnd| FProc(@lEnd)} , STR0004 ) , oMainWnd:End() ), ( MsgAlert( STR0007 ), oMainWnd:End() ) ) } //"Atualizador de Base"###"Cancelar"###"Prosseguir"###"Atualizador de Base"###"Operação cancelada!"

oMainWnd:Activate()
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ FProc(lEnd) 	 ºAutor  ³MICROSIGA           º Data ³  11/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Chama rotinas de atualização das tabelas SX.            		   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function FProc(lEnd)
Local clTexto    	:= '' 		// Exibira o log ao final do processo
Local clMask     	:= STR0008 	// "Arquivos Texto (*.TXT) |*.txt|"
Local nlI        	:= 0        // Contador para laco
Local alRecnoSM0 	:= {}		// Controle dos Recnos do SM0
Local llOpen     	:= .F. 		// Retorna se conseguiu acesso exclusivo a base de dados
Local nX			:= 0		// Variavel de for
Local cTexto        := ""       // Mensagem de label

/********************************************************************************************
Inicia o processamento.
********************************************************************************************/
IncProc(STR0009) //"Verificando integridade dos dicionários...."
Conout(STR0009) //"Verificando integridade dos dicionários...."

If (llOpen := MyOpenSm0Ex())

	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If ( nlI := Ascan( alRecnoSM0, {|x| x[2] == M0_CODIGO} ) ) == 0 //--So adiciona no alRecnoSM0 se a empresa for diferente
			aAdd(alRecnoSM0,{Recno(),M0_CODIGO,{}})
			nlI := Len(alRecnoSM0)
		EndIf			
		aAdd( alRecnoSM0[nlI,3], SM0->M0_CODFIL )			
		dbSkip()
	EndDo	
		
	If llOpen
		For nlI := 1 To Len(alRecnoSM0)
						
			SM0->(dbGoto(alRecnoSM0[nlI,1]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			lMsFinalAuto := .F.

			clTexto += Replicate("-",128)+CHR(13)+CHR(10)
			clTexto += STR0010+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(nlI)
			IncProc(STR0010+SM0->M0_CODIGO+SM0->M0_NOME)			 //"Empresa : "

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Limpa chaves unicas e indices para atualização qdo necessario       |      
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0011) //"Início - Verificando chaves primárias e índices..."
			Conout( dtoc( Date() )+" "+Time()+" "+STR0011)			 //"Início - Verificando chaves primárias e índices..."
			clTexto += STR0012+CHR(13)+CHR(10) //"Verificando chaves primárias e índices..."
							
			GACLimpaSX()  
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0013) //"Fim - Verificando chaves primárias e índices..."
			Conout( dtoc( Date() )+" "+Time()+" "+STR0013)	 //"Fim - Verificando chaves primárias e índices..."
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o parametro.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0014) //"Inicio - parâmetros"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0014) //"Inicio - parâmetros"
			clTexto += STR0015+CHR(13)+CHR(10) //"Analisando arquivos de parametros. "
			
			AtuSX6()
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0016) //"Fim - índices"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0016) //"Fim - índices"

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os campos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0017) //"Início - campos"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0017) //"Início - campos"
			clTexto += STR0018+CHR(13)+CHR(10) //"Analisando arquivos de campos. "
			
			AtuSX3()
			
			IncProc( dtoc( Date() )+" "+Time()+" "+STR0019) //"Fim - campos"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0019) //"Fim - campos"

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Executa funcoes de acesso a estrutura do Banco de Dados³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc( dtoc( Date() )+" "+Time()+" "+ STR0036 +aArqUpd[nx])	// "Inicio Atualizando Estruturas "
				Conout( dtoc( Date() )+" "+Time()+" "+ STR0036 +aArqUpd[nx])		// "Inicio Atualizando Estruturas "
				cTexto += STR0037 +aArqUpd[nx]+"]"+CHR(13)+CHR(10)					// "Atualizando estruturas. Aguarde... ["
				If Select(aArqUpd[nx])>0
					DbSelectArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					// "Atencao!", "Ocorreu um erro desconhecido durante a atualizacao da tabela : ", ". Verifique a integridade do dicionario e da tabela.", "Continuar"
					Aviso(STR0038, STR0039 + aArqUpd[nx] + STR0040 ,{STR0041},2)
					cTexto += STR0039 +aArqUpd[nx] +CHR(13)+CHR(10)				// "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
				EndIf
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0042 + aArqUpd[nx])		// "Fim Atualizando Estruturas "
				Conout( dtoc( Date() )+" "+Time()+" "+STR0042 + aArqUpd[nx])			// "Fim Atualizando Estruturas "
			Next nX
				
			RpcClearEnv()
			If !( llOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nlI 
		   
		If llOpen                                                                                      

			IncProc( dtoc( Date() )+" "+Time()+" "+STR0020 ) //"Atualização Concluída."
			Conout( dtoc( Date() )+" "+Time()+" "+STR0020 ) //"Atualização Concluída."
			
			clTexto := STR0021+CHR(13)+CHR(10)+clTexto //"Log da Atualização "
			__clFileLog := MemoWrite(Criatrab(,.f.)+".LOG",clTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0022 From 3,0 to 340,417 PIXEL //"Atualizacao Concluída."
				@ 5,5 GET oMemo  VAR clTexto MEMO SIZE 200,145 OF oDlg PIXEL
				oMemo:bRClicked := {||AllwaysTrue()}
				oMemo:oFont		:=oFont
			
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga

			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (clFile:=cGetFile(clMask,""),If(clFile="",.t.,MemoWrite(clFile,clTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."

			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf
	EndIf			
EndIf
	 	
Return(.T.) 
            

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ModAtuSX6 ³ Autor ³  Vendas e CRM    		³ Data ³09/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDLOJ86				                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/     

Static Function AtuSX6()

Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cAlias := ''

aEstrut:= {	"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
			"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

AADD(aSx6,{	Space(FWGETTAMFILIAL),"MV_LJIMPGF","L",;
			STR0023,; //"Imprime Garantia Estendida"
			STR0023,;
			STR0023,;
			"","","","","","",".T.",".T.",".T.","S","S"})
			
			
DbSelectArea("SX6")
DbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			If !(aSX6[i,2]$cAlias)
				If lSx6
					cAlias += " / "
				EndIf
				cAlias += aSX6[i,2]
			EndIf
			lSX6	:= .T.
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
		EndIf
	EndIf
Next i

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AtuSX3() 	 ºAutor  ³MICROSIGA           º Data ³  21/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza Campos(SX3)				   						 	   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³UpDate                                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function AtuSX3()
	
	
	Local alSX3          := {}				//Array com os campos das tabelas
	Local alEstrut       := {}              //Array com a estrutura da tabela SX3
	Local alPHelpPor	 := {} 
	Local alPHelpEng	 := {} 
	Local alPHelpSpa	 := {}
	Local alArqUpd	 	 := {} 
	Local nlI            := 0				//Laco para contador
	Local nlJ            := 0				//Laco para contador
	Local llSX3	         := .F.             //Indica se houve atualizacao
	Local cAlias         := ""				//String para utilizacao do noem da tabela
	Local clUsadoKey	 := ""				//String que servira para cadastrar um campo como "USADO" em campos chave
	Local clReservKey	 := ""				//String que servira para cadastrar um campo como "Reservado" em campos chave
	Local clUsadoObr	 := ""				//String que servira para cadastrar um campo como "USADO" em campos obrigatorios
	Local clReservObr	 := ""				//String que servira para cadastrar um campo como "Reservado" em campos obrigatorios
	Local clUsadoOpc	 := ""				//String que servira para cadastrar um campo como "USADO" em campos opcionais
	Local clReservOpc	 := ""				//String que servira para cadastrar um campo como "Reservado" em campos opcionais
	Local clUsadoNao	 := ""				//String que servira para cadastrar um campo como "USADO" em campos fora de uso
	Local clReservNao	 := ""				//String que servira para cadastrar um campo como "Reservado" em campos fora de uso
	
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
		
	alEstrut:= { "X3_ARQUIVO",	"X3_ORDEM"  ,	"X3_CAMPO"  ,	"X3_TIPO"   ,	"X3_TAMANHO",	"X3_DECIMAL",	"X3_TITULO" ,	"X3_TITSPA" ,	"X3_TITENG" ,;
				"X3_DESCRIC",	"X3_DESCSPA",	"X3_DESCENG",	"X3_PICTURE",	"X3_VALID"  ,	"X3_USADO"  ,	"X3_RELACAO",	"X3_F3"     ,	"X3_NIVEL"  ,;
				"X3_RESERV" ,	"X3_CHECK"  ,	"X3_TRIGGER",	"X3_PROPRI" ,	"X3_BROWSE" ,	"X3_VISUAL" ,	"X3_CONTEXT",	"X3_OBRIGAT",	"X3_VLDUSER",;
				"X3_CBOX"   ,	"X3_CBOXSPA",	"X3_CBOXENG",	"X3_PICTVAR",	"X3_WHEN"   ,	"X3_INIBRW" ,	"X3_GRPSXG" ,	"X3_FOLDER" ,	"X3_PYME"}

	aAdd(alSX3,{	"SB0"					,;		//X3_ARQUIVO
			"31"					,;		//X3_ORDEM
			"B0_DIASGAR"				,;		//X3_CAMPO
			"N"					,;		//X3_TIPO
			5            				,;		//X3_TAMANHO
			0					,;		//X3_DECIMAL
			STR0024			   		,; 		//X3_TITULO //"Dias Garanti"
			STR0024					,;  		//X3_TITSPA //"Dias Garanti"
			STR0024					,;      	//X3_TITENG //"Dias Garanti"
			STR0025   				,;	   	//X3_DESCRIC //"Dias de Garantia Estendida"
			STR0025 				,;		//X3_DESCSPA //"Dias de Garantia Estendida"
			STR0025 				,;		//X3_DESCENG //"Dias de Garantia Estendida"
			"@E 99,999"				,;		//X3_PICTURE
			""					,;		//X3_VALID
			"€€€€€€€€€€€€€€ "	,;		//X3_USADO
			""					,;		//X3_RELACAO
			""					,;		//X3_F3
			1					,;		//X3_NIVEL
			""				   	,;		//X3_RESERV
			""					,;		//X3_CHECK
			""					,;      //X3_TRIGGER
			"S"					,;      //X3_PROPRI
			"S"					,;      //X3_BROWSE
			"A"					,;		//X3_VISUAL
			""					,;      //X3_CONTEXT
			""					,;      //X3_OBRIGAT
			""					,;		//X3_VLDUSER
			""					,;      //X3_CBOX
			""					,;      //X3_CBOXSPA
			""					,;		//X3_CBOXENG
			""					,;      //X3_PICTVAR
			""					,;		//X3_WHEN
			""					,;      //X3_INIBRW
			""					,;      //X3_GRPSXG
			""					,;      //X3_FOLDER
			""					})		//X3_PYME
				            		          
	AADD(alPHelpPor,STR0026) //"Informa os dias de Garantia "
	AADD(alPHelpPor,STR0027) //"Estendida do Produto."

	AAdd(alPHelpSpa,STR0026) //"Informa os dias de Garantia "
	AAdd(alPHelpSpa,STR0027) //"Estendida do Produto."
	
	AAdd(alPHelpEng,STR0026) //"Informa os dias de Garantia "
	AAdd(alPHelpEng,STR0027) //"Estendida do Produto."
	
	PutHelp("B0_DIASGAR",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
	alPHelpPor := {}  
		
	aAdd(alSX3,{"SBI"					,;		//X3_ARQUIVO
		"ZZ"						,;		//X3_ORDEM
		"BI_DIASGAR"					,;		//X3_CAMPO
		"N"						,;		//X3_TIPO
		5            					,;		//X3_TAMANHO
		0						,;		//X3_DECIMAL
		STR0028			   			,; 		//X3_TITULO //"Dias Garanti"
		STR0028						,;  		//X3_TITSPA //"Dias Garanti"
		STR0028						,;      	//X3_TITENG //"Dias Garanti"
		STR0029   					,;	   	//X3_DESCRIC //"Dias de Garantia Estendida"
		STR0029 					,;		//X3_DESCSPA //"Dias de Garantia Estendida"
		STR0029 					,;		//X3_DESCENG //"Dias de Garantia Estendida"
		"@E 99,999"					,;		//X3_PICTURE
		""						,;		//X3_VALID
		"€€€€€€€€€€€€€€ "			,;		//X3_USADO
		""						,;		//X3_RELACAO
		""						,;		//X3_F3
		1						,;		//X3_NIVEL
		""				   	   	,;		//X3_RESERV
		""						,;		//X3_CHECK
		""						,;      	//X3_TRIGGER
		"S"						,;      	//X3_PROPRI
		"S"						,;      	//X3_BROWSE
		"A"						,;		//X3_VISUAL
		""						,;      	//X3_CONTEXT
		""						,;      	//X3_OBRIGAT
		""						,;		//X3_VLDUSER
		""						,;      	//X3_CBOX
		""						,;      	//X3_CBOXSPA
		""						,;		//X3_CBOXENG
		""						,;      	//X3_PICTVAR
		""						,;		//X3_WHEN
		""						,;      	//X3_INIBRW
		""						,;      	//X3_GRPSXG
		""						,;      	//X3_FOLDER
		""						})		//X3_PYME    
		          		         
	AADD(alPHelpPor,STR0026) //"Informa os dias de Garantia "
	AADD(alPHelpPor,STR0027) //"Estendida do Produto."

	AAdd(alPHelpSpa,STR0026) //"Informa os dias de Garantia "
	AAdd(alPHelpSpa,STR0027) //"Estendida do Produto."
	
	AAdd(alPHelpEng,STR0026) //"Informa os dias de Garantia "
	AAdd(alPHelpEng,STR0027) //"Estendida do Produto."
	
	PutHelp("BI_DIASGAR",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
	alPHelpPor := {}
	
	aAdd(alSX3,{"SL2"					,;		//X3_ARQUIVO
		"ZZ"						,;		//X3_ORDEM
		"L2_VLGAPRO"					,;		//X3_CAMPO
		"N"						,;		//X3_TIPO
		5            					,;		//X3_TAMANHO
		0						,;		//X3_DECIMAL
		STR0030			   			,; 		//X3_TITULO //"Vld Produto"
		STR0030						,;  		//X3_TITSPA //"Vld Produto"
		STR0030						,;      	//X3_TITENG //"Vld Produto"
		STR0031   					,;	   	//X3_DESCRIC //"Validade Garantia Estendi"
		STR0031 					,;		//X3_DESCSPA //"Validade Garantia Estendi"
		STR0031 					,;		//X3_DESCENG //"Validade Garantia Estendi"
		"@E 99999"					,;		//X3_PICTURE
		""						,;		//X3_VALID
		"€€€€€€€€€€€€€€ "			,;		//X3_USADO
		""						,;		//X3_RELACAO
		""						,;		//X3_F3
		1						,;		//X3_NIVEL
		""				   	   	,;		//X3_RESERV
		""						,;		//X3_CHECK
		""						,;      	//X3_TRIGGER
		"S"						,;      	//X3_PROPRI
		"S"						,;      	//X3_BROWSE
		"A"						,;		//X3_VISUAL
		""						,;      	//X3_CONTEXT
		""						,;      	//X3_OBRIGAT
		""						,;		//X3_VLDUSER
		""						,;      	//X3_CBOX
		""						,;      	//X3_CBOXSPA
		""						,;		//X3_CBOXENG
		""						,;      	//X3_PICTVAR
		""						,;		//X3_WHEN
		""						,;      	//X3_INIBRW
		""						,;      	//X3_GRPSXG
		""						,;      	//X3_FOLDER
		""						})		//X3_PYME    
		          		         
	AADD(alPHelpPor,STR0032) //"Grava Validade da Garantia Estendida"
	AADD(alPHelpPor,STR0033) //"cadastrada no Produto no momento da Venda."

	AAdd(alPHelpSpa,STR0032) //"Grava Validade da Garantia Estendida"
	AAdd(alPHelpSpa,STR0033) //"cadastrada no Produto no momento da Venda."
	
	AAdd(alPHelpEng,STR0032) //"Grava Validade da Garantia Estendida"
	AAdd(alPHelpEng,STR0033) //"cadastrada no Produto no momento da Venda."
	
	PutHelp("L2_VLGAPRO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
	alPHelpPor := {}
	
	aAdd(alSX3,{"SLR"					,;		//X3_ARQUIVO
		"ZZ"						,;		//X3_ORDEM
		"LR_VLGAPRO"					,;		//X3_CAMPO
		"N"						,;		//X3_TIPO
		5            					,;		//X3_TAMANHO
		0						,;		//X3_DECIMAL
		STR0030			   			,; 		//X3_TITULO //"Vld Produto"
		STR0030						,;  		//X3_TITSPA //"Vld Produto"
		STR0030						,;      	//X3_TITENG //"Vld Produto"
		STR0031   					,;	   	//X3_DESCRIC //"Validade Garantia Estendi"
		STR0031 					,;		//X3_DESCSPA //"Validade Garantia Estendi"
		STR0031 					,;		//X3_DESCENG //"Validade Garantia Estendi"
		"@E 99999"					,;		//X3_PICTURE
		""						,;		//X3_VALID
		"€€€€€€€€€€€€€€ "			,;		//X3_USADO
		""						,;		//X3_RELACAO
		""						,;		//X3_F3
		1						,;		//X3_NIVEL
		""				   	   	,;		//X3_RESERV
		""						,;		//X3_CHECK
		""						,;      	//X3_TRIGGER
		"S"						,;      	//X3_PROPRI
		"S"						,;      	//X3_BROWSE
		"A"						,;		//X3_VISUAL
		""						,;      	//X3_CONTEXT
		""						,;      	//X3_OBRIGAT
		""						,;		//X3_VLDUSER
		""						,;      	//X3_CBOX
		""						,;      	//X3_CBOXSPA
		""						,;		//X3_CBOXENG
		""						,;      	//X3_PICTVAR
		""						,;		//X3_WHEN
		""						,;      	//X3_INIBRW
		""						,;      	//X3_GRPSXG
		""						,;      	//X3_FOLDER
		""						})		//X3_PYME    
		          		         
	AADD(alPHelpPor,STR0032) //"Grava Validade da Garantia Estendida"
	AADD(alPHelpPor,STR0033) //"cadastrada no Produto no momento da Venda."

	AAdd(alPHelpSpa,STR0032) //"Grava Validade da Garantia Estendida"
	AAdd(alPHelpSpa,STR0033) //"cadastrada no Produto no momento da Venda."
	
	AAdd(alPHelpEng,STR0032) //"Grava Validade da Garantia Estendida"
	AAdd(alPHelpEng,STR0033) //"cadastrada no Produto no momento da Venda."
	
	PutHelp("LR_VLGAPRO",alPHelpPor,alPHelpEng,alPHelpSpa,.T.)
	alPHelpPor := {}	
					                                                  
	SX3->(DbSetOrder(2))	
	
	For nlI := 1 To Len(alSX3)
		If !Empty(alSX3[nlI][1])
			If !dbSeek(Padr(alSX3[nlI,3],10),.F.)
				llSX3	:= .T.
				
				aAdd(aArqUpd,alSX3[nlI,1])
				
				If !(alSX3[nlI,1]$cAlias)
					cAlias += alSX3[nlI,1]+"/"
					if aScan(alArqUpd, alSX3[nlI,1] ) == 0
						aAdd(alArqUpd,alSX3[nlI,1])
					endif
				EndIf
				RecLock("SX3",.T.)
				For nlJ :=1 To Len(alSX3[nlI])
					If FieldPos(alEstrut[nlJ])>0 .AND. alSX3[nlI,nlJ] != NIL
						FieldPut(FieldPos(alEstrut[nlJ]),alSX3[nlI,nlJ])
					EndIf
				Next nlJ
				MsUnLock()
			Endif
		EndIf
	Next nlI 
			       
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    |MyOpenSM0Ex    ºAutor  ³MICROSIGA           º Data ³  11/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua a abertura do SM0 exclusivo   						       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function MyOpenSM0Ex()
Local llOpen := .F. 
Local nLoop := 0 

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 	
	If !Empty( Select( "SM0" ) ) 
		llOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep(500) 
Next nLoop

If !llOpen
	Aviso( STR0034, STR0035, { "Ok" }, 2 )  //"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf
	
Return(llOpen)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GACLimpaSX     ºAutor  ³MICROSIGA           º Data ³  11/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inicialmente apaga registros já criados em caso de reproc.	   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function GACLimpaSX()  
Local nlI		:= 0		//Contador de Laço
Local alDelSIX	:= {}		//Alias de tabela para remocao de índices

SIX->( dbSetOrder(1) )
For nlI := 1 to len( alDelSIX )
	If SIX->( dbSeek( alDelSIX[nlI] ) )
		RecLock( "SIX", .F. )
		SIX->( dbDelete() )
		SIX->( msUnlock() )
	EndIf
Next nlI

Return Nil    



