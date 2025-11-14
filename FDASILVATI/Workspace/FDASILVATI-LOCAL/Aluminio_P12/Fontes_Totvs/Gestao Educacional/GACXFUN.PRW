#INCLUDE "GACXFUN.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "TBICONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGacLoad   บAutor  ณAndre Veiga         บ Data ณ  03/02/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao executada na abertura do modulo. Responsavel por:    บฑฑ
ฑฑบ          ณ   - Fazer a depuracao de reservas                          บฑฑ
ฑฑบ          ณ   - Bloquear cliente em atraso                             บฑฑ
ฑฑบ          ณ   - Liberar cliente que expiraram a data do bloqueio       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GACLoad()
Local aArea  		:= GetArea()
Static cLocalLog 	:= Space(06)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Efetua a verifica็ใo na tabela JM2 que cont้m os tipos de publica็๕es   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
GacFun006()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inserir novo ํndice na tabela JMH                                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AjustaSX()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Selecionar o local onde o operador esta logando                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If TCCanOpen(RetSQLName("JMT"))
	GacA220()
EndIf	

RestArea( aArea )
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGacxInteg บAutora ณSolange Zanardi     บ Data ณ  17/02/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGravar novos usuแrios vindos do cadastro de Alunos e Funcio-บฑฑ
ฑฑบ          |narios qdo houver integra็ใo com o GE.                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA240.PRW (GE) Cadastro de Alunos                        บฑฑ
ฑฑบ          ณ GPEA010.PRW (RH) Cadastro de Funcionarios                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GacxInteg(nOpc,cAlias,nRegTab)

Local aArea		:= GetArea()
Local cTipAlu 	:= GetMv("MV_GACTALU")
Local cTipFun  	:= GetMv("MV_GACTPRO")
Local aCpoUsu 	:= {}
Local aCpoCli   := {}
Local aCpoPor	:= {}
Local cCodUsu	:= Space(TamSx3("JMO_CODUSU")[1])
Local cCodCli	:= Space(TamSx3("A1_COD")[1])
Local cLojCli	:= Space(TamSx3("A1_LOJA")[1])
Local nInd		:= 0
Local nSaveSx8	:= GetSx8Len()
Local cTipExc  	:= GetNewPar("MV_GACTEXT","      ")
Local cCodPor	:= ""
local dDtBloq	:= CtoD(GetNewPar('MV_GACDTBL','31/12/49'))
local lRet		:= .T.

If Empty(cTipAlu) .Or. Empty(cTipFun)
	MsgStop(STR0010,STR0009) //"Nใo serแ possํvel efetuar a integra็ใo com o Gestใo de Acervos, os parโmetros MV_GACTALU e MV_GACTPRO nใo foram configurados."###"Contate o Administrador do Sistema"
	Return Nil
EndIf

