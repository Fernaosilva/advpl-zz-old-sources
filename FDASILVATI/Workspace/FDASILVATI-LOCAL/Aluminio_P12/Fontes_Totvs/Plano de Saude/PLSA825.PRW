#include "PLSA825.CH"
#include "PROTHEUS.CH"

#DEFINE BASEINSSPF	1
#DEFINE INSSPF		2
#DEFINE BASEINSSPJ	3
#DEFINE INSSPJ		4
#DEFINE VLRFATURA	5
#DEFINE SALCONTRIB	6  
#DEFINE PROLAB   	7 
#DEFINE INSSPROLAB 	8 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA825 ³ Autor ³ Sandro Hoffman Lopes   ³ Data ³ 05.12.05 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Gera dados referentes aos pagamentos efetuados aos RDA's   ³±±±
±±³          ³ nos seguintes arquivos:                                    ³±±±
±±³          ³ SRA - Funcionarios                                         ³±±±
±±³          ³ SI3 - Centro de Custos                                     ³±±±
±±³          ³ SRC - Lancamentos Mensais                                  ³±±±
±±³          ³ Objetivo: Integracao com GPE - Gerar arquivo SEFIP.RE      ³±±±
±±³          ³           aproveitando a rotina GPEM610                    ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSA825                                                    ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial                               ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³15-04-08  ³ 		| Luciano Ap. | ALterações codigo trabalhador		  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSA825

   Local cPath
   Local cSRA
   Local cSRC
   Local aSays     := {}
   Local aButtons  := {}
   Local cCadastro
   Local nOpca     := 0
   Local cPerg     := "PLA825"
   Local aIdCalc   := { "0350", ; // Base INSS Autonomo PF e JF
                        "0351", ; // INSS Autonomo PF
                        "0353", ; // Base INSS Autonomo PJ
                        "0354", ; // INSS Autonomo PJ
                        "0314", ; // Valor de Fatura Prestacao de Servicos 
                        "0288", ; // Salario de Contribuicao Inss Outras Empresas
                        "0221",; // Sal.Contr.Aut./Pro-Lab. 15%
                        "0064"}  // desconto de INSS
   Local aCodPD    := { "", "", "", "", "", "", "", "" }
   Local i		   := 0	
   Private cSI3
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica indices da tabela BA0                                               ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  SIX->(msSeek("BA03"))
       If  alltrim(SIX->CHAVE) <> "BA0_FILIAL+BA0_CODCLI+BA0_LOJCLI"
           msgstop("O índice 3 da tabela BA0 não está correto. Favor executar os procedimentos conforme descrito no bops n. 116339.")
           Return()
       Endif
   Else
       msgstop("Não foi encontrado o índice 3 na tabela BA0. Favor executar os procedimentos conforme descrito no bops n. 116339.")
       Return()
   Endif
   If  SIX->(msSeek("BA04"))
       If  alltrim(SIX->CHAVE) <> "BA0_FILIAL+BA0_CGC"
           msgstop("O índice 4 da tabela BA0 não está correto. Favor executar os procedimentos conforme descrito no bops n. 116339.")
           Return()
       Endif
   Else
       msgstop("Não foi encontrado o índice 4 na tabela BA0. Favor executar os procedimentos conforme descrito no bops n. 116339.")
       Return()
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Funcao cadastrada na tabela SRJ que sera utilizada para gerar dados na SEFIP ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If Empty(GetNewPar("MV_PLSFNSF",""))
      MsgStop(STR0012) // "Antes de prosseguir, favor cadastrar o parametro MV_PLSFNSF informando o codigo da funcao utilizada para gerar a SEFIP"
      Return
   EndIf

   For i := 1 To Len(aCodPD)
       aCodPD[i] := Posicione("SRV", 2, xFilial("SRV")+aIdCalc[i], "RV_COD")
       If Empty(aCodPD[i])
          Aviso(STR0005, STR0006 + aIdCalc[i] + " - " + AllTrim(Tabela("35", aIdCalc[i])),{"Ok"} ) // Verba nao Cadastrada
          Return
       EndIf
   Next i
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Funcoes para ajustar as Perguntas e Consultas Padrao                         ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   AtuSXB()
   fCriaSX1(cPerg)
   Pergunte(cPerg, .F.)

   cCadastro := OemtoAnsi(STR0001) // "Geracao SEFIP por Tomadores"

   aAdd(aSays, OemToAnsi(STR0002) ) // "Este programa gera os arquivos que servirao de base ..."
   aAdd(aSays, OemToAnsi(STR0003) )
                                            
   aAdd(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
   aAdd(aButtons, { 1,.T.,{|o| nOpca := 1,If(PLA825OK(), FechaBatch(), nOpca:=0) }} )
   aAdd(aButtons, { 2,.T.,{|o| FechaBatch() }} )

   FormBatch( cCadastro, aSays, aButtons )

   If nOpca <> 1                      
      Return
   EndIf
   
   cSRA := GetNewPar("MV_SRAPLS","SRAX")
   cSRC := GetNewPar("MV_SRCPLS","SRCX")
   cSI3 := GetNewPar("MV_SI3PLS","CTTX")

   // Deleta Tabelas que deverao ser gravadas para gerar SEFIP
   TCSQLEXEC("DROP TABLE " + cSRA)
   TCSQLEXEC("DROP TABLE " + cSRC)
   TCSQLEXEC("DROP TABLE " + cSI3)

   // Cria Tabelas que deverao ser gravadas para gerar SEFIP
   fCriaArq("SRA", cSRA)
   fCriaArq("SRC", cSRC)
   If GetNewPar("MV_SI3PLS","SI3X")=='SI3X'
	fCriaArq("SI3", cSI3)
   Else
   	fCriaArq("CTT", cSI3)
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Processa B15                                                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   MsAguarde({|| A825Gera(aCodPD) }, STR0007, "", .T.) // "Gerando base para SEFIP"
   
   &(cSRA)->(DbCloseArea())
   &(cSRC)->(DbCloseArea())  
   If Select(cSI3)>0  
	   &(cSI3)->(DbCloseArea())
   Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A825Gera   ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 08/12/05³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processa "B15" para gravar "SRAX", "SRCX" e "SI3X"         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A825Gera(aCodPD)

   Local cB15Name := RetSQLName("B15") // BASES PGTO RDAS - SEFIP
   Local cBAUName := RetSQLName("BAU") // Redes de Atendimento
   
   Local cSQL, cJoinBAU, cWhere, cChaveSA1, cCodOpe, aDadosSA1, cCodRDA, aDadosBAU, aCodFun := {}, i
   Local lInssJF := B15->(FieldPos("B15_INSSJF")) > 0
   Local lInssHP := B15->(FieldPos("B15_INSSHP")) > 0
   Private cCodOpeDe, cCodOpeAte, cAnoPag, cMesPag, cRDAPad, cCopCre, cCopCrePar
   
   cCodOpeDe  := mv_par01
   cCodOpeAte := mv_par02
   cAnoPag    := mv_par03
   cMesPag    := mv_par04
   cRDAPad    := mv_par05                                                       
   cCopCrePar := mv_par06
   cCopCre    := "("
   For i := 1 To Len(mv_par06)
       If ! SubStr(mv_par06, i, 1) $ " *"
	       cCopCre += IIf(Len(cCopCre) > 1, ",", "") + "'" + SubStr(mv_par06, i, 1) + "'"
	   EndIf
   Next i
   cCopCre    += ")"
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 
   //³ Funcao cadastrada na tabela SRJ que sera utilizada para gerar dados na SEFIP ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   aAdd(aCodFun, GetMV("MV_PLSFNSF"))
   
 	IF SRJ->(FieldPos("RJ_CODCBO")) > 0
    	aAdd(aCodFun, Posicione("SRJ", 1, xFilial("SRJ")+aCodFun[1], "RJ_CODCBO"))
 	Else
    	aAdd(aCodFun, Posicione("SRJ", 1, xFilial("SRJ")+aCodFun[1], "RJ_CBO"))
 	Endif
   
   // Indice 1 - BAU_FILIAL + BAU_CODIGO
   cJoinBAU := " LEFT OUTER JOIN " + cBAUName
   cJoinBAU += " ON BAU_FILIAL = '" + xFilial("BAU") + "' AND "
   cJoinBAU += "    BAU_CODIGO = B15_CODRDA AND "          

// a linha abaixo foi inibida porque o changequery retira o "()" da clausula IN
//   cJoinBAU += "    BAU_COPCRE IN " + cCopCre + " AND "

   cJoinBAU += "    " + cBAUName + ".D_E_L_E_T_ <> '*' "

   // Indice 1 - B15_FILIAL + B15_OPERDA + B15_CODRDA + B15_CLIENT + B15_LOJA + B15_ANOLOT + B15_MESLOT + B15_NUMLOT
   cWhere   := " WHERE B15_FILIAL = '" + xFilial("B15") + "' AND "
   cWhere   += "      (B15_OPERDA >= '" + cCodOpeDe + "' AND "
   cWhere   += "       B15_OPERDA <= '" + cCodOpeAte + "') AND "
   cWhere   += "       B15_ANOLOT = '" + cAnoPag + "' AND "
   cWhere   += "       B15_MESLOT = '" + cMesPag + "' AND "
   cWhere   += "       " + cB15Name + ".D_E_L_E_T_ <> '*'"

   cSQL     := " SELECT B15_OPERDA, B15_CODRDA, B15_CLIENT, B15_LOJA, B15_BASEPF, B15_BASEPJ, B15_BASEJF, B15_INSSPF, B15_INSSPJ, "
   If lInssJF
       cSQL += " B15_INSSJF, "
   EndIf
   If lInssHP
       cSQL += " B15_BASEHP, B15_INSSHP, "
   EndIf
   cSQL     += "        BAU_NOME,   BAU_INSS,   BAU_END,    BAU_BAIRRO, BAU_MUN,    BAU_EST,    BAU_CEP,    BAU_COPCRE,    BAU_CBO "
   cSQL     += " FROM " + cB15Name 
   cSQL     += cJoinBAU + cWhere   

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Exibe mensagem...                                                        ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   MsProcTxt(STR0004) // "Buscando dados no servidor..."

   PLSQuery(cSQL, "Trb825") // Igual ao TCQuery
   
   Trb825->(DbGotop()) 
   Do While ! Trb825->(Eof())
   
      MsProcTxt(STR0008 + Trb825->B15_CODRDA + "... ") // "Processando RDA "
      ProcessMessages()
      If  ! Trb825->BAU_COPCRE $ cCopCrePar
          Trb825->(DbSkip())
          Loop
      Endif
      
      If cCodOpe <> Trb825->B15_OPERDA
         cCodOpe := Trb825->B15_OPERDA
         // Indice 1 - BA0_FILIAL+BA0_CODIDE+BA0_CODINT
         BA0->(DbSetOrder(1))
         BA0->(MsSeek(xFilial("BA0")+cCodOpe, .F.))
      EndIf              

      // Somente gera SI3 e SRA se houver algum valor a gravar no SRC, pois se gravar SI3 e SRA e nao gravar 
      // SRC, caso haja valor de fatura para o Tomador de Servico (CLIENTE), nao ira gravar o SRC com R$ 0.01 
      // na rotina "fGr_SRX". Isso fazia com que o GPEM610 gravasse um registro TIPO 20 sem o TIPO 30 no arquivo 
      // da SEFIP e gerava um erro na validacao da SEFIP 
      // BOPS: 94817
      If Trb825->B15_BASEPF > 0 .Or. ;
      	 Trb825->B15_BASEPJ > 0 .Or. ;
      	 IIF(lInssJF, Trb825->B15_BASEJF > 0, .F.) .Or. ;
      	 IIF(lInssHP, Trb825->B15_BASEHP > 0, .F.)
      	 
	      cCodRDA   := Trb825->B15_CODRDA
	      cChaveSA1 := Trb825->(B15_CLIENT+B15_LOJA)
	      aDadosSA1 := GetAdvFVal("SA1", { "A1_NOME", "A1_END", "A1_BAIRRO", "A1_CEP", "A1_MUN", "A1_EST", "A1_CGC", "A1_CEINSS", "A1_PESSOA" }, xFilial("SA1")+cChaveSA1, 1, { "", "", "", "", "", "", "", "", "" })
	      aDadosBAU := { Trb825->BAU_NOME, Trb825->BAU_INSS, Trb825->BAU_END, Trb825->BAU_BAIRRO, Trb825->BAU_MUN, Trb825->BAU_EST, Trb825->BAU_CEP, Trb825->BAU_CBO }
	      fGr_SI3(@cChaveSA1, aDadosSA1)       
	      fGr_SRA(cChaveSA1, aDadosSA1, cCodRDA, aDadosBAU, aCodFun)
	      	       
	      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  //³ Ponto de Entrada - Para alterar a Chave qdo for federação e for pago para o mesmo CGC                             ³
		  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		  
 		  If ExistBlock("PLSA825CC")
		   	cChaveSA1:= ExecBlock("PLSA825CC",.F.,.F.,{Trb825->B15_CLIENT,Trb825->B15_LOJA})
		  EndIf
		  //Gera a base Unica Pessoa Física + Jurídica
		  If GetNewPar("MV_PLCATEG","") == "13" .And. ALLTRIM(Trb825->BAU_COPCRE) $ GetNewPar("MV_PLTIPRE","1,2,3")//Contribuinte individual - Trabalhador autônomo ou a este equiparado
	          fGr_SRC(aCodPD[PROLAB], cChaveSA1, cCodRDA, Trb825->(B15_BASEPF+B15_BASEPJ)+IIF(lInssJF, Trb825->B15_BASEJF, 0)+IIF(lInssHP, Trb825->B15_BASEHP, 0) ) 
		  	  fGr_SRC(aCodPD[INSSPROLAB], cChaveSA1, cCodRDA, Trb825->(B15_INSSPF+B15_INSSPJ) +IIF(lInssJF, Trb825->B15_INSSJF, 0)+IIF(lInssHP, Trb825->B15_INSSHP, 0) )
		  Else
		      If Trb825->B15_BASEPF <> 0 // Base INSS Pessoa Fisica
		         fGr_SRC(aCodPD[BASEINSSPF], cChaveSA1, cCodRDA, Trb825->B15_BASEPF)
		      EndIf
		      If Trb825->B15_BASEPJ <> 0 // Base INSS Pessoa Juridica
		         fGr_SRC(aCodPD[BASEINSSPJ], cChaveSA1, cCodRDA, Trb825->B15_BASEPJ)
		      EndIf
		      If lInssJF .and. Trb825->B15_BASEJF <> 0 // Base INSS Juridica Filantropica
		         fGr_SRC(aCodPD[BASEINSSPF], cChaveSA1, cCodRDA, Trb825->B15_BASEJF)
		      EndIf
		      If lInssHP .and. Trb825->B15_BASEHP <> 0 // Base INSS Honorário Patronal
		         fGr_SRC(aCodPD[BASEINSSPF], cChaveSA1, cCodRDA, Trb825->B15_BASEHP)
		      EndIf
		      If Trb825->B15_INSSPF > 0 // INSS Pessoa Fisica
		         fGr_SRC(aCodPD[INSSPF], cChaveSA1, cCodRDA, Trb825->B15_INSSPF)
		      EndIf
		      If Trb825->B15_INSSPJ > 0 // INSS Pessoa Juridica
		         fGr_SRC(aCodPD[INSSPJ], cChaveSA1, cCodRDA, Trb825->B15_INSSPJ)
		      EndIf   
		      If lInssJF .And. Trb825->B15_INSSJF > 0 // INSS Jurifica Filantropica
		      	 fGr_SRC(aCodPD[INSSPF], cChaveSA1, cCodRDA, Trb825->B15_INSSJF)
		      EndIf
		      If lInssHP .And. Trb825->B15_INSSHP > 0 // INSS Honorário Patronal
		      	 fGr_SRC(aCodPD[INSSPF], cChaveSA1, cCodRDA, Trb825->B15_INSSHP)
		      EndIf
		  Endif
		  // Grava um centavo para o ID Calc 288 (INSS Outras Empresas) para que a SEFIP seja gerada com
	      // ocorrencia "05", onde sera possivel informar o valor de INSS retido para cada RDA
          fGr_SRC(aCodPD[SALCONTRIB], cChaveSA1, cCodRDA, 0.01)
	  EndIf
      
      Trb825->(DbSkip())
      
   EndDo
   
   Trb825->(DbCloseArea())
   
   fProcBBT(aCodPD)
   
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fGr_SI3    ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 08/12/05³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava o arquivo "SI3X"                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fGr_SI3(cChaveSA1, aDadosSA1)

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ aDadosSA1[8] - Numero do CEI                                  ³
	  ³ aDadosSA1[9] - Tipo Pessoa: F-Fisica / J-Juridica             ³
	  ³                                                               ³
	  ³1) Se cliente eh Pessoa Fisica e NAO POSSUI CEI, deve constar  ³
	  ³   como TOMADOR DE SERVICOS a propria OPERADORA.               ³
	  ³                                                               ³
	  ³2) Se cliente eh Pessoa Fisica e POSSUI CEI, deve constar como ³
	  ³   TOMADOR DE SERVICOS o proprio cliente. Ex.: Escritorios de  ³
	  ³   Contabilidade onde o contador se cadastra no INSS (CEI) pa- ³
	  ³   ra ter empregados e paga os impostos devidos.               ³
	  ³                                                               ³
	  ³3) Se CGC do Cliente eh o mesmo da OPERADORA, deve constar como³
	  ³   OPERADORA para evitar duplicidade de registros na geracao   ³
	  ³   do SRC.                                                     ³
	  ³                                                               ³
	  ³4) Se o cliente eh uma operadora (atendimentos de intercambio) ³
	  ³   deve constar como TOMADOR DE SERVICOS a propria OPERADORA.  ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
   If  (aDadosSA1[9] == "F" .or. Empty(aDadosSA1[9])) .and. Empty(aDadosSA1[8]) .or. ;
   		aDadosSA1[7] == BA0->BA0_CGC .or. ;
   		fInterc(aDadosSA1[7])

      aDadosSA1[1] := BA0->BA0_NOMINT
      aDadosSA1[2] := BA0->BA0_END
      aDadosSA1[3] := BA0->BA0_BAIRRO
      aDadosSA1[4] := BA0->BA0_CEP
      aDadosSA1[5] := BA0->BA0_CIDADE
      aDadosSA1[6] := BA0->BA0_EST
      aDadosSA1[7] := BA0->BA0_CGC
      aDadosSA1[8] := ""
      cChaveSA1    := "OPERADORA"

   Endif

   // Indice 1: I3_FILIAL+I3_CUSTO+I3_CONTA+I3_MOEDA
   If Alltrim(cSI3) =="SI3X"   
	   SI3X->(DbSetOrder(1))
	   If ! SI3X->(MsSeek(xFilial("SI3")+PadR(cChaveSA1, 9), .F.))
	      SI3X->(RecLock("SI3X", .T.))
	       SI3X->I3_FILIAL  := xFilial("SI3")
	       SI3X->I3_CUSTO   := cChaveSA1
	       SI3X->I3_DESC    := "CC PLS"
	       SI3X->I3_NOME    := aDadosSA1[1]
	       SI3X->I3_ENDEREC := aDadosSA1[2]
	       SI3X->I3_BAIRRO  := aDadosSA1[3]
	       SI3X->I3_CEP     := aDadosSA1[4]
	       SI3X->I3_MUNICIP := aDadosSA1[5]
	       SI3X->I3_ESTADO  := aDadosSA1[6]
	       SI3X->I3_TIPO    := IIf(Empty(aDadosSA1[8]), "1", "2") // 1-CNPJ , 2-CEI
	       SI3X->I3_CEI     := IIf(Empty(aDadosSA1[8]), aDadosSA1[7], PadL(AllTrim(aDadosSA1[8]), 14, "0"))
	      SI3X->(MsUnlock())
	   EndIf
	Else
		CTTX->(DbSetOrder(1))
	   If ! CTTX->(MsSeek(xFilial("CTT")+PadR(cChaveSA1, 9), .F.))
	      CTTX->(RecLock("CTTX", .T.))
	       CTTX->CTT_FILIAL  := xFilial("SI3")
	       CTTX->CTT_CUSTO   := cChaveSA1
	       CTTX->CTT_DESC01  := "CC PLS"
	       CTTX->CTT_NOME    := aDadosSA1[1]
	       CTTX->CTT_ENDER   := aDadosSA1[2]
	       CTTX->CTT_BAIRRO  := aDadosSA1[3]
	       CTTX->CTT_CEP     := aDadosSA1[4]
	       CTTX->CTT_MUNIC   := aDadosSA1[5]
	       CTTX->CTT_ESTADO  := aDadosSA1[6]
	       CTTX->CTT_TIPO    := IIf(Empty(aDadosSA1[8]), "1", "2") // 1-CNPJ , 2-CEI
	       CTTX->CTT_CEI     := IIf(Empty(aDadosSA1[8]), aDadosSA1[7], PadL(AllTrim(aDadosSA1[8]), 14, "0"))
	      CTTX->(MsUnlock())
	   EndIf	
	
	Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fGr_SRA    ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 08/12/05³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava o arquivo "SRAX"                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fGr_SRA(cChaveSA1, aDadosSA1, cCodRDA, aDadosBAU, aCodFun)
                    
   SRAX->(DbSetOrder(1))
   If ! SRAX->(MsSeek(xFilial("SRA")+cCodRDA, .F.))
      SRAX->(RecLock("SRAX", .T.))
       SRAX->RA_FILIAL  := xFilial("SRA")
       SRAX->RA_CC      := cChaveSA1
       SRAX->RA_MAT     := cCodRDA
       SRAX->RA_NOME    := aDadosBAU[1]
       SRAX->RA_PIS     := aDadosBAU[2] // Nr da inscricao do contribuinte individual (CI) - INSS
       SRAX->RA_ENDEREC := aDadosBAU[3]
       SRAX->RA_BAIRRO  := aDadosBAU[4]
       SRAX->RA_MUNICIP := Posicione("BID", 1, xFilial("BID")+aDadosBAU[5], "BID_DESCRI")
       SRAX->RA_ESTADO  := aDadosBAU[6]
       SRAX->RA_CEP     := aDadosBAU[7]
	   SRAX->RA_CATFUNC := "A"
	   SRAX->RA_TIPOPGT := "M"
	   SRAX->RA_CODFUNC := aCodFun[1]
	   SRAX->RA_CBO     := IIF(Empty(aDadosBAU[8]),aCodFun[2],aDadosBAU[8])
	  SRAX->(MsUnlock())
   EndIf
   
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fGr_SRC    ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 08/12/05³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava o arquivo "SRCX"                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fGr_SRC(cCodPD, cChaveSA1, cCodRDA, nVlrPag)

   // Indice 2: RC_FILIAL+RC_CC+RC_MAT+RC_PD+RC_SEMANA+RC_SEQ
   SRCX->(DbSetOrder(2))
   If ! SRCX->(MsSeek(xFilial("SRC")+PadR(cChaveSA1, 9)+cCodRDA+cCodPD, .F.))
      SRCX->(RecLock("SRCX", .T.))
       SRCX->RC_FILIAL := xFilial("SRC")
       SRCX->RC_MAT    := cCodRDA
       SRCX->RC_PD     := cCodPD
       SRCX->RC_TIPO1  := "V"
       SRCX->RC_CC     := cChaveSA1
       SRCX->RC_TIPO2  := "G"
   Else
      SRCX->(RecLock("SRCX", .F.))
   EndIf
    SRCX->RC_VALOR  += nVlrPag
   SRCX->(MsUnlock())
   
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fCriaArq   ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 08/12/05³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Cria os arquivos "SRAX", "SRCX" e "SI3X" que serao gravados ³±±
±±³          ³com os dados para gerar a SEFIP ref PLS                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fCriaArq( cAlias, cAliasMov )

