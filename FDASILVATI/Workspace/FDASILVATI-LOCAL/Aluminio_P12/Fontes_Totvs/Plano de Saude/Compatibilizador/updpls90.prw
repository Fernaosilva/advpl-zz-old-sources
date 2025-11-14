#INCLUDE "protheus.ch"                                                                                    
#INCLUDE "UPDGHPAD.ch"
#INCLUDE "TOPCONN.CH"
         
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS90  ³ Autor ³ Saude                 ³ Data ³ 24/07/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao das tabelas do PLS   				           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Plano de Saude, RDC                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLS90()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca			:= 0
Local aSays			:= {}, aButtons := {}
Local aRecnoSM0		:= {}
Local lOpen     	:= .F.
Private nModulo 	:= 33 // modulo SIGAPLS
Private cMessage
Private aArqUpd		:= {}
Private aREOPEN		:= {}
Private oMainWnd
Private cCadastro	:= STR0001 // "Compatibilizador de Dicionários x Banco de dados"
Private cCompat		:= "UPDPLS90"
Private cFnc		:= "M12_SAUDE: SAUDE018 - 001074"
Private cRef		:= "Promoção da Saude"
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0002)  //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0003)//"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   Requisito: " + cFnc)
aadd(aSays,STR0004 + cRef)  //"   Referência: "
aadd(aSays," ")
aadd(aSays, STR0005)   //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro, aSays, aButtons,, 230 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa calculo                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1
	If  Aviso(STR0006, STR0007, {STR0041,STR0042}) == 1 // "Sim" ### "Não"
		Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0008,STR0009,.F.)
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do programa                                                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Return()

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun??o    ³ProcATU   ³ Autor ³                       ³ Data ³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri??o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Baseado na funcao criada por Eduardo Riera em 01/02/2002   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ProcATU(lEnd,aRecnoSM0,lOpen)
Local cTexto    	:= ""
Local cFile     	:= ""
Local cMask     	:= STR0043 + " (*.TXT) |*.txt|" // "Arquivos Texto"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local cCodigo		:= ""


ProcRegua(1)
IncProc(STR0010)//"Verificando integridade dos dicionários...."

If lOpen

	lSel:=.F.
	For nI := 1 To Len(aRecnoSM0)
		DbSelectArea("SM0")
		DbGotop()
		SM0->(dbGoto(aRecnoSM0[nI,9]))

		If !aRecnoSM0[nI,1]
			loop
		Endif
		lSel:=.T.

		RpcSetType(2)
		RpcSetEnv(  SM0->M0_CODIGO, SM0->M0_CODFIL)

		nModulo := 51 // modulo SIGAHSP
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += STR0025 + aRecnoSM0[nI][2]//"Grupo Empresa: "

		ProcRegua(8)


		If  SM0->M0_CODIGO <> cCodigo   //Só irá executar manutenção no SX se For Grupo Empresas Diferentes

			Begin Transaction

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza o dicionario de perguntas.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc("Analisando Dicionario de Perguntas...")
				cTexto += GeraSX1()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza o dicionario de dados.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				IncProc("Atualizando Dicionário de Tabelas - SX2")
				cTexto += GeraSX2()

				IncProc("Atualizando Dicionário de de Dados - SX3")
				cTexto += GeraSX3()

				IncProc("Atualizando Dicionário de Arquivos de Indices - SIX")
				cTexto += GeraSIX()

				IncProc("Atualizando Dicionário de parâmetros - SX6")
				cTexto += GeraSx6()

				IncProc("Atualizando Dicionário de Consultas - SXB")
				cTexto += GeraSXB()

				IncProc("Atualizando Dicionário de Gatilhos - SX7")
				cTexto += GeraSX7()


			End Transaction


			cCodigo := SM0->M0_CODIGO
		Endif

		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0016 +"["+aArqUpd[nx]+"]")
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0017,STR0019 + aArqUpd[nx] + STR0018 ,{STR0030},2) //"Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : " //". Verifique a integridade do dicionario e da tabela."  // "Continuar"
				cTexto += STR0019 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX
			IncProc("Atualizando Dados da Tabela  GD4")
	   	   	cTexto +=	FS_Dados()
	   		IncProc("Atualizando Dados da Tabela GBH")
	   	   	cTexto +=	FS_AtuVid()
       		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza a base de dados (BBL)³ 
			//³por Filial Selecionada         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Ajustando Tabela BBL...")
			cTexto += PLSAtuBBL()


		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI

	If lOpen

		cTexto 				:= STR0020 + CHR(13) + CHR(10) + cTexto //"Log da atualizacao "

		If !lSel
			cTexto+= STR0026//"Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)

		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE STR0021+" ["+cFnc+"]"+ STR0022  From 3,0 to 340,417 PIXEL  //"Atualizador   Atualizacao concluida."
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue()}
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER

	EndIf

EndIf
Return(Nil)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun??o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri??o ³ Efetua a abertura do SM0 exclusivo                         ³±±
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
	Aviso( STR0017, STR0023, { "Ok" }, 2 ) //Atenção , "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf

Return( lOpen )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun?ao    ³ GeraSX2  ³ Autor ³ Saude                 ³ Data ³04/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri?ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GeraSX2()
Local aArea 		:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

AADD(aRegs,{"BOA"," ","BOA990"	,"Programas de Saúde"			 ,"Programas de Saúde"			  ,"Programas de Saúde"				,"","E","E","E",00,"","BOA_FILIAL+BOA_CODPRO"						,"S",33,""})
AADD(aRegs,{"BOB"," ","BOB990"	,"Classificação de Risco"		 ,"Classificação de Risco"		  ,"Classificação de Risco"	  		,"","E","E","E",00,"","BOB_FILIAL+BOB_CODPRO+BOB_ITEM"				,"S",33,""})
AADD(aRegs,{"BOC"," ","BOC990"	,"Regras Elegibilidade"	 		 ,"Regras Elegibilidade"	  	  ,"Regras Elegibilidade"		    ,"","E","E","E",00,"","BOC_FILIAL+BOC_CODPRO+BOC_REGRA"				,"S",33,""})
AADD(aRegs,{"BOD"," ","BOD990"	,"Procedimentos x Programas"	 ,"Procedimentos x Programas"	  ,"Procedimentos x Programas"		,"","E","E","E",00,"","BOD_FILIAL+BOD_CODPRO+BOD_ITEM+BOD_PROCED"	,"S",33,""})
AADD(aRegs,{"BOE"," ","BOE990"	,"Tratamento não medicamentoso"	 ,"Tratamento não medicamentoso"  ,"Tratamento não medicamentoso"	,"","E","E","E",00,"","BOE_FILIAL+BOE_CODPRO+BOE_ITEM+BOE_TRATAM"	,"S",33,""})
AADD(aRegs,{"BOF"," ","BOF990"	,"Tratamento medicamentoso"		 ,"Tratamento medicamentoso"	  ,"Tratamento medicamentoso"		,"","E","E","E",00,"","BOF_FILIAL+BOF_CODPRO+BOF_ITEM+BOF_CODMED"	,"S",33,""})
AADD(aRegs,{"BOG"," ","BOG990"	,"Campanhas e Eventos"			 ,"Campanhas e Eventos"			  ,"Campanhas e Eventos"			,"","E","E","E",00,"","BOG_FILIAL+BOG_CODPRO+BOG_ITEM+BOG_CODCAM"	,"S",33,""})
AADD(aRegs,{"BOH"," ","BOH990"	,"Sinalizadores X Programa"		 ,"Sinalizadores X Programa"	  ,"Sinalizadores X Programa"		,"","E","E","E",00,"","BOH_FILIAL+BOH_CODPRO+BOH_ITEM+BOH_CODSIN"	,"S",33,""})
AADD(aRegs,{"BOI"," ","BOI990"	,"Indicadores X Programa"		 ,"Indicadores X Programa"		  ,"Indicadores X Programa"			,"","E","E","E",00,"","BOI_FILIAL+BOI_CODPRO+BOI_ITEM+BOI_CODIND"	,"S",33,""})
AADD(aRegs,{"BOM"," ","BOM990"	,"Elegiveis ao programa"		,"Elegiveis ao programa"		  ,"Elegiveis ao programa"			,"","E","E","E",00,"","BOM_FILIAL+BOM_NROSEQ","S",33,""})
AADD(aRegs,{"BOJ"," ","BOJ990"	,"Sinalizadores"				 ,"Sinalizadores"				  ,"Sinalizadores"					,"","E","E","E",00,"","BOJ_FILIAL+BOJ_CODSIN"						,"S",33,""})
aAdd(aRegs,{'BON'," ",'BON990'  ,'Princípios Ativos X Interações','Princípios Ativos X Interações','Princípios Ativos X Interações' ,"","E","E","E",00,"","BON_FILIAL+BON_CODIGO"						,"S",33,""})
aAdd(aRegs,{'BOO'," ",'BOO990'  ,'Interação Negativa'			 ,'Interação Negativa'			  ,'Interação Negativa' 			,"","E","E","E",00,"","BOO_FILIAL+BOO_CODIGO+BOO_ITEM"				,"S",33,""})
aAdd(aRegs,{'BOP'," ",'BOP990'  ,'Config Regras de Elegibilidade','Config Regras de Elegibilidade','Config Regras de Elegibilidade' ,"","E","E","E",00,"","BOP_FILIAL+BOP_ITEREG+BOP_ITECND"			,"S",33,""})
AADD(aRegs,{"BOS"," ","BOS990"	,"Cadastro de Alertas"			 ,"Cadastro de Alertas" 		  ,"Cadastro de Alertas"			,"","E","E","E",00,"","BOS_FILIAL+BOS_NROSEQ"						,"S",33,""})
AADD(aRegs,{"BOQ"," ","BOQ990"	,"Planejamento Programa Paciente","Planejamento Programa Paciente","Planejamento Programa Paciente"," ","E","E","E",00,"","BOQ_FILIAL+BOQ_ELEGIB+BOQ_ITEM" 			,"S",33,""})
AADD(aRegs,{"BOT"," ","BOT990"	,"Contato Telefonico"			 ,"Contato Telefonico"			  ,"Contato Telefonico"			    ,"","E","E","E",00,"","BOT_FILIAL+BOT_MATVID+DTOS(BOT_DATA)+BOT_HORA+BOT_TELEFO","S",33,"","",""})
AADD(aRegs,{"BOU"," ","BOU990"	,"Cadastro de Email´s"			 ,"Cadastro de Email´s"			  ,"Cadastro de Email´s"		    ,"","E","E","E",00,"","BOU_FILIAL+BOU_CODSIN+BOU_EMAIL","S",33,"","",""})
AADD(aRegs,{"BOV"," ","BOV990"	,"Evolução do Relatorio"		 ,"Evolução do Relatorio"		  ,"Evolução do Relatorio"	  		,"","E","E","E",00,"","BOV_FILIAL+BOV_CODPRO+BOV_ITEM+BOV_CODPER"				,"S",33,""})
AADD(aRegs,{"BOY"," ","BOY990"	,"Meta por Procedimento"		 ,"Meta por Procedimento"		  ,"Meta por Procedimento"			,"","E","E","E",00,"","BOY_FILIAL+BOY_CODPRO+BOY_META+BOY_CONPAD"						,"S",33,""})
dbSelectArea("SX2")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	dbSetOrder(1)
	lInclui := !DbSeek(aRegs[i, 1])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX2", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

RestArea(aArea)
Return('SX2 : ' + cTexto  + CHR(13) + CHR(10))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun?ao    ³ GeraSX3  ³ Autor ³ MICROSIGA             ³ Data ³26/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri?ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GeraSX3()
Local aArea		:= GetArea()
Local i      	:= 0
Local j      	:= 0
Local aHelp		:= {}
Local aHelpE	:= {}
Local aHelpI	:= {}
Local cHelp		:= ''
Local aRegs  	:= {}
Local cTexto 	:= ''
Local lInclui	:= .F.

