#INCLUDE "Protheus.ch"

// X3_USADO
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "			
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"

// X3_RESERV
#DEFINE X3_OBRIGATR "Á€"               // o campo fica obrigatorio
#DEFINE X3_RESER_NUMERICO "øÇ"         // nao deixa alterar a ordem
#DEFINE X3_RESER "þÀ"                  // deixa alterar a ordem
#DEFINE X3_RES	"€€"                    // nao usado  -  nao deve ser usado junto com o X3_USADO_EMUSO
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdOfi94 ³ Autor ³Antonio Carlos Damaceno³ Data ³ 19.04.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Update Atualização das tabelas da Garantia Massey Ferguson ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Siga Concecionarias                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UpdOfi94()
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

lHistorico 	:= MsgYesNo("Deseja efetuar a atualizacao do Dicionario V.Outubro/2009? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionarios e da Base de Dados antes da atualizacao para eventuais falhas de atualizacao !", "Atenção")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualizacao do Dicionario V.Abril/2010"
ACTIVATE 	WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| FISProc(@lEnd,@lOpen)},"Processando","Aguarde , processando preparacao dos arquivos",.F.) ,If(lOpen,Final("Atualizacao efetuada!"),oMainWnd:End())),oMainWnd:End())

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FISProc   ³ Autor ³Eduardo Riera          ³ Data ³01/12/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FisProc(lEnd,lOpen)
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
			//cTexto += FISAtuSX1()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Arquivos...")
			cTexto += FISAtuSX2()   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += FISAtuSX3()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza indices                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando indices...")
			cTexto += FISAtuSIX()			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza tabelas genericas. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//IncProc("Analisando Tabelas...")
			//FISAtuSX5()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os parametros.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//IncProc("Analisando Parametros...")
			//cTexto += FISAtuSX6()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os gatilhos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//IncProc("Analisando Gatilhos...")
		    //	FISAtuSX7()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os folder's de cadastro.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//IncProc("Analisando Folder de Cadastro...")
		    //	FISAtuSXA()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza as consultas padroes.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Consultas Padroes...") //
		    cTexto += FISAtuSXB()				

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
±±³Fun‡…o    ³FISAtuSIX ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FisAtuSIX()
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local aOld      := {}
Local nOld      := 0
Local nI        := 0
Local nJ        := 0
Local cAlias    := ''
Local lDelInd   := .F.
Local cDelInd   := ''

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Indice da Tabela VGG             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

Aadd(aSIX,{'VGG','1','VGG_FILIAL+VGG_NUMOSV+VGG_ANORO+VGG_NUMRO'                                    ,'Numero da OS + Ano da RR + Numero da RR'                                 ,'Numero da OS + Ano da RR + Numero da RR'                              ,'Numero da OS + Ano RR + Numero da RR'                                    ,'S','','','S'})
Aadd(aSIX,{'VG6','6','VG6_FILIAL+VG6_CODMAR+VG6_NUMOSV+VG6_ANORRC+VG6_NUMRRC+VG6_CODITE+VG6_CODSER' ,'Marca + Numero da OS + Ano da RR + Numero da RR + Cod Item + Cod Serviço','Marca + Numero da OS + Ano RR + Numero da RR + Cod Item + Cod Serviço','Marca + Numero da OS + Ano da RR + Numero da RR + Cod Item + Cod Serviço','S','','','S'})
Aadd(aSIX,{'VG8','3','VG8_FILIAL+VG8_NUMOSV+VG8_CODMAR'                                             ,'Numero da OS + Marca'                                                    ,'Numero da OS + Marca'                                                 ,'Numero da OS + Marca'                                                    ,'S','','','S'})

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
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[nI,3]))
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
±±³Fun‡…o    ³FISAtuSX1 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos SX1                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*//*
Static Function FISAtuSX1()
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
±±³Fun‡…o    ³FISAtuSX2 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function FISAtuSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome

aEstrut := {'X2_CHAVE','X2_PATH','X2_ARQUIVO','X2_NOME','X2_NOMESPA','X2_NOMEENG','X2_ROTINA','X2_MODO','X2_DELET','X2_TTS','X2_UNICO','X2_PYME','X2_MODULO'}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela VGG - Escrituracao SPED                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX2,{'VGG','','VGG020','Carta Crédito MF','Carta Crédito MF','Carta Crédito MF','','E',0,'','','N',14})