If !cAlias $ "SRA|JA2"
	Return Nil
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Altera o Estado do Cursor  								     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorWait()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ A exclusao so pode ser efetuada atraves do proprio cadastro de usuแrios de acervo |
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpc == 3 .Or. nOpc == 4

	Begin Transaction
	 
		DbSelectArea(cAlias)
		DbGoTo( nRegTab )

		// Se for inclusใo gerar os codigos
		If nOpc == 3

			If cAlias == "JA2"
				//Para os alunos jแ temos codigo de cliente
			   	cCodCli := JA2->JA2_CLIENT
				cLojCli := JA2->JA2_LOJA

			ElseIf cAlias == "SRA"
				//Gero um c๓digo para o cliente
				cCodCli  := GetSxeNum("SA1","A1_COD")
				cLojCli := "01"

			EndIf	
		
		// Se for altera็ใo
		ElseIf nOpc == 4
			
			//Posicionar todas as tabelas relacionadas com o usuแrio do acervo
			If cAlias == "JA2"

				DbSelectArea("JMO")
				DbSetOrder(3)
				//Localizo o RA do aluno
				If DbSeek(xFilial("JMO")+JA2->JA2_NUMRA)
					//Localizo o codigo de cliente do usuario do acervo
					DbSelectArea("SA1")
					DbSetOrder(1)
					If DbSeek(xFilial("SA1")+JMO->JMO_CLIENT+JMO->JMO_LOJA)
						//So se existir ambos na base fa็o a grava็ใo pois desta forma tenho certeza da consistencia na base de dados
						cCodUsu := JMO->JMO_CODUSU   
						cCodCli	:= JMO->JMO_CLIENT
						cLojCli	:= JMO->JMO_LOJA
						//Neste caso nao preciso atualizar o cadastro de clientes pois o de alunos jแ o faz
					EndIf
				EndIf
				If Empty(cCodUsu)
				 	MsgStop(STR0007,STR0009) //"Nใo foi possํvel efetuar a manuten็ใo do cadastro de usuแrio do Acervo. Existem incompatibilidades entre os arquivos de alunos, clientes e usuแrios do Acervo."###"Contate o Administrador do Sistema"
				 	lRet := .F. 
				EndIf

			ElseIf cAlias == "SRA"

				DbSelectArea("JMO")
				DbSetOrder(4)
				//Localizo a matricula do funcionario
				If DbSeek(xFilial("JMO")+SRA->RA_MAT)
					//Localizo o codigo de cliente do usuario do acervo
					DbSelectArea("SA1")
					DbSetOrder(1)
					If DbSeek(xFilial("SA1")+JMO->JMO_CLIENT+JMO->JMO_LOJA)
						//So se existir ambos na base fa็o a grava็ใo pois desta forma tenho certeza da consistencia na base de dados
						cCodUsu := JMO->JMO_CODUSU   
						cCodCli	:= JMO->JMO_CLIENT
						cLojCli	:= JMO->JMO_LOJA
					EndIf
				EndIf

				If Empty(cCodUsu)
					MsgStop(STR0008,STR0009) //"Nใo foi possํvel incluir o funcionแrio como  usuแrio do Acervo. Existem incompatibilidades entre os arquivos de funcionแrios, clientes e usuแrios de Acervo"###"Contate o Administrador do Sistema"
					Return Nil					
				EndIf
			EndIf
			
		EndIf
		
	If lRet <> .F.
		If cAlias == "SRA"

			Aadd( aCpoCli, {"A1_FILIAL" , xFilial("SA1") 				} )
			Aadd( aCpoCli, {"A1_COD" 	, cCodCli 						} )
			Aadd( aCpoCli, {"A1_LOJA"	, cLojCli						} )
			Aadd( aCpoCli, {"A1_NOME"   , SRA->RA_NOME 		 			} )
			Aadd( aCpoCli, {"A1_NREDUZ" , SRA->RA_NOME  				} )
			Aadd( aCpoCli, {"A1_PESSOA" , "F" 							} )
			Aadd( aCpoCli, {"A1_TIPO"   , "F" 							} )
			Aadd( aCpoCli, {"A1_END"    , Alltrim(SRA->RA_ENDEREC)+" "+Alltrim(SRA->RA_COMPLEM) } )
			Aadd( aCpoCli, {"A1_MUN"    , SRA->RA_MUNICIP 				} )
			Aadd( aCpoCli, {"A1_EST"    , SRA->RA_ESTADO 				} )
			Aadd( aCpoCli, {"A1_BAIRRO" , SRA->RA_BAIRRO 				} )
			Aadd( aCpoCli, {"A1_CEP"    , SRA->RA_CEP 					} )
			Aadd( aCpoCli, {"A1_TEL"    , SRA->RA_TELEFON 				} )
			Aadd( aCpoCli, {"A1_ENDCOB" , Alltrim(SRA->RA_ENDEREC)+" "+Alltrim(SRA->RA_COMPLEM) } )
			Aadd( aCpoCli, {"A1_CGC"    , SRA->RA_CIC 					} )
			Aadd( aCpoCli, {"A1_EMAIL"  , SRA->RA_EMAIL 				} )
			Aadd( aCpoCli, {"A1_RG"     , SRA->RA_RG 					} )
			Aadd( aCpoCli, {"A1_DTNASC" , SRA->RA_NASC 					} )
			Aadd( aCpoCli, {"A1_BAIRROC", SRA->RA_BAIRRO 				} )
			Aadd( aCpoCli, {"A1_CEPC"   , SRA->RA_CEP 					} )
			Aadd( aCpoCli, {"A1_MUNC"   , SRA->RA_MUNICIP 				} )
			Aadd( aCpoCli, {"A1_ESTC"   , SRA->RA_ESTADO 				} )

			DbSelectArea("SA1")
			DbSetOrder(1) // A1_FILIAL+A1_COD+A1_LOJA
			RecLock("SA1", nOpc == 3 )
			For nInd := 1 To Len(aCpoCli)
				Replace &(aCpoCli[nInd,1]) With aCpoCli[nInd,2]
			Next
			SA1->(MsUnlock())
	
			While (GetSx8Len() > nSaveSx8)
				ConfirmSx8()
			End

		EndIf
		
		//Se for inclusใo gerar um c๓digo para o usuแrio do acervo
		If nOpc == 3
			cCodUsu  := GetSxeNum("JMO","JMO_CODUSU")
			cCodPor  := GetSxeNum("AI3","AI3_CODUSU")
		EndIf	

		If cAlias == "JA2"		

			Aadd( aCpoUsu, {"JMO_FILIAL",xFilial("JMO")  				} )
			Aadd( aCpoUsu, {"JMO_CODUSU",cCodUsu		   				} )
			Aadd( aCpoUsu, {"JMO_TPUSR"	,cTipAlu	   					} )
			Aadd( aCpoUsu, {"JMO_STATUS","1"			   				} )
			Aadd( aCpoUsu, {"JMO_CLIENT",cCodCli		 				} )
			Aadd( aCpoUsu, {"JMO_LOJA"  ,cLojCli		   				} )
			Aadd( aCpoUsu, {"JMO_NUMRA" ,JA2->JA2_NUMRA  				} )
			Aadd( aCpoUsu, {"JMO_MAT"  	,Space(TamSx3("JMO_MAT")[1]) 	} )
			Aadd( aCpoUsu, {"JMO_CODPOR",cCodPor 						} )			

			If nOpc == 3
				Aadd( aCpoPor, {"AI3_FILIAL",xFilial("AI3")  				} )
				Aadd( aCpoPor, {"AI3_CODUSU",cCodPor		   				} )
				Aadd( aCpoPor, {"AI3_LOGIN"	,JA2->JA2_NUMRA					} )
				Aadd( aCpoPor, {"AI3_PSW"	,JA2->JA2_WPSS   				} )
				Aadd( aCpoPor, {"AI3_NOME"	,JA2->JA2_NOME	 				} )
				Aadd( aCpoPor, {"AI3_ADMIN" ,"2"			   				} )
			EndIf	
			
		ElseIf cAlias == "SRA"		

			Aadd( aCpoUsu, {"JMO_FILIAL",xFilial("JMO")  				} )
			Aadd( aCpoUsu, {"JMO_CODUSU",cCodUsu		   				} )
			Aadd( aCpoUsu, {"JMO_TPUSR"	,cTipFun		   				} )
			Aadd( aCpoUsu, {"JMO_CLIENT",cCodCli	     				} )
			Aadd( aCpoUsu, {"JMO_LOJA"  ,cLojCli	    				} )
			Aadd( aCpoUsu, {"JMO_NUMRA" ,Space(TamSx3("JMO_NUMRA")[1])	} )
			Aadd( aCpoUsu, {"JMO_MAT" 	,SRA->RA_MAT     				} )
			Aadd( aCpoUsu, {"JMO_CODPOR",cCodPor 						} )

			If SRA->RA_SITFOLH  $ "D"
				Aadd( aCpoUsu, {"JMO_STATUS","2" 						} )
				Aadd( aCpoUsu, {"JMO_DTBLOQ",dDtBloq 					} )
			ElseIf SRA->RA_SITFOLH  $ " "
				Aadd( aCpoUsu, {"JMO_STATUS","1" 						} )
				Aadd( aCpoUsu, {"JMO_DTBLOQ",CtoD("  /  /  ")			} )
			EndIf

			If nOpc == 3
				Aadd( aCpoPor, {"AI3_FILIAL",xFilial("AI3")  				} )
				Aadd( aCpoPor, {"AI3_CODUSU",cCodPor		   				} )
				Aadd( aCpoPor, {"AI3_LOGIN"	,SRA->RA_MAT					} )
				Aadd( aCpoPor, {"AI3_PSW"	,SRA->RA_SENHA   				} )
				Aadd( aCpoPor, {"AI3_NOME"	,SRA->RA_NOME	 				} )
				Aadd( aCpoPor, {"AI3_ADMIN" ,"2"			   				} )
			EndIf				

		EndIf
	
		DbSelectArea("JMO")
		DbSetOrder(1) //JMO_FILIAL+JMO_CLIENT+JMO_LOJA
		RecLock( "JMO" , nOpc == 3 )
		For nInd := 1 To Len(aCpoUsu)
			Replace &(aCpoUsu[nInd,1]) With aCpoUsu[nInd,2]
		Next
		JMO->(MsUnlock())
		While (GetSx8Len() > nSaveSx8)
			ConfirmSx8()
		End
    EndIf
		If nOpc == 3 		
			//Somente na incluso salvo os dados fo portal, pois o usuario pode ter alterado sua senha
			DbSelectArea("AI3")
			DbSetOrder(1) //AI3_FILIAL+AI3_CODUSU
			RecLock( "AI3" , .T. )
			For nInd := 1 To Len(aCpoPor)
				Replace &(aCpoPor[nInd,1]) With aCpoPor[nInd,2]
			Next
			AI3->(MsUnlock())
			While (GetSx8Len() > nSaveSx8)
				ConfirmSx8()
			End
			
			//Se o WB do Gestใo de Acervos jแ estiver configurado o mesmo serแ habilitado
			DbSelectArea("AI7")
			DbSetOrder(1) //AI7_FILIAL+AI7_WEBSRV
			If DbSeek( xFilial("AI7") + "SIGAGAC" )
				DbSelectArea("AI6")
				RecLock( "AI6" , .T. )
				Replace AI6_FILIAL With xFilial("AI6")
				Replace AI6_CODUSU With cCodPor
				Replace AI6_WEBSRV With "SIGAGAC"
				AI6->(MsUnlock())
			EndIf
		EndIf	
		
	End Transaction

//Se for exclusใo
ElseIf nOpc == 5

	//Posicionar todas as tabelas relacionadas com o usuแrio do acervo
	If cAlias == "JA2"
		DbSelectArea("JMO")
		DbSetOrder(3)
		If DbSeek(xFilial("JMO")+JA2->JA2_NUMRA)
			cCodUsu := JMO->JMO_CODUSU
			cCodCli	:= JMO->JMO_CLIENT
			cLojCli	:= JMO->JMO_LOJA
		EndIf
	ElseIf cAlias == "SRA"
		DbSelectArea("JMO")
		DbSetOrder(4)
		If DbSeek(xFilial("JMO")+SRA->RA_MAT)
			cCodUsu := JMO->JMO_CODUSU
			cCodCli	:= JMO->JMO_CLIENT
			cLojCli	:= JMO->JMO_LOJA
		EndIf
	EndIf

	If !Empty(cCodCli)

		If !Gaca040_10(cCodCli,cLojCli)

			DbSelectArea("JMO")
			DbSetOrder(1) //JMO_FILIAL+JMO_CLIENT+JMO_LOJA
			If DbSeek( xFilial("JMO") + cCodCli + cLojCli )
				If cAlias == "JA2"
					MsgInfo(STR0011,STR0013) //"Como este aluno nใo pode ser excluso do Acervo terแ seu tipo alterado."###"Aten็ใo"
					RecLock( "JMO" , .F. )
					Replace JMO->JMO_NUMRA 	With Space(TamSx3("JMO->JMO_NUMRA")[1])
					Replace JMO->JMO_TPUSR 	With cTipExt
					JMO->(MsUnlock())
				ElseIf cAlias == "SRA"
					MsgInfo(STR0012,STR0013) //"Como este funcionแrio nใo pode ser excluso do Acervo terแ seu tipo alterado."###"Aten็ใo"
					RecLock( "JMO" , .F. )
					Replace JMO->JMO_MAT 	With Space(TamSx3("JMO->JMO_MAT")[1])
					Replace JMO->JMO_TPUSR 	With cTipExt
					JMO->(MsUnlock())
				EndIf	
			EndIf

		Else
		
			Begin Transaction

				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณLimpo os campos devido a integridade referencial             ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				DbSelectArea("JMO")
				DbSetOrder(1) //JMO_FILIAL+JMO_CLIENT+JMO_LOJA
				If DbSeek( xFilial("JMO") + cCodCli + cLojCli )

					//Vou salvar o c๓digo utilizado para login no Portal
					cCodPor := JMO->JMO_CODPOR
					
					RecLock( "JMO", .F. )
					JMO->JMO_CLIENT	:= Space(06)
					JMO->JMO_LOJA	:= Space(02)
					JMO->JMO_NUMRA  := Space(15)
					JMO->JMO_MAT 	:= Space(06)
					JMO->JMO_CODPOR := Space(06)
					MsUnlock()
					(JMO->(FkCommit()))

					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณ Faz a exclusao dos dados do portal                                      ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					DbSelectArea("AI3")
					DbSetOrder(1)
					If DbSeek(xFilial("AI3")+cCodPor)
						RecLock("AI3",.F.)
						DbDelete()
						MsUnlock()
					EndIf

					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณ Faz a exclusao do cliente                                               ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					DbSelectArea("SA1")
					DbSetOrder(1)
					If DbSeek(xFilial("SA1")+cCodCli+cLojCli)
						RecLock("SA1",.F.)
						DbDelete()
						MsUnlock()
					EndIf

					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณ Faz a exclusao do usuแrio do Acervo                                     ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					DbSelectArea("JMO")
					RecLock( "JMO", .F. )
					DbDelete()
					MsUnlock()
				EndIf	

			End Transaction

		EndIf	

	EndIf

EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Restaura o Ponteiro do Mouse 											 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorArrow()

RestArea(aArea)

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGacFun005 บAutor  ณAndre Veiga         บ Data ณ  19/02/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz o filtro no JM0 (Cad.Publicacoes) e verifica se existe  บฑฑ
ฑฑบ          ณalgum registro                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณUtilizada nas rotinas de cadastro para validar a exclusao deบฑฑ
ฑฑบ          ณregistros.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณlExp1 := GacFun005( cExp1 )                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametro ณcExp1 - Filtro do JM0                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณlExp1 - Retorna True se houver pelo menos um registro na    บฑฑ
ฑฑบ          ณ        base.                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GacFun005( cFiltro, cAlias )
Local lRet			:= .T.
Local cIndex	 	:= CriaTrab(Nil,.F.)
Local cKey	 		:= IndexKey()

Default cAlias 		:= "JM0"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Seleciona o JM0 e cria os indices                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea( cAlias )
dbSetorder( 1 )		
cIndex	 	:= CriaTrab(Nil,.F.)
cKey	 	:= IndexKey()

IndRegua( cAlias, cIndex, cKey,, cFiltro, STR0001) //"Selecionando registros..."
dbGoTop()
If !Eof()
	lRet := .F.
Else
	lRet := .T.
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Deleta Arquivo Temporario e Restaura os Indices Ativos     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea( cAlias )
DbClearFilter()
//Set Filter To
RetIndex( cAlias )
dbSetOrder( 1 )
If File(cIndex+OrdBagExt())
	Ferase(cIndex+OrdBagExt())
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGacFun006 บAutora ณSolange Zanardi     บ Data ณ  28/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a verifica็ใo da tabela dos tipos de publica็๕es     บฑฑ
ฑฑบ          ณmuito utilizado para facilitar a implanta็ใo.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GacFun006()
Local aArea		:= GetArea()
Local aDados	:= {}
Local nx		:= 0

//Carregando as informa็๕es mํnimas necessแrias para o cadastro de tipos de publica็๕es
Aadd(aDados,{"JM3",STR0004,"1","2"}) //"Livros"
Aadd(aDados,{"JM4",STR0005,"1","2"}) //"Periodicos"
Aadd(aDados,{"JM5",STR0006,"1","3"}) //"Trabalhos Cientํficos"

//Gravar os dados na Tabela JM2
For nX := 1 To Len(aDados)

	JM2->(DbSetOrder(1))	//JM2_FILIAL+JM2_ALIAS
	If JM2->(!DbSeek(xFilial("JM2")+aDados[nX][1]))
		RecLock("JM2",.T.)
		JM2->JM2_FILIAL := xFilial("JM2")
		JM2->JM2_ALIAS  := aDados[nX][1]
		JM2->JM2_DESCRI	:= aDados[nX][2]
		JM2->JM2_CHAVE	:= aDados[nX][3]
		JM2->JM2_CHPUBL	:= aDados[nX][4]
		JM2->(MsUnLock())
	Else
		RecLock("JM2",.F.)
		JM2->JM2_CHAVE	:= aDados[nX][3]
		JM2->JM2_CHPUBL	:= aDados[nX][4]
		JM2->(MsUnLock())
	EndIf

Next nX
   
RestArea(aArea)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSX  บAutora ณSolange Zanardi     บ Data ณ 22/05/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se existe o novo indice na tabela JMH              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบUso       ณGACXFUN                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX()
Local aArea		:= GetArea()		//Armazena a area de trabalho atual para restauraca
Local cReserv   := ""				//Armazena conteudo do X3_RESERV
Local cUsado    := ""				//Armazena conteudo do X3_USADO
Local lAcativo	:= GetMv("MV_ACATIVO")
Local aCposSXG1	:= { "JMM_NUMTIT" } 
LOcal nInd		:= 0
Local nTam		:= 6
Local nDec		:= 2
CursorWait()

SIX->( dbSetOrder( 1 ) )
If !SIX->( dbSeek( "JMH3" ) )
	RecLock("SIX",.T.)	
    SIX->INDICE 	:= "JMH"
    SIX->ORDEM		:= "3"
    SIX->CHAVE  	:= "JMH_FILIAL+JMH_CLASS"
    SIX->DESCRICAO 	:= "Classificacao"
    SIX->PROPRI		:= "S"
    SIX->SHOWPESQ	:= "S"
	SIX->(MsUnlock())
	//Verificando o nome do arquivo 
	SX2->( dbSetOrder( 1 ) )
	If SX2->( dbSeek( "JMH" ) )	 
		//Fechando a tabela para criar o indice
		dbSelectArea("JMH")
		dbCloseArea()
		//Reabrir o arquivo para criar o novo indice
		CheckFile("JMH",SX2->X2_ARQUIVO)
	EndIf	
EndIf

SX3->( DbSetOrder(2) )
If SX3->(DbSeek("JMH_DESCRI"))                
  	cUsado  := SX3->X3_USADO            
  	cReserv := SX3->X3_RESERV            
  	If SX3->(DbSeek("JM6_DESCRI"))
	 	If SX3->X3_USADO <> cUsado
	   		RecLock("SX3",.F.)	
	   		SX3->X3_USADO  := cUsado
	   		SX3->( MsUnlock() )
	  	EndIf
	  	If SX3->X3_RESERV <> cReserv
			RecLock("SX3",.F.)
			SX3->X3_RESERV  := cReserv
		 	SX3->( MsUnlock() )
	  	EndIf
   	EndIf 
Endif   
//Criando novo indice devido ao controle de reservas
If !SIX->(dbSeek("JMN7"))
	RecLock("SIX",.T.)
    SIX->INDICE 	:= "JMN"
    SIX->ORDEM		:= "7"
    SIX->CHAVE  	:= "JMN_FILIAL+JMN_PUBLIC+JMN_CLIENT+JMN_LOJA"
    SIX->DESCRICAO 	:= "Cod.Public. + Usuario + Loja"
    SIX->PROPRI		:= "S"
    SIX->SHOWPESQ	:= "S"
	SIX->(MsUnlock())
	//Verificando o nome do arquivo 
	SX2->( dbSetOrder( 1 ) )
	If SX2->( dbSeek( "JMN" ) )	 
		//Fechando a tabela para criar o indice
		dbSelectArea("JMN")
		dbCloseArea()
		//Reabrir o arquivo para criar o novo indice
		CheckFile("JMN",SX2->X2_ARQUIVO)
	EndIf	
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAltera as funcoes existentes no X3_RELACAO e X3_VALID    ณ
//ณdos campos  JMN_TPUSR e JMN_TPDESC (Inicializador Padrao)ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SX3->(dbSetorder(2))
if SX3->(dbSeek("JMN_TPUSR")) .and. alltrim(SX3->X3_VALID) = 'ExistCpo("JMJ",M->JMN_TPUSR)'
	RecLock('SX3',.F.)
	SX3->X3_RELACAO := 'gac100VldUsr(M->JMN_DTLIM,M->JMN_PUBLIC,M->JMN_EXEMPL)'
	SX3->X3_VALID := ''
	SX3->(MsUnlock())	    
EndIf  
                              
