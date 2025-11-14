#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA421.CH"
#INCLUDE "TOPCONN.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA421

Cadastro MVC da Cadastro do Trabalhador - Com ou Sem Vínculo

@author Paulo Sérgio V.B. Santana
@since 03/02/2016 
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA421()

Local oBrw := FwMBrowse():New()

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo :=  "Dicionário Incompatível" // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { "Encerrar" }, 3 ) // #"Encerrar"
Else

	oBrw:SetDescription( STR0001 ) //"Cadastro do Trabalhador - Com ou Sem Vínculo"
	oBrw:SetAlias( "C9V" )
	oBrw:SetMenuDef( "TAFA421" )
	oBrw:SetFilterDefault( "C9V_ATIVO == '1' .And. C9V_NOMEVE <> 'S2399' .And. C9V_NOMEVE <> 'TAUTO'" )
	oBrw:SetOnlyFields( { 'C9V_FILIAL','C9V_ID','C9V_CPF','C9V_NOME','C9V_MATRIC','C9V_NOMEVE' } )
	TafLegend(2,"C9V",@oBrw)
	
	oBrw:Activate()
Endif

Return ( Nil )

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funçao generica MVC com as opcoes de menu

@Return aRotina - Array com as opções do Menu

@author Denis R. de Oliveira
@since 03/02/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF421XMLVLD(1)"	, "1" } )
Aadd( aFuncao, { "" , "TAF421XMLVLD(2)"	, "2" } )
Aadd( aFuncao, { "" , "xCarrHisAlt" 	, "3" } )
Aadd( aFuncao, { "" , "ExcXmlLote" 		, "5" } )

//Indica se o menu tera todas as opções de cadastro ou apenas a visualização
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0002 Action 'xCarrVisul' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA421" , , aFuncao ) 
EndIf

Return( aRotina )

//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@Return Nil

@author Denis R. de Oliveira
@since 03/02/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ModelDef()

Return ( Nil )

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@Return Nil

@author Denis R. de Oliveira
@since 03/02/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} InclCadTrab
Funçao que realiza a Inclusão do Cadastro Trabalhador

@Return 

@Author Denis R de Oliveira
@Since 03/02/2016
@Version 1.0
/*/
//-------------------------------------------------------------------
Function InclCadTrab()

Local nOpc		:= 0 
Local aOpcoes	:= {}
Local cTitulo	:= STR0003 //Inclusão do trabalhador
Local cMens		:= STR0004 //Selecione o Evento que deseja incluir
Aadd(aOpcoes,STR0005)    //S-2200
aAdd(aOpcoes,STR0006)    //S-2300

nOpc:= SelecOpc(aOpcoes,'INCLUI','3',cTitulo,cMens)
	
If nOpc == 1
	FWMsgRun(,{||FWExecView(STR0003, "TAFA278", 3,,{||.T.} )},,"Executando Rotina do Trabalhador... ")
ElseIf nOpc == 2
	FWMsgRun(,{||FWExecView(STR0003, "TAFA279", 3,,{||.T.} )},,"Executando Rotina do Trabalhador... ")
EndIf
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AltCadTrab
Funcao que gera o evento de Alteração do Cadastro do Trabalhador

@Return 

@Author Paulo Sérgio V.B Santana
@Since 03/02/2016
@Version 1.0
/*/
//-------------------------------------------------------------------
Function AltCadTrab()

Local cTitulo		:= ""
Local cRotina		:= ""
Local nOpc 			:= 0                     
Local aOpcoes		:= {} //Lista de opções de Tipo de Alteração   
Local cStat2205		:= "" //Status do Evento de Alteção do Trabalhador S2205
Local cStat2206		:= "" //Status do Evento de Alteção do Trabalhador S2206
Local cStat2306		:= "" //Status do Evento de Alteção do Trabalhador S2306
Local cIdTrab		:= C9V->C9V_ID // ID do Trabalhador 
Local nOpcAviso		:= 0
Local cMenAviso		:= ""
Local cEvento		:= ""
Local cTitAviso		:= "" //Titulo apresentado na tela de aviso.
Local nOpera		:= 0  //Operação a ser realizada 
Local cChvTrab		:= ''
Local lPermiAlt		:= .T.
Local cNomEvC9V		:= "" 
Local cEvenAlt		:= ""
Local cVerAnt  		:= ""
Local cChvVAnt		:= ""
Local nCodMen		:= 0
Local lCarrega		:= .F.
Local cStatAlt		:= ""
Local aAreaC9V		:= {}
Local aAreaCMD		:= {}
Local nExView		:=	-1
Private cStaEvC9V	:= "" //Status do Registro do Evento do Trabalhador (S2100, S2200 ou S2300)
Private lExist2205	:= .F.
Private lExist2206	:= .F.
Private lExist2306	:= .F.
Private lExist2399 	:= .F.
Private lExist2299	:= .F.
Private ALTERA
Private	INCLUI

cStaEvC9V:= C9V->C9V_STATUS
cNomEvC9V:= C9V->C9V_NOMEVE
cVerAnt  := C9V->C9V_VERANT
cChvVAnt := C9V->( C9V_ID + C9V_VERANT ) + cNomEvC9V
cTitulo  := STR0058 + Iif(cNomEvC9V == "S2300",STR0055,STR0059)

