#INCLUDE "Protheus.ch" 

// X3_USADO
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "			
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"

// X3_RESERV
#DEFINE X3_OBRIGATR "Á€"               // o campo fica obrigatorio
#DEFINE X3_RESER_NUMERICO "øÇ"         // nao deixa alterar a ordem
#DEFINE X3_RESER "þÀ"                  // deixa alterar a ordem
#DEFINE X3_RES	"€€"                    // nao usado  -  nao deve ser usado junto com o X3_USADO_EMUSO
      
/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdOFIB6  ³ Autor ³Antonio Carlos Damaceno³ Data ³ 30/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Alterar campos Tabelas (VS1/VO3)  Modulos,Help,Nivel       ³±±
±±³          ³  (p11)         estão diferentes da P10                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Siga Oficina                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdOFIB6() // Para maiores detalhes sobre a utlizacao deste fonte leia o boletim
						 // "Inclusao de SubFaixas na Tabela de Frete, Tarifa e Ajuste de Tabelas".
cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo("Deseja efetuar a atualizacao do Dicionario? Esta rotina deve ser utilizada em modo exclusivo! Faca um backup dos dicionarios e da Base de Dados antes da atualizacao para eventuais falhas de atualizacao!", "Atencao")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualizacao do Dicionario"

ACTIVATE WINDOW oMainWnd ON INIT If(lHistorico,(Processa({|lEnd| OFIProc(@lEnd)},"Processando","Aguarde , processando preparacao dos arquivos",.F.) , Final("Atualizacao efetuada!")),oMainWnd:End())
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIProc   ³ Autor ³                       ³ Data ³30/06/10  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFICINA                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OFIProc(lEnd)
Local cTexto    := ''
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

ProcRegua(1)
IncProc("Verificando integridade dos dicionarios....")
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
			nModulo := 14 //SIGAOFI
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(11)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//			IncProc("Analisando Dicionario de Arquivos...")
//			OFIAtuSX2()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//			IncProc("Analisando Perguntes...")
//			OFIAtuSX1()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Parametros...")
			OFIAtuSX6()   
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o help.               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
//			IncProc("Analisando Help...")		
//			AjustaHelp()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Consultas...")
			OFIAtuSXB()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += OFIAtuSX3()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//			IncProc("Analisando Indices...")
//			OfiAtuSIX()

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


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX3 ³ Autor ³Antonio Carlos Damaceno³ Data ³ 30/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
// €€€€€€€€€€€€€€   //todos os modulos
// €€€€€€€€€€€€€€€  //nenhum modulo
// €‰€€€‚€€€€€€€€€  //so os modulos de concessionaria

Static Function OFIAtuSX3()
Local aSX3    := {}
Local aEstrut := {}
Local ni      := 0
Local lSX3	  := .F.
Local cTexto  := ''
Local cAlias  := '' 
Local j		  := 1

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VS1_TIPORC")
	RecLock("SX3", .F. )
	SX3->X3_CBOX    := '1=Orcamento Pecas;2=Orcamento Oficina'
	SX3->X3_CBOXSPA := '1=Orcamento Pecas;2=Orcamento Oficina'
	SX3->X3_CBOXENG := '1=Orcamento Pecas;2=Orcamento Oficina'
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VO3_CODINC")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	SX3->X3_PICTURE := '@!S30'
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VO3_DESINC")
	RecLock("SX3", .F. ) //FG_Seek(cAlias,Chv_,Ord_,Sss_,cCpoDest,cCpoOrig)
	SX3->X3_USADO := X3_USADO_EMUSO
	SX3->X3_INIBRW :='(VST->(DBSEEK(xFILIAL("VST")+"2"+VO3->VO3_NUMOSV+VO3->VO3_SEQINC)),VST_DESINC)'