SX3->( DbSetOrder(2) )
cUsado  := '€€€€€€€€€€€€€€ '
cReserv := '’A'
If SX3->(DbSeek("JM3_ISBN"))
	If SX3->X3_USADO <> cUsado
		RecLock("SX3",.F.)
		SX3->X3_USADO  := cUsado
		SX3->( MsUnlock() )
	EndIf
	If SX3->X3_RESERV <> cReserv
		RecLock("SX3",.F.)
		SX3->X3_RESERV  := cReserv
		SX3->( MsUnlock() )
	EndIf
EndIf   
                  
cUsado  := '€€€€€€€€€€€€€€ฐ'
cReserv := '’A'
SX3->( DbSetOrder(2) )
If SX3->(DbSeek('JC2_LOGRAD'))
	If SX3->X3_USADO <> cUsado
		RecLock("SX3",.F.)
		SX3->X3_USADO  := cUsado
		SX3->( MsUnlock() )
	EndIf
	If SX3->X3_RESERV <> cReserv
		RecLock("SX3",.F.)
		SX3->X3_RESERV  := cReserv
		SX3->( MsUnlock() )
	EndIf
EndIf    	        
	                  
if SX3->(dbSeek("JMN_TPDESC")) .and. alltrim(SX3->X3_RELACAO) = 'If(!Empty(M->JMN_TPUSR),Posicione("JMJ",1,xFilial("JMJ")+M->JMN_TPUSR,"JMJ->JMJ_DESCRI"),"")'
	RecLock('SX3',.F.)
	SX3->X3_RELACAO := 'gac100VlDesUs(M->JMN_DTLIM,M->JMN_PUBLIC,M->JMN_EXEMPL)'
	SX3->X3_VALID := ''
	SX3->(MsUnlock())	    
EndIf
RestArea(aArea)

CursorArrow()
/*BEGINDOC
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAltera validacao do campo JM2_ALIAS , caso a mesma nao seja padraoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ENDDOC*/

cValid := 'ExistCpo("SX2").And.ExistChav("JM2",M->JM2_ALIAS).And.FreeForUse("JM2",M->JM2_ALIAS)' 

SX3->(DbSetOrder(2))
If SX3->(Dbseek("JM2_ALIAS"))
	if	cValid <> SX3->X3_VALID
		Reclock('SX3',.F.)
		SX3->X3_VALID := cValid
		SX3->(MsUnlock())
	EndIf
	
Endif

SX3->(dbSetOrder(2))
IF SX3->(dbSeek("JM0_TPDESC")) 
 	//caracteristica: permite alterar tamanho
    cReserv  := SX3->X3_RESERV
ENDIF
IF SX3->(dbSeek("JM0_CLASS"))
	If Alltrim(SX3->X3_RESERV) <> Alltrim(cReserv)
		Reclock("SX3",.F.) 
		SX3->X3_RESERV := cReserv
		SX3->( MsUnlock() )         
	EndIf
EndIf
IF SX3->(dbSeek("JMH_CLASS")) 
	If Alltrim(SX3->X3_RESERV) <> Alltrim(cReserv)
		Reclock("SX3",.F.) 
		SX3->X3_RESERV := cReserv
		SX3->( MsUnlock() )
	EndIf
EndIf


SX3->(dbSetOrder(2))
IF SX3->(dbSeek("JA3_DESLOC"))
	
	If !lAcativo
		Reclock("SX3",.F.)
		SX3->X3_USADO := "€€€€€€€€€€€€€€"
		SX3->( MsUnlock() )
	Else
		Reclock("SX3",.F.)
		SX3->X3_USADO := "€€€€€€€€€€€€€€€"
		SX3->( MsUnlock() )
		
	EndIF
ENDIF

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInclusใo dos campos titulos no grupo 18              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

SX3->( dbSetOrder(2) )
For nInd := 1 to len( aCposSXG1 )
	if SX3->( dbSeek( aCposSXG1[nInd] ) )
		If SX3->X3_GRPSXG <> "018"
			RecLock( "SX3", .F. )
			SX3->X3_GRPSXG	:= "018"
			SX3->( msUnlock() ) 
		Endif
	endif
next nInd
 
               
//Altera a consulta padrao e validacao para os campos JMM_CLIENT e JMN_CLIENT
if SX3->( dbSeek( "JMM_CLIENT" ) ) .and. (SX3->X3_F3 <> "SA1GAC" .or. Alltrim(SX3->X3_VALID) <> 'ExistCpo("SA1",M->JMM_CLIENT) .and. GAC180Fil(M->JMM_CLIENT, M->JMM_LOJA)' )
	RecLock("SX3",.F.)
	SX3->X3_F3  := "SA1GAC"
	SX3->X3_VALID := 'ExistCpo("SA1",M->JMM_CLIENT) .and. GAC180Fil(M->JMM_CLIENT, M->JMM_LOJA)'
	SX3->(MsUnlock())
endif	

if SX3->( dbSeek( "JMN_CLIENT" ) ) .and. (SX3->X3_F3 <> "SA1GAC" .or. Alltrim(SX3->X3_VALID) <> 'ExistCpo("SA1",M->JMN_CLIENT) .and. GAC180Fil(M->JMN_CLIENT, M->JMN_LOJA)' )
	RecLock("SX3",.F.)
	SX3->X3_F3  := "SA1GAC" 
	SX3->X3_VALID := 'ExistCpo("SA1",M->JMN_CLIENT) .and. GAC180Fil(M->JMN_CLIENT, M->JMN_LOJA)'	
	SX3->(MsUnlock())
endif	
//Altera a validacao para os campos JMM_LOJA e JMN_LOA
if SX3->( dbSeek( "JMM_LOJA" ) ) .and. Alltrim(SX3->X3_VALID) <> 'GEExistCpo("SA1",M->JMM_CLIENT+M->JMM_LOJA) .and. GAC180Fil(M->JMM_CLIENT, M->JMM_LOJA)'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'GEExistCpo("SA1",M->JMM_CLIENT+M->JMM_LOJA) .and. GAC180Fil(M->JMM_CLIENT, M->JMM_LOJA)'
	SX3->(MsUnlock())
endif	

if SX3->( dbSeek( "JMN_LOJA" ) ) .and. Alltrim(SX3->X3_VALID) <> 'GEExistCpo("SA1",M->JMN_CLIENT+M->JMN_LOJA) .and. GAC180Fil(M->JMN_CLIENT, M->JMN_LOJA)'	
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'GEExistCpo("SA1",M->JMN_CLIENT+M->JMN_LOJA) .and. GAC180Fil(M->JMN_CLIENT, M->JMN_LOJA)'	
	SX3->(MsUnlock())
endif

DbSelectArea("SXB")
SXB->( DbSetOrder(1) ) //XB_ALIAS + XB_TIPO 
If SXB->(DBSeek("JM10016"))  	
	If ALLTRIM(SXB->XB_CONTEM) != 'If(AllTrim(Upper(FunName())) == "GACA100", .T., &("JM1->JM1_LOCACE = GACXGETLOC()")) .AND. FILJM1()'	
		RECLOCK("SXB",.F.)
		SXB->XB_CONTEM := 'If(AllTrim(Upper(FunName())) == "GACA100", .T., &("JM1->JM1_LOCACE = GACXGETLOC()")) .AND. FILJM1()'	
		SXB->(MsUnlock())
	Endif