If cStaEvC9V == '4'	
	cChvTrab:= C9V->C9V_ID + '1'
	aOpcoes := {STR0023}//"nOpc = 1#Retificar Evento do Trabalhador"  
		
	If cNomEvC9V $ ('S2100|S2200')
		
		//Caso existir um S-2299 valido (STATUS = 4) ao trabalhador sem vinculo valido (STATUS = 4) não é permitido realizar uma alteração no S2205 e S2206. 
		aAreaCMD := CMD->(getArea())
		CMD->( DbSetOrder( 2 ) )//CMD_FILIAL, CMD_FUNC, CMD_DTDESL, CMD_ATIVO, R_E_C_N_O_, D_E_L_E_T_
		If CMD->(MsSeek(xFilial("CMD")+ C9V->C9V_ID ))
			If CMD->CMD_ATIVO == "1"
				lExist2299 := .T.
			EndIf
		EndIf
		RestArea(aAreaCMD)
		//==================================================================================++
		// O sistema permite ao usuário inserir varios eventos de alteração (S2205/S2206)	|| 
		// para o mesmo trabalhador com datas diferentes. Porém apenas é permitido retificar||
		// o último evento de alteração enviado. Por isso a função RetUltAtivo posiciona no	|| 
		// registro ativo com a maior data. 												||
		//==================================================================================++
		
		//Caso exista um Evento S-2205 Ativo para o trabalhador eu insiro a opção de retificar"
		If RetUltAtivo('T1U',cChvTrab,2)
			If !lExist2299
				aAdd(aOpcoes,STR0030) //nOpc = 4#"Retificar Dados Cadastrais (S-2205)"
				lExist2205	:= .T.
			EndIf
		Endif	
	
		//Caso existe um Evento S-2206 Ativo para o trabalhador eu insiro a opção de retificar"
		If RetUltAtivo('T1V',cChvTrab,2) 
			If !lExist2299
				aAdd(aOpcoes,STR0031) //nOpc = 5#"Retificar Dados Contratuais (S-2206)"
				lExist2206	:= .T.
			EndIf
		Endif
		
		If lExist2205
			cStat2205 := T1U->T1U_STATUS
			//Caso o Status do evento de alteração seja 2 eu não permito a alterações pois o evento está em processo de transmissão.
			If cStat2206 == '2'
				lPermiAlt:= .F.
			Endif	
		Endif
		If lExist2206
			cStat2206 := T1V->T1V_STATUS
			//Caso o Status do evento de alteração seja 2 eu não permito a alterações pois o evento está em processo de transmissão.
			If cStat2206 == '2'
				lPermiAlt:= .F.
			Endif		
		Endif
		If lPermiAlt
			
			If !lExist2299
				aAdd(aOpcoes,STR0028) //nOpc = 2#Alterar Dados Cadastrais (S-2205)
			EndIf
			
			If !lExist2299
				aAdd(aOpcoes,STR0029) //nOpc = 3#Alterar Dados Contratuais (S-2206)
			EndIf
		
			//===========================================================================================+
			// nOpc == 1 - Retificar Evento do Trabalhador # S-2100                                     ||
			// nOpc == 2 - Alterar Dados Cadastrais (S-2205) # S-2200                                   ||
			// nOpc == 3 - Alterar Dados Contratuais (S-2206) # S-2300                                  ||
			// nOpc == 4 - Retificar Alteração de Dados Cadastrais (S-2205) # S-2205                    ||
			// nOpc == 5 - Retificar Alteração de Dados Contratuais (S-2206) # S-2206                   ||
			// nOpc == 6 - Alterar Dados Contratuais - Trab. Sem Vínculo (S-2306) # S-2306              || 
			// nOpc == 7 - Retificar Alteração Contratual - Trab. Sem Vínculo (S-2306)                  ||
			//===========================================================================================+
			nOpc:= SelecOpc(aOpcoes,cNomEvC9V) //Abro a tela com as opções de alteração para o usuário	
			
			If nOpc > 0
		
				//Opc = 2-Alteração de Dados Cadastrais S2205 # Opc = 4-Retificação da Alteração de Dados Cadastrais RET S2205
				If nOpc == 2 .or. nOpc == 4 
					cTitulo	:= STR0020   //"Alteração de Dados Cadastrais do Trabalhador"
					cRotina	:= "TAFA275"
					If lExist2205
						cEvento  := T1U->T1U_EVENTO
						cStat2205 := T1U->T1U_STATUS
					Endif
				//Opc= 3-Alteração de Dados Contratuais S2206 # Opc = 5-Retificação Alteração de Dados Contrat. RET S2206	
				ElseIf nOpc == 3 .or. nOpc == 5  
					cTitulo	:= STR0021   //"Alteração de Contrato de Trabalho"
					cRotina	:= "TAFA276"
					If lExist2206
						cEvento  := T1V->T1V_EVENTO
						cStat2206 := T1V->T1V_STATUS
					Endif
				Else
					cRotina := IIF(C9V->C9V_NOMEVE == "S2100","TAFA256","TAFA278")
				Endif
			Endif
		Else
			msgAlert(xValStrEr("000727")) //"Registro não pode ser alterado. Aguardando processo da transmissão."
		Endif	
	Else //S-2300
		
		//Caso existir um 2399 valido (STATUS = 4) ao trabalhador sem vinculo valido (STATUS = 4) não é permitido realizar uma alteração no S2306. 
		aAreaC9V := C9V->(getArea())
		C9V->( DbSetOrder( 4 ) )//C9V_FILIAL, C9V_CPF, C9V_NOMEVE, C9V_ATIVO
		If C9V->(MsSeek(xFilial("C9V")+ C9V->C9V_CPF + "S2399"+"1"))
			lExist2399 := .T.
		EndIf
		RestArea(aAreaC9V)
		
		If !lExist2399
			aAdd(aOpcoes,STR0039)//nOpc = 6 #""Alteração Dados Contrat. - Trab. Sem Vínculo (S-2306)" 
		EndIf
	
		//Caso exista um Evento S-2306 Ativo para o trabalhador eu insiro a opção de retificar"
		If RetUltAtivo('T0F',cChvTrab,2)
			aAdd(aOpcoes,STR0038) //nOpc = 7 "Retificação Alteração Contr.-Trab. Sem Vínculo (S-2306)"
			lExist2306	:= .T.	
			cEvento	:= T0F->T0F_EVENTO
			cStat2306 	:= T0F->T0F_STATUS
		Endif	
		
		//caso exista uma alteração para o trabalhador em processo de transmissão eu não permito outra alteração
		If cStat2306 <> '2'
			
			//Abro a tela com as opções de alteração para o usuário		
			nOpc:= SelecOpc(aOpcoes,cNomEvC9V)
			If nOpc == 6 .or. nOpc == 7
				cTitulo		:= IIF(nOpc == 6,STR0039,STR0038) //"Alteração de Dados Contratuais - Trab. Sem Vínculo (S-2306)#Retificação Alteração Contratual - Trab. Sem Vínculo (S-2306)
				cRotina		:= "TAFA277"
			Elseif nOpc == 1
			 	cRotina		:= "TAFA279"
			Endif
		Endif
	Endif
	
	If nOpc > 0
		
		//===================================================================================================================+
		// Chamo a Função RetCodMen o nCodMen (código de mensagem com status da operação), que será usado para validar as   || 
		// Regras de alteração.                                                                                             ||   
		// nCodMen:                                                                                                         ||
		// 1 - Registro de Alteração Pendente de transmissão (Status $ " |1") - NÃO PODERÁ SER ALTERADO!!!                  ||  
		// 2 - Registro de Alteração Em Processo de transmissão (Status == "2") - NÃO PODERÁ SER ALTERADO!!!                ||
		// 3 - Registro de Alteração com Inconsistencia apresentada pelo FISCO (Status == "3")-NÃO PODERÁ SER ALTERADO!!!   ||
		// 4 - Todos os eventos de alteração estão transmitidos - ALTERAÇÃO PERMITIDA!                                      ||
		// 0 - Não existe evento de alteração para este trabalhador - ALTERAÇÃO PERMITIDA!                                  ||
		//==================================================================================================================||
		// REGRAS:                                                                                                          ||
		// REGRA 1 - Quando se tratar de uma RETIFICAÇÃO do evento PAI (2100/2200/2300), apenas será permitida a alteração, ||
		// se não houver nenhum evento de alteração pendente de transmissão (nCodMen == 4 ou 0)                             ||
		// REGRA 2 - Quando se tratar de uma INCLUSÃO de evento de ALTERAÇÃO (2205/2206/2306), ao invés de olhar para o     ||
		// nCodMen eu apenas verifico o Status do último registro que ativo para o evento q está sendo incluso e somente	||
		// permito a inclusão se não houver nenhum outro evento ativo (DO MESMO EVENTO), pendente de transmissão.           ||
		// REGRA 3 - Quando se tratar de uma RETIFICAÇÃO do evento de ALTERAÇÃO eu efetuo a alteração direta do registro, se||
		// ele não estiver pendente de transmissão.                                                                         || 
		//===================================================================================================================+                                                                     
		// ============================================= A T E N Ç Ã O ======================================================+	
		// ATENÇÃO -> Durante o processo de alteração, NUNCA haverá um evento de ALTERAÇÃO, em processo                     ||
		// de transmissão de EXCLUSÃO (STATUS = 6) ou Excluído (STATUS = 7), pois NÃO SERÁ permitido                        || 
		// excluir uma alteração sem que seja excluído o Cadastro do Trabalhado (2100/2200/2300)                            ||
		//===================================================================================================================+
		
		nCodMen:= RetCodMen(@cStat2205,@cStat2206,@cStat2306)
		
		//================================== OPÇÕES DE ALTERAÇÃO ==========================================+
		// nOpc == 1 - Retificar Evento do Trabalhador # S-2100/2200/2300                                 ||
		// nOpc == 2 - Alterar Dados Cadastrais (S-2205) # S-2205                                         ||
		// nOpc == 3 - Alterar Dados Contratuais (S-2206) # S-2206                                        ||  
		// nOpc == 4 - Retificar Alteração de Dados Cadastrais (S-2205) # S-2205                          ||
		// nOpc == 5 - Retificar Alteração de Dados Contratuais (S-2206) # S-2206                         || 
		// nOpc == 6 - Alterar Dados Contratuais - Trab. Sem Vínculo (S-2306) # S-2306                    || 
		// nOpc == 7 - Retificar Alteração Contratual - Trab. Sem Vínculo (S-2306)                        ||
		//=================================================================================================+ 
		IF nOpc == 1

			INCLUI := .F.
			ALTERA := .T.
			
			nOpera := MODEL_OPERATION_UPDATE // Seto a Operação para Alteração
			//==============================================================================================+
			// Retificar Evento do Trabalhador S-2100/2200/2300                                            || 
			// Quando se tratar de uma RETIFICAÇÃO do Evento do Trabalhador eu só permito a retificação se ||
			// se não houver nenhum evento de alteração (2205/2206/2306) pendente. Se houver algum evento  ||
			// pendente de transmissão o usuário deve excluir para continuar.                              ||
			//==============================================================================================+
			IF nCodMen == 0
 				//Alteração direta no evento de alteração
			 	FWMsgRun(,{||nExView:=FWExecView(STR0073,cRotina,nOpera,,{||.T.} )},,"Executando Rotina do Trabalhador... ")
 			
			ElseIF nCodMen == 1 .or. nCodMen == 3 .OR. nCodMen == 4

				INCLUI := .F.
				ALTERA := .T.
			
				nOpera := MODEL_OPERATION_UPDATE // Seto a Operação para Alteração
			
				if nCodMen == 1 
					//Não permito retificação do evento do trabalhador se houver um evento de alteração S2205/2206/23005 pendente.
	 				nOpcAviso := Aviso( STR0023,"Existe um evento" + STR0044 + CRLF + "Deseja Excluir o evento para gerar uma "+;
	 				"retificação do trabalhador?", { "Sim", "Não" },3 ) //em processo de transmissão ao RET.# Existe um evento de alteração #. 
	 			ElseIF nCodMen == 3
	 				nOpcAviso := Aviso( STR0023,"Existe um evento" + STR0045 + CRLF + "Deseja Excluir este evento para gerar uma "+;
	 				"retificação do trabalhador?", { "Sim", "Não" },3 ) //em processo de transmissão ao RET.# Existe um evento de alteração #.   
 				Endif
	 				
 				IF nOpcAviso == 1 
 					IF cStat2205 == '1' //Se registro pedente for o 2205 Deleto
 						DelEvento("TAFA275")
 						lExist2205 := .F.
 					Endif
 					if cStat2206 == '1'
 						DelEvento("TAFA276")
 						lExist2206 := .F.
 					Endif
 					IF cStat2306 == '1'
 						DelEvento("TAFA277")
 						lExist2306 := .F.
 					Endif
 					
 					// Caso ainda existe um evento de alteração eu carrego no modelo que irá gerar a retificação do evento
	 				IF lExist2205 .or. lExist2206 .or. lExist2306 
				 		//Carrego o modelo consolidando as informações para alteração das informações
				 		FWMsgRun(,{||TafCarrModel(cTitulo,cRotina,nOpera)},,"Executando Rotina do Trabalhador... ")	
			 		Else
			 			//Alteração direta no evento de alteração
			 			FWMsgRun(,{||nExView:=FWExecView(STR0037,cRotina,nOpera,,{||.T.} )},,"Executando Rotina do Trabalhador... ")
			 		Endif
 				Endif
 					
		 	ElseIF nCodMen == 2
		 		msgAlert(xValStrEr("000727")) //"Registro não pode ser alterado, pois se encontra em processo de transmissão"
		
		 	Endif 	
		 	
		//Inclusão de evento de alteração 2205/2206/2306
		ElseIF nOpc == 2 .or. nOpc == 3 .or. nOpc == 6 
			
			nOpera := MODEL_OPERATION_INSERT //Seta a operação de INCLUSÃO
		 	
			IF nOpc == 2
				 cStatAlt := cStat2205
			ElseIF nOpc == 3
				cStatAlt := cStat2206
			Else
				cStatAlt := cStat2306
			Endif
						
			IF cStatAlt == '0'//não existe evento de alteração pendente de transmissão
				FWMsgRun(,{||TafCarrModel(cTitulo,cRotina,nOpera)},,"Executando Rotina do Trabalhador... ")	
				
			ElseIF cStatAlt == '1' .or. cStatAlt == '3' .or. cStatAlt == '4'
				//Não permito retificação do evento do trabalhador se houver um evento de alteração S2205/2206/23005 pendente.
				IF cStatAlt == '1' 
					nOpcAviso := Aviso( STR0023,"Existe um evento" + STR0044 + CRLF + "Deseja Excluir o evento para gerar uma "+;
					"retificação do trabalhador?", { "Sim", "Não" },3 ) //em processo de transmissão ao RET.# Existe um evento de alteração #. 
				ElseIF cStatAlt == '3'
					nOpcAviso := Aviso( STR0023,"Existe um evento" + STR0045 + CRLF + "Deseja Excluir este evento para gerar uma "+;
					"retificação do trabalhador?", { "Sim", "Não" },3 ) //em processo de transmissão ao RET.# Existe um evento de alteração #.   
				Endif
				
				IF nOpcAviso == 1 //.and. cStatAlt <> '4'
 					//Deleto o registro pendente
 					DelEvento(Iif(nOpc == 2,"TAFA275",Iif(nOpc == 3, "TAFA276", "TAFA277")))
 					
 					//Carrego o modelo consolidando as informações para alteração das informações
 					FWMsgRun(,{||TafCarrModel(cTitulo,cRotina,nOpera)},,"Executando Rotina do Trabalhador... ")	
 				Endif
 			
 			Else //cStatAlt == 2 - Evento em processo de transmissão
 			 	msgAlert(xValStrEr("000727")) //"Registro não pode ser alterado, pois se encontra em processo de transmissão"
 			
			Endif
 		
 		//Retificação de um evento de alteração.	
 		Elseif nOpc == 4 .or. nOpc == 5 .or. nOpc == 7
			
			INCLUI := .F.
 			ALTERA := .T.
			 
 			nOpera := MODEL_OPERATION_UPDATE
			
			IF nOpc == 4
				 cStatAlt := cStat2205
			ElseIF nOpc == 5
				cStatAlt := cStat2206
			Else
				cStatAlt := cStat2306
			Endif
			
			IF cStatAlt == '1'
				//Efetuo alteração direta no registro
			 	FWMsgRun(,{||nExView:=FWExecView(cTitulo,cRotina,nOpera,,{||.T.} )},,"Executando Rotina do Trabalhador... ")	
			
			Elseif cStatAlt == '4'
				FWMsgRun(,{||TafCarrModel(cTitulo,cRotina,nOpera)},,"Executando Rotina do Trabalhador... ")	
			
			ElseIF cStatAlt == '3'
				nOpcAviso := Aviso( STR0023,"Existe um evento" + STR0045 + CRLF + "Deseja Excluir este evento para gerar uma "+;
				"retificação do trabalhador?", { "Sim", "Não" },3 ) //em processo de transmissão ao RET.# Existe um evento de alteração #.   
				IF nOpcAviso == 1 .and. cStatAlt <> '4'
 					DelEvento(Iif(nOpc == 2,"TAFA275", IIF(nOpc == 3, "TAFA276", "TAFA277")))
 				Endif
 				
 			Else//cStatAlt == 2 - Evento em processo de transmissão
 			 	msgAlert(xValStrEr("000727")) //"Registro não pode ser alterado, pois se encontra em processo de transmissão"
 			Endif
			
		Endif
		
	Endif	
		
