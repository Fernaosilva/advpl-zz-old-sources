#INCLUDE "Protheus.ch"
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"
#DEFINE X3_OBRIGATR "Á€"
#DEFINE X3_RESER "þÀ"
#DEFINE X3_RESER_NUMERICO "øÇ"
#DEFINE X3_RES	"€€"
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDVEIC9 ³ Autor ³ Otavio Favarelli      ³ Data ³ 08.02.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atendimento Novo - VEICULOS - Versao 11                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaVEI                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß  
/*/
User Function UPDVEIC9()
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

lHistorico 	:= MsgYesNo("Deseja efetuar a atualizacao do Dicionario Março/2010? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionarios e da Base de Dados antes da atualizacao para eventuais falhas de atualizacao !", "Atenção")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualizacao do Dicionario V.Março/2010"
ACTIVATE 	WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| VEIProc(@lEnd,@lOpen)},"Processando","Aguarde , processando preparacao dos arquivos",.F.) ,If(lOpen,Final("Atualizacao efetuada!"),oMainWnd:End())),oMainWnd:End())

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VEIProc   ³ Autor ³                       ³ Data ³          ³±±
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
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza as perguntes de relatorios.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(8)
			//IncProc("Analisando Perguntas de Relatorios...")
			//cTexto += VEIAtuSX1()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Arquivos...")
			cTexto += VEIAtuSX2()   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += VEIAtuSX3()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza indices                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando indices...")
			cTexto += VEIAtuSIX()			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza tabelas genericas. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Tabelas...")
			VEIAtuSX5()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os parametros.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Parametros...")
			cTexto += VEIAtuSX6()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os gatilhos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//IncProc("Analisando Gatilhos...")
		    //VEIAtuSX7()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os folder's de cadastro.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Folder de Cadastro...")
		    VEIAtuSXA()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza as consultas padroes.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Consultas Padroes...") //
		    cTexto += VEIAtuSXB()				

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
±±³Fun‡…o    ³VEIAtuSIX ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VEIAtuSIX()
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

Aadd(aSIX,{'VZP','1','VZP_FILIAL+VZP_CODMAR+VZP_MODVEI+VZP_SEGMOD+VZP_TIPO+VZP_SEQUEN','Marca + Modelo + Segmento + Tipo + Sequencial','Marca + Modelo + Segmento + Tipo + Sequencial','Marca + Modelo + Segmento + Tipo + Sequencial','S','','',''})
Aadd(aSIX,{'VZQ','1','VZQ_FILIAL+VZQ_CODBON','Codigo Bonus','Codigo Bonus','Codigo Bonus','S','','',''})
Aadd(aSIX,{'VZR','1','VZR_FILIAL+VZR_CODBON+VZR_CHASSI','Codigo Bonus','Codigo Bonus','Codigo Bonus','S','','',''})
Aadd(aSIX,{'VZR','2','VZR_FILIAL+VZR_CHASSI','Chassi','Chassi','Chassi','S','','',''})
Aadd(aSIX,{'VZS','1','VZS_FILIAL+VZS_CODBON+VZS_NUMATE','Codigo Bonus+ Numero Atendimento','Codigo Bonus+ Numero Atendimento','Codigo Bonus+ Numero Atendimento','S','','',''})
Aadd(aSIX,{'VZS','2','VZS_FILIAL+VZS_NUMATE','Numero Atendimento','Numero Atendimento','Numero Atendimento','S','','',''})
Aadd(aSIX,{'VZT','1','VZT_FILIAL+VZT_CODBON','Codigo Bonus','Codigo Bonus','Codigo Bonus','S','','',''})
Aadd(aSIX,{'VZU','1','VZU_FILIAL+VZU_CODACO','Codigo Acordo','Codigo Acordo','Codigo Acordo','S','','',''})
Aadd(aSIX,{'VZU','2','VZU_FILIAL+DTOS(VZU_DATACO)','Data Acordo','Data Acordo','Data Acordo','S','','',''})
Aadd(aSIX,{'VZU','3','VZU_FILIAL+DTOS(VZU_DATVGI)','Data Vigencia','Data Vigencia','Data Vigencia','S','','',''})
Aadd(aSIX,{'VZV','1','VZV_FILIAL+VZV_CODIGO+VZV_FILULT','Codigo F&I+Filial Utiliza','Codigo F&I+Filial Utiliza','Codigo F&I+Filial Utiliza','S','','',''})
Aadd(aSIX,{'VAS','1','VAS_FILIAL+VAS_CODBCO+VAS_CODIGO+VAS_TIPTAB+VAS_QTDPAR+VAS_NIVRET','Cod Bco + Cod Tab + Tip Tab + Qtd Par + Niv.Retorno','Cod Bco + Cod Tab + Tip Tab + Qtd Par + Niv.Retorno','Cod Bco + Cod Tab + Tip Tab + Qtd Par + Niv.Retorno','S','','','S'})
Aadd(aSIX,{'VAS','2','VAS_FILIAL+VAS_CODBCO+VAS_CODIGO+VAS_TIPTAB+VAS_NIVRET+VAS_QTDPAR','Cod Bco + Cod Tab + Tip Tab + Niv.Retorno + Qtd Par','Cod Bco + Cod Tab + Tip Tab + Niv.Retorno + Qtd Par','Cod Bco + Cod Tab + Tip Tab + Niv.Retorno + Qtd Par','S','','','S'})
Aadd(aSIX,{'VAR','1','VAR_FILIAL+VAR_CODBCO+VAR_CODIGO+VAR_TIPTAB'                      ,'Cod Bco + Cod Tab + Tip Tab'                         ,'Cod Bco + Cod Tab + Tip Tab'                         ,'Cod Bco + Cod Tab + Tip Tab'                      ,'S','','','S'})
Aadd(aSIX,{'VZX','1','VZX_FILIAL+VZX_ITECAM','Cod Item','Cod Item','Cod Item','S','','','S'})
Aadd(aSIX,{'VNR','1','VNR_FILIAL+VNR_FILUSU+VNR_USUARI','Filial Usuariuo+Usuario','Filial Usuariuo+Usuario','Filial Usuariuo+Usuario','S','','','S'})
Aadd(aSIX,{'VRE','1','VRE_FILIAL+VRE_CHAINT+VRE_STATUS+VRE_TIPO+VRE_FILATE+VRE_NUMATE','Chassi Interno+Status+Tipo+Filial+Atendimento','Chassi Interno+Status+Tipo+Filial+Atendimento','Chassi Interno+Status+Tipo+Filial+Atendimento','S','','','S'})
Aadd(aSIX,{'VRA','1','VRA_FILIAL+VRA_CODCUS','Codigo Custo','Codigo Custo','Codigo Custo','S','','',''})
Aadd(aSIX,{'VRB','1','VRB_FILIAL+VRB_CODCUS+VRB_CHASSI','Codigo Custo','Codigo Custo','Codigo Custo','S','','',''})
Aadd(aSIX,{'VRB','2','VRB_FILIAL+VRB_CHASSI','Chassi','Chassi','Chassi','S','','',''})
Aadd(aSIX,{'VRC','1','VRC_FILIAL+VRC_CODCUS+VRC_NUMATE','Codigo Custo+ Numero Atendimento','Codigo Custo+ Numero Atendimento','Codigo Custo+ Numero Atendimento','S','','',''})
Aadd(aSIX,{'VRC','2','VRC_FILIAL+VRC_NUMATE','Numero Atendimento','Numero Atendimento','Numero Atendimento','S','','',''})
Aadd(aSIX,{'VRD','1','VRD_FILIAL+VRD_CODCUS','Codigo Custo','Codigo Custo','Codigo Custo','S','','',''})

////////////////////////////////////////////////////////
// MANUTENCAO DE PROPOSTA ( ATENDIMENTO DE VEICULOS ) // 
////////////////////////////////////////////////////////
Aadd(aSIX,{'VMA','1','VMA_FILIAL+VMA_FILATE+VMA_NUMATE+DTOS(VMA_DATMAN)+STR(VMA_HORMAN)','Filial + Filial Atend. + Nro.Atend. + Dt Manutencao + Hr Manutencao','Filial + Filial Atend. + Nro.Atend. + Dt Manutencao + Hr Manutencao','Filial + Filial Atend. + Nro.Atend. + Dt Manutencao + Hr Manutencao','S','','',''})
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////

Aadd(aSIX,{'VRF','1','VRF_FILIAL+VRF_CODDES','Codigo Despesa','Codigo Despesa','Codigo Despesa','S','','',''})
Aadd(aSIX,{'VRH','1','VRH_FILIAL+VRH_CODDES+VRH_NUMATE','Codigo Despesa+ Numero Atendimento','Codigo Despesa+ Numero Atendimento','Codigo Despesa+ Numero Atendimento','S','','',''})
Aadd(aSIX,{'VRH','2','VRH_FILIAL+VRH_NUMATE','Numero Atendimento','Numero Atendimento','Numero Atendimento','S','','',''})
Aadd(aSIX,{'VRG','1','VRG_FILIAL+VRG_CODDES','Codigo Despesa','Codigo Despesa','Codigo Despesa','S','','',''})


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
±±³Fun‡…o    ³VEIAtuSX1 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos SX1                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*//*
Static Function VEIAtuSX1()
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ato Cotepe 35/05 - COTEPE35.PRW³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor :={} 
aHelpEng :={} 
aHelpSpa :={}
Aadd( aHelpPor, "Seleciona a opção desejada para execu-  " )
Aadd( aHelpPor, "ção da rotina.                          " )
Aadd( aHelpPor, "Rel. Conferência -> Emitirá um relató-  " )
Aadd( aHelpPor, "rio de conferência baseado no arquivo   " )
Aadd( aHelpPor, "magnético já gerado em um determinado   " )
Aadd( aHelpPor, "diretório.                              " )
Aadd( aHelpPor, "Arq. Magnético -> Esta opção efetua-    " )
Aadd( aHelpPor, "rá a geração do arquivo magnético a ser " )
Aadd( aHelpPor, "validado pela software da secretaria,   " )
Aadd( aHelpPor, "além de servir como base para geração   " )
Aadd( aHelpPor, "do relatório de conferência.            " )
aHelpEng	:=	aHelpSpa	:=	aHelpPor
aAdd (aSx1, {PadR("COTEPE",nTamSx1Grp), "01", "Opção de Geração", "Opção de Geração", "Opção de Geração",;
			"mv_ch1", "N", 1, 0, 2,"C", "", "mv_par01", "Rel Conferência", "Rel Conferência",  "Rel Conferência", "",  "", "Arq magnético", "Arq magnético",;
			"Arq magnético", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
PutSX1Help("P.COTEPE01.",aHelpPor,aHelpEng,aHelpSpa)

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
			IncProc("Atualizando Perguntas de Relatorios...")
		EndIf
	EndIf
Next nI

If lSX1
	cTexto += "Incluidas novas perguntas no SX1."+CHR(13)+CHR(10)
EndIf
Return cTexto
*/
/*    
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VEIAtuSX2 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VEIAtuSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome


aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO","X2_DISPLAY"}
/*/
#####################################################################################
#                                                                                   #
#                                                                                   #
#####################################################################################
/*/
dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("VV1")
cPath := SX2->X2_PATH
cNome := cEmpAnt+"0"  

Aadd(aSX2,{'VZP','','VZP020','Percentuais da Venda Direta','Percentuais da Venda Direta','Percentuais da Venda Direta','','E','E','E',0,'','VZP_FILIAL+VZP_CODMAR+VZP_MODVEI+VZP_SEGMOD+VZP_TIPO+VZP_SEQUEN','S',11,''})
Aadd(aSX2,{'VZQ','','VZQ020','Bonus Veiculo','Bonus Veiculo','Bonus Veiculo',' ','C','C','C',0,'','','S',11,''})
Aadd(aSX2,{'VZR','','VZR020','Excecao Bonus','Excecao Bonus','Excecao Bonus',' ','C','C','C',0,'','VZR_FILIAL+VZR_CODBON+VZR_CHASSI','S',11,''})
Aadd(aSX2,{'VZS','','VZS020','Utiliz. Bonus','Utiliz. Bonus','Utiliz. Bonus',' ','C','C','C',0,'','VZS_FILIAL+VZS_CODBON+VZS_NUMATE','S',11,''})
Aadd(aSX2,{'VZT','','VZT020','Itens Bonus','Itens Bonus','Itens Bonus',' ','C','C','C',0,'','VZT_FILIAL+VZT_CODBON+VZT_SEQUEN','S',11,''})
Aadd(aSX2,{'VZU','','VZU020','Acordo F&I','Acordo F&I','Acordo F&I',' ','C','C','C',0,'','VZU_FILIAL+VZU_CODACO','S',11,''})
Aadd(aSX2,{'VZV','','VZV020','Filial F&I','Filial F&I','Filial F&I',' ','C','C','C',0,'','VZV_FILIAL+VZV_CODIGO+VZV_FILULT','S',11,''})
Aadd(aSX2,{'VZX','','VZX990','ITENS ACAO DE VENDAS  ','ITENS ACAO DE VENDAS  ','ITENS ACAO DE VENDAS  ','','C','C','C',0,'','VZX_FILIAL+VZX_ITECAM','S',11,''})
Aadd(aSX2,{'VNR','','VNR990','Niveis de Retorno','Niveis de Retorno','Niveis de Retorno','','C','C','C',0,'','VNR_FILIAL+VNR_FILUSU+VNR_USUARI','S',11,''})
Aadd(aSX2,{'VRE','','VRE990','Reserva Temporaria','Reserva Temporaria','Reserva Temporaria','',SX2->X2_MODO,SX2->X2_MODO,SX2->X2_MODO,0,'','VRE_FILIAL+VRE_CHAINT+VRE_STATUS+VRE_TIPO','S',11,''})
Aadd(aSX2,{'VRA','','VRA990','Custo Veiculo','Custo Veiculo','Custo Veiculo','','C','C','C',0,'','VRA_FILIAL+VRA_CODCUS','S',11,''})
Aadd(aSX2,{'VRB','','VRB990','Excecao Custo','Excecao Custo','Excecao Custo','','C','C','C',0,'','VRB_FILIAL+VRB_CODCUS+VRB_CHASSI','S',11,''})
Aadd(aSX2,{'VRC','','VRC990','Utiliz. Custo','Utiliz. Custo','Utiliz. Custo','','C','C','C',0,'','VRC_FILIAL+VRC_CODCUS+VRC_NUMATE','S',11,''})
Aadd(aSX2,{'VRD','','VRD990','Itens Custo - marca, grupo modelo, modelo','Itens Custo - marca, grupo modelo, modelo','Itens Custo - marca, grupo modelo, modelo','','C','C','C',0,'','VRD_FILIAL+VRD_CODCUS+VRD_SEQUEN','S',11,''})
////////////////////////////////////////////////////////
// MANUTENCAO DE PROPOSTA ( ATENDIMENTO DE VEICULOS ) // 
////////////////////////////////////////////////////////
Aadd(aSX2,{'VMA','','VMA020','Manut do Atend de Veiculo','Manut do Atend de Veiculo','Manut do Atend de Veiculo',' ','C','C','C',0,'','VMA_FILIAL+VMA_FILATE+VMA_NUMATE+DTOS(VMA_DATMAN)+STR(VMA_HORMAN)','S',11,''})
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
Aadd(aSX2,{'VRF',cPath,'VRF990','Despesa Veiculo','Despesa Veiculo','Despesa Veiculo','','C','C','C',0,'','VRF_FILIAL+VRF_CODDES','S',11,''})
Aadd(aSX2,{'VRH',cPath,'VRH990','Utiliz. Despesa Atendimento','Utiliz. Despesa Atendimento','Utiliz. Despesa Atendimento','','C','C','C',0,'','VRH_FILIAL+VRH_CODDES+VRH_NUMATE','S',11,''})
Aadd(aSX2,{'VRG',cPath,'VRG990','Filtro Despesa','Filtro Despesa','Filtro Despesa','','C','C','C',0,'','VRG_FILIAL+VRG_CODDES+VRG_SEQUEN'   ,'S',11,''})


ProcRegua(Len(aSX2))

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !dbSeek(aSX2[i,1])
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
			IncProc("Atualizando Dicionario de Arquivos...") //
		EndIf
	EndIf
Next i
Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VEIAtuSX3 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function VEIAtuSX3()
Local aSX3   := {}
Local aHelpPor	:={}
Local aHelpEng	:={}
Local aHelpSpa	:={}
//Local i      := 0
Local j      := 0
Local lSX3	 := .F.
Local cTexto := ''
Local cAlias := ''
//Local cOrdem := ""  
Local ni := 0
//Local cfolder:= ""
//Local cAux   := ""
//Local aAlterTb	:=	{}
//Estrutura para gravacao dos itens no SX3

// DELETAR VAR_DATINI
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VAR_DATINI")
	RecLock("SX3",.f.,.t.)
		DbDelete()
	MsUnlock()
EndIf
// DELETAR VAR_DATFIN
If DbSeek("VAR_DATFIN")
	RecLock("SX3",.f.,.t.)
		DbDelete()
	MsUnlock()
EndIf
// DELETAR VVA_FRETE
If DbSeek("VVA_FRETE ")
	RecLock("SX3",.f.,.t.)
		DbDelete()
	MsUnlock()
EndIf
// DELETAR VZ5_BONFAB
If DbSeek("VZ5_BONFAB")
	RecLock("SX3",.f.,.t.)
		DbDelete()
	MsUnlock()
EndIf
// DELETAR VZ5_BONREG
If DbSeek("VZ5_BONREG")
	RecLock("SX3",.f.,.t.)
		DbDelete()
	MsUnlock()
EndIf
// DELETAR VZ5_BONCON
If DbSeek("VZ5_BONCON")
	RecLock("SX3",.f.,.t.)
		DbDelete()
	MsUnlock()
EndIf
// DELETAR VAI_MARCAS
If DbSeek("VAI_MARCAS")
	RecLock("SX3",.f.,.t.)
		DbDelete()
	MsUnlock()
EndIf
// DELETAR VV9_DTEREA
If DbSeek("VV9_DTEREA")
	RecLock("SX3",.f.,.t.)
		DbDelete()
	MsUnlock()
EndIf
// DELETAR VAR_DESCRI
If DbSeek("VAR_DESCRI")
	RecLock("SX3",.f.,.t.)
	DbDelete()
	MsUnlock()
EndIf	

aEstrut:= {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO','X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC','X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID','X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posicoes a serem consideradas na definicao dos campos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Titulo 		= 12 caracteres
// Descricao 	= 25 caracteres
// Help			= 40 caracteres por linha de help

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Os campos sao criados apenas para o Brasil.                      ³
//³Caso algum campo seja utilizado em novos indices, sera necessario³
//³criar os campos do processo em todos os paises.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//If (cPaisLoc == "BRA") 

/* 08/02/2011 - Diferencas entre as versoes 10 e 11 comecam aqui.*/

	Aadd(aSX3,{'VZP'       ,'01'     ,'VZP_FILIAL','C'      ,FWSizeFilial(),0           ,'Filial'   ,'Sucursal' ,'Branch'   ,'Filial'    ,'Sucursal' ,'Branch'    ,'@!'        ,' '       ,X3_USADO_NAOUSADO,''          ,''     ,1        ,X3_RESER   ,''        ,''          ,''         ,'N'        ,''        ,''           ,''          ,''         ,''       ,''          ,''          ,''          ,''       ,''         ,'033'      ,''        ,'S'      ,''          ,''         ,'N'        ,'N'         ,'N'        ,''       })
	aHelpPor :=	{"Informe aqui a Filial."}
	aHelpSpa :=	{"Informe aqui a Filial."}
	aHelpEng :=	{"Informe aqui a Filial."}
	PutHelp("PVZP_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VZ6','09','VZ6_AGRVLR','C',1,0,'Agrega em','Agrega em','Agrega em','Agrega valor em','Agrega valor em','Agrega valor em','@!','Pertence("12")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','',1,Chr(254)+Chr(65),'','','','S','','','','','1=Cortesia;2=Redutor'              ,'1=Cortesia;2=Redutor'              ,'1=Cortesia;2=Redutor'              ,'','','','','','','','','','N','N','' } )
	aHelpPor :=	{"Informe se a Acao de Venda trata","de 1=Cortesia ou 2=Redutor"}
	aHelpSpa :=	{"Informe se a Acao de Venda trata","de 1=Cortesia ou 2=Redutor"}
	aHelpEng :=	{"Informe se a Acao de Venda trata","de 1=Cortesia ou 2=Redutor"}
	PutHelp("PVZ6_AGRVLR",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VZ7','04','VZ7_ITECAM','C',3,0,'Item Camp.','Item Camp.','Item Camp.','Item da campanha','Item da la campana','Campaign Item','@!','IIF(LEFT(FUNNAME(),4)=="VEIX",VEIXX003VAL(),FS_VALITE())'                                            ,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','V3',1,Chr(128)+Chr(128),'','','','S','','','','','','','','','','','','','S','','','N','N','N', '' } ) // Altera Valid
	Aadd(aSX3,{'VZ7','06','VZ7_VALITE','N',12,2,'Valor Item','Valor Item','Valor Item','Valor do Item','Valor del Item','Item Value','@E 999,999,999.99','IIF(LEFT(FUNNAME(),4)=="VEIX",VEIXX003VAL(),FS_VALITE())'                                      ,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','',1,Chr(128)+Chr(128),'','','','S','','','','','','','','','','','','','S','','','N','N','N','' } ) // Altera Valid
	Aadd(aSX3,{'VZ7','10','VZ7_AGRVLR','C',1,0,'Agrega em','Agrega em','Agrega em','Agrega valor em','Agrega valor em','Agrega valor em','@!','Pertence("0123").and.IIF(LEFT(FUNNAME(),4)=="VEIX",.t.,FS_ITECAM("A"))'                                   ,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"1"','',1,Chr(128)+Chr(128),'','','','S','','','','','0=Total da NF;1=Despesa c/ Cliente','0=Total da NF;1=Despesa c/ Cliente','0=Total da NF;1=Despesa c/ Cliente','','','','','','S','','','N','N','N', ''} ) // Altera Valid
	Aadd(aSX3,{'VZ7','11','VZ7_TIPTIT','C',3,0,'Tipo Titulo','Tipo Titulo','Tipo Titulo','Tipo de Titulo','Tipo de Titulo','Tipo de Titulo','@!','Existcpo("SX5","05"+M->VZ7_TIPTIT).and.IIF(LEFT(FUNNAME(),4)=="VEIX",VEIXX003VAL(),FM_VALIDVAL("VZ7"))',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','05',1,Chr(128)+Chr(128),'','','','S','','','','','','','','','M->VZ7_AGRVLR<>"0"','','','','','','','N','N', ''} ) // Altera Valid
	
	Aadd(aSX3,{'VV9','01','VV9_FILIAL','C',FWSizeFilial(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(128)+Chr(128),'','','','N','','','','','','','','','','','033','','S','','','N','N','N','' })
	aHelpPor :=	{"Informe a Filial."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VV0','93','VV0_CODTES','C',3,0,'T.E.S.','T.E.S.','T.I.O.','Tipo de Entrada e Saida','Tipo de Entrada y Salida','Type of inflow & outflow','999','FG_Seek("SF4","M->VV0_CODTES",1,.f.) .AND. IF(LEFT(FUNNAME(),4)="VEIX",VX002VLDENC(),FS_VALTES011())',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','SF4',1,Chr(132)+Chr(128),'','','','S','','V','','','','','','','','','','','N','','','N','N','N',''})
	Aadd(aSX3,{'VV0','36','VV0_DESACE','N',12,2,'Outras Desps','Otros Gastos','Other Expens','Outras Desps Acessorias','Otros Gastos Acesorios','Other Extra Expenses','@E 999,999,999.99','IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("NF_DESPESA","VX001",M->VV0_DESACE).AND.VX002VLDENC(),Positivo().AND.FS_VALOR011())',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','',1,Chr(158)+Chr(192),'','','','S','','','','','','','','','','','','2','S','','','N','N','N',''})
	Aadd(aSX3,{'VVA','A5','VVA_VALIRF','N',12,2,'Valor do IR','Valor do IR','Inc.Tax Val.','Valor do IR','Valor do IR','Value of Income Tax','@E 999,999,999.99','IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_VALIRR","VX001",M->VVA_VALIRF),.t.)',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(154)+Chr(192),'','','','S','','','','','','','','','','','','','S','','','N','N','N','' } )
	
	Aadd(aSX3,{'VV0','40','VV0_IMPOST','N',12,2,'Impostos','Impostos','Impostos','Impostos','Impostos','Impostos','@E 999,999,999.99','',X3_USADO_EMUSO,'','',1,X3_RESER,'','','','S','','','','','','','','','','','','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe o valor referente a impostos.",""}
	aHelpSpa :=	{"Informe o valor referente a impostos.",""}
	aHelpEng :=	{"Informe o valor referente a impostos.",""}
	PutHelp("PVV0_IMPOST",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VS9','04','VS9_TIPPAG','C', 2,0,'Tipo Pagto','Tipo Pago','Payment Type','Tipo de Pagamento','Tipo de Pago'     ,'Type of Payment'  ,'@!S2' ,'FG_VALIDA(,"VSAT1M->VS9_TIPPAG*","M->VS9_DESPAG:=VSA->VSA_DESPAG") .and. VEIVA610(M->VS9_TIPPAG)',CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(130),'','SAV',1,CHR(147)+CHR(128),'','','','S','' ,'' ,'','','','','',''                                                              ,'!FM_PILHA("VEIXX011").OR.EMPTY(M->VS9_TIPPAG)','','','','S','','','N','N','N',''})
	Aadd(aSX3,{'VS9','05','VS9_DESPAG','C',30,0,'Descrição' ,'Descrição','Descrição'   ,'Descrição'        ,'Descrição'        ,'Descrição'        ,'@!S30','if(!Inclui,POSICIONE("VSA",1,xFilial("VSA")+VS9->VS9_TIPPAG,"VSA_DESPAG"),"")'                   ,'€‰€€€‚€€€€€€€€€'                                                                                                                          ,'',''   ,1,'’A'              ,'','','','S','V','V','','','','','','','','','','','S','','','N','N','N',''})

	Aadd(aSX3,{'VAZ','55','VAZ_FILENT','C',FWSizeFilial(),0,'Filial Ent','Filial Ent','Filial Ent','Filial de Entrada','Filial de Entrada','Filial de Entrada','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','',1,Chr(254)+Chr(65),'','','','N','A','R','','','','','','','','','033','','S','','','N','N','N',''})
	aHelpPor :=	{"Filial do Ultimo Movimento de Entrada","do Veiculo",""}
	aHelpSpa :=	{"Filial do Ultimo Movimento de Entrada","do Veiculo",""}
	aHelpEng :=	{"Filial do Ultimo Movimento de Entrada","do Veiculo",""}
	PutHelp("PVAZ_FILENT",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VV0','74','VV0_CATVEN','C',1,0,'Categ. Venda','Categ. Venta','Sale Categ.','Categoria da Venda','Categoria de Venta','Sale Category','@!S1','Pertence("345670")'     ,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(147)+Chr(128),'','','','N','','','','','3=CDC/Financiamento;4=Finame;5=Consorcio Nao Quitado;6=Consorcio Quitado;7=Leasing;0=Outros'                               ,'3=CDC/Financiamento;4=Finame;5=Consorcio Nao Quitado;6=Consorcio Quitado;7=Leasing;0=Outros'                               ,'3=CDC/Financiamento;4=Finame;5=Consorcio Nao Quitado;6=Consorcio Quitado;7=Leasing;0=Outros'                  ,'','','','','','S','','','N','N','N',''})
	Aadd(aSX3,{'VVA','93','VVA_VALFRE','N',12,2,'Valor Frete' ,'Valor Frete' ,'Valor Frete' ,'Valor do Frete','Valor do Frete','Valor do Frete','@E 999,999,999.99','IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_FRETE","VX001",M->VVA_VALFRE),.t.)',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(154)+Chr(192),'','','','S','','','','','','','','','','','','','S','','','N','N','N', } )
    
	Aadd(aSX3,{'VVA','E7','VVA_DTESUG','D',8,0,'Dt.Entr.Sug.','Dt.Entr.Sug.','Dt.Entr.Sug.','Dt.Sugestao Entrega','Dt.Sugestao Entrega','Dt.Sugestao Entrega','@D','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','',1,Chr(254)+Chr(65),'','','','N','V','R','','','','','','','','','','','S','','','N','N','N',''}) // Altera Ordem e Mascara (PICTURE)
	Aadd(aSX3,{'VVA','E8','VVA_DTEPRV','D',8,0,'Dt.Entr.Prev','Dt.Entr.Prev','Dt.Entr.Prev','Dt.Previsao Entrega','Dt.Previsao Entrega','Dt.Previsao Entrega','@D','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','',1,Chr(254)+Chr(65),'','','','N','A','R','','','','','','','','','','','S','','','N','N','N',''}) // Altera Ordem e Mascara (PICTURE)
	Aadd(aSX3,{'VVA','E9','VVA_DTEREA','D',8,0,'Dt.Entr.Real','Dt.Entr.Real','Dt.Entr.Real','Dt.Real de Entrega','Dt.Real de Entrega','Dt.Real de Entrega','@D','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','',1,Chr(254)+Chr(65)   ,'','','','N','V','R','','','','','','','','','','','S','','','N','N','N',''}) // Altera Ordem e Mascara (PICTURE)
	
	Aadd(aSX3,{'VAR','02','VAR_CODBCO','C',3,0,'Cod Bco','Cod Bco','Bank code','Codigo do banco','Codigo del banco','Bank code','@!','ExistCpo("SA6",M->VAR_CODBCO)',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','A63',1,CHR(132)+CHR(128),'','','','S','A','R','','','','','','','','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Informe o codigo do banco.","",""}
	aHelpSpa :=	{"Informe o codigo do banco.","",""}
	aHelpEng :=	{"Informe o codigo do banco.","",""}
	PutHelp('PVAR_CODBCO',aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAR','04','VAR_CODIGO','C',6, ,'Cod Tab','Cod Tab','Table code','Codigo da tabela','Codigo de la tabla','Table code','@!',' '                                                              ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','',1,CHR(133)+CHR(128),'','','','S','A','R','','','','','','','','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Informe o codigo da tabela F&I.","",""}
	aHelpSpa :=	{"Informe o codigo da tabela F&I.","",""}
	aHelpEng :=	{"Informe o codigo da tabela F&I.","",""}
	PutHelp('PVAR_CODIGO',aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAS','08','VAS_COEFIC','N',18,7,'Coeficiente','Coeficiente','Index','Coeficiente financiamento','Coeficiente financiacion','Financing index','@E 9,999,999,999.9999999','',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','',1,X3_OBRIGATR,'','','','N','A','R','','','','','','','','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Indique o coeficiente do","financiamento."}
	aHelpSpa :=	{"Indique o coeficiente do","financiamento."}
	aHelpEng :=	{"Indique o coeficiente do","financiamento."}
	PutHelp('PVAS_COEFIC',aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAS','06','VAS_QTDPAR','C',4,0,'Parcelas','Cuotas','Installments','Quantidade de parcelas','Cantidad de cuotas','Number of installments','@!','',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','',1,CHR(132)+CHR(128),'','','','N','A','R','','FG_STRZERO("M->VAS_QTDPAR",4)','','','','','','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Indique a quantidade de parcelas."}
	aHelpSpa :=	{"Indique a quantidade de parcelas."}
	aHelpEng :=	{"Indique a quantidade de parcelas."}
	PutHelp('PVAS_QTDPAR',aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAS','09','VAS_PERRET','N',5,2,'Perc retorno','Porc retorno','Return perc.','Percentual de retorno','Porcentaje de retorno','Return percentage','@E 99.99','',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','',1,CHR(132)+CHR(128),'','','','N','A','R','','','','','','','','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Indique o percentual de retorno."}
	aHelpSpa :=	{"Indique o percentual de retorno."}
	aHelpEng :=	{"Indique o percentual de retorno."}
	PutHelp('PVAS_PERRET',aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAS','10','VAS_COMRET','N',5,2,'Comis retorn','Comis retorn','Comm. return','Comissao sobre retorno','Comision sobre retorno','Commission on return','@E 99.99','',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','',1,CHR(132)+CHR(128),'','','','N','A','R','','','','','','','','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Indique a comissao sobre o","retorno."}
	aHelpSpa :=	{"Indique a comissao sobre o","retorno."}
	aHelpEng :=	{"Indique a comissao sobre o","retorno."}
	PutHelp('PVAS_COMRET',aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAS','11','VAS_PEPLUS','N',5,2,'Perc PLUS','Porc PLUS','PLUS perc.','Percentual de PLUS','Porcentaje de PLUS','PLUS percentage','@E 99.99','',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','',1,CHR(132)+CHR(128),'','','','N','A','R','','','','','','','','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Indique o percentual PLUS."}
	aHelpSpa :=	{"Indique o percentual PLUS."}
	aHelpEng :=	{"Indique o percentual PLUS."}
	PutHelp('PVAS_PEPLUS',aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAS','12','VAS_VLRTAC','N',12,2,'Valor TAC','Valor TAC','TAC value','Valor TAC','Valor TAC','TAC value','@E 999,999,999.99','',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','',1,CHR(132)+CHR(128),'','','','N','A','R','','','','','','','','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Indique o valor da TAC."}
	aHelpSpa :=	{"Indique o valor da TAC."}
	aHelpEng :=	{"Indique o valor da TAC."}
	PutHelp('PVAS_VLRTAC',aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAS','13','VAS_CUSREC','N',5,2,'Custo receb.','Costo recep','Receipt cost','Custo do recebimento','Costo de recepcion','Receipt cost','@E 99.99','',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','',1,CHR(132)+CHR(128),'','','','N','A','R','','','','','','','','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Indique o custo do recebimento."}
	aHelpSpa :=	{"Indique o custo do recebimento."}
	aHelpEng :=	{"Indique o custo do recebimento."}
	PutHelp('PVAS_CUSREC',aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAS','14','VAS_PERCTB','N',5,2,'Perc Contrib','Porc Contrib','Cont. Perc.','Percentual contribuicao','Porcentaje contribucion','Contribution percentage','@E 99.99','',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','',1,CHR(132)+CHR(128),'','','','N','A','R','','','','','','','EMPTY(M->VAS_PERRET)','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Indique o percentual de","contribuicao."}
	aHelpSpa :=	{"Indique o percentual de","contribuicao."}
	aHelpEng :=	{"Indique o percentual de","contribuicao."}
	PutHelp('PVAS_PERCTB',aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAS','15','VAS_CODBCO','C',3,0,'Codigo banco','Codigo banco','Bank code','Codigo banco','Codigo banco','Bank code','@!','',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','',1,CHR(132)+CHR(128),'','','','N','A','R','','','','','','','','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Indique o codigo do banco."}
	aHelpSpa :=	{"Indique o codigo do banco."}
	aHelpEng :=	{"Indique o codigo do banco."}
	PutHelp('PVAS_CODBCO',aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAS','18','VAS_PPARVI','C',2,0,'Dias 1 parce','Dias 1 cuota','Days 1 inst.','Dias da primeira parcela','Dias de la primera cuota','Days of first installment','99','',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','',1,CHR(132)+CHR(128),'','','','N','A','R','','','','','','','','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Indique os dias para a primeira","parcela."}
	aHelpSpa :=	{"Indique os dias para a primeira","parcela."}
	aHelpEng :=	{"Indique os dias para a primeira","parcela."}
	PutHelp('PVAS_PPARVI',aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAS','19','VAS_INTERV','C',2,0,'Int. Parcela','Int. Cuotas','Inst. range','Intervalo entre parcelas','Intervalo entre cuotas','Range between installment','99','',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','',1,CHR(132)+CHR(128),'','','','N','A','R','','','','','','','','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Indique os dias de intervalo","entre as parcelas."}
	aHelpSpa :=	{"Indique os dias de intervalo","entre as parcelas."}
	aHelpEng :=	{"Indique os dias de intervalo","entre as parcelas."}
	PutHelp('PVAS_INTERV',aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAS','20','VAS_PERENT','N',5,2,'Perc entrada','Porc inicial','Entry perc.','Percentual de entrada','Porcentaje cuota inicial','Entry percentage','@E 99.99','M->VAS_PERENT>=0',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','',1,CHR(132)+CHR(128),'','','','N','A','R','','','','','','','M->VAS_VLRENT==0','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Indique o percentual de entrada."}
	aHelpSpa :=	{"Indique o percentual de entrada."}
	aHelpEng :=	{"Indique o percentual de entrada."}
	PutHelp('PVAS_PERENT',aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAS','21','VAS_VLRENT','N',14,2,'Vlr Entrada','Vlr Inicial','Downp. amnt.','Valor de entrada','Valor cuota inicial','Downpayment amount','@E 999,999,999.99','M->VAS_VLRENT>=0',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','',1,CHR(132)+CHR(128),'','','','N','A','R','','','','','','','M->VAS_PERENT==0','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Indique o valor de entrada."}
	aHelpSpa :=	{"Indique o valor de entrada."}
	aHelpEng :=	{"Indique o valor de entrada."}
	PutHelp('PVAS_VLRENT',aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VV0','99','VV0_FIXDIA','C',1,0,'Fixa Dia','Fija Dia','Fix Day','Fixa Dia','Fija Dia','Fix Day','@!','PERTENCE("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','',1,Chr(132)+Chr(128),'','','','N','','','','','0=Não;1=Sim','0=No;1=Si'  ,'0=No;1=Yes','','','','','','N','','','N','N','N',''} )
	
	Aadd(aSX3,{'VAI','37','VAI_ALTPAR','C',1,0,'Alt.Parcelas','Alt.Parcelas','Alt.Parcelas','Altera Parcelas de Pgto','Altera Parcelas de Pgto','Altera Parcelas de Pgto','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','',1,Chr(254)+Chr(65),'','','','N','A','R','','','0=Nao;1=Sim','','','','','','','1','S','','','N','N','N',''})
	Aadd(aSX3,{'VAI','40','VAI_TIPTEC','C',1,0,'Tipo Tecnico','Tipo Tecnico','Tipo Tecnico','Tipo de Tecnico','Tipo de Tecnico','Tipo de Tecnico','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','',1,Chr(254)+Chr(65),'','','','N','A','R','','','1=Diretor;2=Gerente;3=Supervisor;4=Vendedor;5=Faturista','','','','','','','1','','','','N','N','N',''})

	Aadd(aSX3,{'VV0','D4','VV0_TPFRET','C',2,0,'Tipo Frete','Tipo flete','Freight Type','Tipo do Frete Utilizado','Tipo de flete Utiliz.','Type of Freight Used','@!','Pertence("CF")',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(254)+Chr(65),'','','','N','A','R','','','C=CIF;F=FOB','C=CIF;F=FOB','C=CIF;F=FOB','','','','','2','','','','','N','N',''})
	aHelpPor :=	{"Informe o tipo de frete.","",""}
	aHelpSpa :=	{"Informe o tipo de frete.","",""}
	aHelpEng :=	{"Informe o tipo de frete.","",""}
	PutHelp('PVV0_TPFRET',aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VV0','43','VV0_VALTOT','N',14,2,'Valor total','Valor total','Total amount','Valor total','Valor total','Total amount','@E 99,999,999,999.99','IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("NF_TOTAL","VX001",M->VV0_VALMOV),.T.)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','',1,Chr(133)+Chr(128),'','','','','','','','','','','','','.F.','','','','N','','','N','N','N','' } )
	aHelpPor :=	{"Informe o valor total.","",""}
	aHelpSpa :=	{"Informe o valor total.","",""}
	aHelpEng :=	{"Informe o valor total.","",""}
	PutHelp('PVV0_VALTOT',aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VZQ','01','VZQ_FILIAL','C',FWSizeFilial(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(128)+Chr(128),'','','','','','','','','','','','','','','033','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe o codigo da Filial."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVZQ_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAX','07','VAX_CHAMAD','C',1,0,'Mom. Geracao','Mom. Geracao','Mom. Geracao','Momento da Geracao','Momento da Geracao','Momento da Geracao','@!','Pertence("123456789").and.VEIVA320VLD()',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(133)+Chr(128),'','','','S','','','','','1=Gravacao;2=Finalizacao;3=Pelo Usuario;4=Pendente Aprovacao;5=PreAprovado;6=Aprovado;7=Reserva;8=Cancel.Reserva;9=Cancel.Atend.','1=Gravacao;2=Finalizacao;3=Pelo Usuario;4=Pendente Aprovacao;5=PreAprovado;6=Aprovado;7=Reserva;8=Cancel.Reserva;8=Cancel.Atend.','1=Gravacao;2=Finalizacao;3=Pelo Usuario;4=Pendente Aprovacao;5=PreAprovado;6=Aprovado;7=Reserva;8=Cancel.Reserva;8=Cancel.Atend.','','','','','','S','','','N','N','N',''})
	Aadd(aSX3,{'VAX','10','VAX_TARBLQ','C',1,0,'Bloq Operac','Bloq Operac','Bloq Operac','Tarefa Bloqueia Operacao?','Tarefa Bloqueia Operacao?','Tarefa Bloqueia Operacao?','@!','Pertence("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','',1,Chr(254)+Chr(65),'','','','S','A','R','','','0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim','','M->VAX_CHAMAD<>"2"','','','','','','','','N','N',''})
	
	Aadd(aSX3,{'VZT','01','VZT_FILIAL','C',FWSizeFilial(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(128)+Chr(128),'','','','','','','','','','','','','','','033','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe o codigo da Filial."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVZT_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VZU','01','VZU_FILIAL','C',FWSizeFilial(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(128)+Chr(128),'','','','','','','','','','','','','','','033','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe o codigo da Filial."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVZU_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VZV','01','VZV_FILIAL','C',FWSizeFilial(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(128)+Chr(128),'','','','' ,'' ,'' ,'','','','','','','','','033','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe o codigo da Filial          "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVZV_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VZV','03','VZV_FILULT','C',FWSizeFilial(),0,'Fil. Utiliz','Fil. Utiliz','Fil. Utiliz','Filial Utilizada','Filial Utilizada','Filial Utilizada','@!','',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(146)+Chr(65),'','033','','S','','','','','','','','','','','','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe o codigo da Filial          "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVZV_FILULT",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAR','03','VAR_NOMBCO','C',40,0,'Nome Bco','Nombre Bco','Bank name','Nome do banco','Nombre del banco','Bank name','@!','if(!Inclui,POSICIONE("SA6",1,xFilial("SA6")+VS1->VS1_CODBCO,"A6_NOME"),"")',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','',1,CHR(132)+CHR(128),'','','','S','V','R','','','','','','','','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Informe o nome do banco."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVAR_NOMBCO",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAR','12','VAR_MODVEI','C',30,0,'Mod Veiculo','Mod Vehiculo','Vehicle mod.','Modelo do veiculo','Modelo del vehiculo','Vehicle model','@!','(Vazio() .or. VA240VAL()) .AND. If(empty(M->VAR_MODVEI),M->VAR_DESMOD:="",.t.)',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','VV2VAR',1,CHR(132)+CHR(128),'','','','S','A','R','','','','','','','','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Informe o modelo do veiculo."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVAR_MODVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAR','07','VAR_NOMAGF','C',40,0,'Nome ag fina','Nomb ag fin','Fin ag. name','Nome do agente financeiro','Nombre agente finenciero','Name of financial agent','@!','if(!Inclui,POSICIONE("SA6",1,xFilial("SA6")+VS1->VS1_CODBCO,"A6_NOME"),"")',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','',1,CHR(132)+CHR(128),'','','','S','V','R','','','','','','','','','','','N','','','N','N','N',''})
	
	Aadd(aSX3,{'VAR','08','VAR_APLICA','C',1,0,'Aplicacao','Aplicacion','Application','Aplicacao','Aplicacion','Application','@!','Pertence("123")',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'"3"','',1,CHR(132)+CHR(128),'','','','S','A','R','','','1=Novos;2=Usados;3=Todos','1=Nuevos;2=Usados;3=Todos','1=New;2=Used;3=All','','','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Informe a aplicacao."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVAR_APLICA",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAR','09','VAR_PESSOA','C',1,0,'Pessoa','Persona','Person','Pessoa','Persona','Person','@!','Pertence("123")',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'"3"','',1,CHR(132)+CHR(128),'','','','N','A','R','','','1=Fisica;2=Juridica;3=Todos','1=Fisica;2=Juridica;3=Todos','1=Individual;2=Legal entity;3=All','','','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Informe qual tipo de pessoa."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVAR_PESSOA",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAR','16','VAR_TACFIN','C',1,0,'TAC financia','TAC financia','TAC financ.','Valor TAC financianciado','Valor TAC financianciado','TAC value financing','@!','PERTENCE("01")',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','',1,CHR(132)+CHR(128),'','','','N','A','R','','','0=Nao;1=Sim','0=No;1=Si','0=No;1=Yes','','','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Informe se o valor TAC e","financiado."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVAR_TACFIN",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAS','03','VAS_QTDPAR','C',4,0,'Parcelas','Cuotas','Installments','Quantidade de parcelas','Cantidad de cuotas','Number of installments','@!','FG_STRZERO("M->VAS_QTDPAR",4)',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','',1,CHR(132)+CHR(128),'','','','N','A','R','','','','','','','','','','','N','','','N','N','N',''})
	
	Aadd(aSX3,{'VZX','01','VZX_FILIAL','C',FWSizeFilial(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(128)+Chr(128),'','','','','','','','','','','','','','','033','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe o codigo da Filial          "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVZX_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
		
	Aadd(aSX3,{'VZ6','03','VZ6_ITECAM','C',6,0,'Item Campan.','Item Campana','Camp. Item','Item campanha','Item campana','Campaign item','@!','FM_VEA290()',X3_USADO_EMUSO,'','VZX',1,X3_RESER,'','','','S','','','','','','','','','','','','','S','','','N','N','N', ''} )
	Aadd(aSX3,{'VZ6','04','VZ6_DESCAM','C',30,0,'Des.Campanha','Des.Campanha','Des.Campanha','Descricao campanha','Descricao campanha','Descricao campanha','@!','',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'Posicione("VZX",1,xFilial("VZX")+VZ6->VZ6_ITECAM,"VZX_DESCAM")','',1,Chr(146)+Chr(65),'','','','S','V','V','','','','','','','','','','','S','','','N','N','N','' } )
	Aadd(aSX3,{'VZ7','04','VZ7_ITECAM','C',6,0,'Item Camp.','Item Camp.','Camp. Item','Item da campanha','Item de la campana','Campaign Item','@!','IIF(LEFT(FUNNAME(),4)=="VEIX",VEIXX003VAL(),FS_VALITE())',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','VZX',1,Chr(128)+Chr(128),'','','','S','','','','','','','','','','','','','S','','','N','N','N','' } )
//	Aadd(aSX3,{'VZ7','05','VZ7_DESCAM','C',30,0,'Des.Campanha','Des.Campanha','Des.Campanha','Descricao campanha','Descricao campanha','Descricao campanha','@!','',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'Posicione("VZX",1,xFilial("VZX")+VZ7->VZ7_ITECAM,"VZX_DESCAM")','',1,Chr(146)+Chr(65),'','','','S','V','V','','','','','','','','','','','S','','','N','N','N','' } )
	Aadd(aSX3,{'VZ7','05','VZ7_DESCAM','C',30,0,'Des.Campanha','Des.Campanha','Des.Campanha','Descricao campanha','Descricao campanha','Descricao campanha','@!','',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'If(!INCLUI,Posicione("VZX",1,xFilial("VZX")+VZ7->VZ7_ITECAM,"VZX_DESCAM") ,"")','',1,Chr(146)+Chr(65),'','','','S','V','V','','','','','','','','','','','S','','','N','N','N','' } )
	
	Aadd(aSX3,{'VAR','06','VAR_AGFINA','C',3,0,'Cod ag finan','Cod ag finan','Fin. ag. cd.','Codigo agente financeiro','Codigo agente financiero','Code of financial agent','@!','',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','A63',1,Chr(146)+Chr(65),'','','','S','A','R','','','','','','','','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Informe o codigo do agente","financeiro."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVAR_AGFINA",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
//	Aadd(aSX3,{'VAR','07','VAR_NOMAGF','C',40,0,'Nome ag fina','Nomb ag fin','Fin ag. name','Nome do agente finenceiro','Nombre agente finenciero','Name of financial agent','@!','if(!Inclui,POSICIONE("SA6",1,xFilial("SA6")+VS1->VS1_CODBCO,"A6_NOME"),"")',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),'','',1,CHR(128)+CHR(128),'','','','S','V','R','','','','','','','','','','','N','','','N','N','N',''})
	aHelpPor :=	{"Informe o nome do agente","financeiro."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVAR_NOMAGF",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VNR','01','VNR_FILIAL','C',FWSizeFilial(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(132)+Chr(128),'','','','N','A','R','','','','','','','','','033','','N','','','N','N','N',''})
	aHelpPor :=	{"Informe o codigo da Filial          "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVNR_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VNR','02','VNR_FILUSU','C',FWSizeFilial(),0,'Fil. Usuari','Fil. Usuari','Fil. Usuari','Filial Usuario','Filial Usuario','Filial Usuario','@!','',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(133)+Chr(128),'','033','','S','','','','','','','','','','','','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe o codigo da Filial do Usuario"}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVNR_FILUSU",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VRE','01','VRE_FILIAL','C',FWSizeFilial(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(132)+Chr(128),'','','','N','A','R','','','','','','','','','033','','N','','','N','N','N',''})
	aHelpPor :=	{"Informe o codigo da Filial          "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVRE_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VRE','05','VRE_FILATE','C',FWSizeFilial(),0,'Fil. Atend.','Fil. Atend.','Fil. Atend.','Filial do Atendimento','Filial Atendimento','Filial Atendimento','@!','',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(133)+Chr(128),'','033','','S','','','','','','','','','','','','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe a Filial do Atendimento.     "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVRE_FILATE",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VRA','01','VRA_FILIAL','C',FWSizeFilial(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(128)+Chr(128),'','','','','','','','','','','','','','','033','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe aqui a Filial."}
	aHelpSpa :=	aHelpPor
	aHelpEng := aHelpPor
	PutHelp("PVRA_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VRB','01','VRB_FILIAL','C',FWSizeFilial(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(128)+Chr(128),'','','','','','','','','','','','','','','033','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe aqui a Filial."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVRB_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VRC','01','VRC_FILIAL','C',FWSizeFilial(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(128)+Chr(128),'','','','','','','','','','','','','','','033','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe o codigo da Filial."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVRC_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VRD','01','VRD_FILIAL','C',FWSizeFilial(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(128)+Chr(128),'','','','','','','','','','','','','','','033','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe o codigo da Filial."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVRD_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VMA','01','VMA_FILIAL','C',FWSizeFilial(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!','',X3_USADO_NAOUSADO,'','',1,X3_RESER,'','','','N','','','','','','','','','','','033','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe aqui a Filial."}
	aHelpSpa :=	{"Informe aqui a Filial."}
	aHelpEng :=	{"Informe aqui a Filial "}
	PutHelp("PVMA_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VMA','02','VMA_FILATE','C',FWSizeFilial(),0,'Fil. Atend.','Fil. Atend.','Fil. Atend.','Filial do Atendimento','Filial Atendimento','Filial Atendimento','@!','',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(133)+Chr(128),'','033','','S','','','','','','','','','','','','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe a Filial do Atendimento."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVMA_FILATE",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VRF','01','VRF_FILIAL','C',FWSizeFilial(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(128)+Chr(128),'','','','','','','','','','','','','','','033','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe Codigo da Filial."}
	aHelpSpa :=	aHelpPor
	aHelpEng := aHelpPor
	PutHelp("PVRF_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
		
	Aadd(aSX3,{'VRH','01','VRH_FILIAL','C',FWSizeFilial(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(128)+Chr(128),'','','','','','','','','','','','','','','033','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe Codigo da Filial."}
	aHelpSpa :=	aHelpPor
	aHelpEng := aHelpPor
	PutHelp("PVRH_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VRG','01','VRG_FILIAL','C',FWSizeFilial(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(128)+Chr(128),'','','','','','','','','','','','','','','033','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe Codigo da Filial."}
	aHelpSpa :=	aHelpPor
	aHelpEng := aHelpPor
	PutHelp("PVRG_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VV0','59','VV0_CLIFTD','C',6,0,'Cliente FD','Cliente FD','Dir.Inv.Cust','Cliente qdo Fat. Direto','Cliente en Fact. Directa','Direct Invoiced Customer','@!','FG_Seek("SA1","M->VV0_CLIFTD",1,.f.)',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','VSA',1,X3_RESER   ,'','','','S','','','','','','','','','','','001','','S','','','N','N','N','' } ) // nao obrigatorio
	Aadd(aSX3,{'VV0','60','VV0_LOJFTD','C',2,0,'Loja FD','Tienda FD','Dir.Inv.Shop','Loja do Cliente qdo FD','Neg.de Cliente en FD','Direct Invoiced Cus.Busin','@!','FG_Seek("SA1","M->VV0_CLIFTD+M->VV0_LOJFTD")',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,X3_RESER          ,'','','','N','','','','','','','','','','','002','','S','','','N','N','N','' }) // nao obrigatorio
	aHelpPor :=	{"Loja do Cliente quando Faturamento ","Direto."}
	aHelpSpa :=	{"Loja do Cliente quando Faturamento ","Direto."}
	aHelpEng :=	{"Loja do Cliente quando Faturamento ","Direto."}
	PutHelp("PVV0_LOJFTD",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VV1','88','VV1_OPCFAB','C',100,0,'Opc de Fab.','Opc de Fab.','Manuf. Opt.','Opcionais de Fabrica','Opcionales de Fabrica',"Manufacturer's optionals",'@!','',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(146)+Chr(65),'','','','S','','','','','','','','','','','','','N','','','N','N','N', ''} )
	aHelpPor :=	{"Informe os opcionais de fabrica."}
	aHelpSpa :=	{"Informe os opcionais de fabrica."}
	aHelpEng :=	{"Informe os opcionais de fabrica."}
	PutHelp("PVV1_OPCFAB",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VV1','25','VV1_TIPVEI','C',1,0,'Tipo Veiculo','Tipo Vehicul','Vehicle Type','Tipo de Veiculo','Tipo de Vehiculo', ,'@!','Pertence("123")',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'"1"','',1,Chr(133)+Chr(128),'','','','N','A','R','','','1=Normal;2=Taxi;3=Frotista','1=Normal;2=Taxi;3=Frotista','1=Normal;2=Taxi;3=Frotista','','','','','','N','','','N','N','N', ''} )
	aHelpPor :=	{"Informe qual o Tipo do Veiculo:","1=Normal","2=Taxi","3=Frotista"}
	aHelpSpa :=	{"Informe qual o Tipo do Veiculo:","1=Normal","2=Taxi","3=Frotista"}
	aHelpEng :=	{"Informe qual o Tipo do Veiculo:","1=Regular","2=Taxi","3=Frotista"}
	PutHelp("PVV1_TIPVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)
		
	Aadd(aSX3,{'VSA'       ,'08'      ,'VSA_DIADEF' ,'N'      ,4           ,0           ,'Qtd dia Ger Tit','Qtd dia Ger Tit','Qtd dia Ger Tit','Qtdade dia Geracao Titulo','Qtdade dia Geracao Titulo','Qtdade dia Geracao Titulo',"@E 9999"        ,"M->VSA_DIADEF >= 0"      ,X3_USADO_EMUSO ,            ,       ,1         ,X3_RESER   ,          ,            ,'U'        ,'N'        ,'A'        ,'R'         ,            ,            ,         ,            ,            ,            ,         ,           ,            ,           ,         ,            ,            ,           ,'N'         ,'N'        ,         })
	aHelpPor :=	{"Quantidade de dias default para geração ","da data de vencimento da parcela."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVSA_DIADEF",aHelpPor,aHelpEng,aHelpSpa,.T.) 
	
	Aadd(aSX3,{'VSA'       ,'09'      ,'VSA_DIAMAX' ,'N'      ,4           ,0           ,'Max Dias Calc'  ,'Max Dias Calc'  ,'Max Dias Calc'  ,'Qtdade Maxima p/ Calculo' ,'Qtdade Maxima p/ Calculo' ,'Qtdade Maxima p/ Calculo' ,"@E 9999"        ,"M->VSA_DIAMAX >= 0"      ,X3_USADO_EMUSO ,            ,       ,1         ,X3_RESER   ,          ,            ,'U'        ,'N'        ,'A'        ,'R'         ,            ,            ,         ,            ,            ,            ,         ,           ,            ,           ,         ,            ,            ,           ,'N'         ,'N'        ,         })
	aHelpPor :=	{"Quantidade maxima de dias p/ calculo da"," data do vencimento do titulo."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVSA_DIAMAX",aHelpPor,aHelpEng,aHelpSpa,.T.) 
	
	                                          
	Aadd(aSX3,{'VAI','65','VAI_VZ7TRO','C',1,0,'Troco','Troco','Troco','Troco no Atendimento','Troco no Atendimento','Troco no Atendimento','@!','Pertence("012")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"1"',,1,Chr(254)+Chr(65),,,,'N','A','R',,,'0=Nao Visualiza;1=Visualiza;2=Inclui/Altera','0=Nao Visualiza;1=Visualiza;2=Inclui/Altera','0=Nao Visualiza;1=Visualiza;2=Inclui/Altera',,,,,'4','N',,,'N','N','N',})
	aHelpPor :=	{"Informe se o usuario tem permissao para","Visualizar, Incluir ou Alterar","o Troco no Atendimento"}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVAI_VZ7TRO",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAI','66','VAI_VZ7VDA','C',1,0,'Vda Agregada','Vda Agregada','Vda Agregada','Vda Agregada no Atend.','Vda Agregada no Atend.','Vda Agregada no Atend.','@!','Pertence("012")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"1"',,1,Chr(254)+Chr(65),,,,'N','A','R',,,'0=Nao Visualiza;1=Visualiza;2=Inclui/Altera','0=Nao Visualiza;1=Visualiza;2=Inclui/Altera','0=Nao Visualiza;1=Visualiza;2=Inclui/Altera',,,,,'4','N',,,'N','N','N',})
	aHelpPor :=	{"Informe se o usuario tem permissao para","Visualizar, Incluir ou Alterar","as Vendas Agregadas no Atendimento"}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVAI_VZ7VDA",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAI','67','VAI_VZ7COR','C',1,0,'Cortesia','Cortesia','Cortesia','Cortesia no Atendimento','Cortesia no Atendimento','Cortesia no Atendimento','@!','Pertence("012")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"1"',,1,Chr(254)+Chr(65),,,,'N','A','R',,,'0=Nao Visualiza;1=Visualiza;2=Inclui/Altera','0=Nao Visualiza;1=Visualiza;2=Inclui/Altera','0=Nao Visualiza;1=Visualiza;2=Inclui/Altera',,,,,'4','N',,,'N','N','N',})
	aHelpPor :=	{"Informe se o usuario tem permissao para","Visualizar, Incluir ou Alterar","as Cortesias no Atendimento"}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVAI_VZ7COR",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAI','68','VAI_VZ7RED','C',1,0,'Redutor','Redutor','Redutor','Redutor no Atendimento','Redutor no Atendimento','Redutor no Atendimento','@!','Pertence("012")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"1"',,1,Chr(254)+Chr(65),,,,'N','A','R',,,'0=Nao Visualiza;1=Visualiza;2=Inclui/Altera','0=Nao Visualiza;1=Visualiza;2=Inclui/Altera','0=Nao Visualiza;1=Visualiza;2=Inclui/Altera',,,,,'4','N',,,'N','N','N',})
	aHelpPor := {"Informe se o usuario tem permissao para","Visualizar, Incluir ou Alterar","os Redutores no Atendimento"}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVAI_VZ7RED",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAR'      ,'11'       ,'VAR_GRUMOD',         ,70          ,0           ,'Grupo modelo' ,'Grupo modelo'    ,'Model group ' , 'Grupo do modelo'         ,'Grupo del modelo'         ,''                         ,'@!'         ,'Vazio() .or. VA240VAL()'                                               ,X3_USADO_EMUSO,'','VX4',1,X3_RESER,''        ,''          ,''         ,'N'        ,'A'        ,'R'          ,''         ,''          ,''       ,''          ,''          ,''          ,''       ,''        ,''         ,''         ,'N'       ,''          ,''         ,'N'         ,'N'          ,'N'        ,''       })
	aHelpPor :=	{"Informe o(s) grupo(s) de"," modelo de veiculos. Podem ser","informados 1 modelo ou mais, separados","por barra. Exemplo: GRUPO1/GRUPO2."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVAR_GRUMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VV9','06','VV9_NOMVIS','C',30,0,'Visitante','Visitante','Visitor','Nome Completo Visitante','Nombre Completo Visitante','Full Name of Visitor','@!S30','NaoVazio() .and. IF(LEFT(FUNNAME(),4)="VEIX",VX002VISIT(),VISIT011())',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,'',1,Chr(151)+Chr(128),,,,'S',,,,,,,,,,'Posicione("SA1",1,xFilial("SA1")+VV9->VV9_CODCLI+VV9->VV9_LOJA,"A1_NOME")',,,'S',,,'S','N','N',})
   	aHelpPor :=	{"Informe o Nome do Visitante.         "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_NOMVIS",aHelpPor,aHelpEng,aHelpSpa,.T.)	
	
/* Diferencas entre as versoes 10 e 11 terminam aqui.*/

	Aadd(aSX3,{'VZP','02','VZP_CODMAR','C',3,,'Marca','Marca','Brand','Codigo da Marca','Codigo de Marca','Brand Code','@!S3','FG_Seek("VE1","M->VZP_CODMAR",1,.f.)',X3_USADO_EMUSO,,'VE1',1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})
	aHelpPor :=	{"Informe aqui a Marca do Veiculo."}
	aHelpSpa :=	{"Informe aqui a Marca do Veiculo."}
	aHelpEng :=	{"Informe aqui a Marca do Veiculo."}
	PutHelp("PVZP_CODMAR",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VZP','03','VZP_MODVEI','C',30,,'Mod Veiculo','Mod Vehiculo','Vehic. Model','Modelo do Veiculo','Modelo de Vehiculo','Model of Vehicle','@!','FG_Seek("VV2","M->VZP_CODMAR+M->VZP_MODVEI",1,.f.)',X3_USADO_EMUSO,,'MCD',1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'S','N','N',})
	aHelpPor :=	{"Informe aqui o Modelo do Veiculo."}
	aHelpSpa :=	{"Informe aqui o Modelo do Veiculo."}
	aHelpEng :=	{"Informe aqui o Modelo do Veiculo."}
	PutHelp("PVZP_MODVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VZP','04','VZP_SEGMOD','C',10,,'Segmento','Segmento','Segment','Segmento do Modelo','Segmento de Modelo','Segment Model','@!S10','FG_Seek("VVX","M->VZP_CODMAR+M->VZP_SEGMOD",1,.f.)',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe o Segmento do Modelo do Veiculo."}
	aHelpSpa :=	{"Informe o Segmento do Modelo do Veiculo."}
	aHelpEng :=	{"Informe o Segmento do Modelo do Veiculo."}
	PutHelp("PVZP_SEGMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VZP','05','VZP_TIPO','C',2,,'Tipo Fat.Dir','Tipo Fat.Dir','Tipo Fat.Dir','Tipo de Faturamento Direto','Tipo de Faturamento Direto','Tipo de Faturamento Direto','@!','ExistCpo("SX5","77"+M->VZP_TIPO)',X3_USADO_EMUSO,,'77',1,X3_RESER,,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe o Tipo de Faturamento Direto."}
	aHelpSpa :=	{"Informe o Tipo de Faturamento Direto."}
	aHelpEng :=	{"Informe o Tipo de Faturamento Direto."}
	PutHelp("PVZP_TIPO",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VZP','06','VZP_SEQUEN','C',3,,'Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','Sequencial','@!','',X3_USADO_EMUSO,,'',1,X3_RESER,,,,'S','V','R',,,,,,,'Empty(M->VZP_TIPO)',,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe o Sequencial."}
	aHelpSpa :=	{"Informe o Sequencial."}
	aHelpEng :=	{"Informe o Sequencial."}
	PutHelp("PVZP_SEQUEN",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VZP','07','VZP_VALVEN','N',12,2,'Vlr Venda','Vlr Venda','Vlr Venda','Valor da Venda','Valor da Venda','Valor da Venda','@E 999,999,999.99','M->VZP_VALVEN > 0',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe o Valor de Venda do Veiculo."}
	aHelpSpa :=	{"Informe o Valor de Venda do Veiculo."}
	aHelpEng :=	{"Informe o Valor de Venda do Veiculo."} 
	PutHelp("PVZP_VALVEN",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VZP','08','VZP_DESCON','N',6,2,'% Desconto','% Desconto','% Desconto','Percentual de Desconto','Percentual de Desconto','Percentual de Desconto','@E 999.99','M->VZP_DESCON > 0',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe % de Desconto para este Tipo."}
	aHelpSpa :=	{"Informe % de Desconto para este Tipo."}
	aHelpEng :=	{"Informe % de Desconto para este Tipo."}
	PutHelp("PVZP_DESCON",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VZP','09','VZP_COMISS','N',6,2,'% Comissao','% Comissao','% Comissao','Percentual de Comissao','Percentual de Comissao','Percentual de Comissao','@E 999.99','M->VZP_COMISS > 0',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe % de Comissao para este Tipo."}
	aHelpSpa :=	{"Informe % de Comissao para este Tipo."}
	aHelpEng :=	{"Informe % de Comissao para este Tipo."}
	PutHelp("PVZP_COMISS",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV0','98','VV0_TIPFTD','C',2,,'Tipo Fat.Dir','Tipo Fat.Dir','Tipo Fat.Dir','Tipo de Faturamento Direto','Tipo de Faturamento Direto','Tipo de Faturamento Direto','@!','ExistCpo("SX5","77"+M->VV0_TIPFTD)',X3_USADO_EMUSO,,'77',1,X3_RESER,,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe o Tipo de Faturamento Direto."}
	aHelpSpa :=	{"Informe o Tipo de Faturamento Direto."}
	aHelpEng :=	{"Informe o Tipo de Faturamento Direto."}
	PutHelp("PVV0_TIPFTD",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV0','99','VV0_SEQFTD','C',3,,'SeqTp FatDir','SeqTp FatDir','SeqTp FatDir','Seq do Tipo de Fat.Direto','Seq do Tipo de Fat.Direto','Seq do Tipo de Fat.Direto','@!','',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe a Sequencia do Tipo de","Faturamento Direto."}
	aHelpSpa :=	{"Informe a Sequencia do Tipo de","Faturamento Direto."}
	aHelpEng :=	{"Informe a Sequencia do Tipo de","Faturamento Direto."}
	PutHelp("PVV0_SEQFTD",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VAI','50','VAI_ESTVEI','C',1,0,'Veic. Atend.','Veic. Atend.','Veic. Atend.','Veiculos do Atendimento','Veiculos do Atendimento','Veiculos do Atendimento','!','Pertence("012")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"2"',,1,Chr(254)+Chr(65),,,,'N','A','R','  ',,'0=Veiculos Novos;1=Veiculos Usados;2=Ambos','0=Veiculos Novos;1=Veiculos Usados;2=Ambos','0=Veiculos Novos;1=Veiculos Usados;2=Ambos',,,,,'4',,,,,'N','N',})
	aHelpPor :=	{"Informe qual estado do veiculo","(novo/usado) o usuário tem","permissão para visualizar","na tela do Atendimento."}
	aHelpSpa :=	{"Informe qual estado do veiculo","(novo/usado) o usuário tem","permissão para visualizar","na tela do Atendimento."}
	aHelpEng :=	{"Informe qual estado do veiculo","(novo/usado) o usuário tem","permissão para visualizar","na tela do Atendimento."}
	PutHelp("PVAI_ESTVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VAI','51','VAI_TIPVEI','C',1,0,'Tipo Veiculo','Tipo Veiculo','Tipo Veiculo','Tipo de Veiculos','Tipo de Veiculos','Tipo de Veiculos','@!','Pertence("0123")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"0"',,1,Chr(254)+Chr(65),,,,'N','A','R','  ',,'0=Todos;1=Normal;2=Taxi;3=Frotista','0=Todos;1=Normal;2=Taxi;3=Frotista','0=Todos;1=Regular;2=Taxi;3=Frotista',,,,,'4',,,,,'N','N',})
	aHelpPor :=	{"Informe qual o Tipo do Veiculo:","0=Todos","1=Normal","2=Taxi","3=Frotista"}
	aHelpSpa :=	{"Informe qual estado do veiculo:","0=Todos","1=Normal","2=Taxi","3=Frotista"}
	aHelpEng :=	{"Informe qual estado do veiculo:","0=Todos","1=Regular","2=Taxi","3=Frotista"}
	PutHelp("PVAI_TIPVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VAI','52','VAI_MARNOV','C',80,0,'Marcas Novos','Marcas Novos','Marcas Novos','Marcas de Veiculos Novos','Marcas de Veiculos Novos','Marcas de Veiculos Novos','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'',,1,Chr(254)+Chr(65),,,,'N','A','R','  ',,'','','',,,,,'4',,,,,'N','N',})
	aHelpPor :=	{"Informe quais Marcas de Veiculos","Novos que poderao ser utilizadas","pelo Usuario no Atendimento de","Veiculos."}
	aHelpSpa :=	{"Informe quais Marcas de Veiculos","Novos que poderao ser utilizadas","pelo Usuario no Atendimento de","Veiculos."}
	aHelpEng :=	{"Informe quais Marcas de Veiculos","Novos que poderao ser utilizadas","pelo Usuario no Atendimento de","Veiculos."}
	PutHelp("PVAI_MARNOV",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VAI','53','VAI_MARUSA','C',80,0,'Marcas Usado','Marcas Usado','Marcas Usado','Marcas de Veiculos Usados','Marcas de Veiculos Usados','Marcas de Veiculos Usados','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'',,1,Chr(254)+Chr(65),,,,'N','A','R','  ',,'','','',,,,,'4',,,,,'N','N',})
	aHelpPor :=	{"Informe quais Marcas de Veiculos","Usados que poderao ser utilizadas","pelo Usuario no Atendimento de","Veiculos."}
	aHelpSpa :=	{"Informe quais Marcas de Veiculos","Usados que poderao ser utilizadas","pelo Usuario no Atendimento de","Veiculos."}
	aHelpEng :=	{"Informe quais Marcas de Veiculos","Usados que poderao ser utilizadas","pelo Usuario no Atendimento de","Veiculos."}
	PutHelp("PVAI_MARUSA",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VAI','56','VAI_NIVRET','C',2,0,'Niv.Retorno','Niv.Retorno','Niv.Retorno','Nivel de Retorno minimo','Nivel de Retorno minimo','Nivel de Retorno minimo','@!','FG_STRZERO("M->VAI_NIVRET",2).and.M->VAI_NIVRET>="01".and.M->VAI_NIVRET<="50"',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',X3_OBRIGATR,,,,,,,,,'4','N',,,'N','N','N',})
	aHelpPor :=	{"Informe o Nivel de Retorno minimo","que o usuario pode utilizar."}
	aHelpSpa :=	{"Informe o Nivel de Retorno minimo","que o usuario pode utilizar."}
	aHelpEng :=	{"Informe o Nivel de Retorno minimo","que o usuario pode utilizar."} 
	PutHelp("PVAI_NIVRET",aHelpPor,aHelpEng,aHelpSpa,.T.)
                                     
	Aadd(aSX3,{'VAI','57','VAI_DESREC','C',1,0,'Des/Rec Veic','Des/Rec Veic','Des/Rec Veic','Despesas/Receitas com Veic','Despesas/Receitas com Veic','Despesas/Receitas com Veic','@!','Pertence("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"0"',,1,Chr(132)+Chr(128),,,,'N','A','R','  ',,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,'4','N',,,'N','N','N',})
	aHelpPor :=	{"Informe se o usuario pode lancar","despesas e receitas do veiculo."}
	aHelpSpa :=	{"Informe se o usuario pode lancar","despesas e receitas do veiculo."}
	aHelpEng :=	{"Informe se o usuario pode lancar","despesas e receitas do veiculo."}
	PutHelp("PVAI_DESREC",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VAI','58','VAI_MAPVEI','C',1,0,'Vis.Mapa Vei','Vis.Mapa Vei','Vis.Mapa Vei','Visualiza Mapa de Veiculos','Visualiza Mapa de Veiculos','Visualiza Mapa de Veiculos','@!','Pertence("01")',X3_USADO_EMUSO,,'',1,X3_RESER,,,,'N','A','R','  ',,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,'4','N',,,'N','N','N',})
	aHelpPor :=	{"Informe se o usuario visualiza o mapa","de avaliacao de veiculos no atendimento."}
	aHelpSpa :=	{"Informe se o usuario visualiza o mapa","de avaliacao de veiculos no atendimento."}
	aHelpEng :=	{"Informe se o usuario visualiza o mapa","de avaliacao de veiculos no atendimento."}
	PutHelp("PVAI_MAPVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VAI','59','VAI_APROVA','C',1,0,'Aprovacao','Aprovacao','Aprovacao','Aprovacao no Atendimento','Aprovacao no Atendimento','Aprovacao no Atendimento','@!','Pertence("012")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"0"',,1,Chr(254)+Chr(65),,,,'N','A','R','  ',,'0=Pede Aprovacao;1=Pre-Aprova;2=Aprova','0=Pede Aprovacao;1=Pre-Aprova;2=Aprova','0=Pede Aprovacao;1=Pre-Aprova;2=Aprova',,,,,'4',,,,,'N','N',})
	aHelpPor :=	{"Informe se o Usuario:","0=Pede Aprovacao","1=Pre-Aprova","2=Aprova"}
	aHelpSpa :=	{"Informe se o Usuario:","0=Pede Aprovacao","1=Pre-Aprova","2=Aprova"}
	aHelpEng :=	{"Informe se o Usuario:","0=Pede Aprovacao","1=Pre-Aprova","2=Aprova"}
	PutHelp("PVAI_APROVA",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VAI','60','VAI_TELAPR','C',1,0,'Vis.Tela Apr','Vis.Tela Apr','Vis. Tela Apr','Visualiza Tela de Aprovacao','Visualiza Tela de Aprovacao','Visualiza Tela de Aprovacao','@!','Pertence("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"1"',,1,Chr(254)+Chr(65),,,,'N','A','R','  ',,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,'4',,,,,'N','N',})
	aHelpPor :=	{"Visualiza Tela de Aprovacao?"}
	aHelpSpa :=	{"Visualiza Tela de Aprovacao?"}
	aHelpEng :=	{"Visualiza Tela de Aprovacao?"}
	PutHelp("PVAI_TELAPR",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAI','61','VAI_RESQTD','N',3,0,'Qtd Res Temp','Qtd Res Temp','Qtd Res Temp','Qtd. Reserva Temporaria','Qtd. Reserva Temporaria','Qtd. Reserva Temporaria','@E 999','positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,,'N','A','R',,,,,,,,,,'4',,,,,'N','N',})
	aHelpPor :=	{"Informe a quantidade de reservas     ","temporarias o usuario pode realizar.    "}
	aHelpSpa :=	{"Informe a quantidade de reservas     ","temporarias o usuario pode realizar.    "}
	aHelpEng :=	{"Informe a quantidade de reservas     ","temporarias o usuario pode realizar.    "}
	PutHelp("PVAI_RESQTD",aHelpPor,aHelpEng,aHelpSpa,.T.)    
	
	Aadd(aSX3,{'VAI','62','VAI_RESREN','N',3,0,'Ren Res Temp','Ren Res Temp','Ren Res Temp','Qtd. de Renovacao da reserva temporaria','Qtd. de Renovacao da reserva temporaria','Qtd. de Renovacao da reserva temporaria','@E 999','Positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,,'N','A','R',,,,,,,,,,'4',,,,,'N','N',})
	aHelpPor :=	{"Informe a quantidade de renovacoes   ","de reserva temporaria o usuario pode    ","realizar.                               "}
	aHelpSpa :=	{"Informe a quantidade de renovacoes   ","de reserva temporaria o usuario pode    ","realizar.                               "}
	aHelpEng :=	{"Informe a quantidade de renovacoes   ","de reserva temporaria o usuario pode    ","realizar.                               "}
	PutHelp("PVAI_RESREN",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV2','40','VV2_UTIPVD','C',1,0,'Util.%VdaDir','Util.%VdaDir','Util.%VdaDir','Utiliza % Venda Direta','Utiliza % Venda Direta','Utiliza % Venda Direta','@!','Pertence("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"1"',,1,Chr(254)+Chr(65),,,,'N','A','R','  ',,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,,,,,,'N','N',})
	aHelpPor :=	{"Informe se o Modelo utiliza o","% de Venda Direta."}
	aHelpSpa :=	{"Informe se o Modelo utiliza o","% de Venda Direta."}
	aHelpEng :=	{"Informe se o Modelo utiliza o","% de Venda Direta."}
	PutHelp("PVV2_UTIPVD",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VZ6','07','VZ6_COMPAG','C',1,0,'Como Pagar','Como Pagar','Como Pagar','Como Pagar','Como Pagar','Como Pagar','@!','Pertence("123")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"2"',,1,Chr(254)+Chr(65),,,,'N','A','R','  ',,'1=Caixa;2=Atendimento;3=Orcamento','1=Caixa;2=Atendimento;3=Orcamento','1=Caixa;2=Atendimento;3=Orcamento',,,,,,,,,,'N','N',})
	aHelpPor :=	{"Informe como sera pago o item."} 
	aHelpSpa :=	{"Informe como sera pago o item."} 
	aHelpEng :=	{"Informe como sera pago o item."} 
	PutHelp("PVZ6_COMPAG",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VZ7','07','VZ7_COMPAG','C',1,0,'Como Pagar','Como Pagar','Como Pagar','Como Pagar','Como Pagar','Como Pagar','@!','Pertence("123").and.VEIXX003VAL()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"2"',,1,Chr(254)+Chr(65),,,,'N','A','R','  ',,'1=Caixa;2=Atendimento;3=Orcamento','1=Caixa;2=Atendimento;3=Orcamento','1=Caixa;2=Atendimento;3=Orcamento',,,,,,,,,,'N','N',})
	aHelpPor :=	{"Informe como sera pago o item."} 
	aHelpSpa :=	{"Informe como sera pago o item."} 
	aHelpEng :=	{"Informe como sera pago o item."} 
	PutHelp("PVZ7_COMPAG",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VZ7','07','VZ7_GERORC','C',1,0,'Gera Orcamen','Gera Orcamen','Gera Orcamen','Gera Orcamento','Gera Orcamento','Gera Orcamento','@!','Pertence("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"0"',,1,Chr(254)+Chr(65),,,,'N','A','R','  ',,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,'VXX003WHEN()',,,,,,,,'N','N',})
	aHelpPor :=	{"Informe se gera Orcamento."} 
	aHelpSpa :=	{"Informe se gera Orcamento."}
	aHelpEng :=	{"Informe se gera Orcamento."}
	PutHelp("PVZ7_GERORC",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','02','VV9_NUMATE','C',10,0,'Atendimento','Atencion','Service','Atendimento','Atencion','Service','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(176),,,1,Chr(132)+Chr(128),,,,'S','V',,,,,,,,,,,,'N',,,'N','N','N',})
   	aHelpPor :=	{"Informe o Numero do atendimento.    "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_NUMATE",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','03','VV9_SUBSTA','C',30,0,'Sub-Status','Sub-Status','Sub-Status','Sub-Status','Sub-Status','Sub-Status','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'If(!Inclui,VXA018SUBSTA(1),"")',,1,Chr(154)+Chr(65),,,,'S','V','V',,,,,,,,'VXA018SUBSTA(1)',,,'S',,,'N','N','N',})
   	aHelpPor :=	{"Informe o Sub-Status."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_SUBSTA",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','04','VV9_DTSUBS','D',8,0,'Dt.Sub-Stat','Dt.Sub-Stat','Dt.Sub-Stat','Data Sub-Status','Data Sub-Status','Data Sub-Status','@D',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'If(!Inclui,VXA018SUBSTA(2),ctod(""))',,1,Chr(154)+Chr(65),,,,'S','V','V',,,,,,,,'VXA018SUBSTA(2)',,,'S',,,'N','N','N',})
   	aHelpPor :=	{"Informe a Data do Sub-Status."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_DTSUBS",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','05','VV9_TIPATD','C',25,0,'Tipo Atdto','Tipo Atenc.','Attend. type','Tipo de Atendimento','Tipo de Atencion','Attendance type','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','V','V',,,,,,,,'FGX_STAVV0(VV9->VV9_NUMATE)',,,'N',,,'N','N','N',})
   	aHelpPor :=	{"Informe o Tipo de atendimento.       "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_TIPATD",aHelpPor,aHelpEng,aHelpSpa,.T.)	

	Aadd(aSX3,{'VV9','07','VV9_DATVIS','D',8,0,'Data Visita','Fc.Visita','Date Visit','Data da Visita','Fecha de Visita','Date of Visit','@D',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(144),'DDATABASE',,1,Chr(147)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
   	aHelpPor :=	{"Informe a Data da Visita.            "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_DATVIS",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','08','VV9_CODCLI','C',6,0,'Cod Cliente','Cod Cliente','Cod Customer','Codigo do Cliente','Codigo de Cliente','Customer Code','@!','Vazio() .or. FG_Seek("SA1","M->VV9_CODCLI",1,.f.) .and. IF(LEFT(FUNNAME(),4)="VEIX",VX002VISIT(),VISIT011())',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,'VSA',1,Chr(146)+Chr(128),,,,'S',,,,,,,,,,,'001',,'S',,,'S','N','N',})
   	aHelpPor :=	{"Informe o Codigo do Cliente.         "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','09','VV9_LOJA','C',2,0,'Loja','Tienda','Unit','Loja do Cliente','Negocio del Ciente','Customer Unit','@!','Vazio().or.FG_Seek("SA1","M->VV9_CODCLI+M->VV9_LOJA",1,.f.).AND.IF(LEFT(FUNNAME(),4)="VEIX",VX002VISIT(),VISIT011())',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(128),,,,'S',,,,,,,,,,,'002',,'S',,,'N','N','N',})
   	aHelpPor :=	{"Informe a Loja do Cliente.           "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_LOJA",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','10','VV9_CODMAR','C',3,0,'Marca','Marca','Brand','Codigo da Marca','Codigo de Marca','Brand Code','@!S3','FG_Seek("VE1","M->VV9_CODMAR",1,.f.,"VV9_DESMAR","VE1_DESMAR")',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,'VE1',1,Chr(146)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
   	aHelpPor :=	{"Informe o Codigo da Marca.           "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_CODMAR",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','11','VV9_DESMAR','C',30,0,'Descricao','Descripcion','Description','Descricao da Marca','Descripcion de Marca','Description of Trademark','@!S30',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'if(!Inclui,Posicione("VE1",1,xFilial("VE1")+VV9->VV9_CODMAR,"VE1_DESMAR"),"")',,1,Chr(146)+Chr(65),,,,'S','V','V',,,,,,,,'Posicione("VE1",1,xFilial("VE1")+VV9->VV9_CODMAR,"VE1_DESMAR")',,,'S',,,'N','N','N',})
   	aHelpPor :=	{"Informe a Descricao da Marca.        "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_DESMAR",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','12','VV9_MODVEI','C',30,0,'Mod Veiculo','Mod Vehiculo','Vehicle Mod.','Modelo do Veiculo','Modelo de Vehiculo','Vehicle Model','@!','FG_Seek("VV2","M->VV9_CODMAR+M->VV9_MODVEI",1,.f.,"VV9_DESMOD","VV2_DESMOD")',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(144),,'MCI',1,Chr(146)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
   	aHelpPor :=	{"Informe o Modelo do Veiculo.         "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_MODVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','13','VV9_DESMOD','C',30,0,'Descricao','Descripcion','Description','Descricao do Modelo','Descripcion de Modelo','Description of Model','@!S30',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'if(!Inclui,Posicione("VV2",1,xFilial("VV2")+VV9->VV9_CODMAR+VV9->VV9_MODVEI,"VV2_DESMOD"),"")',,1,Chr(146)+Chr(65),,,,'S','V','V',,,,,,,,'Posicione("VV2",1,xFilial("VV2")+VV9->VV9_CODMAR+VV9->VV9_MODVEI,"VV2_DESMOD")',,,'S',,,'N','N','N',})
   	aHelpPor :=	{"Informe a Descricao do Modelo.       "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_DESMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','14','VV9_MOTVIS','C',20,0,'Motivo Visit','Motivo Visit','Reason Visit','Motivo da Visita','Motivo de Visita','Reason for Visit','@!S20','NaoVazio()',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
   	aHelpPor :=	{"Informe o Motivo da Visita.          "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_MOTVIS",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','15','VV9_TELVIS','C',15,0,'Telefone','Telefono','Phone Number','Telefone','Telefono','Telephone','@!15','NaoVazio()',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'if(!Inclui,POSICIONE("SA1",1,xFilial("SA1")+VV9->VV9_CODCLI+VV9->VV9_LOJA,"A1_TEL"),"")',,1,Chr(147)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})
   	aHelpPor :=	{"Informe o Numero do Telefone.        "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_TELVIS",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','16','VV9_SENNEG','C',1,0,'Sentim.Negoc','Sentim.Negoc','Sentim.Negoc','Sentimento da Negociacao','Sentimento da Negociacao','Sentimento da Negociacao','@!','Pertence("123")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,,'N','A','R',,,'1=Frio;2=Morno;3=Quente','1=Frio;2=Morno;3=Quente','1=Frio;2=Morno;3=Quente',,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe qual e' seu sentimento","sobre a negociacao?","1=Frio","2=Morno","3=Quente"}
	aHelpSpa :=	{"Informe qual e' seu sentimento","sobre a negociacao?","1=Frio","2=Morno","3=Quente"}
	aHelpEng :=	{"Informe qual e' seu sentimento","sobre a negociacao?","1=Frio","2=Morno","3=Quente"}
	PutHelp("PVV9_SENNEG",aHelpPor,aHelpEng,aHelpSpa,.T.)   

	Aadd(aSX3,{'VV9','17','VV9_TIPMID','C',1,0,'Tipo Midia','Tipo Medio','Media Type','Tipo de Midia','Tipo de Medio','Type of Media','@!','Pertence("0123456789")',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'S',,,,,'0=Indicacao;1=TV;2=Panfleto;3=Jornal;4=Revista;5=Radio;6=Internet;7=TeleMarketing;8=Cliente;9=Outros','0=Indicacion;1=TV;2=Panfleto;3=Periodico;4=Revista;5=Radio;6=Internet;7=Telemarketing;8=Cliente;9=Otros','0=Indication;1=TV;2=Brochure;3=Newspaper;4=Magazine;5=Radio;6=Internet;7=TeleMarketing;8=Customer;9=Other',,,,,,'S',,,'N','N','N',})
   	aHelpPor :=	{"Informe o Tipo de Midia.             "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_TIPMID",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','18','VV9_OBSMEM','C',6,0,'Oco-MEMO','Oco-MEMO','Oco-MEMO','','','','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(128)+Chr(128),,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
   	aHelpPor :=	{"Informe a Observacao.                "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_OBSMEM",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','19','VV9_OBSERV','M',70,0,'Observacao','Observacion','Note','Observacao','Observacion','Note','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'IF(!INCLUI,E_MSMM(VV9->VV9_OBSMEM,70),"")',,1,Chr(146)+Chr(65),,,,'N','A','V',,,,,,,,,,,'S',,,'N','N','N',})
   	aHelpPor :=	{"Informe a Observacao.                "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_OBSERV",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','20','VV9_CRMOK','C',1,0,'Flag CRM','Flag CRM','Flag CRM','Indica se foi gerado CRM','Indica se genero CRM','Indicates if CRM generate','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(128)+Chr(128),,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
   	aHelpPor :=	{"Informe se Foi gerado CRM.           "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_CRMOK",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','21','VV9_STATUS','C',1,0,'Status','Estatus','Status','Status','Estatus','Status','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'N',,,,,'A=Aberto;L=Liberacao;F=Fechado;C=Cancelado;D=Desistencia','A=Abierto;L=Liberacion;F=Finalizado;C=Anulado;D=Desistencia','A=Pending;L=Release;F=Closed;C=Cancelled;D=Abandoned',,,,,,'N',,,'N','N','N',})
   	aHelpPor :=	{"Informe o Status.                    "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_STATUS",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','22','VV9_MOTIVO','C',6,0,'Motivo','Motivo','Reason','Codigo do Motivo','Codigo del Motivo','Reason code','@E 999999','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VS0',1,Chr(132)+Chr(128),,,,'N',,,,,,,,,,,,,'N',,,'N','N','N',})
   	aHelpPor :=	{"Informe o Codigo do Motivo.          "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_MOTIVO",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','23','VV9_DATCAN','D',8,0,'Data Canc','Fecha Anulac','Canc. date','Data do Cancelamento','Fecha de Anulacion','Cancellation date','@D',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
   	aHelpPor :=	{"Informe a Data do Cancelamento.      "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_DATCAN",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','24','VV9_USUARI','C',6,0,'Vendedor','Vendedor','Sales Repr.','Codigo Vendedor','Codigo Vendedor','Sales repr. code','@!S6',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'__cUserID',,1,Chr(132)+Chr(128),,,,'N','V',,,,,,,,,,,,'N',,,'N','N','N',})
   	aHelpPor :=	{"Informe o Codigo do Vendedor.        "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_USUARI",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','25','VV9_PEDFAB','C',20,0,'Pedido Fabr.','Pedido Fabr.','Manuf. Order','Codigo do Pedido Fabrica','Cod del Pedido Fabrica','Manuf. Order Code','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(132)+Chr(128),,,,,'A','R',,,,,,,,,,,'N',,,'N','N','N',})
   	aHelpPor :=	{"Informe o Codigo do Pedido de Fabrica"}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_PEDFAB",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','26','VV9_NUMNFI','C',9,0,'Nro NFiscal','N.Factura','Invoice Nr.','Nro NFiscal','Numero de Factura','Invoice Number','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(!Inclui,POSICIONE("VV0",1,xFilial("VV0")+VV9->VV9_NUMATE,"VV0_NUMNFI"),"")',,1,Chr(146)+Chr(65),,,,'S','V','V',,,,,,,,'POSICIONE("VV0",1,xFilial("VV0")+VV9->VV9_NUMATE,"VV0_NUMNFI")','018',,'S',,,'N','N','N',})
   	aHelpPor :=	{"Informe o Numero da Nota Fiscal.     "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_NUMNFI",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV9','27','VV9_SERNFI','C',3,0,'Serie NF','Serie Fact.','Invoice Ser.','Serie NF','Serie de Factura','Invoice Serial Number','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(!Inclui,POSICIONE("VV0",1,xFilial("VV0")+VV9->VV9_NUMATE,"VV0_SERNFI"),"")',,1,Chr(146)+Chr(65),,,,'S','V','V',,,,,,,,'POSICIONE("VV0",1,xFilial("VV0")+VV9->VV9_NUMATE,"VV0_SERNFI")',,,'S',,,'N','N','N',})
   	aHelpPor :=	{"Informe a Serie da Nota Fiscal.      "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVV9_SERNFI",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VVA',,'VVA_VMFMOV',,,,,,,,,,,,X3_USADO_EMUSO,,,,X3_RESER,,,,,,,,,,,,,,,,,,,,,,,})

	Aadd(aSX3,{'VVA',,'VVA_VALVDA',,,,,,,,,,,,,'if(!Inclui,POSICIONE("VV1",1,xFilial("VV1")+VVA->VVA_CHAINT,"VV1_SUGVDA"),0)',,,,,,,,,,,,,,,,,,,,,,,,,,})
	Aadd(aSX3,{'VVA',,'VVA_VMFVDA',,,,,,,,,,,,,'if(!Inclui,POSICIONE("VV1",1,xFilial("VV1")+VVA->VVA_CHAINT,"VV1_SUGVDA"),0)',,,,,,,,,,,,,,,,,,,,,,,,,,})

	Aadd(aSX3,{'VV4','04','VV4_CODCLI','C',6,0,'Cliente','Cliente','Customer','Codigo do Cliente','Codigo de Cliente','Customer Code','@!','FG_Seek("SA1","M->VV4_CODCLI",1,.f.)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VSA',1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,'001',,'S',,,'S','N','N', } )
	aHelpPor :=	{"Informe o Codigo do Cliente referente","a Administradora de Consorcio."}
	aHelpSpa :=	{"Informe o Codigo do Cliente referente","a Administradora de Consorcio."}
	aHelpEng :=	{"Informe o Codigo do Cliente referente","a Administradora de Consorcio."}
	PutHelp("PVV4_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV4','05','VV4_LOJCLI','C',2,0,'Loja','Tienda','Unit','Loja do Cliente','Negocio del Ciente','Customer Unit','@!','FG_Seek("SA1","M->VV4_CODCLI+M->VV4_LOJCLI",1,.f.)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,'002',,'S',,,'N','N','N', } )
	aHelpPor :=	{"Informe a Loja do Cliente referente","a Administradora de Consorcio."}
	aHelpSpa :=	{"Informe a Loja do Cliente referente","a Administradora de Consorcio."}
	aHelpEng :=	{"Informe a Loja do Cliente referente","a Administradora de Consorcio."}
	PutHelp("PVV4_LOJCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VAS','03','VAS_DATINI','D',8,0,'Data inicial','Fch inicial','Initial date','Data inicial da vigencia','Fecha inicial de vigencia','Enforceability initial dt','@D','IIF(!Empty(M->VAS_DATFIN),M->VAS_DATINI<=M->VAS_DATFIN,.t.)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',X3_OBRIGATR,,,,,,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe a Data de Inicio da","Vigencia."}
	aHelpSpa :=	{"Informe a Data de Inicio da","Vigencia."}
	aHelpEng :=	{"Informe a Data de Inicio da","Vigencia."}
	PutHelp("PVAS_DATINI",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VAS','04','VAS_DATFIN','D',8,0,'Data Final','Fch Final','Final date','Data final de vigencia','Fecha final de vigencia','Enforceability final date','@D','vazio().or.M->VAS_DATFIN>=M->VAS_DATINI',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',X3_OBRIGATR,,,,,,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe a Data Final da","Vigencia."}
	aHelpSpa :=	{"Informe a Data Final da","Vigencia."}
	aHelpEng :=	{"Informe a Data Final da","Vigencia."}
	PutHelp("PVAS_DATFIN",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VAS','05','VAS_NIVRET','C',2,0,'Niv.Retorno','Niv.Retorno','Niv.Retorno','Nivel de Retorno','Nivel de Retorno','Nivel de Retorno','@!','FG_STRZERO("M->VAS_NIVRET",2).and.M->VAS_NIVRET>="01".and.M->VAS_NIVRET<="50"',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',X3_OBRIGATR,,,,,,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe o Nivel de Retorno."}
	aHelpSpa :=	{"Informe o Nivel de Retorno."}
	aHelpEng :=	{"Informe o Nivel de Retorno."}
	PutHelp("PVAS_NIVRET",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VAS','14','VAS_TACLIQ','N',14,2,'Vlr Liq TAC','Vlr Liq TAC','Vlr Liq TAC','Valor Liquido da TAC','Valor Liquido da TAC','Valor Liquido da TAC','@E 999,999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe o Valor Liquido da TAC a ser","lancado no Contas a Receber da","Financeira."}
	aHelpSpa :=	{"Informe o Valor Liquido da TAC a ser","lancado no Contas a Receber da","Financeira."}
	aHelpEng :=	{"Informe o Valor Liquido da TAC a ser","lancado no Contas a Receber da","Financeira."}
	PutHelp("PVAS_TACLIQ",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VAS','15','VAS_SUBFIN','N',5,2,'% Subsid Fin','% Subsid Fin','% Subsid Fin','% Subsidio do Financiamento','% Subsidio do Financiamento','% Subsidio do Financiamento','@E 99.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe o % de Subsidio do Financiamento."}
	aHelpSpa :=	{"Informe o % de Subsidio do Financiamento."}
	aHelpEng :=	{"Informe o % de Subsidio do Financiamento."}
	PutHelp("PVAS_SUBFIN",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VAS','16','VAS_TACSUB','C',1,0,'TAC no Subs.','TAC no Subs.','TAC no Subs.','TAC no calculo do Subsidio','TAC no calculo do Subsidio','TAC no calculo do Subsidio','@!','Pertence("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'N','A','R',,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe se a TAC entra no calculo do","subsidio."}
	aHelpSpa :=	{"Informe se a TAC entra no calculo do","subsidio."}
	aHelpEng :=	{"Informe se a TAC entra no calculo do","subsidio."}
	PutHelp("PVAS_TACSUB",aHelpPor,aHelpEng,aHelpSpa,.T.)
   	
   	Aadd(aSX3,{'VAS','17','VAS_CODACO','C',10,0,'Cod.Acordo','Cod.Acordo','Cod.Acordo','Codigo do Acordo','Codigo do Acordo','Codigo do Acordo','@!','FG_SEEK("VZU","M->VAS_CODACO",1,.F.)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VZU',1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe o codigo do Acordo de F&I.  "}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVAS_CODACO",aHelpPor,aHelpEng,aHelpSpa,.T.) 

	Aadd(aSX3,{'VSA','07','VSA_TIPO  ','C',1,0,'Tipo','Tipo','Tipo','Tipo','Tipo','Tipo','@!','Pertence("123456")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'N','A','R',X3_OBRIGATR,,'1=Financiamento/Leasing;2=Financiamento Proprio;3=Consorcio;4=Veiculo Usado;5=Entrada;6=Finame','1=Financiamento/Leasing;2=Financiamento Proprio;3=Consorcio;4=Veiculo Usado;5=Entrada;6=Finame','1=Financiamento/Leasing;2=Financiamento Proprio;3=Consorcio;4=Veiculo Usado;5=Entrada;6=Finame',,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe o Tipo:","1=Financiamento/Leasing","2=Financiamento Proprio","3=Consorcio","4=Veiculo Usado","5=Entrada","6=Finame"}
	aHelpSpa :=	{"Informe o Tipo:","1=Financiamento/Leasing","2=Financiamento Proprio","3=Consorcio","4=Veiculo Usado","5=Entrada","6=Finame"}
	aHelpEng :=	{"Informe o Tipo:","1=Financiamento/Leasing","2=Financiamento Proprio","3=Consorcio","4=Veiculo Usado","5=Entrada","6=Finame"}
	PutHelp("PVSA_TIPO  ",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VS9','14','VS9_NATURE','C',10,0,'Natureza','Natureza','Natureza','Natureza','Natureza','Natureza','@!','FG_SEEK("SED","M->VS9_NATURE",1,.F.)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'SED',1,Chr(254)+Chr(65),,,,'N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe a Natureza."}
	aHelpSpa :=	aHelpPor
	aHelpEng := aHelpPor
	PutHelp("PVS9_NATURE",aHelpPor,aHelpEng,aHelpSpa,.T.)
 
	Aadd(aSX3,{'VS9','16','VS9_NATSRV','C',10,0,'Natureza Srv','Natureza','Natureza','Natureza Financeira Servi','Natureza','Natureza','@!','FG_SEEK("SED","M->VS9_NATSRV",1,.F.)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'SED',1,Chr(254)+Chr(65),,,,'N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe a Natureza de Serviço."}
	aHelpSpa :=	aHelpPor
	aHelpEng := aHelpPor
	PutHelp("PVS9_NATSRV",aHelpPor,aHelpEng,aHelpSpa,.T.)
		
	Aadd(aSX3,{'VS9','22','VS9_PARCEL','C',3,0,'Parcela','Parcela','Parcela','Numero da Parcela','Numero da Parcela','Numero da Parcela','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'N','V','R',,,,,,,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe o numero da Parcela."}
	aHelpSpa :=	{"Informe o numero da Parcela."}
	aHelpEng :=	{"Informe o numero da Parcela."}
	PutHelp("PVS9_PARCEL",aHelpPor,aHelpEng,aHelpSpa,.T.) 

	Aadd(aSX3,{'VAZ','56','VAZ_TRACPA','C',10,0,'Trans.Cpa.','Trans.Cpa.','Trans.Cpa.','Numero da Trans.Cpa.','Numero da Trans.Cpa.','Numero da Trans.Cpa.','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'N','V','R',,,,,,,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Numero da Transação de Compra."}
	aHelpSpa :=	{"Numero da Transação de Compra."}
	aHelpEng :=	{"Numero da Transação de Compra."}
	PutHelp("PVAZ_TRACPA",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV0','A2','VV0_VALFPR','N',12,2,'Vl.Fin.Propr','Vl.Fin.Propr','Vl.Fin.Propr','Vlr Financ. Proprio','Vlr Financ. Proprio','Vlr Financ. Proprio','@E 999,999.99','Positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,,,,,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe o Valor do Financiamento","Proprio."}
	aHelpSpa :=	{"Informe o Valor do Financiamento","Proprio."}
	aHelpEng :=	{"Informe o Valor do Financiamento","Proprio."}
	PutHelp("PVV0_VALFPR",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV0','A3','VV0_DTIFPR','D',8,0,'Dt.Ini.FinPr','Dt.Ini.FinPr','Dt.Ini.FinPr','Dt.Inicial Financ.Proprio','Dt.Inicial Financ.Proprio','Dt.Inicial Financ.Proprio','@D','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,,,,,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe a Data Inicial para calculo","do Financiamento Proprio."}
	aHelpSpa :=	{"Informe a Data Inicial para calculo","do Financiamento Proprio."}
	aHelpEng :=	{"Informe a Data Inicial para calculo","do Financiamento Proprio."}
	PutHelp("PVV0_DTIFPR",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV0','A4','VV0_D1PFPR','N',4,0,'Dias P FinPr','Dias P FinPr','Dias P FinPr','Dias 1a.Parc. Financ.Proprio','Dias 1a.Parc. Financ.Proprio','Dias 1a.Parc. Financ.Proprio','@E 9999','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,,,,,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe a Qtde de Dias da 1a.parcela","para calculo do Financiamento Proprio."}
	aHelpSpa :=	{"Informe a Qtde de Dias da 1a.parcela","para calculo do Financiamento Proprio."}
	aHelpEng :=	{"Informe a Qtde de Dias da 1a.parcela","para calculo do Financiamento Proprio."}
	PutHelp("PVV0_D1PFPR",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV0','A5','VV0_PARFPR','N',4,0,'Qtde P FinPr','Qtde P FinPr','Qtde P FinPr','Qtd de Parc. Financ.Proprio','Qtd de Parc. Financ.Proprio','Qtd de Parc. Financ.Proprio','@E 9999','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,,,,,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe a Qtde de Parcelas para calculo","do Financiamento Proprio."}
	aHelpSpa :=	{"Informe a Qtde de Parcelas para calculo","do Financiamento Proprio."}
	aHelpEng :=	{"Informe a Qtde de Parcelas para calculo","do Financiamento Proprio."}
	PutHelp("PVV0_PARFPR",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV0','A6','VV0_INTFPR','N',4,0,'Interv.FinPr','Interv.FinPr','Interv.FinPr','Intervalo Financ.Proprio','Intervalo Financ.Proprio','Intervalo Financ.Proprio','@E 9999','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,,,,,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe a Qtde de Dias de intervalo","entre as parcelas para calculo","do Financiamento Proprio."}
	aHelpSpa :=	{"Informe a Qtde de Dias de intervalo","entre as parcelas para calculo","do Financiamento Proprio."}
	aHelpEng :=	{"Informe a Qtde de Dias de intervalo","entre as parcelas para calculo","do Financiamento Proprio."}
	PutHelp("PVV0_INTFPR",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV0','A7','VV0_FIXFPR','C',1,0,'FixaDiaFinPr','FixaDiaFinPr','FixaDiaFinPr','Fixa Dia Financ.Proprio','Fixa Dia Financ.Proprio','Fixa Dia Financ.Proprio','@!','Pertence("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,,,,,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe se Fixa Dia no calculo do","Financiamento Proprio."}
	aHelpSpa :=	{"Informe se Fixa Dia no calculo do","Financiamento Proprio."}
	aHelpEng :=	{"Informe se Fixa Dia no calculo do","Financiamento Proprio."}
	PutHelp("PVV0_FIXFPR",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV0','A8','VV0_DIAFPR','N',2,0,'DiaFixoFinPr','DiaFixoFinPr','DiaFixoFinPr','Dia Fixo Financ.Proprio','Dia Fixo Financ.Proprio','Dia Fixo Financ.Proprio','@E 99','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,,,,,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe o Dia Fixo utilizado no","calculo do Financiamento Proprio."}
	aHelpSpa :=	{"Informe o Dia Fixo utilizado no","calculo do Financiamento Proprio."}
	aHelpEng :=	{"Informe o Dia Fixo utilizado no","calculo do Financiamento Proprio."}
	PutHelp("PVV0_DIAFPR",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV0','A9','VV0_JURFPR','N',12,6,'JurMes FinPr','JurMes FinPr','JurMes FinPr','Juros Mes Financ.Proprio','Juros Mes Financ.Proprio','Juros Mes Financ.Proprio','@E 9999.999999','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,,,,,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe o Juros Mensal utilizado","no calculo do Financiamento Proprio."}
	aHelpSpa :=	{"Informe o Juros Mensal utilizado","no calculo do Financiamento Proprio."}
	aHelpEng :=	{"Informe o Juros Mensal utilizado","no calculo do Financiamento Proprio."}
	PutHelp("PVV0_JURFPR",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV0','AA','VV0_PREBFN','N',6,2,'% Rebate Fin','% Rebate Fin','% Rebate Fin','% Rebate Financiamento','% Rebate Financiamento','% Rebate Financiamento','@E 999.99','Positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,,,,,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe o % do Rebate do Financiamento."}
	aHelpSpa :=	{"Informe o % do Rebate do Financiamento."}
	aHelpEng :=	{"Informe o % do Rebate do Financiamento."}
	PutHelp("PVV0_PREBFN",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV0','AB','VV0_VALREB','N',12,2,'Vl.Rebate Fin','Vl.Rebate Fin','Vl.Rebate Fin','Vlr Rebate Financiamento','Vlr Rebate Financiamento','Vlr Rebate Financiamento','@E 999,999,999.99','Positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,,,,,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe o Valor do Rebate do","Financiamento."}
	aHelpSpa :=	{"Informe o Valor do Rebate do","Financiamento."}
	aHelpEng :=	{"Informe o Valor do Rebate do","Financiamento."}
	PutHelp("PVV0_VALREB",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV0','AC','VV0_TACLIQ','N',14,2,'Vlr Liq TAC','Vlr Liq TAC','Vlr Liq TAC','Valor Liquido da TAC','Valor Liquido da TAC','Valor Liquido da TAC','@E 999,999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe o Valor Liquido da TAC a ser","lancado no Contas a Receber da","Financeira."}
	aHelpSpa :=	{"Informe o Valor Liquido da TAC a ser","lancado no Contas a Receber da","Financeira."}
	aHelpEng :=	{"Informe o Valor Liquido da TAC a ser","lancado no Contas a Receber da","Financeira."}
	PutHelp("PVV0_TACLIQ",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VV0','AD','VV0_SUBFIN','N',5,2,'% Subsid Fin','% Subsid Fin','% Subsid Fin','% Subsidio do Financiamento','% Subsidio do Financiamento','% Subsidio do Financiamento','@E 99.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe o % de Subsidio do Financiamento."}
	aHelpSpa :=	{"Informe o % de Subsidio do Financiamento."}
	aHelpEng :=	{"Informe o % de Subsidio do Financiamento."}
	PutHelp("PVV0_SUBFIN",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV0','AE','VV0_TACSUB','C',1,0,'TAC no Subs.','TAC no Subs.','TAC no Subs.','TAC no calculo do Subsidio','TAC no calculo do Subsidio','TAC no calculo do Subsidio','@!','Pertence("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'N','A','R',,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe se a TAC entra no calculo do","subsidio."}
	aHelpSpa :=	{"Informe se a TAC entra no calculo do","subsidio."}
	aHelpEng :=	{"Informe se a TAC entra no calculo do","subsidio."}
	PutHelp("PVV0_TACSUB",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV0','AF','VV0_TACFIN','C',1,0,'TAC Financ.','TAC Financ.','TAC Financ.','TAC entra no Financiamento','TAC entra no Financiamento','TAC entra no Financiamento','@!','Pertence("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'N','A','R',,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,,'N',,,'N','N','N',})
	aHelpPor :=	{"Informe se a TAC entra no","Financiamento."}
	aHelpSpa :=	{"Informe se a TAC entra no","Financiamento."}
	aHelpEng :=	{"Informe se a TAC entra no","Financiamento."}
	PutHelp("PVV0_TACFIN",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV0','AG','VV0_VALTAB','N',12,2,'Vlr.Tabela','Vlr.Tabela','Vlr.Tabela','Valor de Tabela','Valor de Tabela','Valor de Tabela','@E 999,999,999.99','',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(154)+Chr(65),,,,'N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe o Valor de Tabela do Veiculo."}
	aHelpSpa :=	{"Informe o Valor de Tabela do Veiculo."}
	aHelpEng :=	{"Informe o Valor de Tabela do Veiculo."}
	PutHelp("PVV0_VALTAB",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV0','99','VV0_VALFRE','N',12,2,'Valor Frete','Valor Frete','Valor Frete','Valor do Frete','Valor do Frete','Valor do Frete','@E 999,999,999.99','IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_FRETE","VX001",M->VV0_VALFRE).AND.VX002VLDENC(),.t.)',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(154)+Chr(65),,,,,'A','V',,,,,,,,,,'2','S',,,'N','N','N',})
	aHelpPor :=	{"Informe o Valor do Frete."}
	aHelpSpa :=	{"Informe o Valor do Frete."}
	aHelpEng :=	{"Informe o Valor do Frete."}
	PutHelp("PVV0_VALFRE",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VV0','99','VV0_VDAFUT','C',1,0,'Venda Futura','Venda Futura','Venda Futura','Venda Futura','Venda Futura','Venda Futura','@!','Pertence("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,,,,,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe se é Venda Futura."}
	aHelpSpa :=	{"Informe se é Venda Futura."}
	aHelpEng :=	{"Informe se é Venda Futura."}
	PutHelp("PVV0_VDAFUT",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VVA','99','VVA_UTROCO','N',12,2,'Utiliz.Troco','Utiliz.Troco','Utiliz.Troco','Utilizacao do Troco','Utilizacao do Troco','Utilizacao do Troco','@E 999,999,999.99','',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(154)+Chr(65),,,,'N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe o Valor de utilizacao do Troco."}
	aHelpSpa :=	{"Informe o Valor de utilizacao do Troco."}
	aHelpEng :=	{"Informe o Valor de utilizacao do Troco."}
	PutHelp("PVVA_UTROCO",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VVA','99','VVA_PERDVD','N',5,2,'% Desc FtDir','% Desc FtDir','% Desc FtDir','% Desconto Fat. Direto','% Desconto Fat. Direto','% Desconto Fat. Direto','@E 99.99','',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(154)+Chr(65),,,,'N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe o % de Desconto do","Faturamento Direto."}
	aHelpSpa :=	{"Informe o % de Desconto do","Faturamento Direto."}
	aHelpEng :=	{"Informe o % de Desconto do","Faturamento Direto."}
	PutHelp("PVVA_PERDVD",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VVA','99','VVA_VALDVD','N',12,2,'VlDesc FtDir','VlDesc FtDir','VlDesc FtDir','Vlr Desconto Fat.Direto','Vlr Desconto Fat.Direto','Vlr Desconto Fat.Direto','@E 999,999,999.99','',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(154)+Chr(65),,,,'N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe o Valor de Desconto do","Faturamento Direto."}
	aHelpSpa :=	{"Informe o Valor de Desconto do","Faturamento Direto."}
	aHelpEng :=	{"Informe o Valor de Desconto do","Faturamento Direto."}
	PutHelp("PVVA_VALDVD",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VVA','E5','VVA_DTLIBF','D',8,0,'Dt.Lib.Fatur','Dt.Lib.Fatur','Dt.Lib.Fatur','Dt.Liberac p/Faturamento','Dt.Liberac p/Faturamento','Dt.Liberac p/Faturamento','@D',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,,'N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe a Data de Liberacao","para o Faturamento."}
	aHelpSpa :=	{"Informe a Data de Liberacao","para o Faturamento."}
	aHelpEng :=	{"Informe a Data de Liberacao","para o Faturamento."}
	PutHelp("PVVA_DTLIBF",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VVA','E6','VVA_DTLIBE','D',8,0,'Dt.Lib.Entr.','Dt.Lib.Entr.','Dt.Lib.Entr.','Dt.Liberacao p/Entrega','Dt.Liberacao p/Entrega','Dt.Liberacao p/Entrega','@D',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,,'N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
	aHelpPor :=	{"Informe a Data de Liberacao","para a Entrega."}
	aHelpSpa :=	{"Informe a Data de Liberacao","para a Entrega."}
	aHelpEng :=	{"Informe a Data de Liberacao","para a Entrega."}
	PutHelp("PVVA_DTLIBE",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VVR','05','VVR_PROD','C',15,0,'Produto','Produto','Produto','Produto Padrao','Produto Padrao','Produto Padrao','@!','ExistCPO("SB1",M->VVR_PROD,1)',X3_USADO_EMUSO,,'SB1',1,X3_RESER,,,,'N','A','R',,,,,,,,,,,,,,,,,})
	aHelpPor :=	{"Informe um codigo de produto padrao.","Produto sera utilizado para inicializar","funcoes fiscais em atendimentos","de veiculo por modelo."}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVVR_PROD",aHelpPor,aHelpEng,aHelpSpa,.T.)

	Aadd(aSX3,{'VAR','04','VAR_TIPTAB','C',1,0,'Tipo Tabela' ,'Tipo Tabela' ,'Tipo Tabela' ,'Tipo de Tabela F&I' ,'Tipo de Tabela F&I' ,'Tipo de Tabela F&I','@!'        ,'NaoVazio() .and. ExistChav("VAR",M->VAR_CODBCO+M->VAR_CODIGO+M->VAR_TIPTAB,1)',X3_USADO_EMUSO ,            ,       ,1         ,X3_OBRIGATR,          ,            ,           ,'S'        ,'A'        ,'R'         ,            ,            ,'1=Financiamento;2=Leasing',            ,            ,         ,           ,           ,           ,         ,'N'         ,           ,           ,'N'         ,'N'        ,'N' ,     })
	aHelpPor :=	{"Indique o tipo da tabela F&I.","",""}
	aHelpSpa :=	{"Indique o tipo da tabela F&I.","",""}
	aHelpEng :=	{"Indique o tipo da tabela F&I.","",""}
	PutHelp('PVAR_TIPTAB',aHelpPor,aHelpEng,aHelpSpa,.T.) 

	Aadd(aSX3,{'VAS','07','VAS_TIPTAB','C',1,0,'Tipo Tabela' ,'Tipo Tabela' ,'Tipo Tabela' ,'Tipo de Tabela F&I' ,'Tipo de Tabela F&I' ,'Tipo de Tabela F&I','@!'        ,                                                                               ,X3_USADO_EMUSO ,            ,       ,1         ,X3_RESER   ,          ,            ,           ,'S'        ,'A'        ,'R'         ,            ,            ,                           ,            ,            ,         ,           ,           ,           ,         ,'N'         ,           ,           ,'N'         ,'N'        ,'N' ,     })
	aHelpPor :=	{"Indique o tipo da tabela F&I.","",""}
	aHelpSpa :=	{"Indique o tipo da tabela F&I.","",""}
	aHelpEng :=	{"Indique o tipo da tabela F&I.","",""}
	PutHelp('PVAS_TIPTAB',aHelpPor,aHelpEng,aHelpSpa,.T.) 

	Aadd(aSX3,{'VAI','43','VAI_TIPOVE','C',1,0,'Tipo Venda','Tipo Venda','Tipo Venda','Tipo de Venda','Tipo de Venda','Tipo de Venda','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,,'N','A','R',,,'1=Varejo;2=Atacado;3=Todos',,,,,,,'1',,,,'N','N','N',})
	aHelpPor :=	{"Informe o tipo de venda.","",""}
	aHelpSpa :=	{"Informe o tipo de venda.","",""}
	aHelpEng :=	{"Informe o tipo de venda.","",""}
	PutHelp('PVAI_TIPOVE',aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	If SX3->(DbSeek("VAI_LOJFOR"))
		Aadd(aSX3,{'VAI',,'VAI_CODFOR',,,,,,,,,,,,,,,,X3_RESER,,,,,,,'  ',,,,,,,,,' ',,,,,,,}) // Outros - nao obrigatorio
		aHelpPor :=	{"Informe o codigo do fornecedor."}
		aHelpSpa :=	{"Informe o codigo do fornecedor."}
		aHelpEng :=	{"Informe o codigo do fornecedor."}
		PutHelp('PVAI_CODFOR',aHelpPor,aHelpEng,aHelpSpa,.T.)
	EndIf
	
	If SX3->(DbSeek("VAI_LOJFOR"))
		Aadd(aSX3,{'VAI',,'VAI_LOJFOR',,,,,,,,,,,,,,,,X3_RESER,,,,,,,'  ',,,,,,,,,' ',,,,,,,}) // Outros - nao obrigatorio
		aHelpPor :=	{"Informe a loja do fornecedor."}
		aHelpSpa :=	{"Informe a loja do fornecedor."}
		aHelpEng :=	{"Informe a loja do fornecedor."}
		PutHelp('PVAI_LOJFOR',aHelpPor,aHelpEng,aHelpSpa,.T.)
	EndIf
	
	If SX3->(DbSeek("VAI_LIBVEI"))
		Aadd(aSX3,{'VAI',,'VAI_LIBVEI',,,,,,,,,,,,,,,,X3_RESER,,,,,,,'  ',,,,,,,,,' ',,,,,,,}) // Outros - nao obrigatorio
		aHelpPor :=	{"Informe se libera veiculos."}
		aHelpSpa :=	{"Informe se libera veiculos."}
		aHelpEng :=	{"Informe se libera veiculos."}
		PutHelp('PVAI_LIBVEI',aHelpPor,aHelpEng,aHelpSpa,.T.)
	EndIf
	
	If SX3->(DbSeek("VAI_AUTFAT"))
		Aadd(aSX3,{'VAI',,'VAI_AUTFAT',,,,,,,,,,,,,,,,X3_RESER,,,,,,,'  ',,,,,,,,,' ',,,,,,,}) // Outros - nao obrigatorio
	EndIf

	If SX3->(DbSeek("VAI_ALTAPR"))
		Aadd(aSX3,{'VAI',,'VAI_ALTAPR',,,,,,,,,,,,,,,,X3_RESER,,,,,,,'  ',,,,,,,,,' ',,,,,,,}) // Outros - nao obrigatorio
	EndIf
	
	If SX3->(DbSeek("VAI_PEDAPR"))
		Aadd(aSX3,{'VAI',,'VAI_PEDAPR',,,,,,,,,,,,,,,,X3_RESER,,,,,,,'  ',,,,,,,,,' ',,,,,,,}) // Outros - nao obrigatorio	
		aHelpPor :=	{"Informe se o usuario pede aprovacao."}
		aHelpSpa :=	{"Informe se o usuario pede aprovacao."}
		aHelpEng :=	{"Informe se o usuario pede aprovacao."}
		PutHelp('PVAI_PEDAPR',aHelpPor,aHelpEng,aHelpSpa,.T.)	
	EndIf
	
	If SX3->(DbSeek("VAI_NEGPAG"))
		Aadd(aSX3,{'VAI',,'VAI_NEGPAG',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'2',,,,,,,}) // AutoPecas
	EndIf
	If SX3->(DbSeek("VAI_CONTRB"))
		Aadd(aSX3,{'VAI',,'VAI_CONTRB',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'3',,,,,,,}) // Oficina
	EndIf
	If SX3->(DbSeek("VV0_CHASSI"))
		Aadd(aSX3,{'VV0',,'VV0_CHASSI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'1',,,,,,,})
	EndIf
	If SX3->(DbSeek("VV0_CODMAR"))
		Aadd(aSX3,{'VV0',,'VV0_CODMAR',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'1',,,,,,,})
	EndIf
	If SX3->(DbSeek("VV0_DESCOR"))
		Aadd(aSX3,{'VV0',,'VV0_DESCOR',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'1',,,,,,,})
	EndIf
	If SX3->(DbSeek("VV0_DESMOD"))
		Aadd(aSX3,{'VV0',,'VV0_DESMOD',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'1',,,,,,,})
	EndIf
	If SX3->(DbSeek("VV0_FABMOD"))
		Aadd(aSX3,{'VV0',,'VV0_FABMOD',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'1',,,,,,,})
	EndIf
	If SX3->(DbSeek("VV0_MODVEI"))
		Aadd(aSX3,{'VV0',,'VV0_MODVEI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'1',,,,,,,})
	EndIf
	If SX3->(DbSeek("VV0_PLAVEI"))
		Aadd(aSX3,{'VV0',,'VV0_PLAVEI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'1',,,,,,,})
	EndIf

	Aadd(aSX3,{'VV0','48','VV0_CCUSTO','C',9,0,'C.Custo Cred','','','C.Custo a Credito','','','@!','Vazio() .or. CTB105CC()',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,'CTT',1,Chr(150)+Chr(128),,,,'N','A','R',,,,,,,,,'004','2','S',,,'N','N','N',})	
	aHelpPor :=	{"Informe o centro de custo.","",""}
	aHelpSpa :=	{"Informe o centro de custo.","",""}
	aHelpEng :=	{"Informe o centro de custo.","",""}
	PutHelp('PVV0_CCUSTO',aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VV0','80','VV0_ALIICM','N',5,2,'Aliq. ICMS','Alic. ICMS','ICMS T.Rate','Aliquota de ICMS','Alicuota de ICMS','Value Added Tax Rate','@E 99.99','Ve010Icms()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'val(subs(GetMv("MV_ESTICM"),at(GetMv("MV_ESTADO"),GetMv("MV_ESTICM"))+2,2))',,1,Chr(150)+Chr(65),,,,'S','V','R',,,,,,,,,,'3','S',,,'N','N','N',})  
	aHelpPor :=	{"Informe a aliquota de ICMS.","",""}
	aHelpSpa :=	{"Informe a aliquota de ICMS.","",""}
	aHelpEng :=	{"Informe a aliquota de ICMS.","",""}
	PutHelp('PVV0_ALIICM',aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	If SX3->(DbSeek("VV0_CODTES"))
		Aadd(aSX3,{'VV0',,'VV0_CODTES',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'2',,,,,,,})
	EndIf
	If SX3->(DbSeek("VV0_CODTRA"))
		Aadd(aSX3,{'VV0',,'VV0_CODTRA',,,,,,,,,,,,X3_USADO_EMUSO,,,,X3_RESER,,,,,,,'',,,,,,,,,'2',,,,,,,})
	EndIf
	If SX3->(DbSeek("VV0_CODVEN"))
		Aadd(aSX3,{'VV0',,'VV0_CODVEN',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'2',,,,,,,})
	EndIf
	If SX3->(DbSeek("VV0_DEPTO"))
		Aadd(aSX3,{'VV0',,'VV0_DEPTO ',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'2',,,,,,,})
	EndIf
	If SX3->(DbSeek("VV0_DESACE"))
		Aadd(aSX3,{'VV0',,'VV0_DESACE',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'2',,,,,,,})
	EndIf
	If SX3->(DbSeek("VV0_NATFIN"))
		Aadd(aSX3,{'VV0',,'VV0_NATFIN',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'2',,,,,,,})
	EndIf

	If SX3->(DbSeek("VV0_BASSOL"))
		Aadd(aSX3,{'VV0',,'VV0_BASSOL',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'3',,,,,,,})
	EndIf
	If SX3->(DbSeek("VV0_IMPOST"))
		Aadd(aSX3,{'VV0',,'VV0_IMPOST',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'3',,,,,,,})
	EndIf
	If SX3->(DbSeek("VV0_VALSOL"))
		Aadd(aSX3,{'VV0',,'VV0_VALSOL',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'3',,,,,,,})
	EndIf
	If SX3->(DbSeek("VV0_VBAICM"))
		Aadd(aSX3,{'VV0',,'VV0_VBAICM',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'3',,,,,,,})
	EndIf
	
	If SX3->(DbSeek("VV0_VALMOV"))
		Aadd(aSX3,{'VV0',,'VV0_VALMOV',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("NF_VALMERC","VX001",M->VV0_VALMOV),M->VV0_VALMOV > 0 .and. FS_VALOR011())',,,,,,,})
	EndIf
	
	If SX3->(DbSeek("VV0_VALDES"))
		Aadd(aSX3,{'VV0',,'VV0_VALDES',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("NF_DESCONTO","VX001",M->VV0_VALDES),FS_VALOR011())',,,,,,,})
	EndIf
	
	If SX3->(DbSeek("VV0_VBAICM"))
		Aadd(aSX3,{'VV0',,'VV0_VBAICM',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("NF_BASEICM","VX001",M->VV0_VBAICM),.T.)',,,,,,,})
	EndIf
	If SX3->(DbSeek("VV0_TOTICM"))
		Aadd(aSX3,{'VV0',,'VV0_TOTICM',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("NF_VALICM","VX001",M->VV0_TOTICM),.T.)',,,,,,,})
	EndIf
	If SX3->(DbSeek("VVA_CODTES"))
		Aadd(aSX3,{'VVA',,'VVA_CODTES',,,,,,,,,,,'FG_Seek("SF4","VVA_CODTES",1,.f.) .And.IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_TES","VX001",M->VVA_CODTES),FS_CARTES())',,,,,,,})
	EndIf
	If SX3->(DbSeek("VVA_VALDES"))
		Aadd(aSX3,{'VVA',,'VVA_VALDES',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_DESCONTO","VX001",M->VVA_VALDES),VM011VLDENC())',,,,,,,})
	EndIf
	If SX3->(DbSeek("VVA_VALMOV"))
		Aadd(aSX3,{'VVA',,'VVA_VALMOV',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_VALMERC","VX001",M->VVA_VALMOV),M->VV0_VALMOV > 0)',,,,,,,})
	EndIf
	If SX3->(DbSeek("VVA_VBAICM"))
		Aadd(aSX3,{'VVA',,'VVA_VBAICM',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_BASEICM","VX001",M->VVA_VBAICM),.t.)',,,,,,,})
	EndIf
	If SX3->(DbSeek("VVA_ALIICM"))
		Aadd(aSX3,{'VVA',,'VVA_ALIICM',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_ALIQICM","VX001",M->VVA_ALIICM),.t.)',,,,,,,})
	EndIf
	If SX3->(DbSeek("VVA_VALVDA"))
		Aadd(aSX3,{'VVA',,'VVA_VALVDA',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_TOTAL","VX001",M->VVA_VALVDA),M->VVA_VALVEI > 0)',,,,,,,})
	EndIf
	If SX3->(DbSeek("VVA_ICMVEN"))
		Aadd(aSX3,{'VVA',,'VVA_ICMVEN',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_VALICM","VX001",M->VVA_ICMVEN),.t.)',,,,,,,})
	EndIf
	If SX3->(DbSeek("VVA_PISVEN"))
		Aadd(aSX3,{'VVA',,'VVA_PISVEN',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_VALPS3","VX001",M->VVA_PISVEN),.t.)',,,,,,,})
	EndIf
	If SX3->(DbSeek("VVA_COFVEN"))
		Aadd(aSX3,{'VVA',,'VVA_COFVEN',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_VALCF3","VX001",M->VVA_COFVEN),.t.)',,,,,,,})
	EndIf
	If SX3->(DbSeek("VVA_TOTDES"))
		Aadd(aSX3,{'VVA',,'VVA_TOTDES',,,,,,,,,,,' ',,,,,,,})
	EndIf
	If SX3->(DbSeek("VVA_SEGVIA"))
		Aadd(aSX3,{'VVA',,'VVA_SEGVIA',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_SEGURO","VX001",M->VVA_SEGVIA),.t.)',,,,,,,})
	EndIf
	If SX3->(DbSeek("VVA_VALFRE"))
		Aadd(aSX3,{'VVA',,'VVA_VALFRE',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_FRETE","VX001",M->VVA_VALFRE),.t.)',,,,,,,})
	EndIf
	If SX3->(DbSeek("VVA_VALIRF"))
		Aadd(aSX3,{'VVA',,'VVA_VALIRF',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_VALIRR","VX001",M->VVA_VALIRF),.t.)',,,,,,,})
	EndIf
	If SX3->(DbSeek("VVA_ALIIPI"))
		Aadd(aSX3,{'VVA',,'VVA_ALIIPI',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_ALIQIPI","VX001",M->VVA_ALIIPI),.t.)',,,,,,,})
	EndIf
	If SX3->(DbSeek("VVA_ISSCVD"))
		Aadd(aSX3,{'VVA',,'VVA_ISSCVD',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_VALISS","VX001",M->VVA_ISSCVD),.t.)',,,,,,,})
	EndIf

///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Observacao da NF - Verificar a existencia, caso contrario necessario criar os campos -> UPDVEI92 - FNC 14734/2010 //
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//	Aadd(aSX3,{'VV0','57','VV0_OBSMNF','C',6,0,'Oco-MEMO','Oco-MEMO','Oco-MEMO','','','','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(128)+Chr(128),,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
//	   	aHelpPor :=	{"Informe a Observacao para Impressao","da NF."}
//		aHelpSpa :=	aHelpPor
//		aHelpEng :=	aHelpPor
//		PutHelp("PVV0_OBSMNF",aHelpPor,aHelpEng,aHelpSpa,.T.)
//	Aadd(aSX3,{'VV0','58','VV0_OBSENF','M',70,0,'Observ. NF','Observacion','Note','Observacao','Observacion','Note','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'IF(!INCLUI,E_MSMM(VV0->VV0_OBSMNF,70),"")',,1,Chr(146)+Chr(65),,,,'N','A','V',,,,,,,,,,,'S',,,'N','N','N',})
//	   	aHelpPor :=	{"Informe a Observacao para Impressao","da NF."}
//		aHelpSpa :=	aHelpPor
//		aHelpEng :=	aHelpPor
//		PutHelp("PVV0_OBSENF",aHelpPor,aHelpEng,aHelpSpa,.T.)
////////////////////////////////////////////////////////////////////////////////





//rafael - solicitado Andre - FINAME
	Aadd(aSX3,{'VV0','96','VV0_CLFINA','C',6,0,'Client.Finam','Client.Finam','Client.Finam','Codigo do Cliente Finame','Codigo de Cliente Finame','Customer Code Finame','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VSA',1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,'001',,'S',,,'S','N','N',})
		aHelpPor :=	{"Informe o Codigo do Cliente ","do Finame."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVV0_CLFINA",aHelpPor,aHelpEng,aHelpSpa,.T.) 
	Aadd(aSX3,{'VV0','97','VV0_LJFINA','C',2,0,'Loja Finame','Loja Finame','Loja Finame','Loja do Cliente Finame','Negocio del Ciente Finame','Customer Unit Finame','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,'002',,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Loja do Cliente do","Finame."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVV0_LJFINA",aHelpPor,aHelpEng,aHelpSpa,.T.) 
	Aadd(aSX3,{'VV0','98','VV0_CFINAM','C',15,0,'Cod. Finame','Cod. Finame','Cod. Finame','Codigo do Finame','Codigo do Finame','Codigo do Finame','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(176),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe o Codigo do Finame."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVV0_CFINAM",aHelpPor,aHelpEng,aHelpSpa,.T.) 
	Aadd(aSX3,{'VV0','99','VV0_NFINAM','C',25,0,'PAC Finame','PAC Finame','PAC Finame','PAC Finame','PAC Finame','PAC Finame','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(176),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe o Nro do PAC do Finame."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVV0_NFINAM",aHelpPor,aHelpEng,aHelpSpa,.T.) 

    //Bonus - Rafael  
	
	Aadd(aSX3,{'VZQ','02','VZQ_CODBON','C',10,0,'Cod. Bonus','Cod. Bonus','Cod. Bonus','Codigo do Bonus','Codigo do Bonus','Codigo do Bonus','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(Inclui,GetSXENum("VZQ","VZQ_CODBON"),VZQ->VZQ_CODBON)',,1,Chr(132)+Chr(128),,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo do Bonus."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZQ_CODBON",aHelpPor,aHelpEng,aHelpSpa,.T.) 
  
	Aadd(aSX3,{'VZQ','03','VZQ_DESCRI','C',100,0,'Des. Bonus','Des. Bonus','Des. Bonus','Descricao do Bonus','Descricao do Bonus','Descricao do Bonus','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Descricao do Bonus."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZQ_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.) 

	Aadd(aSX3,{'VZQ','03','VZQ_TIPBON','C',1,0,'Tipo Bonus  ','Tipo Bonus  ','Tipo Bonus  ','Tipo Bonus  ','Tipo Bonus  ','Tipo Bonus  ','@!','Pertence("123")',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'N','A','R',,,'1=Fabrica;2=Regional;3=Concessionaria','1=Fabrica;2=Regional;3=Concessionaria','1=Fabrica;2=Regional;3=Concessionaria',,,,,,,,,'N','N','N',})		
		aHelpPor :=	{"Informe o Tipo de Bonus."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZQ_TIPBON",aHelpPor,aHelpEng,aHelpSpa,.T.) 		
	 
	Aadd(aSX3,{'VZQ','04','VZQ_OBRIGA','C',1,0,'Obrigatorio ','Obrigatorio ','Obrigatorio ','Informe bonus Obrigatorio ','Informe bonus Obrigatorio ','Informe bonus Obrigatorio ','@!','Pertence("01")',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'N','A','R',,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,,,,,'N','N','N',})		
		aHelpPor :=	{"Informe se bonus obrigatorio."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZQ_OBRIGA",aHelpPor,aHelpEng,aHelpSpa,.T.) 
					
	Aadd(aSX3,{'VZQ','05','VZQ_VALBON','N',12,2,'Val. Bonus','Val. Bonus','Val. Bonus','Valor do Bonus','Valor do Bonus','Valor do Bonus','@E 999,999,999.99','Positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o valor do Bonus."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZQ_VALBON",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		
	Aadd(aSX3,{'VZQ','06','VZQ_DATINI','D',8,0,'Data Inicial','Fch Inicial','Initial date','Data Inicial','Fecha Inicial','Initial date','@D',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'S','A','R','€',,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Data Inicial do Bonus."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZQ_DATINI",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		
	Aadd(aSX3,{'VZQ','07','VZQ_DATFIN','D',8,0,'Data Final','Fch Final','Final date','Data Final','Fecha Final','Final date','@D','M->VZQ_DATFIN >= M->VZQ_DATINI',Chr(147)+Chr(128)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32),,,1,Chr(147)+Chr(128),,,,'S','A','R','€',,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Data Final do Bonus."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZQ_DATFIN",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		
	Aadd(aSX3,{'VZQ','08','VZQ_DATVER','C',1,0,'Data Verific','Data Verific','Data Verific','Data Verificacao','Data Verific','Data Verific','@!','Pertence("01")',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'N','A','R',,,'0=venda;1=compra','0=venda;1=compra','0=venda;1=compra',,,,,,,,,,'N','N',})
		aHelpPor :=	{"Informe a Data da Verificacao do","Bonus."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZQ_DATVER",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		  
	Aadd(aSX3,{'VZQ','09','VZQ_ATIVO','C',1,0,'Ativo','Ativo','Ativo','Ativo','Ativo','Ativo','@!','Pertence("01")',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'N','A','R',,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,,,,,,'N','N',})
		aHelpPor :=	{"Informe se bonus esta ativo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZQ_ATIVO",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		  		
	//excecao do bonus - Rafael
	Aadd(aSX3,{'VZR','01','VZR_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(128)+Chr(128),,,,,,,,,,,,,,,'033',,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo da Filial."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZR_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VZR','02','VZR_CODBON','C',10,0,'Cod. Bonus','Cod. Bonus','Cod. Bonus','Codigo do Bonus','Codigo do Bonus','Codigo do Bonus','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo do Bonus."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZR_CODBON",aHelpPor,aHelpEng,aHelpSpa,.T.) 
	
	Aadd(aSX3,{'VZR','03','VZR_CHASSI','C',25,0,'Chassi','Chasis','Chassis','Chassi','Chasis','Chassis','@!','FG_POSVEI("M->VZR_CHASSI",)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VV1',1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o chassi do Veiculo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZR_CHASSI",aHelpPor,aHelpEng,aHelpSpa,.T.) 
         
	//Utilizacao do Bonus no Atendimento - Rafael
	Aadd(aSX3,{'VZS','01','VZS_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(128)+Chr(128),,,,,,,,,,,,,,,'033',,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo da Filial."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZS_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	Aadd(aSX3,{'VZS','02','VZS_CODBON','C',10,0,'Cod. Bonus','Cod. Bonus','Cod. Bonus','Codigo do Bonus','Codigo do Bonus','Codigo do Bonus','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo do Bonus."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZS_CODBON",aHelpPor,aHelpEng,aHelpSpa,.T.) 
        
	Aadd(aSX3,{'VZS','03','VZS_NUMATE','C',10,0,'Atendimento','Atencion','Service','Atendimento','Atencion','Service','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(176),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe o Numero do Atendimento."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZS_NUMATE",aHelpPor,aHelpEng,aHelpSpa,.T.) 
        
	Aadd(aSX3,{'VZS','04','VZS_VALBON','N',12,2,'Val. Bonus','Val. Bonus','Val. Bonus','Valor do Bonus','Valor do Bonus','Valor do Bonus','@E 999,999,999.99','Positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o valor do Bonus."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZS_VALBON",aHelpPor,aHelpEng,aHelpSpa,.T.) 
	                    
  	// CADASTRO DE TAREFAS - Andre LAP

	Aadd(aSX3,{'VAX','14','VAX_LIBERA','C',1,0,'Libera','Libera','Libera','Libera','Libera','Libera','@!','PERTENCE("012")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"0"','',1,Chr(132)+Chr(128),'','','','S','','','','','0=Nao Liberar;1=Liberar para Faturamento;2=Liberar para Entrega','0=Nao Liberar;1=Liberar para Faturamento;2=Liberar para Entrega','0=Nao Liberar;1=Liberar para Faturamento;2=Liberar para Entrega','','','','','','S','','','N','N','N',''})
	aHelpPor :=	{"Informe se a Tarefa libera o Atendimento:",'0=Nao Liberar','1=Liberar para Faturamento','2=Liberar para Entrega'}
	aHelpSpa :=	aHelpPor
	aHelpEng :=	aHelpPor
	PutHelp("PVAX_LIBERA",aHelpPor,aHelpEng,aHelpSpa,.T.)

	//itens do bonus  - Rafael

	Aadd(aSX3,{'VZT','02','VZT_CODBON','C',10,0,'Cod. Bonus','Cod. Bonus','Cod. Bonus','Codigo do Bonus','Codigo do Bonus','Codigo do Bonus','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo do Bonus."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZT_CODBON",aHelpPor,aHelpEng,aHelpSpa,.T.) 
	
	Aadd(aSX3,{'VZT','03','VZT_SEQUEN','C',10,0,'Sequencia','Sequencia','Sequencia','Sequencia','Sequencia','Sequencia','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Sequencia do Bonus."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZT_SEQUEN",aHelpPor,aHelpEng,aHelpSpa,.T.) 
	     
	Aadd(aSX3,{'VZT','04','VZT_CODMAR','C',3,0,'Marca','Marca','Brand','Marca','Marca','Brand','@!S3','FG_Seek("VE1","M->VZT_CODMAR",1,.f.)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VE1',1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Codigo da Marca."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZT_CODMAR",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		
	Aadd(aSX3,{'VZT','05','VZT_GRUMOD','C',6,0,'Grupo Modelo','Grupo Modelo','Model Group','Grupo de Modelo','Grupo de Modelo','Grupo de Modelo','@S6','FG_Seek("VVR","M->VZT_CODMAR+M->VZT_GRUMOD",2,.f.,"VZT_DESGRU","VVR_DESCRI")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VVR',1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Grupo do Veiculo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZT_GRUMOD",aHelpPor,aHelpEng,aHelpSpa,.T.) 
	
	Aadd(aSX3,{'VZT','06','VZT_DESGRU','C',20,0,'Desc Grupo','Desc Grupo','Grupo Descr.','Descricao do Grupo','Descripcion del Grupo','Group description','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(!Inclui,Posicione("VVR",2,xFilial("VVR")+VZT->VZT_CODMAR+VZT->VZT_GRUMOD,"VVR_DESCRI"),"")',,1,Chr(132)+Chr(128),,,,'S','V','V',,,,,,,,'Posicione("VVR",2,xFilial("VVR")+VZT->VZT_CODMAR+VZT->VZT_GRUMOD,"VVR_DESCRI")',,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a descricao do grupo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZT_DESGRU",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		
	Aadd(aSX3,{'VZT','07','VZT_MODVEI','C',30,0,'Modelo','Modelo','Modelo','Modelo','Modelo','Modelo','@!','FG_Seek("VV2","M->VZT_CODMAR+M->VZT_MODVEI",1,.f.,"VZT_DESMOD","VV2_DESMOD")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VV2',1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Modelo do veiculo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZT_MODVEI",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		
	Aadd(aSX3,{'VZT','08','VZT_DESMOD','C',30,0,'Desc Modelo','Desc Modelo','Model Descr.','Descricao do modelo','Descripcion del modelo','Model description','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(!Inclui,Posicione("VV2",1,xFilial("VV2")+VZT->VZT_CODMAR+VZT->VZT_MODVEI,"VV2_DESMOD"),"")',,1,Chr(132)+Chr(128),,,,'S','V','V',,,,,,,,'Posicione("VV2",1,xFilial("VV2")+VZT->VZT_CODMAR+VZT->VZT_MODVEI,"VV2_DESMOD")',,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Descricao do Modelo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZT_DESMOD",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		
	Aadd(aSX3,{'VZT','09','VZT_ESTVEI','C',1,0,'Estado Veic','Estado Veic','Estado Veic','Estado do Veiculo','Estado do Veiculo','Estado do Veiculo','@!','PERTENCE("012")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"2"',,1,Chr(132)+Chr(128),,,,'S',,,,,'0=Novos;1=Usados;2=Ambos','0=Novos;1=Usados;2=Ambos','0=Novos;1=Usados;2=Ambos',,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o estado do Veiculo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZT_ESTVEI",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		
	Aadd(aSX3,{'VZT','10','VZT_OPCION','C',20,0,'Opcionais','Opcionales','Optionals','Opcionais do modelo','Opcionales del modelo','Model optionals','@R !!!/!!!/!!!/!!!/!!!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe os opcionais do Veiculo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZT_OPCION",aHelpPor,aHelpEng,aHelpSpa,.T.) 
   
	Aadd(aSX3,{'VZT','11','VZT_FABMOD','C',9,0,'Ano Fab/Mod.','Ano Fab/Mod.','Man.Yr./Mod.','Ano Fabricacao / Modelo','Ano Fabricacion / Modelo','Manufact. Year / Model','@R 9999/9999','NaoVazio()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Ano Fabricacao/Modelo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZT_FABMOD",aHelpPor,aHelpEng,aHelpSpa,.T.) 

	Aadd(aSX3,{'VZT','12','VZT_VALBON','N',12,2,'Val. Bonus','Val. Bonus','Val. Bonus','Valor do Bonus','Valor do Bonus','Valor do Bonus','@E 999,999,999.99','Positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o valor do Bonus."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZT_VALBON",aHelpPor,aHelpEng,aHelpSpa,.T.) 		
	
	//Acordo de F&I - Rafael
	
	Aadd(aSX3,{'VZU','02','VZU_CODACO','C',10,0,'Cod. Acordo','Cod. Acordo','Cod. Acordo','Codigo do Acordo','Codigo do Acordo','Codigo do Acordo','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(Inclui,GetSXENum("VZU","VZU_CODACO"),VZU->VZU_CODACO)',,1,Chr(132)+Chr(128),,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo do Acordo de F&I."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZU_CODACO",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		
	Aadd(aSX3,{'VZU','03','VZU_DATACO','D',8,0,'Dat Acordo','Dat Acordo','Dat Acordo','Data Acordo','Data Acordo','Data Acordo','@D',,Chr(147)+Chr(128)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32),,,1,Chr(147)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Data do Acordo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZU_DATACO",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		
	Aadd(aSX3,{'VZU','04','VZU_CODBCO','C',3,0,'Cod Bco','Cod Bco','Bank code','Codigo do banco','Codigo del banco','Bank code','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'A62',1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,'007',,'N',,,'N','N','N',})				
		aHelpPor :=	{"Informe o Codigo do Banco."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZU_CODBCO",aHelpPor,aHelpEng,aHelpSpa,.T.) 
   
	Aadd(aSX3,{'VZU','05','VZU_DATVGI','D',8,0,'Data VG Inic','Data VG Inic','Data VG Inic','Data Vigencia Inicial','Data Vigencia Inicial','Data Vigencia Inicial','@D',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Data Inicial da Vigencia."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZU_DATVGI",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		
	Aadd(aSX3,{'VZU','06','VZU_DATVGF','D',8,0,'Data VG Fin.','Data VG Fin.','Data VG Fin.','Data Vigencia Final','Data Vigencia Final','Data Vigencia Final','@D','M->VZU_DATVGF >= M->VZU_DATVGI',Chr(147)+Chr(128)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32),,,1,Chr(147)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Data Final da Vigencia."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZU_DATVGF",aHelpPor,aHelpEng,aHelpSpa,.T.) 		
			
	Aadd(aSX3,{'VZU','07','VZU_VALACO','N',12,2,'Val. Acordo','Val. Acordo','Val. Acordo','Valor do Acordo','Valor do Acordo','Valor do Acordo','@E 999,999,999.99','Positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o valor do Acordo.          "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZU_VALACO",aHelpPor,aHelpEng,aHelpSpa,.T.) 		
		
	Aadd(aSX3,{'VZU','08','VZU_OBSMEM','C',6,0,'Oco-MEMO','Oco-MEMO','Oco-MEMO','','','','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(128)+Chr(128),,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Observacao.               "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZU_OBSMEM",aHelpPor,aHelpEng,aHelpSpa,.T.) 		
	
	Aadd(aSX3,{'VZU','09','VZU_OBSERV','M',70,0,'Observacao','Observacion','Note','Observacao','Observacion','Note','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'IF(!INCLUI,E_MSMM(VZU->VZU_OBSMEM,70),"")',,1,Chr(146)+Chr(65),,,,'N','A','V',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Observacao.               "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZU_OBSERV",aHelpPor,aHelpEng,aHelpSpa,.T.) 		
		 
	Aadd(aSX3,{'VZV','02','VZV_CODIGO','C',6,0,'Cod tabela','Cod tabla','Table code','Codigo da tabela','Codigo de la tabla','Table code','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo da Tabela.         "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZV_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)
		
	If SX3->(DbSeek("VAR_GRUMOD"))
		Aadd(aSX3,{'VAR',,'VAR_GRUMOD',,,,,,,,,,,'(Vazio() .or. VA240VAL()) .AND. If(empty(M->VAR_GRUMOD),M->VAR_DESCRI:="",.t.)',,,'VX4'})  
			aHelpPor :=	{"Informe o grupo de modelo de veiculo."}
			aHelpSpa :=	aHelpPor
			aHelpEng :=	aHelpPor
			PutHelp("PVAR_GRUMOD",aHelpPor,aHelpEng,aHelpSpa,.T.) 
	EndIf
	
Aadd(aSX3,{'VZX','02','VZX_ITECAM','C',6,0,'Item Campan.','Item Campana','Camp. Item','Item campanha','Item campana','Campaign item','@!','ExistChav("VZX")',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,'S',,'S',,,,,,,,,'INCLUI',,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe do Item de Campanha.        "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZX_ITECAM",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		
Aadd(aSX3,{'VZX','03','VZX_DESCAM','C',30,0,'Des.Campanha','Des.Campanha','Des.Campanha','Descricao campanha','Descricao campanha','Descricao campanha','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'If(!Inclui,Posicione("VZX",1,xFilial("VZX")+VZX->VZX_ITECAM,"VZX_DESCRI"),"")',,1,Chr(147)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a descricao da campanha.    "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZX_DESCAM",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		
Aadd(aSX3,{'VZX','04','VZX_VALOR','N',12,2,'Valor Item','Valor Item','Item value','Valor do Item','Valor del Item','Item value','@E 999,999,999.99','Positivo()',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Valor da Campanha.        "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZX_VALOR",aHelpPor,aHelpEng,aHelpSpa,.T.)
		 
Aadd(aSX3,{'VZX','05','VZX_TIPACA','C',10,0,'Tipo Acoes ','Tipo Acoes ','Tipo Acoes ','Tipo de Acoes','Tipo de Acoes','Tipo de Acoes','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'S',,,,,,,,,,,,,,,,'N','N','N',})
		aHelpPor :=	{"Informe em quais Tipos este item","sera relacionado:","0=Troco","1=Cortesia","2=Redutor","3=Venda Agregada"}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVZX_TIPACA",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		
	Aadd(aSX3,{'VNR','03','VNR_USUARI','C',6,0,'Usuario','Usuario','Usuario','Informe o Usuario','Informe o Usuario','Informe o Usuario','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(133)+Chr(128),,,,'S','A','R',,,,,,,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo do Usuario.        "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVNR_USUARI",aHelpPor,aHelpEng,aHelpSpa,.T.) 	
	Aadd(aSX3,{'VNR','04','VNR_DATINI','D',8,0,'Data inicial','Fch inicial','Initial date','Data inicial da vigencia','Fecha inicial de vigencia','Enforceability initial dt','@D',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe a Data Inicial.             "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVNR_DATINI",aHelpPor,aHelpEng,aHelpSpa,.T.) 	
	Aadd(aSX3,{'VNR','05','VNR_DATFIN','D',8,0,'Data Final','Fch Final','Final date','Data final de vigencia','Fecha final de vigencia','Enforceability final date','@D',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe a Data Final.               "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVNR_DATFIN",aHelpPor,aHelpEng,aHelpSpa,.T.)
	Aadd(aSX3,{'VNR','06','VNR_ATIVO','C',1,0,'Ativo','Ativo','Ativo','Ativo','Ativo','Ativo','@!','Pertence("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'" "',,1,Chr(132)+Chr(128),,,,'N','A','R',,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe se Vigencia Ativa.          "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVNR_ATIVO",aHelpPor,aHelpEng,aHelpSpa,.T.)			 	
	Aadd(aSX3,{'VNR','07','VNR_USUINC','C',6,0,'Usu Inc','Usu Inc','Usu Inc','Informe Usuario Inclusao','Informe Usuario Inclusao','Informe Usuario Inclusao','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(133)+Chr(128),,,,'S','A','R',,,,,,,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo do Usuario         ","que Incluiu a vigencia."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVNR_USUINC",aHelpPor,aHelpEng,aHelpSpa,.T.) 
	Aadd(aSX3,{'VNR','08','VNR_DATINC','D',8,0,'Data Inc.','Data Inc.','Data Inc.','Data Inclusao da vigencia','Data Inclusao da vigencia','Data Inclusao da vigencia','@D',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe a Data Inclusao da vigencia."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVNR_DATINC",aHelpPor,aHelpEng,aHelpSpa,.T.) 		
	Aadd(aSX3,{'VNR','09','VNR_NIVRET','C',2,0,'Niv. Retorno','Niv. Retorno','Niv. Retorno','Informe o Nivel de Retorno','Informe o Nivel de Retorno','Informe o Nivel de Retorno','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(133)+Chr(128),,,,'S','A','R',,,,,,,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe o Nivel de Retorno.         "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVNR_NIVRET",aHelpPor,aHelpEng,aHelpSpa,.T.) 	
	Aadd(aSX3,{'VNR','10','VNR_USUDEL','C',6,0,'Usu Del.','Usu Del','Usu Del','Informe o Usuario Excluiu','Informe o Usuario Excluiu','Informe o Usuario Excluiu','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(133)+Chr(128),,,,'S','A','R',,,,,,,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo do Usuario         ","que Excluiu a vigencia."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVNR_USUDEL",aHelpPor,aHelpEng,aHelpSpa,.T.) 
	Aadd(aSX3,{'VNR','11','VNR_DATDEL','D',8,0,'Data Del.','Data Del.','Data Del.','Data Exclusao da vigencia','Data Exclusao da vigencia','Data Exclusao da vigencia','@D',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe a Data Exclusao da vigencia."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVNR_DATDEL",aHelpPor,aHelpEng,aHelpSpa,.T.)
		 
	Aadd(aSX3,{'VRE','02','VRE_CHAINT','C',6,0,'Chassi Inter','Chassi Inter','Chassi Inter','Chassi Interno','Chassi Interno','Chassi Interno','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(133)+Chr(128),,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe o Chassi Interno.           "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRE_CHAINT",aHelpPor,aHelpEng,aHelpSpa,.T.)						

	Aadd(aSX3,{'VRE','03','VRE_STATUS','C',1,0,'Status','Status','Status','Status','Status','Status','@!','Pertence("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'" "',,1,Chr(132)+Chr(128),,,,'N','A','R',,,'0=Desreservado;1=Reservado','0=Desreservado;1=Reservado','0=Desreservado;1=Reservado',,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe o Status.                   "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRE_STATUS",aHelpPor,aHelpEng,aHelpSpa,.T.)	
		
	Aadd(aSX3,{'VRE','04','VRE_TIPO','C',1,0,'Tipo','Tipo','Tipo','Tipo','Tipo','Tipo','@!','Pertence("12")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'" "',,1,Chr(132)+Chr(128),,,,'N','A','R',,,'1=Reserva Temporaria;2=Reserva Normal','1=Reserva Temporaria;2=Reserva Normal','1=Reserva Temporaria;2=Reserva Normal',,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe o Tipo da Reserva.          "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRE_TIPO",aHelpPor,aHelpEng,aHelpSpa,.T.)			 	
   
	Aadd(aSX3,{'VRE','06','VRE_NUMATE','C',10,0,'Atendimento','Atencion','Service','Atendimento','Atencion','Service','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(176),,,1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'N',,,'N','N','N',})
	   	aHelpPor :=	{"Informe o Numero do atendimento.    "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRE_NUMATE",aHelpPor,aHelpEng,aHelpSpa,.T.)
          
	Aadd(aSX3,{'VRE','07','VRE_USURES','C',6,0,'Usuar.Reserv','Usuar.Reserv','Usuar.Reserv','Usuario Reserva','Usuario Reserva','Usuario Reserva','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(133)+Chr(128),,,,'S','A','R',,,,,,,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo do Usuario que     ","realizou a Reserva.                 "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRE_USURES",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		
	Aadd(aSX3,{'VRE','08','VRE_DATRES','D',8,0,'Data Reserva','Data Reserva','Data Reserva','Data Reserva','Data Reserva','Data Reserva','@D',,Chr(147)+Chr(128)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32),,,1,Chr(147)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Data da Reserva."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRE_DATRES",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		
	Aadd(aSX3,{'VRE','09','VRE_HORRES','N',4,0,'Hora Reserva','Hora reserva','Hora reserva','Hora Reserva','Hora Reserva','Hora Reserva','@R 99:99',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Hora da Reserva.          "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRE_HORRES",aHelpPor,aHelpEng,aHelpSpa,.T.)
		 
	Aadd(aSX3,{'VRE','10','VRE_USUDES','C',6,0,'Usuar.Desres','Usuar.Desres','Usuar.Desres','Usuario Desreserva','Usuario Desreserva','Usuario Desreserva','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(133)+Chr(128),,,,'S','A','R',,,,,,,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo do Usuario que     ","realizou a Desreserva.              "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRE_USUDES",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		
	Aadd(aSX3,{'VRE','11','VRE_DATDES','D',8,0,'Data Desres.','Data Desres.','Data Desres.','Data Desreserva','Data Desreserva','Data Desreserva','@D',,Chr(147)+Chr(128)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32),,,1,Chr(147)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Data da Desreserva."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRE_DATDES",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		
	Aadd(aSX3,{'VRE','12','VRE_HORDES','N',4,0,'Hora Desres.','Hora Desres.','Hora Desres.','Hora Desreserva','Hora Desreserva','Hora Desreserva','@R 99:99',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Hora da Desreserva.       "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRE_HORDES",aHelpPor,aHelpEng,aHelpSpa,.T.)
		
	Aadd(aSX3,{'VRE','13','VRE_TIPDES','C',1,0,'Tipo Desres.','Tipo Desres.','Tipo Desres.','Tipo Desreserva','Tipo Desreserva','Tipo Desreserva','@!','Pertence("0123")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'" "',,1,Chr(132)+Chr(128),,,,'N','A','R',,,'0=Automatica;1=Pelo Usuario;2=Cancelado Atendimento;3=Finalizado Atendimento','0=Automatica;1=Pelo Usuario;2=Cancelado Atendimento;3=Finalizado Atendimento','0=Automatica;1=Pelo Usuario;2=Cancelado Atendimento;3=Finalizado Atendimento',,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe o Tipo da Desreserva.       "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRE_TIPDES",aHelpPor,aHelpEng,aHelpSpa,.T.)			 	
		
	Aadd(aSX3,{'VRE','14','VRE_QTDREN','N',3,0,'Qtde Renovac','Qtde Renovac','Qtde Renovac','Quantidade Renovacao','Quantidade Renovacao','Quantidade Renovacao','@E 999',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Quandidade de Renovação.  "}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRE_QTDREN",aHelpPor,aHelpEng,aHelpSpa,.T.)
	      
	
	//CUSTO COM VEICULOS//


Aadd(aSX3,{'VAI','ZZ','VAI_MANCUS','C',1,0,'Man. Custo  ','Man. Custo  ','Man. Custo  ','Manipula custo com Venda ','Manipula custo com Venda ','Manipula custo com Venda ','@!','Pertence("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,,'N','A','R',,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,'4','N',,,'N','N','N',})
		aHelpPor :=	{"Informe se o usuario manipula ","custo com venda de veiculo."}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVAI_MANCUS",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VVA','99','VVA_CUSVDA','N',12,2,'Custo Venda','Custo Venda','Custo Venda','Custo da Venda','Custo da Venda','Custo da Venda','@E 999,999,999.99','',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(154)+Chr(65),,,,'N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Valor do Custo da Venda.     "}
		aHelpSpa := aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVVA_CUSVDA",aHelpPor,aHelpEng,aHelpSpa,.T.)           

//Custo Veiculo//
Aadd(aSX3,{'VRA','02','VRA_CODCUS','C',10,0,'Cod. Custo','Cod. Custo','Cod. Custo','Codigo do Custo','Codigo do Custo','Codigo do Custo','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(Inclui,GetSXENum("VRA","VRA_CODCUS"),VRA->VRA_CODCUS)',,1,Chr(132)+Chr(128),,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Codigo do Custo."}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRA_CODCUS",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRA','03','VRA_DESCRI','C',100,0,'Des. Custo','Des. Custo','Des. Custo','Descricao do Custo','Descricao do Custo','Descricao do Custo','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Descricao do Custo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRA_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//Aadd(aSX3,{'VRA','04','VRA_ESTVEI','C',1,0,'Estado Veic','Estado Veic','Estado Veic','Estado do Veiculo','Estado do Veiculo','Estado do Veiculo','@!','PERTENCE("012")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"2"',,1,Chr(132)+Chr(128),,,,'S',,,,,'0=Novos;1=Usados;2=Ambos','0=Novos;1=Usados;2=Ambos','0=Novos;1=Usados;2=Ambos',,,,,,'S',,,'N','N','N',})
	//	aHelpPor :=	{"Informe aqui a Filial."}
	//	aHelpSpa :=	{"Informe aqui a Filial."}
	//	aHelpEng :=	{"Informe aqui a Filial "}
	//	PutHelp("PVRA_ESTVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)
//Aadd(aSX3,{'VRA','18','VRA_FABMOD','C',9,0,'Ano Fab/Mod.','Ano Fab/Mod.','Man.Yr./Mod.','Ano Fabricacao / Modelo','Ano Fabricacion / Modelo','Manufact. Year / Model','@R 9999/9999','NaoVazio()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
	//	aHelpPor :=	{"Informe aqui a Filial."}
	//	aHelpSpa :=	{"Informe aqui a Filial."}
	//	aHelpEng :=	{"Informe aqui a Filial "}
	//	PutHelp("PVRA_FABMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)
//Aadd(aSX3,{'VRA','17','VRA_OPCION','C',20,0,'Opcionais','Opcionales','Optionals','Opcionais do modelo','Opcionales del modelo','Model optionals','@R !!!/!!!/!!!/!!!/!!!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
	//	aHelpPor :=	{"Informe aqui a Filial."}
	//	aHelpSpa :=	{"Informe aqui a Filial."}
	//	aHelpEng :=	{"Informe aqui a Filial "}
	//	PutHelp("PVRA_OPCION",aHelpPor,aHelpEng,aHelpSpa,.T.)
//Aadd(aSX3,{'VRA','11','VRA_CODMAR','C',3,0,'Marca','Marca','Brand','Marca','Marca','Brand','','FG_Seek("VE1","M->VRA_CODMAR",1,.f.)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VE1',1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
	//	aHelpPor :=	{"Informe aqui a Filial."}
	//	aHelpSpa :=	{"Informe aqui a Filial."}
	//	aHelpEng :=	{"Informe aqui a Filial "}
	//	PutHelp("PVRA_CODMAR",aHelpPor,aHelpEng,aHelpSpa,.T.)
//Aadd(aSX3,{'VRA','12','VRA_GRUMOD','C',6,0,'Grupo Modelo','Grupo Modelo','Model Group','Grupo de Modelo','Grupo de Modelo','Grupo de Modelo','@S6','FG_Seek("VVR","M->VRA_CODMAR+M->VRA_GRUMOD",2,.f.,"VRA_DESGRU","VVR_DESCRI")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VVR',1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
	//	aHelpPor :=	{"Informe aqui a Filial."}
	//	aHelpSpa :=	{"Informe aqui a Filial."}
	//	aHelpEng :=	{"Informe aqui a Filial "}
	//	PutHelp("PVRA_GRUMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)
//Aadd(aSX3,{'VRA','13','VRA_DESGRU','C',20,0,'Desc Grupo','Desc Grupo','Grupo Descr.','Descricao do Grupo','Descripcion del Grupo','Group description','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(!Inclui,Posicione("VVR",2,xFilial("VVR")+VRA->VRA_CODMAR+VRA->VRA_GRUMOD,"VVR_DESCRI"),"")',,1,Chr(132)+Chr(128),,,,'S','V','V',,,,,,,,'Posicione("VVR",2,xFilial("VVR")+VRA->VRA_CODMAR+VRA->VRA_GRUMOD,"VVR_DESCRI")',,,'S',,,'N','N','N',})
	//	aHelpPor :=	{"Informe aqui a Filial."}
	//	aHelpSpa :=	{"Informe aqui a Filial."}
	//	aHelpEng :=	{"Informe aqui a Filial "}
	//	PutHelp("PVRA_DESGRU",aHelpPor,aHelpEng,aHelpSpa,.T.)
//Aadd(aSX3,{'VRA','14','VRA_MODVEI','C',30,0,'Modelo','Modelo','Modelo','Modelo','Modelo','Modelo','','FG_Seek("VV2","M->VRA_CODMAR+M->VRA_MODVEI",1,.f.,"VRA_DESMOD","VV2_DESMOD")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VV2',1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
	//	aHelpPor :=	{"Informe aqui a Filial."}
	//	aHelpSpa :=	{"Informe aqui a Filial."}
	//	aHelpEng :=	{"Informe aqui a Filial "}
	//	PutHelp("PVRA_MODVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)
//Aadd(aSX3,{'VRA','15','VRA_DESMOD','C',30,0,'Desc Modelo','Desc Modelo','Model Descr.','Descricao do modelo','Descripcion del modelo','Model description','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(!Inclui,Posicione("VV2",1,xFilial("VV2")+VRA->VRA_CODMAR+VRA->VRA_MODVEI,"VV2_DESMOD"),"")',,1,Chr(132)+Chr(128),,,,'S','V','V',,,,,,,,'Posicione("VV2",1,xFilial("VV2")+VRA->VRA_CODMAR+VRA->VRA_MODVEI,"VV2_DESMOD")',,,'S',,,'N','N','N',})
	//	aHelpPor :=	{"Informe aqui a Filial."}
	//	aHelpSpa :=	{"Informe aqui a Filial."}
	//	aHelpEng :=	{"Informe aqui a Filial "}
	//	PutHelp("PVRA_DESMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRA','04','VRA_VALCUS','N',12,2,'Val. Custo','Val. Custo','Val. Custo','Valor do Custo','Valor do Custo','Valor do Custo','@E 999,999,999.99','Positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Valor do Custo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRA_VALCUS",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRA','05','VRA_PERCUS','N',6,2,'% Custo','% Custo','% Custo','% do Custo','% do Custo','% do Custo','@E 999.99','Positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Percentual do Custo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRA_PERCUS",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRA','07','VRA_DATINI','D',8,0,'Data Inicial','Fch Inicial','Initial date','Data Inicial','Fecha Inicial','Initial date','@D',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'S','A','R','€',,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Data Inicial."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRA_DATINI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRA','08','VRA_DATFIN','D',8,0,'Data Final','Fch Final','Final date','Data Final','Fecha Final','Final date','@D','M->VRA_DATFIN >= M->VRA_DATINI',Chr(147)+Chr(128)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32),,,1,Chr(147)+Chr(128),,,,'S','A','R','€',,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Data Final."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRA_DATFIN",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRA','10','VRA_ATIVO','C',1,0,'Ativo','Ativo','Ativo','Ativo','Ativo','Ativo','@!','Pertence("01")',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'N','A','R',,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,,,,,,'N','N',})
		aHelpPor :=	{"Informe se o custo esta ativo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRA_ATIVO",aHelpPor,aHelpEng,aHelpSpa,.T.)

	//Excecao Custo//
	Aadd(aSX3,{'VRB','02','VRB_CODCUS','C',10,0,'Cod. Custo','Cod. Custo','Cod. Custo','Codigo do Custo','Codigo do Custo','Codigo do Custo','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo do custo"}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRB_CODCUS",aHelpPor,aHelpEng,aHelpSpa,.T.)
	Aadd(aSX3,{'VRB','03','VRB_CHASSI','C',25,0,'Chassi','Chasis','Chassis','Chassi','Chasis','Chassis','@!','FG_POSVEI("M->VRB_CHASSI",)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VV1',1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo do Chassi"}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRB_CHASSI",aHelpPor,aHelpEng,aHelpSpa,.T.)


//Utiliz. Custo//
Aadd(aSX3,{'VRC','02','VRC_CODCUS','C',10,0,'Cod. Custo','Cod. Custo','Cod. Custo','Codigo do Custo','Codigo do Custo','Codigo do Custo','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo do Custo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRC_CODCUS",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRC','03','VRC_NUMATE','C',10,0,'Atendimento','Atencion','Service','Atendimento','Atencion','Service','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(176),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe o Numero Atendimento."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRC_NUMATE",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRC','04','VRC_VALCUS','N',12,2,'Val. Custo','Val. Custo','Val. Custo','Valor do Custo','Valor do Custo','Valor do Custo','@E 999,999,999.99','Positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Valor do Custo"}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRC_VALCUS",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRC','05','VRC_PERCUS','N',6,2,'% Custo','% Custo','% Custo','% do Custo','% do Custo','% do Custo','@E 999.99','Positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Percentual do Custo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRC_PERCUS",aHelpPor,aHelpEng,aHelpSpa,.T.)

//Itens Custo//
Aadd(aSX3,{'VRD','02','VRD_CODCUS','C',10,0,'Cod. Custo','Cod. Custo','Cod. Custo','Codigo do Custo','Codigo do Custo','Codigo do Custo','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo do custo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRD_CODCUS",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRD','03','VRD_SEQUEN','C',10,0,'Sequencia','Sequencia','Sequencia','Sequencia','Sequencia','Sequencia','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo da Sequencia."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRD_SEQUEN",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRD','04','VRD_CODMAR','C',3,0,'Marca','Marca','Brand','Marca','Marca','Brand','@!S3','FG_Seek("VE1","M->VRD_CODMAR",1,.f.)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VE1',1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo da Marca."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRD_CODMAR",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRD','05','VRD_GRUMOD','C',6,0,'Grupo Modelo','Grupo Modelo','Model Group','Grupo de Modelo','Grupo de Modelo','Grupo de Modelo','@S6','FG_Seek("VVR","M->VRD_CODMAR+M->VRD_GRUMOD",2,.f.,"VRD_DESGRU","VVR_DESCRI")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VVR',1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Grupo do Modelo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRD_GRUMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)                                                              
Aadd(aSX3,{'VRD','06','VRD_DESGRU','C',20,0,'Desc Grupo','Desc Grupo','Grupo Descr.','Descricao do Grupo','Descripcion del Grupo','Group description','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(!Inclui,Posicione("VVR",2,xFilial("VVR")+VRD->VRD_CODMAR+VRD->VRD_GRUMOD,"VVR_DESCRI"),"")',,1,Chr(132)+Chr(128),,,,'S','V','V',,,,,,,,'Posicione("VVR",2,xFilial("VVR")+VRD->VRD_CODMAR+VRD->VRD_GRUMOD,"VVR_DESCRI")',,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Descricao do Grupo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRD_DESGRU",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRD','07','VRD_MODVEI','C',30,0,'Modelo','Modelo','Modelo','Modelo','Modelo','Modelo','@!','FG_Seek("VV2","M->VRD_CODMAR+M->VRD_MODVEI",1,.f.,"VRD_DESMOD","VV2_DESMOD")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VV2',1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Modelo do Veiculo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRD_MODVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRD','08','VRD_DESMOD','C',30,0,'Desc Modelo','Desc Modelo','Model Descr.','Descricao do modelo','Descripcion del modelo','Model description','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(!Inclui,Posicione("VV2",1,xFilial("VV2")+VRD->VRD_CODMAR+VRD->VRD_MODVEI,"VV2_DESMOD"),"")',,1,Chr(132)+Chr(128),,,,'S','V','V',,,,,,,,'Posicione("VV2",1,xFilial("VV2")+VRD->VRD_CODMAR+VRD->VRD_MODVEI,"VV2_DESMOD")',,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Descricao do modelo"}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRD_DESMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRD','09','VRD_ESTVEI','C',1,0,'Estado Veic','Estado Veic','Estado Veic','Estado do Veiculo','Estado do Veiculo','Estado do Veiculo','@!','PERTENCE("012")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"2"',,1,Chr(132)+Chr(128),,,,'S',,,,,'0=Novos;1=Usados;2=Ambos','0=Novos;1=Usados;2=Ambos','0=Novos;1=Usados;2=Ambos',,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Estado do Veiculo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRD_ESTVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRD','10','VRD_OPCION','C',20,0,'Opcionais','Opcionales','Optionals','Opcionais do modelo','Opcionales del modelo','Model optionals','@R !!!/!!!/!!!/!!!/!!!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe os Opcionais do modelo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRD_OPCION",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRD','11','VRD_FABMOD','C',9,0,'Ano Fab/Mod.','Ano Fab/Mod.','Man.Yr./Mod.','Ano Fabricacao / Modelo','Ano Fabricacion / Modelo','Manufact. Year / Model','@R 9999/9999','NaoVazio()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Ano Fabricacao"," / Modelo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRD_FABMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)

////////////////////////////////////////////////////////
// MANUTENCAO DE PROPOSTA ( ATENDIMENTO DE VEICULOS ) // 
////////////////////////////////////////////////////////

Aadd(aSX3,{'VMA','03','VMA_NUMATE','C',10,0,'Atendimento','Atencion','Service','Atendimento','Atencion','Service','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(176),,,1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'N',,,'N','N','N',})
	   	aHelpPor :=	{"Informe o Numero do atendimento."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVMA_NUMATE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMA','04','VMA_STATUS','C',1,0,'Status','Estatus','Status','Status do Atendimento','Estatus Atencion','Status Service','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'N',,,,,,,,,,,'N',,,'N','N','N',})
	   	aHelpPor :=	{"Informe o Status do Atendimento."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVMA_STATUS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMA','05','VMA_DATMAN','D',8,0,'Dt Manutenc','Dt Manutenc','Dt Manutenc','Data Manutencao','Data Manutencao','Data Manutencao','@D',,Chr(147)+Chr(128)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32)+Chr(32),,,1,Chr(147)+Chr(128),,,,'S','A','R',,,,,,,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe a Data da Manutencao."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVMA_DATMAN",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		
Aadd(aSX3,{'VMA','06','VMA_HORMAN','N',4,0,'Hr Manutenc','Hr Manutenc','Hr Manutenc','Hora Manutencao','Hora Manutencao','Hora Manutencao','@R 99:99',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe a Hora da Manutencao."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVMA_HORMAN",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMA','07','VMA_USUMAN','C',6,0,'Usuario','Usuario','Usuario','Usuario Manutencao','Usuario Manutencao','Usuario Manutencao','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'__cUserID',,1,Chr(132)+Chr(128),,,,'N','V',,,,,,,,,,,,'N',,,'N','N','N',})
	   	aHelpPor :=	{"Informe o Codigo do Usuario."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVMA_USUMAN",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VMA','08','VMA_MOTIVO','C',6,0,'Motivo','Motivo','Reason','Codigo do Motivo','Codigo del Motivo','Reason code','@E 999999',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VS0',1,Chr(132)+Chr(128),,,,'N',,,,,,,,,,,,,'N',,,'N','N','N',})
	   	aHelpPor :=	{"Informe o Codigo do Motivo."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVMA_MOTIVO",aHelpPor,aHelpEng,aHelpSpa,.T.)

////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
////////////////////////////////////////////////////////
Aadd(aSX3,{'VAI','ZZ','VAI_MANDES','C',1,0,'Man. Despesa','Man. Despesa','Man. Despesa','Manipula Desp. Veiculo','Manipula Desp. Veiculo','Manipula Desp. Veiculo','@!','Pertence("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,,'N','A','R',,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,'4','N',,,'N','N','N',})
		aHelpPor :=	{"Informe se o usuario manipula ","despesa com veiculo com    ","proposta aprovada."}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVAI_MANDES",aHelpPor,aHelpEng,aHelpSpa,.T.)  

Aadd(aSX3,{'VVD','ZZ','VVD_CODVRE','C',10,0,'Desp Veiculo','Desp Veiculo','Desp Veiculo','Despesa com Veiculo VRF','Despesa com Veiculo VRF','Despesa com Veiculo VRF','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'N','V',,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Codigo da Despesa","com Veículo."}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVVD_CODVRE",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		
		                                                                                                                 
Aadd(aSX3,{'VV5','05','VV5_PECINT','C',15,0,'Codigo item','Codigo item','Codigo item','Codigo do item','Codigo del Producto','Product Code','@!','FG_Seek("SB1","M->VV5_PECINT",1,.f.)',X3_USADO_EMUSO,,"SB1",1,X3_RESER,,'S',,'S',,,,,,,,,,,,,'S',,,'S','N','N',})
		aHelpPor :=	{"Informe o Codigo do Item."}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVV5_PECINT",aHelpPor,aHelpEng,aHelpSpa,.T.) 

//**//
Aadd(aSX3,{'VRF','02','VRF_CODDES','C',10,0,'Cod. Despesa','Cod. Despesa','Cod. Despesa','Codigo do Despesa','Codigo do Despesa','Codigo do Despesa','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(Inclui,GetSXENum("VRF","VRF_CODDES"),VRF->VRF_CODDES)',,1,Chr(132)+Chr(128),,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Codigo da Despesa","com Veículo."}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRF_CODDES",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRF','08','VRF_CODIGO','C',20,0,'Cod Despesa','Cod Despesa','Cod Despesa','Codigo da Despesa','Codigo de Gasto','Expense Code','@!S20',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(144),,'VV5A',1,Chr(147)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Codigo da Despesa."}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRF_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRF','09','VRF_DESCRI','C',40,0,'Desc Despesa','Desc Despesa','Desc Despesa','Descricao do Despesa','Descricao do Despesa','Descricao do Despesa','@!S40',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(65),,,,'S','V','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Descricao da Despesa."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRF_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.) 
Aadd(aSX3,{'VRF','04','VRF_VALDES','N',12,2,'Val. Despesa','Val. Despesa','Val. Despesa','Valor do Despesa','Valor do Despesa','Valor do Despesa','@E 999,999,999.99','Positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Valor da Despesa."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRF_VALDES",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRF','10','VRF_ATIVO','C',1,0,'Ativo','Ativo','Ativo','Ativo','Ativo','Ativo','@!','Pertence("01")',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'N','A','R',,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,,,,,,'N','N',})
		aHelpPor :=	{"Informe se a Despesa esta ativa."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRF_ATIVO",aHelpPor,aHelpEng,aHelpSpa,.T.) 

Aadd(aSX3,{'VRF','11','VRF_DATEMI','D',8,0,'Data Emissao','Fc.Emision','Issue Date','Data da Emissao','Fecha de Emision','Date of Issue','@D',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'DDataBase',,1,Chr(147)+Chr(128),,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a data Emissao.   "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRF_DATEMI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRF','12','VRF_CODFOR','C',6,0,'Fornecedor','Proveedor','Supplier','Codigo do Fornecedor','Codigo de Proveedor','Code of Supplier','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(144),,'VV6A',1,Chr(147)+Chr(128),,,,'S','A','R',,,,,,,,,'001',,'S',,,'S','N','N',})
		aHelpPor :=	{"Informe Codigo do Fornecedor       "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRF_CODFOR",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRF','13','VRF_LOJA','C',2,0,'Loja','Tienda','Unit','Loja do Fornecedor','Neg. de Proveedor','Supplier Unit','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'S',,,,,,,,,,,'002',,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe Codigo da loja do Fornecedor"}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRF_LOJA",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRF','14','VRF_NOMFOR','C',20,0,'Nome do Forn','Nomb de Prov','Suppl. Name','Nome do Fornecedor','Nombre de Proveedor','Supplier Name','@!S20',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(65),,,,'S','V','V',,,,,,,,'POSICIONE("SA2",1,xFilial("SA2")+VRF->VRF_CODFOR,"A2_NREDUZ")',,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o nome no Fornecedor."}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRF_NOMFOR",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRF','15','VRF_FORPAG','C',3,0,'Forma Pagto','Forma Pago','Mode of Paym','Forma de Pagamento','Forma de Pago','Method of PAyment','!!!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,'SE4',1,Chr(147)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a forma de pagamento.       "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRF_FORPAG",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRF','16','VRF_DESFPG','C',15,0,'Descricao','Descripcion','Description','Desc da Forma de Pagto','Desc de Forma de Pago','Descr.Method of Payment','@!S15',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'if(!Inclui,POSICIONE("SE4",1,xFilial("SE4")+VRF->VRF_FORPAG,"E4_DESCRI"),"")',,1,Chr(146)+Chr(65),,,,'S','V','V',,,,,,,,'POSICIONE("SE4",1,xFilial("SE4")+VRF->VRF_FORPAG,"E4_DESCRI")',,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a descricao da forma pagto. "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRF_DESFPG",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRF','17','VRF_NATURE','C',10,0,'Natureza','Modalidad','Class','Natureza','Tipo de Entrada y Salida','Class','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,'SED',1,Chr(65)+Chr(65),,,,'N','A','R',,'existcpo("SED")',,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo da natureza.       "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRF_NATURE",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRF','18','VRF_TESDES','C',3,0,'T.E.S.','T.E.S.','TIO','Tipo de Entrada e Saida','Tipo de Entrada y Salida','Inbound and Outbound Type','@!S3',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,'SF4',1,Chr(147)+Chr(128),,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo do TES.            "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRF_TESDES",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRF','19','VRF_NUMNFI','C',9,0,'Nro NFiscal','N. Factura','Invoice Nr.','Numero da Nota Fiscal','Numero de Factura','Invoice Number','@9',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(65),,,,'S',,,,,,,,,'M->VRF_FORPRO=="0"',,'018',,'S',,,'S','N','N',})
		aHelpPor :=	{"Informe o numero da nota fiscal.     "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRF_NUMNFI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRF','20','VRF_SERNFI','C',3,0,'Serie NF','Serie Fact.','Inv. Series','Serie da Nota Fiscal','Serie de Factura','Invoice Serial Number','@!S3',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(65),,,,'S',,,,,,,,,'M->VRF_FORPRO=="0"',,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a serie da nota fiscal.     "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRF_SERNFI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRF','21','VRF_CODBCO','C',3,0,'Banco','Banco','Bank','Codigo do Banco','Codigo de Banco','Bank Code','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,'A61',1,Chr(146)+Chr(65),,,,'S',,,,,,,,,,,'007',,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo do banco.          "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRF_CODBCO",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRF','22','VRF_FORPRO','C',1,0,'Form. Proprio','Form. Proprio','Form. Proprio','Form. Proprio','Form. Proprio','Form. Proprio','@!','Pertence("01")',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'N','A','R',,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,,,,,,'N','N',})
		aHelpPor :=	{"Informe se nf formulario proprio"}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRF_FORPRO",aHelpPor,aHelpEng,aHelpSpa,.T.) 

//Utiliz. Despesa//
Aadd(aSX3,{'VRH','02','VRH_CODDES','C',10,0,'Cod. Despesa','Cod. Despesa','Cod. Despesa','Codigo do Despesa','Codigo do Despesa','Codigo do Despesa','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo da despesa.        "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRH_CODDES",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRH','03','VRH_NUMATE','C',10,0,'Atendimento','Atencion','Service','Atendimento','Atencion','Service','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(176),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo do Atendimento.    "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRH_NUMATE",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRH','04','VRH_VALDES','N',12,2,'Val. Despesa','Val. Despesa','Val. Despesa','Valor do Despesa','Valor do Despesa','Valor do Despesa','@E 999,999,999.99','Positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o valor da despesa.         "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRH_VALDES",aHelpPor,aHelpEng,aHelpSpa,.T.)

//Itens Despesa//
Aadd(aSX3,{'VRG','02','VRG_CODDES','C',10,0,'Cod. Despesa','Cod. Despesa','Cod. Despesa','Codigo do Despesa','Codigo do Despesa','Codigo do Despesa','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo da despesa.        "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRG_CODDES",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRG','03','VRG_SEQUEN','C',10,0,'Sequencia','Sequencia','Sequencia','Sequencia','Sequencia','Sequencia','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo da sequencia.      "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRG_SEQUEN",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRG','04','VRG_CODMAR','C',3,0,'Marca','Marca','Brand','Marca','Marca','Brand','','FG_Seek("VE1","M->VRG_CODMAR",1,.f.)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VE1',1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo da marca.          "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRG_CODMAR",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRG','05','VRG_GRUMOD','C',6,0,'Grupo Modelo','Grupo Modelo','Model Group','Grupo de Modelo','Grupo de Modelo','Grupo de Modelo','@S6','FG_Seek("VVR","M->VRG_CODMAR+M->VRG_GRUMOD",2,.f.,"VRG_DESGRU","VVR_DESCRI")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VVR',1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o grupo do modelo.          "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRG_GRUMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRG','06','VRG_DESGRU','C',20,0,'Desc Grupo','Desc Grupo','Grupo Descr.','Descricao do Grupo','Descripcion del Grupo','Group description','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(!Inclui,Posicione("VVR",2,xFilial("VVR")+VRG->VRG_CODMAR+VRG->VRG_GRUMOD,"VVR_DESCRI"),"")',,1,Chr(132)+Chr(128),,,,'S','V','V',,,,,,,,'Posicione("VVR",2,xFilial("VVR")+VRG->VRG_CODMAR+VRG->VRG_GRUMOD,"VVR_DESCRI")',,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a descricao do grupo.       "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRG_DESGRU",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRG','07','VRG_MODVEI','C',30,0,'Modelo','Modelo','Modelo','Modelo','Modelo','Modelo','','FG_Seek("VV2","M->VRG_CODMAR+M->VRG_MODVEI",1,.f.,"VRG_DESMOD","VV2_DESMOD")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VV2',1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o codigo do modelo.         "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRG_MODVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRG','08','VRG_DESMOD','C',30,0,'Desc Modelo','Desc Modelo','Model Descr.','Descricao do modelo','Descripcion del modelo','Model description','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(!Inclui,Posicione("VV2",1,xFilial("VV2")+VRG->VRG_CODMAR+VRG->VRG_MODVEI,"VV2_DESMOD"),"")',,1,Chr(132)+Chr(128),,,,'S','V','V',,,,,,,,'Posicione("VV2",1,xFilial("VV2")+VRG->VRG_CODMAR+VRG->VRG_MODVEI,"VV2_DESMOD")',,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a descricao do modelo.      "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRG_DESMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRG','09','VRG_ESTVEI','C',1,0,'Estado Veic','Estado Veic','Estado Veic','Estado do Veiculo','Estado do Veiculo','Estado do Veiculo','@!','PERTENCE("012")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"2"',,1,Chr(132)+Chr(128),,,,'S',,,,,'0=Novos;1=Usados;2=Ambos','0=Novos;1=Usados;2=Ambos','0=Novos;1=Usados;2=Ambos',,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o estado do veiculo.        "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRG_ESTVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRG','10','VRG_OPCION','C',20,0,'Opcionais','Opcionales','Optionals','Opcionais do modelo','Opcionales del modelo','Model optionals','@R !!!/!!!/!!!/!!!/!!!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe os opcionais do veiculo.    "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRG_OPCION",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRG','11','VRG_FABMOD','C',9,0,'Ano Fab/Mod.','Ano Fab/Mod.','Man.Yr./Mod.','Ano Fabricacao / Modelo','Ano Fabricacion / Modelo','Manufact. Year / Model','@R 9999/9999','NaoVazio()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o ano de fabricao/modelo.   "}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRG_FABMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)

/////////// CONDICAO DE PAGAMENTO PARA COMISSAO DE FATURAMENTO DIRETO //////////
Aadd(aSX3,{'VV0','99','VV0_FPGFTD','C',3,0,'Forma Pagto','Forma Pago','Mode of Paym','Forma Pagto Fat.Direto','Forma Pagto Fat.Direto','Forma Pagto Fat.Direto','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,'SE4',1,Chr(154)+Chr(65),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a condicao de pagamento para","Comissao de Faturamento Direto."}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVV0_FPGFTD",aHelpPor,aHelpEng,aHelpSpa,.T.)
////////////////////////////////////////////////////////////////////////////////

Aadd(aSX3,{'VS1','99','VS1_NUMATE','C',10,0,'Atendimento','Atencion','Service','Atendimento','Atencion','Service','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(154)+Chr(65),,,,'N',,,,,,,,,,,,,'N',,,'N','N','N',})
		aHelpPor :=	{"Informe o Nro do Atendimento","de Veiculos."}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVS1_NUMATE",aHelpPor,aHelpEng,aHelpSpa,.T.)

cResSeg := X3_RESER 
cUsaSeg := X3_USADO_EMUSO 
		
Aadd(aSX3,{'VJ1','48','VJ1_NUMTRA','C',10,0,'Atendimento'   ,'Atendimento'   ,'Atendimento'   ,'Atendimento'   ,'Atendimento'   ,'Atendimento'   ,'@!',,cUsaSeg,,,1,cResSeg,,,,'S','A','R',,,,,,,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o Atendimento"}
aHelpSpa :=	{"Informe o Atendimento"}
aHelpEng :=	{"Informe o Atendimento"}
PutHelp("PVJ1_NUMTRA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VJ1','49','VJ1_CHAINT','C',6 ,0,'Chassi Interno','Chassi Interno','Chassi Interno','Chassi Interno','Chassi Interno','Chassi Interno','@!',,cUsaSeg,,,1,cResSeg,,,,'S','A','R',,,,,,,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o Chassi Interno"}
aHelpSpa :=	{"Informe o Chassi Interno"}
aHelpEng :=	{"Informe o Chassi Interno"}
PutHelp("PVJ1_CHAINT",aHelpPor,aHelpEng,aHelpSpa,.T.)
                                                    
Aadd(aSX3,{'VV0','99','VV0_DATAPR','D',8,0,'Dt.Aprovacao','Dt.Aprovacao','Dt.Aprovacao','Data de Aprovacao','Data de Aprovacao','Data de Aprovacao','@D',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,,'N','A','R','  ',,,,,,,,,,,,,,'N','N',})
aHelpPor :=	{"Informe a Data de Aprovacao da","Proposta do Veiculo."}
aHelpSpa :=	{"Informe a Data de Aprovacao da","Proposta do Veiculo."}
aHelpEng :=	{"Informe a Data de Aprovacao da","Proposta do Veiculo."}
PutHelp("PVV0_DATAPR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VAI','45','VAI_MNCOMV','C',1,0,'Min. Comerc.','Min. Comerc.','Min. Comerc.','Minimo Comercial de Veic.','Minimo Comercial de Veic.','Minimo Comercial de Veic.','!','Pertence("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"0"',,1,Chr(254)+Chr(65),,,,'N','A','R','  ',,'0=Nao Considera;1=Considera','0=Nao Considera;1=Considera','0=Nao Considera;1=Considera',,,,,'4',,,,,'N','N',})
aHelpPor :=	{"Indica se para o usuario sera","considerado o parametro de mínimo","comercial de veículo."}
aHelpSpa :=	{"Indica se para o usuario sera","considerado o parametro de mínimo","comercial de veículo."}
aHelpEng :=	{"Indica se para o usuario sera","considerado o parametro de mínimo","comercial de veículo."}
PutHelp("PVAI_MNCOMV",aHelpPor,aHelpEng,aHelpSpa,.T.)	

Aadd(aSX3,{'VV1','ZX','VV1_MNCOMV','N',6,2,'%Min.Com.Res','%Min.Com.Res','%Min.Com.Res','%Minimo Comercial p/Resul','%Minimo Comercial p/Resul','%Minimo Comercial p/Resul','@E 999.99','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,,'N','A','R','  ',,,,,,,,,'2',,,,,'N','N',})
aHelpPor :=	{"Indica o % do Minimo Comercial para","o Resultado da Venda do Veiculo."}
aHelpSpa :=	{"Indica o % do Minimo Comercial para","o Resultado da Venda do Veiculo."}
aHelpEng :=	{"Indica o % do Minimo Comercial para","o Resultado da Venda do Veiculo."}
PutHelp("PVV1_MNCOMV",aHelpPor,aHelpEng,aHelpSpa,.T.)	

Aadd(aSX3,{'VV2','ZX','VV2_MNCOMV','N',6,2,'%Min.Com.Res','%Min.Com.Res','%Min.Com.Res','%Minimo Comercial p/Resul','%Minimo Comercial p/Resul','%Minimo Comercial p/Resul','@E 999.99','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,,'N','A','R','  ',,,,,,,,,,,,,,'N','N',})
aHelpPor :=	{"Indica o % do Minimo Comercial para","o Resultado da Venda do Veiculo."}
aHelpSpa :=	{"Indica o % do Minimo Comercial para","o Resultado da Venda do Veiculo."}
aHelpEng :=	{"Indica o % do Minimo Comercial para","o Resultado da Venda do Veiculo."}
PutHelp("PVV2_MNCOMV",aHelpPor,aHelpEng,aHelpSpa,.T.)	

Aadd(aSX3,{'VV1','ZZ','VV1_MNVLVD','N',6,2,'%Min.Com.Vda','%Min.Com.Vda','%Min.Com.Vda','%Minimo Comercial p/Venda','%Minimo Comercial p/Venda','%Minimo Comercial p/Venda','@E 999.99','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,,'N','A','R','  ',,,,,,,,,'2',,,,,'N','N',})
aHelpPor :=	{"Indica o % do Minimo Comercial para","a Venda do Veiculo."}
aHelpSpa :=	{"Indica o % do Minimo Comercial para","a Venda do Veiculo."}
aHelpEng :=	{"Indica o % do Minimo Comercial para","a Venda do Veiculo."}
PutHelp("PVV1_MNVLVD",aHelpPor,aHelpEng,aHelpSpa,.T.)	

Aadd(aSX3,{'VV2','ZZ','VV2_MNVLVD','N',6,2,'%Min.Com.Vda','%Min.Com.Vda','%Min.Com.Vda','%Minimo Comercial p/Venda','%Minimo Comercial p/Venda','%Minimo Comercial p/Venda','@E 999.99','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,,'N','A','R','  ',,,,,,,,,,,,,,'N','N',})
aHelpPor :=	{"Indica o % do Minimo Comercial para","a Venda do Veiculo."}
aHelpSpa :=	{"Indica o % do Minimo Comercial para","a Venda do Veiculo."}
aHelpEng :=	{"Indica o % do Minimo Comercial para","a Venda do Veiculo."}
PutHelp("PVV2_MNVLVD",aHelpPor,aHelpEng,aHelpSpa,.T.)	

cAlias := "VAR/"

ProcRegua(Len(aSX3))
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

   /*
dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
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
			IncProc("Atualizando Dicionario de Dados...")
		Endif	
	EndIf
Next i
*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica entre os campos que nao sao novos, quais tiveram alteracao de tamanho         ³
//³O parametro passado em aAlterTb é o nome da tabela que contem o campo que foi alterado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*For i:= 1 to len(aAlterTb)
	If !(aAlterTb[i]$cAlias)
		lSX3 := .T.
		cAlias += aAlterTb[i]+"/"
		aAdd(aArqUpd,aAlterTb[i])
	EndIf
Next i
*/  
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
±±³Fun‡…o    ³VEIAtuSX5 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VEIAtuSX5()
Local aSX5   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
Local lSX5	 	:= .F.
Local cFilX5	:= xFilial("SX5")

aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}

aAdd(aSX5,{space(FWSizeFilial()),'00','77'    ,'Tipos de Venda Direta'                 ,'Tipos de Venda Direta'          ,'Tipos de Venda Direta'       })
aAdd(aSX5,{space(FWSizeFilial()),'77','01'    ,'Frotista'                              ,'Frotista'                       ,'Frotista'                    })
aAdd(aSX5,{space(FWSizeFilial()),'77','02'    ,'Taxi'                                  ,'Taxi'                           ,'Taxi'                        })
aAdd(aSX5,{space(FWSizeFilial()),'77','03'    ,'Produtor Rural'                        ,'Produtor Rural'                 ,'Produtor Rural'              })

aAdd(aSX5,{space(FWSizeFilial()),'05','CFD'   ,'Comissao Faturamento Direto'           ,'Comissao Faturamento Direto'    ,'Comissao Faturamento Direto' })
aAdd(aSX5,{space(FWSizeFilial()),'05','RF'    ,'Retorno Financeiro'                    ,'Retorno Financeiro'             ,'Retorno Financeiro'          })
aAdd(aSX5,{space(FWSizeFilial()),'05','TAC'   ,'Taxa Abertura de Cadastro'             ,'Taxa Abertura de Cadastro'      ,'Taxa Abertura de Cadastro'   })
aAdd(aSX5,{space(FWSizeFilial()),'05','CMF'   ,'Plus'                                  ,'Plus'                           ,'Plus'                        })
aAdd(aSX5,{space(FWSizeFilial()),'05','RBT'   , 'Rebate'                               ,'Rebate'                         ,'Rebate'                      })
aAdd(aSX5,{space(FWSizeFilial()),'05','NCF'   ,'Nota Credito Fornecedor'               ,'Nota Credito Fornecedor'        ,'Nota Credito Fornecedor'     })
aAdd(aSX5,{space(FWSizeFilial()),'05','NCC'   ,'Nota Credito Cliente'                  ,'Nota Credito Cliente'           ,'Nota Credito Cliente'        })
aAdd(aSX5,{space(FWSizeFilial()),'05','DP'    ,'Duplicata'                             ,'Duplicata'                      ,'Duplicata'                   })
aAdd(aSX5,{space(FWSizeFilial()),'05','AGR'   ,'Vendas Agregadas'                      ,'Vendas Agregadas'               ,'Vendas Agregadas'            })

aAdd(aSX5,{space(FWSizeFilial()),'VM','000001','CANCELAMENTO DE ATENDIMENTO DE VEICULO','CANCELAMENTO DE ATENDIMENTO DE VEICULO' ,'CANCELAMENTO DE ATENDIMENTO DE VEICULO' })
aAdd(aSX5,{space(FWSizeFilial()),'VM','000002','CANCELAMENTO DE ORDEM DE SERVICO'      ,'CANCELAMENTO DE ORDEM DE SERVICO'       ,'CANCELAMENTO DE ORDEM DE SERVICO'       })
aAdd(aSX5,{space(FWSizeFilial()),'VM','000003','CANCELAMENTO DE AGENDAMENTO DE OFICINA','CANCELAMENTO DE AGENDAMENTO DE OFICINA' ,'CANCELAMENTO DE AGENDAMENTO DE OFICINA' })
aAdd(aSX5,{space(FWSizeFilial()),'VM','000004','CANCELAMENTO DE ORCAMENTO'             ,'CANCELAMENTO DE ORCAMENTO'              ,'CANCELAMENTO DE ORCAMENTO'              })
aAdd(aSX5,{space(FWSizeFilial()),'VM','000005','MANUTENCAO DE ATENDIMENTO DE VEICULO'  ,'MANUTENCAO DE ATENDIMENTO DE VEICULO'   ,'MANUTENCAO DE ATENDIMENTO DE VEICULO'   })


if Len(aSX5) == 0
	cFilX5 := ""
	Return(.T.)
endif

DbSelectArea("SX5")
DbSetOrder(1)
DbGoTop()
DbSeek(xFilial("SX5") + 'VM')

While !Eof() 
	If SX5->X5_TABELA <> 'VM'
		Exit
	EndIf
	RecLock("SX5", .F., .F. )
	DbDelete()
	MsUnLock()
	WriteSx2("SX5")
	DbSkip()
End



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
±±³Fun‡…o    ³VEIAtuSX6 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function VEIAtuSX6()
Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
	"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
	
/* 08/02/2011 - Diferencas entre as versoes 10 e 11 comecam aqui.*/

//AADD(aSx6,{space(FWSizeFiliial()),"MV_BOTATEN","C",;
//				"Opcoes Atendimento. 1=Sim/0=Nao ABCDEF A=Fin/Leas",;
//				"Opcoes Atendimento. 1=Sim/0=Nao ABCDEF A=Fin/Leas",;
//				"Opcoes Atendimento. 1=Sim/0=Nao ABCDEF A=Fin/Leas",;
//                "B=Finame, C=Fin.Proprio, D=Consorcio, E=Veic.Usado",;
//                "B=Finame, C=Fin.Proprio, D=Consorcio, E=Veic.Usado",;
//                "B=Finame, C=Fin.Proprio, D=Consorcio, E=Veic.Usado",;
//                "F=Entradas, G=Troco/VdAgreg/Cortesia/Redutor.",;
//                "F=Entradas, G=Troco/VdAgreg/Cortesia/Redutor.",;
//                "F=Entradas, G=Troco/VdAgreg/Cortesia/Redutor.",;
//                "111111",;
//                "111111",;
//                "111111",;
//                "S","S"})  

/* Diferencas entre as versoes 10 e 11 terminam aqui.*/
	

AADD(aSx6,{space(FWSizeFilial()),"MV_PDSPUSA","N",;
"Percentual de despesa Financeira veiculos Usados  ",;
"Percentual de despesa Financeira veiculos Usados  ",;
"Percentual de despesa Financeira veiculos Usados  ",;
"",;
"",;
"",;
"",;
"",;
"",;
"0",;
"0",;
"0",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_MAPAPR","C",;
"Mapa de Avaliacao na aprovacao da proposta.       ",;
"Mapa de Avaliacao na aprovacao da proposta.       ",;
"Mapa de Avaliacao na aprovacao da proposta.       ",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_RESERVT","N",;
"Prioridade de venda-Reserva Temporaria em Minutos.",;
"Prioridade de venda-Reserva Temporaria em Minutos.",;
"Prioridade de venda-Reserva Temporaria em Minutos.",;
"",;
"",;
"",;
"",;
"",;
"",;
"60",;
"60",;
"60",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_PDSPNOV","N",;
"Percentual de despesa Financeira veiculos Novos   ",;
"Percentual de despesa Financeira veiculos Novos   ",;
"Percentual de despesa Financeira veiculos Novos   ",;
"",;
"",;
"",;
"",;
"",;
"",;
"0",;
"0",;
"0",;
"S","S"})


AADD(aSx6,{space(FWSizeFilial()),"MV_FIBCTBV","C",;
"Banco + tabela + Tipo de tabela padrao para       ",;
"Banco + tabela + Tipo de tabela padrao para       ",;
"Banco + tabela + Tipo de tabela padrao para       ",;
"Financiamento/Leasing.                            ",;
"Financiamento/Leasing.                            ",;
"Financiamento/Leasing.                            ",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})


AADD(aSx6,{space(FWSizeFilial()),"MV_FIBTABR","C",;
"Niveis de retorno utilizados no atendimento sem   ",;
"Niveis de retorno utilizados no atendimento sem   ",;
"Niveis de retorno utilizados no atendimento sem   ",;
"cliente cadastrado.                               ",;
"cliente cadastrado.                               ",;
"cliente cadastrado.                               ",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_MAPAVAL","C",;
"Mapa de Avaliacao de Resultado Default. Conteudo: ",;
"Mapa de Avaliacao de Resultado Default. Conteudo: ",;
"Mapa de Avaliacao de Resultado Default. Conteudo: ",;
"VVVBBBOOO, onde: VVV=Mapa de Veiculos, BBB=Mapa de",;
"VVVBBBOOO, onde: VVV=Mapa de Veiculos, BBB=Mapa de",;
"VVVBBBOOO, onde: VVV=Mapa de Veiculos, BBB=Mapa de",;
"Auto-Pecas, OOO=Mapa de Oficina.                  ",;
"Auto-Pecas, OOO=Mapa de Oficina.                  ",;
"Auto-Pecas, OOO=Mapa de Oficina.                  ",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_VTIPVEN","C",;
"Atendimento de Veiculos. Relacionamento entre a   ",;
"Atendimento de Veiculos. Relacionamento entre a   ",;
"Atendimento de Veiculos. Relacionamento entre a   ",;
"Categoria de Venda e o Tipo de Venda.             ",;
"Categoria de Venda e o Tipo de Venda.             ",;
"Categoria de Venda e o Tipo de Venda.             ",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_TITATEN","C",;
"Momento da Geracao dos Titulos no Atendimento.    ",;
"Momento da Geracao dos Titulos no Atendimento.    ",;
"Momento da Geracao dos Titulos no Atendimento.    ",;
"0=Finalizacao, 1=Pre-Aprovacao, 2=Aprovacao       ",;
"0=Finalizacao, 1=Pre-Aprovacao, 2=Aprovacao       ",;
"0=Finalizacao, 1=Pre-Aprovacao, 2=Aprovacao       ",;
"",;
"",;
"",;
"2",;
"2",;
"2",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_BOTATEN","C",; // Habilita Botoes Padroes de Valores de Negociacao do Atendimento
"Opcoes Atendimento. 1=Sim/0=Nao ABCDEFG A=Fin/Leas",;
"Opcoes Atendimento. 1=Sim/0=Nao ABCDEFG A=Fin/Leas",;
"Opcoes Atendimento. 1=Sim/0=Nao ABCDEFG A=Fin/Leas",;
"B=Finame, C=Fin.Proprio, D=Consorcio, E=Veic.Usado",;
"B=Finame, C=Fin.Proprio, D=Consorcio, E=Veic.Usado",;
"B=Finame, C=Fin.Proprio, D=Consorcio, E=Veic.Usado",;
"F=Entradas, G=Troco/VdAgreg/Cortesia/Redutor      ",;
"F=Entradas, G=Troco/VdAgreg/Cortesia/Redutor      ",;
"F=Entradas, G=Troco/VdAgreg/Cortesia/Redutor      ",;
"1111111",;
"1111111",;
"1111111",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_NATVDIC","C",; // Natureza dos Titulos das Vendas Diretas de Comissao a Receber
"Natureza dos Titulos a Receber de Comissao das    ",;
"Natureza dos Titulos a Receber de Comissao das    ",;
"Natureza dos Titulos a Receber de Comissao das    ",;
"Vendas Diretas.                                   ",;
"Vendas Diretas.                                   ",;
"Vendas Diretas.                                   ",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_NATFIVU","C",; // Natureza do Titulo de Financiamento para Veiculos Usados
"Natureza do Titulo de Financiamento para Veiculos ",;
"Natureza do Titulo de Financiamento para Veiculos ",;
"Natureza do Titulo de Financiamento para Veiculos ",;
"Usados.                                           ",;
"Usados.                                           ",;
"Usados.                                           ",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_NATFIVN","C",; // Natureza do Titulo de Financiamento para Veiculos Novos
"Natureza do Titulo de Financiamento para Veiculos ",;
"Natureza do Titulo de Financiamento para Veiculos ",;
"Natureza do Titulo de Financiamento para Veiculos ",;
"Novos.                                            ",;
"Novos.                                            ",;
"Novos.                                            ",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_NATRFVU","C",; // Natureza do Titulo de Retorno Financeiro para Veiculos Usados
"Natureza do Titulo de Retorno Financeiro para     ",;
"Natureza do Titulo de Retorno Financeiro para     ",;
"Natureza do Titulo de Retorno Financeiro para     ",;
"Veiculos Usados.                                  ",;
"Veiculos Usados.                                  ",;
"Veiculos Usados.                                  ",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_NATRFVN","C",; // Natureza do Titulo de Retorno Financeiro para Veiculos Novos
"Natureza do Titulo de Retorno Financeiro para     ",;
"Natureza do Titulo de Retorno Financeiro para     ",;
"Natureza do Titulo de Retorno Financeiro para     ",;
"Veiculos Novos.                                   ",;
"Veiculos Novos.                                   ",;
"Veiculos Novos.                                   ",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_NATTCVU","C",; // Natureza do Titulo da TAC do Financiamento para Veiculos Usados
"Natureza do Titulo da TAC do Financiamento para   ",;
"Natureza do Titulo da TAC do Financiamento para   ",;
"Natureza do Titulo da TAC do Financiamento para   ",;
"Veiculos Usados.                                  ",;
"Veiculos Usados.                                  ",;
"Veiculos Usados.                                  ",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_NATTCVN","C",; // Natureza do Titulo da TAC do Financiamento para Veiculos Novos
"Natureza do Titulo da TAC do Financiamento para   ",;
"Natureza do Titulo da TAC do Financiamento para   ",;
"Natureza do Titulo da TAC do Financiamento para   ",;
"Veiculos Novos.                                   ",;
"Veiculos Novos.                                   ",;
"Veiculos Novos.                                   ",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_NATCFVU","C",; // Natureza do Titulo de PLUS do Financiamento para Veiculos Usados
"Natureza do Titulo de PLUS do Financiamento para  ",;
"Natureza do Titulo de PLUS do Financiamento para  ",;
"Natureza do Titulo de PLUS do Financiamento para  ",;
"Veiculos Usados.                                  ",;
"Veiculos Usados.                                  ",;
"Veiculos Usados.                                  ",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_NATCFVN","C",; // Natureza do Titulo de PLUS do Financiamento para Veiculos Novos
"Natureza do Titulo de PLUS do Financiamento para  ",;
"Natureza do Titulo de PLUS do Financiamento para  ",;
"Natureza do Titulo de PLUS do Financiamento para  ",;
"Veiculos Novos.                                   ",;
"Veiculos Novos.                                   ",;
"Veiculos Novos.                                   ",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_NATVEIU","C",; // Natureza do Titulo referente ao Veiculo Usado utilizado na Troca para Veiculos Usados
"Natureza do Titulo referente ao Veiculo Usado     ",;
"Natureza do Titulo referente ao Veiculo Usado     ",;
"Natureza do Titulo referente ao Veiculo Usado     ",;
"utilizado na Troca para Veiculos Usados.          ",;
"utilizado na Troca para Veiculos Usados.          ",;
"utilizado na Troca para Veiculos Usados.          ",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_NATVEIN","C",; // Natureza do Titulo referente ao Veiculo Usado utilizado na Troca para Veiculos Novos
"Natureza do Titulo referente ao Veiculo Usado     ",;
"Natureza do Titulo referente ao Veiculo Usado     ",;
"Natureza do Titulo referente ao Veiculo Usado     ",;
"utilizado na Troca para Veiculos Novos.           ",;
"utilizado na Troca para Veiculos Novos.           ",;
"utilizado na Troca para Veiculos Novos.           ",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_NATNCC ","C",; // Natureza referente ao Titulo de NCC para o Cliente
"Natureza referente ao Titulo de NCC para o Cliente",;
"Natureza referente ao Titulo de NCC para o Cliente",;
"Natureza referente ao Titulo de NCC para o Cliente",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_NATFINU","C",; // Natureza referente ao Finame para Veiculos Usados
"Natureza referente ao Titulo de Finame",;
"Natureza referente ao Titulo de Finame",;
"Natureza referente ao Titulo de Finame",;
"para Veiculos Usados.",;
"para Veiculos Usados.",;
"para Veiculos Usados.",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_NATFINN","C",; // Natureza referente ao Finame para Veiculos Novos
"Natureza referente ao Titulo de Finame",;
"Natureza referente ao Titulo de Finame",;
"Natureza referente ao Titulo de Finame",;
"para Veiculos Novos.",;
"para Veiculos Novos.",;
"para Veiculos Novos.",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_NATFPRU","C",; // Natureza referente ao Financiamento Proprio para Veiculos Usados
"Natureza referente ao Titulo de Financiamento",;
"Natureza referente ao Titulo de Financiamento",;
"Natureza referente ao Titulo de Financiamento",;
"Proprio para Veiculos Usados.",;
"Proprio para Veiculos Usados.",;
"Proprio para Veiculos Usados.",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_NATFPRN","C",; // Natureza referente ao Financiamento Proprio para Veiculos Novos
"Natureza referente ao Titulo de Financiamento",;
"Natureza referente ao Titulo de Financiamento",;
"Natureza referente ao Titulo de Financiamento",;
"Proprio para Veiculos Novos.",;
"Proprio para Veiculos Novos.",;
"Proprio para Veiculos Novos.",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_NATCONU","C",; // Natureza referente ao Consorcio para Veiculos Usados
"Natureza referente ao Titulo de Consorcio",;
"Natureza referente ao Titulo de Consorcio",;
"Natureza referente ao Titulo de Consorcio",;
"para Veiculos Usados.",;
"para Veiculos Usados.",;
"para Veiculos Usados.",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})


AADD(aSx6,{space(FWSizeFilial()),"MV_NATCONN","C",; // Natureza referente ao Consorcio para Veiculos Novos
"Natureza referente ao Titulo de Consorcio",;
"Natureza referente ao Titulo de Consorcio",;
"Natureza referente ao Titulo de Consorcio",;
"para Veiculos Novos.",;
"para Veiculos Novos.",;
"para Veiculos Novos.",;
"",;
"",;
"",;
"",;
"",;
"",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_VV1TFTD","C",; // Gera VV1 Temporario na Aprovacao de Faturamento Direto
"Gera VV1 Temporario na Aprovacao de Faturamento",;
"Gera VV1 Temporario na Aprovacao de Faturamento",;
"Gera VV1 Temporario na Aprovacao de Faturamento",;
"Direto.",;
"Direto.",;
"Direto.",;
"",;
"",;
"",;
"S",;
"S",;
"S",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_V011INC","C",; // Tela Inicial do Atendimento (1-Padrao/2-Consulta)
"Tela Inicial do Atendimento (1-Padrao/2-Consulta)",;
"Tela Inicial do Atendimento (1-Padrao/2-Consulta)",;
"Tela Inicial do Atendimento (1-Padrao/2-Consulta)",;
"",;
"",;
"",;
"",;
"",;
"",;
"2",;
"2",;
"2",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_MINCOMV","N",;
"% Minimo Comercial p/Aprovacao da Venda Veiculos  ",;
"% Minimo Comercial p/Aprovacao da Venda Veiculos  ",;
"% Minimo Comercial p/Aprovacao da Venda Veiculos  ",;
"",;
"",;
"",;
"",;
"",;
"",;
"0",;
"0",;
"0",;
"S","S"})

AADD(aSx6,{space(FWSizeFilial()),"MV_MINCVLV","N",;
"% Minimo Comercial p/Calculo do Valor de Venda    ",;
"% Minimo Comercial p/Calculo do Valor de Venda    ",;
"% Minimo Comercial p/Calculo do Valor de Venda    ",;
"",;
"",;
"",;
"",;
"",;
"",;
"0",;
"0",;
"0",;
"S","S"})
                
ProcRegua(Len(aSX6))

////// Deletar SX6 antigos //////
aSX6Del := {}
AADD(aSx6Del,{space(FWSizeFilial()),"MV_NATVEIT"})
AADD(aSx6Del,{space(FWSizeFilial()),"MV_NATCONS"})
AADD(aSx6Del,{space(FWSizeFilial()),"MV_NATFPRO"})
AADD(aSx6Del,{space(FWSizeFilial()),"MV_NATFINA"})
dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6Del)
	If dbSeek(aSX6Del[i,1]+aSX6Del[i,2])
		RecLock("SX6",.f.,.t.)
			DbDelete()
		MsUnlock()
    EndIf
Next
/////////////////////////////////

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			If !Found()
				lSX6 := .T.
				If !(aSX6[i,2]$cAlias)
					cAlias += aSX6[i,2]+"/"
				EndIf
			EndIf
			RecLock("SX6",!Found())
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
		EndIf
		IncProc("Atualizando Parametros...") //
	EndIf
Next i

If lSX6
	cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
EndIf
Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VEIAtuSX7 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
 /*
Static Function VEIAtuSX7()
Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corrige gatilho da tabela SFN - Selos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX7->(dbSetOrder(1))
If SX7->(dbSeek("FN_TIPO   002")) .And. Alltrim(SX7->X7_REGRA) == 'IIF(M->FN_TIPO==?N?, " ", M->FN_GUIAORI)'
	RecLock("SX7",.F.)
  	SX7->X7_REGRA := 'IIF(M->FN_TIPO=="N"," ",M->FN_GUIAORI)'
  	MsUnLock()
Endif

aAdd(aSX7,{"A1_EST    ","001","CriaVar('A1_COD_MUN',.F.)","A1_COD_MUN","P","N","",0,"","S",""})
aAdd(aSX7,{"A2_EST    ","001","CriaVar('A2_COD_MUN',.F.)","A2_COD_MUN","P","N","",0,"","S",""})
aAdd(aSX7,{"A1_COD_MUN","001","CC2->CC2_MUN","A1_MUN","P","S","CC2",1,"xFilial('CC2')+M->A1_EST+M->A1_COD_MUN","S",""})
aAdd(aSX7,{"A2_COD_MUN","001","CC2->CC2_MUN","A2_MUN","P","S","CC2",1,"xFilial('CC2')+M->A2_EST+M->A2_COD_MUN","S",""})
aAdd(aSX7,{"C6_OPER   ","002","Subs(SB1->B1_ORIGEM,1,1)+SF4->F4_SITTRIB","C6_CLASFIS","P","S","SF4",1,"xFilial()+M->C6_TES","S",""})

//aAddSX7(aSX7)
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
			IncProc("Atualizando Gatilhos...") //
		EndIf
	EndIf
	dbSelectArea("SX7")
Next i
Return(.T.) */
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VEIAtuSXA ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXA                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VV0                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VEIAtuSXA()
Local aSXA   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

aEstrut:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}

AADD(aSXA,{"VV0","1","Dados do Veiculo"           ,"Dados do Veiculo"           ,"Dados do Veiculo"           ,"S"})
AADD(aSXA,{"VV0","2","Dados Adicionais para Venda","Dados Adicionais para Venda","Dados Adicionais para Venda","S"})
AADD(aSXA,{"VV0","3","Impostos"                   ,"Impostos"                   ,"Impostos"                   ,"S"})

ProcRegua(Len(aSXA))

dbSelectArea("SXA")
dbSetOrder(1)
For i:= 1 To Len(aSXA)
	If !Empty(aSXA[i][1])
		If !dbSeek(aSXA[i,1]+aSXA[i,2])
			RecLock("SXA",.T.)
			For j:=1 To Len(aSXA[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXA[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Folder de Cadastro...")
		EndIf
	EndIf
Next i

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VEIAtuSXB ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/       
Static Function VEIAtuSXB()
Local aSXB   	:= {}
Local aEstrut	:= {}
Local cAlias	:= "" 
Local cTexto	:= ""
Local i      	:= 0
Local j      	:= 0
Local lSXB		:= .F.

Local aSXBOK    := {}


DbSelectArea("SXB")
DbSetOrder(1)
If DbSeek( Left("VAR"+SPACE(6),6) + "6" )
	RecLock("SXB",.F.)
		DbDelete()
	MSunLock()
EndIf

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

Aadd(aSXB,{'VARPAR','1','01','DB','Tabelas de F&I','Tabelas de F&I','Tabelas de F&I','VAR'})
Aadd(aSXB,{'VARPAR','2','01','01','Banco+Codigo Tabela','Banco+Codigo Tabela','Banco+Codigo Tabela',''})
Aadd(aSXB,{'VARPAR','4','01','01','Codigo','Codigo','Codigo','VAR_CODBCO'})
Aadd(aSXB,{'VARPAR','4','01','02','Banco','Banco','Banco','VAR_NOMBCO'})
Aadd(aSXB,{'VARPAR','4','01','03','Codigo Tabela','Codigo Tabela','Codigo Tabela','VAR_CODIGO'})
Aadd(aSXB,{'VARPAR','4','01','04','Tipo de Tabela','Tipo de Tabela','Tipo de Tabela','X3CBOXDESC("VAR_TIPTAB",VAR_TIPTAB)'})
Aadd(aSXB,{'VARPAR','5','01','','','','','VAR->VAR_CODBCO'})
Aadd(aSXB,{'VARPAR','5','02','','','','','VAR->VAR_NOMBCO'})
Aadd(aSXB,{'VARPAR','5','03','','','','','VAR->VAR_CODIGO'})
Aadd(aSXB,{'VARPAR','5','04','','','','','VAR->VAR_TIPTAB'}) 

Aadd(aSXB,{'SAVX  ','1','01','DB','Tipos de Pagtos','Tipos de Pagos','Payment Types','VSA'})
Aadd(aSXB,{'SAVX  ','2','01','01','Tipo','Tipo','Type',''})
Aadd(aSXB,{'SAVX  ','4','01','01','Tipo','Tipo','Type','VSA_TIPPAG'})
Aadd(aSXB,{'SAVX  ','4','01','02','','','','VSA_DESPAG'})
Aadd(aSXB,{'SAVX  ','5','01','','','','','VSA->VSA_TIPPAG'})
Aadd(aSXB,{'SAVX  ','5','02','','','','','VSA->VSA_DESPAG'})
Aadd(aSXB,{'SAVX  ','6','01','','','','','VSA_TIPO == "5"'})

Aadd(aSXB,{'VZU   ','1','01','DB','Acordo F&I','Acordo F&I','Acordo F&I','VZU'})
Aadd(aSXB,{'VZU   ','2','01','01','Acordo','Acordo','Acordo',''})
Aadd(aSXB,{'VZU   ','4','01','01','Acordo','Acordo','Acordo','VZU_CODACO'})
Aadd(aSXB,{'VZU   ','4','01','02','Data','Data','Data','VZU_DATACO'})
Aadd(aSXB,{'VZU   ','4','01','03','Banco','Banco','Banco','VZU_CODBCO'})
Aadd(aSXB,{'VZU   ','5','01','','','','','VZU->VZU_CODACO'})

Aadd(aSXB,{'VZX   ','1','01','DB','Iten Acao venda','Iten Acao venda','Iten Acao venda','VZX'})
Aadd(aSXB,{'VZX   ','2','01','01','Codigo','Codigo','Codigo',''})
Aadd(aSXB,{'VZX   ','4','01','01','Codigo','Codigo','Codigo','VZX_ITECAM'})
Aadd(aSXB,{'VZX   ','4','01','02','Descricao','Descripcion','Description','VZX_DESCAM'})
Aadd(aSXB,{'VZX   ','5','01','','','','','VZX->VZX_ITECAM'})
Aadd(aSXB,{'VZX   ','5','02','','','','','VZX->VZX_DESCAM'})
Aadd(aSXB,{'VZX   ','5','03','','','','','VZX->VZX_VALOR'})
Aadd(aSXB,{'VZX   ','6','01','01','','','','IIF(!EMPTY(cTipAva),cTipAva $ VZX->VZX_TIPACA,.T.)'})

Aadd(aSXB,{'VAR   ','1','01','DB','Tabelas de F&I','Tabelas de F&I','Tabelas de F&I  ','VAR'})
Aadd(aSXB,{'VAR   ','2','01','01','Banco+Codigo Tabela','Banco+Codigo Tabela','Banco+Codigo Tabela',''})
Aadd(aSXB,{'VAR   ','4','01','01','Banco','Banco','Banco','VAR_NOMBCO'})
Aadd(aSXB,{'VAR   ','4','01','02','Codigo Tabela','Codigo Tabela','Codigo Tabela','VAR_CODIGO'})
Aadd(aSXB,{'VAR   ','5','01','','','','','VAR->VAR_CODBCO'})

Aadd(aSXB,{'VRF1','1','01','DB','Banco','Banco','Bank','SA6'})
Aadd(aSXB,{'VRF1','2','01','01','Codigo','Codigo','Code',''})
Aadd(aSXB,{'VRF1','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'})
Aadd(aSXB,{'VRF1','4','01','01','Codigo','Codigo','Code','A6_COD'})
Aadd(aSXB,{'VRF1','4','01','02','Nome','Nombre','Name','A6_NOME'})
Aadd(aSXB,{'VRF1','4','01','03','Agencia','Agencia','Branch','A6_AGENCIA'})
Aadd(aSXB,{'VRF1','4','01','04','Nome da Agencia','Nombre de Sucursal','Branch Name','A6_NOMEAGE'})
Aadd(aSXB,{'VRF1','4','01','05','Conta','Cuenta','Account','A6_NUMCON'})
Aadd(aSXB,{'VRF1','5','01','01','','','','SA6->A6_COD'})  

Aadd(aSXB,{'VV2VAR','1','01','DB','Modelo','Modelo','Modelo','VV2'})
Aadd(aSXB,{'VV2VAR','2','01','01','Marca + Modelo','Marca + Modelo','Brand + Model',''})
Aadd(aSXB,{'VV2VAR','2','02','06','Descricao','Descripcion','Description',''})
Aadd(aSXB,{'VV2VAR','4','01','01','Marca','Marca','Brand','VV2_CODMAR'})
Aadd(aSXB,{'VV2VAR','4','01','02','Modelo','Modelo','Model','VV2_MODVEI'})
Aadd(aSXB,{'VV2VAR','4','01','03','Descricao','Descripcion','Description','VV2_DESMOD'})
Aadd(aSXB,{'VV2VAR','4','02','01','Marca','Marca','Brand','VV2_CODMAR'})
Aadd(aSXB,{'VV2VAR','4','02','02','Modelo','Modelo','Model','VV2_MODVEI'})
Aadd(aSXB,{'VV2VAR','4','02','03','Descricao','Descripcion','Description','VV2_DESMOD'})
Aadd(aSXB,{'VV2VAR','4','02','04','Marca','Marca','Brand','VV2_CODMAR'})
Aadd(aSXB,{'VV2VAR','4','02','05','Modelo','Modelo','Model','VV2_MODVEI'})
Aadd(aSXB,{'VV2VAR','5','01','','','','','VV2->VV2_MODVEI'})
Aadd(aSXB,{'VV2VAR','5','02','','','','','VV2->VV2_DESMOD'})
Aadd(aSXB,{'VV2VAR','6','01','01','','','','IIF(!EMPTY(M->VAR_GRUMOD), VV2->VV2_GRUMOD $ M->VAR_GRUMOD ,.T.)'})

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
dbSetOrder(1)
DbSeek(Left("SAVX"+SPACE(6),6))
While !eof() .and. Alltrim(SXB->XB_ALIAS) == "SAVX"
	RecLock("SXB",.F.,.T.)
	dbdelete()
	MsUnlock()
   dbSelectArea("SXB")
	DBSkip()
enddo

dbSelectArea("SXB")
dbSetOrder(1)
DbSeek(Left("VZU"+SPACE(6),6))
While !eof() .and. Alltrim(SXB->XB_ALIAS) == "VZU"
	RecLock("SXB",.F.,.T.)
	dbdelete()
	MsUnlock()
   dbSelectArea("SXB")
	DBSkip()
enddo

dbSelectArea("SXB")
dbSetOrder(1)
DbSeek(Left("VZX"+SPACE(6),6))
While !eof() .and. Alltrim(SXB->XB_ALIAS) == "VZX"
	RecLock("SXB",.F.,.T.)
	dbdelete()
	MsUnlock()
   dbSelectArea("SXB")
	DBSkip()
enddo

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

// Posiciona SXB nas consultas que deverao ser excluidas
dbselectarea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXBOK)

	If (SXB->(DbSeek(aSXBOK[I])))
		RecLock("SXB",.F.)
  		SXB->(dbDelete())		
	 	MsUnLock()				                                                					 
	endif
                  
Next
	
If lSXB
	cTexto := 'Foram incluídas as seguintes consultas padrão : '+cAlias+CHR(13)+CHR(10)
EndIf
Return(cTexto) 
/*/
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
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
*/   /*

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
Return cProxOrdem   */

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