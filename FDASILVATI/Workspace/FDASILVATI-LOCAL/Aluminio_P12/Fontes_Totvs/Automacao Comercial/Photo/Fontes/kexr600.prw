#INCLUDE "Rwmake.ch"
#INCLUDE "DIRECTRY.ch"
#INCLUDE "KEXR600.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o    ³ Kexr600    ³ Autor ³ Almeida               ³ Data ³ 15/03/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Impressao de Nota Fiscal                                     ³ ±±
±±³          ³ Esta rotina de Impressao Funciona com base no Arquivo SF2/SF1³ ±±
±±³          ³ e o Arquivo configurador de Nota Fiscal.                     ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso      ³ Kodak                                                        ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Alteracao ³Mauricio Canalle - 13/06/01                                   ³ ±±
±±³          ³Qdo. for emissao de nf de entrada pela rotina de troca/       ³ ±±
±±³          ³devolucao LOJA020 nao pedir parametros SX1 e forcar a nota de ³ ±±
±±³          ³entrada corrente no SF1                                       ³ ±±
±±³          ³Luiz Eduardo Fael - TI0920 23/07/01                           ³ ±±
±±³          ³criacao da variavel cCFO para imprimir na nota                ³ ±±
±±³          ³                                                              ³ ±±
±±³Alteracao ³Fabio Fongaro    - 13/06/01                                   ³ ±±
±±³          ³Qdo for emissao de nf entrada, perguntar pelo codigo          ³ ±±
±±³          ³do fornecedor/loja, porque podem existir notas de numero e    ³ ±±
±±³          ³serie iguais mas de fornecedores diferentes e estava juntando ³ ±±
±±³          ³os produtos na mesma nota.                                    ³ ±±
±±³          ³                                                              ³ ±±
±±³Alteracao ³Vanderlei Piasse - 14/04/04                                   ³ ±±
±±³			 ³ Adaptado para Guatemala as mesmas condicoes de Venezuela.    ³ ±±
±±³          ³                                                              ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXR600()

Local lFoundNF  := .F.
Local lRemito   := .F.
Local nY				//Controle de For
//Private nTipo     := 15
//Private aOrdem    := {}
//Private lEnd      := .F.
//Private lAbortPrint  := .F.
Private m_pag     := 1
Private li        := 80
Private cPerg     := "KEX600"
Private aDadosCli := {}
Private cArquivo  := "SF2"
Private CbTxt     := ""
Private CbCont    := ""
Private nOrdem    := 0
Private tamanho   := "P"
Private limite    := 220
Private titulo    := PadC(OemToAnsi(IIF(cPaisLoc=="SAL",STR075,STR029)),74)	//"Nota Fiscal"
Private cDesc1    := PadC(OemToAnsi(IIF(cPaisLoc=="SAL",STR076,STR030)),74)	//"Este programa ira emitir a Nota Fiscal de Entrada/Saida"
Private cDesc2    := ""
Private cDesc3    := ""
Private aReturn   := {}
Private nomeprog  := "KEXR600"
Private wnrel     := "KEXR600"
Private nLastKey  := 0
Private aConfImp  := {}
Private cTipoNF   := ""
Private cTipoNota := 0
Private lRetorno  := .t.
Private lSaida    := .t.
Private lKexp600  := (ExistBlock("KEXP600"))

Private _cModelNF := ""		//Modelo padrao selecionado no inicio da impressao caso o cliente nao
							//possua modelo cadastrado (MV_NOTACLI == "C") sera usado este modelo

Private lLocxNF   := AllTrim(FunName()) $ "MATA101N|MATA102N|MATA462N|MATA462AN|MATA465N|MATA466N|MATA467N|MATA468N"
Private _cTipoDoc := "10|04"  //NF de Compras
Private _cTpDocto := "01|02"  //NF de Venda

Public  _aModNfP  := {}

//Verifiquei se existe grupo de perguntas KEX600
ValidPerg()                                    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava na data de saida, a data base do sistema.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA"
	dbSelectArea("SX1")
	dbSetOrder(1)
	dbSeek("KEX60007") // Nota ate
	If Trim(SX1->X1_ORDEM) == "07"
		If RecLock("SX1",.F.)
			SX1->X1_CNT01 := "'" + DTOC(dDataBase) + "'"
			msUnLock()
		Endif
	Endif
