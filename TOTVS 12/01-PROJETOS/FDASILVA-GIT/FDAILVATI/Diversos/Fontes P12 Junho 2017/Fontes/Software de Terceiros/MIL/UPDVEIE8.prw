#INCLUDE "Protheus.ch"

// X3_USADO
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "			
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"

// X3_RESERV
#DEFINE X3_OBRIGATR "Á€"		// o campo fica obrigatorio
#DEFINE X3_RESER_NUMERICO "øÇ"	// nao deixa alterar a ordem
#DEFINE X3_RESER "þÀ"			// deixa alterar a ordem
#DEFINE X3_RES	"€€"			// nao usado  -  nao deve ser usado junto com o X3_USADO_EMUSO

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDVEIE8 ³ Autor ³ Thiago                ³ Data ³ 07.10.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Chamado:  ³ 000407                                                     ³±±
±±³Descricao ³ Criacao de novos campos na tabela VAZ.					  ³±±
±±³			 ³ VAZ_ESPELE = Espelho Eletrico.		     				  ³±±
±±³			 ³ VAZ_TRVELE = Trava Eletrico.		         				  ³±±
±±³			 ³ VAZ_VDRELE = Vidro Eletrico.		         				  ³±±
±±³			 ³ VAZ_BAGAGE = Bagageiro.      		     				  ³±±
±±³			 ³ VAZ_MANREV = Manual de Revisao.		     				  ³±±
±±³			 ³ VAZ_ALTFAL = Alto Falante.   		     				  ³±±
±±³			 ³ VAZ_ESTEPE = Estepe.					     				  ³±±
±±³			 ³ VAZ_TRIANG = Triangulo.				     				  ³±±
±±³			 ³ VAZ_EXTINT = Extintor.					     			  ³±±
±±³			 ³ VAZ_FERRAM = Ferramentas.    		     				  ³±±
±±³			 ³ VAZ_CHARES = Chave Reserva.			     				  ³±±
±±³			 ³ VAZ_MECEMB = Mecanica Embreagem.		     				  ³±±
±±³			 ³ VAZ_MECDIR = Mecanica Direcao.		     				  ³±±
±±³			 ³ VAZ_FREIOS = Freios.					     				  ³±±
±±³			 ³ VAZ_ESCAPA = Escapamentos.  		        				  ³±±
±±³			 ³ VAZ_BANCOS = Bancos.		    		     				  ³±±
±±³			 ³ VAZ_REVLAT = Revestimentos Laterais.     				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Siga Concessionarias                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDVEIE8()
cArqEmp := "SigaMat.Emp"
nModulo		:= 11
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
	ON INIT If(lHistorico,(Processa({|lEnd| VEIProc(@lEnd,@lOpen)},"Processando","Aguarde , processando preparação dos arquivos",.F.) ,If(lOpen,Final("Atualização efetuada!"),oMainWnd:End())),oMainWnd:End())
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VEIProc   ³ Autor ³Eduardo Riera          ³ Data ³01/12/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VEIProc(lEnd,lOpen)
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
			ProcRegua(8)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += VEIAtuSX3()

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
±±³Fun‡…o    ³VEIAtuSX3 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function VEIAtuSX3()
Local aSX3    := {}
Local aHelpPor:= {}
Local aHelpEng:= {}
Local aHelpSpa:= {}
Local j       := 0
Local lSX3	  := .F.
Local cTexto  := ''
Local cAlias  := ''
Local ni      := 0

DbSelectArea("SX3")
DbSetOrder(2) 
If DbSeek("VAZ_ACETRI")
   RecLock("SX3",.F.,.T.)
   dbdelete()
   MsUnlock()
