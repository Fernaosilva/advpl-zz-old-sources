#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLO137.CH"

#DEFINE X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO 	"€€€€€€€€€€€€€€€"

Static aOrdemSX3 := {}

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±            
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdLoJ137³ Autor ³ Varejo        	    ³ Data ³24/06/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao da Tabela SL1                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±                                                                 
±±³ Uso      ³ SigaLoja	                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
// Para maiores detalhes sobre a utlizacao deste fonte leia o boletim tecnico

User Function UpdLo137() 	

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
                                    
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 


#IFDEF TOP
    TCInternal( 5, "*OFF" ) // Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

lHistorico 	:= MsgYesNo(OemToAnsi(STR0001), OemToAnsi(STR0003)) 	//"Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atencao"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi(STR0002) 	//"Atualizacao de Dicionario"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| ProcDic(@lEnd)},OemToAnsi(STR0004),OemToAnsi(STR0005),.F.) , MsgAlert(OemToAnsi(STR0006)),oMainWnd:End()),oMainWnd:End())//"Criação de campos" ,"Aguarde , processando preparacao dos arquivos","Atualizacao Concluida"
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcDic   ³ Autor ³ Varejo                ³ Data ³16/04/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDLO137                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ProcDic(lEnd)

Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 
Local oTela
Local oFont
Local oMemo
Local cEmpAux	:= ""
Local cFilAux	:= ""

ProcRegua(1)
IncProc(OemToAnsi(STR0007))								 //"Verificando integridade dos dicionarios...."
If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
	cEmpAux := SM0->M0_CODIGO
	cFilAux := SM0->M0_CODFIL
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //Somente adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
		
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(3) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,,'FRT')
			nModulo := 04 //SIGACOM
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0008+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "
			ProcRegua(8)  
	
			// Atualiza o dicionario de dados (SX3)   
			IncProc(OemToAnsi(STR0009)) //"Analisando Dicionario de Dados..."
			cTexto += AtuSX3() 
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os helps                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AtuHlp()
			
			
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(OemToAnsi(STR0010)+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... "
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0003,STR0011 + aArqUpd[nx] + STR0012,{STR0013},2) //"Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : ",". Verifique a integridade do dicionario e da tabela.","Continuar"
					cTexto += STR0011 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
				EndIf
			Next nX		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
	EndIf
		
EndIf 	

RpcSetType(3) //Nao consome licenca
RpcSetEnv(cEmpAux,cFilAux,,,'FRT',,{"SL1"})
cTexto := STR0021 + CRLF + IIf(Empty(cTexto),Replicate("-",nTamDiv) + CRLF + STR0022,cTexto) //"LOG DA ATUALIZAÇÃO :"###"NENHUM AJUSTE EFETUADO"
DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
DEFINE MSDIALOG oTela TITLE STR0023 FROM 3,0 to 500,658 PIXEL //"Ajustes concluídos"
@05,05 GET oMemo VAR cTexto MEMO SIZE 320,230 OF oTela PIXEL
oMemo:bRClicked := {|| AllwaysTrue()}
oMemo:oFont := oFont
DEFINE SBUTTON  FROM 237,300 TYPE 1 ACTION oTela:End() ENABLE OF oTela PIXEL
DEFINE SBUTTON  FROM 237,265 TYPE 13 ACTION (cArqLOG := cGetFile(cMask,""),IIf(Empty(cArqLOG),.T.,MemoWrite(cArqLOG,cTexto))) ENABLE OF oTela PIXEL
ACTIVATE MSDIALOG oTela CENTER
RpcClearEnv()

Return(.T.)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSX3    ³ Autor ³ Varejo                ³ Data ³24/06/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDLO137                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function AtuSX3()

Local aSX3			:= {}
Local aEstrut		:= {}
Local i				:= 0
Local j				:= 0
Local lSX3			:= .F.
Local cTexto		:= ''
Local cAlias		:= ''   
Local cOrdem		:= '01'
Local nTmX3Campo	:= Len(SX3->X3_CAMPO)
Local lCria			:= .F.
Local cX3Usado 		:= ""
Local cX3Reserv		:= ""

aEstrut:= { "X3_ARQUIVO"	,"X3_ORDEM"  	,"X3_CAMPO"  	,"X3_TIPO"   	,"X3_TAMANHO"	,"X3_DECIMAL"	,"X3_TITULO" 	,"X3_TITSPA" 	,"X3_TITENG" 	,;
			"X3_DESCRIC"	,"X3_DESCSPA"	,"X3_DESCENG"	,"X3_PICTURE"	,"X3_VALID"  	,"X3_USADO"  	,"X3_RELACAO"	,"X3_F3"     	,"X3_NIVEL"  	,;
			"X3_RESERV" 	,"X3_CHECK"  	,"X3_TRIGGER"	,"X3_PROPRI" 	,"X3_BROWSE" 	,"X3_VISUAL" 	,"X3_CONTEXT"	,"X3_OBRIGAT"	,"X3_VLDUSER"	,;
			"X3_CBOX"   	,"X3_CBOXSPA"	,"X3_CBOXENG"	,"X3_PICTVAR"	,"X3_WHEN"   	,"X3_INIBRW" 	,"X3_GRPSXG" 	,"X3_FOLDER"	, "X3_PYME"	}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ TABELA SLQ ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If SX3->(dbSeek("LQ_VALPIS"))
	cX3Usado  := SX3->X3_USADO
	cX3Reserv := SX3->X3_RESERV