Endif  
//cria a consulta nova SA1GAC, pois a SA1001 estava sendo utilizada pelo SIGAFAT
If SXB->(!DBSeek("SA1GAC"))
   //Cabe็alho
  	RecLock("SXB", .T.)
   	SXB->XB_ALIAS 	:= "SA1GAC"
	SXB->XB_TIPO	:= "1"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "DB" 
	SXB->XB_DESCRI	:= "GAC/Cliente"
	SXB->XB_CONTEM	:= "SA1"    
    SXB->(MsUnlock())
   //Fim Cabe็alho
   //Inicio dos Indices de Pesquisa
  	RecLock("SXB", .T.)
   	SXB->XB_ALIAS 	:= "SA1GAC"
	SXB->XB_TIPO	:= "2"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "02" 
	SXB->XB_DESCRI	:= "Nome + Loja"
	SXB->XB_CONTEM	:= ""    
    SXB->(MsUnlock())

  	RecLock("SXB", .T.)
   	SXB->XB_ALIAS 	:= "SA1GAC"
	SXB->XB_TIPO	:= "2"
	SXB->XB_SEQ		:= "02"
	SXB->XB_COLUNA	:= "01" 
	SXB->XB_DESCRI	:= "Codigo + Loja"
	SXB->XB_CONTEM	:= ""    
    SXB->(MsUnlock())

  	RecLock("SXB", .T.)
   	SXB->XB_ALIAS 	:= "SA1GAC"
	SXB->XB_TIPO	:= "2"
	SXB->XB_SEQ		:= "03"
	SXB->XB_COLUNA	:= "03" 
	SXB->XB_DESCRI	:= "Cnpj/Cpf"
	SXB->XB_CONTEM	:= ""    
    SXB->(MsUnlock())
   //Fim dos Indices de Pesquisa


   //Inicio detalhes de Pesquisa
    //Indice 1
  	RecLock("SXB", .T.)
   	SXB->XB_ALIAS 	:= "SA1GAC"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "01" 
	SXB->XB_DESCRI	:= "Nome"
	SXB->XB_CONTEM	:= "SA1->A1_NOME"    
    SXB->(MsUnlock())

  	RecLock("SXB", .T.)
   	SXB->XB_ALIAS 	:= "SA1GAC"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "02" 
	SXB->XB_DESCRI	:= "Codigo"
	SXB->XB_CONTEM	:= "SA1->A1_COD"    
    SXB->(MsUnlock())

  	RecLock("SXB", .T.)
   	SXB->XB_ALIAS 	:= "SA1GAC"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "03" 
	SXB->XB_DESCRI	:= "Loja"
	SXB->XB_CONTEM	:= "SA1->A1_LOJA"    
    SXB->(MsUnlock())
    //Fim Indice 1
                     
    //Indice 2
  	RecLock("SXB", .T.)
   	SXB->XB_ALIAS 	:= "SA1GAC"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "02"
	SXB->XB_COLUNA	:= "01" 
	SXB->XB_DESCRI	:= "Codigo"
	SXB->XB_CONTEM	:= "SA1->A1_COD"    
    SXB->(MsUnlock())

  	RecLock("SXB", .T.)
   	SXB->XB_ALIAS 	:= "SA1GAC"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "02"
	SXB->XB_COLUNA	:= "02" 
	SXB->XB_DESCRI	:= "Loja"
	SXB->XB_CONTEM	:= "SA1->A1_LOJA"    
    SXB->(MsUnlock())

  	RecLock("SXB", .T.)
   	SXB->XB_ALIAS 	:= "SA1GAC"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "02"
	SXB->XB_COLUNA	:= "03" 
	SXB->XB_DESCRI	:= "Nome"
	SXB->XB_CONTEM	:= "SA1->A1_NOME"    
    SXB->(MsUnlock())
   //Fim Indice 2
   
   //Indice 3
  	RecLock("SXB", .T.)
   	SXB->XB_ALIAS 	:= "SA1GAC"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "03"
	SXB->XB_COLUNA	:= "01" 
	SXB->XB_DESCRI	:= "CNPJ/CPF"
	SXB->XB_CONTEM	:= "SA1->A1_CGC"    
    SXB->(MsUnlock())

  	RecLock("SXB", .T.)
   	SXB->XB_ALIAS 	:= "SA1GAC"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "03"
	SXB->XB_COLUNA	:= "02" 
	SXB->XB_DESCRI	:= "Codigo"
	SXB->XB_CONTEM	:= "SA1->A1_COD"    
    SXB->(MsUnlock())

  	RecLock("SXB", .T.)
   	SXB->XB_ALIAS 	:= "SA1GAC"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "03"
	SXB->XB_COLUNA	:= "03" 
	SXB->XB_DESCRI	:= "Loja"
	SXB->XB_CONTEM	:= "SA1->A1_LOJA"    
    SXB->(MsUnlock())

  	RecLock("SXB", .T.)
   	SXB->XB_ALIAS 	:= "SA1GAC"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "03"
	SXB->XB_COLUNA	:= "04" 
	SXB->XB_DESCRI	:= "Nome"
	SXB->XB_CONTEM	:= "SA1->A1_NOME"    
    SXB->(MsUnlock())
   //Fim Indice 3
   
    //Inicio Retorno
  	RecLock("SXB", .T.)
   	SXB->XB_ALIAS 	:= "SA1GAC"
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= " " 
	SXB->XB_DESCRI	:= " "
	SXB->XB_CONTEM	:= "SA1->A1_COD"    
    SXB->(MsUnlock())

  	RecLock("SXB", .T.)
   	SXB->XB_ALIAS 	:= "SA1GAC"
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "02"
	SXB->XB_COLUNA	:= " " 
	SXB->XB_DESCRI	:= " "
	SXB->XB_CONTEM	:= "SA1->A1_LOJA"    
    SXB->(MsUnlock())
	//Fim Retorno 
	  
EndIf

//corrige o tamanho do campo da JMM_NUMTIT seja igual a E1_NUM

SX3->(DbSetOrder(2))
If SX3->( DbSeek( padr("E1_NUM",10) )) 
	nTam := SX3->X3_TAMANHO
	nDec := SX3->X3_DECIMAL 
	cPic := SX3->X3_PICTURE 
EndIf	
If SX3->(DbSeek("JMM_NUMTIT")) .and. (nTam <> SX3->X3_TAMANHO .or. nDec <> SX3->X3_DECIMAL )
	
	RECLOCK("SX3" , .F.)
	SX3->X3_TAMANHO	:= nTam
	SX3->X3_DECIMAL	:= nDec 
	SX3->X3_PICTURE	:= cPic
	SX3->(MsUnlock())
	
	if SELECT("JMM") > 0
		JMM->(dbCloseArea())
	endif

	X31UpdTable("JMM")
	dbSelectArea("JMM")	
	
Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGACVFLoc  บAutor  ณ Itamar Oliveira    บ Data ณ 21/10/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFiltro para a consulta padrao JA3001 					      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GACVFLoc()
Local _aArea := GetArea(), _cQuery := "", _cString := ""

	_cQuery := "Select JA3.JA3_CODLOC "
	_cQuery += "From " + RetSQLName("JMT") + " JMT, "
	_cQuery += RetSQLName("JA3") + " JA3 "
	_cQuery += "Where JMT.D_E_L_E_T_ = '' And "
	_cQuery += "JMT.JMT_CODLOC = JA3.JA3_CODLOC And "
	_cQuery += "JMT.JMT_FILIAL = '" + xFilial("JMT") + "' And "
	_cQuery += "JA3.JA3_FILIAL = '" + xFilial("JA3") + "' And "
	_cQuery += "JMT.JMT_CODUSR = '" + __cUserID + "' And "
	_cQuery += "JA3.JA3_ACERVO IN ('1','3')"
	
	_cQuery := ChangeQuery( _cQuery )
	dbUseArea(.T., "TopConn", TCGenQry(,,_cQuery), "TMPGAC", .F., .F. )

	DbGoTop()
	Do While !EOF() //Carrega todos os locais que o usuario tem acesso dentro da string
		_cString += JA3_CODLOC + "|"
		DbSKip()
	EndDo
	
	TMPGAC->(DbCloseArea())

RestArea(_aArea)

Return _cString

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGACVLocal บAutor  ณ Itamar Oliveira    บ Data ณ 21/10/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se o local do exemplar selecionado eh o mesmo do   บฑฑ
ฑฑบ          ณUsuario                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GACVLocal(cExemplar)
Local cCodLocEx 	:= Space(06)
Local cDescExemp	:= Space(30)
Local _aArea 		:= GetArea()
Local _cMens 		:= ""
Local lValida 		:= .F.
Local lPonto 		:= .F.
Local lRet			:= .T.
Local cRetorno							 //Retorno da funcao, que podera ser logico ou caracter
Local lTipRet		:= Empty(cExemplar) //A funcao pode ser acionada de um Valid (cExemplar = Vazio) ou por gatilho

Default	cExemplar	:= M->JMN_EXEMPL

If ExistBlock("GRESLOC")
	lPonto := .T.
	lValida := ExecBlock( "GRESLOC",.F.,.F., { cExemplar } )
	lRet := lValida
EndIf

//Procura codigo e descricao do Local
DbSelectArea("JM1")
JM1->(DbSetOrder(1))
If JM1->(DbSeek(xFilial() + cExemplar ))
	cCodLocEx := JM1->JM1_LOCACE
	DbSelectArea("JA3")
	JA3->(DbSetOrder(1))
	If JA3->(DbSeek(xFilial() + cCodLocEx)) //Procura codigo do exemplar selecionado para retornar a descricao
		cDescExemp := JA3->JA3_DESLOC
	EndIf
