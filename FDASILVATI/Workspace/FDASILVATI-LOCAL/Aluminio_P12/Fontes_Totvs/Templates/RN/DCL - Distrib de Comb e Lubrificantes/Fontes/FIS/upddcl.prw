#include "Protheus.ch"

#DEFINE X3_USADO_EMUSO          "€€€€€€€€€€€€€€ "   //TORNA USADO POR TODOS OS MODULOS
#DEFINE X3_USADO_USADOKEY       "€€€€€€€€€€€€€€°"   //PERMITE ALTERAR SOMENTE O FORMATO E O BROWSE DO USO
#DEFINE X3_USADO_NAOUSADO       "€€€€€€€€€€€€€€€"   //TORNA NAO USADO PELOS MODULOS
#DEFINE X3_RES                  "€€"                //PERMITE ALTERAR OBRIGATORIO, BROWSE E FORMATO
#DEFINE X3_RESER                "þÀ"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS
#DEFINE X3_RESER_ALTERA_TAM     "–À"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO
#DEFINE X3_RESER_ALT_TAM_DEC    "Ü+"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO E DECIMAL
#DEFINE X3_RESER_NUMERICO       "øÇ"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO E DECIMAL
#DEFINE X3_RESERKEY             "ƒ€"                //PERMITE ALTERAR SOMENTE O BROWSE DO USO
#DEFINE X3_RESNAO               "›€"                //PERMITE ALTERAR SOMENTE O FORMATO E O BROWSE DO USO
#DEFINE X3_OBRIGATORIO          "Á€"                //TORNA OBRIGATORIO
#DEFINE X3_NAOOBRIGAT           "šÀ"                //TORNA NAO OBRIGATORIO
///

  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDDCL    ³ Autor ³Luciana Pires    		³ Data ³07/03/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ão ³ Programa de atualizacao de ambiente para o Template DCL    ³±±
±±³          ³ configurando o SX3.                              		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao do Template DCL								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±                                                                                                   
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdTEMPDCL³ Autor ³Luciana Pires          ³ Data ³ 07/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ão ³ Atualizacao das tabelas do Template DCL                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ DCL-FIS                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UpdTEMPDCL()

cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil
PRIVATE cMessage
PRIVATE aArqUpd	 		:= {}
PRIVATE aREOPEN	 		:= {}
PRIVATE oMainWnd 
PRIVATE lMsFinalAuto 	:= .F.
PRIVATE lOpen			:=	.F.
PRIVATE aApoInfo        := {}  
PRIVATE cMesAno         := ""  

Set Dele On

aApoInfo := GetApoInfo("UPDDCL.PRW")
cMesAno     := MesExtenso(aApoInfo[4]) + "/" + Substr(dtos(aApoInfo[4]),1,4) 
lHistorico 	:= MsgYesNo("Deseja efetuar a atualização do Dicionário Versão " + cMesAno + "? Esta rotina deve ser utilizada em modo exclusivo! Faça um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas!", "Atenção")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualização do Dicionário Versão " + cMesAno

ACTIVATE 	WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| DCLProc(@lEnd,@lOpen)},"Processando","Aguarde , processando preparação dos arquivos",.F.) , If(lOpen,Final("Atualizacao efetuada!"),oMainWnd:End())),oMainWnd:End())
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DCLProc   ³ Autor ³Luciana Pires          ³ Data ³07/03/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao DCL                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DCLProc(lEnd,lOpen)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local cCodigo   := "DM"
Local nRecno    := 0
Local nI        := 0
Local aRecnoSM0 := {}     
Local nX		:= 0

ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")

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
			cTexto += DCLAtuSX3()
	                                        
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza as perguntas.         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Perguntas...")
			cTexto += DCLAtuSX1()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza as consultas padrao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Consultas...")
			cTexto += DCLAtuLXB()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza as consultas padrao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Consultas...")
			cTexto += DCLtuSX6()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza as consultas padrao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Consultas...")
			cTexto += DCLAtuSX7()
				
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
					Aviso("Atenção!","Ocorreu um erro desconhecido durante a atualização da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionário e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
			Next nX		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			
			cTexto := "Log da atualização "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   
			DEFINE MSDIALOG oDlg TITLE "Atualização concluída." From 3,0 to 340,417 PIXEL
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
±±³Fun‡…o    ³DCLAtuSX3 ³ Autor ³Luciana Pires          ³ Data ³07/03/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao DCL                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DCLAtuSX3()
Local aSX3   	:= {}
Local aEstrut	:= {}
Local aPHelpPor	:={}
Local aPHelpEng	:={}
 Local aPHelpSpa	:={}
Local i      	:= 0
Local j      	:= 0
Local lSX3	 	:= .F.
Local cTexto 	:= ''
Local cAlias 	:= ''
Local cOrdem 	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura para gravacao dos itens no SX3³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
   			"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
			"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
			"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"}
			
dbSelectArea("SXG")
dbSelectArea("SX3")
dbSetOrder(2)