EndIf 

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
Aadd(aSX3,{'VAZ'       ,'42'        ,'VAZ_ESPELE','C'      ,1           ,0           ,'Espelho Eletrico','Espelho Eletrico','Espelho Eletrico','Espelho Eletrico'      ,'Espelho Eletrico'      ,'Espelho Eletrico'      ,'@!S1'      ,          ,X3_USADO_EMUSO,''          ,       ,1         ,X3_RESER   ,          ,            ,'S'        ,'S'        ,'R'        ,'A'          ,X3_OBRIGATR,            ,'0=Nao;1=Sim'				      ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
Aadd(aSX3,{'VAZ'       ,'43'        ,'VAZ_TRVELE','C'      ,1           ,0           ,'Trava Eletrico'  ,'Trava Eletrico'  ,'Trava Eletrico'  ,'Trava Eletrico'        ,'Trava Eletrico'        ,'Trava Eletrico'        ,'@!S1'      ,          ,X3_USADO_EMUSO,''          ,       ,1         ,X3_RESER   ,          ,            ,'S'        ,'S'        ,'R'        ,'A'          ,X3_OBRIGATR,            ,'0=Nao;1=Sim'				      ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
Aadd(aSX3,{'VAZ'       ,'44'        ,'VAZ_VDRELE','C'      ,1           ,0           ,'Vidro Eletrico'  ,'Vidro Eletrico'  ,'Vidro Eletrico'  ,'Vidro Eletrico'        ,'Vidro Eletrico'        ,'Vidro Eletrico'        ,'@!S1'      ,          ,X3_USADO_EMUSO,''          ,       ,1         ,X3_RESER   ,          ,            ,'S'        ,'S'        ,'R'        ,'A'          ,X3_OBRIGATR,            ,'0=Nao;1=Sim'				      ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
Aadd(aSX3,{'VAZ'       ,'45'        ,'VAZ_BAGAGE','C'      ,1           ,0           ,'Bagageiro'       ,'Bagageiro'       ,'Bagageiro'       ,'Bagageiro'             ,'Bagageiro'             ,'Bagageiro'             ,'@!S1'      ,          ,X3_USADO_EMUSO,''          ,       ,1         ,X3_RESER   ,          ,            ,'S'        ,'S'        ,'R'        ,'A'          ,X3_OBRIGATR,            ,'0=Nao;1=Sim'				      ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
Aadd(aSX3,{'VAZ'       ,'46'        ,'VAZ_MANREV','C'      ,1           ,0           ,'Man.Revisao'     ,'Man.Revisao'     ,'Man.Revisao'     ,'Manual de Revisao'     ,'Manual de Revisao'     ,'Manual de Revisao'     ,'@!S1'      ,          ,X3_USADO_EMUSO,''          ,       ,1         ,X3_RESER   ,          ,            ,'S'        ,'S'        ,'R'        ,'A'          ,X3_OBRIGATR,            ,'0=Nao;1=Sim'				      ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
Aadd(aSX3,{'VAZ'       ,'47'        ,'VAZ_ALTFAL','C'      ,1           ,0           ,'Alto Falante'    ,'Alto Falante'    ,'Alto Falante'    ,'Alto Falante'          ,'Alto Falante'          ,'Alto Falante'          ,'@!S1'      ,          ,X3_USADO_EMUSO,''          ,       ,1         ,X3_RESER   ,          ,            ,'S'        ,'S'        ,'R'        ,'A'          ,X3_OBRIGATR,            ,'0=Nao;1=Sim'                     ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
Aadd(aSX3,{'VAZ'       ,'48'        ,'VAZ_ESTEPE','C'      ,1           ,0           ,'Estepe'          ,'Estepe'          ,'Estepe'          ,'Estepe'                ,'Estepe'                ,'Estepe'                ,'@!S1'      ,          ,X3_USADO_EMUSO,''          ,       ,1         ,X3_RESER   ,          ,            ,'S'        ,'S'        ,'R'        ,'A'          ,X3_OBRIGATR,            ,'1=0%;2=25%;3=50%;4=75%;5=100%'   ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
Aadd(aSX3,{'VAZ'       ,'49'        ,'VAZ_TRIANG','C'      ,1           ,0           ,'Triangulo'       ,'Triangulo'       ,'Triangulo'       ,'Triangulo'             ,'Triangulo'             ,'Triangulo'             ,'@!S1'      ,          ,X3_USADO_EMUSO,''          ,       ,1         ,X3_RESER   ,          ,            ,'S'        ,'S'        ,'R'        ,'A'          ,X3_OBRIGATR,            ,'0=Nao;1=Sim'                     ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
Aadd(aSX3,{'VAZ'       ,'50'        ,'VAZ_EXTINT','C'      ,1           ,0           ,'Extintor'        ,'Extintor'        ,'Extintor'        ,'Extintor'              ,'Extintor'              ,'Extintor'              ,'@!S1'      ,          ,X3_USADO_EMUSO,''          ,       ,1         ,X3_RESER   ,          ,            ,'S'        ,'S'        ,'R'        ,'A'          ,X3_OBRIGATR,            ,'0=Nao;1=Sim'				      ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
Aadd(aSX3,{'VAZ'       ,'51'        ,'VAZ_FERRAM','C'      ,1           ,0           ,'Ferramentas'     ,'Ferramentas'     ,'Ferramentas'     ,'Ferramentas'           ,'Ferramentas'           ,'Ferramentas'           ,'@!S1'      ,          ,X3_USADO_EMUSO,''          ,       ,1         ,X3_RESER   ,          ,            ,'S'        ,'S'        ,'R'        ,'A'          ,X3_OBRIGATR,            ,'0=Nao;1=Sim'				      ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
Aadd(aSX3,{'VAZ'       ,'52'        ,'VAZ_CHARES','C'      ,1           ,0           ,'Chave Reserva'   ,'Chave Reserva'   ,'Chave Reserva'   ,'Chave Reserva'         ,'Chave Reserva'         ,'Chave Reserva'         ,'@!S1'      ,          ,X3_USADO_EMUSO,''          ,       ,1         ,X3_RESER   ,          ,            ,'S'        ,'S'        ,'R'        ,'A'          ,X3_OBRIGATR,            ,'0=Nao;1=Sim'				      ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
Aadd(aSX3,{'VAZ'       ,'53'        ,'VAZ_MECEMB','C'      ,1           ,0           ,'Mec.Embreagem'   ,'Mec.Embreagem'   ,'Mec.Embreagem'   ,'Mecanica Embreagem'    ,'Mecanica Embreagem'    ,'Mecanica Embreagem'    ,'@!S1'      ,          ,X3_USADO_EMUSO,''          ,       ,1         ,X3_RESER   ,          ,            ,'S'        ,'S'        ,'R'        ,'A'          ,X3_OBRIGATR,            ,'1=OK;2=Necesario Manutencao'     ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
Aadd(aSX3,{'VAZ'       ,'54'        ,'VAZ_MECDIR','C'      ,1           ,0           ,'Mec. Direcao'    ,'Mec.Direcao'     ,'Mec.Direcao'     ,'Mecanica Direcao'      ,'Mecanica Direcao'      ,'Mecanica Direcao'      ,'@!S1'      ,          ,X3_USADO_EMUSO,''          ,       ,1         ,X3_RESER   ,          ,            ,'S'        ,'S'        ,'R'        ,'A'          ,X3_OBRIGATR,            ,'1=OK;2=Necesario Manutencao'     ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
Aadd(aSX3,{'VAZ'       ,'55'        ,'VAZ_FREIOS','C'      ,1           ,0           ,'Freios'          ,'Freios'          ,'Freios'          ,'Freios'                ,'Freios'                ,'Freios'                ,'@!S1'      ,          ,X3_USADO_EMUSO,''          ,       ,1         ,X3_RESER   ,          ,            ,'S'        ,'S'        ,'R'        ,'A'          ,X3_OBRIGATR,            ,'1=OK;2=Necesario Manutencao'     ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
Aadd(aSX3,{'VAZ'       ,'56'        ,'VAZ_ESCAPA','C'      ,1           ,0           ,'Escapamentos'    ,'Escapamentos'    ,'Escapamentos'    ,'Escapamentos'          ,'Escapamentos'          ,'Escapamentos'          ,'@!S1'      ,          ,X3_USADO_EMUSO,''          ,       ,1         ,X3_RESER   ,          ,            ,'S'        ,'S'        ,'R'        ,'A'          ,X3_OBRIGATR,            ,'1=OK;2=Necesario Manutencao'     ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
Aadd(aSX3,{'VAZ'       ,'57'        ,'VAZ_BANCOS','C'      ,1           ,0           ,'Bancos'          ,'Bancos'          ,'Bancos'          ,'Bancos'                ,'Bancos'                ,'Bancos'                ,'@!S1'      ,          ,X3_USADO_EMUSO,''          ,       ,1         ,X3_RESER   ,          ,            ,'S'        ,'S'        ,'R'        ,'A'          ,X3_OBRIGATR,            ,'1=OK;2=Necesario Manutencao'     ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
Aadd(aSX3,{'VAZ'       ,'58'        ,'VAZ_REVLAT','C'      ,1           ,0           ,'Revest.Laterais' ,'Revest.Laterais' ,'Revest.Laterais' ,'Revestimentos Laterais','Revestimentos Laterais','Revestimentos Laterais','@!S1'      ,          ,X3_USADO_EMUSO,''          ,       ,1         ,X3_RESER   ,          ,            ,'S'        ,'S'        ,'R'        ,'A'          ,X3_OBRIGATR,            ,'1=OK;2=Necesario Manutencao'     ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,'N'        ,'N'        ,'N'         ,           ,         })
Aadd(aSX3,{'VAZ'       ,'59'        ,'VAZ_VALAVA',         ,            ,            ,                  ,                  ,                  ,                        ,                        ,                        ,            ,          ,              ,            ,       ,          ,           ,          ,            ,           ,           ,           ,             ,           ,            ,                                  ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,           ,           ,            ,           ,         })
Aadd(aSX3,{'VAZ'       ,'60'        ,'VAZ_VALCOM',         ,            ,            ,                  ,                  ,                  ,                        ,                        ,                        ,            ,          ,              ,            ,       ,          ,           ,          ,            ,           ,           ,           ,             ,           ,            ,                                  ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,           ,           ,            ,           ,         })
Aadd(aSX3,{'VAZ'       ,'61'        ,'VAZ_VALREP',         ,            ,            ,                  ,                  ,                  ,                        ,                        ,                        ,            ,          ,              ,            ,       ,          ,           ,          ,            ,           ,           ,           ,             ,           ,            ,                                  ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,           ,           ,            ,           ,         })
Aadd(aSX3,{'VAZ'       ,'62'        ,'VAZ_CUSAVA',         ,            ,            ,                  ,                  ,                  ,                        ,                        ,                        ,            ,          ,              ,            ,       ,          ,           ,          ,            ,           ,           ,           ,             ,           ,            ,                                  ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,           ,           ,            ,           ,         })
Aadd(aSX3,{'VAZ'       ,'63'        ,'VAZ_DUSAVA',         ,            ,            ,                  ,                  ,                  ,                        ,                        ,                        ,            ,          ,              ,            ,       ,          ,           ,          ,            ,           ,           ,           ,             ,           ,            ,                                  ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,           ,           ,            ,           ,         })
Aadd(aSX3,{'VAZ'       ,'64'        ,'VAZ_CUSSOL',         ,            ,            ,                  ,                  ,                  ,                        ,                        ,                        ,            ,          ,              ,            ,       ,          ,           ,          ,            ,           ,           ,           ,             ,           ,            ,                                  ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,           ,           ,            ,           ,         })
Aadd(aSX3,{'VAZ'       ,'65'        ,'VAZ_DUSSOL',         ,            ,            ,                  ,                  ,                  ,                        ,                        ,                        ,            ,          ,              ,            ,       ,          ,           ,          ,            ,           ,           ,           ,             ,           ,            ,                                  ,            ,            ,            ,         ,' '        ,           ,           ,         ,            ,           ,           ,            ,           ,         })

aHelpPor :=	{"Informe se o veículo possui espelho ","retrovisor elétrico."}
aHelpSpa :=	{"Informe se o veículo possui espelho ","retrovisor elétrico."}
aHelpEng :=	{"Informe se o veículo possui espelho ","retrovisor elétrico."}
PutHelp("PVAZ_ESPELE",aHelpPor,aHelpEng,aHelpSpa,.T.)


aHelpPor :=	{"Informe se o veículo possui trava ","elétrica."}
aHelpSpa := {"Informe se o veículo possui trava ","elétrica."}
aHelpEng :=	{"Informe se o veículo possui trava ","elétrica."}
PutHelp("PVAZ_TRVELE",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
aHelpPor :=	{"Informe se o veículo possui vidro ","elétrico."}
aHelpSpa :=	{"Informe se o veículo possui vidro ","elétrico."}
aHelpEng :=	{"Informe se o veículo possui vidro ","elétrico."}
PutHelp("PVAZ_VDRELE",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe se o veículo possui bagageiro."}
aHelpSpa :=	{"Informe se o veículo possui bagageiro."}
aHelpEng :=	{"Informe se o veículo possui bagageiro."}
PutHelp("PVAZ_BAGAGE",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe se o veículo possui manual de"," revisão."}
aHelpSpa :=	{"Informe se o veículo possui manual de"," revisão."}
aHelpEng :=	{"Informe se o veículo possui manual de"," revisão."}
PutHelp("PVAZ_MANREV",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe se o veículo possui alto"," falante."}
aHelpSpa :=	{"Informe se o veículo possui alto"," falante."}
aHelpEng :=	{"Informe se o veículo possui alto"," falante."}
PutHelp("PVAZ_ALTFAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe qual o estado de uso do estepe ","do veículo."}
aHelpSpa :=	{"Informe qual o estado de uso do estepe ","do veículo."}
aHelpEng :=	{"Informe qual o estado de uso do estepe ","do veículo."}
PutHelp("PVAZ_ESTEPE",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe se o veículo possui triângulo de"," sinalização."}
aHelpSpa := {"Informe se o veículo possui triângulo de"," sinalização."}
aHelpEng := {"Informe se o veículo possui triângulo de"," sinalização."}
PutHelp("PVAZ_TRIANG",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe se o veículo possui extintor"," de incendio."}
aHelpSpa := {"Informe se o veículo possui extintor"," de incendio."}
aHelpEng := {"Informe se o veículo possui extintor"," de incendio."}
PutHelp("PVAZ_EXTINT",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe se o veículo possui ferramentas"}
aHelpSpa := {"Informe se o veículo possui ferramentas"}
aHelpEng := {"Informe se o veículo possui ferramentas"}
PutHelp("PVAZ_FERRAM",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe se o veículo possui chave"," reserva"}
aHelpSpa := {"Informe se o veículo possui chave"," reserva"}
aHelpEng := {"Informe se o veículo possui chave"," reserva"}
PutHelp("PVAZ_CHARES",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe se o veículo necessita de"," manutenção mecânica de embreagem"}
aHelpSpa := {"Informe se o veículo necessita de"," manutenção mecânica de embreagem"}
aHelpEng := {"Informe se o veículo necessita de"," manutenção mecânica de embreagem"}
PutHelp("PVAZ_MECEMB",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe se o veículo necessita de"," manutenção mecâanica de direção"}
aHelpSpa := {"Informe se o veículo necessita de"," manutenção mecâanica de direção"}
aHelpEng := {"Informe se o veículo necessita de"," manutenção mecâanica de direção"}
PutHelp("PVAZ_MECDIR",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe se o veículo necessita de"," manutenção nos freios"}
aHelpSpa := {"Informe se o veículo necessita de"," manutenção nos freios"}
aHelpEng := {"Informe se o veículo necessita de"," manutenção nos freios"}
PutHelp("PVAZ_FREIOS",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe se o veículo necessita de"," manutenção no escapamento"}
aHelpSpa := {"Informe se o veículo necessita de"," manutenção no escapamento"}
aHelpEng := {"Informe se o veículo necessita de"," manutenção no escapamento"}
PutHelp("PVAZ_ESCAPA",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe se o veículo necessita de"," manutenção nos bancos"}
aHelpSpa := {"Informe se o veículo necessita de"," manutenção nos bancos"}
aHelpEng := {"Informe se o veículo necessita de"," manutenção nos bancos"}
PutHelp("PVAZ_BANCOS",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe se o veículo necessita de"," manutenção nos revestimentos laterais"}
aHelpSpa := {"Informe se o veículo necessita de"," manutenção nos revestimentos laterais"}
aHelpEng := {"Informe se o veículo necessita de"," manutenção nos revestimentos laterais"}
PutHelp("PVAZ_REVLAT",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe o valor da avaliacao do veiculo"," usado avaliado."}
aHelpSpa := {"Informe o valor da avaliacao do veiculo"," usado avaliado."}
aHelpEng := {"Informe o valor da avaliacao do veiculo"," usado avaliado."}
PutHelp("PVAZ_VALAVA",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe o valor da compra do veiculo"," usado avaliado."}
aHelpSpa := {"Informe o valor da compra do veiculo"," usado avaliado."}
aHelpEng := {"Informe o valor da compra do veiculo"," usado avaliado."}
PutHelp("PVAZ_VALCOM",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe o codigo do usuario que avaliou"," o veiculo usado."}
aHelpSpa := {"Informe o codigo do usuario que avaliou"," o veiculo usado."}
aHelpEng := {"Informe o codigo do usuario que avaliou"," o veiculo usado."}
PutHelp("PVAZ_CUSAVA",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe a descricao do nome do usuario"," avaliador do veiculo usado."}
aHelpSpa := {"Informe a descricao do nome do usuario"," avaliador do veiculo usado."}
aHelpEng := {"Informe a descricao do nome do usuario"," avaliador do veiculo usado."}
PutHelp("PVAZ_DUSAVA",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe o cogido do usuario que"," solicitou a avaliacao do veiculo usado."}
aHelpSpa := {"Informe o cogido do usuario que"," solicitou a avaliacao do veiculo usado."}
aHelpEng := {"Informe o cogido do usuario que"," solicitou a avaliacao do veiculo usado."}
PutHelp("PVAZ_CUSSOL",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe a descricao do nome do usuario"," solicitante da  avaliacao do veiculo"," usado."}
aHelpSpa := {"Informe a descricao do nome do usuario"," solicitante da  avaliacao do veiculo"," usado."}
aHelpEng := {"Informe a descricao do nome do usuario"," solicitante da  avaliacao do veiculo"," usado."}
PutHelp("PVAZ_DUSSOL",aHelpPor,aHelpEng,aHelpSpa,.T.)

If Len(aSX3) == 0
	Return ""
Endif
cCpoErr := ""	
ProcRegua(Len(aSX3))
DbSelectArea("SX3")
DbSetOrder(2)
For ni:= 1 To Len(aSX3)
	If !Empty(aSX3[ni,1])
		DbSeek(aSX3[ni,3])
		If !Found()
			If Empty(aSX3[ni,1]) .or. Empty(aSX3[ni,2]) .or. Empty(aSX3[ni,3]) .or. Empty(aSX3[ni,4]) .or. Empty(aSX3[ni,5]) .or. Empty(aSX3[ni,7])
			   cCpoErr += aSx3[ni,3]+" / "
			Endif
		Endif
	Endif
Next
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VAZ_DOCUME")
   RecLock("SX3",.F.,.T.)
   dbdelete()
   MsUnlock()
Endif
If !Empty(cCpoErr)
	MsgStop("Atencao! Ocorreu um erro na criação dos seguintes campos no SX3!"+Chr(13)+chr(10)+cCpoErr)
	return ""
Endif

DbSelectArea("SX3")
DbSetOrder(2)
For ni:= 1 To Len(aSX3)
	If !Empty(aSX3[ni,1])
		DbSeek(aSX3[ni,3])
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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 
*/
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