ProcRegua(Len(aSX2))
dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("VV1")
cPath := SX2->X2_PATH
cNome := cEmpAnt+"0"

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
±±³Fun‡…o    ³FISAtuSX3 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function FISAtuSX3()
Local aSX3      := {}
Local aPHelpPor	:= {}
Local aPHelpEng	:= {}
Local aPHelpSpa	:= {}
Local i         := 0
Local j         := 0
Local lSX3      := .F.
Local cTexto    := ''
Local cAlias    := ''
Local cOrdem    := ""
Local aAlterTb	:= {}
//Estrutura para gravacao dos itens no SX3
aEstrut:= {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO'  ,'X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO' ,'X3_TITSPA' ,'X3_TITENG'   ,'X3_DESCRIC'             ,'X3_DESCSPA'           ,'X3_DESCENG'          ,'X3_PICTURE','X3_VALID'  ,'X3_USADO'   ,'X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV'      ,'X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}
//Aadd(aSX3,{'VGG'      ,'01'      ,'VGG_NUMRO' ,'C'      , 7          ,0           ,'Nr RO '    ,'Nr RO '    ,'Nr RO '      ,'Nr RO '                  ,'Nr RO '               ,'Nr RO '              ,'          ',' '         ,             ,            ,        ,          ,                 ,          ,            ,' '        ,'N'        ,'V'        ,'R'          ,            ,            ,         ,            ,            ,            ,          ,           ,           ,           ,         ,            ,           ,'N'        ,'N'         ,'N'        ,         })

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
//ALTERACOES NA VG6 - FNC 8553 - BOBY
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VG6_NUMRRC")
	If SX3->X3_VALID == 'FG_Strzero("M->VG6_NUMRRC",7,.F.).and. FS_RRACHEI() .and. (M->VG6_NUMRRC==VG4->VG4_NUMERO)'
		RecLock("SX3", .F. )
		SX3->X3_VALID := 'FG_Strzero("M->VG6_NUMRRC",7,.F.).and. IIF(FUNNAME()=="OFIGM060()",M->VG6_NUMRRC==VG4->VG4_NUMERO,NaoVazio())'
		MsUnlock()
	EndIf
EndIf
//ALTERACOES NA VG8
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VG8_NUMOSV")
	RecLock("SX3", .F. )
	SX3->X3_F3 := 'VO1070'
	MsUnlock()
