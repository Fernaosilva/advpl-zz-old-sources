

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³M020INC   ³AUTOR: ³ Alexandre Carvalho    ³DATA: ³ 30/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Ponto de entrada no momento da inclusao do fornecedor      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Compras                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³02/07/14³ GRAVA LOG DE DO REGISTRO  CH:  306237        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges    ³17/06/16³ Projeto A001/16 CH: 348446. Envia email para ³±±
±±³               ³        ³ quem pode liberar fornecedor com risco.      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±   
±±³Bruno Silva    ³21/07/16³ Chamado 350010 - Incluir um resgistro por fi ³±±
±±³               ³        ³ lial na tabela de log de chamado             ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function M020INC() 

RecLock("SA2", .F.)
	SA2->A2_MSBLQL := '1'  //Bloqueado
	SA2->A2_APROV  := 'N'
MsUnLock()

// RICARDO LIMA - 02/07/2014 - GRAVACAO DE LOG, TABELA PADRAO DE LOG'S     
// Bruno Silva - 21/07/2016 - Chamado 350010  - Colocado o loop(While) para fazer inclusao em todas as filiais  
	DbSelectArea("SM0")
	While SM0->(!Eof() .and. SM0->M0_CODIGO == cEmpAnt)
		RecLock("CV8",.T.)
			CV8->CV8_FILIAL  := SM0->M0_CODFIL
			CV8->CV8_MSG     := "INCLUSÃO DE FORNECEDOR"
			CV8->CV8_PROC    := alltrim(FUNNAME()) + M->A2_COD
			CV8->CV8_DET     := "INCLUIDO O FORNECEDOR: " + M->A2_COD  + "REGISTRO INCLUIDO PELA EMPRESA: " + cEmpAnt + ", FILIAL: " + cfilant
			CV8->CV8_USER    := SubStr(cUsuario,7,15)
			CV8->CV8_DATA    := DATE()
			CV8->CV8_HORA    := TIME()
			CV8->CV8_INFO    := '1'
		MSUNLOCK()
		SM0->(DbSkip())
	End Do 

//Alex Borges - 17/06/16 - Chamdo 348446
If SA2->A2_A_RISCO = 'S'
	
	cPermRisco := Alltrim(GETMV("CE_USRRISC"))
	
	If !Empty(cPermRisco)
		aUsrs := CTBSplit(cPermRisco, "/")
		
		For i:= 1 To Len(aUsrs)
			
			_cNomeDest := ""
			_cMailDest := ""
			
			If !Empty(aUsrs[i])
				PswOrder(1) //por Cód usuario
				If PswSeek( aUsrs[i], .T. )
					_aArray     := PSWRET() // Retorna vetor com informações do usuário
					_cNomeDest  := _aArray[1][4]
					_cMailDest  := _aArray[1][14]
				EndIf
				
				cNomeUser := Alltrim(UsrFullName(__cUserID))
				cMailUser := Alltrim(UsrRetMail(U_COM44RID(cuserName)))
				
				_cMensag := Alltrim(_cNomeDest)+", a(o) "+Alltrim(cNomeUser)+" realizou o cadastro do fornecedor "+Alltrim(SA2->A2_COD)+'/'+Alltrim(SA2->A2_LOJA)+' - '+Alltrim(SA2->A2_NOME)+" "
				_cMensag += "o qual foi informado que o fornecedor é de risco. A liberação deverá ser feita pelo Protheus.<br><br>"
				
				_cMensag += "--------------------------------------------------------------------------------------------------------<br>"
				_cMensag += "Data: " + DtoC(date()) + " Hora: " + Time() + "<br>"
				_cMensag += "Mensagem gerada automaticamente pelo Gerenciador de Mensagens do Protheus <br>"
				_cMensag += "--------------------------------------------------------------------------------------------------------<br>"
				
				_cAssunto :=  "Cadastro Fornecedor Risco "+Alltrim(SA2->A2_COD)+'/'+Alltrim(SA2->A2_LOJA)+' - '+Alltrim(SA2->A2_NREDUZ)
				
				Processa({||U_EnviaEml( _cMailDest, cMailUser,_cAssunto, _cMensag ,, .F. )}, "Envio de E-Mail", "")
					
				MsgAlert("Foi enviado email para "+Alltrim(_cNomeDest)+" referente a liberação deste fornecedor!")
			EndIf
		Next
		
	EndIf	
EndIf

return()