Elseif cStaEvC9V == '2'
	msgAlert(xValStrEr("000727")) //"Registro não pode ser alterado. Aguardando processo da transmissão."

Elseif cStaEvC9V == '3'
	
	nOpcAviso := Aviso( STR0023, STR0041 + STR0045 + CRLF + STR0046, { STR0017,STR0018 },3 ) //#Retificar Evento do Trabalhador #Evento do Trabalhador #com retorno de inconsistência do RET. # 
	cRotina:= IIf( cNomEvC9V == "S2100","TAFA256",Iif( cNomEvC9V == "S2200","TAFA278","TAFA279" ) )
	
	If nOpcAviso == 1
		INCLUI := .F.
		ALTERA := .T.
		nOpera := MODEL_OPERATION_UPDATE
		FWMsgRun(,{||nExView:=FWExecView(STR0014,cRotina,nOpera,,{||.T.} )},,"Executando Rotina do Trabalhador... ")
	Else
		If Empty(cVerAnt)
			//Deleto o registro do evento
			DelEvento(cRotina)
			
 		Else
 			//Deleto o registro do evento
			DelEvento(cRotina)
			
			//Restauro a versão anterior
 			TAFRastro( 'C9V', 1,cChvVAnt, .T.,.T. )	
 		Endif
	Endif
	
Elseif cStaEvC9V == '6'
	msgAlert(xValStrEr("000728")) //"Registro não pode ser alterado. Aguardando processo de transmissão do evento de Exclusão S-3000"
Elseif cStaEvC9V == '7'
	msgAlert(xValStrEr("000772")) //"Registro não pode ser alterado, pois o evento de exclusão já se encontra na base do RET" 
Elseif cStaEvC9V $ (' |0|1|')
	nOpera := MODEL_OPERATION_UPDATE
	INCLUI := .F.
	ALTERA := .T.
	cRotina:= IIf( cNomEvC9V == "S2100","TAFA256",Iif( cNomEvC9V == "S2200","TAFA278","TAFA279" ) )
	FWMsgRun(,{||nExView:=FWExecView(STR0014,cRotina,nOpera,,{||.T.} )},,"Executando Rotina do Trabalhador... ")	//"Alteração do Trabalhador"
Endif

Return nExView
//----------------------------------------------------------------------
/*/{Protheus.doc} TafCarrModel
Funcao para carregar o modelo de dados que será inicializado junto 
com a função FWExecView
@Parametros:
cTitulo    -> Titulo da Tela que será carregada.
cFunName   -> Nome da rotina do cadastro que será carregado
nOper	    -> Número da operação que será realizada (Inclusão ou Alteração)
cEvento	-> Tipo de Evento

@Return 
@Author Paulo Sérgio V.B. Santana
@Since 17/02/2016
@Version 1.0
/*/
//-----------------------------------------------------------------------
Function TafCarrModel(cTitulo,cFunName,nOper )
Local aCampos  		:= ""	//Array com o nome dos campos que serão atualizados
Local cIdVerOri		:= ""	//ID. Versão do Evento de Origem 
Local cIdVerDes		:= ""	//ID. Versão do Evento de Destino
Local cAliasOri		:= ""	//Alias de Origem das informações
Local cAliasDes		:= ""	//Alias de Destino as Informações 
Local cIdDep		:= ""	//Id. do Tipo de Dependente
Local cIdHor		:= ""	//ID. do código do Horário
Local cDescTpDep	:= ""	//Descrição do Tipo de Dependente
Local cDescCodHor	:= ""	//Descrição do Código de Horário
Local nDep			:= 0	//Contador da Tabela de Dependentes
Local nHor			:= 0	//Contador da tabela de Horário.
Local cAliDepOri	:= ""	//Alias de ORIGEM das informações do Dependente
Local cAliDepDes	:= "" 	//Alias de DESTINO das informações do Dependente
Local cAliHorOri	:= ""	//Alias de ORIGEM das informações de Horário 
Local cAliHorDes	:= ""	//Alias de DESTINO das informações de Horário
Local NI			:= 0

Private oModelAlt	:= nil

oModelAlt:= FWLoadModel(cFunName)
oModelAlt:SetOperation(nOper)
oModelAlt:Activate()

//===================================================================================================================================+
//Quando se tratar de uma RETIFICAÇÃO ou visualização do evento PAI eu preciso carregar as informações dos eventos de alteração     || 
//(2205,2206 ou 2306), para consolidar as informações do trabalhador                                                                || 
//========================== =========================================================================================================+
IF cFunName $ ("TAFA256|TAFA278|TAFA279") 
	
	If lExist2205 //Carrega as informações De S2205 PARA -> S2100 ou S2200
		//Alias Field (cabeçalho)
		cAliasOri := "T1U"
		cAliasDes := "C9V"
		
		//Alias Grid (Linhas)
		cAliDepOri:= "T3T"
		cAliDepDes:= Iif(C9V->C9V_NOMEVE == "S2100","T2E","C9Y")
		
	Endif
		
	If lExist2206 //Carrega as informações De S2206 PARA -> S2100 ou S2200
		//Alias Field (cabeçalho)
		cAliasOri := "T1V"
		cAliasDes := "C9V"
		
		//Alias Grid (Linhas)
		cAliHorOri:= "T3U"
		cAliHorDes:= "CRQ" 
		
	Endif
	
	If lExist2306 //Carrega as informações De S2306 PARA -> S2300
		cAliasOri := "T0F"
		cAliasDes := "C9V"
		
	Endif
	
	//crio um array com o nome dos campos que serão atualizados
	IF !Empty(cAliasOri)
		cCmpExcl := "|" + cAliasOri + "_STATUS|" + cAliasOri+"_VERANT|" + cAliasOri + "_EVENTO|" + cAliasOri+"_ATIVO|" + cAliasOri+"_VERSAO|" 
		cCmpExcl +=  cAliasOri + "_PROTUL|" + cAliasOri + "_PROTPN|" + cAliasOri +  cAliasOri + "_NOMEVE|" + cAliasOri 
		
		aCampos  := xFunGetSX3(cAliasOri,cCmpExcl)
		//Carrego as informações no modelo
		aEval(aCampos,{|campo|oModelAlt:LoadValue( "MODEL_" + cAliasDes ,cAliasDes + substr(Alltrim(campo[2]),4),&(cAliasOri + "->" + campo[2]))})
	Endif