//'POSICIONE("VST",1,XFILIAL("VST")+"2"+VO3->VO3_NUMOSV+VO3->VO3_SEQINC,"VST_DESINC")'
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VO3_GRUINC")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VO3_SEQINC")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VO4_DESINC")
	RecLock("SX3", .F. )
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VO4_GRUINC")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VO4_CODINC")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VO4_SEQINC")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSJ_CODINC")
	RecLock("SX3", .F. )
	SX3->X3_PICTURE := '@!S30'
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSJ_DESINC")
	RecLock("SX3", .F. )
	SX3->X3_INIBRW := '(VST->(DBSEEK(xFILIAL("VST")+"1"+VSJ->VSJ_NUMOSV+VSJ->VSJ_SEQINC)),VST_DESINC)'
//	SX3->X3_INIBRW := 'POSICIONE("VST",1,xFilial("VST")+"1"+VSJ->VSJ_NUMORC+VSJ->VSJ_SEQINC,"VST_DESINC")'
	SX3->X3_BROWSE := 'S'
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSJ_GRUINC")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSJ_SEQINC")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSL_CODMAR")
	RecLock("SX3", .F. )
	SX3->X3_VALID := 'FG_Seek("VE1","M->VSL_CODMAR",1,.F.,"VSL_DESMAR","VE1_DESMAR").and.FG_EK("VSL")'
	MsUnlock()
EndIf
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSK_CODMAR")
	RecLock("SX3", .F. )
	SX3->X3_VALID := 'FG_EK("VSK").And.FG_Seek("VE1","M->VSK_CODMAR",1,.F.,"VSK_DESMAR","VE1_DESMAR")'
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSL_CODGRU")
	RecLock("SX3", .F. )
	SX3->X3_VALID := 'FG_EK("VSK")'
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSL_TIPO")
	RecLock("SX3", .F. )
	SX3->X3_RELACAO := '"1"'
	MsUnlock()
EndIf
     
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSL_TIPTSV")
	RecLock("SX3", .F. )
	SX3->X3_TAMANHO := 4
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSL_TEMPAD")
	RecLock("SX3", .F. )
	SX3->X3_VALID := ' '
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSL_APROVA")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_NAOUSADO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSL_DESGRU")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSL_CODINC")
	RecLock("SX3", .F. )
	SX3->X3_RESERV := X3_OBRIGATR
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSL_DESINC")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSL_TIPO")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf
                   
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSL_TIPTSV")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf
                     
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSL_TEMPAD")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf
                     
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSL_KILOME")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSL_KILFIN")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSL_PERINI")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSL_PERFIN")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSL_TPCONC")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSL_TPFABR")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VSL_TPOUTR")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VAJ_CODINC")
	RecLock("SX3", .F. )
	SX3->X3_PICTURE := '@!S30'
	SX3->X3_USADO   := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VAJ_CODMOD")
	RecLock("SX3", .F. )
	SX3->X3_VALID := 'ExistCpo("VV2",M->VSL_CODMAR+M->VAJ_CODMOD,1)'
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VAJ_GRUSER")
	RecLock("SX3", .F. )
	SX3->X3_RESERV := X3_RES
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VAJ_TSCONC")
	RecLock("SX3", .F. )
	SX3->X3_NIVEL  := 1
	SX3->X3_BROWSE := 'S'
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VAJ_TSFABR")
	RecLock("SX3", .F. )
	SX3->X3_NIVEL  := 1
	SX3->X3_BROWSE := 'S'
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VAJ_TSOUTR")
	RecLock("SX3", .F. )
	SX3->X3_NIVEL  := 1
	SX3->X3_BROWSE := 'S'
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VAJ_CODGRU")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VAJ_TIPSER")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VST_CODIGO")
	RecLock("SX3", .F. )
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VST_CODMAR")
	RecLock("SX3", .F. )
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VST_SEQINC")
	RecLock("SX3", .F. )
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VST_GRUINC")
	RecLock("SX3", .F. )
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VST_FILIAL")
	RecLock("SX3", .F. )
	SX3->X3_PICTURE := '@!'
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VST_CODINC")
	RecLock("SX3", .F. )
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VST_DESINC")
	RecLock("SX3", .F. )
	SX3->X3_BROWSE := 'N'
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VS3_SEQUEN")
	RecLock("SX3", .F. )
	SX3->X3_WHEN := 'GetMv("MV_SEQORC")'
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VS3_GRUINC")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VS3_CODINC")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VS3_SEQINC")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VS3_DESINC")
	RecLock("SX3", .F. )
	SX3->X3_USADO   := X3_USADO_EMUSO
	SX3->X3_BROWSE  := 'S'
	SX3->X3_PICTURE := '@!S30'
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VS3_KEYALT")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf
 
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VS4_DESINC")
	RecLock("SX3", .F. )
	SX3->X3_BROWSE := 'S'
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VS4_SEQUEN")
	RecLock("SX3", .F. )
	SX3->X3_WHEN := 'GetMv("MV_SEQORC")'
	SX3->X3_VALID:= ' '
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VS4_GRUINC")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VS4_CODINC")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VS4_SEQINC")
	RecLock("SX3", .F. )
	SX3->X3_USADO := X3_USADO_EMUSO
	MsUnlock()
