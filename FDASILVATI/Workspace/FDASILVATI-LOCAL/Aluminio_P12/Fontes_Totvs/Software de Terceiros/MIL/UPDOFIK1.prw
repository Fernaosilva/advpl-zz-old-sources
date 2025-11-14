#INCLUDE "Protheus.ch"

// X3_USADO
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "			
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"

// X3_RESERV
#DEFINE X3_OBRIGATR "Á€"		// o campo fica obrigatorio
#DEFINE X3_RESER_NUMERICO "øÇ"	// nao deixa alterar a ordem
#DEFINE X3_RESER "þÀ"			// deixa alterar a ordem
#DEFINE X3_RES	"€€"			// nao usado  -  nao deve ser usado junto com o X3_USADO_EMUSO

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDOFIK1  ³ Autor ³ Thiago			    ³ Data ³ 21/08/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³FNC       ³ 00000021005/2012                                           ³±±
±±³INT       ³ 001302 - Roadmap M0053                                     ³±±
±±³Descricao ³ Atualizacao para Compatibilizacao com o Fechamento de OS   ³±±
±±³          ³ novo                                                       ³±±
±±³          ³ Replica para versao 11 do UPDOFIHK.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Siga Concessionarias                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDOFIK1()
cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 		:= {}
PRIVATE aREOPEN	 		:= {}
PRIVATE oMainWnd 
PRIVATE lMsFinalAuto 	:= .F.
PRIVATE lOpen			:= .F.

Set Dele On

lHistorico 	:= MsgYesNo("Deseja efetuar a atualização do Dicionário V.2010? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atenção")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualização do Dicionário V.2010"
ACTIVATE 	WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| OFIProc(@lEnd,@lOpen)},"Processando","Aguarde , processando preparação dos arquivos",.F.) ,If(lOpen,Final("Atualização efetuada!"),oMainWnd:End())),oMainWnd:End())
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIProc   ³ Autor ³Eduardo Riera          ³ Data ³01/12/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFIProc(lEnd,lOpen)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local cCodigo   := "DM"
Local nRecno    := 0
Local nI        := 0
Local aRecnoSM0 := {}     
Local nX		:= 0

ProcRegua(1)
IncProc("Verificando integridade dos dicionarios....")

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
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += OFIAtuSX3()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza indices                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando indices...")
			cTexto += OFIAtuSIX()			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza as consultas padroes.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Consultas Padroes...")
		    cTexto += OFIAtuSXB()
			
			// Ajusta Help de Rotina para Fechamento Novo 
			AjustaHelp()
			//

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
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSIX ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFIAtuSIX()
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local aOld      := {}
Local nOld      := 0
Local nI         := 0
Local nJ         := 0
Local cAlias    := ''
Local lDelInd   := .F.
Local cDelInd   := ''

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

Aadd(aSIX,{'VZ1','4','VZ1_FILIAL+VZ1_NUMOSV+VZ1_TIPTEM+VZ1_PECSER+VZ1_GRUSER+VZ1_CODSER+VZ1_TIPSER','Num. da OS + Tp Tempo + Peca/Srvs + Grupo + Cod + Tp Srvc + Lib. TT','Num. da OS + Tp Tempo + Peca/Srvs + Grupo + Cod + Tp Srvc + Lib. TT','Num. da OS + Tp Tempo + Peca/Srvs + Grupo + Cod + Tp Srvc','S','','','S'})
If Len(aSIX) == 0
	Return ""
Endif
 