Local aDbStruct := {}
Local cPath		:= ""
Local cSvAlias	:= Alias()
Local lRet		:= .F.
Local nBag		:= 0
Local nLenBag	:= 0
Local cArqMov   := ""
Local aOrdBag   := {}

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Verifica se o Arquivo foi Aberto.                             ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
IF ( Select( cAlias ) == 0 )
	ChkFile( cAlias )	
EndIF

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Salva a Estrutura e Fecha o Arquivo                           ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
//( dbSelectArea( cAlias ) , aDbStruct := ( cAlias )->( dbStruct() ) , ( cAlias )->( dbCloseArea() ) )
( dbSelectArea( cAlias ) , aDbStruct := ( cAlias )->( dbStruct() ) )

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Retorna o Path do Arquivo                                    ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
dbSelectArea("SX6")
IF Empty( cPath := AllTrim( GetMv( "MV_DGPESRC" ) ) )
	SX2->( MsSeek( cAlias ) )
	cPath := AllTrim( SX2->X2_PATH )
Else
	IF SubStr( cPath , -1 ) != "\"
		cPath += "\"
	EndIF
EndIF

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Carrega a Bolsa de Ordens                                    ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
IF SIX->( MsSeek( cAlias ) ) 
	While SIX->( !Eof() .and. cAlias == INDICE )
		 SIX->( aAdd( aOrdBag , {				 ;
		 						 CHAVE 			,; // 01 - Chave do Indice 
		 						 Space(01)		,; // 02 - Nome Fisico do Arquivo de Indice
		 						 ORDEM			,; // 03 - Ordem do Indice
		 						 NICKNAME		,; // 04 - Apelido do Indice
		 					   }				 ;
		 			 )							 ;
		 	   )
		 SIX->( dbSkip() )
	End While
	nLenBag := Len( aOrdBag )
