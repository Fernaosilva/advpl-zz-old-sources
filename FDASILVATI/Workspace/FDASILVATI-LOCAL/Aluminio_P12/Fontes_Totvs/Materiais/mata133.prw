#INCLUDE "Protheus.ch"
#INCLUDE "MATA133.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MATA133  º Autor ³ Microsiga			 º Data ³  15/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Painel de mensagens da integração Protheus X ACC.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integração Protheus X ACC                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MATA133()
Local aCores := {}

Private cCadastro := STR0001 //Monitor ACC
Private aRotina   := MenuDef()

dbSelectArea("SCZ")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta legenda  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aCores,{'CZ_STATUS=="1"','BR_AMARELO'})  //Aguardando retorno ACC.
aAdd(aCores,{'CZ_STATUS=="2"','BR_VERMELHO'}) //Erro no envio/recebimento.

mBrowse(6,1,22,75,"SCZ",,,,,,aCores)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MA133LEG ºAutor  | Andre Anjos        ºData  ³  05/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Monta legenda.                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus X ACC                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ma133Leg()
Local aLegenda := {}

aAdd(aLegenda,{'BR_AMARELO',STR0025}) //Aguardando retorno ACC
aAdd(aLegenda,{'BR_VERMELHO',STR0024}) //Erro no envio/recebimento


BrwLegenda(cCadastro,STR0002,aLegenda) //Legenda
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MenuDef   ºAutor  ³ Andre Anjos        º Data ³  05/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cria array aRotina                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA133                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()     

Private aRotina := { 	{STR0003,"AxPesqui",0,1,1,.F.} ,; 	//Pesquisar
             		  	{STR0004,"AxVisual",0,2} ,; 		//Visualizar
                        {STR0005,"Ma133Rep",0,4,6,.F.},; 	//Reprocessar
			            {STR0006,{	{STR0026,"A133Deleta",0,5},;
			            {STR0027,"Ma133Del",0,5}},0,5},; //Excluir
			            {STR0002,"Ma133Leg",0,1,2,.F.}	} //Legenda

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada utilizado para inserir novas opcoes no array aRotina  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("MA133MNU")
	ExecBlock("MA133MNU",.F.,.F.)
EndIf

Return aRotina

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  | Ma133Rep ºAutor  ³Microsiga           º Data ³  29/04/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Efetua o reprocessamento do envio/recebimento de mensagens º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integração Protheus X ACC                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ma133Rep()

MsgRun(STR0029,STR0030,{|| CursorWait(), A133Reproc() ,CursorArrow()})	//'Aguarde, reprocessando mensagem...'#Portal ACC

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |A133ReprocºAutor  ³Microsiga           º Data ³  29/04/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Efetua o reprocessamento do envio/recebimento de mensagens º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integração Protheus X ACC                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A133Reproc()
Local aNaoExiste := {}
Local nX		 := 0
Local cErro      := ""
Local cWarning	 := ""
Local oXml		 := Nil

