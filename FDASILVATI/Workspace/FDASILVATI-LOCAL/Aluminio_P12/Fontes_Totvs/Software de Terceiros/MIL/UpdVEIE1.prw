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
±±³Funcao    ³UpdVEIE1  ³ Autor ³ Thiago                ³ Data ³ 17.06.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³FNC       ³ FNC- 13174/2011 											  ³±±
±±³			 ³ Pedido de Venda de Veículos (VPN, VPO) Tabela Inteira      ³±±
±±³          ³ Replica do UPDVEICM para versao 11                         ³±±
±±³Descricao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Siga Concessionarias                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UpdVEIE1()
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
			ProcRegua(8)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cRet := OFIAtuSX3()
			If Type("cRet") == "C"
				cTexto += cRet
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza as perguntes de relatorios.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
///				IncProc("Analisando Perguntas de Relatorios...")
//				cTexto += OFIAtuSX1()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza o dicionario de arquivos.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc("Analisando Dicionario de Arquivos...")
				cTexto += OFIAtuSX2()   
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
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza tabelas genericas. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//				IncProc("Analisando Tabelas...")
//				cTexto += OFIAtuSX5()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza os parametros.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//				IncProc("Analisando Parametros...")
//				cTexto += OFIAtuSX6()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza os gatilhos.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//				IncProc("Analisando Gatilhos...")
//			    cTexto += OFIAtuSX7()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza os folder's de cadastro.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//				IncProc("Analisando Folder de Cadastro...")
//			    cTexto += OFIAtuSXA()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza as consultas padroes.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//				IncProc("Analisando Consultas Padroes...") //
//			    cTexto += OFIAtuSXB()				
	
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
	      Else         
				lOpen := .f.
				return .f.	      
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

//Aadd(aSIX,{'XXX','1','VRE_FILIAL+VRE_CHAINT+VRE_STATUS+VRE_TIPO+VRE_FILATE+VRE_NUMATE','Chassi Interno+Status+Tipo+Filial+Atendimento','Chassi Interno+Status+Tipo+Filial+Atendimento','Chassi Interno+Status+Tipo+Filial+Atendimento','S','','','S'})
Aadd(aSIX,{'VPN','1','VPN_FILIAL+VPN_NUMPED','Num.Pedido','Num.Pedido','Num.Pedido','S','','','S'})
Aadd(aSIX,{'VPO','1','VPO_FILIAL+VPO_NUMPED+VPO_CHAINT','Num.Pedido','Num.Pedido','Num.Pedido','S','','','S'})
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
±±³Fun‡…o    ³OFIAtuSX1 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos SX1                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Static Function OFIAtuSX1()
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
Local nTamSx1Grp

nTamSx1Grp:= Len(SX1->X1_GRUPO)

aEstrut:= {	"X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
	"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;
	"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;
	"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_GRPSXG","X1_PYME"}


aHelpPor :={} 
aHelpEng :={} 
aHelpSpa :={}
//Aadd( aHelpPor, "Seleciona a opção desejada para execu-  " )
//Aadd( aHelpPor, "ção da rotina.                          " )
aHelpEng	:=	aHelpSpa	:=	aHelpPor
//aAdd (aSx1, {PadR("COTEPE",nTamSx1Grp), "01", "Opção de Geração", "Opção de Geração", "Opção de Geração",;
//			"mv_ch1", "N", 1, 0, 2,"C", "", "mv_par01", "Rel Conferência", "Rel Conferência",  "Rel Conferência", "",  "", "Arq magnético", "Arq magnético",;
//			"Arq magnético", "", "", "", "",  "", "", "", "", "", "", "", "", "", "", "", "", "", "", "S" })
//PutSX1Help("P.COTEPE01.",aHelpPor,aHelpEng,aHelpSpa)

If Len(aSX1) == 0
	Return ""
Endif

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
±±³Fun‡…o    ³OFIAtuSX2 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFIAtuSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome


aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO","X2_DISPLAY"}

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("VV1")
cPath := SX2->X2_PATH
cNome := cEmpAnt+"0"

