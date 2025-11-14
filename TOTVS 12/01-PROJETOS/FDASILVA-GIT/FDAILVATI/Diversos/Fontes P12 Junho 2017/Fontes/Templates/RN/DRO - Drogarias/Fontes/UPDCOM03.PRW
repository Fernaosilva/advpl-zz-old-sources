
#INCLUDE "PROTHEUS.CH"   
#INCLUDE "updcom03.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³UPDCOM03	 ³Autor  ³ Vendas Cliente       ³ Data ³ 13/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria os campos paraa tabela AIE e o Campo para a tabela    ³±±
±±           ³ SA5 para o Template de Drogaria          				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA / SIGAFRT                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/   

User Function updcom03()
Local cMsg 		:= ""			// Mensagem de abertura do update

cArqEmp := "SIGAMAT.emp" 
__cInterNet := NIL

Private cMessage	:= ""	
Private aArqUpd		:= {}
Private aREOPEN		:= {}
Private oMainWnd

Set Delete On

cMsg += STR0001			// "Este programa tem como objetivo ajustar os dicionários de dados em função do BOPS 147220. "
cMsg += STR0002			// "Esta rotina deve ser processada em modo exclusivo! "
cMsg += STR0003			// "Faça um backup dos dicionários e base de dados antes do processamento!"

oMainWnd 			:= MSDIALOG():Create()
oMainWnd:cName		:= "oMainWnd"
oMainWnd:cCaption	:= STR0004		// "BOPS 147220"
oMainWnd:nLeft 		:= 0
oMainWnd:nTop 		:= 0
oMainWnd:nWidth 	:= 640
oMainWnd:nHeight 	:= 460
oMainWnd:lShowHint 	:= .F.
oMainWnd:lCentered 	:= .T.
oMainWnd:bInit := {|| If( Aviso( STR0005 , cMsg, { STR0006, STR0007 }, 2 ) == 2 , ;		// "Atualizador de Base", "Cancelar", "Prosseguir"   
								( Processa({|lEnd| ModProc(@lEnd)} , STR0005 ), oMainWnd:End() ), ;		// "Atualizador de Base"
								( MsgAlert( STR0008 ), oMainWnd:End() ) ) }		// "Operaçao cancelada!"

oMainWnd:Activate()
	