ProcRegua(Len(aSIX))  

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	
For nI := 1 To Len(aSIX)
	If !Empty(aSIX[nI,1])
		If MsSeek(aSIX[nI,1]+aSIX[nI,2])
			If SIX->PROPRI<>"S"
				aOld := {}
				While !Eof() .And. SIX->INDICE==aSIX[nI,1]				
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
		If !MsSeek(aSIX[nI,1]+aSIX[nI,2])
			RecLock("SIX",.T.)
		Else
			RecLock("SIX",.F.)
		EndIf		
		If "["+UPPER(AllTrim(CHAVE))+"]" != "["+UPPER(Alltrim(aSIX[nI,3]))+"]"
			aAdd(aArqUpd,aSIX[nI,1])
			lSix := .T.
			If !(aSIX[nI,1]$cAlias)
				cAlias += aSIX[nI,1]+"/"
			EndIf
			For nJ:=1 To Len(aSIX[nI])
				If FieldPos(aEstrut[nJ])>0
					FieldPut(FieldPos(aEstrut[nJ]),aSIX[nI,nJ])
				EndIf
			Next nJ
			dbCommit()        
			MsUnLock()
			cTexto  += (aSix[nI][1] + " - " + aSix[nI][3] + Chr(13) + Chr(10))
			If lDelInd
				#IFDEF TOP
					TcInternal(60,RetSqlName(aSix[nI,1]) + "|" + RetSqlName(aSix[nI,1]) + aSix[nI,2]) //Exclui sem precisar baixar o TOP
				#ELSE
					cDelInd += aSix[nI,1]+"/"
				#ENDIF
			Endif	
		EndIf
		IncProc("Atualizando índices...")
	EndIf
Next i

If lSix
	cTexto += "Indices atualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf

If !Empty(cDelInd)
	cTexto += "Apague os indices das tabelas: "+cDelInd+CHR(13)+CHR(10)
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX3 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function OFIAtuSX3()
Local aSX3    := {}
Local aHelpPor:= {}
Local aHelpEng:= {}
Local aHelpSpa:= {}
Local j       := 0
Local lSX3	  := .F.
Local cTexto  := ''
Local cAlias  := ''
Local ni      := 0
aHelpPor:= {}
aHelpEng:= {}
aHelpSpa:= {}