PRIVATE lIsACC   := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Reprocessa somente mensagens com erro. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SCZ->CZ_STATUS # "2"
	Aviso(STR0007,STR0008,{"Ok"}) //Apenas mensagens com erro podem ser reprocessadas.
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera objeto com estrutura XML. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oXml := XmlParserFile(SCZ->CZ_ARQUIVO,"_",@cErro,@cWarning)
	If !Empty(cErro) .And. AllTrim(SCZ->CZ_MSG) $ '511/530/710/720'
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Nao da para reprocessar arquivos com erro enviados pela ACC.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Aviso(STR0009,STR0010 +CRLF +cErro,{"Ok"}) //Esta mensagem possui erro na sintaxe XML e por isto não poderá ser reprocessada.
	Else
		Do Case
			Case SCZ->CZ_MSG == "506"
				If Empty(cErro)
					cErro := WebbSend("506",SCZ->CZ_ARQUIVO,.F.)
					If !Empty(cErro) .And. !('<HTML>' $ cErro)
						//-- Sucesso
						RecLock("SCZ",.F.)
						Replace CZ_STATUS With '1'
						MsUnLock()
						MSMM(CZ_CODLOG,,,"Comunicação estabelecida com sucesso. Aguardando retorno ACC confirmando o processamento da mensagem.",1,,,'SCZ','CZ_CODLOG')
					Else
						If Empty(cErro)
							cErro := cLog := "Não houve resposta do servidor informado no parâmetro MV_ACCSERV." +CRLF+CRLF
							cErro += "Verifique:"+CRLF
							cErro += "1) Se o servidor Protheus está conectado a Internet."+CRLF
							cErro += "2) Se há restrições a conexão por firewall ou proxy."+CRLF
							cErro += "3) Se a URL informada no parâmetro MV_ACCSERV é válida."+CRLF+CRLF
							cErro += "Se necessário, entre em contato com o suporte."
						EndIf
						//-- Erro
						MSMM(CZ_CODLOG,,,cErro,1,,,'SCZ','CZ_CODLOG')
					EndIf
				EndIf
			Case SCZ->CZ_MSG == "511"
				cErro := Webb511(oXml,SCZ->CZ_ARQUIVO,.T.)
			Case SCZ->CZ_MSG == "530"
				cErro := Webb530(oXml,SCZ->CZ_ARQUIVO,.T.)
			Case SCZ->CZ_MSG == "533"
				If Empty(cErro)
					cErro := WebbSend("533",SCZ->CZ_ARQUIVO,.F.)
					If !Empty(cErro) .And. !('<HTML>' $ cErro)
						//-- Sucesso
						RecLock("SCZ",.F.)
						dbDelete()
						MsUnLock()
					Else
						If Empty(cErro)
							cErro := "Não houve resposta do servidor informado no parâmetro MV_ACCSERV."
						EndIf
						//-- Erro
						MSMM(CZ_CODLOG,,,cErro,1,,,'SCZ','CZ_CODLOG')	
					EndIf
				EndIf
			Case SCZ->CZ_MSG == "582"
				If Empty(cErro)
					cErro := WebbSend("582",SCZ->CZ_ARQUIVO,.F.)
					If !Empty(cErro) .And. !('<HTML>' $ cErro)
						//-- Sucesso
						RecLock("SCZ",.F.)
						dbDelete()
						MsUnLock()
					Else
						If Empty(cErro)
							cErro := "Não houve resposta do servidor informado no parâmetro MV_ACCSERV."
						EndIf
						//-- Erro
						MSMM(CZ_CODLOG,,,cErro,1,,,'SCZ','CZ_CODLOG')	
					EndIf
				EndIf
			Case SCZ->CZ_MSG == "710" 
				cErro := Webb710(oXml,SCZ->CZ_ARQUIVO,.T.,aNaoExiste)
				While Len(aNaoExiste) > 0
					 //Existem fornecedores nesta mensagem não cadastrados no sistema. 
					 //Não será possível reprocessar esta mensagem, enquanto os mesmos não forem cadastrados. 
					 //Deseja incluir os fornecedores agora?
					If Aviso(STR0007,STR0011,{STR0012,STR0013}) == 1
						For nX := 1 To Len(aNaoExiste)
							A020WebbIc({{"A2_CGC",aNaoExiste[nX,1]},{"A2_NOME",aNaoExiste[nX,2]},{"A2_TIPO","J"}})
						Next					
						cErro := Webb710(oXml,SCZ->CZ_ARQUIVO,.T.,aNaoExiste)
					Else
						cErro := ""
						Exit
					EndIf
				End
			Case SCZ->CZ_MSG == "720"
				cErro := Webb720(oXml,SCZ->CZ_ARQUIVO,.T.,aNaoExiste)
				While Len(aNaoExiste) > 0
					//Existem fornecedores nesta mensagem não cadastrados no sistema. 
					//Não será possível reprocessar esta mensagem, enquanto os mesmos não forem cadastrados. 
					//Deseja incluir os fornecedores agora?
					If Aviso(STR0007,STR0011,{STR0012,STR0013}) == 1
						For nX := 1 To Len(aNaoExiste)
							A020WebbIc({{"A2_CGC",aNaoExiste[nX,1]},{"A2_NOME",aNaoExiste[nX,2]},{"A2_TIPO","J"}})
						Next					
						cErro := Webb720(oXml,SCZ->CZ_ARQUIVO,.T.,aNaoExiste)
					Else
						cErro := ""
						Exit
					EndIf
				End
		EndCase
	EndIf
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MA133Del ºAutor  ³Microsiga           ºData  ³  29/04/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Apaga mensagens de forma multipla                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus X ACC                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ma133Del()
Local aParam := {}
Local dDtIni := SToD(StrZero(If(Month(dDataBase)-1==1,Year(dDataBase)-1,Year(dDataBase)),4) +;
				If(Month(dDataBase)-1==1,"12",StrZero(Month(dDataBase)-1,2)) +"01")