Return (NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ModProc    ³Autor  ³ Vendas Cliente       ³ Data ³ 13/12/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada para a criacao dos dicionarios para todas as       ³±±
±±³          ³ empresas e filiais                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 

Static Function ModProc(lEnd)
Local cTexto    := '' 				// Exibira o log ao final do processo
Local cFile     :="" 				// Nome do arquivo, caso o usuario deseje salvar o log das operacoes
Local cMask     := STR0009 			// "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0				// Contador para laco
Local nX        := 0	            // Contador para laco
Local aRecnoSM0 := {}			
Local lOpen     := .F. 				// Retorna se conseguiu acesso exclusivo a base de dados

/********************************************************************************************
Inicia o processamento.
********************************************************************************************/
IncProc( STR0010 )			// "Verificando integridade dos dicionários..."
Conout( STR0010 )			// "Verificando integridade dos dicionários..."

If ( lOpen := MyOpenSm0Ex() )

	DbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If ( nI := Ascan( aRecnoSM0, {|x| x[2] == M0_CODIGO} ) ) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			aAdd(aRecnoSM0,{Recno(),M0_CODIGO,{}})
			nI := Len(aRecnoSM0)
		EndIf
		
		aAdd( aRecnoSM0[nI,3], SM0->M0_CODFIL )
		
		dbSkip()
	EndDo	
		
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(3) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			lMsFinalAuto := .F.


			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0011 +SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)		// "Empresa : "

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(nI)
			IncProc( STR0011 +SM0->M0_CODIGO+SM0->M0_NOME )					// "Empresa : "


			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+ STR0012 )			// "Inicio - Dicionario de Dados"
			Conout( dtoc( Date() )+" "+Time()+" "+STR0012)		  		// "Inicio - Dicionario de Dados"
			cTexto += STR0013 +CHR(13)+CHR(10)							// "Analisando Dicionario de Dados..."
			ModAtuSX3()
			IncProc( dtoc( Date() )+" "+Time()+" "+ STR0014 )			// "Fim - Dicionario de Dados"      
			Conout( dtoc( Date() )+" "+Time()+" "+ STR0014 )			// "Fim - Dicionario de Dados" 			

			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc( dtoc( Date() )+" "+Time()+" "+ STR0015 +aArqUpd[nx])	// "Inicio Atualizando Estruturas "
				Conout( dtoc( Date() )+" "+Time()+" "+ STR0015 +aArqUpd[nx])		// "Inicio Atualizando Estruturas "
				cTexto += STR0016 +aArqUpd[nx]+"]"+CHR(13)+CHR(10)					// "Atualizando estruturas. Aguarde... ["
				If Select(aArqUpd[nx])>0
					DbSelectArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					// "Atencao!", "Ocorreu um erro desconhecido durante a atualizacao da tabela : ", ". Verifique a integridade do dicionario e da tabela.", "Continuar"
					Aviso(STR0017, STR0018 + aArqUpd[nx] + STR0019 ,{STR0020},2)
					cTexto += STR0021 +aArqUpd[nx] +CHR(13)+CHR(10)				// "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
				EndIf
				IncProc( dtoc( Date() )+" "+Time()+" "+STR0022 +aArqUpd[nx])		// "Fim Atualizando Estruturas "
				Conout( dtoc( Date() )+" "+Time()+" "+STR0022+aArqUpd[nx])			// "Fim Atualizando Estruturas "
			Next nX

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Chamar o alias de todas as tabelas alteradas para forçar a criação  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( dtoc( Date() )+" "+Time()+" "+ STR0023 )			// "Inicio - Abrindo Tabelas"
			Conout( dtoc( Date() )+" "+Time()+" "+ STR0023 )			// "Inicio - Abrindo Tabelas"
			IncProc( dtoc( Date() )+" "+Time()+" "+ STR0024 )   		// "Fim - Abrindo Tabelas"
			Conout( dtoc( Date() )+" "+Time()+" "+ STR0024 ) 			// "Fim - Abrindo Tabelas"
			
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			IncProc( dtoc( Date() )+" "+Time()+" "+ STR0025 ) 		// "Atualização Concluída." 
			Conout( dtoc( Date() )+" "+Time()+" "+ STR0025 ) 	   		// "Atualização Concluída." 
			
			cTexto := STR0026 +CHR(13)+CHR(10)+cTexto					// "Log da Atualização "
			__cFileLog := MemoWrite(Criatrab(,.F.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0027  From 3,0 to 340,417 PIXEL		// "Atualizacao Concluída."
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf
	EndIf
EndIf 	

Return (.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MyOpenSM0Ex³Autor  ³ Vendas Cliente       ³ Data ³ 13/12/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a manutenção da tabela SX3                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 

Static Function ModAtuSX3()
Local nI        := 0    	//Controle de loop
Local nJ		:= 0		//Controle de loop
Local aSX3      := {}		//Array com os campos a incluir no SX3
Local aEstrut:= { 	"X3_ARQUIVO",	"X3_ORDEM",		"X3_CAMPO",		"X3_TIPO"   ,;
					"X3_TAMANHO",	"X3_DECIMAL",	"X3_TITULO",	"X3_TITSPA",;
					"X3_TITENG" ,	"X3_DESCRIC",	"X3_DESCSPA",	"X3_DESCENG",;
					"X3_PICTURE",	"X3_VALID"  ,	"X3_USADO"  ,	"X3_RELACAO",;
					"X3_F3"     ,	"X3_NIVEL"  ,	"X3_RESERV" ,	"X3_CHECK"  ,;
					"X3_TRIGGER",	"X3_PROPRI" ,	"X3_BROWSE" ,	"X3_VISUAL" ,;
					"X3_CONTEXT",	"X3_OBRIGAT",	"X3_VLDUSER",	"X3_CBOX"   ,;
					"X3_CBOXSPA",	"X3_CBOXENG",	"X3_PICTVAR",	"X3_WHEN"   ,;
					"X3_INIBRW" ,	"X3_GRPSXG" ,	"X3_FOLDER",	"X3_PYME"}

aSX3 := TabelaSX3()

ProcRegua(Len(aSX3))
	
SX3->(DbSetOrder(2))
	
For nI := 1 To Len(aSX3)
	If !Empty(aSX3[nI][1])
		If !DbSeek(aSX3[nI,3])
			lSX3	:= .T.
			RecLock("SX3",.T.)     
			Conout(cValtochar(nI) )
			aAdd(aArqUpd,aSX3[nI,1])
			
			For nJ := 1 To Len(aSX3[nI])
				If ColumnPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] <> NIL
					FieldPut(ColumnPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf
			Next nJ
			DbCommit()
			MsUnLock()
			IncProc()
		Endif
	EndIf
Next nI

Return (Nil)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MyOpenSM0Ex³Autor  ³ Vendas Cliente       ³ Data ³ 13/12/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/   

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
	Aviso( STR0017 , STR0028 , { STR0029  }, 2 )		// "Atencao !","Nao foi possivel a abertura da tabela de empresas de forma exclusiva !",ok 
EndIf

Return (lOpen)      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TabelaSX3  ³ Autor ³Venda Cliente         ³ Data ³23/06/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta o array para com os campos para serem inseridos no SX3³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao COM                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

static Function TabelaSX3()          
Local aSX3 := {}  
Local nOrdem	:= 0		//Ordem para a tabela
Local cUsadoNao	:= ""		//Valor para o X3_USADO de campos fora de uso
Local cUsadoOpc	:= ""		//Valor para o X3_USADO de campos opcionais
Local cUsadoObr	:= ""		//Valor para o X3_USADO de campos obrigatorios
Local cUsadoKey	:= ""		//Valor para o X3_USADO de campos chave (nao podem ser alterados)
Local cReservNao:= ""		//Valor para o X3_RESERV de campos fora de uso
Local cReservOpc:= ""		//Valor para o X3_RESERV de campos opcionais
Local cReservObr:= ""		//Valor para o X3_RESERV de campos obrigatorios
Local cReservKey:= ""		//Valor para o X3_RESERV de campos chave (nao podem ser alterados)
Local cOrdem    := ""					             

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo valores para USADO e RESERV           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSetOrder(2) )
SX3->( dbSeek( "A1_COD" ) )
cUsadoKey	:= SX3->X3_USADO
cReservKey	:= SX3->X3_RESERV

SX3->( dbSeek( "A1_NOME" ) )
cUsadoObr	:= SX3->X3_USADO
cReservObr	:= SX3->X3_RESERV

SX3->( dbSeek( "A1_INSCRM" ) )
cUsadoOpc	:= SX3->X3_USADO
cReservOpc	:= SX3->X3_RESERV

SX3->( dbSeek( "A1_FILIAL" ) )
cUsadoNao	:= SX3->X3_USADO
cReservNao	:= SX3->X3_RESERV


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a ordem da Tabela AIE                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("AIE"+"Z",.T.))
SX3->(DbSkip(-1) )
If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "AIE"
	nOrdem  := Val(SX3->X3_ORDEM)
EndIf 

      //    "X3_ARQUIVO"       ,"X3_ORDEM"  	           ,"X3_CAMPO"                 ,"X3_TIPO"   	         ,"X3_TAMANHO"	  ,"X3_DECIMAL"	      ,"X3_TITULO" 	     ,"X3_TITSPA" 	  ,"X3_TITENG"     ,;
	  //    "X3_DESCRIC"	   ,"X3_DESCSPA"	           ,"X3_DESCENG"	           ,"X3_PICTURE"	         ,"X3_VALID"  	  ,"X3_USADO"  	      ,"X3_RELACAO"	     ,"X3_F3"     	  ,"X3_NIVEL"      ,;
      //    "X3_RESERV" 	   ,"X3_CHECK"  	           ,"X3_TRIGGER"	           ,"X3_PROPRI" 	         ,"X3_BROWSE" 	  ,"X3_VISUAL" 	      ,"X3_CONTEXT"	     ,"X3_OBRIGAT"	  ,"X3_VLDUSER"    ,;
      //    "X3_CBOX"   	   ,"X3_CBOXSPA"	           ,"X3_CBOXENG"	           ,"X3_PICTVAR"	         ,"X3_WHEN"   	  ,"X3_INIBRW" 	      ,"X3_GRPSXG" 	     ,"X3_FOLDER"	  , "X3_PYME"       }


	nOrdem ++  // 1
    cOrdem := cValToChar(nOrdem )  
    Aadd(aSX3, {"AIE"		   ,cOrdem                     ,"AIE_DESPRO"               ,"C"                    ,30               ,0                  ,"Descricao  "     ,"Descripcion"   ,"Descripcion  " ,;
    "Descricao      "          ,"Descripcion       "       ,"Descripcion "             ,"'@!'"                 ,""               ,cUsadoOpc          ,""                ,""              ,1               ,;
    cReservOpc                 ,""                         ,""                         ,"T"                    ,"N"              ,"V"                ,""                ,""              ,""              ,;
    ""                         ,""                         ,""                         ,""                     ,""               ,""                 ,""                ,""              ,"N"       }      )    
    nOrdem ++   // 2
	cOrdem := cValToChar(nOrdem ) 
    Aadd(aSX3, {"AIE" 		   ,cOrdem                     ,"AIE_NECESC"               ,"N"                    ,12    		      ,2                  ,"Necess. Calc"	 ,"Necess. Calc" ,"Necess. Calc"   ,;
    "Necessidade Calculada"    ,"Necessidade Calculada"    ,"Necessidade Calculada"    ,"'@E 999,999,999.99'"  ,""               ,cUsadoOpc          ,""                ,""             ,1                ,;
    cReservOpc                 ,""                         ,""                         ,"T"                    ,"N"              ,"V"                ,"R"               ,""             ,""               ,;
    ""                         ,""                         ,""                         ,""                     ,""               ,""                 ,""                ,""             ,"N"      }        )
    nOrdem ++    // 3
	cOrdem := cValToChar(nOrdem )   
    Aadd(aSX3, {"AIE"	       ,cOrdem                     ,"AIE_NECESD"               ,"N"                    ,12               ,2                  ,"Necess. Digi"    ,"Necess. Digi" ,"Necess. Digi"   ,;
    "Necessidade Digitada"     ,"Necessidade Digitada"     ,"Necessidade Digitada"     ,"'@E 999,999,999.99'"  ,""               ,cUsadoOpc          ,""                ,""             ,1                ,;
    cReservOpc                 ,""                         ,""                         ,"T"                    ,"N"              ,""                 ,""                ,""             ,""               ,;
    ""                         ,""                         ,""                         ,""                     ,""               ,""                 ,""                ,""             ,"N"      }        )
    nOrdem ++    // 4
	cOrdem := cValToChar(nOrdem )  
    Aadd(aSX3, {"AIE" 	       ,cOrdem                     ,"AIE_DTPROC"               ,"D"                    ,8                ,0                  ,"Dt. Proc."       ,"Dt. Proc."    ,"Dt. Proc."      ,;
    "Data do Processamento"    ,"Data do Processamento"    ,"Data do Processamento"    ,""                     ,""               ,cUsadoOpc          ,""                ,""             ,1                ,;
    cReservOpc                 ,""                         ,""                         ,"T"                    ,"N"              ,"V"                ,""                ,""             ,""               ,;
    ""                         ,""                         ,""                         ,""                     ,""               ,""                 ,""                ,""             ,"N"      }        )
    nOrdem ++   // 5
	cOrdem := cValToChar(nOrdem )     
    Aadd(aSX3, {"AIE"   	   ,cOrdem                     ,"AIE_PE"                   ,"N"                   ,5                 ,0                  ,"Entrega"         ,"Entrega"      ,"Entrega"        ,;
    "Prazo de Entrega"         ,"Prazo de Entrega"         ,"Prazo de Entrega"         ,"'@E 99999'"          ,""                ,cUsadoOpc          ,""                ,""             ,1  	  	       ,;
    cReservOpc                 ,""                         ,""                         ,"T"                   ,"N"               ,"V"                ,""                ,""             ,""               ,;
    ""                         ,""                         ,""                         ,""                    ,""                ,""                 ,""                ,""             ,"N"      }        )
    nOrdem ++    // 6
	cOrdem := cValToChar(nOrdem )  
    Aadd(aSX3,{"AIE"       	   ,cOrdem                     ,"AIE_LOCPAD"               ,"C"                   ,2                 ,0                  ,"Armazem Pad."    ,"Armazem Pad.","Armazem Pad."    ,;
    "Armazem Padrao p/Requis." ,"Deposito Estandarp/sol."  ,"Standard Inflow Code"     ,"'@9'"                ,""                ,cUsadoOpc          ,""                ,""            ,1                 ,;
    cReservOpc                 ,""                         ,""                         ,"T"                   ,"N"               ,"V"                ,""                ,""            ,""                ,;
    ""                         ,""                         ,""                         ,""                    ,""                ,""                 ,""                ,""            ,"N"       }        )
    nOrdem ++    // 7
	cOrdem := cValToChar(nOrdem )  
    Aadd(aSX3, {"AIE"          ,cOrdem               	   ,"AIE_TE"                   ,"C"                   ,3                 ,0                  ,"TE Padrao"       ,"TE Padrao"   ,"TE Padrao"	       ,;
    "Codigo de Entrada padrao" ,"Codigo Entrada Estandar"  ,"Standard Outflow Code"    ,"'@!'"                ,""                ,cUsadoOpc          ,""                ,""            ,1      		   ,;
    cReservOpc                 ,""                         ,""                         ,"T"                   ,"N"               ,"V"                ,""                ,""            ,""                ,;
    ""                         ,""                         ,""                         ,""                    ,""                ,""                 ,""                ,""            ,"N"       }        )
    nOrdem ++   // 8
	cOrdem := cValToChar(nOrdem )  
    Aadd(aSX3, {"AIE"    	   ,cOrdem                     ,"AIE_TS"                   ,"C"                   ,3                 ,0                  ,"TS Padrao"       ,"TS Padrao"   ,"TS Padrao"	   ,;
    "Codigo de Saida padrao"   ,"Codigo Saida Estandar"    ,"Standard Warehouse"       ,"'@!'"                ,""                ,cUsadoOpc          ,""                ,""            ,1                 ,;
    cReservOpc                 ,""                         ,""                         ,"T"                   ,"N"               ,"V"                ,""                ,""            ,""                ,;
    ""                         ,""                         ,""                         ,""                    ,""                ,""                 ,""                ,""            ,"N"       }        )
    nOrdem ++    //9
	cOrdem := cValToChar(nOrdem )  
    Aadd(aSX3, {"AIE"     	   ,cOrdem                     ,"AIE_QE"                   ,"C"                   ,9                 ,0                  ,"Qtd.Embalag."    ,"Qtd.Embalag.","Qtd.Embalag."	   ,;
    "Qtde por Embalagem"       ,"Qtde por Embalagem"	   ,"Qtde por Embalagem"       ,"'@E 999,999,999'"    ,""                ,cUsadoOpc          ,""                ,""            ,1           	   ,;
    cReservOpc                 ,""                         ,""                         ,"T"                   ,"N"               ,"V"                ,""                ,""            ,""                ,;
    ""                         ,""                         ,""                         ,""                    ,""                ,""                 ,""                ,""            ,"N"       }         )
    nOrdem ++   //10
	cOrdem := cValToChar(nOrdem )  
    Aadd(aSX3, {"AIE"      	   ,cOrdem                     ,"AIE_EMIN"                 ,"N"                   ,12                ,2                  ,"Ponto Pedido"    ,"Ponto Pedido","Ponto Pedido"	   ,;
    "Ponto Pedido"             ,"Ponto Pedido"             ,"Ponto Pedido"             ,"'@E 999,999,999'"    ,""                ,cUsadoOpc          ,""                ,""            ,1           	   ,;
    cReservOpc                 ,""                         ,""                         ,"T"                   ,"N"               ,"V"                ,""                ,""            ,""                ,;
    ""                         ,""                 		   ,""                         ,""                    ,""                ,""                 ,""                ,""            ,"N"       }        )
    nOrdem ++   //11
	cOrdem := cValToChar(nOrdem )  
    Aadd(aSX3, {"AIE"     	   ,cOrdem                 	   ,"AIE_CUSTD"                ,"N"            	      ,12                ,2                  ,"Custo Stand."    ,"Costo Estand","Std.Cost"		   ,;
    "Custo Standard"           ,"Costo Estandar"           ,"Standard Cost"            ,"'@E 999,999,999'" 	  ,""                ,cUsadoOpc          ,""                ,""            ,1            	   ,;
    cReservOpc                 ,""                         ,""                         ,"T"           	      ,"N"               ,"V"                ,""                ,""            ,""            	   ,;
    ""                         ,""                         ,""                         ,""           	      ,""                ,""                 ,""                ,""            ,"N"       }    	    )  
    nOrdem ++   //12
	cOrdem := cValToChar(nOrdem )  
    Aadd(aSX3, {"AIE"     	   ,cOrdem                     ,"AIE_UCALST"               ,"D"            	      ,8                 ,0                  ,"Ult. Calculo"    ,"Ult. Calculo","Ult. Calculo"	   ,;
    "Dta Ult Calc do Custo Std","Fcha Ult Calc Costo Est." ,"Date Last Std Cost Calc"  ,""        	          ,""        	     ,cUsadoOpc          ,""                ,""            ,1            	   ,;
    cReservOpc                 ,""                         ,""                         ,"T"            	      ,"N"               ,"V"                ,""                ,""            ,""          	   ,;
    "1=Moeda1;2=Moeda2;3=Moeda3;4=Moeda4;5=Moeda5","1=Moneda1;2=Moneda2;3=Moneda3;4=Moneda4;5=Moneda5","1=Currency1;2=Currency2;3=Currency3;4=Currency4;5=Currency5","" ,"" ,"" ,""    ,"" ,"N"   }        )     

    nOrdem ++    //13
	cOrdem := cValToChar(nOrdem )  
    Aadd(aSX3, {"AIE"    	   ,cOrdem                     ,"AIE_MCUSTD"               ,"C"                  ,1                 ,0                  ,"Moeda C.Std"     ,"Moneda C.Est","Std.Cost Cur"	   ,;
    "Moeda do Custo Standard"  ,"Moneda del Costo Estandar","Standard Cost Currency"   ,"'@!'"               ,""                ,cUsadoOpc          ,""                ,""            ,1                  ,;
    cReservOpc                 ,""                         ,""                         ,"T"                  ,"N"               ,"V"                ,""                ,""            ,""                 ,;
    ""                         ,""                         ,""                         ,""                   ,""                ,""                 ,""                ,""            ,"N"       }         )  
    nOrdem ++    //14
	cOrdem := cValToChar(nOrdem )  
    Aadd(aSX3, {"AIE"      	   ,cOrdem                     ,"AIE_UCOM"                 ,"D"                  ,8                 ,0                  ,"Ult. Compra"     ,"Ult. Compra" ,"Ult. Compra"		,;
    "Data da Ultima Compra"    ,"Data da Ultima Compra"    ,"Last Purchase Date"       ,""                   ,""                ,cUsadoOpc          ,""                ,""            ,1                  ,;
    cReservOpc                 ,""                         ,""                         ,"T"                  ,"N"               ,"V"                ,""                ,""            ,""                 ,;
    ""                         ,""              	       ,""                         ,""                   ,""                ,""                 ,""                ,""            ,"N"       }         )   
    nOrdem ++   //15
	cOrdem := cValToChar(nOrdem )  
    Aadd(aSX3, {"AIE"    	   ,cOrdem             	       ,"AIE_ESTSEG"               ,"N"                  ,12                ,2                  ,"Form.Est.Seg"    ,"Seguridad"   ,"Safety Inv."	   ,;
    "Estoque de Seguranca"     ,"Stock de Seguridad"       ,"Security Inventory"       ,"'@E 999,999,999'"   ,""                ,cUsadoOpc          ,""                ,""            ,1                  ,;
    cReservOpc                 ,""                         ,""                         ,"T"                  ,"N"               ,"V"                ,""                ,""            ,""                 ,;
    ""                         ,""                         ,""                         ,""                   ,""                ,""                 ,""                ,""            ,"N"       }         )  
    nOrdem ++   //16
	cOrdem := cValToChar(nOrdem )  
    Aadd(aSX3, {"AIE"    	   , cOrdem             	   ,"AIE_ESTFOR"               ,"C"                  ,3                 ,0                  ,"Seguranca"       ,"For.Stc.Seg.","Secur. Form."	   ,;
    "Formula Estoque Seguranca","Formula Stock Seguridad"  ,"Security Invent. Formula" ,"'@!'"               ,""                ,cUsadoOpc          ,""                ,""            ,1                  ,;
    cReservOpc                 ,""                         ,""                         ,"T"                  ,"N"               ,"V"                ,""                ,""            ,""                 ,;
    ""                         ,""                         ,""                         ,""                   ,""                ,""                 ,""                ,""            ,"N"       }         )  
    nOrdem ++   //17
	cOrdem := cValToChar(nOrdem )  
    Aadd(aSX3, {"AIE"    	   ,cOrdem               	   ,"AIE_FORPRZ"               ,"C"                  ,3                 ,0                  ,"Form. Prazo"     ,"Form. Plazo" ,"Term Form."       ,;
    "Formula Calculo do Prazo" ,"Formula Calculo del Plazo","Term Calculation formula" ,"'@!'"               ,""                ,cUsadoOpc          ,""                ,""            ,1                  ,;
    cReservOpc                 ,""                         ,""                         ,"T"                  ,"N"               ,"V"                ,""                ,""            ,""                 ,;
    ""                         ,""                         ,""                         ,""                   ,""                ,""                 ,""                ,""            ,"N"       }         )   
    nOrdem ++   //18
	cOrdem := cValToChar(nOrdem )  
    Aadd(aSX3, {"AIE"    	   ,cOrdem                     ,"AIE_TIPE"                 ,"C"                  ,1                 ,0                  ,"Tipo Prazo"      ,"Tipo Plazo"  ,"Type of Term"	   ,;
    "Tipo Prazo entrega"       ,"Tipo Plazo Entrega"       ,"Type of Deliv.Term(D/M/Y)",""                   ,""                ,cUsadoOpc          ,""                ,""            ,1                  ,;
    cReservOpc                 ,""                         ,""                         ,"T"                  ,"N"               ,"V"                ,""                ,""            ,""                 ,;
    ""                         ,""                         ,""                         ,""                   ,""                ,""                 ,""                ,""            ,"N"       }         )  
    nOrdem ++   //19
	cOrdem := cValToChar(nOrdem )  
    Aadd(aSX3, {"AIE"	       ,cOrdem                     ,"AIE_LE"                   ,"N"                  ,12                  ,2                ,"Lote Econom."   ,"Lote Econom.","Economic Lot"	   ,;
    "Lote Economico"           ,"Lote Economico"           ,"Economic Lot"             ,"'@E 999,999,999.99'",""                ,cUsadoOpc          ,""               ,""            ,1                   ,;
    cReservOpc                 ,""                         ,""                         ,"T"                  ,"N"               ,"V"                ,""               ,""            ,""                  ,;
    ""                         ,""                         ,""                         ,""                   ,""                ,""                 ,""               ,""            ,"N"       }         )  
    nOrdem ++   //20
	cOrdem := cValToChar(nOrdem )  
    Aadd(aSX3,{"AIE" 	       ,cOrdem                     ,"AIE_LM"                   ,"N"                  ,12                ,2                  ,"Lote Minimo"    ,"Lote Minimo" ,"Minimum Lot"       ,;
    "Lote Minimo"              ,"Lote Minimo"              ,"Minimum Lot"              ,"'@E 999,999,999.99'",""                ,cUsadoOpc          ,""               ,""            ,1                   ,;
    cReservOpc                 ,""                         ,""                         ,"T"                  ,"N"               ,"V"                ,""               ,""            ,""                  ,;
    ""                         ,""                         ,""                         ,""                   ,""                ,""                 ,""               ,""            ,"N"       }         )      
    nOrdem ++    //21
	cOrdem := cValToChar(nOrdem )  
    Aadd(aSX3, {"AIE"	       ,cOrdem                     ,"AIE_TOLER"                ,"N"                   ,3				 ,0                 ,"Tolerancia"     ,"Tolerancia"  ,"Tolerance"    	   ,;
    "Tolerancia"               ,"Tolerancia"               ,"Tolerance"                ,"'@E 999'           " ,""          		 ,cUsadoOpc         ,""               ,""            ,1              	   ,;
    cReservOpc                 ,""                         ,""                         ,"T"        			  ,"N"               ,"V"               ,""               ,""            ,""           	       ,;
    ""                         ,""                         ,""                         ,""         			  ,""                ,""                ,""               ,""            ,"N"        }	        )        
    nOrdem ++   //22
	cOrdem := cValToChar(nOrdem )  
    Aadd(aSX3, {"AIE"          ,cOrdem      		       ,"AIE_CONINI"   			   ,"D"                   ,8                 ,0             	 ,"Cons.Inicial"  ,"Cons.Inicial","Init.Consump"       ,;
    "Data do Consumo Inicial"  ,"F. de Consumo Inicial"    ,"Initial Consumption Date" ,""                    ,""                ,cUsadoOpc      	 ,""              ,""            ,1                    ,;
    cReservOpc                 ,""                         ,""            			   ,"T"                   ,"N"               ,"V"             	 ,""              ,""            ,""                   ,;
    ""                         ,""                         ,""            			   ,""                    ,""                ,""            	 ,""              ,""            ,"N"         }        )       
    nOrdem ++   //23
	cOrdem := cValToChar(nOrdem )  
    Aadd(aSX3, {"AIE"          ,cOrdem            	       ,"AIE_DATREF"               ,"D"                   ,8                 ,0                 ,"Dt. Referenc"  ,"Fch Referenc","Reference Dt"       ,;
    "Data referencia do Custo" ,"F. Referencia de Costo"   ,"Cost reference date"      ,""                    ,""                ,cUsadoOpc         ,""         	  ,""            ,1                    ,;
    cReservOpc                 ,""                         ,""                         ,"T"                   ,"N"               ,"V"               ,""              ,""            ,""                   ,;
    ""                         ,""                         ,""                         ,""                    ,""                ,""                ,""              ,""            ,"N"         }         )       

SX3->(DbGoTop())
    SX3->(DbSetOrder(1))
    SX3->(DbSeek("SA5"+"Z",.T.))
    SX3->(DbSkip(-1))
    If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SA5"
		cOrdem  := SOMA1(SX3->X3_ORDEM)
    EndIf  	
    Aadd(aSX3,  {     "SA5"	   ,cOrdem    			      ,"A5_PRIOFOR"			       ,"N"	                 ,1	 			     ,0	 		 	     ,"PRI. FORNEC." ,"PRI. FORNEC.","PRI. FORNEC."	       ,; 	
    "PRIORIDADE DO FORNECEDOR" ,"PRIORIDADE DO FORNECEDOR","PRIORIDADE DO FORNECEDOR"  ,"@!"		         ,"T_DROVLPRI()"	 ,cUsadoOpc      	 ,""			 ,""			,1	 			       ,;
  	cReservOpc                 ,""					      ,""			 		  	   ,"T"		             ,"N"  				 ,"A"				 ,""			 ,""			,""				       ,;	
  	""			               ,""						  ,""						   ,""			         ,""				 ,""				 ,""			 ,"4"			,""			  }         )
Return(aSx3)  


