#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ M020ALT  ³AUTOR: ³Denis C.Oliveira (MRC) ³DATA: ³ 06/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Ponto de entrada para Gravar data de alteracao do campo    ³±±
±±³          ³ Requisito IN86                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Cadastro de Clientes                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 			              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Felipe       ³13042006³ Correcao do nome do campo para B1_A_DTC      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³02/07/14³ GRAVA LOG DE DO REGISTRO CH: 306237          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³16/06/16³ Projeto A001/16 CH: 348446. Envia email p/   ³±±
±±³               ³        ³ o solicitante do cadastro.                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Bruno Silva    ³21/07/16³ Chamado 350010 - Incluir um resgistro por fi ³±±
±±³               ³        ³ lial na tabela de log de chamado             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Eduardo Souza  ³29/09/17³ Chamado 367760 - Correcao do campo de usuario³±±
±±³               ³        ³ da rotina de log.                            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
User Function M020ALT
	//Grava Area para posterior 
	Local _aArea   := GetArea()  
	// Adicionado por Eduardo Souza em 29/09/2017                                        
	Local _cCodUsr := RetCodUsr()
	Local _cNome   := UsrFullName(_cCodUsr)
	
//	MsgBox("Ponto de Entrada M020ALT","Ponto de Entrada","INFO")  
	//Grava data de alteracao do cadastro
	If RecLock('SA2',.F.)
	   SA2->A2_A_DTC	:= DDATABASE
	   MsUnlock()
	Endif
	
	
	if __CtrBlqSA2 = 0
      // RICARDO LIMA - 02/07/2014 - GRAVACAO DE LOG, TABELA PADRAO DE LOG'S
	  // Bruno Silva - 21/07/2016 - Chamado 350010  - Colocado o loop(While) para fazer inclusao em todas as filiais    
		DbSelectArea("SM0")
		While SM0->(!Eof() .and. SM0->M0_CODIGO == cEmpAnt)
  		   		
			RecLock("CV8",.T.)
         		CV8->CV8_FILIAL  := SM0->M0_CODFIL
		 		CV8->CV8_MSG     := "ALTERAÇÃO DE FORNECEDOR"
			    CV8->CV8_PROC    := alltrim(FUNNAME()) + M->A2_COD
		 		CV8->CV8_DET     := "ALTERADO O FORNECEDOR: " + M->A2_COD  + "REGISTRO ALTERADO PELA EMPRESA: " + cEmpAnt + ", FILIAL: " + cfilant
		 		//CV8->CV8_USER    := SubStr(cUsuario,7,15)
		 		CV8->CV8_USER    := _cNome
		 		CV8->CV8_DATA    := DATE()
				 CV8->CV8_HORA    := TIME()
		 		CV8->CV8_INFO    := '1'
	   		MSUNLOCK()  
		
	   		SM0->(DbSkip())
		End Do
	
	elseif  __CtrBlqSA2 = 1
      // RICARDO LIMA - 02/07/2014 - GRAVACAO DE LOG, TABELA PADRAO DE LOG'S     
      // Bruno Silva - 21/07/2016 - Chamado 350010  - Colocado o loop(While) para fazer inclusao em todas as filiais         
      	DbSelectArea("SM0")
		While SM0->(!Eof() .and. SM0->M0_CODIGO == cEmpAnt)
			RecLock("CV8",.T.)
         		CV8->CV8_FILIAL  := SM0->M0_CODFIL
	  		 	CV8->CV8_MSG     := "DESBLOQUEIO DE FORNECEDOR"
	  		 	CV8->CV8_PROC    := alltrim(FUNNAME()) + M->A2_COD
	  		 	CV8->CV8_DET     := "DESBLOQUEIO DO FORNECEDOR: " + M->A2_COD + "REGISTRO DESBLOQUEADO PELA EMPRESA: " + cEmpAnt + ", FILIAL: " + cfilant 
	  		 	//CV8->CV8_USER    := SubStr(cUsuario,7,15)
	  		 	CV8->CV8_USER    := _cNome
	  		 	CV8->CV8_DATA    := DATE()
	  		 	CV8->CV8_HORA    := TIME()
	  		 	CV8->CV8_INFO    := '1'
	  	   	MSUNLOCK()                 
	  	   	SM0->(DbSkip())
		End Do
	elseif __CtrBlqSA2 = 2   
   //
   // RICARDO LIMA - 02/07/2014 - GRAVACAO DE LOG, TABELA PADRAO DE LOG'S 
   // Bruno Silva - 21/07/2016 - Chamado 350010  - Colocado o loop(While) para fazer inclusao em todas as filiais     
	   	DbSelectArea("SM0")
		While SM0->(!Eof() .and. SM0->M0_CODIGO == cEmpAnt)
			RecLock("CV8",.T.)
	    		CV8->CV8_FILIAL  := SM0->M0_CODFIL
				CV8->CV8_MSG     := "BLOQUEIO DE FORNECEDOR"
				CV8->CV8_PROC    := alltrim(FUNNAME()) + M->A2_COD
				CV8->CV8_DET     := "BLOQUEIO DO FORNECEDOR: " + M->A2_COD + "REGISTRO BLOQUEADO PELA EMPRESA: " + cEmpAnt + ", FILIAL: " + cfilant
				//CV8->CV8_USER    := SubStr(cUsuario,7,15)
				CV8->CV8_USER    := _cNome
			 	CV8->CV8_DATA    := DATE()
			 	CV8->CV8_HORA    := TIME()
			 	CV8->CV8_INFO    := '1'
			MSUNLOCK()
			SM0->(DbSkip())
		End Do
	endif
	
	//Alex Borges - 16/06/16 - Chamado 348446
  	If __CtrBlqSA2 = 1 .OR. __CtrBlqSA2 = 2 
		Processa({|| mailSolic(__CtrBlqSA2) }, "Enviando email para o solicitante do cadastro..." ) 
 	EndIf   		
	
	//Retorna Area
	RestArea(_aArea) 
	