If SXG->(dbSeek("033")) //Filial
	// DCL - FIS
	If SX3->(dbSeek("LBV_FILIAL")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LBV"}) == 0
			Aadd(aSX3,{"LBV"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LBX_FILIAL")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LBX"}) == 0
			Aadd(aSX3,{"LBX"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LDI_FILIAL")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LDI"}) == 0
			Aadd(aSX3,{"LDI"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LDZ_FILIAL")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LDZ"}) == 0
			Aadd(aSX3,{"LDZ"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LEY_FILIAL")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LEY"}) == 0
			Aadd(aSX3,{"LEY"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LEZ_FILIAL")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LEZ"}) == 0
			Aadd(aSX3,{"LEZ"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LHJ_FILIAL")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LHJ"}) == 0
			Aadd(aSX3,{"LHJ"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LX5_FILIAL")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LX5"}) == 0
			Aadd(aSX3,{"LX5"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LXB_FILIAL")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LXB"}) == 0
			Aadd(aSX3,{"LXB"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf          
	//DCL - SIMP
	If SX3->(dbSeek("LHW_FILIAL")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LHW"}) == 0
			Aadd(aSX3,{"LHW"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf          
	If SX3->(dbSeek("LHY_FILIAL")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LHY"}) == 0
			Aadd(aSX3,{"LHY"}) 
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf          
	If SX3->(dbSeek("LHZ_FILIAL")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LHZ"}) == 0
			Aadd(aSX3,{"LHZ"}) 
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf          
	If SX3->(dbSeek("LI0_FILIAL")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LI0"}) == 0
			Aadd(aSX3,{"LI0"}) 
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf          
	If SX3->(dbSeek("LI1_FILIAL")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LI1"}) == 0
			Aadd(aSX3,{"LI1"}) 
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf          
	If SX3->(dbSeek("LI2_FILIAL")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LI2"}) == 0
			Aadd(aSX3,{"LI2"}) 
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf          
	If SX3->(dbSeek("LJ1_FILIAL")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LJ1"}) == 0
			Aadd(aSX3,{"LJ1"}) 
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf          
	If SX3->(dbSeek("LDY_FILIAL")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LDY"}) == 0
			Aadd(aSX3,{"LDY"}) 
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf          
	If SX3->(dbSeek("LJ7_FILIAL")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LJ7"}) == 0
			Aadd(aSX3,{"LJ7"}) 
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf          
	If SX3->(dbSeek("LJN_FILIAL")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LJN"}) == 0
			Aadd(aSX3,{"LJN"}) 
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf          
Endif     

If SXG->(dbSeek("010")) //UF
	//DCL - FIS
	If SX3->(dbSeek("LBX_UF")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LBX"}) == 0
			Aadd(aSX3,{"LBX"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LDI_EST")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LDI"}) == 0
			Aadd(aSX3,{"LDI"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LDZ_UF")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LDZ"}) == 0
			Aadd(aSX3,{"LDZ"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LEY_UF")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LEY"}) == 0
			Aadd(aSX3,{"LEY"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LEZ_UF")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LEZ"}) == 0
			Aadd(aSX3,{"LEZ"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
	If SX3->(dbSeek("LHJ_UF")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LHJ"}) == 0
			Aadd(aSX3,{"LHJ"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf         
	//DCL - SIMP
	If SX3->(dbSeek("LI0_UF")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LI0"}) == 0
			Aadd(aSX3,{"LI0"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf         
	If SX3->(dbSeek("LI0_UF_DES")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LI0"}) == 0
			Aadd(aSX3,{"LI0"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf                    
	If SX3->(dbSeek("LDY_EST")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LDY"}) == 0
			Aadd(aSX3,{"LDY"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf                    
	If SX3->(dbSeek("LJN_UF")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LJN"}) == 0
			Aadd(aSX3,{"LJN"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf                    
Endif      

If SXG->(dbSeek("030")) //Produto
	//DCL - FIS
	If SX3->(dbSeek("LDZ_COD")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LDZ"}) == 0
			Aadd(aSX3,{"LDZ"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf         
	//DCL - SIMP
	If SX3->(dbSeek("LHW_CODPRO")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LHW"}) == 0
			Aadd(aSX3,{"LHW"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf         	                    
	If SX3->(dbSeek("LI0_PRODUT")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LI0"}) == 0
			Aadd(aSX3,{"LI0"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf         	                
Endif

If SXG->(dbSeek("018")) //Documento
	If SX3->(dbSeek("LDI_DOC")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LDI"}) == 0
			Aadd(aSX3,{"LDI"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
Endif

If SXG->(dbSeek("001")) //Cliente/Fornecedor
	//DCL - FIS
	If SX3->(dbSeek("LDI_CLIFOR")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LDI"}) == 0
			Aadd(aSX3,{"LDI"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf      
	//DCL - SIMP
	If SX3->(dbSeek("LI0_PROPRI")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LI0"}) == 0
			Aadd(aSX3,{"LI0"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf      
	If SX3->(dbSeek("LI0_OPERAD")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LI0"}) == 0
			Aadd(aSX3,{"LI0"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf      
Endif

If SXG->(dbSeek("002")) //Loja
	If SX3->(dbSeek("LDI_LOJA")) .And. (SX3->X3_TAMANHO <> SXG->XG_SIZE)
		RecLock("SX3")
		Replace X3_TAMANHO WITH SXG->XG_SIZE
	  	If Ascan(aSX3,{ |x| x[1] == "LDI"}) == 0
			Aadd(aSX3,{"LDI"})
  		EndIf
		dbCommit()
		MSUnlock()        
	EndIf
Endif         

// SB5 - Complemento produto - terceira unidade de medida para SIMPR001.
Aadd(aSX3,{"SB5",;					//Arquivo
	cOrdem,;				   			//Ordem
	"B5_CONVDCL",;			   		//Campo
	"N",;					 			//Tipo
	9,;					   				//Tamanho
	3,;					  				//Decimal
	"Conv. DCL",;				    	//Titulo
	"Conv. DCL",;				  		//Titulo SPA
	"Conv. DCL",;				    	//Titulo ENG
	"Conversor Unid. Méd. DCL",;	//Descricao
	"Conversor Unid. Méd. DCL",;	//Descricao SPA
	"Conversor Unid. Méd. DCL",;	//Descricao ENG
	"@E 99999.999",;					//Picture
	"",;								//VALID
	X3_USADO_EMUSO,;					//USADO
	"",;						 		//RELACAO
	"",;					  			//F3
	1,;						  			//NIVEL
	X3_RESERV,;				 		//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"T",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLD	USER
	"",;								//CBOX
	"",;								//CBOX SPA
	"",;								//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	""})								//FOLDER
aPHelpPor	:=	{"Campo que contém o Fator de",;
  			     " Conversão para a 3º unidade",;  
  			     "  de medida na geração do iSIMP."}    
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("B5_TCONDCL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			

// SB5 - Complemento produto - terceira unidade de medida para SIMPR001.
Aadd(aSX3,{"SB5",;					//Arquivo
	cOrdem,;				   			//Ordem
	"B5_TCONDCL",;			   		//Campo
	"C",;					 			//Tipo
	1,;					   				//Tamanho
	0,;					  				//Decimal
	"Tipo C. DCL",;				    //Titulo
	"Tipo C. DCL",;				  	//Titulo SPA
	"Tipo C. DCL",;				    //Titulo ENG
	"Tipo Conv. Unid. Méd. DCL",;	//Descricao
	"Tipo Conv. Unid. Méd. DCL",;	//Descricao SPA
	"Tipo Conv. Unid. Méd. DCL",;	//Descricao ENG
	"@!",;	        					//Picture
	"",;								//VALID
	X3_USADO_EMUSO,;					//USADO
	"",;						 		//RELACAO
	"",;					  			//F3
	1,;						  			//NIVEL
	X3_RESERV,;				 		//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"T",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;								//OBRIGAT
	"",;								//VLD	USER
	"M=Multiplicador; D=Divisor",;	//CBOX
	"M=Multiplicador; D=Divisor",;	//CBOX SPA
	"M=Multiplicador; D=Divisor",;	//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	""})								//FOLDER
aPHelpPor	:=	{"Campo que contém o Tipo de ",;
  			     "Conversão para a 3º UM, podendo",;  
  			     " ser multiplicador ou divisor."}    
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("B5_TCONDCL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

// LBX- Margem do valor agregado/alíquota de ICMS          
Aadd(aSX3,{"LBX",;					//Arquivo
	cOrdem,;				   		//Ordem
	"LBX_REDORI",;			   		//Campo
	"N",;					 		//Tipo
	5,;					   			//Tamanho
	2,;					  			//Decimal
	"%Red.de Ori",;				    //Titulo
	"%Red.de Ori",;				  	//Titulo SPA
	"%Red.de Ori",;				    //Titulo ENG
	"%Red.de Origem",;				//Descricao
	"%Red.de Origem",;			   	//Descricao SPA
	"%Red.de Origem",;			   	//Descricao ENG
	"@E 99.99",;					//Picture
	"Positivo()",;					//VALID
	X3_USADO_EMUSO,;				//USADO
	"",;						 	//RELACAO
	"",;					  		//F3
	1,;						  		//NIVEL
	X3_RESERV,;				 		//RESERV
	"",;							//CHECK
	"",;							//TRIGGER
	"T",;							//PROPRI
	"N",;							//BROWSE
	"A",;							//VISUAL
	"R",;							//CONTEXT
	"",;							//OBRIGAT
	"",;							//VLD	USER
	"",;							//CBOX
	"",;							//CBOX SPA
	"",;							//CBOX ENG
	"",;							//PICTVAR
	"",;							//WHEN
	"",;							//INIBRW
	"",;							//SXG
	""})							//FOLDER
aPHelpPor	:=	{"Porcentagem de redução de",;
  			     "base de calculo do ICMS na",;
  			     "operação de destino"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("LBX_REDORI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)			
					
Aadd(aSX3,{"LBX",;					//Arquivo
	cOrdem,;				   		//Ordem
	"LBX_REDDES",;			   		//Campo
	"N",;					 		//Tipo
	5,;					   			//Tamanho
	2,;					  			//Decimal
	"%Red.de Dest",;			    //Titulo
	"%Red.de Dest",;  			 	//Titulo SPA
	"%Red.de Dest",;     			//Titulo ENG
	"%Red.de Destino",;				//Descricao
	"%Red.de Destino",;			   	//Descricao SPA
	"%Red.de Destino",;			   	//Descricao ENG
	"@E 99.99",;					//Picture
	"Positivo()",;					//VALID
	X3_USADO_EMUSO,;				//USADO
	"",;						 	//RELACAO
	"",;					  		//F3
	1,;						  		//NIVEL
	X3_RESERV,;				 		//RESERV
	"",;							//CHECK
	"",;							//TRIGGER
	"T",;							//PROPRI
	"N",;							//BROWSE
	"A",;							//VISUAL
	"R",;							//CONTEXT
	"",;							//OBRIGAT
	"",;							//VLDUSER
	"",;							//CBOX
	"",;							//CBOX SPA
	"",;							//CBOX ENG
	"",;							//PICTVAR
	"",;							//WHEN
	"",;							//INIBRW
	"",;							//SXG
	""})							//FOLDER
aPHelpPor	:=	{"Porcentagem de redução de",;
  			     "base de calculo do ICMS na",;
  			     "operação de destino"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("LBX_REDDES",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	   


Aadd(aSX3,{"LDI",;					//Arquivo
	cOrdem,;				   		//Ordem
	"LDI_BASEIC",;			   		//Campo
	"N",;					 		//Tipo
	12,;				   			//Tamanho
	2,;					  			//Decimal
	"Base Icms",;		     	    //Titulo
	"Base Icms",;			 	 	//Titulo SPA
	"Base Icms",;			    	//Titulo ENG
	"Valor Base do Icms  ",;		//Descricao
	"Valor Base do Icms  ",;	   	//Descricao SPA
	"Valor Base do Icms  ",;	   	//Descricao ENG
	"@E 999,999,999.99",;			//Picture
	"Positivo()",;					//VALID
	X3_USADO_EMUSO,;				//USADO
	"",;						 	//RELACAO
	"",;					  		//F3
	1,;						  		//NIVEL
	X3_RESERV,;				 		//RESERV
	"",;							//CHECK
	"",;							//TRIGGER
	"S",;							//PROPRI
	"N",;							//BROWSE
	"A",;							//VISUAL
	"R",;							//CONTEXT
	"",;							//OBRIGAT
	"",;							//VLDUSER
	"",;							//CBOX
	"",;							//CBOX SPA
	"",;							//CBOX ENG
	"",;							//PICTVAR
	"",;							//WHEN
	"",;							//INIBRW
	"",;							//SXG
	""})							//FOLDER

Aadd(aSX3,{"LDI",;					//Arquivo
	cOrdem,;				   		//Ordem
	"LDI_CTORIG",;			   		//Campo
	"C",;					 		//Tipo
	3,;					   			//Tamanho
	0,;					  			//Decimal
	"Clas. Trib Ori",;              //"X3_TITULO"
	"Clas. Trib Ori",;              //"X3_TITSPA"
	"Clas. Trib Ori",;               //"X3_TITENG"
	"Clas. Trib Original",;      	//"X3_DESCRIC"
	"Clas. Trib Original",;      	//"X3_DESCSPA"
	"Clas. Trib Original",;      	//"X3_DESCENG"
	"@!",;                          //"X3_PICTURE"
	"",;							//VALID
	X3_USADO_EMUSO,;				//USADO
	"",;						 	//RELACAO
	"",;					  		//F3
	1,;						  		//NIVEL
	X3_RESERV,;				 		//RESERV
	"",;							//CHECK
	"",;							//TRIGGER
	"S",;							//PROPRI
	"N",;							//BROWSE
	"A",;							//VISUAL
	"R",;							//CONTEXT
	"",;							//OBRIGAT
	"",;							//VLDUSER
	"",;							//CBOX
	"",;							//CBOX SPA
	"",;							//CBOX ENG
	"",;							//PICTVAR
	"",;							//WHEN
	"",;							//INIBRW
	"",;							//SXG
	""})							//FOLDER     
	
	
Aadd(aSX3,{"SA2",;					//Arquivo
	cOrdem,;				   		//Ordem
	"A2_X_CT",;			   			//Campo
	"C",;					 		//Tipo
	3,;					   			//Tamanho
	0,;					  			//Decimal
	"Clas. Trib ",;                 //"X3_TITULO"
	"Clas. Trib ",;                 //"X3_TITSPA"
	"Clas. Trib ",;                 //"X3_TITENG"
	"Clas. Trib Original",;      	//"X3_DESCRIC"
	"Clas. Trib Original",;      	//"X3_DESCSPA"
	"Clas. Trib Original",;      	//"X3_DESCENG"
	"@!",;                          //"X3_PICTURE"
	"",;							//VALID 
	X3_USADO_EMUSO,;				//USADO 
	"",;						 	//RELACAO
	"LX5",;					  		//F3
	1,;						  		//NIVEL
	X3_RESERV,;				 		//RESERV
	"",;							//CHECK
	"",;							//TRIGGER
	"T",;							//PROPRI
	"N",;							//BROWSE
	"A",;							//VISUAL
	"R",;							//CONTEXT
	"",;							//OBRIGAT
	"ExistCpo('LX5','18'+M->A2_X_CT)",; //VLDUSER
	"",;							//CBOX
	"",;							//CBOX SPA
	"",;							//CBOX ENG
	"",;							//PICTVAR
	"",;							//WHEN
	"",;							//INIBRW
	"",;							//SXG
	""})							//FOLDER  
	
	
	
//
// Tabela LEY
//
aAdd( aSX3, { ;
	'LEY'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'LEY_COD'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Produto'															, ; //X3_TITULO
	'Cod.Produto'															, ; //X3_TITSPA
	'Cod.Produto'															, ; //X3_TITENG
	'Codigo do Produto.'													, ; //X3_DESCRIC
	'Codigo do Produto.'													, ; //X3_DESCSPA
	'Codigo do Produto.'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO															, ; //USADO 
	''																		, ; //X3_RELACAO
	'SB1'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	X3_RESERV																, ; //RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'T'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'EMPTY(M->LEY_COD) .AND. EMPTY(M->LEY_PROD)'							, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																			} ) //X3_FOLDER
aPHelpPor	:=	{'Informar o código',;
				 ' do produto referente a',;
  			     'este preço base.'}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("LEY_COD   ",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	  


//
// Tabela SF4
//
aAdd( aSX3, { ;
	'SF4'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'F4_T_OPNRE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Op.Nao Regul'															, ; //X3_TITULO
	'Op.Nao Regul'															, ; //X3_TITSPA
	'Op.Nao Regul'															, ; //X3_TITENG
	'Operac. Agente nao Regul.'												, ; //X3_DESCRIC
	'Operac. Agente nao Regul.'												, ; //X3_DESCSPA
	'Operac. Agente nao Regul.'												, ; //X3_DESCENG
	'9999999'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO															, ; //USADO 
	''																		, ; //X3_RELACAO
	'LJ1'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	X3_RESERV																, ; //RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'T'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		} ) //X3_FOLDER   
aPHelpPor	:=	{'Codigo de operação agente não regulado.'}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("SF4_T_OPNRE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	  

If dbSeek("C5_X_CTCLI")
    RecLock("SX3",.F.)
    SX3->X3_WHEN  := ""
    MsUnLock()
    aAdd(aArqUpd,"SC5")
EndIf

If dbSeek("F4_T_OPNRE")
    RecLock("SX3",.F.)
    SX3->X3_VLDUSER  := ""
    MsUnLock()
    aAdd(aArqUpd,"SF4")
EndIf

If dbSeek("A2_X_CT")
    RecLock("SX3",.F.)
    SX3->X3_VLDUSER  := 'ExistCpo("LX5","18"+M->A2_X_CT)'
    MsUnLock()
    aAdd(aArqUpd,"SA2")
EndIf

If SX3->(DbSeek("C6_X_VLVEN")) 
 	RecLock("SX3",.F.)
	SX3->X3_VISUAL := 'A'   
	SX3->X3_WHEN := ''
    MsUnlock()
EndIf  

If dbSeek("C6_X_FRETE")
    RecLock("SX3",.F.)
    SX3->X3_USADO  := X3_USADO_NAOUSADO
    SX3->X3_BROWSE  := "N"
    MsUnLock()
EndIf

If dbSeek("C6_X_PDESC")
    RecLock("SX3",.F.)
    SX3->X3_USADO  := X3_USADO_NAOUSADO
    SX3->X3_BROWSE  := "N"
    MsUnLock()
EndIf

If dbSeek("C6_X_VLVEN")
    RecLock("SX3",.F.)
    SX3->X3_USADO  := X3_USADO_NAOUSADO
    SX3->X3_BROWSE  := "N"
    MsUnLock()
EndIf

If dbSeek("A1_X_CT2")
    RecLock("SX3",.F.)
    SX3->X3_USADO  := X3_USADO_NAOUSADO
    SX3->X3_BROWSE  := "N"
    MsUnLock()
EndIf


//------------------ HELP -------------------------------
aPHelpPor := {"Cód. Class. Produto"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEZ_PROD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Informar o códigos de classificação",;
				" tributária do produto."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEZ_PROD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"UF Destino"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEZ_UF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Campo onde são identificadas as ",;
				" siglas dos Estados (UF) destino da",; 
				" nota fiscal."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEZ_UF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"PMPF"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEZ_PMPF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Campo onde será indicado o porcentual do",;
				" Preço Médio Ponderado Fiscal de destino."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEZ_PMPF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"MVA Interna"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEZ_MVAI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Campo onde será indicado o porcentual da",;
				" margem de valor agregado (MVA) da",;
				" operação interna."} 
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEZ_MVAI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"MVA Interestadual"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEZ_MVAE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Campo onde será indicado o porcentual da",;
				" margem de valor agregado (MVA) da ",;
				"operação interestadual."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEZ_MVAE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Tipo de Operação"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEZ_TPOP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Indica para qual tipo de operação",; 
				" (Pré-Nota) em que deverá ser",; 
				" aplicada a regra de MVA ou PMPF."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEZ_TPOP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Data validade inicial"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEZ_DATADE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Data de validade inicial da regra."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEZ_DATADE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Data validade final"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEZ_DATAAT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Data de validade final da regra."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEZ_DATAAT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Tipo de Operação"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBX_TPOP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Indica para qual tipo de operação",; 
				" (Pré-Nota) em que deverá ser",; 
				" aplicada a regra para o cálculo de",;
				" de ICMS Próprio e Substituto."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBX_TPOP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Class.Trib.Produto"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBX_PROD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Códigos de classificação Tributária",;
				" do produto. Podem ser digitadas",;
				" várias classificações tributárias",;
				" de produtos para a mesma regra de",;
				" aplicação de ICMS Próprio e Substituto."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBX_PROD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Class.Trib.Cliente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBX_CTCLI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Códigos de classificação Tributária",;
				" do cliente. Podem ser digitadas",;
				" várias classificações tributárias",;
				" de cliente para a mesma regra de",;
				" aplicação de ICMS Próprio e Substituto."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBX_CTCLI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


aPHelpPor := {"UF Destino"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBX_UF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Campo onde são identificadas as ",;
				" siglas dos Estados (UF) destino da",; 
				" nota fiscal."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBX_UF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Aliquota ICMS origem"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBX_ICMSPP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Identificador da alíquota de ICMS",;
				" próprio da operação."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBX_ICMSPP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Aliquota ICMS destino"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBX_ICMSST",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Identificador da alíquota de ICMS",;
				" substituto da operação."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBX_ICMSST",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Data validade inicial"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBX_DATADE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Data de validade inicial da regra."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBX_DATADE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Data validade final"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBX_DATAAT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Data de validade final da regra."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBX_DATAAT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"%Red.de Origem"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBX_REDORI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Porcentagem de redução de base de ",;
				" cálculo do ICMS na Operação de origem",;
				" demonstrada no DANFE em informações ",;
				" complementares."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBX_REDORI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"%Red.de Origem"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBX_REDDES",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Porcentagem de redução de base de ",;
				" cálculo do ICMS na Operação de destino",;
				" demonstrada no DANFE em informações ",;
				" complementares."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBX_REDDES",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


aPHelpPor := {"Cód. Class. Produto"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEY_PROD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Informar o códigos de classificação",;
				" tributária do produto."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEY_PROD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"UF Destino"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEY_UF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Campo onde são identificadas as ",;
				" siglas dos Estados (UF) destino da",; 
				" nota fiscal."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEY_UF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Preço Base"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEY_PRBASE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Informar o valor de preço base."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEY_PRBASE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Data validade inicial"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEY_DATADE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Data de validade inicial da regra."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEY_DATADE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Data validade final"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEY_DATAAT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Data de validade final da regra."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEY_DATAAT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Código do Produto"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEY_COD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Informar o Código de produto.",;
				" Considera a regra em ",;
				"Class. Fiscal ou Cód. de Produto"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLEY_COD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


aPHelpPor := {"Class.Trib.Cliente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBV_CLASCL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Códigos de classificação Tributária",;
				" do produto. Podem ser digitadas",;
				" várias classificações tributárias",;
				" de cliente para a mesma regra de",;
				" aplicação Class. Fiscal Automática."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBV_CLASCL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Tipo entrada / saída"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBV_TES",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Código do Tipo de Saída a ser preenchido",;
				" no Pedido de Venda (Pré-Nota) todas as",;
				" condições da regra forem atendidas",;
				" pelo item da Pré-Nota."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBV_TES",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Descricao da Operação"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBV_DESCR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Campo para informarmos uma descrição",;
				" que identifique esta regra ",;
				" (apenas descritivo).",;
 				" Ex: Venda de Gasolina C para",;
 				" Consumidores Contribuintes."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBV_DESCR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Cod.mensagens padrão"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBV_MENS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Campo onde serão indicados os códigos e",;
				" fórmulas pertinentes a mensagens da ",;
				" operação impressas no DANFE em ",;
				" informações complementares."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PLBV_MENS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


aPHelpPor := {"Tipo de Operação"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PC6_X_TPOP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Informar o código de tipo de operação",;
				" relacionado ao cadastros para efeito",;
				" de cálculo."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PC6_X_TPOP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Class.Trib.Produto"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PB1_X_CT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Código de classificação Tributária",;
				" do produto."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PB1_X_CT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Class.Trib.cliente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA1_X_CT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Código de classificação Tributária",;
				" do cliente."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA1_X_CT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Class.Trib.fornecedor"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA2_X_CT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Código de classificação Tributária",;
				" do fornecedor."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA2_X_CT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Código de operação AR"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PF4_T_OPNRE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Código de operação agente não regulado.",;
			    " Conforme tabela disponibilizada pela ",;
			    "ANP."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PF4_T_OPNRE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Código de operação AR"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PF4_T_OPSIM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Código de operação agente regulado.",;
				" Conforme tabela disponibilizada pela ",;
				"ANP."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PF4_T_OPSIM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Cód. Mun. iSIMP"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA1_T_MUNSI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Informar o código do Município SIMP.",;
				" Conforme tabela disponibilizada pela ",;
				"ANP."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA1_T_MUNSI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Cód. i-SIMP do Pais"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA1_T_PAISI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Informar o código do País SIMP.",;
				" Conforme tabela disponibilizada pela",;
				" ANP."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA1_T_PAISI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Cód. da Instalação SIMP"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA1_T_INST",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Informar o código da Instalação SIMP.",;
				" Conforme tabela disponibilizada ",;
				"pela ANP."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA1_T_INST",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Cód. da Atividade Econômica"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA1_T_ATVSI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Código da Atividade Econômica SIMP.",;
				" Conforme tabela disponibilizada",;
				" pela ANP."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA1_T_ATVSI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Cód. SIMP do ARI."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA1_T_CODSI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Código SIMP do ARI - Agente Regulado ",;
				"Informante. Conforme tabela ",;
				"disponibilizada pela ANP."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA1_T_CODSI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//-----

aPHelpPor := {"Cód. Mun. iSIMP"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA2_T_MUNSI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Informar o código do Município SIMP.",;
					" Conforme tabela disponibilizada pela ",;
					" ANP."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA2_T_MUNSI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Cód. i-SIMP do Pais"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA2_T_PAISI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Informar o código do País SIMP.",;
					" Conforme tabela disponibilizada",;
					" pela ANP."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA2_T_PAISI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Cód. da Instalação SIMP"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA2_T_INST",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Informar o código da Instalação SIMP.",;
					" Conforme tabela disponibilizada",;
					" pela ANP."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA2_T_INST",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Informar o código da Atividade Econômica"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA2_T_ATVSI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Código da Atividade Econômica SIMP.",;
				" Conforme tabela disponibilizada pela ",; 
				"ANP."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA2_T_ATVSI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Cód. SIMP do ARI."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA2_T_CODSI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Código SIMP do ARI-Agente Regulado ",;
				"Informante. Conforme tabela ",;
				"disponibilizada pela ANP."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA_T_CODSI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Código do SIMP"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PB1_CODSIMP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Informar o código do SIMP do Produto."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PB1_CODSIMP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


aPHelpPor := {"Conversor 1ª UM DCL"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PB5_CDCL1",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Informar o Fator de Conversão."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PB5_CDCL1",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


aPHelpPor := {"Conversor 1ª UM DCL"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PB5_TCDCL1",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Tipo de Conversão (Se Multiplicação ",;
				"ou Divisão) para a Primeira",;
				" Unidade de Medida."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PB5_TCDCL1",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


aPHelpPor := {"Cód. da Embarcação"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PC5_T_EMBAR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Informar o Cód. da Embarcação caso o modal",;
				" selecionado seja AQUAVIÁRIO."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PC5_T_EMBAR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


aPHelpPor := {"Cód. da Modal"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PC5_T_MODAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Informar o Modal de Transporte."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PC5_T_MODAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


aPHelpPor := {"Cód. do Vasilhame GLP"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PC5_T_VGLP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Informar o Código do Vasilhame GLP caso ",;
				" operação com GLP."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PC5_T_VGLP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


aPHelpPor := {"Classif.Tribut. cliente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PC5_X_CTCLI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
aPHelpPor := {"Informar o código de classificação",;
				" tributária do cliente."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PC5_X_CTCLI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


ProcRegua(Len(aSX3))


dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³A ordem sera analisada no momento da gravacao visto que    ³
			//³a base pode conter alguns dos campos informados neste      ³
			//³fonte para gravacao. Neste caso, se definissemos a ordem   ³
			//³no momento da criacao do array aSX3, algumas ordem ficariam³
			//³perdidas no SX3.                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cOrdem		:= ProxOrdem(aSX3[i,1])
			aSX3[i,2] 	:= cOrdem
			//
			lSX3	:= .T.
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
			IncProc("Atualizando Dicionário de Dados...") 
		EndIf
	EndIf
Next i

If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DCLAtuSX1 ³ Autor ³Luciana Pires          ³ Data ³21/02/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX1                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao Template DCL                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function DCLAtuSX1()

Local lSX1	 	 := .F.                              
Local cTexto     := ""

If cPaisLoc=="BRA"    

	dbSelectArea("SX1")
	SIX->(DbSetOrder(1))	

	If SX1->(dbSeek(PadR("CPR001",Len(SX1->X1_GRUPO))))	
	
		Do while SX1->X1_GRUPO == (PadR("CPR001",Len(SX1->X1_GRUPO)))
			RecLock("SX1",.F.)
			SX1->(dbDelete())		
			MsUnLock()
			SX1->(DBSKIP())			
			lSX1 := .T.			
		Enddo	
		
	EndIf	
	If SX1->(dbSeek(PadR("TDCFA6",Len(SX1->X1_GRUPO))))	
	
		Do while SX1->X1_GRUPO == (PadR("TDCFA6",Len(SX1->X1_GRUPO)))
			RecLock("SX1",.F.)
			SX1->(dbDelete())		
			MsUnLock()
			SX1->(DBSKIP())			
			lSX1 := .T.			
		Enddo	
		
	EndIf	
	
EndIf	

If lSX1 
	cTexto := "Foram atualizadas as perguntas"+CHR(13)+CHR(10)
EndIf

	
Return cTexto	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DCLAtuLXB ³ Autor ³Luciana Pires          ³ Data ³30/06/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do LXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao Template DCL                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DCLAtuLXB()

Local aLXB   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lLXB	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut:= { "LXB_FILIAL","LXB_CAMPO","LXB_TABELA","LXB_FILTRO","LXB_INCLUI"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Implementacao consultas      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aLXB,{"  ","A1_T_MUNSI","06","","1"})
AADD(aLXB,{"  ","A2_T_MUNSI","06","","1"})
AADD(aLXB,{"  ","A1_T_ATVSI","07","","1"})
AADD(aLXB,{"  ","A2_T_ATVSI","04","","1"})
AADD(aLXB,{"  ","A1_T_PAISI","08","","1"})
AADD(aLXB,{"  ","A2_T_PAISI","08","","1"})
AADD(aLXB,{"  ","LHY_UNMED","12","","1"})
AADD(aLXB,{"  ","LI1_UNMEDI","12","","1"})
AADD(aLXB,{"  ","C5_T_VGLP","13","","1"})
AADD(aLXB,{"  ","D1_T_VGLP","13","","1"})
AADD(aLXB,{"  ","C5_T_MODAL","05","","1"})
AADD(aLXB,{"  ","D1_T_MODAL","05","","1"})
AADD(aLXB,{"  ","LEZ_PROD","17","","1"})
AADD(aLXB,{"  ","LBV_TIPOOP","19","","1"})
AADD(aLXB,{"  ","LBV_ESTADO","16","","1"})
AADD(aLXB,{"  ","LBV_CLASCL","18","","1"})
AADD(aLXB,{"  ","LBV_CLASPR","17","","1"})
AADD(aLXB,{"  ","LBX_TPOP","19","","1"})
AADD(aLXB,{"  ","LBX_PROD","17","","1"})
AADD(aLXB,{"  ","LBX_CTCLI","18","","1"})
AADD(aLXB,{"  ","LEY_PROD","17","","1"})
AADD(aLXB,{"  ","LEZ_PROD","17","","1"})
AADD(aLXB,{"  ","LEZ_TPOP","19","","1"})
AADD(aLXB,{"  ","LFV_GRUPO","17","","1"})
AADD(aLXB,{"  ","LHJ_PROD","17","","1"})                                               
AADD(aLXB,{"  ","A1_X_CT","18","","1"})
AADD(aLXB,{"  ","A2_X_CT","18","","1"})
AADD(aLXB,{"  ","A1_X_CT2","18","","1"})
AADD(aLXB,{"  ","C5_X_CTCLI","18","","1"})
AADD(aLXB,{"  ","C6_X_TPOP","19","","1"})
AADD(aLXB,{"  ","B1_X_CT","17","","1"})

ProcRegua(Len(aLXB))
If AliasIndic("LXB")
	dbSelectArea("LXB")
	dbSetOrder(1)
	For i:= 1 To Len(aLXB)
		If !Empty(aLXB[i][2])
			If !dbSeek(aLXB[i,1]+aLXB[i,2])
				lLXB	:= .T.
				If !(aLXB[i,2]$cAlias)
					cAlias += aLXB[i,2]+"/"
				EndIf
				RecLock("LXB",.T.)
				For j:=1 To Len(aLXB[i])
					If !Empty(FieldName(FieldPos(aEstrut[j])))
						FieldPut(FieldPos(aEstrut[j]),aLXB[i,j])
					EndIf
				Next j
				
				dbCommit()
				MsUnLock()
				IncProc("Atualizando Consultas...")
			EndIf
		EndIf
	Next i
Endif
If lLXB
	cTexto := 'Incluidos novas consultas. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
EndIf
dbselectarea("SXB")
SXB->(dbSetOrder(1))
If (SXB->(DbSeek("LXB")))
	While !SXB->(Eof()) .and. SXB->XB_ALIAS == AvKey("LXB","XB_ALIAS")
		RecLock("SXB",.F.)
		SXB->(dbDelete())
		MsUnLock()
		SXB->(DbSkip())
	EndDo
endif

dbSelectArea("SX3")
SX3->(dbSetOrder(2))
If DbSeek("LXB_CAMPO") .And. !Empty(SX3->X3_F3)
	RecLock("SX3")
	SX3->X3_F3   := ""
	MsUnLock()		
EndIf

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Luciana Pires         ³ Data ³07/03/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao DCL                                            ³±±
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
	Aviso( "Atenção !", "Não foi possível a abertura da tabela de empresas de forma exclusiva!", { "Ok" }, 2 ) 
EndIf                                 

Return( lOpen ) 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdem ºAutor  ³Luciana Pires       º Data ³  07/03/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a proxima ordem no SX3 para criacao de novos camposº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Atualizacao DCL                                             º±±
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
                               
                            
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    DCLtuSX6    ³ Autor ³Jorge Souza		    ³ Data ³22/10/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDDCL                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function DCLtuSX6()

Local aSX6   	:= {}
Local aEstrut	:= {}
Local nX     	:= 0
Local lSX6		:= .F.
Local j      	:= 0
Local cTexto 	:= ''
Local cAlias 	:= ''  
Local cFilTam	:= Space(TAMSX3("B1_FILIAL")[1])


aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}


AADD( aSX6, { ;
	cFilTam															     	, ; //X6_FIL
	'MV_DIEB100'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Código da Classificação Tributária do Diesel B100' 					, ; //X6_DESCRIC
	'Código da Classificação Tributária do Diesel B100'						, ; //X6_DSCSPA
	'Código da Classificação Tributária do Diesel B100'						, ; //X6_DSCENG
	''			 											  				, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'DIE'																	, ; //X6_CONTEUD
	'DIE'																	, ; //X6_CONTSPA
	'DIE'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 																	    //X6_PYME  
	          
	AADD( aSX6, { ;
	cFilTam															     	, ; //X6_FIL
	'MV_CFOTRAN'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Informar o CFOP de transferência a ser considerado.' 					, ; //X6_DESCRIC
	'Informar o CFOP de transferência a ser considerado.'					, ; //X6_DSCSPA
	'Informar o CFOP de transferência a ser considerado.'					, ; //X6_DSCENG
	''			 											  				, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'5658/5659'																, ; //X6_CONTEUD
	'5658/5659'																, ; //X6_CONTSPA
	'5658/5659'																, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 																	    //X6_PYME  

	AADD( aSX6, { ;
	cFilTam															     	, ; //X6_FIL
	'MV_CFOPDPR'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Informar o CFOP de produção própria.'				 					, ; //X6_DESCRIC
	'Informar o CFOP de produção própria.'									, ; //X6_DSCSPA
	'Informar o CFOP de produção própria.'									, ; //X6_DSCENG
	''			 											  				, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'6101'															   		, ; //X6_CONTEUD
	'6101'															   		, ; //X6_CONTSPA
	'6101'															   		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 																	    //X6_PYME  
	
	AADD( aSX6, { ;
	cFilTam															     	, ; //X6_FIL
	'MV_TMGANHO'														   	, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Informar o código de tipo de movimento, '			 					, ; //X6_DESCRIC
	'Informar o código de tipo de movimento, '								, ; //X6_DSCSPA
	'Informar o código de tipo de movimento, '								, ; //X6_DSCENG
	'referente ao Ganho para atualização da tabela LDI. '			  		, ; //X6_DESC1
	'referente ao Ganho para atualização da tabela LDI. '					, ; //X6_DSCSPA1
	'referente ao Ganho para atualização da tabela LDI. '					, ; //X6_DSCENG1
	'Separação por barra( / ).'												, ; //X6_DESC2
	'Separação por barra( / ).'												, ; //X6_DSCSPA2
	'Separação por barra( / ).'										    	, ; //X6_DSCENG2
	''															   			, ; //X6_CONTEUD
	''															   	   		, ; //X6_CONTSPA
	''															   	   		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 																	    //X6_PYME  
	
	AADD( aSX6, { ;
	cFilTam															     	, ; //X6_FIL
	'MV_TMPERDA'														   	, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Informar o código de tipo de movimento, '			 					, ; //X6_DESCRIC
	'Informar o código de tipo de movimento, '								, ; //X6_DSCSPA
	'Informar o código de tipo de movimento, '								, ; //X6_DSCENG
	'referente a Perda para atualização da tabela LDI.'					    , ; //X6_DESC1
	'referente a Perda para atualização da tabela LDI.'						, ; //X6_DSCSPA1
	'referente a Perda para atualização da tabela LDI.'						, ; //X6_DSCENG1
	'Separação por barra( / ).'												, ; //X6_DESC2
	'Separação por barra( / ).'												, ; //X6_DSCSPA2
	'Separação por barra( / ).'												, ; //X6_DSCENG2
	''															   			, ; //X6_CONTEUD
	''															   	   		, ; //X6_CONTSPA
	''															   	   		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 																	    //X6_PYME   
	
	AADD( aSX6, { ;
	cFilTam															     	, ; //X6_FIL
	'MV_ANECON'														 	  	, ; //X6_VAR
	'C'																   		, ; //X6_TIPO
	'Informar o CFOP de consumidor.'			 		   			  		, ; //X6_DESCRIC
	'Informar o CFOP de consumidor.'			 		   					, ; //X6_DSCSPA
	'Informar o CFOP de consumidor.'			 		   					, ; //X6_DSCENG
	'Separação por barra( / ).'											    , ; //X6_DESC1
	'Separação por barra( / ).'												, ; //X6_DSCSPA1
	'Separação por barra( / ).'  											, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''															   			, ; //X6_CONTEUD
	''															   	   		, ; //X6_CONTSPA
	''															   	   		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 																	    //X6_PYME   
	
	AADD( aSX6, { ;
	cFilTam															     	, ; //X6_FIL
	'MV_ANECOZ'														 	  	, ; //X6_VAR
	'C'																   		, ; //X6_TIPO
	'Informar o CFOP de Comercializacão '			 		   			 	, ; //X6_DESCRIC
	'Informar o CFOP de comercialização '			 		   				, ; //X6_DSCSPA
	'Informar o CFOP de comercialização '			 		   				, ; //X6_DSCENG
	'junto a TRR e Revendedor.'												, ; //X6_DESC1
	'junto a TRR e Revendedor.'												, ; //X6_DSCSPA1
	'junto a TRR e Revendedor.'		  										, ; //X6_DSCENG1
	'Separação por barra( / ).'												, ; //X6_DESC2
	'Separação por barra( / ).'												, ; //X6_DSCSPA2
	'Separação por barra( / ).'												, ; //X6_DSCENG2
	''															   			, ; //X6_CONTEUD
	''															   	   		, ; //X6_CONTSPA
	''															   	   		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 																	    //X6_PYME 
	 
	AADD( aSX6, { ;
	cFilTam															     	, ; //X6_FIL
	'MV_GASA'														 	  	, ; //X6_VAR
	'C'																   		, ; //X6_TIPO
	'Informar o código de classificação '			 		   			 	, ; //X6_DESCRIC
	'Informar o código de classificação '			 		   				, ; //X6_DSCSPA
	'Informar o código de classificação '			 		   				, ; //X6_DSCENG
	'tributária para Gasolina A.'											, ; //X6_DESC1
	'tributária para Gasolina A.'											, ; //X6_DSCSPA1
	'tributária para Gasolina A.'		  									, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''															   			, ; //X6_CONTEUD
	''															   	   		, ; //X6_CONTSPA
	''															   	   		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 																	    //X6_PYME 
	
	AADD( aSX6, { ;
	cFilTam															     	, ; //X6_FIL
	'MV_GASC'														 	  	, ; //X6_VAR
	'C'																   		, ; //X6_TIPO
	'Informar o código de classificação '			 		   			 	, ; //X6_DESCRIC
	'Informar o código de classificação '			 		   				, ; //X6_DSCSPA
	'Informar o código de classificação '			 		   				, ; //X6_DSCENG
	'tributária para Gasolina C.'											, ; //X6_DESC1
	'tributária para Gasolina C.'											, ; //X6_DSCSPA1
	'tributária para Gasolina C.'		  									, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''															   			, ; //X6_CONTEUD
	''															   	   		, ; //X6_CONTSPA
	''															   	   		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 																	    //X6_PYME 
    
	AADD( aSX6, { ;
	cFilTam															     	, ; //X6_FIL
	'MV_AEAC'														 	  	, ; //X6_VAR
	'C'																   		, ; //X6_TIPO
	'Informar o código de classificação '			 		   			 	, ; //X6_DESCRIC
	'Informar o código de classificação '			 		   				, ; //X6_DSCSPA
	'Informar o código de classificação '			 		   				, ; //X6_DSCENG
	'tributária para AEAC.'		 											, ; //X6_DESC1
	'tributária para AEAC.'			  										, ; //X6_DSCSPA1
	'tributária para AEAC.'		  		 									, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''															   			, ; //X6_CONTEUD
	''															   	   		, ; //X6_CONTSPA
	''															   	   		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 																	    //X6_PYME  
	
	AADD( aSX6, { ;
	cFilTam															     	, ; //X6_FIL
	'MV_DIECT'														 	  	, ; //X6_VAR
	'C'																   		, ; //X6_TIPO
	'Informar o código de classificação '			 		   			 	, ; //X6_DESCRIC
	'Informar o código de classificação '			 		   				, ; //X6_DSCSPA
	'Informar o código de classificação '			 		   				, ; //X6_DSCENG
	'tributária para o Diesel.'		 										, ; //X6_DESC1
	'tributária para o Diesel.'			  									, ; //X6_DSCSPA1
	'tributária para o Diesel.'	  		 									, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''															   			, ; //X6_CONTEUD
	''															   	   		, ; //X6_CONTSPA
	''															   	   		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 																	    //X6_PYME   
	
	AADD( aSX6, { ;
	cFilTam															     	, ; //X6_FIL
	'MV_DIEBX'														 	  	, ; //X6_VAR
	'C'																   		, ; //X6_TIPO
	'Informar o código de classificação '			 		   			 	, ; //X6_DESCRIC
	'Informar o código de classificação '			 		   				, ; //X6_DSCSPA
	'Informar o código de classificação '			 		   				, ; //X6_DSCENG
	'tributária para o Diesel BX.'		 									, ; //X6_DESC1
	'tributária para o Diesel BX.'			  								, ; //X6_DSCSPA1
	'tributária para o Diesel BX.'	  		 								, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''															   			, ; //X6_CONTEUD
	''															   	   		, ; //X6_CONTSPA
	''															   	   		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 																	    //X6_PYME
	
	AADD( aSX6, { ;
	cFilTam															     	, ; //X6_FIL
	'MV_AEHC'														 	  	, ; //X6_VAR
	'C'																   		, ; //X6_TIPO
	'Informar o código de classificação '			 		   			 	, ; //X6_DESCRIC
	'Informar o código de classificação '			 		   				, ; //X6_DSCSPA
	'Informar o código de classificação '			 		   				, ; //X6_DSCENG
	'tributária para AEHC.'		 											, ; //X6_DESC1
	'tributária para AEHC.'			  										, ; //X6_DSCSPA1
	'tributária para AEHC.'		  		 									, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''															   			, ; //X6_CONTEUD
	''															   	   		, ; //X6_CONTSPA
	''															   	   		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 																	    //X6_PYME  
	        
	AADD( aSX6, { ;
	cFilTam															     	, ; //X6_FIL
	'MV_CONGEN'														 	  	, ; //X6_VAR
	'C'																   		, ; //X6_TIPO
	'Informar o código de classificação '			 		   			 	, ; //X6_DESCRIC
	'Informar o código de classificação '			 		   				, ; //X6_DSCSPA
	'Informar o código de classificação '			 		   				, ; //X6_DSCENG
	'para venda congênere. Referência A1_X_CT.'		 						, ; //X6_DESC1
	'para venda congênere. Referência A1_X_CT.'			  					, ; //X6_DSCSPA1
	'para venda congênere. Referência A1_X_CT.'		  		 				, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''															   			, ; //X6_CONTEUD
	''															   	   		, ; //X6_CONTSPA
	''															   	   		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 																	    //X6_PYME  
	                                                                                      
	AADD( aSX6, { ;
	cFilTam															     	, ; //X6_FIL
	'MV_RECPRC'													 	  	, ; //X6_VAR
	'L'																   		, ; //X6_TIPO
	'Determinar se deverá ser desconsiderado '	  			 				, ; //X6_DESCRIC
	'Determinar se deverá ser desconsiderado '			 		   			, ; //X6_DSCSPA
	'Determinar se deverá ser desconsiderado '			 		   			, ; //X6_DSCENG
	'o recalculo sobre Preço Final. '		 					  			, ; //X6_DESC1
	'o recalculo sobre Preço Final. '			  							, ; //X6_DSCSPA1
	'o recalculo sobre Preço Final. '		  		 						, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.F.'															   		, ; //X6_CONTEUD
	'.F.'															   		, ; //X6_CONTSPA
	'.F.'															   		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 																	    //X6_PYME  

	AADD( aSX6, { ;
	cFilTam															     	, ; //X6_FIL
	'MV_REFINA'														 	  	, ; //X6_VAR
	'C'																   		, ; //X6_TIPO
	'Informar o código de classificação '			 		   			 	, ; //X6_DESCRIC
	'Informar o código de classificação '			 		   				, ; //X6_DSCSPA
	'Informar o código de classificação '			 		   				, ; //X6_DSCENG
	'para Refinaria, Referência A1_X_CT ' 									, ; //X6_DESC1
	'para Refinaria, Referência A1_X_CT '	  								, ; //X6_DSCSPA1
	'para Refinaria, Referência A1_X_CT '		 							, ; //X6_DSCENG1
	'ou A2_X_CT.'															, ; //X6_DESC2
	'ou A2_X_CT.'															, ; //X6_DSCSPA2
	'ou A2_X_CT.'															, ; //X6_DSCENG2
	''															   			, ; //X6_CONTEUD
	''															   	   		, ; //X6_CONTSPA
	''															   	   		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 																	    //X6_PYME 
	
	AADD( aSX6, { ;
	cFilTam															     	, ; //X6_FIL
	'MV_CFOTER'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Informar o CFOP de operação adquirida '		 	 					, ; //X6_DESCRIC
	'Informar o CFOP de operação adquirida '		 	 					, ; //X6_DSCSPA
	'Informar o CFOP de operação adquirida ' 	 							, ; //X6_DSCENG
	'de terceiros.'			 								  				, ; //X6_DESC1
	'de terceiros.'															, ; //X6_DSCSPA1
	'de terceiros.'															, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'5659/6102'																, ; //X6_CONTEUD
	'5659/6102'																, ; //X6_CONTSPA
	'5659/6102'																, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 																	    //X6_PYME  
	
	AADD( aSX6, { ;
	cFilTam															     	, ; //X6_FIL
	'MV_QUANTGA'																, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	'Informar a quantidade de Gasolina A, '			 	 					, ; //X6_DESCRIC
	'Informar a quantidade de Gasolina A, '		 	 		   				, ; //X6_DSCSPA
	'Informar a quantidade de Gasolina A, '	 						  		, ; //X6_DSCENG
	'proporção da MP.'							  			  				, ; //X6_DESC1
	'proporção da MP.'										  				, ; //X6_DSCSPA1
	'proporção da MP.'										  				, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''															  			, ; //X6_CONTEUD
	''															   			, ; //X6_CONTSPA
	''															  			, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 																	    //X6_PYME  
	
	AADD( aSX6, { ;
	cFilTam															     	, ; //X6_FIL
	'MV_QUANTOD'															, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	'Informar a quantidade de Óleo Diesel,'			 	 					, ; //X6_DESCRIC
	'Informar a quantidade de Óleo Diesel,'		 	 		   				, ; //X6_DSCSPA
	'Informar a quantidade de Óleo Diesel,'	 						  		, ; //X6_DSCENG
	'proporção da MP.'			 				  			  				, ; //X6_DESC1
	'proporção da MP.'										  				, ; //X6_DSCSPA1
	'proporção da MP.'										  				, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''															  			, ; //X6_CONTEUD
	''															   			, ; //X6_CONTSPA
	''															  			, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 																	    //X6_PYME  
	
	AADD( aSX6, { ;
	cFilTam															     	, ; //X6_FIL
	'MV_QUANTQA'															, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	'Informar a quantidade de QAV querosene de aviação,'				, ; //X6_DESCRIC
	'Informar a quantidade de QAV querosene de aviação,'				, ; //X6_DSCSPA
	'Informar a quantidade de QAV querosene de aviação,'	 	 		, ; //X6_DSCENG
	'proporção da MP.'			 				  			  				, ; //X6_DESC1
	'proporção da MP.'										  				, ; //X6_DSCSPA1
	'proporção da MP.'										  				, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''															  			, ; //X6_CONTEUD
	''															   			, ; //X6_CONTSPA
	''															  			, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 																	    //X6_PYME 
	
	AADD( aSX6, { ;
	cFilTam															, ; //X6_FIL
	'MV_SCANC12'														, ; //X6_VAR
	'N'																	, ; //X6_TIPO
	'Informar o percentual de Diesel  '			 	 			, ; //X6_DESCRIC
	'Informar o percentual de Diesel  '		 	 		   		, ; //X6_DSCSPA
	'Informar o percentual de Diesel  '	 						, ; //X6_DSCENG
	'(Campo 20 do registro tipo '			  		  				, ; //X6_DESC1
	'(Campo 20 do registro tipo '					  				, ; //X6_DSCSPA1
	'(Campo 20 do registro tipo '					  				, ; //X6_DSCENG1
	'40 do manual do SCANC.)'											, ; //X6_DESC2
	'40 do manual do SCANC.)'											, ; //X6_DSCSPA2
	'40 do manual do SCANC.)'											, ; //X6_DSCENG2
	''															  			, ; //X6_CONTEUD
	''															   			, ; //X6_CONTSPA
	''															  			, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 																	    //X6_PYME  

	AADD( aSX6, { ;
	cFilTam															, ; //X6_FIL
	'MV_PROGASA'														, ; //X6_VAR
	'C'																   	, ; //X6_TIPO
	'Informar o código do produto Gasolina A '			 		   	, ; //X6_DESCRIC
	'Informar o código do produto Gasolina A '	   					, ; //X6_DSCSPA
	'Informar o código do produto Gasolina A '	   					, ; //X6_DSCENG
	'de acordo com a tabela 4.1 do '								, ; //X6_DESC1
	'de acordo com a tabela 4.1 do '								, ; //X6_DSCSPA1
	'de acordo com a tabela 4.1 do '								, ; //X6_DSCENG1
	'manual - Scanc.'													, ; //X6_DESC2
	'manual - Scanc.'													, ; //X6_DSCSPA2
	'manual - Scanc.'													, ; //X6_DSCENG2
	''															   			, ; //X6_CONTEUD
	''															   	   		, ; //X6_CONTSPA
	''															   	   		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 															    //X6_PYME 

	AADD( aSX6, { ;
	cFilTam														, ; //X6_FIL
	'MV_PRODIE'													, ; //X6_VAR
	'C'																, ; //X6_TIPO
	'Informar o código do produto Diesel '			 		   	, ; //X6_DESCRIC
	'Informar o código do produto Diesel '	   					, ; //X6_DSCSPA
	'Informar o código do produto Diesel '	   					, ; //X6_DSCENG
	'de acordo com a tabela 4.1 do '							, ; //X6_DESC1
	'de acordo com a tabela 4.1 do '							, ; //X6_DSCSPA1
	'de acordo com a tabela 4.1 do '							, ; //X6_DSCENG1
	'manual - Scanc.'												, ; //X6_DESC2
	'manual - Scanc.'												, ; //X6_DSCSPA2
	'manual - Scanc.'												, ; //X6_DSCENG2
	''															   			, ; //X6_CONTEUD
	''															   	   		, ; //X6_CONTSPA
	''															   	   		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'} ) 															    //X6_PYME

	AADD( aSX6, { ;
   cFilTam                                                                                                                                              , ; //X6_FIL
   'MV_T_SKPLO'                                                                                                                               , ; //X6_VAR
   'C'                                                                                                                                                        , ; //X6_TIPO
   'Informar o código do local de  '                                                                                             , ; //X6_DESCRIC
   'Informar o código do local de  '                                                                                              , ; //X6_DSCSPA
   'Informar o código do local de  '                                                                                              , ; //X6_DSCENG
   'estoque a desconsiderar nos saldos '                                                                                  , ; //X6_DESC1
   'estoque a desconsiderar nos saldos '                                                                                  , ; //X6_DSCSPA1
   'estoque a desconsiderar nos saldos '                                                                                  , ; //X6_DSCENG1
   'iniciais e finais do SIMP   '                                                                                                         , ; //X6_DESC2
   'iniciais e finais do SIMP   '                                                                                                         , ; //X6_DSCSPA2
   'iniciais e finais do SIMP   '                                                                                                         , ; //X6_DSCENG2
   ''                                                                                                                                                           , ; //X6_CONTEUD
   ''                                                                                                                                                           , ; //X6_CONTSPA
   ''                                                                                                                                                           , ; //X6_CONTENG
   'S'                                                                                                                                                        , ; //X6_PROPRI
   'S'} )                                                                                                                                                        //X6_PYME





dbSelectArea("SX6")
dbSetOrder(1)        

For nX:= 1 To Len(aSX6)
	If !Empty(aSX6[nX][2])   			
		If !SX6->(dbSeek(aSX6[nX,1]+aSX6[nX,2]))
		   	If !(aSX6[nX,2]$cAlias)
				cAlias += aSX6[nX,2]+"/ "
			EndIf 
		   		lSX6	:= .T. 
		   		RecLock("SX6",.T.)
				For j:=1 To Len(aSX6[nX])
		   	  		If !Empty(FieldName(FieldPos(aEstrut[j])))
			   			FieldPut(FieldPos(aEstrut[j]),aSX6[nX,j])
			  		EndIf
	   	 		Next j 
			dbCommit()
	   		MsUnLock()
		  	Endif
		IncProc("Atualizando Dicionário de Dados...") 
		EndIf
Next nX
       

If lSX6
	cTexto := 'Foi atualizado os parâmetros '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto





/*
±±³Fun‡…o    ³FISAtuSX7 ³ Autor ³Jorge Souza³ Data ³18/12/2014³±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                 ³±±
*/
Function DCLAtuSX7()
Local aSX7   := {}
Local aEstrut:= {}
Local aClient:= {}
Local cCampo := ""
Local cTexto	:= ""
Local nX     := 0
Local nY     := 0
Local nPos   := 0
Local lSX7		:= .F.
Local cAlias	:= ""

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}
dbSelectArea("SX7")
dbSetOrder(1)


If (SX7->(DbSeek("C6_QTDVEN")))
	While !(EOF()) .AND. Alltrim(SX7->X7_CAMPO) == "C6_QTDVEN"
		If Alltrim(SX7->X7_REGRA) == 'T_TDCFG002()'
			RecLock("SX7",.F.)
			SX7->(dbDelete())
			MsUnLock()
		Endif
		SX7->(DbSkip())
	EndDo
endif

If (SX7->(DbSeek("C6_X_VLVEN")))
	While !(EOF()) .AND. Alltrim(SX7->X7_CAMPO) == "C6_X_VLVEN"
		If Alltrim(SX7->X7_REGRA) == 'T_TDCFG002()'
			RecLock("SX7",.F.)
			SX7->(dbDelete())
			MsUnLock()
		Endif
		SX7->(DbSkip())
	EndDo
endif

If (SX7->(DbSeek("C6_X_PDESC")))
	While !(EOF()) .AND. Alltrim(SX7->X7_CAMPO) == "C6_X_PDESC"
		If Alltrim(SX7->X7_REGRA) == 'T_TDCFG002()'
			RecLock("SX7",.F.)
			SX7->(dbDelete())
			MsUnLock()
		Endif
		SX7->(DbSkip())
	EndDo
endif

If (SX7->(DbSeek("C6_X_FRETE")))
	While !(EOF()) .AND. Alltrim(SX7->X7_CAMPO) == "C6_X_FRETE"
		If Alltrim(SX7->X7_REGRA) == 'T_TDCFG002()'
			RecLock("SX7",.F.)
			SX7->(dbDelete())
			MsUnLock()
		Endif
		SX7->(DbSkip())
	EndDo
endif



dbSelectArea("SX7")
dbSetOrder(1)
For nX:= 1 To Len(aSX7)
	If !Empty(aSX7[nX][1])
		If dbSeek(PADR(aSX7[nX,1],len(SX7->X7_CAMPO))+aSX7[nX,2]) .And. SX7->X7_PROPRI == "N"
			AADD(aClient,{SX7->X7_CAMPO,SX7->X7_SEQUENC,SX7->X7_REGRA,SX7->X7_CDOMIN,SX7->X7_TIPO,SX7->X7_SEEK,SX7->X7_ALIAS,SX7->X7_ORDEM,SX7->X7_CHAVE,SX7->X7_PROPRI,SX7->X7_CONDIC})
			RecLock("SX7",.F.)
			SX7->(dbDelete())
			MsUnLock()
		EndIf
		If !dbSeek(PADR(aSX7[nX,1],len(SX7->X7_CAMPO))+aSX7[nX,2])
			

  		 	If !(aSX7[nX,1]$cAlias)
				cAlias += aSX7[nX,1]+"/ "
			Endif
			lSX7	:= .T.
			RecLock("SX7",.T.)
			
			For nY:=1 To Len(aSX7[nX])
				If !Empty(FieldName(FieldPos(aEstrut[nY])))
					FieldPut(FieldPos(aEstrut[nY]),aSX7[nX,nY])
				EndIf
			Next nY
			dbCommit()
			MsUnLock()
					
			dbSelectArea("SX3")
			dbSetOrder(2)
			If MsSeek(aSX7[nX,1])
				RecLock("SX3")
				SX3->X3_TRIGGER := "S"
				dbCommit()
				MsUnLock()
			EndIf
			dbSelectArea("SX3")
			dbSetOrder(1)
		EndIf
	EndIf
	dbSelectArea("SX7")
Next nX
If Len(aClient) > 0
	SX7->(dbGoTop())
	While !SX7->(Eof())
		cCampo := SX7->X7_CAMPO
		While SX7->X7_CAMPO == cCampo .And. !SX7->(Eof())
			nPos := Val(SX7->X7_SEQUENC)
			dbSkip()
		EndDo
		nPos++
		For nX := 1 To Len(aClient)
			If aClient[nX,1] == cCampo
				aClient[nX,2] := StrZero(nPos,3)
				nPos++
			EndIf
		Next nX
		nPos := 0
	EndDo
	For nX:= 1 To Len(aClient)
		RecLock("SX7",.T.)
		For nY:=1 To Len(aClient[nX])
			If !Empty(FieldName(FieldPos(aEstrut[nY])))
				FieldPut(FieldPos(aEstrut[nY]),aClient[nX,nY])
			EndIf
		Next nY
		dbCommit()
		MsUnLock()
		
		dbSelectArea("SX3")
		dbSetOrder(2)
		If MsSeek(aClient[nX,1])
			RecLock("SX3")
			SX3->X3_TRIGGER := "S"
			dbCommit()
			MsUnLock()
		EndIf
		dbSelectArea("SX3")
		dbSetOrder(1)
		
		dbSelectArea("SX7")
		dbSetOrder(1)
		
	Next nX
EndIf

If lSX7
	cTexto := 'Foi atualizado os gatilhos '+cAlias+CHR(13)+CHR(10)
EndIf


Return cTexto