EndIf

//Se nao tem o ponto de entrada, executa a pergunta
If !lPonto
	If GacxGetLoc() = Nil
		GACA220()
	EndIf
	If JA3->(DbSeek(xFilial() + GacxGetLoc()/*cLocalLog*/)) //Procura codigo do usuario logado para retornar a descricao
		cDescLogado := JA3->JA3_DESLOC
	EndIf
	
	If cCodLocEx != GacxGetLoc() //cLocalLog			
		_cMens := "O local do exemplar selecionado ้ diferente do local em opera็ใo." + Chr(10)
		_cMens += "Local Usuแrio Logado: " + AllTrim(cDescLogado) + Chr(10)
		_cMens += "Local Exemplar Selec: " + cDescExemp + Chr(10) + Chr(10)
		_cMens += "Confirma mesmo assim?"
		If ! MsgYesNo(_cMens)
			lRet := .F.
			cCodLocEx := ""
			cDescExemp := ""
		EndIf
	EndIf
EndIf

//Atualiza a descri็ใo do local na acols se nao tem o ponto de entrada ou se o ponto retornou TRUE
If !lPonto .Or. lValida
	aCols[n][6] := cCodLocEx
	aCols[n][7] := cDescExemp
EndIf

RestArea(_aArea)
cRetorno := Iif(lTipRet,lRet,cCodLocEx)

Return cRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGACCodLoc บAutor  ณ Itamar Oliveira    บ Data ณ 04/11/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o codigo do local do exemplar selecionado           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GACCodLoc(cExemplar)
Local cCodLocal := POSICIONE("JA3",1,XFILIAL("JA3")+ POSICIONE("JM1",1,XFILIAL("JM1")+cExemplar,"JM1->JM1_LOCACE") ,"JA3->JA3_CODLOC")
//Nao foi possivel colocar diretamente no gatilho devido ao tamanho do campo da regra do gatilho nao 
//suportar a string completa
Return cCodLocal

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGACDesLoc บAutor  ณ Itamar Oliveira    บ Data ณ 04/11/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna a descricao do local do exemplar selecionado        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GACDesLoc(cExemplar)
Local cDesLocal := POSICIONE("JA3",1,XFILIAL("JA3")+ POSICIONE("JM1",1,XFILIAL("JM1")+cExemplar,"JM1->JM1_LOCACE") ,"JA3->JA3_DESLOC")
//Nao foi possivel colocar diretamente no gatilho devido ao tamanho do campo da regra do gatilho nao 
//suportar a string completa
Return cDesLocal

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGacxSetLocบAutor  ณ Itamar Oliveira    บ Data ณ 08/11/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSeta o valor do local logado pelo usuario			          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GacxSetLoc(cValor)
	If cValor <> Nil
		If FindFunction("SetThreadValue")
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณSomente na interface MDI preciso salvar as variaveis estaticas com os novos comandos pois a cada entrada de   |
			//|menu o sistema abria a tela de selecao de segmentos por perder tais variaveis de memoria                      |
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			SetThreadValue ( "cLocalLog" , cValor )
		EndIf
    	cLocalLog := cValor
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGacxGetLocบAutor  ณ Itamar Oliveira    บ Data ณ 08/11/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o local logado pelo usuario			          	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GacxGetLoc()
	If FindFunction("GetThreadValue") .And. GetThreadValue("cLocalLog") <> NIL
		cLocalLog := GetThreadValue("cLocalLog")
	EndIf
	If AllTrim(cLocalLog) == ""
		cLocalLog := Nil
	EndIf
Return(cLocalLog)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAPack     บAutor  ณNorbert/Ernani      บ Data ณ  03/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRemove os itens nao selecionados do array(aCols ou nao)     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaPar1 - Array a ser tratado pela rotina                     บฑฑ
ฑฑบ          ณlPar1 - Logico que indica se o array tem a estrutura de um  บฑฑ
ฑฑบ          ณ        aCols.                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGenerico                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GACAPack(_aArray, _laCols)
Local _nCont      :=    0
Local _aRet       :=    {}

_laCols := IIf( _laCols == NIL, .F., _laCols)
If _laCols
      // aPack para aCols
      For _nCont := 1 to Len(_aArray)
            //Se a linha nao foi deletada
            If !ATail(_aArray[_nCont])
                  aAdd(_aRet,_aArray[_nCont])
            EndIf
      Next _nCont
Else
      // aPack para qualquer Array
      For _nCont := 1 to Len(_aArray)
            //Se o elemento nao foi deletado
            If _aArray[_nCont] <> NIL
                  If ValType(_aArray[_nCont]) == "A"
                        _aArray[_nCont] := GACaPack(_aArray[_nCont])
                        If !Empty(_aArray[_nCont])
                             aAdd(_aRet,_aArray[_nCont])
                        EndIf
                  Else
                        aAdd(_aRet,_aArray[_nCont])
                  EndIf
            EndIf
      Next _nCont
EndIf
Return _aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณGacIdUsuAc ณAutora ณ Solange Zanardi      ณ Data ณ 17/12/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Valida a existencia do usuario do acervo atraves do tipo   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAGAC                                                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAnalista  ณ Data/Bops/Ver ณManutencao Efetuada                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤยฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ        ณ      ณ                                            ณฑฑ
ฑฑณ          ณ        ณ      ณ                                            ณฑฑ
ฑฑณ          ณ        ณ      ณ                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function GacIdUsuAc(cTipo,cCodigo,cOperacao)
Local aArea			:= GetArea()
Local lRet  		:= .T.
Local cAlu	  		:= Alltrim(Upper(GetMv("MV_GACTALU")))
Local cFun   		:= Alltrim(Upper(GetMv("MV_GACTPRO")))

Default cOperacao 	:= "R" 	//"R"eserva - "A"tendimento

If !Empty(cTipo) .And. !Empty(cCodigo) 

	DbSelectArea("JMO")
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe for aluno vou buscar pelo RAณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If cTipo == cAlu
		DbSetOrder(3) //JMO_FILIAL+JMO_NUMRA
		cCodigo := SubStr(cCodigo,1,TamSx3("JMO_NUMRA")[1])
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe for aluno vou buscar pela Matricula de Funcionarioณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ElseIf cTipo == cFun                    
		DbSetOrder(4) //JMO_FILIAL+JMO_MAT
		cCodigo := SubStr(cCodigo,1,TamSx3("JMO_MAT")[1])
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe for aluno vou buscar pelo Cod. Usuario do Acervo  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Else
		DbSetOrder(2) //JMO_FILIAL+JMO_CODUSU
		cCodigo := SubStr(cCodigo,1,TamSx3("JMO_CODUSU")[1])
	EndIf
	
	lRet := DbSeek(xFilial("JMO")+cCodigo)
	
	If lRet
		If cOperacao == "A"	//Se for reserva deixar os campos preenchidos para a tela
			M->JMM_CLIENT 	:= JMO->JMO_CLIENT
			M->JMM_LOJA	 	:= JMO->JMO_LOJA
			M->JMM_NOME		:= Posicione("SA1",1,xFilial("SA1")+M->JMM_CLIENT+M->JMM_LOJA,"SA1->A1_NOME")
		ElseIf cOperacao == "R"	//Se for atendimento deixar os campos preenchidos para a tela
			M->JMN_CLIENT 	:= JMO->JMO_CLIENT
			M->JMN_LOJA	 	:= JMO->JMO_LOJA
			M->JMN_NOME		:= Posicione("SA1",1,xFilial("SA1")+M->JMN_CLIENT+M->JMN_LOJA,"SA1->A1_NOME")
		EndIf	
	Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณLimpar variแveis de memoria                                                              |
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If cOperacao == "A"	//Se for reserva deixar os campos preenchidos para a tela
			M->JMM_IDENTI 	:= Space(TamSx3("JMM_IDENTI")[1])
			M->JMM_CLIENT 	:= Space(TamSx3("JMM_CLIENT")[1])
			M->JMM_LOJA	 	:= Space(TamSx3("JMM_LOJA")[1]) 
			M->JMM_NOME		:= Space(TamSx3("JMM_NOME")[1]) 
		ElseIf cOperacao == "R"	//Se for atendimento deixar os campos preenchidos para a tela
			M->JMN_IDENTI 	:= Space(TamSx3("JMN_IDENTI")[1])
			M->JMN_CLIENT 	:= Space(TamSx3("JMN_CLIENT")[1])
			M->JMN_LOJA	 	:= Space(TamSx3("JMN_LOJA")[1]) 
			M->JMN_NOME		:= Space(TamSx3("JMN_NOME")[1]) 
		EndIf
		Help("",1,"REGNOIS")
	EndIf
	
