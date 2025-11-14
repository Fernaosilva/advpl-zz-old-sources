#INCLUDE "MATA810.CH"
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATA810  ³ Autor ³ Fernando Machima      ³ Data ³ 12/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de cadastro de Resolucao(Loc. Guatemala)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Faturamento/SigaLoja                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MATA810()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

PRIVATE aRotina := MenuDef()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCadastro := OemtoAnsi(STR0004)  //"Atualiza‡„o de Resolucao"
PRIVATE lPrimAc   := .T.    //Na inclusao, nao mostrar a tela de senha a partir da segundo inclusao
                            //Para cancelamento, solicitar a senha para cada operacao
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse( 6, 1,22,75,"SFQ")

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Mt810Inclu³ Autor ³ Fernando Machima      ³ Data ³ 12/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Inclusao de resolucao                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Mt810Inclui(ExpC1,ExpN1,ExpN2)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA810                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Mt810Inclui(cAlias,nReg,nOpc)

Local nOpcao  := 0

If Mt810Senha()
   nOpcao  :=  AxInclui( cAlias, nReg, nOpc,,,,"Mt810TudOk()")   
   lPrimAc := .F.
EndIf 

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Mt810Canc ³ Autor ³ Fernando Machima      ³ Data ³ 19/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Cancelamento de resolucao para os casos em que o usuario   ³±±
±±³          ³ comete um erro na inclusao                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Mt810Canc(ExpC1,ExpN1,ExpN2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA810                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Mt810Canc(cAlias,nReg,nOpc)

Local oDlg1
Local oMotivo
Local cMotivo  := Space(TamSX3("FQ_MOTIVO")[1]) 
Local lRet     := .F.
Local nOpcao    := 1

If SFQ->FQ_ATIVO == "2"
    Aviso(STR0005,STR0016,{STR0007})	  //"A Resolucao selecionada ja esta cancelada."
Else
	lPrimAc   := .T.
	If Mt810Senha()
		nOpcao := AxVisual( cAlias, nReg, nOpc)
		If nOpcao != 2 
           //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
           //³ Nao permitir o cancelamento da resolucao caso encontre docu- ³
           //³ mentos no intervalo                                          ³           
           //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		   If MsgYesNo(STR0011+AllTrim(SFQ->FQ_RESOLUC)+"?")  //"Confirma o cancelamento da resolucao "
			  DEFINE MSDIALOG oDlg1 FROM 200,200 TO 300,485 TITLE STR0012 PIXEL //"Motivo do Cancelamento da Resolucao"
			  @ 0.5,01 SAY OemToAnsi(STR0013) SIZE 78,17 OF oDlg1 //"Motivo(de 5 a 50 caracteres)"      
			  @ 1.2,01 MSGET oMotivo VAR cMotivo VALID Len(AllTrim(cMotivo))>=5 .And. Len(AllTrim(cMotivo))<=50;
			  OF oDlg1 SIZE 135,08
			
			DEFINE SBUTTON FROM 30,40 TYPE 1 ACTION {||(lRet:=.T.,oDlg1:End())} ENABLE OF oDlg1
			  DEFINE SBUTTON FROM 30,75 TYPE 2 ACTION {||(lRet:=.F.,oDlg1:End())} ENABLE OF oDlg1
			  ACTIVATE MSDIALOG oDlg1
			
			  If lRet
			     RecLock("SFQ",.F.)
				 SFQ->FQ_ATIVO     := "2"
				 SFQ->FQ_MOTIVO    := cMotivo
				 SFQ->FQ_DTCANC    := dDatabase				
				 MsUnlock()
			  EndIf
		   EndIf	
		EndIf
	EndIf
EndIf

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Mt810Estor³ Autor ³ Fernando Machima      ³ Data ³ 19/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Estorno do cancelamento de resolucao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Mt810Estorno(ExpC1,ExpN1,ExpN2)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA810                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Mt810Estorno(cAlias,nReg,nOpc)

Local nOpcao    := 1

If SFQ->FQ_ATIVO != "2"
   Aviso(STR0005,STR0017,{STR0007})	  //"A Resolucao selecionada nao esta cancelada."
Else
	lPrimAc   := .T.
	If Mt810Senha()
		nOpcao := AxVisual( cAlias, nReg, nOpc)
		If nOpcao != 2 .And. MsgYesNo(STR0018+AllTrim(SFQ->FQ_RESOLUC)+"?")  //"Confirma o estorno do cancelamento da resolucao "
		   RecLock("SFQ",.F.)
		   SFQ->FQ_ATIVO     := "1"
		   SFQ->FQ_MOTIVO    := ""		   
		   MsUnlock()
		EndIf
	EndIf
EndIf

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Mt810TudOk³ Autor ³ Fernando Machima      ³ Data ³ 12/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Validacao generica da rotina na inclusao                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Mt810TudOk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA810                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Mt810TudOk()

Local lRet        := .T.         
Local lSeqEspecie := SuperGetMV("MV_SEQESPE",,.F.)
Local aArea       := {}
Local cSerie      := M->FQ_SERIE
Local cDocIni     := M->FQ_DOCINI
Local cEspecDoc   := Mt810Conv(1,M->FQ_TIPO)

lRet  := Mt810VldDoc()

// Valida se o range de nota e serie, informados para a resolucao, ja existe na
// base de dados.
If lRet
	lRet := Mt810ChkBase(.F.)	
EndIf

If nModulo == 72
   lRet  := KEXF900(lRet)
EndIf

If ExistBlock("MT810OK")
   lRet  := ExecBlock("MT810OK",.F.,.F.,{lRet})
EndIf

If lRet
    If !MsgYesNo(STR0038+AllTrim(M->FQ_RESOLUC)+"?")  //"Confirma os dados da resolucao "            
       Return (.F.)
    EndIf   
	aArea       := GetArea()
	DbSelectArea("SX5")
	DbSetOrder(1)
	If !lSeqEspecie
		If !DbSeek(xFilial("SX5")+"01"+Padr(cSerie,6))
			//"A serie "###" nao esta cadastrada no arquivo de controle de numeracao."###"Confirma a inclusao desta serie?"
			If lRet  := MsgYesNo(STR0021+cSerie+STR0022+chr(13)+STR0023)
				RecLock("SX5",.T.)
				SX5->X5_FILIAL := xFilial("SX5")
				SX5->X5_TABELA := "01"
				SX5->X5_CHAVE  := cSerie
				SX5->X5_DESCRI := cDocIni
				SX5->X5_DESCSPA:= cDocIni
				SX5->X5_DESCENG:= cDocIni
				dbCommit()
				MsUnlock()
			EndIf
		EndIf
	Else
		If !DbSeek(xFilial("SX5")+"AC"+cEspecDoc+Padr(cSerie,3))
			//"A serie "###" nao esta cadastrada no arquivo de controle de numeracao."###"Confirma a inclusao desta serie?"
			If lRet  := MsgYesNo(STR0021+cSerie+STR0022+chr(13)+STR0023)
				RecLock("SX5",.T.)
				SX5->X5_FILIAL := xFilial("SX5")
				SX5->X5_TABELA := "AC"
				SX5->X5_CHAVE  := cEspecDoc+cSerie
				SX5->X5_DESCRI := cDocIni
				SX5->X5_DESCSPA:= cDocIni
				SX5->X5_DESCENG:= cDocIni
				dbCommit()
				MsUnlock()
			EndIf
		EndIf	      	
	EndIf
	RestArea(aArea)
EndIf

Return (lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Mt810VldDo³ Autor ³ Fernando Machima      ³ Data ³ 12/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Validacao entre os numeros de documento de inicio e fim da ³±±
±±³          ³ resolucao                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Mt810VldDoc()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA810                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Mt810VldDoc()

Local lRet  := .T.
Local nTamDoc  := TamSX3("FQ_DOCINI")[1]

If !Empty(M->FQ_DOCINI) 
   M->FQ_DOCINI  := IIf(Len(Trim(M->FQ_DOCINI))< nTamDoc,PadL(Trim(M->FQ_DOCINI),nTamDoc,"0"),M->FQ_DOCINI)
   If !Empty(M->FQ_DOCFIM)
      M->FQ_DOCFIM  := IIf(Len(Trim(M->FQ_DOCFIM))< nTamDoc,PadL(Trim(M->FQ_DOCFIM),nTamDoc,"0"),M->FQ_DOCFIM)
      If M->FQ_DOCINI > M->FQ_DOCFIM
         Aviso(STR0005,STR0006,{STR0007})  //"Atencao"###"O numero do Documento inicial deve ser menor que o final."###"Ok"            
         lRet  := .F.   
      EndIf
   EndIf
EndIf

If lRet
   lRet  := Mt810DtAut()
EndIf

Return (lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Mt810Total³ Autor ³ Fernando Machima      ³ Data ³ 12/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Calcula o total de documentos que podem ser emitidos com   ³±±
±±³          ³ base no intervalo dos documentos inicial e final           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Mt810Total()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA810                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Mt810Total()

If !Empty(M->FQ_DOCINI) .And. !Empty(M->FQ_DOCFIM)
   M->FQ_TOTAL  := Val(M->FQ_DOCFIM) - Val(M->FQ_DOCINI) + 1
EndIf

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Mt810Conv ³ Autor ³ Fernando Machima      ³ Data ³ 12/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Converte o tipo de documento para a sua sigla(NF,NCC e NDC)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Mt810Conv(ExpN1,ExpC1)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Funcao de conversao                                ³±±
±±³          ³ ExpC1 = Tipo do documento(1=NF,2=NCC,3=NDC)                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA810                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Mt810Conv(nFuncao,cTipo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametro nFuncao                                            ³
//³ nFuncao == 1                                                 ³
//³    Converte "1" para "NF ","2" para "NCC" e "3" para "NDC"   ³
//³                                                              ³
//³ nFuncao == 2                                                 ³
//³    Converte "NF " para "1","NCC" para "3" e "NDC" para "3"   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cTipoDoc  := ""

If nFuncao == 1
	If cTipo == "1"
		cTipoDoc  := "NF "
	ElseIf cTipo == "2"
		cTipoDoc  := "NCC"
	ElseIf cTipo == "3"
		cTipoDoc  := "NDC"
	EndIf
ElseIf nFuncao == 2
	If cTipo == "NF "
		cTipoDoc  := "1"
	ElseIf cTipo == "NCC"
		cTipoDoc  := "2"
	ElseIf cTipo == "NDC"
		cTipoDoc  := "3"
	EndIf
EndIf

Return (cTipoDoc)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Mt810SenhaºAutor  ³Fernando Machima    º Data ³  19/04/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Permite as operacoes de inclusao, baixa e estorno da baixa  º±±
±±º          ³de acordo com senha de usuario                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA810                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Mt810Senha()

Local oDlg1
Local oUser
Local oPass
Local lRet 		:= .T.
Local cUser		:= Space(15)
Local cSenha	:= Space(06)

If lPrimAc
	DEFINE MSDIALOG oDlg1 FROM 200,250 TO 300,450 TITLE STR0008 PIXEL //"Senha"
	@ 0.5,01 SAY OemToAnsi(STR0009) SIZE 78,17 OF oDlg1 //"Usuario"
	@ 1.2,01 MSGET oUser VAR cUser OF oDlg1 SIZE 55,08
	@ 2.0,01 SAY OemToAnsi(STR0008) OF oDlg1 //"Senha"
	@ 2.7,01 MSGET oPass VAR cSenha PASSWORD OF oDlg1  SIZE 55,08
	DEFINE SBUTTON FROM 15,65 TYPE 1 ACTION {||(If(Mt810VldSenha(cUser,cSenha),(lRet:=.T.,oDlg1:End()),lRet:=.F.))} ENABLE OF oDlg1
	DEFINE SBUTTON FROM 30,65 TYPE 2 ACTION {||(lRet:=.F.,oDlg1:End())} ENABLE OF oDlg1
	ACTIVATE MSDIALOG oDlg1
EndIf

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Mt810VldSeºAutor  ³Fernando Machima    º Data ³  19/04/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Valida a senha digitada para as operacoes na resolucao      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA810                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Mt810VldSenha(cUser,cSenha)

Local lRet	:= .T.

// Verifica se o usuario digitado, tem permissao de realizar as operacoes na resolucao
If !(AllTrim(cUser)$AllTrim(GetMv("MV_RESUSR",,"Administrador")))
	Aviso(STR0005,STR0010,{STR0007})  //"Atencao"###"Este usuario nao tem permissao para realizar operacoes no cadastro de Resolucao!"###"Ok"      
	lRet:=.F.
EndIf

// Pesquisa no arquivo de senhas o usuario e valida a senha digitada
If lRet
	PswOrder(2)
	PswSeek(cUser,.T.)
	If !PswName(cSenha)
		HELP("",1,"INVSENHA")
		lRet := .F.
	EndIf
EndIf

Return (lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Mt810NumRe³ Autor ³ Fernando Machima      ³ Data ³ 19/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Valida se a resolucao ja estah gravada. Chamado do Valid do³±±
±±³          ³ campo FQ_RESOLUC                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Mt810NumRes()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA810                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Mt810NumRes()

Local lFound  := .F.
Local aArea   := GetArea()

DbSelectArea("SFQ")
DbSetOrder(1)
If lFound  := DbSeek(xFilial("SFQ")+M->FQ_RESOLUC)
   	Aviso(STR0005,STR0019,{STR0007})  //"Atencao"###"Este Numero de Resolucao ja esta cadastrado!"###"Ok"         
EndIf
   	
RestArea(aArea)

Return (!lFound)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Mt810DtAut³ Autor ³ Fernando Machima      ³ Data ³ 27/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Valida se a data de autorizacao eh menor ou igual a database³±±
±±³          ³Chamado do X3_VALID do campo FQ_AUTORIZ e TudOK             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Mt810DtAut()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA810                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Mt810DtAut()

Local lRet    := .T.

If !Empty(M->FQ_AUTORIZ)
   If DTOS(M->FQ_AUTORIZ) > DTOS(dDatabase)    
      Aviso(STR0005,STR0020,{STR0007})  //"Atencao"###"A data de autorizacao nao deve ser maior que a data atual do sistema."###"Ok"            
      lRet  := .F.         
   EndIf
EndIf   

If !lRet
   	Aviso(STR0005,STR0020,{STR0007})  //"Atencao"###"A data de autorizacao nao deve ser maior que a data atual do sistema."###"Ok"         
EndIf

Return (lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Mt810ChkBase³ Autor ³ JULIO CESAR           ³ Data ³ 03/05/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Verifica se o range informado e o tipo de documento ja foram  ³±±
±±³          ³utilizados e estao gravados na base de dados.  Caso exista    ³±±
±±³          ³algum documento nao permite a inclusao da resolucao.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Mt810ChkBase()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA810                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Mt810ChkBase(lCancel)

Local oDlgNfExist, oLstNfExist, oFnt
Local aCab      := {}
Local aSizes    := {}
Local aNotas    := {}
Local lQuery    := .F.
Local lRet      := .T.
Local aArea     := {}
Local aAreaAtu  := GetArea()
Local aStru     := {}
Local cAliasSFQ := IIf(lCancel,"SFQ","M")
Local cCpoTipo  := &(cAliasSFQ+"->"+PrefixoCpo("SFQ")+"_TIPO")
Local cCpoDocIni:= &(cAliasSFQ+"->"+PrefixoCpo("SFQ")+"_DOCINI")
Local cCpoDocFim:= &(cAliasSFQ+"->"+PrefixoCpo("SFQ")+"_DOCFIM")
Local cCpoSerieFQ:= &(cAliasSFQ+"->"+PrefixoCpo("SFQ")+"_SERIE")
Local cTipo     := Iif(cCpoTipo=="2","NCC",Iif(cCpoTipo=="3","NDC","NF"))
                   //"Nota de Credito"###"Nota de Debito"###"Nota Fiscal"                             
Local cDescTipo := Iif(cCpoTipo=="2",STR0035,Iif(cCpoTipo=="3",STR0036,STR0034))
Local cIndex    := CriaTrab(Nil,.F.)
Local cKey	    := ""
Local cFiltro   := ""
Local cAlias    := Iif(cTipo$"NF|NDC","SF2","SF1")
Local cCpoDoc   := SubStr(cAlias,2,2)+"_DOC"
Local cCpoSerie := SubStr(cAlias,2,2)+"_SERIE"
Local cCpoDtaEmi:= Iif(cAlias=="SF2",SubStr(cAlias,2,2)+"_EMISSAO",SubStr(cAlias,2,2)+"_DTDIGIT")
Local cCpoEsp   := SubStr(cAlias,2,2)+"_ESPECIE"
Local cCpoFilial:= SubStr(cAlias,2,2)+"_FILIAL"
Local nIndAtu   := 0
Local nI

DEFINE FONT oFnt     NAME "Courier New" 
DEFINE FONT oFntBold NAME "Courier New" Bold

#IFDEF TOP
	If TCSrvType() != "AS/400"
		lQuery := .T.
	EndIf
#ENDIF	

cTipo += Space(TamSx3(cCpoEsp)[1] - Len(cTipo))
If !lQuery
	DbSelectarea(cAlias)
	aArea := GetArea()
	DbSetorder(1)
	cKey   := IndexKey()
	cFiltro:= SubStr(cAlias,2,2)+"_FILIAL == '"+xFilial(cAlias)+"' .And. "
	cFiltro+= "("+cCpoDoc+" >= '"+cCpoDocIni+"' .AND. "
	cFiltro+= cCpoDoc+" <= '"+cCpoDocFim+"') .AND. "
	cFiltro+= cCpoSerie+" == '"+cCpoSerieFQ+"' .AND. "
	cFiltro+= cCpoEsp+" == '"+cTipo+"'"
	
	IndRegua(cAlias,cIndex,cKey,,cFiltro,STR0024)  //"Selecionando Registros..."
	dbCommit()                    
	nIndAtu := RetIndex(cAlias) + 1
	dbSetIndex(cIndex+OrdBagExt())
	dbSetOrder(nIndAtu)   
	dbGoTop()      
Else
	aStru  := (cAlias)->(dbStruct())

	cQuery := "SELECT "+cAlias+"."+cCpoFilial+", "+cAlias+"."+cCpoDoc+", "
	cQuery += cAlias+"."+cCpoSerie+", "+cAlias+"."+cCpoEsp+", "+cAlias+"."+cCpoDtaEmi
	cQuery += " FROM " + RetSQLName(cAlias) + " " + cAlias	
	cQuery += " WHERE "+cAlias+"."+cCpoFilial+" = '"+xFilial(cAlias)+"' AND " 
	cQuery += cAlias+"."+cCpoDoc+" BETWEEN '" + cCpoDocIni + "' AND '" + cCpoDocFim + "' AND "
	cQuery += cAlias+"."+cCpoSerie+" = '" + cCpoSerieFQ + "' AND "
	cQuery += cAlias+"."+cCpoEsp+" IN ('" + cTipo + "') AND "
	cQuery += cAlias+"."+"D_E_L_E_T_ = ' ' "    
	cQuery += "ORDER BY "+SqlOrder((cAlias)->(IndexKey()))

	// Determina o alias para o arquivo temporario gerado...
	cAlias += "TMP"                                        

	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .T.)
	
	//Seleciona a area recem criada...
	dbSelectArea(cAlias)
	dbGoTop()
	       
	//Acerta os campos conforme o seu tipo...           
	For nI := 1 To Len(aStru)
		If aStru[nI][2] != "C" .And. FieldPos(aStru[nI][1]) != 0
			TCSetField(cAlias, aStru[nI][1], aStru[nI][2], aStru[nI][3], aStru[nI][4])
		EndIf
	Next nI
EndIf                                          

// Armazena as faturas/notas que ja estao na base de dados.
While !Eof()
	AAdd(aNotas,{FieldGet(FieldPos(cCpoDoc)),FieldGet(FieldPos(cCpoSerie)),FieldGet(FieldPos(cCpoDtaEmi)) })
	dbSkip()
End 

If !Empty(aNotas)
    // Monta o Cabecalho do ListBox
    aCab  := {RetTitle(cCpoDoc),RetTitle(cCpoSerie),RetTitle(cCpoDtaEmi)}
                               
	// Determina o tamanho dos campos do ListBox	                          		
	aAdd(aSizes,Max(Len(aCab[1]),TamSx3(cCpoDoc)[1])    * 4.1)
	aAdd(aSizes,Max(Len(aCab[2]),TamSx3(cCpoSerie)[1])  * 4.1)			
	aAdd(aSizes,Max(Len(aCab[3]),TamSx3(cCpoDtaEmi)[1]) * 4.1)			

	// Cria dialog onde serao exibidas as faturas/notas ja existentes na base
	DEFINE MSDIALOG oDlgNfExist FROM 0.1,0.1 TO 280,450 TITLE STR0025 PIXEL OF oMainWnd   //"Documentos Existentes en la Base de Datos"
	
	@ 001, 007 SAY STR0026+Chr(13)+; //"Los documentos abajo exhibidos ya se encuentran en la base "
	               STR0027+Chr(13)+; //"de datos. Por favor, verifique si las informaciones fueron "
	               STR0028+Chr(13)+; //"ingresadas correctamente, para que sea posible concluir la "
	               IIf(lCancel,STR0037,STR0029) SIZE 300,100 OF oDlgNfExist PIXEL Font oFnt COLOR CLR_HBLUE     //"anulacao da resolucao."###"inclusion de la resolucion."

	//                              LS    CD  CE  LI
	oLstNfExist := TWBrowse():New( 002.5,001,210,080,,aCab,aSizes,oDlgNfExist,,,,,,,,,,,, .F.,, .F.,, .F.,,,)
	oLstNfExist:SetArray(aNotas)
	oLstNfExist:bLine := {|| {	OemToAnsi(aNotas[oLstNfExist:nAt][1]),;
                                OemToAnsi(aNotas[oLstNfExist:nAt][2]),;
                        	    OemToAnsi(DToC(aNotas[oLstNfExist:nAt][3])) }}
                        			
	@ 118, 008 SAY STR0030 SIZE 30,10 OF oDlgNfExist PIXEL Font oFnt //"Rango: "
	@ 118, 030 SAY cCpoDocIni SIZE 35,10 OF oDlgNfExist PIXEL Font oFntBold COLOR CLR_HRED                       			
	@ 118, 070 SAY STR0031 SIZE 30,10 OF oDlgNfExist PIXEL Font oFnt //" Hasta "
	@ 118, 094 SAY cCpoDocFim SIZE 35,10 OF oDlgNfExist PIXEL Font oFntBold COLOR CLR_HRED                       			
	@ 126, 008 SAY STR0032 SIZE 30,10 OF oDlgNfExist PIXEL Font oFnt //"Serie: "
	@ 126, 030 SAY cCpoSerieFQ SIZE 25,10 OF oDlgNfExist PIXEL Font oFntBold COLOR CLR_HRED                       			
	@ 134, 008 SAY STR0033 SIZE 30,10 OF oDlgNfExist PIXEL Font oFnt //"Tipo:  "
	@ 134, 030 SAY cDescTipo SIZE 90,10 OF oDlgNfExist PIXEL Font oFntBold COLOR CLR_HRED                       			
			
	@ 126, 170 BUTTON STR0014 SIZE 50,11 ACTION oDlgNfExist:End() OF oDlgNfExist PIXEL CANCEL //"Cancelar"

	ACTIVATE MSDIALOG oDlgNfExist CENTERED
	
	lRet := .F.
EndIf

If !lQuery
	dbSelectArea(cAlias)
	RetIndex( cAlias )
	Set Filter To
	Ferase(cIndex+OrdBagExt())
	RestArea(aArea)
Else 
	dbSelectArea(cAlias)
	dbCloseArea()
EndIf	
            
// Restaura a area original
RestArea(aAreaAtu)

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Fabio Alves Silva     ³ Data ³13/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef()     
PRIVATE aRotina	:= { { STR0001,"AxPesqui"  , 0 , 1, 0, .F.},;     //"Pesquisar"
						{ STR0002,"AxVisual"     , 0 , 2, 0, NIL},;       //"Visualizar"
						{ STR0003,"Mt810Inclui"  , 0 , 3, 0, nil},;       //"Incluir"
						{ STR0014,"Mt810Canc"    , 0 , 2, 0, nil}}        //"Cancelar"	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada utilizado para inserir novas opcoes no array aRotina  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("MTA810MNU")
	ExecBlock("MTA810MNU",.F.,.F.)
EndIf
Return(aRotina)  