//===================================================================================================================================+
//Quando se tratar de uma INCLUSÃO de um evento de ALTERAÇÃO (2205,2206 ou 2306), eu preciso carregar as informações dos eventos pai||
//para garantir que as informações de alteração, serão feitas com base nas informações do TRABALHADOR (2100,2200 ou 2300)           || 
//===================================================================================================================================+
Else 
	If cFunName == "TAFA277" //Carrega as informações De S2300 PARA -> S2306
		//Alias Field (cabeçalho)
		cAliasOri := "CUU"
		cAliasDes := "T0F"
		
		//Posiciono na tabela de informações de ORIGEM, para carregar no destino
		dbSelectArea("CUU")
		CUU->(dbSetOrder(1))
		CUU->( dbSeek( xFilial("CUU")+C9V->( C9V_ID + C9V_VERSAO ) ) )
		
		//crio um array com o nome dos campos que serão atualizados
		cCmpExcl := "|" + cAliasDes + "_STATUS|" + cAliasDes+"_VERANT|" + cAliasDes + "_EVENTO|" + cAliasDes+"_ATIVO|" + cAliasDes +"_VERSAO|" 
		cCmpExcl += cAliasDes + "_DTALT|" + cAliasDes + "_PROTUL|" + cAliasDes + "_PROTPN|" + cAliasDes + "_NOMEVE|"  + cAliasDes + "_DESALT"
		cCmpExcl += cAliasDes + "_NIS|" + cAliasDes + "_DTALT|" + cAliasDes + "_CPF|" + "_DESALT|" + cAliasDes + "_DTEF|" + cAliasDes + "_MATRIC|"
		cCmpExcl += cAliasDes + "_JUSTPR|" + cAliasDes + "_MTVALT|"
			
		aCampos  := xFunGetSX3(cAliasDes,cCmpExcl)
		//Carrego as informações no modelo
		aEval(aCampos,{|campo|oModelAlt:LoadValue( "MODEL_" + cAliasDes, campo[2], &(cAliasOri + "->" + cAliasOri + substr(Alltrim(campo[2]),4)))})
		oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_NOME" ,C9V->C9V_NOME)		
	
	Elseif cFunName == "TAFA275" //Carrega as informações De S2100 ou S2200 PARA -> S2205
		//Alias Field (cabeçalho)
		cAliasOri	:= "C9V"
		cAliasDes	:= "T1U"
		
		//Alias Grid (Linhas)
		cAliDepOri	:= Iif(C9V->C9V_NOMEVE == "S2100","T2E","C9Y")
		cAliDepDes	:= "T3T"
		
		//crio um array com o nome dos campos que serão atualizados
		cCmpExcl := "|" + cAliasDes + "_STATUS|" + cAliasDes+"_VERANT|" + cAliasDes + "_EVENTO|" + cAliasDes+"_ATIVO|" + cAliasDes +"_VERSAO|" 
		cCmpExcl += cAliasDes + "_DTALT|" + cAliasDes + "_PROTUL|" + cAliasDes + "_PROTPN|" + cAliasDes + "_NOMEVE|"  + cAliasDes + "_DESALT|"
		cCmpExcl += cAliasDes + "_NIS|" + cAliasDes + "_DTALT|" + cAliasDes + "_CPF|" + "_DESALT|" + cAliasDes + "_DTEF|" + cAliasDes + "_MATRIC|"
		
		//oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_MATRIC" ,C9V->C9V_MATRIC)
		oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_NOME" ,C9V->C9V_NOME)
			
		aCampos  := xFunGetSX3(cAliasDes,cCmpExcl)
		//Carrego as informações no modelo
		aEval(aCampos,{|campo|oModelAlt:LoadValue( "MODEL_" + cAliasDes, campo[2], &(cAliasOri + "->" + cAliasOri + substr(Alltrim(campo[2]),4)))})
		
	
	Elseif cFunName == "TAFA276" //Carrega as informações De S2100 ou S2200 PARA -> S2206
		//Alias Field (cabeçalho)
		cAliasOri	:= "CUP"
		cAliasDes	:= "T1V"
		
		//Alias Grid (Linhas)
		cAliHorOri:= "CRQ"
		cAliHorDes:= "T3U" 
		
		//Posiciono na tabela de informações de ORIGEM, para carregar no destino
		dbSelectArea("CUP")
		CUP->(dbSetOrder(1))
		CUP->( dbSeek( xFilial("CUP")+C9V->( C9V_ID + C9V_VERSAO ) ) )
		
		//crio um array com o nome dos campos que serão atualizados
		cCmpExcl := "|" + cAliasDes + "_STATUS|" + cAliasDes+"_VERANT|" + cAliasDes + "_EVENTO|" + cAliasDes+"_ATIVO|" + cAliasDes +"_VERSAO|" 
		cCmpExcl += cAliasDes + "_DTALT|" + cAliasDes + "_PROTUL|" + cAliasDes + "_PROTPN|" + cAliasDes + "_NOMEVE|"  + cAliasDes + "_DESALT"
		cCmpExcl += cAliasDes + "_NIS|" + cAliasDes + "_DTALT|" + cAliasDes + "_CPF|" + "_DESALT|" + cAliasDes + "_DTEF|" + cAliasDes + "_MATRIC|"
		cCmpExcl += cAliasDes + "_JUSTPR|" + cAliasDes + "_MTVALT|"
		
		oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_MATRIC" ,C9V->C9V_MATRIC)
			
		aCampos  := xFunGetSX3(cAliasDes,cCmpExcl)
		//Carrego as informações no modelo
		aEval(aCampos,{|campo|oModelAlt:LoadValue( "MODEL_" + cAliasDes, campo[2], &(cAliasOri + "->" + cAliasOri + substr(Alltrim(campo[2]),4)))})
	
	EndIf
	oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_CPF"    ,C9V->C9V_CPF)
	oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_NIS"    ,C9V->C9V_NIS)
	oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_NOME"    ,C9V->C9V_NOME)
	
Endif	

If cFunName $ ("TAFA256|TAFA278|TAFA279|TAFA275")
	//Carrego as informações referente aos campos virtuais
	//S2205 PARA S2100/S2200 ou S2100/S2200 para S2205 
	oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_DGRINS",Alltrim(Posicione("CMH",1,xFilial("CMH")+&(cAliasOri + "->" + cAliasOri + "_GRINST"),"Alltrim(CMH_CODIGO)+' - '+CMH_DESCRI")))
	oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_DUFCTP",Alltrim(Posicione("C09",3,xFilial("C09")+&(cAliasOri + "->" + cAliasOri + "_UFCTPS"),"Alltrim(C09_UF)+' - '+C09_DESCRI")))
	oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_DUFCN" ,Alltrim(Posicione("C09",3,xFilial("C09")+&(cAliasOri + "->" + cAliasOri + "_UFCTPS"),"Alltrim(C09_UF)+' - '+C09_DESCRI")))
	oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_DPAIS" ,Alltrim(Posicione("C08",3,xFilial("C08")+&(cAliasOri + "->" + cAliasOri + "_PAIS")  ,"Alltrim(C08_CODIGO)+' - '+C08_DESCRI")))
	oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_DUF"   ,Alltrim(Posicione("C09",3,xFilial("C09")+&(cAliasOri + "->" + cAliasOri + "_UF")    ,"Alltrim(C09_UF)+' - '+C09_DESCRI")))
	oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_DMUN"  ,Alltrim(Posicione("C07",3,xFilial("C07")+&(cAliasOri + "->" + cAliasOri + "_MUN")   ,"Alltrim(C07_CODIGO)+' - '+C07_DESCRI")))
	oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_DTPLOG",Alltrim(Posicione("C06",3,xFilial("C06")+&(cAliasOri + "->" + cAliasOri + "_TPLOGR"),"Alltrim(C06_CESOCI)+' - '+C06_DESCRI")))
	oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_DCONTE",Alltrim(Posicione("T13",1,xFilial("T13")+&(cAliasOri + "->" + cAliasOri + "_CCTRAE"),"Alltrim(T13_CODIGO)+'-'+T13_DESCRI")))

ElseIF cFunName $ ("TAFA279|TAFA277")
	//Carrego as informações referente aos campos virtuais 
	//S2306 PARA S2300 ou S2300 para S2306 
	oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_DCARCI",Alltrim(Posicione("C8V",1,xFilial("C8V")+&(cAliasOri + "->" + cAliasOri + "_CARCI") ,"Alltrim(C8V_CODIGO)+' - '+C8V_DESCRI")))
	oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_DFUNCI",Alltrim(Posicione("C8X",1,xFilial("C8X")+&(cAliasOri + "->" + cAliasOri + "_FUNCI") ,"Alltrim(C8X_CODIGO)+' - '+C8X_DESCRI")))
	oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_DCATAV",Alltrim(Posicione("C87",1,xFilial("C87")+&(cAliasOri + "->" + cAliasOri + "_CATAV") ,"Alltrim(C87_CODIGO)+' - '+C87_DESCRI")))
	oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_DMUNES",Alltrim(Posicione("C07",3,xFilial("C07")+&(cAliasOri + "->" + cAliasOri + "_MUNES") ,"Alltrim(C07_CODIGO) + ' - ' + C07_DESCRI")))
	oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_DMUNAE",Alltrim(Posicione("C07",3,xFilial("C07")+&(cAliasOri + "->" + cAliasOri + "_MUNAES"),"Alltrim(C07_CODIGO)+' - '+C07_DESCRI")))
	oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_DUFAES",Alltrim(Posicione("C09",3,xFilial("C09")+&(cAliasOri + "->" + cAliasOri + "_UFAES") ,"Alltrim(C09_UF) +' - '+C09_DESCRI")))
	oModelAlt:LoadValue( "MODEL_" + cAliasDes,cAliasDes + "_DUFES" ,Alltrim(Posicione("C09",3,xFilial("C09")+&(cAliasOri + "->" + cAliasOri + "_UFES")  ,"Alltrim(C09_UF) +' - '+C09_DESCRI")))
		
Elseif cFunName $ ("TAFA256|TAFA278|TAFA279|TAFA276")	
	//Carrego as informações referente aos campos virtuais
	//S2206 PARA S2100/S2200 ou S2100/S2200 para S2206 
	oModelAlt:LoadValue( "MODEL_" + cAliasDes, cAliasDes + "_DCODCG",Alltrim(Posicione("C8V",1,xFilial("C8V")+&(cAliasOri + "->" + cAliasOri + "_CODCGO"),"Alltrim(C8V_CODIGO)+' - '+C8V_DESCRI")))
	oModelAlt:LoadValue( "MODEL_" + cAliasDes, cAliasDes + "_DCODFU",Alltrim(Posicione("C8X",1,xFilial("C8X")+&(cAliasOri + "->" + cAliasOri + "_CODFUN"),"Alltrim(C8X_CODIGO)+' - '+C8X_DESCRI")))
	oModelAlt:LoadValue( "MODEL_" + cAliasDes, cAliasDes + "_DCODCA",Alltrim(Posicione("C87",1,xFilial("C87")+&(cAliasOri + "->" + cAliasOri + "_CODCAT"),"Alltrim(C87_CODIGO)+' - '+C87_DESCRI")))
	oModelAlt:LoadValue( "MODEL_" + cAliasDes, cAliasDes + "_DSCTPL",Alltrim(Posicione("C06",3,xFilial("C06")+&(cAliasOri + "->" + cAliasOri + "_TPLOGD"),"Alltrim(C06_CODIGO)+' - '+C06_DESCRI")))
	oModelAlt:LoadValue( "MODEL_" + cAliasDes, cAliasDes + "_DUFTRD",Alltrim(Posicione("C09",3,xFilial("C09")+&(cAliasOri + "->" + cAliasOri + "_UFTRBD"),"Alltrim(C09_UF)+' - '+C09_DESCRI")))
	oModelAlt:LoadValue( "MODEL_" + cAliasDes, cAliasDes + "_DSCMTD",Alltrim(Posicione("C07",3,xFilial("C07")+&(cAliasOri + "->" + cAliasOri + "_CMUNTD"),"Alltrim(C07_CODIGO)+' - '+C07_DESCRI")))
	oModelAlt:LoadValue( "MODEL_" + cAliasDes, cAliasDes + "_DALVJU",Alltrim(Posicione("C1G",8,xFilial("C1G")+&(cAliasOri + "->" + cAliasOri + "_ALVJUD"),"Alltrim(C1G_TPPROC)+' - '+C1G_NUMPRO")))
	oModelAlt:LoadValue( "MODEL_" + cAliasDes, cAliasDes + "_DESCAR",Alltrim(Posicione("T5K",5,xFilial("T5K")+&(cAliasOri + "->" + cAliasOri + "_CODCAR")+"1","Alltrim(T5K_CODIGO)+'-'+T5K_DESCRI")))
	