EndIf

aEstrut:= {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO','X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO'      ,'X3_TITSPA'    ,'X3_TITENG'    ,'X3_DESCRIC'             ,'X3_DESCSPA'             ,'X3_DESCENG'               ,'X3_PICTURE'     ,'X3_VALID'                    ,'X3_USADO'     ,'X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV'        ,'X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX'                                           ,'X3_CBOXSPA'                                                ,'X3_CBOXENG'                                                ,'X3_PICTVAR','X3_WHEN'            ,'X3_INIBRW','X3_GRPSXG' ,'X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL' ,'X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}

aHelpPor :=	{"Informe a Sequência do Inconveniente"}
aHelpSpa :=	{"Informe a Sequência do Inconveniente"}
aHelpEng :=	{"Informe a Sequência do Inconveniente"}
PutHelp("PVS3_SEQINC",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe a Sequência do Inconveniente"}
aHelpSpa :=	{"Informe a Sequência do Inconveniente"}
aHelpEng :=	{"Informe a Sequência do Inconveniente"}
PutHelp("PVS4_SEQINC",aHelpPor,aHelpEng,aHelpSpa,.T.)


aHelpPor :=	{"Informe a Sequência do Inconveniente"}
aHelpSpa :=	{"Informe a Sequência do Inconveniente"}
aHelpEng :=	{"Informe a Sequência do Inconveniente"}
PutHelp("PVSL_SEQINC",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe a Sequência do Inconveniente"}
aHelpSpa :=	{"Informe a Sequência do Inconveniente"}
aHelpEng :=	{"Informe a Sequência do Inconveniente"}
PutHelp("PVO3_SEQINC",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe a Sequência do Inconveniente"}
aHelpSpa :=	{"Informe a Sequência do Inconveniente"}
aHelpEng :=	{"Informe a Sequência do Inconveniente"}
PutHelp("PVO4_SEQINC",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe o Tempo Padrão"}
aHelpSpa :=	{"Informe o Tempo Padrão"}
aHelpEng :=	{"Informe o Tempo Padrão"}
PutHelp("PVSL_TEMPAD",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe a Kilometragem Inicial"}
aHelpSpa :=	{"Informe a Kilometragem Inicial"}
aHelpEng :=	{"Informe a Kilometragem Inicial"}
PutHelp("PVSL_KILOME",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe a Kilometragem Final"}
aHelpSpa :=	{"Informe a Kilometragem Final"}
aHelpEng :=	{"Informe a Kilometragem Final"}
PutHelp("PVSL_KILFIN",aHelpPor,aHelpEng,aHelpSpa,.T.)

            //1234567890123456789012345678901234567890 1234567890123456789012345678901234567890  1234567890123456789012345678901234567890
aHelpPor :=	{"Informe o Periodo de Dias Inicias para","Verificar se a Data de Venda do Veiculo","está entre a faixa cad.no Inconveniente"}
aHelpSpa :=	{"Informe o Periodo de Dias Inicias para","Verificar se a Data de Venda do Veiculo","está entre a faixa cad.no Inconveniente"}
aHelpEng :=	{"Informe o Periodo de Dias Inicias para","Verificar se a Data de Venda do Veiculo","está entre a faixa cad.no Inconveniente"}
PutHelp("PVSL_PERINI",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Informe o Periodo de Dias Finais para","Verificar se a Data de Venda do Veiculo","está entre a faixa cad.no Inconveniente"}
aHelpSpa := {"Informe o Periodo de Dias Finais para","Verificar se a Data de Venda do Veiculo","está entre a faixa cad.no Inconveniente"}
aHelpEng := {"Informe o Periodo de Dias Finais para","Verificar se a Data de Venda do Veiculo","está entre a faixa cad.no Inconveniente"}
PutHelp("PVSL_PERFIN",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe se foi Aprovado ou não"}
aHelpSpa :=	{"Informe se foi Aprovado ou não"}
aHelpEng :=	{"Informe se foi Aprovado ou não"}
PutHelp("PVSL_APROVA",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe a Sequência do Inconveniente"}
aHelpSpa :=	{"Informe a Sequência do Inconveniente"}
aHelpEng :=	{"Informe a Sequência do Inconveniente"}
PutHelp("PVSJ_SEQINC",aHelpPor,aHelpEng,aHelpSpa,.T.)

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
DbSetOrder(1)
FS_ALTORDX3(cAlias)
If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
EndIf
Return cTexto 



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX6 ³ Autor ³                       ³ Data ³30/06/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6 - Parametros    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFIAtuSX6()
	DbSelectArea("SX6")
	DbSetOrder(1)
	If !DbSeek(space(FWSizeFilial())+"MV_INCORC")
  		RecLock("SX6",!Found())
		SX6->X6_FIL     := space(FWSizeFilial())
		SX6->X6_VAR     := "MV_INCORC"
		SX6->X6_TIPO    := "C"
		SX6->X6_DESCRIC := "Utiliza conceito de inconveniente no modulo de"
		SX6->X6_DSCSPA	:= SX6->X6_DESCRIC 
		SX6->X6_DSCENG	:= SX6->X6_DESCRIC 
		SX6->X6_DESC1   := "Oficina."
		SX6->X6_DSCSPA1 := SX6->X6_DESC1
		SX6->X6_DSCENG1 := SX6->X6_DESC1
		SX6->X6_DESC2	:= ""
		SX6->X6_DSCSPA2 := SX6->X6_DESC2
		SX6->X6_DSCENG2 := SX6->X6_DESC2
		If Empty(SX6->X6_CONTEUD)
			SX6->X6_CONTEUD := "N"
			SX6->X6_CONTSPA := SX6->X6_CONTEUD
			SX6->X6_CONTENG := SX6->X6_CONTEUD
		EndIf
		SX6->X6_PROPRI  := "S"
		SX6->X6_PYME    := "N"
		MsUnLock()
	EndIf   
Return

               

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSXB ³ Autor ³                       ³ Data ³30/06/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB - Consultas     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 
*/
Static Function OFIAtuSXB()
Local aEstrSXB := { "XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM" } 
Local aSXB := {}
Local ni := 0
Local nj := 0

aEstrSXB := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"                                                                  ,"XB_WCONTEM" }    
  Aadd(aSXB,{'VSL'     ,'6'      ,'01'    ,'01'       ,''         ,''          ,''          ,'VSL->VSL_CODMAR == VE1->VE1_CODMAR .AND. VSL->VSL_CODGRU == VSK->VSK_CODGRU',''           })
  Aadd(aSXB,{'VK1'     ,'6'      ,'01'    ,'01'       ,''         ,''          ,''          ,'FS_TPSTPT(M->VSL_TIPTSV,VOK->VOK_TIPSER)'                                   ,''           })

dbSelectArea("SXB")
dbSetOrder(1)
For ni:= 1 To Len(aSXB)
	DbSeek(Left(aSXB[ni,1]+SPACE(6),6)+aSXB[ni,2]+aSXB[ni,3]+Left(aSXB[ni,4]+SPACE(2),2))
	RecLock("SXB",!Found())
	For nj:=1 To Len(aSXB[ni])
		If ( FieldPos(aEstrSXB[nj])>0 .and. aSXB[ni,nj] # NIL )
			FieldPut(FieldPos(aEstrSXB[nj]),aSXB[ni,nj])
		EndIf
	Next nj
	dbCommit()
	MsUnLock()
Next ni
Return
 


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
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
	Aviso( "Atenção !", "Não foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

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