EndIf

cOrdem  := RetOrdSX3("SLQ","LQ_VALIRRF")
aAdd( aSX3,{"SLQ",;										//Arquivo
		cOrdem,;				  						//Ordem
		"LQ_VALIRRF",;		   							//Campo
		"N",;				   							//Tipo
		 14,;	  				 						//Tamanho
		 2,;					 						//Decimal
		STR0014,;										//Titulo SPA	- "Valor IRRF"
		STR0014,;	  									//Titulo ENG	- "Valor IRRF"
		STR0014,;		  								//Titulo    	- "Valor IRRF"
		STR0015,;										//Descricao		- "Valor de retenção de IRRF"
		STR0015,;										//Descricao SPA	- "Valor de retenção de IRRF"
		STR0015,;										//Descricao ENG	- "Valor de retenção de IRRF"
		"@E 99,999,999,999.99",;						//Picture
		"",;											//VALID
		cX3Usado,;						   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		cX3Reserv,;										//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"",;					  						//PROPRI
		"N",;					 						//BROWSE
		"V",;											//VISUAL
		"",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S"})				                            //PYME 

cOrdem  := RetOrdSX3("SLQ","LQ_VALINSS")
aAdd( aSX3,{"SLQ",;										//Arquivo
		cOrdem,;				  						//Ordem
		"LQ_VALINSS",;		   							//Campo
		"N",;				   							//Tipo
		 14,;	  				 						//Tamanho
		 2,;					 						//Decimal
		STR0016,;										//Titulo SPA	- "Valor INSS"
		STR0016,;	  									//Titulo ENG	- "Valor INSS"
		STR0016,;		  								//Titulo    	- "Valor INSS"
		STR0017,;										//Descricao		- "Valor de retenção de INSS"
		STR0017,;										//Descricao SPA	- "Valor de retenção de INSS"
		STR0017,;										//Descricao ENG	- "Valor de retenção de INSS"
		"@E 99,999,999,999.99",;						//Picture
		"",;											//VALID
		cX3Usado,;						   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		cX3Reserv,;										//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"",;					  						//PROPRI
		"N",;					 						//BROWSE
		"V",;											//VISUAL
		"",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S"})				                            //PYME 
		
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ TABELA SL1 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If SX3->(dbSeek("L1_VALPIS"))
	cX3Usado  := SX3->X3_USADO
	cX3Reserv := SX3->X3_RESERV
EndIf

cOrdem  := RetOrdSX3("SL1","L1_VALIRRF")
aAdd( aSX3,{"SL1",;										//Arquivo
		cOrdem,;				  						//Ordem
		"L1_VALIRRF",;		   							//Campo
		"N",;				   							//Tipo
		 14,;	  				 						//Tamanho
		 2,;					 						//Decimal
		STR0014,;										//Titulo SPA	- "Valor IRRF"
		STR0014,;	  									//Titulo ENG	- "Valor IRRF"
		STR0014,;		  								//Titulo    	- "Valor IRRF"
		STR0015,;										//Descricao		- "Valor de retenção de IRRF"
		STR0015,;										//Descricao SPA	- "Valor de retenção de IRRF"
		STR0015,;										//Descricao ENG	- "Valor de retenção de IRRF"
		"@E 99,999,999,999.99",;						//Picture
		"",;											//VALID
		cX3Usado,;						   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		cX3Reserv,;										//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"",;					  						//PROPRI
		"N",;					 						//BROWSE
		"V",;											//VISUAL
		"",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S"})				                            //PYME 

cOrdem  := RetOrdSX3("SL1","L1_VALINSS")
aAdd( aSX3,{"SL1",;										//Arquivo
		cOrdem,;				  						//Ordem
		"L1_VALINSS",;		   							//Campo
		"N",;				   							//Tipo
		 14,;	  				 						//Tamanho
		 2,;					 						//Decimal
		STR0016,;										//Titulo SPA	- "Valor INSS"
		STR0016,;	  									//Titulo ENG	- "Valor INSS"
		STR0016,;		  								//Titulo    	- "Valor INSS"
		STR0017,;										//Descricao		- "Valor de retenção de INSS"
		STR0017,;										//Descricao SPA	- "Valor de retenção de INSS"
		STR0017,;										//Descricao ENG	- "Valor de retenção de INSS"
		"@E 99,999,999,999.99",;						//Picture
		"",;											//VALID
		cX3Usado,;						   				//USADO
		"",;					  						//RELACAO - default
		"",;			 								//F3
		1,;												//NIVEL
		cX3Reserv,;										//RESERV
		"",;					 						//CHECK
		"",;											//TRIGGER
		"",;					  						//PROPRI
		"N",;					 						//BROWSE
		"V",;											//VISUAL
		"",;				   							//CONTEXT
		"",;											//OBRIGAT
		"",;											//VLDUSER
		"",;					   						//CBOX
		"",;											//CBOX SPA
		"",;											//CBOX ENG
		"",;											//PICTVAR
		"",;											//WHEN
		"",;					  						//INIBRW
		"",;											//SXG
		"",;				  							//FOLDER
		"S"})				                            //PYME 

ProcRegua(Len(aSX3))

SX3->( DbSetOrder(2) )

For i := 1 To Len(aSX3)
	If !Empty(aSX3[i][1])

		lSX3	:= .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+"/"
			aAdd(aArqUpd,aSX3[i,1])
		EndIf

		If !SX3->(DbSeek(PadR(aSX3[i,3],nTmX3Campo)))
			lCria := .T.
		Else
			lCria := .F.			
		EndIf
		
		RecLock("SX3", lCria)
		For j := 1 To Len(aSX3[i])
			If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] <> NIL
				FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
			EndIf
		Next j			
		dbCommit()
		MsUnLock()

		IncProc(STR0018) //"Atualizando Dicionario de Arquivos..."
	EndIf
Next i

If lSX3
	cTexto := STR0019 +cAlias+CHR(13)+CHR(10)//"Foram alteradas as estruturas das seguintes tabelas : "
EndIf

Return cTexto


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³ Varejo               ³ Data ³06/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDLO137                                                   ³±±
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
	Aviso( STR0003, STR0020, { "Ok" }, 2 ) //"Atencao !","Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf                                 

Return( lOpen )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ AtuHlp   º Autor ³ Varejo             º Data ³  24/06/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao dos Helps de Campos    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDLO137                                                   ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuHlp()
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

//
// Helps Tabela SLQ
//
aHlpPor:= {}
aAdd( aHlpPor, STR0015 ) //"Valor de retenção de IRRF"
aHlpEng := aHlpSpa := aHlpPor 
PutHelp( "PLQ_VALIRRF", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor:= {}
aAdd( aHlpPor, STR0017 ) //"Valor de retenção de INSS"
aHlpEng := aHlpSpa := aHlpPor 
PutHelp( "PLQ_VALINSS", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela SL1
//
aHlpPor:= {}
aAdd( aHlpPor, STR0015 ) //"Valor de retenção de IRRF"
aHlpEng := aHlpSpa := aHlpPor 
PutHelp( "PL1_VALIRRF", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor:= {}
aAdd( aHlpPor, STR0017 ) //"Valor de retenção de INSS"
aHlpEng := aHlpSpa := aHlpPor 
PutHelp( "PL1_VALINSS", aHlpPor, aHlpEng, aHlpSpa, .T. )

Return


//
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³RetOrdSX3 º Autor ³ Varejo             º Data ³  24/06/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna a ordem do SX3 a ser utilizada para o campo em     ³±±
±±º          ³  questao.                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDLO137                                                   ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetOrdSX3(cAliasSX3,cFieldSX3)
Local cOrdem 	:= ""
Local aAreaSX3 	:= SX3->( GetArea() )
Local nPosAux 	:= 0

SX3->(DbSetOrder(2)) //X3_CAMPO
If SX3->(dbSeek(cFieldSX3))
	cOrdem  := SX3->X3_ORDEM
Else
	nPosAux := aScan(aOrdemSX3,{|x| x[1] == cAliasSX3})
	
	If nPosAux > 0
		cOrdem := aOrdemSX3[nPosAux][2]
	Else
		// Obtendo a Proxima Ordem disponivel na tabela  
		SX3->(DbSetOrder(1)) //X3_ARQUIVO + X3_ORDEM
		SX3->(DbSeek(cAliasSX3))
		While SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == cAliasSX3
			cOrdem  := SX3->X3_ORDEM
			SX3->(DbSkip())
		End
	EndIf
	If Right(cOrdem,1) == "9"
		cOrdem := Soma1(Left(cOrdem,1))+"0"
	Else
		cOrdem := Soma1(cOrdem)
	EndIf
EndIf

RestArea(aAreaSX3)

If nPosAux > 0
	aOrdemSX3[nPosAux][2] := cOrdem
Else
	aAdd( aOrdemSX3, {cAliasSX3,cOrdem} )
EndIf

Return cOrdem