aEstrut:= {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO','X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC','X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID','X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posicoes a serem consideradas na definicao dos campos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Titulo 		= 12 caracteres
// Descricao 	= 25 caracteres
// Help			= 40 caracteres por linha de help

Aadd(aSX3,{'VOO','16','VOO_CONDPG',,,,,,,,,,,'ExistCpo("SE4").And.IIF(FM_PILHA("OFIXX100"),OX100VOO(),.T.)',,,'SE4',,,,,,,,,,,,,,,,,,,,,,,,,})
aHelpPor :=	{"Condição de Pagamento."}
aHelpSpa :=	aHelpPor
aHelpEng :=	aHelpPor
PutHelp("PVOO_CONDPG",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VOO','17','VOO_DEPTO',,,,,,,,,,,'vazio() .or. ExistCpo("SX5", "76"+M->VOO_DEPTO)',,,'76',,,,,,,,,,,,,,,,,,,,,,,,,})
aHelpPor :=	{'Informe o departamento de venda.'}
aHelpSpa :=	aHelpPor
aHelpEng :=	aHelpPor
PutHelp("PVOO_DEPTO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VOO','22','VOO_RECISS','C',1,0,'Recolhe ISS?','Recolhe ISS?','Recolhe ISS?','Recolhe ISS?','Recolhe ISS?','Recolhe ISS?',"@!",'Pertence("12 ").AND.IIF(FM_PILHA("OFIXX100"),OX100VOO(),.T.)',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,'1=Sim;2=Não',,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{'Informa se cliente recolhe ISS.'}
aHelpSpa :=	aHelpPor
aHelpEng :=	aHelpPor
PutHelp("PVOO_RECISS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VOO','23','VOO_BANCO','C',3,0,'Banco','Banco','Banco','Codigo do Banco','Codigo do Banco','Codigo do Banco','@!','Vazio() .or. ExistCPO("SA6")',X3_USADO_EMUSO,,'BCO',1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{'Código do banco no qual o título é ',;
			 'negociado.'}
aHelpSpa :=	aHelpPor
aHelpEng :=	aHelpPor
PutHelp("PVOO_BANCO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VOO','ZZ','VOO_DESACE','N',12,2,'Despesa','Despesa','Despesa','Despesa','Despesa','Despesa','@E 999,999,999.99','OX100VOO()',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{'Valor da despesa destacado no total da',;
			 'nota fiscal.'}
aHelpSpa :=	aHelpPor
aHelpEng :=	aHelpPor
PutHelp("PVOO_DESACE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VOO','19','VOO_NATPEC','C',10,0,'Natureza Pec','Natureza Pec','Natureza Pec','Natureza Financeira Pecas','Natureza Financeira Pecas','Natureza Financeira Pecas','@!','Vazio() .or. ExistCpo("SED")',X3_USADO_EMUSO,,'SED',1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})              
aHelpPor :=	{'Informe a natureza financeira de peças'}
aHelpSpa :=	aHelpPor
aHelpEng :=	aHelpPor
PutHelp("PVOO_NATPEC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VOO','19','VOO_NATSRV','C',10,0,'Natureza Srv','Natureza Srv','Natureza Srv','Natureza Financeira Serv.','Natureza Financeira Serv.','Natureza Financeira Serv.','@!','Vazio() .or. ExistCpo("SED")',X3_USADO_EMUSO,,'SED',1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})              
aHelpPor :=	{'Informe a natureza financeira de serviço.',;
			 'Será utilizada quando não houver peças.'}
aHelpSpa :=	aHelpPor
aHelpEng :=	aHelpPor
PutHelp("PVOO_NATSRV",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VS6','05','VS6_TIPTEM','C',4,0,'Tipo Tempo','Tipo Tiempo','Type Time','Tipo de Tempo','Tipo de Tiempo','Type of Time','@!','FG_SEEK("VOI","M->VS6_TIPTEM",1,.F.)',X3_USADO_EMUSO,,'VOI',1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{'Código do tipo de tempo da liberação'}
aHelpSpa :=	aHelpPor
aHelpEng :=	aHelpPor
PutHelp("PVS6_TIPTEM",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VAI','ZZ','VAI_FECOFI','C',1,0,'Fechamento','Fechamento','Fechamento','Fechamento de Tp de Tempo','Fechamento de Tp de Tempo','Fechamento de Tp de Tempo',"@!",'Pertence("0123")',X3_USADO_EMUSO,'"0"',,1,X3_RESER,,,'S','N','A','R',,,'0=Sem permissão;1=Somente Negocia;2=Somente Fatura;3=Negocia e Fatura','0=Sem permissão;1=Somente Negocia;2=Somente Fatura;3=Negocia e Fatura','0=Sem permissão;1=Somente Negocia;2=Somente Fatura;3=Negocia e Fatura',,,,,'3','S',,,'N','N','N',})
aHelpPor :=	{"Permissão do usuário na rotina de ",;
			 "fechamento de ordem de serviço."}
aHelpSpa :=	aHelpPor
aHelpEng :=	aHelpPor
PutHelp("PVAI_FECOFI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VSC',,'VSC_GRUSER',,,,'Grupo Servic','Grupo Servic','Grupo Servic','Grupo de Servico','Grupo de Servico','Grupo de Servico','@!S2',,,,,,,,,,,,,,,,,,,,,,,,,,,,,})
aHelpPor :=	{'Informe o grupo de serviço.'}
aHelpSpa :=	aHelpPor
aHelpEng :=	aHelpPor
PutHelp("PVSC_GRUSER",aHelpPor,aHelpEng,aHelpSpa,.T.)

///////////////////////////////////////////////////////////////////////////
// Andre Luis Almeida                                      // 07/03/2012 //
///////////////////////////////////////////////////////////////////////////
// VAI_EMINFI - mudar para ABA de VEICULOS e retirar obrigatoriedade     //
// Agora o campo VAI_EMINFI eh somente utilizado no modulo VEICULOS NOVO //
///////////////////////////////////////////////////////////////////////////
Aadd(aSX3,{'VAI','08','VAI_EMINFI','C',1,0,'Emite NF Vei','Emite NF Vei','Emite NF Vei','Emite NF de Veículos','Emite NF de Veículos','Emite NF de Veículos',"@!",'Pertence("01")',X3_USADO_EMUSO,'"0"',,1,X3_RESER,,,'S','N','A','R',,,'0=Não;1=Sim','0=Não;1=Sim','0=Não;1=Sim',,,,,'4','S',,,'N','N','N',})
aHelpPor :=	{"Informe se o usuário tem permissão para",;
			 "emitir NF no Modulo de Veículos."}
aHelpSpa :=	aHelpPor
aHelpEng :=	aHelpPor
PutHelp("PVAI_EMINFI",aHelpPor,aHelpEng,aHelpSpa,.T.)
///////////////////////////////////////////////////////////////////////////

Aadd(aSX3,{'VOI','ZZ','VOI_NATPEC','C',10,0,'Natureza Pec','Natureza Pec','Natureza Pec','Informe a natureza financeira de pecas ','Informe a natureza financeira de pecas ','Informe a natureza financeira de pecas ','@!','Vazio() .or. ExistCpo("SED")',X3_USADO_EMUSO,,'SED',1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe a natureza financeira que será ",;
			 "sugerida no fechamento de peças da OS."}
aHelpSpa :=	aHelpEng :=	aHelpPor
PutHelp("PVOI_NATPEC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VOI','ZZ','VOI_NATSRV','C',10,0,'Natureza Srv','Natureza Srv','Natureza Srv','Informe a natureza financeira de servico ','Informe a natureza financeira de servico ','Informe a natureza financeira de servico ','@!','Vazio() .or. ExistCpo("SED")',X3_USADO_EMUSO,,'SED',1,X3_RESER,,,'S','N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe a natureza financeira que será ",;
			 "sugerida no fechamento de serviços da",;
			 "OS."}
aHelpSpa :=	aHelpEng :=	aHelpPor
PutHelp("PVOI_NATSRV",aHelpPor,aHelpEng,aHelpSpa,.T.)


If Len(aSX3) == 0
	Return ""
Endif
	
ProcRegua(Len(aSX3))

DbSelectArea("SX3")
DbSetOrder(2)
For ni:= 1 To Len(aSX3)
	If !Empty(aSX3[ni,1])
		DbSeek(aSX3[ni,3])
		If !Found() .and. Empty(aSX3[ni,4])
			Loop
		EndIf
		lSX3	:= .T.
		If !(aSX3[ni,1]$cAlias)
			cAlias += aSX3[ni,1]+"/"
			aAdd(aArqUpd,aSX3[ni,1])
		EndIf
		RecLock("SX3",!Found())
		For j:=1 To Len(aSX3[ni])
			If ( FieldPos(aEstrut[j])>0 ;
				.And. aSX3[ni,j] # NIL )
				
				FieldPut(FieldPos(aEstrut[j]),aSX3[ni,j])
				
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionario de Dados...") //
	EndIf
Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica entre os campos que nao sao novos, quais tiveram alteracao de tamanho         ³
//³O parametro passado em aAlterTb é o nome da tabela que contem o campo que foi alterado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
FS_ALTORDX3(cAlias)

If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSXB ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFIAtuSXB()
Local aSXB   	:= {}
Local aEstrut	:= {}
Local cAlias	:= "" 
Local cTexto	:= ""
Local i      	:= 0
Local j      	:= 0
Local lSXB		:= .F.
  
// Para deletar consulta
Local aSXBDEL    := {} 
//Local aSXBDEL    := {"CC2SA1502","CC2SA2502","CC2SA4502"}  

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

AADD(aSXB,{'VO1FE2','1','01','DB','Ordem de Servico','Ordem de Servico','Ordem de Servico','VO1'})
AADD(aSXB,{'VO1FE2','2','01','01','Nro Os','Nº Os','So Number',''})
AADD(aSXB,{'VO1FE2','2','02','03','Proprietario + Loja','Propietario + Tienda','Owner + Unit + So St',''})
AADD(aSXB,{'VO1FE2','2','03','06','Placa Veic','Chapa Vehic','Vehic.plate',''})
AADD(aSXB,{'VO1FE2','2','04','08','Chassi Veic','Chasis Vehic','Vehic Chassi',''})
AADD(aSXB,{'VO1FE2','4','01','01','Nro OS','N¦ OS','SO Number','VO1_NUMOSV'})
AADD(aSXB,{'VO1FE2','4','01','02','Chassi Veic','Chasis Vehic','Vehic Chassi','VO1_CHASSI'})
AADD(aSXB,{'VO1FE2','4','01','03','Placa Veic','Chapa Vehic','Vehic.Plate','VO1_PLAVEI'})
AADD(aSXB,{'VO1FE2','4','01','04','Dt Abert OS','Fc Abiert OS','SO Open.Date','VO1_DATABE'})
AADD(aSXB,{'VO1FE2','4','01','05','Proprietario','Propietario','Owner','VO1_PROVEI'})
AADD(aSXB,{'VO1FE2','4','01','06','Loja','Tienda','Unit','VO1_LOJPRO'})
AADD(aSXB,{'VO1FE2','4','02','01','Nro OS','Nº OS','SO Number','VO1_NUMOSV'})
AADD(aSXB,{'VO1FE2','4','02','02','Chassi Veic','Chasis Vehic','Vehic Chassi','VO1_CHASSI'})
AADD(aSXB,{'VO1FE2','4','02','03','Placa Veic','Chapa Vehic','Vehic.Plate','VO1_PLAVEI'})
AADD(aSXB,{'VO1FE2','4','02','04','Dt Abert OS','Fc Abiert OS','SO Open.Date','VO1_DATABE'})
AADD(aSXB,{'VO1FE2','4','02','05','Proprietario','Propietario','Owner','VO1_PROVEI'})
AADD(aSXB,{'VO1FE2','4','02','06','Loja','Tienda','Unit','VO1_LOJPRO'})
AADD(aSXB,{'VO1FE2','4','03','01','Nro OS','Nº OS','SO Number','VO1_NUMOSV'})
AADD(aSXB,{'VO1FE2','4','03','02','Chassi Veic','Chasis Vehic','Vehic Chassi','VO1_CHASSI'})
AADD(aSXB,{'VO1FE2','4','03','03','Placa Veic','Chapa Vehic','Vehic.Plate','VO1_PLAVEI'})
AADD(aSXB,{'VO1FE2','4','03','04','Dt Abert OS','Fc Abiert OS','SO Open.Date','VO1_DATABE'})
AADD(aSXB,{'VO1FE2','4','03','05','Proprietario','Propietario','Owner','VO1_PROVEI'})
AADD(aSXB,{'VO1FE2','4','03','06','Loja','Tienda','Unit','VO1_LOJPRO'})
AADD(aSXB,{'VO1FE2','4','04','01','Nro OS','Nº OS','SO Number','VO1_NUMOSV'})
AADD(aSXB,{'VO1FE2','4','04','02','Chassi Veic','Chasis Vehic','Vehic Chassi','VO1_CHASSI'})
AADD(aSXB,{'VO1FE2','4','04','03','Placa Veic','Chapa Vehic','Vehic.Plate','VO1_PLAVEI'})
AADD(aSXB,{'VO1FE2','4','04','04','Dt Abert OS','Fc Abiert OS','SO Open.Date','VO1_DATABE'})
AADD(aSXB,{'VO1FE2','4','04','05','Proprietario','Propietario','Owner','VO1_PROVEI'})
AADD(aSXB,{'VO1FE2','4','04','06','Loja','Tienda','Unit','VO1_LOJPRO'})
AADD(aSXB,{'VO1FE2','5','01','','','','','VO1->VO1_NUMOSV'})
AADD(aSXB,{'VO1FE2','6','01','','','','','VO1->VO1_STATUS $ "A,D"'})

if Len(aSXB) != 0

	ProcRegua(Len(aSXB))
	
	dbSelectArea("SXB")
	dbSetOrder(1)
	For i:= 1 To Len(aSXB)
		If !Empty(aSXB[i][1])
			If !dbSeek(Left(aSXB[i,1]+SPACE(6),6)+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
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
				IncProc("Atualizando Consultas Padroes...")
			EndIf
		EndIf
	Next i
	
Endif	

// Posiciona SXB nas consultas que deverao ser excluidas

if Len(aSXBDEL) != 0
	dbselectarea("SXB")
	dbSetOrder(1)
	For i:= 1 To Len(aSXBDEL)
	
		If (SXB->(DbSeek(aSXBDEL[I])))
			RecLock("SXB",.F.)
	  		SXB->(dbDelete())		
		 	MsUnLock()				                                                					 
		endif
	                  
	Next
Endif
		
If lSXB
	cTexto := 'Foram incluídas as seguintes consultas padrão : '+cAlias+CHR(13)+CHR(10)
EndIf
Return(cTexto) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MyOpenSM0Ex()
                  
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


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_ALTORDX3³ Autor ³ Andre Luis Almeida   ³ Data ³25/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Altera a Ordem de todos os campos no SX3 referente a tabela³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function FS_ALTORDX3(_cTab)
Local cAliasTab := ""
Local nT := (len(_cTab)/4)
Local ny := 0
Local nx := 0
Local cABC := "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
Local aOrd := {}
Local aCpo := {}
For nx := 1 to 99 // 01 a 99
	aadd(aOrd,strzero(nx,2))
Next
For nx := 1 to len(cABC) // A0 a Z9
	For ny := 0 to 9
		aadd(aOrd,substr(cABC,nx,1)+strzero(ny,1))
	Next
Next
For nx := 1 to nT
	cAliasTab := substr(_cTab,(nx*4)-3,3)
	aCpo := {}
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek( cAliasTab	)	
	While !Eof() .and. SX3->X3_ARQUIVO == cAliasTab
		aadd(aCpo,SX3->X3_CAMPO)
		dbSkip()
	EndDo
	nOrd := 0
	For ny := 1 to len(aCpo)
		DbSelectArea("SX3")
		DbSetOrder(2)
		If DbSeek( aCpo[ny] )	
			nOrd++
			RecLock("SX3",.f.)
				SX3->X3_ORDEM := aOrd[nOrd]		
			MsUnLock()
		EndIf	
	Next
Next
DbSelectArea("SX3")
DbSetOrder(1)
Return 


Static Function AjustaHelp()

aHelpPor := { "Percentual de desconto acima do" , "permitido." }
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("POX100PERDES",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Valor de desconto acima do permitido."}
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("POX100VALDES",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Nao é possivel alterar valor bruto" , "quando o Tipo de Servico possui mais " , "de um servico."}
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("POX100SRVVLB",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Nao é possivel alterar valor bruto."}
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("POX100ALTVLB",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Os descontos aplicados foram alterados" , "para valores permitidos pelo sistema." , "O pedido de liberação será apagado."}
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("POX100DELVS6",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Os descontos foram alterados desde" , "a liberação anterior. A mesma sera" , "alterada com os novos valores."}
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("POX100ALTVS6",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Usuário sem permissão para faturar" , "tipo de tempo." }
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("POX100NAOFAT",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Verificar o conteúdo do campo" , "VAI_FECOFI no cadastro de equipe" , "técnica."}
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("SOX100NAOFAT",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Usuário sem permissão para negociar" , "tipo de tempo."}
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("POX100NAONEG",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Verificar o conteúdo do campo" , "VAI_FECOFI no cadastro de equipe" , "técnica."}
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("SOX100NAONEG",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Usuário sem permissão para negociar" , "ou faturar tipo de tempo."}
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("POX100SEMPER",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Verificar o conteúdo do campo" , "VAI_FECOFI no cadastro de equipe" , "técnica."}
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("SOX100SEMPER",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Não encontrado relacionamento entre" , "GetDados e Matriz Auxiliar."}
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("POX100GDMA",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Erro ao gerar liberação de" , "venda."}
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("POX100GLBV",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"A quantidade de parcelas não está" , "compatível."}
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("POX100NPARC",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Verificar junto ao administrador" , "do sistema relação entre parâmetro" , "MV_NUMPARC e dicionário de dados."}
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("SOX100NPARC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Return