aRegs  := {}
//Programas de Saúde
//		  ARQUIVO ORDEM	CAMPO      TIPO  TAMANHO     DECIMAL TITULO,								     	DESCRIC			                                                               	      	PICTURE   	VALID	        USADO		    	RELACAO	   													 	 F3		NIVEL RESERV	CHECK	TRIGGER PROPRI  BROWSE 	VISUAL	CONTEXT		OBRIGAT VLDUSER	CBOX 		  						CBOXSPA			   					CBOXENG 							PICTVAR WHEN 			INIBRW GRPSXG  FOLDER 	PYME 	CONDSQL CHKSQL 	IDXSRV 	ORTOGRA, IDXFLD 	TELA    AGRUP
AADD(aRegs,{"BOA","01","BOA_FILIAL","C",FWSizeFilial(),	00,"Filial"			,"Sucursal"		,"Branch"		,"Filial do Sistema"		,"Sucursal del Sistema"			,"System Branch"			,""   	 ,""				,""				  ,""																,""		 ,01,"þÀ"		,""		,""		,""		,"N"	,"V"	,"" 		,""		,""		,""									,""									,""									,""		,""	   			,""		,"033"	,""		,"S"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOA","02","BOA_CODPRO","C",06,				00,"Cod Programa"	,"Cod Programa"	,"Cod Programa"	,"Cod. Programa de Saude"	,"Cod. programa de Saude"		,"Cod. programa de Saude"	,"@!" 	 ,""				,"€€€€€€€€€€€€€€","IIF(INCLUI, GETSXENUM('BOA','BOA_CODPRO',, 1),BOA->BOA_CODPRO)"	,""		 ,01,"þÀ"		,""		,""		,""		,"S"	,"V"	,"R"		,""		,""		,""									,""									,""									,""		,""	   			,""		,""		,""		,"S"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOA","03","BOA_DESPRO","C",50,				00,"Desc.Program"	,"Desc.Program"	,"Desc.Program"	,"Descrição do Programa"	,"Descrição do Programa"		,"Descrição do Programa"	,"@!" 	 ,""				,"€€€€€€€€€€€€€€",""																,""		 ,01,"ÿÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,""									,""									,""									,""		,""	   			,""		,""		,""		,"S"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOA","04","BOA_OBJPRO","M",10,				00,"Objetivo"		,"Objetivo"		,"Objetivo"		,"Objetivo do Programa"		,"Objetivo do Programa"			,"Objetivo do Programa"		,"@!" 	 ,""				,"€€€€€€€€€€€€€€",""																,""		 ,01,"þÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,""									,""									,""									,""		,""	   			,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOA","05","BOA_DATINI","D",08,				00,"Data Inicio"	,"Data Inicio "	,"Data Inicio"	,"Data Inicio do Programa"	,"Data Inicio do Programa"		,"Data inicio do Programa"	,"" 	 ,""				,"€€€€€€€€€€€€€€",""																,""		 ,01,"þÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,""									,""									,""									,""		,"PlsVldWhen()"	,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOA","06","BOA_DATFIM","D",08,				00,"Data Fim"		,"Data Fim"		,"Data Fim"		,"Data Fim do Programa"		,"Data Fim do Programa"			,"Data fim do Programa"		,"" 	 ,""				,"€€€€€€€€€€€€€€",""																,""		 ,01,"þÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,""									,""									,""									,""		,"PlsVldWhen()"	,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOA","07","BOA_DURACA","C",01,				00,"Duração"		,"Duração"	   	,"Duração"	    ,"Duração do Programa"		,"Duração do programa"			,"Duração do Programa"		,"@!" 	 ,""				,"€€€€€€€€€€€€€€","'0'"														   		,""		 ,01,"þÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,"0=Dia;1=Semana;2=Mes;3=Ano"		,"0=Dia;1=Semana;2=Mes;3=Ano"  		,"0=Dia;1=Semana;2=Mes;3=Ano"  		,""		,"PlsVldWhen()"	,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOA","08","BOA_CTRDUR","N",03,				00,"Periodo"		,"Periodo"		,"Periodo"		,"Medida de Tempo/Duração"	,"Medida de Tempo/Duração"		,"Medida de Tempo/Duração"	,"@E 999",""				,"€€€€€€€€€€€€€€","0"														   		,""		 ,01,"þÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,""									,""									,""									,""		,""				,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOA","09","BOA_ALTAUT","C",01,				00,"Alta Automat"	,"Alta Automat"	,"Alta Automat"	,"Alta Automatica do Progam","Alta automatica no progam"	,"Alta automatica no progam","@!" 	 ,"Pertence('01')"	,"€€€€€€€€€€€€€€","'1'"														   		,""		 ,01,"þÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,"0=Não;1=Sim"						,"0=Não;1=Sim"						,"0=Não;1=Sim"						,""		,""	   			,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOA","10","BOA_INDPRI","C",06,				00,"Indic. Princ"	,"Indic. Princ"	,"Indic. Princ"	,"Cod Indicador Principal"	,"Cod Indicador Principal"		,"Cod Indicador Principal"	,"@!" 	 ,"PlsPro01Vld()"	,"€€€€€€€€€€€€€€",""																,"GTAPRO"	 ,01,"þÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,""									,""									,""									,""		,""	   			,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOA","11","BOA_INDIND","C",06,				00,"Indic. Indiv"	,"Indic. Indiv"	,"Indic. Indiv"	,"Cod Indicador Individual"	,"Cod Indicador Individual"		,"Cod Indicador Individual"	,"@!" 	 ,"PlsPro01Vld()"	,"€€€€€€€€€€€€€€",""																,"GTAPRO"	 ,01,"þÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,""									,""									,""									,""		,""	   			,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOA","12","BOA_ATIVO ","C",01,				00,"Ativo"			,"Ativo"		,"Ativo"		,"Programa Ativo"			,"Programa Ativo"				,"Programa Ativo"			,"@!" 	 ,"Pertence('01')"	,"€€€€€€€€€€€€€€","'1'"																,""		 ,01,"þÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,"0=Não;1=Sim"						,"0=Não;1=Sim"						,"0=Não;1=Sim"						,""		,""	   			,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOA","13","BOA_BITMAP","C",08,				00,"Logo Program"	,"Logo Program"	,"Logo Program"	,"Logotipo do Programa"		,"Logotipo do programa"			,"Logotipo do programa"		,"@!" 	 ,""				,"€€€€€€€€€€€€€€",""																,""		 ,01,"þÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,""									,""									,""									,""		,""	   			,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOA","14","BOA_IDMARK","C",01,				00,"Id. Selecao"	,"Id. Selecc."	,"Sel. ID"		,"Identificador de Selecao"	,"Identif.  de Seleccion"		,"Selection ID"				,""   	 ,""				,""				 ,""																,""		 ,01,"þA"		,""		,""		,"" 	,"N"	,"V"	,"R"		,""		,""		,""									,""									,""									,""		,""	   			,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOA","15","BOA_QRYELE","M",10,				00,"Query de Eleg"  ,"Query de Eleg","Query de Eleg","Query de Eleg.do Programa","Query de Eleg.do Programa"	,"Query de Eleg.do Programa","@!" 	 ,""				,"€€€€€€€€€€€€€€€",""																,""		 ,01,"þÀ"		,""		,""		,""		,"N"	,"V"	,"R"		,""		,""		,""									,""									,""									,""		,""	   			,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOA","16","BOA_META  ","N",03,				00,"Meta de Cons"   ,"Meta de Cons"	,"Meta de Cons" ,"Meta de Consultas"		,"Meta de Consultas"			,"Meta de Consultas"		,"@E 999",""				,"€€€€€€€€€€€€€€",""																,""		 ,01,"þÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,""									,""									,""									,""		,""	   			,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOA","17","BOA_CONPAD","C",16,				00,"Cons. Padrao"	,"Cons. Padrao"	,"Cons. Padrao" ,"Consulta Padrao"			,"Consulta Padrao"				,"Consulta Padrao"			,"@!" 	 ,"PlsPro01Vld()"		,"€€€€€€€€€€€€€€",""																,"BR8PRO",01,"þÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,""									,""									,""									,""		,""	   			,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "BOA_FILIAL"
aHelp := { "Indica a filial do sistema."}
cHelp := "BOA_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOA_CODPRO"
aHelp := { "Indica o codigo do programa saude."}
cHelp := "BOA_CODPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOA_DESPRO"
aHelp := { "Informe a descrição do ",;
			"Programa de Saúde"}
cHelp := "BOA_DESPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOA_OBJPRO"
aHelp := { "Informe o objetivo do ",;
			"Programa de Saúde"}
cHelp := "BOA_OBJPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOA_DATINI"
aHelp := { "Informe a data de inicio do ",;
	"Programa caso seja necessário, caso ",;
	"contrário informe apenas a duração ",;
	"ao atribuir data de inicio e fim ",;
	"o programa terá inicio de acordo com a ",;
	"data dessa forma o paciente deve ser ",;
	"inscrito no seu inicio para o ",;
	"aproveitamento."}
cHelp := "BOA_DATINI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOA_DATFIM"
aHelp := { "Informe a data de fim do Programa",;
	" caso seja necessário, caso contrário",;
	" informe apenas a duração."}
cHelp := "BOA_DATFIM"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOA_DURACA"
aHelp := { "Informe o fator de tempo para o ",;
	"calculo da duração do programa, em ",;
	"seguida informe o valor do tempo, ex.: " ,;
	"Duração = Mes, Periodo = 1 (1 mês)"}
cHelp := "BOA_DURACA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOA_CTRDUR"
aHelp := { "Informe o tempo para o calculo ",;
	" da duração do programa, de acordo",;
	" com o fator atribuido (Mês,Ano e Dia)" ,;
	" O sistema ira calcular a duração a partir" ,;
	" da inscrição do paciente no mesmo."}
cHelp := "BOA_CTRDUR"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOA_ALTAUT"
aHelp := { "Informe se será dada alta automatica ",;
	" aos pacientes após o termino do programa"}
cHelp := "BOA_ALTAUT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOA_INDPRI"
aHelp := { "Informe se o programa terá um gráfico ",;
	" principal de acompanhamento na tela de",;
	" movimentação."}
cHelp := "BOA_INDPRI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOA_INDIND"
aHelp := { "Informe se o programa terá um gráfico ",;
	" individual de acompanhamento do paciente",;
	" na tela do prontuário e/ou movimentação."}
cHelp := "BOA_INDIND"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOA_ATIVO"
aHelp := { "Informe se o programa esta ativo ",;
	" ou desativo, ao desativar um programa",;
	" certifique-se que o mesmo não esta ",;
	" em andamento com pacientes inscritos."}
cHelp := "BOA_ATIVO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOA_BITMAP"
aHelp := { "Informe se o programa possui ",;
	"um logotipo."}
cHelp := "BOA_BITMAP"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOA_IDMARK"
aHelp := { "Identificador de Selecao."}
cHelp := "BOA_IDMARK"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOA_QRYELE"
aHelp := { "Query de Elegibilidade.do Programa."}
cHelp := "BOA_QRYELE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOA_META"
aHelp := { "Define a Meta de Consultas para",; 
	"o Programa."}
cHelp := "BOA_META"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOA_CONPAD"
aHelp := { "Informe o procedimento padrão.",;
	"do Programa"}
cHelp := "BOA_CONPAD"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}
//Classificação de Risco
AADD(aRegs,{"BOB","01","BOB_FILIAL","C",FWSizeFilial()	,00,"Filial"			,"Sucursal"		,"Branch"			,"Filial do Sistema"		,"Suc. del sistema"			,"System branch"				,""		,"",""					,"",""		,01,""  ,"","","","N","A","R","" ,"","","","","","","","033","","N","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOB","02","BOB_CODPRO","C",06				,00,"Cod Programa"		,"Cod Programa"	,"Cod Programa"		,"Cod. programa de Saude"	,"Cod. programa de Saude"	,"Cod. programa de Saude"		,"@!"	,"","€€€€€€€€€€€€€€€"	,"M->BOA_CODPRO",""		,01,"þÀ","","","","S","V","R","" ,"","","","","","","",""	,"","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOB","03","BOB_ITEM"  ,"C",03				,00,"Item Risco"		,"Item Risco"	,"Item Risco"		,"Item do Risco"			,"Item do Risco"			,"Item do Risco"			  	,"@!"	,"","€€€€€€€€€€€€€€"	,"",""		,01,"þÀ","","","","S","V","R","" ,"","","","","","","",""	,"","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOB","04","BOB_GRAU"  ,"C",02				,00,"Grau Risco"		,"Grau Risco"	,"Grau Risco"		,"Valor Ascend. Grau Risco"	,"Valor Ascend. Grau Risco"	,"Valor Ascend. Grau Risco"		,"99"	,"PlsPro01Vld()","€€€€€€€€€€€€€€"	,"",""		,01,"ÿÀ","","","","S","A","R","" ,"","","","","","","",""   ,"","N","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOB","05","BOB_RISCO" ,"C",50				,00,"Class. Risco"		,"Class. Risco"	,"Class. Risco"		,"Descricão Class. do Risco","Descricão Class. do Risco","Descricão Class. do Risco"	,""		,"","€€€€€€€€€€€€€€"	,"",""		,01,"ÿÀ","","","","S","A","R","" ,"","","","","","","",""	,"","N","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOB","06","BOB_IDMARK","C",01              ,00,"Id. Selecao"	    ,"Id. Selecc."	,"Sel. ID"		    ,"Identificador de Selecao"	,"Identif.  de Seleccion"	,"Selection ID"				    ,""   	,"",""				    ,"",""		,01,"þA","","","","N","V","R","" ,"","","","","","","",""	,"","N","","","N","N","N","","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "BOB_FILIAL"
aHelp := { "Indica a filial do sistema."}
cHelp := "BOB_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOB_CODPRO"
aHelp := { "Indica o codigo do programa saude."}
cHelp := "BOB_CODPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOB_ITEM"
aHelp := { "Indica o item da Classifição de Risco."}
cHelp := "BOB_ITEM"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOB_GRAU"
aHelp := { "Informe o grau do risco, levando em ",;
	" consideração que o valor menor entende-se",;
	" que o risco é menor. ",;
	" (Ex.: Grau 01=Risco minimo)"}
cHelp := "BOB_GRAU"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOB_RISCO"
aHelp := { "Informe a descrição da classificação",;
	" do risco.",;
	" (Ex.: Risco Habitual)"}
cHelp := "BOB_RISCO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "BOB_IDMARK"
aHelp := { "Identificador de Selecao."}
cHelp := "BOB_IDMARK"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}
//Programas x Elegibilidade
AADD(aRegs,{"BOC","01","BOC_FILIAL","C",FWSizeFilial(),	00,	"Filial"			,"Sucursal"	   		,"Branch"	   		,"Filial do Sistema"			,"Sucursal del Sistema"	  		,"System Branch"			,""	  ,""				,""					,""		,""			,01,"þA","","","","" ,"" ,"" ,"","","",""																		,""																			,""																			,"","","033","","S","","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOC","02","BOC_CODPRO","C",06,				00,	"Cod Programa"		,"Cod Programa"		,"Cod Programa"		,"Cod. Programa de Saude"  		,"Cod. programa de Saude" 		,"Cod. programa de Saude"	,"@!" ,""				,"€€€€€€€€€€€€€€€"	,""		,""			,01,"þÀ","","","","S","V","R","","",""																			,""																			,""																			,"","",""	,"","","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOC","03","BOC_REGRA ","C",06,				00,	"Codigo Regra"	  	,"Codigo Regra"		,"Codigo Regra"		,"Cod Sequencail da Regra"		,"Cod Sequencail da Regra"		,"Cod Sequencail da Regra"	,"@!" ,""				,"€€€€€€€€€€€€€€ "	,"GETSXENUM('BOC','BOC_REGRA')"		,""			,01,"þÀ","","","","S","V","R","","",""																			,""																			,""																			,"","",""	,"","","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOC","04","BOC_DREGRA","C",100,			00,	"Desc. Regra"		,"Desc. Regra"		,"Desc. Regra"		,"Descricao da Regra"			,"Descricao da Regra"			,"Descricao da Regra"		,""   ,""				,"€€€€€€€€€€€€€€ "	,""		,""			,01,"þÀ","","","","S","A","R","","","","","","","","","","","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOC","05","BOC_RISCO ","C",02,				00, "Class. Risco" 		,"Class. Risco"		,"Class. Risco"		,"Grau da Class. do Risco"  	,"Grau da Class. do Risco" 	 	,"Grau da Class. do Risco"  ,"99" ,"PlsPro01Vld()"	,"€€€€€€€€€€€€€€ "	,""		,"BOBRIS"	,01,"ÿÀ","","","","S","A","R","","",""	,"","","","","","","","N","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOC","06","BOC_IDMARK","C",01              ,00,"Id. Selecao"	    ,"Id. Selecc."		,"Sel. ID"		    ,"Identificador de Selecao"		,"Identif.  de Seleccion"		,"Selection ID"			    ,""   					,""					,""	    ,""	,""		,01,"þA","","","","N","V","R","" ,"","","","","","","",""	,"","N","","","N","N","N","","N","N","N"})
//AADD(aRegs,{"BOC","09","BOC_QUERY ","M",10,				00,"Pesquisa(Qry)" 		,"Pesquisa(Qry)"	,"Pesquisa(Qry)"	,"Pesquisa (Query)		"  		,"Pesquisa (Query)		"  		,"Pesquisa (Query)		"	,"@!" ,""				,"€€€€€€€€€€€€€€"	,""		,""			,01,"þÀ","","","","S","A","R","","","","","","","PlsVldWhen()","",""	,"","S","","","N","N","N","","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "BOC_FILIAL"
aHelp := { "Indica a filial do sistema."}
cHelp := "BOC_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOC_CODPRO"
aHelp := { "Indica o codigo do programa saude."}
cHelp := "BOC_CODPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOC_REGRA"
aHelp := { " Indica o Codigo Sequencail da Regra ",;
			"de Elegibilidade."}
cHelp := "BOC_REGRA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOC_DREGRA"
aHelp := { "Informa a Descricao da Regra."}
cHelp := "BOC_DREGRA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 

//HELP - "BOC_RISCO"
aHelp := { " Informe a qual risco o paciente ",;
			"estara caso o mesmo atenda ",;
			"a essa condição. "}
cHelp := "BOC_RISCO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOC_IDMARK"
aHelp := { "Identificador de Selecao."}
cHelp := "BOC_IDMARK"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BOP - ITENS DA REGRA DE ELEGIBILIDADE
aRegs  := {}
//Programas x Elegibilidade

AADD(aRegs,{"BOP","01","BOP_FILIAL","C",FWSizeFilial(),	00,	"Filial"			,"Sucursal"	   		,"Branch"	   		,"Filial do Sistema"			,"Sucursal del Sistema"	  		,"System Branch"			,""	  ,""				,""					,""		,""			,01,"þA","","","","" ,"" ,"" ,"","","",""																		,""																			,""																			,"","","033","","S","","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOP","02","BOP_ITEREG","C",06,				00,	"Codigo Regra"	  	,"Codigo Regra"		,"Codigo Regra"		,"Cod Sequencail da Regra"		,"Cod Sequencail da Regra"		,"Cod Sequencail da Regra"	,"@!" ,""				,"€€€€€€€€€€€€€€ "	,""		,""			,01,"þÀ","","","","S","V","R","","",""																			,""																			,""																			,"","",""	,"","","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOP","03","BOP_ITECND","C",03,				00,	"Item Seq."	   		,"Item Seq."		,"Item Seq."		,"Item sequencial"		   		,"Item sequencial"		   		,"Item sequencial"			,"@!" ,""				,"€€€€€€€€€€€€€€ "	,""		,""			,01,"þÀ","","","","S","V","R","","",""																			,""																			,""																			,"","",""	,"","","S","","","N","N","N","","N","N","N"})
//AADD(aRegs,{"BOP","03","BOP_ITECND","C",03,				00,	"Item Cond."		,"Item Cond."		,"Item Cond."		,"Item da Condição"		   		,"Item da Condição"		  		,"Item da Condição"			,"999",""				,"€€€€€€€€€€€€€€ "	,""		,""			,01,"ÿÀ","","","","S","A","R","","",""																			,""																			,""																			,"","",""	,"","","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOP","04","BOP_TIPELE","C",01,				00,	"Tipo Eleg."		,"Tipo Eleg."		,"Tipo Eleg."		,"Tipo de Elegibilidade"		,"Tipo de Elegibilidade"		,"Tipo de Elegibilidade"	,"@!" ,"PlsPro01Vld()"	,"€€€€€€€€€€€€€€ "	,"'0'"	,""			,01,"ÿÀ","","","","S","A","R","","","0=Perguntas;1=Campos;2=Procedimento;3=Pontuação;4=Diagnostico;5=Pesquisa"	,"0=Perguntas;1=Campos;2=Procedimento;3=Pontuação;4=Diagnostico;5=Pesquisa"	,"0=Perguntas;1=Campos;2=Procedimento;3=Pontuação;4=Diagnostico;5=Pesquisa"	,"","",""	,"","","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOP","05","BOP_DADO  ","C",18,				00,	"Dado Busca"		,"Dado Busca"		,"Dado Busca"		,"Dado de Busca"				,"Dado de Busca"				,"Dado de Busca"			,"@!" ,"PlsProBOP()"		,"€€€€€€€€€€€€€€ "	,""		,"BOCELE"	,01,"þÀ","","","","S","A","R","","","","","","","PlsVldWhen()",""	,"","","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOP","06","BOP_CONDIC","C",150,				00,	"Condic Bus"		,"Condic Bus"		,"Condic Bus"		,"Condicao da Busca"			,"Condicao da Busca"			,"Condicao da Busca"		,""   ,""				,"€€€€€€€€€€€€€€ "	,""		,""			,01,"þÀ","","","","S","V","R","","","","","","","PlsVldWhen()","","","","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOP","07","BOP_STXCND","C",150,				00,	"Sintaxe Cond."		,"Sintaxe Cond."	,"Sintaxe Cond."	,"Sintaxe Condicao de Busca"	,"Sintaxe Condicao de Busca"	,"Sintaxe Condicao de Busca",""   ,""				,"€€€€€€€€€€€€€€ "	,""		,""			,01,"þÀ","","","","S","V","R","","","","","","","","","","","S","","","N","N","N","","N","N","N"})


dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i        

//HELP - "BOP_FILIAL"
aHelp := { "Indica a filial do sistema."}
cHelp := "BOP_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)   

//HELP - "BOP_ITEREG"
aHelp := { "Indica o Codigo sequencial da ",;
			"Regra de Elegibilidade."}
cHelp := "BOP_ITEREG"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOP_ITECND"
aHelp := { "Indica o Item sequencial Regra ",;
			"de Elegibilidade."}
cHelp := "BOP_ITECND"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOP_TIPELE"                             
aHelp := { "Informe o tipo da busca da ",;
	"elegibilidade ",;
	"Este valor atribuirá qual a maneira de ",;
	"busca ao dado para atender a condição. ",;
	"Obs. O tipo Pesquisa, devera ser configurada ",;
	"uma query(conjunto de expressões na busca ao ",;
	"banco de dados), e no retorno deverá possuir ",;
	"o campo BTS_MATVID que indica a vida que ",;
	"sera inserida como elegivel."}
cHelp := "BOP_TIPELE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOP_DADO"
aHelp := { "Informe o dado da busca da ",;
			"elegibilidade.",;
			" Este será o valor de busca para o ",;
			"tipo selecionado anteriormente. "}
cHelp := "BOP_DADO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOP_CONDIC"
aHelp := { "Descrição e expressão da condição ",;
	" configurada para a busca do dado. "}
cHelp := "BOP_CONDIC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)    

//HELP - "BOP_STXCND"
aHelp := { "Indica a Sintaxe Condicao de Busca."}
cHelp := "BOP_STXCND"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


aRegs  := {}
//		  ARQUIVO  ORDEM  CAMPO      TIPO  TAMANHO     DECIMAL	TITULO									     	DESCRIC			                                                               	      		PICTURE   				VALID    							USADO				RELACAO	F3			NIVEL  RESERV CHECK	TRIGGER PROPRI  BROWSE 	VISUAL CONTEXT	OBRIGAT VLDUSER	CBOX 				   						CBOXSPA				   			 			CBOXENG 	       			   			PICTVAR WHEN 			INIBRW GRPSXG  FOLDER 	PYME 	CONDSQL CHKSQL 	IDXSRV 	ORTOGRA, IDXFLD 	TELA    AGRUP
//Procedimentos x Programas
AADD(aRegs,{"BOD","01"	,"BOD_FILIAL","C",FWSizeFilial(),	00,"Filial"	  	 ,"Sucursal"	,"Branch"		,"Filial do Sistema"			,"Sucursal del Sistema"	 		,"System Branch"				,""						,""									,""				 	,""		,""		 	,01		,"þA"	,"",""		,""		,"" 	,"" 	,"" 	,""		,""		,""					   						,""					 			  			,""					 			 			,"",""				,""		,"033",""		,"S"	,""		,""		,"N"	,"N"	,"N"		,""		,""})
AADD(aRegs,{"BOD","02"	,"BOD_CODPRO","C",06, 		    	00,"Cod Programa","Cod Programa","Cod Programa"	,"Cod. Programa de Saude"		,"Cod. Programa de Saude"	 	,"Cod. Programa de Saude"		,"@!"					,""									,"€€€€€€€€€€€€€€€"	,""		,""		 	,01		,"þÀ"	,"",""		,""		,"S"	,"V"	,"R"	,""		,""		,""					   						,""					  			  			,""					  			  			,"",""				,""		,""	  ,""		,"S"	,""		,""		,"N"	,"N"	,"N"		,""		,""})
AADD(aRegs,{"BOD","03"	,"BOD_ITEM  ","C",03,				00,"Item Planj." ,"Item Planj." ,"Item Planj."	,"Item Planej. Procedimento"	,"Item Planej. Procedimento"	,"Item Planej. Procedimento"	,"@!"					,""									,"€€€€€€€€€€€€€€" 	,""		,""		 	,01		,"þÀ"	,"",""		,""		,"S"	,"V"	,"R"	,""		,""		,""											,""  				  			  			,""					   			  			,"",""				,""		,""	  ,""		,"S"	,""		,""		,"N"	,"N"	,"N"		,""		,""})
AADD(aRegs,{"BOD","04"	,"BOD_CODTAB","C",02				,00,"Tab. Padrao ","Tab. Padrao ","Tab. Padrao ","Codigo Tabela Padrao     ","Codigo Tabela Padrao     ","Codigo Tabela Padrao     ","@!  ","Vazio() .Or. (BR4->(ExistCpo('BR4',M->BOD_CODTAB,1)))                                                                           ","€€€€€€€€€€€€€€ ","","PESPRO",01,"ÿÀ"," "," "," ","S","A","R"," "," ","    ","  ","   ","                    "," ","                                                                                ","   "," ","S"," "," ","N","N","N","               ","   ","N","N","N"})
AADD(aRegs,{"BOD","05"	,"BOD_PROCED","C",16				,00,"Cod.Proced. ","Cod.Proced. ","Cod.Proced. ","Codigo do Procedimento   ","Codigo do Procedimento   ","Codigo do Procedimento   ","@R 9999999999999999                          "," ","€€€€€€€€€€€€€€ ","","",01,"ÿÀ"," ","S"," ","S","V","R"," "," "," "," "," ","                    ","                                               ","                                                                                ","   "," ","S"," "," ","N","N","N","               ","   ","N","N","N"})
AADD(aRegs,{"BOD","06"	,"BOD_DESPRO","C",230,				00,"Descrição" 	 ,"Descrição" 	,"Descrição"	,"Descrição do Procedimento"	,"Descrição do Procedimento" 	,"Descrição do Procedimento"	,"@!"					,""									,"€€€€€€€€€€€€€€" 	,"If(INCLUI,'',POSICIONE('BR8',8,XFILIAL('BR8')+BOD->BOD_PROCED,'BR8_DESCRI'))"		,""			,01		,"þÀ"	,"",""		,""		,"S"	,"V"	,"V"	,""		,""		,""	   				   						,""  				  			   			,""			   		   			  			,"",""	,"POSICIONE('BR8',8,XFILIAL('BR8')+BOD->BOD_PROCED,'BR8_DESCRI')"		,""	  ,""		,"S"	,""		,""		,"N"	,"N"	,"N"		,""		,""})
AADD(aRegs,{"BOD","07"	,"BOD_RISCO ","C",02,           	00,"Class. Risco","Class. Risco","Class. Risco"	,"Grau da Class. do Risco"		,"Grau da Class. do Risco" 		,"Grau da Class. do Risco"		,"99"	  				,"PlsPro01Vld() .And. VldAltBod()"	,"€€€€€€€€€€€€€€" 	,""		,"BOBRIS"	,01		,"ÿÀ"	,"",""		,""		,"S"	,"A"	,"R"	,""		,""		,""	   				   						,""					   			   			,""					   			   			,"",""				,""		,""	  ,""		,"S"	,""		,""		,"N"	,"N"	,"N"		,""		,""})
//AADD(aRegs,{"BOD","08"	,"BOD_MONITO","C",01,				00,"Monitorament","Monitorament","Monitorament"	,"Monitoramento Proc/Consul"	,"Monitoramento Proc/Consul"	,"Monitoramento Proc/Consul"	,"@!"	   				,""									,"€€€€€€€€€€€€€€" 	,""		,""		 	,01		,"þÀ"	,"",""		,""		,"S"	,"A"	,"R"	,""		,""		,"0=Sim;1=Não"								,"0=Sim;1=Não"		   			   			,"0=Sim;1=Não"					   			,"",""				,""		,""	  ,""		,"S"	,""		,""		,"N"	,"N"	,"N"		,""		,""})
AADD(aRegs,{"BOD","08"	,"BOD_FATGER","C",01,				00,"Fator Gerac.","Fator Gerac.","Fator Gerac."	,"Fator de Geração         "	,"Fator de Geração         "	,"Fator de Geração         "	,"@!"  	 				,"PlsPro01Vld() .And. VldAltBod()"	,"€€€€€€€€€€€€€€" 	,"'0'"	,""		 	,01		,"þÀ"	,"",""		,""		,"S"	,"A"	,"R"	,"€"	,""		,"0=Por Contagem;1=Por Período"				,"0=Por Contagem;1=Por Período"				,"0=Por Contagem;1=Por Período"				,"",""				,""		,""	  ,""		,"S"	,""		,""		,"N"	,"N"	,"N"		,""		,""})
AADD(aRegs,{"BOD","09"	,"BOD_PERIOD","N",03,				00,"Periodo"	 ,"Periodo"		,"Periodo"		,"Periodicidade do Programa"	,"Periodicidade do Programa"	,"Periodicidade do Programa"	,"@E 999"  				,"VldAltBod()"						,"€€€€€€€€€€€€€€" 	,""		,""		 	,01		,"þÀ"	,"","S"		,""		,"S"	,"A"	,"R"	,""		,""		,""											,""											,""											,"","PlsVldWhen()"	,""		,""	  ,""		,"S"	,""		,""		,"N"	,"N"	,"N"		,""		,""})
AADD(aRegs,{"BOD","10"	,"BOD_DURACA","C",01,				00,"Duracao"	 ,"Duracao"		,"Duracao"		,"Duracao Exame/Procediment"	,"Duracao Exame/Procediment"	,"Duracao Exame/Procediment"	,"@!"  	 				,"PlsPro01Vld() .And. VldAltBod()"	,"€€€€€€€€€€€€€€" 	,""		,""		 	,01		,"þÀ"	,"",""		,""		,"S"	,"A"	,"R"	,""		,""		,"0=Durante Programa;1=Dias;2=Semana;3=Mes;4=Ano","0=Durante Programa;1=Dias;2=Semana;3=Mes;4=Ano","0=Durante Programa;1=Dias;2=Semana;3=Mes;4=Ano","","PlsVldWhen()"	,""		,""	  ,""		,"S"	,""		,""		,"N"	,"N"	,"N"		,""		,""})
AADD(aRegs,{"BOD","11"	,"BOD_PREAGE","C",01,           	00,"Pre Agenda"  ,"Pre Agenda"  ,"Pre Agenda"	,"Pre Agendamento"				,"Pre Agendamento"				,"Pre Agendamento"				,"@!"	  				,"VldAltBod()"						,"€€€€€€€€€€€€€€" 	,""		,""		 	,01		,"ÿÀ"	,"",""		,""		,"S"	,"A"	,"R"	,""		,""		,"0=Sim;1=Não"		   						,"0=Sim;1=Não"		  			   			,"0=Sim;1=Não"		   			  			,"",""				,""		,""	  ,""		,"S"	,""		,""		,"N"	,"N"	,"N"		,""		,""})
AADD(aRegs,{"BOD","12"	,"BOD_CODDIS","C",10,	        	00,"Cod. Dispon.","Cod. Dispon.","Cod. Dispon."	,"Codigo da Disponibilidade"	,"Codigo da Disponibilidade"	,"Codigo da Disponibilidade"	,"@!"	  				,"PlsPro01Vld() .And. VldAltBod()"	,"€€€€€€€€€€€€€€" 	,""		,"GM6"		,01		,"þÀ"	,"",""		,""		,"S"	,"A"	,"R"	,""		,""		,""					   						,""					  			  			,""					  			 			,"",""				,""		,""	  ,""		,"S"	,""		,""		,"N"	,"N"	,"N"		,""		,""})
AADD(aRegs,{"BOD","13"	,"BOD_CODSIN","C",06,           	00,"Cod. Sinaliz","Cod. Sinaliz","Cod. Sinaliz"	,"Codigo do Sinalizador"		,"Codigo do Sinalizador"		,"Codigo do Sinalizador"		,"@!"	 				,"PlsPro01Vld() .And. VldAltBod()"	,"€€€€€€€€€€€€€€" 	,""		,"BOJ"	 	,01		,"þÀ"	,"",""		,""		,"S"	,"A"	,"R"	,""		,""		,""					   						,""					  			  			,""					  			 			,"",""				,""		,""	  ,""		,"S"	,""		,""		,"N"	,"N"	,"N"		,""		,""})
AADD(aRegs,{"BOD","14"	,"BOD_PERSIN","N",03,           	00,"Qtd Dias Sin","Qtd Dias Sin","Qtd Dias Sin"	,"Qtde Dias Aviso Sinaliz."	    ,"Qtde Dias Aviso Sinaliz."		,"Qtde Dias Aviso Sinaliz."		,"@E 999"  				,"VldAltBod()"						,"€€€€€€€€€€€€€€" 	,""		,""		 	,01		,"þÀ"	,"",""		,""		,"S"	,"A"	,"R"	,""		,""		,""					   						,""					 			   			,""					   			  			,"",""				,""		,""	  ,""		,"S"	,""		,""		,"N"	,"N"	,"N"		,""		,""})
AADD(aRegs,{"BOD","15"	,"BOD_DATPRO","D",08,				00,"Data Proced.","Data Proced.","Data Proced."	,"Data do Procedimento"			,"Data do Procedimento"	 		,"Data do Procedimento"			,""	   					,"VldAltBod()"						,"€€€€€€€€€€€€€€" 	,""		,""		 	,01		,"þÀ"	,"",""		,""		,"S"	,"A"	,"R"	,""		,""		,""											,""					  			   			,""								   			,"","PlsVldWhen()"	,""		,""	  ,""		,"S"	,""		,""		,"N"	,"N"	,"N"		,""		,""})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "BOD_FILIAL"
aHelp := { "Indica a filial do sistema."}
cHelp := "BOD_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOD_CODPRO"
aHelp := { "Indica o codigo do programa saude."}
cHelp := "BOD_CODPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "BOD_ITEM"
aHelp := { "Indica o item da Classifição de Risco."}
cHelp := "BOD_ITEM"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOD_CODTAB"
aHelp := { " Informe o codigo da tabela padrão",;
	" do procedimento a ser atribuido no",;
	" planejamento do programa."}
cHelp := "BOD_CODTAB"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOD_PROCED"
aHelp := { " Informe o codigo do procedimento",;
	" a ser atribuido no planejamento do programa."}
cHelp := "BOD_PROCED"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOD_DESPRO"
aHelp := { " Indica a Descricao do Procedimento."}
cHelp := "BOD_DESPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOD_RISCO"
aHelp := { " Informe a qual risco o paciente ",;
	"estara para esse procedimento fazer ",;
	"parte do planejamento."}
cHelp := "BOD_RISCO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)   

//HELP - "BOD_FATGER"                             AQUI
aHelp := { "Indica o Fator de Geração, ",;
			"por periodo ou por contagem."}
cHelp := "BOD_FATGER"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOD_PERIOD"
aHelp := { "Informe o valor da periodicidade ",;
	" para a realização do procedimento",;
	" de acordo com o fator atribuido. "}
cHelp := "BOD_PERIOD"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOD_DURACA"                             
aHelp := { "Informe o fator de tempo para o ",;
	"calculo da data de realização do ",;
	"procedimento e em seguida informe o valor " ,;
	"do tempo, ex1.: Fator Geração = Periodo ",;
	"Duração = Mes,  Periodo = 1 (1 x ao mês) ",;
	"caso seja atribuido 'Durante o programa' ",;
	"será considerado N vezes durante o programa. ",; 
	"ex2.: Fator Geração = Contagem Duração = Mes, ",;
	"Periodo = 1 (1 x Após um mês)"}
cHelp := "BOD_DURACA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOD_PREAGE"
aHelp := { "Informe se este procedimento deve ",;
	" aparecer para pré-agendamento,",;
	" no momento que for gerado horarios ",;
	" para o período em que o procedimento",;
	" estiver previsto no planejamento."}
cHelp := "BOD_PREAGE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "BOD_CODDIS"
aHelp := { "Informe o código da disponibilidade ",;
	" que será utilizada caso seja atribuido",;
	" a opção de pré agendamento."}
cHelp := "BOD_CODDIS"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOD_CODSIN"
aHelp := { "Informe o código do sinalizador ",;
	" para alerta deste planejamento caso",;
	" necessário. "}
cHelp := "BOD_CODSIN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "BOD_PERSIN"
aHelp := { "Informe a quantidade de dias antes",;
	" do procedimento ser executado para ",;
	" sinalização. "}
cHelp := "BOD_PERSIN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOD_DATPRO"
aHelp := { " Informe a data que deve ser realizado",;
	" o procedimento dentro do programa.",;
	" Caso o programa tenha data de inicio",;
	" e fim pré estabelecidos."}
cHelp := "BOD_DATPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 

/*HELP - "BOD_MONITO"                       
aHelp := { " Informe se este procedimento é para",;
	" ser realizado após fim do programa ",;
	" com intuito de monitoramento."}
cHelp := "BOD_MONITO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)*/

aRegs  := {}
//		  ARQUIVO ORDEM  CAMPO       TIPO  TAMANHO     	DECIMAL		TITULO,									     	DESCRIC			                                                               	      PICTURE   VALID	     	USADO		      RELACAO F3   NIVEL   RESERV		CHECK	TRIGGER PROPRI  BROWSE 	VISUAL	CONTEXT		OBRIGAT VLDUSER	CBOX 		  			CBOXSPA					CBOXENG 				PICTVAR   WHEN 					  INIBRW GRPSXG  FOLDER PYME 	CONDSQL CHKSQL 	IDXSRV 	ORTOGRA, IDXFLD 	TELA    AGRUP
//Tratamento não medicamentoso
AADD(aRegs,{"BOE","01",	"BOE_FILIAL","C",FWSizeFilial(),00,"Filial"		  	,"Sucursal"	  	,"Branch"		,"Filial do Sistema"		   	,"Sucursal del Sistema"			,"System Branch"				,""	 ,""				,""					,"",""		,01,"þA","","","","" ,"" ,"" ,"","",""			 ,""			,""				,"",""					  ,"","033"	,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOE","02",	"BOE_CODPRO","C",06, 		    00,"Cod Programa" 	,"Cod Programa" ,"Cod Programa" ,"Cod. Programa de Saude"	   	,"Cod. programa de Saude"		,"Cod. Programa de Saude"		,"@!",""				,"€€€€€€€€€€€€€€€"	,"","" 		,01,"þÀ","","","","S","V","R","","",""			 ,""			,""				,"",""					  ,"",""	,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOE","03",	"BOE_ITEM  ","C",03,		   	00,"Item Tratam." 	,"Item Tratam." ,"Item Tratam." ,"Item Tratamento nao Medic" 	,"Item Tratamento nao Medic"	,"Item Tratamento nao Medic"	,"@!",""				,"€€€€€€€€€€€€€€"	,"",""		,01,"þÀ","","","","S","V","R","","",""			 ,""			,""				,"",""					  ,"",""	,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOE","04",	"BOE_TRATAM","C",50,		    00,"Tratamento"	  	,"Tratamento"	,"Tratamento"	,"Definição do Tratamento"   	, "Definição do Tratamento"		,"Definição do Tratamento"  	,"@!",""				,"€€€€€€€€€€€€€€"	,"",""		,01,"ÿÀ","","","","S","A","R","","",""			 ,""			,""				,"","PlsVldWhen()"		  ,"",""	,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOE","05",	"BOE_RISCO ","C",02,           	00,"Class. Risco" 	,"Class. Risco" ,"Class. Risco" ,"Grau da Class. do Risco"		,"Grau da Class. do Risco" 		,"Grau da Class. do Risco"		,"99","PlsPro01Vld()"	,"€€€€€€€€€€€€€€"	,"","BOBRIS",01,"ÿÀ","","","","S","A","R","","",""			 ,""			,""				,"",""					  ,"",""	,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOE","06",	"BOE_SOMELE","C",01,		    00,"Elegiveis"		,"Elegiveis" 	,"Elegiveis" 	,"Exibe p/ Paciente Elegivel" 	,"Exibe p/ Paciente Elegivel"	,"Exibe p/ Paciente Elegivel"	,"@!",""				,"€€€€€€€€€€€€€€"	,"",""		,01,"ÿÀ","","","","S","A","R","","","0=Sim;1=Não","0=Sim;1=Não"	,"0=Sim;1=Não"	,"",""					  ,"",""	,"","S","","","N","N","N","",""})

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "BOE_FILIAL"
aHelp := { "Indica a filial do sistema."}
cHelp := "BOE_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOE_CODPRO"
aHelp := { "Indica o codigo do programa saude."}
cHelp := "BOE_CODPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOE_ITEM"
aHelp := { "Indica o item da Classifição de Risco."}
cHelp := "BOE_ITEM"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOE_TRATAM"
aHelp := { "Informe a descrição da recomendação",;
	" que será exibida."}
cHelp := "BOE_TRATAM"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOE_RISCO"                              
aHelp := { " Informe a qual risco ",;
			"o paciente estara",;
	" para essa recomendação ser exibida."}
cHelp := "BOE_RISCO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOE_SOMELE"
aHelp := { " Informe se a recomendação será",;
	" exibida também para os elegiveis.",;
	" caso contrário somente para inscritos."}
cHelp := "BOE_SOMELE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}
//		  ARQUIVO, ORDEM,    	CAMPO,     TIPO,  TAMANHO,     DECIMAL,	TITULO,									     	DESCRIC			                                                      PICTURE   VALID     USADO	    RELACAO F3 NIVEL   				RESERV		CHECK	TRIGGER PROPRI  BROWSE 	VISUAL	CONTEXT		OBRIGAT VLDUSER	CBOX			CBOXSPA				CBOXENG		PICTVAR		WHEN 					  INIBRW 	GRPSXG  FOLDER PYME 	CONDSQL CHKSQL 	IDXSRV 	ORTOGRA IDXFLD TELA    AGRUP
//Tratamento medicamentoso
AADD(aRegs,{"BOF","01",	"BOF_FILIAL","C",FWSizeFilial(),00,"Filial"			,"Sucursal"		,"Branch"		,"Filial do Sistema"		,"Sucursal del Sistema"		,"System Branch"			,""	 ,""				,""				  ,"",""		,01,"þA","","","","" ,"" ,"" ,"","",""			 ,"",""			,""				,"",""						,"033"	,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOF","02",	"BOF_CODPRO","C",06,    	 	00,"Cod Programa"	,"Cod Programa"	,"Cod Programa" ,"Cod. programa de Saude"	,"Cod. programa de Saude"	,"Cod. programa de Saude"	,"@!",""				,"€€€€€€€€€€€€€€€","",""		,01,"þÀ","","","","S","V","R","","",""			 ,"",""			,""				,"",""						,""		,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOF","03",	"BOF_ITEM  ","C",03,		    00,"Item Tratam."	,"Item Tratam."	,"Item Tratam." ,"Item Tratamento nao Medic","Item Tratamento nao medic","Item Tratamento nao medic","@!",""				,"€€€€€€€€€€€€€€ ","",""		,01,"þÀ","","","","S","V","R","","",""			 ,"",""			,""				,"",""						,""		,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOF","04",	"BOF_PRINAT","C",03,            00,"Princ Ativo "	,"Princ Ativo "	,"Princ Ativo " ,"Principio Ativo"			,"Principio Ativo"			,"Principio Ativo"			,"@!","PlsPro01Vld()","€€€€€€€€€€€€€€ "	,"","GA0"		,01,"þÀ","","S","","S","A","R","","",""			 ,"",""			,""				,"PlsVldWhen()",""						,""		,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOF","05",	"BOF_DESCPA","C",80,            00,"Descr. Pr.At."		,"Descrição"	,"Descrição" 	,"Desc Principio Ativo"		,"Desc Principio Ativo"		,"Desc Principio Ativo"		,"@!","","€€€€€€€€€€€€€€ "	,"If(INCLUI,'',POSICIONE('GA0',1,XFILIAL('GA0')+BOF->BOF_PRINAT,'GA0_DESC'))",""		,01,"þÀ","","","","S","V","V","","","","","","","","POSICIONE('GA0',1,XFILIAL('GA0')+BOF->BOF_PRINAT,'GA0_DESC')","","","S","","","N","N","N","",""})
AADD(aRegs,{"BOF","06", "BOF_CODTAB","C",02,			00,"Tab. Padrao" 	,"Tab. Padrao" 	,"Tab. Padrao"	,"Codigo Tabela Padrao"		,"Codigo Tabela Padrao"		,"Codigo Tabela Padrao"		,"@!","PlsPro01Vld()"	,"€€€€€€€€€€€€€€" ,"","PLSTAB"  ,01,"þA","","","","S","A","R","","",""			 ,"",""			,""				,"PlsVldWhen()",""						,""		,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOF","07",	"BOF_CODMED","C",16,            00,"Cod. Medica."	,"Cod. Medica."	,"Cod. Medica." ,"Codigo do Medicamento"	,"Codigo do Medicamento"    ,"Codigo do Medicamento"    ,"@!","PlsPro01Vld()"	,"€€€€€€€€€€€€€€ ","","PLSMED"	,01,"þA","","S","","S","A","R","","",""			 ,"",""			,""				,"PLSWhenMed() .And. PlsVldWhen()",""						,""	,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOF","08",	"BOF_DESCRI","C",230,           00,"Descr. Med."		,"Descrição"	,"Descrição" 	,"Desc Principio Ativo"		,"Desc Principio Ativo"		,"Desc Principio Ativo"		,"@!","","€€€€€€€€€€€€€€ "	,"If(INCLUI,'',POSICIONE('BR8',8,XFILIAL('BR8')+BOF->BOF_CODMED,'BR8_DESCRI'))"	,""		,01,"þÀ","","","","S","V","V","","","","","","","","POSICIONE('BR8',8,XFILIAL('BR8')+BOF->BOF_CODMED,'BR8_DESCRI')","","","S","","","N","N","N","",""})
//AADD(aRegs,{"BOF","08",	"BOF_CODSIN","C",06,            00,"Cod. Sinaliz"	,"Cod. Sinaliz"	,"Cod. Sinaliz" ,"Codigo do Sinalizador"	,"Codigo do Sinalizador"	,"Codigo do Sinalizador"	,"@!","","€€€€€€€€€€€€€€ "	,"","BOJ"		,01,"þÀ","","","","S","A","R","","",""			 ,"",""			,""				,"",""						,""		,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOF","09",	"BOF_RISCO ","C",02,            00,"Class. Risco"	,"Class. Risco"	,"Class. Risco" ,"Grau da Class. do Risco"	,"Grau da Class. do Risco"	,"Grau da Class. do Risco"	,"99","PlsPro01Vld()"	,"€€€€€€€€€€€€€€ ","","BOBRIS"	,01,"ÿÀ","","","","S","A","R","","",""			 ,"",""			,""				,"",""						,""		,"","S","","" ,"N","N","N","",""})
AADD(aRegs,{"BOF","10",	"BOF_SOMELE","C",01,		    00,"Elegiveis"		,"Elegiveis"	,"Elegiveis" 	,"Paciente Elegivel"		,"Paciente Elegivel"		,"Paciente Elegivel"		,"@!",""				,"€€€€€€€€€€€€€€ ","",""		,01,"ÿÀ","","","","S","A","R","","","0=Sim;1=Não","0=Sim;1=Não"	,"0=Sim;1=Não"	,"",""						,""		,"","","S","","" ,"N","N","N","",""})

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "BOF_FILIAL"
aHelp := { "Indica a filial do sistema."}
cHelp := "BOF_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOF_CODPRO"
aHelp := { "Indica o codigo do programa saude."}
cHelp := "BOF_CODPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOF_ITEM"
aHelp := { "Indica o item da Classifição de Risco."}
cHelp := "BOF_ITEM"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)   

//HELP - "BOF_PRINAT"
aHelp := { "Informe o codigo do Principio",;
	" Ativo do medicamento."}
cHelp := "BOF_PRINAT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOF_DESCPA"
aHelp := { "Indica a Descriçao do ",;
			"Principio Ativo do Medicamento."}
cHelp := "BOF_DESCPA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOF_CODTAB"
aHelp := { "Informe o codigo da tabela",;
	" de medicamentos."}
cHelp := "BOF_CODTAB"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOF_CODMED"
aHelp := { "Informe o codigo do medicamento",;
	" que deve ser recomendado na prescrição."}
cHelp := "BOF_CODMED"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOF_DESCRI"
aHelp := { "Indica a Descrição do Medicamento."}
cHelp := "BOF_DESCRI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOF_RISCO"                              
aHelp := { " Informe a qual risco ",;
			"o paciente estará",;
			" para essa recomendação ser exibida."}
cHelp := "BOF_RISCO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOF_SOMELE"
aHelp := { " Informe se a recomendação será",;
	" exibida também para os elegiveis.",;
	" caso contrário somente para inscritos."}
cHelp := "BOF_SOMELE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}
//		  ARQUIVO, ORDEM,    	CAMPO,     TIPO,  TAMANHO,     	DECIMAL 	TITULO,									     	DESCRIC			                                                               	  PICTURE   VALID     USADO	  RELACAO F3 NIVEL   RESERV		CHECK	TRIGGER PROPRI  BROWSE 	VISUAL	CONTEXT		OBRIGAT VLDUSER	CBOX	CBOXSPA		CBOXENG		PICTVAR		WHEN 	 	INIBRW 	GRPSXG  FOLDER 	PYME 	CONDSQL CHKSQL 	IDXSRV 	ORTOGRA IDXFLD TELA    AGRUP
//Campanhas e Eventos
AADD(aRegs,{"BOG","01",	"BOG_FILIAL","C",FWSizeFilial(),	00,	"Filial"		,"Sucursal"		,"Branch"		,"Filial do Sistema"			, "Sucursal del Sistema"	  , "System Branch"			    , ""  ,	"",""				,"", "", 01,"þA","","","","" ,"" ,"" ,"","","","","","","", "",	"033"	,"","S","",	"",	"N","N","N","",	""})
AADD(aRegs,{"BOG","02",	"BOG_CODPRO","C",06, 		    	00,	"Cod Programa"	, "Cod Programa","Cod Programa"	,"Cod. programa de Saude" 		, "Cod. programa de Saude"	  , "Cod. programa de Saude" 	, "@!",	"","€€€€€€€€€€€€€€€","", "", 01,"þÀ","","","","S","V","R","","","","","","","",	"",	""		,"","S","",	"",	"N","N","N","",	""})
AADD(aRegs,{"BOG","03",	"BOG_ITEM  ","C",03,		   		00,	"Item Campan."	,"Item Campan."	,"Item Campan."	,"Item da Campanha"			 	, "Item da Campanha" 		  , "Item da Campanha" 			 , "@!",	"","€€€€€€€€€€€€€€ ","", "", 01,"þÀ","","","","S","V","R","","","","","","","",	"",	""		,"","S","",	"",	"N","N","N","",	""})
AADD(aRegs,{"BOG","04",	"BOG_CODCAM","C",06,	   			00,	"Cod Campanha"	,"Cod Campanha"	,"Cod Campanha"	,"Codigo da Campanha"			, "Codigo da Campanha"		  , "Codigo da Campanha"	    , "@!",	"PlsPro01Vld()","€€€€€€€€€€€€€€ ","", "SUO", 01,"ÿÀ","","S","","S","A","R","","","","","","","",	"",	""		,"","S","",	"",	"N","N","N","",	""})
AADD(aRegs,{"BOG","05",	"BOG_DESCAM","C",50,      			00, "Descricao"		,"Descricao"	,"Descricao"	,"Descricao da Campanha"	   	, "Descricao da Campanha"     , "Descricao da Campanha"     , "@!",	"","€€€€€€€€€€€€€€ ",'IIf(!INCLUI,Posicione("SUO",1,xFilial("SUO")+BOG->BOG_CODCAM,"UO_DESC")," ")', "", 01,"þÀ","","","","S","V","V","","","","","","","",'Posicione("SUO",1,xFilial("SUO")+BOG->BOG_CODCAM,"UO_DESC")',	""		,"","S","",	"",	"N","N","N","",	""})
AADD(aRegs,{"BOG","06",	"BOG_CODSIN","C",06,         	    00, "Cod. Sinaliz"	,"Cod. Sinaliz"	,"Cod. Sinaliz"	,"Codigo do Sinalizador"	   	, "Codigo do Sinalizador"	  , "Codigo do Sinalizador"	    , "@!",	"PlsPro01Vld()","€€€€€€€€€€€€€€ ","", "BOJ", 01,"þÀ","","","","S","A","R","","","","","","","",	"",	""		,"","S","",	"",	"N","N","N","",	""})
AADD(aRegs,{"BOG","07",	"BOG_DIASAN","N",03,         		00, "Dias anteced"	,"Dias anteced"	,"Dias anteced"	,"Dias antecedencia Sinaliz."	, "Dias antecedencia Sinaliz.", "Dias antecedencia Sinaliz.", "@E 999",	"","€€€€€€€€€€€€€€ ","", "", 01,"þÀ","","","","S","A","R","","","","","","","",	"",	""		,"","S","",	"",	"N","N","N","",	""})

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "BOG_FILIAL"
aHelp := { "Indica a filial do sistema."}
cHelp := "BOG_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOG_CODPRO"
aHelp := { "Indica o codigo do programa saude."}
cHelp := "BOG_CODPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOG_ITEM"
aHelp := { "Indica o iIem da Classifição de Risco."}
cHelp := "BOG_ITEM"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOG_CODCAM"
aHelp := { " Informe o código da campanha ",;
	" pré-cadastrada no Call Center, que fará",;
	" parte deste programa."}
cHelp := "BOG_CODCAM"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOG_DESCAM"
aHelp := { " Indica a Descrição da Campanha."}
cHelp := "BOG_DESCAM"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOG_CODSIN"
aHelp := { " Informe o código do sinalizador ",;
	" para alerta de aviso desta campanha."}
cHelp := "BOG_CODSIN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOG_DIASAN"
aHelp := { " Informe a quantidade de dias ",;
	" antecedentes ao inicio da campanha",;
	" para aviso/alerta."}
cHelp := "BOG_DIASAN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}
//		  ARQUIVO ORDEM   CAMPO     	TIPO  TAMANHO   		DECIMAL	TITULO									     	DESCRIC			                                                               	         	PICTURE   	VALID	USADO		       RELACAO     F3 		NIVEL   RESERV		CHECK	TRIGGER PROPRI  BROWSE 	VISUAL	CONTEXT		OBRIGAT VLDUSER	CBOX						CBOXSPA					CBOXENG							PICTVAR		WHEN 					INIBRW 	GRPSXG  FOLDER 	PYME 	CONDSQL CHKSQL 	IDXSRV 	ORTOGRA IDXFLD TELA    AGRUP
//Sinalizadores Gerais
AADD(aRegs,{"BOH","01",	  "BOH_FILIAL"	,"C",FWSizeFilial(),	00,	"Filial"		,"Sucursal"		,"Branch"		,"Filial do Sistema"		, "Sucursal del Sistema"	 , "System Branch"			   	,"" 	,"",""				 ,"", "",	01,"þA","", "", "", "" ,"" ,"" ,"","",""					 ,""					,""						,"",""					  ,"","033"	,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOH","02",	  "BOH_CODPRO"	,"C",06, 				00,	"Cod Programa"	,"Cod Programa"	,"Cod Programa"	,"Cod. programa de Saude" 	, "Cod. programa de Saude"	 , "Cod. programa de Saude"		,"@!"	,"","€€€€€€€€€€€€€€€","", "",	01,"þÀ","", "", "", "S","V","R","","",""					 ,""					,""						,"",""					  ,"",""	,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOH","03",	  "BOH_ITEM  "	,"C",03,				00,	"Item Sinaliz"	,"Item Sinaliz"	,"Item Sinaliz"	,"Item Sinalizadores X Prog", "Item Sinalizadores X Prog", "Item Sinalizadores X Prog"	,"@!"	,"","€€€€€€€€€€€€€€ ","", "",	01,"þÀ","",	"",	"",	"S","V","R","","",""					 ,""					,""						,"",""					  ,"",""	,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOH","04",	  "BOH_CODSIN"	,"C",06,    			00,	"Cod. Sinaliz"	,"Cod. Sinaliz"	,"Cod. Sinaliz"	,"Codigo do Sinalizador"	, "Codigo do Sinalizador"	 , "Codigo do Sinalizador"	   	,"@!"	,"PlsPro01Vld()","€€€€€€€€€€€€€€ ","", "BOJ",01,"ÿÀ","",	"S",	"",	"S","A","R","","",""					 ,""					,""						,"",""					  ,"",""	,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOH","05",	  "BOH_DESSIN"	,"C",40,    			00, "Desc Sinaliz"	,"Desc Sinaliz"	,"Desc Sinaliz"	,"Descrição do Sinalizador" , "Descrição do Sinalizador" , "Descrição do Sinalizador"  	,"@!"	,"","€€€€€€€€€€€€€€ ",'IIf(!INCLUI,Posicione("BOJ",1,xFilial("BOJ")+BOH->BOH_CODSIN,"BOJ_ASSUNT")," ")', "",	01,"þÀ","",	"",	"",	"S","V","V","","","","","","","",'Posicione("BOJ",1,xFilial("BOJ")+BOH->BOH_CODSIN,"BOJ_ASSUNT")',""	,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOH","06",	  "BOH_DATSIN"	,"D",08,				00,	"Data Sinaliz"	,"Data Sinaliz"	,"Data Sinaliz"	,"Data Disparo Sinalizador"	, "Data Disparo Sinalizador" , "Data Disparo Sinalizador"  	,""		,"","€€€€€€€€€€€€€€ ","", "",	01,"þÀ","",	"",	"",	"S","A","R","","",""					 ,""					,""						,"","PlsVldWhen()","",""	,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOH","07",	  "BOH_DURSIN"	,"C",01,				00,	"Duracao Sina"	,"Duracao Sina"	,"Duracao Sina"	,"Duracao Sinalizador"		, "Duracao Sinalizador"		 , "Duracao Sinalizador" 		,"@!"	,"","€€€€€€€€€€€€€€ ","", "",	01,"þÀ","",	"S",	"",	"S","A","R","","","0=Dias;1=Meses;2=Ano	","0=Dias;1=Meses;2=Ano","0=Dias;1=Meses;2=Ano"	,"","PlsVldWhen()","",""	,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOH","08",	  "BOH_PERSIN"	,"N",03,				00,	"Period. Sina"	,"Per. Sinaliz"	,"Per. Sinaliz"	,"Periodicidade Sinalizador", "Periodicidade Sinalizador", "Periodicidade Sinalizador" 	,"@E 999"  ,"","€€€€€€€€€€€€€€ ","0", "",	01,"þÀ","",	"",	"",	"S","A","R","","","","","","","PlsVldWhen()","",""	,"","S","","","N","N","N","",""})

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "BOH_FILIAL"
aHelp := { "Indica a filial do sistema."}
cHelp := "BOH_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOH_CODPRO"
aHelp := { "Indica o codigo do programa saude."}
cHelp := "BOH_CODPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOH_ITEM"
aHelp := { "Indica o item da Classifição de Risco."}
cHelp := "BOH_ITEM"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOH_CODSIN"
aHelp := { " Informe o código do sinalizador ",;
	" para avisos e alertas gerais."}
cHelp := "BOH_CODSIN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOH_DESSIN"
aHelp := { "Indica a Descrição do Sinalizador / ",;
			"Alerta da Promoção a Saude."}
cHelp := "BOH_DESSIN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOH_DATSIN"                             
aHelp := { " Informe a data do disparo do ",;
			"sinalizador caso o programa tenha ",;
			"data de inicio e fim."}
cHelp := "BOH_DATSIN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOH_DURSIN"                             
aHelp := { "Informe o fator de tempo para ",;
  			"o calculo da data de disparo do ",;
			"alerta e em seguida informe o valor " ,;
			"do tempo, ex.: Duração = Meses, ",;
			"Periodo = 1 (1 x ao mês)"}
cHelp := "BOH_DURSIN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOH_PERSIN"
aHelp := { "Informe o valor de N vezes para ",;
	" a periodicidade do disparo do sinalizador."}
cHelp := "BOH_PERSIN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}

//Indicadores
//		  ARQUIVO ORDEM   CAMPO     	TIPO  TAMANHO   	DECIMAL	TITULO									     	DESCRIC			                                                               	 		PICTURE   	VALID	USADO      RELACAO F3  	NIVEL   RESERV	CHECK	TRIGGER PROPRI  BROWSE 	VISUAL	CONTEXT		OBRIGAT VLDUSER	CBOX	CBOXSPA		CBOXENG		PICTVAR		WHEN 	INIBRW GRPSXG  FOLDER 	PYME 	CONDSQL CHKSQL 	IDXSRV 	ORTOGRA IDXFLD TELA    AGRUP
AADD(aRegs,{"BOI","01",	  "BOI_FILIAL"	,"C",FWSizeFilial(),	00,	"Filial"	  ,	"Sucursal"	  ,	"Branch"	  ,	"Filial do Sistema"			, "Sucursal del Sistema"  		, "System Branch"			 ,""  ,	"",	""					,"",""		,01,"þA","","" ,"","" ,"" ,"" ,"","","","","","","","","033"	,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOI","02",	  "BOI_CODPRO"	,"C",06, 		    	00,	"Cod Programa", "Cod Programa", "Cod Programa", "Cod. programa de Saude"	, "Cod. programa de Saude"		, "Cod. programa de Saude" 	 ,"@!",	"",	"€€€€€€€€€€€€€€€"	,"",""		,01,"þÀ","","" ,"","S","V","R","","","","","","","","",""	,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOI","03",	  "BOI_ITEM  "	,"C",03,		   		00,	"Item        ",	"Item        ",	"Item        ",	"Item Indicadores X Progra"	, "Item Indicadores X Progra"	, "Item Indicadores X Progra","@!",	"",	"€€€€€€€€€€€€€€ "	,"",""		,01,"þÀ","","" ,"","S","V","R","","","","","","","","",""	,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOI","04",	  "BOI_CODIND"	,"C",06,     			00,	"Cod. Indicad",	"Cod. Indicad",	"Cod. Indicad",	"Codigo Indicador"			, "Codigo Indicador"	  		, "Codigo Indicador"	  	 ,"@!",	"PlsPro01Vld()",	"€€€€€€€€€€€€€€ "	,"","GTA"	,01,"ÿÀ","","S","","S","A","R","","","","","","","","",""	,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOI","05",	  "BOI_DESIND"	,"C",50,      			00, "Desc Indicad",	"Desc Indicad",	"Desc Indicad",	"Descrição do Indicador"	, "Descrição do Indicador"		, "Descrição do Indicador" 	 ,"@!",	"",	"€€€€€€€€€€€€€€"	,"If(INCLUI,'',POSICIONE('GTA',1,XFILIAL('GTA')+BOI->BOI_CODIND,'GTA_TITULO'))","",01,"þÀ","","","","S","V","V","","","","","","","","POSICIONE('GTA',1,XFILIAL('GTA')+BOI->BOI_CODIND,'GTA_TITULO')","","","S","","","N","N","N","",""})

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "BOI_FILIAL"
aHelp := { "Indica a filial do sistema."}
cHelp := "BOI_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOI_CODPRO"
aHelp := { "Indica o codigo do programa saude."}
cHelp := "BOI_CODPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOI_ITEM"
aHelp := { "Indica o item da Classifição de Risco."}
cHelp := "BOI_ITEM"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)    

//HELP - "BOI_CODIND"
aHelp := { "Informe o código do indicador que ",;
	" sera exibido na tela de movimentação",;
	" para apoio a tomada de decisão."}
cHelp := "BOI_CODIND"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOI_DESIND"
aHelp := { "Indica a Descricao do Indicador."}
cHelp := "BOI_DESIND"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}
//Movimentaçao/Elegiveis
//		  ARQUIVO ORDEM   CAMPO     	TIPO  TAMANHO   	DECIMAL	TITULO									     	DESCRIC			                                                               	 		PICTURE   	VALID	USADO		      RELACAO F3  	NIVEL   RESERV		CHECK	TRIGGER PROPRI  BROWSE 	VISUAL	CONTEXT		OBRIGAT VLDUSER	CBOX	CBOXSPA		CBOXENG		PICTVAR		WHEN 	INIBRW GRPSXG  FOLDER 	PYME 	CONDSQL CHKSQL 	IDXSRV 	ORTOGRA IDXFLD TELA    AGRUP
AADD(aRegs,{"BOM","01","BOM_FILIAL" ,"C",FWSizeFilial(),	00,	"Filial"		,"Sucursal"		,"Branch"			,"Filial do Sistema"	, "Sucursal del Sistema"  	, "System Branch"			,""	 ,""				,""					,""		,""		,	01,		"þA",		"",	"",	"",	"" ,	"" ,	"", 		"",	"",	"",	"",		"",		"",	"",	"",	"033",	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOM","02","BOM_CODPRO" ,"C",06, 		   		00,	"Cod Programa"	, "Cod Programa","Cod Programa"	,"Cod. programa de saude"   , "Cod. programa de saude"	, "Cod. programa de saude" 	,"@!",""				,"€€€€€€€€€€€€€€"	,"IIF(FUNNAME()== 'PLSMPROM',BOA->BOA_CODPRO,'')                                                                                  "		,"BOA"	,	01,    	"ÿÀ",       "", "", "", "S",	"V",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})

AADD(aRegs,{"BOM","03","BOM_DESPRO","C" ,50,      			00, "Desc.Programa"	,"Desc.Programa","Desc.Programa","Descrição Programa"  		, "Descrição Programa"		, "Descrição Programa" 		,"@!",""				,"€€€€€€€€€€€€€€"	,'Posicione("BOA",1,xFilial("BOA")+BOM->BOM_CODPRO,"BOA_DESPRO")'	,""		,	01,		"þÀ",		"",	"",	"",	"S",	"V",	"V",		"",	"",	"",	"",		"",		"",	"",	"Posicione('BOA',1,xFilial('BOA')+BOM->BOM_CODPRO,'BOA_DESPRO')",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
//AADD(aRegs,{"BOM","03","BOM_PARTIC","C" ,03,				00,	"Cod. Partic."	,"Cod. Partic."	,"Cod. Partic."	,"Cod. Partipante Programa" , "Cod. Partipante Programa", "Cod. Partipante Programa","@!",""				,"€€€€€€€€€€€€€€"	,""		,""		,	01,		"ÿÀ",		"",	"",	"",	"S",	"V",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOM","04","BOM_VIDA  ","C" ,08,     			00,	"Cod. Vida"		,"Cod. Vida"	,"Cod. Vida"	,"Codigo da Vida no Plano"	, "Codigo da Vida no Plano"	, "Codigo da Vida no Plano" ,"@!","HS_SeekRet('BTS','M->BOM_VIDA',1,.f.,'BOM_NOME','BTS_NOMUSR')"				,"€€€€€€€€€€€€€€"	,""		,"BTS"	,	01,		"ÿÀ",		"",	"",	"",	"S",	"A",	"R",		"",	"",	"",	"",		"",		"",	"INCLUI",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOM","05","BOM_PRONTU","C" ,06,      			00, "Cod. Pront."	,"Cod. Pront."	,"Cod. Pront."	,"Cod Prontuario Paciente"  , "Cod Prontuario Paciente"	, "Cod Prontuario Paciente" ,"@!",""				,"€€€€€€€€€€€€€€"	,""		,"GBH"	,	01,		"þÀ",		"",	"",	"",	"S",	"A",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOM","06","BOM_NOME  ","C" ,70,      			00, "Nome Partic."	,"Nome Partic."	,"Nome Partic."	,"Participante do Programa"	, "Participante do Programa", "Participante do Programa","@!",""				,"€€€€€€€€€€€€€€"	,""		,""		,	01,		"ÿÀ",		"",	"",	"",	"S",	"V",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOM","07","BOM_DTELEG","D" ,08,      			00, "Dat Elegivel"	,"Dat Elegivel"	,"Dat Elegivel"	,"Data Elegibilidade"  		, "Data Elegibilidade" 		, "Data Elegibilidade" 	 	,"@!",""				,"€€€€€€€€€€€€€€"	,""		,""		,	01,		"ÿÀ",		"",	"",	"",	"S",	"A",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOM","08","BOM_DTINSC","D" ,08,      			00, "Dat Inscric."	,"Dat Inscric."	,"Dat Inscric."	,"Data Inscrição Progama"  	, "Data Inscrição Progama"	, "Data Inscrição Progama" 	,"@!",""				,"€€€€€€€€€€€€€€"	,""		,""		,	01,		"þÀ",		"",	"",	"",	"S",	"A",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOM","09","BOM_DATINI","D" ,08,      			00, "Data Inicio"	,"Data Inicio"	,"Data Inicio"	,"Data de inicio no program" , "Data de inicio no program", "Data de inicio no program","",""				,"€€€€€€€€€€€€€€"	,"BOA->BOA_DATINI"		,""		,	01,		"þÀ",		"",	"",	"",	"S",	"A",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOM","10","BOM_DATFIM","D" ,08,      			00, "Data Fim   "	,"Data Fim  "	,"Data Fim   "	,"Data Prevista do Fim    " , "Data Prevista do Fim    ", "Data Prevista do Fim    ","",""				,"€€€€€€€€€€€€€€"	,"BOA->BOA_DATFIM"		,""		,	01,		"þÀ",		"",	"",	"",	"S",	"A",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOM","11","BOM_MEDRSP","C" ,07,      			00, "Prof. Resp."	,"Prof. Resp."	,"Prof. Resp."	,"Profissional Responsavel" , "Profissional Responsavel", "Profissional Responsavel","@!",""				,"€€€€€€€€€€€€€€"	,""		,"MED"	,	01,		"þÀ",		"",	"",	"",	"S",	"A",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOM","12","BOM_STATUS","C" ,01,				00, "Status Part"	,"Status Part"	,"Status Part"	,"Status do Participante"   , "Status do Participante"	, "Status do Participante"	,"@!","Pertence('01234')","€€€€€€€€€€€€€€"	,"'0'"	,""		,   01,		"ÿÀ",		"",	"",	"",	"S",	"V",	"R",		"", "","0=Elegivel;1=Inscrito;2=Finalizado;3=Pendencias;4=Bloqueado","0=Elegivel;1=Inscrito;2=Finalizado;3=Pendencias;4=Bloqueado","0=Elegivel;1=Inscrito;2=Finalizado;3=Pendencias;4=Bloqueado","","","","   "," ","N","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOM","13","BOM_GRARIS","C" ,02,      			00, "Grau Risco"	,"Grau Risco"	,"Grau Risco"	,"Grau Classif Risco"  		, "Grau Classif Risco"		, "Grau Classif Risco" 	 	,"@!","VAZIO() .OR. ExistCPO('BOB',M->BOM_GRARIS,2)"				,"€€€€€€€€€€€€€€"	,""		,"BOBPAD"		,	01,		"ÿÀ",		"",	"S",	"",	"S",	"A",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOM","14","BOM_CLARIS","C" ,50,      			00, "Desc Risco"	,"Desc Risco"	,"Desc Risco"	,"Descrição do Risco"  		, "Descrição do Risco"		, "Descrição do Risco" 	 	,"@!",""				,"€€€€€€€€€€€€€€"	,'IIf(!INCLUI,Posicione("BOB",2,xFilial("BOB")+BOM->BOM_GRARIS+BOM->BOM_CODPRO,"BOB_RISCO")," ") '		,""		,	01,		"þÀ",		"",	"",	"",	"S",	"V",	"V",		"",	"",	"",	"",		"",		"",	"",	"Posicione('BOB',2,xFilial('BOB')+BOM->BOM_GRARIS+BOM->BOM_CODPRO,'BOB_RISCO')",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
//IIf(!INCLUI,Posicione("BOB",2,xFilial("BOB")+BOM->BOM_GRARIS+BOM->BOM_CODPRO,"BOB_RISCO")," ")  
AADD(aRegs,{"BOM","15","BOM_ORIGEM","C" ,30,      			00, "Origem Eleg."	,"Origem Eleg."	,"Origem Eleg."	,"Origem da Elegibilidade" 	, "Origem da Elegibilidade"	, "Origem da Elegibilidade" ,"@!",""				,"€€€€€€€€€€€€€€"	,"FunName()"		,""		,	01,		"ÿÀ",		"",	"",	"",	"N",	"V",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOM","16","BOM_DATALT","D" ,08,      			00, "Data Alta Pr"	,"Data Alta Pr"	,"Data Alta Pr"	,"Data Alta no Programa"  	, "Data Alta no Programa"	, "Data Alta no Programa " 	,"",""				,"€€€€€€€€€€€€€€"	,""		,""		,	01,		"þÀ",		"",	"",	"",	"S",	"A",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOM","17","BOM_MOTALT","C" ,02,      			00, "Tipo Alta"		,"Tipo Alta"	,"Tipo Alta"	,"Motivo da alta do Prog"  	, "Motivo da alta do Prog"	, "Motivo da alta do Prog" 	,"@!","HS_SeekRet('GF4','M->BOM_MOTALT',1,.f.,'BOM_DESMOT','GF4_DSTPAL')"				,"€€€€€€€€€€€€€€"	,""		,"GF4"	,	01,		"þÀ",		"",	"",	"",	"S",	"A",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOM","18","BOM_DESMOT","C" ,40,      			00, "Desc Mot Alt"	,"Desc Mot Alt"	,"Desc Mot Alt"	,"Descrição Motivo Alta"  	, "Descrição Motivo Alta"	, "Descrição Motivo Alta " 	,"@!",""				,"€€€€€€€€€€€€€€"	,'IIf(!INCLUI,Posicione("GF4",1,xFilial("GF4")+BOM->BOM_MOTALT,"GF4_DSTPAL")," ")'		,""		,	01,		"þÀ",		"",	"",	"",	"S",	"V",	"V",		"",	"",	"",	"",		"",		"",	"",	"Posicione('GF4',1,xFilial('GF4')+BOM->BOM_MOTALT,'GF4_DSTPAL')",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOM","19","BOM_USUARI","C" ,25,      			00, "Usuario Cad"	,"Usuario Cad"	,"Usuario Cad"	,"Usuario cadastro"  		, "Usuario cadastro"		, "Usuario cadastro" 	 	,"@!",""				,"€€€€€€€€€€€€€€"	,"cUserName"		,""		,	01,		"ÿÀ",		"",	"",	"",	"N",	"V",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOM","20","BOM_LOGARQ","C" ,50,      			00, "Log do Arq"	,"Log do Arq"	,"Log do Arq"	,"Log do arquivo"  			, "Log do arquivo"			, "Log do arquivo" 	 		,"@!",""				,""	,"HS_LogArq()"		,""		,	01,		"þA",		"",	"",	"",	"N",	"V",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOM","21","BOM_NROSEQ","C" ,06,				00, "Nro Seq Ele."	,"Nro Seq Ele."	,"Nro Seq Ele."	,"Num Sequenc. da Elegib."	,"Num Sequenc. da Elegib."	,"Num Sequenc. da Elegib."	,"@!",""				,"€€€€€€€€€€€€€€","IIF(INCLUI, GETSXENUM('BOM','BOM_NROSEQ',, 1),BOM->BOM_NROSEQ)"	,""		,01,"ÿÀ"		,""		,""		,""		,"S"	,"V"	,"R"		,""		,""		,""									,""									,""									,""		,""		,""		,""		,""		,"S"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOM","22","BOM_IDMARK","C" ,01,				00, "Id. Selecao "	,"Id. Selecc. "	,"Sel. ID     "	,"Identificador de Selecao ","Identif.  de Seleccion   ","Selection ID             ",""  ,""				,"",""		,""		,	01,		"þA",		"","","" ,"N",	"V",	"R",		"","","","","","","","","","","N","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOM","23","BOM_VIP   ","C" ,01,				00, "Partic. Vip?"	,"Partic. Vip?"	,"Partic. Vip?"	,"Partic. do Progr. é VIP? ","Partic. do Progr. é VIP? ","Partic. do Progr. é VIP? ","@!","Pertence('01')"	,"€€€€€€€€€€€€€€","'0'"																,""		,01,"ÿÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,"0=Não;1=Sim"						,"0=Não;1=Sim"						,"0=Não;1=Sim"						,""		,""		,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOM","24","BOM_MOTELE","M" ,10,				00, "Motivo Eleg."	,"Motivo Eleg."	,"Motivo Eleg."	,"Motivo da Elegibilidade"	,"Motivo da Elegibilidade"	,"Motivo da Elegibilidade"	,"@!",""				,"€€€€€€€€€€€€€€"	,"",""		,01,"ÿÀ","","","","S","A","R","" ,"","","","","","","",""	,"","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOM","25","BOM_CODLOC","C" ,03,				00, "Cd.Local    "	,"Cd.Local    "	,"Cd.Local    "	,"Codigo Local Atend     "	,"Codigo Local Atend     "	,"Codigo Local Atend     "	,"@!","PLSVLDBOM()"		,"€€€€€€€€€€€€€€"	,"","BD1PLS"		,01,"þA","","S","","S","A","R","" ,"","","","","","","",""	,"","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOM","26","BOM_LOCAL ","C" ,30,				00, "Descricao   "	,"Descripcion " ,"Attend. Loc." ,"Local Atendimento        ","Lugar de Atencion        ","Attendance location      ","@!","                ","€€€€€€€€€€€€€€ ","PLSConLoc(BOM->BOM_CODLOC)","      ",01,"‚À"," "," "," ","S","V","V"," ","" ,"" ,"" ,"","","","Posicione('BD1',1,xFilial('BD1')+PlsIntPad()+BOM->BOM_CODLOC,'BD1_DESLOC') ","   "," ","S"," "," ","N","N","N","               ","   ","N","N","N"})
//AADD(aRegs,{"BOM","26","BOM_LOCAL ","C",30,					00,"Descricao   "	,"Descripcion " ,"Attend. Loc." ,"Local Atendimento        ","Lugar de Atencion        ","Attendance location      ","@!","                ","€€€€€€€€€€€€€€ ",'If(Inclui,"",Posicione("BD1",1,xFilial("BD1")+PlsIntPad()+BOM->BOM_CODLOC,"BD1_DESLOC"))',"      ",01,"‚À"," "," "," ","S","V","V"," ","" ,"" ,"" ,"","","","Posicione('BD1',1,xFilial('BD1')+PlsIntPad()+BOM->BOM_CODLOC,'BD1_DESLOC') ","   "," ","S"," "," ","N","N","N","               ","   ","N","N","N"})

For i := 1 To Len(aRegs)

If(Ascan(aArqUpd, aRegs[i,1]) == 0)
aAdd(aArqUpd, aRegs[i,1])
EndIf

dbSetOrder(2)
lInclui := !DbSeek(aRegs[i, 3])

cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

RecLock("SX3", lInclui)
For j := 1 to FCount()
	If j <= Len(aRegs[i])
		If allTrim(Field(j)) == "X2_ARQUIVO"
			aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
		EndIf
		If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
			Loop
		Else
			FieldPut(j,aRegs[i,j])
		EndIf
	Endif
Next
MsUnlock()
Next i

//HELP - "BOM_FILIAL"
aHelp := { "Indica a filial do sistema."}
cHelp := "BOM_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_CODPRO"
aHelp := { "Indica o codigo do programa saude."}
cHelp := "BOM_CODPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_DESPRO"
aHelp := { " Indica a Descricao do Procedimento."}
cHelp := "BOM_DESPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_VIDA"
aHelp := { "Indica o Codigo da Vida no ",;
			"Plano de Saude. "}
cHelp := "BOM_VIDA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_PRONTU"
aHelp := { "Indica o Codigo do ",;
			"Prontuario Paciente."}
cHelp := "BOM_PRONTU"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_NOME"
aHelp := { "Indica o Nome do Participante do ",;
			"Programa de Saude. "}
cHelp := "BOM_NOME"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_DTELEG"
aHelp := { "Indica a Data Elegibilidade para ",;
			"o Programa de Saude. "}
cHelp := "BOM_DTELEG"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_DTINSC"
aHelp := { "Indica a Data Inscricao ",;
			"Programa de Saude. "}
cHelp := "BOM_DTINSC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_DATINI"
aHelp := { "Indica a Data de inicio no ",;
			"Programa de Saude. "}
cHelp := "BOM_DATINI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_DATFIM"
aHelp := { "Indica a Data de fim no ",;
			"Programa de Saude. "}
cHelp := "BOM_DATFIM"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_MEDRSP"
aHelp := { "Indica o Profissional Responsavel ",;
			"pelo acompanhamento no ",;
			"Programa de Saude. "}
cHelp := "BOM_MEDRSP"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_STATUS"
aHelp := { "Indica o Status do Participante ",;
			"no Programa de Saude. "}
cHelp := "BOM_STATUS"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_GRARIS"
aHelp := { "Indica o Grau da Classificação ",;
			"de Risco."}
cHelp := "BOM_GRARIS"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_CLARIS"
aHelp := { "Indica a Descricao da ",;
			"Classificaçao do Risco. "}
cHelp := "BOM_CLARIS"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_ORIGEM"
aHelp := { "Indica a Origem da ",;
			"Elegibilidade. "}
cHelp := "BOM_ORIGEM"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_DATALT"
aHelp := { "Indica a Data Alta do Programa ",;
			"da Saude."}
cHelp := "BOM_DATALT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_MOTALT"
aHelp := { "Indica o Motivo da Alta do ",;
			"Programa da Saude."}
cHelp := "BOM_MOTALT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_DESMOT"
aHelp := { "Indica a Descricao do ",;
			"Motivo de Alta."}
cHelp := "BOM_DESMOT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_USUARI"
aHelp := { "Indica o Usuario cadastro."}
cHelp := "BOM_USUARI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_LOGARQ"
aHelp := { "Indica o Log do arquivo."}
cHelp := "BOM_LOGARQ"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_NROSEQ"
aHelp := { "Indica o Numero Sequencial ",;
			"da Elegibilidade."}
cHelp := "BOM_NROSEQ"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "BOM_IDMARK"
aHelp := { "Identificador de Selecao."}
cHelp := "BOM_IDMARK"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_VIP"
aHelp := { "Indica se o Participante ",;
			"do Programa é VIP."}
cHelp := "BOM_VIP"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_MOTELE"
aHelp := { "Indica o Motivo da ",;
			"Elegibilidade."}
cHelp := "BOM_MOTELE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_CODLOC"
aHelp := { "Indica o Codigo do ",;
			"Local de Atendimento."}
cHelp := "BOM_CODLOC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOM_LOCAL"
aHelp := { "Indica o Local de Atendimento."}
cHelp := "BOM_LOCAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}
AADD(aRegs,{"BOJ","01","BOJ_FILIAL","C",FWSizeFilial()	,00,"Filial"			,"Sucursal"		,"Branch"			,"Filial do Sistema"		,"Suc. del sistema"			,"System branch"				,""		,"",""					,"",""		,01,""  ,"","","","N","A","R","" ,"","","","","","","","033","","N","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOJ","02","BOJ_CODSIN","C",06				,00,"Cod Sinaliz"		,"Cod Sinaliz"	,"Cod Sinaliz"		,"Cod. do Sinalizador"	,"Cod. do Sinalizador"	,"Cod. do Sinalizador"		,"@!"	,"","€€€€€€€€€€€€€€"	,"IIF(INCLUI, GETSXENUM('BOJ','BOJ_CODSIN',, 1),BOJ->BOJ_CODSIN)",""		,01,"þÀ","","","","S","V","R","" ,"","","","","","","",""	,"","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOJ","03","BOJ_ASSUNT","C",40				,00,"Assunto"	  		,"Assunto"	  		,"Assunto"	  			,"Assunto do Sinaliz."   ,"Assunto do Sinaliz."	,"Assunto do Sinaliz."  		,"@!","","€€€€€€€€€€€€€€"	,"",""		,01,"ÿÀ","","","","S","A","R","","",""			 ,""			,""				,"",""					  ,"",""	,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOJ","04","BOJ_TEXTO ","M",10				,00,"Texto Princ"		,"Texto Princ"	,"Texto Princ"		,"Texto de Exibição  "	,"Texto de Exibição  "	,"Texto de Exibição  "		,"@!"	,"","€€€€€€€€€€€€€€"	,"",""		,01,"þÀ","","","","S","A","R","" ,"","","","","","","",""	,"","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOJ","05","BOJ_TXTACA","M",10				,00,"Texto Ação "		,"Texto Ação "	,"Texto Ação "		,"Texto da ação      "	,"Texto da ação      "	,"Texto da ação      "		,"@!"	,"","€€€€€€€€€€€€€€"	,"",""		,01,"þÀ","","","","S","A","R","" ,"","","","","","","",""	,"","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOJ","06","BOJ_DESTIN","C",01				,00,"Destino    "		,"Destino    "	,"Destino    "		,"Destino da sinaliz."	,"Destino da sinaliz."	,"Destino da sinaliz."		,"@!" ,"Pertence('012')","€€€€€€€€€€€€€€","'0'"																,""		,01,"þÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,"0=Paciente;1=Profissional;2=Promoção","0=Paciente;1=Profissional;2=Promoção","0=Paciente;1=Profissional;2=Promoção"	,""		,""		,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOJ","07","BOJ_TIPO  ","C",01				,00,"Tipo Sinal."		,"Tipo Sinal."	,"Tipo Sinal."		,"Tipo do sinalizador"	,"Tipo do sinalizador"	,"Tipo do sinalizador"		,"@!" ,"Pertence('012')","€€€€€€€€€€€€€€","'0'"																,""		,01,"þÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,"0=Workflow;1=Sistema;2=SMS","0=Workflow;1=Sistema;2=SMS","0=Workflow;1=Sistema;2=SMS"	,""		,""		,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOJ","08","BOJ_DIRECT","C",50				,00,"Arquivo.HTML"	,"Arquivo.HTML"	,"Arquivo.HTML"		,"Arquivo Layout WF HTML" ,"Arquivo Layout WF HTML","Arquivo Layout WF HTML"	,"" 	,"" ,"€€€€€€€€€€€€€€"	,"","PLSDIR",01,"þÀ","","","","S","A","R","","","","","","","M->BOJ_TIPO == '0'","",""," ","N","","","N","N","N","","N","N","N"})
//AADD(aRegs,{"BOJ","09","BOJ_MAILCP","C",60				,00,"Email CCO"	  	,"Email CCO"	  	,"Email CCO"	  		,"Email com cópia oculta" ,"Email com cópia oculta","Email com cópia oculta"	,"@!","","€€€€€€€€€€€€€€"	,"",""		,01,"þÀ","","","","S","A","R","","",""			 ,""			,""				,"",""					  ,"",""	,"","S","","","N","N","N","",""})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "BOJ_FILIAL"
aHelp := { "Indica a filial do sistema."}
cHelp := "BOJ_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOJ_CODSIN"
aHelp := { "Informe o código do sinalizador ",;
	" para alerta deste planejamento caso",;
	" necessário. "}
cHelp := "BOJ_CODSIN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOJ_ASSUNT"
aHelp := { "Indica o Assunto do Sinalizador"}
cHelp := "BOJ_ASSUNT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 
         
//HELP - "BOJ_TEXTO "
aHelp := { "Informe o texto que sera exibido",;
	" no sinalizador."}
cHelp := "BOJ_TEXTO "
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOJ_TXTACA"
aHelp := { "Informe o texto descrevendo a ação ",;
	" que deverá ser tomada após o alerta."}
cHelp := "BOJ_TXTACA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOJ_DESTIN"
aHelp := { "Informe o destino do alerta que será ",;
		" exibido."}
cHelp := "BOJ_DESTIN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOJ_TIPO"
aHelp := { "Informe o tipo do sinalizador, ",;
	" onde será definido o meio de entrega",;
	" da mensagem."}
cHelp := "BOJ_TIPO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOJ_DIRECT"
aHelp := { "Informe o diretorio e arquivo do tipo ",;
	" Html para envio de email(WF) personalizado."}
cHelp := "BOJ_DIRECT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


//Princípios Ativos X Interações
aRegs  := {}
AADD(aRegs,{"BON","01","BON_FILIAL","C",FWSizeFilial(),00,"Filial      ","Sucursal    ","Branch      ","Filial do Sistema        ","Sucursal                 ","Branch of the System     ","@!","                                               ","€€€€€€€€€€€€€€€"," ","      ",01,"þÀ"," "," ","S","N"," "," "," ","","","","","","","","033","","","","",""," "," ","","","N","N","N"})
AADD(aRegs,{"BON","02","BON_CODIGO","C",03,00,"Codigo      ","Codigo      ","Codigo      ","Codigo do Principio Ativo","Codigo do Principio Ativo","Codigo do Principio Ativo","@!","EXISTCHAV('BON',M->BON_CODIGO).And. PLSVLDBON()","€€€€€€€€€€€€€€ "," ","GA0   ",00,"þÀ"," ","S","S","S","A","R","€","","","","","","Inclui","","   ","","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BON","03","BON_DESCRI","C",80,00,"Descricao   ","Descricao   ","Descricao   ","Descricao do Principio At","Descricao do Principio At","Descricao do Principio At","@!","                                               ","€€€€€€€€€€€€€€ ","If(INCLUI,'',POSICIONE('GA0',1,XFILIAL('GA0')+BON->BON_CODIGO,'GA0_DESC'))                                                      ","      ",00,"þÀ"," "," ","S","S","V","V"," ","","","","","","","POSICIONE('GA0',1,XFILIAL('GA0')+BON->BON_CODIGO,'GA0_DESC')","   "," "," "," "," "," ","N","N","               ","   ","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "BON_FILIAL"
aHelp := { "Indica a filial do sistema."}
cHelp := "BON_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BON_CODIGO"
aHelp := { "Informe o código do principio ativo",;
	" principal para relacionar suas interações",;
	" negativas."}
cHelp := "BON_CODIGO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BON_DESCRI"
aHelp := { "Indica a Descricao do Principio ",;
			"Ativo do Medicamento"}
cHelp := "BON_DESCRI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}
AADD(aRegs,{"BOO","01","BOO_FILIAL","C",FWSizeFilial(),00,"Filial      ","Sucursal    ","Branch      ","Filial do Sistema        ","Sucursal                 ","Branch of the System     ","@! "," "			,"€€€€€€€€€€€€€€€","                                                                           ","      ",01,"þÀ"," "," ","S","N"," "," "," "," "," "," "," ","                    "," ","                                                                                ","033"," "," "," "," "," "," "," ","               ","   ","N","N","N"})
AADD(aRegs,{"BOO","02","BOO_CODIGO","C",03,00,"Cod Prin Ati","Cod Prin Ati","Cod Prin Ati","Codigo do Principio Ativo","Codigo do Principio Ativo","Codigo do Principio Ativo","@! "," "			,"€€€€€€€€€€€€€€€","BON->BON_CODIGO                                                            ","      ",00,"þÀ"," "," ","S","S","A","R"," "," "," "," "," ","                    "," ","                                                                                ","   "," "," "," "," "," ","N","N","               ","   ","N","N","N"})
AADD(aRegs,{"BOO","03","BOO_ITEM  ","C",06,00,"Item        ","Item        ","Item        ","Item Principio Ativo Medc","Item Principio Ativo Medc","Item Principio Ativo Medc","@! "," "			,"€€€€€€€€€€€€€€ ","                                                                           ","      ",00,"þÀ"," "," ","S","S","V","R"," "," "," "," "," ","                    "," ","                                                                                ","   "," "," "," "," "," ","N","N","               ","   ","N","N","N"})
AADD(aRegs,{"BOO","04","BOO_CODINT","C",03,00,"Cod Interaca","Cod Interaca","Cod Interaca","Codigo da Interacacao    ","Codigo da Interacacao    ","Codigo da Interacacao    ","@! ","PLSVLDBON()"	,"€€€€€€€€€€€€€€ ","                                                                           ","GA0BOO",00,"þÀ"," ","S","S","S","A","R","€"," "," "," "," ","                    "," ","                                                                                ","   "," "," "," "," "," ","N","N","               ","   ","N","N","N"})
AADD(aRegs,{"BOO","05","BOO_DESINT","C",80,00,"Descricao   ","Descricao   ","Descricao   ","Descricao do Principio At","Descricao do Principio At","Descricao do Principio At","   "," "			,"€€€€€€€€€€€€€€ ","IF(INCLUI,'',POSICIONE('GA0',1,XFILIAL('GA0')+BOO->BOO_CODINT,'GA0_DESC')) ","      ",00,"þÀ"," "," ","S","S","V","V"," ","","","","","","","POSICIONE('GA0',1,XFILIAL('GA0')+BOO->BOO_CODINT,'GA0_DESC')","   "," "," "," "," "," ","N","N","               ","   ","N","N","N"})
AADD(aRegs,{"BOO","06","BOO_INTERA","M",10,00,"Interacao   ","Interacao   ","Des Interaca","Descricao da Interacao   ","Descricao da Interacao   ","Descricao da Interacao   ","   "," "			,"€€€€€€€€€€€€€€ ","                                                                           ","      ",00,"þÀ"," "," ","S","S","A","R","€"," "," "," "," ","                    "," ","                                                                                ","   "," "," "," "," "," ","N","N","               ","   ","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "BOO_FILIAL"
aHelp := { "Indica a filial do sistema."}
cHelp := "BOO_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOO_CODIGO"
aHelp := { "Indica o Codigo do Principio ",;
			"Ativo do Medicamento."}
cHelp := "BOO_CODIGO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOO_ITEM"
aHelp := { "Indica o Item do Principio ",;
			"Ativo do Medicamento."}
cHelp := "BOO_ITEM"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOO_CODINT"
aHelp := { "Informe o código do principio ativo",;
	" que possui interação negativa com",;
	" o principio definido acima."}
cHelp := "BOO_CODINT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOO_DESINT"
aHelp := { "Indica a Descricao do Principio ",;
			"Ativo do Medicamento"}
cHelp := "BOO_DESINT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOO_INTERA"                             
aHelp := { "Descrição da interação ",;
			"negativa e a causa."}
cHelp := "BOO_INTERA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}
AADD(aRegs,{"GCH","33","GCH_GRAFIC","C",01,00,"Grafico Evol","Grafico Evol","Grafico Evol","Grafico de Evolucao?     ","Grafico de Evolucao?     ","Grafico de Evolucao?     ","@!                                           "," ","€€€€€€€€€€€€€€ ","'0'                                                                                                                                ","      ",00,"þÀ"," "," ","S","N","A","R"," "," ","0=Nao;1=Sim                                                                                                                     ","0=Sim;1=Nao                                                                                                                     ","0=Sim;1=Nao                                                                                                                     ","                    "," ","                                                                                ","   "," "," "," "," "," ","N","N","               ","   ","N","N","N"})
AADD(aRegs,{"GCH","34","GCH_ULTPER","C",01,00,"Ult Pergunta","Ult Pergunta","Ult Pergunta","Buscar Ultima Pergunta?  ","Buscar Ultima Pergunta?  ","Buscar Ultima Pergunta?  ","@!                                           "," ","€€€€€€€€€€€€€€ ","'0'                                                                                                                                ","      ",00,"þÀ"," "," ","S","N","A","R"," "," ","0=Nao;1=Sim                                                                                                                     ","0=Sim;1=Nao                                                                                                                     ","0=Sim;1=Nao                                                                                                                     ","                    "," ","                                                                                ","   "," "," "," "," "," ","N","N","               ","   ","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "GCH_GRAFIC"
aHelp := { "Informe se este campo possuirá ",;
	" grafico de evolução a partir do ",;
	" historico de respostas do paciente."}
cHelp := "GCH_GRAFIC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GCH_ULTPER"
aHelp := { "Informe se este campo possuirá ",;
	" como inicializador padrão a resposta ",;
	" dessa pergunta no ultimo atendimento."}
cHelp := "GCH_ULTPER"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


aRegs  := {}
//Classificação de Risco
AADD(aRegs,{"BOS","01","BOS_FILIAL","C",FWSizeFilial()	,00,"Filial"			,"Sucursal"		,"Branch"			,"Filial do Sistema"		,"Suc. del sistema"			,"System branch"				,""		,"",""					,"",""		,01,""  ,"","","","N","A","R","" ,"","","","","","","","033","","N","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOS","02","BOS_CODPRO","C",06				,00,"Cod Programa"		,"Cod Programa"	,"Cod Programa"		,"Cod. programa de Saude"	,"Cod. programa de Saude"	,"Cod. programa de Saude"		,"@!"	,"","€€€€€€€€€€€€€€€"	,"",""		,01,"þÀ","","","","S","V","R","" ,"","","","","","","",""	,"","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOS","03","BOS_NROSEQ","C",06				,00,"Seq Alert"	,"Seq Alert"	,"Seq Alert"	,"Num Sequenc. do Alerta."	,"Num Sequenc. do Alerta."	,"Num Sequenc. do Alerta."	,"@!",""				,"€€€€€€€€€€€€€€","IIF(INCLUI, GETSXENUM('BOS','BOS_NROSEQ',, 1),BOS->BOS_NROSEQ)"	,""		,01,"ÿÀ"		,""		,""		,""		,"S"	,"V"	,"R"		,""		,""		,""									,""									,""									,""		,""		,""		,""		,""		,"S"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOS","04","BOS_RESUMO","C",80				,00,"Resumo		"	,"Resumo	"	,"Resumo	"	,"Resumo  do Alerta. "   	,"Resumo  do Alerta. "		,"Resumo  do Alerta. "  	,"@!",""				,"€€€€€€€€€€€€€€","																 "  ,""		,01,"ÿÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,""			 ,""			,""			,""		,""		,""		,""		,""		,"S"	,""		,"","N","N","N","",""})
AADD(aRegs,{"BOS","05","BOS_DATSIN","D",08				,00,"Data Inicio"	,"Data Inicio "	,"Data Inicio"	,"Data Inicio do Alerta  "	,"Data Inicio do Alerta  "		,"Data Inicio do Alerta  "	,"" ,""				,"€€€€€€€€€€€€€€",""																,""		,01,"ÿÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,""									,""									,""									,""		,""		,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOS","06","BOS_HORAIN","C",05   			,00,"Hora       "	,"Hora       "	,"Hora       "		,"Hora do Alerta     "	,"Hora do Alerta     " 		,"Hora do Alerta     	 "		,"99:99"	,"","€€€€€€€€€€€€€€"	,"",""		,01,"ÿÀ","","","","S","A","R","" ,"","","","","","","",""	,"","S","","","N","N","N","","N","N","N"})           
AADD(aRegs,{"BOS","07","BOS_TEXTO ","M",10				,00,"Texto Alert"		,"Texto Alert"	,"Texto Alert"		,"Texto do Alerta    "	,"Texto do Alerta    "	,"Texto do Alerta    "		,"@!"	,"","€€€€€€€€€€€€€€"	,"",""		,01,"ÿÀ","","","","S","A","R","" ,"","","","","","","",""	,"","S","","","N","N","N","","N","N","N"}) 
AADD(aRegs,{"BOS","08","BOS_ACAO  ","M",10				,00,"Acao  Alert"		,"Acao  Alert"	,"Acao  Alert"		,"Acao do Alerta     "	,"Acao  do Alerta    "	,"Acao  do Alerta    "		,"@!"	,"","€€€€€€€€€€€€€€"	,"",""		,01,"þÀ","","","","S","A","R","" ,"","","","","","","",""	,"","S","","","N","N","N","","N","N","N"}) 
AADD(aRegs,{"BOS","09","BOS_ORIGEM","C",30              ,00,"Origem Aler."	,"Origem Aler."	,"Origem Aler."	,"Origem Alerta		 " 	, "Origem Alerta         "	, "Origem Alerta         " ,"@!",""				,"€€€€€€€€€€€€€€"	,"FunName()"		,""		,	01,		"ÿÀ",		"",	"",	"",	"N",	"V",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOS","10","BOS_DESTIN","C",01				,00,"Destino    "		,"Destino    "	,"Destino    "		,"Destino do Aler.   "	,"Destino do Alert.   "	,"Destino do Alert.   "		,"@!" ,"Pertence('0123')","€€€€€€€€€€€€€€","'0'"																,""		,01,"ÿÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,"0=Paciente;1=Profissional;2=Promoção;3=Todos","0=Paciente;1=Profissional;2=Promoção;3=Todos","0=Paciente;1=Profissional;2=Promoção;3=Todos"	,""		,""		,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOS","11","BOS_CODSIN","C",06				,00,"Cod Sinaliz"		,"Cod Sinaliz"	,"Cod Sinaliz"		,"Cod. do Sinalizador"	,"Cod. do Sinalizador"	,"Cod. do Sinalizador"		,"@!"	,"","€€€€€€€€€€€€€€"	,"IIF(INCLUI, GETSXENUM('BOS','BOS_CODSIN',, 1),BOS->BOS_CODSIN)",""		,01,"þÀ","","","","S","V","R","" ,"","","","","","","",""	,"","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOS","12","BOS_DESSIN","C",40				,00,"Descrição  "	  	,"Descrição  "	,"Descrição  "		,"Descricao do Sinalizador "   ,"Descricao do Sinalizador "	,"Descricao do Sinalizador "  		,"@!","","€€€€€€€€€€€€€€"	,'IIf(!INCLUI,Posicione("BOJ",1,xFilial("BOJ")+BOS->BOS_CODSIN,"BOJ_ASSUNT")," ")',""		,01,"ÿÀ","","","","S","V","V","","",""			 ,""			,""				,"",""					  ,'Posicione("BOJ",1,xFilial("BOJ")+BOS->BOS_CODSIN,"BOJ_ASSUNT")',""	,"","S","","","N","N","N","",""})
AADD(aRegs,{"BOS","13","BOS_AUTOMA","C",01              ,00,"Alert Automat"	,"Alert Automat"	,"Alert Automat"	,"Alert Automatico ","Alert automatica "	,"Alert automatica ","@!" ,"Pertence('01')"	,"€€€€€€€€€€€€€€","'1'"																,""		,01,"þÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,"0=Não;1=Sim"						,"0=Não;1=Sim"						,"0=Não;1=Sim"						,""		,""		,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOS","14","BOS_VIDA  ","C",08              ,00,"Cod. Vida"		,"Cod. Vida"		,"Cod. Vida"		,"Codigo da Vida no Plano"	, "Codigo da Vida no Plano"	, "Codigo da Vida no Plano" ,"@!","HS_SeekRet('BTS','M->BOS_VIDA',1,.f.,'BOS_NOME','BTS_NOMUSR')"				,"€€€€€€€€€€€€€€"	,""		,"BTS"	,	01,		"þÀ",		"",	"",	"",	"S",	"A",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOS","15","BOS_NOME  ","C",70             	,00,"Nome Partic."	,"Nome Partic."	,"Nome Partic."	,"Participante do Programa"	, "Participante do Programa", "Participante do Programa","@!",""				,"€€€€€€€€€€€€€€"	,'IIf(!INCLUI,Posicione("BTS",1,xFilial("BTS")+BOS->BOS_VIDA,"BTS_NOMUSR")," ")'		,""		,	01,		"þÀ",		"",	"",	"",	"S",	"V",	"V",		"",	"",	"",	"",		"",		"",	"",	'Posicione("BTS",1,xFilial("BTS")+BOS->BOS_VIDA,"BTS_NOMUSR")',	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOS","16","BOS_STATUS","C",01 				,00,"Status Alert"		,"Status Alert"	,"Status Alert"	,"Status Status do Alerta"   , "Status do Alerta"	, "Status do Alerta"	,"@!","Pertence('01')"	,"€€€€€€€€€€€€€€"	,"'0'"	,""		,   01,		"ÿÀ",		"",	"",	"",	"S",	"V",	"R",		"", "","0=Pendente;1=Processado","0=Pendente;1=Processado","0=Pendente;1=Processado","","","","   "," ","N","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOS","17","BOS_TPALER","C",01 				,00,"Tipo Alerta"		,"Tipo Alerta"	,"Tipo Alerta"	,"Tipo do Alerta"   , "Tipo do Alerta"	, "Tipo do Alerta"	,"@!",""	,"€€€€€€€€€€€€€€"	,"'0'"	,""		,   01,		"ÿÀ",		"",	"",	"",	"S",	"A",	"R",		"", "","0=Internaçao;1=Agenda;2=Evento","0=Internaçao;1=Agenda;2=Evento","0=Internaçao;1=Agenda;2=Evento","","","",""," ","N","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOS","18","BOS_CODEVE","C",06 				,00,"Camp/Evento"		,"Camp/Evento"	,"Camp/Evento"	,"Campanhas / Eventos"   , "Campanhas / Eventos"	, "Campanhas / Eventos"	,"@!",""	,"€€€€€€€€€€€€€€"	,""	,""		,   01,		"ÿÀ",		"",	"",	"",	"S",	"V",	"R",		"", "","","","","","","",""," ","N","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOS","19","BOS_DATEVE","D",08 				,00,"Dt. Evento"		,"Dt. Evento"	,"Dt. Evento"	,"Data do Eventos"   , "Data do Eventos"	, "Data do Eventos"	,"@!",""	,"€€€€€€€€€€€€€€"	,""	,""		,   01,		"ÿÀ",		"",	"",	"",	"S",	"V",	"R",		"", "","","","","","","",""," ","N","","","N","N","N","","N","N","N"})

//AADD(aRegs,{"BOS","16","BOS_TIPO  ","C",01				,00,"Tipo Sinal."		,"Tipo Sinal."	,"Tipo Sinal."		,"Tipo do sinalizador"	,"Tipo do sinalizador"	,"Tipo do sinalizador"		,"@!" ,"Pertence('012')","€€€€€€€€€€€€€€","'0'"																,""		,01,"þÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,"0=Workflow;1=Sistema;2=SMS","0=Workflow;1=Sistema;2=SMS","0=Workflow;1=Sistema;2=SMS"	,""		,""		,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "BOS_FILIAL"
aHelp := { "Indica a filial do sistema."}
cHelp := "BOS_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOS_CODPRO"
aHelp := { "Indica o codigo do programa saude."}
cHelp := "BOS_CODPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOS_NROSEQ"
aHelp := { "Indica o Numero da ",;
			"Sequencia do Alerta."}
cHelp := "BOS_NROSEQ"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOS_RESUMO"
aHelp := { "Indica o Resumo  do Alerta."}
cHelp := "BOS_RESUMO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOS_DATSIN"                             
aHelp := { "Informe a data do disparo do ",;
			"sinalizador caso o programa ",;
			"tenha data de inicio e fim."}
cHelp := "BOS_DATSIN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOS_HORAIN"
aHelp := { "Indica a Hora do Sinalizador / Alerta."}
cHelp := "BOS_HORAIN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)    

//HELP - "BOS_TEXTO"
aHelp := { "Indica o Texto do Sinalizador / Alerta."}
cHelp := "BOS_TEXTO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 

//HELP - "BOS_ACAO"
aHelp := { "Indica a Açao do Sinalizador / Alerta."}
cHelp := "BOS_ACAO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 

//HELP - "BOS_ORIGEM"
aHelp := { "Indica a Origem do ",;
			"Sinalizador / Alerta."}
cHelp := "BOS_ORIGEM"

//HELP - "BOS_DESTIN"
aHelp := { "Indica o Destino do ",;
			"Sinalizador / Alerta."}
cHelp := "BOS_DESTIN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)
     
//HELP - "BOS_CODSIN"
aHelp := { "Informe o código do ",;
			"Sinalizador / Alerta."}
cHelp := "BOS_CODSIN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "BOS_DESSIN"
aHelp := { "Indica a Descrição do Sinalizador / ",;
			"Alerta da Promoção a Saude."}
cHelp := "BOS_DESSIN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOS_AUTOMA"
aHelp := { "Indica se haverá ",;
			"Alerta Automatico."}
cHelp := "BOS_AUTOMA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOS_VIDA"
aHelp := { "Indica o Codigo da Vida no ",;
			"Plano de Saude."}
cHelp := "BOS_VIDA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOS_NOME"
aHelp := { "Indica o Nome do Participante do ",;
			"Programa de Saude. "}
cHelp := "BOS_NOME"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOS_STATUS"
aHelp := { "Indica o Status do ",;
			"Sinalizador / Alerta."}
cHelp := "BOS_STATUS"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOS_TPALER"
aHelp := { "Indica o Tipo do ",;
			"Sinalizador / Alerta: ",;
			"0=Internacao;1=Agenda;2=Evento"}
cHelp := "BOS_TPALER"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOS_CODEVE"
aHelp := { "Indica o Codigo do Evento "}
cHelp := "BOS_CODEVE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOS_DATEVE"
aHelp := { "Indica a Data do Evento"}
cHelp := "BOS_DATEVE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)
                    
aRegs  := {}
AADD(aRegs,{"BOQ","01","BOQ_FILIAL","C",FWSizeFilial()	,00,"Filial      ","Sucursal    ","Branch      ","Filial do Sistema        ","Sucursal                 ","Branch of the System     	","@!                 ","                                                                           ","€€€€€€€€€€€€€€€","                                                          ","      ",01,"þÀ"," "," ","S","N"," "," "," ","","                                                                          ","                                                                ","                                                               ","",""," 															","033","","","","",""," "," ","",""," "," "," "})
AADD(aRegs,{"BOQ","02","BOQ_ITEM  ","C",06			 	,00,"Item Planj. ","Item Planj. ","Item Planj. ","Item Planej. Exame / Proc","Item Planej. Exame / Proc","Item Planej. Exame / Proc	","@!                 ","                                                                           ","€€€€€€€€€€€€€€ ","","      ",00,"þÀ"," "," ","S","S","V","R"," ","","                                                                          ","                                                                ","                                                               ","",""," 															","   ","","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOQ","03","BOQ_VIDA  ","C",08			 	,00,"Matric. Vida","Matric. Vida","Matric. Vida","Matricula da Vida        ","Matricula da Vida        ","Matricula da Vida        	","@!                 ","                                                                           ","€€€€€€€€€€€€€€ ","BOM->BOM_VIDA   	                                       ","      ",00,"þÀ"," "," ","S","S","V","R","€","","                                                                          ","                                                                ","                                                               ","",""," 															","   ","","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOQ","04","BOQ_ELEGIB","C",06			 	,00,"Cod Elegibil","Cod Elegibil","Cod Elegibil","Codigo da Elegibilidade  ","Codigo da Elegibilidade  ","Codigo da Elegibilidade  	","@!                 ","                                                                           ","€€€€€€€€€€€€€€ ","BOM->BOM_NROSEQ                                           ","      ",00,"þÀ"," "," ","S","S","V","R","€","","                                                                          ","                                                                ","                                                               ","",""," 															","   ","","","","","","N","N","","","N","N","N"})
//AADD(aRegs,{"BOQ","05","BOQ_NOME  ","C",70				,00,"Nome Partic.","Nome Partic.","Nome Partic.","Participante do Programa"	,"Participante do Programa","Participante do Programa	","@!			      ","																		    ","€€€€€€€€€€€€€€ ","iif(inclui, BOM->BOM_NOME ,   Posicione('BTS',1,xFilial('BTS')+BOQ->BOQ_VIDA,'BTS_NOMUSR')) ","		",01,"þÀ"," "," ","U","S","V","V"," ","","																		    ","																   ","																 ","","","															","	  ","","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOQ","05","BOQ_NOME  ","C",70,00,"Nome Partic.","Nome Partic.","Nome Partic.","Participante do Programa ","Participante do Programa ","Participante do Programa	","@!","","€€€€€€€€€€€€€€ ","iif(inclui,BOM->BOM_NOME,Posicione('BTS',1,xFilial('BTS')+BOQ->BOQ_VIDA,'BTS_NOMUSR'))","",01,"þÀ","","","S","S","V","V","","","","","","","","Posicione('BTS',1,xFilial('BTS')+BOQ->BOQ_VIDA,'BTS_NOMUSR')","","","","",""," ","N","N","","","N","N","N"})  
AADD(aRegs,{"BOQ","06","BOQ_CODTAB","C",02				,00,"Tab. Padrao ","Tab. Padrao ","Tab. Padrao ","Codigo Tabela Padrao     ","Codigo Tabela Padrao     ","Codigo Tabela Padrao     	","@!                 ","PlsVldBOQ()                                                                ","€€€€€€€€€€€€€€ ","                                                          ","PESPRO",00,"þÀ"," ","S","S","S","A","R"," ","","                                                                          ","                                                                ","                                                               ","",""," 															","   ","","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOQ","07","BOQ_PROCED","C",16				,00,"Cod.Proced. ","Cod.Proced. ","Cod.Proced. ","Codigo do Procedimento   ","Codigo do Procedimento   ","Codigo do Procedimento   	","@R 9999999999999999","PlsVldBOQ()                                                                ","€€€€€€€€€€€€€€ ","                                                          ","      ",00,"þÀ"," "," ","S","S","V","R"," ","","                                                                          ","                                                                ","                                                               ","",""," 															","   ","","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOQ","08","BOQ_DESPRO","C",230				,00,"Descr.Proced." 	 ,"Descr.Proced." 	,"Descr.Proced."	,"Descrição do Procedimento"	,"Descrição do Procedimento" 	,"Descrição do Procedimento"	,"@!"					,""									,"€€€€€€€€€€€€€€ " 	,"If(INCLUI,'',POSICIONE('BR8',3,XFILIAL('BR8')+BOQ->BOQ_PROCED+BOQ->BOQ_CODTAB,'BR8_DESCRI'))"		,""			,01		,"þÀ"	,"",""		,""		,"S"	,"V"	,"V"	,""		,""		,""	   				   						,""  				  			   			,""			   		   			  			,"",""	,"POSICIONE('BR8',3,XFILIAL('BR8')+BOQ->BOQ_PROCED+BOQ->BOQ_CODTAB,'BR8_DESCRI')"		,""	  ,""		,"S"	,""		,""		,"N"	,"N"	,"N"		,""		,""})
AADD(aRegs,{"BOQ","09","BOQ_DATSUG","D",08				,00,"Dt Sugerida ","Dt Sugerida ","Dt Sugerida ","Data Sugerida            ","Data Sugerida            ","Data Sugerida            	","                   ","                                                                           ","€€€€€€€€€€€€€€ ","                                                          ","      ",00,"þÀ"," "," ","S","S","A","R"," ","","                                                                          ","                                                                ","                                                               ","",""," 															","   ","","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOQ","10","BOQ_CODAGE","C",12				,00,"Cod. Age.   ","Cod. Age.   ","Cod. Age.   ","Codigo do Agendamento    ","Codigo do Agendamento    ","Codigo do Agendamento    	","@!                 ","                                                                           ","€€€€€€€€€€€€€€ ","                                                          ","      ",00,"þÀ"," "," ","S","S","V","R"," ","","                                                                          ","                                                                ","                                                               ","",""," 															","   ","","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOQ","11","BOQ_DATAGE","D",08				,00,"Dt Agendamen","Dt Agendçamen","Dt Agendamen","Data de Agendamento     ","Data de Agendamento      ","Data de Agendamento      	","                   ","                                                                           ","€€€€€€€€€€€€€€ ","CTOD('')                                              ","      ",00,"þÀ"," "," ","S","S","A","R"," ","","                                                                          ","                                                                ","                                                               ","",""," 															","   ","","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOQ","12","BOQ_HORAGE","C",05				,00,"Hr Agendamen","Hr Agendamen","Hr Agendamen","Hora de Agendamento      ","Hora de Agendamento      ","Hora de Agendamento      	","99.99              ","                                                                           ","€€€€€€€€€€€€€€ ","                                                          ","      ",00,"þÀ"," "," ","S","S","A","R"," ","","                                                                          ","                                                                ","                                                               ","",""," 															","   ","","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOQ","13","BOQ_STATUS","C",01				,00,"Status      ","Status      ","Status      ","Status do Exame/Proced   ","Status do Exame/Proced   ","Status do Exame/Proced   	","@!                 ","                                                                           ","€€€€€€€€€€€€€€ ","'0'                                                       ","      ",00,"þÀ"," "," ","S","S","V","R"," ","","0=Incluido;1=Lib Agenda;2=Agendado;3=Realizado;4=Nao Realizado           ","0=Incluido;1=Lib Agenda;2=Agendado;3=Realizado;4=Nao Realizado ","0=Incluido;1=Lib Agenda;2=Agendado;3=Realizado;4=Nao Realizado","",""," 															","   ","","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOQ","14","BOQ_PROGRA","C",06				,00,"Cod Programa","Cod Programa","Cod Programa","Cod. programa de saude   ","Cod. programa de saude   ","Cod. programa de saude   	","@!                 ","                                                                           ","€€€€€€€€€€€€€€ ","IIf(inclui, BOM->BOM_CODPRO,Posicione('BOA',1,xFilial('BOA')+BOQ->BOQ_PROGRA,'BOA_CODPRO'))","      ",00,"þÀ"," "," ","S","S","V","R"," ","","                                                                          ","                                                                ","                                                               ","","",'Posicione("BOA",1,xFilial("BOA")+BOQ->BOQ_PROGRA,"BOA_CODPRO")',"   ","","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOQ","15","BOQ_DESCRI","C",50				,00,"Desc.Program","Desc.Program","Desc.Program","Descrição do Programa    ","Descrição do Programa    ","Descrição do Programa   	","@!                 ","                                                                           ","€€€€€€€€€€€€€€ ","IIf(inclui, BOA->BOA_DESPRO,Posicione('BOA',1,xFilial('BOA')+BOQ->BOQ_PROGRA,'BOA_DESPRO'))","      ",00,"þÀ"," "," ","S","S","V","V"," ","","                                                                          ","                                                                ","                                                               ","","",'Posicione("BOA",1,xFilial("BOA")+BOQ->BOQ_PROGRA,"BOA_DESPRO")',"   ","","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOQ","16","BOQ_PREAGE","C",01				,00,"Pre Agenda  ","Pre Agenda  ","Pre Agenda  ","Pre Agendamento          ","Pre Agendamento          ","Pre Agendamento          	","@!                 ","                                                                           ","€€€€€€€€€€€€€€ ","                                                          ","      ",00,"þÀ"," "," ","S","S","A","R"," ","","0=Sim;1=Nao                                                               ","0=Sim;1=Nao                                                     ","0=Sim;1=Nao                                                    ","",""," 															","   ","","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOQ","17","BOQ_CODDIS","C",10				,00,"Cod. Dispon.","Cod. Dispon.","Cod. Dispon.","Codigo da Disponibilidade","Codigo da Disponibilidade","Codigo da Disponibilidade	","@!                 ","                                                                           ","€€€€€€€€€€€€€€ ","                                                          ","GM6   ",00,"þÀ"," "," ","S","S","A","R"," ","","                                                                          ","                                                                ","                                                               ","",""," 															","   ","","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOQ","18","BOQ_IDMARK","C",01				,00,"Id. Selecao ","Id. Selecao ","Id. Selecao ","Identificador de Selecao ","Identificador de Selecao ","Identificador de Selecao 	","                   ","                                                                           ","€€€€€€€€€€€€€€€","                                                          ","      ",00,"þÀ"," "," ","S","N","V","R"," ","","                                                                          ","                                                                ","                                                               ","",""," 															","   ","","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOQ","19","BOQ_RISCO ","C",02				,00,"Class. Risco","Class. Risco","Class. Risco","Grau da Class. do Risco  ","Grau da Class. do Risco  ","Grau da Class. do Risco  	","@!                 ","                                                                           ","€€€€€€€€€€€€€€","BOM->BOM_GRARIS                                            ","      ",00,"þÀ"," "," ","S","S","V","R"," ","","                                                                          ","                                                                ","                                                               ","",""," 															","   ","","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOQ","20","BOQ_MEDRSP","C",07				,00,"Prof. Resp"  ,"Prof. Resp"  ,"Prof. Resp"  ,"Profissional Responsavel ","Profissional Responsavel ","Profissional Responsavel 	","@!                 ","                                                                           ","€€€€€€€€€€€€€€","IIf(Type('aCodUsr[2]') # 'U',aCodUsr[2],  BOM->BOM_MEDRSP )","      ",00,"þÀ"," "," ","S","S","V","R"," ","","                                                                          ","                                                                ","                                                               ","",""," 															","   ","","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOQ","21","BOQ_NOMMED","C",30				,00,"Nome Profis.","Nome Profis.","Nome Profis.","Nome do Profissional Resp","Nome do Profissional Resp","Nome do Profissional Resp	","@!                 ",'																			',"€€€€€€€€€€€€€€","HS_IniPadr('SRA', 11, BOQ->BOQ_MEDRSP, 'RA_NOME')          ","      ",00,"þÀ"," "," ","S","S","V","V"," ","","                                                                          ","                                                                ","                                                               ","","","HS_IniPadr('SRA', 11, BOQ->BOQ_MEDRSP, 'RA_NOME')        ","   ","","","","","","N","N","","","N","N","N"})//IIf(inclui, SRA->RA_NOME ,   Posicione('SRA',11,xFilial('SRA')+BOQ->BOM_MEDRSP,'RA_NOME'))
AADD(aRegs,{"BOQ","22","BOQ_CODLOC","C",03				,00, "Cd.Local    "	,"Cd.Local    "	,"Cd.Local    "	,"Codigo Local Atend     ","Codigo Local Atend     ","Codigo Local Atend     ","@!",""					,"€€€€€€€€€€€€€€","BOM->BOM_CODLOC","",01,"þA","","S","","S","V","R","" ,"","","","","","","",""	,"","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOQ","23","BOQ_LOCAL ","C",30				,00, "Descricao   "	,"Descripcion " ,"Attend. Loc." ,"Local Atendimento      ","Lugar de Atencion      ","Attendance location    ","@!",""					,"€€€€€€€€€€€€€€ ","PLSConLoc(BOQ->BOQ_CODLOC)","      ",01,"‚À"," "," "," ","S","V","V"," ","" ,"" ,"" ,"","","","Posicione('BD1',1,xFilial('BD1')+PlsIntPad()+BOQ->BOQ_CODLOC,'BD1_DESLOC')","   "," ","S"," "," ","N","N","N","               ","   ","N","N","N"})
AADD(aRegs,{"BOQ","24","BOQ_CHVEXA","C",40				,00, "Chave Proced"	,"Chave Proced" ,"Chave Proced" ,"Proc/Exame plano(BD6) ","Proc/Exame plano(BD6) ","Proc/Exame plano(BD6) 	 ","@!",""					,"€€€€€€€€€€€€€€€","","      ",01,"‚À"," "," "," ","S","V","R"," ","" ,"" ,"" ,"","","","","   "," ","S"," "," ","N","N","N","               ","   ","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 	aAdd(aArqUpd, aRegs[i,1])
 EndIf

 dbSetOrder(2)
 lInclui := !DbSeek(aRegs[i, 3])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SX3", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
     Loop
    Else
     FieldPut(j,aRegs[i,j])
    EndIf
   Endif
  Next
 MsUnlock()
Next i
RestArea(aArea) 

//HELP - "BOQ_FILIAL"
aHelp := { "Indica a filial do sistema."}
cHelp := "BOQ_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOQ_ITEM"
aHelp := { "Indica o Item do Planejamento,",;
			" Exame / Procedimento."}
cHelp := "BOQ_ITEM"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica o código da vida do paciente."}
cHelp := "BOQ_VIDA  "
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica o Código da elegibilidade."}
cHelp := "BOQ_ELEGIB"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica o nome do paciente referente",;
		" ao codigo da vida."}
cHelp := "BOQ_NOME "
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Informe o codigo da tabela ",;
		" padrão do procedimento."}
cHelp := "BOQ_CODTAB"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica o codigo do procedimento."}
cHelp := "BOQ_PROCED"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)    

aHelp := { "Indica a Descrição do Procedimento."}
cHelp := "BOQ_DESPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica a data sugerida para ",;
		" agendamento de exame/procedimento."}
cHelp := "BOQ_DATSUG"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica o Código gerado ",;
 		" do agendamento."}
cHelp := "BOQ_CODAGE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica a data de agendamento",;
		" para realizaçao do exame/procedimento."}
cHelp := "BOQ_DATAGE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica a hora de agendamento",;
	" para realizaçao do exame/procedimento."}
cHelp := "BOQ_HORAGE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica do planejamento."}
cHelp := "BOQ_STATUS"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica o Código do programa ",;
	" da Promocao á Saúde."}
cHelp := "BOQ_PROGRA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica se é pré-agendamento ou não."}
cHelp := "BOQ_PREAGE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica o Código da Disponibilidade",;
	" do medico."}
cHelp := "BOQ_CODDIS"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indca o Identificador de Seleção."}
cHelp := "BOQ_IDMARK"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica a Classificaçao ",;
	" de Risco no Programa de Saude."}
cHelp := "BOQ_RISCO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica o Profissional ",;
	" Responsavel no Programa de Saude."}
cHelp := "BOQ_MEDRSP"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica o Nome do ",;
	" Profisisonal Responsavel."}
cHelp := "BOQ_NOMMED"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)
      
aHelp := { "Indica a chave do Procedimento ",;
			"/ Exame plano(BD6)."}
cHelp := "BOQ_CHVEXA"           
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}
AADD(aRegs,{"GM8","67","GM8_PROMO " ,"C",01, 00,	"Promocao?   "	, "Promocao?   "	,"Promocao?   "	,"Promocao Saude?          "   , "Promocao Saude?          "	, "Promocao Saude?          " 	,"@!","" ,"€€€€€€€€€€€€€€ "	,"'0'"	,""	,	01,    	"þA",       "", "", "S", "S",	"A",	"R","",	"",	"0=Nao;1=Sim",	"0=Nao;1=Sim",		"0=Nao;1=Sim",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"GM8","68","GM8_PROGRA" ,"C",06, 00,	"Ite Planejam"	, "Ite Planejam"	,"Ite Planejam"	,"Codigo Item Planejamento "   , "Codigo Item Planejamento "	, "Codigo Item Planejamento " 	,"@!","" ,"€€€€€€€€€€€€€€ "	,""	    ,""	,	01,    	"þA",       "", "", "S", "S",	"V",	"R","",	"",	"",				"",					"",					"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"GM8","69","GM8_EVENTO" ,"C",06, 00,	"Cod. Evento "	, "Cod. Evento "	,"Cod. Evento "	,"Codigo do Evento         "   , "Codigo do Evento         "	, "Codigo do Evento         " 	,"@!","" ,"€€€€€€€€€€€€€€ "	,""		,""	,	01,    	"þA",       "", "", "S", "S",	"V",	"R","",	"",	"",				"",					"",					"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"GM8","70","GM8_DSEVEN" ,"C",40, 00,	"Descr Evento"	, "Descr Evento"	,"Descr Evento"	,"Descricao do Evento      "   , "Descricao do Evento      "	, "Descricao do Evento      " 	,"@!","" ,"€€€€€€€€€€€€€€ "	,"Posicione('SX5',1,xFilial('SX5')+'ZS'+GM8->GM8_EVENTO,'X5_DESCRI')                                                              "	    ,""	,	01,    	"þA",       "", "", " ", "S",	"V",	"V","",	"",	"",				"",					"",					"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i
 
aHelp := { "Indica se o paciente agendado",;
	" veio de um Programa da Promoção da Saude."}
cHelp := "GM8_PROMO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica o Código da Promocao",;
	" á Saúde do paciente agendado."}
cHelp := "GM8_PROGRA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica o Codigo do Evento"}
cHelp := "GM8_EVENTO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica a Descrição do Evento."}
cHelp := "GM8_DSEVEN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


aRegs  := {}
AADD(aRegs,{"BOT","01","BOT_FILIAL"	,"C",FWSizeFilial()	,00	,"Filial"	,"Sucursal"	,"Branch"	,"Filial do Sistema"		,"Sucursal"					,"Branch of the System"		,"@!"		,"","€€€€€€€€€€€€€€€","","",01,"þÀ","","","S","N"," "," ","","","","","","","","","033"	,"","","","",""," "," ","","","N","N","N"})
AADD(aRegs,{"BOT","02","BOT_MATVID"	,"C",08				,00,"Vida"		,"Vida"		,"Vida"		,"Matricula da Vida"		,"Matricula da Vida"		,"Matricula da Vida"		,"@!"		,"","€€€€€€€€€€€€€€ ","","",00,"þÀ","","","S","S","V","R","","","","","","","","",""	,"","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOT","03","BOT_DATA  "	,"D",08				,00,"Data"		,"Data"		,"Data"		,"Data Contato Telefonico"	,"Data Contato Telefonico"	,"Data Contato Telefonico"	,"  "		,"","€€€€€€€€€€€€€€ ","","",00,"þÀ","","","S","S","V","R","","","","","","","","",""	,"","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOT","04","BOT_HORA  "	,"C",08				,00,"Hora Contato"		,"Hora Contato"		,"Hora Contato"		,"Hora Contato Telefonico"	,"Hora Contato Telefonico"	,"Hora Contato Telefonico"	,"99:99:99"	,"","€€€€€€€€€€€€€€ ","","",00,"þÀ","","","S","S","V","R","","","","","","","","",""	,"","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOT","05","BOT_TELEFO"	,"C",15				,00,"Telefone"	,"Telefone"	,"Telefone"	,"Telefone Principal"		,"Telefone Principal"		,"Telefone Principal"		,"@!"		,"","€€€€€€€€€€€€€€ ","","",00,"þÀ","","","S","S","A","R","","","","","","","","",""	,"","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOT","06","BOT_HISTOR"	,"M",10				,00,"Historico"	,"Historico","Historico","Historico dos Contatos"	,"Historico dos Contatos"	,"Historico dos Contatos"	,""			,"","€€€€€€€€€€€€€€ ","","",00,"þÀ","","","S","S","A","R","","","","","","","","",""	,"","","","","","N","N","","","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "BOT_FILIAL"
aHelp := { "Indica a filial do sistema."}
cHelp := "BOT_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica a matricula da Vida ",;
	" no cadastro de Vidas - BTS."}
cHelp := "BOT_MATVID"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica a Data em que houve ",;
		"inclusão no histórico de ",;
		"contatos telefônicos."}
cHelp := "BOT_DATA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica a Hora em que houve ",;
		"inclusão no histórico de ",;
		"contatos telefônicos."}
cHelp := "BOT_HORA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica o numero de Telefone",;
		   " Principal para contato."}
cHelp := "BOT_TELEFO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica o Histórico dos ",;
			"contatos telefonicos."}
cHelp := "BOT_HISTOR"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}
AADD(aRegs,{"BOU","01","BOU_FILIAL"	,"C",FWSizeFilial()	,00	,"Filial"		,"Sucursal"		,"Branch"		,"Filial do Sistema"		,"Sucursal"					,"Branch of the System"		,"@!"	,"","€€€€€€€€€€€€€€€","","",01,"þÀ","","","S","N","","","","","","","","","","","033","","","","",""," "," ","","","N","N","N"})
AADD(aRegs,{"BOU","02","BOU_CODSIN"	,"C",06				,00,"Cod Sinaliz"	,"Cod Sinaliz"	,"Cod Sinaliz"	,"Codigo do Sinalizador"	,"Codigo do Sinalizador"	,"Codigo do Sinalizador"	,"@!"	,"","€€€€€€€€€€€€€€€" ,"IIF(INCLUI,M->BOJ_CODSIN,BOJ->BOJ_CODSIN)","",00,"þÀ","","","S","S","V","R","","","","","","","","","" ,"","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOU","03","BOU_EMAIL "	,"C",60				,00,"Email"			,"Email"		,"Email"		,"Email para Sinalizacao"	,"Email para Sinalizacao"	,"Email para Sinalizacao"	,"@!"	,"","€€€€€€€€€€€€€€" ,"","",00,"þÀ","","","S","S","A","R","","","","","","","","","" ,"","","","","","N","N","","","N","N","N"})
AADD(aRegs,{"BOU","04","BOU_TIPENV"	,"C",01				,00,"Tipo Envio"	,"Tipo Envio"	,"Tipo Envio"	,"Tipo de Envio do Email" 	,"Tipo de Envio do Email"	,"Tipo de Envio do Email"	,"@!"	,"","€€€€€€€€€€€€€€" ,"'1'","",00,"þÀ","","","S","S","A","R","","","0=Cópia;1=Cópia Oculta","0=Cópia;1=Cópia Oculta","0=Cópia;1=Cópia Oculta","","","","","","","","","","N","N","","","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "BOU_FILIAL"
aHelp := { "Indica a filial do sistema."}
cHelp := "BOU_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica o código do Sinalizador",;
	" da tabela BOU."}
cHelp := "BOU_CODSIN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica o email para envio ",;
	" do sinalizador."}