Local dDtFim := dDtIni + If(Month(dDataBase)-1==2,27,If(StrZero(Month(dDataBase)-1,2) $ '010305070812',30,29))
Local aRet	 := {dDtIni,dDtFim,.T.}
Local cAlias := "SCZ"
Local cQuery := "" 
Local cSeek  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta parametros da ParamBox ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aParam,{1,STR0014,aRet[1],,"","","",60 ,.T. }) //Mensagens de
aAdd(aParam,{1,STR0015,aRet[2],,"","","",60 ,.T. }) //Mensagens ate
aAdd(aParam,{5,STR0020,aRet[3],100,,}) //Excluir arquivos XML vinculados.

If ParamBox(aParam,STR0021,aRet,,,.T.,120,3,,,.F.,.F.) //"Exclusao Multipla" 
	Begin Transaction
	
	#IFDEF TOP
		cAlias := GetNextAlias()
		cQuery := "SELECT R_E_C_N_O_ AS REGISTRO FROM " +RetSqlName("SCZ") +" WHERE "
		cQuery += "CZ_DATA >= '" +DToS(aRet[1]) +"' AND " 
		cQuery += "CZ_DATA <= '" +DToS(aRet[2]) +"' AND "
		cQuery += "D_E_L_E_T_ = ' '" 
	
		dbUseArea(.T., "TOPCONN", TcGenQry(,,cQuery), cAlias, .T., .T.)
	#ENDIF                                       
		
	dbSelectArea(cAlias)
	dbGoTop()
	#IFNDEF TOP
		dbSetOrder(1)
	#ENDIF
	While !Eof()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Valida filtros  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		#IFDEF TOP
			SCZ->(dbGoto((cAlias)->REGISTRO))
		#ELSE	
			If DToS(CZ_DATA) < DToS(aRet[1]) .Or. DToS(CZ_DATA) > DToS(aRet[2])
				dbSkip()
				Loop
			EndIf
		#ENDIF
		
		//-- Libera SC
		If SCZ->CZ_MSG = "506" .And. cEmpAnt == Left(SCZ->CZ_DOC506,2)
			cSeek := Right(SCZ->CZ_DOC506,Len(SCZ->CZ_DOC506)-2)
			SC1->(dbSetOrder(1))
			SC1->(dbSeek(cSeek))
			While !SC1->(EOF()) .And. SC1->(C1_FILIAL+C1_NUM) == cSeek
				RecLock("SC1",.F.)
				Replace SC1->C1_ACCPROC With '2'
				SC1->(MsUnLock())
				SC1->(dbSkip())
			End
		EndIf
		
		dbSelectArea("SCZ")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Deleta o arquivo XML ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aRet[3]
			FErase(AllTrim(CZ_ARQUIVO))
		EndIf
		
		MSMM(CZ_CODLOG,,,,2,,,'SCZ','CZ_CODLOG')
		RecLock("SCZ",.F.)		
		dbDelete()
		MsUnLock()
		#IFDEF TOP
			dbSelectArea(cAlias)		
		#ENDIF
		dbSkip()
	End
	#IFDEF TOP
		dbCloseArea()
	#ELSE
		dbSetOrder(1)
	#ENDIF
	
	End Transaction
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A133DelArqºAutor  ³ Andre Anjos		 º Data ³  05/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Deleta o log de mensagem e o arquivo relacionado			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA133                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A133Deleta(cAlias,nReg,nOpc)
Local lConf := .F.
Local cFile := ""
Local cSeek := Right(CZ_DOC506,Len(CZ_DOC506)-2)

Begin Transaction

cFile := AllTrim(CZ_ARQUIVO)
lConf := AxDeleta(cAlias,nReg,nOpc) == 2

If lConf 
	MSMM(CZ_CODLOG,,,,2,,,'SCZ','CZ_CODLOG')
	
	//-- Libera SC
	If CZ_MSG = "506" .And. cEmpAnt == Left(CZ_DOC506,2)
		SC1->(dbSetOrder(1))
		SC1->(dbSeek(cSeek))
		While !SC1->(EOF()) .And. SC1->(C1_FILIAL+C1_NUM) == cSeek
			RecLock("SC1",.F.)
			Replace C1_ACCPROC With '2'
			MsUnLock()
			SC1->(dbSkip())
		End
	EndIf
	
	If Aviso(STR0007,STR0022,{STR0012,STR0013}) == 1 //Exclui arquivo XML vinculado?
		FErase(cFile)
	EndIf
EndIf

End Transaction

Return