Endif
/*
If cFunName <> "TAFA276" .AND. cFunName <> "TAFA277"    
	oModelAlt:LoadValue( "MODEL_" + cAliasTrab,cAliasTrab + "_NOME",C9V->C9V_NOME)
Endif

If cAliasTrab == "T1V"
	oModelAlt:LoadValue( "MODEL_" + cAliasTrab,cAliasTrab + "_MATRIC",C9V->C9V_MATRIC)
Endif

If !Empty(cEvento)
	oModelAlt:LoadValue( "MODEL_" + cAliasTrab,cAliasTrab + "_EVENTO",cEvento)
	If cEvento == "A"
		oModelAlt:LoadValue( "MODEL_" + cAliasTrab,cAliasTrab + "_STATUS","")
	Endif
Endif
*/
//***********
//Dependentes
//***********		 	 
If !Empty( cAliDepOri )
	
	dbSelectArea(cAliDepOri)
	(cAliDepOri)->(dbSetOrder(1))
	(cAliDepOri)->(dbGotop()) //Desposiciono para através do Seek garantir que ele está posicionado no primeiro Item de Dependente para este funcionário.
	
	//========================================================================================================================================+
	//Caso seja uma retificação do Evento do Trabalhador (S2100 ou S2200), o ID + Versão da Tabela de ORIGEM, virá do evento de Alteração,   || 
	//pois eu preciso carregar os dependentes do evento de alteração no Evento do PAI, que será retificado.                                  ||                                                                  ||
	//========================================================================================================================================+
	IF cFunName $ ("TAFA256|TAFA278") 
		cIdVerOri := T1U->( T1U_ID + T1U_VERSAO )
	Else 
		cIdVerOri := C9V->( C9V_ID + C9V_VERSAO )
	Endif
	
	If (cAliDepOri)->( dbSeek( xFilial(cAliDepOri) + cIdVerOri ))
		cIdVerDes	:= (cAliDepOri)->( &(cAliDepOri + "_ID") + &(cAliDepOri + "_VERSAO"))	 
		While (cAliDepOri)->( !Eof() ) .And. cIdVerDes == (cAliDepOri)->( &(cAliDepOri + "_ID") + &(cAliDepOri + "_VERSAO") )
			//crio um array com o nome dos campos que serão atualizados
			aCampos  := xFunGetSX3(cAliDepDes)
			cidDep   := (cAliDepOri)->&(cAliDepOri + "_TPDEP") 
			
			//Valido e adiciono mais uma linha 
			If nDep > 0
				oModelAlt:GetModel( "MODEL_" + cAliDepDes ):lValid:= .T.
				oModelAlt:GetModel( "MODEL_" + cAliDepDes ):AddLine()	
			Endif
			
			//Carrego as informações no modelo
			aEval(aCampos,{|Campo|oModelAlt:LoadValue( "MODEL_"+cAliDepDes,campo[2],(cAliDepOri)->&(cAliDepOri + Substr(Alltrim(campo[2]),4)))})
			oModelAlt:LoadValue( "MODEL_" + cAliDepDes, cAliDepDes + "_DTPDE",;
			Alltrim(POSICIONE("CMI",1,XFILIAL("CMI") + cidDep,"CMI_CODIGO+' - '+CMI_DESCRI") ) )
			
			( cAliDepOri )->( dbSkip() )
			nDep ++
		
		Enddo
	Endif
	
Endif	

//***********
//Horário
//***********		 	 
If !Empty( cAliHorOri )

	dbSelectArea( cAliHorOri )
	( cAliHorOri )->( dbSetOrder( 3 ) )
	
	//========================================================================================================================================+
	//Caso seja uma retificação do Evento do Trabalhador (S2100 ou S2200), o ID + Versão da Tabela de ORIGEM, virá do evento de Alteração,   || 
	//pois eu preciso carregar os dependentes do evento de alteração no Evento do PAI, que será retificado.                                  ||                                                                  ||
	//========================================================================================================================================+
	IF cFunName $ ("TAFA256|TAFA278") 
		cIdVerOri := T1V->( T1V_ID + T1V_VERSAO ) 
	Else 
		cIdVerOri := C9V->( C9V_ID + C9V_VERSAO + C9V_NOMEVE)
	Endif
	
	If (cAliHorOri)->( dbSeek( xFilial( cAliHorOri ) + cIdVerOri ))	
		
		cIdVerOri := (cAliHorOri)->(&(cAliHorOri + "_ID") + &(cAliHorOri + "_VERSAO") + IIF(cFunName $ ("TAFA256|TAFA278"),&(cAliHorOri + "_NOMEVE" ),"") )
		
		While ((cAliHorOri)->(!Eof()) .And. cIdVerOri == (cAliHorOri)->(&(cAliHorOri + "_ID") + &(cAliHorOri + "_VERSAO") + IIF(cFunName $ ("TAFA256|TAFA278"),&(cAliHorOri + "_NOMEVE" ),"") ))
			
			//crio um array com o nome dos campos que serão atualizados
			aCampos  := xFunGetSX3((cAliHorDes))
			
			cIdHor	  := (cAliHorOri)->&(cAliHorOri + "_CODHOR")
			
			If nHor > 0
				oModelAlt:GetModel( "MODEL_" + cAliHorDes ):lValid:= .T.
				oModelAlt:GetModel( "MODEL_" + cAliHorDes ):AddLine()	
			Endif				
			
			//Carrego as informações no modelo
			aEval(aCampos,{|Campo|oModelAlt:LoadValue( "MODEL_" + cAliHorDes, campo[2],(cAliHorOri)->&(cAliHorOri + Substr( Alltrim( campo[2] ),4 ) ) ) } )
			oModelAlt:LoadValue( "MODEL_" +cAliHorDes,cAliHorDes + "_DCODHO",;
			Alltrim(POSICIONE("C90",1,XFILIAL("C90")+cidHor,"Alltrim(C90_CODIGO)+' - '+C90_DESCRI" ) ) )
			(cAliHorOri)->( dbSkip() )
			nHor++
		Enddo
		
	Endif
Endif

FWExecView(cTitulo,cFunName,nOper,,{||.T.},,,,,,,oModelAlt)

Return	(.T.)

//----------------------------------------------------------------------
/*/{Protheus.doc} AtuaInfo
Atualiza a variável cTexto com a informação referente a opção selecionada

@Return 

@Author Paulo Vilas Boas Santana
@Since 03/02/2016
@Version 1.0
/*/
//-----------------------------------------------------------------------
Static Function AtuaInfo(cTexto,nOpcRadio, cEvento)

If nOpcRadio == 1 .And. cEvento <> 'INCLUI'
	cTexto := "Retifica informações do trabalhador, corrigindo dados referentes ao eventos S-2100, S-2200 ou S-2300. Esta opção não deve ser utilizada para informar "
	cTexto	+= "alterações cadastrais ou contratuais do trabalhador, mas apenas para corrigir as informações enviadas com inconsistência."
	
Else
	
	If cEvento $ ("S2100|S2200")
	
		If nOpcRadio == 2
			cTexto :=	"Cria um novo evento 'S-2205' com informações de 'Alteração dos Dados Cadastrais' do funcionário. Utilize esta opção para informar alterações, como: "
			cTexto +=	"Mudança de endereço do trabalhador, alteração de estado cívil, inclusão ou exclusão de dependentes, entre outras." + CRLF
			cTexto +=	"Essa opção não deve ser utilizada para corrigir informações enviadas anteriormente, para tal utilize uma das opções de retificar."
	 
		Elseif nOpcRadio == 3
			cTexto :=	"Cria um novo evento 'S-2206' com informações de 'Alteração dos Dados Contratuais' do funcionário. Utilize esta opção para informar alterações, como: "
			cTexto +=	"Mudancaça de cargo, aumento de salário, alteração do local de trabalho , entre outras." + CRLF
			cTexto +=	"Essa opção não deve ser utilizada para corrigir informações enviadas anteriormente, para tal utilize uma das opções de retificar."
	
		Elseif nOpcRadio == 4
			cTexto :=	"Retifica informações referente ao último evento de 'Alteração dos Dados Cadastrais' (S-2205), gerado para o trabalhador. Utilize esta opção para corrigir dados "
			cTexto	+=	"cadastrais inconsistentes em um evento S-2205"

		Elseif nOpcRadio == 5
			cTexto :=	"Retifica informações referente ao último evento de 'Alteração dos Dados Contratuais' (S-2206), gerado para o trabalhador. Utilize esta opção para corrigir dados "
			cTexto	+=	"contratuais inconsistentes em um evento S-2206"
		
		Endif
	
	Elseif cEvento == ("S2300") 	
		If nOpcRadio == 6
			cTexto :=	"Cria um novo evento 'S-2306' com informações de 'Alteração dos Dados Contratuais - Trabalhador Sem Vínculo'. Utilize esta opção para informar alterações, como: "
			cTexto +=	"Mudancaça de cargo, aumento de salário, alteração do local de trabalho, entre outras informações do trabalhador SEM vínculo empregatício." + CRLF
			cTexto +=	"Essa opção não deve ser utilizada para corrigir informações enviadas anteriormente, para tal utilize uma das opções de retificar."

		Elseif nOpcRadio == 7
			cTexto :=	"Retifica informações referente ao último evento de 'Alteração dos Dados Contratuais - Trabalhador Sem Vínculo' (S-2306), gerado para o trabalhador. Utilize esta opção para corrigir dados "
			cTexto	+=	"cadastrais inconsistentes em um evento S-2306 "	
	
		Endif
	Else
		If nOpcRadio == 1
			cTexto := STR0007 //"S-2200 - Admissão de Trabalhador (Inclusão do trabalhador que possui vínculo empregatício com a empresa)." 	
		Elseif nOpcRadio == 2
			cTexto := STR0008 //"S-2300 - Trabalhador Sem Vínculo - Início (Inclusão do trabalhador que não possui vínculo empregatício com a empresa)."
			cTexto += " " + STR0057 //"Incluem-se neste grupo trabalhadores avulsos, dirigentes sindicais, estagiários, diretores não empregados, cooperados, servidores públicos indicados para Conselho ou Órgão Administrativo, membros de conselho tutelar e trabalhadores cedidos." 
		Endif	
	Endif

Endif

oTMultiget:Refresh()

Return nOpcRadio