EndIF

#IFNDEF TOP
	cArqMov := RetArq( __cRdd , cPath + cAliasMov , .T. )
#ELSE
	cArqMov := RetArq( __cRdd , cPath + cAliasMov , .F. )
#ENDIF

MsCreate( cArqMov , aDbStruct , __cRdd )
MsOpenDbf( .T. , __cRDD , cArqMov , cAliasMov , .T. , .F. )

IF ( lRet := ( Select( cAliasMov ) > 0 ) )

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Retorna Nomes Validos Para os Arquivos de Indices             ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	For nBag := 1 To nLenBag
	   	#IFNDEF TOP
	   		aOrdBag[ nBag , 2 ] := ( RetArq( "TOPCONN" , cArqMov , .F. ) + AllTrim( aOrdBag[ nBag , 3 ] ) )
	   	#ELSE
			aOrdBag[ nBag , 2 ] := Upper( AllTrim( ( cArqMov + AllTrim( aOrdBag[nBag,3] ) ) ) )
    	#ENDIF
    Next nBag

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Compara e Atualiza a Estrutura dos Arquivos                   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	IF ( lRet := fStructArq( aDbStruct , cAliasMov , cArqMov , aOrdBag , .T. , .F. ) )

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Cria Indices                                                  ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		fArqMovCreateIndex( cAliasMov , cArqMov , aOrdBag )
	    
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Verifica se Todas as Ordens foram Carregadas	               ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		For nBag := 1 To nLenBag
			IF !( lRet := fContemStr( ( cAliasMov )->( IndexKey( nBag ) ) , aOrdBag[  nBag , 01 ] , .T. ) )
				/*
				ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				³ Exclui os Indices para que possam ser Recriados              ³
				ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				IF ( lRet := fFimArqMov( cAliasMov , aOrdBag , cArqMov , .T. , .F.  ) )
					/*
					ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					³Recria os Indices se Houver Diferencas nas Chaves			   ³
					ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
					fArqMovCreateIndex( cAliasMov , cArqMov , aOrdBag )
					/*
					ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					³ Verifica Novamente se Todas as Ordens foram Carregadas	   ³
					ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
					For nBag := 1 To nLenBag
						IF !( lRet := fContemStr( ( cAliasMov )->( IndexKey( nBag ) ) , aOrdBag[  nBag , 01 ] , .T. ) )
							Exit
						EndIF
					Next nBag
				EndIF	
				Exit
			EndIF
		Next nBag

		IF ( lRet )

			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Mapeia 1 Campo no TOP										   ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			#IFDEF TOP
				IF RddName() == "TOPCONN" .and. TCSrvType() != "AS/400" .and. HasMapper()
					TcSrvMap( cAliasMov , AllTrim( FieldName(1) ) )
				EndIF
			#ENDIF

			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Seta Ordem 1 para o novo arquivo aberto                      ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			*/
			( cAliasMov )->( dbSetOrder( 01 ) )
		
		EndIF
	
	EndIF