Endif    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Para troca/devolucao emite a nota de entrada gerada sem exibir a tela de parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FunName() $ "LOJA720"  //"LOJA020|LOJA021" RAFAEL
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada, criado para retes (troca/devolucao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lKexp600
		ExecBlock("KEXP600",.F.,.F.)
	EndIf
	
	Pergunte(cPerg,.F.)	// Pergunta no SX1
	If Type("_aNotaDev") <> "U"
		mv_par01 := substr(_aNotaDev[1],1,TamSX3("D2_DOC")[1])                 		// Nota de
		mv_par02 := substr(_aNotaDev[len(_aNotaDev)],1,TamSX3("D2_DOC")[1])    		// Nota ate
		mv_par03 := substr(_aNotaDev[1],TamSX3("D2_DOC")[1]+1,TamSX3("D2_SERIE")[1])  // Serie
	Else
		mv_par01 := SF1->F1_DOC    // Nota de
		mv_par02 := SF1->F1_DOC    // Nota ate
		mv_par03 := SF1->F1_SERIE  // Serie
	Endif
	mv_par04 := 1               	// NF de Entrada
	mv_par05 := 2               	// Dados do Cliente NAO
	mv_par06 := 1	            	// Servicos
	If cPaisLoc <> "BRA"
		mv_par07 := 1	   			// Notas de Saida (Fatura/Aglutinada)
		_cTipoDoc:= "04"         	// NCC		
	Endif
	mv_par08 := SF1->F1_FORNECE
	mv_par09 := SF1->F1_LOJA
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ _aNotaDev:={} - esta variavel esta sendo zerado no PONTO LOJA020. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    DbSelectArea("SX1")
    DbSetOrder(1)
    If DbSeek("KEX60001")
	    Reclock("SX1",.F.)
       	SX1->X1_CNT01 := mv_par01
  	    MsUnlock()
       	DbSkip()
	    Reclock("SX1",.F.)       
       	SX1->X1_CNT01 := mv_par02
  	    MsUnlock()       
		DbSkip()
  	    Reclock("SX1",.F.)       
       	SX1->X1_CNT01 := mv_par03              
  	    MsUnlock()              
	 EndIf   
ElseIf !lLocxNF
	Pergunte(cPerg,.T.)	// Pergunta no SX1
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametros da impressao:            ³
//³                                    ³
//³MV_PAR01 -> Da Nota                ?³
//³MV_PAR02 -> Ate Nota               ?³
//³MV_PAR03 -> Serie                  ?³
//³MV_PAR04 -> Tipo da Nota(Ent/Sai)  ?³
//³MV_PAR05 -> Digita dados do cliente?³
//³MV_PAR06 -> Imprime(Serv./Envelope)?³
//³MV_PAR07 -> Tp impr(Fat/Agl/Remito)?³
//³MV_PAR08 -> Fornecedor             ?³
//³MV_PAR09 -> Loja                   ?³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cTipoNota := Iif(cPaisLoc <> "BRA",MV_Par07,0)
lRemito   := cTipoNota == 3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a nota e de Entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par04 ==1
   If lLocxNF
	  cArquivo := "SF1"
	  cTipoNF  := "E"	
   Else
	  DbSelectArea("SF1")                // * Cabecalho da Nota Fiscal de Entrada
	  DbSetOrder(1)
	  DbSeek(xFilial()+mv_par01+mv_par03,.t.)
	  If cPaisLoc <> "BRA"
	     lFoundNF  := .F.
	     While !Eof() .AND. xFilial("SF1") == SF1->F1_FILIAL .AND. mv_par01+mv_par03 <= ;
	         SF1->F1_DOC+SF1->F1_SERIE .AND. !lFoundNF
	      
	        If SF1->F1_DOC+SF1->F1_SERIE > mv_par02+mv_par03
	           DbSkip()
	           Loop
	        EndIf

	        If IIf(lRemito,SF1->F1_TIPODOC <> "60",!SF1->F1_TIPODOC $ _cTipoDoc)
	           DbSkip()
	           Loop
	        EndIf
	      
	        lFoundNF  := .T.
	      
	     End
	  EndIf
	 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	 //³Se nao encontrou a nota sai da rotina³
     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 If cPaisLoc <> "BRA"
	  	If !lFoundNF
	  		HELP(" ",1,"SEMDADOS")
	  		Return
	  	EndIf
	  EndIf
	  If mv_par05 == 1 .OR. (SF1->F1_TIPO =="D" .AND. SF1->F1_FORNECE == GetMV("MV_CLIPAD"))
	  
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se for nota fiscal de entrada de devolucao e o cliente usado foi³
		//³ o cliente padrao, pede os dados do cliente                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		 aDadosCli := TelaDados()
	  EndIf
	  cArquivo := "SF1"
	  cTipoNF:="E"	// Define Entrada/Saida
   EndIf	  
Else
   If lLocxNF
	  cArquivo := "SF2"	
	  cTipoNF  := "S"	   
   Else
      DbSelectArea("SF2")                // * Cabecalho da Nota Fiscal Saida
	  DbSetOrder(1)
	  DbSeek(xFilial()+mv_par01+mv_par03,.T.)
	  If cPaisLoc <> "BRA"
	     lFoundNF  := .F.
	     While !Eof() .AND. xFilial("SF2") == SF2->F2_FILIAL .AND. mv_par01+mv_par03 <= ;
	         SF2->F2_DOC+SF2->F2_SERIE .AND. !lFoundNF
	      
	        If SF2->F2_DOC+SF2->F2_SERIE > mv_par02+mv_par03
	           DbSkip()
	           Loop
	        EndIf

	        If IIf(lRemito,SF2->F2_TIPODOC <> "50",!SF2->F2_TIPODOC $ _cTpDocto)
	           DbSkip()
	           Loop
	        EndIf
	      
           //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Guatemala - Nao imprime as notas fiscais de saida normais.³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           If cPaisLoc == "GUA"
              If Alltrim(FunName()) $ ("KEXR600")
                 If SF2->F2_TIPODOC == "01"
                    dbSkip()
                    Loop
                 Endif
              Endif
           Endif

	        lFoundNF  := .T.
	      
	     End
	  EndIf	
	 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	 //³Se nao encontrou a nota sai da rotina³
	 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  If cPaisLoc <> "BRA"
	  	If !lFoundNF
	  		HELP(" ",1,"SEMDADOS")
	  		Return
	  	EndIf
	  EndIf	  
	  If mv_par05 == 1 //.AND. SF2->F2_CLIENTE == GetMV("MV_CLIPAD")  //Retirado conforme Solicitacao da BELCOLOR
	     aDadosCli := TelaDados()
	  EndIf
	  cArquivo := "SF2"	
	  cTipoNF:="S"	
   EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia processo de Impressao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While .t.
	aConfImp    := {}
	lRetorno    := .t.
	lSaida      := .t.
	_aModNfP    := {}
	_aDirectory := Directory("*.NF*")
	For nY := 1 to Len(_aDirectory)
		AADD(_aModNFp,_aDirectory[nY,1])
	Next nY
	If len(_aModNFp)=0
		MsgInfo(OemToAnsi(IIF(cPaisLoc=="SAL",STR077,STR033)))		//"Nao foi Encontrado nenhum modelo de Nota fiscal pelo Sistema"
		Return(.F.)
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita dados para ativacao da Impressora                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aConfImp:= CfgImpres(cTipoNF)     //aConfImp[1,1] - Drive da Impressora
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³aConfImp[1,2] - Porta da Impressora                ³
	//³aConfImp[1,3] - Arquivo configurador de Nota Fiscal³
	//³	                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If Len(aConfImp)=0                    //Ocorreu erro
		Return(.f.)
	Endif
	If aConfImp[1,3] # "MOD.CLIENTE"
		If !File(aConfImp[1,3])
			Help(" ",1,"NOARQPAR")
			Return(.f.)
		EndIf
	Endif
	
	_cModelNF := aConfImp[1,3]		//modelo da NF - Solicitacao da BELCOLOR
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³   aReturn := { "", 1, "" , 2, 2, RetPort(aConfImp[1,2]) , "",IndexOrd() }³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aReturn := { "", 1, "" , 2, 2,aConfImp[1,2], "",IndexOrd() }
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Colocado Set Printer Off	para corrigir mensagem que nao consegue comunicacao com³
	//³a porta LPT quando e impressao da nota fiscal de devolucao da troca             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	set printer off
	If !(AllTrim(FunName()) $ "LOJA720") //RAFAEL "LOJA020|LOJA021"
		WNRel := SetPrint(cArquivo,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.)
	Else
		WNRel := SetPrint(cArquivo,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,,,,,,,aConfImp[1,1],.T.,,aConfImp[1,2])
	EndIf
	
	If nLastKey == 27
		Return(.f.)
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ SetDefault(aReturn,cArquivo)                            ³
	//³	                                                        ³
	//³ Verifica posicionamento da impressora                   ³
	//³ VerImp()                                              ³
	//³	                                                        ³
	//³ Inicia Impressao da Nota Fiscal                         ³
	//³ Caso tudo algum erro tenha ocorrido retorna lsaida = .f.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RptStatus({|| lSaida:=RptDetail()})
	
	Set Device To Screen
	
	If !lSaida
		Loop
	Endif
	
	If aReturn[5] == 1
		Set Printer TO
		dbcommitAll()
		ourspool(wnrel)
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ MS_FLUSH()³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
	Exit
	
Enddo

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ RptDetail  ³ Autor ³                       ³ Data ³ 15/03/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Funcao responsavel pela Execucao do Filtro das Notas Fiscais ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Retorno   ³ Retorna .t. caso nao tenha ocorrido nenhuma falha            ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	              									          ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RptDetail()
Local lRetRpt     := .t.
Local lRemito     := cTipoNota == 3
Local cTipo       := IIf(Right(Alltrim(aConfImp[1,3]),3)=="NFS","S","E")    // Define Nota de Saida e Nota de Entrada
Local _cMvNOTACLI := GetNewPar("MV_NOTACLI","N")
cTipo := IIF(Alltrim(aConfImp[1,3])=="MOD.CLIENTE","S",cTipo)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa SetRegua³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(Val(mv_par02)-Val(mv_par01))

If cTipo = "S"   // Nota Fiscal de Saida
   While !SF2->(Eof()) .AND. SF2->F2_DOC >= mv_par01 .AND. SF2->F2_DOC <= mv_par02
      If SF2->F2_SERIE == mv_par03
	     If nLastKey == 27
			Return(.f.)
         Endif
         
         If cPaisLoc <> "BRA" .AND. !lLocxNF 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³If SF2->F2_TIPODOC <> IIf(lRemito,"50","01")³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	        If (!SF2->F2_TIPODOC $ _cTpDocto)
               SF2->(DbSkip())
               Loop
            EndIf                      
         EndIf
         
		 If Len(aDadosCli) > 0
		    aConfImp[1,3] := _cModelNF             //Solicitacao da BELCOLOR
         Else
		    If _cMvNotaCli == "C" .AND. MV_PAR04 == 2
			   DbSelectArea("SA1")
			   DbSetOrder(1)
			   DbSeek(xFilial("SA1") + SF2->F2_CLIENTE + SF2->F2_LOJA)
			   If !Empty(SA1->A1_MODENOT)
			      If ASCAN(_aModNFp,AllTrim(SA1->A1_MODENOT)) == 0
				      MsgInfo(OemToAnsi(STR055) + " " + AllTrim(SA1->A1_MODENOT) + " " + ;  //"O modelo"
					   	     OemToAnsi(STR056) + " " + SF2->F2_CLIENTE + "/" + SF2->F2_LOJA + ;  //"que esta cadastrado no cliente"
					    	 " " + OemToAnsi(STR057) + Chr(13) + Chr(10) + STR067 +;  //"nao existe no sistema. Por favor verifique se o mesmo nao foi excluido!"###"Sera utilizado o modelo: "
						 	 _cModelNF)
					  aConfImp[1,3] := _cModelNF		//Solicitacao da BELCOLOR
				   Else
				      aConfImp[1,3] := Alltrim(SA1->A1_MODENOT)+".NFS"
			       Endif
			   Else
			      MsgInfo(OemToAnsi(STR058) + " " + SF2->F2_CLIENTE + "/" + SF2->F2_LOJA + " " + ;  //"O cliente"
					 	  OemToAnsi(IIF(cPaisLoc=="SAL",STR084,STR059)) + Chr(13) + Chr(10) + STR067 +;  //"esta sem modelo de nota fiscal cadastrado. Por favor, verifique!"###"Sera utilizado o modelo: "
						  _cModelNF)
						  aConfImp[1,3] := _cModelNF		//Solicitacao da BELCOLOR
			   Endif
			ElseIf _cMvNotaCli == "A" .AND. MV_PAR04 == 2
			   If _cModelNf == "MOD.CLIENTE"
			      DbSelectArea("SA1")
				  DbSetOrder(1)
				  DbSeek(xFilial("SA1") + SF2->F2_CLIENTE + SF2->F2_LOJA)
				  If !Empty(SA1->A1_MODENOT)
				     If ASCAN(_aModNFp,AllTrim(SA1->A1_MODENOT)) == 0
					    MsgInfo(STR055+" "+ AllTrim(SA1->A1_MODENOT) + STR063 + Chr(13) + ;  //"O modelo"###" cadastrado para o "	
								STR064 + SF2->F2_CLIENTE + "/" + SF2->F2_LOJA + STR065 + Chr(13) + Chr(13) + ;  //"cliente " ### " nao existe!" 
								STR066)  //"Por favor, escolha outro modelo."
								_cModNew := ConfModel(cTipo)
								aConfImp[1,3] := _cModNew
					 Else
						aConfImp[1,3] := Alltrim(SA1->A1_MODENOT)+".NFS"
			         Endif
			      Else
				     MsgInfo(STR068 + SF2->F2_CLIENTE + "/" + SF2->F2_LOJA + STR069 + Chr(13) + ;  //"O cliente "###" esta sem "
							 IIF(cPaisLoc=="SAL",STR085,STR070) + Chr(13) + Chr(13) + ;  //"modelo de nota fiscal cadastrado!" 
							 STR071)  //"Por favor, escolha um modelo."
							 _cModNew := ConfModel(cTipo)
							 aConfImp[1,3] := _cModNew
			      Endif
			   Else
			      aConfImp[1,3] := _cModelNF
			   Endif
			Else
			   aConfImp[1,3] := _cModelNF
			Endif
         EndIf
				
		 SetDefault(aReturn,cArquivo)
				
		 lRetRpt:=NFSaida(SF2->F2_DOC,aDadosCli,aConfImp[1,3],"TSF2","TSD2",.T.,lRemito)  // Numero da nota
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Dados do Cliente                                              ³
		//³Nome do Arquivo de Configuracao                               ³
		//³Alias do SF2 Temporario                                       ³
		//³Alias do SD2 Temporario                                       ³
		//³Indica se ira utilizar o SD2 padrao para posicionar           ³
		//³Comando para nao pular linhas apos impressao da ultima pagina ³
		//³	                                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	     SetPgEject(.F.)    
	
		Set Device to Screen
		Set Printer To
		MS_FLUSH()
				
		If !lRetRpt
		   Exit
		Endif
     Endif
			
	 DbSelectArea("SF2")
	 DbSkip()
	 IncRegua()
   End	
Else
	While !SF1->(Eof()) .AND. SF1->F1_DOC >= mv_par01 .AND. SF1->F1_DOC <= mv_par02
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica codigo e loja do fornecedor³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par08 <> NIL .AND. mv_par09 <> NIL .AND. !(FunName() $ "LOJA720") //RAFAEL "LOJA020!LOJA021"
			IF !(SF1->F1_FORNECE == mv_par08 .AND. SF1->F1_LOJA == mv_par09)
				DBSKIP()
				LOOP
			ENDIF
		ENDIF
		
        If cPaisLoc <> "BRA" .AND. !lLocxNF
           If IIf(lRemito,SF1->F1_TIPODOC <> "60",!SF1->F1_TIPODOC $ _cTipoDoc)
              DbSkip()
              Loop
           EndIf                      
        EndIf		
		
		If SF1->F1_SERIE == mv_par03
			
			If nLastKey == 27
				Return(.f.)
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Retirada chamada do SetDefault para corrigir mensagem que nao consegue comunicacao³
			//³com a porta LPT quando e impressao da nota fiscal de devolucao da troca           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !(AllTrim(FunName()) $ "LOJA720") //RAFAEL "LOJA020|LOJA021"
				SetDefault(aReturn,cArquivo)
			EndIf
			
			lRetRpt:=NFEntrada(SF1->F1_DOC,aDadosCli,aConfImp[1,3],"TSF1","TSD1",.T.)  // Numero da nota
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Dados do Cliente                                             ³
			//³Nome do Arquivo de Configuracao                              ³
			//³Alias do SF1 Temporario                                      ³
			//³Alias do SD1 Temporario                                      ³
			//³Indica se ira utilizar o SD2 padrao para posicionar          ³
			//³Comando para nao pular linhas apos impressao da ultima pagina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    SetPgEject(.F.)    
			
			Set Device to Screen
			Set Printer To
			MS_FLUSH()
			
			If !lRetRpt
				Exit
			Endif
		Endif
		
		DbSelectArea("SF1")
		DbSkip()
		IncRegua()
	End
Endif

Return(lRetRpt)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o    ³ NFSaida    ³ Autor ³ Almeida               ³ Data ³ 15/03/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Impressao de Nota Fiscal de Saida                            ³ ±±
±±³          ³ Esta rotina de Impressao Funciona com base no Arquivo SF2    ³ ±±
±±³          ³ e o Arquivo configurador de Nota Fiscal.                     ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso      ³ Kodak                                                        ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Retorno   ³ Retorna .t. caso nao tenha ocorrido nenhuma falha            ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Fabio     ³ Criar as variaveis cAliasF2 e cAliasD2 para possibilitar     ³ ±±
±±³  18/05/01³ utilizar arquivos de trabalho no lugar do SF2 e SD2          ³ ±±
±±³          ³                                                              ³ ±±
±±³Hruschka  ³ Criado variaveis nVlrFrete e nVlrDespe, para impressao dos   ³ ±±
±±³  04/11/02³ valores para serem impressos, e o item da nota fiscal nao    ³ ±±
±±³          ³ sera impresso. Para isso os parametro MV_PRDFRET e MV_PRDDESP³ ±±
±±³          ³ deverao estar configurados.                                  ³ ±±
±±³          ³                                                              ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NFSaida(cNumNota,aDados,cArqEnt,cF2Alias,cD2Alias,lMd,lRemito)

Local  lMuda
Local  li          := 0
Local  lRet        := .T.
Local  nQtdPag     := 0
Local  nIndSL1     := 0
Local  nY					//Controle de For
Private cAliasF2
Private cAliasD2
Private ItensProd  := {}
Private ItensServ  := {}
Private xBuffer    := ""
Private nHdlBco    := 0
Private nLinha     := 0
Private nCol       := 0
Private nTam       := 0
Private nDec       := 0
Private cDesc      := ""
Private cConteudo  := ""
Private nLidos     := 0
Private nTamArq    := 0
Private xConteudo
Private cConteImp  := ""
Private aSinal     := {}
Private cCodSin    := GetMv("MV_SINAPRO")
Private cCFO       := ""
Private cNumNotaT
Private cSerieT
Private cCliNota
Private cLojNota
Private cPrefSE1
Private aMsgs		:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³variaveis private que podem ser utilizadas pelo configurador de Notas Fiscais  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aDUPLICATAS :={}
Private cNOTAFISCAL
Private nBruProd    := 0
Private nBruServ    := 0
Private nLiqProd    := 0
Private nLiqServ    := 0
Private nAliqISS
Private nSinalEnv   := 0
Private nTotIsento  := 0
Private nSinalIVA   := 0
Private nValBri     := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizadas pelos Paramentros                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aColProd    := {}       // Numero de Colunas Impressao do Produto
Private aColServ    := {}       // Numero de Colunas Impressao do Servico
Private aColInsc    := {}       // Inscricao Estadual
Private aColVIss    := {}       // Valor de Iss
Private aColTServ   := {}       // Total de Servicos.
Private aTamNF      := {}		// Tamanho da Nota Fiscal em Linhas
Private aNumServ    := 0		// Numero de Servicos
Private aNumProd    := 0		 // Numero de Produtos

Private lColInsc    :=.T.
Private lColVIss    :=.T.
Private lColTServ   :=.T.
Private lTamNF      :=.T.

Private nContaServ  := 0        //Indica total de Servicos criada numeracao sequencia para imprimier na nota fiscal.
Private nContaProd  := 0        //Indica total de Produtos
Private lFim        := .F.		//Indica que e o fim de impressao
Private lUltPag		:= .F.		// Indica que esta posicionado na ultima folha, nao necessariamente no ultimo item.
Private lMontou     := .F.		//Indica se ja montou o Temporario
Private lRodape     := .F.		//Indica que o rodape foi impresso
Private cArqSD2 				//Nome do Arquivo Temporario do SD2
Private cIndexSD2				//Indice do Arquivo Temporario do SD2
Private cArqSF2 				//Nome do Arquivo Temporario do SF2
Private cIndexSF2				//Indice do Arquivo Temporario do SF2
Private nNumServ    := 0		// Numero de Servicos
Private nNumProd    := 0		// Numero de Produtos
Private lInicoPag   :=.t.
Private nPag        := 0
If Upper(FunName()) <> "KEXR600"
	Private cTipoNota := 1
EndIf
Private nVlrFrete  := 0      	// Tera o valor total do item c/ conteudo de D2_COD = MV_PRDFRET
Private nVlrDespe  := 0      	// Tera o valor total do item c/ conteudo de D2_COD = MV_PRDDESP
Private dDataDig   := CTOD("")
Private nCountSrv  := 0          //Contador de servicos
Private nCountPrd  := 0          //Contador de Produtos
Private _nRecUltSD2 := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declarar as variaveis referentes ao arq. SLU qdo venda para cliente padrao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cPaisLoc == "SAL") .AND. Type("cRegFisc")=="U"
   Private cRegFisc  := Space(TamSX3("LU_REGFISC")[1])
   Private cNomeRF   := Space(TamSX3("LU_NOME")[1])    
   Private cEnderRF  := Space(TamSX3("LU_END")[1])    
   Private cTelefRF  := Space(TamSX3("LU_TEL")[1])
   Private cAtivRF   := Space(TamSX3("LU_ATIVIDA")[1])	
