#INCLUDE "Protheus.ch"
#INCLUDE "Pco.ch"

#DEFINE PCO_LAST_UPDATED "15/02/2017"

#DEFINE X3_USADO_EMUSO 			"€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO 		"€€€€€€€€€€€€€€€"
#DEFINE X3_USADO_OBRIGATO 		"€€€€€€€€€€€€€€°"
#DEFINE X3_USADONAOOBRIG 		"‚À"
#DEFINE X3_NAOOBRIGAT 			"Á€"
#DEFINE X3_RESER 				"þÀ"
#DEFINE X3_RESEROBRIG 			"ƒ€"
#DEFINE X3_RESER_NUMERICO 		"øÇ"
#DEFINE X3_RES					"€€"

// INCLUIDO PARA TRADUCAO DE PORTUGAL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCO       ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de ambiente para o SIGAPCO         ³±±
±±³          ³ configurando o SX2,SX3 e SX6.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PCO                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCO()
Local nOpca      := 0
Local aAreaSIX   := SIX->(GetArea())
Local aAreaSX1   := SX1->(GetArea())
Local aAreaSX2   := SX2->(GetArea())
Local aAreaSX3   := SX3->(GetArea())
Local aAreaSX5   := SX5->(GetArea())
Local aAreaSX6   := SX6->(GetArea())
Local aAreaSX7   := SX7->(GetArea())
Local aAreaSX9   := SX9->(GetArea())
Local aAreaSXA   := SXA->(GetArea())
Local aAreaSXB   := SXB->(GetArea())
Local cArqSx2    := "SX2" + SM0->M0_CODIGO + "0"
Local cIndSx2    := cArqSx2

PRIVATE cMessage
PRIVATE aArqUpd  := {}
PRIVATE aREOPEN  := {}

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

cMens := STR0001 + CRLF +; // //"Atencao !"
		 	STR0002 + CRLF +; // //"Esta rotina ira atualizar os dicionarios de dados"
		 	STR0003 + CRLF +; // //"para a utilizacao das novas funcionalidades do SIGAPCO."
		 	STR0004 // //"Nao deve existir usuarios utilizando o sistema durante a atualizacao!"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ So continua se conseguir abrir o SX2 como exclusivo          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Aviso(STR0005 + PCO_LAST_UPDATED, cMens,{"OK",STR0006},3) == 1 .And. OpenSX2Excl(cArqSx2,cIndSx2) // //"Atualizacao de Dados  v. "###"Cancela"
	cMens := STR0007 + CRLF+; // //"Os novos campos serao criados no dicionario de dados"
			 	STR0008+CRLF+;  //"e nos arquivos do sistema."
			 	STR0009 //"Confirma a operacao ?"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ So continua se usuario autorizar criacao no SX3              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa({|lEnd| PCOProc(@lEnd)},STR0010,STR0011,.F.) //"Processando"###"Aguarde , processando preparacao dos arquivos"
EndIf


RestArea(aAreaSIX)
RestArea(aAreaSX1)
RestArea(aAreaSX2)
RestArea(aAreaSX3)
RestArea(aAreaSX5)
RestArea(aAreaSX6)
RestArea(aAreaSX7)
RestArea(aAreaSX9)
RestArea(aAreaSXA)
RestArea(aAreaSXB)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCOProc   ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PCO                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PCOProc(lEnd)
Local cTexto   := ''
Local cFile    :=""
Local cMask    := STR0012 //"Arquivos Texto (*.TXT) |*.txt|"
Local cCodigo  := "DM"
Local cAux     := ""
Local nRecno   := 0
Local nX       :=0
Local nRecAtu
Local aAreaSM0
Local nCFil		:= 0
Local aSM0		:= {}

ProcRegua(1)
IncProc(STR0013) //"Verificando integridade dos dicionarios...."

OpenSm0Excl()
aSM0 := AdmAbreSM0()

For nCFil := 1 to Len(aSM0)
	RpcSetType(3)
	RpcSetEnv(aSM0[nCFil][SM0_GRPEMP], aSM0[nCFil][SM0_CODFIL] )

	RpcClearEnv()
	OpenSm0Excl()
Next nCFil

For nCFil := 1 to Len(aSM0)

		RpcSetType(3)
		RpcSetEnv(aSM0[nCFil][SM0_GRPEMP], aSM0[nCFil][SM0_CODFIL] )
		
		cAux := ''
		cAux += CRLF
		cAux += CRLF
		cAux += Replicate( "-", 128 ) + CRLF
		cAux += Replicate( " ", 128 ) + CRLF
		cAux += "LOG DA ATUALIZACAO DOS DICIONÁRIOS" + CRLF
		cAux += Replicate( " ", 128 ) + CRLF
		cAux += Replicate( "-", 128 ) + CRLF
		cAux += CRLF
		cAux += " --------------------------------"  + CRLF
		cAux += " Dados do Ambiente" + CRLF
		cAux += " --------------------------------"  + CRLF
		cAux += " Empresa / Filial...: " + cEmpAnt + "/" + cFilAnt  + CRLF
		cAux += " Nome Empresa.......: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF
		cAux += " Nome Filial........: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF
		cAux += " DataBase...........: " + DtoC( dDataBase )  + CRLF
		cAux += " Data / Hora Inicio.: " + DtoC( Date() )  + " / " + Time()  + CRLF
		cAux += " Environment........: " + GetEnvServer()  + CRLF
		cAux += " StartPath..........: " + GetSrvProfString( "StartPath", "" )  + CRLF
		cAux += " RootPath...........: " + GetSrvProfString( "RootPath" , "" )  + CRLF
		cAux += " Versao.............: " + GetVersao(.T.)  + CRLF
		cAux += " Usuario TOTVS .....: " + __cUserId + " " +  cUserName + CRLF
		cAux += " Computer Name......: " + GetComputerName() + CRLF

		aInfo   := GetUserInfo()
		If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
			cAux += " "  + CRLF
			cAux += " --------------------------------"  + CRLF
			cAux += " Dados da Thread" + CRLF
			cAux += " --------------------------------"  + CRLF
			cAux += " Usuario da Rede....: " + aInfo[nPos][1] + CRLF
			cAux += " Estacao............: " + aInfo[nPos][2] + CRLF
			cAux += " Programa Inicial...: " + aInfo[nPos][5] + CRLF
			cAux += " Environment........: " + aInfo[nPos][6] + CRLF
			cAux += " Conexao............: " + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) )  + CRLF
		EndIf

		PCOGrvTxt( cAux + CRLF)
		PCOGrvTxt(" --------------------------------" + CRLF)
		PCOGrvTxt(" Log                             " + CRLF)
		PCOGrvTxt(" --------------------------------" + CRLF)
			
		ProcRegua(8)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os indices.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ProcRegua(2)
		IncProc(STR0024) // //"Analisando Indices..."
		PCOAtuSIX()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza as perguntes de relatorios.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc(STR0016) // //"Analisando Perguntas de Relatorios..."
		PCOAtuSX1()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o dicionario de arquivos.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc(STR0017) // //"Analisando Dicionario de Arquivos..."
		PCOAtuSX2()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o dicionario de dados.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc(STR0018) // //"Analisando Dicionario de Dados..."
		PCOAtuSX3()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os parametros.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc(STR0019) // // //"Analisando Tabelas..."
		PCOAtuSX5()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os parametros.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc(STR0020) // //"Analisando Parametros..."
		PCOAtuSX6(SM0->M0_CODFIL)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os gatilhos.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc(STR0021) // //"Analisando Gatilhos..."
		PCOAtuSX7()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os gatilhos.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc(STR0110)  // "Analisando Relacionamento entre tabelas"
		PCOAtuSX9()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os folder's de cadastro.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc(STR0022) //"Analisando Folder de Cadastro..."
		PCOAtuSXA()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza as consultas padroes.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc(STR0023) // //"Analisando Consultas Padroes..."
		PCOAtuSXB()
		
		PCOAtuSXD()

		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0025+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... ["
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0026,STR0027+ aArqUpd[nx] + STR0028,{STR0029},2) //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
				PCOGrvTxt( STR0030+aArqUpd[nx] +CRLF ) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
			EndIf
		Next nX

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os indices.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ProcRegua(2)
		IncProc(STR0024) // //"Analisando Indices..."
		PCOAtuSIX()

		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0025+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... ["
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0026,STR0027+ aArqUpd[nx] + STR0028,{STR0029},2) //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
				PCOGrvTxt(STR0030+aArqUpd[nx] +CRLF ) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
			EndIf
		Next nX

		If AL6->(FieldPos("AL6_UTILIZ")) >  0
			//popular o campo criado com "1"
			AL6->(dbGoTop())
			While AL6->(!Eof())
			  	If Empty(AL6->AL6_UTILIZ)
		    		RecLock("AL6", .F.)
				    AL6->AL6_UTILIZ := "1"
				    MsUnLock()
				EndIf
				AL6->(dbSkip())
			End
		EndIf

		RpcClearEnv()
		OpenSm0Excl()
Next nCFil


dbSelectArea("SM0")
dbGotop()
RpcSetEnv(aSM0[1][SM0_GRPEMP],aSM0[1][SM0_CODFIL],,,,, { "AE1" })

PCOGrvTxt( Replicate( "-", 128 ) + CRLF )
PCOGrvTxt( " Data / Hora Final.: " + DtoC( Date() ) + " / " + Time()  + CRLF)
PCOGrvTxt( Replicate( "-", 128 ) + CRLF)
cTexto := "Log de atualização disponível em: " + GetSrvProfString( "StartPath", "" ) + cLogFile

DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
DEFINE MSDIALOG oDlg TITLE STR0032 From 3,0 to 340,417 PIXEL //"Atualizacao concluida."
@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont:=oFont

DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga

ACTIVATE MSDIALOG oDlg CENTER


Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCOAtuSIX ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PCO                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PCOAtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME
Local lSIX   := .F.
Local lNew   := .F.
Local aSIX   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cAlias := ''
Local nX     := 0

PCOGrvTxt( " Inicio da Atualizacao" + " SIX" + CRLF)

If (cPaisLoc == "BRA")
	aEstrut:= {'INDICE','ORDEM','CHAVE','DESCRICAO','DESCSPA','DESCENG','PROPRI','F3','NICKNAME','SHOWPESQ' }
Else
	aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME"}
EndIf      

		//'INDICE'	,'ORDEM'	,'CHAVE'															   											,'DESCRICAO'											   					,'DESCSPA'														  	   		,'DESCENG'																	,'PROPRI'		,'F3'	,'NICKNAME'	,'SHOWPESQ'
Aadd(aSIX,{'AL3'	,'3'		,'AL3_FILIAL+AL3_CONFIG+AL3_CODIGO'																				,'Codigo Cubo + Configuração do Cubo'										,'Codigo Cubo + Configuracion de Cubo'										,'Cube code + Cube configuration'											,'S'			,''		,''			,'S'})
Aadd(aSIX,{'AL4'	,'2'		,'AL4_FILIAL+AL4_CONFIG+AL4_NIVEL'																				,'Codigo Cubo + Nivel'														,'Codigo Cubo + Nivel'														,'Cube code + Level'														,'S'			,''		,''			,'S'})
Aadd(aSIX,{'AL5'	,'1'		,'AL5_FILIAL+AL5_OBJETO+AL5_CELULA'																				,'Codigo do Objeto + Celula'												,'Codigo de Objeto + Celda'													,'Object code + Cell'														,'S'			,''		,''			,'S'})
Aadd(aSIX,{'AKD'	,'A'		,'AKD_FILIAL+AKD_CHAVE+AKD_SEQ'																					,'Chave + Sequencia'														,'Clave + Secuencia'														,'Key + Sequence'															,'S'			,''		,''			,'S'})
Aadd(aSIX,{'AKD'	,'B'		,'AKD_FILIAL+AKD_LCTBLQ'																						,'Lc.Bloqueio'																,'Lc.Bloqueio'																,'Lc.Bloqueio'																,'S'			,''		,''			,'S'})
Aadd(aSIX,{'AK2'	,'6'		,'AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_CLASSE+AK2_ID+DTOS(AK2_PERIOD)'											,'Plan. Orcam. + Versao + Classe + Item + Periodo'							,'Plan. Presp. + Version + Clase + Item + Periodo'							,'Bud. Works. + Version + Class + Item + Period'							,'S'			,''		,''			,'S'})
Aadd(aSIX,{'AK2'	,'7'		,'AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_OPER+AK2_ID+DTOS(AK2_PERIOD)'											,'Plan. Orcam. + Versao + Operac. + Item + Periodo'							,'Plan. Presp. + Version + Operac. + Item + Periodo'						,'Bud. Works. + Version + Opera. + Item + Period'							,'S'			,''		,''			,'S'})
Aadd(aSIX,{'AK2'	,'8'		,'AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_CC+AK2_ID+DTOS(AK2_PERIOD)'												,'Plan. Orcam. + Versao + C.Custo + Item + Periodo'							,'Plan. Presp. + Version + C.Costo + Item + Periodo'						,'Bud. Works. + Version + Cost C. + Item + Period'							,'S'			,''		,''			,'S'})
Aadd(aSIX,{'AK2'	,'9'		,'AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_ITCTB+AK2_ID+DTOS(AK2_PERIOD)'											,'Plan. Orcam. + Versao + It.Ctb. + Item + Periodo'							,'Plan. Presp. + Version + It.Ctb. + Item + Periodo'						,'Bud. Works. + Version + Acc.It. + Item + Period'							,'S'			,''		,''			,'S'})
Aadd(aSIX,{'AK2'	,'A'		,'AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_CLVLR+AK2_ID+DTOS(AK2_PERIOD)'											,'Plan. Orcam. + Versao + Cl.Vlr. + Item + Periodo'							,'Plan. Presp. + Version + Cl.Vlr. + Item + Periodo'						,'Bud. Works. + Version + Val.Cl. + Item + Period'							,'S'			,''		,''			,'S'})
Aadd(aSIX,{'AK2'	,'B'		,'AK2_FILIAL+AK2_FORMUL+AK2_ORCAME+AK2_VERSAO'																	,'Formula + Planilha Orcamentaria + Versao '								,'Formula + Planilla Presupuestaria + Version '								,'Formula + Budget worksheet + Version '									,'S'			,''		,''			,'S'})
Aadd(aSIX,{'AK2'	,'C'		,'AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_UNIORC+AK2_ID+DTOS(AK2_PERIOD)'											,'Plan. Orcam. + Versao + Desc.Unid. + Item + Periodo'						,'Plan. Presp. + Version + Desc.Unid. + Item + Periodo'						,'Bud. Works. + Version + Desc.Unid. + Item + Period'						,'S'			,''		,''			,'S'})
aAdd(aSIX,{'AL6'	,'1'		,'AL6_FILIAL+AL6_ENTIDA'																						,'Entidade'																	,'Entidade'																	,'Entidade'																	,'S'			,''		,''			,'S'})
aAdd(aSIX,{'AL7'	,'1'		,'AL7_FILIAL+AL7_ENTIDA+AL7_USER+AL7_FX_INI'																	,'Entidade+Usuario+Faixa Inicial'											,'Entidade+Usuario+Faixa Inicial'											,'Entidade+Usuario+Faixa Inicial'											,'S'			,''		,''			,'S'})
aAdd(aSIX,{'AL7'	,'2'		,'AL7_FILIAL+AL7_ENTIDA+AL7_ID+AL7_USER+AL7_FX_INI'																,'Entidade+Item+Usuario+Faixa Inicial'										,'Entidade+Item+Usuario+Faixa Inicial'										,'Entidade+Item+Usuario+Faixa Inicial'										,'S'			,''		,''			,'S'})
Aadd(aSIX,{'AKO'	,'2'		,'AKO_FILIAL+AKO_CODIGO+AKO_COPAI+AKO_ORDEM'																	,'Conta + Cota Superior + Ordem'											,'Conta + Cota Superior + Ordem'											,'Conta + Cota Superior + Ordem'											,'S'			,''		,''			,'S'})
Aadd(aSIX,{'AL8'	,'1'		,'AL8_FILIAL+AL8_CODIGO+AL8_CUBE'																				,'Codigo Consulta + Codigo do Cubo'											,'Codigo Consulta + Codigo do Cubo'											,'Query Code + Cube code'													,'S'			,''		,''			,'S'})
Aadd(aSIX,{'AL9'	,'1'		,'AL9_FILIAL+AL9_CODIGO+AL9_ITEM+AL9_CUBE+AL9_CONFIG'															,'Codigo Consulta+Item+Codigo Cubo + Configuracao de Cubo'					,'Codigo Consulta+Item+Codigo Cubo + Configuracion de Cubo'					,'Query Code + Item + Cube code + Cube Config.'								,'S'			,''		,''			,'S'})
Aadd(aSIX,{'SD3'	,'3'		,'D3_FILIAL+D3_COD+D3_LOCAL+D3_NUMSEQ+D3_CF'																	,'Produto + Armazem + Sequencial + Tipo RE/DE'								,'Producto + Deposito + Secuencia + Tipo Sol/Dev'							,'Product + Warehouse + Sequential + Req/Dev Type'							,'S'			,'SB1'	,''			,'S'})
Aadd(aSIX,{'ALF'	,'1'		,'ALF_FILIAL+ALF_PRGREL+ALF_CFGREL'            																	,'Relatorio + Configuracao'													,'Relatorio + Configuracao'													,'Relatorio + Configuracao'													,'S'			,''		,''			,'S'})
Aadd(aSIX,{'ALG'	,'1'		,'ALG_FILIAL+ALG_PRGREL+ALG_CFGREL+ALG_ORDPER' 																	,'Relatorio + Configuracao+Ordem Pergunte'									,'Relatorio + Configuracao+Ordem Pergunte'									,'Relatorio + Configuracao+Ordem Pergunte'									,'S'			,''		,''			,'S'})
Aadd(aSIX,{'ALH'	,'1'		,'ALH_FILIAL+ALH_PRGREL'            																			,'Relatorio'																,'Relatorio'																,'Relatorio'																,'S'			,''		,''			,'S'})
Aadd(aSIX,{'ALA'	,'1'		,'ALA_FILIAL+ALA_STATUS+Dtos(ALA_DATA)+ALA_HORA+ALA_CUBO'														,'Status + Data entrada + Hora entrada + Cubo'						,'Status + Fch. entrada + Hora entrada + Cubo'													,'Status + Inflow date + Inflow time + Cube'													,'S'			,''		,''			,'S'})
Aadd(aSIX,{'ALA'	,'2'		,'ALA_FILIAL+ALA_STATUS+ALA_CUBO+Dtos(ALA_DATA)+ALA_HORA'														,'Status + Cubo + Data entrada + Hora entrada'						,'Status + Cubo + Fch. entrada + Hora entrada'								,'Status + Cube + Inflow date + Inflow time'													,'S'			,''		,''			,'S'})
Aadd(aSIX,{'AKJ'	,'3'		,'AKJ_FILIAL+AKJ_CONFIG+AKJ_COD'																				,'Codigo Cubo + Codigo Tipo Bloqueio'										,'Codigo Cubo + Codigo Tipo Bloqueio'										,'Codigo Cubo + Codigo Tipo Bloqueio'										,'S'			,''		,''			,'S'})
Aadd(aSIX,{'AL4'	,'3'		,'AL4_FILIAL+AL4_CONFIG+AL4_CODIGO+AL4_NIVEL'																	,'Codigo Cubo +Codigo Configuracao+ Nivel'									,'Codigo Cubo +Codigo Configuracao+ Nivel'									,'Codigo Cubo +Codigo Configuracao+ Nivel'									,'S'			,''		,''			,'S'})
Aadd(aSIX,{'ALI'	,'5'		,'ALI_FILIAL+ALI_CHAVE'																							,'Chave'																	,'Chave'																	,'Chave'																	,'S'			,''		,''			,'S'})

// Protheus 10 R2
// So atualiza se já microu para o Release 1.3
If FindFunction("PCOLayer") .and. AliasInDic("AM2") .and. AliasInDic("AM8")
				//'INDICE'	,'ORDEM'	,'CHAVE'															   														,'DESCRICAO'											   					,'DESCSPA'														  	   		,'DESCENG'																	,'PROPRI'	,'F3'	,'NICKNAME'	,'SHOWPESQ'
	Aadd(aSIX	,{'ALR'		,'2'		,'ALR_FILIAL+ALR_CFGPLN+ALR_TPCOD+ALR_VARCOD+ALR_CODIGO'			   														,'Cod. Conf.+Tp.Planej.+Variacao+Codigo'				   					,'Cod. Conf.+Tp.Planej.+Variacao+Codigo'						  	   		,'Cod. Conf.+Tp.Planej.+Variacao+Codigo'									,'S'		,''		,''			,'S'})
	Aadd(aSIX	,{'ALX'		,'4'		,'ALX_FILIAL+ALX_PLANEJ+ALX_VERSAO+ALX_TIPOPL+ALX_VARPNJ+ALX_AM2ID'	   														,'Planejamento+Versao+Tipo Planej.+Variacao+Id Estrutura'  					,'Planejamento+Versao+Tipo Planej.+Variacao+Id Estrutura'		  	   		,'Planejamento+Versao+Tipo Planej.+Variacao+Id Estrutura'		   			,'S'		,''		,''			,'S'})
	Aadd(aSIX	,{'AM1'		,'2'		,'AM1_FILIAL+AM1_CFGPLN+AM1_CODIGO'									   														,'Configuracao+Codigo'			   						   					,'Configuracao+Codigo'											 			,'Configuracao+Codigo'											   			,'S'		,''		,''			,'S'})
	Aadd(aSIX	,{'AM2'		,'3'		,'AM2_FILIAL+AM2_PLANEJ+AM2_VERSAO+AM2_TIPOPL+AM2_ID+AM2_IDPAI'		   														,'Planejamento + Versao + Tipo Planej. + Sequencia+Id Pai' 					,'Planejamento + Versao + Tipo Planej. + Sequencia+Id Pai'		 			,'Planejamento + Versao + Tipo Planej. + Sequencia+Id Pai'		   			,'S'		,''		,''			,'S'})
	Aadd(aSIX	,{'AM2'		,'4'		,'AM2_FILIAL+AM2_PLANEJ+AM2_VERSAO+AM2_TIPOPL+AM2_IDPAI'			  														,'Planejamento+Versao+Tipo Planej.+Id Pai'				   					,'Planejamento+Versao+Tipo Planej.+Id Pai'						  			,'Planejamento+Versao+Tipo Planej.+Id Pai'									,'S'		,''		,''			,'S'})
	Aadd(aSIX	,{'AM2'		,'5'		,'AM2_FILIAL+AM2_PLANEJ+AM2_VERSAO+AM2_TIPOPL+AM2_IDPAI+AM2_AGREG+AM2_ID'													,'Planejamento+Versao+Tipo Planej.+Id Pai+Agregador+Sequencia'				,'Planificacio+Version+Tipo Planif.+Id Principal+Agregador+Secuencia'		,'Planning+Version+Tipo Planif.+Id Principal+Agregador+Secuencia'			,'S'		,''		,''			,'S'})
	Aadd(aSIX	,{'AM5'		,'2'		,'AM5_FILIAL+AM5_CFGPLN+AM5_TPCOD+AM5_VARCOD+AM5_CODIGO'																	,'Cod. Conf.+Tp.Planej.+Variacao+Codigo'									,'Cod. Conf.+Tp.Planej.+Variacao+Codigo'									,'Cod. Conf.+Tp.Planej.+Variacao+Codigo'									,'S'		,''		,''			,'S'})
	Aadd(aSIX	,{'AM8'		,'3'		,'AM8_FILIAL+AM8_CFGPLN+AM8_TPCOD+AM8_VARCOD+AM8_ID'																		,'Cod. Conf.+Tp.Planej.+Variacao+Codigo'									,'Cod. Conf.+Tp.Planej.+Variacao+Codigo'									,'Cod. Conf.+Tp.Planej.+Variacao+Codigo'									,'S'		,''		,''			,'S'})
	Aadd(aSIX	,{'AMB'		,'1'		,'AMB_FILIAL+AMB_CODIGO'																									,'Codigo'																	,'Codigo'																	,'Codigo'																	,'S'		,''		,''			,'S'})
	Aadd(aSIX	,{'AMC'		,'1'		,'AMC_FILIAL+AMC_CFGPLN+AMC_TPCOD+AMC_NIVEL'																				,'Cod. Conf.+Tp. Codigo+Nivel'												,'Cod. Conf.+Tp. Codigo+Nivel'												,'Cod. Conf.+Tp. Codigo+Nivel'												,'S'		,''		,''			,'S'})
	Aadd(aSIX	,{'AMD'		,'1'		,'AMD_FILIAL+AMD_CFGPLN+AMD_TPCOD+AMD_VARCOD'																				,'Cod. Conf.+Tp. Codigo+Variacao'											,'Cod. Conf.+Tp. Codigo+Variacao'											,'Cod. Conf.+Tp. Codigo+Variacao'											,'S'		,''		,''			,'S'})
	Aadd(aSIX	,{'AME'		,'1'		,'AME_FILIAL+AME_PLANEJ+AME_VERSAO+AME_TPCOD+AME_SEQ'																		,'Cod. Plan.+Ver. Plan.+Tipo Plan.+Seq. Tp. Pla'							,'Cod. Plan.+Ver. Plan.+Tipo Plan.+Seq. Tp. Pla'							,'Cod. Plan.+Ver. Plan.+Tipo Plan.+Seq. Tp. Pla'							,'S'		,''		,''			,'S'})
	aAdd(aSIX	,{'AMJ'		,'1'		,'AMJ_FILIAL+AMJ_LOTE+AMJ_ID+AMJ_CHAVE'																						,'Lote + Item'      														,'Lote + Item'      														,'Lot + Item'																,'S'		,''		,''			,'S'})
	aAdd(aSIX	,{'AMJ'		,'2'		,'AMJ_FILIAL+AMJ_CHAVE+AMJ_SEQ'											   													,'Chave + Sequencia'														,'Clave + Secuencia'														,'Key + Sequence'															,'S'		,''		,''			,'S'})
	aAdd(aSIX	,{'AMJ'		,'3'		,'AMJ_FILIAL+AMJ_PROCES+AMJ_ITEM+AMJ_CHAVE+AMJ_SEQ'																			,'Processo + Itm.Processo + Chave + Sequencia'								,'Proceso + Item Proceso + Clave + Secuencia'								,'Process + Process It. + Key + Sequence'									,'S'		,''		,''			,'S'})
	aAdd(aSIX	,{'AMJ'		,'4'		,'AMJ_FILIAL+AMJ_PROCES+AMJ_ITEM+AMJ_SEQ+AMJ_CO+AMJ_CLASSE+AMJ_OPER+AMJ_CC+AMJ_ITCTB+AMJ_CLVLR+DTOS(AMJ_DATA)'				,'Processo+Itm.Processo+Sequencia+C.O.+Classe Orc.+Operacao+Centro Custo'	,'Proceso + Itm.Proceso + Secuencia + Cuenta Pres + Clase Pres. + Operac'	,'Process + Proc. Item + Sequence + Bud. Account + Bud. Class + Operatio'	,'S'   		,''		,''			,'S'})
	aAdd(aSIX	,{'AMJ'		,'5'		,'AMJ_FILIAL+AMJ_PROCES+AMJ_ITEM+AMJ_SEQ+AMJ_CO+AMJ_CLASSE+AMJ_OPER+AMJ_CC+AMJ_ITCTB+AMJ_CLVLR+AMJ_UNIORC+DTOS(AMJ_DATA)'	,'Processo+Itm.Processo+Sequencia+C.O.+Classe Orc.+Operacao+Centro Custo'	,'Proceso+Item Proceso+Secuencia+C.P+Classe Orc.+Operacion+Centro Costo+'	,'Process+Item Proceso+Secuencia+C.P+Classe Orc.+Operacion+Centro Costo+'	,'S'		,''		,''			,'S'})
	aAdd(aSIX	,{'AMK'		,'1'		,'AMK_FILIAL+AMK_PROCES+AMK_ITEM+AMK_SEQ'																					,'Processo + Item + Sequencia'												,'Proceso + Item + Secuencia'												,'Process + Item + Sequence'												,'S'		,''		,''			,'S'})
	//06/08/2010
	Aadd(aSIX	,{'AMQ'		,'1'		,'AMQ_FILIAL+AMQ_EVENT'																										,'Evento'																	,'Evento'																	,'Event' 																	,'S'		,''		,''			,'S'})
	Aadd(aSIX	,{'AMO'		,'1'		,'AMO_FILIAL+AMO_FASE'																										,'Fase'																		,'Fase'																		,'Phase' 																	,'S'		,''		,''			,'S'})
	Aadd(aSIX	,{'AMR'		,'1'		,'AMR_FILIAL+AMR_FASE+AMR_EVENT'																							,'Fase+Evento'																,'Fase+Evento'																,'Phase+Event'																,'S'		,''		,''			,'S'})
	Aadd(aSIX	,{'AMR'		,'2'		,'AMR_FILIAL+AMR_EVENT'																										,'Evento'																	,'Evento'																	,'Event'																	,'S'		,''		,''			,'S'})
	//11/08/2010
	Aadd(aSIX	,{'AMT'		,'1'		,'AMT_FILIAL+AMT_PLANEJ+AMT_VERSAO+AMT_ID'																					,'Plan. Planej+Rev. Plan. Planje+Cod. ID'									,'Plan. Planej+Rev. Plan. Planje+Cod. ID'									,'Plan. Planej+Rev. Plan. Planje+Cod. ID'									,'S'		,''		,''			,'S'})
	//19/08/2010
	Aadd(aSIX	,{'AMU'		,'1'		,'AMU_FILIAL+AMU_CODPLN+AMU_CODUSR'																							,'Planejamento+Cod Usuario'													,'Planejamento+Cod Usuario'													,'Planejamento+Cod Usuario'													,'S'		,'' 	,''			,'S'})
	Aadd(aSIX	,{'AMU'		,'2'		,'AMU_FILIAL+AMU_CODPLN+AMU_ITPLN+AMU_CODUSR'																				,'Planejamento+Item Plan.+Cod Usuario'										,'Planejamento+Item Plan.+Cod Usuario'										,'Planejamento+Item Plan.+Cod Usuario'										,'S'		,'' 	,''			,'S'})
	//02/09/2010
	Aadd(aSIX	,{'ALV'		,'1'		,'ALV_FILIAL+ALV_CODIGO+ALV_VERSAO+ALV_VERREV'																				,'Codigo + Versao + Cod.Revisao'											,'Codigo + Versao + Cod.Revisao'											,'Codigo + Versao + Cod.Revisao'		   									,'S'		,'' 	,''			,'S'})
	Aadd(aSIX	,{'AK1'		,'3'		,'AK1_FILIAL+AK1_FASE'																								   		,'Fase'																		,'Fase'																		,'Fase'																		,'S'		,'' 	,''			,'S'})
	Aadd(aSIX	,{'AMF'		,'1'		,'AMF_FILIAL+AMF_CODIGO'		   																							,'Und. Orc.'		   														,'Und. Orc.'		  														,'Und. Orc.'		 														,'S'		,''		,''			,'S'})
	Aadd(aSIX	,{'AMG'		,'1'		,'AMG_FILIAL+AMG_COD'  																										,'Codigo'			  														,'Codigo'			   														,'Codigo	'																,'S'		,''		,''			,'S'})
	Aadd(aSIX	,{'AMG'		,'2'		,'AMG_FILIAL+AMG_DESCRI'																									,'Descricao'		  														,'Descricao'																,'Descricao	'		 														,'S'		,''		,''			,'S'})
	Aadd(aSIX	,{'AMH'		,'1'		,'AMH_FILIAL+AMH_CODFAS+AMH_CODEVT'																							,'Cod Fase+Cod Evento'														,'Cod Fase+Cod Evento' 														,'Cod Fase+Cod Evento'														,'S'		,''		,''			,'S'})
	Aadd(aSIX	,{'AMI'		,'1'		,'AMI_FILIAL+AMI_CODEVT'		   																							,'Cod. Evento'																,'Cod. Evento'																,'Cod. Evento'		  														,'S'		,''		,''			,'S'})
	Aadd(aSIX	,{'AMI'		,'2'		,'AMI_FILIAL+AMI_DESCRI'																									,'Descricao'																,'Descricao'		   														,'Descricao'		  														,'S'		,''		,''			,'S'})
	aAdd(aSIX	,{'AMW'		,'1'		,'AMW_FILIAL+AMW_CODIGO'																									,'Codigo'																	,'Codigo'																	,'Code'																		,'S'		,''		,''			,'S'})
	aAdd(aSIX	,{'AMZ'		,'1'		,'AMZ_FILIAL+AMZ_CODIGO+AMZ_ITEM'																							,'Codigo+Item'																,'Codigo+Item'																,'Code+Item'																,'S'		,''		,''			,'S'})
	aAdd(aSIX	,{'AMZ'		,'2'		,'AMZ_FILIAL+AMZ_CODIGO+AMZ_CLASSE+AMZ_OPER+AMZ_CC+AMZ_ITCTB+AMZ_CLVLR+AMZ_UNIORC'											,'Codigo+Classe Orcam+Operacao+Centro Custo+Item Contab+Classe Valor+Und'	,'Codigo+Clase Presup+Operacion+Centro Costo+Item Contab.+Clase Valor'		,'Code+Budg.Class+Operation+Cost Center+Acct.Item+Value Catg.'				,'S'		,''		,''			,'S'})
    //19/10/2010 abel
	Aadd(aSIX	,{'AMV'		,'1'		,'AMV_FILIAL+AMV_PROJOR+AMV_CODCON'																							,'Cod.Projeto+C.O.'															,'Cod.Proyecto+C.P.'														,'Project Cd.+B.A.'															,'S'		,''		,''			,'S'})
	//25/10/2010 - Jair Ribeiro
	Aadd(aSix	,{'AMX'		,'1'		,'AMX_FILIAL+AMX_CODIGO'																									,'Cod.Projeto'																,'Cod.Proyecto'																,'Project Code'																,'S'	   	,''		,''			,'S'})
	Aadd(aSix	,{'AMX'		,'2'		,'AMX_FILIAL+AMX_PLNORC'																									,'Plan.Orc'																	,'Plan.Presup.'																,'Budget.Worksheet'															,'S'	   	,''		,''			,'S'})
	Aadd(aSix	,{'AMY'		,'1'		,'AMY_FILIAL+AMY_CODPRO+AMY_CODUNI+AMY_CCUSTO'																				,'Cod.Projeto+Unid.Orc+C.Custo'												,'Cod.Proyecto+Unid.Presup+C.Costo'											,'Project Code+Budget.Unit.+C.Center'										,'S'		,''		,''			,'S'})
	Aadd(aSix	,{'AMY'		,'2'		,'AMY_FILIAL+AMY_CODPRO+AMY_CODUNI+AMY_CCSUP'																				,'Cod.Projeto+Unid.Orc+CCusto Sup.'											,'Cod.Proyecto+Unid.Presup+CCosto Sup.'										,'Project Code+Budget.Unit+Sup.CCenter'										,'S'	   	,''		,''			,'S'})
	Aadd(aSix	,{'AMY'		,'3'		,'AMY_FILIAL+AMY_CODPRO+AMY_CCUSTO'																							,'Cod.Projeto+C.Custo'														,'Cod.Proyecto+C.Costo'														,'Project Code+C.Center'													,'S'		,''		,''			,'S'})
	Aadd(aSix	,{'AMY'		,'4'		,'AMY_FILIAL+AMY_CODPRO+AMY_CCSUP'																							,'Cod.Projeto+CCusto Sup.'													,'Cod.Proyecto+CCosto Sup.'													,'Project Code+Sup.CCenter'													,'S'		,''		,''			,'S'})
	Aadd(aSix	,{'AMY'		,'5'		,'AMY_FILIAL+AMY_CODUNI'																									,'Unid.Orc'																	,'Unidad Presup.'															,'Budget.Unit'																,'S'	   	,''		,''			,'S'})
	Aadd(aSIX	,{'AMM'		,'1'		,'AMM_FILIAL+AMM_CODIGO'																									,'Proj.Planej'																,'Proyecto Planific.'														,'Proj.Planning'															,'S'	   	,''		,''			,'S'})
	Aadd(aSIX	,{'AMM'		,'2'   		,'AMM_FILIAL+AMM_PLNORC'																									,'Plan.Planej'																,'Planilla Planific.'														,'Work.Planning'															,'S'	   	,''		,''			,'S'})
	Aadd(aSix	,{'AMP'		,'1'		,'AMP_FILIAL+AMP_CODPRO+AMP_CODUNI+AMP_CCUSTO'																				,'Cod.Projeto+Unid.Orc+C.Custo'												,'Cod.Proyecto+Unid.Presup.+C.Costo'										,'Project Code+Budget.Unit.+C.Center'										,'S'		,''		,''			,'S'})
	Aadd(aSix	,{'AMP'		,'2'		,'AMP_FILIAL+AMP_CODPRO+AMP_CODUNI+AMP_CCSUP'																				,'Cod.Projeto+Unid.Orc+CCusto Sup.'											,'Cod.Proyecto+Unid.Presup.+CCosto Sup.'									,'Project Code+Budget.Unit+Sup.CCenter'										,'S'		,''		,''			,'S'})
	Aadd(aSix	,{'AMP'		,'3'   		,'AMP_FILIAL+AMP_CODPRO+AMP_CCUSTO'																							,'Cod.Projeto+C.Custo'														,'Cod.Proyecto+C.Costo'														,'Project Code+C.Center'													,'S'	   	,''		,''			,'S'})
	Aadd(aSix	,{'AMP'		,'4'		,'AMP_FILIAL+AMP_CODPRO+AMP_CCSUP'																							,'Cod.Projeto+CCusto Sup.'													,'Cod.Proyecto+CCosto Sup.'													,'Project Code+Sup.CCenter'													,'S'		,''		,''			,'S'})
	Aadd(aSix	,{'AMP'		,'5'		,'AMP_FILIAL+AMP_CODUNI'																									,'Unid.Orc'																	,'Unid.Presup.'																,'Budget.Unit'																,'S'		,''		,''			,'S'})
	Aadd(aSix	,{'ALX'		,'5'		,'ALX_FILIAL+ALX_PLANEJ+ALX_VERSAO+ALX_CC'																					,'Planejamento+Versao+Centro Custo'											,'Planificac.+Version+C.Costo'												,'Planning+Version+C.Center'												,'S'		,''		,''			,'S'})
	aAdd(aSIX	,{'AKR'		,'1'   		,'AKR_FILIAL+AKR_ORCAME+AKR_REVISA'																							,'Planilha Orc + Versao Sim.'												,'Planilla Pr. + Version Sim.'												,'Bud.Worksh. + Sim. Version'												,'S'		,''		,''			,'S'})
	aAdd(aSIX	,{'AKR'		,'2'		,'AKR_FILIAL+AKR_DESCRI+AKR_ORCAME'																							,'Descricao + Planilha Orc'													,'Descripcion + Planilla Pr.'												,'Description + Bud.Worksh.'												,'S'   		,''		,''			,'S'})
	
	// Cabeçalho do Cadastro de Grupos de Usuários do Ambiente Planejamento e Controle Orçamentário
	aAdd(aSIX	,{'ALB'		,'1'		,'ALB_FILIAL+ALB_CODIGO'																									,'Código'																	,'Codigo'																	,'Code'												                        ,'S'   		,''		,''			,'S'})
	// Itens do Cadastro de Grupos de Usuários do Ambiente Planejmanento e Controle Orçamentário
	aAdd(aSIX	,{'ALC'		,'1'		,'ALC_FILIAL+ALC_GRUPO+ALC_USUARI'																					     	,'Grupo + Usuário'															,'Grupo + Usuario'														    ,'Group + User'										                        ,'S'   		,''		,''			,'S'})
	// AKH
	aAdd(aSIX	,{'AKH'		,'2'		,'AKH_FILIAL+AKH_CODBLQ'          																						    ,'Tp Bloqueio'															    ,'Tp bloqueo'														        ,'Lock Tp.Cd. '										                        ,'S'   		,''		,''			,'S'})
EndIf

ProcRegua(Len(aSIX))

If cPaisLoc != "BRA"
	For nX := 1 To Len(aSIX)
		If Len(aSIX[nX]) > 9
			ADel(aSIX[nX],10)
			ASize(aSIX[nX],Len(aSIX[nX])-1)
		EndIf
	Next nX
EndIf
ProcRegua(Len(aSIX))

dbSelectArea("SIX")
dbSetOrder(1)
For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !dbSeek(aSIX[i,1]+aSIX[i,2])
			lNew:= .T.
		Else
			lNew:= .F.
		EndIf

		If lNew .Or. !(UPPER(AllTrim(CHAVE))==UPPER(Alltrim(aSIX[i,3])))
			aAdd(aArqUpd,aSIX[i,1])
			lSIX := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf

			RecLock("SIX",lNew)
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
		EndIf
		IncProc(STR0043) // //"Atualizando Indices..."
	EndIf
Next i

If lSIX
	PCOGrvTxt( STR0044+cAlias+CRLF )//"Indices atualizados  : "
EndIf

PCOGrvTxt( " Fim da Atualizacao" + " SIX" + CRLF + CRLF)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCOAtuSX1 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos SX1                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PCO                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PCOAtuSX1()
//				X1_GRUPO   X1_ORDEM   X1_PERGUNT X1_PERSPA X1_PERENG  X1_VARIAVL X1_TIPO    X1_TAMANHO X1_DECIMAL X1_PRESEL
//				X1_GSC     X1_VALID   X1_VAR01   X1_DEF01  X1_DEFSPA1 X1_DEFENG1 X1_CNT01   X1_VAR02   X1_DEF02
//				X1_DEFSPA2 X1_DEFENG2 X1_CNT02   X1_VAR03  X1_DEF03   X1_DEFSPA3 X1_DEFENG3 X1_CNT03   X1_VAR04   X1_DEF04
// 				X1_DEFSPA4 X1_DEFENG4 X1_CNT04   X1_VAR05  X1_DEF05   X1_DEFSPA5 X1_DEFENG5 X1_CNT05   X1_F3      X1_GRPSXG X1_PYME
Local aSX1   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX1	 := .F.

PCOGrvTxt( " Inicio da Atualizacao" + " SX1" + CRLF)

If (cPaisLoc == "BRA")
	aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
				"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;
				"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;
				"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_GRPSXG","X1_PYME"}
Else
	aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
				"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;
				"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;
				"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_GRPSXG","X1_PYME"}
EndIf

PMSXField("SX1"/*cAlias*/, "PCO10001"/*cIndexKey*/, "X1_DEF04"/*cField*/, "Espec.Campos"/*cNewValue*/)
PMSXField("SX1"/*cAlias*/, "PCO10001"/*cIndexKey*/, "X1_DEFSPA4"/*cField*/, "Espec.Campos"/*cNewValue*/)
PMSXField("SX1"/*cAlias*/, "PCO10001"/*cIndexKey*/, "X1_DEFENG4"/*cField*/, "Field speci."/*cNewValue*/)

aAdd(aSX1,{Padr("PCA300",10),"05","Tipo de Saldo      ?","Tipo de Saldo ?"     , "Balance Type  ?"   ,"mv_ch5","N",1,0,1,"C","", "mv_par05","Todos","Todas","All","","","Específico",;
				"Específico","Specific","","","","","","","","","","","","","","","","","","","S"})
aAdd(aSX1,{Padr("PCA300",10),"06","Tipo de Saldo Base ?","Tipo de Saldo Base ?","Base Balance Type ?","mv_ch6","C",2,0,0,"G","", "mv_par06","","","","","","",;
				"",""                  ,"","","","","","","","","","","","","","","","","AL2A","","S"})
aAdd(aSX1,{Padr("PCO120",10),"01","Atl. Saldos Cubos ?","¿Actl. Saldos Cubos ?","Upd. Balance of Cubes ?","mv_ch1","N",1,0,1,"C","","mv_par01","Sim","Si","Yes","","","Não",;
				"No","No"              ,"","","","","","","","","","","","","","","","","","","S"})
ProcRegua(Len(aSX1))

dbSelectArea("SX1")
dbSetOrder(1)
For i:= 1 To Len(aSX1)
	If !Empty(aSX1[i][1])
		If !dbSeek(aSX1[i,1]+aSX1[i,2])
			lSX1 := .T.
			RecLock("SX1",.T.)

			For j:=1 To Len(aSX1[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX1[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc(STR0046) // //"Atualizando Perguntas de Relatorios..."
		EndIf
	EndIf
Next i

PCOGrvTxt( " Fim da Atualizacao" + " SX1" + CRLF + CRLF)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCOAtuSX2 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PCO                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PCOAtuSX2()
//X2_CHAVE X2_PATH X2_ARQUIVOC,X2_NOME,X2_NOMESPAC X2_NOMEENGC X2_DELET X2_MODO X2_TTS X2_ROTINA
Local aSX2		:= {}
Local aSX2Alter	:= {}
Local aEstrut	:= {}
Local i			:= 0
Local j			:= 0
Local lSX2		:= .F.
Local cAlias	:= ''
Local cPath		:= ''
Local cNome		:= ''

PCOGrvTxt( " Inicio da Atualizacao" + " SX2" + CRLF)

dbSelectArea( 'SX2' )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cNome := Substr( SX2->X2_ARQUIVO, 4 )

If (cPaisLoc == "BRA")
	aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPAC","X2_NOMEENGC","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME","X2_UNICO","X2_MODOUN","X2_MODOEMP"}
Else
	aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME","X2_UNICO","X2_MODOUN","X2_MODOEMP"}
EndIf

Aadd(aSX2,{"AL5",cPath,"AL5"+cNome,"INTEGRACAO PCO x MSEXCEL"    ,"INTEGRACION PCO x MSEXCEL"   ,"PCO x MSEXCEL integratn.",0,"E","N","","S","","E","E"})
aAdd(aSX2,{"AL6",cPath,"AL6"+cNome,"Tabela Restricao Acesso"     ,"Tabela Restricao Acesso"     ,"Tabela Restricao Acesso",0,"E","N","","S","","E","E"})
aAdd(aSX2,{"AL7",cPath,"AL7"+cNome,"Restricao Usuario x Entidade","Restricao Usuario x Entidade","Restricao Usuario x Entidade",0,"E","N","","S","","E","E"})

aAdd(aSX2,{"AL8",cPath,"AL8"+cNome,"Consultas Pre Cfg.Cubo Gerencial","Consultas Pre Cfg.Cubo Gestion","Queries Pre Cfg. Manag. Cube",0,"E","N","","S","","E","E"})
aAdd(aSX2,{"AL9",cPath,"AL9"+cNome,"Consultas Pre Cfg.Cubo Gerencial-Itens","Consultas Pre Cfg.Cubo Gestion-Itens","Queries Pre Cfg. Manag. Cube-It.",0,"E","N","","S","","E","E"})

aAdd(aSX2,{"ALF",cPath,"ALF"+cNome,"Cadastro Relat. Pre Configurados","Cadastro Relat. Pre Configurados","Cadastro Relat. Pre Configurados",0,"E","N","","S","","E","E"})
aAdd(aSX2,{"ALG",cPath,"ALG"+cNome,"Parametros Relat. Pre Configurados","Parametros Relat. Pre Configurados","Parametros Relat. Pre Configurados",0,"E","N","","S","","E","E"})
aAdd(aSX2,{"ALH",cPath,"ALH"+cNome,"Relatorios","Relatorios","Relatorios",0,"E","N","","S","","E","E"})
//02/09/2010
aAdd(aSX2,{"ALV",cPath,"ALV"+cNome,"Planilha de Planejamento","Planilha de Planejamento","Planilha de Planejamento",0,"E","N","","S","","E","E"})

aAdd(aSX2,{"ALA",cPath,"ALA"+cNome,"Fila de atualizacao de cubos","Fila de Procesamiento PCO","PCO processing queue",0,"E","N","","S","","E","E"})

// Protheus 10 R2
// So atualiza se já microu para o Release 1.3
If FindFunction("PCOLayer") .and. AliasInDic("AM2") .and. AliasInDic("AM8")
	aAdd(aSX2,{"AMC",cPath,"AMC"+cNome,"ESTRUTURA DO TIPO DE PLANEJAME","ESTRUTURA DO TIPO DE PLANEJAME","ESTRUTURA DO TIPO DE PLANEJAME",0,"E","","","S","","E","E"})
	aAdd(aSX2,{"AMB",cPath,"AMB"+cNome,"CONFIGURACAO DE PLANEJAMENTO","CONFIGURACAO DE PLANEJAMENTO","CONFIGURACAO DE PLANEJAMENTO",0,"E","","","S","","E","E"})
	aAdd(aSX2,{"AMD",cPath,"AMD"+cNome,"VARIACAO DO TIPO DE PLANEJAMEN","VARIACAO DO TIPO DE PLANEJAMEN","VARIACAO DO TIPO DE PLANEJAMEN",0,"E","","","S","","E","E"})
	aAdd(aSX2,{"AME",cPath,"AME"+cNome,"HISTORICO DE PLANEJAMENTO","HISTORICO DE PLANEJAMENTO","HISTORICO DE PLANEJAMENTO",0,"E","","","S","","E","E"})
				//"X2_CHAVE","X2_PATH"	,"X2_ARQUIVO","X2_NOME"							,"X2_NOMESPAC"						,"X2_NOMEENGC"						,"X2_DELET"	,"X2_MODO"	,"X2_TTS"	,"X2_ROTINA","X2_PYME"	,"X2_UNICO"								  		,"X2_MODOUN","X2_MODOEMP"
	aAdd(aSX2	,{"AMF"		,cPath	,"AMF"+cNome	,"UNIDADE ORCAMENTARIA"				,"UNIDADE ORCAMENTARIA"			 	,"UNIDADE ORCAMENTARIA"		  		,0			,"C"		,""			,""			,""			,""										   	  		,"C"		,"C"})
	aAdd(aSX2	,{"AMG"		,cPath	,"AMG"+cNome	,"CADASTRO DE FASES PLANEJAMENTO"	,"CADASTRO DE FASES PLANEJAMENTO"	,"CADASTRO DE FASES PLANEJAMENTO"	,0			,"C"		,""			,""			,""			,""										  	  		,"C"		,"C"})
	aAdd(aSX2	,{"AMH"		,cPath	,"AMH"+cNome	,"FASES X EVENTO"					,"FASES X EVENTO"				 	,"FASES X EVENTO"				  	,0			,"C"		,""			,""			,""			,""										  	  		,"C"		,"C"})
	aAdd(aSX2	,{"AMI"		,cPath	,"AMI"+cNome	,"CADASTRO DE ACOES"				,"CADASTRO DE ACOES"			 	,"CADASTRO DE ACOES"			  	,0			,"C"		,""			,""			,""			,""		   								   	  		,"C"		,"C"})
	aAdd(aSX2Alter,{"AMJ"	,cPath	,"AMJ"+cNome	,"ÁREA DE INTEGRAÇÃO DO PCO"    	,"AREA DE INTEGRAC. DEL PCO"    	,"PCO INTEGRATION AREA"     	,0			,"C"		,""			,""			,"S"		,"AMJ_FILIAL+AMJ_LOTE+AMJ_ID+AMJ_CHAVE"		 		,"C"		,"C"})
	aAdd(aSX2	,{'AMK'		,cPath	,"AMK"+cNome	,"Conf.Lancamento de Integração"	,"Conf.Lancamento de Integração"	,"Conf.Lancamento de Integração"	,0			,"C"		,""			,""			,"S"		,"AMK_FILIAL+AMK_PROCES+AMK_ITEM+AMK_SEQ"  	  		,"C"		,"C"})
	//06/08/2010	
	aAdd(aSX2Alter,{"AMQ"	,cPath	,"AMQ"+cNome	,"EVENTOS PLANILHA ORCAMENTARIA"	,"EVENTOS DE LA PLANILLA PRESUPOSTARIA"	,"BUDGETARY WORKSHEET EVENTS"	,0			,"C"		,""			,""			,"S"		,"AMQ_FILIAL+AMQ_EVENT"					   	  		,"C"		,"C"}) 
	aAdd(aSX2Alter,{"AMO"	,cPath	,"AMO"+cNome	,"FASE ORCAMENTARIA"				,"FASE PRESUPOSTARIA"				,"BUDGETARY PHASE"					,0			,"C"		,""			,""			,"S"		,""										   	  		,"C"		,"C"}) 
	aAdd(aSX2Alter,{"AMR"	,cPath	,"AMR"+cNome	,"FASE X EVENTOS ORCAMENTARIOS"		,"FASE X EVENTOS PRESUPOSTARIOS"	,"PHASE X BUDGETARY EVENTS"			,0			,"C"		,""			,""			,"S"		,"AMR_FILIAL+AMR_FASE+AMR_EVENT"		   	   		,"C"		,"C"}) 
	//11/08/2010
	aAdd(aSX2	,{"AMT"     ,cPath	,"AMT"+cNome	,"RESTRICAO DE PLANEJAMENTO"      	,"RESTRICAO DE PLANEJAMENTO"        ,"RESTRICAO DE PLANEJAMENTO"    	,0          ,"C"       	,""     	,""         ,"S"      	,"AMT_FILIAL+AMT_PLANEJ+AMT_VERSAO+AMT_ID+AMT_DATAI","C"      	,"C"}) 	
	//19/08/2010                             
	aAdd(aSX2	,{"AMU"     ,cPath	,"AMU"+cNome	,"Controle do Planejamento"		   	,"Control de Planificacion"	        ,"Planning Control"			    	,0          ,"C"      	,""     	,""         ,"S"      	,""													,"C"       	,"C"}) 	
	//20/08/2010
	aAdd(aSX2Alter,{'AMW'	,cPath	,'AMW'+cNome	,'Cabec Regras Distrib Orc.'		,'Enc. Reglas Distrib. de Presup'	,'Budget Distrib. Rule Header'		,0          ,"C"       	,""     	,""         ,""      	,""													,"E"        ,"E"})
	aAdd(aSX2Alter,{'AMZ'	,cPath	,'AMZ'+cNome	,'Itens Regras Distrib Orc.'		,'Item Reglas Distrib. de Presup'	,'Budget Distrib. Rule Item'		,0          ,"C"       	,""     	,""         ,""      	,""													,"E"        ,"E"})
   	//19/10/2010 abel
	aAdd(aSX2Alter,{"AMV"	,cPath ,"AMV"+cNome    	,"LIMITES CONTAS X PROJETO"		 	,"LIMITES DE LAS CUENTAS X PROYECTOS","ACCOUNTS LIMITS X PROJECTS"    	,0          ,"C"       ,""     		,""         ,"S"      	,"AMV_FILIAL+AMV_PROJOR+AMV_CODCON"					,"C"       	,"C"})
	//25/10/2010 - Jair Ribeiro 
	aAdd(aSX2Alter,{"AMX"	,cPath	,"AMX"+cNome	,"PROJETO DO ORCAMENTO"				,"PROYECTO DEL PRESUPUESTO"			,"BUDGETARY PROJECT"				,0 			,"C"		,""	 		,""			,"S"		,"AMX_FILIAL+AMX_CODIGO"				  			,"C"		,"C"})
	aAdd(aSX2Alter,{"AMY"	,cPath	,"AMY"+cNome	,"PROJETO ORC. X UNID.ORC. X CC"	,"PROYECTO PRES. X UNID.PRES. X CC"	,"BUDGETARY PROJ.X BUDGET UNIT X CC",0			,"C"		,""			,""			,"S"		,""													,"C"		,"C"})
	aAdd(aSX2	,{"AMM"		,cPath	,"AMM"+cNome	,"PROJETO DO PLANEJAMENTO"			,"PROJETO DO PLANEJAMENTO"			,"PROJETO DO PLANEJAMENTO"			,0			,"C"		,""			,""			,"S"		,"AMM_FILIAL+AMM_CODIGO"							,"C"		,"C"})
	aAdd(aSX2	,{"AMP"		,cPath	,"AMP"+cNome	,"PROJETO PLANEJ.X UNID.ORC.X CC"	,"PROJETO PLANEJ.X UNID.ORC.X CC"	,"PROJETO PLANEJ.X UNID.ORC.X CC"	,0			,"C"		,""			,""			,"S"		,""													,"C"		,"C"})

	aAdd( aSX2, { 'AKR'		,cPath	,'AKR'+cNome	,'Simulações Planilha Orçamento'	,'Simulaciones Planilla Presupue'	,'Quotation Worksheet Simulation'	,0			,'E'		,''	  		,''			,'S'		,'AKR_FILIAL+AKR_ORCAME+AKR_REVISA'		   			,"C"		,"C"})
	
	// Cabeçalho do cadastro de grupos de usuário do ambiente Planejamento e Controle Orçamentário
	aAdd( aSX2, { 'ALB'		,cPath	,'ALB'+cNome	,'Cabec. Grupo Usuários PCO'	,'Encab. Grupo Usuarios PCO'	,'PCO User Group Header'		,0			,'E'		,''	  		,''			,'S'		,'ALB_FILIAL+ALB_CODIGO'		   			,"E"		,"E"})
	// Itens do cadastro de grupos de usuário do ambiente Planejamento e Controle Orçamentário
	aAdd( aSX2, { 'ALC'		,cPath	,'ALC'+cNome	,'Usuários do Grupo PCO'			,'Usuarios de Grupo PCO'			,'PCO User Group'				,0			,'E'		,''	  		,''			,'S'		,'ALC_FILIAL+ALC_GRUPO+ALC_USUARI'		,"E"		,"E"})

EndIf

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("AK1")
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
//cModo	:= SX2->X2_MODO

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
			SX2->X2_PATH    := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			dbCommit()
			MsUnLock()
			IncProc(STR0049) // //"Atualizando Dicionario de Arquivos..."
		EndIf
	EndIf
Next i

aSort(aSX2Alter,,,{|x,y| x[1]+x[2] < y[1]+y[2]})
ProcRegua(Len(aSX2Alter))

For i:= 1 To Len(aSX2Alter)
	If !Empty(aSX2Alter[i][1])
		If !dbSeek(aSX2Alter[i,3])
			lSX2	:= .T.
			If !(aSX2Alter[i,1]$cAlias)
				cAlias += aSX2Alter[i,1]+"/"
				If Ascan(aArqUpd,aSX2Alter[i,1]) == 0
					aAdd(aArqUpd,aSX2Alter[i,1])
				EndIf
			EndIf
			RecLock("SX2",.T.)
			For j:=1 To Len(aSX2Alter[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX2Alter[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0049) //"Atualizando Dicionario de Dados..."

		Else // Tratamento de alteracao para campos já existentes

			lSX2	:= .T.
			If !(aSX2Alter[i,1]$cAlias)
				cAlias += aSX2Alter[i,1]+"/"
				If Ascan(aArqUpd,aSX2Alter[i,1]) == 0
					aAdd(aArqUpd,aSX2Alter[i,1])
				EndIf
			EndIf

			RecLock("SX2",.F.)
			For j:=1 To Len(aSX2Alter[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX2Alter[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0049) //"Atualizando Dicionario de Dados..."

		EndIf
	EndIf
Next i


dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek("AKX")
	RecLock("SX2",.F.)
	SX2->X2_UNICO    := "AKX_FILIAL+AKX_USER+AKX_CC_INI"
	dbCommit()
	MsUnLock()
	IncProc(STR0049) // //"Atualizando Dicionario de Arquivos..."
EndIf

dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek("AKY")
	RecLock("SX2",.F.)
	SX2->X2_UNICO    := "AKY_FILIAL+AKY_USER+AKY_IC_INI"
	dbCommit()
	MsUnLock()
	IncProc(STR0049) // //"Atualizando Dicionario de Arquivos..."
EndIf

dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek("AKV")
	RecLock("SX2",.F.)
	SX2->X2_UNICO    := "AKV_FILIAL+AKV_USER+AKV_CV_INI"
	dbCommit()
	MsUnLock()
	IncProc(STR0049) // //"Atualizando Dicionario de Arquivos..."
EndIf

PCOGrvTxt( " Fim da Atualizacao" + " SX2" + CRLF + CRLF)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCOAtuSX3 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PCO                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PCOAtuSX3()
//	X3_ARQUIVO X3_ORDEM   X3_CAMPO   X3_TIPO    X3_TAMANHO X3_DECIMAL X3_TITULO  X3_TITSPA  X3_TITENG
//  X3_DESCRIC X3_DESCSPA X3_DESCENG X3_PICTURE X3_VALID   X3_USADO   X3_RELACAO X3_F3      X3_NIVEL
//  X3_RESERV  X3_CHECK   X3_TRIGGER X3_PROPRI  X3_BROWSE  X3_VISUAL  X3_CONTEXT X3_OBRIGAT X3_VLDUSER
//  X3_CBOX    X3_CBOXSPA X3_CBOXENG X3_PICTVAR X3_WHEN    X3_INIBRW  X3_GRPSXG  X3_FOLDER

Local aSX3		:= {}
Local aSX3Alter	:= {}
Local aEstrut	:= {}
Local i			:= 0
Local j			:= 0
Local lSX3		:= .F.
Local cAlias	:= ''
Local nTamConta	:= PcoTamSXG("013",TamSX3("AK5_CODIGO")[1])
Local nTamFilial:= PcoTamSXG("033",2)
Local nTamUniOrc:= If(FieldPos("AMF_CODIGO")>0,TamSX3("AMF_CODIGO")[1],12)
Local alHelpPor := {}
Local alHelpEng := {}
Local alHelpSpa := {}
Local aSX3Copia	:= {}

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
			"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
			"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
			"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER","X3_PYME"}
/*exemplo
Aadd(aSX3,{"AFU" ,"21" ,"AFU_TPREAL" ,"C" ,01 ,2 ,"Tp.Apuracao"  ,"Tp.Computo"   ,"Calcul.Type"  ,"Tipo de Apuracao"            ,"Tipo de Computo"          ,"Calculation Type"          ,"@!"                         ,"Pertence('1234')"                                          ,"€€€€€€€€€€€€€€€" ,""                        ,""    ,1 ,""   ,"" ,""  ,""  ,"N" ,""  ,""  ,"" ,"" ,""                          ,""                          ,""                          ,""                                    ,"" ,"" ,"1"})
Aadd(aSX3,{"SRV" ,"43" ,"RV_CUSTEMP" ,"C" ,01 ,2 ,"Agreg.Custo"  ,"Agreg.Costo"  ,"Aggreg.Cost"  ,"Agrega Custo"                ,"Agrega Costo"             ,"Aggreg.Cost"               ,"@!"                         ,"Pertence('12')"                                            ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,""   ,"" ,""  ,""  ,"N" ,""  ,""  ,"" ,"" ,"1=Sim;2=Nao"               ,"1=Si;2=No"                 ,"1=Sim;2=Nao"               ,""                                    ,"" ,"" ,"1"})
*/

PCOGrvTxt( " Inicio da Atualizacao" + " SX3" + CRLF)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Não remover os campos AK2_DESCCO, AK2_DESCCC, AK2_DESCIT e AK2_DESCCL pois não estão ³
//³cadastrados no dicionário do Protheus 10.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSX3,		{"AK2" ,"22" ,"AK2_MOEDA"  ,"N" ,02  ,0 ,"Moeda"        ,"Moneda"       ,"Currency"     ,"Moeda"                     ,"Moneda"                    ,"Currency"                    ,"99"   ,""    ,"€€€€€€€€€€€€€€ " ,"1"           ,"" ,1 ,"—€" ,"" ,"S" ,"S" ,"S" ,""  ,""  ,"" ,"" ,"" ,"" ,"" ,"" ,""    ,"" ,"" ,"" ,"S"	} )
aAdd(aSX3Alter,	{"AK2" ,"99" ,"AK2_DESCCO" ,"C" ,40  ,0 ,"Descr. C.O."  ,"Descr. C.Pre" ,"Bud.Ac. Desc" ,"Descricao C.O."            ,"Descripcion Cta. Presup."  ,"Budg.Account Description"    ,"@!"   ,""    ,"€€€€€€€€€€€€€€€" ,""            ,"" ,1 ,"þÀ" ,"" ,""  ,"S" ,"S" ,"V" ,"V" ,"" ,"" ,"" ,"" ,"" ,"" ,""    ,"" ,"" ,"" ,"S"	} )
aAdd(aSX3Alter,	{"AK2" ,"99" ,"AK2_DESCCC" ,"C" ,40  ,0 ,"Descr. C.C."  ,"Descr.C.C."   ,"C.C. Desc."   ,"Descricao C.Custo"         ,"Descripcion C.Costo"       ,"Cost Center Description"     ,"@!"   ,""    ,"€€€€€€€€€€€€€€€" ,""            ,"" ,1 ,"þÀ" ,"" ,""  ,"S" ,"S" ,"V" ,"V" ,"" ,"" ,"" ,"" ,"" ,"" ,""    ,"" ,"" ,"" ,"S"	} )
aAdd(aSX3Alter,	{"AK2" ,"99" ,"AK2_DESCIT" ,"C" ,40  ,0 ,"Descr.It.Ctb" ,"Descr.It.Ctb" ,"Acc.It.Desc." ,"Descricao Item Contabil"   ,"Descripcion Item Contab."  ,"Accounting Item Desc."       ,"@!"   ,""    ,"€€€€€€€€€€€€€€€" ,""            ,"" ,1 ,"þÀ" ,"" ,""  ,"S" ,"S" ,"V" ,"V" ,"" ,"" ,"" ,"" ,"" ,"" ,""    ,"" ,"" ,"" ,"S"	} )
aAdd(aSX3Alter,	{"AK2" ,"99" ,"AK2_DESCCL" ,"C" ,40  ,0 ,"Descr. Clvl." ,"Descr. Clvl." ,"Vl.Cl.Desc."  ,"Descricao Classe de Valor" ,"Descrip. Clase de Valor"   ,"Value Class Description "    ,"@!"   ,""    ,"€€€€€€€€€€€€€€€" ,""            ,"" ,1 ,"þÀ" ,"" ,""  ,"S" ,"S" ,"V" ,"V" ,"" ,"" ,"" ,"" ,"" ,"" ,""    ,"" ,"" ,"" ,"S"	} )
aAdd(aSX3,		{"AK2" ,"99" ,"AK2_MARK"   ,"C" ,15  ,0 ,"Uso Interno"  ,"Uso Interno"  ,"Intern. use"  ,"Utilizacao Interna"        ,"Utilizacion Interna"       ,"Internal use"                ,"@BMP" ,".F." ,"€€€€€€€€€€€€€€€" ,"'LBNO'"      ,"" ,1 ,"œ€" ,"" ,""  ,"S" ,""  ,""  ,"V" ,"" ,"" ,"" ,"" ,"" ,"" ,".F." ,"" ,"" ,"" ,""	} )
aAdd(aSX3,		{"AK2" ,"99" ,"AK2_ALTER"  ,"C" ,15  ,0 ,"Uso Interno"  ,"Uso Interno"  ,"Intern. use"  ,"Utilizacao Interna"        ,"Utilizacion Interna"       ,"Internal use"                ,"@BMP" ,".F." ,"€€€€€€€€€€€€€€€" ,"'PCOBRANCO'" ,"" ,1 ,"œ€" ,"" ,""  ,"S" ,""  ,""  ,"V" ,"" ,"" ,"" ,"" ,"" ,"" ,".F." ,"" ,"" ,"" ,""	} )
aAdd(aSX3,		{"AK2" ,"99" ,"AK2_COPIA"  ,"C" ,15  ,0 ,"Uso Interno"  ,"Uso Interno"  ,"Intern. use"  ,"Utilizacao Interna"        ,"Utilizacion Interna"       ,"Internal use"                ,"@BMP" ,".F." ,"€€€€€€€€€€€€€€€" ,"'LBNO'"      ,"" ,1 ,"œ€" ,"" ,""  ,"S" ,""  ,""  ,"V" ,"" ,"" ,"" ,"" ,"" ,"" ,".F." ,"" ,"" ,"" ,""	} )
aAdd(aSX3,		{"AK2" ,"99" ,"AK2_COLA"   ,"C" ,15  ,0 ,"Uso Interno"  ,"Uso Interno"  ,"Intern. use"  ,"Utilizacao Interna"        ,"Utilizacion Interna"       ,"Internal use"                ,"@BMP" ,".F." ,"€€€€€€€€€€€€€€€" ,"'LBNO'"      ,"" ,1 ,"œ€" ,"" ,""  ,"S" ,""  ,""  ,"V" ,"" ,"" ,"" ,"" ,"" ,"" ,".F." ,"" ,"" ,"" ,""	} )
aAdd(aSX3,		{"AK2" ,"99" ,"AK2_FANTS"  ,"C" ,15  ,0 ,"Uso Interno"  ,"Uso Interno"  ,"Intern. use"  ,"Utilizacao Interna"        ,"Utilizacion Interna"       ,"Internal use"                ,"@BMP" ,".F." ,"€€€€€€€€€€€€€€€" ,""            ,"" ,1 ,"œ€" ,"" ,""  ,"S" ,""  ,""  ,"V" ,"" ,"" ,"" ,"" ,"" ,"" ,".F." ,"" ,"" ,"" ,""	} )
aAdd(aSX3Alter,	{"AK2" ,"99" ,"AK2_FORM"   ,"C" ,200 ,0 ,"Formula"      ,"Formula"      ,"Formula"      ,"Formula"                   ,"Formula"                   ,"Formula"                     ,"@!"   ,""    ,"€€€€€€€€€€€€€€€" ,""            ,"" ,1 ,"þÀ" ,"" ,""  ,"S" ,"N" ,"A" ,"R" ,"" ,"" ,"" ,"" ,"" ,"" ,""    ,"" ,"" ,"" ,"S"	} )
aAdd(aSX3Alter,	{"AK2" ,"99" ,"AK2_FORMUL"   ,"C" ,150 ,0 ,"Formula"      ,"Formula"      ,"Formula"      ,"Formula"                   ,"Formula"                   ,"Formula"                     ,"@!"   ,""    ,"€€€€€€€€€€€€€€€" ,""            ,"" ,1 ,"þÀ" ,"" ,""  ,"S" ,"N" ,"A" ,"R" ,"" ,"" ,"" ,"" ,"" ,"" ,""    ,"" ,"" ,"" ,"S"	} )
//
// Tabela AKK
//
aAdd(aSX3Alter, {'AKK','03'  ,'AKK_DESCRI' ,'C',40,0,'Descricäo','Descricäo','Description','Descricäo do Total','Descrip. del total','Total description','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
//
// Tabela AKQ
//
aAdd(aSX3Alter, {'AKQ','03'  ,'AKQ_DESCRI' ,'C',40,0,'Descricäo','Descripcion','Descricäo','Descricäo do Total','Descrip. del Total','Descricäo do Total','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
alHelpPor := {}
Aadd(alHelpPor,"Campo onde serao informadas as formulas")
Aadd(alHelpPor,"de calculo de estatisticas da simulacao")
Aadd(alHelpPor,"de planilhas orcamentarias.")
alHelpEng := {} 
Aadd(alHelpEng,"Field in which statistical calculation")
Aadd(alHelpEng,"formulas of budget worksheet simulation")
Aadd(alHelpEng,"are indicated.")
alHelpSpa := {}
Aadd(alHelpSpa,"Campo donde se infomaran las formulas de")
Aadd(alHelpSpa,"calculo de estadisticas de la simulacion")
Aadd(alHelpSpa,"de planillas presupuestarias.")
PutSx1Help("PAK2_FORM",alHelpPor, alHelpEng, alHelpSpa,.T.)

lHelpPor := {}
Aadd(alHelpPor,"Formula para calculo do valor no periodo")
Aadd(alHelpPor,"orcamentario.")
alHelpEng := {}
Aadd(alHelpEng,"Formula para calcular el valor en el")
Aadd(alHelpEng,"periodo presupuestario.")
alHelpSpa := {}
Aadd(alHelpSpa,"Formula to calculate the value in the")
Aadd(alHelpSpa,"budgetary period.")
PutSx1Help("PAK2_FORMUL",alHelpPor, alHelpEng, alHelpSpa,.T.)

alHelpPor := {}
Aadd(alHelpPor,"Descricao da Conta Orcamentaria")
alHelpEng := {}
Aadd(alHelpEng,"Description of Budget account.")
alHelpSpa := {}
Aadd(alHelpSpa,"Descripcion de la Cuenta Presupuestaria.")
PutSx1Help("PAK2_DESCCO",alHelpPor, alHelpEng, alHelpSpa,.T.)

alHelpPor := {}
Aadd(alHelpPor,"Descricao do Centro de Custo.")
alHelpEng := {}
Aadd(alHelpEng,"Cost Center Description.")
alHelpSpa := {}
Aadd(alHelpSpa,"Descripcion del Centro de Costo.")
PutSx1Help("PAK2_DESCCC",alHelpPor, alHelpEng, alHelpSpa,.T.)

alHelpPor := {}
Aadd(alHelpPor,"Descricao do Item Contabil.")
alHelpEng := {}
Aadd(alHelpEng,"Accounting Item Description.")
alHelpSpa := {}
Aadd(alHelpSpa,"Descripcion del Item Contable.")
PutSx1Help("PAK2_DESCIT",alHelpPor, alHelpEng, alHelpSpa,.T.)

alHelpPor := {}
Aadd(alHelpPor,"Descricao da Classe de Valor")
alHelpEng := {}
Aadd(alHelpEng,"Code of Value Class")
alHelpSpa := {}
Aadd(alHelpSpa,"Descripcion de la Clase de Valor.")
PutSx1Help("PAK2_DESCCL",alHelpPor, alHelpEng, alHelpSpa,.T.)

//

Aadd(aSX3,{"AKB" ,"99" ,"AKB_PERMR"  ,"C" ,01,2 ,"Perm.Reproc?"   ,"Perm.Reproc?" ,"Allow Repro?" ,"Permite Reprocessamento ?" ,"Permite Reprocesamiento?","Allow reprocessing ?"      ,"@!"                         ,"Pertence('12')"                                            ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"–À","" ,""  ,""  ,"S" ,""  ,""  ,"" ,"" ,"1=Sim;2=Nao"              ,"1=Si;2=No"                 ,"1=Yes;2=No"                ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AKD" ,"31" ,"AKD_CODPLA" ,"C" ,15,0 ,"Cod Planilha"   ,"Cod Planilla" ,"Worksheet cd" ,"Codigo da Planilha Orcam." ,"Codigo Planilla Presup." ,"Budget worksheet code"     ,"@!"                         ,"Vazio() .Or. ExistCpo('AK1',,1)"                           ,"€€€€€€€€€€€€€€ " ,""                        ,"AK1" ,1,"–À"  ,"" ,""  ,""  ,"S" ,"A" ,"R" ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AKD" ,"32" ,"AKD_VERSAO" ,"C" ,04,0 ,"Versao"         ,"Version"      ,"Versn."     ,"Versao da Planilha"          ,"Version de Planilla"     ,"Worksheet version"         ,"@!"                         ,""                                                          ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1,"–À"  ,"" ,""  ,""  ,"S" ,"A" ,"R" ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AKD" ,"33" ,"AKD_CC"     ,"C" ,Len(CTT->CTT_CUSTO),0 ,"Centro Custo" ,"Centro Costo" ,"Cost center","Centro de Custo","Centro de Costo"      ,"Cost center"               ,""                           ,"Vazio() .Or. ExistCpo('CTT',,1)"                           ,"€€€€€€€€€€€€€€ " ,""                        ,"CTT" ,1,"–À"  ,"" ,""  ,""  ,"S" ,"A" ,"R" ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AKD" ,"34" ,"AKD_ITCTB"  ,"C" ,09,0 ,"Item Contab."   ,"Item Contab." ,"Account item","Item Contabil"             ,"Item Contable"           ,"Account item"               ,"@!"                         ,"Vazio() .Or. ExistCpo('CTD',,1)"                           ,"€€€€€€€€€€€€€€ " ,""                        ,"CTD" ,1,"–À"  ,"" ,""  ,""  ,"S" ,"A" ,"R" ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AKD" ,"35" ,"AKD_CLVLR"  ,"C" ,09,0 ,"Classe Valor"   ,"Clase Valor"  ,"Value class" ,"Clase Valor"               ,"Clase Valor"             ,"Value class"                ,"@!"                         ,"Vazio() .Or. ExistCpo('CTH',,1)"                           ,"€€€€€€€€€€€€€€ " ,""                        ,"CTH" ,1,"–À"  ,"" ,""  ,""  ,"S" ,"A" ,"R" ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})

aAdd(aSX3,{"AKC" ,"21" ,"AKC_CODPLA" ,"C" ,60,0 ,"Cod Planilha"   ,"Cod Planilla" ,"Worksheet cd","Codigo da Planilha Orcam." ,"Codigo Planilla Presup." ,"Budget worksheet code"     ,"@!"                         ,"PcoVldForm()"                                              ,"€€€€€€€€€€€€€€ " ,""                        ,""      ,1,"–À"  ,"" ,""  ,""  ,"S" ,"A" ,"R" ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AKC" ,"22" ,"AKC_VERSAO" ,"C" ,60,0 ,"Versao"         ,"Version"      ,"Versn."      ,"Versao da Planilha"        ,"Version de Planilla"     ,"Worksheet version"         ,"@!"                         ,"PcoVldForm()"                                              ,"€€€€€€€€€€€€€€ " ,""                        ,""      ,1,"–À"  ,"" ,""  ,""  ,"S" ,"A" ,"R" ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AKC" ,"23" ,"AKC_CC"     ,"C" ,60,0 ,"Centro Custo"   ,"Centro Costo" ,"Cost center" ,"Centro de Custo"           ,"Centro de Costo"         ,"Cost center"               ,""                           ,"PcoVldForm()"                                              ,"€€€€€€€€€€€€€€ " ,""                        ,""      ,1,"–À"  ,"" ,""  ,""  ,"S" ,"A" ,"R" ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AKC" ,"24" ,"AKC_ITCTB"  ,"C" ,60,0 ,"Item Contab."   ,"Item Contable","Account item","Item Contabil"             ,"Item Contable"           ,"Account item"              ,"@!"                         ,"PcoVldForm()"                                              ,"€€€€€€€€€€€€€€ " ,""                        ,""      ,1,"–À"  ,"" ,""  ,""  ,"S" ,"A" ,"R" ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AKC" ,"25" ,"AKC_CLVLR"  ,"C" ,60,0 ,"Classe Valor"   ,"Clase Valor"  ,"Value class" ,"Classe Valor"              ,"Clase Valor"             ,"Value class"               ,"@!"                         ,"PcoVldForm()"                                              ,"€€€€€€€€€€€€€€ " ,""                        ,""      ,1,"–À"  ,"" ,""  ,""  ,"S" ,"A" ,"R" ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})

aAdd(aSX3,{"AKI" ,"20" ,"AKI_CODPLA" ,"C" ,60,0 ,"Cod Planilha"   ,"Cod Planilla" ,"Worksheet cd","Codigo da Planilha Orcam." ,"Codigo Planilla Presup." ,"Budget worksheet code"     ,"@!"                         ,"PcoVldForm()"                                              ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1,"–À"  ,"" ,""  ,""  ,"S" ,"A" ,"R" ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AKI" ,"21" ,"AKI_VERSAO" ,"C" ,60,0 ,"Versao"         ,"Version"      ,"Versn."      ,"Versao da Planilha"        ,"Version de Planilla"     ,"Worksheet version"         ,"@!"                         ,"PcoVldForm()"                                              ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1,"–À"  ,"" ,""  ,""  ,"S" ,"A" ,"R" ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AKI" ,"22" ,"AKI_CC"     ,"C" ,60,0 ,"Centro Custo"   ,"Centro Costo" ,"Cost center" ,"Centro de Custo"           ,"Centro de Costo"         ,"Cost center"               ,""                           ,"PcoVldForm()"                                              ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1,"–À"  ,"" ,""  ,""  ,"S" ,"A" ,"R" ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AKI" ,"23" ,"AKI_ITCTB"  ,"C" ,60,0 ,"Item Contab."   ,"Item Contable","Account item","Item Contabil"             ,"Item Contable"           ,"Account item"              ,"@!"                         ,"PcoVldForm()"                                              ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1,"–À"  ,"" ,""  ,""  ,"S" ,"A" ,"R" ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AKI" ,"24" ,"AKI_CLVLR"  ,"C" ,60,0 ,"Classe Valor"   ,"Clase Valor"  ,"Value class" ,"Classe Valor"              ,"Clase Valor"             ,"Value class"               ,"@!"                         ,"PcoVldForm()"                                              ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1,"–À"  ,"" ,""  ,""  ,"S" ,"A" ,"R" ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})

Aadd(aSX3,{"AKW" ,"11" ,"AKW_CODREL" ,"C",100,0 ,"Cod.Relat."     ,"Cod.Inf."     ,"Report Cod"  ,"Codigo Para relatorio"     ,"Codigo para informe"     ,"Code for Report"           ,"@!"                         ,"PcoVldForm()"                                              ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"–À" ,"" ,""  ,""  ,"N" ,""  ,""  ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
Aadd(aSX3,{"AKW" ,"13" ,"AKW_CNDSIN" ,"C",100,0 ,"Cond.Sintet."   ,"Cond.Sintet." ,"Summary cond","Condição de Sintética"     ,"Condicion de Sintética"  ,"Summary condition"         ,"@!"                         ,"PcoVldForm()"                                              ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"–À" ,"" ,""  ,""  ,"N" ,""  ,""  ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
Aadd(aSX3,{"AKW" ,"15" ,"AKW_OBRIGA" ,"C" ,01,2 ,"Cpo.Obrigat."   ,"Cpo.Obligat." ,"Compul.field","Cpo.Obrigat."              ,"Cpo.Obligat."            ,"Compul.field"              ,"@!"                         ,"Pertence('12')"                                            ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"—€" ,"" ,""  ,""  ,"N" ,""  ,""  ,"" ,"","1=Sim;2=Nao"              ,"1=Si;2=No"                 ,"1=Yes;2=No"                ,""                                    ,"" ,"" ,""})

aAdd(aSX3,{"AKS" ,"15" ,"AKS_DESCRI" ,"M" ,10,0 ,"Descr.Chave"    ,"Descr.Clave"  ,"Key Descri." ,"Descricao da Chave"        ,"Descripcion de Clave"    ,"Description of Key"        ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,"PCOC310ViewChv()"        ,""    ,1 ,"žÀ" ,"" ,""  ,""  ,"N" ,""  ,"V" ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AKT" ,"15" ,"AKT_DESCRI" ,"M" ,10,0 ,"Descr.Chave"    ,"Descr.Clave"  ,"Key Descri." ,"Descricao da Chave"        ,"Descripcion de Clave"    ,"Description of Key"        ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,"PCOC320ViewChv()"        ,""    ,1 ,"žÀ" ,"" ,""  ,""  ,"N" ,""  ,"V" ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AKT" ,"23" ,"AKT_ANALIT" ,"C" , 1,0 ,"Chv.Analit."    ,"Clv.Analit."  ,"Key Analyt." ,"Chave Analitica   "        ,"Clave Analitica     "    ,"analytical Key    "        ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"žÀ" ,"" ,""  ,""  ,"N" ,""  ,"" ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})

aAdd(aSX3,{"AL3" ,"02" ,"AL3_CONFIG" ,"C" , 2,0 ,"Codigo Cubo"    ,"Codigo Cubo"  ,"Cube code"   ,"Codigo do Cubo"            ,"Codigo de Cubo"          ,"Cube code"                 ,""                           ,"ExistCpo('AL1')"                                           ,"€€€€€€€€€€€€€€ " ,''                     ,"AL1"    ,1 ,"—€" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})

aAdd(aSX3,{"AL4" ,"10" ,"AL4_TPFAIX" ,"C" , 1,0 ,"Tipo"           ,"Tipo"         ,"Type"        ,"Tipo"                      ,"Tipo"                    ,"Type"                      ,""                           ,"Pertence('12')"                                            ,"€€€€€€€€€€€€€€ " ,'"2"'                     ,""    ,1 ,"†À" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"","1=Simples;2=Faixa"        ,"1=Simple;2=Faja"           ,"1=Simple;2=Range"          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL4" ,"11" ,"AL4_VALID"  ,"C" ,60,0 ,"Validacao"      ,"Validez"      ,"Validatn."   ,"Validacao"                 ,"Validez"                 ,"Validatn."                 ,"@!"                         ,"PCOVldForm()"                                              ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"†À" ,"" ,""  ,""  ,"N" ,"A" ,"R" ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})

aAdd(aSX3,{"AKA" ,"04" ,"AKA_ENTIDA" ,"C" , 3,0 ,"Entidade"       ,"Entidad"      ,"Entity"      ,"Entidade Relacionamento"   ,"Entidad Relacionamiento" ,"Relationship entity"       ,"@!"                         ,"Vazio().Or.ExistCpo('SX2')"                                ,"€€€€€€€€€€€€€€ " ,""                        ,"SX21" ,1,"–À"  ,"" ,""  ,""  ,"S" ,"A" ,"R" ,"","",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})

aAdd(aSX3,{"AK3" ,"11" ,"AK3_LOGLCK"   ,"C" ,20,0 ,"Uso Interno"    ,"Uso Interno"  ,"Intern. use" ,"Utilizacao Interna"        ,"Utilizacion Interna"     ,"Internal use"              ,""                       ,".F."                                                       ,"€€€€€€€€€€€€€€€","'LBNO'"                   ,""    ,1 ,"œ€" ,"" ,""  ,""  ,""  ,""  ,"R" ,"" ,"",""                         ,""                          ,""                          ,""                                    ,".F.","" ,""} )
aAdd(aSX3,{"AKJ" ,"12" ,"AKJ_CALCVL"   ,"C" , 1,0 ,"Calc.Saldos"    ,"Calc.Saldos"  ,"Calc.Values" ,"Calcular Saldos"           ,"Calcular Saldos"         ,"Calculate Values"                      ,""                           ,"Pertence('12')"                                ,"€€€€€€€€€€€€€€ " ,'"2"'                     ,""    ,1 ,"†À" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"","1=Sim;2=Nao"              ,"1=Si;2=No"      				,"1=Yes;2=No" 		           ,""                                    ,"" ,"" ,"","4"})

aAdd(aSX3,{"AL5" ,"01" ,"AL5_FILIAL" ,"C" ,nTamFilial,0 ,"Filial"         ,"Sucursal"     ,"Branch"      ,"Filial do Sistema"         ,"Sucursal del Sistema"    ,"System branch"             ,""                           ,""                                                          ,"€€€€€€€€€€€€€€€" ,""                        ,""    ,1 ,""   ,"" ,""  ,""  ,"N" ,""  ,""  ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"033"   ,"" ,""})
aAdd(aSX3,{"AL5" ,"02" ,"AL5_OBJETO" ,"C",200,0 ,"Objeto"         ,"Objeto"       ,"Object"      ,"Codigo do Objeto"          ,"Codigo de Objeto"        ,"Object code"               ,"@!"                          ,""                                                          ,"€€€€€€€€€€€€€€°" ,""                        ,""    ,1 ,"ƒ€" ,"" ,""  ,"S" ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""                          ,""                                    ,""   ,"" ,""})
aAdd(aSX3,{"AL5" ,"03" ,"AL5_CELULA" ,"C" ,10,0 ,"Celula"         ,"Celda"        ,"Cell"        ,"Celula do Objeto"          ,"Celda do Objeto"         ,"Cell of object"            ,""                           ,""                                                          ,"€€€€€€€€€€€€€€°" ,""                        ,""    ,1 ,"–€" ,"" ,""  ,"S" ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""                          ,""                                    ,""   ,"" ,""})
aAdd(aSX3,{"AL5" ,"04" ,"AL5_CONTEU" ,"C",180,0 ,"Conteudo"       ,"Contenido"    ,"Contents"    ,"Conteudo da Celula"        ,"Contenido de la Celda"   ,"Cell contents"             ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"–À" ,"" ,""  ,"S" ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""                          ,""                                    ,""   ,"" ,""})
aAdd(aSX3,{"AL5" ,"05" ,"AL5_STATUS" ,"C" ,1 ,0 ,"Status"         ,"Estatus"      ,"Status"      ,"Status do Registro"        ,"Estatus de Registro"     ,"Record status"             ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"–À" ,"" ,""  ,"S" ,"S" ,""  ,""  ,"" ,"","1=Pendente;2=Gravado"     ,"1=Pendiente;2=Grabado"     ,"1=Pending;2=Saved"         ,""                                    ,""   ,"" ,""})

aAdd(aSX3,{"AKL" ,"04" ,"AKL_CUBE" ,"C" , 2 ,0 ,"Codigo Cubo"          ,"Codigo Cubo"         ,"Codigo Cubo"        ,"Cube Code"                        ,"Codigo do Cubo"                     ,"Codigo do Cubo"                      ,"Cube Code"                           ,"ExistCpo('AL1')"                                            ,"€€€€€€€€€€€€€€ " ,''                     ,"AL1"    ,1 ,"–À" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"" ,""         ,""          ,""          ,""                                    ,"" ,"" ,""})

aAdd(aSX3,{"AKG" ,"13" ,"AKG_ENTIDA" ,"C" , 1,0 ,"Ct.Ac.Entid."   ,"Ct.Ac.Entid." ,"Ct.Ac.Entid.","Contr.Acesso Entidades"    ,"Contr.Acesso Entidades"  ,"Contr.Acesso Entidades"    ,""                           ,"Pertence('12')"                                            ,"€€€€€€€€€€€€€€ " ,"'2'"                     ,""    ,1 ,"þÀ" ,"" ,"" ,""   ,"S" ,"A" ,"R" ,"" ,"","1=Restricao Acesso Entidades;2=Controle Total","1=Restricao Acesso Entidades;2=Controle Total","1=Restricao Acesso Entidades;2=Controle Total"          ,""                                    ,"" ,"" ,""})

aAdd(aSX3,{"AL6" ,"01" ,"AL6_FILIAL" ,"C" , nTamFilial,0 ,"Filial"         ,"Sucursal"     ,"Branch"      ,"Filial do sistema"         ,"Sucursal del sistema"    ,"System Branch"             ,"@!"                         ,""                                                          ,"€€€€€€€€€€€€€€€" ,""                        ,""    ,1 ,"†€" ,"" ,"" ,""   ,""  ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"033" ,"" ,""})
aAdd(aSX3,{"AL6" ,"02" ,"AL6_ENTIDA" ,"C" , 5,0 ,"Entidade"       ,"Entidade"     ,"Entidade"    ,"Entidade"                  ,"Entidade"                ,"Entidade"                  ,"@!"                         ,"ExistChav('AL6').AND.ExistCpo('SX2',left(M->AL6_ENTIDA,3),1)","€€€€€€€€€€€€€€ " ,""                      ,"SX21",1 ,"—€" ,"" ,"S",""   ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL6" ,"03" ,"AL6_NOMENT" ,"C" ,30,0 ,"Nome Entid."    ,"Nome Entid."  ,"Nome Entid." ,"Nome Entidade"             ,"Nome Entidade"           ,"Nome Entidade"             ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,"If(Inclui,'',Posicione('SX2', 1, AL6->AL6_ENTIDA, 'X2NOME()'))","",1,"†À","","","","S","V","V","","","","","","","","If(Inclui,'',Posicione('SX2', 1, AL6->AL6_ENTIDA, 'X2NOME()'))","","",""} )
aAdd(aSX3,{"AL6" ,"04" ,"AL6_CONPAD" ,"C" , 5,0 ,"Cons.Padrao"    ,"Cons.Estand." ,"Stand. Query","Consulta Padrao"           ,"Consulta estandar"       ,"Standard Query"            ,"@!"                         ,""                                                          ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"—€" ,"" ,"" ,""   ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL6" ,"05" ,"AL6_ATIVO"  ,"C" , 1,0 ,"Ativo"          ,"Ativo"        ,"Ativo"       ,"Ativo"                     ,"Ativo"                   ,"Ativo"                     ,""                           ,"Pertence('12')"                                            ,"€€€€€€€€€€€€€€ " ,"'2'"                     ,""    ,1 ,"—€" ,"" ,"" ,""   ,""  ,""  ,""  ,"" ,"","1=Ativo;2=Inativo"        ,"1=Ativo;2=Inativo"         ,"1=Ativo;2=Inativo",""                             ,"" ,"" ,""})
aAdd(aSX3,{"AL6" ,"06" ,"AL6_CPOITE" ,"C" ,10,0 ,"Campo It.Orc"   ,"Campo It.Orc" ,"Campo It.Orc","Campo Itens Orcamentarios" ,"Campo Itens Orcamentario","Campo Itens Orcamentarios" ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"—€" ,"" ,"S",""   ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL6" ,"07" ,"AL6_CPOMOV" ,"C" ,10,0 ,"Campo Mv.Orc"   ,"Campo Mv.Orc" ,"Campo Mv.Orc","Campo Movto Orcamentario"  ,"Campo Movto Orcamentario","Campo Movto Orcamentario"  ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"—€" ,"" ,"" ,""   ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL6" ,"08" ,"AL6_TAMANH" ,"N" , 2,0 ,"Tamanho"        ,"Tamano"       ,"Field Size"  ,"Tamanho do Campo"          ,"Tamano del Campo"        ,"Field Size"                ,"@E 99"                      ,"Positivo()"                                                ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"—€" ,"" ,"" ,""   ,""  ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})
aAdd(aSX3Alter,{"AL6" ,"04" ,"AL6_CONPAD" ,"C" , 5,0 ,"Cons.Padrao"    ,"Cons.Estand." ,"Stand. Query","Consulta Padrao"           ,"Consulta estandar"       ,"Standard Query"            ,"@!"                         ,""                                                          ,"€€€€€€€€€€€€€€ " ,""                        ,"SXB"    ,1 ,"—€" ,"" ,"" ,""   ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})

aAdd(aSX3,{"AL7" ,"01" ,"AL7_FILIAL" ,"C" , nTamFilial,0 ,"Filial"         ,"Sucursal"     ,"Branch"      ,"Filial do sistema"         ,"Sucursal del sistema"    ,"System Branch"             ,"@!"                         ,""                                                          ,"€€€€€€€€€€€€€€€" ,""                        ,""    ,1 ,"†€" ,"" ,"" ,""   ,""  ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"033" ,"" ,""})
aAdd(aSX3,{"AL7" ,"02" ,"AL7_ID"     ,"C" , 4,0 ,"Item"           ,"Item"         ,"Item"        ,"Item da Conta Orcament."   ,"Item Cta. Presupuestaria","Budget Account Item"       ,"@!"                         ,""                                                          ,"€€€€€€€€€€€€€€¸" ,""                        ,""    ,1 ,"‡€" ,"" ,"" ,""   ,"S" ,"V" ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL7" ,"03" ,"AL7_ENTIDA" ,"C" , 5,0 ,"Entidade"       ,"Entidade"     ,"Entidade"    ,"Entidade"                  ,"Entidade"                ,"Filter Entity"             ,"@!"                         ,"Vazio().OR.ExistCpo('SX2', left(M->AL6_ENTIDA,3), 1)"      ,"€€€€€€€€€€€€€€€" ,""                        ,"SX21",1 ,"†€" ,"" ,"" ,""   ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL7" ,"04" ,"AL7_USER"   ,"C" , 6,0 ,"Cod.Usuario"    ,"Cod.Usuario"  ,"User Code"   ,"Codigo do Usuario"         ,"Codigo Usuario"          ,"User Code"                 ,"@!"                         ,""                                                          ,"€€€€€€€€€€€€€€¸" ,""                        ,"USR" ,1 ,"‡€" ,"" ,"S",""   ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL7" ,"05" ,"AL7_NOME"   ,"C" ,15,0 ,"Nome"           ,"Nombre"       ,"Name"        ,"Nome do Usuario"           ,"Nombre Usuario"          ,"User Name"                 ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,"If(Inclui,'',UsrRetName(AL7->AL7_USER))","",1,"†À","","","" ,"S","V","","","","","","","","","UsrRetName(AL7->AL7_USER)","","",""} )
aAdd(aSX3,{"AL7" ,"06" ,"AL7_FX_INI" ,"C" ,20,0 ,"Fx. Inicio"     ,"Fx. Inicio"   ,"Fx. Inicio"  ,"Faixa Inicial Entidade"    ,"Faixa Inicial Entidade"  ,"Faixa Inicial Entidade"    ,"@X"                         ,""                                                          ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"–À" ,"" ,"" ,""   ,"S" ,"A" ,"R" ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL7" ,"07" ,"AL7_FX_FIN" ,"C" ,20,0 ,"Fx. Final"      ,"Fx. Final"    ,"Fx. Final"   ,"Faixa Final da Entidade"   ,"Faixa Final da Entidade" ,"Faixa Final da Entidade"   ,"@X"                         ,""                                                          ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"–À" ,"" ,"" ,""   ,"S" ,"A" ,"R" ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL7" ,"08" ,"AL7_DIREIT" ,"C" , 1,0 ,"Direitos"       ,"Derechos"     ,"Rights"      ,"Direitos"                  ,"Derechos"                ,"Rights"                    ,""                           ,"Pertence('123')"                                           ,"€€€€€€€€€€€€€€ " ,"'1'"                     ,""    ,1 ,"†À" ,"" ,"" ,""   ,"S" ,""  ,""  ,"" ,"","1=Visualizar;2=Alterar;3=Controle Total","1=Visualizar;2=Modificar;3=Control Total","1=View;2=Edit;3=Full control","","" ,"" ,""})
aAdd(aSX3,{"AL7" ,"09" ,"AL6_CPOENT" ,"C" ,10,0 ,"Campo Entd."    ,"Campo Entd."  ,"Campo Entd." ,"Campo Entidade"            ,"Campo Entidade"          ,"Campo Entidade"            ,""                           ,""                                                          ,"€€€€€€€€€€€€€€€" ,""                        ,""    ,1 ,"†€" ,"" ,"" ,""   ,"S" ,"V" ,"V" ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL7" ,"10" ,"AL7_TAMANH" ,"N" , 2,0 ,"Tamanho"        ,"Tamano"       ,"Field Size"  ,"Tamanho do Campo"          ,"Tamano del Campo"        ,"Field Size"                ,"@E 99"                      ,"Positivo()"                                                ,"€€€€€€€€€€€€€€€" ,""                        ,""    ,1 ,"†€" ,"" ,"" ,""   ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})

aAdd(aSX3,{"SRV" ,"49" ,"RV_LANCPCO" ,"C" , 2,0 ,"Lancto PCO"     ,"Registros PCO" ,"Entries PCO" ,"Lancto PCO"               ,"Registros PCO"           ,"Entries PCO"                ,"@!"                         ,""                                                         ,"€€€€€€€€€€€€€€ " ,''                        ,"AKB085"    ,1 ,"þÀ",""  ,"S",""   ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})

aAdd(aSX3,{"AL6" ,"09" ,"AL6_UTILIZ" ,"C" , 1,0,"Utilizado em"    ,"Utilizado en"  ,"Used in"     ,"Utilizado em"             ,"Utilizado en"            ,"Used in"                    ,"@!"                         ,""                                                         ,"€€€€€€€€€€€€€€ " ,"'1'"                     ,""    ,0 ,"þÀ",""  ,"" ,""   ,"S" ,"V" ,"R" ,"" ,"","1=Itens da Planilha;2=Processamento Cubos;3=Visoes Gerenciais","1=Items de la Planilla;2=Procesamiento Cubos;3=Visiones Gerenciales","1=Worksheet Items;2=Cubes Processing;3=Managerial Views","","" ,"" ,""})

aAdd(aSX3,{"AKL" ,"05" ,"AKL_UTILIZ" ,"C" , 1,0,"Utilizado em"    ,"Utilizado en"  ,"Used in"     ,"Utilizado em"             ,"Utilizado en"            ,"Used in"                    ,"@!"                         ,""                                                         ,"€€€€€€€€€€€€€€ " ,"'3'"                     ,""    ,0 ,"þÀ",""  ,"" ,""   ,"S" ,""  ,"R" ,"" ,"","1=Visoes Gerenciais;2=Simul.Incl/Movto;3=Visoes por Cubo ","1=Visiones de Gestion;2=Simul.Incl./Mov;3=Visiones por Cubo","1=Managerial Views;2=Insert./Mov.Simul;3=Views by Cube","","" ,"" ,""})

aAdd(aSX3,{"AKB" ,"10" ,"AKB_ESTORN" ,"C" , 1,0,"Estorna ?"       ,"Revierte ?"    ,"Reverse ?"   ,"Estorna lancamento"       ,"Estorna lancamento"      ,"Estorna lancamento"         ,""                           ,"Pertence('12')"                                           ,"€€€€€€€€€€€€€€ " ,"'2'"                     ,""    ,1 ,"†À",""  ,"" ,""   ,""  ,""  ,"R" ,"" ,"","1=Sim;2=Nao","1=Si;2=No","1=Yes;2=No","","" ,"" ,""})

aAdd(aSX3,{"AL8" ,"01" ,"AL8_FILIAL" ,"C" , nTamFilial,0 ,"Filial"         ,"Sucursal"     ,"Branch"      ,"Filial do sistema"         ,"Sucursal del sistema"    ,"System Branch"             ,"@!"                         ,""                                                          ,"€€€€€€€€€€€€€€€" ,""                     ,""       ,1 ,"†€" ,"" ,"" ,""   ,""  ,""  ,""  ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"033" ,"" ,""})
aAdd(aSX3,{"AL8" ,"02" ,"AL8_CODIGO" ,"C" , 2,0 ,"Cod.Consulta"   ,"Cod.Consulta" ,"Query Code"  ,"Codigo da Consulta"        ,"Codigo de Consulta"      ,"Code of the Query"         ,""                           ,"ExistChav('AL8')"                                          ,"€€€€€€€€€€€€€€ " ,''                    ,""        ,1 ,"—€" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL8" ,"03" ,"AL8_TITCON" ,"C" ,25,0 ,"Titulo Cons"    ,"Titulo Cons"  ,"Query title" ,"Titulo da Consulta"        ,"Titulo de Consulta"      ,"Title of the Query"        ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,''                    ,""        ,1 ,"—€" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL8" ,"04" ,"AL8_CUBE"   ,"C" , 2,0 ,"Codigo Cubo"    ,"Codigo Cubo"  ,"Cube code"   ,"Codigo do Cubo"            ,"Codigo de Cubo"          ,"Cube code"                 ,""                           ,"ExistCpo('AL1')"                                           ,"€€€€€€€€€€€€€€ " ,''                     ,"AL1"    ,1 ,"—€" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL8" ,"05" ,"AL8_QTPER"  ,"N" , 2,0 ,"Qt.Periodos"    ,"Ctd.Periodos" ,"Periods Qty" ,"Qtde.Periodos"             ,"Ctd.Periodos"            ,"Periods Quantity"          ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,''                     ,""       ,1 ,"—€" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL8" ,"06" ,"AL8_NIVEL"  ,"C" , 2,0 ,"Nivel"          ,"Nivel"        ,"Level"       ,"Nivel Cubo Considerado"    ,"Nivel Cubo Considerado"  ,"Considered Cube Level"     ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,''                     ,""       ,1 ,"—€" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL8" ,"07" ,"AL8_MOEDA"  ,"N" , 2,0 ,"Moeda"          ,"Moneda"       ,"Currency"    ,"Moeda"                     ,"Moneda"                   ,"Currency"                 ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,''                     ,""       ,1 ,"–À" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL8" ,"08" ,"AL8_TIPSAL" ,"C" , 1,0 ,"Col.Saldo"      ,"Col.Saldo"    ,"Balane Col." ,"Colunas de Saldo"          ,"Columnas de Saldo"        ,"Balance Columns"          ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,"'1'"                  ,""       ,1 ,"—€" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"","1=Movtos Periodo;2=Saldo Final;3=Ambos" ,"1=Movtos Periodo;2=Saldo Final;3=Ambos" ,"1=Period Movement;2=Final Balance;3=Both" ,"","" ,"" ,""})
aAdd(aSX3,{"AL8" ,"09" ,"AL8_TIPCON" ,"C" , 1,0 ,"Tp Periodo"     ,"Tp Periodo"   ,"Period Type" ,"Tipo Periodo"              ,"Tipo Periodo"             ,"Period Type"              ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,"'1'"                  ,""       ,1 ,"—€" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"","1=Periodos Anteriores;2=Anos Anteriores","1=Periodos Anteriores;2=Anos Anteriores","1=Prior Periods;2=Prior Years","","" ,"" ,""})
aAdd(aSX3,{"AL8" ,"09" ,"AL8_EDTPER" ,"C" , 1,0 ,"Ed.Periodo"     ,"Ed.Periodo"   ,"Edit.Period" ,"Editar Periodo"            ,"Edit Period"              ,"Editar Periodo"           ,""                          ,""                                                          ,"€€€€€€€€€€€€€€ " ,"'2'"                  ,""       ,1 ,"—€" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"","1=Sim;2=Nao","1=Si;2=No","1=Yes;2=No","","" ,"" ,""})
aAdd(aSX3,{"AL8" ,"10" ,"AL8_CFGSEP" ,"C" , 1,0 ,"Separa Cfg"     ,"Separa Cfg"   ,"Separat.Cfg" ,"Separa Cfg.Cubo-Grafico"   ,"Separa Cfg.Cubo-Grafico"  ,"Separate Cube Cfg-Chart"  ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,"'1'"                  ,""       ,1 ,"—€" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"","1=Sim;2=Nao","1=Si;2=No","1=Yes;2=No","","" ,"" ,""})
aAdd(aSX3,{"AL8" ,"11" ,"AL8_COLGRF" ,"C" , 1,0 ,"Coluna Grf"     ,"Coluna Grf"   ,"Chart Column" ,"Coluna Exibida no Grafico","Colum. Mostrada Grafico"  ,"Column displayed in Chart",""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,"'1'"                  ,""       ,1 ,"—€" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"","1=Movimentos;2=Saldo Final","1=Movimientos;2=Saldo Final","1=Moviments;2=Final Balance","","" ,"" ,""})

aAdd(aSX3,{"AL9" ,"01" ,"AL9_FILIAL" ,"C" , nTamFilial,0 ,"Filial"         ,"Sucursal"     ,"Branch"      ,"Filial do sistema"         ,"Sucursal del sistema"    ,"System Branch"             ,"@!"                         ,""                                                          ,"€€€€€€€€€€€€€€€" ,""                     ,""       ,1 ,"†€" ,"" ,"" ,""   ,""  ,""  ,""  ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"033" ,"" ,""})
aAdd(aSX3,{"AL9" ,"02" ,"AL9_CODIGO" ,"C" , 2,0 ,"Cod.Consulta"   ,"Cod.Consulta" ,"Query Code"  ,"Codigo da Consulta"        ,"Codigo de Consulta"      ,"Code of the Query"         ,""                           ,"ExistChav('AL8')"                                          ,"€€€€€€€€€€€€€€€" ,''                     ,""       ,1 ,"†€" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL9" ,"03" ,"AL9_ITEM"   ,"C" , 2,0 ,"Item"           ,"Item"         ,"Item"        ,"Item"                      ,"Item"                    ,"Item"                      ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,''                     ,""       ,1 ,"—€" ,"" ,"S" ,""  ,"S" ,"V" ,""  ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL9" ,"04" ,"AL9_CUBE"   ,"C" , 2,0 ,"Codigo Cubo"    ,"Codigo Cubo"  ,"Cube code"   ,"Codigo do Cubo"            ,"Codigo de Cubo"          ,"Cube code"                 ,""                           ,"ExistCpo('AL1')"                                           ,"€€€€€€€€€€€€€€€" ,''                     ,""       ,1 ,"†€" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL9" ,"05" ,"AL9_CONFIG" ,"C" , 2,0 ,"Config.Cubo"    ,"Config.Cubo"  ,"Cube Config.","Configuracao do Cubo"      ,"Configuracion de Cubo"   ,"Cube Configuration"        ,""                           ,"ExistCpo('AL3')"                                           ,"€€€€€€€€€€€€€€ " ,''                     ,"AL3"    ,1 ,"—€" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL9" ,"08" ,"AL9_FUNCAO" ,"C" ,10,0 ,"Func.Usuario"   ,"Func.Usuario" ,"User Funct. ","Funcao Usuario "           ,"Funcion Usuario"         ,"User Function"             ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,''                     ,""       ,1 ,"–À" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"AL9" ,"09" ,"AL9_TITSER" ,"C" ,10,0 ,"Titulo Serie"   ,"Titulo Serie" ,"Bill Series" ,"Titulo Serie"              ,"Titulo Serie"            ,"Bill Series"               ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,''                     ,""       ,1 ,"–À" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""                          ,""                                    ,"" ,"" ,""})

aAdd(aSX3,{"AKJ" ,"13" ,"AKJ_SLDPER" ,"C" , 1,0 ,"Consid.Saldo"   ,"Consid.Saldo" ,"Consid.Saldo" ,"Considerar Saldo"         ,"Considerar Saldo"        ,"Considerar Saldo"          ,""                           ,"Pertence('12')"                                			   ,"€€€€€€€€€€€€€€ " ,'"2"'                  ,""    	,1  ,"†À" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"","1=Periodo;2=Acumulado"   ,"1=Periodo;2=Acumulado"     ,"1=Periodo;2=Acumulado" 	 ,""                                    ,"","","","1",""})

aAdd(aSX3,{"AKA" ,"07" ,"AKA_GRADE" ,"C" , 1,0 ,"Interf.Grade"   ,"Interf.Grade" ,"Interf.Grade" ,"Interface Grade"           ,"Interface Grade"         ,"Interface Grade"           ,""                           ,"Pertence('12')"                                			   ,"€€€€€€€€€€€€€€ " ,'"2"'                  ,""    	,1  ,"†À" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"","1=Sim;2=Nao","1=Si;2=No","1=Yes;2=No","","" ,"" ,""})
aAdd(aSX3,{"AKA" ,"08" ,"AKA_VLDBLQ","C" , 1,0 ,"Vld.Bloqueio"   ,"Vld.Bloqueio" ,"Vld.Bloqueio" ,"Tipo Validacao Bloqueio"   ,"Tipo Validacao Bloqueio" ,"Tipo Validacao Bloqueio"   ,""                           ,"Pertence('123')"                                			,"€€€€€€€€€€€€€€ ",'"3"'                  ,""    	,1  ,"†À" ,"" ,"S" ,""  ,"S" ,""  ,""  ,"" ,"","1=Por Linha;2=Por Grade;3=Nao se Aplica"   ,"1=Por Linha;2=Por Grade;3=Nao se Aplica"     ,"1=Por Linha;2=Por Grade;3=Nao se Aplica" 	 ,""                                    ,"","","","1",""})

Aadd(aSX3,{"AKD" ,"99" ,"AKD_LCTBLQ","C" ,01,2 ,"Lct.Bloqueio?"  ,"¿Rg.Bloqueo?","Block entry ","Lancamento de Bloqueio ?"  ,"¿Registro de Bloqueo?","Block entry"  ,"@!"                         ,"Pertence('12')"                                            ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"–À","" ,""  ,""  ,"S" ,""  ,""  ,"" ,"" ,"1=Sim;2=Nao"              ,"1=Si;2=No"                 ,"1=Yes;2=No"                ,""                                    ,"" ,"" ,""})

aAdd(aSX3,{"ALF" ,"01" ,"ALF_FILIAL" ,"C" , nTamFilial,0 ,"Filial"         ,"Sucursal"     ,"Branch"      ,"Filial do sistema"         ,"Sucursal del sistema"    ,"System Branch"             ,"@!"                         ,""                                                          ,"€€€€€€€€€€€€€€€" ,""                        ,""    ,1 ,"†€" ,"" ,"" ,""   ,""  ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"033" ,"" ,""})
aAdd(aSX3,{"ALF" ,"02" ,"ALF_PRGREL" ,"C" ,10,0 ,"Relatorio"      ,"Relatorio"    ,"Relatorio"   ,"Funcao do Relatorio"       ,"Funcao do Relatorio"     ,"Funcao do Relatorio"       ,"@!"                         ,""                                                          ,"€€€€€€€€€€€€€€ " ,""                        ,"ALH1",1 ,"—€" ,"" ,"S",""   ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"Inclui" ,"" ,""})
aAdd(aSX3,{"ALF" ,"03" ,"ALF_CFGREL" ,"C" ,04,0 ,"Cfg.Relat."     ,"Cfg.Relat."   ,"Cfg.Relat."  ,"Configuracao Relatorio"    ,"Configuracao Relatorio"  ,"Configuracao Relatorio"    ,"9999"                       ,"ExistChav('ALF',M->ALF_PRGREL+M->ALF_CFGREL)"              ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"—€" ,"" ,"" ,""   ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"Inclui" ,"" ,""})
aAdd(aSX3,{"ALF" ,"04" ,"ALF_TITREL" ,"C" ,50,0 ,"Tit.Relat."     ,"Tit.Relat."   ,"Tit.Relat."  ,"Titulo do Relatorio"       ,"Titulo do Relatorio"     ,"Titulo do Relatorio"       ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"—€" ,"" ,"" ,""   ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"ALF" ,"05" ,"ALF_GRPERG" ,"C" ,06,0 ,"Gr.Perg."       ,"Gr.Perg."     ,"Gr.Perg."    ,"Grupo de Pergunte"         ,"Grupo de Pergunte"       ,"Grupo de Pergunte"         ,"@!"                         ,""                                                          ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"—€" ,"" ,"" ,""   ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"Inclui" ,"" ,""})

aAdd(aSX3,{"ALG" ,"01" ,"ALG_FILIAL" ,"C" , nTamFilial,0 ,"Filial"         ,"Sucursal"     ,"Branch"      ,"Filial do sistema"         ,"Sucursal del sistema"    ,"System Branch"             ,"@!"                         ,""                                                          ,"€€€€€€€€€€€€€€€" ,""                        ,""    ,1 ,"†€" ,"" ,"" ,""   ,""  ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"033" ,"" ,""})
aAdd(aSX3,{"ALG" ,"02" ,"ALG_PRGREL" ,"C" ,10,0 ,"Relatorio"      ,"Relatorio"    ,"Relatorio"   ,"Funcao do Relatorio"       ,"Funcao do Relatorio"     ,"Funcao do Relatorio"       ,"@!"                         ,""                                                          ,"€€€€€€€€€€€€€€€" ,""                        ,""    ,1 ,"†€" ,"" ,"S",""   ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"ALG" ,"03" ,"ALG_CFGREL" ,"C" ,04,0 ,"Cfg.Relat."     ,"Cfg.Relat."   ,"Cfg.Relat."  ,"Configuracao Relatorio"    ,"Configuracao Relatorio"  ,"Configuracao Relatorio"    ,"@!"                         ,""                                                          ,"€€€€€€€€€€€€€€€" ,""                        ,""    ,1 ,"†€" ,"" ,"" ,""   ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"ALG" ,"04" ,"ALG_ORDPER" ,"C" ,02,0 ,"Ord.Perg."      ,"Ord.Perg."    ,"Ord.Perg."   ,"Ordem Pergunte"            ,"Ordem Pergunte"          ,"Ordem Pergunte"            ,"@!"                         ,""                                                          ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"—€" ,"" ,"" ,""   ,"S" ,"V" ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"ALG" ,"05" ,"ALG_DESPER" ,"C" ,30,0 ,"Descricao"      ,"Descricao"    ,"Descricao"   ,"Descricao"                 ,"Descricao"               ,"Descricao"                 ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"—€" ,"" ,"" ,""   ,"S" ,"V" ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"ALG" ,"06" ,"ALG_OBRIGA" ,"C" ,01,0 ,"Obrigat."       ,"Obrigat."     ,"Obrigat."    ,"Obrigatorio"               ,"Obrigatorio"             ,"Obrigatorio"               ,"@!"                         ,""                                                          ,"€€€€€€€€€€€€€€ " ,"'1'"                     ,""    ,1 ,"–€","" ,""  ,""   ,"S" ,""  ,""  ,"" ,"" ,"1=Sim;2=Nao"             ,"1=Si;2=No"                 ,"1=Yes;2=No",""                                    ,"" ,"" ,""})
aAdd(aSX3,{"ALG" ,"07" ,"ALG_EXECUC" ,"C" ,01,0 ,"Inf.Exec."       ,"Inf.Exec."   ,"Inf.Exec."   ,"Informar ao Executar"      ,"Informar ao Executar"    ,"Informar ao Executar"      ,"@!"                         ,""                                                          ,"€€€€€€€€€€€€€€ " ,"'2'"                     ,""    ,1 ,"–€","" ,""  ,""   ,"S" ,""  ,""  ,"" ,"" ,"1=Sim;2=Nao"             ,"1=Si;2=No"                 ,"1=Yes;2=No",""                                    ,"" ,"" ,""})
aAdd(aSX3,{"ALG" ,"08" ,"ALG_CNTPER" ,"C" ,50,0 ,"Cont.Perg."     ,"Cont.Perg."   ,"Cont.Perg."  ,"Conteudo Pergunte"         ,"Conteudo Pergunte"       ,"Conteudo Pergunte"         ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"–À" ,"" ,"" ,""   ,"S" ,""  ,""  ,"" ,"",""                        ,""                          ,""          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"ALG" ,"09" ,"ALG_FORMUL" ,"C" ,03,0 ,"Formula"        ,"Formula"      ,"Formula"     ,"Formula para Pergunte"     ,"Formula para Pergunte"   ,"Formula para Pergunte"     ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,""                        ,"SM4" ,1 ,"–À" ,"" ,"" ,""   ,"S" ,""  ,""  ,"" ,"",""                        ,""                          ,""          ,""                                    ,"" ,"" ,""})

aAdd(aSX3,{"ALH" ,"01" ,"ALH_FILIAL" ,"C" , nTamFilial,0 ,"Filial"         ,"Sucursal"     ,"Branch"      ,"Filial do sistema"         ,"Sucursal del sistema"    ,"System Branch"             ,"@!"                         ,""                                                          ,"€€€€€€€€€€€€€€€" ,""                        ,""    ,1 ,"†€" ,"" ,"" ,""   ,""  ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"033" ,"" ,""})
aAdd(aSX3,{"ALH" ,"02" ,"ALH_PRGREL" ,"C" ,10,0 ,"Relatorio"      ,"Relatorio"    ,"Relatorio"   ,"Funcao do Relatorio"       ,"Funcao do Relatorio"     ,"Funcao do Relatorio"       ,"@!"                         ,""                                                          ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"—€" ,"" ,"S",""   ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"ALH" ,"03" ,"ALH_TITREL" ,"C" ,50,0 ,"Tit.Relat."     ,"Tit.Relat."   ,"Tit.Relat."  ,"Titulo do Relatorio"       ,"Titulo do Relatorio"     ,"Titulo do Relatorio"       ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"—€" ,"" ,"" ,""   ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"ALH" ,"04" ,"ALH_GRPERG" ,"C" ,06,0 ,"Gr.Perg."       ,"Gr.Perg."     ,"Gr.Perg."    ,"Grupo de Pergunte"         ,"Grupo de Pergunte"       ,"Grupo de Pergunte"         ,"@!"                         ,""                                                          ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"—€" ,"" ,"" ,""   ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})
aAdd(aSX3,{"ALH" ,"05" ,"ALH_PRGPAR" ,"C" ,50,0 ,"Param."         ,"Param."       ,"Param."      ,"Parametros Funcao"         ,"Parametros da Funcao"    ,"Parametros da Funcao"      ,""                           ,""                                                          ,"€€€€€€€€€€€€€€ " ,""                        ,""    ,1 ,"—€" ,"" ,"" ,""   ,"S" ,""  ,""  ,"" ,"",""                         ,""                          ,""          ,""                                    ,"" ,"" ,""})

aAdd(aSX3,{"ALA"	,"01"	,"ALA_FILIAL"	,"C",nTamFilial,0,"Filial","Sucursal","Branch","Filial do sistema","Sucursal del sistema","System Branch","@!","","€€€€€€€€€€€€€€€","","",1,"†€","","","","","","","","","","","","","","","033","",""})
aAdd(aSX3,{"ALA"	,"02"	,"ALA_STATUS"	,"C",1,0,"Status","Status","Status","Status","Status","Status","@!","","€€€€€€€€€€€€€€ ","","",1,"—€","","S","","S","","","","","1=Pendente;2=Processando;3=Processado","1=Pendente;2=Processando;3=Processado","1=Pendente;2=Processando;3=Processado","","","","","",""})
aAdd(aSX3,{"ALA"	,"03"	,"ALA_DATA"		,"D",8,0,"Data entrada","Data entrada","Data entrada","Data entrada","Data entrada","Data entrada","","","€€€€€€€€€€€€€€ ","","",1,"—€","","","","S","","","","","","","","","","","","",""})
aAdd(aSX3,{"ALA"	,"04"	,"ALA_HORA"		,"C",8,0,"Hora entrada","Hora entrada","Hora entrada","Hora entrada","Hora entrada","Hora entrada","","","€€€€€€€€€€€€€€ ","","",1,"—€","","","","S","","","","","","","","","","","","",""})
aAdd(aSX3,{"ALA"	,"05"	,"ALA_DATAI"	,"D",8,0,"Data inicio","Data inicio","Data inicio","Data inicio","Data inicio","Data inicio","","","€€€€€€€€€€€€€€ ","","",1,"—€","","","","S","","","","","","","","","","","","",""})
aAdd(aSX3,{"ALA"	,"06"	,"ALA_HORAI"	,"C",8,0,"Hora inicio","Hora inicio","Hora inicio","Hora inicio","Hora inicio","Hora inicio","","","€€€€€€€€€€€€€€ ","","",1,"—€","","","","S","","","","","","","","","","","","",""})
aAdd(aSX3,{"ALA"	,"07"	,"ALA_DATAF"	,"D",8,0,"Data fim","Data fim","Data fim","Data fim","Data fim","Data fim","","","€€€€€€€€€€€€€€ ","","",1,"—€","","","","S","","","","","","","","","","","","",""})
aAdd(aSX3,{"ALA"	,"08"	,"ALA_HORAF"	,"C",8,0,"Hora fim","Hora fim","Hora fim","Hora fim","Hora fim","Hora fim","","","€€€€€€€€€€€€€€ ","","",1,"—€","","","","S","","","","","","","","","","","","",""})
aAdd(aSX3,{"ALA"	,"09"	,"ALA_RECAKD"	,"N",10,0,"Registro AKD","Registro AKD","Registro AKD","Registro AKD","Registro AKD","Registro AKD","","","€€€€€€€€€€€€€€ ","","",1,"—€","","","","S","","","","","","","","","","","","",""})
aAdd(aSX3,{"ALA"	,"10"	,"ALA_TIPOMV"	,"C",1,0,"Tipo Mov.","Tipo Mov.","Tipo Mov.","Tipo Mov.","Tipo Mov.","Tipo Mov.","","","€€€€€€€€€€€€€€ ","","",1,"—€","","","","S","","","","","","","","","","","","",""})
aAdd(aSX3,{"ALA"	,"11"	,"ALA_DATAMV"	,"D",8,0,"Data mov.","Data mov.","Data mov.","Data mov.","Data mov.","Data mov.","","","€€€€€€€€€€€€€€ ","","",1,"—€","","","","S","","","","","","","","","","","","",""})
aAdd(aSX3,{"ALA"	,"12"	,"ALA_REPROC"	,"C",1,0,"Reprocessa","Reprocessa","Reprocessa","Reprocessa fut.","Reprocessa  fut.","Reprocessa fut.","","","€€€€€€€€€€€€€€ ","","",1,"—€","","","","S","","","","","1=Sim;2=Nao","1=Sim;2=Nao","1=Sim;2=Nao","","","","","",""})
aAdd(aSX3,{"ALA"	,"13"	,"ALA_VALOR1"	,"N",16,2,"Valor 1","Valor 1","Valor 1","Valor 1","Valor 1","Valor 1","","","€€€€€€€€€€€€€€ ","","",1,"—€","","","","S","","","","","","","","","","","","",""})
aAdd(aSX3,{"ALA"	,"14"	,"ALA_VALOR2"	,"N",16,2,"Valor 2","Valor 2","Valor 2","Valor 2","Valor 2","Valor 2","","","€€€€€€€€€€€€€€ ","","",1,"—€","","","","S","","","","","","","","","","","","",""})
aAdd(aSX3,{"ALA"	,"15"	,"ALA_VALOR3"	,"N",16,2,"Valor 3","Valor 3","Valor 3","Valor 3","Valor 3","Valor 3","","","€€€€€€€€€€€€€€ ","","",1,"—€","","","","S","","","","","","","","","","","","",""})
aAdd(aSX3,{"ALA"	,"16"	,"ALA_VALOR4"	,"N",16,2,"Valor 4","Valor 4","Valor 4","Valor 4","Valor 4","Valor 4","","","€€€€€€€€€€€€€€ ","","",1,"—€","","","","S","","","","","","","","","","","","",""})
aAdd(aSX3,{"ALA"	,"17"	,"ALA_VALOR5"	,"N",16,2,"Valor 5","Valor 5","Valor 5","Valor 5","Valor 5","Valor 5","","","€€€€€€€€€€€€€€ ","","",1,"—€","","","","S","","","","","","","","","","","","",""})
aAdd(aSX3,{"ALA"	,"18"	,"ALA_FILMOV"	,"C",nTamFilial,0,"Filial mov.","Filial mov.","Filial mov.","Filial mov.","Filial mov.","Filial mov.","@!","","€€€€€€€€€€€€€€ ","","",1,"—€","","S","","S","","","","","1=Pendente;2=Processando;3=Processado","1=Pendente;2=Processando;3=Processado","1=Pendente;2=Processando;3=Processado","","","","033","",""})
aAdd(aSX3,{"ALA"	,"19"	,"ALA_CHAVAK"	,"C",150,0,"Chave AKD","Chave AKD","Chave AKD","Chave AKD","Chave AKD","Chave AKD","","","€€€€€€€€€€€€€€ ","","",1,"—€","","","","S","","","","","","","","","","","","",""})
aAdd(aSX3,{"ALA"	,"20"	,"ALA_CUBO"		,"C",2,0,"Cubo","Cubo","Cubo","Cubo","Cubo","Cubo","@!","","€€€€€€€€€€€€€€ ","","",1,"—€","","S","","S","","","","","1=Pendente;2=Processando;3=Processado","1=Pendente;2=Processando;3=Processado","1=Pendente;2=Processando;3=Processado","","","","","",""})

aAdd(aSX3,{"AL1"	,"07"	,"AL1_TPATU"	,"C",1,0,"Tp. Atualiza","Tipo de act.","Act. type","Tipo de atualizacao","Tipo de actualizacion","Update type","@!","","€€€€€€€€€€€€€€ ","'1'","",0,"–À","","","","S","A","R","","","1=On-Line;2=Via Job;3=Reprocessamento","1=On-Line;2=Via Job;3=Reproceso","1=On-Line;2=Via Job;3=Reprocesing","","","","","",""})
aAdd(aSX3,{"AL1"	,"08"	,"AL1_STATUS"	,"C",1,0,"Status Cubo","Estatus Cubo","Cube Status","Status Cubo","Estatus Cubo","Cube Status","@!","","€€€€€€€€€€€€€€ ","'1'","",0,"–À","","","","S","A","R","","","1=Livre p/ Reprocessar;2=Em Reprocessamento","1=Livre p/ Reprocessar;2=Em Reprocessamento","1=Livre p/ Reprocessar;2=Em Reprocessamento","","","","","",""})

aAdd(aSX3,{"ALJ"	,"99"	,"ALJ_EMPVAL"	,"N",12,2,"Vlr.Empenhad" ,"Vlr.Empenhad","Vlr.Empenhad","Vlr.Empenhado"			,"Vlr.Empenhado"		  ,"Vlr.Empenhado"			,"@R 999.999.999,99","","€€€€€€€€€€€€€€","","",0,"–À","","","","S","V","R","","","","","","","","","","",""})
aAdd(aSX3,{"ALI"	,"99"	,"ALI_CHAVE"	,"C",100,0,"Chave Cntg. ","Chave Cntg. ","Chave Cntg. ","Chave de Contingencia"	,"Chave de Contingencia"  ,"Chave de Contingencia"	,"@!"				,"","€€€€€€€€€€€€€€ ","","",0,"–À","","","","S","V","R","","","","","","","","","","",""})
aAdd(aSX3,{"AKA"	,"09"	,"AKA_CHVCTG"	,"C",150,0,"Chave Cntg. ","Chave Cntg. ","Chave Cntg. ","Chave de contingencia." ,"Chave de contingencia.","Chave de contingencia."	,""  				,"","€€€€€€€€€€€€€€","","",1,"†À","","","","S","A","R","","","","","","","","","","",""})

Aadd(aSX3,{"AKD"  ,"99" ,"AKD_FILORI" 	,"C", nTamFilial ,0,"Filial Orig.","Sucursal Ori","OriginBranch" ,"Filial de origem"		,"Sucursal de Origen"	 ,"Origin Branch"				,"@!"          ,"","€€€€€€€€€€€€€€€","","",1,"" ,"","","","N","A","R","","","","","","","","","033","1","S"})

// Protheus 10 R2
// So atualiza se já migrou para o Release 1.3
If FindFunction("PCOLayer") .and. AliasInDic("AM2") .and. AliasInDic("AM8")

	aAdd(aSX3,{"ALR"	,"06"	,"ALR_CFGPLN"	,"C",  3,0,"Cod. Conf."	,"Cod. Conf."	,"Cod. Conf."	,"Codigo da Configuracao","Codigo da Configuracao","Codigo da Configuracao"	,"@!"				,"","€€€€€€€€€€€€€€€"	,""					,"",0,"þÀ","",""	,"N","N",""	,""	,""	,"","","","","","","","","",""})
	aAdd(aSX3,{"ALR"	,"07"	,"ALR_TPCOD"	,"C",  3,0,"Tp. Planej."	,"Tp. Codigo"	,"Tp. Codigo"	,"Codigo do tipo de planej.","Codigo do tipo de planej.","Codigo do tipo de planej.","@!"		,"","€€€€€€€€€€€€€€€"	,""			,"AM1_01"  ,0,"þÀ","",""	,"N","N","A","R","€","","","","","","INCLUI","","","",""})
	aAdd(aSX3,{"ALR"	,"08"	,"ALR_VARCOD"	,"C",  2,0,"Variacao"	,"Variacao"		,"Variacao"		,"Codigo da Variacao"	,"Codigo da Variacao"	,"Codigo da Variacao"		,"@!"		  		,"","€€€€€€€€€€€€€€€"	,""				,"AMD" ,0,"þÀ","",""	,"N","N","A","R","€","","","","","","INCLUI","","","",""})

	alHelpPor := {"Variação não permitida para este ","cadastro. Favor verrificar a ","configuração do planejamento."} // "AMF_FILIAL"
	alHelpEng := {'Variantion not allowed for this register.','Please check planning configuration.'}
	alHelpSpa := {'Variacion no permitida para este','registro. Verificar la configuracion','de la planificacion.'}
	PutHelp("PPCONOTVAR",alHelpPor, alHelpEng, alHelpSpa,.T.)

	Aadd(aSX3,{"AM1"	,"06"	,"AM1_CFGPLN"	,"C",  3,0,"Cód. Conf."	,"Cód. Conf."	,"Cód. Conf."	,"Codigo de Configuracao","Codigo de Configuracao","Codigo de Configuracao","@!"				,"","€€€€€€€€€€€€€€€"	,"AMB->AMB_CODIGO"	,"",0,"þÀ","",""	,"S","N","A","R"," ","","","","","","","","","","", {{"Código da configuração de ","planejamento orçamentário"},{"Código da configuração de ","planejamento orçamentário"},{"Código da configuração de ","planejamento orçamentário"}} })

	aAdd(aSX3,{'AM1'	,'07'	,'AM1_PROINT'	,'C',  6,0,'Processo Int','Processo Int','Processo Int'	,'Processo Integração'   ,'Processo Integração'   ,'Processo Integração'	,'@!','Vazio() .Or. ExistCpo("AKB")','€€€€€€€€€€€€€€ ','','AKB',0,'þA','','','S','N','A','R'," ","","","","","","","","","",""})
	aAdd(aSX3,{'AM1'	,'08'	,'AM1_ITEINT'	,'C',  2,0,'Item Integ.' ,'Item Integ.' ,'Item Integ.'  ,'Item Integração'			 ,'Item Integração'		  ,'Item Integração'			,'@!','','€€€€€€€€€€€€€€ ','','',0,'þA','','','S','N','A','R'," ","","","","","","","","","",""})
	Aadd(aSX3Alter,{"AM2"	,"04"	,"AM2_AGREG"	,"C", 15,0,"Agregador"	,"Agregador"	,"Join"			,"Agregador"			,"Agregador"			,"Join"						,"@!"				,"","€€€€€€€€€€€€€€ "	,""					,"",1,"žÀ","",""	,"S","N","A","R"," ","","","","","","","","","","S", {{"Agregador"},{"Agregador"},{"Agregador"}} })
	Aadd(aSX3,{"AM2"	,"08"	,"AM2_VARPNJ"	,"C",  3,0,"Var. Planej.","Var. Planej.","Var. Planej.","Variacao de Planejamento.","Variacao de Planejamento.","Variacao de Planejamento.","@!"		,"","€€€€€€€€€€€€€€€"	,""					,"",0,"þÀ","",""	,"S","N","A","R"," ","","","","","","","","","","",{{"Variação do planejamento orçamentário"},{"Variação do planejamento orçamentário"},{"Variação do planejamento orçamentário"}} })
	Aadd(aSX3,{"AM2"	,"09"	,"AM2_CHVCON"	,"C",120,0,"Chav. Concat","Chav. Concat","Chav. Concat","Chave concatenada."	,"Chave concatenada."	,"Chave concatenada."		,"@!"				,"","€€€€€€€€€€€€€€€"	,""					,"",0,"þÀ","",""	,"S","N","A","R"," ","","","","","","","","","","",{{"Chave concatenada"},{"Chave concatenada"},{"Chave concatenada"}} })

	aAdd(aSX3,{"AM3"	,"10"	,"AM3_CFGPLN"	,"C",  3,0,"Cod. Conf."	,"Cod. Conf."	,"Cod. Conf."	,"Codigo da Configuracao","Codigo da Configuracao","Codigo da Configuracao"	,"@!"				,"","€€€€€€€€€€€€€€€"	,""					,"",0,"þÀ","",""	,"N","N",""	,""	,""	,"","","","","","","","","",""})
	aAdd(aSX3,{"AM3"	,"11"	,"AM3_TPCOD"	,"C",  3,0,"Tp. Planej.","Tp. Planej."	,"Tp. Planej."	,"Codigo do tipo de planej.","Codigo do tipo de planej.","Codigo do tipo de planej.","@!"		,"","€€€€€€€€€€€€€€€"	,"MV_PAR02"	,  "AM1_01",0,"þÀ","",""	,"N","N","A","R","€","","","","","","","","","",""})
	aAdd(aSX3,{"AM3"	,"12"	,"AM3_VARCOD"	,"C",  2,0,"Variacao"	,"Variacao"		,"Variacao"		,"Codigo da Variacao"	,"Codigo da Variacao"	,"Codigo da Variacao"		,"@!"		  		,"","€€€€€€€€€€€€€€€"	,"MV_PAR03"		,  "AMD"   ,0,"þÀ","",""	,"N","N","A","R","€","","","","","","","","","",""})

	aAdd(aSX3,{"AM5"	,"04"	,"AM5_CFGPLN"	,"C",  3,0,"Cod. Conf."	,"Cod. Conf."	,"Cod. Conf."	,"Codigo da Configuracao","Codigo da Configuracao","Codigo da Configuracao"	,"@!"				,"","€€€€€€€€€€€€€€€"	,""					,"",0,"þÀ","",""	,"N","N",""	,""	,""	,"","","","","","","","","",""})
	aAdd(aSX3,{"AM5"	,"05"	,"AM5_TPCOD"	,"C",  3,0,"Tp. Planej.","Tp. Planej."	,"Tp. Planej."	,"Codigo do tipo de planej.","Codigo do tipo de planej.","Codigo do tipo de planej.","@!"		,"","€€€€€€€€€€€€€€€"	,""			,"AM1_01"  ,0,"þÀ","",""	,"N","N","A","R","€","","","","","","INCLUI","","","",""})
	aAdd(aSX3,{"AM5"	,"06"	,"AM5_VARCOD"	,"C",  2,0,"Variacao"	,"Variacao"		,"Variacao"		,"Codigo da Variacao"	,"Codigo da Variacao"	,"Codigo da Variacao"		,"@!"		  		,"","€€€€€€€€€€€€€€€"	,""				,"AMD"     ,0,"þÀ","",""	,"N","N","A","R","€","","","","","","INCLUI","","","",""})

	aAdd(aSX3,{"AM8"	,"10"	,"AM8_CFGPLN"	,"C",  3,0,"Cod. Conf."	,"Cod. Conf."	,"Cod. Conf."	,"Codigo da Configuracao","Codigo da Configuracao","Codigo da Configuracao"	,"@!"				,"","€€€€€€€€€€€€€€€"	,""					,"",0,"þÀ","",""	,"N","N",""	,""	,""	,"","","","","","","","","",""})
	aAdd(aSX3,{"AM8"	,"11"	,"AM8_TPCOD"	,"C",  3,0,"Tp. Planej.","Tp. Planej."	,"Tp. Planej."	,"Codigo do tipo de planej.","Codigo do tipo de planej.","Codigo do tipo de planej.","@!"		,"","€€€€€€€€€€€€€€€"	,"MV_PAR02"		,"AM1_01"  ,0,"þÀ","",""	,"N","N","A","R","€","","","","","","INCLUI","","","",""})
	aAdd(aSX3,{"AM8"	,"12"	,"AM8_VARCOD"	,"C",  2,0,"Variacao"	,"Variacao"		,"Variacao"		,"Codigo da Variacao"	,"Codigo da Variacao"	,"Codigo da Variacao"		,"@!"		  		,"","€€€€€€€€€€€€€€€"	,"MV_PAR03"		,"AMD"     ,0,"þÀ","",""	,"N","N","A","R","€","","","","","","INCLUI","","","",""})

	Aadd(aSX3,{"ALX"	,"22"	,"ALX_VARPNJ"	,"C",  2,0,"Variacao"		,"Variacao"	,"Variacao"		,"Variacao"				,"Variacao"				,"Variacao"					,"@!"				,"","€€€€€€€€€€€€€€€"	,""					,"",0,"þÀ","",""	,"S","N","A","R"," ","","","","","","","","","","",{{"Código da  variação do tipo de ","planejamento"},{"Código da  variação do tipo de ","planejamento"},{"Código da  variação do tipo de ","planejamento"}} })

	aAdd(aSX3,{"AMA"	,"04"	,"AMA_CFGPLN"	,"C",  3,0,"Cod. Conf."	,"Cod. Conf."	,"Cod. Conf."	,"Codigo da Configuracao","Codigo da Configuracao","Codigo da Configuracao"	,"@!"		 		,"","€€€€€€€€€€€€€€€"	,""					,"",0,"þÀ","",""	,"N","N",""	,""	,""	,"","","","","","","","","",""})
	aAdd(aSX3,{"AMA"	,"05"	,"AMA_TPCOD"	,"C",  3,0,"Tp. Planej.","Tp. Planej."	,"Tp. Planej."	,"Codigo do tipo de planej.","Codigo do tipo de planej.","Codigo do tipo de planej.","@!"		,"","€€€€€€€€€€€€€€€"	,""				,"AM1_01"  ,0,"þÀ","",""	,"N","N","A","R","€","","","","","","","","","",""})
	aAdd(aSX3,{"AMA"	,"06"	,"AMA_VARCOD"	,"C",  2,0,"Variacao"	,"Variacao"		,"Variacao"		,"Codigo da Variacao"	,"Codigo da Variacao"	,"Codigo da Variacao"		,"@!"		  		,"","€€€€€€€€€€€€€€€"	,""					,"AMD" ,0,"þÀ","",""	,"N","N","A","R","€","","","","","","","","","",""})

	aAdd(aSX3,{"AMB"	,"01"	,"AMB_FILIAL"	,"C",  nTamFilial,0,"Filial"		,"Sucursal"		,"Branch"		,"Filial do Sistema"	,"Sucursal"				,"Branch of the System"		,"@!"	,"","€€€€€€€€€€€€€€€"	,""				,""		   ,1,"þÀ","",""	,"S","N",""	,""	,""	,"","","","","","","","033","",""})
	aAdd(aSX3,{"AMB"	,"02"	,"AMB_CODIGO"	,"C",  3,0,"Codigo"		,"Codigo"		,"Codigo"		,"Codigo da Configuracao","Codigo da Configuracao","Codigo da Configuracao"	,"@!","ExistChav('AMB')","€€€€€€€€€€€€€€ "	,""			,""			   ,0,"þÀ","",""	,"S","S","A","R","€","","","","","","INCLUI","","","","", {{"Código da Configuração."},{"Código de la Configuracion."},{"Configuration code."}} })
	aAdd(aSX3,{"AMB"	,"03"	,"AMB_DESC"		,"C", 20,0,"Descricao"	,"Descricao"	,"Descricao"	,"Descrição da Configuração","Descrição da Configuração","Descrição da Configuração","@!"				,"","€€€€€€€€€€€€€€ "	,""			,""			   ,0,"þÀ","","","S","S","A","R","€","","","","","","","","","","" , {{"Descrição da Configuração de ","Planejamento."},{"Descrição de la Configuracion."},{"Configuration description."}} })

	aAdd(aSX3,{"AMC"	,"01"	,"AMC_FILIAL"	,"C",  nTamFilial,0,"Filial"		,"Sucursal"		,"Branch"		,"Filial do Sistema"	,"Sucursal"				,"Branch of the System"		,"@!"	,"","€€€€€€€€€€€€€€€"	,""					,"",1,"þÀ","",""	,"S","N",""	,""	,""	,"","","","","","","","033","",""})
	aAdd(aSX3,{"AMC"	,"02"	,"AMC_CFGPLN"	,"C",  3,0,"Cod. Conf."	,"Cod. Conf."	,"Cod. Conf."	,"Codigo da Configuracao","Codigo da Configuracao","Codigo da Configuracao"	,"@!"				,"","€€€€€€€€€€€€€€€"	,"AMB->AMB_CODIGO"	,"",0,"O€","",""	,"S","N","A","R"," ","","","","","","","","","","", {{"Código da Configuração de ","planejamento orçamentário."},{"Código da Configuração de ","planejamento orçamentário."},{"Código da Configuração de ","planejamento orçamentário."}} })
	aAdd(aSX3,{"AMC"	,"03"	,"AMC_TPCOD"	,"C",  3,0,"Tp. Codigo"	,"Tp. Codigo"	,"Tp. Codigo"	,"Cód. tipo de planejamento","Cód. tipo de planejamento","Cód. tipo de planejamento","@!"		,"","€€€€€€€€€€€€€€€"	,"AM1->AM1_CODIGO"	,"",0,"O€","",""	,"S","N","A","R"," ","","","","","","","","","","", {{"Código do tipo de planejamento ","orçamentário."},{"Código do tipo de planejamento ","orçamentário."},{"Código do tipo de planejamento ","orçamentário."}} })
	aAdd(aSX3,{"AMC"	,"04"	,"AMC_NIVEL"	,"C",  2,0,"Nivel"		,"Nivel"		,"Nivel"		,"Nivel da Estrutura."	,"Nivel da Estrutura."	,"Nivel da Estrutura."		,"@!"				,"","€€€€€€€€€€€€€€ "	,""					,"",0,"þÀ","",""	,"S","N","V","R","€","","","","","","","","","","", {{"Nível da estrutura de planejamento ","orçamentário"},{"Nível da estrutura de planejamento ","orçamentário"},{"Nível da estrutura de planejamento ","orçamentário"}} })
	aAdd(aSX3,{"AMC"	,"05"	,"AMC_TABELA"	,"C",  3,0,"Tabela"		,"Tabela"		,"Tabela"		,"Tabela da entidade."	,"Tabela da entidade."	,"Tabela da entidade."		,"@!"				,"","€€€€€€€€€€€€€€ "	,""			,"HSPSX2"  ,0,"þÀ","","S"	,"S","N","A","R","€","","","","","","","","","","", {{"Tabela da entidade de estrutura"},{"Tabela da entidade de estrutura"},{"Tabela da entidade de estrutura"}} })
	aAdd(aSX3,{"AMC"	,"06"	,"AMC_DESCTB"	,"C", 20,0,"Descricao"	,"Descricao"	,"Descricao"	,"Descricao da Tabela."	,"Descricao da Tabela."	,"Descricao da Tabela."		,"@!"				,"","€€€€€€€€€€€€€€ "	,""					,"",0,"þÀ","",""	,"S","N","A","R"," ","","","","","","","","","","", {{"Tabela da entidade de estrutura"},{"Tabela da entidade de estrutura"},{"Tabela da entidade de estrutura"}} })
	aAdd(aSX3,{"AMC"	,"07"	,"AMC_DESCIT"	,"C", 40,0,"Desc. Item.","Desc. Item."	,"Desc. Item."	,"Desc.do Item"			,"Desc.do Item"			,"Desc.do Item"				,"@!"				,"","€€€€€€€€€€€€€€ "	,""					,"",0,"þÀ","",""	,"S","N","A","R"," ","","","","","","","","","","", {{"Descrição do Item de Planejamento "},{"Descrição do Item de Planejamento "},{"Descrição do Item de Planejamento "}} })
	aAdd(aSX3,{"AMC"	,"08"	,"AMC_SXB"		,"C",  6,0,"Consulta Pad","Consulta Pad","Consulta Pad"	,"Consulta Padrao"		,"Consulta Padrao"		,"Consulta Padrao"			,"@!"				,"","€€€€€€€€€€€€€€ "	,""					,"",0,"×€","",""	,"S","N","A","R"," ","","","","","","","","","","", {{"Consulta Padrão utilizada na Estrutura"},{"Consulta Padrão utilizada na Estrutura"},{"Consulta Padrão utilizada na Estrutura"}} })
	aAdd(aSX3,{"AMC"	,"09"	,"AMC_ENTORC"	,"C", 10,0,"Campo Orc."	,"Campo Orc."	,"Campo Orc."	,"Campo Orc."			,"Campo Orc."			,"Campo Orc."				,"@!"				,"","€€€€€€€€€€€€€€ "	,""					,"",0,"þÀ","",""	,"S","N","A","R"," ","","","","","","","","","","",{{"Nome do campo orçamentário. Deve ","utilizar o nome do campo da tabela ","'ALX'."},{"Nome do campo orçamentário. Deve ","utilizar o nome do campo da tabela ","'ALX'."},{"Nome do campo orçamentário. Deve ","utilizar o nome do campo da tabela ","'ALX'."}} })
	aAdd(aSX3,{"AMC"	,"10"	,"AMC_CHAVE"	,"C", 60,0,"Chave"		,"Chave"		,"Chave"		,"Chave Primaria."		,"Chave Primaria."		,"Chave Primaria."			,"@!"				,"","€€€€€€€€€€€€€€ "	,""					,"",0,"þÀ","",""	,"S","N","A","R","€","","","","","","","","","","",{{"Chave primaria da tabela selecionada"},{"Chave primaria da tabela selecionada"},{"Chave primaria da tabela selecionada"}} })
	aAdd(aSX3,{"AMC"	,"11"	,"AMC_CHVNIV"	,"C", 60,0,"Chave Concat","Chave Concat","Chave Concat"	,"Chave Concatenada."	,"Chave Concatenada."	,"Chave Concatenada."		,"@!"				,"","€€€€€€€€€€€€€€ "	,""					,"",0,"þÀ","",""	,"S","N","A","R","€","","","","","","","","","","",{{"Chave concatenada de todos os ","níveis + nível atual"},{"Chave concatenada de todos os ","níveis + nível atual"},{"Chave concatenada de todos os ","níveis + nível atual"}} })
	aAdd(aSX3,{"AMC"	,"12"	,"AMC_POSIC"	,"C", 80,0,"Posicione"	,"Posicione"	,"Posicione"	,"Posicione da Tabela."	,"Posicione da Tabela."	,"Posicione da Tabela."		,"@!"				,"","€€€€€€€€€€€€€€ "	,""					,"",0,"þÀ","",""	,"S","N","A","R","€","","","","","","","","","","",{{"Posicione da Tabela origem"},{"Posicione da Tabela origem"},{"Posicione da Tabela origem"}} })
	aAdd(aSX3,{'AMC'	,'13','AMC_CHVINT'	,'C',150,0,'Chave Integ.','Chave Integ.','Chave Integ.','Chave Integracao','Chave Integracao','Chave Integracao','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','A','R','','','','','','','','','','',''} )
	aAdd(aSX3,{'AMC'	,'14','AMC_FILINT'	,'M',10,0,'Filtro Integ','Filtro Integ','Filtro Integ','Filtro Integração','Filtro Integração','Filtro Integração','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','V','R','','','','','','','','','','',''} )
	aAdd(aSX3,{'AMC'	,'15','AMC_FILPRI'	,'M',10,0,'Filtro Orig','Filtro Orig','Filtro Orig','Filtro tabela de Origem','Filtro tabela de Origem','Filtro tabela de Origem','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','V','R','','','','','','','','','','',''} )

	aAdd(aSX3,{"AMD"	,"01"	,"AMD_FILIAL"	,"C",  nTamFilial,0,"Filial"		,"Sucursal"		,"Branch"  		,"Filial do Sistema"	,"Sucursal"				,"Branch of the System"		,"@!"				,"","€€€€€€€€€€€€€€€"	,""					,"",1,"þÀ","",""	,"S","N",""	,""	,""	,"","","","","","","","033","",""})
	aAdd(aSX3,{"AMD"	,"02"	,"AMD_CFGPLN"	,"C",  3,0,"Cod. Conf."	,"Cod. Conf."	,"Cod. Conf."	,"Codigo da Configuracao","Codigo da Configuracao","Codigo da Configuracao"	,"@!"				,"","€€€€€€€€€€€€€€€"	,"AMB->AMB_CODIGO"	,"",0,"þÀ","",""	,"S","N","A","R"," ","","","","","","","","","","",{{"Código da Configuração de planejamento ","orçamentário"},{"Código da Configuração de planejamento ","orçamentário"},{"Código da Configuração de planejamento ","orçamentário"}} })
	aAdd(aSX3,{"AMD"	,"03"	,"AMD_TPCOD"	,"C",  3,0,"Tp. Codigo"	,"Tp. Codigo"	,"Tp. Codigo"	,"Código tp.de planejamento","Código tp.de planejamento","Código tp.de planejamento","@!"				,"","€€€€€€€€€€€€€€€"	,"AM1->AM1_CODIGO"	,"",0,"þÀ","",""	,"S","N","A","R"," ","","","","","","","","","","",{{"Código do tipo de planejamento ","orçamentário"},{"Código do tipo de planejamento ","orçamentário"},{"Código do tipo de planejamento ","orçamentário"}} })
	aAdd(aSX3,{"AMD"	,"04"	,"AMD_VARCOD"	,"C",  2,0,"Variacao"	,"Variacao"		,"Variacao"		,"Codigo da Variacao"	,"Codigo da Variacao"	,"Codigo da Variacao"		,"@!"				,"","€€€€€€€€€€€€€€ "	,""					,"",0,"þÀ","",""	,"S","N","V","R","€","","","","","","","","","","",{{"Código da variação do planejamento"},{"Código da variação do planejamento"},{"Código da variação do planejamento"}} })
	aAdd(aSX3,{"AMD"	,"05"	,"AMD_DESVAR"	,"C", 20,0,"Descricao"	,"Descricao"	,"Descricao"	,"Desc.variação do planejam","Desc.variação do planejam","Desc.variação do planejam","@!"			,"","€€€€€€€€€€€€€€ "	,""					,"",0,"þÀ","",""	,"S","N","A","R","€","","","","","","","","","","",{{"Descrição da variação do planejamento ","orçamentário"},{"Descrição da variação do planejamento ","orçamentário"},{"Descrição da variação do planejamento ","orçamentário"}} })
	aAdd(aSX3,{"AMD"	,"06"	,"AMD_TPVAR"	,"C",  1,0,"Tipo Var."	,"Tipo Var."	,"Tipo Var."	,"Tipo de variacao"		,"Tipo de variacao"		,"Tipo de variacao"			,"@!"				,"","€€€€€€€€€€€€€€ "	,""					,"",0,"þÀ","",""	,"S","N","A","R","€","",'1=Movimento;2=Relacionada;3=Imposta;4=Contra Partida;5=Roteiro de Movimentos;6=Inicial;7=Projetada','1=Movimento;2=Relacionada;3=Imposta;4=Contra Partida;5=Roteiro de Movimentos;6=Inicial;7=Projetada','1=Movimento;2=Relacionada;3=Imposta;4=Contra Partida;5=Roteiro de Movimentos;6=Inicial;7=Projetada',"","","","","","",{{"Tipo de variação do planejamento ","orçamento."},{"Tipo de variação do planejamento ","orçamento."},{"Tipo de variação do planejamento ","orçamento."}} })
	aAdd(aSX3,{"AMD"	,"07"	,"AMD_TIPO"		,"C",  1,0,"Controla"	,"Controla"		,"Controla"		,"Controla"				,"Controla"				,"Controla"					,"@!"				,"","€€€€€€€€€€€€€€ "	,""					,"",0,"þÀ","",""	,"S","N","A","R","€","",'1=Quantidade;2=Valor','1=Quantidade;2=Valor','1=Quantidade;2=Valor',"","","","","","",{{"Tipo de controle do planejamento ","orçamento (Quantidade ou Valor)."},{"Tipo de controle do planejamento ","orçamento (Quantidade ou Valor)."},{"Tipo de controle do planejamento ","orçamento (Quantidade ou Valor)."}} })
	aAdd(aSX3,{"AMD"	,"08"	,"AMD_VRUNIT"	,"C", 60,0,"Vlr. Unit."	,"Vlr. Unit."	,"Vlr. Unit."	,"Valor Unitario"		,"Valor Unitario"		,"Valor Unitario"			,"@!"				,"","€€€€€€€€€€€€€€ "	,""					,"",0,"þÀ","",""	,"S","N","A","R"," ","","","","","","","","","","",{{"Função de calculo ou valor unitário"},{"Função de calculo ou valor unitário"},{"Função de calculo ou valor unitário"}} })
	aAdd(aSX3,{"AMD"	,"09"	,"AMD_NATVAR"	,"C",  1,0,"Natureza Var","Natureza Var","Natureza Var"	,"Natureza Variacao"	,"Natureza Variacao"	,"Natureza Variacao"		,"@!"				,"","€€€€€€€€€€€€€€ "	,"'1'"				,"",0,"þÀ","",""	,"S","N","A","R","€","",'1=Orcamentaria;2=Contabil','1=Orcamentaria;2=Contabil','1=Orcamentaria;2=Contabil',"","","","","","",{{"Define a natureza da variação. ","Orçamentário: gera planilha ","orçamentária; Contábil: Utilizada ","somente nos movimentos de planejamento."},{"Define a natureza da variação. ","Orçamentário: gera planilha ","orçamentária; Contábil: Utilizada ","somente nos movimentos de planejamento."},{"Define a natureza da variação. ","Orçamentário: gera planilha ","orçamentária; Contábil: Utilizada ","somente nos movimentos de planejamento."}} })
	aAdd(aSX3,{"AMD"	,"10"	,"AMD_ALIAS"	,"C",  3,0,"Alias Relac.","Alias Relac.","Alias Relac."	,"Alias relacionada."	,"Alias relacionada."	,"Alias relacionada."		,"@!"				,"","€€€€€€€€€€€€€€ "	,""			,"HSPSX2"  ,0,"þÀ","",""	,"S","N","A","R"," ","","","","","","","","","","",{{"Campo utilizado para Tipo de ","variação imposta. Identifica a ","Entidade com os registros referentes ","à variação imposta."},{"Campo utilizado para Tipo de ","variação imposta. Identifica a ","Entidade com os registros referentes ","à variação imposta."},{"Campo utilizado para Tipo de ","variação imposta. Identifica a ","Entidade com os registros referentes ","à variação imposta."}} })
	aAdd(aSX3,{"AMD"	,"11"	,"AMD_ESTRUT"	,"C",  1,0,"Estrutura"	,"Estrutura"	,"Estrutura"	,"Apresenta na Estrutura.","Apresenta na Estrutura.","Apresenta na Estrutura.","@!"				,"","€€€€€€€€€€€€€€ "	,""					,"",0,"þÀ","",""	,"S","N","A","R"," ","",'1=Sim;2=Nao','1=Sim;2=Nao','1=Sim;2=Nao',"","","","","","",{{"Define se o movimento será ","sintetizado na estrutura, para facilitar"," a visualização"},{"Define se o movimento será ","sintetizado na estrutura, para facilitar ","a visualização"},{"Define se o movimento será ","sintetizado na estrutura, para facilitar ","a visualização"}} })

	aAdd(aSX3,{"AMD"	,"12"	,"AMD_CODIGO"	,"C", 30,0,"Codigo relac.","Codigo relac.","Codigo relac.","Codigo Relacionado"	,"Codigo Relacionado"	,"Codigo Relacionado"		,"@!"				,"","€€€€€€€€€€€€€€ "	,""					,"",0,"þÀ","",""	,"S","N","A","R"," ","","","","","","","","","","",{{"Código Relacionado"},{"Código Relacionado"},{"Código Relacionado"}} })
	aAdd(aSX3,{"AMD"	,"13"	,"AMD_EXEC"		,"C", 80,0,"Exec.Inicial","Exec.Inicial","Exec.Inicial"	,"Funcao para movimento ini","Funcao para movimento ini","Funcao para movimento ini","@!"		,"","€€€€€€€€€€€€€€ "	,""					,"",0,"þÀ","",""	,"S","N","A","R"," ","","","","","","","","","","",{{"Função para movimento inicial."},{"Função para movimento inicial."},{"Função para movimento inicial."}} })

	aAdd(aSX3,{'AMD'	,'14'	,'AMD_FILINT'	,'M', 10,0,'Filtro Integ','Filtro Integ','Filtro Integ','Filtro Integração','Filtro Integração','Filtro Integração','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','V','R','','','','','','','','','','',''} )

	aAdd(aSX3,{"AME"	,"01"	,"AME_FILIAL"	,"C",  nTamFilial,0,"Filial"		,"Sucursal"		,"Branch"		,"Filial do Sistema"	,"Sucursal"				,"Branch of the System"		,"@!"				,"","€€€€€€€€€€€€€€€"	,""					,"",1,"þÀ","",""	,"S","N",""	,""	," ","","","","","","","033","",""})
	aAdd(aSX3,{"AME"	,"02"	,"AME_PLANEJ"	,"C", 15,0,"Cod. Plan."	,"Cod. Plan."	,"Cod. Plan."	,"Codigo do Planejamento.","Codigo do Planejamento.","Codigo do Planejamento.","@!"				,"","€€€€€€€€€€€€€€€"	,""					,"",0,"þÀ","",""	,"S","N","A","R"," ","","","","","","","","","","",{{"Código do planejamento"},{"Código do planejamento"},{"Código do planejamento"}} })
	aAdd(aSX3,{"AME"	,"03"	,"AME_VERSAO"	,"C",  4,0,"Ver. Plan."	,"Ver. Plan."	,"Ver. Plan."	,"Versão do Planejamento" ,"Versão do Planejamento"	,"Versão do Planejamento" ,"@!"				,"","€€€€€€€€€€€€€€€"	,""					,"",0,"þÀ","",""	,"S","N","A","R"," ","","","","","","","","","","",{{"Versão do Planejamento"},{"Versão do Planejamento"},{"Versão do Planejamento"}} })
	aAdd(aSX3,{"AME"	,"04"	,"AME_TPCOD"	,"C",  3,0,"Tipo Plan."	,"Tipo Plan."	,"Tipo Plan."	,"Tipo de Planejamento"	  ,"Tipo de Planejamento"	,"Tipo de Planejamento"	  ,"@!"				,"","€€€€€€€€€€€€€€€"	,""					,"",0,"þÀ","",""	,"S","N","A","R"," ","","","","","","","","","","",{{"Tipo de planejamento"},{"Tipo de planejamento"},{"Tipo de planejamento"}} })
	aAdd(aSX3,{"AME"	,"06"	,"AME_VARPNJ"	,"C",  2,0,"Var.Tp.Plan","Var.Tp.Plan"	,"Var.Tp.Plan"	,"Var. Tp. Planej."		  ,"Var. Tp. Planej."		,"Var. Tp. Planej."		  ,"@!"				,"","€€€€€€€€€€€€€€ "	,""					,"",0,"þÀ","",""	,"S","N","A","R"," ","","","","","","","","","","",{{"Variação do Tipo de planejamento"},{"Variação do Tipo de planejamento"},{"Variação do Tipo de planejamento"}} })
	aAdd(aSX3,{"AME"	,"05"	,"AME_SEQ"		,"C",  3,0,"Seq. Tp.Plan","Seq. Tp.Plan","Seq. Tp.Plan"	,"Seq. do Tp. de Planej." 	,"Seq. do Tp. de Planej."		,"Seq. do Tp. de Planej."			,"@!"				,"","€€€€€€€€€€€€€€ "	,""					,"",0,"þÀ","",""	,"S","N","A","R"," ","","","","","","","","","","",{{"Sequência do Tipo de Planejamento"},{"Sequência do Tipo de Planejamento"},{"Sequência do Tipo de Planejamento"}} })
	aAdd(aSX3,{"AME"	,"08"	,"AME_PARAM"	,"C",128,0,"Parametros","Parametros"	,"Parametros"	,"Parametros"			,"Parametros"						,"Parametros"	,"@!"				,"","€€€€€€€€€€€€€€€"	,""					,"",0,"þÀ","",""	,"S","N","A","R"," ","","","","","","","","","","",{{"Parâmetros"},{"Parâmetros"},{"Parâmetros"}} })
	aAdd(aSX3,{"AME"	,"07"	,"AME_REGRA"	,"C",  6,0,"Regra"		,"Regra"		,"Regra"		,"Regra"				,"Regra"				,"Regra"					,"@!"				,"","€€€€€€€€€€€€€€ "	,""					,"",0,"þÀ","",""	,"S","N","A","R"," ","","","","","","","","","","",{{"Regra"},{"Regra"},{"Regra"}} })

//                 "X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO" ,"X3_DECIMAL"	,"X3_TITULO"	,"X3_TITSPA"	,"X3_TITENG"	,"X3_DESCRIC"				,"X3_DESCSPA"				,"X3_DESCENG"				,"X3_PICTURE"	,"X3_VALID"							,"X3_USADO"			,"X3_RELACAO"	,"X3_F3"	,"X3_NIVEL"	,"X3_RESERV","X3_CHECK"	,"X3_TRIGGER"	,"X3_PROPRI"	,"X3_BROWSE"	,"X3_VISUAL","X3_CONTEXT"	,"X3_OBRIGAT"	,"X3_VLDUSER"	,"X3_CBOX"		,"X3_CBOXSPA"	,"X3_CBOXENG"	,"X3_PICTVAR"	,"X3_WHEN"	,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME"
	aAdd(aSX3Alter,{"AMF"	   ,"01"	  ,"AMF_FILIAL"	,"C"      ,nTamFilial	,0           	,"Filial"		,"Sucursal"		,"Branch"		,"Filial do Sistema"		,"Sucursal"					,"Branch of the System"	   	,"@!"			,""									,"€€€€€€€€€€€€€€€"	,""				,""			,1			,"€€"		,""			,""				,"S"			,"N"			,""			,""				," "			,""				,""				,""				,""				,""				,""			,""			,"033"		,""			,""})
	aAdd(aSX3Alter,{"AMF"	   ,"02"	  ,"AMF_CODIGO"	,"C"      ,12		 	,0				,"Und. Orc."	,"Und. Orc."	,"Und. Orc."	,"Unidade Orcamentaria"		,"Unidade Orcamentaria"		,"Unidade Orcamentaria"		,"@!"			,"ExistChav('AMF',M->AMF_CODIGO,1)"	,"€€€€€€€€€€€€€€°"	,""				,""			,0			,"ƒ€"		,""			,""				,"S"			,"S"			,"A"		,"R"			,"€"			,""				,""				,""				,""				,""				,"INCLUI"	,""			,""			,""			,""})
	aAdd(aSX3Alter,{"AMF"	   ,"03"	  ,"AMF_DESCRI"	,"C"      ,30		 	,0				,"Descrição"	,"Descrição"	,"Descrição"	,"Descricao Unidade Orc."	,"Descricao Unidade Orc."	,"Descricao Unidade Orc."	,"@!"			,""									,"€€€€€€€€€€€€€€°"	,""				,""			,0			,"ƒ€"		,""			,""				,"S"			,"S"			,"A"		,"R"			,"€"			,""				,""				,""				,""				,""				,"INCLUI"	,""			,""			,""			,""})
	aAdd(aSX3Alter,{"AMF"	   ,"04"	  ,"AMF_CONTFI"	,"C"      ,nTamFilial	,0				,"Ctrl Filial"	,"Ctrl Filial"	,"Ctrl Filial"	,"Habilita Controle Filial"	,"Habilita Controle Filial"	,"Habilita Controle Filial"	,"@!"			,""									,"€€€€€€€€€€€€€€ "	,""				,"SM0"		,0			,"’A"		,""			,""				,"S"			,"S"			,"A"		,"R"			," "			,""				,""				,""				,""				,""				,""			,""			,"033"		,""			,""})
	Aadd(aSX3Alter,{"AMF"	   ,"05"	  ,"AMF_MSBLQL"	,"C"      ,1			,0				,"Bloqueado"	,"Bloqueado"	,"Locked"		,"Registro bloqueado"		,"Registro bloqueado"		,"Locked Record"			,""				,""									,"€€€€€€€€€€€€€€ "	,'"2"'			,""			,1			,"’A"		,""			,""				,"S"			,"N"			,"A"		,"R"			,"N"			,""				,"1=Sim;2=Não"	,"1=Si;2=No"	,"1=Yes;2=No"	,""				,""			,""			,""			,""			,"S"})

	alHelpPor := {"Informe a Filial do Sistema"} // "AMF_FILIAL"
	alHelpEng := {"Enter Branch of the System."}
	alHelpSpa := {"Informe la Sucursal del sistema."}
	PutSx1Help("PAMF_FILIAL",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {"Código da Unidade Organizacional."} //"AMF_CODIGO"
	alHelpEng := {'Org. Unit Code.'}
	alHelpSpa := {'Codigo de la Unidad Organizativa.'}
	PutSx1Help("PAMF_CODIGO",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {"Descrição da Unidade Organizacional."} //"AMF_DESCRI"  
   	alHelpEng := {'Org. Unit Descripcion.'}
	alHelpSpa := {'Descripcion de la Unidad Organizativa.'}
	PutSx1Help("PAMF_DESCRI",alHelpPor, alHelpEng, alHelpSpa,.T.)	 

	alHelpPor := {"Habilita o Controle de Fillial."}	//"AMF_CONTUS"
	alHelpEng := {'Enable branch control.'}
	alHelpSpa := {'Habilita el Control de Sucursal.'}
	PutSx1Help("PAMF_CONTFI",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {"Indica se a Unidade Orçamentária está ou"	,"não bloqueada para os"		,"orçamentos/lançamentos."}	//"AMF_MSBLQL"
	alHelpEng := {"Indicates if the Budget Unit is blocked"		,"or not for budget/entries."}
	alHelpSpa := {"Indica si la Unidad Presupuestaria esta"		,"o no bloqueada para los"		,"presupuestos/asientos."}
	PutSx1Help("PAMF_MSBLQL",alHelpPor, alHelpEng, alHelpSpa,.T.)

//	X3_ARQUIVO	,X3_ORDEM  	,X3_CAMPO  		,X3_TIPO	,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO 		,X3_TITSPA 		,X3_TITENG 		,X3_DESCRIC			   		,X3_DESCSPA					,X3_DESCENG					, X3_PICTURE		,X3_VALID  										,X3_USADO  																																								,X3_RELACAO						,X3_F3 	,X3_NIVEL,X3_RESERV ,X3_CHECK  	,X3_TRIGGER	,X3_PROPRI 	,X3_BROWSE 	,X3_VISUAL 	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX			,X3_CBOXSPA		,X3_CBOXENG				,X3_PICTVAR	,X3_WHEN,X3_INIBRW 	,X3_GRPSXG 	,X3_FOLDER,X3_PYME
	aAdd( aSX3, {'AMJ','01','AMJ_FILIAL'	,'C'		,nTamFilial	,0			,'Filial'		,'Sucursal'		,'Branch'		,'Filial do Sistema'		,'Sucursal del sistema'		,'System Branch'			,''		   			,''												,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),''								,''		,1,	Chr(128) + Chr(128),''		,'' 		,''			,'N' 		,'A' 		,'R' 		,''			,''			,''					,''		   		,''					   	,''			,''		,''			,'033'		,''		,'S'} )
	aAdd( aSX3, {'AMJ','02','AMJ_LOTE'		,'C'		,10			,0			,'Lote'			,'Lote'			,'Lot'			,'Lote de Lancamentos'		,'Lote de Asientos'			,'Entry Lot'				,'@!'	   			,'ExistChav("AMJ").And.FreeForUse("AMJ")'		,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(184),'GetSXENum("AMJ","AMJ_LOTE")'	,''		,1,	Chr(135) + Chr(128),''		,'' 		,''			,'N'		,'A'		,'R'		,''			,''			,''					,''		   		,''						,''			,''		,''			,''			,''		,'S'} )
	aAdd( aSX3, {'AMJ','03','AMJ_ID'		,'C'		,4			,0			,'Item'			,'Item'			,'Item'			,'Item do Lancamento'		,'Item del asiento'			,'Entry Date'				,'@!'	   			,''												,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''								,''		,1,	Chr(150) + Chr(192),''		,'' 		,''			,'N'		,'V'		,'R'		,''			,''			,''	   				,''		   		,''					   	,''			,''		,''			,''			,''		,'S'} )
	aAdd( aSX3, {'AMJ','04','AMJ_PROCES'	,'C'		,6			,0			,'Processo'		,'Proceso'		,'Process'		,'Processo Origem'			,'Proceso Origen'			,'Source Process'			,'@!'	   			,'ExistCpo("AK8")'								,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),''								,'AK8'	,1,	Chr(150) + Chr(192),''		,'' 		,''			,'N'		,'V'		,'R'		,''			,''			,''	   				,''		   		,''					   	,''			,''		,''			,''			,''		,'S'} )
	aAdd( aSX3, {'AMJ','05','AMJ_ITEM'		,'C'		,2			,0			,'Itm.Processo'	,'Item Proceso'	,'Process It.'	,'Item do Processo'			,'Item del Proceso'			,'Process Item'				,'@!'	   			,''												,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),''								,''		,1,	Chr(150) + Chr(192),''		,'' 		,''			,'N' 		,'V' 		,'R' 		,''			,''			,''	   				,''		   		,''					   	,''			,''		,''			,''			,''		,'S'} )
	aAdd( aSX3, {'AMJ','06','AMJ_SEQ'		,'C'		,2			,0			,'Sequencia'	,'Secuencia'	,'Sequence'		,'Sequencia Origem'			,'Secuencia Origen'			,'Source Sequence'			,'@!'		   		,''												,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),''								,''		,1,	Chr(150) + Chr(65) ,''		,'' 		,''			,'N' 		,'V' 		,'R' 		,''			,''			,''			   		,''		   		,''					   	,''			,''		,''			,''			,''		,'S'} )
	aAdd( aSX3, {'AMJ','07','AMJ_CHAVE'		,'C'		,100		,0			,'Chave'		,'Clave'		,'Key' 	   		,'Chave do Registro'		,'Clave del archivo'		,'Record Key'				,'@!'		   		,''												,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),''								,''		,1,	Chr(150) + Chr(192),''		,'' 		,''			,'N' 		,'V' 		,'R' 		,''			,''			,''			   		,''		   		,''						,''			,''		,''			,''			,''		,'S'} )
	aAdd( aSX3, {'AMJ','08','AMJ_DATA'		,'D'		,8			,0			,'Data'			,'Fecha'		,'Date'	  		,'Data do Lancamento'		,'Fecha del Asiento'		,'Entry Date'				,'@D'	   			,''												,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),'dDataBase'						,''		,1,	Chr(135) + Chr(128),''		,'' 		,''			,'N'		,'A'		,'R'		,''			,''			,''					,''				,''						,''			,''		,''			,''			,''		,'S'} )
	aAdd( aSX3, {'AMJ','09','AMJ_CO'		,'C'		,12			,0			,'C.O.'			,'C.P'			,'B.C.'	   		,'Conta Orcamentaria'		,'Centro Presupuestario'	,'Budgetary Center'			,'@!'				,'ExistCpo("AK5") .And. A050VldCO( M->AMJ_CO )'	,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),''								,'AK5'	,1,	Chr(135) + Chr(128),''		,'' 		,''			,'N'		,'A'		,'R'		,''			,''			,''					,''				,''						,''			,''		,''			,'013' 		,''		,'S'} )
	aAdd( aSX3, {'AMJ','10','AMJ_CLASSE'	,'C'		,6			,0			,'Classe Orc.'	,'Classe Orc.'	,'Classe Orc.'	,'Classe Orcamentaria'		,'Classe Orcamentaria'		,'Classe Orcamentaria'		,'@!'				,'ExistCpo("AK6")'								,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''								,'AK6'	,1,	Chr(135) + Chr(128),''		,'S'		,''			,'N'		,'A'		,'R'		,''			,''			,''					,''				,''						,''			,''		,''			,''			,''		,'S'} )
	aAdd( aSX3, {'AMJ','11','AMJ_OPER'		,'C'		,10			,0			,'Operacao'		,'Operacion'	,'Operation'	,'Operacao'					,'Operacion'				,'Operation'				,'@!'				,'ExistCpo("AKF")'								,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''								,'AKF'	,1,	Chr(134) + Chr(192),''		,'' 		,''			,'N'		,'A'		,'R'		,''			,''			,''					,''				,''						,''			,''		,''			,''			,''		,'S'} )
	aAdd( aSX3, {'AMJ','12','AMJ_CC'		,'C'		,9			,0			,'Centro Custo'	,'Centro Costo'	,'Cost Center'	,'Centro de Custo'			,'Centro de Costo'			,'Cost Center'				,'@!'	   			,"Vazio() .Or. ExistCpo('CTT',,1)"				,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''								,'CTT'	,1,	Chr(150) + Chr(192),''		,'' 		,''			,'N'		,'A' 		,'R'		,''			,''			,''					,''				,''						,''			,''		,''			,'004'		,''		,'S'} )
	aAdd( aSX3, {'AMJ','13','AMJ_ITCTB'		,'C'		,9			,0			,'It.Contabil'	,'It.Contable'	,'Acct. Item'	,'Item Contabil'			,'Item Contable'			,'Accounting Item'			,'@!'				,"Vazio() .Or. ExistCpo('CTD',,1)"				,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''								,'CTD'	,1,	Chr(150) + Chr(192),''		,'' 		,''			,'N'		,'A' 		,'R'		,''			,''			,''					,''				,''						,''			,''		,''			,'005'		,''		,'S'} )
	aAdd( aSX3, {'AMJ','14','AMJ_CLVLR'		,'C'		,9			,0			,'Classe Valor'	,'Clase Valor'	,'Value Class'	,'Classe de Valor'			,'Clase de Valor'			,'Value Class'				,'@!'				,"Vazio() .Or. ExistCpo('CTH',,1)"				,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''								,'CTH'	,1,	Chr(150) + Chr(192),''		,'' 		,''			,'N'		,'A' 		,'R'		,''			,''			,''					,''				,''						,''			,''		,''			,'006' 		,''		,'S'} )
	aAdd( aSX3, {'AMJ','15','AMJ_IDREF'		,'C'		,150		,0			,'Chave Ident.'	,'Clave Ident.'	,'Ident.Key'	,'Chave do registro Ident.'	,'Clave del archivo Ident.'	,'Identific.Rec.Key'		,'@S30'				,'.f.'									   		,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''								,''		,1,	Chr(134) + Chr(128),''		,'' 		,''			,'N'		,'V'		,'R' 		,''			,''			,''					,''				,''						,''			,''		,''			,''			,''		,'S'} )
	aAdd( aSX3, {'AMJ','16','AMJ_VALOR1'	,'N'		,12			,2			,'Vlr.Lancto.'	,'Vlr.Lancto.'	,'Entry value'	,'Valor do Lancamento'		,'Valor de Lanzamiento'		,'Entry value'				,'@E 999,999,999.99',''							   					,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),''								,''		,1,	Chr(158) + Chr(128),''		,'' 		,''			,'N'		,'V'		,'R' 		,''			,''			,''					,''				,''						,''			,''		,''			,''			,''		,'S'} )
	aAdd( aSX3, {'AMJ','17','AMJ_VALOR2'	,'N'		,12			,2			,'Vlr.2a Moeda'	,'Vlr.2a Moned'	,'2ndCurrValue'	,'Vlr.do Lacto. 2a Moeda/UM','Vlr.do Lacto. 2a Moneda/U','EntryValue 2ndCurrency/UM','@E 999,999,999.99',''												,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),''								,''		,1,	Chr(158) + Chr(128),''		,'' 		,''			,'N'		,'V'		,'R' 		,''			,''			,''					,''				,''						,''			,''		,''			,''			,''		,'S'} )
	aAdd( aSX3, {'AMJ','18','AMJ_VALOR3'	,'N'		,12			,2			,'Vlr.3a Moeda'	,'Vlr.3a Moned'	,'3rdCurrValue'	,'Vlr.do Lacto. 3a Moeda/UM','Vlr.do Lacto. 3a Moneda/U','EntryValue 3rdCurrency/UM','@E 999,999,999.99',''							   					,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),''								,''		,1,	Chr(158) + Chr(128),''		,'' 		,''			,'N'		,'V'		,'R' 		,''			,''			,''					,''				,''						,''			,''		,''			,''			,''		,'S'} )
	aAdd( aSX3, {'AMJ','19','AMJ_VALOR4'	,'N'		,12			,2			,'Vlr.4a Moeda'	,'Vlr.4a Moned'	,'4thCurrValue'	,'Vlr.do Lacto. 4a Moeda/UM','Vlr.do Lacto. 4a Moneda/U','EntryValue 4thCurrency/UM','@E 999,999,999.99',''							   					,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),''								,''		,1,	Chr(158) + Chr(128),''		,'' 		,''			,'N'		,'V'		,'R' 		,''			,''			,''					,''				,''						,''			,''		,''			,''			,''		,'S'} )
	aAdd( aSX3, {'AMJ','20','AMJ_VALOR5'	,'N'		,12			,2			,'Vlr.5a Moeda'	,'Vlr.5a Moned'	,'5thCurrValue'	,'Vlr.do Lacto. 5a Moeda/UM','Vlr.do Lacto. 5a Moneda/U','EntryValue 5thCurrency/UM','@E 999,999,999.99',''							   					,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),''								,''		,1,	Chr(158) + Chr(128),''		,'' 		,''			,'N'		,'V'		,'R' 		,''			,''			,''					,''				,''						,''			,''		,''			,''			,''		,'S'} )
	aAdd( aSX3, {'AMJ','21','AMJ_TIPO'		,'C'		,1			,0			,'Tipo'			,'Tipo'			,'Type'			,'Tipo do Lancamento'		,'Tipo de Asiento'			,'Entry Type'				,'@!'				,'Pertence("12")'								,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''								,''		,1,	Chr(150) + Chr(65) ,''		,'' 		,''			,'N'		,'V'		,'R'		,''			,''			,'1=Credito;2=Debito','1=Ingreso;2=Gasto','1=Receipt; 2=Expense',''		,''		,''			,''			,''		,'S'} )
	aAdd( aSX3, {'AMJ','22','AMJ_DATPLA'	,'D'		,8			,0			,'Data Planej.'	,'Data Planej.'	,'Data Planej.'	,'Data para Planejamento'	,'Data para Planejamento'	,'Data para Planejamento'	,'@D'				,''										   		,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),'dDataBase'						,''		,1,	Chr(135) + Chr(128),''		,'' 		,''			,'N'		,'A'		,'R'		,''			,''			,''					,''				,''						,''			,''		,''			,''			,''		,'S'} )

//	X3_ARQUIVO	,X3_ORDEM  	,X3_CAMPO  		,X3_TIPO	,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO 		,X3_TITSPA 		,X3_TITENG 		,X3_DESCRIC			   		,X3_DESCSPA					,X3_DESCENG					, X3_PICTURE		,X3_VALID  										,X3_USADO  																																								,X3_RELACAO					   										,X3_F3 	,X3_NIVEL	,X3_RESERV 				,X3_CHECK  	,X3_TRIGGER	,X3_PROPRI 	,X3_BROWSE 	,X3_VISUAL 	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX					,X3_CBOXSPA					,X3_CBOXENG					,X3_PICTVAR	,X3_WHEN	,X3_INIBRW	,X3_GRPSXG 	,X3_FOLDER	,X3_PYME
	aAdd( aSX3, {'AMK','01','AMK_FILIAL'	,'C'		,nTamFilial	,0			,'Filial'		,'Sucursal'		,'Branch'		,'Filial do sistema'		,'Sucursal del sistema'		,'System Branch'			,'@!'				,''												,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),''																	,''		,1			,Chr(128) + Chr(128)	,''			,''			,''			,'N'		,'A'		,'R'		,''			,''			,''							,''							,''							,''			,''			,''																		,'033'		,'','S'} )
	aAdd( aSX3, {'AMK','02','AMK_PROCES'	,'C'		,6			,0			,'Processo'		,'Proceso'		,'Process'		,'Processo do Sistema'		,'Proceso del Sistema'		,'System Process'			,'@!'				,''												,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(144),''																	,''		,1			,Chr(133) + Chr(128)	,''			,''			,''			,'N'		,'A'		,'R'		,''			,''			,''							,''							,''							,''			,''			,''																		,''			,'','S'} )
	aAdd( aSX3, {'AMK','03','AMK_NOMEPR'	,'C'		,60			,0			,'Nome Proces.'	,'Nom. Proces.'	,'Proc.Name'	,'Nome do Processo'			,'Nombre del Proceso'		,'Process Name'				,'@!'				,''												,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'Posicione("AK8",1,xFIlial("AK8")+M->AMK_PROCESS,"AK8->AK8_DESCRI")'	,''		,1			,Chr(134) + Chr(192)	,''			,''			,''			,'N'		,'V'		,'V'		,''			,''			,''							,''							,''							,''			,''			,'Posicione("AK8",1,xFIlial("AK8")+AMK->AMK_PROCESS,"AK8->AK8_DESCRI")'	,''			,'','S'} )
	aAdd( aSX3, {'AMK','04','AMK_ATIVO'		,'C'		,4			,0			,'Uso'			,'Uso'			,'Use'			,'Utilizado'				,'Utilizado'				,'Used'						,'@BMP'				,'.F.'											,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"LBNO"'																,''		,1			,Chr(133) + Chr(128)	,''			,''			,''			,'N'		,'A'		,'R'		,''			,''			,''							,''							,''							,''			,'.F.'		,''																		,''			,'','S'} )
	aAdd( aSX3, {'AMK','05','AMK_SEQ'		,'C'		,2			,0			,'Sequencia'	,'Secuencia'	,'Sequence'		,'Sequencia do Lancto'		,'Secuencia del Asiento'	,'Entry Sequence'			,'@!'				,''												,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),''																	,''		,1			,Chr(135) + Chr(128)	,''			,''			,''			,'N'		,'V'		,'R'		,''			,''			,''							,''							,''							,''			,''			,''																		,''			,'','S'} )
	aAdd( aSX3, {'AMK','06','AMK_CO'		,'C'		,60			,0			,'C.O.'			,'C.P.'			,'B.C.'			,'Conta Orcamentaria'		,'Centro Presupuestario'	,'Budgetary Center'			,'@!'				,'PcoVldForm()'									,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''																	,'AK5001',1			,Chr(134) + Chr(192)	,''			,''			,''			,'S'		,'A'	  	,'R'		,''			,''			,''							,''							,''							,''			,''			,''																		,''			,'','S'} )
	aAdd( aSX3, {'AMK','07','AMK_DATA'		,'C'		,60			,0			,'Data'			,'Fecha'		,'Date'			,'Data do Lancamento'		,'Fecha del Asiento'		,'Entry Date'				,'@!'				,'PcoVldForm()'									,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''																	,''		,1			,Chr(150) + Chr(128)	,''			,''			,''			,'S'		,'A'	  	,'R'		,''			,''			,''							,''							,''							,''			,''			,''																		,''			,'','S'} )
	aAdd( aSX3, {'AMK','08','AMK_DATPLA'	,'C'		,60			,0			,'Dt. Planejam'	,''				,''				,'Data para Planejamento'	,''							,''							,'@!'				,'PcoVldForm()'									,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''																	,''		,1			,Chr(150) + Chr(128)	,''			,''			,''			,'S'		,'A'	   	,'R'		,''			,''			,''							,''							,''							,''			,''			,''																		,''			,'','S'} )
	aAdd( aSX3, {'AMK','09','AMK_CLASSE'	,'C'		,60			,0			,'Classe'		,'Clase'		,'Category'		,'Classe de Valor'			,'Clase de Valor'			,'Value Category'			,'@!'				,'PcoVldForm()'									,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''																	,'AK6001',1			,Chr(150) + Chr(192)	,''			,''			,''			,'S'		,'A'	  	,'R'		,''			,''			,''							,''							,''							,''			,''			,''																		,''			,'','S'} )
	aAdd( aSX3Alter, {'AMK','10','AMK_TIPO'	,'C'		,3			,0			,'Tipo'			,'Tipo'			,'Type'			,'Tipo do Lancamento'		,'Tipo de Asiento'			,'Entry Type'				,'@!'				,'NaoVazio()'										,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),'"1"'																,''		,1			,Chr(135) + Chr(128)	,''			,''			,''			,'S'		,'A'		,'R'		,''			,''			,'"1"=Credito;"2"=Debito'	,'"1"=Ingreso;"2"=Gasto'	,'"1"=Receipt;"2"=Expense'	,''			,''			,'"1"'																	,''			,'','S'} )
	aAdd( aSX3, {'AMK','11','AMK_VALOR1'	,'C'		,60			,2			,'Vlr. Lancto'	,'Vlr. Lancto'	,'Entry Value'	,'Valor do Lancamento'		,'Valor de Lancamiento'		,'Entry Value'				,'@!'				,'PcoVldForm()'									,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''																	,''		,1			,Chr(151) + Chr(128)	,''			,''			,''			,'N'		,'A'	  	,'R'		,''			,''			,''							,''							,''							,''			,''			,''																		,''			,'','S'} )
	aAdd( aSX3, {'AMK','12','AMK_KEYREF'	,'C'		,60			,0			,'Chave Ident.'	,'Clave Ident.'	,'Ident. Key'	,'Chave do Identificador'	,'Clave del Identificador'	,'Identifier Key'			,'@!'				,'PcoVldForm()'									,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''																	,''		,1			,Chr(150) + Chr(192)	,''			,''			,''			,'S'		,'A'	  	,'R'		,''			,''			,''							,''							,''							,''			,''			,''																		,''			,'','S'} )
	aAdd( aSX3, {'AMK','13','AMK_OPER'		,'C'		,60			,0			,'Operacao'		,'Operacion'	,'Operation'	,'Operacao'					,'Operacion'				,'Operation'				,'@!'				,'PCOVldForm()'									,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''																	,'AKF001',1			,Chr(150) + Chr(192)	,''			,''			,''			,'S'		,'A'	  	,'R'		,''			,''			,''							,''							,''							,''			,''			,''																		,''			,'','S'} )
	aAdd( aSX3, {'AMK','14','AMK_ITEM'		,'C'		,2			,0			,'Item'			,'Item'			,'Item'			,'Item de Funcao'			,'Item de Funcion'			,'Function Item'			,'@!'				,''												,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(144),''																	,''		,1			,Chr(134) + Chr(128)	,''			,''			,''			,'S'		,'A'	  	,'R'		,''			,''			,''							,''							,''							,''			,''			,''																		,''			,'','S'} )
	aAdd( aSX3, {'AMK','15','AMK_VALOR2'	,'C'		,60			,0			,'Vlr.Lancto 2'	,'Vlr.Lancto 2'	,'Entry Value2'	,'Vlr Lancto na 2a Moeda/UM','Vlr Lancto na 2a Moneda/U','EntryValue 2ndCurrency/UM','@!'				,'PcoVldForm()'									,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''																	,''		,1			,Chr(150) + Chr(192)	,''			,''			,''			,'S'		,'A'	  	,'R'		,''			,''			,''							,''							,''							,''			,''			,''																		,''			,'','S'} )
	aAdd( aSX3, {'AMK','16','AMK_VALOR3'	,'C'		,60			,0			,'Vlr.Lancto 3'	,'Vlr.Lancto 3'	,'Entry Value3'	,'Vlr.Lancto. 3a Moeda/UM'	,'Vlr.Lancto. 3a Moneda/UM'	,'EntryValue 3rdCurrency/UM','@!'				,'PcoVldForm()'									,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''																	,''		,1			,Chr(150) + Chr(192)	,''			,''			,''			,'S'		,'A'	  	,'R'		,''			,''			,''							,''							,''							,''			,''			,''																		,''			,'','S'} )
	aAdd( aSX3, {'AMK','17','AMK_VALOR4'	,'C'		,60			,0			,'Vlr.Lancto 4'	,'Vlr.Lancto 4'	,'Entry Value4'	,'Vlr.Lancto. 4a Moeda/UM'	,'Vlr.Lancto. 4a Moneda/UM'	,'EntryValue 4thCurrency/UM','@!'				,'PcoVldForm()'									,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''																	,''		,1			,Chr(150) + Chr(192)	,''			,''			,''			,'S'	   	,'A'	  	,'R'		,''			,''			,''							,''							,''							,''			,''			,''																		,''			,'','S'} )
	aAdd( aSX3, {'AMK','18','AMK_VALOR5'	,'C'		,60			,0			,'Vlr.Lancto 5'	,'Vlr.Lancto 5'	,'Entry Value5'	,'Vlr.Lancto 5a Moeda/UM'	,'Vlr.Lancto 5a Moneda/UM'	,'EntryValue 5thCurrency/UM','@!'				,'PcoVldFOrm()'									,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''																	,''		,1			,Chr(150) + Chr(192)	,''			,''			,''			,'S'	  	,'A'	  	,'R'		,''			,''			,''							,''							,''							,''			,''			,''																		,''			,'','S'} )
	aAdd( aSX3, {'AMK','19','AMK_EXEPRE'	,'C'		,60			,0			,'Exec.Previa'	,'Ejec.Previa'	,'Prev. Exec.'	,'Execucao previa'			,'Ejecucion previa'			,'Previous execution'		,'@!'				,'PcoVldFOrm()'									,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''																	,''		,1			,Chr(150) + Chr(192)	,''			,''			,''			,'N'		,'A'		,'R'		,''			,''			,''							,''							,''							,''			,''			,''																		,''			,'','S'} )
	aAdd( aSX3, {'AMK','20','AMK_CC'		,'C'		,60			,0			,'Centro Custo'	,'Centro Costo'	,'Cost Center'	,'Centro de Custo'			,'Centro de Costo'			,'Cost Center'				,'@!'				,'PcoVldForm()'									,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''																	,'CTT001',1			,Chr(132) + Chr(128)	,''			,''			,''			,'S'		,'A'	  	,'R'		,''			,''			,''							,''							,''							,''			,''			,''																		,''			,'','S'} )
	aAdd( aSX3, {'AMK','21','AMK_ITCTB'		,'C'		,60			,0			,'Item Contabi'	,'Item Contab.'	,'Acct. Item'	,'Item Contabil'			,'Item Contable'			,'Accounting Item'			,'@!'				,'PcoVldForm()'									,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''																	,'CTD001',1			,Chr(132) + Chr(128)	,''			,''			,''			,'S'		,'A'	  	,'R'		,''			,''			,''							,''							,''							,''			,''			,''																		,''			,'','S'} )
	aAdd( aSX3, {'AMK','22','AMK_CLVLR'		,'C'		,60			,0			,'Classe Valor'	,'Clase Valor'	,'Value Class'	,'Classe de Valor'			,'Clase de Valor'			,'Value Class'				,'@!'				,'PcoVldForm()'									,Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),''																	,'CTH001',1			,Chr(132) + Chr(128)	,''			,''			,''			,'S'		,'A'		,'R'		,''			,''			,''							,''							,''							,''			,''			,''																		,''			,'','S'} )

	aAdd(aSX3,{"AMQ"		,"01"		,"AMQ_FILIAL"	,"C"		,nTamFilial	,0			,"Filial"		,"Sucursal"		,"Branch"		,"Filial do Sistema"	   		,"Sucursal"						,"Branch of the System"			,"@!"								,""												   				,"€€€€€€€€€€€€€€€"	,""				,""		,1			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		," "			,""				,""			,""			,""			,""			,""			,""			,"033"		,""			,""})
	aAdd(aSX3,{"AMQ"		,"02"		,"AMQ_EVENT"	,"C"		, 6			,0			,"Evento"		,"Evento"		,"Event"		,"Codigo do Evento"				,"Código del Evento"			,"Event Code"		 			,"@!"								,"ExistChav('AMQ')"												,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""				,""		,0			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"€"			,""				,""			,""			,""			,""			,""			,""			,""			,""			,""})
	aAdd(aSX3,{"AMQ"		,"03"		,"AMQ_DESCRI"	,"C"		, 30		,0			,"Descricao"	,"Descripción"	,"Description"	,"Descricao do Evento"			,"Descripción del Evento"		,"Event Description" 			,"@!"								,""				 												,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""				,""		,0			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"€"			,""				,""			,""			,""			,""			,""			,""			,""			,""			,""})

 	alHelpPor := {"Informe a Filial do Sistema"}
	alHelpEng := {"Enter Branch of the System."}
	alHelpSpa := {"Informe la Sucursal del sistema."}
	PutSx1Help("PAMQ_FILIAL",alHelpPor, alHelpEng, alHelpSpa,.T.)

 	alHelpPor := {}
	Aadd(alHelpPor,'Código de Evento da Planilha')
	Aadd(alHelpPor,'Orçamentária.')
	alHelpEng := {'Code of Budgetary worksheet event.'}
	alHelpSpa := {}
	Aadd(alHelpSpa,'Codigo del evento de la planilla')
	Aadd(alHelpSpa,'presupuestaria.')
	PutSx1Help("PAMQ_EVENT",alHelpPor, alHelpEng, alHelpSpa,.T.)

 	alHelpPor := {}
	Aadd(alHelpPor,'Descrição do Evento da Planilha')
	Aadd(alHelpPor,'Orçamentária.')
	alHelpSpa := {}
	Aadd(alHelpSpa,'Descripcion del evento de la planilla')
	Aadd(alHelpSpa,'presupuestaria.')
	alHelpEng := {'Description of budgetary worksheet event.'}
	PutSx1Help("PAMQ_DESCRI",alHelpPor, alHelpEng, alHelpSpa,.T.)
//				X3_ARQUIVO	,X3_ORDEM  	,X3_CAMPO  		,X3_TIPO	,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO 		,X3_TITSPA 			,X3_TITENG 			,X3_DESCRIC			   	,X3_DESCSPA				   		,X3_DESCENG						, X3_PICTURE						,X3_VALID  														,X3_USADO  			,X3_RELACAO					   													,X3_F3 	,X3_NIVEL	,X3_RESERV 	,X3_CHECK  	,X3_TRIGGER	,X3_PROPRI 	,X3_BROWSE 	,X3_VISUAL 	,X3_CONTEXT	,X3_OBRIGAT		,X3_VLDUSER		,X3_CBOX																					,X3_CBOXSPA																				,X3_CBOXENG																			,X3_PICTVAR	,X3_WHEN	,X3_INIBRW	,X3_GRPSXG 	,X3_FOLDER	,X3_PYME
	aAdd(aSX3	,{"AMO"		,"01"		,"AMO_FILIAL"	,"C"		,nTamFilial	,0			,"Filial"		,"Sucursal"			,"Branch"			,"Filial do Sistema"	,"Sucursal"						,"Branch of the System"			,"@!"								,""												   				,"€€€€€€€€€€€€€€€"	,""																				,""		,1			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		," "			,""				,""																							,""																						,""																					,""			,""			,""			,"033"		,""			,"S"})
	aAdd(aSX3	,{"AMO"		,"02"		,"AMO_FASE"		,"C"		, 3			,0			,"Fase"			,"Fase"				,"Phase"			,"Codigo da Fase"		,"Codigo de la Fase"			,"Code Phase"	 				,"@!"								,"ExistChav('AMO')"												,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"GetSx8Num('AMO','AMO_FASE')"													,""		,0			,"þÀ"		,""			,""			,"S"		,"S"		,"V"		,"R"		,"€"			,""				,""																							,""																						,""																					,""			,""			,""			,""			,""			,"S"})
	aAdd(aSX3	,{"AMO"		,"03"		,"AMO_DESCRI"	,"C"		, 30		,0			,"Descricao"	,"Descripción"		,"Description"		,"Descricao da Fase"	,"Descripción de la Fase"		,"Phase Description" 			,"@!"								,""																,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""																				,""		,0			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"€"			,""				,""																							,""																						,""																					,""			,"INCLUI"	,""			,""			,""			,"S"})
	aAdd(aSX3	,{"AMO"		,"04"		,"AMO_CORBRW"	,"C"		, 1			,0			,"Browse"		,"Browse"			,"Browse"			,"Browse"				,"Browse"						,"Browse" 						,"@!"								,""																,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""																				,""		,0			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"€"			,""				,"1=Vermelho;2=Verde;3=Azul;4=Laranja;5=Cinza;6=Marrom;7=Pink;8=Amarelo;9=Preto;A=Branco"	,"1=Rojo;2=Verde;3=Azul;4=Naranja;5=Gris;6=Marrón;7=Rosa;8=Amarillo;9=Negro;A=Blanco"	,"1=Red;2=Green;3=Blue;4=Orange;5=Gray;6=Brown;7=Pink;8=Yellow;9=Black;A=White"		,""			,""			,""			,""			,""			,"S"})
	aAdd(aSX3	,{"AMO"		,"05"		,"AMO_MSG"		,"M"		,10			,0			,"Mens Aviso"	,"Mensaje advert."	,"Warning Message"	,"Mensagem Aviso"	   	,"Mensaje de advertencia"		,"Warning Message"				,"@!"								,""												   				,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""																				,""		,1			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		," "			,""				,""																							,""																						,""																					,""			,""			,""	 		,""			,""			,"S"})
	aAdd(aSX3	,{"AMO"		,"06"		,"AMO_CODMSG"	,"C"		,6			,0			,"Cod. Msg"		,"Cod. Mensaje"		,"Code Message"		,"Codigo da Mensagem"	,"Codigo de la Mensaje"			,"Code Message"		 			,"@!"								,"" 															,"€€€€€€€€€€€€€€€"	,""																				,""		,0			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		," "			,""				,""		   																					,""																						,""																					,""			,""			,""			,""			,""			,"S"})

	alHelpPor := {"Informe a Filial do Sistema."}
	alHelpEng := {"Enter Branch of the System."}
	alHelpSpa := {"Informe la Sucursal del sistema."}
	PutSx1Help("PAMO_FILIAL",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {"Código da fase"}	   					//"AMO_FASE"
	alHelpEng := {"Phase code."}
	alHelpSpa := {"Codigo de la fase."}
	PutSx1Help("PAMO_FASE",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {"Informe a Descrição da fase orçamentária."}  			   		//"AMO_DESCRI"
	alHelpEng := {"Enter the description of budgetary phase"}
	alHelpSpa := {}
	Aadd(alHelpSpa,"Informe la Descripcion de la etapa")
	Aadd(alHelpSpa,"presupuestaria.")
	PutSx1Help("PAMO_DESCRI",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {}	  	//"AMO_CORBRW"
	alHelpEng := {}
	alHelpSpa := {}
	Aadd(alHelpPor,"Selecione uma cor para identificar a")
	Aadd(alHelpPor,"fase orçamentária")
	Aadd(alHelpEng,'Select a color in order to identify the')
	Aadd(alHelpEng,'budgetary phase.')
	Aadd(alHelpSpa,"Selecione un color para identificar la")
	Aadd(alHelpSpa,"etapa presupuestaria.")
	PutSx1Help("PAMO_CORBRW",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {}	//"AMO_MSG"
	alHelpEng := {}
	alHelpSpa := {}
	Aadd(alHelpPor,'Mensagem de aviso padrão quando um')
	Aadd(alHelpPor,'evento não tem permissão de executar,')
	Aadd(alHelpPor,'mas o evento não tem mensagem definida')
	Aadd(alHelpEng,'Standard warning when an event had no')
	Aadd(alHelpEng,'permission to execute, but the event has')
	Aadd(alHelpEng,'no defined message.')
	Aadd(alHelpSpa,'Mensaje de aviso estandar cuando un')
	Aadd(alHelpSpa,'evento no tiene permiso para ejecutar,')
	Aadd(alHelpSpa,'pero el evento no tiene mensaje')
	Aadd(alHelpSpa,'definida.')
	PutSx1Help("PAMO_MSG",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {"Código da mensagem de aviso."}
	alHelpEng := {'Warning message code.'}
	alHelpSpa := {'Codigo del mensaje de aviso.'}
	PutSx1Help("PAMO_CODMSG",alHelpPor, alHelpEng, alHelpSpa,.T.)
//				X3_ARQUIVO	,X3_ORDEM  	,X3_CAMPO  		,X3_TIPO	,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO 		,X3_TITSPA 			,X3_TITENG 			,X3_DESCRIC			   			,X3_DESCSPA				   		,X3_DESCENG					, X3_PICTURE						,X3_VALID  														,X3_USADO  			,X3_RELACAO					   													,X3_F3 	,X3_NIVEL	,X3_RESERV 	,X3_CHECK  	,X3_TRIGGER	,X3_PROPRI 	,X3_BROWSE 	,X3_VISUAL 	,X3_CONTEXT	,X3_OBRIGAT		,X3_VLDUSER		,X3_CBOX		,X3_CBOXSPA		,X3_CBOXENG		,X3_PICTVAR	,X3_WHEN	,X3_INIBRW	,X3_GRPSXG 	,X3_FOLDER	,X3_PYME
	aAdd(aSX3,{"AMR"		,"01"		,"AMR_FILIAL"	,"C"		,nTamFilial	,0			,"Filial"		,"Sucursal"			,"Branch"			,"Filial do Sistema"	   		,"Sucursal"						,"Branch of the System"		,"@!"								,""												   				,"€€€€€€€€€€€€€€€"	,""																				,""		,1			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		," "			,""				,""				,""				,""				,""			,""			,""			,"033"		,""			,""})
	aAdd(aSX3,{"AMR"		,"02"		,"AMR_FASE"		,"C"		, 3			,0			,"Fase"			,"Fase"				,"Phase"			,"Codigo da Fase"				,"Codigo de la Fase"			,"Code Phase" 				,"@!"								,""																,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""																				,""		,0			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"€"			,""				,""				,""				,""				,""			,""			,""			,""			,""			,""})
	aAdd(aSX3,{"AMR"		,"03"		,"AMR_EVENT"	,"C"		, 6			,0			,"Evento"		,"Evento"			,"Event"			,"Codigo do Evento"				,"Codigo del Evento"			,"Code Event" 				,"@!"								,""																,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""																				,"AMQ"	,0			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"€"			,""				,""				,""				,""				,""			,""			,""			,""			,""			,""})
	aAdd(aSX3,{"AMR"		,"04"		,"AMR_DESCRI"	,"C"		, 30		,0			,"Descricao"	,"Descripción"		,"Description"		,"Descricao do evento"			,"Descripción del Evento"		,"Event Description" 		,"@!"								,"" 															,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"POSICIONE('AMQ',1,XFILIAL('AMR')+AMR->AMR_EVENT,'AMQ_DESCRI')"   				,""		,0			,"þÀ"		,""			,""			,"S"		,"S"		,"V"		,"V"		," "			,""				,""				,""				,""				,""			,""			,""			,""			,""			,""})
	aAdd(aSX3,{"AMR"		,"05"		,"AMR_PERMIT"	,"C"		,1			,0			,"Permite ?"	,"Permite ?"		,"Allows ?"			,"Permite ?"					,"Permite ?"					,"Allows ?"		 			,"@!"								,"" 															,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""																				,""		,0			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"€"			,""				,"1=Sim;2=Nao"	,"1=Si;2=No"	,"1=Yes;2=No"	,""			,""			,""			,""			,""			,""})
	aAdd(aSX3,{"AMR"		,"06"		,"AMR_MSG"		,"M"		,10			,0			,"Mens. Aviso"	,"Mensaje advert."	,"Warning Message"	,"Mensagem de Aviso"			,"Mensaje de advertencia"		,"Warning Message" 			,"@!"								,"" 															,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""																				,""		,0			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		," "			,""				,""				,""				,""				,""			,""			,""			,""			,""			,""})
	aAdd(aSX3,{"AMR"		,"07"		,"AMR_CODMSG"	,"C"		,6			,0			,"Cod. Msg"		,"Codigo Mensaje"	,"Code Message"		,"Codigo Mensagem"				,"Codigo de la Mensaje"			,"Code Message"	 			,"@!"								,"" 															,"€€€€€€€€€€€€€€€"	,""																				,""		,0			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		," "			,""				,""				,""				,""				,""			,""			,""			,""			,""			,""})

	alHelpPor := {"Informe a Filial do Sistema."}
	alHelpEng := {"Enter Branch of the System."}
	alHelpSpa := {"Informe la Sucursal del sistema."}
	PutSx1Help("PAMR_FILIAL",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {"Código da fase da Planilha Orçamentária."}	   					//"AMR_FASE"
	alHelpEng := {'Code of Budgetary Worksheet Phase.'}
	alHelpSpa := {}
	Aadd(alHelpSpa,'Codigo de la Etapa de la Planilla')
	Aadd(alHelpSpa,'Presupuestaria. ')
	PutSx1Help("PAMR_FASE",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {"Eventos da Fase da Planilha Orçamentária."}  			//"AMR_EVENT"
	alHelpEng := {'Events of Budgetary Worksheet Phase.'}
	alHelpSpa := {}
	Aadd(alHelpSpa,'Eventos de la Etapa de la Planilla')
	Aadd(alHelpSpa,'Presupuestaria.')
	PutSx1Help("PAMR_EVENT",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {}
	alHelpEng := {}
	alHelpSpa := {}
	Aadd(alHelpPor,'Descrição do evento da fase da planilha')
	Aadd(alHelpPor,'orçamentária.')
	Aadd(alHelpSpa,'Descripcion del evento de la etapa de')
	Aadd(alHelpSpa,'la planilla presupuestaria.')
	Aadd(alHelpEng,'Event description of budgetary worksheet')
	Aadd(alHelpEng,'phase.')
	PutSx1Help("PAMR_DESCRI",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {}	   	//"AMR_PERMIT"
	alHelpEng := {}
	alHelpSpa := {}
	Aadd(alHelpPor,'Define se o evento será ou não executado.')
	Aadd(alHelpPor,'1 = Sim, será executado.')
	Aadd(alHelpPor,'2 = Não, não será executado.')
	Aadd(alHelpSpa,'Define si el evento sera o no ejecutado.')
	Aadd(alHelpSpa,'1 = Si, se ejecutara.')
	Aadd(alHelpSpa,'2 = No, no se ejecutara.')
	Aadd(alHelpEng,'Define whether the event will be or not')
	Aadd(alHelpEng,'run.')
	Aadd(alHelpEng,'1 = Yes, it will be run.')
	Aadd(alHelpEng,'2 = No, it will not be run.')
	PutSx1Help("PAMR_PERMIT",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {"Mensagem de aviso para o evento."}	//"AMR_MSG"
	alHelpEng := {'Warning message for event.'}
	alHelpSpa := {'Mensaje de aviso para el evento.'}
	PutSx1Help("PAMR_MSG",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {"Código da mensagem de aviso do evento."}
	alHelpEng := {'Code of event warning message.'}
	alHelpSpa := {'Codigo del mensaje de aviso del evento.'}
	PutSx1Help("PAMR_CODMSG",alHelpPor, alHelpEng, alHelpSpa,.T.)

    //11/08/2010
	//			X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO	,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO	   	  			,X3_TITSPA	   			,X3_TITENG	   		,X3_DESCRIC					   			,X3_DESCSPA					   			,X3_DESCENG				   				, X3_PICTURE						,X3_VALID								,X3_USADO			,X3_RELACAO												,X3_F3	,X3_NIVEL	,X3_RESERV	,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT		,X3_VLDUSER		,X3_CBOX	,X3_CBOXSPA	,X3_CBOXENG	,X3_PICTVAR	,X3_WHEN					,X3_INIBRW															,X3_GRPSXG	, X3_FOLDER)
	aAdd(aSX3,{"AMT"		,"01"		,"AMT_FILIAL"	,"C"		,nTamFilial	,0			,"Filial"	   	  			,"Sucursal"	   			,"Branch"	  		,"Filial do Sistema"		  			,"Sucursal"					  			,"Branch of the System"					,"@!"								,"" 									,"€€€€€€€€€€€€€€€"	,""														,""		,1			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,""			," "			,""				,""			,""			,""			,""			,""							,"033"																,""			,""})
	aAdd(aSX3,{"AMT"		,"02"		,"AMT_PLANEJ"	,"C"		,15			,0			,"Plan. Planej"	   			,"Plan. Planej"			,"Plan. Planej"		,"Codigo da Planilha de Planejamento"	,"Codigo da Planilha de Planejamento"	,"Codigo da Planilha de Planejamento"	,"@!"								,"" 									,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"ALV->ALV_CODIGO"										,""		,0			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		,"€"			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3,{"AMT"		,"03"		,"AMT_VERSAO"	,"C"		,4			,0			,"Item"			   			,"Item"		   			,"Item"		   		,"Revisao da Plan. de Planejamento"		,"Revisao da Plan. de Planejamento"		,"Revisao da Plan. de Planejamento"		,"@!"								,"" 									,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"_cVerPlan"											,""		,0			,"þÀ"		,""			,""			,"S"		,"N"		,"V"		,"R"		," "			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3,{"AMT"		,"04"		,"AMT_ID"  		,"C"		,8			,0			,"Id de Restricao" 			,"Id de Restricao"		,"Id de Restricao"	,"Codigo do Id de Restricao"			,"Codigo do Id de Restricao"			,"Codigo do Id de Restricao"			,"@!"								,"" 									,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"AM2->AM2_ID"											,""		,0			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		,"€"			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3,{"AMT"		,"05"		,"AMT_DATAI"	,"D"		,8			,0			,"Data Ini."	 			,"Data Ini."			,"Data Ini."		,"Data Inicial da Restricao"			,"Data Inicial da Restricao"			,"Data Inicial da Restricao"			,""									,"" 									,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""	   													,""		,0			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"€"			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3,{"AMT"		,"06"		,"AMT_DATAF"	,"D"		,8			,0			,"Data Fin."	 			,"Data Fin."			,"Data Fin."		,"Data Final da Restricao"		  		,"Data Final da Restricao"				,"Data Final da Restricao"				,""									,"" 									,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""	   													,""		,0			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"€"			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3,{"AMT"		,"07"		,"AMT_MINIMO"	,"N"		,12			,2			,"Valor Minimo"	 			,"Valor Minimo"			,"Valor Minimo"		,"Valor Limite Minimo"	   		  		,"Valor Limite Minimo"	  				,"Valor Limite Minimo"			   		,"@E 999,999,999.99"				,"Positivo(M->AMT_MINIMO)" 				,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""	   													,""		,0			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		," "			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3,{"AMT"		,"08"		,"AMT_MAXIMO"	,"N"		,12			,2			,"Valor Maximo"	 			,"Valor Maximo"			,"Valor Maximo"		,"Valor Limite Maximo"	   		  		,"Valor Limite Maximo"	  				,"Valor Limite Maximo"			   		,"@E 999,999,999.99"				,"Positivo(M->AMT_MAXIMO)" 				,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""	   													,""		,0			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		," "			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
 
	alHelpPor := {"Informe a Filial do Sistema."}
	alHelpEng := {"Enter Branch of the System."}
	alHelpSpa := {"Informe la Sucursal del sistema."}
	PutHelp("PAMT_FILIAL",alHelpPor, alHelpEng, alHelpSpa,.T.)	
     
	//11/08/2010																																																																																																																																							,X3_VLDUSER		,X3_CBOX	,X3_CBOXSPA																	,X3_CBOXENG																	,X3_PICTVAR	,X3_WHEN  					,X3_INIBRW			,X3_GRPSXG	, X3_FOLDER)
	aAdd(aSX3,{"AMU"		,"01"		,"AMU_FILIAL"	,"C"		,nTamFilial	,0				,"Filial"	   	  			,"Sucursal"	   			,"Branch"	  		,"Filial do Sistema"		  			,"Sucursal del Sistema"					,"Branch of the System"					,"@!"			,"" 																,"€€€€€€€€€€€€€€€"	,""											,""		,1			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		," "			,""			   	,""			,""																			,""																			,""			,""							,"033"				,""			,""})	
	aAdd(aSX3,{"AMU"		,"02"		,'AMU_CODPLN'	,"C"		,15			,0				,"Planejamento"	 			,"Planicicafion"		,"Planning"			,"Cod Plan Planejamento"		  		,"Cod Plan Planificacion"				,"Planning Worksheet Code"				,"@!"			,"ExistCpo('ALV',M->AMU_CODPLN,1)" 									,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""	   										,"ALV"	,0			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"€"			,""   			,""			,""																			,""																			,""			,""							,""					,""			,""})
	aAdd(aSX3,{'AMU'		,'03'		,'AMU_ITPLN'	,'C'		,4			,0				,'Item Plan.'				,'Item Plan.'			,'Plan. Item'		,'Item da Plan Planej'					,'Item de la Plan Planej'				,'Planning Worksheet Item'				,'@!'			,''																	,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"  ,''											,''		,0			,"þÀ"		,''			,''			,'S'		,'S'		,'V'		,'R'		,''				,''				,''			,''																			,''																			,''			,''							,''					,''			,''})
	aAdd(aSX3,{"AMU"		,"04"		,"AMU_CODUSR"	,"C"		,6			,0				,"Cod Usuario "	 			,"Cod Usuario "			,"User Code"		,"Codigo do Usuario"	   		  		,"Codigo del Usuario"	  				,"User Code"			   				,"@!" 			,"If(FindFunction('PCOA107'),PCO107NAME(),UsrExist(M->AMU_CODUSR))"	,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""	   										,"US2"	,0			,"þÀ"		,""			,"S"		,"S"		,"S"		,"A"		,"R"		,"€"			,""				,""			,""																			,""																			,""			,""							,""					,""			,""})
	aAdd(aSX3,{"AMU"		,"05"		,"AMU_NOMUSR"	,"C"		,30			,0				,"Usuario"	 		   		,"Usuario"				,"User"	 			,"Nome do Usuario"	   		 	 		,"Nombre del Usuario"	  		   		,"User Name"				   			,"@!"	  		,"" 	 															,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""	   										,""		,0			,"þÀ"		,""			,""			,"S"		,"N"		,"V"		,"R"		," "			,""			   	,""			,""																			,""																			,""			,""							,""					,""			,""})     

	alHelpPor := {"Informe a Filial do Sistema."}
	alHelpEng := {"Enter Branch of the System."}
	alHelpSpa := {"Informe la Sucursal del sistema."}
	PutHelp("PAMU_FILIAL",alHelpPor, alHelpEng, alHelpSpa,.T.)
	
	alHelpPor := {}
	alHelpEng := {'Enter Planning Worksheet code'}
	alHelpSpa := {}
	Aadd(alHelpPor,'Informe o código da planilha de')
	Aadd(alHelpPor,'planejamento')
	Aadd(alHelpSpa,'Informe el codigo de Planilla de')
	Aadd(alHelpSpa,'Planificacion')
	PutHelp("PAMU_CODPLN",alHelpPor, alHelpEng, alHelpSpa,.T.)
	
	alHelpPor := {}
	alHelpEng := {}
	alHelpSpa := {}
	Aadd(alHelpPor,'Informe o código do Usuário que terá')
	Aadd(alHelpPor,'acesso para fazer manutenção na Planilha')
	Aadd(alHelpPor,'de Planejamento.')
	Aadd(alHelpSpa,'Informe ol codigo del Usuário que tendra')
	Aadd(alHelpSpa,'acceso para realizar mantenimiento em la')
	Aadd(alHelpSpa,'Planilla de Planificacion.')
	Aadd(alHelpEng,'Enter the code of User that has access')
	Aadd(alHelpEng,'to perform the Planning Worksheet')
	Aadd(alHelpEng,'maintenance.')
	PutHelp("PAMU_CODUSR",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {}
	alHelpEng := {'Sequential Number of Planning Control.'}
	alHelpSpa := {}
	Aadd(alHelpPor,'Numero sequencial do Controle do')
	Aadd(alHelpPor,'Planejamento.')
	Aadd(alHelpSpa,'Numero Secuencial de Control de')
	Aadd(alHelpSpa,'Planificacion.')
	PutHelp("PAMU_ITPLN",alHelpPor, alHelpEng, alHelpSpa,.T.)
	
	alHelpPor := {}
	alHelpEng := {}
	alHelpSpa := {}
	Aadd(alHelpPor,'Informe o Nome do Usuário que terá')
	Aadd(alHelpPor,'acesso para fazer manutenção da')
	Aadd(alHelpPor,'Planilha de Planejamento.')
	Aadd(alHelpSpa,'Informe el Nombre del Usuario que')
	Aadd(alHelpSpa,'tendra acceso para realizar')
	Aadd(alHelpSpa,'mantenimiento en la Planilla de')
	Aadd(alHelpSpa,'Planificacion.')
	Aadd(alHelpEng,'Enter the name of User that has access')
	Aadd(alHelpEng,'to perform the Planning Whorksheet')
	Aadd(alHelpEng,'maintenance.')
	PutHelp("PAMU_NOMUSR",alHelpPor, alHelpEng, alHelpSpa,.T.)

	aAdd(aSX3,{"ALV"		,"01"		,"ALV_FILIAL"	,"C"		,nTamFilial	,0				,"Filial"	   	  			,"Sucursal"	   			,"Branch"	  		,"Filial do Sistema"		  			,"Sucursal"					  			,"Branch of the System"					,"@!"			,"" 													,"€€€€€€€€€€€€€€€"	,""														,""		,1			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,""			," "			,""			   	,""																	,""																			,""																			,""			,""							,"033"				,""			,"",{{"Filial do Sistema"},{"Sucursal del sistema"},{"Branch of the System"}} })
	aAdd(aSX3,{"ALV"		,"02"		,"ALV_CODIGO"	,"C"		,15			,0				,"Codigo"		 			,"Codigo"				,"Code"				,"Codigo Planilha Planejamento."		,"Codigo Planilla Planificacion."		,"Planning Worksheet Code"				,"@!"			,"ExistChav('ALV')"				 						,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""	   													,""		,0			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"€"			,""   			,""																	,""																			,""																			,""			,""							,""					,""			,"",{{"Codigo da Planilha de Planejamento."},{"Codigo de la Planilla de Planificacion."},{"Planning Worksheet Code."}} })
	aAdd(aSX3,{"ALV"		,"03"		,"ALV_VERSAO"	,"C"		,4			,0				,"Versao"			   		,"Version"		   		,"Version"	   		,"Versao da Planilha"					,"Version de la Planificacion"			,"Planning Worksheet Version"			,"@!"			,""						 								,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"StrZero(1,Len(ALV->ALV_VERSAO))"						,""		,0			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"€"			,""				,""																	,""																			,""																			,""			,""							,""					,""			,""})
	aAdd(aSX3,{"ALV"		,"04"		,"ALV_VERREV"	,"C"		,4			,0				,"Cod.Revisao"			   	,"Cod.Revisao"		   	,"Cod.Revisao"	   	,"Cod.Versao da Revisao"				,"Cod.Versao da Revisao"		   		,"Cod.Versao da Revisao"				,"@!"			,""						 								,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""														,""		,0			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		," "			,""				,""																	,""																			,""																			,""			,""							,""					,""			,""})
	aAdd(aSX3,{"ALV"		,"05"		,"ALV_DESCRI"	,"C"		,80			,0				,"Descricao"				,"Descricao"			,"Descricao"		,"Descricao da Plan. Planej"			,"Descricao da Plan. Planej"			,"Descricao da Plan. Planej" 			,"@!"			,"" 													,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""														,""		,0			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		," "			,""				,""																	,""																			,""																			,""			,""							,""					,""			,"",{{"Descrição da Planilha de planejamento."},{"Descripcion de la Planilla de planificacion."},{"Planing Worksheet Description."}} })
	aAdd(aSX3,{"ALV"		,"06"		,"ALV_TPPERI"	,"C"		,1			,0				,"Tp.Periodos"				,"Tp.Periodos"			,"T.Periodos"		,"Tipo de Periodos Planilha"			,"Tipo de Periodos Planilha"			,"Tipo de Periodos Planilha" 			,"@!"			,"" 													,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""														,""		,0			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		,"€"			,""				,"1=Semanal;2=Quinzenal;3=Mensal;4=Bimestral;5=Semestral;6=Anual"	,"1=Semanal;2=Quinzenal;3=Mensal;4=Bimestral;5=Semestral;6=Anual"			,"1=Semanal;2=Quinzenal;3=Mensal;4=Bimestral;5=Semestral;6=Anual"			,""			,""							,""					,""			,""})
	aAdd(aSX3,{"ALV"		,"07"		,"ALV_INIPER"	,"D"		,8			,0				,"Ini.Periodos"				,"Ini.Periodos"			,"Ini.Periodos"		,"Inicio dos Periodos"					,"Inicio dos Periodos"					,"Inicio dos Periodos"		 			,"@!"			,"" 													,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""														,""		,0			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"€"			,""				,""																	,""																			,""																			,""			,""							,""					,""			,""})
	aAdd(aSX3,{"ALV"		,"08"		,"ALV_FIMPER"	,"D"		,8			,0				,"Fin.Periodos"				,"Fin.Periodos"			,"Fin.Periodos"		,"Final dos Periodos"					,"Final dos Periodos"					,"Final dos Periodos"		 			,"@!"			,"M->ALV_FIMPER > M->ALV_INIPER"						,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""														,""		,0			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"€"			,""				,""																	,""																			,""																			,""			,""							,""					,""			,""})
	aAdd(aSX3,{"ALV"		,"09"		,"ALV_STATUS"	,"C"		,1			,0				,"Ctrl.Revisao"				,"Ctrl.Revisao"			,"Ctrl.Revisao"		,"Tipo de Revisao"						,"Tipo de Revisao"						,"Tipo de Revisao"			 			,"@!"			,"" 													,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""														,""		,0			,"þÀ"		,""			,""			,"S"		,"S"		,"V"		,"R"		," "			,""				,""																	,""																			,""																			,""			,""							,""					,""			,""})
	aAdd(aSX3,{"ALV"		,"10"		,"ALV_MEMO"		,"M"		,80			,0				,"Memo"						,"Memo"					,"Memo"				,"Memo"									,"Memo"									,"Memo"			 						,"@!"			,"" 													,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""														,""		,0			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		," "			,""				,""																	,""																			,""																			,""			,""							,""					,""			,""})

	//02/09/2010
	aAdd(aSX3,{"ALV"		,"11"		,"ALV_CTRUSR"	,"C"		,1			,0				,"Ctrl.Usuario"	   			,"Ctrl.Usuario"			,"Ctrl.Usuario"		,"Controle de Usuario"		  			,"Controle de Usuario"		  			,"Controle de Usuario"					,"@!"			,"PERTENCE('12')" 										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""														,""		,1			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		," "			,""				,"1=Habilitado;2=Desabilitado"										,"Habilitado;2=Deshabilitado"												,"1=Activated;2=Inactivated"												,""			,""							,""					,""			,"" })	
	aAdd(aSX3,{"ALV"		,"12"		,"ALV_CFGPLN"	,"C"		,3			,0				,"Cod. Conf."  	  			,"Cod. Conf."  			,"Cod. Conf."	 	,"Código da Configuração"	  			,"Código da Configuração"	  			,"Código da Configuração"				,"@!"			,"" 													,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""														,"AMB"	,1			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		,""				,""				,""																	,""																			,""																			,""			,""							,""					,""			,"",{{"Configuração do planejamento orçamentário"},{"Configuracion de la planificacion presupuestal."},{"Budgetary Planning Configuration"}} })
  	// Controle de fase do planejamento ainda não esta disponivel.
 	aAdd(aSX3,{"ALV"		,"13"		,"ALV_FASE"	 	,"C"		,3			,0				,"Fase da Plan"				,"Fase da Plan"			,"Fase da Plan"		,"Fase da Plan"					  		,"Fase da Plan"					  		,"Fase da Plan"							,"@!"			,"" 													,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""														,"AMG"	,1			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		," "			,""				,""																	,""																			,""																			,""			,""							,""					,""			,"",{{"Código da fase da planilha"},{"Codigo de la fase de la planilla"},{"Worksheet Phase Code"}} })


	alHelpPor := {}
	Aadd(alHelpPor,"Indica se o controle de usuários esta")
	Aadd(alHelpPor,"habilitado ou desabilitado. O Controle")
	Aadd(alHelpPor,"de usuários permite que os usuários da")
	Aadd(alHelpPor,"planilha visualize e altere apenas o quev")
	Aadd(alHelpPor,"ele tem acesso. Está será uma")
	Aadd(alHelpPor,"funcionalidade da Planilha Orçamentaria.")

	alHelpSpa := {}
	Aadd(alHelpSpa,"Indica si el control de usuarios esta")
	Aadd(alHelpSpa,"habilitado o deshabilitado. El Control")
	Aadd(alHelpSpa,"de usuarios permite que los usuarios de")
	Aadd(alHelpSpa,"la planilla visualicen y modifiquen")
	Aadd(alHelpSpa,"solamente lo que ellos tiene acceso.")
	Aadd(alHelpSpa,"Esta sera una funcionalidad de la")
	Aadd(alHelpSpa,"Planilla Presupuestaria.")

	alHelpEng := {}
	Aadd(alHelpEng,"Indication whether user control is")
	Aadd(alHelpEng,"enabled or disabled. User Control allows")
	Aadd(alHelpEng,"users of the worksheet to view and")
	Aadd(alHelpEng,"change only what he access. This will be")
	Aadd(alHelpEng,"a functionality of Budget Worksheet.")
	PutHelp('PALV_CTRUSR',alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {}
	Aadd(alHelpPor,"Data final dos periodos utlizados na")
	Aadd(alHelpPor,"elaboração do Planejamento.")

	alHelpSpa := {}
	Aadd(alHelpSpa,"Fecha final de los periodos utlizados en")
	Aadd(alHelpSpa,"la elaboracion de la Planificacion.")

	alHelpEng := {}
	Aadd(alHelpEng,"Final date of periods used in Planning")
	Aadd(alHelpEng,"elaboration.")
	PutHelp('PALV_FIMPER',alHelpPor, alHelpEng, alHelpSpa,.T.)


	alHelpPor := {}
	Aadd(alHelpPor,"Data inicial dos periodos utlizados na")
	Aadd(alHelpPor,"elaboração do Planejamento.")

	alHelpSpa := {}
	Aadd(alHelpSpa,"Fecha inicial de los periodos utlizados")
	Aadd(alHelpSpa,"en la elaboracion de la Planificacion.")

	alHelpEng := {}
	Aadd(alHelpEng,"Initial date of periods used in Planning")
	Aadd(alHelpEng,"elaboration.")
	PutHelp('PALV_INIPER',alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {}
	Aadd(alHelpPor,"Observações / complemento da planilha")
	Aadd(alHelpPor,"de Planejamento.")

	alHelpSpa := {}
	Aadd(alHelpSpa,"Observaciones / complemento de la")
	Aadd(alHelpSpa,"planilla de Planificacion.")

	alHelpEng := {}
	Aadd(alHelpEng,"Observations/complement of Planning")
	Aadd(alHelpEng,"worksheet.")
	PutHelp('PALV_MEMO',alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {}
	Aadd(alHelpPor,"Tipo de Periodo que será utilizado na")
	Aadd(alHelpPor,"planilha de planejamento para composição")
	Aadd(alHelpPor," do orçamento.")

	alHelpSpa := {}
	Aadd(alHelpSpa,"Tipo de Periodo que se utilizara en la")
	Aadd(alHelpSpa,"planilla de planificacion para")
	Aadd(alHelpSpa,"composicion del presupuesto.")

	alHelpEng := {}
	Aadd(alHelpEng,"Type of Period that will be used in")
	Aadd(alHelpEng,"planning worksheet for budget")
	Aadd(alHelpEng,"composition.")
	PutHelp('PALV_TPPERI',alHelpPor, alHelpEng, alHelpSpa,.T.)

	//			X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO	,X3_TAMANHO		,X3_DECIMAL	,X3_TITULO	   	  			,X3_TITSPA	   			,X3_TITENG	   		,X3_DESCRIC					   			,X3_DESCSPA					   			,X3_DESCENG				   				, X3_PICTURE	,X3_VALID								,X3_USADO			,X3_RELACAO																				,X3_F3	,X3_NIVEL	,X3_RESERV	,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT		,X3_VLDUSER			,X3_CBOX	,X3_CBOXSPA	,X3_CBOXENG	,X3_PICTVAR	,X3_WHEN					,X3_INIBRW						,X3_GRPSXG	, X3_FOLDER)
	aAdd(aSX3,{"AMG"		,"01"		,"AMG_FILIAL"	,"C"		,nTamFilial		,0			,"Filial"	  				,"Sucursal"   			,"Branch"	  		,"Filial do Sistema" 					,"Sucursal del sistema"					,"Branch of the System"					,"@!"			,""										,"€€€€€€€€€€€€€€€"	,""							 						   									,""		,1			,"þÀ"		,""			,""			,"S"		,"N"		,""			,""			,""				,""			   		,""			,""	 		,""			,""			,"" 						,"033"							,""			,""})
	aAdd(aSX3,{"AMG"		,"02"		,"AMG_COD"		,"C"		,3		   		,0			,"Codigo"	  				,"Codigo"				,"Codigo"	  		,"Codigo"			 					,"Codigo"								,"Codigo"								,"@!"			,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"GETSX8NUM('AMG','AMG_COD')"						   									,""		,1			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"Ç"			,"ExistChav('AMG')"	,""			,""			,""			,""			,"!PCOEdiFase()"			,""								,""			,""})
	aAdd(aSX3,{"AMG"		,"03"		,"AMG_DESCRI"	,"C"		,30		   		,0			,"Descricao" 				,"Descricao"  			,"Descricao"  		,"Descricao"		 					,"Descricao"							,"Descricao"							,"@!"			,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""							 						  									,""		,1			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"Ç"			,""					,""			,""			,""			,""			,""							,""								,""			,""})
	aAdd(aSX3,{"AMG"		,"04"		,"AMG_CORBRW"	,"C"		,1		   		,0			,"Browse"	  				,"Browse"				,"Browse"	  		,"Browse"			 					,"Browse"								,"Browse"								,"@!"			,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""							 						 									,""		,1			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"Ç"			,""					,"1=Vermelho;2=Verde;3=Azul;4=Laranja;5=Cinza;6=Marrom;7=Pink;8=Amarelo;9=Preto;A=Branco","","","","",""	,""			,""})
	aAdd(aSX3,{"AMG"		,"05"		,"AMG_CODMEM"	,"C"		,6		   		,0			,"Cod Memo"   				,"Cod Memo"   			,"Cod Memo"   		,"Codigo do Memo"	 					,"Codigo do Memo"						,"Codigo do Memo"						,"@!"			,""										,"€€€€€€€€€€€€€€€"	,""							 						   									,""		,1			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		," "			,""					,""			,""			,""			,""			,""							,""								,""			,""})
	aAdd(aSX3,{"AMG"		,"06"		,"AMG_MSG"		,"M"		,10		   		,0			,"Mens Aviso"				,"Mens Aviso" 			,"Mens Aviso" 		,"Mensagem Aviso"	 					,"Mensagem Aviso"  						,"Mensagem Aviso"						,""  			,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"IF(!INCLUI,MSMM(AMG->AMG_CODMEM),'')"				  									,""		,1			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		," "			,""					,""			,""			,""			,""			,""							,""								,""			,""})

	alHelpPor := {"Informe a Filial do Sistema."}
	alHelpEng := {"Enter Branch of the System."}
	alHelpSpa := {"Informe la Sucursal del sistema."}
	PutHelp("PAMG_FILIAL",alHelpPor, alHelpEng, alHelpSpa,.T.)
	
	alHelpPor := {}
	alHelpEng := {'Enter code of budgetary planning phase.'}
	alHelpSpa := {}
	Aadd(alHelpPor,'Informe o código da fase de planejamento')
	Aadd(alHelpPor,'orçamentário')
	Aadd(alHelpSpa,'Informe el codigo de la etapa de la')
	Aadd(alHelpSpa,'planificacion presupostaria.')
	PutHelp("PAMG_COD",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {}
	alHelpEng := {}
	alHelpSpa := {}
	Aadd(alHelpPor,'Informe a descrição da fase do')
	Aadd(alHelpPor,'planejamento orçamentário.')
	Aadd(alHelpSpa,'Informe la descripcion de la etapa de la')
	Aadd(alHelpSpa,'planificacion presupostaria.')
	Aadd(alHelpEng,'Enter description of budgetary planning')
	Aadd(alHelpEng,'phase.')
	PutHelp("PAMG_DESCRI",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {'Informe a cor do browse.'}
	alHelpEng := {'Enter browse color.'}
	alHelpSpa := {'Informe el color del browser.'}
	PutHelp("PAMG_CORBRW",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {}
	alHelpEng := {'Code of memo field of warning.'}
	alHelpSpa := {}    
	Aadd(alHelpPor,'Código do campo memo da mensagem de')
	Aadd(alHelpPor,'aviso.')
	Aadd(alHelpSpa,'Codigo del campo memo del mensaje de')
	Aadd(alHelpSpa,'aviso.')
	PutHelp("PAMG_CODMEM",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {'Informe a mensagem de aviso.'}
	alHelpEng := {'Enter warning.'}
	alHelpSpa := {'Informe la mensaje de aviso.'}
	PutHelp("PAMG_MSG",alHelpPor, alHelpEng, alHelpSpa,.T.)

	aAdd(aSX3,{"AMH"		,"01"		,"AMH_FILIAL"	,"C"		,nTamFilial		,0 			,"Filial"	   				,"Sucursal"    			,"Branch"	  		,"Filial do Sistema"   					,"Sucursal del sistema"					,"Branch of the System"					,"@!"			,""										,"€€€€€€€€€€€€€€€"	,""							 						   									,""		,1 			,"þÀ"		,""			,""			,"S"		,"N"		,""			,""			," "			,""					,""			,""		 	,""			,""			,"" 						,"033" 							,""			,""})
	aAdd(aSX3,{"AMH"		,"02"		,"AMH_CODFAS"	,"C"		,3				,0 			,"Cod Fase"	  				,"Cod Fase"	  			,"Cod Fase"	   		,"Codigo da Fase"      					,"Codigo da Fase"	  					,"Codigo da Fase"						,"@!"			,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"IF(!INCLUI,AMH->AMH_CODFAS,'')" 						  								,""		,1			,"þÀ"		,""			,""			,"S"		,"S"		,"V"		,"R"		,"Ç"			,""					,""			,""			,""			,""			,""							,"IF(!INCLUI,AMH->AMH_COD,)"	,""			,""})
	aAdd(aSX3,{"AMH"		,"03"		,"AMH_CODEVT"	,"C"		,4		   		,0 			,"Cod Evento"  				,"Cod Evento" 			,"Cod Evento"  		,"Codigo Evento"       					,"Codigo Evento" 	  					,"Codigo Evento"						,"@!"			,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""																						,"AMI" 	,1			,"þÀ"		,""			,"S"		,"S"		,"S"		,"A"		,"R"		,"Ç"			,""					,""			,""			,""			,""			,"PCO6VldEdi()"				,""								,""			,""})
	aAdd(aSX3,{"AMH"		,"04"		,"AMH_DESC"		,"C"		,60		   		,0 			,"Desc. Evento" 			,"Desc. Evento"			,"Desc. Evento" 	,"Descricao do Evento" 					,"Descricao do Evento" 					,"Descricao do Evento" 					,"@!"			,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"IF(!INCLUI,POSICIONE('AMI',1,AMH->AMH_FILIAL+AMH->AMH_CODEVT,'AMI_DESCRI'),'')"		,"" 	,1 			,"þÀ"		,""			,""			,"S"		,"S"		,"V"		,"V"		," "			,""					,""			,""			,""			,""			,""							,""								,""			,""})
	aAdd(aSX3,{"AMH"		,"05"		,"AMH_PERMIT"	,"C"		,1		   		,0 			,"Permite?"    				,"Permite?"	   			,"Permite?"    		,"Permite?"	 	       					,"Permite?" 	  		  				,"Permite?"								,"@!"			,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""																						,"" 	,1 			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"Ç"			,""					,"1=Sim;2=Nao",""		,""			,""			,""							,""								,""			,""})
	aAdd(aSX3,{"AMH"		,"06"		,"AMH_CODMEM"	,"C"		,6		   		,0			,"Cod Memo"    				,"Cod Memo"	  			,"Cod Memo"    		,"Codigo do campo Memo"					,"Codigo do campo Memo"					,"Codigo do campo Memo"					,"@!"			,""										,"€€€€€€€€€€€€€€€"	,""																						,"" 	,1			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		," "			,""					,""			,""			,""			,""			,""							,""								,""			,""})
	aAdd(aSX3,{"AMH"		,"07"		,"AMH_MSG"		,"M"		,10		   		,0 			,"Mens Aviso"  				,"Mens Aviso" 			,"Mens Aviso"  		,"Mensagem Aviso"	   					,"Mensagem Aviso"	  					,"Mensagem Aviso"						,""  			,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"IF(!INCLUI,MSMM(AMH->AMH_CODMEM),'')"													,"" 	,1			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		," "			,""		   			,""			,""			,""			,""			,""							,""								,""			,""})

	aAdd(aSX3Alter,{"AMH"		,"01"		,"AMH_FILIAL"	,"C"		,nTamFilial		,0 			,"Filial"	   				,"Sucursal"    			,"Branch"	  		,"Filial do Sistema"   					,"Sucursal del sistema"					,"Branch of the System"					,"@!"			,""										,"€€€€€€€€€€€€€€€"	,""							 						   									,""		,1 			,"þÀ"		,""			,""			,"S"		,"N"		,""			,""			," "			,""					,""			,""		 	,""			,""			,"" 						,"033" 							,""			,""})
	aAdd(aSX3Alter,{"AMH"		,"02"		,"AMH_CODFAS"	,"C"		,3				,0 			,"Cod Fase"	  				,"Cod Fase"	  			,"Cod Fase"	   		,"Codigo da Fase"      					,"Codigo da Fase"	  					,"Codigo da Fase"						,"@!"			,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"IF(!INCLUI,AMH->AMH_CODFAS,'')" 						  								,""		,1			,"þÀ"		,""			,""			,"S"		,"S"		,"V"		,"R"		,"Ç"			,""					,""			,""			,""			,""			,""							,"IF(!INCLUI,AMH->AMH_COD,)"	,""			,""})
	aAdd(aSX3Alter,{"AMH"		,"03"		,"AMH_CODEVT"	,"C"		,4		   		,0 			,"Cod Evento"  				,"Cod Evento" 			,"Cod Evento"  		,"Codigo Evento"       					,"Codigo Evento" 	  					,"Codigo Evento"						,"@!"			,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""																						,"AMI" 	,1			,"þÀ"		,""			,"S"		,"S"		,"S"		,"A"		,"R"		,"Ç"			,""					,""			,""			,""			,""			,"PCO6VldEdi()"				,""								,""			,""})
	aAdd(aSX3Alter,{"AMH"		,"04"		,"AMH_DESC"		,"C"		,60		   		,0 			,"Desc. Evento" 			,"Desc. Evento"			,"Desc. Evento" 	,"Descricao do Evento" 					,"Descricao do Evento" 					,"Descricao do Evento" 					,"@!"			,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"IF(!INCLUI,POSICIONE('AMI',1,AMH->AMH_FILIAL+AMH->AMH_CODEVT,'AMI_DESCRI'),'')"		,"" 	,1 			,"þÀ"		,""			,""			,"S"		,"S"		,"V"		,"V"		," "			,""					,""			,""			,""			,""			,""							,""								,""			,""})
	aAdd(aSX3Alter,{"AMH"		,"05"		,"AMH_PERMIT"	,"C"		,1		   		,0 			,"Permite?"    				,"Permite?"	   			,"Permite?"    		,"Permite?"	 	       					,"Permite?" 	  		  				,"Permite?"								,"@!"			,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""																						,"" 	,1 			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"Ç"			,""					,"1=Sim;2=Nao",""		,""			,""			,""							,""								,""			,""})
	aAdd(aSX3Alter,{"AMH"		,"06"		,"AMH_CODMEM"	,"C"		,6		   		,0			,"Cod Memo"    				,"Cod Memo"	  			,"Cod Memo"    		,"Codigo do campo Memo"					,"Codigo do campo Memo"					,"Codigo do campo Memo"					,"@!"			,""										,"€€€€€€€€€€€€€€€"	,""																						,"" 	,1			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		," "			,""					,""			,""			,""			,""			,""							,""								,""			,""})
	aAdd(aSX3Alter,{"AMH"		,"07"		,"AMH_MSG"		,"M"		,10		   		,0 			,"Mens Aviso"  				,"Mens Aviso" 			,"Mens Aviso"  		,"Mensagem Aviso"	   					,"Mensagem Aviso"	  					,"Mensagem Aviso"						,""  			,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"IF(!INCLUI,MSMM(AMH->AMH_CODMEM),'')"													,"" 	,1			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		," "			,""		   			,""			,""			,""			,""			,""							,""								,""			,""})
	
 	
 	
	aAdd(aSX3,{"AMI"		,"01"		,"AMI_FILIAL"	,"C"		,nTamFilial		,0 			,"Filial"	   				,"Sucursal"    			,"Branch"	   		,"Filial do Sistema"  					 ,"Sucursal del sistema" 				 ,"Branch of the System"				,"@!"			,""										,"€€€€€€€€€€€€€€€"	,""							 	 														,""		,1			,"þÀ"		,""			,""			,"S"		,"N"		,""			,""			," "			,""					,""			,""			,""			,""			,"" 						,"033" 							,""			,""})
	aAdd(aSX3,{"AMI"		,"02"		,"AMI_CODEVT"	,"C"		,4		   		,0 			,"Cod Evento"  				,"Cod Evento" 			,"Cod Evento"  		,"Codigo do Evento"   					 ,"Codigo do Evento"	 				 ,"Codigo do Evento"	   				,"@!"			,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"GETSX8NUM('AMI','AMI_CODEVT')" 														,""		,1			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"Ç"			,"ExistChav('AMI')"	,""	  		,""			,""			,""			,"!PCOEdiAcao()"			,""								,""			,""})
	aAdd(aSX3,{"AMI"		,"03"		,"AMI_DESCRI"	,"C"		,80		  		,0 			,"Descricao"  				,"Descricao"   			,"Descricao"   		,"Descricao" 		  					 ,"Descricao"			 				 ,"Descricao"			   				,"@!"			,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"" 																					,""		,1 			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"Ç"			,""					,""			,""			,""			,""			,"!PCOEdiAcao()"			,""								,""			,""})


	aAdd( aSX3, {'AMW','01','AMW_FILIAL','C',nTamFilial,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','@!','',"€€€€€€€€€€€€€€€",'','',1,"þÀ",'','','','N','','','','','','','','','','','033','','S'} )
	aAdd( aSX3, {'AMW','02','AMW_CODIGO','C',6,0,'Codigo','Codigo','Code','Codigo Regra','Codigo Regla','Rule Code','@!','ExistChav("AMW")',"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá",'','',1,	"þÀ",'','','','S','A','R','','','','','','','','','','','S'} )
	aAdd( aSX3, {'AMW','03','AMW_DESCR','C',40,0,'Descricao','Descripcion','Description','Descricao','Descripcion','Description','@!','',"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá",'','',1,	"þÀ",'','','','S','A','R','','','','','','','','','','','S'} )

	aAdd( aSX3, {'AMZ','01','AMZ_FILIAL','C',nTamFilial,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','@!','', "€€€€€€€€€€€€€€€",'','',1,"þÀ",'','','','N','','','','','','','','','','','033','','S'} )
	aAdd( aSX3, {'AMZ','02','AMZ_CODIGO','C',6,0,'Codigo','Codigo','Code','Codigo da Regra','Codigo de la Regla','Rule Code','@!','',"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá",'','',1,	"þÀ",'','','','N','A','R','','','','','','','','','','','S'} )
	aAdd( aSX3, {'AMZ','03','AMZ_ITEM'  ,'C',6,0,'Item','Item','Item','Item da Regra','Item de la Regla','Rule Item','@!','',"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá",'','',1,	"þÀ",'','','','N','A','R','','','','','','','','','','','S'} )
	aAdd( aSX3, {'AMZ','04','AMZ_CLASSE','C',6,0,'Classe Orcam','Clase Presup','Budg.Class','Classe Orcamentaria','Clase Presupuestaria','Budgetary Class','@!','ExistCpo("AK6")', "€€€€€€€€€€€€€€°",'','AK6',1,"ƒ€",'','','','N','A','R','','','','','','','','','','','S'} )
	aAdd( aSX3, {'AMZ','05','AMZ_OPER','C',10,0,'Operacao','Operacion','Operation','Operacao','Operacion','Operation','@!','ExistCpo("AKF")',"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá",'','AKF',1,	"þÀ",'','','','N','A','R','','','','','','','','','','','S'} )
	aAdd( aSX3, {'AMZ','06','AMZ_CC','C',9,0,'Centro Custo','Centro Costo','Cost Center','Centro de Custo','Centro de Costo','Cost Center','@!','ExistCpo("CTT")',"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá",'','CTT',1,"þÀ",'','','','N','A','R','','','','','','','','','004','','S'} )
	aAdd( aSX3, {'AMZ','07','AMZ_ITCTB','C',9,0,'Item Contab.','Item Contab.','Acct.Item','Item Contabil','Item Contabil','Accounting Item','@!','ExistCpo("CTD")',"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá",'','CTD',1,	"þÀ",'','','','N','A','R','','','','','','','','','005','','S'} )
	aAdd( aSX3, {'AMZ','08','AMZ_CLVLR','C',9,0,'Classe Valor','Clase Valor','Value Catg.','Classe de Valor','Clase de Valor','Value Category','@!','ExistCpo("CTH")', "ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá",'','CTH',1,"þÀ",'','','','N','A','R','','','','','','','','','006','','S'} )
	aAdd( aSX3, {'AMZ','09','AMZ_IDENT','C',80,0,'Idenfic.','Identific.','Identifier','Identificador do item','Identificador del item','Item identifier','','',"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá",'','',1,"þÀ",'','','','S','A','V','','','','','','','','','','','S'} )
	aAdd( aSX3, {'AMZ','10','AMZ_CHAVE','C',100,0,'Chave','Clave','Key','Chave de Relacionamento','Clave de Relacion','Relationship key','@S30','',"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá",'','',1,"þÀ",'','','','S','V','R','','','','','','','','','','','S'} )
	aAdd( aSX3, {'AMZ','11','AMZ_UM','C',2,0,'UM','UM','MU','Unidade de Medida','Unidad de Medida','Measurement Unit','','',"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá",'','SAH',1,"þÀ",'','','','S','V','V','','','','','','','','','','','S'} )
	aAdd( aSX3, {'AMZ','12','AMZ_PERC','N',6,2,'Percentual','Porcentaje','Percentage','Percentual','Porcentaje','Percentage','@E 999.99','',"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá",'','',1,	"þÀ",'','','','N','A','R','','','','','','','','','','','S'} )

	alHelpPor := {'Filial do Sistema'}
	alHelpSpa := {'Sucursal del Sistema'}
	alHelpEng := {'System Branch'}
	PutSX1Help('PAMZ_FILIAL',alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {'Codigo da Regra'}
    alHelpSpa := {'Codigo de la Regla'}
	alHelpEng := {'Rule Code'}
	PutSX1Help('PAMZ_CODIGO',alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {'Item da regra'}
    alHelpSpa := {'Item de la regla'}
	alHelpEng := {'Rule item'}
	PutSX1Help('PAMZ_ITEM',alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {'Classe Orcamentaria'}
    alHelpSpa := {'Clase Presupuestaria'}
	alHelpEng := {'Budgetary Class'}
	PutSx1Help('PAMZ_CLASSE',alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {'Operacao'}
    alHelpSpa := {'Operacion'}
	alHelpEng := {'Operation'}
	PutSx1Help('PAMZ_OPER',alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {'Centro de Custo'}
    alHelpSpa := {'Centro de Costo'}
	alHelpEng := {'Cost Center'}
	PutSx1Help('PAMZ_CC',alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {'Item Contabil'}
    alHelpSpa := {'Item Contable'}
	alHelpEng := {'Accounting Item'}
	PutSx1Help('PAMZ_ITCTB',alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {'Classe Valor'}
    alHelpSpa := {'Clase Valor'}
	alHelpEng := {'Value Class'}
	PutSX1Help('PAMZ_CLVLR',alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {'Percentual'}
	alHelpSpa := {'Porcentaje'}
	alHelpEng := {'Percentage'}
	PutSx1Help('PAMZ_PERC',alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {'Filial'}
	alHelpEng := {'Branch'}
	alHelpSpa := {'Sucursal'}
	PutSx1Help('PAMW_FILIAL',alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {'Codigo'}
	alHelpEng := {'Code'}
	alHelpSpa := {'Codigo'}
	PutSx1Help('PAMW_CODIGO',alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {'Descricao'}
	alHelpEng := {'Description'}
	alHelpSpa := {"Descripcion"}
	PutSx1Help('PAMW_DESCR',alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {'Altera Percentual ?'}
	alHelpEng := {'Change Percentage'}
	alHelpSpa := {'¿Modifica Porcentaje ?'}
	PutSx1Help('PAMW_TPPERC',alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {'Tipo Regra'}
	alHelpEng := {'Type of Rule'}
	alHelpSpa := {'Tipo Regla'}
	PutSx1Help('PAMW_TPREGR',alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {'Tipo Entidade'}
	alHelpEng := {'Type of Entity'}
	alHelpSpa := {'Tipo de Entidad'}
	PutSx1Help('PAMW_TPENTI',alHelpPor, alHelpEng, alHelpSpa,.T.)


    //19/10/2010 - ABEL
	//			X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO	,X3_TAMANHO		,X3_DECIMAL		,X3_TITULO	   	  			,X3_TITSPA	   			,X3_TITENG	   			,X3_DESCRIC					   			,X3_DESCSPA					   			,X3_DESCENG					, X3_PICTURE						,X3_VALID							,X3_USADO			,X3_RELACAO																				,X3_F3	,X3_NIVEL	,X3_RESERV	,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT		,X3_VLDUSER			,X3_CBOX	,X3_CBOXSPA	,X3_CBOXENG	,X3_PICTVAR	,X3_WHEN	,X3_INIBRW															,X3_GRPSXG	, X3_FOLDER)
	aAdd(aSX3,{"AMV"		,"01"		,"AMV_FILIAL"	,"C"		,nTamFilial		,0				,"Filial"	   	  			,"Sucursal"	   			,"Branch"	  			,"Filial do Sistema"		  			,"Sucursal"					  			,"Branch of the System"		,"@!"								,""									,"€€€€€€€€€€€€€€€"	,""																						,""		,1			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,""				," "		,""					,""			,""			,""			,""			,""			,""  																,""			,""})
	aAdd(aSX3,{"AMV"		,"02"		,"AMV_PROJOR"	,"C"		,12				,0				,"Cod.Projeto"	  			,"Cod.Proyecto"			,"Project Cd."			,"Codigo do Projeto "            		,"Codigo del Proyecto"                	,"Project Code"             ,"@!"								,"naovazio() .and. existcpo('AMX')"	,"€€€€€€€€€€€€€€ "	,""																						,"AMX"	,1			,"þÀ"		,""			,"S"		,"S"		,"S"		,"A"		,"R"			,"€"		,""					,""			,""			,""			,""	 		,""			,""	    															,""			,""})
	aAdd(aSX3,{"AMV"		,"03"		,"AMV_DESPRO"	,"C"		,40				,0				,"Desc.Projet" 				,"Desc.Proyect"	  	    ,"Projec. Desc"  		,"Desc.Projeto"	       	                ,"Descripcion del Proyecto"	            ,"Project Description"		,"@!"								,"" 								,"€€€€€€€€€€€€€€ "	,"If(!INCLUI,Posicione('AMX',1,XFILIAL('AMX')+AMV->AMV_PROJOR,'AMX_DESCRI'),'')"		,""		,1			,"þÀ"		,""			,""			,"S"		,"S"		,"V"		,"V"			," "		,""					,""			,""			,""			,""			,""			,"Posicione('AMX',1,xFilial('AMX')+AMV->AMV_PROJOR,'AMX_DESCRI')"	,""			,""})
	aAdd(aSX3,{"AMV"		,"04"		,"AMV_CODCON"	,"C"		,12				,0				,"C.O."						,"C.P."					,"B.A."					,"Cod.Conta Orcamentaria."	       	    ,"Cuenta Presupuestaria"	       	   	,"Budget Account"		    ,"@!"								,"FVldCodCon()" 					,"€€€€€€€€€€€€€€ "	,""																						,"AK5"	,1			,"þÀ"		,""			,"S"		,"S"		,"S"		,"A"		,"R"			,"€"		,""					,""			,""			,""			,""			,""			,""																	,""			,""})
	aAdd(aSX3,{"AMV"		,"05"		,"AMV_DESCTA" 	,"C"		,40				,0				,"Desc.C.O."	 		    ,"Desc.C.P. "   	 	,"B.A Desc."	     	,"Desc.Conta "							,"Desc. Cuenta Presupuest"				,"Budget Account Desc."		,"@!"								,"" 								,"€€€€€€€€€€€€€€ "	,"If(!INCLUI,Posicione('AK5',1,XFILIAL('AK5')+AMV->AMV_CODCON,'AK5_DESCRI'),'')"		,""		,1			,"þÀ"		,""			,""			,"S"		,"S"		,"V"		,"V"			," "		,""					,""			,""			,""			,""			,""			,"Posicione('AK5',1,xFilial('AK5')+AMV->AMV_CODCON,'AK5_DESCRI')"	,""			,""})
	aAdd(aSX3,{"AMV"		,"06"		,"AMV_LIMITE" 	,"N"		,12				,2				,"Limite" 			        ,"Limite"    		    ,"Limit"        		,"Limite"								,"Limite"								,"Limit"					,"@E 999,999,999.99"				,"Positivo()"						,"€€€€€€€€€€€€€€ "	,""																						,""		,1			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"			,"€"		,""					,""			,""			,""			,""			,""			,""																	,""			,""})  

	PCOX3Field("AMV_DESPRO", "X3_RELACAO", "If(!INCLUI,Posicione('AMX',1,XFILIAL('AMX')+AMV->AMV_PROJOR,'AMX_DESCRI'),'')" )
	PCOX3Field("AMV_DESPRO", "X3_INIBRW" , "Posicione('AMX',1,xFilial('AMX')+AMV->AMV_PROJOR,'AMX_DESCRI')"                )
	PCOX3Field("AMV_DESCTA", "X3_RELACAO", "If(!INCLUI,Posicione('AK5',1,XFILIAL('AK5')+AMV->AMV_CODCON,'AK5_DESCRI'),'')" )
	PCOX3Field("AMV_DESCTA", "X3_INIBRW" , "Posicione('AK5',1,xFilial('AK5')+AMV->AMV_CODCON,'AK5_DESCRI')"                )
 
	alHelpPor := {"Filial do Sistema"}
	alHelpEng := {"System Branch"}
	alHelpSpa := {"Sucursal del Sistema"}
	PutHelp("PAMV_FILIAL",alHelpPor, alHelpEng, alHelpSpa,.T.)	

	alHelpPor := {"Codigo do Projeto Orcamentario."}
	alHelpEng := {'Budget. Project Code'}
	alHelpSpa := {'Codigo del Proyecto Presupuestario'}
	PutHelp("PAMV_PROJOR",alHelpPor, alHelpEng, alHelpSpa,.T.)
	
	alHelpPor := {"Descricao do Projeto Orcamentario"}
	alHelpEng := {'Budget.Project Descript.'}
	alHelpSpa := {'Descripcion del Proyecto Presupuestario'}
	PutHelp("PAMV_DESPRO",alHelpPor, alHelpEng, alHelpSpa,.T.)		
	
	alHelpPor := {"Código da Conta Orçamentária."}
	alHelpEng := {'Budget. Account Code'}
	alHelpSpa := {'Codigo de la Cuenta Presupuestaria'}
	PutHelp("PAMV_CODCON",alHelpPor, alHelpEng, alHelpSpa,.T.)	
	
	alHelpPor := {"Descrição da Conta Orçamentária"}
	alHelpEng := {'Budget.Account Descript.'}
	alHelpSpa := {'Descripción de la Cuenta Presupuestaria.'}
	PutHelp("PAMV_DESCTA",alHelpPor, alHelpEng, alHelpSpa,.T.)	

    alHelpPor := {"Valor Limite para esta conta."}
	alHelpEng := {'Limit value for this account.'}
	alHelpSpa := {'Valor limite para esta cuenta'}
	PutHelp("PAMV_LIMITE",alHelpPor, alHelpEng, alHelpSpa,.T.)	
	//			X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO	,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO	   	  			,X3_TITSPA	   			,X3_TITENG	   			,X3_DESCRIC					   			,X3_DESCSPA					   			,X3_DESCENG				   		, X3_PICTURE						,X3_VALID								,X3_USADO			,X3_RELACAO											   	,X3_F3	,X3_NIVEL	,X3_RESERV	,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT		,X3_VLDUSER		,X3_CBOX	,X3_CBOXSPA	,X3_CBOXENG	,X3_PICTVAR	,X3_WHEN					,X3_INIBRW															,X3_GRPSXG	, X3_FOLDER)		
	aAdd(aSX3,{"AK1"		,"14"		,"AK1_FASE"		,"C"		,3			,0			,"Fase"	 					,"Fase"					,"Phase"				,"Fase do Orcamento"	   		  		,"Fase del Presupuesto"	  				,"Budget Phase"			   		,"@!"								,""						 				,"€€€€€€€€€€€€€€ ","GETMV('MV_PCOORCI',,'001')"								,""		,0			,"þÀ"		,""			,""			,"U"		,"N"		,"V"		,"R"		,""				,""				,""			,""			,""			,""			,""							,""																	,""			,"1"})
	alHelpPor := {"Informe a Fase Orçamentária."}
	alHelpEng := {"Enter budget spreadhsheet phase"}
	alHelpSpa := {}
	Aadd(alHelpSpa,"Informe la Etapa de la Planilla")
	Aadd(alHelpSpa,"Presupuestaria.")
	PutSx1Help("PAK1_FASE",alHelpPor, alHelpEng, alHelpSpa,.T.)

	aAdd(aSX3,{"AK1"		,"15"		,"AK1_JUSTM"		,"M"	,80			,0			,"Justif"	 				,"Justif"				,"Justif"			,"Justificativa Alt Fase"	   		  		,"Justificación cambio fase"	  		,"Justification Phase Change"	,""									,""						 				,"€€€€€€€€€€€€€€ ",""														,""		,0			,"þÀ"		,""			,""			,"U"		,"N"		,"V"		,"R"		," "			,""				,""			,""			,""			,""			,""							,""																	,""			,"1"})
	alHelpPor:={}
	alHelpEng:={}
	alHelpSpa:={}
	Aadd(alHelpPor,"Descrição da justificativa de alteração")
	Aadd(alHelpPor,"da fase da planilha orçamentária.")
	Aadd(alHelpSpa,"Descripcion de la justificacion de la")
	Aadd(alHelpSpa,"modificacion de la etapa de la planilla")
	Aadd(alHelpSpa,"presupuestaria.")
	Aadd(alHelpEng,"Description of justification of change")
	Aadd(alHelpEng,"of budget spreadsheet phase.")
	PutSx1Help("PAK1_JUSTM",alHelpPor, alHelpEng, alHelpSpa,.T.)
	
	aAdd(aSX3,{"AK1"		,"16"		,"AK1_CODJM"		,"C"		,6			,0		,"Cod Justif"	 			,"Cod Justificación"	,"Justification code"	,"Codigo da Justificativa"	  			,"Código de la justificación"			,"Justification code"			,"@!"								,""						 				,"€€€€€€€€€€€€€€ ",""														,""		,0			,"þÀ"		,""			,""			,"U"		,"N"		,"V"		,"R"		," "			,""				,""			,""			,""			,""			,""							,""																	,""			,"1"})
	alHelpPor := {"Codigo Justificativa."}
	alHelpEng := {"Justification code."}
	alHelpSpa := {"Codigo de la justificacion."}
	PutSx1Help("PAK1_CODJM",alHelpPor, alHelpEng, alHelpSpa,.T.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tabela: AMX - PROJETO ORCAMENTARIO			     						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//			X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO	,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO	   	  			,X3_TITSPA	   			,X3_TITENG	   		,X3_DESCRIC					   			,X3_DESCSPA					   			,X3_DESCENG				   				, X3_PICTURE						,X3_VALID								,X3_USADO			,X3_RELACAO											   															,X3_F3	,X3_NIVEL	,X3_RESERV	,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT		,X3_VLDUSER		,X3_CBOX	,X3_CBOXSPA	,X3_CBOXENG	,X3_PICTVAR	,X3_WHEN					,X3_INIBRW															,X3_GRPSXG	, X3_FOLDER)		
	aAdd(aSX3,{"AMX"		,"01"		,"AMX_FILIAL"	,"C"		,nTamFilial	,0			,"Filial"					,"Sucursal"				,"Branch"			,"Filial do Sistema"					,"Sucursal"								,"Branch of the System"					,"@!"								,""										,"€€€€€€€€€€€€€€€"	,""													   															,""		,1			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		," "			,""				,""			,""			,""			,""			,""							,""																	,"033"		,""})								
	aAdd(aSX3,{"AMX"		,"02"		,"AMX_CODIGO"	,"C"		,12			,0			,"Cod.Projeto"				,"Cod.Proyecto"			,"Project Code"	,"Codigo do Projeto Orc."				,"Codigo del Proyecto Presup."		,"Budget Project Code"					,"@!"								,"PCO016CODP()"							,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""												   														  		,""		,1			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"Ç"			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3,{"AMX"		,"03"		,"AMX_DESCRI"	,"C"		,30			,0			,"Desc.Projeto"				,"Desc.Proyecto"			,"Proj. Desc."	,"Descricao do Projeto"					,"Descripcion del Proyecto"			,"Project Desc."							,"@!"								,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""																										  		,""		,1			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"Ç"			,""				,""			,""			,""			,""			,""							,""																	,""			,""})	
	aAdd(aSX3,{"AMX"		,"04"		,"AMX_PLNORC"	,"C"		,15			,0			,"Plan.Orc"					,"Plan.Presup"			,"Budgt.W."		,"Planilha Orcamentaria"				,"Planilla Presupuestaria"				,"Budgetary Worksheet"					,"@!"								,"A016VldPln()"							,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""												   														   		,"AK1"	,1			,"þÀ"		,""			,"S"		,"S"		,"N"		,"A"		,"R"		," "	 		,""				,""			,""			,""			,""			,""							,""																	,""			,""})	
	aAdd(aSX3,{"AMX"		,"05"		,"AMX_DSCPLN"	,"C"		,80			,0			,"Desc. Plan."				,"Desc. Plan."			,"Work. Descript."	,"Descricao Planilha"					,"Descripcion Planilla"					,"Worksheet Description"				,"@!"								,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"IIF(EMPTY(AMX->AMX_PLNORC),'',AK1->(GETADVFVAL('AK1','AK1_DESCRI',XFILIAL('AK1')+AMX->AMX_PLNORC,1)))"   		,""		,1			,"þÀ"		,""			,""			,"S"		,"N"		,"V"		,"V"	 	," "			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3,{"AMX"		,"06"		,"AMX_DTENC"	,"D"		,8			,0			,"Dta.Encerra"				,"Fecha de Final."		,"Conclusion Date"	,"Data de Encerramento"					,"Fecha de Finalizacion"				,"Conclusion Date"						,""									,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"IIF(EMPTY(AMX->AMX_PLNORC),STOD(''), AK1->(GETADVFVAL('AK1','AK1_FIMPER',XFILIAL('AK1')+AMX->AMX_PLNORC,1)))"	,""		,1			,"þÀ"		,""			,""			,"S"		,"N"		,"V"		,"V"	 	," "			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3,{"AMX"		,"07"		,"AMX_TOTAL"	,"N"		,14			,2			,"Tot. Projeto"				,"Tot. Proyecto"			,"Project Total"	,"Total Projeto"						,"Total Proyecto"						,"Project Total"						,"@E 999,999,999.99"				,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"IIF(EMPTY(AMX->AMX_PLNORC),0,SumRange(AMX->AMX_PLNORC))"														,""		,1			,"þÀ"		,""			,""			,"S"		,"N"		,"V"		,"V"	 	," "			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	
	alHelpPor := {"Informe a Filial do Sistema."}
	alHelpEng := {"Enter Branch of the System."}
	alHelpSpa := {"Informe la Sucursal del sistema."}
	PutSx1Help("PAMX_FILIAL",alHelpPor, alHelpEng, alHelpSpa,.T.)	
	
	alHelpPor := {"Código do projeto."} 
	alHelpEng := {'Project Code.'}
	alHelpSpa := {'Codigo del Proyecto.'}
	PutSx1Help("PAMX_CODIGO",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {"Descrição do projeto"} 
	alHelpEng := {'Project Description'}
	alHelpSpa := {'Descripcion del Proyecto'}
	PutSx1Help("PAMX_DESCRI",alHelpPor, alHelpEng, alHelpSpa,.T.)
	
	alHelpPor := {"Código de Planilha Orçamentária"} 
	alHelpEng := {'Budgetary Worksheet Code'}
	alHelpSpa := {'Codigo del Planilla Presupuestaria'}
	PutSx1Help("PAMX_PLNORC",alHelpPor, alHelpEng, alHelpSpa,.T.)
	
	alHelpPor := {"Descricao de Planilha Orcamentaria"} 
	alHelpEng := {'Budget Works.Descript.'}
	alHelpSpa := {'Descripcion del Planilla Presupuestaria'}
	PutSx1Help("PAMX_DSCPLN",alHelpPor, alHelpEng, alHelpSpa,.T.)
	
	alHelpPor := {"Data de Encerramento"} 
	alHelpEng := {'Conclusion Date'}
	alHelpSpa := {'Fecha de Finalizacion'}
	PutSx1Help("PAMX_DTENC",alHelpPor, alHelpEng, alHelpSpa,.T.)	
		
	alHelpPor := {"Total do Projeto"} 
	alHelpEng := {'Project Total'}
	alHelpSpa := {'Total del Proyecto'}
	PutSx1Help("PAMX_TOTAL",alHelpPor, alHelpEng, alHelpSpa,.T.)	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tabela: AMY - PROJETO ORC. X UNID. ORC. X CC	     						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aSX3,{"AMY"		,"01"		,"AMY_FILIAL"	,"C"		,nTamFilial	,0			,"Filial"					,"Sucursal"				,"Branch"				,"Filial do Sistema"					,"Sucursal"								,"Branch of the System"					,"@!"								,""										,"€€€€€€€€€€€€€€€"	,""																												,""		,1			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		," "			,""				,""			,""			,""			,""			,""							,""																	,"033"		,""})	
	aAdd(aSX3,{"AMY"		,"02"		,"AMY_CODPRO"	,"C"		,12			,0			,"Cod.Projeto"				,"Cod.Proyect"			,"Proj. Code"			,"Codigo do Projeto Orc."			,"Codigo del Proyecto Presu"			,"Budg.Proj.Code"							,"@!"								,"EXISTCPO('AMX')"						,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""																												,""		,1			,"þÀ"		,""			,""			,"S"		,"S"		,"V"		,"R"		,"Ç"			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3,{"AMY"		,"03"		,"AMY_PROJET"	,"C"		,30			,0			,"Desc.Projeto"				,"Desc.Proyecto"			,"Project Descrip."	,"Descricao do Projeto"				,"Descripcion del Proyecto"				,"Project Description"					,"@!"								,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""																												,""		,1			,"þÀ"		,""			,""			,"S"		,"S"		,"V"		,"R"		,"Ç"			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3,{"AMY"		,"04"		,"AMY_CODUNI"	,"C"		,12			,0			,"Unid.Orc"					,"Unid.Presup."			,"Budget.Unit."		,"Unidade Orcamentaria"				,"Unidad Presupuestaria"				,"Budgetary Unit"						,"@!"								,"A016VldUni()"							,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""																												,"AMF2"	,1			,"þÀ"		,""			,"S"		,"S"		,"S"		,"A"		,"R"		,"Ç"			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3,{"AMY"		,"05"		,"AMY_UNIDAD"	,"C"		,30			,0			,"Desc.Unid"				,"Desc.Unid"					,"Unit Descrip."		,"Descricao da Unidade"				,"Descripcion de la Unidad"				,"Unit Description"						,"@!"								,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""																												,""		,1			,"þÀ"		,""			,""			,"S"		,"S"		,"V"		,"R"		,"Ç"			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3,{"AMY"		,"06"		,"AMY_CCUSTO"	,"C"		,9			,0			,"C.Custo"					,"C.Costo"						,"Cost Center "		,"Centro de Custo"					,"Centro de Costo"						,"Cost Center"							,"@!"								,""										,"€€€€€€€€€€€€€€€"	,""																												,""		,1			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		," "			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3,{"AMY"		,"07"		,"AMY_CCSUP"	,"C"		,9			,0			,"CCusto Sup."				,"CCosto Sup."			,"Sup. C.Center"		,"Centro de Custo Superior"			,"Centro de Costo Superior"				,"Sup. Cost Center"						,"@!"								,""										,"€€€€€€€€€€€€€€€"	,""																												,""		,1			,"þÀ"		,""			,""			,"S"		,"N"		,"A"		,"R"		," "			,""				,""			,""	 		,""			,""			,""							,""																	,""			,""})	
		
	alHelpPor := {"Informe a Filial do Sistema."}
	alHelpEng := {"Enter Branch of the System."}
	alHelpSpa := {"Informe la Sucursal del sistema."}
	PutSx1Help("PAMY_FILIAL",alHelpPor, alHelpEng, alHelpSpa,.T.)
	
	alHelpPor := {"Codigo do Projeto Orçamentário."}
	alHelpEng := {'Budgetary Project Code.'}
	alHelpSpa := {'Codigo del Proyecto Presupuestario.'}
	PutSx1Help("PAMY_CODPRO",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {"Descrição do Projeto Orçamentário."} 
	alHelpEng := {'Budget.Project Descrip.'}
	alHelpSpa := {'Descripcion del Proyecto Presupuestario'}
	PutSx1Help("PAMY_PROJET",alHelpPor, alHelpEng, alHelpSpa,.T.)
	
	alHelpPor := {"Código da Unidade Orçamentária."} 
	alHelpEng := {'Budgt.Unit Code'}
	alHelpSpa := {'Codigo de la Unidad Presupuestaria'}
	PutSx1Help("PAMY_CODUNI",alHelpPor, alHelpEng, alHelpSpa,.T.)
	
	alHelpPor := {"Descricao da Unidade Orcamentaria"} 
	alHelpEng := {'Budgt.Unit Description'}
	alHelpSpa := {'Descripcion de la Unidad Presupuestaria'}
	PutSx1Help("PAMY_UNIDAD",alHelpPor, alHelpEng, alHelpSpa,.T.)
	
	alHelpPor := {"Centro de Custo"} 
	alHelpEng := {'Cost Center'}
	alHelpSpa := {'Centro de Costo'}
	PutSx1Help("PAMY_CCUSTO",alHelpPor, alHelpEng, alHelpSpa,.T.)
	
	alHelpPor := {"Centro de Custo Superior"} 
	alHelpEng := {'Sup.Cost Center'}
	alHelpSpa := {'Centro de Costo Superior'}
	PutSx1Help("PAMY_CCSUP",alHelpPor, alHelpEng, alHelpSpa,.T.)
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tabela: AMM - PROJETO DO PLANEJAMENTO		     						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aSX3,{"AMM"		,"01"		,"AMM_FILIAL"	,"C"		,nTamFilial	,0			,"Filial"					,"Sucursal"				,"Branch"			,"Filial do Sistema"					,"Sucursal"								,"Branch of the System"	   				,"@!"								,""										,"€€€€€€€€€€€€€€€"	,""																											,""		,1			,"þÀ"		,""			,""			,"S"		,"N"		,""			,""			," "			,""				,""			,""			,""			,""			,""							,"033"																,""			,""})
	aAdd(aSX3,{"AMM"		,"02"		,"AMM_CODIGO"	,"C"		,12			,0			,"Cod.Projeto"				,"Cod.Projeto"			,"Cod.Projeto"		,"Codigo do Projeto Planej"				,"Codigo do Projeto Planej"		  		,"Codigo do Projeto Planej"	   			,"@!"  								,"ExistChav('AMM')"						,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""																											,""		,1			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"Ç"			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3,{"AMM"		,"03"		,"AMM_DESCRI"	,"C"		,30			,0			,"Desc.Projeto"				,"Desc.Projeto"			,"Desc.Projeto"		,"Desc. do Projeto Planej"				,"Desc. do Projeto Planej"				,"Desc. do Projeto Planej"				,"@!"								,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""																											,""		,1			,"þÀ"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"Ç"			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3,{"AMM"		,"04"		,"AMM_PLNORC"	,"C"		,15			,0			,"Plan.Planej"				,"Plan.Planej"			,"Plan.Planej"		,"Planilha Planejamento"				,"Planilha Planejamento"				,"Planilha Planejamento"				,"@!"								,"A011VldPln()"							,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,""												   															,"ALV"	,1			,"þÀ"		,""			,"S"		,"S"		,"S"		,"A"		,"R"		," "	 		,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3,{"AMM"		,"05"		,"AMM_DSCPLN"	,"C"		,80			,0			,"Desc. Plan."				,"Desc. Plan."			,"Desc. Plan."		,"Descricao Planilha"					,"Descricao Planilha"					,"Descricao Planilha"					,"@!"								,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"IIF(EMPTY(AMM->AMM_PLNORC),'',ALV->(GETADVFVAL('ALV','ALV_DESCRI',XFILIAL('ALV')+AMM->AMM_PLNORC,1)))"		,""		,1			,"þÀ"		,""			,""			,"S"		,"N"		,"V"		,"V"	 	," "			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3,{"AMM"		,"06"		,"AMM_DTENC"	,"D"		,8			,0			,"Dta.Encerra"				,"Dta.Encerra"			,"Dta.Encerra"		,"Data de Encerramento"					,"Data de Encerramento"					,"Data de Encerramento"					,""									,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"IIF(EMPTY(AMM->AMM_PLNORC),STOD(''), ALV->(GETADVFVAL('ALV','ALV_FIMPER',XFILIAL('ALV')+AMM->AMM_PLNORC,1)))"	,""		,1			,"þÀ"		,""			,""			,"S"		,"N"		,"V"		,"V"	 	," "			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3Alter,{"AMM"	,"07"		,"AMM_TOTAL"	,"N"		,14			,2			,"Tot. Projeto"				,"Tot. Projeto"			,"Tot. Projeto"		,"Total Projeto"						,"Total Projeto"						,"Total Projeto"						,"@E 99,999,999,999.99"				,""										,"ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"	,"IIF(EMPTY(AMM->AMM_PLNORC),0,PCOA011TOT(AMM->AMM_PLNORC))"													,""		,1			,"þÀ"		,""			,""			,"S"		,"N"		,"V"		,"V"	 	," "			,""				,""			,""			,""			,""			,""							,""																	,""			,""})

	alHelpPor := {"Informe a Filial do Sistema."}
	alHelpEng := {"Enter Branch of the System."}
	alHelpSpa := {"Informe la Sucursal del sistema."}
	PutHelp("PAMM_FILIAL",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {"Informe o código do projeto."}
	alHelpEng := alHelpPor
	alHelpSpa := alHelpPor
	PutHelp("PAMM_CODIGO",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {"Informe a descrição do projeto."}
	alHelpEng := alHelpPor
	alHelpSpa := alHelpPor
	PutHelp("PAMM_DESCRI",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {"Informe a planilha a ser relacionada ao projeto."}
	alHelpEng := alHelpPor
	alHelpSpa := alHelpPor
	PutHelp("PAMM_PLNORC",alHelpPor, alHelpEng, alHelpSpa,.T.)


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tabela: AMP - PROJETO PLANEJ. X UNID. ORC. X CC    						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//			    X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO	,X3_TAMANHO					,X3_DECIMAL	,X3_TITULO	   	  			,X3_TITSPA	   			,X3_TITENG	   		,X3_DESCRIC					   			,X3_DESCSPA					   			,X3_DESCENG				   				, X3_PICTURE	,X3_VALID				,X3_USADO			,X3_RELACAO											   										,X3_F3	,X3_NIVEL	,X3_RESERV	,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT		,X3_VLDUSER		,X3_CBOX	,X3_CBOXSPA	,X3_CBOXENG	,X3_PICTVAR	,X3_WHEN					,X3_INIBRW															,X3_GRPSXG	, X3_FOLDER)
	aAdd(aSX3Alter,{"AMP"		,"01"		,"AMP_FILIAL"	,"C"		,nTamFilial					,0			,"Filial"					,"Sucursal"				,"Branch"			,"Filial do Sistema"					,"Sucursal"								,"Branch of the System"					,"@!"			,""						,"€€€€€€€€€€€€€€€"	,""																							,""		,1			,"€€"		,""			,""			,"S"		,"N"		,""			,""			," "			,""				,""			,""			,""			,""			,""							,"033"																,""			,""})
	aAdd(aSX3Alter,{"AMP"		,"02"		,"AMP_CODPRO"	,"C"		,12		   					,0			,"Cod.Projeto"				,"Cod.Projeto"			,"Cod.Projeto"		,"Codigo do Projeto"					,"Codigo do Projeto"					,"Codigo do Projeto"					,"@!"			,"EXISTCPO('AMM')"		,"€€€€€€€€€€€€€€ "	,""																							,""		,1			,"…€"		,""			,""			,"S"		,"S"		,"V"		,"R"		,"Ç"			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3Alter,{"AMP"		,"03"		,"AMP_PROJET"	,"C"		,30		   					,0			,"Desc.Projeto"				,"Desc.Projeto"			,"Desc.Projeto"		,"Descricao do Projeto"					,"Descricao do Projeto"					,"Descricao do Projeto"					,"@!"			,""						,"CCCCCCCCCCCCCCa"	,"Posicione('AMM',1,xFilial('AMM')+If(INCLUI, M->AMP_CODPRO, AMP->AMP_CODPRO),'AMM_DESCRI')",""		,1			,"þA"		,""			,""			,"S"		,"S"		,"V"		,"V"		,"Ç"			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3Alter,{"AMP"		,"04"		,"AMP_CODUNI"	,"C"		,12		   					,0			,"Unid.Orc"					,"Unid.Orc"				,"Unid.Orc"			,"Unidade Orcamentaria"					,"Unidade Orcamentaria"					,"Unidade Orcamentaria"					,"@!"			,"A011VldUni()"			,"€€€€€€€€€€€€€€ "	,""																							,"AMF2"	,1			,"…€"		,""			,""			,"S"		,"S"		,"A"		,"R"		,"Ç"			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3Alter,{"AMP"		,"05"		,"AMP_UNIDAD"	,"C"		,30		   					,0			,"Desc.Unid"				,"Desc.Unid"			,"Desc.Unid"		,"Descricao da Unidade"					,"Descricao da Unidade"					,"Descricao da Unidade"					,"@!"			,""						,"CCCCCCCCCCCCCCa"	,"Posicione('AMF',1,xFilial('AMF')+If(INCLUI, M->AMP_CODUNI, AMP->AMP_CODUNI),'AMF_DESCRI')",""		,1			,"þA"		,""			,""			,"S"		,"S"		,"V"		,"V"		,"Ç"			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3Alter,{"AMP"		,"06"		,"AMP_CCUSTO"	,"C"		,TamSx3("CTT_CUSTO")[1]		,0			,"C.Custo"					,"C.Custo"				,"C.Custo"			,"Centro de Custo"						,"Centro de Custo"						,"Centro de Custo"						,"@!"			,""						,"€€€€€€€€€€€€€€€"	,""																							,""		,1			,"€€"		,""			,""			,"S"		,"S"		,"A"		,"R"		," "			,""				,""			,""			,""			,""			,""							,""																	,""			,""})
	aAdd(aSX3Alter,{"AMP"		,"07"		,"AMP_CCSUP"	,"C"		,TamSx3("CTT_CUSTO")[1]		,0			,"CCusto Sup."				,"CCusto Sup."			,"CCusto Sup."		,"Centro de Custo Superior"				,"Centro de Custo Superior"				,"Centro de Custo Superior"				,"@!"			,""						,"€€€€€€€€€€€€€€€"	,""																							,""		,1			,"€€"		,""			,""			,"S"		,"S"		,"A"		,"R"		," "			,""				,""			,""	 		,""			,""			,""							,""																	,""			,""})

	alHelpPor := {"Informe a Filial do Sistema."}
	alHelpEng := {"Enter Branch of the System."}
	alHelpSpa := {"Informe la Sucursal del sistema."}
	PutHelp("PAMP_FILIAL",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {"Informe o codigo do projeto."}
	alHelpEng := alHelpPor
	alHelpSpa := alHelpPor
	PutHelp("PAMP_CODPRO",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {"Informe a descrição do projeto."}
	alHelpEng := alHelpPor
	alHelpSpa := alHelpPor
	PutHelp("PAMP_PROJET",alHelpPor, alHelpEng, alHelpSpa,.T.)

	alHelpPor := {"Informe o codigo da unidade Orçamentária."}
	alHelpEng := alHelpPor
	alHelpSpa := alHelpPor
	PutHelp("PAMP_CODUNI",alHelpPor, alHelpEng, alHelpSpa,.T.)

	//            X3_ARQUIVO ,X3_ORDEM ,X3_CAMPO     ,X3_TIPO ,X3_TAMANHO ,X3_DECIMAL ,X3_TITULO      ,X3_TITSPA      ,X3_TITENG      ,X3_DESCRIC                 ,X3_DESCSPA                  ,X3_DESCENG                 ,X3_PICTURE ,X3_VALID                                       ,X3_USADO          ,X3_RELACAO                               ,X3_F3 ,X3_NIVEL ,X3_RESERV           ,X3_CHECK ,X3_TRIGGER	,X3_PROPRI ,X3_BROWSE ,X3_VISUAL ,X3_CONTEXT ,X3_OBRIGAT ,X3_VLDUSER ,X3_CBOX ,X3_CBOXSPA ,X3_CBOXENG ,X3_PICTVAR ,X3_WHEN ,X3_INIBRW ,X3_GRPSXG ,X3_FOLDER ,X3_PYME
	aAdd( aSX3, { 'AKR'      ,'01'     ,'AKR_FILIAL' ,'C'     ,nTamFilial,0          ,'Filial'       ,'Sucursal'     ,'Branch'       ,'Filial do Sistema'        ,'Sucursal del Sistema'      ,'System Branch'            ,''         ,''                                             ,X3_USADO_NAOUSADO ,''                                       ,''    ,1        ,Chr(134) + Chr(128) ,''       ,''         ,''        ,''        ,''        ,''         ,''         ,''         ,''      ,''         ,''         ,''         ,''      ,''        ,'033'     ,''        ,'S'} )
	aAdd( aSX3, { 'AKR'      ,'02'     ,'AKR_ORCAME' ,'C'     ,15         ,0          ,'Planilha Orc' ,'Planilla Pr.' ,'Bud.Worksh.'  ,'Planilha Orcamentaria'    ,'Planilla Presupuestaria'   ,'Budgetary Worksheet'      ,'@!'       ,'Vazio() .Or. ExistCpo("AK1")'                 ,X3_USADO_OBRIGATO ,''                                       ,'AK1' ,1        ,Chr(135) + Chr(128) ,''       ,'S'        ,''        ,'S'       ,''        ,''         ,''         ,''         ,''      ,''         ,''         ,''         ,''      ,''        ,''        ,''        ,'S'} )
	aAdd( aSX3, { 'AKR'      ,'03'     ,'AKR_VERBAS' ,'C'     ,04         ,0          ,'Versao Base'  ,'Version Base' ,'Vers. Basis'  ,'Versao Base da Simulacao' ,'Version Base Simulacion'   ,'Simulation Basis Version' ,'@!'       ,'ExistCpo("AKE",M->AKR_ORCAME+M->AKR_VERBAS)'  ,X3_USADO_OBRIGATO ,''                                       ,''    ,1        ,Chr(135) + Chr(128) ,''       ,''         ,''        ,'S'       ,''        ,''         ,''         ,''         ,''      ,''         ,''         ,''         ,''      ,''        ,''        ,''        ,'S'} )
	aAdd( aSX3, { 'AKR'      ,'04'     ,'AKR_REVISA' ,'C'     ,04         ,0          ,'Versao Sim.'  ,'Version Sim.' ,'Sim. Version' ,'Versao Sim. da Planilha'  ,'Version Sim. de Planilla'  ,'Worksheet sim. version'   ,'@!'       ,'ExistChav("AKE",M->AKR_ORCAME+M->AKR_REVISA)' ,X3_USADO_OBRIGATO ,''                                       ,''    ,1        ,Chr(135) + Chr(128) ,''       ,''         ,''        ,'S'       ,'A'       ,''         ,''         ,''         ,''      ,''         ,''         ,''         ,''      ,''        ,''        ,''        ,'S'} )
	aAdd( aSX3, { 'AKR'      ,'05'     ,'AKR_DESCRI' ,'C'     ,40         ,0          ,'Descricao'    ,'Descripcion'  ,'Description'  ,'Descricao da Simulacao'   ,'Descripcion de Simulacion' ,'Simulation Description'   ,'@!'       ,''                                             ,X3_USADO_EMUSO    ,''                                       ,''    ,1        ,Chr(150) + Chr(128) ,''       ,''         ,''        ,'S'       ,''        ,''         ,''         ,''         ,''      ,''         ,''         ,''         ,''      ,''        ,''        ,''        ,'S'} )
	aAdd( aSX3, { 'AKR'      ,'06'     ,'AKR_VERATU' ,'C'     ,04         ,0          ,'Versao Efet.' ,'Version Efec' ,'Active Ver.'  ,'Versao Efetiva Planilha'  ,'Version Efectiva Planilla' ,'Project Active Version'   ,'@!'       ,''                                             ,X3_USADO_EMUSO    ,''                                       ,''    ,1        ,Chr(134) + Chr(192) ,''       ,''         ,''        ,'S'       ,'V'       ,''         ,''         ,''         ,''      ,''         ,''         ,''         ,''      ,''        ,''        ,''        ,'S'} )
	aAdd( aSX3, { 'AKR'      ,'07'     ,'AKR_CODMEM' ,'C'     ,06         ,0          ,'Cod. Memo'    ,'Cod. Memo'    ,'Memo Code'    ,'Codigo do Memo'           ,'Codigo del Memo'           ,'Memo Code'                ,''         ,''                                             ,X3_USADO_NAOUSADO ,''                                       ,''    ,1        ,Chr(134) + Chr(128) ,''       ,''         ,''        ,'N'       ,'V'       ,''         ,''         ,''         ,''      ,''         ,''         ,''         ,''      ,''        ,''        ,''        ,'S'} )
	aAdd( aSX3, { 'AKR'      ,'08'     ,'AKR_MEMO'   ,'M'     ,80         ,0          ,'Observ.'      ,'Observ.'      ,'Notes'        ,'Observacoes'              ,'Observaciones'             ,'Notes'                    ,''         ,''                                             ,X3_USADO_EMUSO    ,'If(inclui,"",MSMM(AKR->AKR_CODMEM,80))' ,''    ,1        ,Chr(134) + Chr(128) ,''       ,''         ,''        ,''        ,''        ,'V'        ,''         ,''         ,''      ,''         ,''         ,''         ,''      ,''        ,''        ,''        ,'S'} )

	alHelpPor := {}
	aAdd( alHelpPor, 'Filial do Sistema.' )
	alHelpSpa := {}
	aAdd( alHelpSpa, 'Sucursal del sistema.' )
	alHelpEng := {}
	aAdd( alHelpEng, 'System branch.' )
	PutHelp( 'PAKR_FILIAL', alHelpPor, alHelpEng, alHelpSpa, .T. )

	alHelpPor := {}
	aAdd( alHelpPor, 'Codigo da planilha orcamentaria.' )
	alHelpSpa := {}
	aAdd( alHelpSpa, 'Codigo de la planilla presupuestaria.' )
	alHelpEng := {}
	aAdd( alHelpEng, 'Budgetary worksheet code.' )
	PutHelp( 'PAKR_ORCAME', alHelpPor, alHelpEng, alHelpSpa, .T. )

	alHelpPor := {}
	aAdd( alHelpPor, 'Versao base para simulacao de planilha' )
	aAdd( alHelpPor, 'orcamentaria.' )
	alHelpSpa := {}
	aAdd( alHelpSpa, 'Version base para simulacion de ' )
	aAdd( alHelpSpa, 'planilla presupuestaria.' )
	alHelpEng := {}
	aAdd( alHelpEng, 'Base version for budgetary worksheet' )
	aAdd( alHelpEng, 'simulation.' )
	PutHelp( 'PAKR_VERBAS', alHelpPor, alHelpEng, alHelpSpa, .T. )

	alHelpPor := {}
	aAdd( alHelpPor, 'Versao simulada da planilha' )
	aAdd( alHelpPor, 'orcamentaria.' )
	alHelpSpa := {}
	aAdd( alHelpSpa, 'Version simulada de la planilla' )
	aAdd( alHelpSpa, 'presupuestaria.' )
	alHelpEng := {}
	aAdd( alHelpEng, 'Budgetary worksheet simulated version.' )
	PutHelp( 'PAKR_REVISA', alHelpPor, alHelpEng, alHelpSpa, .T. )

	alHelpPor := {}
	aAdd( alHelpPor, 'Indica a descrição da simulação da' )
	aAdd( alHelpPor, 'planilha orçamentaria.' )
	alHelpSpa := {}
	aAdd( alHelpSpa, 'Indica la descripcion de simulacion de' )
	aAdd( alHelpSpa, 'planilla presupuestaria.' )
	alHelpEng := {}
	aAdd( alHelpEng, 'Indicates the description of the' )
	aAdd( alHelpEng, 'simulation of budgetary worksheet.' )
	PutHelp( 'PAKR_DESCRI', alHelpPor, alHelpEng, alHelpSpa, .T. )

	alHelpPor := {}
	aAdd( alHelpPor, 'Versao efetivada da simulação da' )
	aAdd( alHelpPor, 'planilha orçamentária.' )
	alHelpSpa := {}
	aAdd( alHelpSpa, 'Version concretada de la simulacion de' )
	aAdd( alHelpSpa, 'planilla presupuestaria.' )
	alHelpEng := {}
	aAdd( alHelpEng, 'Confirmed version of the budgetary' )
	aAdd( alHelpEng, 'worksheet simulation.' )
	PutHelp( 'PAKR_VERATU', alHelpPor, alHelpEng, alHelpSpa, .T. )

	alHelpPor := {}
	aAdd( alHelpPor, 'Observacoes da Simulacao.' )
	alHelpSpa := {}
	aAdd( alHelpSpa, 'Observaciones de la Simulacion.' )
	alHelpEng := {}
	aAdd( alHelpEng, 'Simulation remarks.' )
	PutHelp( 'PAKR_CODMEM', alHelpPor, alHelpEng, alHelpSpa, .T. )

	alHelpPor := {}
	aAdd( alHelpPor, 'Observacao da simulacao da planilha' )
	aAdd( alHelpPor, 'orcamentaria.' )
	alHelpSpa := {}
	aAdd( alHelpSpa, 'Observacion de la simulacion de la' )
	aAdd( alHelpSpa, 'planilla presupuestaria.' )
	alHelpEng := {}
	aAdd( alHelpEng, 'Observation of the simulation of the' )
	aAdd( alHelpEng, 'budgetary worksheet.' )
	PutHelp( 'PAKR_MEMO  ', alHelpPor, alHelpEng, alHelpSpa, .T. )

EndIf

//---------------------------------------------------------
// Campos para utilizacao da entidade Unidade Orcamentaria
//---------------------------------------------------------
//				"X3_ARQUIVO","X3_ORDEM"					,"X3_CAMPO"		,"X3_TIPO"	,"X3_TAMANHO"	,"X3_DECIMAL"	,"X3_TITULO"	,"X3_TITSPA"	,"X3_TITENG"	,"X3_DESCRIC"					,"X3_DESCSPA"				,"X3_DESCENG"				,"X3_PICTURE"	,"X3_VALID"				,"X3_USADO"		,"X3_RELACAO"	,"X3_F3"	,"X3_NIVEL"	,"X3_RESERV","X3_CHECK"	,"X3_TRIGGER"	,"X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT"	,"X3_OBRIGAT"	,"X3_VLDUSER"	,"X3_CBOX"	,"X3_CBOXSPA"	,"X3_CBOXENG"	,"X3_PICTVAR"	,"X3_WHEN"	,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME"
Aadd(aSX3Alter,{"AK2"		,ProxSX3("AK2","AK2_UNIORC"),"AK2_UNIORC"	,"C"		,nTamUniOrc		,0				,"Und. Orc."	,"Und. Pres."	,"Budg. Unit"	,"Unidade Orcamentaria"			,"Unidad Presupuestaria"	,"Budgetary Unit"			,"@!"			,"ExistCpo('AMF',,1)"	,X3_USADO_EMUSO	,""				,"AMF"		,1			,X3_RESER	,""			,""				,"S"		,"S"		,"A"		,"R"			,"N"			,""				,""			,""				,""				,""				,""			,""			,""			,""			,"S"		})
Aadd(aSX3Alter,{"AKC"		,ProxSX3("AKC","AKC_UNIORC"),"AKC_UNIORC"	,"C"		,60				,0				,"Und. Orc."	,"Und. Pres."	,"Budg. Unit"	,"Unidade Orcamentária"			,"Unidad Presupuestaria"	,"Budgetary Unit"			,"@!"			,"PcoVldForm()"			,X3_USADO_EMUSO	,""				,"AMF001"	,1			,X3_RESER	,""			,""				,"S"		,"S"		,"A"		,"R"			,"N"			,""				,""			,""				,""				,""				,""			,""			,""			,""			,"S"		})
Aadd(aSX3Alter,{"AKD"		,ProxSX3("AKD","AKD_UNIORC"),"AKD_UNIORC"	,"C"		,nTamUniOrc		,0				,"Und. Orc."	,"Und. Pres."	,"Budg. Unit"	,"Unidade Orcamentária"			,"Unidad Presupuestaria"	,"Budgetary Unit"			,"@!"			,"ExistCpo('AMF',,1)"	,X3_USADO_EMUSO	,""				,"AMF"		,1			,X3_RESER	,""			,""				,"S"		,"S"		,"A"		,"R"			,"N"			,""				,""			,""				,""				,""				,""			,""			,""			,""			,"S"		})
Aadd(aSX3Alter,{"AKI"		,ProxSX3("AKI","AKI_UNIORC"),"AKI_UNIORC"	,"C"		,60				,0				,"Und. Orc."	,"Und. Pres."	,"Budg. Unit"	,"Unidade Orcamentária"			,"Unidad Presupuestaria"	,"Budgetary Unit"			,"@!"			,"PcoVldForm()"			,X3_USADO_EMUSO	,""				,"AMF001"	,1			,X3_RESER	,""			,""				,"S"		,"S"		,"A"		,"R"			,"N"			,""				,""			,""				,""				,""				,""			,""			,""			,""			,"S"		})
Aadd(aSX3Alter,{"ALJ"		,ProxSX3("ALJ","ALJ_UNIORC"),"ALJ_UNIORC"	,"C"		,nTamUniOrc		,0				,"Und. Orc."	,"Und. Pres."	,"Budg. Unit"	,"Unidade Orcamentária"			,"Unidad Presupuestaria"	,"Budgetary Unit"			,"@!"			,"ExistCpo('AMF',,1)"	,X3_USADO_EMUSO	,""				,"AMF"		,1			,X3_RESER	,""			,""				,"S"		,"S"		,"A"		,"R"			,"N"			,""				,""			,""				,""				,""				,""			,""			,""			,""			,"S"		})
Aadd(aSX3Alter,{"AMJ"		,ProxSX3("AMJ","AMJ_UNIORC"),"AMJ_UNIORC"	,"C"		,nTamUniOrc		,0				,"Und. Orc."	,"Und. Pres."	,"Budg. Unit"	,"Unidade Orcamentária"			,"Unidad Presupuestaria"	,"Budgetary Unit"			,"@!"			,"ExistCpo('AMF',,1)"	,X3_USADO_EMUSO	,""				,"AMF"		,1			,X3_RESER	,""			,""				,"S"		,"S"		,"A"		,"R"			,"N"			,""				,""			,""				,""				,""				,""			,""			,""			,""			,"S"		})
Aadd(aSX3Alter,{"AMK"		,ProxSX3("AMK","AMK_UNIORC"),"AMK_UNIORC"	,"C"		,60				,0				,"Und. Orc."	,"Und. Pres."	,"Budg. Unit"	,"Unidade Orcamentária"			,"Unidad Presupuestaria"	,"Budgetary Unit"			,'@!'			,"PcoVldForm()"			,X3_USADO_EMUSO	,""				,"AMF001"	,1			,X3_RESER	,""			,""				,"S"		,"S"		,"A"		,"R"			,"N"			,""				,""			,""				,""				,""				,""			,""			,""			,""			,"S"		})
Aadd(aSX3Alter,{"AMZ"		,ProxSX3("AMZ","AMZ_UNIORC"),"AMZ_UNIORC"	,"C"		,nTamUniOrc		,0				,"Und. Orc."	,"Und. Pres."	,"Budg. Unit"	,"Unidade Orcamentária"			,"Unidad Presupuestaria"	,"Budgetary Unit"			,"@!"			,"ExistCpo('AMF',,1)"	,X3_USADO_EMUSO	,""				,"AMF"		,1			,X3_RESER	,""			,""				,"S"		,"S"		,"A"		,"R"			,"N"			,""				,""			,""				,""				,""				,""			,""			,""			,""			,"S"		})
Aadd(aSX3Alter,{"AL6"		,ProxSX3("AL6","AL6_PLANO")	,"AL6_PLANO"	,"C"		,02				,0				,"Plano"		,"Plan"			,"Plan"			,"Plano"						,"Plan"						,"Plan"						,"@!"			,""						,X3_USADO_EMUSO	,""				,""			,1			,X3_RESER	,""			,""				,"S"		,"S"		,"A"		,"R"			,"N"			,""				,""			,""				,""				,""				,""			,""			,""			,""			,"S"		})

alHelpPor := {"Digite a Unidade Orçamentária."}
alHelpEng := {"Enter Budgetary Unit."}
alHelpSpa := {"Digite la Unidad Presupuestaria."}
PutHelp("PAK2_UNIORC",alHelpPor, alHelpEng, alHelpSpa,.T.)  

alHelpPor := {'Informe neste campo o conteúdo que'		,'indicará a unidade orçamentária. Caso'	,'utilize um valor padrão, este deverá'		,'estar contido entre aspas ou se utilizar'	,'algum campo de tabela do sistema, este'	,'deverá ser precedido do ALIAS->.'			,'Exemplo: "000001" ou AK2->AK2_UNIORC.'}
alHelpEng := {'Enter the content indicating the budget'	,'unit. If a standard value is defined, it'	,'must be enclosed in quotation marks; if'	,'it references any system table field, if'	,'must come after the ALIAS->.'				,'Example: "000001" or AK2->AK2_UNIORC.'}
alHelpSpa := {'Informe en este campo el contenido que'	,'indica la unidad presupuestaria. En el'	,'caso de fijar un valor estandar debe'		,'estar entre parentesis y hacer'			,'referencia a algun campo de la tabla del'	,'sistema, este debe ser precedido de'		,'ALIAS->. Ejemplo "000001" o','AK2->AK2_UNIORC.'}

PutHelp("PAKC_UNIORC",alHelpPor, alHelpEng, alHelpSpa,.T.) 
	
alHelpPor := {"Digite a Unidade Orçamentária."}
alHelpEng := {"Enter Budgetary Unit."}
alHelpSpa := {"Digite la Unidad Presupuestaria."}
PutHelp("PAKD_UNIORC",alHelpPor, alHelpEng, alHelpSpa,.T.) 
	
alHelpPor := {'Informe neste campo o conteúdo que'		,'indicará a unidade orçamentária. Caso'	,'utilize um valor padrão, este deverá'		,'estar contido entre aspas ou se utilizar'	,'algum campo de tabela do sistema, este'	,'deverá ser precedido do ALIAS->.'		,'Exemplo: "000001" ou AK2->AK2_UNIORC.'}
alHelpEng := {'Enter the content indicating the budget'	,'unit. If a standard value is defined, it'	,'must be enclosed in quotation marks; if'	,'it references any system table field, if'	,'must come after the ALIAS->.'				,'Example: "000001" or AK2->AK2_UNIORC.'}
alHelpSpa := {'Informe en este campo el contenido que'	,'indica la unidad presupuestaria. En el'	,'caso de fijar un valor estandar debe'		,'estar entre parentesis y hacer'			,'referencia a algun campo de la tabla del'	,'sistema, este debe ser precedido de'	,'ALIAS->. Ejemplo "000001" o','AK2->AK2_UNIORC.'}
PutHelp("PAKI_UNIORC",alHelpPor, alHelpEng, alHelpSpa,.T.)  
	
alHelpPor := {"Unidade Orçamentária da contingência."}
alHelpEng := {"Contingency Budgetary Unit."}
alHelpSpa := {"Unidad Presupuestaria contingencia."}
PutHelp("PALJ_UNIORC",alHelpPor, alHelpEng, alHelpSpa,.T.)    
	
alHelpPor := {"Código da Unidade Orçamentária."}
alHelpEng := {"Budgetary Unit Code."}
alHelpSpa := {"Codigo de la Unidad Presupuestaria"}
PutHelp("PAMJ_UNIORC",alHelpPor, alHelpEng, alHelpSpa,.T.) 
	
alHelpPor := {"Código da Unidade Orçamentária."}
alHelpEng := {"Budgetary Unit Code."}
alHelpSpa := {"Codigo de la Unidad Presupuestaria"}
PutHelp("PAMK_UNIORC",alHelpPor, alHelpEng, alHelpSpa,.T.)     
	
alHelpPor := {"Digite a Unidade Orçamentária."}
alHelpEng := {"Enter Budgetary Unit."}
alHelpSpa := {"Digite la Unidad Presupuestaria."}
PutHelp("PAMZ_UNIORC",alHelpPor, alHelpEng, alHelpSpa,.T.)
	
alHelpPor := {"Digite o Plano."}
alHelpEng := {"Enter Plan."}
alHelpSpa := {"Digite el Plan."}
PutHelp("PAL6_PLANO",alHelpPor, alHelpEng, alHelpSpa,.T.)
//					X3_ARQUIVO,	X3_ORDEM,						X3_CAMPO  		,X3_TIPO	,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO 		,X3_TITSPA 		,X3_TITENG 		,X3_DESCRIC 				,X3_DESCSPA				,X3_DESCENG			,X3_PICTURE	,X3_VALID 						,X3_USADO  			,X3_RELACAO												,X3_F3 	,X3_NIVEL	,X3_RESERV	,X3_CHECK ,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX									,X3_CBOXSPA								,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN	,X3_INIBRW	,X3_GRPSXG ,X3_FOLDER,X3_PYME
// Controle de grupos de Usuários do Tipo de Bloqueio Orçamentário
Aadd(aSX3Alter,{	"AKJ"	,		ProxSX3("AKJ","AKJ_PRCMRG"),"AKJ_PRCMRG"	,"N"		,05				,2				,"% Margem Blq."	,"% Margen blq"	,"Bl Margin %"	,"Perc. Margem Bloqueio"	,"Porc. margen bloqueo"	,"Block Margim %"		,"@E 99.99"	,"Iif(FindFunction('PCOVldMrg'),PCOVldMrg(),.T.)",X3_USADO_EMUSO		,""									,""			,1			,X3_RESER	,""			,""				,"S"		,"N"		,"A"		,"R"			,"N"			,""				,""											,""											,""									,""				,""			,""								,""			,""			,"S"		})
Aadd(aSX3Alter,{	"AKJ"	,		ProxSX3("AKJ","AKJ_TIPMSG"),"AKJ_TIPMSG"	,"C"		,01				,0				,"Tp. Mensagem"	,"Tp. Mensaje"	,"Message Tp."	,"Tipo de Mensagem"		,"Tipo de mensaje"		,"Message Type"		,"@!"			,"Iif(FindFunction('PCOVldMrg'),PCOVldMrg(),.T.)",X3_USADO_EMUSO		,"'1'"								,""			,1			,X3_RESER	,""			,""				,"S"		,"N"		,"A"		,"R"			,"S"			,""				,"1=Usuários/Adm;2=Administradores"	,"1=Usuario/Adm;2=Adminstradores"		,"1=User/Adm.;2=Administrators"	,""				,""			,""								,""			,""			,"S"		})
Aadd(aSX3Alter,{	"AKJ"	,		ProxSX3("AKJ","AKJ_GRPUSR"),"AKJ_GRPUSR"	,"C"		,06				,0				,"Grp. Usuário"	,"Grp. usuario"	,"User Grp."		,"Grupo de Usuários"		,"Grupo de Usuario"		,"User Group"			,"@!"			,"Iif(FindFunction('PCOVldMrg'),PCOVldMrg(),.T.)",X3_USADO_EMUSO		,""									,"ALB"		,1			,X3_RESER	,""			,""				,"S"		,"N"		,"A"		,"R"			,"S"			,""				,""											,""											,""									,""				,""			,""								,""			,""			,"S"		})
		
alHelpPor := {"Indica a porcentagem da margem para ","aviso de bloqueio orçamentário próximo."}
alHelpEng := {"Indicates the margin percentage for"," warning of next budgetary blocking."}
alHelpSpa := {"Indica el porcentaje de la margen ","para aviso de bloqueo presupuestario"," proximo."}
PutHelp("PAKJ_PRCMRG",alHelpPor, alHelpEng, alHelpSpa,.T.)

alHelpPor := {"Indica se a mensagem de aviso sobre o ","atingimento da margem para bloqueio ","orçamentário será emitida como um aviso"," para o usuário e um e-mail para os ","adminstradores, ou somente um e-mail"," será enviado aos administradores."}
alHelpEng := {"Indicates if warning message about the ","achievement of margin for budgetary ","blocking will be issued as a warning for"," user and an e-mail for administrators, ","or if only an e-mail will be sent ","to administrators."}
alHelpSpa := {"Indica si el mensaje de aviso sobre el ","alcance de la margen para bloqueo ","presupuestario se emitira como un aviso al"," usuario y un e-mail a los administradores"," o solo se enviara un e-mail a ","los administradores. "}
PutHelp("PAKJ_TIPMSG",alHelpPor, alHelpEng, alHelpSpa,.T.)

alHelpPor := {"Indica o grupo de usuários que serão os"," destinatários do e-mail de aviso do"," atingimento da margem de bloqueio ","orçamentário."}
alHelpEng := {"Indicates if user group to be the ","recipient of the e-mail warning ","about the achievement of budgetary"," blocking margin."}
alHelpSpa := {"Indica el grupo de usuarios que seran"," los destinatarios del e-mail ","de aviso de alcance de la margen de"," bloqueo presupuestario."}
PutHelp("PAKJ_GRPUSR",alHelpPor, alHelpEng, alHelpSpa,.T.)

// Cabeçalho do cadastro de grupos de usuários do ambiente Planejamento e Controle Orçamentário
Aadd(aSX3Alter,{	"ALB"	,		ProxSX3("ALB","ALB_FILIAL"),"ALB_FILIAL"	,"C"		,nTamFilial	,0				,"Filial"			,"Surcusal"	,"Branch"			,"Filial do Sistema"		,"Sucursal del Sistema"	,"System Branch"		,"@!"			,""								,X3_USADO_NAOUSADO	,""															,""			,1			,X3_RESER			,""			,""				,"S"		,"S"		,"A"		,"R"			,"N"			,""				,""							,""							,""								,""				,""									,""			,"033"		,""			,"S"		})
Aadd(aSX3Alter,{	"ALB"	,		ProxSX3("ALB","ALB_CODIGO"),"ALB_CODIGO"	,"C"		,06				,0				,"Código"			,"Codigo"		,"Code"			,"Código do Grupo"		,"Codigo del grupo"		,"Group Code"			,"@!"			,"ExistChav('ALB')"			,X3_USADO_EMUSO		,"GetSXEnum('ALB','ALB_CODIGO')"						,""			,1			,X3_RESEROBRIG	,""			,""				,"S"		,"S"		,"V"		,"R"			,"S"			,""				,""							,""							,""								,""				,""									,""			,""			,""			,"S"		})
Aadd(aSX3Alter,{	"ALB"	,		ProxSX3("ALB","ALB_DESCRI"),"ALB_DESCRI"	,"C"		,40				,0				,"Descrição"		,"Descripcion","Description"	,"Descrição do Grupo"	,"Description del grupo"	,"Group Description"	,"@!"			,""								,X3_USADO_EMUSO		,""															,""			,1			,X3_RESEROBRIG	,""			,""				,"S"		,"S"		,"A"		,"R"			,"S"			,""				,""							,""							,""								,""				,""									,""			,""			,""			,"S"		})
Aadd(aSX3Alter,{	"ALB"	,		ProxSX3("ALB","ALB_STATUS"),"ALB_STATUS"	,"C"		,01				,0				,"Status"			,"Estatus"		,"Status"			,"Status do Grupo"		,"Estatus grupo"			,"Group Status"		,"@!"			,""								,X3_USADO_EMUSO		,"'1'"														,""			,1			,X3_RESEROBRIG	,""			,""				,"S"		,"N"		,"A"		,"R"			,"N"			,""				,"1=Ativo;2=Inativo;"	,"1=Activo;2=Inactivo"	,"1=Enable;2=Disable;"		,""				,""									,""			,""			,""			,"S"		})

alHelpPor := {"Filial do Sistema."}
alHelpEng := {"System Branch"}
alHelpSpa := {"Sucursal del Sistema."}
PutHelp("PALB_FILIAL",alHelpPor, alHelpEng, alHelpSpa,.T.)

alHelpPor := {"Código de identificação do grupo de ","usuários do ambiente Planejamento e ","Controle Orçamentário."}
alHelpEng := {"Identification code of user group ","of Budgetary Control and Planning."}
alHelpSpa := {"Codigo de identificacion del grupo"," de usuarios del entorno Planificacion y Control Presupuestario."}
PutHelp("PALB_CODIGO",alHelpPor, alHelpEng, alHelpSpa,.T.)

alHelpPor := {"Descrição do grupo de usuários do ","ambiente Planejamento e Controle ","Orçamentário."}
alHelpEng := {"Description of user group of ","Budgetary Control and Planning"," environment."}
alHelpSpa := {"Descripcion del grupo de usuarios ","del entorno Planificacion ","y Control Presupuestario."}
PutHelp("PALB_DESCRI",alHelpPor, alHelpEng, alHelpSpa,.T.)

alHelpPor := {"Indica o status do grupo de usuários"," do ambiente Planejamento e Controle"," Orçamentário (PCO). As configurações ","possíveis são ativo e inativo, sendo que"," este último impossibilitará a utilização"," do grupo nos processos do ambiente PCO."}
alHelpEng := {"Indicates the status of user group of"," Budgetary Control and Planning (PCO)"," environment. The possible ","configurations are active and ","inactive. The latter disables the"," use of group in processes of"," PCO environment."}
alHelpSpa := {"Indica el estatus del grupo de ","usuarios del entorno Planificacion"," y Control Presupuestario (PCO). ","Las configuraciones posibles son ","activo e inactivo, y este último ","no permitira que se utilice el"," grupo en los procesos del entorno ","PCO."}
PutHelp("PALB_STATUS",alHelpPor, alHelpEng, alHelpSpa,.T.)

// Itens do cadastro de grupos de usuários do ambiente Planejamento e Controle Orçamentário
Aadd(aSX3Alter,{	"ALC"	,		ProxSX3("ALC","ALC_FILIAL"),"ALC_FILIAL"	,"C"		,nTamFilial	,0				,"Filial"			,"Sucursal"	,"Branch"			,"Filial do Sistema"		,"Sucursal del Sistema"	,"System Branch"		,"@!"			,""								,X3_USADO_NAOUSADO	,""														,""			,1			,X3_RESER			,""			,""				,"S"		,"N"		,"A"		,"R"			,"N"			,""				,""							,""				,""								,""				,""									,""			,"033"		,""			,"S"		})
Aadd(aSX3Alter,{	"ALC"	,		ProxSX3("ALC","ALC_GRUPO"),	"ALC_GRUPO"	,"C"		,06				,0				,"Grupo"			,"Grupo"		,"Group"			,"Grupo de Usuários"		,"Grupo de usuarios"		,"User Group"			,"@!"			,"ExistCpo('ALB')"			,X3_USADO_EMUSO		,""														,"ALB"		,1			,X3_RESER			,""			,""				,"S"		,"N"		,"V"		,"R"			,"S"			,""				,""							,""				,""								,""				,""									,""			,""			,""			,"S"		})
Aadd(aSX3Alter,{	"ALC"	,		ProxSX3("ALC","ALC_USUARI"),"ALC_USUARI"	,"C"		,06				,0				,"Usuário"			,"Usuario"		,"User"			,"Usuário"					,"Codigo del usuario"	,"User Code"			,"@!"			,"UsrExist(M->ALC_USUARI)"	,X3_USADO_EMUSO		,""														,"USR"		,1			,X3_RESEROBRIG	,""			,""				,"S"		,"N"		,"A"		,"R"			,"N"			,""				,""							,""				,""								,""				,""									,""			,""			,""			,"S"		})
Aadd(aSX3Alter,{	"ALC"	,		ProxSX3("ALC","ALC_USRNOM"),"ALC_USRNOM"	,"C"		,40				,0				,"Nome"			,"Nombre"		,"Name"			,"Nome do Usuário"		,"Nombre usuario sistema","User Name"			,"@!"			,""								,X3_USADO_EMUSO		,"If(FindFunction('PC111GNUsr'),PC111GNUsr(),'')",""			,1			,X3_RESER			,""			,""				,"S"		,"N"		,"V"		,"V"			,"N"			,""				,""							,""				,""								,""				,"UsrRetName(ALC->ALC_USUARI)"	,""			,""			,""			,"S"		})
Aadd(aSX3Alter,{	"ALC"	,		ProxSX3("ALC","ALC_BLKUSR"),"ALC_BLKUSR"	,"C"		,01				,0				,"Usr. Bloq."		,"Usr. Bloq."	,"Usr. Bl."		,"Usuário Bloqueado"		,"Usuario bloquado"		,"User Blocked"		,"@!"			,"PERTENCE('12')"				,X3_USADO_EMUSO		,"'2'"													,""			,1			,X3_RESER			,""			,""				,"S"		,"N"		,"A"		,"R"			,"N"			,""				,"1=Sim;2=Não;"			,"1=Si;2=No;"	,"1=Yes;2=No;"				,""				,""									,""			,""			,""			,"S"		})
Aadd(aSX3Alter,{	"ALC"	,		ProxSX3("ALC","ALC_ALERTA"),"ALC_ALERTA"	,"C"		,01				,0				,"Rec. Alerta"	,"Rec. Aviso"	,"Rec. Warning"	,"Recebe Alerta"			,"Recibe aviso"			,"Received Warning"	,"@!"			,"PERTENCE('12')"				,X3_USADO_EMUSO		,"'1'"													,""			,1			,X3_RESER			,""			,""				,"S"		,"N"		,"A"		,"R"			,"N"			,""				,"1=Sim;2=Não;"			,"1=Si;2=No;"	,"1=Yes;2=No;"				,""				,""									,""			,""			,""			,"S"		})

alHelpPor := {"Filial do Sistema."}
alHelpEng := {"System Branch."}
alHelpSpa := {"Sucursal del Sistema."}
PutHelp("PALC_FILIAL",alHelpPor, alHelpEng, alHelpSpa,.T.)

alHelpPor := {"Indica o código de identificação do"," grupo de usuários do ambiente ","Planejamento e Controle Orçamentário,"," em que o usuário foi associado."}
alHelpEng := {"Indicates the identification code of"," user group of Budgetary Control"," and Planning environment, where ","user was associated."}
alHelpSpa := {"Indica el codigo de identificacion del"," grupo de usuarios del entorno ","Planificacion y Control ","Presupuestario al cual se"," asocio el usuario."}
PutHelp("PALC_GRUPO",alHelpPor, alHelpEng, alHelpSpa,.T.)

alHelpPor := {"Indica o usuário do sistema que está"," associado com o grupo de usuários ","do ambiente Planejamento e Controle"," Orçamentário."}
alHelpEng := {"Indicates the system user associated"," with the user group of Budgetary"," Control and Planning environment."}
alHelpSpa := {"Indica el usuario del sistema que esta"," asociado al grupo de usuarios ","del entorno Planificacion y Control"," Presupuestario."}
PutHelp("PALC_USUARI",alHelpPor, alHelpEng, alHelpSpa,.T.)

alHelpPor := {"Exibe o nome do usuário do sistema de"," acordo com o código de usuário ","informado no grupo de usuários do ambiente"," Planejamento e Controle Orçamentário, ","em que o usuário foi associado."}
alHelpEng := {"Displays the user name of system ","according to user code entered"," in user group of Budgetary Control"," and Planning environment, where"," user was associated."}
alHelpSpa := {"Exhibe el nombre del usuario del ","sistema de acuerdo con el codigo"," de usuario que se informo en el ","grupo de usuarios del entorno ","Planificacion y Control ","Presupuestario a que se ","asocio el usuario."}
PutHelp("PALC_USRNOM",alHelpPor, alHelpEng, alHelpSpa,.T.)

alHelpPor := {"Indica se o usuário associado ao grupo"," de usuário do ambiente Planejamento"," e Controle Orçamentário, está ","bloqueado."}
alHelpEng := {"Indicates if user associated to user ","group of Budgetary Control and ","Planning (PCO) environment is ","blocked."}
alHelpSpa := {"Indica si el usuario asociado al grupo"," de usuarios del entorno ","Planificacion y Control ","Presupuestario esta bloqueado."}
PutHelp("PALC_BLKUSR",alHelpPor, alHelpEng, alHelpSpa,.T.)

alHelpPor := {"Indica se o usuário do grupo de usuários"," do ambiente Planejamento e Controle"," Orçamentário, receberá algum tipo"," de alerta nos processos do PCO, ","como por exemplo, um e-mail."}
alHelpEng := {"Indicates if user from user group of ","Budgetary Control and Planning ","environment will receive any type"," of warning in PCO processes, as"," for example, an e-mail."}
alHelpSpa := {"Indica si el usuario del grupo de ","usuarios del entorno Planificacion"," y Control Presupuestario recibira ","algun tipo de aviso en los procesos"," del PCO, como, por ejemplo, un ","e-mail."}
PutHelp("PALC_ALERTA",alHelpPor, alHelpEng, alHelpSpa,.T.)

dbSelectArea("SX3")
dbSetOrder(2)

aSort(aSx3,,,{|x,y| x[1]+x[2] < y[1]+y[2]})
ProcRegua(Len(aSX3))

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(PADR(aSX3[i,3],10)) //padr 10 Tamanho do Campo X3_CAMPO
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				If Ascan(aArqUpd,aSX3[i,1]) == 0
					aAdd(aArqUpd,aSX3[i,1])
				EndIf
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If Valtype(aSX3[i][j])=="A"
				 	PutHelp("P" + aSX3[i,3],aSX3[i][j,1], aSX3[i][j,2], aSX3[i][j,3],.T.)
				ElseIf FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next
			dbCommit()
			MsUnLock()
			IncProc(STR0090) // //"Atualizando Dicionario de Dados..."
		EndIf
	EndIf
Next i

aSort(aSX3Alter,,,{|x,y| x[1]+x[2] < y[1]+y[2]})
ProcRegua(Len(aSX3Alter))

For i:= 1 To Len(aSX3Alter)
	If !Empty(aSX3Alter[i][1])
		If !dbSeek(aSX3Alter[i,3])
			lSX3	:= .T.
			If !(aSX3Alter[i,1]$cAlias)
				cAlias += aSX3Alter[i,1]+"/"
				If Ascan(aArqUpd,aSX3Alter[i,1]) == 0
					aAdd(aArqUpd,aSX3Alter[i,1])
				EndIf
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3Alter[i])
				If Valtype(aSX3Alter[i][j])=="A"
				 	PutHelp("P" + aSX3Alter[i,3],aSX3Alter[i][j,1], aSX3Alter[i][j,2], aSX3Alter[i][j,3],.T.)
				ElseIf FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3Alter[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0090) //"Atualizando Dicionario de Dados..."

		Else // Tratamento de alteracao para campos já existentes

			lSX3	:= .T.
			If !(aSX3Alter[i,1]$cAlias)
				cAlias += aSX3Alter[i,1]+"/"
				If Ascan(aArqUpd,aSX3Alter[i,1]) == 0
					aAdd(aArqUpd,aSX3Alter[i,1])
				EndIf
			EndIf

			RecLock("SX3",.F.)
			For j:=1 To Len(aSX3Alter[i])
				If Valtype(aSX3Alter[i][j])=="A"
				 	PutHelp("P" + aSX3Alter[i,3],aSX3Alter[i][j,1], aSX3Alter[i][j,2], aSX3Alter[i][j,3],.T.)
				ElseIf FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3Alter[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc(STR0090) //"Atualizando Dicionario de Dados..."

		EndIf
	EndIf
Next i

// atualizacao para o campo AE8_TPREAL
/* EXEMPLO PARA ACRESCENTAR COMBO BOX
cVar := '1=Custo Medio/FIFO;2=Valor Fixo;3=Folha de Pagamento;4=Nao Calcula'
PCOX3Field("AE8_TPREAL", "X3_CBOX" , cVar + ";5=Valor Fixo Mensal", cVar)
PCOX3Field("AE8_TPREAL", "X3_VALID", 'Pertence("12345")', 'Pertence("1234")')

// atualizacao para o campo AF9_CNVPRV
cVar:="1=Data Base;2=Data Fixa;3=Tx.Media ( 3 Taxas );4=Tx.Media ( 15 Taxas );5=Data Inicio Prv.;6=Data Final Prv."
PCOX3Field("AF9_CNVPRV", "X3_CBOX",  cVar+";7=Informado Usuario", cVar)
PCOX3Field("AF9_CNVPRV", "X3_VALID", 'Pertence("1234567")', 'Pertence("123456 ")')
*/
PCOX3Field("AL4_DESCRI", "X3_RELACAO", 'Posicione("AL3",1,xFilial("AL3")+If(Inclui, M->AL4_CODIGO, AL4->AL4_CODIGO),"AL3_DESCRI")')
PCOX3Field("AL4_TPFAIX", "X3_TRIGGER", "S")
PCOX3Field("AKC_CO", "X3_TAMANHO", 60)
aAdd(aArqUpd,"AKC")  // para provocar alteracao na estrutura da base
PCOX3Field("AKI_CO", "X3_TAMANHO", 60)
aAdd(aArqUpd,"AKI")  // para provocar alteracao na estrutura da base
PCOX3Field("AKW_CHAVER", "X3_TAMANHO", 60)
PCOX3Field("AKW_RELAC" , "X3_TAMANHO", 60)
aAdd(aArqUpd,"AKW")  // para provocar alteracao na estrutura da base

//Correcoes AK2 - Itens do Orcamento
PCOX3Field("AK2_CO"    ,"X3_F3"      ,"AK5"                                                              )
PCOX3Field("AK2_CO"    ,"X3_TRIGGER" ,"S"                                                                )
PCOX3Field("AK2_CC"    ,"X3_TRIGGER" ,"S"                                                                )
PCOX3Field("AK2_CC"    ,"X3_TAMANHO" ,Len(CTT->CTT_CUSTO)                                                )
PCOX3Field("AK2_CC"    ,"X3_GRPSXG"  ,"004"                                                              )
PCOX3Field("AK2_CC"    ,"X3_VALID"   ,"Vazio() .Or. (ExistCpo('CTT',,1) .AND. ValidaCusto( M->AK2_CC ))" )
PCOX3Field("AK2_ITCTB" ,"X3_TRIGGER" ,"S"                                                                )
PCOX3Field("AK2_ITCTB" ,"X3_GRPSXG"  ,"005"                                                              )
PCOX3Field("AK2_ITCTB" ,"X3_VALID"   ,"Vazio() .Or. (ExistCpo('CTD',,1) .AND. ValidItem( M->AK2_ITCTB ))" )
PCOX3Field("AK2_CLVLR" ,"X3_TRIGGER" ,"S"                                                                )
PCOX3Field("AK2_CLVLR" ,"X3_GRPSXG"  ,"006"                                                              )
PCOX3Field("AK2_CLVLR" ,"X3_VALID"   ,"Vazio() .Or. (ExistCpo('CTH',,1) .AND. ValidaCLVL( M->AK2_CLVLR ))" )
PCOX3Field("AK2_VAL"   ,"X3_WHEN"    ,Space(Len(SX3->X3_WHEN))                                           )
PCOX3Field("AK2_IDENT" ,"X3_WHEN"    ,Space(Len(SX3->X3_WHEN))                                           )
If FindFunction("PcoVldFase") //Atualizacao para validacao de fases
	PCOX3Field("AK2_CC"		,"X3_WHEN","PcoVldFase('AMR',AK1->AK1_FASE,'0010',.T.)")
	PCOX3Field("AK2_ITCTB"	,"X3_WHEN","PcoVldFase('AMR',AK1->AK1_FASE,'0011',.T.)")
	PCOX3Field("AK2_CLVLR"	,"X3_WHEN","PcoVldFase('AMR',AK1->AK1_FASE,'0012',.T.)")
EndIf
If FindFunction("PcoVldFCO")
	PCOX3Field("AK2_CLASSE"	,"X3_WHEN","PcoVldFCO()")
EndIf
aAdd(aArqUpd,"AK2")  // para provocar alteracao na estrutura da base

//Correcoes AKR - Simulacoes Planilha Orcamento
PCOX3Field("AKR_ORCAME", "X3_TRIGGER", "S")
aAdd(aArqUpd,"AKR")

PCOX3Field("AMY_CODUNI", "X3_TRIGGER", "S")

PCOX3Field("AKD_CO", "X3_VALID"  , 'ExistCpo("AK5") .And. A050VldCO( M->AKD_CO )' )
PCOX3Field("AKD_ID", "X3_USADO"  , "€€€€€€€€€€€€€€ " )
PCOX3Field("AKD_ID", "X3_RESERV" , "–À"  )
PCOX3Field("AKD_CC", "X3_TAMANHO", Len(CTT->CTT_CUSTO))
PCOX3Field("AKD_CC"		, "X3_GRPSXG", "004" )
PCOX3Field("AKD_ITCTB"	, "X3_GRPSXG", "005" )
PCOX3Field("AKD_CLVLR"	, "X3_GRPSXG", "006" )
aAdd(aArqUpd,"AKD")  // para provocar alteracao na estrutura da base   

PCOX3Field("AKA_CHAVE", "X3_TAMANHO", 150)
aAdd(aArqUpd,"AKA")  // para provocar alteracao na estrutura da base

PCOX3Field("AK1_CODIGO", "X3_VALID", 'ExistChav("AK1")', "")

PCOX3Field("AKD_IDENT", "X3_WHEN", Space(Len(SX3->X3_WHEN)))
PCOX3Field("AKI_TIPO", "X3_CBOX", Space(Len(SX3->X3_CBOX)))
PCOX3Field("AKI_TIPO", "X3_CBOXSPA", Space(Len(SX3->X3_CBOXSPA)))
PCOX3Field("AKI_TIPO", "X3_CBOXENG", Space(Len(SX3->X3_CBOXENG)))
PCOX3Field("AKD_IDREF", "X3_PICTURE", "@S30")
PCOX3Field("AL4_NIVEL", "X3_F3", "AKW1")

PCOX3Field("AKC_CO"    , "X3_F3", "AK5001")
PCOX3Field("AKC_CLASSE", "X3_F3", "AK6001")
PCOX3Field("AKC_OPER"  , "X3_F3", "AKF001")
PCOX3Field("AKC_TPSALD", "X3_F3", "AL2001")
PCOX3Field("AKC_CC"    , "X3_F3", "CTT001")
PCOX3Field("AKC_ITCTB" , "X3_F3", "CTD001")
PCOX3Field("AKC_CLVLR" , "X3_F3", "CTH001")

PCOX3Field("AKI_CO"    , "X3_F3", "AK5001")
PCOX3Field("AKI_CLASSE", "X3_F3", "AK6001")
PCOX3Field("AKI_OPER"  , "X3_F3", "AKF001")
PCOX3Field("AKI_TPSALD", "X3_F3", "AL2001")
PCOX3Field("AKI_CC"    , "X3_F3", "CTT001")
PCOX3Field("AKI_ITCTB" , "X3_F3", "CTD001")
PCOX3Field("AKI_CLVLR" , "X3_F3", "CTH001")

PCOX3Field("AKI_TIPO"  , "X3_VALID"  , "NaoVazio()")
PCOX3Field("AKI_TIPO"  , "X3_CBOX"   , '"1"=Credito;"2"=Debito'  )
PCOX3Field("AKI_TIPO"  , "X3_CBOXSPA", '"1"=Ingreso;"2"=Gasto'   )
PCOX3Field("AKI_TIPO"  , "X3_CBOXENG", '"1"=Receipt;"2"=Expense' )
//If TamSx3("AKI_TIPO")[1] == 1
If Posicione("SX3", 2, "AKI_TIPO", "X3_TAMANHO") == 1
	PCOX3Field("AKI_TIPO"  , "X3_TAMANHO",  3 )
Endif
aAdd(aArqUpd,"AKI")  // para provocar alteracao na estrutura da base

PCOX3Field("AKC_TIPO"  , "X3_VALID"  , "NaoVazio()")
PCOX3Field("AKC_TIPO"  , "X3_CBOX"   , '"1"=Credito;"2"=Debito'  )
PCOX3Field("AKC_TIPO"  , "X3_CBOXSPA", '"1"=Ingreso;"2"=Gasto'   )
PCOX3Field("AKC_TIPO"  , "X3_CBOXENG", '"1"=Receipt;"2"=Expense' )
//If TamSx3("AKC_TIPO")[1] == 1
If Posicione("SX3", 2, "AKC_TIPO", "X3_TAMANHO") == 1
	PCOX3Field("AKC_TIPO"  , "X3_TAMANHO", 3 )
Endif
aAdd(aArqUpd,"AKC")  // para provocar alteracao na estrutura da base

PCOX3Field("AKJ_TPSLD"  , "X3_TITULO", "Tp.Apuracao")
PCOX3Field("AKJ_NIVPR"  , "X3_F3"    , "AKW2")
PCOX3Field("AKJ_NIVRE"  , "X3_F3"    , "AKW2")
PCOX3Field("AKJ_NIVPR"  , "X3_VALID" , 'ExistCpo("AKW",Posicione("AL3",1,xFilial("AL3")+M->AKJ_PRVCFG,"AL3_CONFIG")+M->AKJ_NIVPR)' )
PCOX3Field("AKJ_NIVRE"  , "X3_VALID" , 'ExistCpo("AKW",Posicione("AL3",1,xFilial("AL3")+M->AKJ_REACFG,"AL3_CONFIG")+M->AKJ_NIVRE)' )

PCOX3Field("AL6_CPOITE"  , "X3_USADO" , "€€€€€€€€€€€€€€ " )
PCOX3Field("AL6_CPOMOV"  , "X3_USADO" , "€€€€€€€€€€€€€€ " )
PCOX3Field("AL6_CPOITE"  , "X3_RESERV" , "–À" )
PCOX3Field("AL6_CPOMOV"  , "X3_RESERV" , "–À" )

PCOX3Field("AKJ_TPSLD", "X3_CBOX","1=Semanal;2=Quinzenal;3=Mensal;4=Bimestral;5=Semestral;6=Anual;7=Trimestral")
PCOX3Field("AKJ_TPSLD", "X3_CBOXSPA", "1=Semanal;2=Quincenal;3=Mensual;4=Bimestral;5=Semestral;6=Anual;7=Trimestral")
PCOX3Field("AKJ_TPSLD", "X3_CBOXENG", "1=Weekly;2=Fortnightly;3=Monthly;4=Bimonthly;5=Semester;6=Annual;7=Quarterly")
PCOX3Field("AKJ_TPSLD", "X3_VALID", 'Pertence("1234567")')

PCOX3Field("AKC_CO", "X3_GRPSXG", '')
PCOX3Field("AKI_CO", "X3_GRPSXG", '')
PCOX3Field("AKD_VALOR1", "X3_PICTURE", "@E 999,999,999.99")
PCOX3Field("AKD_VALOR2", "X3_PICTURE", "@E 999,999,999.99")
PCOX3Field("AKD_VALOR3", "X3_PICTURE", "@E 999,999,999.99")
PCOX3Field("AKD_VALOR4", "X3_PICTURE", "@E 999,999,999.99")
PCOX3Field("AKD_VALOR5", "X3_PICTURE", "@E 999,999,999.99")

PCOX3Field("AKX_CC_INI"	, "X3_GRPSXG", "004" )
PCOX3Field("AKX_CC_FIN"	, "X3_GRPSXG", "004" )
aAdd(aArqUpd,"AKX")  // para provocar alteracao na estrutura da base

PCOX3Field("AKY_IC_INI"	, "X3_GRPSXG", "005" )
PCOX3Field("AKY_IC_FIN"	, "X3_GRPSXG", "005" )
aAdd(aArqUpd,"AKY")  // para provocar alteracao na estrutura da base

PCOX3Field("AKV_CV_INI"	, "X3_GRPSXG", "006" )
PCOX3Field("AKV_CV_FIN"	, "X3_GRPSXG", "006" )
aAdd(aArqUpd,"AKV")  // para provocar alteracao na estrutura da base

PCOX3Field("AL5_CELULA"	, "X3_RESERV", "–€" )
aAdd(aArqUpd,"AL5")  // para provocar alteracao na estrutura da base

// inclusao para tratamento na planilha orçamentaria de periodos para orçamento:
// - diario
// - trimestral
PCOX3Field("AK1_TPPERI" , "X3_VALID"   ,"Pertence('12345678')")
PCOX3Field("AK1_TPPERI" , "X3_CBOX"    ,"1=Semanal;2=Quinzenal;3=Mensal;4=Bimestral;5=Semestral;6=Anual;7=Diario;8=Trimestral")
PCOX3Field("AK1_STATUS" , "X3_RELACAO" ,'"1"')
PCOX3Field("AK1_FASE"	,"X3_OBRIGAT","")
//

// Permissao para alterar ordem dos campos da AKD, menos AKD_SEQ e FILIAL
PCOX3Field("AKD_PROCES"	, "X3_RESERV" , "–À"  )
PCOX3Field("AKD_CHAVE"	, "X3_RESERV" , "–À"  )
PCOX3Field("AKD_ITEM"	, "X3_RESERV" , "–À"  )
PCOX3Field("AKD_USER"	, "X3_RESERV" , "–À"  )
PCOX3Field("AKD_CODPLA"	, "X3_RESERV" , "–À"  )
PCOX3Field("AKD_VERSAO"	, "X3_RESERV" , "–À"  )
PCOX3Field("AKD_CC"		, "X3_RESERV" , "–À"  )
PCOX3Field("AKD_ITCTB"	, "X3_RESERV" , "–À"  )
PCOX3Field("AKD_CLVLR"	, "X3_RESERV" , "–À"  )

aAdd(aArqUpd,"AK1")  // para provocar alteracao na estrutura da base

PCOX3Field("AL1_CHAVER"	, "X3_RESERV" , "–À")

PCOX3Field("ALV_CODIGO" , "X3_VALID",  "ExistChav('ALV')" )
// Alteração dos campos da ALV (Planejamento) para que se tornem obrigatorios
PCOX3Field("ALV_TPPERI"	, "X3_RESERV" , "‡€"  )
PCOX3Field("ALV_INIPER"	, "X3_RESERV" , "‡€"  )
PCOX3Field("ALV_FIMPER"	, "X3_RESERV" , "‡€"  )

PCOX3Field("AM3_VALOR"	, "X3_USADO" , "€€€€€€€€€€€€€€ "  )
PCOX3Field("AM3_VALOR"	, "X3_WHEN" , ""  )
PCOX3Field("ALP_NRPERI"	, "X3_RESERV" , "žA"  )

// So atualiza se já microu para o Release 1.3
If FindFunction("PCOLayer") .and. AliasInDic("AM2") .and. AliasInDic("AM8")

	PCOX3Field("ALP_TIPO", "X3_TAMANHO"  , 20 )
	PCOX3Field("ALP_TPDESC", "X3_VISUAL"  , "A" )
	aAdd(aArqUpd,"ALP")  // para provocar alteracao na estrutura da base
	PCOX3Field("ALR_CODPRO", "X3_USADO"  , "" )
	PCOX3Field("ALR_DESCPR", "X3_USADO"  , "" )
	PCOX3Field("ALX_AM2ID"  , "X3_TAMANHO",  8 )
	aAdd(aArqUpd,"ALX")  // para provocar alteracao na estrutura da base
	PCOX3Field("AM3_GRUPO"  , "X3_VALID",  "ExistChav('AM3')" )
	PCOX3Field("AM3_PERC"  , "X3_RESERV",  "‡€" )
	PCOX3Field("AMA_GODIGO" , "X3_VALID",  "ExistChav('AMA')" )

Endif

/* campos do ponto de bloqueio para serem usados e alteráveis 04/01/10 */
PCOX3Field("AKA_GRADE"	, "X3_USADO" , "€€€€€€€€€€€€€€ "  )
PCOX3Field("AKA_VLDBLQ"	, "X3_USADO" , "€€€€€€€€€€€€€€ "  )
PCOX3Field("AKA_CHVCTG"	, "X3_USADO" , "€€€€€€€€€€€€€€ "  )
PCOX3Field("AKA_CHVCTG"	, "X3_VISUAL" , "A"  )

PCOX3Field("ALV_CFGPLN"	,"X3_OBRIGAT","")
PCOX3Field("ALV_CFGPLN"	,"X3_VALID"	 ,"Empty(M->ALV_CFGPLN) .or. ExistCpo('AMB',M->ALV_CFGPLN)")

PCOX3Field("AMX_DSCPLN"	,"X3_RELACAO","IIF(EMPTY(AMX->AMX_PLNORC),'',AK1->(GETADVFVAL('AK1','AK1_DESCRI',XFILIAL('AK1')+AMX->AMX_PLNORC,1)))")
PCOX3Field("AMX_DTENC"	,"X3_RELACAO","IIF(EMPTY(AMX->AMX_PLNORC),STOD(''), AK1->(GETADVFVAL('AK1','AK1_FIMPER',XFILIAL('AK1')+AMX->AMX_PLNORC,1)))")
PCOX3Field("AMX_TOTAL"	,"X3_RELACAO","IIF(EMPTY(AMX->AMX_PLNORC),0,SumRange(AMX->AMX_PLNORC))")

PCOX3Field("AMM_DSCPLN"	,"X3_RELACAO","IIF(EMPTY(AMM->AMM_PLNORC),'',ALV->(GETADVFVAL('ALV','ALV_DESCRI',XFILIAL('ALV')+AMM->AMM_PLNORC,1)))")
PCOX3Field("AMM_DTENC"	,"X3_RELACAO","IIF(EMPTY(AMM->AMM_PLNORC),STOD(''), ALV->(GETADVFVAL('ALV','ALV_FIMPER',XFILIAL('ALV')+AMM->AMM_PLNORC,1)))")
PCOX3Field("AMM_TOTAL"	,"X3_RELACAO","IIF(EMPTY(AMM->AMM_PLNORC),0,PCOA011TOT(AMM->AMM_PLNORC))")

//Atualizacao necessaria para rotina revisao do planejamento - fonte pcoa121
PCOX3Field("ALW_PLANEJ"	,"X3_BROWSE","S")
PCOX3Field("ALW_REVISA"	,"X3_BROWSE","S")
PCOX3Field("ALW_DATAI"	,"X3_BROWSE","S")
PCOX3Field("ALW_HORAI"	,"X3_BROWSE","S")
PCOX3Field("ALW_DATAF"	,"X3_BROWSE","S")
PCOX3Field("ALW_HORAF"	,"X3_BROWSE","S")
PCOX3Field("ALW_USERI"	,"X3_BROWSE","S")
PCOX3Field("ALW_NOMEI"	,"X3_BROWSE","S")
PCOX3Field("ALW_USERF"	,"X3_BROWSE","S")
PCOX3Field("ALW_NOMEF"	,"X3_BROWSE","S")

PCOX3Field("AME_FILIAL","X3_INIBRW","")
PCOX3Field("AME_FILIAL","X3_GRPSXG","033")
PCOX3Field("AMF_FILIAL","X3_INIBRW","")
PCOX3Field("AMF_FILIAL","X3_GRPSXG","033")
PCOX3Field("AMG_FILIAL","X3_INIBRW","")
PCOX3Field("AMG_FILIAL","X3_GRPSXG","033")
PCOX3Field("AMH_FILIAL","X3_INIBRW","")
PCOX3Field("AMH_FILIAL","X3_GRPSXG","033")
PCOX3Field("AMI_FILIAL","X3_INIBRW","")
PCOX3Field("AMI_FILIAL","X3_GRPSXG","033")
PCOX3Field("AMM_FILIAL","X3_INIBRW","")
PCOX3Field("AMM_FILIAL","X3_GRPSXG","033")
PCOX3Field("AMO_FILIAL","X3_INIBRW","")
PCOX3Field("AMO_FILIAL","X3_GRPSXG","033")
PCOX3Field("AMO_MSG","X3_INIBRW","")
PCOX3Field("AMO_MSG","X3_GRPSXG","033")
PCOX3Field("AMP_FILIAL","X3_INIBRW","")
PCOX3Field("AMP_FILIAL","X3_GRPSXG","033")
PCOX3Field("AMQ_FILIAL","X3_INIBRW","")
PCOX3Field("AMQ_FILIAL","X3_GRPSXG","033")
PCOX3Field("AMR_FILIAL","X3_INIBRW","")
PCOX3Field("AMR_FILIAL","X3_GRPSXG","033")
PCOX3Field("AMT_FILIAL","X3_INIBRW","")
PCOX3Field("AMT_FILIAL","X3_GRPSXG","033")
PCOX3Field("AMU_FILIAL","X3_INIBRW","")
PCOX3Field("AMU_FILIAL","X3_GRPSXG","033")
PCOX3Field("AMX_FILIAL","X3_INIBRW","")
PCOX3Field("AMX_FILIAL","X3_GRPSXG","033")
PCOX3Field("AMY_FILIAL","X3_INIBRW","")
PCOX3Field("AMY_FILIAL","X3_GRPSXG","033")

PCOX3Field("AKC_NOMEPR","X3_RELACAO",'Posicione("AK8",1,xFIlial("AK8")+M->AKB_PROCESS,"AK8_DESCRI")')
PCOX3Field("AMK_NOMEPR","X3_RELACAO",'Posicione("AK8",1,xFIlial("AK8")+M->AKB_PROCESS,"AK8_DESCRI")')
PCOX3Field("AMK_NOMEPR","X3_BROWSE","N")
PCOX3Field("AMK_PROCES","X3_BROWSE","N")

PCOX3Field("AKC_CO","X3_RESERV", X3_RESER)
PCOX3Field("AKC_CC","X3_RESERV", X3_RESER_NUMERICO)
PCOX3Field("AKC_ITCTB","X3_RESERV", X3_RESER_NUMERICO)
PCOX3Field("AKC_CLVLR","X3_RESERV", X3_RESER_NUMERICO)

//AKC_CO, AKC_CC, AKC_ITCTB e AKC_CLVLR


PCOX3Field("ALV_CFGPLN","X3_VALID","ExistCpo('AMB')")

PCOX3Field("AMO_MSG","X3_GRPSXG",' ')

PCOX3Field("AK1_MEMO","X3_BROWSE","N")
PCOX3Field("AK1_MEMO","X3_TITSPA","Nota")
PCOX3Field("AK1_MEMO","X3_TITENG","Note")
PCOX3Field("AK1_MEMO","X3_DESCSPA","Nota")
PCOX3Field("AK1_MEMO","X3_DESCENG","Note")

// TDWMYJ Controle de visualizacao de itens do orcamento
PCOX3Field("AKX_DIREIT","X3_VALID","Pertence('0123')")
PCOX3Field("AKX_DIREIT","X3_CBOX","0=Nao Visualiza;1=Visualizar;2=Alterar;3=Controle Total")

PCOX3Field("AKY_DIREIT","X3_VALID","Pertence('0123')")
PCOX3Field("AKY_DIREIT","X3_CBOX","0=Nao Visualiza;1=Visualizar;2=Alterar;3=Controle Total")

PCOX3Field("AKV_DIREIT","X3_VALID","Pertence('0123')")
PCOX3Field("AKV_DIREIT","X3_CBOX","0=Nao Visualiza;1=Visualizar;2=Alterar;3=Controle Total")

If lSX3
	PCOGrvTxt( STR0091 + cAlias + CRLF ) //'Tabelas atualizadas : '
EndIf

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("AKJ_NIVPR")
	RecLock("SX3")
	SX3->X3_VALID 	:= "PCOVLBLQ() .and. ExistCpo('AKW',M->AKJ_CONFIG+M->AKJ_NIVPR,1)"
	MsUnLock()
Endif

DbSelectArea("SX3")
dbSetOrder(2)
If DbSeek("AKD_IDREF")
	RecLock("SX3",.F.)
	Replace X3_VALID WITH ""
	MsUnlock()
EndIf

DbSelectArea("SX3")
dbSetOrder(2)
If DbSeek("AKD_CC")
	RecLock("SX3",.F.)
	Replace X3_VALID WITH "Vazio() .Or. (ExistCpo('CTT',,1) .AND. ValidaCusto( M->AKD_CC ))                                                                "
	MsUnlock()
EndIf

DbSelectArea("SX3")
dbSetOrder(2)
If DbSeek("ALM_ITEM")
	RecLock("SX3",.F.)
	Replace X3_RESERV WITH "š€"
	MsUnlock()
	aAdd(aArqUpd,"ALM")
EndIf

PCOGrvTxt( " Fim da Atualizacao" + " SX3" + CRLF + CRLF)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCOAtuSX5 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PCO                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PCOAtuSX5()
//  "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"

Local aSX5   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

PCOGrvTxt( " Inicio da Atualizacao" + " SX5" + CRLF)

If (cPaisLoc == "BRA")
	aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
Else
	aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
EndIf

ProcRegua(Len(aSX5))

dbSelectArea("SX5")
dbSetOrder(1)
For i:= 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
		If !dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3])
			RecLock("SX5",.T.)

			For j:=1 To Len(aSX5[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc(STR0092) // // //"Atualizando Tabelas..."
		EndIf
	EndIf
Next i

PCOGrvTxt( " Fim da Atualizacao" + " SX5" + CRLF + CRLF)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCOAtuSX6 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PCO                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PCOAtuSX6(clCodFil)

Local llSx6			:= .F.	//Verifica se houve atualizacao
Local alSx6			:= {}	//Array que armazenara os índices
Local alEstrut		:= {}	//Array com a estrutura da tabela SX6
Local nlI			:= 0	//Contador para laco
Local nlJ			:= 0	//Contador para laco
Local clAlias		:= ''
Local nTamFilial	:= PcoTamSXG("033",2)

PCOGrvTxt( " Inicio da Atualizacao" + " SX6" + CRLF)

If (cPaisLoc == "BRA")
	alEstrut := { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
					"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
Else
	alEstrut := { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
					"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
EndIf

AAdd(alSx6,{Space(nTamFilial),"MV_PCOCTCA","C",;
			"Define se o cancelamento de Contingencia deve" ,"Define se o cancelamento de Contingencia deve" ,"Define se o cancelamento de Contingencia deve",;
			" cancelar todos os niveis ou apenas o atual "  ," cancelar todos os niveis ou apenas o atual  " ," cancelar todos os niveis ou apenas o atual " ,;
			"1=Todos, 2=Nivel Atual(Default)."              ,"1=Todos, 2=Nivel Atual(Default)."              ,"1=Todos, 2=Nivel Atual(Default)."             ,;
			"2","2","2",;
			"S","S"})

aAdd(alSx6,{Space(nTamFilial),"MV_PCODEC","N",;
			"Quantidade de decimais no resultado final do" ,"Cantidad de decimales en el resultado final del" ,"Number of decimal places at the end of the",;
			"interpretador"                                ,"interpretador"                                   ,"interpreter"                               ,;
			""                                             ,""                                                ,""                                          ,;
			"2","2","2",;
			"S","S"})

aAdd(alSx6,{Space(nTamFilial),"MV_PCOORCI","C",;
			"Fase inicial das planilhas orcamentarias incluidos" ,"Fase inicial de las Planillas de Presupuestos"       ,"Initial phase of the Budgetary Worksheet included on",;
			"no modulo SIGAPCO. Devera ser preenchido com um"    ,"incluidas en el módulo SIGAPCO. Debe ser llenado"    ,"SIGAPCO module. It has to be filled with a valid"    ,;
			"codigo valido do cadastro de fase orcamentaria."    ,"con un código válido del registro de fases de pres." ,"code from the budgetary phase file."                 ,;
			"001","001","001",;
			"S","S"})

aAdd(alSx6,{Space(nTamFilial),'MV_LOCPCO','C',;
			'Path XML padrão para Integração Planejamento' ,'' ,'',;
			'Path XML padrão para Integração Planejamento' ,'' ,'',;
			''                                             ,'' ,'',;
			'\IntegraPCO\','\IntegraPCO\','\IntegraPCO\',;
			'S','S'} )

aAdd(alSx6,{Space(nTamFilial),'MV_LOCEPCO','C',;
			'Path XMLs processados com Falha' ,'' ,'',;
			'Path XMLs processados com Falha' ,'' ,'',;
			''                                ,'' ,'',;
			'\IntegraPCO\LidosErro\','\IntegraPCO\LidosErro\','\IntegraPCO\LidosErro\',;
			'S','S'} )

aAdd(alSx6,{Space(nTamFilial),'MV_LOCOPCO','C',;
			'Path XMLs processados com Sucesso' ,'' ,'',;
			'Path XMLs processados com Sucesso' ,'' ,'',;
			''                                  ,'' ,'',;
			'\IntegraPCO\LidosOk\','\IntegraPCO\LidosOk\','\IntegraPCO\LidosOk\',;
			'S','S'} )

//27/09/2010
aAdd(alSx6,{Space(nTamFilial),"MV_PCOUNI","C",;
			"Contem o codigo de usuarios que terao autorizacao"  ,"Que contiene el código de usuario que le permitirá"    ,"It contains the user code that will be allowed to",;
			"de gerenciar o cadastro de Unidades Orcamentarias." ,"gestionar el registro de las unidades de presupuesto." ,"manage the registration of budget units."         ,;
			""                                                   ,""                                                      ,""                                                 ,;
			"000000","000000","000000",;
			"S","S"})

aAdd(alSx6,{Space(nTamFilial),"MV_VLRPLAN","L",;
			"Define se a validacao do valor limite entre"        ,"" ,"",;
			"planilha e projeto sera usada (T = Ativa validacao" ,"" ,"",;
			"e F = Desativa)"                                    ,"" ,"",;
			"F","F","F",;
			"S","S"})

aAdd(alSx6,{Space(nTamFilial),"MV_PCOPRO","C",;
			"Codigo dos usuarios com direitos de gerenciar"	,"Código de los usuarios con derechos de gestión de" ,"Code of users with rights to manage projects",;
			"projetos"                                      ,"proyectos"                                         ,""                                            ,;
			""                                              ,""                                                  ,""                                            ,;
			"000000","000000","000000",;
			"S","S"})

aAdd(alSx6,{Space(nTamFilial),"MV_LPLAPCO","N",;
			"Quantidade limite para as planilhas da simulação" ,"Cantidad limite para las planillas de simulacion" ,"Limit for the budget simulation worksheet.",;
			"orçamentaria."                                    ,"presupuestaria."                                  ,""                                          ,;
			""                                                 ,""                                                 ,""                                          ,;
			"5","5","5",;
			"S","S"})

aAdd(alSx6,{Space(nTamFilial),"MV_PCOEXFS","C",;
			"Define se SIGAPCO vai utilizar o controle de fase" ,"Define si SIGAPCO utilizara el control de fase" ,"Establishes if SIGAPCO uses step control",;
			"seja Orçamentária ou Planejamento"                 ,"ya sea Presupuestaria o Planificacion"          ,"Budgetary or Planning"                   ,;
			"Se '1' utiliza, se '2' não utiliza."               ,""                                               ,""                                        ,;
			"2","2","2",;
			"S","S"})

//05/04/2011
aAdd(alSx6,{Space(nTamFilial),"MV_PCODELR","C",;
			"Deleta movimentos orçamentarios invalidos no repro" ,"Borra movimentos presupuestarios invalidos en" ,"Excludes Budget transactions invalid when",;
			"cessamento de lançamentos? 1=Não, 2=Sim."           ,"el reprocessamiento de asientos 1=No,2=Si"     ,"processing entries?1=No,2=Yes"            ,;
			""                                                   ,""                                              ,""                                         ,;
			"1","1","1",;
			"S","S"})

//20/05/2011
aAdd(alSx6,{Space(nTamFilial),"MV_PCOTHRE","N",;
			"Numero de Threads utilizadas no reprocessamento de" ,"Número de hilos utilizados en la reelaboración" ,"Number of threads used in the reprocessing",;
			" lançamentos."                                      ," de las emisiones."                             ," of releases."                             ,;
			""                                                   ,""                                               ,""                                          ,;
			"1","1","1",;
			"S","S"})

aAdd(alSx6,{Space(nTamFilial),"MV_PCOLIMI","N",;
			"Numero de registros processados dentro de uma tran" ,"Número de registros procesados ??en una base " ,"Number of records processed within a ",;
			"sação do banco de dados.      "                     ,"de datos"                                      ,"transaction database."                ,;
			""                                                   ,""                                              ,""                                     ,;
			"9999","9999","9999",;
			"S","S"})

aAdd(alSx6,{Space(nTamFilial),"MV_PCOPROC","C",;
			"Processos de lançamentos que pode ser executadas   " ,"Proceso/asientos que se pueden realizar por  " ,"Process releases that can be performed",;
			"por procedure (processo/item). "                     ,"el procedure (procesos/items)."              ,"by procedure (process and items)."   ,;
			""                                                   ,""                                               ,""                                     ,;
			"00008201|","00008201|","00008201|",;
			"S","S"})

// 23/08/2011
aAdd(alSx6,{Space(nTamFilial),"MV_PCOCAPL","C",;
			"Permite ou bloqueia o acesso ao Controle do Planej" ,"Permite o bloquea el acceso al control de Planif." ,"Enables or blocks the access to Planning",;
			"amento. 1=Permite, 2=Bloqueia."                     ,"icacion. 1=Permite, 2=Bloquea."                    ,"Control. 1=Enables,2=Blocks."            ,;
			""                                                   ,""                                                  ,""                                        ,;
			"2","2","2",;
			"S","S"})
			
aAdd(alSx6,{Space(nTamFilial),"MV_PCOBLRM","C",;
			"Indica se deve bloquear a revisão de valores"		,"Indica si debe bloquear la revision de valores"	 ,"Indicates whether to block review of amounts"	  ,;
			"orçados na revisão da planilha orçamentária."       ,"presup. en lça revis. de la planilla presupuestaria"," quoted in the budget worksheet review." ,;
			""                                                   ,""                                                  ,""                                        ,;
			"0","0","0",;
			"S","N"})
			
aAdd(alSx6,{Space(nTamFilial),"MV_PCOMED","C",;
			"Define se no processamento do cubo sera medido o "  ,"Define se no processamento do curo será medido o " ,"Define if during the cube processind ir measures ",;
			"atempo de execucao da PcoRunCube()               "  ,"tempo de execução da PcoRunCube()"                 ,"the runtime of PcoRunCube()"             ,;
			""                                                   ,""                                                  ,""                                        ,;
			"1","1","1",;
			"S","S"})
			
aAdd(alSx6,{Space(nTamFilial),"MV_PCOGRAF","C",;
			"Pergunta nome do gráfico para salvar"				,"Pregunta nombre del grafico para grabar"			,"Query graph name in order to save."		  ,;
			"" 									                     ,""              											,"" 								            ,;
			""                                                   ,""														,""                                        ,;
			"2","2","2",;
			"S","S"})  
			
			
//04/03/2013
aAdd(alSx6,{Space(nTamFilial),"MV_PCO520L","N",;
			"Altera a estrutura do campo ALM_ITEM para" ,"Cambio de la estructura de la ALM_ITEM campo " ,"Changing the structure of the field ALM_ITEM ",;
			"que seja possível alterar seu tamanho. "                  ,"para que pueda cambiar su tamaño."                   ,"so you can change its size."                ,;
			""                                                   ,""                                              ,""                                     ,;
			"9999999","9999999","9999999",;
			"S","S"})
			
//26/04/2013
aAdd(alSx6,{Space(nTamFilial),"MV_PCOTHRD","N",;
			"Numero de Threads utilizadas no reprocessamento do" ,"Número de hilos utilizados en la reelaboración" ,"Number of threads used in the reprocessing",;
			" saldos dos cubos."                                  ," de los saldos de los cubos."                   ," of balances of cubes."                    ,;
			""                                                   ,""                                               ,""                                          ,;
			"2","2","2",;
			"S","S"})			
aAdd(alSx6,{Space(nTamFilial),"MV_PCOMTHR","N",;
			"1 - Utiliza recurso de multi thread, " ,"1 - Utiliza recurso de multi Thread, ","1 - Uses multi thread feature,",;
			"0 - Não utiliza o recurso."            ,"0 - No utiliza este recurso "         ,"0 - Does not use the resource.",;
			""                                      ,""                                     ,""                              ,;
			"0","0","0",;
			"S","S"})
			
aAdd(alSx6,{Space(nTamFilial),"MV_PCOTLS","L",;
			"Parametro que define o envio de e-mail através do " ,"" ,"",;
			"protocolo TLS, no workflow do controle de saldo "   ,"" ,"",;
			"de contingencia."                                   ,"" ,"",;
			"F","F","F",;
			"S","S"})			

dbSelectArea("SX6")
SX6->(DbSetOrder(1))

For nlI := 1 To Len(alSx6)
	If !Empty(alSx6[nlI,2])
		If !DbSeek(Space(nTamFilial) + alSx6[nlI,2])
			RecLock("SX6",.T.)
			llSx6 := .T.
			aAdd(aArqUpd,alSx6[nlI,1])
	
			If llSx6
				If !(alSx6[nlI,2] $ clAlias)
					clAlias += alSx6[nlI,2]+" / "
				EndIf
			EndIf
	
			For nlJ :=1 To Len(alSx6[nlI])
				If FieldPos(alEstrut[nlJ])>0
					FieldPut(FieldPos(alEstrut[nlJ]),alSx6[nlI,nlJ])
				EndIf
			Next nlJ
			MsUnLock()
		EndIf
		
		IncProc(STR0093) // //"Atualizando Parametros..."
	EndIf
Next nlI

If llSx6
	clAlias := SubStr(clAlias,1,Len(clAlias)-3)
	PCOGrvTxt( STR0094+clAlias+CRLF ) //'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : ' 
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Correcoes de parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX6")
dbSetOrder(1)
If dbSeek (xFilial("SX6")+"MV_PCODEC" )
	RecLock("SX6",.F.)
	SX6->X6_DESCRIC	:= "Quantidade de decimais no resultado final do"
	SX6->X6_DSCSPA	:= "Cantidad de decimales en el resultado final del"
	SX6->X6_DSCENG	:= "Number of decimal places at the end of the"
	SX6->X6_DESC1	:= "interpretador."
	SX6->X6_DSCSPA1	:= "interpretador."
	SX6->X6_DSCENG1	:= "interpreter."
	MsUnLock()
EndIf

dbSelectArea("SX6")
dbSetOrder(1)
If dbSeek (xFilial("SX6")+"MV_LPLAPCO" )
	RecLock("SX6",.F.)
	SX6->X6_DESCRIC	:= "Quantidade limite para as planilhas da simulação"
	SX6->X6_DSCSPA	:= "Cantidad limite para las planillas de simulacion"
	SX6->X6_DSCENG	:= "Limit for the budget simulation worksheet."
	SX6->X6_DESC1	:= "orçamentaria."
	SX6->X6_DSCSPA1	:= "presupuestaria."
	MsUnLock()
EndIf

PCOGrvTxt( " Fim da Atualizacao" + " SX6" + CRLF + CRLF)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCOAtuSX7 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PCO                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PCOAtuSX7()
//  X7_CAMPO X7_SEQUENC X7_REGRA X7_CDOMIN X7_TIPO X7_SEEK X7_ALIAS X7_ORDEM X7_CHAVE X7_PROPRI X7_CONDIC

Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cAlias := ''
Local lSX7	 := .F.

PCOGrvTxt( " Inicio da Atualizacao" + " SX7" + CRLF)

If (cPaisLoc == "BRA")
	aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}
Else
	aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}
EndIf

//Aadd(aSX7,{"AJ8_PROJPM","001","SPACE(LEN(M->AJ8_EDTPMS))","AJ8_EDTPMS","P","","",0,"","S",""})
aAdd(aSX7,{"AL4_TPFAIX","001","If(M->AL4_TPFAIX<>'1', M->AL4_EXPRFI, M->AL4_EXPRIN)" 	,"AL4_EXPRFI","P","","",0,"","S",""})
aAdd(aSX7,{"AL6_ENTIDA","001","Posicione('SX2', 1, M->AL6_ENTIDA, 'X2NOME()')","AL6_NOMENT","P","N","",0,"","S",""} )
aAdd(aSX7,{"AL7_USER  ","001","UsrRetName(M->AL7_USER)","AL7_NOME","P","N","",0,"","S",""} )
aAdd(aSX7,{"AL6_CPOITE","001","(xz:=TamSx3(M->AL6_CPOITE), If(Empty(xz), 0, xz[1]))","AL6_TAMANH","P","N","",0,"","S",""} )

aAdd(aSX7,{"AKA_GRADE ","001","If(M->AKA_GRADE=='2', '3',' ')","AKA_VLDBLQ","P","N","",0,"","S",""} )

aAdd(aSX7,{"ALF_PRGREL","001","ALH->ALH_TITREL","ALF_TITREL","P","S","ALH",1,"xFilial()+M->ALF_PRGREL","S",""} )
aAdd(aSX7,{"ALF_PRGREL","002","ALH->ALH_GRPERG","ALF_GRPERG","P","N","",0,"","S",""} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Não remover os campos AK2_DESCCO, AK2_DESCCC, AK2_DESCIT e AK2_DESCCL pois não estão ³
//³cadastrados no dicionário do Protheus 10.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSX7,{"AK2_CO    " ,"001" ,"AK5->AK5_DESCRI" ,"AK2_DESCCO" ,"P" ,"S" ,"AK5" ,1 ,'xFilial("AK5")+M->AK2_CO'    ,"S" ,""} )
aAdd(aSX7,{"AK2_CC    " ,"001" ,"CTT->CTT_DESC01" ,"AK2_DESCCC" ,"P" ,"S" ,"CTT" ,1 ,'xFilial("CTT")+M->AK2_CC'    ,"S" ,""} )
aAdd(aSX7,{"AK2_ITCTB " ,"001" ,"CTD->CTD_DESC01" ,"AK2_DESCIT" ,"P" ,"S" ,"CTD" ,1 ,'xFilial("CTD")+M->AK2_ITCTB' ,"S" ,""} )
aAdd(aSX7,{"AK2_CLVLR " ,"001" ,"CTH->CTH_DESC01" ,"AK2_DESCCL" ,"P" ,"S" ,"CTH" ,1 ,'xFilial("CTH")+M->AK2_CLVLR' ,"S" ,""} )
//
aAdd( aSX7,{'AMJ_CLASSE','001','AK6->AK6_OPERPA','AMJ_OPER','P','S','AK6',1,'xFilial("AK6")+M->AMJ_CLASSE','S',''})

//19/08/2010   X7_CAMPO  X7_SEQUENC		X7_REGRA 		X7_CDOMIN 		 X7_TIPO X7_SEEK X7_ALIAS 	X7_ORDEM 	X7_CHAVE 	X7_PROPRI 	X7_CONDIC
aAdd(aSX7,{"AMH_CODEVT","001"			,"POSICIONE('AMI',1,M->AMH_FILIAL+M->AMH_CODEVT,'AMI_DESCRI')"	,"AMH_DESC"		,"P"	,"X7_SEEK"		,""		   		,1			,""			,"S"			,""} )
aAdd(aSX7,{"AKR_ORCAME","001"			,"AK1->AK1_VERSAO"												,"AKR_VERBAS"	,"P"	,"S"			,"AK1"			,1			,"XFILIAL('AK1')+M->AKR_ORCAME"			,"S"			,""} )
aAdd(aSX7,{"AKR_ORCAME","002"			,"AK1->AK1_VERREV"												,"AKR_REVISA"	,"P"	,"S"			,"AK1"			,1			,"xFilial('AK1')+M->AKR_ORCAME"			,"S"			,""} )


//19/10/2010  X7_CAMPO  X7_SEQUENC		X7_REGRA 														   			X7_CDOMIN 	 	X7_TIPO X7_SEEK 	X7_ALIAS   	   		X7_ORDEM 	X7_CHAVE 	X7_PROPRI 	X7_CONDIC
aAdd(aSX7,{"AMV_PROJOR","001","AMX->(GETADVFVAL('AMX','AMX_DESCRI',XFILIAL('AMX')+M->AMV_PROJOR,1))","AMV_DESPRO","P","N","",0,"","S",""})
aAdd(aSX7,{"AMV_CODCON","001","AK5->(GETADVFVAL('AK5','AK5_DESCRI',XFILIAL('AK5')+M->AMV_CODCON,1))","AMV_DESCTA","P","N","",0,"","S",""})

aAdd(aSX7,{"AMX_PLNORC","001","AK1->AK1_DESCRI"	,"AMX_DSCPLN"	,"P","S","AK1",1,"XFILIAL('AK1')+M->AMX_PLNORC","S",""})
aAdd(aSX7,{"AMX_PLNORC","002","AK1->AK1_FIMPER"	,"AMX_DTENC"	,"P","S","AK1",1,"XFILIAL('AK1')+M->AMX_PLNORC","S",""})

aAdd(aSX7,{"AMH_CODEVT","001","AMI->AMI_DESCRI"	,"AMH_DESC"	,"P","S","AMI",1,"XFILIAL('AMI')+M->AMH_CODEVT","S",""})

aAdd(aSX7,{"AMM_PLNORC","001","ALV->(GETADVFVAL('ALV','ALV_DESCRI',XFILIAL('ALV')+M->AMM_PLNORC,1))"	,"AMM_DSCPLN"	,"P","N","",0,"","S",""})
aAdd(aSX7,{"AMM_PLNORC","002","ALV->(GETADVFVAL('ALV','ALV_FIMPER',XFILIAL('ALV')+M->AMM_PLNORC,1))"	,"AMM_DTENC"	,"P","N","",0,"","S",""})
aAdd(aSX7,{"AMU_CODUSR","001","UsrRetName(M->AMU_CODUSR)"												,"AMU_NOMUSR"	,"P","N","",0,"","S",""})

aAdd(aSX7,{"AMY_CODUNI","001","GetAdvFVal('AMF','AMF_DESCRI',xFilial('AMF')+M->AMY_CODUNI)"				,"AMY_UNIDAD"	,"P","N","",0,"","S",""})

//			X7_CAMPO		,X7_SEQUENC	,X7_REGRA 							,X7_CDOMIN 	 	,X7_TIPO	,X7_SEEK	,X7_ALIAS   ,X7_ORDEM	,X7_CHAVE 								,X7_PROPRI		,X7_CONDIC
aAdd( aSX7, {'AKR_ORCAME'	,'001'		,'AK1->AK1_VERSAO'					,'AKR_VERBAS'	,'P'		,'S'		,'AK1'		,1			,"XFILIAL('AK1')+M->AKR_ORCAME"			,'S'			,''} )
aAdd( aSX7, {'AKR_ORCAME'	,'002'		,'AK1->AK1_VERREV'					,'AKR_REVISA'	,'P'		,'S'		,'AK1'		,1			,"xFilial('AK1')+M->AKR_ORCAME"			,'S'			,''} )


//				X7_CAMPO		,X7_SEQUENC	,X7_REGRA 								,X7_CDOMIN 	 	,X7_TIPO	,X7_SEEK	,X7_ALIAS	,X7_ORDEM	,X7_CHAVE 								,X7_PROPRI		,X7_CONDIC
aAdd( aSX7, {	'ALC_USUARI' 	,'001'			,'UsrRetName(M->ALC_USUARI)'		,'ALC_USRNOM'		,'P'		,'N'		,''			,1			,""									,'S'			,''			})


dbSelectArea("SX7")
SX7->(DbSetOrder(1))
For i := 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !DbSeek(aSX7[i,1]+aSX7[i,2])
			RecLock("SX7",.T.)
			lSX7 := .T.
		Else
			RecLock("SX7",.F.)
		Endif
		For j :=1 To Len(aSX7[i])
			If !Empty(FieldName(FieldPos(aEstrut[j])))
				FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
			EndIf
		Next j
		MsUnLock()
	EndIf
Next i

dbSelectArea("SX7")
dbSetOrder(1)
If dbSeek("AKD_CLASSE001") .And. UPPER(Alltrim(X7_CHAVE))=='XFILIAL("AK6")+AKD->AKD_CLASSE'
	RecLock("SX7",.F.)
	SX7->X7_CHAVE := 'xFilial("AK6")+M->AKD_CLASSE'
	dbCommit()
	MsUnLock()
EndIf

If lSX7
	PCOGrvTxt( STR0106+cAlias+CRLF ) //'Gatilhos atualizados : '
EndIf

PCOGrvTxt( " Fim da Atualizacao" + " SX7" + CRLF + CRLF)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCOAtuSXA ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXA                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PCO                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PCOAtuSXA()
//"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"

Local aSXA   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local aSX3	 := {}
Local nX		 := 0

PCOGrvTxt( " Inicio da Atualizacao" + " SXA" + CRLF)

If (cPaisLoc == "BRA")
	aEstrut:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}
Else
	aEstrut:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}
EndIf

/*EXEMPLO PARA ALTERAR PASTAS
aSXA:= 	{	{"AF1","3","Codigo Estruturado","Codigo Estruturado","Structured Number","S"},;
			{"AF8","5","Codigo Estruturado","Codigo Estruturado","Structured Number","S"},;
			{"AFF","2","Contratos","Contratos","Contratos","S"}	}
*/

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
			IncProc(STR0096) // // //"Atualizando Folder de Cadastro..."
		EndIf
	EndIf
Next i

aSX3 := {}

dbSelectArea("SX3")
dbSetOrder(2)
For nx := 1 to Len(aSX3)
	If dbSeek(aSX3[nx][1])
		RecLock("SX3",.F.)
		SX3->X3_FOLDER := aSX3[nx][2]
		MsUnlock()
	EndIf
Next

PCOGrvTxt( " Fim da Atualizacao" + " SXA" + CRLF + CRLF)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCOAtuSXB ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PCO                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PCOAtuSXB()
//  XB_ALIAS XB_TIPO XB_SEQ XB_COLUNA XB_DESCRI XB_DESCSPA XB_DESCENG XB_CONTEM

Local aSXB   := {}
Local aAjSXB := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cAlias := ''
Local lSXB   := .F.

PCOGrvTxt( " Inicio da Atualizacao" + " SXB" + CRLF)

If (cPaisLoc == "BRA")
	aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
Else
	aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
EndIf
/*EXEMPLO AJUSTE SXB
Aadd(aSXB,{"AJ8","1","01","DB","Consulta Gerencial","Consulta Gerencial","Consulta Gerencial","AJ8"})
Aadd(aSXB,{"AJ8","2","01","03","Codigo+Entidade Superior","Codigo+Entidade Superior","Codigo+Entidade Superior",""})
Aadd(aSXB,{"AJ8","4","01","01","Codigo","Codigo","Codigo","AJ8_CODPLA"})
Aadd(aSXB,{"AJ8","4","01","02","Codigo da Entidade","Codigo da Entidade","Codigo da Entidade","AJ8_CONTAG"})
Aadd(aSXB,{"AJ8","5","","","","","","AJ8->AJ8_CONTAG"})
Aadd(aSXB,{"AJ8","6","01","01","","","","PmsAJ8F3()"})
*/
/*
ou assim quando for para ajustar somente um campo
	aAdd(aAjSXB, {"AL1","4","01","03",{"XB_CONTEM", "AL1_DESCRI"}})
*/

aAdd(aAjSXB, {"AL1","4","01","03",{"XB_CONTEM", "AL1_CONCDE"}})
aAdd(aAjSXB, {"AMF","3","01","01",{"XB_CONTEM","01#PcoCadUOrc('AMF',NIL,3)"}}) 

aAdd(aSXB,{"SXB","1","01","RE","Consulta Padrão","Consulta Padrão","Consulta Padrão","SX5"})
aAdd(aSXB,{"SXB","2","01","01","","","","PcoXBConPad()"})
aAdd(aSXB,{"SXB","5","01"  ,"","","","","PcoSXBCons()"})

aAdd(aSXB,{"AKE2","1","01","DB","Versoes da Planilha","Versiones de Planilla","Worksheet versions","AKE"})
aAdd(aSXB,{"AKE2","2","01","01","Versao","Version","Versn.",""} )
aAdd(aSXB,{"AKE2","4","01","01","Planilha","Planilla","Worksheet","AKE_ORCAME"} )
aAdd(aSXB,{"AKE2","4","01","02","Versao","Version","Versn.","AKE_REVISA"} )
aAdd(aSXB,{"AKE2","4","01","03","Data","Fecha","Date","AKE_DATAF"} )
aAdd(aSXB,{"AKE2","4","01","04","Detalhes","Detalles","Details ","AKE_MEMO"} )
aAdd(aSXB,{"AKE2","5","01","","","","","AKE->AKE_ORCAME+AKE->AKE_REVISA"} )

aAdd( aSXB, {'AKB','1','01','DB','Consulta a Processos','Consulta a Processos','Consulta a Processos','AKB'} )
aAdd( aSXB, {'AKB','2','01','01','Processo + Item','Proceso + Item','Process + Item',''} )
aAdd( aSXB, {'AKB','2','02','02','Descricao + Item','Descripcion + Item','Description + Item',''} )
aAdd( aSXB, {'AKB','4','01','01','Processo','Proceso','Process','AKB_PROCES'} )
aAdd( aSXB, {'AKB','4','01','02','Item','Item','Item','AKB_ITEM'} )
aAdd( aSXB, {'AKB','4','01','03','Descricao','Descripcion','Description','AKB_DESCRI'} )
aAdd( aSXB, {'AKB','4','02','01','Processo','Proceso','Process','AKB_PROCES'} )
aAdd( aSXB, {'AKB','4','02','02','Item','Item','Item','AKB_ITEM'} )
aAdd( aSXB, {'AKB','4','02','03','Descricao','Descripcion','Description','AKB_DESCRI'} )
aAdd( aSXB, {'AKB','5','01','','','','','AKB->AKB_PROCES'} )
aAdd( aSXB, {'AKB','5','02','','','','','AKB->AKB_ITEM'} )
aAdd(aSXB,{"AKW1","1","01","DB","Entidades do Cubo","Entidades del Cubo","Cube Entities","AKW"})
aAdd(aSXB,{"AKW1","2","01","01","Codigo","Codigo","Code",""} )
aAdd(aSXB,{"AKW1","4","01","01","Codigo","Codigo","Code","AKW_COD"} )
aAdd(aSXB,{"AKW1","4","01","02","Nivel","Nivel","Level","AKW_NIVEL"} )
aAdd(aSXB,{"AKW1","4","01","03","Descricao","Descripcion","Description","AKW_DESCRI"} )
aAdd(aSXB,{"AKW1","5","01","","","","","AKW->AKW_NIVEL"} )
aAdd(aSXB,{"AKW1","6","01","","","","","AKW->AKW_COD==M->AL4_CONFIG"} )

aAdd(aSXB,{"AK5001","1","01","DB","Contas Orcamentarias","Cuent Presupuestaria","Budgetary Accounts","AK5"})
aAdd(aSXB,{"AK5001","2","01","01","Conta","Cuenta","Account",""})
aAdd(aSXB,{"AK5001","2","02","02","Descricao+conta","Descripcion+cuenta","Description+ Account",""})
aAdd(aSXB,{"AK5001","3","01","01","Cadastra Novo","Registra Nuevo","Add New","01"})
aAdd(aSXB,{"AK5001","4","01","01","Conta","Cuenta","Account","AK5_CODIGO"})
aAdd(aSXB,{"AK5001","4","01","02","Descricao","Descripcion","Description","AK5_DESCRI"})
aAdd(aSXB,{"AK5001","4","01","03","Tipo","Tipo","Type","AK5_TIPO"})
aAdd(aSXB,{"AK5001","4","02","01","Descricao","Descripcion","Description","AK5_DESCRI"})
aAdd(aSXB,{"AK5001","4","02","02","Conta","Cuenta","Account","AK5_CODIGO"})
aAdd(aSXB,{"AK5001","4","02","03","Tipo","Tipo","Type","AK5_TIPO"})
aAdd(aSXB,{"AK5001","5","01","","","","","'"+'"'+"'+RTrim(AK5->AK5_CODIGO)+'"+'"'+"'"})

aAdd(aSXB,{"AK6001","1","01","DB","Classes Orcament.","Clases Presupuest.","Budgetary Categ.","AK6"})
aAdd(aSXB,{"AK6001","2","01","01","Codigo+Descricao","Codigo+Descripcion","Code+Description",""})
aAdd(aSXB,{"AK6001","2","02","02","Descricao","Descripcion","Description",""})
aAdd(aSXB,{"AK6001","3","01","01","Cadastra Novo","Registra Nuevo","Add New","01"})
aAdd(aSXB,{"AK6001","4","01","01","Codigo","Codigo","Code","AK6_CODIGO"})
aAdd(aSXB,{"AK6001","4","01","02","Descricao","Descripcion","Description","AK6_DESCRI"})
aAdd(aSXB,{"AK6001","4","02","03","Codigo","Codigo","Code","AK6_CODIGO"})
aAdd(aSXB,{"AK6001","4","02","04","Descricao","Descripcion","Description","AK6_DESCRI"})
aAdd(aSXB,{"AK6001","5","01","","","","","'"+'"'+"'+RTrim(AK6->AK6_CODIGO)+'"+'"'+"'"})

aAdd(aSXB,{"AKF001","1","01","DB","Operacoes","Operaciones","Operations","AKF"})
aAdd(aSXB,{"AKF001","2","01","01","Codigo+Descricao","Codigo+Descripcion","Code+Description",""})
aAdd(aSXB,{"AKF001","2","02","02","Descricao","Descripcion","Description",""})
aAdd(aSXB,{"AKF001","3","01","01","Cadastra Novo","Registra Nuevo","Add New","01"})
aAdd(aSXB,{"AKF001","4","01","01","Codigo","Codigo","Code","AKF_CODIGO"})
aAdd(aSXB,{"AKF001","4","01","02","Descricao","Descripcion","Description","AKF_DESCRI"})
aAdd(aSXB,{"AKF001","4","02","03","Codigo","Codigo","Code","AKF_CODIGO"})
aAdd(aSXB,{"AKF001","4","02","04","Descricao","Descripcion","Description","AKF_DESCRI"})
aAdd(aSXB,{"AKF001","5","01","","","","","'"+'"'+"'+RTrim(AKF->AKF_CODIGO)+'"+'"'+"'"})

aAdd(aSXB,{"AL2001","1","01","DB","Tipos de Saldos","Tipos de Saldos","Balance Types","AL2"})
aAdd(aSXB,{"AL2001","2","01","01","Tp.Saldo","Tp.Saldo","Balance Tp.",""})
aAdd(aSXB,{"AL2001","3","01","01","Cadastra Novo","Registra nuevo","Add New","01"})
aAdd(aSXB,{"AL2001","4","01","01","Tp.Saldo","Tp.Saldo","Balance Tp.","AL2_TPSALD"})
aAdd(aSXB,{"AL2001","4","01","02","Descricao","Descripcion","Description","AL2_DESCRI"})
aAdd(aSXB,{"AL2001","5","01","","","","","'"+'"'+"'+RTrim(AL2->AL2_TPSALD)+'"+'"'+"'"})

aAdd(aSXB,{"CTT001","1","01","DB","Centro Custo","Centro Costo","Cost Center","CTT"})
aAdd(aSXB,{"CTT001","2","01","01","Codigo","Codigo","Code",""})
aAdd(aSXB,{"CTT001","2","02","04","Descricao","Descripcion","Description",""})
aAdd(aSXB,{"CTT001","2","03","03","Cod. Reduzido","Cod. Reducido","Reduced Code",""})
aAdd(aSXB,{"CTT001","3","01","01","Cadastra Novo","Registra Nuevo","Add New","#CtbA030Inc"})
aAdd(aSXB,{"CTT001","4","01","01","Codigo","Codigo","Code","CTT_CUSTO"})
aAdd(aSXB,{"CTT001","4","01","02","Descricao","Descripcion","Description","CTT_DESC01"})
aAdd(aSXB,{"CTT001","4","02","01","Descricao","Descripcion","Description","CTT_DESC01"})
aAdd(aSXB,{"CTT001","4","02","02","Codigo","Codigo","Code","CTT_CUSTO"})
aAdd(aSXB,{"CTT001","4","03","01","Cod. Reduzido","Cod. Reducido","Reduced Code","CTT_RES"})
aAdd(aSXB,{"CTT001","4","03","02","Descricao","Descripcion","Description","CTT_DESC01"})
aAdd(aSXB,{"CTT001","5","01","","","","","'"+'"'+"'+RTrim(CTT->CTT_CUSTO)+'"+'"'+"'"})

aAdd(aSXB,{"CTD001","1","01","DB","Item Contabil","Item Contable","Accounting Item","CTD"})
aAdd(aSXB,{"CTD001","2","01","01","Codigo","Codigo","Code",""})
aAdd(aSXB,{"CTD001","2","02","04","Descricao","Descripcion","Description",""})
aAdd(aSXB,{"CTD001","2","03","03","Cod. Reduzido","Cod. Reducido","Reduced Code",""})
aAdd(aSXB,{"CTD001","3","01","01","Cadastra Novo","Registra Nuevo","Add New","01"})
aAdd(aSXB,{"CTD001","4","01","01","Codigo","Codigo","Code","CTD_ITEM"})
aAdd(aSXB,{"CTD001","4","01","02","Descricao","Descripcion","Description","CTD_DESC01"})
aAdd(aSXB,{"CTD001","4","02","01","Descricao","Descripcion","Description","CTD_DESC01"})
aAdd(aSXB,{"CTD001","4","02","02","Codigo","Codigo","Code","CTD_ITEM"})
aAdd(aSXB,{"CTD001","4","03","01","Cod. Reduzido","Cod. Reducido","Reduced Code","CTD_RES"})
aAdd(aSXB,{"CTD001","4","03","02","Descricao","Descripcion","Description","CTD_DESC01"})
aAdd(aSXB,{"CTD001","5","01","","","","","'"+'"'+"'+RTrim(CTD->CTD_ITEM)+'"+'"'+"'"})

aAdd(aSXB,{"CTH001","1","01","DB","Classe Valor","Clase Valor","Value Class","CTH"})
aAdd(aSXB,{"CTH001","2","01","01","Codigo","Codigo","Code",""})
aAdd(aSXB,{"CTH001","2","02","04","Descricao","Descripcion","Description",""})
aAdd(aSXB,{"CTH001","2","03","03","Cod. Reduzido","Cod. Reducido","Reduced Code",""})
aAdd(aSXB,{"CTH001","3","01","01","Cadastra Novo","Registra Nuevo","Add New","01"})
aAdd(aSXB,{"CTH001","4","01","01","Codigo","Codigo","Code","CTH_CLVL"})
aAdd(aSXB,{"CTH001","4","01","02","Descricao","Descripcion","Description","CTH_DESC01"})
aAdd(aSXB,{"CTH001","4","02","01","Descricao","Descripcion","Description","CTH_DESC01"})
aAdd(aSXB,{"CTH001","4","02","02","Codigo","Codigo","Code","CTH_CLVL"})
aAdd(aSXB,{"CTH001","4","03","01","Cod. Reduzido","Cod. Reducido","Reduced Code","CTH_RES"})
aAdd(aSXB,{"CTH001","4","03","02","Descricao","Descripcion","Description","CTH_DESC01"})
aAdd(aSXB,{"CTH001","5","01","","","","","'"+'"'+"'+RTrim(CTH->CTH_CLVL)+'"+'"'+"'"})

aAdd(aSXB,{"AKW2","1","01","DB","Entidades do Cubo","Entidades del Cubo","Cube Entities","AKW"})
aAdd(aSXB,{"AKW2","2","01","01","Codigo","Codigo","Code",""})
aAdd(aSXB,{"AKW2","4","01","01","Codigo","Codigo","Code","AKW_COD"})
aAdd(aSXB,{"AKW2","4","01","02","Nivel","Nivel","Level","AKW_NIVEL"})
aAdd(aSXB,{"AKW2","4","01","03","Descricao","Descripcion","Description","AKW_DESCRI"})
aAdd(aSXB,{"AKW2","5","01","","","","","AKW->AKW_NIVEL"})
aAdd(aSXB,{"AKW2","7","01","01","","","",'xFilial("AL3")+Posicione("AL3",1,xFilial("AL3")+iif(ReadVar()=="M->AKJ_NIVPR",M->AKJ_PRVCFG,M->AKJ_REACFG),"AL3_CONFIG")'})
aAdd(aSXB,{"AKW2","7","02","01","","","",'xFilial("AL3")+Posicione("AL3",1,xFilial("AL3")+iif(ReadVar()=="M->AKJ_NIVPR",M->AKJ_PRVCFG,M->AKJ_REACFG),"AL3_CONFIG")'})

aAdd(aSXB,{"AL3","1","01","DB","Configuracao do Cubo","Configuracion Cubo","Cube Setup","AL3A"})
aAdd(aSXB,{"AL3","2","01","01","Codigo","Codigo","Code",""})
aAdd(aSXB,{"AL3","3","01","01","Cadastra Novo","Registra Nuevo","Add New","01"})
aAdd(aSXB,{"AL3","4","01","01","Codigo","Codigo","Code","AL3_CODIGO"})
aAdd(aSXB,{"AL3","4","01","02","Cubo","Cubo","Cube","AL3_CONFIG"})
aAdd(aSXB,{"AL3","4","01","03","Descricao","Descripcion","Description","AL3_DESCRI"})
aAdd(aSXB,{"AL3","5","01","","","","","AL3->AL3_CODIGO"})
aAdd(aSXB,{"AL3","6","01","","","","","PcoFilterCube()"})

aAdd(aSXB,{"AL31","1","01","DB","Configuracao do Cubo","Configuracion Cubo","Cube Setup","AL3A"})
aAdd(aSXB,{"AL31","2","02","03","Cubo+Codigo","Cubo+Codigo","Cube+Code",""})
aAdd(aSXB,{"AL31","4","01","01","Codigo","Codigo","Code","AL3_CODIGO"})
aAdd(aSXB,{"AL31","4","01","02","Cubo","Cubo","Cube","AL3_CONFIG"})
aAdd(aSXB,{"AL31","4","01","03","Descricao","Descripcion","Description","AL3_DESCRI"})
aAdd(aSXB,{"AL31","5","01","","","","","AL3->AL3_CONFIG+AL3->AL3_CODIGO"})

aAdd(aSXB,{"AKB085","1","01","DB","Lanc.PCO (Fec.Folha)","Asiento PCO (Liq.)","PCO Entry (Payroll)","AKB085"})
aAdd(aSXB,{"AKB085","2","01","01","Item","Item","Item",""})
aAdd(aSXB,{"AKB085","2","02","02","Descricao","Descricao","Descricao",""})
aAdd(aSXB,{"AKB085","4","01","01","Item","Item","Item","AKB_ITEM"})
aAdd(aSXB,{"AKB085","4","01","02","Descricao","Descripcion","Description","AKB_DESCRI"})
aAdd(aSXB,{"AKB085","5","01","","","","","AKB->AKB_ITEM"})
aAdd(aSXB,{"AKB085","6","01","","","","","AKB->AKB_PROCES=='000085'"})

aAdd(aSXB,{"ALH1","1","01","DB","Relatorios","Relatorios","Relatorios","ALH"})
aAdd(aSXB,{"ALH1","2","01","01","Funcao","Funcao","Function",""} )
aAdd(aSXB,{"ALH1","4","01","01","Funcao","Funcao","Function","ALH_PRGREL"} )
aAdd(aSXB,{"ALH1","4","01","02","Gr.Pergunte","Gr.Pergunte","Gr.Pergunte","ALH_GRPERG"} )
aAdd(aSXB,{"ALH1","4","01","03","Descricao","Descripcion","Description","ALH_TITREL"} )
aAdd(aSXB,{"ALH1","5","01","","","","","ALH->ALH_PRGREL"} )

aAdd(aSXB,{"AKE","1","01","DB","Versao Orcamentaria","Versiones Planilla","Worksheet Versions","AKE"})
aAdd(aSXB,{"AKE","2","01","01","Orcamento+Versao","Presupuesto+Versio","Budget+Version",""})
aAdd(aSXB,{"AKE","4","01","01","Filial","Sucursal","Branch","AKE_FILIAL"} )
aAdd(aSXB,{"AKE","4","01","02","Orcamento","Presupuesto","Budget","AKE_ORCAME"} )
aAdd(aSXB,{"AKE","4","01","03","Versao","Version","Version","AKE_REVISA"} )
aAdd(aSXB,{"AKE","5","01","","","","","AKE->AKE_ORCAME"} )
aAdd(aSXB,{"AKE","5","02","","","","","AKE->AKE_REVISA"} )

aAdd(aSXB,{'AMF001','1','01','DB'	,'Unid Orcamentaria','Unid Presupuestaria'	,'Budgetary Unit'	,'AMF'											})
aAdd(aSXB,{'AMF001','2','01','01'	,'Und. Orc.'		,'Und. Pres.'			,'Budg. Unit'		,''												})
aAdd(aSXB,{'AMF001','4','01','01'	,'Und. Orc.'		,'Und. Pres.'			,'Budg. Unit'		,'AMF_CODIGO'									})
aAdd(aSXB,{'AMF001','4','01','02'	,'Descrição'		,'Descripcion'			,'Description'		,'AMF_DESCRI'									})
aAdd(aSXB,{"AMF001","5","01",""		,""					,""						,""					,"'"+'"'+"'+RTrim(AMF->AMF_CODIGO)+'"+'"'+"'"	})

// Protheus 10 R2
// So atualiza se já microu para o Release 1.3
If FindFunction("PCOLayer") .and. AliasInDic("AM2") .and. AliasInDic("AM8")

	aAdd(aSXB,{"AM1_01","1","01","DB","Tipos  Planejamento","Tipos  Planejamento","Tipos  Planejamento","AM1"})
	aAdd(aSXB,{"AM1_01","2","01","01","Codigo","Codigo","Codigo",""})
	aAdd(aSXB,{"AM1_01","4","01","01","Codigo","Codigo","Codigo","AM1_CODIGO"})
	aAdd(aSXB,{"AM1_01","4","01","02","Descricao","Descricao","Descricao","AM1_DESCR"})
	aAdd(aSXB,{"AM1_01","5","01","","","","","AM1->AM1_CODIGO"})
	aAdd(aSXB,{"AM1_01","6","01","","","","","AMB->AMB_CODIGO==AM1->AM1_CFGPLN"})

	aAdd(aSXB,{"AMB","1","01","DB","Conf. Planejamento","Conf. Planejamento","Conf. Planejamento","AMB"})
	aAdd(aSXB,{"AMB","2","01","01","Codigo","Codigo","Codigo",""} )
	aAdd(aSXB,{"AMB","4","01","01","Codigo","Codigo","Codigo","AMB_CODIGO"} )
	aAdd(aSXB,{"AMB","4","01","02","Descricao","Descricao","Descricao","AMB_DESC"} )
	aAdd(aSXB,{"AMB","5","01","","","","","AMB->AMB_CODIGO"} )

	aAdd(aSXB,{"AMD","1","01","DB","Variacoes do Planej.","Variacoes do Planej.","Variacoes do Planej.","AMD"})
	aAdd(aSXB,{"AMD","2","01","01","Cod. Conf. + Tp. Cod","Cod. Conf. + Tp. Cod","Config.code + Code T",""} )
	aAdd(aSXB,{"AMD","4","01","01","Cod. Conf.","Cod. Conf.","Cod. Conf.","AMD_CFGPLN"} )
	aAdd(aSXB,{"AMD","4","01","02","Tp. Codigo","Tp. Codigo","Tp. Codigo","AMD_TPCOD"} )
	aAdd(aSXB,{"AMD","4","01","03","Variacao","Variacao","Variacao","AMD_VARCOD"} )
	aAdd(aSXB,{"AMD","4","01","04","Descricao","Descricao","Descricao","AMD_DESVAR"} )
	aAdd(aSXB,{"AMD","5","01","","","","","AMD->AMD_VARCOD"} )
	aAdd(aSXB,{"AMD","6","01","","","","","AMB->AMB_CODIGO==AMD->AMD_CFGPLN .AND. AM1->AM1_CODIGO==AMD->AMD_TPCOD"} )

	aAdd(aSXB,{"AMF","1","01","DB","Unid. Orcamentaria"		,"Unid. Orcamentaria"	,"Unid. Orcamentaria"	,"AMF"})
	aAdd(aSXB,{"AMF","2","01","01","Unid. Orc."				,"Unid. Orc."			,"Unid. Orc."			,""} )
	aAdd(aSXB,{"AMF","4","01","01","Unid. Orc."				,"Unid. Orc."			,"Unid. Orc."			,"AMF_CODIGO"}  )
	aAdd(aSXB,{"AMF","4","01","02","Descricao"				,"Descricao"			,"Descricao"			,"AMF_DESCRI"} )
	aAdd(aSXB,{"AMF","5","01",""  ,""						,""						,""						,"AMF->AMF_CODIGO"} )

	//02/09/2010
	aAdd(aSXB,{"AMF2","1","01","DB"  ,"Unid.Orcamentaria"	,"Unid.Orcamentaria"	,"Unid.Orcamentaria"	,"AMF"} )
	aAdd(aSXB,{"AMF2","2","01","01"  ,"Unid.Orcamentaria"	,"Unid.Orcamentaria"	,"Unid.Orcamentaria"	,"AMF"} )
	aAdd(aSXB,{"AMF2","4","01","01"  ,"Filial"				,"Sucursal"				,"Branch"				,"AMF_FILIAL"} )
	aAdd(aSXB,{"AMF2","4","01","02"  ,"Unid.Orcamentaria"	,"Unid.Orcamentaria"	,"Unid.Orcamentaria"	,"AMF_CODIGO"} )
	aAdd(aSXB,{"AMF2","4","01","03"  ,"Descricao"			,"Descricao"			,"Descricao"			,"AMF_DESCRI"} )
	aAdd(aSXB,{"AMF2","5","01","03"  ,"Descricao"			,"Descricao"			,"Descricao"			,"AMF->AMF_CODIGO"} )
	aAdd(aSXB,{"AMF2","5","02","03"  ,"Descricao"			,"Descricao"			,"Descricao"			,"AMF->AMF_DESCRI"} )

	aAdd(aSXB,{"AMG","1","01","DB"  ,"Fases"				,"Fases"				,"Fases"				,"AMG"} )
	aAdd(aSXB,{"AMG","2","01","01"  ,"Codigo"				,"Codigo"				,"Codigo"				,""} )
	aAdd(aSXB,{"AMG","3","01","01"  ,"Cadastra Novo"		,"Cadastra Novo"		,"Cadastra Novo"		,"01"} )
	aAdd(aSXB,{"AMG","4","01","01"  ,"Codigo"				,"Codigo"				,"Codigo"				,"AMG_COD"} )
	aAdd(aSXB,{"AMG","4","01","02"  ,"Descricao"			,"Descricao"			,"Descricao"			,"AMG_DESCRI"} )
	aAdd(aSXB,{"AMG","5","01",""	 ,""					,""						,""						,"AMG->AMG_COD"} )

	aAdd(aSXB,{"AMI","1","01","DB"	 ,"Evento"				,"Evento"				,"Evento"				,"AMI"} )
	aAdd(aSXB,{"AMI","2","01","01"	 ,"Cod.Evento"			,"Cod.Evento"			,"Cod.Evento"			,""} )
	aAdd(aSXB,{"AMI","3","01","01"	 ,"Cadastra Novo"		,"Cadastra Novo"		,"Cadastra Novo"		,"01"} )
	aAdd(aSXB,{"AMI","4","01","01"	 ,"Cod. Evento"			,"Cod. Evento"			,"Cod. Evento"			,"AMI_CODEVT"} )
	aAdd(aSXB,{"AMI","4","01","02"	 ,"Descricao"			,"Descricao"			,"Descricao"			,"AMI_DESCRI"} )
	aAdd(aSXB,{"AMI","5","01",""	 ,""					,""						,""						,"AMI->AMI_CODEVT"} )

	aAdd(aSXB,{"AMM","1","01","DB"  ,"Projeto Planejamento","Projeto Planejamento"	,"Projeto Planejamento"	,"AMM"} )
	aAdd(aSXB,{"AMM","2","01","01"  ,"Proj.Planej."			,"Proj.Planej."			,"Proj.Planej."			,""} )
	aAdd(aSXB,{"AMM","4","01","01"  ,"Proj.Planej."			,"Proj.Planej."			,"Proj.Planej."			,"AMM_CODIGO"} )
	aAdd(aSXB,{"AMM","4","01","02"  ,"Descricao"			,"Descricao"			,"Descricao"			,"AMM_DESCRI"} )
	aAdd(aSXB,{"AMM","5","01",""  	,"Descricao"			,"Descricao"			,"Descricao"			,"AMM->AMM_CODIGO"} )
	//06/08/2010
	aAdd(aSXB,{"AMQ","1","01","DB","Eventos Planilha Orc" ,"Eventos Plan. Pres."	 ,"Events Budget Espread"	,"AMQ"})
	aAdd(aSXB,{"AMQ","2","01","01","Evento"                 ,"Evento"	                 ,"Event"	,""})
	aAdd(aSXB,{"AMQ","3","01","01","Cadastra Novo"         ,"Incluye Nuevo"         ,"Add New"	,"01"})
	aAdd(aSXB,{"AMQ","4","01","01","Evento"                 ,"Evento"	                 ,"Event","AMQ_EVENT"})
	aAdd(aSXB,{"AMQ","4","01","02","Descricao"              ,"Descripcion"	             ,"Description","AMQ_DESCRI"})
	aAdd(aSXB,{"AMQ","5","01",""  ,""                        ,""	                     ,"" ,"AMQ->AMQ_EVENT"})
	aAdd(aSXB,{"AMQ","5","02",""  ,""	                      ,""                       ,"" 	,"AMQ->AMQ_DESCRI"}) 
	
	aAdd(aSXB,{"AMO","1","01","DB","Fase Orcamentaria"	,"Fase Presupuestaria"	,"Budget Stage"	,"AMO"})
	aAdd(aSXB,{"AMO","2","01","01","Fase"	,"Fase"	,"Stage"	,""})
	aAdd(aSXB,{"AMO","3","01","01","Cadastra Novo"	,"Incluye Nuevo"	,"Add New"	,"01"})	
	aAdd(aSXB,{"AMO","4","01","01","Fase","Fase"	,"Stage"	,"AMO_FASE"})
	aAdd(aSXB,{"AMO","4","01","02","Descricao","Descripcion"	,"Description"	,"AMO_DESCRI"})
	aAdd(aSXB,{"AMO","5","01","",""	,""	,""	,"AMO->AMO_FASE"})	 
	
	//19/08/2010 
	aAdd(aSXB,{"AMU","1","01","DB","Plan de Planejamento"	,"Plan de Planejamento"	,"Plan de Planejamento"	,"ALV"			  })
	aAdd(aSXB,{"AMU","2","01","01","Codigo + Versao + Co"	,"Codigo + Version + C"	,"Code + Version + Rev"	,""				  })
	aAdd(aSXB,{"AMU","4","01","01","Codigo"		  			,"Codigo"   			,"Code"					,"ALV_CODIGO"	  })
	aAdd(aSXB,{"AMU","4","01","02","Versao"					,"Version"				,"Version"				,"ALV_VERSAO"     })
	aAdd(aSXB,{"AMU","4","01","03","Descricao"				,"Descripcion"   		,"Description"			,"ALV_DESCRI"	  })
	aAdd(aSXB,{"AMU","5","01",""  ,""        		 		,""						,""						,"ALV->ALV_CODIGO"})

	aAdd(aSXB,{"SIM","1","01","RE"	,"Conta Orc. Simulacao"		,"Conta Orc. Simulacao"	,"Conta Orc. Simulacao"	,"AK1" 			})
	aAdd(aSXB,{"SIM","2","01","01"	,""							,""						,""						,".T." 			})
	aAdd(aSXB,{"SIM","5","01",""	,""							,""						,""						,"ContOrcamen()"})

	aAdd(aSXB,{"AKE","1","01","DB","Versao Orcamentaria","Versiones Planilla","Worksheet Versions","AKE"})
	aAdd(aSXB,{"AKE","2","01","01","Orcamento+Versao","Presupuesto+Versio","Budget+Version",""})
	aAdd(aSXB,{"AKE","4","01","01","Filial","Sucursal","Branch","AKE_FILIAL"} )
	aAdd(aSXB,{"AKE","4","01","02","Orcamento","Presupuesto","Budget","AKE_ORCAME"} )
	aAdd(aSXB,{"AKE","4","01","03","Versao","Version","Version","AKE_REVISA"} )
	aAdd(aSXB,{"AKE","5","01","","","","","AKE->AKE_ORCAME"} )
	aAdd(aSXB,{"AKE","5","02","","","","","AKE->AKE_REVISA"} )

	aAdd( aSXB, {'AMW','1','01','DB','Regras Distrib Orc.','Reglas Distrib. de','Budget Distrib. Rule','AMW'} )
	aAdd( aSXB, {'AMW','2','01','01','Codigo','Codigo','Code',''} )
	aAdd( aSXB, {'AMW','4','01','01','Codigo','Codigo','Code','AMW_CODIGO'} )
	aAdd( aSXB, {'AMW','4','01','02','Descricao','Descripcion','Description','AMW_DESCR'} )
	aAdd( aSXB, {'AMW','5','01','','','','','AMW->AMW_CODIGO'} )

	
	aAdd(aSXB,{"AMX","1","01","DB"	,"Tabela Projetos"		,"Proyectos de Mesa"		,"Table Project"	,"AMX" 			})
	aAdd(aSXB,{"AMX","2","01","02"	,"Cod.Projeto"	  	    ,"Cod. Proyecto"	        ,"Project Cod." 	,"" 			})
	aAdd(aSXB,{"AMX","4","01","01"	,"Cod.Projeto"			,"Cod. Proyecto"			,"Project Cod."		,"AMX_CODIGO" 	})
	aAdd(aSXB,{"AMX","4","01","02"	,"Desc.Projeto"			,"Desc.Proyecto"   		,"Project Desc."	,"AMX_DESCRI" 	})
	aAdd(aSXB,{"AMX","5","01",""	,""						,""						,""	 				,"AMX->AMX_CODIGO"})				
	
	aAdd(aSXB,{"AMM","1","01","DB"	,"Tabela Projetos"		,"Proyectos de Mesa"		,"Table Project"	,"AMM" 			})
	aAdd(aSXB,{"AMM","2","01","02"	,"Cod.Projeto"	  	    ,"Cod. Proyecto"	        ,"Project Cod." 	,"" 			})
	aAdd(aSXB,{"AMM","4","01","01"	,"Cod.Projeto"			,"Cod. Proyecto"			,"Project Cod."		,"AMM_CODIGO" 	})
	aAdd(aSXB,{"AMM","4","01","02"	,"Desc.Projeto"			,"Desc.Proyecto"   		,"Project Desc."	,"AMM_DESCRI" 	})
	aAdd(aSXB,{"AMM","5","01",""	,""						,""						,""	 				,"AMM->AMM_CODIGO"})

	aAdd(aSXB,{"ALV","1","01","DB"	,"Planilha Planej."		,"Planilha Planej."		,"Planilha Planej"	,"ALV" 			})
	aAdd(aSXB,{"ALV","2","01","02"	,"Codigo"	   			,"Codigo"				,"Code"			,"" 			})
	aAdd(aSXB,{"ALV","3","01","01"	,"Cadastra Novo"		,"Incluye Nuevo"		,"Add New"			,"01" 			})
	aAdd(aSXB,{"ALV","4","01","01"	,"Codigo"	   			,"Codigo"   			,"Code"	  			,"ALV_CODIGO" 	})
	aAdd(aSXB,{"ALV","4","01","02"	,"Versao"	   			,"Version"   			,"Version"	  		,"ALV_VERSAO" 	})
	aAdd(aSXB,{"ALV","4","01","03"	,"Descricao"   			,"Descripcion" 			,"Description"		,"ALV_DESCRI" 	})
	aAdd(aSXB,{"ALV","5","01",""	,""						,""						,""					,"ALV->ALV_CODIGO"})

EndIf

aAdd(aSXB,{"AK1","1","01","DB"	,"Plan. Orcamentaria"	,"Plan. Presupuestario"	,"Budgetary Worksh."	,"AK1" 			})
aAdd(aSXB,{"AK1","2","01","01"	,"Codigo da Planilha"	,"Codigo de Planilla"	,"Works.Code"			,"" 			})
aAdd(aSXB,{"AK1","4","01","01"	,"Codigo"	   			,"Codigo"   			,"Code"					,"AK1_CODIGO" 	})
aAdd(aSXB,{"AK1","4","01","02"	,"Descricao"			,"Descripcion"		 	,"Description"			,"AK1_DESCRI" 	})
aAdd(aSXB,{"AK1","4","01","03"	,"Versão"				,"Version"				,"Version"				,"AK1_VERSAO" 	})
aAdd(aSXB,{"AK1","5","01",""	,""						,""						,""						,"AK1->AK1_CODIGO"})

aAdd(aSXB,{"AK1VS","1","01","DB"	,"Versao Planilha Orc."	,"Vers. Planilla Pres."	,"Budg.Work.Ver."	,"AK1"							})
aAdd(aSXB,{"AK1VS","2","01","01"	,"Codigo Planilha Orca"	,"Cod. Planilla Pres."	,"Budg.Work.Code"	,""								})
aAdd(aSXB,{"AK1VS","4","01","01"	,"Versao"				,"Version"				,"Version"			,"AK1_VERSAO"					})
aAdd(aSXB,{"AK1VS","4","01","02"	,"Código"	   			,"Codigo"   			,"Code"				,"AK1_CODIGO"					})
aAdd(aSXB,{"AK1VS","4","01","03"	,"Descrição"			,"Descripcion" 			,"Description"		,"AK1_DESCRI"					})
aAdd(aSXB,{"AK1VS","5","01",""		,""						,""						,""					,"AK1->AK1_VERSAO"				})
aAdd(aSXB,{"AK1VS","6","01",""		,""						,""						,""					,"AK1->AK1_CODIGO == MV_PAR01"	})


aAdd(aAjSXB, {"AL3","4","01","02",{"XB_DESCRI", "Cubo"}})
aAdd(aAjSXB, {"AL3","4","01","02",{"XB_DESCSPA", "Cubo"}})
aAdd(aAjSXB, {"AL3","4","01","02",{"XB_DESCENG", "Cube"}})
aAdd(aAjSXB, {"AL3","4","01","02",{"XB_CONTEM", "AL3_CONFIG"}})

aAdd( aSXB,{'AKR' ,'1' ,'01' ,'DB' ,'Cod.Revisão Plan Orç' ,'Cod.Revis. Plan Pres' ,'Budg.Work.Rev.Code'  ,'AKR'            } )
aAdd( aSXB,{'AKR' ,'2' ,'01' ,'01' ,'Planilha Orc + Versa' ,'Planilla Pres + Vers' ,'Budg.Work+Version'   ,''               } )
aAdd( aSXB,{'AKR' ,'4' ,'01' ,'01' ,'Filial'               ,'Sucursal'             ,'Branch'              ,'AKR_FILIAL'     } )
aAdd( aSXB,{'AKR' ,'4' ,'01' ,'02' ,'Planilha Orçament'    ,'Planilla Presupuest'  ,'Budg.Worksheet'      ,'AKR_ORCAME'     } )
aAdd( aSXB,{'AKR' ,'4' ,'01' ,'03' ,'Cod Versão'           ,'Cod Version'          ,'Version Code'        ,'AKR_REVISA'     } )
aAdd( aSXB,{'AKR' ,'5' ,'01' ,''   ,''                     ,''                     ,''                    ,'AKR->AKR_ORCAME'} )

aAdd(aAjSXB, {"AKR","1","01","DB",{"XB_DESCRI"	,"Cod.Revisão Plan Orç"	}})
aAdd(aAjSXB, {"AKR","1","01","DB",{"XB_DESCSPA"	,"Cod.Revis. Plan Pres"	}})
aAdd(aAjSXB, {"AKR","1","01","DB",{"XB_DESCENG"	,"Budg.Work.Rev.Code"	}})
aAdd(aAjSXB, {"AKR","2","01","01",{"XB_DESCSPA"	,"Planilla Pres + Vers"	}})
aAdd(aAjSXB, {"AKR","2","01","01",{"XB_DESCENG"	,"Budg.Work+Version"	}})
aAdd(aAjSXB, {"AKR","4","01","02",{"XB_DESCSPA"	,"Planilla Presupuest"	}})
aAdd(aAjSXB, {"AKR","4","01","02",{"XB_DESCENG"	,"Budg.Worksheet"		}})
aAdd(aAjSXB, {"AKR","4","01","03",{"XB_DESCRI"	,"Cod Versão"			}})
aAdd(aAjSXB, {"AKR","4","01","03",{"XB_DESCSPA"	,"Cod Version"			}})
aAdd(aAjSXB, {"AKR","4","01","03",{"XB_DESCENG"	,"Version Code"			}})

aAdd( aSXB,{'AKRVS' ,'1' ,'01' ,'DB' ,'Versão Sim Plan Orça' ,'Version Sim Plan Pre' ,'Bud. Wor. Sim. Vers' ,'AKR'            } )
aAdd( aSXB,{'AKRVS' ,'2' ,'01' ,'01' ,'Planilha Orc + Versa' ,'Planilla Pres + Vers' ,'Bud. Wor. + Version' ,''               } )
aAdd( aSXB,{'AKRVS' ,'4' ,'01' ,'01' ,'Filial'               ,'Sucursal'             ,'Branch'              ,'AKR_FILIAL'     } )
aAdd( aSXB,{'AKRVS' ,'4' ,'01' ,'02' ,'Planilha Orçament'    ,'Planilla Presupuest'  ,'Budget Worksheet'    ,'AKR_ORCAME'     } )
aAdd( aSXB,{'AKRVS' ,'4' ,'01' ,'03' ,'Versão Simulação'     ,'Version Simulacion'   ,'Simulation Version'  ,'AKR_REVISA'     } )
aAdd( aSXB,{'AKRVS' ,'5' ,'01' ,''   ,''                     ,''                     ,''                    ,'AKR->AKR_REVISA'} )

//30/08/2012
aAdd(aSXB,{"AKEVS","1","01","DB"	,"Revisões Planilha Orc.","Rev. Planilla Pres."	,"Budget Work.Review."	,"AKE" 			})
aAdd(aSXB,{"AKEVS","2","01","01"	,"Orcamento+Versao"		,"Presupoesto+Version"  ,"Budget+Version"		,"" 			})
aAdd(aSXB,{"AKEVS","4","01","01"	,"Versao"				,"Version"				,"Version"				,"AKE_REVISA" 	})
aAdd(aSXB,{"AKEVS","5","01",""		,""						,""						,""						,"AKE->AKE_REVISA"})
aAdd(aSXB,{"AKEVS","6","01","","","","","AKE->AKE_ORCAME==MV_PAR01"} )

// Cadastro de Grupos de Usuários do ambiente Planejamento e Controle Orçamentário
aAdd(aSXB,{"ALB","1","01","DB"	,"Código Grupo Usuários"	,"Codigo Grupo Usuario"	,"User Group Code "	,"ALB"							})
aAdd(aSXB,{"ALB","2","01","01"	,"Código do Grupo"		,"Codigo do Grupo"		,"Group Code"			,""								})
aAdd(aSXB,{"ALB","4","01","01"	,"Código"					,"Codigo"					,"Code"				,"ALB_CODIGO"					})
aAdd(aSXB,{"ALB","4","01","02"	,"Descrição"				,"Descripcion" 			,"Description"		,"ALB_DESCRI"					})
aAdd(aSXB,{"ALB","5","01",""	,""							,""							,""						,"ALB->ALB_CODIGO"			})
aAdd(aSXB,{"ALB","6","01",""	,""							,""							,""						,"ALB->ALB_STATUS == '1'"	})

ProcRegua(Len(aSXB))

///////////////////////////////////////////////////////////////
/////  Deletar do SXB coluna que utiliza o campo AM7_PERC, ////
/////  	pois este campo não existe mais - 18/12/09		  ////
///////////////////////////////////////////////////////////////
dbSelectArea("SXB")
dbSetOrder(1)
If SXB->(dbSeek(Padr("AM7", Len(SXB->XB_ALIAS))+"4"+"01"))
	While SXB->(!EOF()) .and. SXB->(XB_ALIAS+XB_TIPO+XB_SEQ) == Padr("AM7", Len(SXB->XB_ALIAS))+"4"+"01"
		If Alltrim(SXB->XB_CONTEM) == "AM7_PERC"
			Reclock("SXB",.F.)
				dbDelete()
			MsUnlock()
			Exit
		Endif
		SXB->(dbSkip())
	EndDo
Endif

//*********************************************
// Retira o botao incluir da Consulta padrao  *
//*********************************************
If SXB->(dbSeek(Padr("AM1_01", Len(SXB->XB_ALIAS))+"3"+"01"))
	Reclock("SXB",.F.)
		dbDelete()
	MsUnlock()
Endif

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(Padr(aSXB[i,1], Len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
			lSXB := .T.
			If !(aSXB[i,1]$cAlias)
				cAlias += aSXB[i,1]+"/"
			EndIf

			RecLock("SXB",.T.)

			For j:=1 To Len(aSXB[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc(STR0100) // //"Atualizando Consultas Padroes..."
		EndIf
	EndIf
Next i

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aAjSXB)
	If !Empty(aAjSXB[i][1])
		If dbSeek(PadR(aAjSXB[i,1], Len(SXB->XB_ALIAS))+aAjSXB[i,2]+aAjSXB[i,3]+aAjSXB[i,4])
			If Upper(AllTrim(FieldGet(FieldPos(aAjSXB[i,5,1])))) # Upper(AllTrim(aAjSXB[i,5,2]))
				lSXB := .T.
				If !(aAjSXB[i,1]$cAlias)
					cAlias += aAjSXB[i,1]+"/"
				EndIf
				RecLock("SXB",.F.)
		   		If !Empty(FieldName(FieldPos(aAjSXB[i,5,1])))
					FieldPut(FieldPos(aAjSXB[i,5,1]),aAjSXB[i,5,2])
				EndIf
				dbCommit()
				MsUnLock()
				IncProc(STR0100) // //"Atualizando Consultas Padroes..."
			EndIf
		EndIf
	EndIf
Next i

If lSXB
	PCOGrvTxt( STR0107+cAlias+CRLF ) //'Consultas Padroes Atualizadas : '
EndIf

PCOGrvTxt( " Fim da Atualizacao" + " SXB" + CRLF + CRLF)

Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdSIGAPCO³ Autor ³ Wagner Mobile Costa   ³ Data ³ 31.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Refaz a sequencia de lancamentos                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ UpdSeqLan - Para execucao a partir do Ap6Rmt               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCtb                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function UpdSIGAPCO()

cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE __lPyme  := .F.

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

PCOOpenSm0()
DbGoTop()

lHistorico 	:= MsgYesNo(STR0101 + PCO_LAST_UPDATED + "? " + STR0114, STR0102) // "Esta rotina deve ser utilizada em modo exclusivo ! Recomendamos a execução de um backup completo ( Dicionarios e Base de Dados ) antes desta atualizacao !"  //"Deseja efetuar a atualizacao do Dicionario do SIGAPCO v."###"Atenção"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,1 TITLE STR0103 //"Atualizacao do Dicionario"

ACTIVATE WINDOW oMainWnd ICONIZED;
			ON INIT If(lHistorico,(Processa({|lEnd| PCOProc(@lEnd)},STR0010,STR0011,.F.) , oMainWnd:End()),oMainWnd:End()) //### //"Processando"###"Aguarde , processando preparacao dos arquivos"


Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCOX3FIELD³ Autor ³ Adriano Ueda          ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo do SX3                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cField      - campo do Protheus a ser atualizado           ³±±
±±³          ³ cSX3Field   - campo do SX3 a ser atualizado                ³±±
±±³          ³ cNewValue   - novo valor a ser gravado                     ³±±
±±³          ³ cTestValue  - valor de teste                               ³±±
±±³          ³ bBlockValue - bloco de teste (opcional - nao implementado) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPCO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PCOX3Field(cField, cSX3Field, cNewValue, cTestValue, bBlockValue)
Local aAreaSX3 := SX3->(GetArea())
Local lRet := .F.
Local nFieldPos := 0

dbSelectArea("SX3")
SX3->(dbSetOrder(2))

// se o campo nao existe no SX3
If !SX3->(dbSeek(cField))
	RestArea(aAreaSX3)
	Return lRet
EndIf

// se o campo do SX3 nao existe
nFieldPos := SX3->(FieldPos(cSX3Field))

If nFieldPos == 0
	RestArea(aAreaSX3)
	Return lRet
EndIf

If bBlockValue == Nil

	// teste por valor
	If cTestValue == Nil

		// se o teste nao existe altera o valor
		RecLock("SX3", .F.)
	 	SX3->(FieldPut(nFieldPos, cNewValue))
		MsUnlock()

		RestArea(aAreaSX3)
		lRet := .T.
	Else

		// se o teste existe, testa e altera o valor
		If AllTrim(Upper(cTestValue)) == AllTrim(Upper(SX3->(FieldGet(nFieldPos))))
			RecLock("SX3", .F.)
		 	SX3->(FieldPut(nFieldPos, cNewValue))
			MsUnlock()

			RestArea(aAreaSX3)
			lRet := .T.
	  	EndIf
	EndIf
Else

	// teste por bloco - nao implementado
	RestArea(aAreaSX3)
	Return lRet
EndIf

RestArea(aAreaSX3)
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDPCO³ Autor ³ TOTVS         			³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPCO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDPCO()
	UPDSIGAPCO()
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCOOpenSM0³ Autor ³ TOTVS         		  Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPCO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PCOOpenSM0()

	Local nLoop := 0

	For nLoop := 1 To 20
		dbUseArea(.T., , "SIGAMAT.EMP", "SM0", .T., .F.)
		If !Empty(Select("SM0"))
			lOpen := .T.
			dbSetIndex("SIGAMAT.IND")
			Exit
		EndIf
		Sleep(500)
	Next nLoop

	If !lOpen
		Aviso(STR0102,STR0115, {"Ok"}, 2) // "Atencao!" // "Nao foi possivel a abertura da tabela de empresas de forma exclusiva!"
	EndIf

Return lOpen

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AdmAbreSM0³ Autor ³ Orizio                ³ Data ³ 22/01/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna um array com as informacoes das filias das empresas ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AdmAbreSM0()
Local aArea			:= SM0->( GetArea() )
Local aAux			:= {}
Local aRetSM0		:= {}
Local lFWLoadSM0	:= FindFunction( "FWLoadSM0" )
Local lFWCodFilSM0 	:= FindFunction( "FWCodFil" )

If lFWLoadSM0
	aRetSM0	:= FWLoadSM0()
Else
	DbSelectArea( "SM0" )
	SM0->( DbGoTop() )
	While SM0->( !Eof() )
		aAux := { 	SM0->M0_CODIGO,;
					IIf( lFWCodFilSM0, FWGETCODFILIAL, SM0->M0_CODFIL ),;
					"",;
					"",;
					"",;
					SM0->M0_NOME,;
					SM0->M0_FILIAL }

		aAdd( aRetSM0, aClone( aAux ) )
		SM0->( DbSkip() )
	End
EndIf

RestArea( aArea )
Return aRetSM0

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³TamSXG ³ Autor ³ Alvaro Camillo Neto  	³ Data ³ 14/01/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Função que retorna tamanho do campo                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoTamSXG(cGrupo,nTamPad)
Local nSize := 0

DbSelectArea("SXG")
DbSetOrder(1)

IF DbSeek(cGrupo)
	nSize := SXG->XG_SIZE
Else
	nSize := nTamPad
Endif

Return nSize

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCOAtuSX9 ³ Autor ³TOTVS SA.              ³ Data ³21/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX9                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PCOAtuSX9()
Local aSX9      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local lDelInd   := .F.
Local cDelInd   := ''

PCOGrvTxt( " Inicio da Atualizacao" + " SX9" + CRLF)

aEstrut:= {"X9_DOM","X9_IDENT"	,"X9_CDOM"	,"X9_EXPDOM"			,"X9_EXPCDOM"			,"X9_PROPRI"	,"X9_LIGDOM"	,"X9_LIGCDOM"	,"X9_CONDSQL"	,"X9_USEFIL"	,"X9_ENABLE"	}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabelas utilizadas para compatibilizacao do SPED com P8 R1   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX9,{"CTD"	,"059"	,"AKD"	,"CTD_ITEM"					,"AKD_ITCTB" 	  			,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"CTD"	,"060"	,"AMJ"	,"CTD_ITEM"					,"AMJ_ITCTB"  	  			,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"CTD"	,"061"	,"AMZ"	,"CTD_ITEM"					,"AMZ_ITCTB"  	  			,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"CTH"	,"058"	,"AKD"	,"CTH_CLVL"					,"AKD_CLVLR"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"CTH"	,"059"	,"AMJ"	,"CTH_CLVL"					,"AMJ_CLVLR"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"CTH"	,"060"	,"AMZ"	,"CTH_CLVL"					,"AMZ_CLVLR"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"CTT"	,"142"	,"AKD"	,"CTT_CUSTO"				,"AKD_CC"	   	  	 		,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"CTT"	,"143"	,"AMJ"	,"CTT_CUSTO"				,"AMJ_CC"	  	  			,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"CTT"	,"144"	,"AMZ"	,"CTT_CUSTO"				,"AMZ_CC"	  	  			,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AK1"	,"006"	,"AKD"	,"AK1_CODIGO"				,"AKD_CODPLA" 	 			,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AK1"	,"007"	,"AMX"	,"AK1_CODIGO"				,"AMX_PLNORC"  	  	 		,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AK2"	,"001"	,"AK5"	,"AK2_CO"					,"AK5_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AK2"	,"002"	,"AK6"	,"AK2_CLASSE"				,"AK6_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AK2"	,"003"	,"AKF"	,"AK2_OPER"					,"AKF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AK2"	,"004"	,"CTD"	,"AK2_ITCTB"				,"CTD_ITEM"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AK2"	,"005"	,"CTH"	,"AK2_CLVLR" 				,"CTH_CLVL"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AK2"	,"006"	,"CTT"	,"AK2_CC"					,"CTT_CUSTO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AK2"	,"007"	,"AMF"	,"AK2_UNIORC"				,"AMF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AK5"	,"001"	,"CTM"	,"AK5_MASC"					,"CTM_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AK5"	,"002"	,"AMJ"	,"AK5_CODIGO"				,"AMJ_CO"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AK6"	,"001"	,"AKF"	,"AK6_OPERA"				,"AKF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AK6"	,"002"	,"AMJ"	,"AK6_CODIGO"				,"AMJ_CLASSE"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AK6"	,"003"	,"AMZ"	,"AK6_CODIGO"				,"AMZ_CLASSE"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AKB"	,"002"	,"AM1"	,"AKB_PROCES+AKB_ITEM" 		,"AM1_PROINT+AM1_ITEINT"	,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AK8"	,"004"	,"AMJ"	,"AK8_CODIGO"				,"AMJ_PROCES"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AKF"	,"001"	,"AMJ"	,"AKF_CODIGO"				,"AMJ_OPER"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKF"	,"002"	,"AMZ"	,"AKF_CODIGO"				,"AMZ_OPER"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AK6"	,"001"	,"AKF"	,"AK6_OPERPA"				,"AKF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AKC"	,"001"	,"AK5"	,"AKC_CO"					,"AK5_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AKC"	,"001"	,"AK6"	,"AKC_CLASSE"				,"AK6_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKC"	,"002"	,"AKF"	,"AKC_OPER"					,"AKF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKC"	,"003"	,"AL2"	,"AKC_TPSALD"				,"AL2_TPSALD"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKC"	,"004"	,"CTD"	,"AKC_ITCTB"				,"CTD_ITEM"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKC"	,"005"	,"CTH"	,"AKC_CLVLR"				,"CTH_CLVL"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKC"	,"006"	,"CTT"	,"AKC_CC"					,"CTT_CUSTO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKC"	,"007"	,"AMF"	,"AKC_UNIORC"				,"AMF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AKD"	,"001"	,"AK1"	,"AKD_CODPLA"				,"AK1_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKD"	,"002"	,"AK5"	,"AKD_CO"					,"AK5_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKD"	,"003"	,"AK5"	,"AKD_COSUP"				,"AK5_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKD"	,"004"	,"AK6"	,"AKD_CLASSE"				,"AK6_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKD"	,"005"	,"AK8"	,"AKD_PROCES"				,"AK8_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKD"	,"006"	,"AKF"	,"AKD_OPER"					,"AKF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKD"	,"007"	,"AL2"	,"AKD_TPSALD"				,"AL2_TPSALD"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKD"	,"008"	,"CTD"	,"AKD_ITCTB"				,"CTD_ITEM"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKD"	,"009"	,"CTH"	,"AKD_CLVLR"				,"CTH_CLVL"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKD"	,"010"	,"CTT"	,"AKD_CC"					,"CTT_CUSTO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKD"	,"011"	,"AMF"	,"AKD_UNIORC"				,"AMF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AKG"	,"001"	,"AL1"	,"AKG_ORCAME"				,"AK1_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKG"	,"002"	,"AK3"	,"AK3_ORCAME+AK3_CO"		,"AKG_ORCAME+AKG_CO"		,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AKH"	,"001"	,"AKA"	,"AKA_PROCES+AKA_ITEM"		,"AKH_PROCES+AKH_ITEM"		,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKH"	,"002"	,"AKJ"	,"AKH_CODBLQ"				,"AKJ_COD"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AKI"	,"001"	,"AK5"	,"AKI_CO"					,"AK5_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKI"	,"002"	,"AK6"	,"AKI_CLASSE"				,"AK6_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKI"	,"003"	,"AKA"	,"AKI_PROCES+AKI_ITEM"		,"AKA_PROCES+AKA_ITEM"		,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKI"	,"004"	,"AKF"	,"AKI_OPER"					,"AKF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKI"	,"005"	,"AL2"	,"AKI_TPSALD"				,"AL2_TPSALD"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKI"	,"006"	,"CTD"	,"AKI_ITCTB"				,"CTD_ITEM"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKI"	,"007"	,"CTH"	,"AKI_CLVLR"				,"CTH_CLVL"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKI"	,"008"	,"CTT"	,"AKI_CC"					,"CTT_CUSTO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKI"	,"009"	,"AMF"	,"AKI_UNIORC"				,"AMF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AKJ"	,"001"	,"AKW"	,"AKJ_NIVPR"				,"AKW_NIVEL"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKJ"	,"002"	,"AL1"	,"AKJ_CONFIG"				,"AL1_CONFIG"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKJ"	,"003"	,"AL3"	,"AKJ_PRVCFG"				,"AL3_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKJ"	,"004"	,"AL3"	,"AKJ_REACFG"				,"AL3_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKJ"	,"005"	,"AKW"	,"AKJ_NIVRE"				,"AKW_NIVEL"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AKL"	,"001"	,"AL1"	,"AKL_CUBE"					,"AL1_CONFIG"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AKM"	,"001"	,"AKL"	,"AKM_CONFIG"				,"AKL_CONFIG"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AKN"	,"001"	,"AKL"	,"AKN_CONFIG"				,"AKL_CONFIG"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AKR"	,"001"	,"AK1"	,"AKR_ORCAME"				,"AK1_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AKS"	,"001"	,"AL1"	,"AKS_CONFIG"				,"AL1_CONFIG"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AKT"	,"001"	,"AL1"	,"AKT_CONFIG"				,"AL1_CONFIG"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AKV"	,"001"	,"CTH"	,"AKV_CV_INI"				,"CTH_CLVL"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKV"	,"002"	,"CTH"	,"AKV_CV_FIN"				,"CTH_CLVL"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AKW"	,"001"	,"AL1"	,"AKW_COD"					,"AL1_CONFIG"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AKX"	,"001"	,"CTT"	,"AKX_CC_INI"				,"CTT_CUSTO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKX"	,"002"	,"CTT"	,"AKX_CC_FIN"				,"CTT_CUSTO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AKY"	,"001"	,"CTD"	,"AKY_IC_INI"				,"CTD_ITEM"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AKY"	,"002"	,"CTD"	,"AKY_IC_FIN"				,"CTD_ITEM"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AL1"	,"005"	,"AL3"	,"AL1_CONFIG"				,"AL3_CONFIG"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AL1"	,"006"	,"AKL"	,"AL1_CONFIG"  				,"AKL_CUBE"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AL1"	,"007"	,"AL8"	,"AL1_CONFIG"  				,"AL8_CUBE"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AL1"	,"008"	,"AL9"	,"AL1_CONFIG"				,"AL9_CUBE"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AL3"	,"001"	,"AL1"	,"AL3_CONFIG"				,"AL1_CONFIG"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AL3"	,"002"	,"AL9"	,"AL3_CONFIG"				,"AL9_CONFIG"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AL4"	,"001"	,"AKW"	,"AL4_NIVEL"				,"AKW_NIVEL"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AL4"	,"002"	,"AL1"	,"AL4_CONFIG"				,"AL1_CONFIG"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AL4"	,"003"	,"AL3"	,"AL4_CODIGO"				,"AL3_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AL8"	,"001"	,"AL1"	,"AL8_CUBE"					,"AL1_CONFIG"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AL9"	,"001"	,"AL3"	,"AL9_CONFIG"				,"AL3_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"ALF"	,"001"	,"ALH"	,"ALF_PRGREL"				,"ALH_PRGREL"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"ALG"	,"001"	,"SM4"	,"ALG_FORMUL"				,"M4_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"ALI"	,"001"	,"AKJ"	,"ALI_CODBLQ"				,"AKJ_COD"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"ALJ"	,"001"	,"AK1"	,"ALJ_CODPLA"				,"AK1_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALJ"	,"002"	,"AK5"	,"ALJ_CO"					,"AK5_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALJ"	,"003"	,"AK6"	,"ALJ_CLASSE"				,"AK6_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALJ"	,"004"	,"AK8"	,"ALJ_PROCES"				,"AK8_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALJ"	,"005"	,"AKF"	,"ALJ_OPER"					,"AKF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALJ"	,"006"	,"CTD"	,"ALJ_ITCTB"				,"CTD_ITEM"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALJ"	,"007"	,"CTH"	,"ALJ_CLVLR"				,"CTH_CLVL"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALJ"	,"008"	,"CTT"	,"ALJ_CC"					,"CTT_CUSTO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALJ"	,"009"	,"AK5"	,"ALJ_COSUP"				,"AK5_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALJ"	,"010"	,"AMF"	,"ALJ_UNIORC"				,"AMF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"ALM"	,"001"	,"AKJ"	,"ALM_COD"					,"AKJ_COD"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"ALN"	,"001"	,"AK5"	,"ALN_CO"					,"AK5_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALN"	,"002"	,"AK6"	,"ALN_CLASSE"				,"AK6_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALN"	,"003"	,"AKF"	,"ALN_OPER"					,"AKF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALN"	,"004"	,"SB1"	,"ALN_PROIND"				,"B1_COD"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALN"	,"005"	,"CTD"	,"ALN_ITCTB"				,"CTD_ITEM"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALN"	,"006"	,"CTH"	,"ALN_CLVLR"				,"CTH_CLVL"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALN"	,"007"	,"CTT"	,"ALN_CC"					,"CTT_CUSTO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"ALO"	,"001"	,"AK5"	,"ALO_CO"					,"AK5_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALO"	,"002"	,"AK6"	,"ALO_CLASSE"				,"AK6_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALO"	,"003"	,"AKF"	,"ALO_OPER"					,"AKF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALO"	,"004"	,"CTD"	,"ALO_ITCTB"				,"CTD_ITEM"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALO"	,"005"	,"CTH"	,"ALO_CLVLR"				,"CTH_CLVL"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALO"	,"006"	,"CTT"	,"ALO_CC"					,"CTT_CUSTO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"ALP"	,"001"	,"AK5"	,"ALP_CO"					,"AK5_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALP"	,"002"	,"AK6"	,"ALP_CLASSE"				,"AK6_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALP"	,"003"	,"AKF"	,"ALP_OPER"					,"AKF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALP"	,"004"	,"ALQ"	,"ALP_TIPO"					,"ALQ_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALP"	,"005"	,"CTD"	,"ALP_ITCTB"				,"CTD_ITEM"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALP"	,"006"	,"CTH"	,"ALP_CLVLR"				,"CTH_CLVL"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALP"	,"007"	,"CTT"	,"ALP_CC"					,"CTT_CUSTO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"ALR"	,"001"	,"AM1"	,"ALR_TPCOD"				,"AM1_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALR"	,"002"	,"AMD"	,"ALR_VARCOD"				,"AMD_VARCOD"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALR"	,"003"	,"SB1"	,"ALR_CODPRO"				,"B1_COD"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"ALT"	,"001"	,"ALS"	,"ALT_REGPAD"				,"ALS_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALT"	,"002"	,"SE4"	,"ALT_COND"					,"E4_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALT"	,"003"	,"SM4"	,"ALT_FORMUL"				,"M4_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"ALX"	,"001"	,"AK5"	,"ALX_CO"					,"AK5_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALX"	,"002"	,"AK6"	,"ALX_CLASSE"				,"AK6_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALX"	,"003"	,"AKF"	,"ALX_OPER"					,"AKF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALX"	,"004"	,"CTD"	,"ALX_ITCTB"				,"CTD_ITEM"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALX"	,"005"	,"CTH"	,"ALX_CLVLR"				,"CTH_CLVL"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALX"	,"006"	,"CTT"	,"ALX_CC"					,"CTT_CUSTO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"ALV"	,"001"	,"AMU"	,"ALV_CODIGO"				,"AMU_CODPLN"  		 		,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALV"	,"002"	,"AMM"	,"ALV_CODIGO"				,"AMM_PLNORC"  		 		,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALV"	,"003"	,"AMB"	,"ALV_CFGPLN"				,"AMB_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALV"	,"004"	,"AMG"	,"ALV_FASE"					,"AMG_COD"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AM1"	,"001"	,"AKB"	,"AM1_PROINT"				,"AKB_PROCES"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AM1"	,"002"	,"SE4"	,"AM1_COND"					,"E4_CODIGO"                ,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AM1"	,"003"	,"AKB"	,"AM1_PROINT"				,"AKB_ITEM"                 ,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AM3"	,"001"	,"ALS"	,"AM3_REGPAD"				,"ALS_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AM3"	,"002"	,"AM1"	,"AM3_TPCOD"				,"AM1_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AM3"	,"003"	,"AMD"	,"AM3_VARCOD"				,"AMD_VARCOD"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AM3"	,"004"	,"SM4"	,"AM3_FORMUL"				,"M4_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AM4"	,"001"	,"ALS"	,"AM4_REGPAD"				,"ALS_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AM4"	,"002"	,"SE4"	,"AM4_COND"					,"E4_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AM4"	,"003"	,"SM4"	,"AM4_FORMUL"				,"M4_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AM5"	,"001"	,"AM1"	,"AM5_TPCOD"				,"AM1_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AM5"	,"002"	,"AMD"	,"AM5_VARCOD"				,"AMD_VARCOD"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AM6"	,"001"	,"AM3"	,"AM6_GRPPAI"				,"AM3_GRUPO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AM6"	,"002"	,"AM3"	,"AM6_GRCOMP"				,"AM3_GRUPO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AM7"	,"001"	,"AM3"	,"AM7_GRUPO"				,"AM3_GRUPO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AM8"	,"001"	,"AK5"	,"AM8_CO"					,"AK5_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AM8"	,"002"	,"AK6"	,"AM8_CLASSE"				,"AK6_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AM8"	,"003"	,"AKF"	,"AM8_OPER"					,"AKF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AM8"	,"004"	,"AM1"	,"AM8_TPCOD"				,"AM1_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AM8"	,"005"	,"AMD"	,"AM8_VARCOD"				,"AMD_VARCOD"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AM8"	,"006"	,"CTD"	,"AM8_ITCTB"				,"CTD_ITEM"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AM8"	,"007"	,"CTH"	,"AM8_CLVLR"				,"CTH_CLVL"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AM8"	,"008"	,"CTT"	,"AM8_CC"					,"CTT_CUSTO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AM9"	,"001"	,"AK5"	,"AM9_CO"					,"AK5_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AM9"	,"002"	,"AK6"	,"AM9_CLASSE"				,"AK6_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AM9"	,"003"	,"AKF"	,"AM9_OPER"					,"AKF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AM9"	,"004"	,"CTD"	,"AM9_ITCTB"				,"CTD_ITEM"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AM9"	,"005"	,"CTH"	,"AM9_CLVLR"				,"CTH_CLVL"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AM9"	,"006"	,"CTT"	,"AM9_CC"					,"CTT_CUSTO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AMA"	,"001"	,"AM1"	,"AMA_CFGPLN"				,"AM1_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMA"	,"002"	,"AMD"	,"AMA_TPCOD"				,"AMD_VARCOD"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMA"	,"003"	,"AM1"	,"AMA_VARCO"				,"AM1_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMA"	,"004"	,"AMD"	,"AMA_VARCOD"				,"AMD_VARCOD"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AMH"	,"001"	,"AMG"	,"AMH_CODFAS"				,"AMG_COD"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMH"	,"002"	,"AMI"	,"AMH_CODEVT"				,"AMI_CODEVT"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AMJ"	,"001"	,"AK5"	,"AMJ_CO"					,"AK5_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMJ"	,"002"	,"AK6"	,"AMJ_CLASSE"				,"AK6_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMJ"	,"003"	,"AK8"	,"AMJ_PROCES"				,"AK8_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMJ"	,"004"	,"AKF"	,"AMJ_OPER"					,"AKF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMJ"	,"005"	,"CTD"	,"AMJ_ITCTB"				,"CTD_ITEM"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMJ"	,"006"	,"CTH"	,"AMJ_CLVLR"				,"CTH_CLVL"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMJ"	,"007"	,"CTT"	,"AMJ_CC"					,"CTT_CUSTO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMJ"	,"008"	,"AMF"	,"AMJ_UNIORC"				,"AMF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AMK"	,"001"	,"AK5"	,"AMK_CO"					,"AK5_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMK"	,"002"	,"AK6"	,"AMK_CLASSE"				,"AK6_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMK"	,"003"	,"AKF"	,"AMK_OPER"					,"AKF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMK"	,"004"	,"CTD"	,"AMK_ITCTB"				,"CTD_ITEM"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMK"	,"005"	,"CTH"	,"AMK_CLVLR"				,"CTH_CLVL"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMK"	,"006"	,"CTT"	,"AMK_CC"					,"CTT_CUSTO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMK"	,"007"	,"AMF"	,"AMK_UNIORC"				,"AMF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AMM"	,"001"	,"AMP"	,"AMM_CODIGO"				,"AMP_CODPRO"		 		,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMM"	,"002"	,"ALV"	,"AMM_PLNORC"				,"ALV_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AMP"	,"001"	,"AMF"	,"AMP_CODUNI"				,"AMF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AMR"	,"001"	,"AMQ"	,"AMR_EVENT"				,"AMQ_EVENT"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AMU"	,"001"	,"ALV"	,"AMU_CODPLN"				,"ALV_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AMX"	,"001"	,"AK1"	,"AMX_PLNORC"				,"AK1_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMX"	,"002"	,"AMY"	,"AMX_CODIGO"				,"AMY_CODPRO"  		   		,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMX"	,"003"	,"AMV"	,"AMX_CODIGO"				,"AMV_PROJOR"		 		,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMX"	,"004"	,"AK1"	,"AMX_CODIGO"				,"AK1_CODIGO"		 		,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AMV"	,"001"	,"AK5"	,"AMV_CODCON"				,"AK5_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMV"	,"002"	,"AMX"	,"AMV_PROJOR"				,"AMX_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"AMZ"	,"001"	,"AK6"	,"AMZ_CLASSE"				,"AK6_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMZ"	,"002"	,"AKF"	,"AMZ_OPER"					,"AKF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMZ"	,"003"	,"CTD"	,"AMZ_ITCTB"				,"CTD_ITEM"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMZ"	,"004"	,"CTH"	,"AMZ_CLVLR"				,"CTH_CLVL"					,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMZ"	,"005"	,"CTT"	,"AMZ_CC"					,"CTT_CUSTO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"AMZ"	,"006"	,"AMF"	,"AMZ_UNIORC"				,"AMF_CODIGO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

Aadd(aSX9,{"ALB"	,"001"	,"AKJ"	,"ALB_CODIGO"				,"AKJ_GRPUSR"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})
Aadd(aSX9,{"ALB"	,"001"	,"ALC"	,"ALB_CODIGO"				,"ALC_GRUPO"				,"S"			,"1"			,"N"			,""				,"S"			,"S"})

ProcRegua(Len(aSX9))

dbSelectArea("SX9")
SX9->(DbSetOrder(2))

For i:= 1 To Len(aSX9)
	If !Empty(aSX9[i,1])
		If !DbSeek(aSX9[i,3]+aSX9[i,1])
			RecLock("SX9",.T.)
			lDelInd := .F.
		Else
			RecLock("SX9",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf


		For j:=1 To Len(aSX9[i])
			If FieldPos(aEstrut[j])>0
				FieldPut(FieldPos(aEstrut[j]),aSX9[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		If lDelInd
			#IFDEF TOP
				TcInternal(60,RetSqlName(aSX9[i,1]) + "|" + RetSqlName(aSX9[i,1]) + aSX9[i,2]) //Exclui sem precisar baixar o TOP
			#ELSE
				cDelInd += aSX9[i,1]+"/"
			#ENDIF
		Endif
		IncProc(STR0111) // "Atualizando SX9..."
	EndIf
Next i

PCOGrvTxt( " " + STR0112+CHR(13)+CHR(10) ) // "SX9 atualizado  : X9_CDOM = CVC"

If !Empty(cDelInd)
	PCOGrvTxt( STR0113+CHR(13)+CHR(10) ) // "Apague os indices da tabela: SX9"
EndIf

PCOGrvTxt( " Fim da Atualizacao" + " SX9" + CRLF + CRLF)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ProxSX3  ³ Autor ³ --------------------- ³ Data ³ 07/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a próxima ordem disponivel no SX3 para o ALIAS     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAPCO                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProxSX3(cAlias,cCpo)
Local aArea 	:= GetArea()
Local aAreaSX3 	:= SX3->(GetArea())
Local nOrdem	:= 0
Local nPosOrdem	:= 0

Static aOrdem	:= {}

Default cCpo	:= ""

IF !Empty(cCpo)
	SX3->(DbSetOrder(2))
	IF SX3->(DbSeek(cCpo))
		nOrdem := Val(RetAsc(SX3->X3_ORDEM,3,.F.))
	ENDIF
ENDIF

IF Empty(cCpo) .OR. nOrdem == 0

	IF (nPosOrdem := aScan(aOrdem, {|aLinha| aLinha[1] == cAlias})) == 0

		SX3->(dbSetOrder(1))
		SX3->(DbSeek(cAlias))
		WHILE SX3->(!EOF()) .AND. SX3->X3_ARQUIVO == cAlias
			nOrdem++
			SX3->(dbSkip())
		END
		nOrdem++
		AADD(aOrdem,{cAlias,nOrdem})

	ELSE
    	aOrdem[nPosOrdem][2]++
    	nOrdem := aOrdem[nPosOrdem][2]
    ENDIF

ENDIF

RestArea(aAreaSX3)
RestArea(aArea)
Return RetAsc(Str(nOrdem),2,.T.)


//-------------------------------------------------------------------
/*/{Protheus.doc} PCOGrvTxt
Efetua a geração do txt de log.

@author Protheus 
@since 04/01/2016
@version P11 
/*/
//-------------------------------------------------------------------

Static Function PCOGrvTxt( cTexto )

Static cLogFile := Nil
Static nHandle	:=	-1

If cLogFile == Nil
	cLogFile := CriaTrab( , .F. ) + ".log"
	nHandle	:=	MsFCreate (cLogFile,,.T.)
Endif

If nHandle > 0
	FWrite(nHandle, cTexto, Len (cTexto))
Endif

Return nHandle


//-------------------------------------------------------------------
/*/{Protheus.doc} PCOAtuSXD
Inclusao SXD - Rotinas para Schedule

@author Protheus 
@since 04/01/2016
@version P11 
/*/
//-------------------------------------------------------------------

Static Function PCOAtuSXD()
Local aSXD   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local cAlias := ''
Local lSXD   := .F.

aEstrut:= { "XD_TIPO","XD_FUNCAO","XD_PERGUNT","XD_ORDBRZ","XD_ORDSPA","XD_ORDENG",;
			"XD_PROPRI","XD_TITBRZ","XD_TITSPA","XD_TITENG","XD_DESCBRZ","XD_DESCSPA",;
			"XD_DESCENG"}
			
AADD(aSXD,{"P","PCOA301","PCA300","","","",;
		   "S",;
		   "Reprocessamento de Cubos MultiThread",;
		   "reprocesamiento Cubos MultiThread",;
		   "MultiThread Cube Reprocessing",;
		   "Este programa tem como objetivo reprocessar os cubos em multithread para melhoria de performance.",;
		   "Este programa tiene como objetivo volver a procesar los cubos en multithreading para mejorar el rendimiento.",;
		   "This program aims to reprocess the multithreaded cubes for performance improvement."})

ProcRegua(Len(aSXD))

dbSelectArea("SXD")
dbSetOrder(1) // FUNCAO
For i:= 1 To Len(aSXD)
	If !Empty(aSXD[i][1])
		If !MsSeek(Padr(aSXD[i,2], Len(SXD->XD_FUNCAO)))
			lSXD := .T.
			If !(aSXD[i,2]$cAlias)
				cAlias += aSXD[i,2]+"/"
			EndIf
			
			RecLock("SXD",.T.)
			
			For j:=1 To Len(aSXD[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXD[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc("Atualizando configuracao do Scheduler.")
		EndIf
	EndIf
Next i

If lSXD
	cTexto := "Configuracoes do Schedule atualizadas: "+cAlias+CRLF
EndIf

Return cTexto