EndIF

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Restaura Arquivo Atual  caso nao tenha conseguido abrir³
³Arquivos de Meses Anteriores ( RC ou RI )		        ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
IF !( lRet )          


	IF ( Select( cAlias ) > 0 )
		( cAlias )->( dbCloseArea( ) )
	EndIF
	ChkFile( cAlias , .F. )


EndIF

dbSelectArea( cSvAlias )

Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ PLA825Ok  ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 08/12/05³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Confirma parametros antes de continuar processamento       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLA825Ok()
Return (MsgYesNo(OemToAnsi(STR0009),OemToAnsi(STR0010))) // "Confirma configura‡„o dos parƒmetros?" ## "Atencao"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fProcBBT   ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 04/01/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Le tabela BBT (Titulo Gerados pelo PLS) e grava tabela     ³±±
±±³Descri‡„o ³ "SRX" com o Valor das Faturas por Tomador                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fProcBBT(aCodPD)

   Local cSQL, aDadosSA1, cChaveSA1, aCC
   Local cBBTName := RetSQLName("BBT") // Titulos Gerados pelo PLS

   cSQL     := " SELECT BBT_CLIFOR, BBT_LOJA, BBT_BASINS "
   cSQL     += " FROM " + cBBTName 
   cSQL     += " WHERE (BBT_CODOPE >= '" + cCodOpeDe + "' AND "
   cSQL     += "        BBT_CODOPE <= '" + cCodOpeAte + "') AND "
   cSQL     += "        BBT_MESTIT = '" + cMesPag + "' AND "
   cSQL     += "        BBT_ANOTIT = '" + cAnoPag + "' AND "
   cSQL     += "        BBT_INTERC = '0' AND "
   cSQL     += "        BBT_RECPAG = '0' AND "
   cSQL     += "        " + cBBTName + ".D_E_L_E_T_ <> '*' "

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Exibe mensagem...                                                        ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   MsProcTxt(STR0004) // "Buscando dados no servidor..."
   ProcessMessages()

   PLSQuery(cSQL, "Trb825") // Igual ao TCQuery

   Trb825->(DbGotop()) 
   aCC := {}
   
   Do While ! Trb825->(Eof())
   
      MsProcTxt(STR0011 + Trb825->(BBT_CLIFOR+BBT_LOJA) + "... ") // "Processando Cliente "
      ProcessMessages()
      
      aDadosSA1 := GetAdvFVal("SA1", { "A1_CEINSS", "A1_PESSOA", "A1_CGC" }, xFilial("SA1")+Trb825->(BBT_CLIFOR+BBT_LOJA), 1, { "", "" })
      If (aDadosSA1[2] == "F" .Or. Empty(aDadosSA1[2])) .And. Empty(aDadosSA1[1]) .Or. ; // Cliente pagador eh Pessoa Fisica e nao possui CEI
         (fInterc(aDadosSA1[3]))
         cChaveSA1 := "OPERADORA"                        
         // Nao deve gerar o valor da Fatura qdo o Tomador for a propria OPERADORA
         Trb825->(DbSkip())
         Loop
       Else
         cChaveSA1 := Trb825->(BBT_CLIFOR+BBT_LOJA)
      EndIf
   
      nInd := aScan(aCC, {|x| x[1] == cChaveSA1})
      If nInd == 0
         aAdd(aCC, { cChaveSA1, 0 })
         nInd := Len(aCC)
      EndIf
      aCC[nInd, 2] += Trb825->BBT_BASINS
      
      Trb825->(DbSkip())
      
   EndDo      
                       
   Trb825->(DbCloseArea())
   
   fGr_SRX(aCC, SubStr(cAnoPag, 3, 2), cMesPag, aCodPD)
   
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fGr_SRX    ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 04/01/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava o arquivo "SRX" com o Valor das Faturas por Tomador  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fGr_SRX(aCC, cAnoPag, cMesPag, aCodPD)

    Local   i
    Local   nX		   := 1
    Local   nI 		   := 1    
    Local   nRecVal	   := 0
    Local   nRegistros
	Local   nCnt
	Local   nItens
	Local   cTip       := "15"
	Local   cCodPD     := aCodPD[VLRFATURA]
    Local   cChaveSA1  := ""
    Local   cCodRDA    := ""
    Local   aDadosSA1  := {}
    Local   aDadosBAU  := {}
    Local   aCodFun    := {}
	Private nUsado     := 0
	Private aHeader    := {}
	Private aCols      := {}
	Private nOpcx      := 4
	Private lUsadoGP := IF(Empty(X3USADO("RE_TPDATO")),.F.,X3USADO("RE_TPDATO"))      
	Private lAdmin  	:= FWIsAdmin( __cUserID )
	Private nTamFil		:= FWGETTAMFILIAL
	Private aInfoUser	:= {}
	Private aInfoGrup	:= AllGroups(.F.) 
	Private aEmp		:= {}
	Private nTotLinhas 	:= 0
	Private nLinAcols
	                 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se usuario nao for administrador, busca os acessos do usuario³
	//³ Se ele possui acesso a todas as filiais, sera administrador. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lAdmin     
	    //Ordem pelo ID do usuário/grupo
		PswOrder( 1 )   
		//Pesquisa por usuario - Obtem as informcoes de usuário.
		PswSeek( __cUserID, .T. )
		aInfoUser := PswRet( 2 )
		//Procura o Grupo por Codigo
		aRet := AllGroups(.F.)  
		//Obtem os Grupos no qual o usuário participa e carrega sua posicao
		aGrupoAc := UsrRetGrp()
		//-- Verifica se prioriza o grupo de acessos
		lPrioriza:= aInfoUser[1][11]               
		//--Obtem informações de grupo do usuario	
	   	aEmpresas(@aEmp)  
		
		For nX:= 1 To Len(aGrupoAc)
			If lPrioriza 
				For nI := 1 to Len(aRet)
					nPos	 := Ascan(aRet, {|X| Alltrim(aRet[nI, 1, 1]) == aGrupoAc[nX]})
					If (nPos > 0)
						nRecVal  := nPos 
					EndIf		
				Next nI	
				//Verifica quais Empresa e Filiais
				If nRecVal > 0
					aRetPrio := FWGrpEmp(aGrupoAc[nRecVal])
				Endif
				//clona os acessos de Empresas e Filiais do grupo
		   		aInfoUser[1][6]:= aClone(aRetPrio)
		   	EndIf	
		Next               
	
	 	//-- Se prioriza grupo, verifica se algum grupo eh de administrador
		IF lPrioriza                                
	        lAdmin :=  fAccess(aEmp,'@@@@') 
	    Endif
		
		IF !lAdmin
			IF Len(aInfoUser[1][6]) > 0
				lAdmin    := If( aInfoUser[1][6][1] == "@@@@", .T., .F. )
			Endif  
		Endif
	EndIf	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Funcao cadastrada na tabela SRJ que sera utilizada para gerar dados na SEFIP ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aCodFun, GetMV("MV_PLSFNSF"))
    IF SRJ->(FieldPos("RJ_CODCBO")) > 0
    	aAdd(aCodFun, Posicione("SRJ", 1, xFilial("SRJ")+aCodFun[1], "RJ_CODCBO"))
 	Else
    	aAdd(aCodFun, Posicione("SRJ", 1, xFilial("SRJ")+aCodFun[1], "RJ_CBO"))
 	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o cabecalho                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SX2")
	DbSeek("SRX")
	DbSelectArea("SR5")
	DbSetOrder(2)
	DbSeek(Space(len(SR5->R5_FILIAL))+"X"+cTip)
	nRegistros := IIf(SR5->R5_TAMANHO <= 0, 1, SR5->R5_TAMANHO)
	Do While ! SR5->(Eof()) .And. SR5->R5_ARQUIVO == "X"+cTip
		If SR5->R5_USADO != " " .And. cNivel >= Val(SR5->R5_NIVEL)
			nUsado++
			aAdd(aHeader,{ Trim(SR5->R5_TITULO),SR5->R5_CAMPO,SR5->R5_PICTURE,SR5->R5_TAMANHO,SR5->R5_DECIMAL,;
			               SR5->R5_VALID,SR5->R5_USADO,SR5->R5_TIPO,SR5->R5_F3,SR5->R5_RESERV,Val(SR5->R5_ORDEM),Val(R5_POSICAO),SR5->R5_CHAVE } )
		EndIf
		DbSkip()
	EndDo

	DbSetOrder(1)
	If Len(aHeader) == 0
		Help(" ", 1, "A150SSR5")
		Return
	EndIf

	nCnt := 0
	DbSelectArea("SRX")
	DbSetOrder(2)
	DbSeek(cTip)
	Do While ! SRX->(Eof()) .And. SRX->RX_TIP == cTip
		nCnt ++
		DbSkip()
	EndDo

	nCnt   := Int(nCnt/nRegistros)
	nCnt   := IIf(nOpcx == 3, 1, nCnt)
	aCols  := Array(nCnt, nUsado+IIf(nOpcx=2 .Or. nOpcx=6, 0, 1))
	nItens := 0
	nCnt   := 0                                             

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o aCols com os dados gravados no SRX - Tipo 15         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	fCarrega15(nRegistros, @nItens, nOpcx)
 	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Zera valores no array aCols pois, se nao houver mais fatura   ³
	//³ para um determinado TOMADOR, geraria com o valor ja gravado.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	For i := 1 To Len(aCols)
 	   aCols[i, fPosCpo("X15_BASE  ")] := 0
 	Next i

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inclui/Altera todos os CC's do array aCC no array aCols      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    For i := 1 To Len(aCC) 	
        // Pesquisa se ja existe dados para o CC (TOMADOR) em questao, caso nao exista, grava SI3, SRA e SRC para 
        // que o prog9rama gere o TIPO 20/30 referente a este CC (TOMADOR) com o valor das faturas emitidas
        // Neste caso o SRC e gravado com R$ 0,01 de base de INSS apenas para gerar o arquivo da SEFIP
        cChaveSA1 := aCC[i, 1]
    	DbSelectArea(cSI3)
    	DbSetOrder(1)
        If ! DbSeek(xFilial(cSI3)+PadR(cChaveSA1, 9), .F.) .And. aCC[i, 2] > 0
           cCodRDA   := cRDAPad
           aDadosSA1 := GetAdvFVal("SA1", { "A1_NOME", "A1_END", "A1_BAIRRO", "A1_CEP", "A1_MUN", "A1_EST", "A1_CGC", "A1_CEINSS", "A1_PESSOA" }, xFilial("SA1")+cChaveSA1, 1, { "", "", "", "", "", "", "", "", "" })
           aDadosBAU := GetAdvFVal("BAU", { "BAU_NOME", "BAU_INSS", "BAU_END", "BAU_BAIRRO", "BAU_MUN", "BAU_EST", "BAU_CEP","BAU_CBO" }, xFilial("BAU")+cCodRDA, 1, { "", "", "", "", "", "", "", "" })
           fGr_SI3(@cChaveSA1, aDadosSA1)       
           fGr_SRA(cChaveSA1, aDadosSA1, cCodRDA, aDadosBAU, aCodFun)
           fGr_SRC(aCodPD[BASEINSSPJ], cChaveSA1, cCodRDA, 0.01) // Base INSS Pessoa Juridica
   	       // Grava um centavo para o ID Calc 288 (INSS Outras Empresas) para que a SEFIP seja gerada com
 	       // ocorrencia "05", onde sera possivel informar o valor de INSS retido para cada RDA
           fGr_SRC(aCodPD[SALCONTRIB], cChaveSA1, cCodRDA, 0.01) // Inss Outras Empresas
        EndIf
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa se ja existe a chave no SRX - Tipo 15               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 	nInd := aScan(aCols, {|x| AllTrim(x[fPosCpo("X15_EMPRE1")]) == FWCodFil() .And. ;
 		                          AllTrim(x[fPosCpo("X15_CC    ")]) == aCC[i, 1]      .And. ;
 	    	                      AllTrim(x[fPosCpo("X15_MM1   ")]) == cMesPag        .And. ;
 	        	                  AllTrim(x[fPosCpo("X15_AA1   ")]) == cAnoPag        .And. ;
 	            	              AllTrim(x[fPosCpo("X15_PD    ")]) == cCodPD         .And. ; 
	 	                          AllTrim(x[fPosCpo("X15_TPCONT")]) == "1" })
 		If nInd == 0
	 	   aAdd(aCols, Array(nUsado + 1))     
 		   nInd := Len(aCols)
	 	   aEval(aHeader, { |x| aCols[nInd, fPosCpo(x[2])] := IIf(x[8] == "N", 0, Space(x[4])) })
    	   aCols[nInd, fPosCpo("X15_EMPRE1")] := FWCodFil()
	       aCols[nInd, fPosCpo("X15_CC    ")] := PadR(aCC[i, 1], aHeader[fPosCpo("X15_CC"), 4])
    	   aCols[nInd, fPosCpo("X15_MM1   ")] := cMesPag
	       aCols[nInd, fPosCpo("X15_AA1   ")] := cAnoPag
    	   aCols[nInd, fPosCpo("X15_PD    ")] := cCodPD
	       aCols[nInd, fPosCpo("X15_TPCONT")] := "1"
    	   aCols[nInd, nUsado + 1]            := .F.
       
	 	EndIf
	    aCols[nInd, fPosCpo("X15_BASE  ")] := aCC[i, 2]
	Next i
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o array aCols no SRX - Tipo 15                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    DbSelectArea("SRX") 
	DbSetOrder(2)
	//--Alteracao
	If nOpcx = 4
		DbSeek(cTip)
		Do While ! SRX->(Eof()) .And. SRX->RX_TIP == cTip
			RecLock("SRX", .F., .T.)
			nCnt ++
 			DbDelete()
			MsUnlock()
			DbSkip()
		Enddo
	EndIf
	//--Gravacao na Inclusao e Alteracao        
	If nOpcx == 3 .Or. nOpcx == 4
		GP150Grava("SRX", cTip)
	EndIf	
 	                  
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ fPosCpo   ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 04/01/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna posicao de determinado campo dentro de aHeader     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fPosCpo(cCampo)
Return aScan(aHeader, {|x| AllTrim(x[2]) == AllTrim(cCampo) })



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao    ³ fTpPrest  ³ Autor ³ Sandro Hoffman Lopes ³ Data ³ 20.06.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao ³ Selecionar os Tipos de Prestador que serao gerados.        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fTpPrest(l1Elem,lTipoRet)

   Local cTitulo  := ""
   Local MvPar
   Local MvParDef := ""
   Local aCBOX    := {}
   Local aTpPrest := {}
   Local cAlias

   DEFAULT lTipoRet := .T.

   l1Elem := If (l1Elem = Nil , .F. , .T.)

   cAlias := Alias()

   If lTipoRet
	  MvPar := &(Alltrim(ReadVar()))		 // Carrega Nome da Variavel do Get em Questao
	  MvRet := Alltrim(ReadVar())			 // Iguala Nome da Variavel ao Nome variavel de Retorno
   EndIf
                                         
   aCBOX := RetSx3Box(X3CBox(Posicione('SX3', 2, "BAU_COPCRE", 'X3_CBOX')),,,1)
   aEval(aCBOX, {|x| IIf(!Empty(x[1]), aAdd(aTpPrest, x[1]),) })
   MvParDef := "1234"
   cTitulo  := "Tipo de Prestador"
   If lTipoRet
      If f_Opcoes(@MvPar, cTitulo, aTpPrest, MvParDef, 12, 49, l1Elem)  // Chama funcao f_Opcoes
         &MvRet := MvPar // Devolve Resultado
      EndIf
   EndIf	

   DbSelectArea(cAlias) // Retorna Alias

