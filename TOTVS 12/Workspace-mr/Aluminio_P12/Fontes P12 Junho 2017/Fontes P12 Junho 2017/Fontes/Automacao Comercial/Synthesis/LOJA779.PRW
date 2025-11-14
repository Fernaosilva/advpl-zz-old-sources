#INCLUDE "PROTHEUS.CH" 
#INCLUDE "LOJA779.CH" 
#INCLUDE "AP5MAIL.CH"
#INCLUDE "STFSENDMAIL.CH"

#Define TERMWSDL ".apw"

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA779
Rotina para envio de email quando existir algum registro com erro nas 
tabelas intermediarias de integracao MF3 e MEY 

@param lJob		Se esta executando via Job ou pelo Protheus.       
@param cEmpJob 	Codigo da Empresa para a preparacao do ambiente
@param cFilJob 	Codigo da Filial para a preparacao do ambiente
@param cJobName	Nome do Job que esta executando a rotina.        
    
@author Carlos.Gorgulho
@since 16/03/2015
@version P11.80
*/
//-------------------------------------------------------------------
Function LOJA779(lJob, cEmpJob, cFilJob, cJobName)

Local aEmps		:= {}				// Array com as empresas para o processamento
Local cEmpNow	:= ""				// Empresa atual do processamento
Local cFilNow	:= ""				// Filial atual do processamento
Local cQry		:= ""				// Query para filtro dos dados na tabela MF3
Local cAls		:= GetNextAlias()	// Alias da query
Local lOk		:= .T.				// Informa se o processamento esta OK
Local nFor		:= 0				// Contador do For
Local nEmpProc	:= 0				// Quantidade de empresas para o processamento
Local nQtdErros	:= 0

Default lJob		:= .F.
Default cEmpJob		:= "99"
Default cFilJob		:= "01"
Default cJobName	:= "JOBEMAIL"

If ValType(lJob) == "C"
	lJob := lJob == ".T."
EndIf            

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a quantidade de empresas/filiais que devem ser processadas.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !LJ742Emps("LOJA779", cEmpJob, cFilJob, @nEmpProc, @aEmps)
	lOK := .F.

Else
	ConOut("LOJA779: " + STR0001 + STR0023 + STR0003 + cJobName + " - " + Time())		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa cada uma das empresas  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nFor := 1 to nEmpProc

		cEmpNow	:= aEmps[nFor][1]
		cFilNow	:= aEmps[nFor][2]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Prepara o ambiente   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  lJob
			
			RpcClearEnv()			
			
			ConOut("LOJA779: " + STR0004 + cEmpNow + "/" + cFilNow + " - " + Time())		//"Iniciando Empresa/Filial: "

			RpcSetType( 3 )

			lOk := RpcSetEnv( cEmpJob, cFilJob,,,"LOJ" )

			If !lOk
				ConOut("LOJA779: " + STR0006 + STR0005)	//"Parametros de Empresa e Filial incorretos!"#"Cancelando Execução!")
				Exit
			EndIf 	
		
		ElseIf (nFor > 1)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso nao seja Job nao permite processar 	³
			//³ mais de uma vez na mesma empresa e filial.  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Exit

		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a integracao Synthesis esta ativa ³
		//³ Parametro MV_LJSYNT 0=Inativo/2=Ativo         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (SuperGetMV("MV_LJSYNT",,"1") == "0")
			ConOut("LOJA779: " + STR0007 + STR0003 + cJobName) 	//"Execução interrompida pelo parâmetro MV_LJSYNT!"#"Job: "
			Exit
	    EndIf 		

		Conout(STR0038 + " MF3") //"Inicio processamento envio de email erros"	  
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Query para filtrar dados da MF3 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQry := " SELECT "
		cQry += " 	R_E_C_N_O_ as RECNOMF3 "
		cQry += " FROM " + RetSQLName("MF3") + " MF3 "
		cQry += " WHERE "
		cQry += " 		MF3.MF3_FILIAL = '" + FwXFilial("MF3") +"' "
		cQry += " 	AND MF3.MF3_STFLAG = 'E' 	"
		cQry += " 	AND MF3.MF3_ECFLAG = 'X' 	"
		cQry += " 	AND MF3.D_E_L_E_T_ <> '*'  "
		
		cQry := ChangeQuery( cQry )

		dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQry ), cAls, .F., .T. )
		
				
		While (cAls)->( !EOF() ) 
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Soma a quantidade de registros com erro	na MF3 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
			nQtdErros ++

			(cAls)->( dbSkip() ) 

		End		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa os registros da tabela intermediaria ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		cAssunto   := STR0036 + " (MF3)" //"Integração Protheus x Synthesis: Existem erros na tabela intermediaria de exportação."
		cParamText := STR0037 + AllToChar(nQtdErros) //"Acesse a rotina de monitor de LOGS para visualizar as ocorrências. Quantidade de registros com Status de ERRO(E): "
		
		If nQtdErros >= 1
  			LJ779Mail(nQtdErros, cParamText, cAssunto, .F.)
		EndIf
				
		Conout(STR0039 + " MF3") //Fim processamento envio de email erros

		Conout(STR0038 + " MEY") //Inicio processamento envio de email erros			
		
		nQtdErros := 0
		cAls	  := GetNextAlias()	// Alias da query
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Query para filtrar dados da MEY ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQry := " SELECT "
		cQry += " 	R_E_C_N_O_ as RECNOMEY "
		cQry += " FROM " + RetSQLName("MEY") + " MEY "
		cQry += " WHERE "
		cQry += " 		MEY.MEY_FILIAL = '" + FwXFilial("MEY") +"' "
		cQry += " 	AND MEY.MEY_STFLAG = 'E' 	"
		cQry += " 	AND MEY.MEY_ECFLAG = 'X' 	"
		cQry += " 	AND MEY.D_E_L_E_T_ <> '*'  "
		
		cQry := ChangeQuery( cQry )

		dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQry ), cAls, .F., .T. )
		
				
		While (cAls)->( !EOF() ) 
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Soma a quantidade de registros com erro na MEY ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
			nQtdErros ++

			(cAls)->( dbSkip() ) 

		End		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa os registros da tabela intermediaria ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		cAssunto   := STR0036 + " (MEY)." //"Integração Protheus x Synthesis: Existem erros na tabela intermediaria de exportação."
		cParamText := STR0037 + AllToChar(nQtdErros) //"Acesse a rotina de monitor de LOGS para visualizar as ocorrências. Quantidade de registros com Status de ERRO(E): "
					
		If nQtdErros >= 1
  			LJ779Mail(nQtdErros, cParamText, cAssunto, .F.)
		EndIf

		Conout(STR0039 + " MEY") //Fim processamento envio de email erros					

		nQtdErros := 0
	
	Next nFor
		
	If lJob
		RpcClearEnv()
	EndIf
	
	ConOut("LOJA779: " + STR0008 + " - " + Time())	//"Finalizando o processo!"