EndIf		

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VG8_PORAPC")
	RecLock("SX3", .F. )
	SX3->X3_USADO  := X3_USADO_NAOUSADO
	SX3->X3_RESERV := X3_RES
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf		
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VG8_VLRAPC")
	RecLock("SX3", .F. )
	SX3->X3_USADO  := X3_USADO_NAOUSADO
	SX3->X3_RESERV := X3_RES
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf		

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VG8_VLPVLA")
	RecLock("SX3", .F. )
	SX3->X3_USADO  := X3_USADO_NAOUSADO
	SX3->X3_RESERV := X3_RES
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf		

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VG8_VLKMCA")
	RecLock("SX3", .F. )
	SX3->X3_USADO  := X3_USADO_NAOUSADO
	SX3->X3_RESERV := X3_RES
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf		

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VG8_VLRSET")
	RecLock("SX3", .F. )
	SX3->X3_USADO  := X3_USADO_NAOUSADO
	SX3->X3_RESERV := X3_RES
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf		

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VG8_TTPKST")
	RecLock("SX3", .F. )
	SX3->X3_USADO  := X3_USADO_NAOUSADO
	SX3->X3_RESERV := X3_RES
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf		

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VG8_VLDACE")
	RecLock("SX3", .F. )
	SX3->X3_USADO  := X3_USADO_NAOUSADO
	SX3->X3_RESERV := X3_RES
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf		

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VG8_VLMOCC")
	RecLock("SX3", .F. )
	SX3->X3_USADO  := X3_USADO_NAOUSADO
	SX3->X3_RESERV := X3_RES
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf		

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VG8_VLPECC")
	RecLock("SX3", .F. )
	SX3->X3_USADO  := X3_USADO_NAOUSADO
	SX3->X3_RESERV := X3_RES
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf		

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VG8_POAPCC")
	RecLock("SX3", .F. )
	SX3->X3_USADO  := X3_USADO_NAOUSADO
	SX3->X3_RESERV := X3_RES
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf		

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VG8_VRAPCC")
	RecLock("SX3", .F. )
	SX3->X3_USADO  := X3_USADO_NAOUSADO
	SX3->X3_RESERV := X3_RES
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf		

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VG8_VPVLAC")
	RecLock("SX3", .F. )
	SX3->X3_USADO  := X3_USADO_NAOUSADO
	SX3->X3_RESERV := X3_RES
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf		

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VG8_VKMCAC")
	RecLock("SX3", .F. )
	SX3->X3_USADO  := X3_USADO_NAOUSADO
	SX3->X3_RESERV := X3_RES
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf		

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VG8_VRSETC")
	RecLock("SX3", .F. )
	SX3->X3_USADO  := X3_USADO_NAOUSADO
	SX3->X3_RESERV := X3_RES
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf		

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VG8_TPKSTC")
	RecLock("SX3", .F. )
	SX3->X3_USADO  := X3_USADO_NAOUSADO
	SX3->X3_RESERV := X3_RES
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf		

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VG8_CACREC")
	RecLock("SX3", .F. )
	SX3->X3_USADO  := X3_USADO_NAOUSADO
	SX3->X3_RESERV := X3_RES
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf		

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VG8_REGACO")
	RecLock("SX3", .F. )
	SX3->X3_USADO  := X3_USADO_NAOUSADO
	SX3->X3_RESERV := X3_RES
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf		
//ALTERACOES NA VGG
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VGG_VRAPCC")
	RecLock("SX3", .F. )
	SX3->X3_VALID   := ' ' 
	SX3->X3_VISUAL  := 'V'
	SX3->X3_RELACAO := 'IIF(!INCLUI,((VGG->VGG_VLPECC*VGG->VGG_POAPCC)/100),0)'
	SX3->X3_INIBRW  := '(VGG->VGG_VLPECC*VGG->VGG_POAPCC)/100'
	MsUnlock()
EndIf		           

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VGG_POAPCC")
	RecLock("SX3", .F. )
	SX3->X3_TAMANHO := 6
	SX3->X3_VALID   := 'FG_CCVALOR() ' 
	MsUnlock()
EndIf		           

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VGG_TPKSTC")
	RecLock("SX3", .F. )
	SX3->X3_RELACAO := 'IIF(!INCLUI,(VGG->VGG_VLMOCC+(VGG->VGG_VLPECC+VGG->VGG_VRAPCC)+VGG->VGG_VKMCAC+VGG->VGG_VRSETC),0)'
	SX3->X3_INIBRW  := 'VGG->VGG_VLMOCC+VGG->VGG_VLPECC+VGG->VGG_VRAPCC+VGG->VGG_VKMCAC+VGG->VGG_VRSETC'
	MsUnlock()
EndIf		           

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VGG_VLMOCC")
	RecLock("SX3", .F. )
	SX3->X3_VALID := 'FG_CCVALOR() ' 
	MsUnlock()