EndIf   
lRemito  := IIf(ValType(lRemito)#"U",lRemito,.F.)

If cPaisLoc == "BRA"
	dDataDig := MV_PAR07
Endif

cF2Alias    := IIF( cF2Alias == NIL , "SF2" , cF2Alias )
cD2Alias    := IIF( cD2Alias == NIL , "SD2" , cD2Alias )
lMd         := IIF( lMd      == NIL,   .F.  , lMd     )

lMuda       := lMd		//variavel que informa se ira mudar o Alias do SD2 para posicionar na primeira nota

cAliasF2    := IIF(lMuda,"SF2",cF2Alias)
cAliasD2    := IIF(lMuda,"SD2",cD2Alias)

cNumNotaT  := (cAliasF2)->F2_DOC
cSerieT    := (cAliasF2)->F2_SERIE
cCliNota   := (cAliasF2)->F2_CLIENTE
cLojNota   := (cAliasF2)->F2_LOJA
cPrefSE1   := &(ChrTran(GetMV("MV_1DUPREF"),"SF2",cAliasF2))
If Empty(cPrefSE1)
   cPrefSE1 := cSerieT
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³variaveis private que podem ser utilizadas pelo configurador de Notas Fiscais  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNOTAFISCAL :=cNumNota

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Soma os produtos e servicos para guardar nas variaveis : nBruProd, nLiqProd, nBruServ, nLiqServ,nAliqISS ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SF2ProSer(lRemito)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona os Arquivos                                                    ³
//³e Interessante posiconar o maximo possivel de arquivos.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cadastro de CLientes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SA1")
dbSetOrder(1)
dbSeek(xFilial("SA1") + cCliNota+cLojNota)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cabecalho da venda balcao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nIndSL1 := SL1->(IndexOrd())   // guarda indice corrente do SL1
SL1->(DbSetOrder(2))
SL1->(dbSeek( xFilial("SL1") + (cAliasF2)->F2_SERIE + (cAliasF2)->F2_DOC))
SL1->(DbSetOrder(nIndSL1)) // volta o indice mas mantem posicionado no reg. do SEEK

If cTipoNota < 3  // Fatura/Aglutinada
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cadastro de Itens da Nota Fiscal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(cAliasD2)
	dbSetOrder(12)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³No xFilial() e necessario utilizar o arquivo "SD2" pois com o temporario nao funciona³
	//³dbSeek(xFilial("SD2") + cNumNotaT+cSerieT) // +cCliNota+cLojNota)                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSeek(xFilial("SD2")+cSerieT+cNumNota)    // Alterado para tem a ordem como D2_SERIE+D2_DOC+D2_ITEM
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posicionar no PA1 para cabecalho da NF de associados da RETES³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("PA1")
	DbSetOrder(1)
	DbSeek(xFilial("PA1")+(cAliasD2)->D2_ENVELO+(cAliasD2)->D2_CLIENV+(cAliasD2)->D2_LOJENV)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cadastro de Tes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SF4")
	dbSetOrder(1)
	dbSeek(xFilial("SF4") + (cAliasD2)->D2_TES )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Condicoes de Pagamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE4")
	dbSetOrder(1)
	dbSeek( xFilial("SE4") + (cAliasF2)->F2_COND )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cadastro de Transportadora³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA4")
	dbSetOrder(1)
	dbSeek( xFilial("SA4") + (cAliasF2)->F2_TRANSP)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cadastro de Vendedores³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA3")
	dbSetOrder(1)
	dbSeek( xFilial("SA3") + (cAliasF2)->F2_VEND1 )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cadastro de Duplicatas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE1")
	dbSetOrder(1)
	DbSeek(xFilial("SE1")+cPrefSE1+cNumNotaT)
	While !SE1->(Eof()) .AND. SE1->E1_FILIAL == xFilial("SE1")  .AND. SE1->E1_PREFIXO == cPrefSE1 .AND. SE1->E1_NUM == cNumNotaT

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Valida se e' o mesmo cliente, pois pode existir um cheque c/ mesmo numero/prefixo de um titulo,³
		//³ mas com cliente diferentes                                                                     ³
		//³		                                                                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SE1->E1_CLIENTE+SE1->E1_LOJA == cCliNota+cLojNota .OR. SE1->E1_TIPO # "CH"
			AADD(aDUPLICATAS,{E1_NUM,E1_PARCELA,E1_TIPO,DTOC(E1_VENCREA),E1_VALOR,DTOC(E1_VENCTO),E1_MOEDA,E1_VLRREAL})
		Endif
		SE1->(DBSKIP())
	Enddo
	For nY := 1 to 20
		AADD(aDUPLICATAS,{SPACE(6),SPACE(1),SPACE(2),SPACE(10),0,SPACE(10),1,0})
	Next nY
	dbSelectArea("SE1")
	dbSetOrder(1)
	DbSeek(xFilial("SE1")+cPrefSE1+cNumNotaT)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ativa rotina de Impressao                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³SetPrint(Alias(),"","","",,,,.F.,,,,,,,cDriver,.T.,,cImpressora)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLastKey == 27
	Return(.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime Cabecalho                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( cAliasF2 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorno o Alias³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAliasD2   := IIF(lMuda,cD2Alias,"SD2")
cAliasF2	  := IIF(lMuda,cF2Alias,"SF2")

If len(aDados) > 0 .AND. (cPaisLoc == "SAL")
   cRegFisc  := StrTran(aDados[2][1],"'")
   cNomeRF   := StrTran(aDados[1][1],"'")
   cEnderRF  := StrTran(aDados[3][1],"'")
   cTelefRF  := StrTran(aDados[7][1],"'")
   cAtivRF   := StrTran(aDados[11][1],"'")
EndIf
Do While !lFim
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Abre arquivo com as configuracoes da Nota Fiscal                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nHdlBco:=FOPEN(cArqEnt,0+64)
	
	nQtdPag++
	
	SetPrc(0,0)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se for <> da Venezuela nao executa o CHR()³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc <> "VEN" .AND. GetNewPar("MV_NTCOMP",.T.)
		@ 00,00 pSay chr(15)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Le Arquivo de Parametrizacao                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³O arquivo esta gravado na seguinte ordem      ³
	//³Define CHR[5] Paramtetros                     ³
	//³       CHR[1] Cabecalhoos                     ³
	//³       CHR[2] Produtos                        ³
	//³       CHR[4] Servicos                        ³
	//³       CHR[3] Rodape                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLidos:=0
	FSEEK(nHdlBco,0,0)
	nTamArq:=FSEEK(nHdlBco,0,2)
	FSEEK(nHdlBco,0,0)
	
	While nLidos <= nTamArq
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o tipo qual registro foi lido                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		xBuffer:=Space(117)
		FREAD(nHdlBco,@xBuffer,117)
		
		cDesc     := SubStr(xBuffer,02,25)
		nLinha    := Val(SubStr(xBuffer,27,3))
		nCol      := Val(SubStr(xBuffer,30,3))
		nTam      := Val(SubStr(xBuffer,33,3))
		cConteudo := SubStr(xBuffer,36,80)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Executa Validados                                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SubStr(xBuffer,1,1) # CHR(5)
			
			If len(aDados)#0                       // Verifica se houve sustituicao
				For  NY:= 1 TO len(Adados)
					// Kexr600 e Kexr620 e Kexr670
					lRet:=.t. // E para subistituir sempre.
					If "INSCR" $ aDados[NY][2] .AND. "INSCR" $ cConteudo
						// Testo a Ocorrencia de Inscrm
						If ("INSCRM" $ aDados[NY][2] .AND. "INSCRM" $ cConteudo)
							lRet:=.t.
							// Neste if ja sei que inscrm nao pode ocorrer pois somente
							// resta a opcao de inscr
						ElseIF  ("INSCRM" $ aDados[NY][2] .OR. "INSCRM"  $ cConteudo)
							lRet:=.f.
						Endif
					Endif
					
					cConteudo:= IIf(lRET,StrTran(cConteudo,aDados[NY][2],aDados[NY][1]),cConteudo)
				Next NY
			Endif
			
			If !fa150Orig( cConteudo )           // Verifica se conteudo esta correto
				nLidos+=117
				Loop
			Endif
			
			cConteImp := &cConteudo                // Se Caracter ajusta o Tamanho
			If  ValType(xConteudo)="C"
				cConteImp:=Substr(cConteImp,1,nTam)
			Endif
			
			If nLinha == 0 .AND. nCol == 0 .AND. nTam == 0
				nLidos+=117
				Loop
			Endif
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inicia Processo de Impressao                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Do Case
			Case SubStr(xBuffer,1,1) == CHR(5)  // Parametros
				
				If lInicoPag            // Primeira entrada no Sistema
					nPag:=nPag+1
					lInicoPag := .f.
				Endif
				
				Do case
					Case nTam  = 1
						aColServ := RetAsCol(cConteudo)      // Numero de Colunas Impressao do Servico
					Case  nTam  = 2
						aColProd := RetAsCol(cConteudo)      // Numero de Colunas Impressao do Produto
					Case nTam  = 3
						aColInsc := RetAsCol(cConteudo)      // Inscricao Estadual
					Case nTam  = 4
						aColVIss := RetAsCol(cConteudo)      // Valor de Iss
					Case nTam  = 5
						aColTServ:= RetAsCol(cConteudo)      // Total de Servicos.
					Case nTam =  6
						aTamNF   := RetAsCol(cConteudo)		  // Tamanho da Nota Fiscal em Linhas
					Case nTam =  7
						aNumServ := RetAsCol(cConteudo)
						If Len(aNumServ)#0
							nNumServ := Val(aNumServ[1])			     // Numero de Servicos
						Else
							nNumServ := GetMv("MV_SER"+cSerieT,.F.,GetMV("MV_NUMITEN"))
						EndIf
					Case nTam =  8
						aNumProd := RetAsCol(cConteudo)
						If Len(aNumProd)#0
							nNumProd := Val(aNumProd[1])					// Numero de Produtos
						Else
							nNumProd := GetMv("MV_SER"+cSerieT,.F.,GetMV("MV_NUMITEN"))
						EndIf
						If !lMontou		//Se nao montou o arquivo temporario
							//Monta o Arquivo Temporario
							TempSD2(lRemito)
							lMontou := .T.
						EndIf
						
						If 	nQtdPag == _nRecUltSD2
							lUltPag := .T.
						Endif
											
				Endcase
				
			Case SubStr(xBuffer,1,1) == CHR(1)  // Imprime o Cabecalho
				
				@ nLinha,nCol pSay cConteImp
				
			Case SubStr(xBuffer,1,1) == CHR(2)  // Produtos
				
				aadd(ItensProd,{nLinha,nCol,nTam,cConteudo})
				
			Case SubStr(xBuffer,1,1) == CHR(4)  // Servicos
				
				aadd(ItensServ,{nLinha,nCol,nTam,cConteudo})
				
			Case SubStr(xBuffer,1,1) == CHR(3)
				
				lInicoPag := .T.
				
				If !lRodape	//Se nao imprimiu o rodape imprime os produtos
					lRetorno:=Saida(ItensProd,ItensServ,lRemito)
					If !lRetorno
						FCLOSE(nHdlBco)
						// Apaga Arquivos Temporarios do SD2 e SF2
						TSD2->(DbCloseArea())
						Ferase(cIndexSD2+OrdBagExt()) // Deleta Indices
						Ferase(cArqSD2)                  // Deleta Arquivo
						
						TSF2->(DbCloseArea())
						Ferase(cIndexSF2+OrdBagExt()) // Deleta Indices
						Ferase(cArqSF2)                  // Deleta Arquivo
						Return(.f.)
					Endif
					lRodape := .T.
					//Zera a matriz de servicos e a de produtos para nao duplicar os itens
					ItensProd:={}
					ItensServ:={}
				Endif
				
				If len(ItensProd) == 0 .AND. len(ItensServ) == 0
					// Avalia a linha para Impressao dos parametros
					ImprParam(nLinha,.F.,.f.)
				EndIf
				
				@ nLinha,nCol pSay cConteImp         //Imprime o Rodape da Nota
				
		EndCase
		
		If SubStr(xBuffer,1,1) # CHR(5) .AND. Len(ItensServ) == 0 .AND. Len(Itensprod) == 0
			// Avalia a linha para Impressao dos parametros
			ImprParam(nLinha,.F.,.f.)
		EndIf
		
		nLidos+=117
		Loop
		
	Enddo
	
	//Marca a ultima linha do Formulario
	ImprParam(nLinha,.T.,.f.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha os Arquivos ASC II                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FCLOSE(nHdlBco)
	
	//Retorna .T. para as variaves de parametro
	lColInsc  := .T.
	lColVIss  := .T.
	lColTServ := .T.
	lTamNF    := .T.
	lRodape   := .F.
	
End

SetPrc(0,0)
//Se for <> da Venezuela nao executa o CHR()
If cPaisLoc <> "VEN" .AND. GetNewPar("MV_NTCOMP",.T.)
	@ 00,00 pSay chr(18)
EndIf

// Apaga Arquivos Temporarios do SD2 e SF2
TSD2->(DbCloseArea())
Ferase(cIndexSD2+OrdBagExt()) 	// Deleta Indices
Ferase(cArqSD2)               	// Deleta Arquivo

TSF2->(DbCloseArea())
Ferase(cIndexSF2+OrdBagExt()) 	// Deleta Indices
Ferase(cArqSF2)                	// Deleta Arquivo

Return (.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ TempSD2    ³ Autor ³ Almeida               ³ Data ³ 30/05/01 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Monta o Arquivo Temporario.									³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	              									³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TempSD2(lRemito)

Local Cnt
Local nUsado     := 0
Local aStruSD2   := {}
Local aStruSF2   := {}
Local aHeader    := {}, aHeader1  := {}
Local cCond, cCond1
Local nFormServ  := 1, nFormProd  := 1
Local nContServ  := 0, nContProd  := 0
Local nIndSF2                                 //Indice do SF2 antes de realizar o posicionamento no arquivo SF2
Local nX									  //Controle de For
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pego a Estrutura do Arquivo SD2                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nUsado   :=0
aStruSF2 :={}
dbSelectArea("Sx3")
dbSeek( "SF2" )
While !Eof() .AND. (x3_arquivo == "SF2")
	If !X3_CONTEXT $ ("V|v")
		
		nUsado++
		Aadd(aHeader,{ TRIM(x3titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal, x3_valid,;
		x3_usado, x3_tipo, x3_arquivo } )
		
		AADD(aStruSF2,{ X3_CAMPO,X3_TIPO,X3_TAMANHO, X3_DECIMAL})
		
	EndIf
	
	SX3->(dbSkip())
EndDo

nUsado   :=0
aStruSD2 :={}
DbSelectArea("SX3")
Dbseek("SD2")
Do While !EOF() .AND. X3_ARQUIVO == "SD2"
	If !X3_CONTEXT $ ("V|v")
		nUsado++
		
		Aadd(aHeader1,{ TRIM(x3titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal, x3_valid,;
		x3_usado, x3_tipo, x3_arquivo } )
		
		AADD(aStruSD2,{ X3_CAMPO,X3_TIPO,X3_TAMANHO, X3_DECIMAL})
		
	Endif
	
	SX3->(DBSkip())
EndDo

AADD(aStruSD2,{ "D2_600TIP"  , "C" , 1 , 0})
AADD(aStruSD2,{ "D2_600FORM" , "C" , 6 , 0})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Crio arquivo temporario com base na Estr. do SD2 e SF2 		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqSD2 := CriaTrab(aStruSD2,.T.)
dbUseArea(.T.,,cArqSD2,"TSD2",.T.,.F.)

cArqSF2 := CriaTrab(aStruSF2,.T.)
dbUseArea(.T.,,cArqSF2,"TSF2",.T.,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indexa todos arquivos temporarios TSD2 e TSF2     			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndexSF2  := CriaTrab(NIL,.F.)
cCond      := "F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA"
IndRegua("TSF2",cIndexSF2,cCond,,,STR044)	////"Aguarde... Gerando Arquivo..."
dbSetIndex(cIndexSF2+OrdBagExt())
dbSetOrder(1)
dbGoTop()

cIndexSD2  := CriaTrab(NIL,.F.)
cCond      := "D2_600FORM+D2_600TIP+D2_ENVELO+D2_CLIENV+D2_LOJENV+D2_ITEM"
IndRegua("TSD2",cIndexSD2,cCond,,,STR044)		//"Aguarde... Gerando Arquivo..."
DbClearIndex()

dbSetIndex(cIndexSD2+OrdBagExt())
dbSetOrder(1)
dbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montar o Arquivo Temporario separando os produtos dos servicos. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SD2")
DbSetOrder(12)
_cItem := "01"   // Tem que se controlado via _cItem, pois pode ter item frete, que nao devera ser considerado
If DbSeek(xFilial("SD2")+cSerieT+cNumNotaT)
	Do While !SD2->(Eof()) .AND. SD2->D2_FILIAL == xFilial("SD2")  .AND. ;
		(alltrim(SD2->D2_DOC) == alltrim(cNumNotaT) .AND. alltrim(SD2->D2_SERIE) == alltrim(cSerieT))

		// Verifica Frete e Despesas Acessarias
		_cCodFrete := AllTrim(GetNewPar("MV_PRDFRET",""))
		If !Empty(_cCodFrete) .AND. _cCodFrete $ SD2->D2_COD
			nVlrFrete += SD2->D2_TOTAL
			SD2->(DbSkip())
			Loop
		Endif
		_cCodDespe := AllTrim(GetNewPar("MV_PRDDESP",""))
		If !Empty(_cCodDespe) .AND. _cCodDespe $ SD2->D2_COD
			nVlrDespe += SD2->D2_TOTAL
			SD2->(DbSkip())
			Loop
		Endif
		
		// Cadastro de Tes
		dbSelectArea("SF4")
		dbSetOrder(1)
		dbSeek( xFilial("SF4") + SD2->D2_TES )
		
		// Cadastro de Formulas
		dbSelectArea("SM4")
		dbSetOrder(1)
		dbSeek( xFilial("SM4")+SF4->F4_FORMULA)
		If !Empty(SF4->F4_FORMULA)
			_nPos := ASCAN(aMsgs,{|x| x[1] = SF4->F4_FORMULA})
			If _nPos <= 0
				AADD(aMsgs,{SM4->M4_CODIGO,&(SM4->M4_FORMULA),_cItem})
			Else
				aMsgs[_nPos,3] += ", " + _cItem
			Endif
		Endif
		
		// Grava Campo a Campo
		DbSelectArea("SD2")
		Reclock("TSD2",.T.)
		For cnt:= 1 to len(aStruSD2)
			//Verifica se forem os campos D2_600FORM e D2_600TIP para nao serem
			//gravados pois nao existem no SD2
			If !aStruSD2[cnt][1] $ ("D2_600FORM|D2_600TIP")
				Field->&(aStruSD2[cnt][1]):= SD2->&(aStruSD2[cnt][1])
			EndIf
		Next cnt
		If SF4->F4_ISS="S"	//Servico
			nContServ ++
			_nRecUltSD2++
			If nContServ > nNumServ
				nFormServ ++
				nContServ := 1
			EndIf
			TSD2->D2_600FORM := Str(nFormServ,6)
			TSD2->D2_600TIP  := "S"
		Else        			//Produto
			nContProd ++
			If nContProd > nNumProd
				nFormProd ++
				nContProd := 1
			EndIf
			TSD2->D2_600FORM := Str(nFormProd,6)
			TSD2->D2_600TIP  := "P"
		EndIf
		Msunlock()
		dbcommit()
		
		DbSelectArea("SD2")
		DbSkip()
		_cItem := Soma1(_cItem)
		
	EndDo
	
	If Len(aNumServ) > 0
		_nRecUltSD2 := Int(_nRecUltSD2/VAL(aNumServ[1]))+Iif(_nRecUltSD2%VAL(aNumServ[1])>0,1,0)
	EndIf	
	
Endif

// Acerta o array aMsgs (coluna 3)
For nX := 1 To Len(aMsgs)
	aMsgs[nX,3] := Iif(Len(aMsgs[nX,3])>2,"Itens","Item") + " " + aMsgs[nX,3]
Next nX

// Testo se o SF2 continua posicionado 
If SF2->(Eof()) .OR. Empty(SF2->F2_DOC) .OR. Empty(SF2->F2_EMISSAO)
	nIndSF2 := SF2->(IndexOrd())   // guarda indice corrente 
	SF2->(DbSetOrder(1))
	SF2->(dbSeek(xFilial("SF2") + cNumNotaT + cSerieT))
	SF2->(DbSetOrder(nIndSF2)) // volta o indice mas mantem posicionado no reg. do SEEK
Endif

// Neste Momento Esta posicionado no SF2 que ira gerar
// Copia na Base Temporario e da Temporaria passar para a oficial
DbSelectArea("TSF2")
// Grava Campo a Campo
Reclock("TSF2",.T.)
For cnt:= 1 to len(aStruSF2)
	Field->&(aStruSF2[cnt][1]):= SF2->&(aStruSF2[cnt][1])
Next cnt

DbSelectArea("TSF2")
DbSetOrder(1)
DbGoTop()

DbSelectArea("TSD2")
DbSetOrder(1)
DbGoTop()

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ Saida      ³ Autor ³ Almeida               ³ Data ³ 15/03/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Imprime os itens da nota fiscal de Saida                     ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Retorno   ³ Retorna .t. caso nao tenha ocorrido nenhuma falha            ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	    											³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function Saida(aMtzProd,aMtzServ,lRemito)

Local aMatriz						//Matriz que sera utilizada na nota aglutinada que tera as posicoes dos produtos/servicos
Local aColGrupo						//Matriz que tera as colunas de produtos/servicos
Local lPriServ	:= .T.				//Define que decvera ser utilizada a 1a. linha para inicio da impressao dos servicos
Local lPriProd  := .T.				//Define que decvera ser utilizada a 1a. linha para inicio da impressao dos produtos
Local nOldLin
Local nLinha
Local ny     	:=0
Local nz     	:=0
Local nX     	:= 0
Local lVoltaFor := .F.
Local cIniForm  := TSD2->D2_600FORM
Private CtImp						//Esta variavel deve ser private para utilizar a funcao fa150Orig()

// Pega a menor posicao do formulario para a 1 a. linha
If Len(aMtzProd)#0 .AND. Len(aMtzServ)#0
	nLinha := IIF(aMtzProd[1,1] >= aMtzServ[1,1],aMtzServ[1,1],aMtzProd[1,1])
ElseIf Len(aMtzProd)#0
	nLinha := aMtzProd[1,1]
Else
	nLinha := aMtzServ[1,1]
Endif

If Len(aColProd) = 0	//se a coluna de produtos estiver vazia adiciona um elemento
	aadd(aColProd,1)
Endif

If Len(aColServ) = 0	//se a coluna de produtos estiver vazia adiciona um elemento
	aadd(aColServ,1)
Endif

//Imprime a Nota Fiscal do Brasil, e o tipo Fatura do Chile e Mexico
If cPaisLoc == "BRA" .OR. cTipoNota <> 2  // Fatura
	
	DbSelectArea(cAliasD2)
	
	Do While !(cAliasD2)->(Eof())
		
		//Se Mudar o formulario sai do LOOP
		If cIniForm <> TSD2->D2_600FORM
			Exit
		EndIf
		
		If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se o produto e referente a sinal abatido na venda   ³
			//³ e nao emite na Nota Fiscal.                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Alltrim((cAliasD2)->D2_COD) == Alltrim(cCodSin) .AND. (cAliasD2)->D2_TOTAL < 0
				DbSelectArea(cAliasD2)
				DbSkip()
				If  (cAliasD2)->(Eof())
					lFim := .T.
				Endif
				Loop
			Endif
		EndIf
		
		//Imprime Produtos
		If TSD2->D2_600TIP == "P"
			
			if Len(aMtzProd) = 0
				Set Printer To
				// #DEFINE STR050 "Modelo utilizado na Impressao desta Nota Fiscal  esta  Incorreto."
				// #DEFINE STR051 "Esta tentando Imprimir um Produto enquanto na Nota Fiscal nao tem"
				// #DEFINE STR052 "configuracao para produto. "
				// #DEFINE STR053 "Solucao: Trocar de Modelo ou alterar   este  modelo   colocando  "
				// #DEFINE STR054 "    configuracao para Produto."
				MsgInfo(IIF(cPaisLoc=="SAL",STR082,STR050)+chr(13)+;
				IIF(cPaisLoc=="SAL",STR083,STR051)+chr(13)+;
				STR052+chr(13)+;
				STR053+chr(13)+;
				STR054+chr(13)+;
				chr(13)+;
				aConfImp[1,3])
				Return(.f.)
			Endif
			
			If lPriProd
				nLinha   := aMtzProd[1,1]
				lPriProd := .F.
			EndIf
			
			For nz:= 1 to len(aColProd)
				
				nContaProd:=nContaProd + 1
				
				If lVoltaFor
					If nZ # 1
						nZ := nZ - 1
					Endif
					lVoltaFor := .F.
				EndIf
				
				// Cadastro de Produtos
				dbSelectArea("SB1")
				dbSetOrder(1)
				dbSeek(xFilial("SB1") + (cAliasD2)->D2_COD)
				
				// Cadastro de Precos de Produtos
				dbSelectArea("SB0")
				dbSetOrder(1)
				dbSeek(xFilial("SB0") + (cAliasD2)->D2_COD)
				
				// Cadastro de Tes
				dbSelectArea("SF4")
				dbSetOrder(1)
				dbSeek( xFilial("SF4") + (cAliasD2)->D2_TES )
				
				// Cadastro de Pedido de Venda
				dbSelectArea("SC5")
				dbSetOrder(1)
				dbSeek(xFilial("SC5") + (cAliasD2)->D2_PEDIDO)
				
				// Cadastro de Itens do Pedido de Venda
				dbSelectArea("SC6")
				dbSetOrder(1)
				dbSeek(xFilial("SC6") + (cAliasD2)->D2_PEDIDO + (cAliasD2)->D2_ITEMPV)
				
                If SB1->B1_PROD $ "P|I"
			          nCountPrd++         
                ElseIf SB1->B1_PROD $ "S|C|R"
			          nCountSrv++                     
                EndIf
				
				If  !Empty((cAliasD2)->D2_ENVELO)
					
					// Cadastro do Cabecalho do Envelope
					dbSelectArea("PA1")
					dbSetOrder(1)
					dbSeek(xFilial("PA1")+(cAliasD2)->D2_ENVELO+(cAliasD2)->D2_CLIENV+(cAliasD2)->D2_LOJENV)
					
				Endif
				
				if ((cAliasD2)->D2_600TIP = "P" .AND. SF4->F4_ISS#"S") .OR.;
					((cAliasD2)->D2_600TIP = "S" .AND. SF4->F4_ISS="S")
					
					// Avalia a Linha para Impressao
					ImprParam(nLinha,.F.,.t.)
					
					//Incluido para emissao do Cupom em 2 vias na Venezuela
					If cPaisLoc == "VEN" .AND. GetNewPar("MV_TIPFORM","C") == "F"
						nOldLin := aMtzProd[1,1]
					EndIf
					
					For nY := 1 to Len(aMtzProd)
						
						If fa150Orig(aMtzProd[nY,4] )             // Verifica se conteudo esta correto
							cCtImp := &(aMtzProd[nY,4])        // Se Caracter ajusta o Tamanho
							If  ValType(xConteudo)="C"
								cCtImp:=Substr(cCtImp,1,aMtzProd[nY,3])
							Endif
						EndIf
						
						//Se desejar imprimir o numero do Envelope na descricao
						If mv_par06 == 2 .AND. (cAliasD2)->D2_600TIP  = "S"
							If Alltrim(aMtzProd[nY,4]) == "SB1->B1_DESC"
								cCtImp := (cAliasD2)->D2_ENVELO
								cCtImp := Substr(cCtImp,1,aMtzProd[nY,3])
							EndIf
						EndIf
						
						//Incluido para emissao do Cupom em 2 vias na Venezuela
						If cPaisLoc == "VEN" .AND. GetNewPar("MV_TIPFORM","C") == "F"
							If noldLin <> aMtzProd[nY,1]
								nLinha += aMtzProd[nY,1] - nOldLin
								nOldLin  := aMtzProd[nY,1]
							Endif
						EndIf
						
						If nY > 1
							If aMtzProd[nY,1] <> aMtzProd[nY-1,1] .AND. !Empty(cCtImp)
								nLinha += 1
							Endif     
						Endif	
				                             	
						If Len(aColProd) == 1 .AND. !Empty(cCtImp)
							@ nLinha,aMtzProd[nY,2] pSay cCtImp
						ElseIf !Empty(cCtImp)
							@ nLinha,aMtzProd[nY,2]+Val(aColProd[nz])-1 pSay cCtImp
						EndIf
						
					Next nY
					
					IF nz = len(aColProd)   //Verifica se imprimiu a ultima coluna
						ImprParam(nLinha,.F.,.f.)  						// Avalia a Linha para Impressao
						// Muda de linha
						nLinha:= nLinha + 1
					Endif
					
				else
					
					//Caso o produto nao esteja no If acima e necessario voltar o valor da
					//variavel nZ do 'for' para que o primeiro produto que atenda os parametros acima
					//seja impresso na coluna correta.
					lVoltaFor := .T.
					
				Endif
				
				DbSelectArea(cAliasD2)
				DbSkip()
				
				//Apenas para garantir a saida do 'for' quando algumas das condicoes abaixo nao for satisfeita
				If  (cAliasD2)->(Eof())
					lFim := .T.
					Exit
				EndIf
				
			Next nz
			
		Endif
		
		//Imprime Servicos
		If TSD2->D2_600TIP == "S"
			
			if Len(aMtzServ) = 0
				Set Printer To
				//#DEFINE STR045 "Modelo utilizado na Impressao desta Nota Fiscal  esta  Incorreto."
				//#DEFINE STR046 "Esta tentando Imprimir um Servico enquanto na Nota Fiscal nao tem"
				//#DEFINE STR047 "configuracao para Servico. "
				//#DEFINE STR048 "Solucao: Trocar de Modelo ou alterar   este  modelo   colocando  "
				//#DEFINE STR049 "         configuracao para Servico."
				MsgInfo(IIF(cPaisLoc=="SAL",STR080,STR045)+chr(13)+;
				IIF(cPaisLoc=="SAL",STR081,STR046)+chr(13)+;
				STR047+chr(13)+;
				STR048+chr(13)+;
				STR049+chr(13)+;
				chr(13)+;
				aConfImp[1,3])
				Return(.f.)
			Endif
			
			If lPriServ
				nLinha   := aMtzServ[1,1]
				lPriServ := .F.
			EndIf
			
			For nX:= 1 to len(aColServ)
				
				nContaServ := nContaServ + 1
				
				If lVoltaFor
					If nX # 1
						nX := nX - 1
					Endif
					lVoltaFor := .F.
				EndIf
				
				// Cadastro de Produtos
				dbSelectArea("SB1")
				dbSetOrder(1)
				dbSeek(xFilial("SB1") + (cAliasD2)->D2_COD)
				
				// Cadastro de Precos de Produtos
				dbSelectArea("SB0")
				dbSetOrder(1)
				dbSeek(xFilial("SB0") + (cAliasD2)->D2_COD)
				
				// Cadastro de Tes
				dbSelectArea("SF4")
				dbSetOrder(1)
				dbSeek( xFilial("SF4") + (cAliasD2)->D2_TES )
				
				// Cadastro de Pedido de Venda
				dbSelectArea("SC5")
				dbSetOrder(1)
				dbSeek(xFilial("SC5") + (cAliasD2)->D2_PEDIDO)
				
				// Cadastro de Itens do Pedido de Venda
				dbSelectArea("SC6")
				dbSetOrder(1)
				dbSeek(xFilial("SC6") + (cAliasD2)->D2_PEDIDO + (cAliasD2)->D2_ITEMPV)
			
                If SB1->B1_PROD $ "P|I"
			       nCountPrd++         
                ElseIf SB1->B1_PROD $ "S|C|R"
			       nCountSrv++                     
                EndIf
				
				If  !Empty((cAliasD2)->D2_ENVELO)
					
					// Cadastro do Cabecalho do Envelope
					dbSelectArea("PA1")
					dbSetOrder(1)
					dbSeek(xFilial("PA1")+(cAliasD2)->D2_ENVELO+(cAliasD2)->D2_CLIENV+(cAliasD2)->D2_LOJENV)
					
				Endif
				
				if ((cAliasD2)->D2_600TIP = "P" .AND. SF4->F4_ISS#"S") .OR.;
					((cAliasD2)->D2_600TIP = "S" .AND. SF4->F4_ISS="S")
					
					// Avalia a Linha para Impressao
					ImprParam(nLinha,.F.,.t.)
					
					//Incluido para emissao do Cupom em 2 vias na Venezuela
					If cPaisLoc == "VEN" .AND. GetNewPar("MV_TIPFORM","C") == "F"
						nOldLin := aMtzServ[1,1]
					EndIf
					
					For nY:= 1 to Len(aMtzServ)
						
						If fa150Orig(aMtzServ[ny,4] )             // Verifica se conteudo esta correto
							cCtImp := &(aMtzServ[ny,4])        // Se Caracter ajusta o Tamanho
							If  ValType(xConteudo)="C"
								cCtImp:=Substr(cCtImp,1,aMtzServ[ny,3])
							Endif
						EndIf
						
						//Se desejar imprimir o numero do Envelope na descricao
						If mv_par06 == 2 .AND. (cAliasD2)->D2_600TIP  = "S"
							If Alltrim(aMtzServ[ny,4]) == "SB1->B1_DESC"
								cCtImp := (cAliasD2)->D2_ENVELO
								cCtImp := Substr(cCtImp,1,aMtzServ[ny,3])
							EndIf
						EndIf
						
						//Incluido para emissao do Cupom em 2 vias na Venezuela
						If cPaisLoc == "VEN" .AND. GetNewPar("MV_TIPFORM","C") == "F"
							If noldLin <> aMtzProd[nY,1]
								nLinha += aMtzProd[nY,1] - nOldLin
								nOldLin := aMtzProd[nY,1]
							Endif
						EndIf

						If ny > 1
							If aMtzServ[ny,1] <> aMtzServ[ny-1,1] .AND. !Empty(cCtImp)
								nLinha += 1
							Endif     
						Endif	
						
						If Len(aColServ) == 1 .AND. !Empty(cCtImp)
							@ nLinha,aMtzServ[ny,2] pSay cCtImp
						ElseIf !Empty(cCtImp)
							@ nLinha,aMtzServ[ny,2]+Val(aColServ[nX])-1 pSay cCtImp
						EndIf
						
					Next nY
					
					IF nX = len(aColServ)   //Verifica se imprimiu a ultima coluna
						// Avalia a Linha para Impressao
						ImprParam(nLinha,.F.,.f.)
						// Muda de linha
						nLinha:= nLinha + 1
					EndIf
					
				Else
					
					//Caso o produto nao esteja no If acima e necessario voltar o valor da
					//variavel nX do 'for' para que o primeiro produto que atenda os parametros acima
					//seja impresso na coluna correta.
					lVoltaFor := .T.
					
				Endif
				
				DbSelectArea(cAliasD2)
				DbSkip()
				
				//Apenas para garantir a saida do 'for' quando algumas das condicoes abaixo nao for satisfeita
				If  (cAliasD2)->(Eof())
					lFim := .T.
					Exit
				EndIf
				
			Next nX
			
		Endif
		
	Enddo
	//	Endif
Endif

// A nota aglutinada imprime apenas um unico registro que ja esta posicionado no SF2, pois
//e impresso um texto padrao e o total da Nota Fiscal Aglutinada
If cPaisLoc <> "BRA" .AND.  cTipoNota = 2   // Nota Aglutinada - Chile - Mexico - Brasil
	
	If Len(aMtzProd) # 0
		aMatriz := aClone(aMtzProd)
	Else
		aMatriz := aClone(aMtzServ)
	EndIf
	
	// Avalia a Linha para Impressao
	ImprParam(nLinha,.F.,.t.)
	
	For ny:= 1 to Len(aMatriz)
		
		If fa150Orig(aMatriz[ny,4] )             // Verifica se conteudo esta correto
			cCtImp := &(aMatriz[ny,4])        // Se Caracter ajusta o Tamanho
			If  ValType(xConteudo)="C"
				cCtImp:=Substr(cCtImp,1,aMatriz[ny,3])
			Endif
		EndIf
		
		@ nLinha,aMatriz[ny,2] pSay cCtImp
		
	Next ny
	
	IF ny = len(aMatriz)   //Verifica se imprimiu a ultima coluna
		// Avalia a Linha para Impressao
		ImprParam(nLinha,.F.,.f.)
		// Muda de linha
		nLinha:= nLinha + 1
	Endif
	
	lFim := .T.
	
Endif

Return(.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SF2ProSer ºAutor  ³Ronaldo             º Data ³  21/03/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Soma o total de servicos e o total de produtos da nota      º±±
±±º          ³fiscal de Saida.                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SF2ProSer(lRemito)

Local aAlias := GetArea()
Local aTesImpInf  := {}
Local __n

dbSelectArea(cAliasD2)
dbSetOrder(12)
If dbSeek(xFilial("SD2")+cSerieT+cNumNotaT)
	While !(cAliasD2)->(Eof()) .AND. (cAliasD2)->D2_FILIAL == xFilial("SD2")  .AND. ;
		(alltrim((cAliasD2)->D2_DOC) == alltrim(cNumNotaT) .AND. alltrim((cAliasD2)->D2_SERIE) == alltrim(cSerieT))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se o campo D2_BRINDE existir e for igual a "S" soma  ³
		//³ na variavel nValBri  								 ³		
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FieldPos("D2_BRINDE") > 0 .AND. (cAliasD2)->D2_BRINDE == "S"
			nValBri := nValBri + (cAliasD2)->D2_TOTAL			
		EndIf
		
		dbSelectArea("SF4")
		dbSetOrder(1)
		dbSeek(xFilial("SF4") + (cAliasD2)->D2_TES )
		
		If IIf(cPaisLoc == "BRA",SF4->F4_ISS="S",.F.)
			nBruServ    := nBruServ + (cAliasD2)->D2_TOTAL + (cAliasD2)->D2_DESCON
			nLiqServ    := nLiqServ + (cAliasD2)->D2_TOTAL
			If Empty(nAliqISS)
				nAliqIss := (cAliasD2)->D2_PICM
			EndIf
		Else
			nBruProd    := nBruProd + (cAliasD2)->D2_TOTAL + (cAliasD2)->D2_DESCON
			nLiqProd    := nLiqProd + (cAliasD2)->D2_TOTAL			
			If cPaisLoc <> "BRA"
			   aTesImpInf  := TesImpInf(SF4->F4_CODIGO)
			   If Len(aTesImpInf) == 0
			      nTotIsento  := nTotIsento + (cAliasD2)->D2_TOTAL			      
			   EndIf   			      
			EndIf   
		Endif
		
		//	Verifica se o sinal ja foi incluido na variavel
		If ASCAN(aSinal,(cAliasD2)->D2_DOC+(cAliasD2)->D2_SERIE+(cAliasD2)->D2_ITEMPV+(cAliasD2)->D2_COD) == 0 .AND. ;
			Alltrim(cCodSin) == Alltrim((cAliasD2)->D2_COD)
			AADD(aSinal,(cAliasD2)->D2_DOC+(cAliasD2)->D2_SERIE+(cAliasD2)->D2_ITEMPV+(cAliasD2)->D2_COD)
			nSinalEnv := nSinalEnv - (cAliasD2)->D2_TOTAL - (cAliasD2)->D2_DESCON

			If cPaisLoc # "BRA"
				aTesImpInf := TesImpInf((cAliasD2)->D2_TES)
				For __n := 1 To Len(aTesImpInf)
					If AllTrim(aTesImpInf[__n][01]) == "IVA"
						nSinalIVA := nSinalIVA - (cAliasD2)->(FieldGet(FieldPos(aTesImpInf[__n][02])))
					EndIf
				Next __n
			EndIf
			
		EndIf
		DbSelectArea(cAliasD2)
		If !Empty((cAliasD2)->D2_CF)
			If !Alltrim((cAliasD2)->D2_CF) $ cCFO
				If !Empty((cAliasD2)->D2_CF)
					cCFO += IIF(!Empty(cCFO),"/","") + Alltrim((cAliasD2)->D2_CF)
				Endif
			EndIf
		EndIf
		DbSkip()
	End
EndIf

RestArea(aAlias)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o    ³ NFEntrada  ³ Autor ³ Almeida               ³ Data ³ 15/03/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Impressao de Nota Fiscal de Entrada                          ³ ±±
±±³          ³ Esta rotina de Impressao Funciona com base no Arquivo SF1    ³ ±±
±±³          ³ e o Arquivo configurador de Nota Fiscal.                     ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso      ³ Kodak                                                        ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Retorno   ³ Retorna .t. caso nao tenha ocorrido nenhuma falha            ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Observac ³ Criar as variaveis cAliasF1 e cAliasD1 para possibilitar     ³ ±±
±±³          ³ utilizar arquivos de trabalho no lugar do SF1 e SD1          ³ ±±
±±³          ³ Fabio - 18/05/2001                                           ³ ±±
±±³          ³                                                              ³ ±±
±±³          ³                                                              ³ ±±
±±³          ³                                                              ³ ±±
±±³          ³                                                              ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NFEntrada(cNumNota,aDados,cArqEnt,cF1Alias,cD1Alias,lMd)

Local  lMuda
Local  li          := 0
Local  lRet        := .t.
Local  nY					//Controle de For
Private cAliasF1
Private cAliasD1
Private ItensProd  := {}
Private ItensServ  := {}
Private xBuffer    := ""
Private nHdlBco    := 0
Private nLinha     := 0
Private nCol       := 0
Private nTam       := 0
Private nDec       := 0
Private cDesc      := ""
Private cConteudo  := ""
Private nLidos     := 0
Private nTamArq    := 0
Private xConteudo
Private cConteImp  := ""
Private aSinal     := {}
Private cCodSin    := GetMv("MV_SINAPRO")
Private cCFO       := ""
Private cNumNotaT
Private cSerieT
Private cCliNota
Private cLojNota
Private aMsgs		 := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³variaveis private que podem ser utilizadas pelo configurador de Notas Fiscais  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aDUPLICATAS :={}
Private cNOTAFISCAL
Private nBruProd    := 0
Private nBruServ    := 0
Private nLiqProd    := 0
Private nLiqServ    := 0
Private nAliqISS
Private nSinalEnv   := 0
Private nTotIsento  := 0
Private nSinalIVA   := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizadas pelos Paramentros                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aColProd    := {}                      	//Numero de Colunas Impressao do Produto
Private aColServ    := {}                      	//Numero de Colunas Impressao do Servico
Private aColInsc    := {}                      	//Inscricao Estadual
Private aColVIss    := {}                      	//Valor de Iss
Private aColTServ   := {}                      	//Total de Servicos.
Private aTamNF      := {}						//Tamanho da Nota Fiscal em Linhas
Private aNumServ    := 0						//Numero de Servicos
Private aNumProd    := 0						//Numero de Produtos

Private lColInsc    :=.T.
Private lColVIss    :=.T.
Private lColTServ   :=.T.
Private lTamNF      :=.T.

Private lFim        := .F.						//Indica que e o fim de impressao
Private lMontou     := .F.						//Indica se ja montou o Temporario
Private lRodape     := .F.						//Indica que o rodape foi impresso
Private cArqSD1 								//Nome do Arquivo Temporario do SD1
Private cIndexSD1								//Indice do Arquivo Temporario do SD1
Private cArqSF1 								//Nome do Arquivo Temporario do SF1
Private cIndexSF1								//Indice do Arquivo Temporario do SF1
Private nNumServ    := 0						//Numero de Servicos
Private nNumProd    := 0						//Numero de Produtos
Private nVlrFrete  	:= 0      					//Tera o valor total do item c/ conteudo de D2_COD = MV_PRDFRET
Private nVlrDespe  	:= 0				      	//Tera o valor total do item c/ conteudo de D2_COD = MV_PRDDESP
Private dDataDig   	:= CTOD("")
If Upper(FunName()) <> "KEXR600"
	Private cTipoNota := 1
EndIf

If cPaisLoc == "BRA"
	dDataDig := MV_PAR07
Endif

cF1Alias    := IIF( cF1Alias == NIL , "SF1" , cF1Alias )
cD1Alias    := IIF( cD1Alias == NIL , "SD1" , cD1Alias )
lMd         := IIF( lMd      == NIL,   .F.  , lMd     )

lMuda       := lMd		//variavel que informa se ira mudar o Alias do SD1 para posicionar na primeira nota

cAliasF1	 := IIF(lMuda,"SF1",cF1Alias)
cAliasD1   := IIF(lMuda,"SD1",cD1Alias)


cNumNotaT  := (cAliasF1)->F1_DOC
cSerieT    := (cAliasF1)->F1_SERIE
cCliNota   := (cAliasF1)->F1_FORNECE
cLojNota   := (cAliasF1)->F1_LOJA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³variaveis private que podem ser utilizadas pelo configurador de Notas Fiscais  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNOTAFISCAL :=cNumNota

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Soma os produtos e servicos para guardar nas variaveis : nBruProd, nLiqProd, nBruServ, nLiqServ,nAliqISS ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SF1ProSer()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona os Arquivos                                                    ³
//³e Interessante posiconar o maximo possivel de arquivos.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Cadastro de Itens da Nota Fiscal
dbSelectArea(cAliasD1)
dbSetOrder(1)
dbSeek(xFilial("SD1") + cNumNotaT+cSerieT+cCliNota+cLojNota)

// Cadastro de Fornecedores
dbSelectArea("SA2")
dbSetOrder(1)
dbSeek(xFilial("SA2")+cCliNota+cLojNota)

// Cadastro de Cliente, caso for nota de devolucao
dbSelectArea("SA1")
dbSetOrder(1)
dbSeek(xFilial("SA1")+cCliNota+cLojNota)

// Cadastro de Tes
dbSelectArea("SF4")
dbSetOrder(1)
dbSeek(xFilial("SF4") + (cAliasD1)->D1_TES )

// Condicoes de Pagamento
dbSelectArea("SE4")
dbSetOrder(1)
dbSeek( xFilial("SE4") + (cAliasF1)->F1_COND )

// Cadastro de Duplicatas
dbSelectArea("SE2")
dbSetOrder(6)
DbSeek(xFilial("SE2")+(cAliasF1)->F1_FORNECE+(cAliasF1)->F1_LOJA+cSerieT+cNumNotaT)
While !SE2->(Eof()) .AND. xFilial("SE2") == SE2->E2_FILIAL .AND. SE2->E2_PREFIXO == cSerieT .AND. SE2->E2_NUM == cNumNotaT
	AADD(aDUPLICATAS,{E2_NUM,E2_PARCELA,E2_TIPO,DTOC(E2_VENCREA),E2_VALOR,DTOC(E2_VENCTO)})
	SE2->(DBSKIP())
Enddo
For nY := 1 to 20
	AADD(aDUPLICATAS,{SPACE(6),SPACE(1),SPACE(2),SPACE(10),0,SPACE(10)})
Next nY
dbSelectArea("SE2")
dbSetOrder(6)
DbSeek(xFilial("SE2")+(cAliasF1)->F1_FORNECE+(cAliasF1)->F1_LOJA+cSerieT+cNumNotaT)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ativa rotina de Impressao                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLastKey == 27
	Return(.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime Cabecalho                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( cAliasF1 )

//Retorno o Alias
cAliasD1   := IIF(lMuda,cD1Alias,"SD1")
cAliasF1	  := IIF(lMuda,cF1Alias,"SF1")

Do While !lFim
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Abre arquivo com as configuracoes da Nota Fiscal                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nHdlBco:=FOPEN(cArqEnt,0+64)
	
	SetPrc(0,0)
	@ 00,00 pSay chr(15)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Le Arquivo de Parametrizacao                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³O arquivo esta gravado na seguinte ordem      ³
	//³Define CHR[5] Paramtetros                     ³
	//³       CHR[1] Cabecalhoos                     ³
	//³       CHR[2] Produtos                        ³
	//³       CHR[4] Servicos                        ³
	//³       CHR[3] Rodape                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	nLidos:=0
	FSEEK(nHdlBco,0,0)
	nTamArq:=FSEEK(nHdlBco,0,2)
	FSEEK(nHdlBco,0,0)
	
	While nLidos <= nTamArq
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o tipo qual registro foi lido                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		xBuffer:=Space(117)
		FREAD(nHdlBco,@xBuffer,117)
		
		cDesc     := SubStr(xBuffer,02,25)
		nLinha    := Val(SubStr(xBuffer,27,3))
		nCol      := Val(SubStr(xBuffer,30,3))
		nTam      := Val(SubStr(xBuffer,33,3))
		cConteudo := SubStr(xBuffer,36,80)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Executa Validados                                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SubStr(xBuffer,1,1) # CHR(5)
			
			If len(aDados)#0                       // Verifica se houve sustituicao
				For  NY:= 1 TO len(Adados)
					lRet:=.t. // E para subistituir sempre.
					
					// Kexr600 e Kexr620 e Kexr670
					If "INSCR" $ aDados[NY][2] .AND. "INSCR" $ cConteudo
						// Testo a Ocorrencia de Inscrm
						If ("INSCRM" $ aDados[NY][2] .AND. "INSCRM" $ cConteudo)
							lRet:=.t.
							// Neste if ja sei que inscrm nao pode ocorrer pois somente
							// resta a opcao de inscr
						ElseIF  ("INSCRM" $ aDados[NY][2] .OR. "INSCRM"  $ cConteudo)
							lRet:=.f.
						Endif
					Endif
					
					cConteudo:= IIf(lRET,StrTran(cConteudo,aDados[NY][2],aDados[NY][1]),cConteudo)
				Next NY
			Endif
			
			If !fa150Orig( cConteudo )           // Verifica se conteudo esta correto
				nLidos+=117
				Loop
			Endif
			
			cConteImp := &cConteudo                // Se Caracter ajusta o Tamanho
			If  ValType(xConteudo)="C"
				cConteImp:=Substr(cConteImp,1,nTam)
			Endif
			
			If nLinha == 0 .AND. nCol == 0 .AND. nTam == 0
				nLidos+=117
				Loop
			Endif
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inicia Processo de Impressao                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Do Case
			Case SubStr(xBuffer,1,1) == CHR(5)  // Parametros
				
				Do case
					Case nTam  = 1
						aColServ := RetAsCol(cConteudo)    	// Numero de Colunas Impressao do Servico
					Case  nTam  = 2
						aColProd := RetAsCol(cConteudo)    	// Numero de Colunas Impressao do Produto
					Case nTam  = 3
						aColInsc := RetAsCol(cConteudo)    	// Inscricao Estadual
					Case nTam  = 4
						aColVIss := RetAsCol(cConteudo)    	// Valor de Iss
					Case nTam  = 5
						aColTServ:= RetAsCol(cConteudo)		// Total de Servicos.
					Case nTam =  6
						aTamNF   := RetAsCol(cConteudo)		// Tamanho da Nota Fiscal em Linhas
					Case nTam =  7
						aNumServ := RetAsCol(cConteudo)
						If Len(aNumServ)#0
							nNumServ := Val(aNumServ[1])	// Numero de Servicos
						Else
							nNumServ := GetMv("MV_SER"+cSerieT,.F.,GetMV("MV_NUMITEN"))
						EndIf
					Case nTam =  8
						aNumProd := RetAsCol(cConteudo)
						If Len(aNumProd)#0
							nNumProd := Val(aNumProd[1])	// Numero de Produtos
						Else
							nNumProd := GetMv("MV_SER"+cSerieT,.F.,GetMV("MV_NUMITEN"))
						EndIf
						If !lMontou		//Se nao montou o arquivo temporario
							//Monta o Arquivo Temporario
							TempSD1()
							lMontou := .T.
						EndIf
				Endcase
				
			Case SubStr(xBuffer,1,1) == CHR(1)  // Imprime o Cabecalho
				
				@ nLinha,nCol pSay cConteImp
				
			Case SubStr(xBuffer,1,1) == CHR(2)  // Produtos
				
				aadd(ItensProd,{nLinha,nCol,nTam,cConteudo})
				
			Case SubStr(xBuffer,1,1) == CHR(4)  // Servicos
				
				aadd(ItensServ,{nLinha,nCol,nTam,cConteudo})
				
			Case SubStr(xBuffer,1,1) == CHR(3)
				
				If !lRodape	//Se nao imprimiu o rodape imprime os produtos
					lRetorno:=Entrada(ItensProd,ItensServ)
					If !lRetorno
						FCLOSE(nHdlBco)
						// Apaga Arquivos Temporarios do SD1 e SF1
						TSD1->(DbCloseArea())
						Ferase(cIndexSD1+OrdBagExt()) // Deleta Indices
						Ferase(cArqSD1)                  // Deleta Arquivo
						
						TSF1->(DbCloseArea())
						Ferase(cIndexSF1+OrdBagExt()) // Deleta Indices
						Ferase(cArqSF1)                  // Deleta Arquivo
						Return(.f.)
					Endif
					lRodape := .T.
					//Zera a matriz de servicos e a de produtos para nao duplicar os itens
					ItensProd:={}
					ItensServ:={}
				Endif
				
				If len(ItensProd) == 0 .AND. len(ItensServ) == 0
					// Avalia a linha para Impressao dos parametros
					ImprParam(nLinha,.F.,.f.)
				EndIf
				
				@ nLinha,nCol pSay cConteImp         //Imprime o Rodape da Nota
				
		EndCase
		
		If SubStr(xBuffer,1,1) # CHR(5) .AND. Len(ItensServ) == 0 .AND. Len(Itensprod) == 0
			// Avalia a linha para Impressao dos parametros
			ImprParam(nLinha,.F.,.f.)
		EndIf
		
		nLidos+=117
		Loop
		
	Enddo
	
	//Marca a ultima linha do Formulario
	ImprParam(nLinha,.T.,.f.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha os Arquivos ASC II                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FCLOSE(nHdlBco)
	
	//Retorna .T. para as variaves de parametro
	lColInsc  := .T.
	lColVIss  := .T.
	lColTServ := .T.
	lTamNF    := .T.
	lRodape   := .F.
	
End

SetPrc(0,0)
//Se for <> da Venezuela nao executa o CHR()
If cPaisLoc <> "VEN" .AND. GetNewPar("MV_NTCOMP",.T.)
	@ 00,00 pSay chr(18)
Endif

// Apaga Arquivos Temporarios do SD1 e SF1
TSD1->(DbCloseArea())
Ferase(cIndexSD1+OrdBagExt()) // Deleta Indices
Ferase(cArqSD1)                  // Deleta Arquivo

TSF1->(DbCloseArea())
Ferase(cIndexSF1+OrdBagExt()) // Deleta Indices
Ferase(cArqSF1)                  // Deleta Arquivo

Return (.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ TempSD1    ³ Autor ³ Almeida               ³ Data ³ 30/05/01 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Monta o Arquivo Temporario.									³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	              									³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TempSD1()

Local Cnt
Local nUsado     := 0
Local aStruSD1   := {}
Local aStruSF1   := {}
Local aHeader    := {}, aHeader1  := {}
Local cCond, cCond1
Local nFormServ  := 1, nFormProd  := 1
Local nContServ  := 0, nContProd  := 0
Local nX									//Controle de For

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pego a Estrutura do Arquivo SD1                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nUsado   :=0
aStruSF1 :={}
dbSelectArea("Sx3")
dbSeek( "SF1" )
While !Eof() .AND. (x3_arquivo == "SF1")
	If !X3_CONTEXT $ ("V|v")
		
		nUsado++
		Aadd(aHeader,{ TRIM(x3titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal, x3_valid,;
		x3_usado, x3_tipo, x3_arquivo } )
		
		AADD(aStruSF1,{ X3_CAMPO,X3_TIPO,X3_TAMANHO, X3_DECIMAL})
		
	EndIf
	
	SX3->(dbSkip())
EndDo

nUsado   :=0
aStruSD1 :={}
DbSelectArea("SX3")
Dbseek("SD1")
Do While !EOF() .AND. X3_ARQUIVO == "SD1"
	If !X3_CONTEXT $ ("V|v")
		
		nUsado++
		Aadd(aHeader1,{ TRIM(x3titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal, x3_valid,;
		x3_usado, x3_tipo, x3_arquivo } )
		
		AADD(aStruSD1,{ X3_CAMPO,X3_TIPO,X3_TAMANHO, X3_DECIMAL})
		
	EndIf
	
	SX3->(DBSkip())
EndDo

AADD(aStruSD1,{ "D1_600TIP"  , "C" , 1 , 0})
AADD(aStruSD1,{ "D1_600FORM" , "C" , 6 , 0})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Crio arquivo temporario com base na Estr. do SD1 e SF1 		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqSD1 := CriaTrab(aStruSD1,.T.)
dbUseArea(.T.,,cArqSD1,"TSD1",.T.,.F.)

cArqSF1 := CriaTrab(aStruSF1,.T.)
dbUseArea(.T.,,cArqSF1,"TSF1",.T.,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indexa todos arquivos temporarios TSD1 e TSF1     			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndexSF1  := CriaTrab(NIL,.F.)
cCond      := "F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA"
IndRegua("TSF1",cIndexSF1,cCond,,,STR044)	////"Aguarde... Gerando Arquivo..."
dbSetIndex(cIndexSF1+OrdBagExt())
dbSetOrder(1)
dbGoTop()

cIndexSD1  := CriaTrab(NIL,.F.)
cCond      := "D1_600FORM+D1_600TIP"
IndRegua("TSD1",cIndexSD1,cCond,,,STR044)		//"Aguarde... Gerando Arquivo..."
DbClearIndex()

dbSetIndex(cIndexSD1+OrdBagExt())
dbSetOrder(1)
dbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montar o Arquivo Temporario separando os produtos dos servicos. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_cItem := "01"
DbSelectArea("SD1")
DbSetOrder(1)
If DbSeek(xFilial("SD1")+cNumNotaT+cSerieT+cCliNota+cLojNota)
	
	Do While !SD1->(Eof()) .AND. SD1->D1_FILIAL == xFilial("SD1")  .AND. ;
		(alltrim(SD1->D1_DOC) == alltrim(cNumNotaT) .AND. alltrim(SD1->D1_SERIE) == alltrim(cSerieT)) .AND.;
		(SD1->D1_FORNECE == cCliNota .AND. SD1->D1_LOJA == cLojNota)
        
		// Verifica Frete e Despesas Acessarias
		_cCodFrete := AllTrim(GetNewPar("MV_PRDFRET",""))
		If !Empty(_cCodFrete) .AND. _cCodFrete $ SD1->D1_COD
			nVlrFrete += SD2->D2_TOTAL
			SD1->(DbSkip())
			Loop
		Endif
		_cCodDespe := AllTrim(GetNewPar("MV_PRDDESP",""))
		If !Empty(_cCodDespe) .AND. _cCodDespe $ SD1->D1_COD
			nVlrDespe += SD1->D1_TOTAL
			SD1->(DbSkip())
			Loop
		Endif
		
		// Cadastro de Tes
		dbSelectArea("SF4")
		dbSetOrder(1)
		dbSeek( xFilial("SF4") + SD1->D1_TES )
		
		// Cadastro de Formulas
		dbSelectArea("SM4")
		dbSetOrder(1)
		dbSeek( xFilial("SM4")+SF4->F4_FORMULA)
		If !Empty(SF4->F4_FORMULA)
			_nPos := ASCAN(aMsgs,{|x| x[1] = SF4->F4_FORMULA})
			If _nPos <= 0
				AADD(aMsgs,{SM4->M4_CODIGO,&(SM4->M4_FORMULA),_cItem})
			Else
				aMsgs[_nPos,3] += ", " + _cItem
			EndIf
		EndIf
		
		DbSelectArea("SD1")
		// Grava Campo a Campo
		Reclock("TSD1",.T.)
		For cnt:= 1 to len(aStruSD1)
			//Verifica se forem os campos D1_600FORM e D1_600TIP para nao serem
			//gravados pois nao existem no SD1
			If !aStruSD1[cnt][1] $ ("D1_600FORM|D1_600TIP")
				Field->&(aStruSD1[cnt][1]):= SD1->&(aStruSD1[cnt][1])
			EndIf
		Next cnt
		If SF4->F4_ISS="S"	//Servico
			nContServ ++
			If nContServ > nNumServ
				nFormServ ++
				nContServ := 1
			EndIf
			TSD1->D1_600FORM := Str(nFormServ,6)
			TSD1->D1_600TIP  := "S"
		Else        			//Produto
			nContProd ++
			If nContProd > nNumProd
				nFormProd ++
				nContProd := 1
			EndIf
			TSD1->D1_600FORM := Str(nFormProd,6)
			TSD1->D1_600TIP  := "P"
		EndIf
		Msunlock()
		dbcommit()
		_cItem := Soma1(_cItem)
		DbSelectArea("SD1")
		DbSkip()
		
	EndDo
	
Endif

// Acerta o array aMsgs (coluna 3)
For nX := 1 To Len(aMsgs)
	aMsgs[nX,3] := Iif(Len(aMsgs[nX,3])>2,"Itens","Item") + " " + aMsgs[nX,3]
Next nX

// Neste Momento Esta posicionado no SF1 que ira gerar
// Copia na Base Temporario e da Temporaria passar para a oficial
DbSelectArea("TSF1")
// Grava Campo a Campo
Reclock("TSF1",.T.)
For cnt:= 1 to len(aStruSF1)
	Field->&(aStruSF1[cnt][1]):= SF1->&(aStruSF1[cnt][1])
Next cnt

DbSelectArea("TSF1")
DbSetOrder(1)
DbGoTop()

DbSelectArea("TSD1")
DbSetOrder(1)
DbGoTop()

Return(.T.)      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ Entrada    ³ Autor ³ Almeida               ³ Data ³ 15/03/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Imprime os itens da nota fiscal de Entrada                   ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Retorno   ³ Retorna .t. caso nao tenha ocorrido nenhuma falha            ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	              								    ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function Entrada(aMtzProd,aMtzServ)

Local aMatriz	   					//Matriz que sera utilizada na nota aglutinada que tera as posicoes dos produtos/servicos
Local aColGrupo						//Matriz que tera as colunas de produtos/servicos
Local lPriServ 	:= .T.				//Define que decvera ser utilizada a 1a. linha para inicio da impressao dos servicos
Local lPriProd  := .T.				//Define que decvera ser utilizada a 1a. linha para inicio da impressao dos produtos
Local nLinha
Local ny     	:= 0
Local nz     	:= 0
Local nX     	:= 0
Local lVoltaFor :=.F.
Local cIniForm  := TSD1->D1_600FORM
Private CtImp	   					//Esta variavel deve ser private para utilizar a funcao fa150Orig()

// Pega a menor posicao do formulario para a 1 a. linha
If Len(aMtzProd)#0 .AND. Len(aMtzServ)#0
	nLinha := IIF(aMtzProd[1,1] >= aMtzServ[1,1],aMtzServ[1,1],aMtzProd[1,1])
ElseIf Len(aMtzProd)#0
	nLinha := aMtzProd[1,1]
Else
	nLinha := aMtzServ[1,1]
Endif

If Len(aColProd) = 0 		//se a coluna de produtos estiver vazia adiciona um elemento
	aadd(aColProd,1)
Endif

If Len(aColServ) = 0			//se a coluna de produtos estiver vazia adiciona um elemento
	aadd(aColServ,1)
Endif

DbSelectArea(cAliasD1)
Do While !(cAliasD1)->(Eof())
	
	//Se Mudar o formulario sai do LOOP
	If cIniForm <> TSD1->D1_600FORM
		Exit
	EndIf
	
	If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o produto e referente a sinal abatido na venda   ³
		//³ e nao emite na Nota Fiscal.                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Alltrim((cAliasD1)->D1_COD) == Alltrim(cCodSin) .AND. (cAliasD1)->D1_TOTAL < 0
			DbSelectArea(cAliasD1)
			DbSkip()
			If  (cAliasD1)->(Eof())
				lFim := .T.
			EndIf
			Loop
		Endif
	EndIf
	
	//Imprime Produtos
	If TSD1->D1_600TIP == "P"
		
		if Len(aMtzProd) = 0
			Set Printer To
			// #DEFINE STR050 "Modelo utilizado na Impressao desta Nota Fiscal  esta  Incorreto."
			// #DEFINE STR051 "Esta tentando Imprimir um Produto enquanto na Nota Fiscal nao tem"
			// #DEFINE STR052 "configuracao para produto. "
			// #DEFINE STR053 "Solucao: Trocar de Modelo ou alterar   este  modelo   colocando  "
			// #DEFINE STR054 "         configuracao para Produto."
			MsgInfo(IIF(cPaisLoc=="SAL",STR082,STR050)+chr(13)+;
			IIF(cPaisLoc=="SAL",STR083,STR051)+chr(13)+;
			STR052+chr(13)+;
			STR053+chr(13)+;
			STR054)
			return(.f.)
		Endif
		
		If lPriProd
			nLinha   := aMtzProd[1,1]
			lPriProd := .F.
		EndIf
		
		For nz:= 1 to len(aColProd)
			
			If lVoltaFor
				If nZ # 1
					nZ := nZ - 1
				Endif
				lVoltaFor := .F.
			EndIf
			
			// Cadastro de Produtos
			dbSelectArea("SB1")
			dbSetOrder(1)
			dbSeek(xFilial("SB1") + (cAliasD1)->D1_COD)
			
			// Cadastro de Precos de Produtos
			dbSelectArea("SB0")
			dbSetOrder(1)
			dbSeek(xFilial("SB0") + (cAliasD1)->D1_COD)
			
			// Cadastro de Tes
			dbSelectArea("SF4")
			dbSetOrder(1)
			dbSeek( xFilial("SF4") + (cAliasD1)->D1_TES )
			
			if ((cAliasD1)->D1_600TIP = "P" .AND. SF4->F4_ISS#"S") .OR.;
				((cAliasD1)->D1_600TIP = "S" .AND. SF4->F4_ISS="S")
				
				// Avalia a Linha para Impressao
				ImprParam(nLinha,.F.,.t.)
				
				For ny:= 1 to Len(aMtzProd)
					
					If fa150Orig(aMtzProd[ny,4] )          		 // Verifica se conteudo esta correto
						cCtImp := &(aMtzProd[ny,4])       		 // Se Caracter ajusta o Tamanho
						If  ValType(xConteudo)="C"
							cCtImp:=Substr(cCtImp,1,aMtzProd[ny,3])
						Endif
					EndIf

					If ny > 1
						If aMtzProd[ny,1] <> aMtzProd[ny-1,1] .AND. !Empty(cCtImp)
							nLinha += 1
						Endif     
					Endif	
					
					If Len(aColProd) == 1 .AND. !Empty(cCtImp)
						@ nLinha,aMtzProd[ny,2] pSay cCtImp
					ElseIf !Empty(cCtImp)
						@ nLinha,aMtzProd[ny,2]+Val(aColProd[nz])-1 pSay cCtImp
					EndIf
					
				Next
				
				IF nz = len(aColProd)   //Verifica se imprimiu a ultima coluna
					// Avalia a Linha para Impressao
					ImprParam(nLinha,.F.,.f.)
					// Muda de linha
					nLinha:= nLinha + 1
				EndIf
				
			Else
				
				//Caso o produto nao esteja no If acima e necessario voltar o valor da
				//variavel nZ do 'for' para que o primeiro produto que atenda os parametros acima
				//seja impresso na coluna correta.
				lVoltaFor := .T.
				
			Endif
			
			DbSelectArea(cAliasD1)
			DbSkip()
			
			//Apenas para garantir a saida do 'for' quando algumas das condicoes abaixo nao for satisfeita
			If  (cAliasD1)->(Eof())
				lFim := .T.
				Exit
			EndIf
			
		Next nz
		
	Endif
	
	//Imprime Servicos
	If TSD1->D1_600TIP == "S"
		
		if Len(aMtzServ) = 0
			Set Printer To
			//#DEFINE STR045 "Modelo utilizado na Impressao desta Nota Fiscal  esta  Incorreto."
			//#DEFINE STR046 "Esta tentando Imprimir um Servico enquanto na Nota Fiscal nao tem"
			//#DEFINE STR047 "configuracao para Servico. "
			//#DEFINE STR048 "Solucao: Trocar de Modelo ou alterar   este  modelo   colocando  "
			//#DEFINE STR049 "         configuracao para Servico."
			MsgInfo(IIF(cPaisLoc=="SAL",STR080,STR045)+chr(13)+;
			IIF(cPaisLoc=="SAL",STR081,STR046)+chr(13)+;
			STR047+chr(13)+;
			STR048+chr(13)+;
			STR049)
			Return(.f.)
		Endif
		
		
		If lPriServ
			nLinha   := aMtzServ[1,1]
			lPriServ := .F.
		EndIf
		
		For nX:= 1 to len(aColServ)
			
			If lVoltaFor
				If nX # 1
					nX := nX - 1
				Endif
				lVoltaFor := .F.
			EndIf
			
			// Cadastro de Produtos
			dbSelectArea("SB1")
			dbSetOrder(1)
			dbSeek(xFilial("SB1") + (cAliasD1)->D1_COD)
			
			// Cadastro de Precos de Produtos
			dbSelectArea("SB0")
			dbSetOrder(1)
			dbSeek(xFilial("SB0") + (cAliasD1)->D1_COD)
			
			// Cadastro de Tes
			dbSelectArea("SF4")
			dbSetOrder(1)
			dbSeek( xFilial("SF4") + (cAliasD1)->D1_TES )
			
			if ((cAliasD1)->D1_600TIP = "P" .AND. SF4->F4_ISS#"S") .OR.;
				((cAliasD1)->D1_600TIP = "S" .AND. SF4->F4_ISS="S")
				
				// Avalia a Linha para Impressao
				ImprParam(nLinha,.F.,.t.)
				
				For ny:= 1 to Len(aMtzServ)
					
					If fa150Orig(aMtzServ[ny,4] )             	// Verifica se conteudo esta correto
						cCtImp := &(aMtzServ[ny,4])        	// Se Caracter ajusta o Tamanho
						If  ValType(xConteudo)="C"
							cCtImp:=Substr(cCtImp,1,aMtzServ[ny,3])
						Endif
					EndIf

					If ny > 1
						If aMtzServ[ny,1] <> aMtzServ[ny-1,1] .AND. !Empty(cCtImp)
							nLinha += 1
						Endif     
					Endif	
					
					If Len(aColServ) == 1 .AND. !Empty(cCtImp)
						@ nLinha,aMtzServ[ny,2] pSay cCtImp
					ElseIf !Empty(cCtImp)
						@ nLinha,aMtzServ[ny,2]+Val(aColServ[nX])-1 pSay cCtImp
					EndIf
					
				Next
				
				IF nX = len(aColServ)   //Verifica se imprimiu a ultima coluna
					// Avalia a Linha para Impressao
					ImprParam(nLinha,.F.,.f.)
					// Muda de linha
					nLinha:= nLinha + 1
				EndIf
				
			Else
				
				//Caso o produto nao esteja no If acima e necessario voltar o valor da
				//variavel nX do 'for' para que o primeiro produto que atenda os parametros acima
				//seja impresso na coluna correta.
				lVoltaFor := .T.
				
			Endif
			
			DbSelectArea(cAliasD1)
			DbSkip()
			
			//Apenas para garantir a saida do 'for' quando algumas das condicoes abaixo nao for satisfeita
			If  (cAliasD1)->(Eof())
				lFim := .T.
				Exit
			EndIf
			
		Next nX
		
	Endif
	
Enddo

Return(.T.)     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SF1ProSer ºAutor  ³Ronaldo             º Data ³  21/03/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Soma o total de servicos e o total de produtos da nota      º±±
±±º          ³fiscal de Entrada.                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SF1ProSer()

Local aAlias := GetArea()
Local aTesImpInf  := {}
Local __n     :=0

dbSelectArea(cAliasD1)
dbSetOrder(1)
If dbSeek(xFilial("SD1") + cNumNotaT+cSerieT+cCliNota+cLojNota)
	While !(cAliasD1)->(Eof()) .AND. (cAliasD1)->D1_FILIAL == xFilial("SD1")  .AND. ;
		(alltrim((cAliasD1)->D1_DOC) == alltrim(cNumNotaT) .AND. alltrim((cAliasD1)->D1_SERIE) == alltrim(cSerieT)) .AND.;
		((cAliasD1)->D1_FORNECE == cCliNota .AND. (cAliasD1)->D1_LOJA == cLojNota)

		dbSelectArea("SF4")
		dbSetOrder(1)
		dbSeek(xFilial("SF4") + (cAliasD1)->D1_TES )
		
		If SF4->F4_ISS="S"
			nBruServ    := nBruServ + (cAliasD1)->D1_TOTAL
			nLiqServ    := nLiqServ + (cAliasD1)->D1_TOTAL
			If Empty(nAliqISS)
				nAliqIss := (cAliasD1)->D1_PICM
			EndIf
		Else
			nBruProd    := nBruProd + (cAliasD1)->D1_TOTAL
			nLiqProd    := nLiqProd + (cAliasD1)->D1_TOTAL
			If cPaisLoc <> "BRA"
			   aTesImpInf  := TesImpInf(SF4->F4_CODIGO)
			   If Len(aTesImpInf) == 0
			      nTotIsento  := nTotIsento + (cAliasD1)->D1_TOTAL			      
			   EndIf   			      
			EndIf   			
		Endif
		
		//	Verifica se o sinal ja foi incluido na variavel
		If ASCAN(aSinal,(cAliasD1)->D1_DOC+(cAliasD1)->D1_SERIE+(cAliasD1)->D1_ITEM+(cAliasD1)->D1_COD) == 0 .AND. ;
			Alltrim(cCodSin) == Alltrim((cAliasD1)->D1_COD)
			AADD(aSinal,(cAliasD1)->D1_DOC+(cAliasD1)->D1_SERIE+(cAliasD1)->D1_ITEM+(cAliasD1)->D1_COD)
			nSinalEnv := nSinalEnv - (cAliasD1)->D1_TOTAL

			If cPaisLoc # "BRA"
				aTesImpInf := TesImpInf((cAliasD1)->D1_TES)
				For __n := 1 To Len(aTesImpInf)
					If AllTrim(aTesImpInf[__n][01]) == "IVA"
						nSinalIVA := nSinalIVA - (cAliasD1)->(FieldGet(FieldPos(aTesImpInf[__n][02])))
					EndIf
				Next __n
			EndIf
			
		EndIf
		
		DbSelectArea(cAliasD1)
		If !Empty((cAliasD1)->D1_CF)
			If !Alltrim((cAliasD1)->D1_CF) $ cCFO
				If !Empty((cAliasD1)->D1_CF)
					cCFO += IIF(!Empty(cCFO),"/","") + Alltrim((cAliasD1)->D1_CF)
				Endif
			EndIf
		EndIf
		DbSkip()
	End
EndIf


RestArea(aAlias)

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpParam  ºAutor  ³Almeida             º Data ³  09/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime os parametros no momento correto                    º±±
±±º          ³ _nlin := linha atual                                       º±±
±±º          ³ _lfim := imprime linha final da Nota Fiscal				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImprParam(_nLin,_lFim,_lInicio)


If lColInsc .AND. Len(aColInsc)#0
	If ( !_lInicio .AND.  _nLin >= val(aColInsc[1]) ) .OR. ( _lInicio .AND. val(aColInsc[1])<_nLin )
		@ Val(aColInsc[1]),Val(aColInsc[2]) pSay  aColInsc[4]
		lColInsc:=.f.
	EndIf
Endif
If lColVIss .AND. len(aColVIss)#0
	If ( !_lInicio  .AND. _nLin >= val(aColVIss[1]) ) .OR. ( _lInicio .AND. val(aColVIss[1])<_nLin )
		@ Val(aColVIss[1]),Val(aColVIss[2]) pSay  &(aColVIss[4])
		lColVIss:=.f.
	EndIf
Endif
If lColTServ .AND. len(aColTServ)#0
	If ( !_lInicio .AND. _nLin >= val(aColTServ[1]) ) .OR. ( _lInicio .AND. val(aColTServ[1])<_nLin )
		@ Val(aColTServ[1]),Val(aColTServ[2]) pSay &(aColTServ[4])
		lColTServ:=.f.
	EndIf
Endif

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValidPerg ºAutor  ³Marcos Farineli     º Data ³  09/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida Perguntas no SX1                                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValidPerg()

Local sAlias 	:= GetArea()
Local j     	:= 0
Local i     	:= 0    
Local nTamGrupo := 0      	 	//Tamanho do campo X1_GRUPO
Local cGrupo    := ""  			//Grupo do SX1

DbSelectArea("SX1")
SX1->(DbSetOrder(1)) //X1_GRUPO + X1_ORDEM  

cPerg := PadR(cPerg, 6)   

//RAFAEL
//Pega tamanho do campo X1_GRUPO
nTamGrupo := Len(SX1->X1_GRUPO)

//Carrega o grupo a ser pesquisado
cGrupo := PadR(cPerg, nTamGrupo)

//Verifica se o grupo ja existe
If SX1->(DbSeek(cGrupo))	
	RestArea(sAlias)
	Return(.T.)
EndIf
//RAFAEL

aRegs:={}

//Nota fiscal De Ate
AADD(aRegs,{cPerg,"01",IIF(cPaisLoc=="SAL",STR072,STR001),IIF(cPaisLoc=="SAL",STR072,STR001),IIF(cPaisLoc=="SAL",STR072,STR001),"mv_ch1","C",TamSX3("F2_DOC")[1],0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02",IIF(cPaisLoc=="SAL",STR073,STR002),IIF(cPaisLoc=="SAL",STR073,STR002),IIF(cPaisLoc=="SAL",STR073,STR002),"mv_ch2","C",TamSX3("F2_DOC")[1],0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","",""})

//Serie
AADD(aRegs,{cPerg,"03",STR003,STR003,STR003,"mv_ch3","C",3,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","",""})

//Tipo
AADD(aRegs,{cPerg,"04",IIF(cPaisLoc=="SAL",STR074,STR004),IIF(cPaisLoc=="SAL",STR074,STR004),IIF(cPaisLoc=="SAL",STR074,STR004),"mv_ch4","N",1,0,0,"C","","mv_par04",STR009,STR009,STR009,"","",STR010,STR010,STR010,"","","","","","","","","","","","","","","","","","",""})

//Digita os Dados do Cliente
AADD(aRegs,{cPerg,"05",STR005,STR005,STR005,"mv_ch5","N",1,0,0,"C","","mv_par05",STR007,STR007,STR007,"","",STR008,STR008,STR008,"","","","","","","","","","","","","","","","","","",""})

//Imprime Servico ou Envelope
AADD(aRegs,{cPerg,"06",STR021,STR021,STR021,"mv_ch6","N",1,0,0,"C","","mv_par06",STR022,STR022,STR022,"","",STR023,STR023,STR023,"","","","","","","","","","","","","","","","","","",""})

//Tipo de Nota 1-Fatura/2-Agrupada/3-Guia de despacho
If cPaisLoc <> "BRA"  //Chile - Mexico - Venezuela
	AADD(aRegs,{cPerg,"07",STR040,STR040,STR040,"mv_ch7","N",1,0,0,"C","","mv_par07",IIF(cPaisLoc=="SAL",STR079,STR041),IIF(cPaisLoc=="SAL",STR079,STR041),IIF(cPaisLoc=="SAL",STR079,STR041),"","",STR042,STR042,STR042,"","",STR043,STR043,STR043,"","","","","","","","","","","","","",""})
Else
	AADD(aRegs,{cPerg,"07",STR062,STR062,STR062,"mv_ch7","D",8,0,0,"G","","mv_par07",""    ,""    ,""    ,"","",""    ,""    ,""    ,"","",""    ,""    ,""    ,"","","","","","","","","","","","","",""})
Endif

//Quando for nota de entrada, precisa saber os dados do fornecedor
AADD(aRegs,{cPerg,"08",OemToAnsi(STR060),OemToAnsi(STR060),OemToAnsi(STR060),"mv_ch8","C",6,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SA2","" })
AADD(aRegs,{cPerg,"09",OemToAnsi(STR061),OemToAnsi(STR061),OemToAnsi(STR061),"mv_ch9","C",2,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","",""   ,"" })

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])			
				FieldPut(j,aRegs[i,j])
			EndIf
		Next
		MsUnlock()
		dbCommit()
	Endif
Next

RestArea(sAlias)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ CfgImpres  ³ Autor ³ Almeida               ³ Data ³ 01/08/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Abre tela para digitacao do Drive Porta e Arquivo Conf.      ³ ±±
±±³          ³                                                              ³ ±±
±±³          ³ Retorna uma matriz que contem   Drive,Porta,ModeloNF         ³ ±±
±±³          ³                                                              ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak      		 	                                        ³ ±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Alteracao ³ Analista   ³ Bops  ³ Descricao             ³ Data |13/07/07  | ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ 		 ³ Erik       |127720 | Feito tratamento para loja010 e loja130 ³ ±±
±±³ 		 ³ 		      |		  | nao aparecer o botao de cancelar        ³ ±± 
±±³ 		 ³ 		      |		  | no momento da impressao                 ³ ±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CfgImpres(_cTipo)

Local _aDrive      := {}
Local _aPorta      := {}
Local _aDirectory  := {}
Local _aModeloNF   := {}
Local NY           := 0
Local _aRetorno    := {}
Local _cDrive      := ""
Local _cPorta      := ""
Local _cModeloNF   := ""
Local lRet         := .F.
Local _oDlgImp	   := Nil
Local _oDrive      := Nil
Local _oPorta      := Nil
Local _oModeloNF   := Nil
Local lMostraTela  := SuperGetMv("MV_KMOSMOD", , .T.)		//Define se mostra a tela caso exista modelo no PE8
Local _aDados	   := {}
Local nPosMod      := 0
Local nPosDrv      := 0
Local nPosPor      := 0
Local _cMvNotaCli  := SuperGetMv("MV_NOTACLI", , "")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Notas de Entrada ou Saida (E) Entrada (S) Saida³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_cTipo             := IIf (_cTipo == Nil,"S",_cTipo)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Modelos de Notas fiscais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_aDirectory        := Directory(IIf(_cTipo=="S","*.NFS","*.NFE"))
AEVAL( _aDirectory, {|aFile| QOUT(aFile[F_NAME])} )
For ny:= 1 to len(_aDirectory)
	AADD(_aModeloNF,_aDirectory[ny,1])
Next
If len(_aModeloNF)=0
	MsgInfo(OemToAnsi(IIF(cPaisLoc=="SAL",STR077,STR033)))		//"Nao foi Encontrado nenhum modelo de Nota fiscal pelo Sistema"
	Return(_aRetorno)
Else
	If _cMvNotaCli == "A"
		AADD(_aModeloNF,"MOD.CLIENTE")
	Endif
	_aModeloNF := ASORT(_aModeloNF,,,{ |X,Y|  X < Y })
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Modelos de Notas fiscais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_aDirectory        := Directory("*.DRV")
AEVAL( _aDirectory, {|aFile| QOUT(aFile[F_NAME])} )
For ny:= 1 to len(_aDirectory)
	AADD(_aDrive,_aDirectory[ny,1])
Next
If len(_aDrive)=0
	MsgInfo(OemToAnsi(STR034))	//"Nao foi Encontrado nenhum driver pelo Sistema"
	Return(_aRetorno)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Portas de Impressora³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(_aPorta,"LPT1")
AADD(_aPorta,"LPT2")
AADD(_aPorta,"LPT3")
AADD(_aPorta,"LPT4")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define conteudo inicial de Tela.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_aDados		 := NFModelo(_cTipo)	//Verifica se existe modelo padrao informado no PE8
If Len(_aDados) > 0
	nPosMod 		:= ASCAN(_aModeloNF,{ |x| x = Alltrim(_aDados[1][1])	 } )
	nPosDrv 		:= ASCAN(_aDrive,   { |x| x = Alltrim(_aDados[1][2])	 } )
	nPosPor 		:= ASCAN(_aPorta,   { |x| x = Alltrim(_aDados[1][3])	 } )
	If nPosMod == 0
		nPosMod := 1
	ElseIf nPosDrv == 0
		nPosDrv := 1
	ElseIf nPosPor == 0
		nPosPor := 1
	EndIf
	_cModeloNF  := _aModeloNF[nPosMod]
	_cDrive     := _aDrive[nPosDrv]
	_cPorta     := _aPorta[nPosPor]
Else		//Se nao existir modelo padrao posiciona no 1o. modelo
	_cDrive      := _aDrive[1]
	_cPorta      := _aPorta[1]
	_cModeloNF   := _aModeloNF[1]
EndIf

If lMostraTela .OR. Empty(_aDados)		//Se deseja mostrar a tela ou se nao existe modelo no PE8
	
	@ 187,143 TO 361+50,523  DIALOG _oDlgImp  TITLE OemToAnsi(IIF(cPaisLoc=="SAL",STR078,STR035)) 	//"Deseja Imprimir a Nota Fiscal"
	
	@ 02, 003 TO  59+15,190
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Define o Drive Utilizado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 11, 011 Say  OemToAnsi(STR037) Size 47,8 		//"Drive"
	@ 11, 070 COMBOBOX _cDrive ITEMS _aDrive SIZE 61,44 Object _oDrive
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define a Porta Utilizada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 25, 011 Say OemToAnsi(STR038) Size 47,8 		//"Porta"
	@ 25, 070 COMBOBOX _cPorta ITEMS _aPorta SIZE 61,44 Object _oPorta
	
	@ 40, 011 Say OemToAnsi(STR039) Size 47,8 		//"Modelo"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄx¿
	//³ Define a Arquivo de Configuracao de Nota Fiscal Utilizado                                                  ³
	//³If GetNewPar("MV_NOTACLI"," ") <> "C" .OR. MV_PAR04 <> 2  ----- RETIRADA PARA QUE POSSA SER TROCADO O MODELO³
	//³MESMO QUE MV_NOTACLI = "C"                                                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄxÙ
	@ 40, 070 COMBOBOX _cModeloNF ITEMS _aModeloNF SIZE 61,44 Object _oModeloNF
	@ 65+20,115 BMPBUTTON TYPE 1  ACTION (lRet:=.T.,CLOSE(_oDlgImp))
	If !((Alltrim(FunName()) $ "LOJA010|LOJR130"))
		@  65+20,150 BMPBUTTON TYPE 2  ACTION (lRet:=.F.,CLOSE(_oDlgImp))
	EndIf	
	
	ACTIVATE DIALOG _oDlgImp CENTER
	
Else	//Se existir modelo no PE8 e nao mostrou a tela confima escolha do modelo
	lRet := .T.
EndIf

If lRet
	aadd(_aRetorno,{_cDrive,_cPorta,_cModeloNF})
Endif

Return(_aRetorno)   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ RetAsCol   ³ Autor ³ Almeida               ³ Data ³ 15/03/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Retorna o Valor encontrado para cada Coluna                  ³ ±±
±±³          ³ dentro de uma matriz                                         ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	              								    ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function RetAsCol(cColunas)


Local   aElementos := {}			// Array contendo elementos 
Local   cContem    := ""   			// Variavel que recebe strings para manipulação
Local   cString    := ""  			// Variavel que recebe strings	
Local   nY         := 0

cColunas:=alltrim(cColunas)

If len(cColunas)#0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Esta sendo analizado cada string do conteudo                             ³
	//³ ate o primeiro ";" que indica linha o segundo ";" linha e depois conteudo³
	//³ exemplo  0010;0020;TRANSFORM                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For  nY:= 1 TO LEN(cColunas)
		
		cString := Substr(cColunas,nY,1)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pega todo o treco ate o ";"  .OR. esta no final do texto.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if  cString == ";" .OR. len(cColunas) == nY
			
			If nTam = 1 .OR. nTam = 2 .OR. nTam = 6 .OR. nTam = 7  .OR. nTam = 8
				If cString # ";"
					cContem := cContem + cString
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica o conteudo somente nestes paramentros devido estes paramentros³
			//³ trazerem informacoes a serem impressas                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if len(aElementos)=3  .AND. (nTam  = 3 .OR.;
				nTam  = 4 .OR. nTam  = 5)           // Vai adicononar o 3 Elemento
				
				If cString # ";"
					cContem := cContem + cString
				EndIf
				
				If !fa150Orig( cContem )                        // em um dos parametros 3,4 ou 5.
					aElementos[1]:= "000"                        // devo verificar o conteudo.
					aElementos[2]:= "000"
					aElementos[3]:= "000"
					Exit
				Else
					If 	nTam = 4 .OR. nTam = 5
						cContem:=cContem
					Else
						cContem:=&cContem
					Endif
				EndIf
			endif
			
			AADD(aElementos,cContem)
			cContem:=""
			
		Endif
		
		If cString # ";"
			cContem := cContem + cString
		EndIf
		
	Next
Else
	aElementos:={}
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executo a validacao do retorno. Com relacao ao numero de³
//³elementos que deve conter a matriz e ao seu conteudo.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if len(aElementos)#0
	Do Case
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Retorna apenas um elemento como conteudo portando valido este conteudo.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case nTam = 1 .OR. nTam = 2 .OR. nTam = 7  .OR. nTam = 8
			If aElementos[1]	== "000"
				aElementos := {}
			Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Retorno 3 elementos como conteudo portanto valido o conteudo dos trez  elementos e³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case nTam = 3 .OR. nTam = 4 .OR. nTam = 5  .OR. nTam = 6
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Garante que nao esta indo menos de 3 elementos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If len(aElementos) < 3
				aElementos:={}
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Garante que o conteudo dos tres elementos nao esta zerado.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Else
			If aElementos[1] == "000"  .AND. aElementos[2] == "000" .AND. aElementos[3] == "000"
					aElementos:={}
				endif
			endif
	Endcase
Endif

Return(aElementos)


Function ChrTran(_cString,_cPar1,_cPar2)
Local _cRet := ""
Local _nI
If _cPar1 == _cPar2
	Return(_cString)
Endif
For _nI := 1 To Len(_cString)
	If Substr(_cString,_nI,Len(_cPar1)) == _cPar1
		_cRet += _cPar2
		_nI   += (Len(_cPar1)-1)
	Else
		_cRet += Substr(_cString,_nI,1)
	Endif
Next
Return(_cRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ ConfModel  ³ Autor ³ Marcelo L. Hruschka   ³ Data ³ 16/12/02 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Abre tela para digitacao do Modelo de nota fiscal, quando o  ³ ±±
±±³          ³ cliente nao possuir modelo, ou o modelo cadastrado nao existe³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak      			 	                                    | ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ConfModel(_cTipo)
Local _aModeloNF   		:= {}
Local lRet         		:= .F.
Local _oDlgImp,_oDrive,_oPorta,_oModeloNF
Local lMostraTela	 	:= GetNewPar("MV_KMOSMOD",.T.)		//Define se mostra a tela caso exista modelo no PE8
Local	nPosMod 	    := 0
Local _cModeloNF   		:= ""
Local ny                := 0

// Define Notas de Entrada ou Saida (E) Entrada (S) Saida
_cTipo             := IIf (_cTipo == Nil,"S",_cTipo)

// Define Modelos de Notas fiscais
_aDirectory        := Directory(IIf(_cTipo=="S","*.NFS","*.NFE"))
AEVAL( _aDirectory, {|aFile| QOUT(aFile[F_NAME])} )
For ny:= 1 to len(_aDirectory)
	AADD(_aModeloNF,_aDirectory[ny,1])
Next
If Len(_aModeloNF)=0
	MsgInfo(OemToAnsi(IIF(cPaisLoc=="SAL",STR077,STR033)))		//"Nao foi Encontrado nenhum modelo de Nota fiscal pelo Sistema"
	Return("")
Else
	_aModeloNF := ASORT(_aModeloNF,,,{ |X,Y|  X < Y })
Endif

// Define conteudo inicial de Tela.
_aDados := NFModelo(_cTipo)	//Verifica se existe modelo padrao informado no PE8
If Len(_aDados) > 0
	nPosMod 		:= ASCAN(_aModeloNF,{ |x| x = Alltrim(_aDados[1][1])	 } )
	If nPosMod == 0
		nPosMod := 1
	EndIf
	_cModeloNF  := _aModeloNF[nPosMod]
Else		//Se nao existir modelo padrao posiciona no 1o. modelo
	_cModeloNF   := _aModeloNF[1]
EndIf

If lMostraTela .OR. Empty(_aDados)		//Se deseja mostrar a tela ou se nao existe modelo no PE8
	@ 187,143 TO 311,523 DIALOG _oDlgImp TITLE OemToAnsi("Escolha um modelo")
	@ 002,003 TO 040,190
	// Define a Arquivo de Configuracao de Nota Fiscal Utilizado
	@ 15,011 Say OemToAnsi(STR039) Size 47,8 		//"Modelo"
	@ 15,070 COMBOBOX _cModeloNF ITEMS _aModeloNF SIZE 61,44 Object _oModeloNF
	// Define botoes
	@ 50,150 BMPBUTTON TYPE 1  ACTION (lRet:=.T.,CLOSE(_oDlgImp))
	// Ativa a tela de escolha
	ACTIVATE DIALOG _oDlgImp CENTER
Else	//Se existir modelo no PE8 e nao mostrou a tela confima escolha do modelo
	lRet := .T.
EndIf

Return(_cModeloNF)