EndIf

RestArea(aArea)

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณGacTpUsuAc ณAutora ณ Solange Zanardi      ณ Data ณ 17/12/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Utilizado no gatilho para acertar os dados na tela         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAGAC                                                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAnalista  ณ Data/Bops/Ver ณManutencao Efetuada                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤยฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ        ณ      ณ                                            ณฑฑ
ฑฑณ          ณ        ณ      ณ                                            ณฑฑ
ฑฑณ          ณ        ณ      ณ                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function GacTpUsuAc(cCliente,cLoja,cCampo)

Local aArea			:= GetArea()
Local cRet  		:= ""
Local cTipo			:= ""
Local cID			:= ""
Local cMvGacT       := GetNewPar("MV_GACTEXT",Space(TamSX3("JMN_CLIENT")[1]))
Local cMvGacTALU    := GetNewPar("MV_GACTALU",Space(TamSX3("JMN_CLIENT")[1]))
Local cMvGacTPRO    := GetNewPar("MV_GACTPRO",Space(TamSX3("JMN_CLIENT")[1]))

DbSelectArea("JMO")
DbSetOrder(1) //JMO_FILIAL+JMO_CLIENT+JMO_LOJA
If DbSeek(xFilial("JMO")+cCliente+cLoja)
	If !Empty(JMO->JMO_NUMRA)
		cTipo := Alltrim(if(!Empty(Alltrim(cMvGacTALU)),Upper(cMvGacTALU),""))
		cID	  := JMO->JMO_NUMRA
	ElseIf !Empty(JMO->JMO_MAT)
		cTipo := Alltrim(if(!Empty(Alltrim(cMvGacTPRO)),Upper(cMvGacTPRO),""))
		cID	  := JMO->JMO_MAT
	Else
		cTipo := Alltrim(if(!Empty(Alltrim(cMvGacT)),Upper(cMvGacT),""))
		cID	  := JMO->JMO_CODUSU
	Endif
EndIf

If cCampo $ "JMM_TPUSR|JMN_TPUSR"
	if !Empty(cTipo)
		cRet := If(!Empty(cTipo),cTipo,TamSx3("JMM_TPUSR")[1])
	elseif Empty(cTipo) .and. !Empty(cLoja) 
		Aviso('Cadastro Incompleto','O cliente selecionado nao possui o campo JMO_NUMRA ou JMO_MAT ou o parametro MV_GACTEXT preenchidos. Alimente um dos Campos/Parametro para prosseguir, al้m dos parametros obrigatorios MV_GACTALU e MV_GACTPRO',{'Ok'})
	endif
ElseIf cCampo $ "JMM_TPDESC|JMN_TPDESC"
	if !Empty(cTipo)
		cRet := Posicione("JMJ",1,xFilial("JMJ")+cTipo,"JMJ_DESCRI")	
	elseif Empty(cTipo) .and. !Empty(cLoja)
		Aviso('Cadastro Incompleto','O cliente selecionado nao possui o campo JMO_NUMRA ou JMO_MAT ou o parametro MV_GACTEXT preenchidos. Alimente um dos Campos/Parametro para prosseguir, al้m dos parametros obrigatorios MV_GACTALU e MV_GACTPRO',{'Ok'})
	endif
ElseIf cCampo $ "JMM_IDENTI|JMN_IDENTI"
	cRet := cID
EndIf

RestArea(aArea)

Return(cRet)
            
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGacDiaUtilบAutora ณKaren Honda     บ Data ณ  03/05/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna uma data valida conforme o calendario de dias uteis บฑฑ
ฑฑบ          ณ (SH7) e feriados (SH9) do GAC                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑParametros: 1 ) Data Base												  นฑฑ
ฑฑParametros: 2 ) Quantidade de dias a somar na data					  นฑฑ
ฑฑParametros: 3 ) C๓digo do calendario a ser utilizado					  นฑฑ
ฑฑParametros: 4 ) .T. Calcula dia util baseado no calendario do GAC,      นฑฑ
ฑฑ				  .F. utiliza padrใo DataValida()                         นฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGaca180                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GacDiaUtil( dDtBase, nDias, cCalend,lCalendario )

Local aSemana			:= {}						// Array dos dias da semana
Local aCalendario 		:= {}						// Array com o calendario
Local nX				:= 0						// Controle de loop
Local dX				:= Ctod(Space(8))			// Controle de loop
Local nDiaValid			:= 0    

Default lCalendario		:= .F.						// Considera o calendario     
Default dDtBase			:= dDataBase
Default nDias			:= 0
Default cCalend			:=""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa as variaveis                                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSemana := Array( 7 )
aFill( aSemana, .F. )
    
    
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se existe ao menos 1 calendario cadastrado na SH7ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea('SH7')
SH7->(dbGoTop())
if SH7->(Eof())
 	Aviso(STR0013,STR0014,{'OK'})
 	return(dDataBase)
endif    
    

If lCalendario
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica o calendario                                                   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	SH7->(dbSetOrder( 1 ))	// H7_FILIAL+H7_CODIGO
	If SH7->(dbSeek(xFilial("SH7")+cCalend))
		aCalendario := A690Calend(JML->JML_CODCAL)

		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica se o dia da semana esta ativo. Se tem horario preenchido       ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		For nX := 1 to Len(aCalendario)
			aEval( aCalendario[nX], { |x| If( ValType(x)=="C", aSemana[nX]:=.T., Nil ) } )
		Next nX		
	Endif

	dx:= dDtBase 
	nX :=If(nDias==0,0,1)
	nDiaValid := If(nDias==0,0,1)
	While nDiaValid <= nDias .and. (nx <= getNewPar('MV_GACQDSC',365))

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Considera o dia da semana como dia valido                               ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		dx := dDtBase + nX          	
		nDiaDaSemana := Dow(dX)
		If nDiaDaSemana <> 0 .And. aSemana[nDiaDaSemana]
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Verifica as excecoes do calendario                                      ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			SH9->(dbSetOrder(4))	// H9_FILIAL + H9_TIPO + DTOS(H9_DTINI) + H9_FERRAM
			If ! SH9->(dbSeek(xFilial("SH9")+"E"+Dtos(dX)))
				nDiaValid++
			Endif 
		
		Endif 
		nx++
	EndDo
Else
		dx := DataValida(dDtBase + nDias)
EndIf	

Return dx

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGACWEBENV บAutor  ณCesar A. Bianchi    บ Data ณ  05/02/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao GENERICA de uso dentro do PORTAL SIGAGAC+WEBSERVICES.บฑฑ
ฑฑบ          ณMonta o ambiente conforme as empresas configuradas no WS do บฑฑ
ฑฑบ          ณmp8srv.ini												  บฑฑ
ฑฑบ          ณEsta funcao deve ser chamada sempre que for necessario o de-บฑฑ
ฑฑบ          ณsenvolvimento de funcoes auxiliares para o PORTAL SIGAGAC.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ 1* ExpL - Logico.										  บฑฑ
ฑฑบ          ณ		.T. - "Preparar" ambiente.							  บฑฑ
ฑฑบ          ณ		.F. - "Liberar" ambiente.							  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ .T. Se operacao foi bem-sucedida.						  บฑฑ
ฑฑบ          ณ .F. Em caso de erros.								      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณPORTAL SIGAGAC C/ WEBSERVICES                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function GACWEBENV(lOpen)
Local cEmp 		:= ""
Local cFil 		:= "" 
Local cEmpFil   := "" 
Local cSrvIni 	:= GetAdv97()
Local lRet		:= .F.

Default lOpen 	:= .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica qual operacao deve realizar: Abertura ou Fechamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lOpen

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se o ambiente ainda nao foi montado antesณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if Select('SM0') == 0
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColeta qual a empresa e a filial presente no WS do mp8srv.iniณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cEmpFil := GetPvProfString( "WS_GAC", "PrepareIn", "", cSrvIni )
		cEmp := substr(cEmpFil,1,2)
		cFil := substr(cEmpFil,4,2)
	
		if !Empty(cEmp) .and. !Empty(cFil)
			PREPARE ENVIRONMENT EMPRESA cEmp FILIAL cFil
			lRet := .T.
		else
			lRet := .F.
			conout('Secao WS_GAC nao pode ser localizada no ini de configuracoes.')
		endif
	endif