EndIf		           

	
If (cPaisLoc == "BRA")

	//TABELA VGG
	Aadd(aSX3,{'VGG','01','VGG_FILIAL','C', 2,0,'Filial'    ,'Sucursal'  ,'Branch'    ,'Filial do Sistema'        ,'Sucursal'                 ,'Branch of the System'     ,'@!'             ,' '                                   ,X3_USADO_NAOUSADO ,' '                                                                                                  ,'',1,X3_RES    ,'','','S','N','A','R','','','','','','','',''                                                                                ,'','','S','','','N','N','N',''})
	Aadd(aSX3,{'VGG','02','VGG_NUMRO' ,'C', 7,0,'Nr RO '    ,'Nr RO '    ,'Nr RO '    ,'Nr RO '                   ,'Nr RO '                   ,'Nr RO '                   ,'               ',' '                                   ,X3_USADO_EMUSO    ,' '                                                                                                  ,'',1,X3_RESER  ,'','',' ','S','V','R','','','','','','','',''                                                                                ,'','','S','','','N','N','N',''})
	Aadd(aSX3,{'VGG','03','VGG_ANORO' ,'C', 4,0,'Ano RO'    ,'Ano RO'    ,'Ano RO'    ,'Ano RO'                   ,'Ano RO'                   ,'Ano RO'                   ,'               ',' '                                   ,X3_USADO_EMUSO    ,' '                                                                                                  ,'',1,X3_RESER  ,'','',' ','S','V','R','','','','','','','',''                                                                                ,'','','S','','','N','N','N',''})
	Aadd(aSX3,{'VGG','04','VGG_NUMOSV','C', 8,0,'Nr OS '    ,'Nr OS '    ,'Nr OS '    ,'Nr OS '                   ,'Nr OS '                   ,'Nr OS '                   ,'               ',' '                                   ,X3_USADO_EMUSO    ,' '                                                                                                  ,'',1,X3_RESER  ,'','',' ','N','V','R','','','','','','','',''                                                                                ,'','','S','','','N','N','N',''})
	Aadd(aSX3,{'VGG','05','VGG_CACREC','N',10,0,'Carta Cred','Carta Cred','Carta Cred','Nr da Carta de Crédito   ','Nr da Carta de Crédito   ','Nr da Carta de Crédito   ','@E 9999999999'  ,' '                                   ,X3_USADO_EMUSO    ,' '                                                                                                  ,'',1,X3_RESER  ,'','',' ','S','A','R','','','','','','','',''                                                                                ,'','','S','','','N','N','N',''})
	Aadd(aSX3,{'VGG','06','VGG_VLMOCC','N',12,2,'Mão Obra  ','Mão Obra  ','Mão Obra  ','Vl MObra CC(T rep x VrHr)','Vl MObra CC(T rep x VrHr)','Vl MObra CC(T rep x VrHr)','@E 9,999,999.99','FG_CCVALOR()'                        ,X3_USADO_EMUSO    ,' '                                                                                                  ,'',1,X3_RESER  ,'','',' ','S','A','R','','','','','','','',''                                                                                ,'','','S','','','N','N','N',''})
	Aadd(aSX3,{'VGG','07','VGG_VLPECC','N',12,2,'Peça      ','Peça      ','Peça      ','Valor Peça CC            ','Valor Peça CC            ','Valor Peça CC            ','@E 9,999,999.99','FG_CCVALOR()'                        ,X3_USADO_EMUSO    ,' '                                                                                                  ,'',1,X3_RESER  ,'','',' ','S','A','R','','','','','','','',''                                                                                ,'','','S','','','N','N','N',''})
	Aadd(aSX3,{'VGG','08','VGG_POAPCC','N', 6,2,'% Ad Peça ','% Ad Peça ','% Ad Peça ','% Adicionada Vlr Peça CC ','% Adicionada Vlr Peça CC ','% Adicionada Vlr Peça CC ','@E 9,999,999.99','FG_CCVALOR()'                        ,X3_USADO_EMUSO    ,' '                                                                                                  ,'',1,X3_RESER  ,'','',' ','S','A','R','','','','','','','',''                                                                                ,'','','S','','','N','N','N',''})
	Aadd(aSX3,{'VGG','09','VGG_VRAPCC','N',12,2,'Ad Peça   ','Ad Peça   ','Ad Peça   ','Vlr adicional Peça CC    ','Vlr adicional Peça CC    ','Vlr adicional Peça CC    ','@E 9,999,999.99',' '                                   ,X3_USADO_EMUSO    ,'IIF(!INCLUI,((VGG->VGG_VLPECC*VGG->VGG_POAPCC)/100),0)'                                             ,'',1,X3_RESER  ,'','',' ','S','V','R','','','','','','','','(VGG->VGG_VLPECC*VGG->VGG_POAPCC)/100'                                           ,'','','S','','','N','N','N',''})
	Aadd(aSX3,{'VGG','10','VGG_VPVLAC','N',12,2,'Tot Peça  ','Tot Peça  ','Tot Peça  ','Vlr Peça + Vlr Adicio. CC','Vlr Peça + Vlr Adicio. CC','Vlr Peça + Vlr Adicio. CC','@E 9,999,999.99',' '                                   ,X3_USADO_EMUSO    ,'IIF(!INCLUI,(VGG->VGG_VLPECC+VGG->VGG_VRAPCC),0)'                                                   ,'',1,X3_RESER  ,'','',' ','S','V','V','','','','','','','','(VGG->VGG_VLPECC+VGG->VGG_VRAPCC)'                                               ,'','','S','','','N','N','N',''})
	Aadd(aSX3,{'VGG','11','VGG_VKMCAC','N',12,2,'Valor Km  ','Valor Km  ','Valor Km  ','Vlr Km cobrados p/aten CC','Vlr Km cobrados p/aten CC','Vlr Km cobrados p/aten CC','@E 9,999,999.99','FG_CCVALOR()'                        ,X3_USADO_EMUSO    ,' '                                                                                                  ,'',1,X3_RESER  ,'','',' ','S','A','R','','','','','','','',''                                                                                ,'','','S','','','N','N','N',''})
	Aadd(aSX3,{'VGG','12','VGG_VRSETC','N',12,2,'Serv 3o   ','Serv 3o   ','Serv 3o   ','Vlr Serviço de TerceiroCC','Vlr Serviço de TerceiroCC','Vlr Serviço de TerceiroCC','@E 9,999,999.99','FG_CCVALOR()'                        ,X3_USADO_EMUSO    ,' '                                                                                                  ,'',1,X3_RESER  ,'','',' ','S','A','R','','','','','','','',''                                                                                ,'','','S','','','N','N','N',''})
	Aadd(aSX3,{'VGG','13','VGG_TPKSTC','N',12,2,'Total     ','Total     ','Total     ','Tot Peça + Km +Serv 3o CC','Tot Peça + Km +Serv 3o CC','Tot Peça + Km +Serv 3o CC','@E 9,999,999.99',' '                                   ,X3_USADO_EMUSO    ,'IIF(!INCLUI,(VGG->VGG_VLMOCC+(VGG->VGG_VLPECC+VGG->VGG_VRAPCC)+VGG->VGG_VKMCAC+VGG->VGG_VRSETC),0)' ,'',1,X3_RESER  ,'','',' ','S','V','V','','','','','','','','VGG->VGG_VLMOCC+VGG->VGG_VLPECC+VGG->VGG_VRAPCC+VGG->VGG_VKMCAC+VGG->VGG_VRSETC' ,'','','S','','','N','N','N',''})

	aPHelpPor :={"Informe a Filial ","Garantia MF"}
	aPHelpSpa :={"Informe a Filial ","Garantia MF"}
	aPHelpEng :={"Informe a Filial ","Garantia MF"}
	PutHelp('PVGG_FILIAL',aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

	aPHelpPor :={"Informe a RO ","Garantia MF"}
	aPHelpSpa :={"Informe a RO ","Garantia MF"}
	aPHelpEng :={"Informe a RO ","Garantia MF"}
	PutHelp('PVGG_NUMRO',aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

	aPHelpPor :={"Informe a Ano da RO ","Garantia MF"}
	aPHelpSpa :={"Informe a Ano da RO ","Garantia MF"}
	aPHelpEng :={"Informe a Ano da RO ","Garantia MF"}
	PutHelp('PVGG_ANORO',aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

	aPHelpPor :={"Informe o número da OS","Garantia MF"}
	aPHelpSpa :={"Informe o número da OS","Garantia MF"}
	aPHelpEng :={"Informe o número da OS","Garantia MF"}
	PutHelp('PVGG_NUMOSV',aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

	aPHelpPor :={"Informe o Nr da Carta de Crédito"}
	aPHelpSpa :={"Informe o Nr da Carta de Crédito"}
	aPHelpEng :={"Informe o Nr da Carta de Crédito"}
	PutHelp('PVGG_CACREC',aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	aPHelpPor :={"Informe Vl MObra CC","(Tpo reparo x Vlr Hr)"}
	aPHelpSpa :={"Informe Vl MObra CC","(Tpo reparo x Vlr Hr)"}
	aPHelpEng :={"Informe Vl MObra CC","(Tpo reparo x Vlr Hr)"}
	PutHelp('PVGG_VLMOCC',aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 
	                              
	aPHelpPor :={"Informe o Valor Peça CC"}
	aPHelpSpa :={"Informe o Valor Peça CC"}
	aPHelpEng :={"Informe o Valor Peça CC"}
	PutHelp('PVGG_VLPECC',aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 
	
	aPHelpPor :={"Informe a % Adicionada Vlr Peça CC"}
	aPHelpSpa :={"Informe a % Adicionada Vlr Peça CC"}
	aPHelpEng :={"Informe a % Adicionada Vlr Peça CC"}
	PutHelp('PVGG_POAPCC',aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	aPHelpPor :={"Informe o Vlr adicional Peça CC"}
	aPHelpSpa :={"Informe o Vlr adicional Peça CC"}
	aPHelpEng :={"Informe o Vlr adicional Peça CC"}
	PutHelp('PVGG_VRAPCC',aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	aPHelpPor :={"Informe o Vlr Total da Peça CC","Vlr Peça + Vlr Adicion."}
	aPHelpSpa :={"Informe o Vlr Total da Peça CC","Vlr Peça + Vlr Adicion."}
	aPHelpEng :={"Informe o Vlr Total da Peça CC","Vlr Peça + Vlr Adicion."}
	PutHelp('PVGG_VPVLAC',aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 
	
	aPHelpPor :={"Informe o Vlr Km cobrados p/aten CC"}
	aPHelpSpa :={"Informe o Vlr Km cobrados p/aten CC"}
	aPHelpEng :={"Informe o Vlr Km cobrados p/aten CC"}
	PutHelp('PVGG_VKMCAC',aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	aPHelpPor :={"Informe o Vlr Serviço de TerceiroCC"}
	aPHelpSpa :={"Informe o Vlr Serviço de TerceiroCC"}
	aPHelpEng :={"Informe o Vlr Serviço de TerceiroCC"}
	PutHelp('PVGG_VRSETC',aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	aPHelpPor :={"Informe o Tot Peça + Km +Serv 3o CC"}
	aPHelpSpa :={"Informe o Tot Peça + Km +Serv 3o CC"}
	aPHelpEng :={"Informe o Tot Peça + Km +Serv 3o CC"}
	PutHelp('PVGG_TPKSTC',aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
EndIf
     /*
If FindFunction("CpyFieldSB")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ - Alteracoes da tabela SBZ -                                                ³
	//³Funcao cria os campos do SBZ com base na estrutura do campo de origem no SB1 ³
	//³Definicao no arquivo FISXFUN                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CpyFieldSB(@aSx3)
EndIf
   */
ProcRegua(Len(aSX3))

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica entre os campos que nao sao novos, quais tiveram alteracao de tamanho         ³
//³O parametro passado em aAlterTb é o nome da tabela que contem o campo que foi alterado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i:= 1 to len(aAlterTb)
	If !(aAlterTb[i]$cAlias)
		lSX3 := .T.
		cAlias += aAlterTb[i]+"/"
		aAdd(aArqUpd,aAlterTb[i])
	EndIf
Next i

FS_ALTORDX3(cAlias)

If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FISAtuSX5 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ /*
Static Function FISAtuSX5()
Local aSX5   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
Local lSX5	 	:= .F.
Local cFilX5	:= xFilial("SX5")

aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Situacao tributaria de PIS/COF                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSx5,{cFilX5,'SX','01','OPERACAO TRIBUTAVEL (ALIQUOTA NORMAL)','OPERACAO TRIBUTAVEL (ALIQUOTA NORMAL)','OPERACAO TRIBUTAVEL (ALIQUOTA NORMAL)'})
AADD(aSx5,{cFilX5,'SX','02','OPERACAO TRIBUTAVEL (ALIQUOTA DIFERENCIADA)','OPERACAO TRIBUTAVEL (ALIQUOTA DIFERENCIADA)','OPERACAO TRIBUTAVEL (ALIQUOTA DIFERENCIADA)'})
AADD(aSx5,{cFilX5,'SX','03','OPERACAO TRIBUTAVEL (ALIQUOTA POR UNIDADE DE PRODUTO)','OPERACAO TRIBUTAVEL (ALIQUOTA POR UNIDADE DE PRODUTO)','OPERACAO TRIBUTAVEL (ALIQUOTA POR UNIDADE DE PRODUTO)'})
AADD(aSx5,{cFilX5,'SX','04','OPERACAO TRIBUTAVEL (TRIBUTACAO MONOFASICA)','OPERACAO TRIBUTAVEL (TRIBUTACAO MONOFASICA)','OPERACAO TRIBUTAVEL (TRIBUTACAO MONOFASICA)'})
AADD(aSx5,{cFilX5,'SX','05','OPERACAO TRIBUTAVEL (SUBSTITUICAO TRIBUTARIA)','OPERACAO TRIBUTAVEL (SUBSTITUICAO TRIBUTARIA)','OPERACAO TRIBUTAVEL (SUBSTITUICAO TRIBUTARIA)'})
AADD(aSx5,{cFilX5,'SX','06','OPERACAO TRIBUTAVEL (ALIQUOTA ZERO)','OPERACAO TRIBUTAVEL (ALIQUOTA ZERO)','OPERACAO TRIBUTAVEL (ALIQUOTA ZERO)'})
AADD(aSx5,{cFilX5,'SX','07','OPERACAO ISENTA DE CONTRIBUICAO','OPERACAO ISENTA DE CONTRIBUICAO','OPERACAO ISENTA DE CONTRIBUICAO'})
AADD(aSx5,{cFilX5,'SX','08','OPERACAO SEM INCIDENCIA DA CONTRIBUICAO','OPERACAO SEM INCIDENCIA DA CONTRIBUICAO','OPERACAO SEM INCIDENCIA DA CONTRIBUICAO'})
AADD(aSx5,{cFilX5,'SX','09','OPERACAO COM SUSPENSAO DA CONTRIBUICAO','OPERACAO COM SUSPENSAO DA CONTRIBUICAO','OPERACAO COM SUSPENSAO DA CONTRIBUICAO'})
AADD(aSx5,{cFilX5,'SX','99','OUTRAS OPERACOES','OUTRAS OPERACOES','OUTRAS OPERACOES'})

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
  */
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FISAtuSX6 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/     /*
Static Function FISAtuSX6()
Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
	"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Mapas de Produtos Quimicos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSx6,{"  ","MV_MAPIV","C",;
				"Campo SB5 que indica se o produto faz parte da lis",;
				"Campo SB5 que indica se o produto faz parte da lis",;
                "Campo SB5 que indica se o produto faz parte da lis",;
                "ta IV (Portaria 1274/2003), devendo gerar apenas  ",;
                "ta IV (Portaria 1274/2003), devendo gerar apenas  ",;
                "ta IV (Portaria 1274/2003), devendo gerar apenas  ",;
                "informacoes de exportacao/reexportacao no Mapas.  ",;
                "informacoes de exportacao/reexportacao no Mapas.  ",;
                "informacoes de exportacao/reexportacao no Mapas.  ",;
                "",;
                "",;
                "",;
                "S","S"})


ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)

For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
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
 */
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FISAtuSX7 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
 /*
Static Function FISAtuSX7()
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
±±³Fun‡…o    ³FISAtuSXA ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXA                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/      /*
Static Function FISAtuSXA()
Local aSXA   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

aEstrut:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}

AADD(aSXA,{"SBZ","2","Fiscal","Fiscal","Fiscal","S"})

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
*/
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FISAtuSXB ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FISAtuSXB()
Local aSXB   	:= {}
Local aEstrut	:= {}
Local cAlias	:= "" 
Local cTexto	:= ""
Local i      	:= 0
Local j      	:= 0
Local lSXB		:= .F.

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

// Controle de Selos 
//Tipo 1 - Cabeçalho e Tabela 
Aadd(aSXB,{'VO1070','1','01','DB','Ordem de Servico' ,'Ordem de Servico' ,'Ordem de Servico' ,'VO1'      })
//Tipo 2 - Campos da pesquisa
Aadd(aSXB,{'VO1070','2','01','01','Ordem de Servico' ,'Ordem de Servico' ,'Ordem de Servico' ,''         })
Aadd(aSXB,{'VO1070','2','02','05','Data da Abertura' ,'Data da Abertura' ,'Data da Abertura' ,''         })
Aadd(aSXB,{'VO1070','2','03','06','Placa do Veiculo' ,'Placa do Veiculo' ,'Placa do Veiculo' ,''         })
Aadd(aSXB,{'VO1070','2','04','08','Chassi do Veiculo','Chassi do Veiculo','Chassi do Veiculo',''         })
//Tipo 3 - Deixa incluir um novo
//Tipo 4 - Campos do Browse
Aadd(aSXB,{'VO1070','4','01','01','Ordem de Servico' ,'Ordem de Servico' ,'Ordem de Servico' ,'VO1_NUMOSV'})
Aadd(aSXB,{'VO1070','4','01','02','Data da Abertura' ,'Data da Abertura' ,'Data da Abertura' ,'VO1_DATABE'})
Aadd(aSXB,{'VO1070','4','01','03','Marca do Veiculo' ,'Marca do Veiculo' ,'Marca do Veiculo' ,'VO1_CODMAR'})
Aadd(aSXB,{'VO1070','4','01','04','Placa do Veiculo' ,'Placa do Veiculo' ,'Placa do Veiculo' ,'VO1_PLAVEI'})
Aadd(aSXB,{'VO1070','4','01','05','Chassi do Veiculo','Chassi do Veiculo','Chassi do Veiculo','VO1_CHASSI'})
Aadd(aSXB,{'VO1070','4','02','01','Ordem de Servico' ,'Ordem de Servico' ,'Ordem de Servico' ,'VO1_NUMOSV'})
Aadd(aSXB,{'VO1070','4','02','02','Data da Abertura' ,'Data da Abertura' ,'Data da Abertura' ,'VO1_DATABE'})
Aadd(aSXB,{'VO1070','4','02','03','Marca do Veiculo' ,'Marca do Veiculo' ,'Marca do Veiculo' ,'VO1_CODMAR'})
Aadd(aSXB,{'VO1070','4','02','04','Placa do Veiculo' ,'Placa do Veiculo' ,'Placa do Veiculo' ,'VO1_PLAVEI'})
Aadd(aSXB,{'VO1070','4','02','05','Chassi do Veiculo','Chassi do Veiculo','Chassi do Veiculo','VO1_CHASSI'})
Aadd(aSXB,{'VO1070','4','03','01','Ordem de Servico' ,'Ordem de Servico' ,'Ordem de Servico' ,'VO1_NUMOSV'})
Aadd(aSXB,{'VO1070','4','03','02','Data da Abertura' ,'Data da Abertura' ,'Data da Abertura' ,'VO1_DATABE'})
Aadd(aSXB,{'VO1070','4','03','03','Marca do Veiculo' ,'Marca do Veiculo' ,'Marca do Veiculo' ,'VO1_CODMAR'})
Aadd(aSXB,{'VO1070','4','03','04','Placa do Veiculo' ,'Placa do Veiculo' ,'Placa do Veiculo' ,'VO1_PLAVEI'})
Aadd(aSXB,{'VO1070','4','03','05','Chassi do Veiculo','Chassi do Veiculo','Chassi do Veiculo','VO1_CHASSI'})
Aadd(aSXB,{'VO1070','4','04','01','Ordem de Servico' ,'Ordem de Servico' ,'Ordem de Servico' ,'VO1_NUMOSV'})
Aadd(aSXB,{'VO1070','4','04','02','Data da Abertura' ,'Data da Abertura' ,'Data da Abertura' ,'VO1_DATABE'})
Aadd(aSXB,{'VO1070','4','04','03','Marca do Veiculo' ,'Marca do Veiculo' ,'Marca do Veiculo' ,'VO1_CODMAR'})
Aadd(aSXB,{'VO1070','4','04','04','Placa do Veiculo' ,'Placa do Veiculo' ,'Placa do Veiculo' ,'VO1_PLAVEI'})
Aadd(aSXB,{'VO1070','4','04','05','Chassi do Veiculo','Chassi do Veiculo','Chassi do Veiculo','VO1_CHASSI'})
//Tipo 5 - Retorno
Aadd(aSXB,{'VO1070','5','01',''  ,''                 ,''                 ,''                 ,'VO1->VO1_NUMOSV'})
// Tipo 6 - Filtro
Aadd(aSXB,{'VO1070','6','01',''  ,''                 ,''                 ,''                 ,'OFIG70()'       })

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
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
Return cProxOrdem  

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
                        