//----------------------------------------------------------------------------
/*/{Protheus.doc} SelecOpc
Cria tela com opções em um Radio para o usuário selecionar
aOpcoes - Array com as opções que serão apresentadas para o usuário

@Return 
nOpc - Número referente a opção selecionada pelo usuário
cNomEvt - Nome do evento do cadastro do trabalhador S2100, S2200 ou S2300
cTpTela - Uitlizado para definir o tamanho e o formato da tela a ser construida
cTpTela -> Tipo de Tela que contém as opções.
	   2 -> XML
	   3 -> VLD
	  "" -> Inclusão do Evento do Trabalhador	 

@Author Paulo Vilas Boas Santana
@Since 18/02/2016
@Version 1.0
/*/
//----------------------------------------------------------------------------
Function SelecOpc(aOpcoes, cNomEvt, cTpTela, cTitulo, cMens )
Local oDlg		:= nil
Local oRadio	:= nil
Local oTBok		:= nil
Local oTBSair	:= nil
Local cTexto	:= ""
Local nOpc		:= 0
Local nLinFrom  := 0
Local nColFrom  := 0
Local nLinBtOk  := 0
Local nColBtOk  := 0
Local nLinBtSair:= 0
Local nColBtSair:= 0
Local nLinToMult:= 0
Local nColToMult:= 0
Local nLinFrMult:= 0
Local nColFrMult:= 0
 
Private oTMultiget	:= nil 
Private oFont1	  	:= TFont():New( "MS Sans Serif",0,-14,,.F.,0,,700,.F.,.F.,,,,,, )
Private oSay1		:= nil

Default cTpTela		:= '1'
Default cTitulo		:= STR0014 //Alteração do TRabalhador 
Default cMens		:= STR0026 //Selecione a operação desejada: 

If cTpTela == '2'
	nLinTo     := 680
	nColTo     := 1192
	nLinFrom   := 428
	nColFrom   := 741
	nLinBtSair := 100
	nColBtSair := 130
	nLinBtOk   := 100
	nColBtOK   := 058
	nSayCol    := 055
	nLinToMult := 92
	nColToMult := 01
	nLinFrMult := 260
	nColFrMult := 52
	
ElseIf cTpTela == '3'
	nLinTo     := 370
	nColTo     := 480
	nLinFrom   := 110
	nColFrom   := 80
	nLinBtSair := 115
	nColBtSair := 100
	nLinBtOk   := 115
	nColBtOK   := 050
	nSayCol    := 038
	nLinToMult := 58
	nColToMult := 01
	nLinFrMult := 200
	nColFrMult := 50
	
Else
	nLinTo     := 480
	nColTo     := 670
	nLinFrom   := 150
	nColFrom   := 150
	nLinBtSair := 150
	nColBtSair := 150
	nLinBtOk   := 150
	nColBtOK   := 070
	nSayCol    := 058
	nLinToMult := 92
	nColToMult := 01
	nLinFrMult := 260
	nColFrMult := 52

Endif

DEFINE DIALOG oDlg TITLE cTitulo FROM nLinFrom,nColFrom TO nLinTo,nColTo PIXEL  
		
oRadio := TRadMenu():New (30,25,aOpcoes,,oDlg,,,,,,,,150,32,,,,.T.)    
oRadio:bSetGet := {|u|Iif (PCount()==0,nOpc,IIF(cTpTela<>'2',nOpc:=AtuaInfo(@cTexto,Iif(cNomEvt=='INCLUI',u,TafRetOpc(aOpcoes,u,cTpTela)),cNomEvt),;
					 nOpc:= Iif(cNomEvt=='INCLUI',u,(TafRetOpc(aOpcoes,u)))))}	  

oSay1		:= TSay():New( 012,nSayCol,{||cMens},oDlg,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,168,010)		
If cTpTela $ ('1|3')
	oTMultiget	:= tMultiget():create( oDlg, {| u | if( pCount() > 0, cTexto := u, cTexto )  }, nLinToMult,nColToMult,nLinFrMult,nColFrMult, , , , , , .T. )
Endif		
oTBok		:= TButton():New( nLinBtOk  , nColBtOk, "Confirmar",oDlg,{||oDlg:End()},37,12,,,.F.,.T.,.F.,,.F.,,,.F. )   
oTBSair	:= TButton():New( nLinBtSair, nColBtSair, "Sair",oDlg,{||nOpc:=0,oDlg:End()}, 37,12,,,.F.,.T.,.F.,,.F.,,,.F. )  
		
ACTIVATE DIALOG oDlg CENTERED 

Return	nOpc	

//----------------------------------------------------------------------
/*/{Protheus.doc} RetUltAtivo
Posiciona no último registro ativo para o Trabalhador existente na chave
cAlias	-> cAlias da tabela que irá posicionar
cChave	-> Chave utilizada para posicionar
nInd	-> Número do Indice 

@Return .T. - Se encontrar um evento de alteração ativo para o trabalhador
		.F. - Se não encontrar um evento de alteração ativo para o trabalhador

@Author Paulo Sérgio V.B. Santana
@Since 25/02/2016
@Version 1.0
/*/
//-----------------------------------------------------------------------
Function RetUltAtivo(cAlias,cChave,nInd)
Local lReturn := .F.
Local nRecno	:= 0
dbSelectArea(cAlias)
(cAlias)->(dbSetorder(nInd)) // FILIAL + ID + ATIVO + DTALT
If (cAlias)->(msSeek(xFilial(cAlias) + cChave))	
	While (cAlias)->(!Eof()) .And. (cAlias)->&(cAlias + "_ID") + (cAlias)->&(cAlias + "_ATIVO")  == cChave
		//pulo registro até chegar no último evento para esse trabalhador
		nRecno := (cAlias)->(Recno())
		(cAlias)->(dbSkip())
	Enddo
	lReturn := .T.
	(cAlias)->(dbGoto(nRecno))	
Endif

Return lReturn 

//----------------------------------------------------------------------
/*/{Protheus.doc} DelEvento
Deleta o registro do alias que está posicionado

@Return .T.

@Author Paulo Sérgio V.B. Santana
@Since 25/02/2016
@Version 1.0
/*/
//-----------------------------------------------------------------------
Static Function DelEvento(cFunName)
Local oModelDel := nil
If !Empty(cFunName)
	oModelDel := FWLoadModel(cFunName)
	oModelDel:SetOperation( 5 )
	oModelDel:Activate()
	FwFormCommit( oModelDel )
Endif
Return 

//----------------------------------------------------------------------
/*/{Protheus.doc} TafRetOpc
Retorna o número da opção selecionada pelo usuário 

Como o Array aOpcoes é dinâmico utilizo a função TafRetOpc para definir 
um número para	 cada uma das opções possíveis, retornando o número 
correspondente a opção selecionada.

aOpcoes -> Array com as opções disponíveis na Tela
nOpc 	 -> Opção selecionada
cTpTela -> Tipo de Tela que contém as opções.
	   2 -> XML
	   3 -> VLD
	  "" -> Inclusão do Evento do Trabalhador	
@Return nOpc

@Author Paulo Sérgio V.B. Santana
@Since 25/02/2016
@Version 1.0
/*/
//-----------------------------------------------------------------------
Static Function TafRetOpc(aOpcoes,nOpc, cTpTela)

Local nOpcRet := 0
Local cEvento:= aOpcoes[nOpc]

IF 	cEvento ==  STR0023 .Or. (STR0049 $ cEvento .AND. cTpTela <> '1')     //Retificar Evento do Trabalhador # S-2100
	nOpcRet := 1
Elseif cEvento == STR0028 .Or. (STR0050 $ cEvento .AND. cTpTela <> '1')  //Alterar Dados Cadastrais (S-2205) # S-2200
	nOpcRet := 2
ElseIf cEvento == STR0029 .Or. (STR0051 $ cEvento .AND. cTpTela <> '1')  //Alterar Dados Contratuais (S-2206) # S-2300
	nOpcRet := 3
ElseIf cEvento == STR0030 .Or. (STR0052 $ cEvento .AND. cTpTela <> '1')  //Retificar Alteração de Dados Cadastrais (S-2205) # S-2205
	nOpcRet := 4
ElseIf cEvento == STR0031 .Or. (STR0053 $ cEvento .AND. cTpTela <> '1')  //Retificar Alteração de Dados Contratuais (S-2206) # S-2206
	nOpcRet := 5
ElseIf cEvento == STR0039 .Or. (STR0054 $ cEvento .AND. cTpTela <> '1')  //Alterar Dados Contratuais - Trab. Sem Vínculo (S-2306) # S-2306
	nOpcRet := 6
ElseIf cEvento == STR0038 //Retificar Alteração Contratual - Trab. Sem Vínculo (S-2306)
	nOpcRet := 7
Endif

Return nOpcRet