EndIf

Return lOk

//-------------------------------------------------------------------
/*{Protheus.doc} LJ779Mail
Envia e-mail ao endereco informado no parametro MV_LJSMAIL

@param 
@author  Carlos.Gorgulho
@version P118
@since   16/03/2015
@return  Nil
@obs     
@sample
*/
//-------------------------------------------------------------------
Function LJ779Mail(nQtdErros, cParamText, cAssunto, lFormatText)

Local cError		 := ""	// Bloco de erro
Local lOk			 := .T. // Se conseguiu conectar no servidor SMTP
Local lSendOk		 := .T.	// Se o e-mail foi enviado com sucesso	
Local cMailConta	 := SuperGetMv("MV_RELFROM",,"")   // Conta 
Local cMailServer	 := SuperGetMv("MV_RELSERV")       // Servidor SMTP
Local cMailSenha	 := SuperGetMv("MV_RELPSW")        // Senha     
Local cMailToSup	 := SuperGetMv("MV_LJEMSUP")       // Mensagem customizada do cliente
Local cEmailTo		 := SuperGetMv("MV_LJSMAIL",,"")   // Endereco de email do destinatio log de erro - integração Synthesis
Local lRet			 := .T.				// Retorno se existe e-mail
Local cTexto       	 := ""            // Texto a ser enviado no e-mail
Local aFormatTxt   	 := {}            // Armazena a mensagem formatada
Local nX           	 := 0             // Contador

Default lFormatText  := .F.             // Se deverá formatar o texto
Default cParamText   := ""              // Corpo do e-mail
Default cAssunto     := STR0003         //"Info. Limite Sangria"
Default nQtdErros	 := 0


If Empty(cEmailTo) // Se não tiver e-mail cadastrado não tenta enviar
	lRet := .F.
EndIf


If lFormatText
    
    aFormatTxt := STRTOKARR(cParamText,Chr(10)+Chr(13)) 
    cParamText := ""
    
    For nX = 1 to Len(aFormatTxt)    
        cParamText += aFormatTxt[nX] + "<br>" 
    Next nX
    
EndIf

If lRet

	If Empty(cMailToSup)
		cTexto := cParamText 
	Else
	 	cTexto := &(cMailToSup) //Macro executa 
	EndIf
	
	CONNECT SMTP SERVER cMailServer ACCOUNT cMailConta PASSWORD cMailSenha RESULT lOk
	
	SEND MAIL FROM AllTrim(cMailConta) to cEmailTo SUBJECT cAssunto BODY cTexto RESULT lSendOk 
		
	If !lSendOk
		Conout (STR0040 + cError) //"Erro no envio do email"
	Else
	    Conout (STR0041) // "E-mail enviado com sucesso"
	EndIf
		
	If lOk
		DISCONNECT SMTP SERVER
	EndIf      
	
Endif

Return