Return(.T.)

Static Function mailSolic(cTipo)

cSolicitante := ""
cUsuario     := ""
cAcao        := IIF(cTipo = 1, "Desbloqueio","Bloqueio")

//Bruno Silva Chamado 350010
_cUser  := GETMV("CE_AUTFOR")//UsrRetName(SubStr(Embaralha(SA2->A2_USERLGI,1),3,6)) CE_AUTFOR 

PswOrder(2) //por login
If PswSeek( _cUser, .T. )
	_aArray     := PSWRET() // Retorna vetor com informações do usuário
	_cNomeDest  := _aArray[1][4]
	_cMailDest  := _aArray[1][14]
EndIf

cNomeUser := Alltrim(UsrFullName(__cUserID))
cMailUser := Alltrim(UsrRetMail(U_COM44RID(cuserName)))

_cMensag := Alltrim(_cNomeDest)+", a(o) "+Alltrim(cNomeUser)+" realizou o "+cAcao+" do fornecedor "+Alltrim(SA2->A2_COD)+'/'+Alltrim(SA2->A2_LOJA)+' - '+Alltrim(SA2->A2_NOME)+".<br><br>"
_cMensag += "Obs: "+ Alltrim(M->A2_A_MDESB)+". <br><br>"

_cMensag += "--------------------------------------------------------------------------------------------------------<br>"
_cMensag += "Data: " + DtoC(date()) + " Hora: " + Time() + "<br>"
_cMensag += "Mensagem gerada automaticamente pelo Gerenciador de Mensagens do Protheus <br>"
_cMensag += "--------------------------------------------------------------------------------------------------------<br>"

_cAssunto :=  cAcao+" Fornecedor "+Alltrim(SA2->A2_COD)+'/'+Alltrim(SA2->A2_LOJA)+' - '+Alltrim(SA2->A2_NREDUZ)

Processa({||U_EnviaEml( _cMailDest,cMailUser ,_cAssunto, _cMensag ,, .F. )}, "Envio de E-Mail", "")
	
MsgAlert("Foi enviado email para "+Alltrim(_cNomeDest)+" referente ao "+cAcao+" deste fornecedor!")
	
Return