//-------------------------------------------------------------------
/*/{Protheus.doc} xCarrHisAlt

Funcao para carregar a tela de histórico de alteração.

@author Paulo Sérgio V.B. Santana
@since 11/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function xCarrHisAlt()

	FWMsgRun(,{||xHisAltTrb()},,"Executando Rotina do Trabalhador... ")

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} xHisAltTrb

Funcao para criar a tela de historico de alteracoes do registro.
O registro a ser filtrado eh o mesmo selecionado pelo usuario na Grid

@Param:
cAlias  -  Alias da Tabela Principal ( Tabela onde a Grid eh baseada
                                       para montar as informacoes    )
cRotina - Rotina onde a ViewDef se encontra

@Return:

@author Gustavo G. Rueda
@since 11/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function xHisAltTrb()

Local cFilter		:= "FILIAL + ID"
Local cQry			:= ""
Local aStru			:= {}
Local nX			:= 0
Local nY			:= 0
Local aCampos		:= {}
Local cNomeve		:= ""
Local aCoors		:= FwGetDialogSize( oMainWnd )
Local aFields		:= {}
Local oPanel		:= Nil
Local oFWLayer		:= Nil
Local oBrowse		:= Nil
Local oSize			:= FwDefSize():New(.F.)
Local aHeaderT  	:= {}
Local cRotina		:= "TAFA421"
Local cTitulo		:= STR0015 + C9V->C9V_ID
Local cNomeTrab		:= C9V->C9V_NOME

Private cAliasTrb	:= ""
Private oDlgPrinc	:= nil

Private lMenuDif := .T.

aAdd(aCampos,{'Filial'					,'FILIAL'		,TamSX3("C9V_FILIAL")[1]									,'C','@!',0})
aAdd(aCampos,{'ID.'						,'ID'			,TamSX3("C9V_ID")[1]										,'C','@!',1})
aAdd(aCampos,{'Nome Evento' 			,'NOMEVE'		,TamSX3("C9V_NOMEVE")[1]									,'C','@!',1})
aAdd(aCampos,{'Evento'					,'EVENTO'		,TamSX3("C9V_EVENTO")[1]									,'C','@!',1})
aAdd(aCampos,{'CPF'						,'CPF'			,TamSX3("C9V_CPF")[1]										,'C','@!',1})
aAdd(aCampos,{'Nome'					,'NOME'			,TamSX3("C9V_NOME")[1]										,'C','@!',1})
aAdd(aCampos,{'Versão'					,'VERSAO'		,TamSX3("C9V_VERSAO")[1]									,'C','@!',1})
aAdd(aCampos,{'RecNo'					,'RECNO'		,6															,'N',''  ,1})
aAdd(aCampos,{'Status de Transmissão'	,'STATUS'		,1															,'C','@' ,1})
	
For nX := 1 To Len(aCampos)
	aAdd(aStru,{ aCampos[nX][2]	, aCampos[nX][4], aCampos[nX][3], 0})
Next nX

cQry := ChangeQuery(FCriaQry())
TCQuery cQry New Alias 'cAliasSelec'

cAliasTrb := GetNextAlias()
cArqTrb   := CriaTrab(aStru,.T.)
dbUseArea(.T.,__LocalDriver,cArqTrb,cAliasTrb,.F.)

IndRegua((cAliasTrb),cArqTrb,"ID+VERSAO")

cAliasSelec->(dbGotop())

While cAliasSelec->(!Eof())
	RecLock((cAliasTrb),.T.)
	cNomeve := cAliasSelec->&(aCampos[3][2])
	For nX := 1 To Len(aCampos)
		If nX == 6 .And. (cNomeve == "S2306" .OR. cNomeve == "S2206") 
			(cAliasTrb)->&(aCampos[nX][2]) := cNomeTrab //Tratamento feito para os eventos que possuem campo _NOME como virtual
		Else
			(cAliasTrb)->&(aCampos[nX][2]) := cAliasSelec->&(aCampos[nX][2])
		Endif	
	Next nX 
	(cAliasTrb)->(MsUnlock())
	cAliasSelec->(dbSkip())
EndDo
cAliasSelec->(dbCloseArea())
	
//=================================+
// Cria Colunas para o Browse	   ||
//=================================+
For nX := 1 To Len (aCampos)
	If !aCampos[nX][2] $ ("VERSAO|RECNO|EVENTO")
		nY++
		aAdd(aHeaderT,FWBrwColumn():New())
		If aCampos[nX][2] == "STATUS"
			aHeaderT[nY]:SetData( &("{||TAF421Sts((cAliasTrb)->"+aCampos[nX][2]+")}") )
			aHeaderT[nY]:SetSize(30)
		Else
			aHeaderT[nY]:SetData( &("{||(cAliasTrb)->"+aCampos[nX][2]+"}") )
			aHeaderT[nY]:SetSize(aCampos[nX][3])
		EndIf
		aHeaderT[nY]:SetTitle(aCampos[nX][1])  
 	  	aHeaderT[nY]:SetType(aCampos[nX][4])
 	  	aHeaderT[nY]:SetDecimal(0)
 	  	aHeaderT[nY]:SetPicture(aCampos[nX][5]) 
 	  	aHeaderT[nY]:SetAlign(aCampos[nX][6])
	EndIf
Next nX

//Chamo a Browse do Histórico
xFunHisAlt( cAliasTrb, cRotina, aHeaderT, cTitulo, .T. )

Return()
//-------------------------------------------------------------------
/*/{Protheus.doc} TAF421Sts
Retorna descrição do Status de Transmissão
@author Evandro
@since 26/08/2016
@version 1.0
@param cStatus - Código do Status
@return cRetStatus - Descrição do Status
/*/
//-------------------------------------------------------------------
Function TAF421Sts(cStatus)

	Local cRetStatus := ""

	Do Case

		Case Empty(cStatus)
			cRetStatus = STR0065 //"AGUARDANDO PROCESSAMENTO"
		Case  cStatus == "0"
			cRetStatus = STR0066 //"VÁLIDO"
		Case cStatus == "1"
			cRetStatus = STR0067 //"INVÁLIDO"
		Case cStatus == "2"
			cRetStatus = STR0068 //"TRANSMITIDO (AGUARDANDO RETORNO)"
		Case cStatus == "3"
			cRetStatus = STR0069 //"TRANSMITIDO INVÁLIDO"
		Case cStatus == "4"
			cRetStatus = STR0070 //"TRANSMITIDO VÁLIDO"
		Case cStatus == "6"
			cRetStatus = STR0071 //"PENDENTE DE EXCLUSÃO"
		Case cStatus == "7"
			cRetStatus = STR0072// "EXCLUSÃO EFETIVADA"
		
	End Case

Return cRetStatus

//-------------------------------------------------------------------
/*/{Protheus.doc} FCriaQry

Funcao para retornar a query utilizada na seleção do histórico das
alterações do trabalhador.

@Param:
cChvTrb  -  Chave do evento do trab. para o qual deve ser selecionado o
			 histórico das alterações.
cRotina - Rotina onde a ViewDef se encontra

@Return:

@author Gustavo G. Rueda
@since 11/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function FCriaQry()

Local cQry		:= ''
Local cIdTrab	:= C9V->C9V_ID
Local cEvenTrb	:= C9V->C9V_NOMEVE

cQry := "SELECT C9V_FILIAL FILIAL, C9V_ID ID, C9V_NOMEVE NOMEVE,C9V_EVENTO EVENTO, C9V_CPF CPF, C9V_NOME NOME, C9V_VERSAO VERSAO,"
cQry += " C9V_MATRIC MATRIC, R_E_C_N_O_ RECNO, C9V_STATUS STATUS "
cQry += "FROM " + RetSqlName("C9V")
cQry += " WHERE C9V_NOMEVE <> 'ORIGI' AND C9V_ID = '" + cIdTrab + "' AND D_E_L_E_T_ = '' "

IF cEvenTrb $ ("S2200|S2100")
	cQry += "UNION SELECT T1V_FILIAL FILIAL, T1V_ID ID, 'S2206' NOMEVE,T1V_EVENTO EVENTO, T1V_CPF CPF, '' NOME, T1V_VERSAO VERSAO,"
 	cQry += " T1V_MATRIC MATRIC,R_E_C_N_O_ RECNO, T1V_STATUS STATUS "
 	cQry += " FROM " + RetSqlName("T1V")
 	cQry += " WHERE T1V_ID = '" + cIdTrab + "' AND D_E_L_E_T_ = '' "
	cQry += " UNION SELECT T1U_FILIAL FILIAL, T1U_ID ID, 'S2205' NOMEVE,T1U_EVENTO EVENTO, T1U_CPF CPF, T1U_NOME NOME, T1U_VERSAO VERSAO, "
	cQry += " '' MATRIC, R_E_C_N_O_ RECNO, T1U_STATUS STATUS "
	cQry += " FROM " + RetSqlName("T1U")
	cQry += " WHERE T1U_ID = '" + cIdTrab + "' AND D_E_L_E_T_ = '' "
Else //"S2300"
	cQry += "UNION SELECT T0F_FILIAL FILIAL, T0F_ID ID, 'S2306' NOMEVE,T0F_EVENTO EVENTO, T0F_CPF CPF, '' NOME, T0F_VERSAO VERSAO,"
 	cQry += " '' MATRIC,R_E_C_N_O_ RECNO, T0F_STATUS STATUS "
 	cQry += " FROM " + RetSqlName("T0F")
 	cQry += " WHERE T0F_ID = '" + cIdTrab + "' AND D_E_L_E_T_ = '' "
Endif	
cQry += " ORDER BY FILIAL,ID,NOMEVE "
	
Return (cQry)