//Aadd(aSX2,{'XXX','','XXX990','Reserva Temporaria','Reserva Temporaria','Reserva Temporaria','',SX2->X2_MODO,0,'','','S',14,''})
Aadd(aSX2,{'VPN','\DATA\','VPN020','Pedido de Veiculos','Pedido de Veiculos','Pedido de Veiculos','','E',0,'SIM','','S',11,'N'})
Aadd(aSX2,{'VPO','\DATA\','VPO020','Item Ped.Veic.','Item Ped.Veic.','Item Ped.Veic.','','E',0,'SIM','','S',11,'N'})

If Len(aSX2) == 0
	Return ""
Endif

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

//	Aadd(aSX3,{'XXX','01','XXX_FILIAL','C',2,,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!S2',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N',,,,,,,,,,,'033',,'S',,,'N','N','N',})
//	aHelpPor :=	{"Informe aqui a Filial."}
//	aHelpSpa :=	{"Informe aqui a Filial."}
//	aHelpEng :=	{"Informe aqui a Filial "}
//	PutHelp("PXXX_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VPN','01','VPN_FILIAL','C',FWSizeFilial(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!S2',,X3_USADO_NAOUSADO,,,1,X3_RES,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	{"Informe aqui a Filial."}
aHelpEng :=	{"Informe aqui a Filial "}
PutHelp('PVPN_FILIAL',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','02','VPN_NUMPED','C',10,0,'Transacao','Transaccion','Transaction','Transacao','Transaccion','Transaction','@E9',,X3_USADO_EMUSO,'If(Inclui,GetSXENum("VPN","VPN_NUMPED"),VPN->VPN_NUMPED)',,1,X3_OBRIGATR,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o numero do pedido."}
aHelpSpa :=	{"Informe o numero do pedido."}
aHelpEng :=	{"Informe o numero do pedido."}
PutHelp('PVPN_NUMPED',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','03','VPN_OPEMOV','C',1,0,'Operacao','Operacion','Operation','Operacao do Movimento','Operacion de Movimiento','Transaction Operatrion','@!S1','PERTENCE("012345678")',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'N',,,,,'0=Venda;1=Simulacao;2=Transferencia;3=Remessa;4=Devolucao;5=Consignado;6=Retorno de Remessa;7=Retorno de consignado','0=Venda;1=Simulacao;2=Transferencia;3=Remessa;4=Devolucao;5=Consignado;6=Retorno de Remessa;7=Retorno de consignado','0=Sale;1=Simulation;2=Transfer;3=Remittance;4=Return;5=Consigned;6=Return from remittance;7=Return from consigned',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Tipo de Operação"}
aHelpSpa :=	{"Tipo de Operação"}
aHelpEng :=	{"Tipo de Operação"}
PutHelp('PVPN_OPEMOV',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','04','VPN_DATPED','D',8,0,'Data Movto','Fc.Movto','Date Transac','Data do Movimento','Fecha de Movimiento','Date of Transaction','@D','If(INCLUI,M->VPN_DATMOV==DDATABASE,if(M->VPN_OPEMOV=="S",(M->VPN_DATMOV==DataValida(M->VPN_DATMOV)),M->VPN_DATMOV==VPN_DATMOV))',X3_USADO_EMUSO,'DDataBase',,1,X3_OBRIGATR,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe a data da criacao do pedido."}
aHelpSpa :=	{"Informe a data da criacao do pedido."}
aHelpEng :=	{"Informe a data da criacao do pedido."}
PutHelp('PVPN_DATPED',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','05','VPN_CODCLI','C',6,0,'Cliente','Cliente','Customer','Codigo do Cliente','Codigo de Cliente','Customer Code','@!','VX021VLDENC()',X3_USADO_EMUSO,,'VSA',1,X3_OBRIGATR,,,,'S',,,,,,,,,,,'001',,'S',,,'S','N','N',})
aHelpPor :=	{"Informe o codigo do cliente."}
aHelpSpa :=	{"Informe o codigo do cliente."}
aHelpEng :=	{"Informe o codigo do cliente."}
PutHelp('PVPN_CODCLI',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','06','VPN_LOJA','C',2,0,'Loja','Tienda','Unit','Loja do Cliente','Negocio del Ciente','Customer Unit','@!','VX021VLDENC()',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S',,,,,,,,,,,'002',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe a loja do cliente."}
aHelpSpa :=	{"Informe a loja do cliente."}
aHelpEng :=	{"Informe a loja do cliente."}
PutHelp('PVPN_LOJA',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','07','VPN_NOMCLI','C',20,0,'Nome Cliente','Nomb Cliente','Custom.Name','Nome do Cliente','Nombre de Cliente','Customer Name','@!S20',,X3_USADO_EMUSO,'if(!Inclui,POSICIONE("SA1",1,xFilial("SA1")+VPN->VPN_CODCLI+VPN->VPN_LOJA,"A1_NREDUZ"),"")',,1,X3_RESER,,,,'S','V','V',,,,,,,,'POSICIONE("SA1",1,xFilial("SA1")+VPN->VPN_CODCLI+VPN->VPN_LOJA,"A1_NREDUZ")',,,'S',,,'N','N','N',})
aHelpPor :=	{"Nome do Cliente"}
aHelpSpa :=	{"Nome do Cliente"}
aHelpEng :=	{"Nome do Cliente"}
PutHelp('PVPN_NOMCLI',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','08','VPN_ENDCLI','C',30,0,'End Propr','Direccion','Address','Endereco do Proprietario','Direccion','Address','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V','V',,,,,,,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o endereço do cliente."}
aHelpSpa :=	{"Informe o endereço do cliente."}
aHelpEng :=	{"Informe o endereço do cliente."}
PutHelp('PVPN_ENDCLI',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','09','VPN_CIDCLI','C',20,0,'Cidade','Ciudad','City','Cidade','Ciudad','City','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V','V',,,,,,,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe a cidade do cliente."}
aHelpSpa :=	{"Informe a cidade do cliente."}
aHelpEng :=	{"Informe a cidade do cliente."}
PutHelp('PVPN_CIDCLI',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','10','VPN_ESTCLI','C',2,0,'Estado','Provincia','State','Estado do cliente','Provincia del cliente','Customers State','@!',,X3_USADO_EMUSO,,'12',1,X3_RESER,,,,'N','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o estado do cliente (UF)."}
aHelpSpa :=	{"Informe o estado do cliente (UF)."}
aHelpEng :=	{"Informe o estado do cliente (UF)."}
PutHelp('PVPN_ESTCLI',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','11','VPN_DATEMI','D',8,0,'Data Emissao','Fc.Emision','Issue Date','Data da Emissao','Fecha de Emision','Date of Issue','@D','M->VPN_DATEMI >= M->VPN_DATMOV - 120 .and. (M->VPN_DATEMI==DataValida(M->VPN_DATEMI))',X3_USADO_EMUSO,'DDataBase',,1,X3_RESER,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Data de emissao do pedido."}
aHelpSpa :=	{"Data de emissao do pedido."}
aHelpEng :=	{"Data de emissao do pedido."}
PutHelp('PVPN_DATEMI',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','12','VPN_VALMOV','N',12,2,'Valor Venda','Valor Venta','Sales Value','Valor Venda','Valor de la venta','Sales value','@E 999,999,999.99','M->VPN_VALMOV > 0 .and. MaFisRef("NF_VALMERC","VX021",M->VPN_VALMOV)',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o valor do movimento.."}
aHelpSpa :=	{"Informe o valor do movimento.."}
aHelpEng :=	{"Informe o valor do movimento.."}
PutHelp('PVPN_VALMOV',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','13','VPN_PERDES','N',6,2,'% Desconto','% Descuento','Discount %','% Desconto','% Descuento','Discount %','@E 999.99','',X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V','R',,,,,,,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o percentual de desconto."}
aHelpSpa :=	{"Informe o percentual de desconto."}
aHelpEng :=	{"Informe o percentual de desconto."}
PutHelp('PVPN_PERDES',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','14','VPN_VALDES','N',12,2,'Desconto','Descuento','Discount','Vlr do Desconto','Vlr de Descuento','Discount Value','@E 999,999,999.99','MaFisRef("NF_DESCONTO","VX021",M->VPN_VALDES)',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V','R',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o valor de desconto."}
aHelpSpa :=	{"Informe o valor de desconto."}
aHelpEng :=	{"Informe o valor de desconto."}
PutHelp('PVPN_VALDES',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','15','VPN_VALTOT','N',12,2,'Valor Total','Valor total','Total amount','Valor Total','Valor total','Total amount','@E 999,999,999.99','MaFisRef("NF_TOTAL","VX021",M->VPN_VALTOT)',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,,,,,'.F.',,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o valor total do desconto."}
aHelpSpa :=	{"Informe o valor total do desconto."}
aHelpEng :=	{"Informe o valor total do desconto."}
PutHelp('PVPN_VALTOT',aHelpPor,aHelpEng,aHelpSpa,.T.)              
Aadd(aSX3,{'VPN','16','VPN_CODVEN','C',6,0,'Vendedor','Vendedor','Sales Repr.','Codigo Vendedor','Codigo Vendedor','Code of Sales Repres.','@!S6','FG_Seek("SA3","M->VPN_CODVEN",1,.f.,"VPN_NOMVEN","A3_NOME")',X3_USADO_EMUSO,'','SA3',1,X3_RESER,,,,'N',,,,,,,,,,,,,'S',,,'S','N','N',})
aHelpPor :=	{"Informe o codigo do vendedor."}
aHelpSpa :=	{"Informe o codigo do vendedor."}
aHelpEng :=	{"Informe o codigo do vendedor."}
PutHelp('PVPN_CODVEN',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','17','VPN_NOMVEN','C',15,0,'Nome Vended','Nombre Vend.','Sal. R. Name','Nome do Vendedor','Nombre del vendedor','Sales representative name','@!',,X3_USADO_EMUSO,'if(!Inclui,POSICIONE("SA3",1,xFilial("SA3")+VPN->VPN_CODVEN,"A3_NOME"),"")',,1,X3_RESER,,,,'N','V','V',,,,,,,,'Posicione("AA1",4,xFilial("AA1")+VPN->VS1_CODVEN,"AA1_NOMTEC")',,,'N',,,'N','N','N',})
aHelpPor :=	{"Nome do vendedor"}
aHelpSpa :=	{"Nome do vendedor"}
aHelpEng :=	{"Nome do vendedor"}
PutHelp('PVPN_NOMVEN',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','18','VPN_DESACE','N',12,2,'Outras Desps','Otros Gastos','Other Expens','Outras Desps Acessorias','Otros Gastos Acesorios','Other Extra Expenses','@E 999,999,999.99','Positivo().and. MaFisRef("NF_DESPESA","VX021",M->VPN_DESACE)',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a despesa acessoria."}
aHelpSpa :=	{"Informe aqui a despesa acessoria."}
aHelpEng :=	{"Informe aqui a despesa acessoria."}
PutHelp('PVPN_DESACE',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','19','VPN_DTHEMI','C',19,0,'Dta./Hr Emis','Dta./Hr Emis','Issue Dt./Hr','Data e hora da emissao','Fecha y hora de emision','Issue date/hour','@!S17',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V',,,'DTOC(DATE()) + " " + TIME()',,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Data da Emissão do Pedido"}
aHelpSpa :=	{"Data da Emissão do Pedido"}
aHelpEng :=	{"Data da Emissão do Pedido"}
PutHelp('PVPN_DTHEMI',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','20','VPN_FORPAG','C',3,0,'Forma Pagto','Forma Pago','Mode of Pay.','Forma de Pagamento','Forma de Pago','Method of Payment','!!!','FG_Seek("SE4","M->VPN_FORPAG",1,.f.,"VPN_DESFPG","E4_DESCRI") .AND. SE4->E4_TIPO <> "A"',X3_USADO_EMUSO,,'SE4',1,X3_RESER,,,,'S','V','R',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe a forma de pagamento."}
aHelpSpa :=	{"Informe a forma de pagamento."}
aHelpEng :=	{"Informe a forma de pagamento."}
PutHelp('PVPN_FORPAG',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','21','VPN_DESFPG','C',15,0,'Descricao','Descr F Pago','Desc Tp Paym','Descricao Forma de Pagto','Descripc Forma de Pago','Descript.Method Payment','@!S15',,X3_USADO_EMUSO,'if(!Inclui,POSICIONE("SE4",1,xFilial("SE4")+VPN->VPN_FORPAG,"E4_DESCRI"),"")',,1,X3_RESER,,,,'S','V','V',,,,,,,,'POSICIONE("SE4",1,xFilial("SE4")+VPN->VPN_FORPAG,"E4_DESCRI")',,,'S',,,'N','N','N',})
aHelpPor :=	{"Descricao da forma de pagamento."}
aHelpSpa :=	{"Descricao da forma de pagamento."}
aHelpEng :=	{"Descricao da forma de pagamento."}
PutHelp('PVPN_DESFPG',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','22','VPN_CODBCO','C',3,0,'Banco','Banco','Bank','Codigo do Banco','Codigo de Banco','Bank Code','@!S3','Vazio().or.FG_StrZero("M->VPN_CODBCO",3,.f.).and.FG_Seek("SA6","M->VPN_CODBCO",1,.f.,"VPN_CODAGE","A6_AGENCIA")',X3_USADO_EMUSO,,'A61',1,X3_RESER,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o numero do banco."}
aHelpSpa :=	{"Informe aqui o numero do banco."}
aHelpEng :=	{"Informe aqui o numero do banco."}
PutHelp('PVPN_CODBCO',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','23','VPN_CODAGE','C',5,0,'Agencia','Agencia','Agency','Agencia','Agencia','Agency','@!S5','FG_Seek("SA6","M->VPN_CODBCO+M->VPN_CODAGE",1,.f.)',X3_USADO_EMUSO,,,1,X3_RESER,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o numero da agencia."}
aHelpSpa :=	{"Informe aqui o numero da agencia."}
aHelpEng :=	{"Informe aqui o numero da agencia."}
PutHelp('PVPN_CODAGE',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','24','VPN_OBSERV','M',47,0,'Observacao','Observacion','Notes','Observacao','Observacion','Notes','@!',,X3_USADO_EMUSO,'E_MSMM(VPN->VPN_OBSMEM,47)',,1,X3_RESER,,,,'S',,'V',,,,,,,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a observacao."}
aHelpSpa :=	{"Informe aqui a observacao."}
aHelpEng :=	{"Informe aqui a observacao."}
PutHelp('PVPN_OBSERV',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','25','VPN_OBSMEM','C',6,0,'Memo-Observ','Memo-Observ','Memo-Note','Memo-Observacao','Memo-Observacion','Memo-Note','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,,,,,,,,,,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a observacao."}
aHelpSpa :=	{"Informe aqui a observacao."}
aHelpEng :=	{"Informe aqui a observacao."}
PutHelp('PVPN_OBSMEM',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPN','26','VPN_STATUS','C',1,0,'Status','Estatus','Status','Status','Estatus','Status','@!','PERTENCE("AFCP")',X3_USADO_EMUSO,'"I"',,1,X3_RESER,,,,'N',,,,,'A=Aberto;F=Fechado;C=Cancelado;P=Parcialmente Atendido','A=Aberto;F=Fechado;C=Cancelado;P=Parcialmente Atendido','A=Aberto;F=Fechado;C=Cancelado;P=Parcialmente Atendido',,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Status do Pedido"}
aHelpSpa :=	{"Status do Pedido"}
aHelpEng :=	{"Status do Pedido"}
PutHelp('PVPN_STATUS',aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VPO','01','VPO_FILIAL','C',FWSizeFilial(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!S2',,X3_USADO_NAOUSADO,,,1,X3_RES,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a filial do pedido."}
aHelpSpa :=	{"Informe aqui a filial do pedido."}
aHelpEng :=	{"Informe aqui a filial do pedido."}
PutHelp('PVPO_FILIAL',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPO','02','VPO_CHASSI','C',25,0,'Chassi','Chasis','Chassis','Numero do Chassi','Numero de Chasis','Chassis Number','@!S25','VX021CHASSI().AND.VX021VNFE()',X3_USADO_EMUSO,,'V11',1,X3_RESER,,,,'S','A','R',X3_OBRIGATR,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o chassi do veiculo."}
aHelpSpa :=	{"Informe aqui o chassi do veiculo."}
aHelpEng :=	{"Informe aqui o chassi do veiculo."}
PutHelp('PVPO_CHASSI',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPO','03','VPO_CHAINT','C',6,0,'Chassi Int','Chasis Int','Int.Chassis','Numero Interno do Chassi','Numero Interno de Chasis','Internal Chassisi Number','@E 999999','FG_Seek("VV1","M->VPO_CHAINT",1,.f.)',X3_USADO_EMUSO,'if(!Inclui,POSICIONE("VV1",1,xFilial("VV1")+VPO->VPO_CHAINT,"VV1_CODMAR"),"")',,1,X3_OBRIGATR,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o chassi interno do veiculo."}
aHelpSpa :=	{"Informe o chassi interno do veiculo."}
aHelpEng :=	{"Informe o chassi interno do veiculo."}
PutHelp('PVPO_CHAINT',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPO','04','VPO_DESMAR','C',30,0,'Marca','Desc. Marca','Brand Descr.','Marca','Descrip de la Marca','Brand Description','@!S30',,X3_USADO_EMUSO,'if(!Inclui,VXA021IBRW(1),"")',,1,X3_RESER,,,,'N','V','V',,,,,,,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Descricao da marca do veiculo."}
aHelpSpa :=	{"Descricao da marca do veiculo."}
aHelpEng :=	{"Descricao da marca do veiculo."}
PutHelp('PVPO_DESMAR',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPO','05','VPO_DESMOD','C',30,0,'Modelo','Desc. Model.','Model descr.','Modelo','Descripcion del modelo','Model description','@!S30',,X3_USADO_EMUSO,'if(!Inclui,VXA021IBRW(3),"")',,1,X3_RESER,,,,'N','V','V',,,,,,,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Descricao do modelo do veiculo."}
aHelpSpa :=	{"Descricao do modelo do veiculo."}
aHelpEng :=	{"Descricao do modelo do veiculo."}
PutHelp('PVPO_DESMOD',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPO','06','VPO_DESCOR','C',30,0,'Descr Cor','Desc. Color','Color descr.','Descricao da Cor','Descripcion del color','Color description','@!S30',,X3_USADO_EMUSO,'if(!Inclui,VXA021IBRW(2),"")',,1,X3_RESER,,,,'N','V','V',,,,,,,,'POSICIONE("VVC",1,xFilial("VVC")+VV1->VV1_CODMAR+VV1->VV1_CORVEI,"VVC_DESCRI")',,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a cor do veiculo."}
aHelpSpa :=	{"Informe aqui a cor do veiculo."}
aHelpEng :=	{"Informe aqui a cor do veiculo."}
PutHelp('PVPO_DESCOR',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPO','07','VPO_PLAVEI','C',10,0,'Placa','Matricula','Plate','Placa do Veiculo','Matricula del vehiculo','Vehicle plate','@!S10',,X3_USADO_EMUSO,'if(!Inclui,VXA021IBRW(4),"")',,1,X3_RESER,,,,'N','V','V',,,,,,,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a placa do veiculo."}
aHelpSpa :=	{"Informe aqui a placa do veiculo."}
aHelpEng :=	{"Informe aqui a placa do veiculo."}
PutHelp('PVPO_PLAVEI',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPO','08','VPO_CODTES','C',3,0,'T.E.S.','T.E.S.','T.I.O.','Tipo de Entrada e Saida','Tipo de Entrada y Salida','Tp. of Inflow and Outflow','999','FG_Seek("SF4","VPO_CODTES",1,.f.).AND.MaFisRef("IT_TES","VX021",M->VPO_CODTES) .AND. M->VPO_CODTES >= "500"',X3_USADO_EMUSO,,'SF4',1,X3_OBRIGATR,,,,'S','A','R',,,,,,,,,,,'S',,,'S','N','N',})
aHelpPor :=	{"Informe aqui o tipo de saida."}
aHelpSpa :=	{"Informe aqui o tipo de saida."}
aHelpEng :=	{"Informe aqui o tipo de saida."}
PutHelp('PVPO_CODTES',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPO','09','VPO_NUMPED','C',10,0,'Transacao','Transaccion','Transaction','Codigo da Transacao','Codigo de Transaccion','Transaction Code','@E9',,X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o numero do pedido."}
aHelpSpa :=	{"Informe aqui o numero do pedido."}
aHelpEng :=	{"Informe aqui o numero do pedido."}
PutHelp('PVPO_NUMPED',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPO','12','VPO_ESTVEI','C',1,0,'Estado Veic','Estado Vehic','Vehic. State','Estado do Veiculo','Estado de Vehiculo','State of Vehicle','@!S1','PERTENCE("01")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,'0=Novo;1=Usado','0=Nuevo;1=Usado','0=New;1=Used',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o estado do veiculo."}
aHelpSpa :=	{"Informe aqui o estado do veiculo."}
aHelpEng :=	{"Informe aqui o estado do veiculo."}
PutHelp('PVPO_ESTVEI',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPO','13','VPO_CODORI','C',1,0,'Origem','Origen','Origin','Codigo da Origem','Codigo de Origen','Code of Origin','@!S1','PERTENCE("019")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V',,,,'0=Fabrica;1=Concessionaria;9=Outros','0=Fabrica;1=Concesionaria;9=Otros','0=Factory;1=Dealer;9=Others',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a origem do veiculo."}
aHelpSpa :=	{"Informe aqui a origem do veiculo."}
aHelpEng :=	{"Informe aqui a origem do veiculo."}
PutHelp('PVPO_CODORI',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPO','17','VPO_VALDES','N',12,2,'Desconto','Descuento','Discount','Vlr do Desconto','Vlr de Descuento','Discount Value','@E 999,999,999.99','MaFisRef("IT_DESCONTO","VX021",M->VPO_VALDES)',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o desconto do veiculo."}
aHelpSpa :=	{"Informe aqui o desconto do veiculo."}
aHelpEng :=	{"Informe aqui o desconto do veiculo."}
PutHelp('PVPO_VALDES',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPO','18','VPO_DESVEI','N',12,2,'Despesa','Despesa','Despesa','Vlr da Despesa','Vlr da Despesa',' ','@E 999,999,999.99','MaFisRef("IT_DESPESA","VX021",M->VPO_DESVEI)',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a despesa do veiculo."}
aHelpSpa :=	{"Informe aqui a despesa do veiculo."}
aHelpEng :=	{"Informe aqui a despesa do veiculo."}
PutHelp('PVPO_DESVEI',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPO','20','VPO_VALMOV','N',12,2,'Vl Movto' ,'Vl Movto' ,'Transac.Vl.','Vlr do Movimento','Vlr de Movimiento','Value of Transaction','@E 999,999,999.99','M->VPO_VALMOV > 0.and.MaFisRef("IT_VALMERC","VX021",M->VPO_VALMOV)',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S',,,X3_OBRIGATR,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor do movimento."}
aHelpSpa :=	{"Informe aqui o valor do movimento."}
aHelpEng :=	{"Informe aqui o valor do movimento."}
PutHelp('PVPO_VALMOV',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPO','22','VPO_VALVDA','N',12,2,'Vl Total Vda','Vl Total Vta','Tot Life Val','Valor da Vda do Veiculo','Valor de Vta de Vehiculo','Vehicle Sale Value','@E 999,999,999.99','M->VPO_VALVEI > 0.and.MaFisRef("IT_TOTAL","VX021",M->VPO_VALVDA)',X3_USADO_EMUSO,'if(!Inclui,POSICIONE("VV1",1,xFilial("VV1")+VPO->VPO_CHAINT,"VV1_SUGVDA"),"")',,1,X3_RESER,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o valor da venda."}
aHelpSpa :=	{"Informe aqui o valor da venda."}
aHelpEng :=	{"Informe aqui o valor da venda."}
PutHelp('PVPO_VALVDA',aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VPO','26','VPO_STATUS','C',1,0,'Status','Estatus','Status','Status','Estatus','Status','@!','PERTENCE("AF")',X3_USADO_EMUSO,'"I"',,1,X3_RESER,,,,'N','V',,,,'A=Aberto;F=Fechado','A=Aberto;F=Fechado','A=Aberto;F=Fechado',,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe aqui o status do pedido."}
aHelpSpa :=	{"Informe aqui o status do pedido."}
aHelpEng :=	{"Informe aqui o status do pedido."}
PutHelp('PVPO_STATUS',aHelpPor,aHelpEng,aHelpSpa,.T.)




aEstrut:= {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO'  ,'X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC','X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID'                                                                     ,'X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}
Aadd(aSX3,{'VVA',,'VVA_DESVEI',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_DESPESA","VX001",M->VVA_DESVEI),.t.)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})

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
If !Empty(cCpoErr)
	MsgStop("Atencao! Ocorreu um erro na criação dos seguintes campos no SX3!"+Chr(13)+chr(10)+cCpoErr)
	return .f.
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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX5 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Static Function OFIAtuSX5()
Local aSX5   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
Local lSX5	 	:= .F.

aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}

// CRIACAO DA TABELA
//aAdd(aSX5,{'  ','00','XX','Tipos de Venda Direta','Tipos de Venda Direta','Tipos de Venda Direta'})

// CRIACAO DOS ITENS DA TABELA
//aAdd(aSX5,{'  ','XX','01','Frotista','Frotista','Frotista' })

if Len(aSX5) == 0
	Return ""
endif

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
±±³Fun‡…o    ³OFIAtuSX6 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Static Function OFIAtuSX6()
Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
	"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

/*
AADD(aSx6,{"  ","MV_XXXXXXX","N",;                              // X6_FIL // X6_VAR // X6_TIPO
		"DESCRICAO LINHA 1                                 ",; // X6_DESCRIC
		"",;                                                   // X6_DSCSPA
		"",;                                                   // X6_DSCENG
		"DESCRICAO LINHA 2                                 ",; // X6_DESC1
		"",;                                                   // X6_DSCSPA1
		"",;                                                   // X6_DSCENG1
		"DESCRICAO LINHA 3                                 ",; // X6_DESC2
		"",;                                                   // X6_DSCSPA2
		"",;                                                   // X6_DSCENG2
		"0",;                                                  // X6_CONTEUD
		"0",;                                                  // X6_CONTSPA
		"0",;                                                  // X6_CONTENG
		"S","S"})                                              // X6_PROPRI // X6_PYME


if Len(aSX6) == 0
	Return ""
Endif

ProcRegua(Len(aSX6))

////// Deletar SX6 antigos //////
aSX6Del := {}
//AADD(aSx6Del,{"  ","MV_NATVEIT"})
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
±±³Fun‡…o    ³OFIAtuSX7 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Static Function OFIAtuSX7()
Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}


//aAdd(aSX7,{"A1_COD_MUN","001","CC2->CC2_MUN","A1_MUN","P","S","CC2",1,"xFilial('CC2')+M->A1_EST+M->A1_COD_MUN","S",""})


if Len(aSX7) == 0
	Return ""
endif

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
Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSXA ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXA                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Static Function OFIAtuSXA()
Local aSXA   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

aEstrut:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}

//AADD(aSXA,{"XXX","1","Dados do Veiculo"           ,"Dados do Veiculo"           ,"Dados do Veiculo"           ,"S"})

if Len(aSXA) == 0
	Return ""
endif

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
±±³Fun‡…o    ³OFIAtuSXB ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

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
//Aadd(aSXB,{'XXXX  ','1','01','DB','Tipos de Pagtos','Tipos de Pagos','Payment Types','VSA'})
//Aadd(aSXB,{'XXXX  ','2','01','01','Tipo','Tipo','Type',''})
//Aadd(aSXB,{'XXXX  ','4','01','01','Tipo','Tipo','Type','VSA_TIPPAG'})
//Aadd(aSXB,{'XXXX  ','4','01','02','','','','VSA_DESPAG'})
//Aadd(aSXB,{'XXXX  ','5','01','','','','','VSA->VSA_TIPPAG'})
//Aadd(aSXB,{'XXXX  ','5','02','','','','','VSA->VSA_DESPAG'})
//Aadd(aSXB,{'XXXX  ','6','01','','','','','VSA_TIPO == "5"'})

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