else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se o ambiente esta montadoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	if Select('SM0') > 0
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณLibera o Environmentณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		RpcClearEnv()
		lRet := .T.
	else
		lRet := .F.
	endif
endif
	
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGacResOk  บAutor  ณCesar A. Bianchi    บ Data ณ  05/02/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se o usuario do portal passado como parametro pode บฑฑ
ฑฑบ          ณrealizar a reserva de mais publicacoes, de acordo com o suasบฑฑ
ฑฑบ          ณregras de emprestimo. 									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณPORTAL SIGAGAC                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function GacResOk(cUserWeb,cTypePubl)
Local cQuery 		:= ""
Local lRet 	 		:= .T.
Local nTotRes		:= 0
Local cIN  		  	:= ""	//Variavel para retirar (;) na utiliza็ใo da query
Local aIn	 		:= {}   //Array para guardar chamada da fun็ใ o aBIToken 
Local cSeparador 	:= ";"      
                                        
Default cUserWeb 	:= ""

If ( rAt( cSeparador, cTypePubl ) == Len( cTypePubl ) ) 
	cTypePubl := SubStr ( cTypePubl, 1, Len( cTypePubl ) -1 )     
EndIf

aIn := aBIToken(cTypePubl, cSeparador, .F.)
cIN := cBIStr( cBIConcatWSep("','", aIn) )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ                  
//ณPrepara o ambienteณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if GACWEBENV(.T.) .and. !Empty(cUserWeb)
	cUserWeb := Padr(cUserWeb,TamSx3('A1_COD')[1])
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณContabiliza o total de reservas que este usuario possui.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   	cQuery := " SELECT COUNT(*) TOTRES FROM " 
   	cQuery += retsqlname('JMN') + " JMN, " + retsqlname('JM0') + " JM0 "
   	cQuery += " WHERE JMN.JMN_FILIAL = '" + xFilial('JMN') + "'"
   	cQuery += " 	AND JM0.JM0_FILIAL = '" + xFilial('JM0') + "'"
   	cQuery += " 	AND JM0.JM0_TPPUBL IN ('" + cIN + "')"
   	cQuery += " 	AND JM0.JM0_PUBLIC = JMN.JMN_PUBLIC "
   	cQuery += " 	AND JMN.JMN_CLIENT = '" + cUserWeb + "'"
   	cQuery += " 	AND JMN.D_E_L_E_T_ = ' ' "
   	cQuery += " 	AND JM0.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "TCQ", .F., .T. )
	nTotRes := TCQ->TOTRES
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณColeta o Maximo de reserva permitido para este usuarioณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	cQuery := " SELECT JML.JML_MAXRES MAXRES FROM "
	cQuery += retsqlname('AI4') + " AI4, " + retsqlname('JMO') + " JMO, " + retsqlname('JML') + " JML "
	cQuery += " WHERE JMO.JMO_FILIAL = '" + xFilial('JMO') + "'"
	cQuery += " 	AND AI4.AI4_FILIAL = '" + xFilial('AI4') + "'"
	cQuery += " 	AND JML.JML_FILIAL = '" + xFilial('JML') + "'"
	cQuery += " 	AND AI4.AI4_CODCLI = '" + cUserWeb + "'"
	cQuery += " 	AND AI4.AI4_CODCLI = JMO.JMO_CLIENT "
	cQuery += "		AND JMO.JMO_TPUSR  = JML.JML_TPUSR "
	cQuery += " 	AND JML.JML_TPPUBL IN ('" + cIN + "')"
	cQuery += " 	AND AI4.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND JMO.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND JML.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "TCQ", .F., .T. )
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se a quantidade reservada e maior ou igual ao limite maximo de reservasณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	If nTotRes > 0
   		lRet := TCQ->MAXRES > nTotRes
	elseif TCQ->MAXRES <= 0
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe o cliente esta com limite de reservas igual a zero, retorna FALSOณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		lRet := .F.
	endif
	TCQ->(dbCloseArea()) 
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLibera o Ambienteณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
GACWEBENV(.F.)

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGacClienteบAutor  ณCesar A. Bianchi    บ Data ณ  05/02/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna um array com o cod. do cliente formatado no tamanho บฑฑ
ฑฑบ          ณdo campo A1_COD e a LOJA deste cliente                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณPORTAL SIGAGAC                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function GacCliente(cCodCli)
Local aRet 		:= Array(2)
Default cCodCli := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ                  
//ณPrepara o ambienteณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if GACWEBENV(.T.) .and. !Empty(cCodCli)
	
	//Ajusta o codigo do cliente com o tamanho do A1_COD
	aRet[1] := Padr(cCodCli,TamSx3('A1_COD')[1])
	
	//Coleta a loja deste cliente.
	aRet[2] := Posicione('SA1',1,xFilial('SA1')+aRet[1],'A1_LOJA')
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLibera o Ambienteณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
GACWEBENV(.F.)

Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGacTotDispบAutor  ณCesar A. Bianchi    บ Data ณ  05/02/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o local da publicacao + o Total + o Disponivel      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณPORTAL SIGAGAC                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function GacTotDisp(cIdLocal,cPublId)
Local cRet   := ""
Local cQuery := ""
Local nTotEmp:= 0
Local nTotExe:= 0
Default cIdLocal := ""
Default cPublId  := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ                  
//ณPrepara o ambienteณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if GACWEBENV(.T.) .and. !Empty(cIdLocal)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณColeta a descricao do localณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := " SELECT JA3.JA3_DESLOC DESCRI FROM " + retsqlname('JA3') + " JA3 "
	cQuery += " WHERE JA3.JA3_FILIAL = '" + xFilial('JA3') + "'"
	cQuery += " 	AND JA3.JA3_CODLOC = '" + cIdLocal + "'"
	cQuery += " 	AND JA3.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "TCQ", .F., .T. )
	cRet := alltrim(TCQ->DESCRI) + " ("
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณColeta a quantidade de exemplares desta publicacaoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := " SELECT COUNT(*) TOTAL FROM " + retsqlname('JM1') + " JM1 "
	cQuery += " WHERE JM1.JM1_FILIAL = '" + xFilial('JM1') + "'"
	cQuery += " 	AND JM1.JM1_PUBLIC = '" + cPublId + "'"
	cQuery += " 	AND JM1.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "TCQ", .F., .T. )
	cRet += alltrim(str(TCQ->TOTAL)) + " / "
	nTotExe := TCQ->TOTAL
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณColeta o total reservadasณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := " SELECT COUNT(*) TOTRES FROM " + retsqlname('JMN') + " JMN "
   	cQuery += " WHERE JMN.JMN_FILIAL = '" + xFilial('JMN') + "'"
   	cQuery += " 	AND JMN.JMN_PUBLIC = '" + cPublId + "'"
   	cQuery += " 	AND JMN.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "TCQ", .F., .T. )
	nTotEmp := TCQ->TOTRES
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณColeta o total emprestadoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := " SELECT COUNT(*) TOTEMP FROM " + retsqlname('JMM') + " JMM "
	cQuery += " WHERE JMM.JMM_FILIAL = '" + xFilial('JMM') + "'"
	cQuery += " 	AND JMM.JMM_PUBLIC = '" + cPublId + "'"
	cQuery += " 	AND JMM.JMM_DTSAI <> ' ' "
	cQuery += " 	AND JMM.JMM_DTENT = ' ' "
	cQuery += " 	AND JMM.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "TCQ", .F., .T. )
	nTotEmp += TCQ->TOTEMP
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAjusta o total disponivelณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cRet += alltrim(str(nTotExe - nTotEmp)) + " )"
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLibera o Ambienteณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
GACWEBENV(.F.)

Return cRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGACXFUN   บAutor  ณLuis Gustavo        บ Data ณ  02/20/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se existe descarte para exemplar.                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function FilJM1()
Local lRet	 := .T. 
Local cExemp := JM1->JM1_EXEMPL  
Local aArea	:= GetArea()

DbSelectArea("JMP")
DbSetorder(1)

If JMP->(DbSeek(xfilial("JMP") + cExemp ))
	lRet := .F.                                    
Endif

RestArea(aArea)
Return lRet