//-------------------------------------------------------------------
/*/{Protheus.doc} xCarrHisAlt

Funcao para carregar a visualização do cadastro do trabalhador

@author Paulo Sérgio V.B. Santana
@since 11/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function xCarrVisul()

	FWMsgRun(,{||TafVisuTrb()},,"Executando Rotina do Trabalhador... ")

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} TafVisuTrb

Funcao utilizada para visualizar um registro no cadastro do trabalhador
Chama a execview na opção de visualizar.

@Param:
@Return:

@author Gustavo G. Rueda
@since 11/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function TafVisuTrb()
Local nOperation := MODEL_OPERATION_VIEW
Local aEvento    := {}
Local aOpcoes	 := {}
Local cNomeve	 := ""
Local cTitulo    := ""
Local nRecno 	 := ""
Local cTituloMsg := STR0074
Local cMens	   	 := STR0078
Local cFuncao	 := ""

IF Type("cAliasTrb") <> "U" // Quando for chamado pelo histórico de alterações
	cNomeve:= Substr((cAliasTrb)->(NOMEVE),1,1) + "-" + Substr((cAliasTrb)->(NOMEVE),2)
	cTitulo:= Iif((cAliasTrb)->(EVENTO) == 'I' .And.!(cAliasTrb)->(NOME)$('S2100|S2200|S2300'),STR0019,; //Cadastro do Trabalhador
		   IIF((cAliasTrb)->(EVENTO) == 'I',STR0016,IIF((cAliasTrb)->(EVENTO) == 'A',STR0012,STR0011)))//Evento de Alteração # Informações do Trabalhador # Exclusão do Evento 
	nRecno	:= (cAliasTrb)->(RECNO)
					   
	aEvento := TAFRotinas((cAliasTrb)->(cNomeve),4,.F.,2)
	DbSelectArea(aEvento[3])     
	(aEvento[3])->(DbGoTo(nRecNo))	
	cFuncao := aEvento[1]
Else // Quando for chamado pelo botão de visualizar
	
	cTitulo := STR0019
	
	If Alltrim(C9V->C9V_NOMEVE) $ "S2100|S2200"
	
		If Alltrim(C9V->C9V_NOMEVE) $ "S2100
			aAdd(aOpcoes, STR0081) //Verifica se tem o S2100
		Else
			aAdd(aOpcoes, STR0075) //Verifica se tem o S2200
		EndIf
		
		DbSelectArea("T1U")	
		T1U->( DbSetOrder( 2 ) )	
		If T1U->( MsSeek( xFilial( "C9V" ) + C9V->C9V_ID + "1" ) ) //Verifica se tem o S2205
			aAdd(aOpcoes, STR0076)
		EndIf
		
		DbSelectArea("T1V")	
		T1V->( DbSetOrder( 2 ) )
		If T1V->( MsSeek( xFilial( "C9V" ) + C9V->C9V_ID + "1" ) ) //Verifica se tem o S2206
			aAdd(aOpcoes, STR0077)
		EndIf
		
		nOpc := SelecOpc(aOpcoes,,"2",cTituloMsg,cMens )
		
		If nOpc == 1 //S2100
			cFuncao := "TAFA256"
		ElseIf nOpc == 2 //S2200
			cFuncao := "TAFA278"
		ElseIf nOpc == 4 //S2205
			cFuncao := "TAFA275"
		ElseIf nOpc == 5 //S2206
			cFuncao := "TAFA276"	
		EndIf	
	ElseIf Alltrim(C9V->C9V_NOMEVE) $ "S2300|S2306"
		
		aAdd(aOpcoes, STR0079) //Verifica se tem o S2300
		
		DbSelectArea("T0F")	
		T0F->( DbSetOrder( 2 ) )
		If T0F->( MsSeek( xFilial( "C9V" ) + C9V->C9V_ID + "1" ) ) //Verifica se tem o S2306
			aAdd(aOpcoes, STR0080)
		EndIf
		
		nOpc := SelecOpc(aOpcoes,,"2",cTituloMsg,cMens )
		
		If nOpc == 1 .Or. nOpc == 3 //S2300
			cFuncao := "TAFA279"
		ElseIf nOpc == 6 //S2306
			cFuncao := "TAFA277"
		EndIf
		
	EndIf	  
Endif
	If !Empty(cFuncao)
		FWExecView(cTitulo,cFuncao,nOperation,, {|| .T. } )
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF421XmlVld

Funcao de geracao do XML para atender todos os eventos relacionados
ao cadastro do trabalhador 
Quando a rotina for chamada o registro deve estar posicionado.

@Param:
nOpXmlVld - Indica se a opção escolhida foi de geração de XML ou 
Validação de evento.

@author Paulo Santana
@since 23/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF421XmlVld(nOpXmlVld)
Local aOpcoes		:= {}
Local cTitulo		:= Iif(nOpXmlVld == 1, "Geração de XML", "Validação do Evento")
Local cMens			:= IIF(nOpXmlVld == 1, STR0047,STR0056) //Selecione o tipo de evento desejado: # Selecione o evento que deseja validar:
Local nOpc			:= 0
Local nRecno		:= C9V->(Recno())

cId := C9V->C9V_ID + '1'
If C9V->C9V_NOMEVE == "S2100"
	aAdd(aOpcoes,STR0049 + ' - ' +STR0062) //"S-2100 - Cadastro do Trabalhador 
	//Pesquiso se existe S2205 ativo para o trabalhador
	If RetUltAtivo('T1U',cID,2)
		aAdd(aOpcoes,STR0052 + ' - ' + STR0020) //S-2205 - Alteração dos Dados Cadastrais	
	Endif
	//Pesquiso se existe S2206 ativo para o trabalhador
	If RetUltAtivo('T1V',cID,2)
		aAdd(aOpcoes,STR0053 + ' - ' + STR0021) //S-2206 - Alteração Contratual - Evento S-2206		
	Endif
Elseif C9V->C9V_NOMEVE == "S2200"
	aAdd(aOpcoes,STR0050 + ' - ' +STR0019) //"S-2200 - Cadastro do Trabalhador 
	//Pesquiso se existe S2205 ativo para o trabalhador
	If RetUltAtivo('T1U',cID,2)
		aAdd(aOpcoes,STR0052 + ' - ' + STR0020) //S-2205 - Alteração dos Dados Cadastrais	
	Endif
	//Pesquiso se existe S2206 ativo para o trabalhador
	If RetUltAtivo('T1V',cID,2)
		aAdd(aOpcoes,STR0053 + ' - ' + STR0021) //S-2206 - Alteração Contratual - Evento S-2206		
	Endif
Elseif C9V->C9V_NOMEVE == "S2300" 			
	aAdd(aOpcoes,STR0051 + ' - ' +STR0022) //"S-2300 # "Cadastro do Trabalhador Sem Vínculo" 
	//Pesquiso se existe S2306 ativo para o trabalhador
	If RetUltAtivo('T0F',cID,2)
		aAdd(aOpcoes,STR0054 + ' - ' + STR0021 + STR0055) //S-2306 - Alteração Contratual 		
	Endif 
Endif

nOpc := SelecOpc(aOpcoes,,"2",cTitulo,cMens )	

If nOpc > 0
	IF 	nOpc == 1     //S-2100
		IIf (nOpXmlVld == 1,TAF256Xml( "C9V", nRecno ),TAF256Vld( "C9V", nRecno ))
	Elseif nOpc == 2 //S-2200
		IIf (nOpXmlVld == 1,TAF278Xml( "C9V", nRecno ),TAF278Vld( "C9V", nRecno ))	
	ElseIf nOpc == 3 //S-2300
		IIf (nOpXmlVld == 1,TAF279Xml( "C9V", nRecno ),TAF279Vld( "C9V", nRecno )) 
	ElseIf nOpc == 4 //S-2205
		nRecno := T1U->(Recno())
		IIf (nOpXmlVld == 1,TAF275Xml( "T1U", nRecno ),TAF275Vld( "T1U", nRecno ))
	ElseIf nOpc == 5 //S-2206
		nRecno := T1V->(Recno())
		IIf (nOpXmlVld == 1,TAF276Xml( "T1V", nRecno ),TAF276Vld( "T1V", nRecno )) 
	ElseIf nOpc == 6 //S-2306
		nRecno := T0F->(Recno())
		IIf (nOpXmlVld == 1,TAF277Xml( "T0F", nRecno ),TAF277Vld( "T0F", nRecno ))
	Endif
Endif	

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ExcXmlLote

Função utilizada para executar a rotina de xml em lote para todos os 
eventos do cadastro do Trabalhador

@author Paulo Santana
@since 23/02/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Function ExcXmlLote()

FWMsgRun(,{||SelecXmlLote()},,"Executando Rotina do Trabalhador... ")

Return 


//-------------------------------------------------------------------
/*/{Protheus.doc} SelecXmlLote

Função utilizada para executar a rotina de xml em lote para todos os 
eventos do cadastro do Trabalhador

@author Paulo Santana
@since 23/02/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Function SelecXmlLote()
Local aOpcoes := {}
Local nOpc		:= 0
Local cTitulo	:= "Geração de XML em Lote"
Local cMens	:= STR0047 //#Selecione o tipo de evento desejado:

aAdd(aOpcoes,STR0049 + ' - ' + STR0062) //S-2100 - Cadastro do Trabalhador 
aAdd(aOpcoes,STR0050 + ' - ' + STR0019) //S-2200 - Cadastro do Trabalhador
aAdd(aOpcoes,STR0052 + ' - ' + STR0020) //S-2205 - Alteração dos Dados Cadastrais	
aAdd(aOpcoes,STR0053 + ' - ' + STR0021) //S-2206 - Alteração Contratual - Evento S-2206		
aAdd(aOpcoes,STR0051 + ' - ' + STR0022) //S-2300 # "Cadastro do Trabalhador Sem Vínculo" 
aAdd(aOpcoes,STR0054 + ' - ' + STR0021 + STR0055) //S-2306 - Alteração Contratual 		

nOpc := SelecOpc(aOpcoes,,"2",cTitulo,cMens )	
	
If nOpc > 0
	IF 	nOpc == 1     //S-2100
		TAFXmlLote( 'C9V', 'S-2100' , 'evtCadInicial' , 'TAF256Xml' )
	Elseif nOpc == 2 //S-2200
		TAFXmlLote( 'C9V', 'S-2200' , 'evtAdmissao' , 'TAF278Xml' )
	ElseIf nOpc == 3 //S-2300
		TAFXmlLote( 'C9V', 'S-2300' , 'evtTSVInicio' , 'TAF279Xml' ) 
	ElseIf nOpc == 4 //S-2205
		TAFXmlLote( 'T1U', 'S-2205' , 'evtAltCadastral' , 'TAF275Xml' )
	ElseIf nOpc == 5 //S-2206
		TAFXmlLote( 'T1V', 'S-2206' , 'evtAltContratual' , 'TAF276Xml' )
	ElseIf nOpc == 6 //S-2306
		TAFXmlLote( 'T0F', 'S-2306' , 'evtTSVAltContr' , 'TAF277Xml' )
	Endif
Endif	

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} RetCodMen

Função utilizada para validar a operação executada pelo usuário após
selecionar o Tipo de Alteração desejado.

@author Paulo Santana
@since 23/01/2017
@version 1.0
@nCodReturn:
	1 - Registro de Alteração Pendente de transmissão (Status $ " |1") - NÃO PODERÁ SER ALTERADO!!!
	2 - Registro de Alteração Em Processo de transmissão (Status == "2") - NÃO PODERÁ SER ALTERADO!!!
	3 - Registro de Alteração com Inconsistencia apresentada pelo FISCO (Status == "3") - - NÃO PODERÁ SER ALTERADO!!!
	4 - Todos os eventos de alteração estão transmitidos - ALTERAÇÃO PERMITIDA!
	0 - Não existe evento de alteração para este trabalhador - ALTERAÇÃO PERMITIDA!

	=============================== A T E N Ç Ã O =====================================	
ATENÇÃO -> Durante o processo de alteração, NUNCA haverá um evento de ALTERAÇÃO,em processo
de transmissão de EXCLUSÃO (STATUS = 6) ou Excluído (STATUS = 7), pois NÃO SERÁ permitido
excluir uma alteração sem que seja excluído o Cadastro do Trabalhado (2100/2200/2300)          

/*/
//-------------------------------------------------------------------
Static Function RetCodMen(cStat2205,cStat2206,cStat2306)

Local nCodReturn := 0 //Código da mensagem do último evento de alteração transmitido

If C9V->C9V_NOMEVE $ ("S2100|S2200")

	If (lExist2205 .And. cStat2205 $ (" |1|0")) .OR. (lExist2206 .And. cStat2206 $ (" |1|0")) 
		nCodReturn := 1
	Elseif cStat2205 == '2' .OR. cStat2206 == '2'
		nCodReturn := 2
	Elseif cStat2205 == '3' .OR. cStat2206 == '3'
		nCodReturn := 3
	Elseif (!lExist2205 .And. !lExist2206) 
		nCodReturn := 0
	Elseif (cStat2205 == '4' .And. cStat2206 == '4') .OR. (cStat2205 == '4' .And. !lExist2206) .OR. (cStat2206 == '4' .And. !lExist2205)
		nCodReturn := 4
	Endif

Else //S2300
	if !lExist2306
		nCodReturn := 0
	Else	
		If cStat2306 $ (" |1|0")  
			nCodReturn := 1
		Else
			nCodReturn := val(cStat2306)
		Endif
	Endif
Endif

//Atualizando a mensagem de status de cada evento
If lExist2205
	If cStat2205 $ (" |1|0")
		cStat2205 := '1'
	Endif
Else
	cStat2205 := '0'
Endif

If lExist2206
	If cStat2206 $ (" |1|0")
		cStat2206 := '1'
	Endif
Else
	cStat2206 := '0'
Endif

If lExist2306
	If cStat2306 $ (" |1|0")
		cStat2306 := '1'
	Endif
Else
	cStat2306 := '0'
Endif

Return nCodReturn
			