Return(If(lTipoRet, .T., MvParDef))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ fInterc   ³ Autor ³ Angelo Sperandio      ³ Data ³ 26/12/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o cliente eh uma operadora                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fInterc(cCGC)

Local lRet    := .F.
Local nPosBA0 := BA0->(Recno())

SIX->(dbSetOrder(1))
BA0->(dbSetOrder(4))
If  BA0->(msSeek(xFilial("BA0")+cCGC))
    lRet := .T.
Endif
BA0->(dbSetOrder(1))
BA0->(dbGoTo(nPosBA0))

Return(lRet)
                  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ fCriaSX1  ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 08/12/05³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica Grupo do Pergunte no SX1 e cria se necessario     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fCriaSX1(cPerg)

Local aRegs	:= {} 

cPerg := Padr("PLA825",Len(SX1->X1_GRUPO))

DbSelectArea("SX1")
SX1->(DbSetOrder(1))

If SX1->(DbSeek(cPerg+"01")) .And. AllTrim(SX1->X1_F3) <> "B89PLS" 
	DbSeek(cPerg)
	While !EoF() .And. AllTrim(SX1->X1_GRUPO) == "PLA825"
		SX1->(RecLock("SX1",.F.))
			DbDelete()
		SX1->(MsUnlock())	
		SX1->(Dbskip())
	EndDo

	aAdd(aRegs,{cPerg,"01","Operadora De ?"            ,"","","mv_ch1","C", 4,0,0,"G",""          ,"mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","B89PLS","","",""})
	aAdd(aRegs,{cPerg,"02","Operadora Até ?"           ,"","","mv_ch2","C", 4,0,0,"G",""          ,"mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","B89PLS","","",""})
	aAdd(aRegs,{cPerg,"03","Ano do Lote de Pagamento ?","","","mv_ch3","C", 4,0,0,"G",""          ,"mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""      ,"","",""})
	aAdd(aRegs,{cPerg,"04","Mês do Lote de Pagamento ?","","","mv_ch4","C", 2,0,0,"G",""          ,"mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""      ,"","",""})
	aAdd(aRegs,{cPerg,"05","RDA Padrão ?"              ,"","","mv_ch5","C", 6,0,0,"G",""          ,"mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","BA0PLS","","",""})
	aAdd(aRegs,{cPerg,"06","Tipo de Prestador ?"       ,"","","mv_ch6","C", 4,0,0,"G","fTpPrest()","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","",""      ,"","",""})

	PlsVldPerg(aRegs)
EndIf
     
Return  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AtuSXB   ³ Autor ³ Totvs                 ³ Data ³ 26/07/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para atualizar o SXB                           	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSXB() 

Local aSXB    := {}
Local aEstrut := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
Local i       := 0
Local j       := 0
Local bAtu	  := .F.

DbSelectArea("SXB")
SXB->(DbSetorder(1))

If !SXB->(DbSeek("B89PLS"))        
	bAtu := .T.
    aAdd(aSXB,{"B89PLS","1","01","DB","Operadoras de Saude","Operadoras de Salud","Health Operator","BA0",""})	 
	aAdd(aSXB,{"B89PLS","2","01","02","Nome da Operadora"  ,"Nombre de Operadora","Operator Name","",""})	 
	aAdd(aSXB,{"B89PLS","2","02","01","Codigo da Operadora","Codigo de Operadora","Operator Code","",""})						 
	aAdd(aSXB,{"B89PLS","4","01","01","Codigo da Operadora","Codigo de Operadora","Operator Code","BA0->(BA0_CODIDE+'.'+BA0_CODINT)",""})  
	aAdd(aSXB,{"B89PLS","4","01","02","Nome da Operadora"  ,"Nombre de Operadora","Operator Name","BA0_NOMINT",""})
	aAdd(aSXB,{"B89PLS","4","02","03","Codigo da Operadora","Codigo de Operadora","Operator Code","BA0->(BA0_CODIDE+'.'+BA0_CODINT)",""})
	aAdd(aSXB,{"B89PLS","4","02","04","Nome da Operadora"  ,"Nombre de Operadora","Operator Name","BA0_NOMINT",""})
	aAdd(aSXB,{"B89PLS","5","01","","","","","BA0->(BA0_CODIDE+BA0_CODINT)",""})
EndIf 

If !SXB->(DbSeek("BA0PLS"))        
	bAtu := .T.
    aAdd(aSXB,{"BA0PLS","1","01","RE","","","","BAU",""})	 
	aAdd(aSXB,{"BA0PLS","2","01","01","","","","PLSPESCRE(PLSINTPAD())",""})	 
	aAdd(aSXB,{"BA0PLS","5","01","01","","","","BAU_CODIGO",""})
EndIf 

If bAtu
	For i:= 1 To Len(aSXB)
		RecLock("SXB",.T.)	
		For j:=1 To Len(aSXB[i])
			If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
			EndIf
		Next j	
		dbCommit()
		MsUnLock()
	Next i
EndIf

Return                         


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³aEmpresas ºAutor  ³Equipe RH           º Data ³  21/08/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para obter grupos do usuario. 						  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function aEmpresas(aEmp)

//Pesquisa por usuario
PswSeek( __cUserID, .T. )
//--Obtem os grupos do usuario
aEmp := PswRet( 1 )[1][10]   

Return(aEmp)
                       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fAccess   ºAutor  ³Equipe RH           º Data ³  21/08/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verificar se possui acesso a Filial Cadastrada.			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA150                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fAccess(aEmp,cMyFil)
Local lRet := .F.                                     
Local nI    

For nI:=1 to len(aEmp)
    If (lRet:= (cMyFil $ aEmp[nI]))
        Exit
    Endif
Next nI

Return (lRet) 