cHelp := "BOU_EMAIL "
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Indica se o email será  ",;
	" com cópia ou com cópia oculta."}
cHelp := "BOU_TIPENV"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}

AADD(aRegs,{"BTS","78","BTS_COMUNI","C",01,00,"Pref. Comuni","Pref. Comuni","Pref. Comuni","Preferencia Comunicacao  ","Preferencia Comunicacao  ","Preferencia Comunicacao  ","@!                                           ","Pertence('012')                                                                                                                  ","€€€€€€€€€€€€€€ ","'0'                                                                                                               ","      ",01,"þA"," "," "," ","S","A","R"," "," ","0=Workflow;1=SMS;2=Ambos                                                                                                        "," "," ","                    "," ","                                                                                ","   ","2","S"," "," ","N","N","N","               ","   ","N","N","N"})
dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i


aHelp := { "Indica a Preferencia ",;
		" de Comunicação."}
cHelp := "BTS_COMUNI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


aRegs  := {}
//Classificação de Risco
AADD(aRegs,{"BOV","01","BOV_FILIAL","C",FWSizeFilial()	,00,"Filial"			,"Sucursal"	   	,"Branch"			,"Filial do Sistema"		,"Suc. del sistema"			,"System branch"				,""		,""				,""					,"",""		,01,""  ,"","","","N","A","R","" ,"","","","","","","","033","","N","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOV","02","BOV_CODPRO","C",06				,00,"Cod Programa"		,"Cod Programa"	,"Cod Programa"		,"Cod. programa de Saude"	,"Cod. programa de Saude"	,"Cod. programa de Saude"		,"@!"	,""				,"€€€€€€€€€€€€€€€"	,"",""		,01,"þÀ","","","","S","V","R","" ,"","","","","","","",""	,"","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOV","03","BOV_ITEM"  ,"C",03				,00,"Item Pergunta"		,"Item Pergunta","Item Pergunta"	,"Item Pergunta"			,"Item Pergunta"			,"Item Pergunta"			  	,"@!"	,""				,"€€€€€€€€€€€€€€"	,"",""		,01,"þÀ","","","","S","V","R","" ,"","","","","","","",""	,"","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOV","04","BOV_CODPER","C",50				,00,"Cod.Pergunta"		,"Cod.Pergunta"	,"Cod.Pergunta"		,"Codigo Pergunta Ananmnese","Codigo Pergunta Ananmnese","Codigo Pergunta Ananmnese"	,""		,"PlsPro01Vld()","€€€€€€€€€€€€€€"	,"","GCH"	,01,"ÿÀ","","","","S","A","R","" ,"","","","","","","",""	,"","N","","","N","N","N","","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "BOV_FILIAL"
aHelp := { "Indica a filial do sistema."}
cHelp := "BOV_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOV_CODPRO"
aHelp := { "Indica o codigo do programa saude."}
cHelp := "BOV_CODPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOV_ITEM"
aHelp := { "Indica o Item da ",;
			"Pergunta Ananmnese."}
cHelp := "BOV_ITEM"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOV_CODPER"
aHelp := { "Informe o Codigo da pergunta ",;
	"do questionario da Anamnese ",;
	"que será considerado para a ",;
	"a evolução do Relatorio da Promoção."}
cHelp := "BOV_CODPER"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 

aRegs  := {}
AADD(aRegs,{"GCS","54","GCS_LOCPLS","C",03,00,"Setor Pls   ","Setor Pls   ","Setor Pls   ","Codigo do Setor no PLS   ","Codigo do Setor no PLS   ","Codigo do Setor no PLS   ","@!                                           "," ","€€€€€€€€€€€€€€ "," ","BD1PLS",00,"þÀ"," "," ","S","S","A","R"," "," "," "," "," ","                    "," ","                                                                                ","   "," "," "," "," "," ","N","N","               ","   ","N","N","N"})
AADD(aRegs,{"GCS","55","GCS_PMTATE","C",01,00,"Atend.Direto","Atend.Direto"	,"Atend.Direto"	,"Permite Atend. Direto  ","Permite Atend. Direto  "	,"Permite Atend. Direto  ","@!" 	 ,"Pertence('01')"	,"€€€€€€€€€€€€€€","'0'"														   		,""		 ,01,"þÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,"0=Não;1=Sim"						,"0=Não;1=Sim"						,"0=Não;1=Sim"						,""		,""	   			,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "GCS_LOCPLS"
aHelp := { "Informe o Codigo do Setor ",;
	"de atendimento do Modulo ",;
	"Plano de Saude que será vinculado ",;
	"ao Codigo deste Setor de Atendimento."}
cHelp := "GCS_LOCPLS"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "GCS_PMTATE"
aHelp := { "Informe se o setor permite ",;
	"atendimento direto sem necessidade ",;
	"do processo de recepcao!"}
cHelp := "GCS_PMTATE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

aRegs  := {}
 AADD(aRegs,{"GBH","70","GBH_USUARI","C",17,00,"Carteirinha ","            ","            ","Carteirinha  no PLS      ","                         ","                         ","@!                                           "," ","€€€€€€€€€€€€€€ "," ","      ",00,"þÀ"," "," ","S","S","V","R"," "," "," "," "," ","                    "," ","                                                                                ","   ","1"," "," "," "," ","N","N","               ","   ","N","N","N"})
 AADD(aRegs,{"GBH","04","GBH_NOME  ","C",45,00,"Paciente    ","Paciente    ","Patient     ","Nome do Paciente         ","Nombre del Paciente      ","Patient Name             ","@!                                           ","NaoVazio() .And. HS_VerDigi(M->GBH_NOME).AND. HS_VERBTS(2,M->GBH_NOME)                                                          ","€€€€€€€€€€€€€€"," ","      ",01,"…€"," "," "," ","S","A","R"," "," "," "," "," ","                    "," ","                                                                                ","   ","1","N"," "," ","N","N","N","               ","   ","N","N","N"})
 AADD(aRegs,{"GBH","68","GBH_MATVID","C",08,00,"Codig. Vida ","            ","            ","Codigo da  Vida no PLS   ","                         ","                         ","@!                                           "," ","€€€€€€€€€€€€€€ "," ","      ",00,"þÀ"," "," ","S","N","V","R"," "," "," "," "," ","                    "," ","                                                                                ","   ","1"," "," "," "," ","N","N","               ","   ","N","N","N"})


dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 	aAdd(aArqUpd, aRegs[i,1])
 EndIf

 dbSetOrder(2)
 lInclui := !DbSeek(aRegs[i, 3])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SX3", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
     Loop
    Else
     FieldPut(j,aRegs[i,j])
    EndIf
   Endif
  Next
 MsUnlock()
Next i

//HELP - "GBH_USUARI"
aHelp := { "Este Campo faz Referencia ",;
	"  a Carteirinha do Beneficiário do Modulo ",;
	" Plano de Saude  "}
cHelp := "GBH_USUARI"

//HELP - "GBH_NOME"
aHelp := { "Informe o nome do paciente."}
cHelp := "GBH_NOME"

//HELP - "GBH_MATVID"
aHelp := { "Numero da Vida no Cadastro de Vidas ",;
		"do plano de Saude Tabela BTS – Vidas. ",;
		"Este campo é responsável pela a ",;
		"Integração entre o Modulo PLS e RDC"}
cHelp := "GBH_MATVID"

aRegs  := {}
AADD(aRegs,{"GBJ","71","GBJ_PMTATE","C",01,00,"Atend.Direto","Atend.Direto"	,"Atend.Direto"	,"Permite Atend. Direto  ","Permite Atend. Direto  "	,"Permite Atend. Direto  ","@!" 	 ,"Pertence('01')"	,"€€€€€€€€€€€€€€","'0'"														   		,""		 ,01,"þÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,"0=Não;1=Sim"						,"0=Não;1=Sim"						,"0=Não;1=Sim"						,""		,""	   			,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "GBJ_PMTATE"
aHelp := { "Informe se o profissional esta ",;
	"autorizado a realizar atendimento direto ",;
	"sem necessidade do processo de recepcao!"}
cHelp := "GBJ_PMTATE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)   

aRegs  := {}
AADD(aRegs,{"GCY","C8","GCY_HORAGE" ,"C",05, 00,	"Hora Agenda "	, "Hora Agenda "	,"Hora Agenda "	,"Horario do agendamento   "   , "Horario do agendamento   "	, "Horario do agendamento   " 	,"99:99","" ,"€€€€€€€€€€€€€€ "	,""	    ,""	,	01,    	"þA",       "", "", " ", "S",	"V",	"R","",	"",	"",				"",					"",					"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "GCY_HORAGE"
aHelp := { "Horario do agendamento que ",;
			"originou o atendimento!"}
cHelp := "GCY_HORAGE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)   
aRegs  := {}
//Classificação de Risco
AADD(aRegs,{"BOY","01","BOY_FILIAL","C",FWSizeFilial()	,00,"Filial"			,"Sucursal"	   	,"Branch"			,"Filial do Sistema"		,"Suc. del sistema"			,"System branch"				,""		,"",""					,"",""		,01,""  ,"","","","N","A","R","" ,"","","","","","","","033","","N","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOY","02","BOY_CODPRO","C",06				,00,"Cod Programa"		,"Cod Programa"	,"Cod Programa"		,"Cod. programa de Saude"	,"Cod. programa de Saude"	,"Cod. programa de Saude"		,"@!"	,"","€€€€€€€€€€€€€€€"	,"",""		,01,"þÀ","","","","S","V","R","" ,"","","","","","","",""	,"","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOY","03","BOY_META  ","N",03,				00,"Meta de Cons"   ,"Meta de Cons"	,"Meta de Cons" ,"Meta de Consultas"		,"Meta de Consultas"			,"Meta de Consultas"		,"@E 999",""				,"€€€€€€€€€€€€€€",""																,""		 ,01,"þÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,""									,""									,""									,""		,""	   			,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOY","04","BOY_CONPAD","C",16,				00,"Proc. Padrao"	,"Proc. Padrao"	,"Proc. Padrao" ,"Procedimento Padrao"		,"Procedimento Padrao"			,"Procedimento Padrao"		,"@!" 	 ,""				,"€€€€€€€€€€€€€€",""																,"BR8PRO",01,"þÀ"		,""		,""		,""		,"S"	,"A"	,"R"		,""		,""		,""									,""									,""									,""		,""	   			,""		,""		,""		,"N"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOY","05","BOY_DESPRO","C",230,				00,"Descrição" 	 ,"Descrição" 	,"Descrição"	,"Descrição do Procedimento"	,"Descrição do Procedimento" 	,"Descrição do Procedimento"	,"@!"					,""									,"€€€€€€€€€€€€€€" 	,"If(INCLUI,'',POSICIONE('BR8',8,XFILIAL('BR8')+BOY->BOY_CONPAD,'BR8_DESCRI'))"		,""			,01		,"þÀ"	,"",""		,""		,"S"	,"V"	,"V"	,""		,""		,""	   				   						,""  				  			   			,""			   		   			  			,"",""	,"POSICIONE('BR8',8,XFILIAL('BR8')+BOY->BOY_CONPAD,'BR8_DESCRI')"		,""	  ,""		,"S"	,""		,""		,"N"	,"N"	,"N"		,""		,""})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

//HELP - "BOY_FILIAL"
aHelp := { "Indica a filial do sistema."}
cHelp := "BOY_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)   

//HELP - "BOY_CODPRO"
aHelp := { "Indica o codigo do programa saude."}
cHelp := "BOY_CODPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

//HELP - "BOY_META"
aHelp := { "Define a Meta de Consultas para",; 
	"o Programa."}
cHelp := "BOY_META"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOY_CONPAD"
aHelp := { "Informe o procedimento padrão.",;
	"do Programa"}
cHelp := "BOY_CONPAD"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOY_DESPRO"
aHelp := { "Indica a Descrição do Procedimento."}
cHelp := "BOY_DESPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun?ao    ³ GeraSIX  ³ Autor ³ Saude                 ³ Data ³04/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri?ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GeraSIX()
Local aArea 		:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aSIX  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aAdd(aSIX,{	"BOA",;//INDICE
				"1",;//ORDEM
				"BOA_FILIAL+BOA_CODPRO",;//CHAVE
				"Filial+Cod.do Programa",;//DESCRICAO
				"",; //DESCSPA
				"",; //DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ                                                                                                                                          ","Cod Programa                                                         ","Cod Programa                                                         ","Cod Programa                                                         ","U","                                                                                                                                                                ","          ","N"})

aAdd(aSIX,{	"BOB",;//INDICE
				"1",;//ORDEM
				"BOB_FILIAL+BOB_CODPRO+BOB_ITEM",;//CHAVE
				"Filial+Cod.Procedimento+Item",;//DESCRICAO
				"",; //DESCSPA
				"",; //DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ
				
aAdd(aSIX,{	"BOB",;//INDICE
				"2",;//ORDEM
				"BOB_FILIAL+BOB_GRAU+BOB_CODPRO",;//CHAVE
				"Filial+Grau",;//DESCRICAO
				"",; //DESCSPA
				"",; //DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ				

aAdd(aSIX,{	"BOC",;//INDICE
				"1",;//ORDEM
				"BOC_FILIAL+BOC_CODPRO+BOC_REGRA",;//CHAVE
				"Filial+Cod.Programa+Regra",;//DESCRICAO
				"",; //DESCSPA
				"",; //DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ
				
aAdd(aSIX,{	"BOP",;//INDICE
				"1",;//ORDEM
				"BOP_FILIAL+BOP_ITEREG+BOP_TIPELE",;//CHAVE
				"Filial+Cod.Regra+Tipo Elegibilidade",;//DESCRICAO
				"",; //DESCSPA
				"",; //DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ				

aAdd(aSIX,{	"BOD",;//INDICE
				"1",;//ORDEM
				"BOD_FILIAL+BOD_CODPRO+BOD_ITEM+BOD_PROCED",;//CHAVE
				"Filial+Cod.Procedimento+Item+Cod.Procedimento",;//DESCRICAO
				"",; //DESCSPA
				"",; //DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ  
				
aAdd(aSIX,{	"BOD",;//INDICE
				"2",;//ORDEM
				"BOD_FILIAL+BOD_CODTAB+BOD_PROCED+BOD_RISCO",;//CHAVE
				"Filial+Cod. Tabela+Procedimento+Risco",;//DESCRICAO
				"",;//DESCSPA
				"",;//DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ				

aAdd(aSIX,{	"BOE",;//INDICE
				"1",;//ORDEM
				"BOE_FILIAL+BOE_CODPRO+BOE_ITEM+BOE_TRATAM",;//CHAVE
				"Filial+Cod.Procedimento+Item+Tratamento",;//DESCRICAO
				"",; //DESCSPA
				"",; //DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ

aAdd(aSIX,{	"BOF",;//INDICE
				"1",;//ORDEM
				"BOF_FILIAL+BOF_CODPRO+BOF_ITEM+BOF_CODMED",;//CHAVE
				"Filial+Cod.Procedimento+Item+Cod.Medicamento",;//DESCRICAO
				"",; //DESCSPA
				"",; //DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ

aAdd(aSIX,{	"BOG",;//INDICE
				"1",;//ORDEM
				"BOG_FILIAL+BOG_CODPRO+BOG_ITEM+BOG_CODCAM",;//CHAVE
				"Filial+Cod.Campanha",;//DESCRICAO
				"",; //DESCSPA
				"",; //DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ

aAdd(aSIX,{	"BOH",;//INDICE
				"1",;//ORDEM
				"BOH_FILIAL+BOH_CODPRO+BOH_ITEM+BOH_CODSIN",;//CHAVE
				"Filial+Cod.Sinalizador",;//DESCRICAO
				"",; //DESCSPA
				"",; //DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ

aAdd(aSIX,{	"BOI",;//INDICE
				"1",;//ORDEM
				"BOI_FILIAL+BOI_CODPRO+BOI_ITEM+BOI_CODIND",;//CHAVE
				"Filial+Cod.Indicador",;//DESCRICAO
				"",;//DESCSPA
				"",;//DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ

aAdd(aSIX,{	"BOM",;//INDICE
				"1",;//ORDEM
				"BOM_FILIAL+BOM_CODPRO+BOM_VIDA+BOM_STATUS",;//CHAVE
				"Filial+Cod.Programa+Cod. Vida+Status",;//DESCRICAO
				"",;//DESCSPA
				"",;//DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ

aAdd(aSIX,{	"BOM",;//INDICE
				"2",;//ORDEM
				"BOM_FILIAL+BOM_NROSEQ",;//CHAVE
				"Filial+Num. Sequencial da Elg.",;//DESCRICAO
				"",;//DESCSPA
				"",;//DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ

aAdd(aSIX,{	"BOM",;//INDICE
				"3",;//ORDEM
				"BOM_FILIAL+BOM_VIDA+BOM_STATUS",;//CHAVE
				"Filial+Cod. Vida+Status",;//DESCRICAO
				"",;//DESCSPA
				"",;//DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ

aAdd(aSIX,{	"BOM",;//INDICE
				"4",;//ORDEM
				"BOM_FILIAL+BOM_NOME",;//CHAVE
				"Filial+Nome",;//DESCRICAO
				"",;//DESCSPA
				"",;//DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ
				
AADD(aSIX,{ "BOM",;
			"5",;
			"BOM_FILIAL+BOM_CODPRO+BOM_VIDA+BOM_GRARIS",;
			"Cod Programa+Cod. Vida+Grau Risco  ",;
			"Cod Programa+Cod. Vida+Grau Risco  ",;
			"Cod Programa+Cod. Vida+Grau Risco  ",;
			"S",;//PROPRI
			"",;//F3
			"",;//NICKNAME
			""})//SHOWPESQ
				
aAdd(aSIX,{	"BOJ",;//INDICE
				"1",;//ORDEM
				"BOJ_FILIAL+BOJ_CODSIN",;//CHAVE
				"Filial+Cod.Sinalizador",;//DESCRICAO
				"",;//DESCSPA
				"",;//DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ

//AADD(aSIX,{"BOA","1","GTQ_FILIAL+GTQ_CODIGO

aAdd(aSIX,{	"BON",;//INDICE
				"1",;//ORDEM
				"BON_FILIAL+BON_CODIGO",;//CHAVE
				"Filial+Codigo",;//DESCRICAO
				"",;//DESCSPA
				"",;//DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ

AADD(aSIX,{	"BOO",;
				"1",;
				"BOO_FILIAL+BOO_CODIGO+BOO_ITEM",;
				"FILIAL+CODIGO+ITEM",;
				"FILIAL+CODIGO+ITEM",;
				"FILIAL+CODIGO+ITEM",;
				"S",;
				"",;
				"",;
				"S"})
/*				
AADD(aSIX,{	"BOP",;
				"1",;
				"BOP_FILIAL+BOP_CODTAB+BOP_CODMED+BOP_CODIGO",;
				"Filial+Cod. Tabela+Cod. Procedimento+Codigo",;
				"Filial+Cod. Tabela+Cod. Procedimento+Codigo",;
				"Filial+Cod. Tabela+Cod. Procedimento+Codigo",;
				"U",;
				"",;
				"",;
				"S"})
*/
aAdd(aSIX,{	"BOS",;//INDICE
				"1",;//ORDEM
				"BOS_FILIAL+BOS_NROSEQ",;//CHAVE
				"Filial+Nro Seq Ale.",;//DESCRICAO
				"",;//DESCSPA
				"",;//DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ 
				
				
aAdd(aSIX,{	"BOS",;//INDICE
				"2",;//ORDEM
				"BOS_FILIAL+BOS_CODSIN",;//CHAVE
				"Filial+Cod Sinaliz.",;//DESCRICAO
				"",;//DESCSPA
				"",;//DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ


aAdd(aSIX,{	"BOS",;//INDICE
				"3",;//ORDEM
				"BOS_FILIAL+BOS_VIDA+BOS_CODPRO ",;//CHAVE
				"Filial+Cod. Vida+Cod Programa",;//DESCRICAO
				"",;//DESCSPA
				"",;//DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ
				
aAdd(aSIX,{	"BOS",;//INDICE
				"4",;//ORDEM
				"BOS_FILIAL+BOS_CODPRO+BOS_VIDA+BOS_CODEVE+DTOS(BOS_DATEVE) ",;//CHAVE
				"Filial+Cod Programa+Cod. Vida+Cod. Evento+Data Evento",;//DESCRICAO
				"",;//DESCSPA
				"",;//DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ				

aAdd(aSIX,{	"BOQ",;//INDICE
				"1",;//ORDEM
				"BOQ_FILIAL+BOQ_ITEM+BOQ_VIDA+BOQ_ELEGIB+BOQ_CODTAB+BOQ_PROCED+DTOS(BOQ_DATSUG)+BOQ_CODAGE",;//CHAVE
				"Filial+Item+Vida+Elegibilidade+Cod Tabela+Procedimento+Dt Sugerida+co ",;//DESCRICAO
				"",;//DESCSPA
				"",;//DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ




aAdd(aSIX,{	"BOQ",;//INDICE
				"2",;//ORDEM
				"BOQ_FILIAL+BOQ_VIDA+BOQ_ELEGIB",;//CHAVE
				"Filial+Vida+Elegibilidade",;//DESCRICAO
				"",;//DESCSPA
				"",;//DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ
				
aAdd(aSIX,{	"BOQ",;//INDICE
				"3",;//ORDEM
				"BOQ_FILIAL+BOQ_PROGRA",;//CHAVE
				"Filial+Programa",;//DESCRICAO
				"",;//DESCSPA
				"",;//DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ
				
aAdd(aSIX,{	"BOQ",;//INDICE
				"4",;//ORDEM
				"BOQ_FILIAL+BOQ_VIDA+BOQ_STATUS",;//CHAVE
				"Filial+Vida+Status",;//DESCRICAO
				"",;//DESCSPA
				"",;//DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ
aAdd(aSIX,{	"BOQ",;//INDICE
				"5",;//ORDEM
				"BOQ_FILIAL+BOQ_CHVEXA",;//CHAVE
				"Filial+Chave BD6",;//DESCRICAO
				"",;//DESCSPA
				"",;//DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ
aAdd(aSIX,{	"GA7",;//INDICE
				"C",;//ORDEM
				"GA7_FILIAL+GA7_TABPLS+GA7_PROPLS",;//CHAVE
				"Filial+Tabela PLS+Procedimento PLS",;//DESCRICAO
				"",;//DESCSPA
				"",;//DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ				
				
aAdd(aSIX,{	"BOT",;//INDICE
				"1",;//ORDEM
				"BOT_FILIAL+BOT_MATVID+DTOS(BOT_DATA)+BOT_HORA",;//CHAVE
				"Filial+Vida",;//DESCRICAO
				"",;//DESCSPA
				"",;//DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ						
				
aAdd(aSIX,{	"BOU",;//INDICE
				"1",;//ORDEM
				"BOU_FILIAL+BOU_CODSIN+BOU_EMAIL",;//CHAVE
				"Filial+Cod.Sinalizador+Email",;//DESCRICAO
				"",;//DESCSPA
				"",;//DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ
								
aAdd(aSIX,{	"BOV",;//INDICE
				"1",;//ORDEM
				"BOV_FILIAL+BOV_CODPRO+BOV_CODPER",;//CHAVE
				"Filial+Cod Programa+Cod.Pergunta",;//DESCRICAO
				"",; //DESCSPA
				"",; //DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ 
				
aAdd(aSIX,{	"GBH",;//INDICE
				"8",;//ORDEM
				"GBH_FILIAL+GBH_MATVID",;//CHAVE
				"Matric. Vida",;//DESCRICAO
				"",; //DESCSPA
				"",; //DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				"S"})//SHOWPESQ                                                                                                                                          ","Cod Programa                                                         ","Cod Programa                                                         ","Cod Programa                                                         ","U","                                                                                                                                                                ","          ","N"})
				
				

aAdd(aSIX,{	"GBH",;//INDICE
				"9",;//ORDEM
				"GBH_FILIAL+GBH_USUARI",;//CHAVE
				"Carteirinha",;//DESCRICAO
				"",; //DESCSPA
				"",; //DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				"S"})//SHOWPESQ                                                                                                                                          ","Cod Programa                                                         ","Cod Programa                                                         ","Cod Programa                                                         ","U","                                                                                                                                                                ","          ","N"})
aAdd(aSIX,{	"GCY",;//INDICE
				"G",;//ORDEM
				"GCY_FILIAL+GCY_HORAGE",;//CHAVE
				"Filial+Horario Agenda",;//DESCRICAO
				"",; //DESCSPA
				"",; //DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				"S"})//SHOWPESQ                                                                                                                                          ","Cod Programa                                                         ","Cod Programa                                                         ","Cod Programa                                                         ","U","                                                                                                                                                                ","          ","N"})
aAdd(aSIX,{	"BOY",;//INDICE
				"1",;//ORDEM
				"BOY_FILIAL+BOY_CODPRO+BOY_META+BOY_CONPAD",;//CHAVE
				"Filial+Cod Programa+Meta+Procedimento",;//DESCRICAO
				"",; //DESCSPA
				"",; //DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				"S"})//SHOWPESQ                                                                                                                                          ","Cod Programa                                                         ","Cod Programa                                                         ","Cod Programa                                                         ","U","                                                                                                                                                                ","          ","N"})
dbSelectArea("SIX")
dbSetOrder(1)

For i := 1 To Len(aSIX)

	If(Ascan(aArqUpd, aSIX[i,1]) == 0)
		aAdd(aArqUpd, aSIX[i,1])
	EndIf

	dbSetOrder(1)
	lInclui := !DbSeek(aSIX[i, 1] + aSIX[i, 2])
	If !lInclui
		TcInternal(60,RetSqlName(aSIX[i, 1]) + "|" + RetSqlName(aSIX[i, 1]) + aSIX[i, 2])
	Endif

	cTexto += IIf( aSIX[i,1] $ cTexto, "", aSIX[i,1] + "\")

	RecLock("SIX", lInclui)
	For j := 1 to FCount()
		If j <= Len(aSIX[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aSIX[i,j] := SubStr(aSIX[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aSIX[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

RestArea(aArea)

Return('SIX : ' + cTexto  + CHR(13) + CHR(10))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun??o    ³ UpdEmp   ³ Autor ³ Luciano Aparecido     ³ Data ³ 15.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri??o ³ Trata Empresa. Verifica as Empresas para Atualizar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

static function  UpdEmp(aRecnoSM0,lOpen)

	Local cVar     := Nil
	Local oDlg     := Nil
	Local cTitulo  := STR0027  //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
	Local lMark    := .F.
	Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
	Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
	Local oChk     := Nil
	Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},STR0008,STR0009,.F.)} //"Processando","Aguarde, processando preparação dos arquivos"
	Local nI :=0
	Local aRecSM0 :={}

	Private lChk     := .F.
	Private oLbx := Nil


	If ( lOpen := MyOpenSm0Ex() )
		dbSelectArea("SM0")


/////////////////////////////////////////
//| Carrega o vetor conforme a condicao |/
//////////////////////////////////////////
		dbGotop()

		aRecSM0:=FWLoadSM0()


		For nI := 1 to  len(aRecSM0)
			Aadd(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
		Next nI

///////////////////////////////////////////////////
//| Monta a tela para usuario visualizar consulta |
///////////////////////////////////////////////////
		If Len( aRecnoSM0 ) == 0
			Aviso( cTitulo, STR0028, {"Ok"} ) //"Nao existe bancos a consultar"
			Return
		Endif

		DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL

		@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
			" ","Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno" ;
			SIZE 335,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())

		oLbx:SetArray( aRecnoSM0)
		oLbx:bLine := {|| {Iif(aRecnoSM0[oLbx:nAt,1],oOk,oNo),;
			aRecnoSM0[oLbx:nAt,2],;
			aRecnoSM0[oLbx:nAt,3],;
			aRecnoSM0[oLbx:nAt,4],;
			aRecnoSM0[oLbx:nAt,5],;
			aRecnoSM0[oLbx:nAt,6],;
			aRecnoSM0[oLbx:nAt,7],;
			aRecnoSM0[oLbx:nAt,8],;
			Alltrim(Str(aRecnoSM0[oLbx:nAt,9]))}}

////////////////////////////////////////////////////////////////////
//| Para marcar e desmarcar todos existem duas opçoes, acompanhe...
////////////////////////////////////////////////////////////////////


		@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0029 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
		ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())

		DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
		ACTIVATE MSDIALOG oDlg CENTER
	Endif

	Return


	/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±³Fun?ao    ³ GeraSX6  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Descri?ao ³ Funcao generica para copia de dicionarios                  ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Uso       ³ Generico                                                   ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
	/*/
Static Function GeraSX6()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ""
Local lInclui		:= .F.


aRegs  := {}//FILIAL				VAR			TIPO	DESCRIC                             DSCSPA DSCENG    DESC1	DESCSPA1	DESCENG1	DESC2	DESCSPA2	DESCENG2    CONTEUDO    CONTSPA	CONTENG PROPRI  PYME 	VALID	INIT	DEFPOR	DEFSPA	DEFENG
AADD(aRegs,{Space(FWSizeFilial()),"MV_PROSAUD","L","Utiliza o processo de Promoção da Saúde",""		,""		,""		,""			,""			,""		,""			,""			,".F."		,".F."	,".F."	,"S"	," "	,""		,""		,""		,""		,""})
AADD(aRegs,{Space(FWSizeFilial()),"MV_DTVALID","L","Define se a data será calculada com atraves da"	,""		,"funçao data valida, que calcula a data de dia útil"		,""		,""			,""			,""		,""			,""			,".F."		,""		,""		,"S"	," "	,""		,""		,""		,""		,""})
AADD(aRegs,{Space(FWSizeFilial()),"MV_VELEGUI","L","No momento da confirmação do paciente no prontuá-",""		,""		,"rio eletrônico e na confirmação de guias no plano "		,""			,""			,"o sistema verifica a elegibilidade do paciente."		,""			,""			,".F."		,""		,""		,"S"	," "	,""		,""		,""		,""		,""})
AADD(aRegs,{Space(FWSizeFilial()),"MV_INTBTGB","L","Indica se havera Sincronizacao de Dados da Tabela ","","","de Vidas BTS x GBH entre os Modulos ","",""," SIGAHSP X SIGAPLS. T=Ligado F=Desligado.","                                                  ","                                                  ",".F.                                                                                                                                                                                                                                                       ",".F.                                                                                                                                                                                                                                                       ",".F.  ","S"," "," "," "," "," "," "})
AADD(aRegs,{Space(FWSizeFilial()),"MV_NDIAFEX","N","Numero dias de tolerancia p/ realizacao do ","","","exame / procedimento da promocao com base na data ","","","sugerida do planejamento(apenas proced. sem pre agend)","                                                  ","                                                  ","30                                                                                                                                                                                                                                                       ","30                                                                                                                                                                                                                                                       ","30 ","S"," "," "," "," "," "," "})
dbSelectArea("SX6")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

	dbSetOrder(1)
	lInclui := !DbSeek(aRegs[i, 1] + aRegs[i, 2])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX6", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

aRegs  := {}
RestArea(aArea)
Return('SX6 : ' + cTexto  + CHR(13) + CHR(10))
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun?ao    ³ GeraSXB  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri?ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSXB()
Local aSXB   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
LOCAL cTexto	:= ''
Local nTamSeek  := Len( SXB->XB_ALIAS )

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

aAdd(aSXB,{	"BOCELE",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'RE',; //XB_COLUNA
				'Config. Elegib.',; //XB_DESCRI
				'Config. Elegib.',; //XB_DESCSPA
				'Config. Elegib.',; //XB_DESCENG
				'BOC',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"BOCELE",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				' ',; //XB_DESCRI
				' ',; //XB_DESCSPA
				' ',; //XB_DESCENG
				'PPROCOND()',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"BOCELE",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				' ',; //XB_COLUNA
				' ',; //XB_DESCRI
				' ',; //XB_DESCSPA
				' ',; //XB_DESCENG
				'cRetEleg',; //XB_CONTEM
				''}) //XB_WCONTEM

//consulta o codigo da classificaão de risco
aAdd(aSXB,{	"BOBRIS",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'RE',; //XB_COLUNA
				'Classificacao Risco ',; //XB_DESCRI
				'Classificacao Risco ',; //XB_DESCSPA
				'Classificacao Risco ',; //XB_DESCENG
				'BOB',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"BOBRIS",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				' ',; //XB_DESCRI
				' ',; //XB_DESCSPA
				' ',; //XB_DESCENG
				'PLSPRORIS()',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"BOBRIS",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				' ',; //XB_COLUNA
				' ',; //XB_DESCRI
				' ',; //XB_DESCSPA
				' ',; //XB_DESCENG
				'cRetRis',; //XB_CONTEM
				''}) //XB_WCONTEM

//Consulta o Procedimento do PLS
aAdd(aSXB,{	"PLSPRO",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'DB',; //XB_COLUNA
				'Tabela Padrao',; //XB_DESCRI
				'Tabela Padrao',; //XB_DESCSPA
				'Tabela Padrao',; //XB_DESCENG
				'BR8',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSPRO",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Tp.pad.saude + Cod.t',; //XB_DESCRI
				'Tp.pad.saude + Cod.t',; //XB_DESCSPA
				'Tp.pad.saude + Cod.t',; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSPRO",; //XB_ALIAS
				'2',; //XB_TIPO
				'02',; //XB_SEQ
				'02',; //XB_COLUNA
				'Desc.tb.pd',; //XB_DESCRI
				'Desc.tb.pd',; //XB_DESCSPA
				'Desc.tb.pd',; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM				

aAdd(aSXB,{	"PLSPRO",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Tp.Pad.Saude',; //XB_DESCRI
				'Tp.Pad.Saude',; //XB_DESCSPA
				'Tp.Pad.Saude',; //XB_DESCENG
				'BR8_CODPAD',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSPRO",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'Cod.Tab.Pad.',; //XB_DESCRI
				'Cod.Tab.Pad.',; //XB_DESCSPA
				'Cod.Tab.Pad.',; //XB_DESCENG
				'BR8_CODPSA',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSPRO",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'03',; //XB_COLUNA
				'Desc.Tb.Pd',; //XB_DESCRI
				'Desc.Tb.Pd',; //XB_DESCSPA
				'Desc.Tb.Pd',; //XB_DESCENG
				'BR8_DESCRI',; //XB_CONTEM
				''}) //XB_WCONTEM				

aAdd(aSXB,{	"PLSPRO",; //XB_ALIAS
				'4',; //XB_TIPO
				'02',; //XB_SEQ
				'01',; //XB_COLUNA
				'Tp.Pad.Saude',; //XB_DESCRI
				'Tp.Pad.Saude',; //XB_DESCSPA
				'Tp.Pad.Saude',; //XB_DESCENG
				'BR8_CODPAD',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSPRO",; //XB_ALIAS
				'4',; //XB_TIPO
				'02',; //XB_SEQ
				'02',; //XB_COLUNA
				'Cod.Tab.Pad.',; //XB_DESCRI
				'Cod.Tab.Pad.',; //XB_DESCSPA
				'Cod.Tab.Pad.',; //XB_DESCENG
				'BR8_CODPSA',; //XB_CONTEM
				''}) //XB_WCONTEM				

aAdd(aSXB,{	"PLSPRO",; //XB_ALIAS
				'4',; //XB_TIPO
				'02',; //XB_SEQ
				'03',; //XB_COLUNA
				'Desc.Tb.Pd',; //XB_DESCRI
				'Desc.Tb.Pd',; //XB_DESCSPA
				'Desc.Tb.Pd',; //XB_DESCENG
				'BR8_DESCRI',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSPRO",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BR8->BR8_CODPSA',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSPRO",; //XB_ALIAS
				'6',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BR8->BR8_FILIAL == xFilial("BR8") .And. BR8->BR8_CODPAD == cCodTab',; //XB_CONTEM CODPAD = TABELA
				''}) //XB_WCONTEM
				
//Consulta o Tabela padrao de Medicamentos
aAdd(aSXB,{	"PLSTAB",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'DB',; //XB_COLUNA
				'Tabela Padrao',; //XB_DESCRI
				'Tabela Padrao',; //XB_DESCSPA
				'Tabela Padrao',; //XB_DESCENG
				'BF8',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSTAB",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'Tp.pad.saude + Opera',; //XB_DESCRI
				'Tp.pad.saude + Opera',; //XB_DESCSPA
				'Tp.pad.saude + Opera',; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSTAB",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Tp.Pad.Saude',; //XB_DESCRI
				'Tp.Pad.Saude',; //XB_DESCSPA
				'Tp.Pad.Saude',; //XB_DESCENG
				'BF8_CODPAD',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSTAB",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BF8->BF8_CODPAD',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSTAB",; //XB_ALIAS
				'6',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				"BF8->BF8_TPPROC = '2'",; //XB_CONTEM
				''}) //XB_WCONTEM

//Consulta disponibilidade da agenda RDC
aAdd(aSXB,{	"GM6   ",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'DB',; //XB_COLUNA
				'Disponibilidade',; //XB_DESCRI
				'Disponibilidade',; //XB_DESCSPA
				'Disponibilidade',; //XB_DESCENG
				'GM6',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"GM6   ",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'Código',; //XB_DESCRI
				'Código',; //XB_DESCSPA
				'Código',; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"GM6   ",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Codigo Disp.',; //XB_DESCRI
				'Codigo Disp.',; //XB_DESCSPA
				'Codigo Disp.',; //XB_DESCENG
				'GM6_CODDIS',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"GM6   ",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'Descrição Disp.',; //XB_DESCRI
				'Descrição Disp.',; //XB_DESCSPA
				'Descrição Disp.',; //XB_DESCENG
				'GM6_DESDIS',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"GM6   ",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'GM6->GM6_CODDIS',; //XB_CONTEM
				''}) //XB_WCONTEM

//consulta o codigo da classificaão de risco
aAdd(aSXB,{	"PLSDIR",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'RE',; //XB_COLUNA
				'Diretorio e Arquivo ',; //XB_DESCRI
				'Diretorio e Arquivo ',; //XB_DESCSPA
				'Diretorio e Arquivo ',; //XB_DESCENG
				'SX5',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSDIR",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				' ',; //XB_DESCRI
				' ',; //XB_DESCSPA
				' ',; //XB_DESCENG
				'PLSPRODIR()',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSDIR",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				' ',; //XB_COLUNA
				' ',; //XB_DESCRI
				' ',; //XB_DESCSPA
				' ',; //XB_DESCENG
				'cRetDArq',; //XB_CONTEM
				''}) //XB_WCONTEM

//Consulta disponibilidade da agenda RDC
aAdd(aSXB,{	"BOJ   ",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'DB',; //XB_COLUNA
				'Sinalizadores',; //XB_DESCRI
				'Sinalizadores',; //XB_DESCSPA
				'Sinalizadores',; //XB_DESCENG
				'BOJ',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"BOJ   ",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Código',; //XB_DESCRI
				'Código',; //XB_DESCSPA
				'Código',; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"BOJ   ",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Codigo Disp.',; //XB_DESCRI
				'Codigo Disp.',; //XB_DESCSPA
				'Codigo Disp.',; //XB_DESCENG
				'BOJ_CODSIN',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"BOJ   ",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'Descrição Sinaliz.',; //XB_DESCRI
				'Descrição Sinaliz.',; //XB_DESCSPA
				'Descrição Sinaliz.',; //XB_DESCENG
				'BOJ_ASSUNT',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"BOJ   ",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BOJ_CODSIN',; //XB_CONTEM
				''}) //XB_WCONTEM 
				
//Consulta o Procedimento do PLS
aAdd(aSXB,{	"PLSPRP",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'DB',; //XB_COLUNA
				'Tabela Padrao',; //XB_DESCRI
				'Tabela Padrao',; //XB_DESCSPA
				'Tabela Padrao',; //XB_DESCENG
				'BR8',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSPRP",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Tp.pad.saude + Cod.t',; //XB_DESCRI
				'Tp.pad.saude + Cod.t',; //XB_DESCSPA
				'Tp.pad.saude + Cod.t',; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSPRP",; //XB_ALIAS
				'2',; //XB_TIPO
				'02',; //XB_SEQ
				'02',; //XB_COLUNA
				'Desc.tb.pd',; //XB_DESCRI
				'Desc.tb.pd',; //XB_DESCSPA
				'Desc.tb.pd',; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM				

aAdd(aSXB,{	"PLSPRP",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Tp.Pad.Saude',; //XB_DESCRI
				'Tp.Pad.Saude',; //XB_DESCSPA
				'Tp.Pad.Saude',; //XB_DESCENG
				'BR8_CODPAD',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSPRP",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'Cod.Tab.Pad.',; //XB_DESCRI
				'Cod.Tab.Pad.',; //XB_DESCSPA
				'Cod.Tab.Pad.',; //XB_DESCENG
				'BR8_CODPSA',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSPRP",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'03',; //XB_COLUNA
				'Desc.Tb.Pd',; //XB_DESCRI
				'Desc.Tb.Pd',; //XB_DESCSPA
				'Desc.Tb.Pd',; //XB_DESCENG
				'BR8_DESCRI',; //XB_CONTEM
				''}) //XB_WCONTEM				

aAdd(aSXB,{	"PLSPRP",; //XB_ALIAS
				'4',; //XB_TIPO
				'02',; //XB_SEQ
				'01',; //XB_COLUNA
				'Tp.Pad.Saude',; //XB_DESCRI
				'Tp.Pad.Saude',; //XB_DESCSPA
				'Tp.Pad.Saude',; //XB_DESCENG
				'BR8_CODPAD',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSPRP",; //XB_ALIAS
				'4',; //XB_TIPO
				'02',; //XB_SEQ
				'02',; //XB_COLUNA
				'Cod.Tab.Pad.',; //XB_DESCRI
				'Cod.Tab.Pad.',; //XB_DESCSPA
				'Cod.Tab.Pad.',; //XB_DESCENG
				'BR8_CODPSA',; //XB_CONTEM
				''}) //XB_WCONTEM				

aAdd(aSXB,{	"PLSPRP",; //XB_ALIAS
				'4',; //XB_TIPO
				'02',; //XB_SEQ
				'03',; //XB_COLUNA
				'Desc.Tb.Pd',; //XB_DESCRI
				'Desc.Tb.Pd',; //XB_DESCSPA
				'Desc.Tb.Pd',; //XB_DESCENG
				'BR8_DESCRI',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSPRP",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BR8->BR8_CODPAD',; //XB_CONTEM
				''}) //XB_WCONTEM
				              
aAdd(aSXB,{	"PLSPRP",; //XB_ALIAS
				'5',; //XB_TIPO
				'02',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BR8->BR8_CODPSA',; //XB_CONTEM
				''}) //XB_WCONTEM
				
//Consulta o Procedimento do PLS no cadastro de Medicamentos
aAdd(aSXB,{	"PLSMED",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'DB',; //XB_COLUNA
				'Tabela Padrao',; //XB_DESCRI
				'Tabela Padrao',; //XB_DESCSPA
				'Tabela Padrao',; //XB_DESCENG
				'BR8',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSMED",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Tp.pad.saude + Cod.t',; //XB_DESCRI
				'Tp.pad.saude + Cod.t',; //XB_DESCSPA
				'Tp.pad.saude + Cod.t',; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSMED",; //XB_ALIAS
				'2',; //XB_TIPO
				'02',; //XB_SEQ
				'02',; //XB_COLUNA
				'Desc.tb.pd',; //XB_DESCRI
				'Desc.tb.pd',; //XB_DESCSPA
				'Desc.tb.pd',; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM				

aAdd(aSXB,{	"PLSMED",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Tp.Pad.Saude',; //XB_DESCRI
				'Tp.Pad.Saude',; //XB_DESCSPA
				'Tp.Pad.Saude',; //XB_DESCENG
				'BR8_CODPAD',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSMED",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'Cod.Tab.Pad.',; //XB_DESCRI
				'Cod.Tab.Pad.',; //XB_DESCSPA
				'Cod.Tab.Pad.',; //XB_DESCENG
				'BR8_CODPSA',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSMED",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'03',; //XB_COLUNA
				'Desc.Tb.Pd',; //XB_DESCRI
				'Desc.Tb.Pd',; //XB_DESCSPA
				'Desc.Tb.Pd',; //XB_DESCENG
				'BR8_DESCRI',; //XB_CONTEM
				''}) //XB_WCONTEM				

aAdd(aSXB,{	"PLSMED",; //XB_ALIAS
				'4',; //XB_TIPO
				'02',; //XB_SEQ
				'01',; //XB_COLUNA
				'Tp.Pad.Saude',; //XB_DESCRI
				'Tp.Pad.Saude',; //XB_DESCSPA
				'Tp.Pad.Saude',; //XB_DESCENG
				'BR8_CODPAD',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSMED",; //XB_ALIAS
				'4',; //XB_TIPO
				'02',; //XB_SEQ
				'02',; //XB_COLUNA
				'Cod.Tab.Pad.',; //XB_DESCRI
				'Cod.Tab.Pad.',; //XB_DESCSPA
				'Cod.Tab.Pad.',; //XB_DESCENG
				'BR8_CODPSA',; //XB_CONTEM
				''}) //XB_WCONTEM				

aAdd(aSXB,{	"PLSMED",; //XB_ALIAS
				'4',; //XB_TIPO
				'02',; //XB_SEQ
				'03',; //XB_COLUNA
				'Desc.Tb.Pd',; //XB_DESCRI
				'Desc.Tb.Pd',; //XB_DESCSPA
				'Desc.Tb.Pd',; //XB_DESCENG
				'BR8_DESCRI',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSMED",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BR8->BR8_CODPSA',; //XB_CONTEM
				''}) //XB_WCONTEM
				              
aAdd(aSXB,{	"PLSMED",; //XB_ALIAS
				'6',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BR8->BR8_CODPAD == cCodTab',; //XB_CONTEM
				''}) //XB_WCONTEM								

//Consulta VIDA
aAdd(aSXB,{	"BTS",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'DB',; //XB_COLUNA
				'Vidas',; //XB_DESCRI
				'Vidas',; //XB_DESCSPA
				'Vidas',; //XB_DESCENG
				'BTS',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"BTS",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Matr. Vida',; //XB_DESCRI
				'Matr. Vida',; //XB_DESCSPA
				'Matr. Vida',; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"BTS",; //XB_ALIAS
				'2',; //XB_TIPO
				'02',; //XB_SEQ
				'02',; //XB_COLUNA
				'Nome',; //XB_DESCRI
				'Nome',; //XB_DESCSPA
				'Nome',; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM				

aAdd(aSXB,{	"BTS",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Matr. Vida',; //XB_DESCRI
				'Matr. Vida',; //XB_DESCSPA
				'Matr. Vida',; //XB_DESCENG
				'BTS->BTS_MATVID',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"BTS",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'Nome Usr.',; //XB_DESCRI
				'Nome Usr.',; //XB_DESCSPA
				'Nome Usr.',; //XB_DESCENG
				'BTS->BTS_NOMUSR',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"BTS",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BTS->BTS_MATVID',; //XB_CONTEM
				''}) //XB_WCONTEM 
								
AADD(aSXB,{"GA0BOO","1","01","DB","Farmacos            ","Farmacos            ","Drugs               ","GA0                                                                                                                                                                                                                                                       "," "})
AADD(aSXB,{"GA0BOO","2","01","01","Codigo do Farmaco   ","Codigo de Farmaco   ","Drug code           "," "," "})
AADD(aSXB,{"GA0BOO","2","02","02","Descricao do Farmaco","Descripcion Farmaco ","Drug description    "," "," "})
AADD(aSXB,{"GA0BOO","3","01","01","Cadastra Novo       ","Incluye Nuevo       ","Add New             ","01                                                                                                                                                                                                                                                        "," "})
AADD(aSXB,{"GA0BOO","4","01","01","Codigo do Farmaco   ","Codigo de Farmaco   ","Drug code           ","GA0_CODFAR                                                                                                                                                                                                                                                "," "})
AADD(aSXB,{"GA0BOO","4","01","02","Descricao do Farmaco","Descripcion Farmaco ","Drug description    ","GA0_DESC                                                                                                                                                                                                                                                  "," "})
AADD(aSXB,{"GA0BOO","4","02","01","Codigo do Farmaco   ","Codigo de Farmaco   ","Drug code           ","GA0_CODFAR                                                                                                                                                                                                                                                "," "})
AADD(aSXB,{"GA0BOO","4","02","02","Descricao do Farmaco","Descripcion Farmaco ","Drug description    ","GA0_DESC                                                                                                                                                                                                                                                  "," "})
AADD(aSXB,{"GA0BOO","5","01","  ","                    ","                    ","                    ","GA0->GA0_CODFAR                                                                                                                                                                                                                                           "," "})
AADD(aSXB,{"GA0BOO","6","01","  ","                    ","                    ","                    ","GA0->GA0_CODFAR <> M->BON_CODIGO                                                                                                                                                                                                                          "," "})

//RISCO PADRÃO
AADD(aSXB,{"BOBPAD","1","01","DB","Grau Risco          ","Grau Risco          ","Grau Risco          ","BOB                                                                                                                                                                                                                                                       "," "})
AADD(aSXB,{"BOBPAD","2","01","01","Grau                ","Grau                ","Grau                "," "," "})
AADD(aSXB,{"BOBPAD","2","02","02","Risco               ","Risco               ","Risco               "," "," "})
AADD(aSXB,{"BOBPAD","4","01","01","Grau                ","Grau                ","Grau                ","BOB->BOB_GRAU                                                                                                                                                                                                                                             "," "})
AADD(aSXB,{"BOBPAD","4","01","02","Risco               ","Risco               ","Risco               ","BOB->BOB_RISCO                                                                                                                                                                                                                                            "," "})
AADD(aSXB,{"BOBPAD","4","02","01","Codigo              ","Codigo              ","Code                ","BOB->BOB_GRAU                                                                                                                                                                                                                                             "," "})
AADD(aSXB,{"BOBPAD","4","02","02","Descricao           ","Descripcion         ","Description         ","BOB->BOB_RISCO                                                                                                                                                                                                                                            "," "})
AADD(aSXB,{"BOBPAD","5","01","  ","                    ","                    ","                    ","BOB->BOB_GRAU                                                                                                                                                                                                                               "," "})
AADD(aSXB,{"BOBPAD","6","01","  ","                    ","                    ","                    ","BOB->BOB_CODPRO == BOA->BOA_CODPRO                                                                                                                                                                                                                        "," "})

//Relatorios a Exibir
AADD(aSXB,{"PRO02R","1","01","RE","Tipo Relatorio Promo","Tipo Relatorio Promo","Tipo Relatorio Promo","SX5                                                                                                                                                                                                                                                       "," "})
AADD(aSXB,{"PRO02R","2","01","01","                    ","                    ","                    ","PLSRO02CBX()                                                                                                                                                                                                                                              "," "})
AADD(aSXB,{"PRO02R","5","01","  ","                    ","                    ","                    ","PLSRO02RCB()                                                                                                                                                                                                                                              "," "})
//Consulta CID
aAdd(aSXB,{	"PLSCID",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'RE',; //XB_COLUNA
				'Codigo CID',; //XB_DESCRI
				'Codigo CID',; //XB_DESCSPA
				'Codigo CID',; //XB_DESCENG
				'BA9',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSCID",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Descriçao CID',; //XB_DESCRI
				'Descriçao CID',; //XB_DESCSPA
				'Descriçao CID',; //XB_DESCENG
				'PLSPESCID()',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSCID",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BA9->BA9_CODDOE',; //XB_CONTEM
				''}) //XB_WCONTEM			
				
//Consulta PROCEDIMENTO
aAdd(aSXB,{	"PESPRO",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'RE',; //XB_COLUNA
				'Cod. Procedimento',; //XB_DESCRI
				'Cod. Procedimento',; //XB_DESCSPA
				'Cod. Procedimento',; //XB_DESCENG
				'BR8',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PESPRO",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Desc Procedimento',; //XB_DESCRI
				'Desc Procedimento',; //XB_DESCSPA
				'Desc Procedimento',; //XB_DESCENG
				'PLSPESPRO()',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PESPRO",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BR8->BR8_CODPAD',; //XB_CONTEM
				''}) //XB_WCONTEM 
				
aAdd(aSXB,{	"PESPRO",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BR8->BR8_CODPSA',; //XB_CONTEM
				''}) //XB_WCONTEM	
				
//Consulta PROCEDIMENTO COM RETORNO DO CODIGO E DESCRICAO
aAdd(aSXB,{	"PLPRO2",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'RE',; //XB_COLUNA
				'Cod. Procedimento',; //XB_DESCRI
				'Cod. Procedimento',; //XB_DESCSPA
				'Cod. Procedimento',; //XB_DESCENG
				'BR8',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLPRO2",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Desc Procedimento',; //XB_DESCRI
				'Desc Procedimento',; //XB_DESCSPA
				'Desc Procedimento',; //XB_DESCENG
				'PLSPESPRO()',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLPRO2",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BR8->BR8_CODPSA',; //XB_CONTEM
				''}) //XB_WCONTEM 
				
aAdd(aSXB,{	"PLPRO2",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BR8->BR8_DESCRI',; //XB_CONTEM
				''}) //XB_WCONTEM	
//Consulta Especialidade GBJ
aAdd(aSXB,{	"GBJPRO",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'DB',; //XB_COLUNA
				'Especialidade GBJ',; //XB_DESCRI
				'Especialidade GBJ',; //XB_DESCSPA
				'Especialidade GBJ',; //XB_DESCENG
				'GBJ',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"GBJPRO",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'Espec. 1',; //XB_DESCRI
				'Espec. 1',; //XB_DESCSPA
				'Espec. 1',; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"GBJPRO",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Cod Conselho',; //XB_DESCRI
				'Cod Conselho',; //XB_DESCSPA
				'Cod Conselho',; //XB_DESCENG
				'GBJ_CRM',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"GBJPRO",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'Espec. 1',; //XB_DESCRI
				'Espec. 1',; //XB_DESCSPA
				'Espec. 1',; //XB_DESCENG
				'GBJ_ESPEC1',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"GBJPRO",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'03',; //XB_COLUNA
				'Descricao',; //XB_DESCRI
				'Descricao',; //XB_DESCSPA
				'Descricao',; //XB_DESCENG
				'Posicione("GFR",1,xFilial("GFR")+GBJ->GBJ_ESPEC1,"GFR_DSESPE")',; //XB_CONTEM
				''}) //XB_WCONTEM				

aAdd(aSXB,{	"GBJPRO",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'GBJ->GBJ_ESPEC1',; //XB_CONTEM
				''}) //XB_WCONTEM

AADD(aSXB,{"BR8PRO","1","01","DB","Tabela Padrao       ","Tabela Padrao       ","Tabela Padrao       ","BR8                                                                                                                                                                                                                                                       "," "})
AADD(aSXB,{"BR8PRO","2","01","02","Descr. Procedimento ","Descr. Procedimento ","Descr. Procedimento "," "," "})
AADD(aSXB,{"BR8PRO","2","02","03","Codigo Procedimento ","Codigo Procedimento ","Codigo Procedimento "," "," "})
AADD(aSXB,{"BR8PRO","4","01","01","Tp.Pad.Saude        ","Tp.Pad.Saude        ","Tp.Pad.Saude        ","BR8_CODPAD     "," "})
AADD(aSXB,{"BR8PRO","4","01","02","Cod.Tab.Pad.        ","Cod.Tab.Pad.        ","Cod.Tab.Pad.        ","BR8_CODPSA      "," "})
AADD(aSXB,{"BR8PRO","4","01","03","Desc.Tb.Pd          ","Desc.Tb.Pd          ","Desc.Tb.Pd          ","BR8_DESCRI      "," "})
AADD(aSXB,{"BR8PRO","4","02","01","Codigo              ","Codigo              ","Code                ","BR8->BR8_CODPSA     "," "})
AADD(aSXB,{"BR8PRO","4","02","02","Descricao           ","Descripcion         ","Description         ","BR8->BR8_DESCRI     "," "})
AADD(aSXB,{"BR8PRO","5","01","  ","                    ","                    ","                    ","BR8->BR8_CODPSA     "," "})

AADD(aSXB,{"BOA","1","01","DB","Programas Promocao  ","Programas Promocao  ","Programas Promocao  ","BOA"," 			 "})
AADD(aSXB,{"BOA","2","01","01","Filial+cod.do Progra","Filial+cod.do Progra","Filial+cod.do Progra","   "," 			 "})
AADD(aSXB,{"BOA","4","01","01","Cod Programa        ","Cod Programa        ","Cod Programa        ","BOA_CODPRO","  	 "})
AADD(aSXB,{"BOA","4","01","02","Desc.Program        ","Desc.Program        ","Desc.Program        ","BOA_DESPRO","  	 "})
AADD(aSXB,{"BOA","4","01","03","Ativo               ","Ativo               ","Ativo               ","BOA_ATIVO","        "})
AADD(aSXB,{"BOA","5","01","  ","                    ","                    ","                    ","BOA->BOA_CODPRO","  "})
				              
aAdd(aSXB,{	"PRO02R",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'RE',; //XB_COLUNA
				'Tipo Relatorio Promo',; //XB_DESCRI
				'Tipo Relatorio Promo',; //XB_DESCSPA
				'Tipo Relatorio Promo',; //XB_DESCENG
				'SX5',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PRO02R",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				' ',; //XB_DESCRI
				' ',; //XB_DESCSPA
				' ',; //XB_DESCENG
				'PLSRO02CBX()',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PRO02R",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				' ',; //XB_COLUNA
				' ',; //XB_DESCRI
				' ',; //XB_DESCSPA
				' ',; //XB_DESCENG
				'PLSRO02RCB()',; //XB_CONTEM
				''}) //XB_WCONTEM	
				
//Consulta o Risco para filtrar os Elegiveis
aAdd(aSXB,{	"PLSRIS",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'DB',; //XB_COLUNA
				'Classificacao Risco ',; //XB_DESCRI
				'Classificacao Risco ',; //XB_DESCSPA
				'Classificacao Risco ',; //XB_DESCENG
				'BOB',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSRIS",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'Filial+grau',; //XB_DESCRI
				'Filial+grau',; //XB_DESCSPA
				'Filial+grau',; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSRIS",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Grau Risco',; //XB_DESCRI
				'Grau Risco',; //XB_DESCSPA
				'Grau Risco',; //XB_DESCENG
				'BOB_GRAU',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSRIS",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'Class. Risco',; //XB_DESCRI
				'Class Risco',; //XB_DESCSPA
				'Class Risco',; //XB_DESCENG
				'BOB_RISCO',; //XB_CONTEM
				''}) //XB_WCONTEM				

aAdd(aSXB,{	"PLSRIS",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BOB->BOB_GRAU',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSRIS",; //XB_ALIAS
				'6',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				"BOB->BOB_CODPRO == BOA->BOA_CODPRO",; //XB_CONTEM
				''}) //XB_WCONTEM
							 
							 
//Consulta os Indicadores
aAdd(aSXB,{	"GTAPRO",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'DB',; //XB_COLUNA
				'Indicadores',; //XB_DESCRI
				'Indicadores',; //XB_DESCSPA
				'Indicadores',; //XB_DESCENG
				'GTA',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"GTAPRO",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Codigo do Motivo',; //XB_DESCRI
				'Codigo do Motivo',; //XB_DESCSPA
				'Codigo do Motivo',; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"GTAPRO",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Codigo',; //XB_DESCRI
				'Codigo',; //XB_DESCSPA
				'Codigo',; //XB_DESCENG
				'GTA_CODIND',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"GTAPRO",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'Descrição',; //XB_DESCRI
				'Descrição',; //XB_DESCSPA
				'Descrição',; //XB_DESCENG
				'GTA_TITULO',; //XB_CONTEM
				''}) //XB_WCONTEM				

aAdd(aSXB,{	"GTAPRO",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'GTA->GTA_CODIND',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"GTAPRO",; //XB_ALIAS
				'6',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				"GTA->GTA_TIPOIN $ '23'",; //XB_CONTEM
				''}) //XB_WCONTEM
							 
ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i:= 1 To Len(aSXB)

	If !MsSeek(PadR(aSXB[i,1], nTamSeek ) +aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
		RecLock("SXB",.T.)
	Else
		RecLock("SXB",.F.)
	Endif
	cTexto += aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4]+CHR(13)+CHR(10)
	For j:=1 To Len(aSXB[i])
		If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j

	dbCommit()
	MsUnLock()
	IncProc("Atualizando consultas padroes...") //"Atualizando consultas padroes..."
Next i

Return('SXB : ' + cTexto  + CHR(13) + CHR(10))


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX7  ³ Autor ³ Segmento Saude        ³ Data ³ 11.09.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao RDC                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GeraSX7()
Local aEstrut   := {}
Local aSX7      := {}
Local cAlias    := ''
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )
Local cTexto    := ''

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC", "X7_PROPRI"}

aAdd(aSX7,{	'BOD_DURACA',; 					 	 // X7_CAMPO
				'001',;							 // X7_SEQUENC
				'""',;							 // X7_REGRA
				'BOD_PERIOD',;					 // X7_CDOMIN
				'P',;							 // X7_TIPO
				'N',;							 // X7_SEEK
				'',;							 // X7_ALIAS
				0,;								 // X7_ORDEM
				'',; 							 // X7_CHAVE
				'',;							 // X7_CONDIC
				'S'})							 // X7_PROPRI

AADD(aSX7,{	"BOD_PROCED",;						// X7_CAMPO
			"001",;								// X7_SEQUENC
			"BR8->BR8_DESCRI",;					// X7_REGRA
			"BOD_DESPRO",;						// X7_CDOMIN
			"P",;								// X7_TIPO
			"S",;								// X7_SEEK
			"BR8",;								// X7_ALIAS
			08,; 								// X7_ORDEM
			"xFilial('BR8')+M->BOD_PROCED",;	// X7_CHAVE
			"",;								// X7_CONDIC
			"S"})								// X7_PROPRI	
AADD(aSX7,{	"BOF_PRINAT",;						// X7_CAMPO
			"001",;								// X7_SEQUENC
			"GA0->GA0_DESC",;					// X7_REGRA
			"BOF_DESCPA",; 						// X7_CDOMIN
			"P",;								// X7_TIPO
			"S",;								// X7_SEEK
			"GA0",;								// X7_ALIAS
			01,; 								// X7_ORDEM
			"xFilial('GA0')+M->BOF_PRINAT",;	// X7_CHAVE
			"",;								// X7_CONDIC
			"S"})								// X7_PROPRI

AADD(aSX7,{	"BOF_CODMED",;						// X7_CAMPO
			"001",;								// X7_SEQUENC
			"BR8->BR8_DESCRI",;					// X7_REGRA
			"BOF_DESCRI",;						// X7_CDOMIN
			"P",;								// X7_TIPO
			"S",;								// X7_SEEK
			"BR8",;								// X7_ALIAS
			08,; 								// X7_ORDEM
			"xFilial('BR8')+M->BOF_CODMED",;	// X7_CHAVE
			"",;								// X7_CONDIC
			"S"})								// X7_PROPRI
aAdd(aSX7,{	'BOG_CODCAM',; 					 	 // X7_CAMPO
				'001',;							 // X7_SEQUENC
				'SUO->UO_DESC',;				 // X7_REGRA
				'BOG_DESCAM',;					 // X7_CDOMIN
				'P',;							 // X7_TIPO
				'S',;							 // X7_SEEK
				'SUO',;							 // X7_ALIAS
				1,;								 // X7_ORDEM
				'xFilial("SUO")+M->BOG_CODCAM',; // X7_CHAVE
				'',;							 // X7_CONDIC
				'S'})							 // X7_PROPRI

AADD(aSX7,{	"BOH_CODSIN",;						// X7_CAMPO
			"001",;								// X7_SEQUENC
			"BOJ->BOJ_ASSUNT",;					// X7_REGRA
			"BOH_DESSIN",; 						// X7_CDOMIN
			"P",;								// X7_TIPO
			"S",;								// X7_SEEK
			"BOJ",;								// X7_ALIAS
			01,; 								// X7_ORDEM
			"xFilial('BOJ')+M->BOH_CODSIN",;	// X7_CHAVE
			"",;								// X7_CONDIC
			"S"})								// X7_PROPRI			
aAdd(aSX7,{	'BOH_DURSIN',; 					 	 // X7_CAMPO
				'001',;							 // X7_SEQUENC
				'""',;							 // X7_REGRA
				'BOH_PERSIN',;					 // X7_CDOMIN
				'P',;							 // X7_TIPO
				'N',;							 // X7_SEEK
				'',;							 // X7_ALIAS
				0,;								 // X7_ORDEM
				'',; 							 // X7_CHAVE
				'',;							 // X7_CONDIC
				'S'})							 // X7_PROPRI

aAdd(aSX7,{	'BOI_CODIND',; 					 	 // X7_CAMPO
				'001',;							 // X7_SEQUENC
				'GTA->GTA_TITULO',;				 // X7_REGRA
				'BOI_DESIND',;					 // X7_CDOMIN
				'P',;							 // X7_TIPO
				'S',;							 // X7_SEEK
				'GTA',;							 // X7_ALIAS
				1,;								 // X7_ORDEM
				'xFilial("GTA")+M->BOI_CODIND',; // X7_CHAVE
				'',;							 // X7_CONDIC
				'S'})							 // X7_PROPRI

AADD(aSX7,{	"BOM_CODLOC",;						// X7_CAMPO
			"001",;								// X7_SEQUENC
			"BD1->BD1_DESLOC",;					// X7_REGRA
			"BOM_LOCAL",; 						// X7_CDOMIN
			"P",;								// X7_TIPO
			"S",;								// X7_SEEK
			"BD1",;								// X7_ALIAS
			01,; 								// X7_ORDEM
			"xFilial('BD1')+PlsIntPad()+M->BOM_CODLOC",;	// X7_CHAVE
			"",;								// X7_CONDIC
			"S"})								// X7_PROPRI
			
AADD(aSX7,{	"BOM_GRARIS",;						// X7_CAMPO
			"001",;								// X7_SEQUENC
			"BOB->BOB_RISCO",;					// X7_REGRA
			"BOM_CLARIS",; 						// X7_CDOMIN
			"P",;								// X7_TIPO
			"S",;								// X7_SEEK
			"BOB",;								// X7_ALIAS
			02,; 								// X7_ORDEM
			"xFilial('BOB')+M->BOM_GRARIS",;	// X7_CHAVE
			"",;								// X7_CONDIC
			"S"})								// X7_PROPRI			
			
AADD(aSX7,{	"BON_CODIGO",;						// X7_CAMPO
			"001",;								// X7_SEQUENC
			"GA0->GA0_DESC",;					// X7_REGRA
			"BON_DESCRI",; 						// X7_CDOMIN
			"P",;								// X7_TIPO
			"S",;								// X7_SEEK
			"GA0",;								// X7_ALIAS
			01,; 								// X7_ORDEM
			"xFilial('GA0')+M->BON_CODIGO",;	// X7_CHAVE
			"",; 								// X7_CONDIC                            
			"S"})								// X7_PROPRI
			
AADD(aSX7,{	"BOO_CODINT",;						// X7_CAMPO
			"001",;								// X7_SEQUENC
			"GA0->GA0_DESC",;					// X7_REGRA
			"BOO_DESINT",;						// X7_CDOMIN
			"P",;								// X7_TIPO
			"S",;								// X7_SEEK
			"GA0",;								// X7_ALIAS
			01,; 								// X7_ORDEM
			"xFilial('GA0')+M->BOO_CODINT",;	// X7_CHAVE
			"",;								// X7_CONDIC
			"S"})								// X7_PROPRI
			
AADD(aSX7,{	"BOQ_CODTAB",;						// X7_CAMPO
			"001",;								// X7_SEQUENC
			"BR8->BR8_DESCRI",;					// X7_REGRA
			"BOQ_DESPRO",; 						// X7_CDOMIN
			"P",;								// X7_TIPO
			"S",;								// X7_SEEK
			"BR8",;								// X7_ALIAS
			01,; 								// X7_ORDEM
			"xFilial('BR8')+M->BOQ_CODTAB+M->BOQ_PROCED",;	// X7_CHAVE
			"",;								// X7_CONDIC
			"S"})								// X7_PROPRI
/*			
AADD(aSX7,{	"BOP_CODIGO",;						// X7_CAMPO
			"001",;								// X7_SEQUENC
			"GA0->GA0_DESC",;					// X7_REGRA
			"BOP_DESCRI",; 						// X7_CDOMIN
			"P",;								// X7_TIPO
			"S",;								// X7_SEEK
			"GA0",;								// X7_ALIAS
			01,; 								// X7_ORDEM
			"xFilial('GA0')+M->BOP_CODIGO",;	// X7_CHAVE
			"",;								// X7_CONDIC
			"S"})								// X7_PROPRI
*/
							
dbSelectArea( 'SX7' )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + '/'
			cTexto += 'Foi incluído o gatilho ' + aSX7[nI][1] + '/' + aSX7[nI][2] + CRLF
		EndIf

		RecLock( 'SX7', .T. )
	Else

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + '/'
			cTexto += 'Foi alterado o gatilho ' + aSX7[nI][1] + '/' + aSX7[nI][2] + CRLF
		EndIf

		RecLock( 'SX7', .F. )
	EndIf

	For nJ := 1 To Len( aSX7[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSX7[nI][nJ] )
		EndIf
	Next nJ

	dbCommit()
	MsUnLock()

Next nI

Return('SX7 : ' + cTexto  + CHR(13) + CHR(10))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX1  ³ Autor ³ Segmento Saude        ³ Data ³ 11.09.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX1 - Perguntas       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao Saúde                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSX1()
Local aArea 	:= GetArea()
Local aRegs 	:= {}
Local i	  		:= 0
Local j     	:= 0
Local lInclui	:= .F.
Local aHelpPor	:= {}
Local aHelpSpa	:= {}
Local aHelpEng	:= {}
Local cTexto    := ''

cPerg 	:= PADR("PMPRO01", Len(SX1->X1_GRUPO))
aRegs 	:= {}
AADD(aRegs,{cPerg,"01","Data Eleg. De?          ","                              ","                              ","MV_CH1","D",08,00,00,"G"," ","MV_PAR01       ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","      "," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"02","Data Eleg. Ate?         ","                              ","                              ","MV_CH2","D",08,00,00,"G"," ","MV_PAR02       ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","      "," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"03","Data Inscr. De?         ","                              ","                              ","MV_CH3","D",08,00,00,"G"," ","MV_PAR03       ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","      "," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"04","Data Inscr. Ate?		","                              ","                              ","MV_CH4","D",08,00,00,"G"," ","MV_PAR04       ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","      "," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"05","Status?             	","                              ","                              ","MV_CH5","N",01,00,00,"C","NaoVazio()                                                  ","MV_PAR05       ","Elegiveis      ","               ","               "," ","               ","Pendencia/Bloq ","               ","               "," ","               ","Inscritos      ","               ","               "," ","               ","Concluido      ","               ","               "," ","               ","Todos          ","               ","          "," ","      "," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"06","VIP?              		","                              ","                              ","MV_CH6","N",01,00,00,"C","NaoVazio()                                                  ","MV_PAR06       ","Nao            ","               ","               "," ","               ","Sim            ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","      "," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"07","Setor?            		","                              ","                              ","MV_CH7","C",03,00,00,"G"," ","MV_PAR07       ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","BD1PLS"," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"08","Risco?            		","                              ","                              ","MV_CH8","C",02,00,00,"G"," ","MV_PAR08       ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","PLSRIS"," ","   ","              ","                                        ","      "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
	lInclui := !dbSeek(cPerg + aRegs[i,2])
	RecLock("SX1", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			FieldPut(j,aRegs[i,j])
		Endif
	Next
	MsUnlock()
	
	aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
	If i == 1
		AADD(aHelpPor,"Informe o filtro da data de " )
		AADD(aHelpPor,"elegibilidade.")
	ElseIf i == 2
		AADD(aHelpPor,"Informe o filtro da data de " )
		AADD(aHelpPor,"elegibilidade.")
	ElseIf i == 3
		AADD(aHelpPor,"Informe o filtro da data de " )
		AADD(aHelpPor,"inscrição no programa.")
	ElseIf i == 4
		AADD(aHelpPor,"Informe o filtro da data de " )
		AADD(aHelpPor,"inscrição no programa.")
	ElseIf i == 5
		AADD(aHelpPor,"Informe o filtro do status " )
		AADD(aHelpPor,"da vida/paciente no programa.")
	ElseIf i == 6
		AADD(aHelpPor,"Informe o sim caso deseja filtrar" )
		AADD(aHelpPor,"apenas pacientes VIP's.")												
	ElseIf i == 7
		AADD(aHelpPor,"Informe o setor de Atendimento" )
		AADD(aHelpPor,"de inscrição do programa")												
	EndIf
	PutSX1Help("P."+alltrim(cPerg)+aRegs[i,2]+".",aHelpPor,aHelpEng,aHelpSpa)
	
	cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")
Next   

cPerg 	:= PADR("PMPRO02", Len(SX1->X1_GRUPO))
aRegs 	:= {}
AADD(aRegs,{cPerg,"01","Sinalizador?           ","                              ","                              ","MV_CH1","C",06,00,00,"G"," ","MV_PAR01       ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","BOJ   ","S","   ","              ","                                        ","      "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
	lInclui := !dbSeek(cPerg + aRegs[i,2])
	RecLock("SX1", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			FieldPut(j,aRegs[i,j])
		Endif
	Next
	MsUnlock()
	
	aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
	If i == 1
		AADD(aHelpPor,"Informe o codigo do sinalizador " )										
	EndIf
	PutSX1Help("P."+alltrim(cPerg)+aRegs[i,2]+".",aHelpPor,aHelpEng,aHelpSpa)
	
	cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")
Next  

cPerg 	:= PADR("PMPRO03", Len(SX1->X1_GRUPO))
aRegs 	:= {}
AADD(aRegs,{cPerg,"01","Tipo de Alta?           ","                              ","                              ","MV_CH1","C",02,00,00,"G"," ","MV_PAR01       ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","GF4   ","S","   ","              ","                                        ","      "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
	lInclui := !dbSeek(cPerg + aRegs[i,2])
	RecLock("SX1", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			FieldPut(j,aRegs[i,j])
		Endif
	Next
	MsUnlock()
	
	aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
	If i == 1
		AADD(aHelpPor,"Informe o codigo do tipo da alta " )										
	EndIf
	PutSX1Help("P."+alltrim(cPerg)+aRegs[i,2]+".",aHelpPor,aHelpEng,aHelpSpa)
	
	cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")
Next  
// Cria grupo de perguntas PLRPRO02
cPerg 									:= PADR("PLRPRO02", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Programa ?                    ","                              ","                              ","MV_CH1","C",06,00,00,"G"," ","MV_PAR01       ","               ","               ","               ","000001                                                      ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","BOA   "," ","   ","              ","@                                       ","      "})
AADD(aRegs,{cPerg,"02","Filtra Programa?              ","                              ","                              ","MV_CH2","C",01,00,01,"C"," ","MV_PAR02       ","Sim            ","               ","               ","000004                                                      ","               ","Nao            ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","      "," ","   ","              ","@                                       ","      "})
AADD(aRegs,{cPerg,"03","Setor ?                       ","                              ","                              ","MV_CH3","C",03,00,00,"G"," ","MV_PAR03       ","               ","               ","               ","001                                                         ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","BD1PLS"," ","   ","              ","@                                       ","      "})
AADD(aRegs,{cPerg,"04","Filtra Setor?                 ","                              ","                              ","MV_CH4","C",01,00,01,"C"," ","MV_PAR04       ","Sim            ","               ","               ","008                                                         ","               ","Nao            ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","      "," ","   ","              ","@                                       ","      "})
AADD(aRegs,{cPerg,"05","Periodo Inicial ?             ","                              ","                              ","MV_CH5","D",08,00,00,"G"," ","MV_PAR05       ","               ","               ","               ","20010101                                                    ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","      "," ","   ","              ","@D                                      ","      "})
AADD(aRegs,{cPerg,"06","Perido Final ?                ","                              ","                              ","MV_CH6","D",08,00,00,"G"," ","MV_PAR06       ","               ","               ","               ","20121212                                                    ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","      "," ","   ","              ","@D                                      ","      "})
AADD(aRegs,{cPerg,"07","Tipos de Relatorios?          ","                              ","                              ","MV_CH7","C",40,00,00,"G"," ","MV_PAR07       ","               ","               ","               ","01/02/03/04/05/06/07/08/0                                   ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","PRO02R"," ","   ","              ","@                                       ","      "})
AADD(aRegs,{cPerg,"08","Grafico?                      ","                              ","                              ","MV_CH8","C",01,00,01,"C"," ","MV_PAR08       ","Sim            ","               ","               "," ","               ","Nao            ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","      "," ","   ","              ","                                        ","      "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
 lInclui := !dbSeek(cPerg + aRegs[i,2])
 RecLock("SX1", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()

  aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
  IF i == 1
    AADD(aHelpPor,"Informe o programa que  deseja filtrar")
  ELSEIF i==2
    AADD(aHelpPor," ")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o Setor de Atendimento que deseja filtrar ")
  ELSEIF i==4
    AADD(aHelpPor," ")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a Data Inicial para Geração do Relatorio ")
  ELSEIF i==6
    AADD(aHelpPor,"Informe a Data Final para Geração do Relatorio ")
  ELSEIF i==7
    AADD(aHelpPor,"Informe os Relatorios que deverão parecer em Tela ")
  ELSEIF i==8
    AADD(aHelpPor,"Informe se Deseja exibir os Graficos para Impressão")
    ENDIF
    PutSX1Help("P."+alltrim(cPerg)+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next
// Cria grupo de perguntas PMPRO04
cPerg 									:= PADR("PMPRO04", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Local ?                       ","                              ","                              ","MV_CH1","C",03,00,00,"G"," ","MV_PAR01       ","               ","               ","               ","002                                                         ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","BD1PLS"," ","   ","              ","@!                                      ","      "})
AADD(aRegs,{cPerg,"02","Da Data Sugerida?             ","                              ","                              ","MV_CH2","D",08,00,00,"G"," ","MV_PAR02       ","               ","               ","               ","20010101                                                    ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","      "," ","   ","              ","D!                                      ","      "})
AADD(aRegs,{cPerg,"03","Ate Data Sugerida?            ","                              ","                              ","MV_CH3","D",08,00,00,"G"," ","MV_PAR03       ","               ","               ","               ","20131231                                                    ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","      "," ","   ","              ","D!                                      ","      "})
AADD(aRegs,{cPerg,"04","Programa ?                    ","                              ","                              ","MV_CH4","C",06,00,00,"G"," ","MV_PAR04       ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","BOA   "," ","   ","              ","@!                                      ","      "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
 lInclui := !dbSeek(cPerg + aRegs[i,2])
 RecLock("SX1", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()

  aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
  IF i == 1
    AADD(aHelpPor,"Informe o Setor de Atendimento que deseja filtrar ")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a Data Inicial Sugerida  que deseja filtrar ")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a Data Final Sugerida que deseja filtrar ")
    ENDIF
    PutSX1Help("P."+alltrim(cPerg)+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

cPerg 	:= PADR("HSPRQU", Len(SX1->X1_GRUPO))
aRegs 	:= {}
AADD(aRegs,{cPerg,"01","Da Data Atend.?","Da Data Atend.?","Da Data Atend.?","MV_CH1","D",08,00,00,"G"," ","MV_PAR01       ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","      "," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"02","Ate Data Atend.?","Ate Data Atend.?","Ate Data Atend.?","MV_CH2","D",08,00,00,"G"," ","MV_PAR02       ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","      "," ","   ","              ","                                        ","      "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
 lInclui := !dbSeek(cPerg + aRegs[i,2])
 RecLock("SX1", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()

  aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
  IF i == 1
    AADD(aHelpPor,"Informe a Data de Atendimento De ")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a Data de Atendimento Ate ")
  ENDIF
    PutSX1Help("P."+alltrim(cPerg)+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

RestArea(aArea)
Return('SX1: ' + cTexto  + CHR(13) + CHR(10))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_Dados  ºAutor  ³Microsiga           º Data ³  10/24/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Atualização do Novo campo Criado na GBH                   º±±
±±º          ³  Para ser preenchido pela Carteirinha ativa                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Static Function FS_Dados()
Local aArea      := GetArea()
 
Begin Transaction


DbSelectArea("GBH")
DbGoTop()
While !GBH->(Eof())
	If Empty(GBH->GBH_USUARI)
		GD4->(DbSetOrder(2))
		If GD4->(MsSeek(xFilial("GD4") + GBH->GBH_CODPAC + "1"))
			RecLock("GBH", .F.)			
				GBH->GBH_USUARI := GD4->GD4_MATRIC
			MsUnlock()
		Else
			GD4->(DbSetOrder(1))
			If GD4->(MsSeek(xFilial("GD4") + GBH->GBH_CODPAC))		
				RecLock("GBH", .F.)			
					GBH->GBH_USUARI := GD4->GD4_MATRIC
				MsUnlock()
			EndIf
		EndIf
	EndIf
GBH->(	DbSkip())
End

End Transaction

RestArea(aArea)

cTexto:="Realizado ajuste na Tabela GBH  Campo GBH_USUARI"

Return('Atualização de Dados : ' + cTexto  + CHR(13) + CHR(10)) 




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_AtuVid  ºAutor  ³Microsiga           º Data ³  10/24/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza Mativida no SIGAHSP                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Static Function FS_AtuVid()
Local cSql       := ""
Local aArea      := GetArea()
lOCAL cQuery		:=""
 
Begin Transaction
  
 	cSql := "SELECT DISTINCT GBH.GBH_MATVID,BA1.BA1_MATVID,GBH.GBH_CODPAC  FROM "+ RetSQLName("GBH") +  " GBH "
	cSql += "INNER JOIN " + RetSQLName("GD4") + " GD4 "
	cSql += " ON GD4.GD4_FILIAL = '" + xFilial("GD4") + "' AND "
	cSql += "    GD4.GD4_REGGER = GBH.GBH_CODPAC AND "
	cSql += "    GD4.D_E_L_E_T_ <> '*' "
	cSql += "    and GD4.GD4_MATRIC <> '"+Space(TamSx3("GD4_MATRIC")[1])+"' " 
   
	cSql += "INNER JOIN " + RetSQLName("BA1") + " BA1 "
	cSql += " ON BA1.BA1_FILIAL = '" + xFilial("BA1") + "' "  

	If AllTrim(TCGetDB()) $ "ORACLE"

		cSql += "  AND BA1_CODINT =  SubStr(GD4.GD4_MATRIC,1,4)  "
		cSql += "  AND BA1_CODEMP =  SubStr(GD4.GD4_MATRIC,5,4)  "
		cSql += "  AND BA1_MATRIC =  SubStr(GD4.GD4_MATRIC,9,6)  "
		cSql += "  AND BA1_TIPREG =  SubStr(GD4.GD4_MATRIC,15,2)  "
		cSql += "  AND BA1_DIGITO =  SubStr(GD4.GD4_MATRIC,17,1) "
	
	Else

		cSql += "  AND BA1_CODINT =  Substring(GD4.GD4_MATRIC,1,4)  "
		cSql += "  AND BA1_CODEMP =  Substring(GD4.GD4_MATRIC,5,4)  "
		cSql += "  AND BA1_MATRIC =  Substring(GD4.GD4_MATRIC,9,6)  "
		cSql += "  AND BA1_TIPREG =  Substring(GD4.GD4_MATRIC,15,2)  "
		cSql += "  AND BA1_DIGITO =  Substring(GD4.GD4_MATRIC,17,1) "
	Endif


cSql += "  OR BA1.BA1_MATANT = GD4.GD4_MATRIC"
cSql += "    AND BA1.D_E_L_E_T_ <> '*' "

cSql += "  WHERE  GBH.GBH_MATVID = '"+Space(TamSx3("GBH_MATVID")[1])+"' " 
cSQL += "		AND	GBH_FILIAL = '"+xFilial("GBH")+"'  "
cSql += "   AND  GBH.D_E_L_E_T_ <> '*' "
cSql += "  ORDER BY BA1.BA1_MATVID"
cSql := ChangeQuery(cSql)
  
 TcQuery cSql NEW ALIAS "TMP"
  
DbSelectArea("TMP")
DbGotop()

  While !TMP->(Eof()) 
  	cQuery := " UPDATE "+RetSqlName("GBH")
	cQuery += " SET GBH_MATVID  = '" + TMP->BA1_MATVID+"'"
	cQuery += " WHERE GBH_CODPAC = '" + TMP->GBH_CODPAC+"'"
	TCSqlExec(cQuery)
  
   TMP->(DbSkip())
  End
   
 DbSelectArea("TMP")
 DbCloseArea()
 
 End Transaction
 
 RestArea(aArea)
 
 cTexto:="Realizado ajuste na Tabela GBH no campo GBH_MATVID"
Return('Atualização de Dados : ' + cTexto  + CHR(13) + CHR(10))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuBBL ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 15/12/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualiza tabela "BBL" com os novos campos da tabela "BB0". ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuBBL()
	Local i           
	Local j
	Local cTexto := ""
	Local aCpos
	Local aEstrut
	           
	aEstrut := { "BBL_FILIAL", "BBL_PROGRA", "BBL_ALIAS1", "BBL_CAMPO1", "BBL_ALIAS2", "BBL_CAMPO2" }
	
	aCpos   := {}

aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_NOMUSR","GBH","GBH_NOME"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_ENDERE","GBH","GBH_END"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_MUNICI","GBH","GBH_MUN"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_ESTADO","GBH","GBH_EST"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_BAIRRO","GBH","GBH_BAIRRO"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_CPFUSR","GBH","GBH_CPF"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_CEPUSR","GBH","GBH_CEP"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_DRGUSR","GBH","GBH_RG"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_DATNAS","GBH","GBH_DTNASC"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_NR_END","GBH","GBH_NUM"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_COMEND","GBH","GBH_COMPLE"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_TELEFO","GBH","GBH_TEL"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_PAI","GBH","GBH_NOMPAI"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_MAE","GBH","GBH_NOMMAE"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_ALTURA","BA1","BA1_ALTURA"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_BAIRRO","BA1","BA1_BAIRRO"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_CDIDEN","BA1","BA1_CDIDEN"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_CEPUSR","BA1","BA1_CEPUSR"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_CODFUN","BA1","BA1_CODFUN"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_CODMUN","BA1","BA1_CODMUN"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_CODSET","BA1","BA1_CODSET"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_COMEND","BA1","BA1_COMEND"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_CORNAT","BA1","BA1_CORNAT"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_CPFMAE","BA1","BA1_CPFMAE"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_CPFPAI","BA1","BA1_CPFPAI"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_CPFPRE","BA1","BA1_CPFPRE"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_CPFUSR","BA1","BA1_CPFUSR"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_DATCPT","BA1","BA1_DATCPT"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_DATMAE","BA1","BA1_DATMAE"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_DATNAS","BA1","BA1_DATNAS"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_DATPAI","BA1","BA1_DATPAI"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_DDD	","BA1","BA1_DDD"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_DESCFU","BA1","BA1_DESCFU"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_DESCIV","BA1","BA1_DESCIV"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_DESSET","BA1","BA1_DESSET"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_DRGUSR","BA1","BA1_DRGUSR"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_EMAIL","BA1","BA1_EMAIL"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_ENDERE","BA1","BA1_ENDERE"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_ESTCIV","BA1","BA1_ESTCIV"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_IDADE","BA1","BA1_IDADE"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_INSALU","BA1","BA1_INSALU"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_INTERD","BA1","BA1_INTERD"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_MAE","BA1","BA1_MAE"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_MATVID","BA1","BA1_MATVID"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_MUNICI","BA1","BA1_MUNICI"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_NOMPRE","BA1","BA1_NOMPRE"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_NOMUSR","BA1","BA1_NOMUSR"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_NR_END","BA1","BA1_NR_END"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_NOMRED","BA1","BA1_NREDUZ"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_OBESO","BA1","BA1_OBESO"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_ORGEM","BA1","BA1_ORGEM"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_ORIEND","BA1","BA1_ORIEND"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_PAI","BA1","BA1_PAI"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_PESO","BA1","BA1_PESO"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_PISPAS","BA1","BA1_PISPAS"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_SANGUE","BA1","BA1_SANGUE"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_SEXO","BA1","BA1_SEXO"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_SOBRN","BA1","BA1_SOBRN"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_TELEFO","BA1","BA1_TELEFO"})
aAdd(aCpos, { xFilial("BBL"),"PLSA955","BTS","BTS_UNIVER","BA1","BA1_UNIVER"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_NOME","BTS","BTS_NOMUSR"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_END","BTS","BTS_ENDERE"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_MUN","BTS","BTS_MUNICI"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_EST","BTS","BTS_ESTADO"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_BAIRRO","BTS","BTS_BAIRRO"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_CPF","BTS","BTS_CPFUSR"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_CEP","BTS","BTS_CEPUSR"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_RG","BTS","BTS_DRGUSR"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_DTNASC","BTS","BTS_DATNAS"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_NUM","BTS","BTS_NR_END"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_COMPLE","BTS","BTS_COMEND"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_TEL","BTS","BTS_TELEFO"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_NOMPAI","BTS","BTS_PAI"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_NOMMAE","BTS","BTS_MAE"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_NOME","BA1","BA1_NOMUSR"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_END","BA1","BA1_ENDERE"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_MUN","BA1","BA1_MUNICI"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_EST","BA1","BA1_ESTADO"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_BAIRRO","BA1","BA1_BAIRRO"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_CPF","BA1","BA1_CPFUSR"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_CEP","BA1","BA1_CEPUSR"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_RG","BA1","BA1_DRGUSR"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_DTNASC","BA1","BA1_DATNAS"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_NUM","BA1","BA1_NR_END"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_COMPLE","BA1","BA1_COMEND"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_TEL","BA1","BA1_TELEFO"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_NOMPAI","BA1","BA1_PAI"})
aAdd(aCpos, { xFilial("BBL"),"HSPAHA58","GBH","GBH_NOMMAE","BA1","BA1_MAE"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","BA1","BA1_NOMUSR","GBH","GBH_NOME"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","BA1","BA1_ENDERE","GBH","GBH_END"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","BA1","BA1_MUNICI","GBH","GBH_MUN"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","BA1","BA1_ESTADO","GBH","GBH_EST"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","BA1","BA1_BAIRRO","GBH","GBH_BAIRRO"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","BA1","BA1_CPFUSR","GBH","GBH_CPF"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","BA1","BA1_CEPUSR","GBH","GBH_CEP"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","BA1","BA1_DRGUSR","GBH","GBH_RG"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","BA1","BA1_DATNAS","GBH","GBH_DTNASC"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","BA1","BA1_NR_END","GBH","GBH_NUM"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","BA1","BA1_COMEND","GBH","GBH_COMPLE"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","BA1","BA1_TELEFO","GBH","GBH_TEL"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","BA1","BA1_PAI","GBH","GBH_NOMPAI"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","BA1","BA1_MAE","GBH","GBH_NOMMAE"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","GBH","GBH_NOME","BTS","BTS_NOMUSR"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","GBH","GBH_END","BTS","BTS_ENDERE"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","GBH","GBH_MUN","BTS","BTS_MUNICI"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","GBH","GBH_EST","BTS","BTS_ESTADO"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","GBH","GBH_BAIRRO","BTS","BTS_BAIRRO"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","GBH","GBH_CPF","BTS","BTS_CPFUSR"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","GBH","GBH_CEP","BTS","BTS_CEPUSR"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","GBH","GBH_RG","BTS","BTS_DRGUSR"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","GBH","GBH_DTNASC","BTS","BTS_DATNAS"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","GBH","GBH_NUM","BTS","BTS_NR_END"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","GBH","GBH_COMPLE","BTS","BTS_COMEND"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","GBH","GBH_TEL","BTS","BTS_TELEFO"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","GBH","GBH_NOMPAI","BTS","BTS_PAI"})
aAdd(aCpos, { xFilial("BBL"),"PLSA260","GBH","GBH_NOMMAE","BTS","BTS_MAE"})
	
	
  DbSelectArea("BBL")
  BBL->(dbSetOrder(1)) // BBL_FILIAL + BBL_PROGRA + BBL_ALIAS1 + BBL_CAMPO1 + BBL_ALIAS2
	
	For i := 1 To Len(aCpos)
		If ! BBL->(MsSeek(aCpos[i, 1]+aCpos[i, 2]+aCpos[i, 3]+aCpos[i, 4]+aCpos[i, 5]))
			cTexto += IIf(Empty(cTexto), "", CRLF) + "Registro incluído na tabela BBL: "
			BBL->(RecLock("BBL", .T.))
			For j := 1 To Len(aCpos[i])		
				If ! Empty(BBL->(FieldName(FieldPos(aEstrut[j]))))
					BBL->(FieldPut(FieldPos(aEstrut[j]),aCpos[i, j]))
					cTexto += aCpos[i, j] + " "
				EndIf
			Next j
			BBL->(MsUnlock())
		EndIf
	Next i 
	       

	cTexto += IIf(!Empty(cTexto),CRLF + 'Atualizada a tabela BBL (Relacionamentos de Campos)'+CHR(13)+CHR(10),"")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return cTexto
