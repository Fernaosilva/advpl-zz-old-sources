#INCLUDE "PROTHEUS.CH"    
#INCLUDE "LJSTSSRV.ch"
                  
#DEFINE CRLF Chr(13)+Chr(10)
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

#DEFINE CSSBOTAO	"QPushButton { color: #024670; "+;
"    border-image: url(rpo:fwstd_btn_nml.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"+;
"	 QPushButton:pressed {	color: #FFFFFF; "+;
"    border-image: url(rpo:fwstd_btn_prd.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"

//--------------------------------------------------------
/*/{Protheus.doc} LjStsSrv
Rotina para realizar a carga nas tabelas intermediarias
para integracao Synthesis - Protheus Server

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------

User Function LjStsSrv()

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := ""
Local   cDesc1    := ""
Local   cDesc2    := ""
Local   cDesc3    := ""
Local   cDesc4    := ""
Local   cDesc5    := ""
Local   lOk       := .F.

Private oMainWnd  := NIL
Private oProcess  := NIL

#IFDEF TOP
    TCInternal( 5, "*OFF" ) // Desliga Refresh no Lock do Top
#ENDIF

__cInterNet := NIL
__lPYME     := .F.

Set Dele On

cDesc1    := STR0005 //"Esta faz a atualização das tabelas do motor de integração Protheus x Synthesis"
cDesc2    := STR0006 //"Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
cDesc3    := STR0007 //"usuários  ou  jobs utilizando  o sistema.  É EXTREMAMENTE recomendavél  que  se  faça um"
cDesc4    := STR0008 //"BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso "
cDesc5    := STR0009 //"ocorram eventuais falhas, esse backup possa ser restaurado."

// Mensagens de Tela Inicial
aAdd( aSay, cDesc1 )
aAdd( aSay, cDesc2 )
aAdd( aSay, cDesc3 )
aAdd( aSay, cDesc4 )
aAdd( aSay, cDesc5 )

// Botoes Tela Inicial
aAdd(  aButton, {  1, .T., { || lOk := .T., FechaBatch() } } )
aAdd(  aButton, {  2, .T., { || lOk := .F., FechaBatch() } } )
                       
cTitulo   := STR0010 //"ATUALIZACION LAS TABLAS MOTOR SERVER INTEGRACION SYNTHESIS"

FormBatch(  cTitulo,  aSay,  aButton )

If lOk

	aMarcadas := LJEscEmpresa()

	If !Empty( aMarcadas )
		If MsgNoYes(STR0011, cTitulo ) //"Confirma a atualização dos dicionários ?" 
			oProcess := MsNewProcess():New( { | lEnd | lOk := LJSTSSRV1( @lEnd, aMarcadas) }, STR0012, STR0013, .F. ) //"Atualizando"###"Aguarde, atualizando ..." 
			oProcess:Activate()

			If lOk
				Final(STR0014) //"Atualização Concluída." 
			Else
				Final(STR0015) //"Atualização não Realizada." 
			EndIf
		Else
			MsgStop(STR0015, "LJSTSSRV") //"Atualização não Realizada." 
		EndIf

	Else
		MsgStop(STR0015, "LJSTSSRV" ) //"Atualização não Realizada." 
	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} LJSTSSRV1
Rotina para realizar a carga  nas tabelas do motor para 
integracao com Synthesis
@author TOTVS Varejo
@since  19/09/2014
/*/
//--------------------------------------------------------------------
Static Function LJSTSSRV1( lEnd, aMarcadas)

Local   aInfo     := {}
Local   aRecnoSM0 := {}
Local   cAux      := ""
Local   cFile     := ""
Local   cFileLog  := ""
Local   cMask     := STR0016 + "(*.TXT)|*.txt|" //"Arquivos Texto" 
Local   cTCBuild  := "TCGetBuild"
Local   cTexto    := ""
Local   cTopBuild := ""
Local   lOpen     := .F.
Local   lRet      := .T.
Local   nI        := 0
Local   nPos      := 0
Local   nRecno    := 0
Local   nX        := 0
Local   oDlg      := NIL
Local   oFont     := NIL
Local   oMemo     := NIL

Private aArqUpd   := {}

If ( lOpen := LJMyOpenSM0(.T.) )

	dbSelectArea( "SM0" )
	dbGoTop()

	While !SM0->( EOF() )
		// Só adiciona no aRecnoSM0 se a empresa for diferente
		If aScan( aRecnoSM0, { |x| x[2] == SM0->M0_CODIGO } ) == 0 ;
		   .AND. aScan( aMarcadas, { |x| x[1] == SM0->M0_CODIGO } ) > 0
			aAdd( aRecnoSM0, { Recno(), SM0->M0_CODIGO } )
		EndIf
		SM0->( dbSkip() )
	End

	SM0->( dbCloseArea() )

	If lOpen

		For nI := 1 To Len( aRecnoSM0 )

			If !( lOpen := LJMyOpenSM0(.F.) )
				MsgStop( STR0017 + aRecnoSM0[nI][2] + STR0018 ) //"Atualização da empresa "###" não efetuada." 
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( Replicate( " ", 128 ) )
			AutoGrLog( STR0019 ) //"LOG DA ATUALIZAÇÃO DAS TABELAS" 
			AutoGrLog( Replicate( " ", 128 ) )
			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " " )
			AutoGrLog(STR0020) //" Dados Ambiente" 
			AutoGrLog( " --------------------" )
			AutoGrLog( STR0021 + cEmpAnt + "/" + cFilAnt ) //" Empresa / Sucursal...: " 
			AutoGrLog( STR0022 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) ) //" Nome Empresa.......: " 
			AutoGrLog( STR0023 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) ) //" Nome Filial........: " 
			AutoGrLog( STR0024 + DtoC( dDataBase ) ) //" DataBase...........: " 
			AutoGrLog( STR0025 + DtoC( Date() )  + " / " + Time() ) //" Data / Hora Ínicio.: " 
			AutoGrLog( STR0026 + GetEnvServer()  ) //" Environment........: " 
			AutoGrLog( STR0027 + GetSrvProfString( "StartPath", "" ) ) //" StartPath..........: " 
			AutoGrLog( STR0029 + GetSrvProfString( "RootPath" , "" ) ) //" RootPath...........: " 
			AutoGrLog( STR0030 + GetVersao(.T.) ) //" Versão.............: " 
			AutoGrLog( STR0031 + __cUserId + " " +  cUserName ) //" Usuário TOTVS .....: " 
			AutoGrLog( STR0032 + GetComputerName() ) //" Computer Name......: " 

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				AutoGrLog( " " )
				AutoGrLog( STR0033 ) //" Dados Thread" 
				AutoGrLog( " --------------------" )
				AutoGrLog( STR0034 + aInfo[nPos][1] ) //" Usuário da Rede....: " 
				AutoGrLog( STR0035 + aInfo[nPos][2] ) //" Estação............: " 
				AutoGrLog( STR0036 + aInfo[nPos][5] ) //" Programa Inicial...: " 
				AutoGrLog( STR0026 + aInfo[nPos][6] ) //" Environment........: " 
				AutoGrLog( STR0037 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) ) ) //" Conexão............: " 
			EndIf
			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " " )

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( STR0038 + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF ) //"Empresa : " 

			oProcess:SetRegua1( 8 )

			//------------------------------------
			// Atualiza as tabelas motor
			//------------------------------------
			oProcess:IncRegua1( STR0039 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Tablas Motor Server"        
			
			LjAtuSrv()

			oProcess:IncRegua1( STR0039 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Tablas Motor Server" 
			oProcess:IncRegua2( STR0040 ) //"Actualizando las tablas" 
			

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( STR0041 + DtoC( Date() ) + " / " + Time() ) //" Fecha / Hora Final.: " 
			AutoGrLog( Replicate( "-", 128 ) )

			RpcClearEnv()

		Next nI

		cTexto := LJLeLog()

		Define Font oFont Name "Mono AS" Size 5, 12

		Define MsDialog oDlg Title STR0042 From 3, 0 to 340, 417 Pixel //"Atualização concluida." 

		@ 5, 5 Get oMemo Var cTexto Memo Size 200, 145 Of oDlg Pixel
		oMemo:bRClicked := { || AllwaysTrue() }
		oMemo:oFont     := oFont

		Define SButton From 153, 175 Type  1 Action oDlg:End() Enable Of oDlg Pixel // Apaga
		Define SButton From 153, 145 Type 13 Action ( cFile := cGetFile( cMask, "" ), If( cFile == "", .T., ;
		MemoWrite( cFile, cTexto ) ) ) Enable Of oDlg Pixel
		Activate MsDialog oDlg Center

	EndIf

Else

	lRet := .F.

EndIf

Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} LjAtuSrv
Função de processamento da gravação das tabelas do motor server
@author Varejo
@since  24/09/2014
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function LjAtuSrv()

Local aArea		:= GetArea()	// Armazena ultima area utilizada
Local cQryDel 	:= ""
Local cMsgDel 	:= ""
Local lRet		:= .T.

#IFNDEF TOP
	MsgAlert(STR0004) //"Ambiente não aceita esta implementação"
	lRet := .F.
#ELSE
	cMsgDel	:=	STR0001 + CRLF	//"Atencao: Todos os registros das tabelas Cabeçalho WS Client(MDY) e Campos WS Client(MEL) serao APAGADOS."
	cMsgDel +=	STR0002 + CRLF	//"Recomendamos que faça copia das tabelas Cabeçalho WS Client(MDY) e Campos WS Client(MEL) antes de confirmar este aviso."
	cMsgDel +=	STR0003			//"Tem certeza de que deseja prosseguir ?"
#ENDIF

If lRet .And. Msgyesno(cMsgDel)
    
	//Limpa MDY
   	dbSelectArea("MDY")

   	cQryDel := " DELETE FROM"
   	cQryDel += " " + RetSqlName("MDY") + " "

   	TCSqlExec(cQryDel)

   	TCRefresh(RetFileName("MDY"))

	//Limpa MF2
   	dbSelectArea("MEL")

   	cQryDel := " DELETE FROM"
   	cQryDel += " " + RetSqlName("MEL") + " "

   	TCSqlExec(cQryDel)

   	TCRefresh(RetFileName("MEL"))

	//Devolução
	LJRETSALES()
	
	//Clientes - WSCONSUMER - Alta e Alteração
	LJCONSUMER()

	//Entrada de Troco e Sangria - WSTENDER
	LJTENDER()
	
	//Cabecalho Promo - WSPROMO
	LJPROMO()
	
	//Reducao Z - WSINFORMATIONZ
	LJREDUCZ()
	
	//Abertura e Fechamento de Caixa - WSCASHMOVEMENT
	LJCASHMOV()
	
	//Conferencia de Caixa - WSCASHAUDIT
	LJCONFCXA()    
	
	//Vendas - WSSALES
	LJSALES()
	
	RestArea(aArea)

EndIf    

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJGrvCrg
Rotina para gravacao da carga nas tabelas MDY e MEL

@param aMDY		Array com os dados da MDY 
@param aMEL		Array com os dados da MEL

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJGrvCrg(aMDY,aMEL)

Local aItMel	:= {}		// Campos da tabela MEL
Local nFor 		:= 0		// Contador do For
Local nAux		:= 0

//Inclui Cabecalho da integracao - MDY
//Estrutura do array - { Campo,Valor }
dbSelectArea("MDY")
RecLock("MDY",.T.)

	MDY->MDY_ECFLAG		:= aMDY[aScan(aMDY,{ |x| x[1] == "MDY_ECFLAG"	})][2]
	MDY->MDY_ECTARF     := aMDY[aScan(aMDY,{ |x| x[1] == "MDY_ECTARF"	})][2]
	MDY->MDY_ECSEQ      := aMDY[aScan(aMDY,{ |x| x[1] == "MDY_ECSEQ"	})][2]
	MDY->MDY_ECNVL      := aMDY[aScan(aMDY,{ |x| x[1] == "MDY_ECNVL"	})][2]
	MDY->MDY_ECWS       := aMDY[aScan(aMDY,{ |x| x[1] == "MDY_ECWS"	})][2]
	MDY->MDY_ECMETO     := aMDY[aScan(aMDY,{ |x| x[1] == "MDY_ECMETO"	})][2]
	MDY->MDY_ECALIA     := aMDY[aScan(aMDY,{ |x| x[1] == "MDY_ECALIA"	})][2]
	MDY->MDY_ECIND      := aMDY[aScan(aMDY,{ |x| x[1] == "MDY_ECIND"	})][2]
	MDY->MDY_ECLOJA     := aMDY[aScan(aMDY,{ |x| x[1] == "MDY_ECLOJA"	})][2]
	MDY->MDY_ECEXEC     := aMDY[aScan(aMDY,{ |x| x[1] == "MDY_ECEXEC"	})][2]
	MDY->MDY_STFLAG     := aMDY[aScan(aMDY,{ |x| x[1] == "MDY_STFLAG"	})][2]
	MDY->MDY_ECESTR     := aMDY[aScan(aMDY,{ |x| x[1] == "MDY_ECESTR"	})][2]
	
	//Padrao desse campo deve .T., para preencher a variavel aMatriz porem existe rotina integrada que somente
	//precisa passar como se fosse o motor mas não preenche o aMatriz
	nAux := aScan(aMDY,{|x| x[1] == "MDY_DEPARA"})
	If  nAux > 0
		MDY->MDY_DEPARA	:= aMDY[nAux][2]
	Else
		MDY->MDY_DEPARA	:= .T. 
	EndIf

MDY->( MsUnLock() )

//Inclui itens da integracao - MEL
//Estrutura do array - { Campo,Valor }
dbSelectArea("MEL")

If Len(aMEL) > 0
	aItMel := aMEL[aScan(aMEL,{ |x| x[1] == "CAMPOS"})][2]
EndIf

For nFor := 1 to Len(aItMel)

	RecLock("MEL",.T.)

	MEL->MEL_ECWS		:= aMEL[aScan(aMEL,{ |x| x[1] == "MEL_ECWS"	})][2]
	MEL->MEL_ECMETO		:= aMEL[aScan(aMEL,{ |x| x[1] == "MEL_ECMETO"	})][2]
	MEL->MEL_ECALIA		:= aMEL[aScan(aMEL,{ |x| x[1] == "MEL_ECALIA"	})][2]
	MEL->MEL_ECFLAG		:= aMEL[aScan(aMEL,{ |x| x[1] == "MEL_ECFLAG"	})][2]
	MEL->MEL_ECOBRI		:= aMEL[aScan(aMEL,{ |x| x[1] == "MEL_ECOBRI"	})][2]
	MEL->MEL_STFLAG		:= aMEL[aScan(aMEL,{ |x| x[1] == "MEL_STFLAG"	})][2]
	MEL->MEL_ECSEQ		:= STRZERO(nFor,3) + "0"
	MEL->MEL_ECCAMP		:= aItMel[nFor][1]
	MEL->MEL_ECTAG 		:= aItMel[nFor][2]
	MEL->MEL_ECTIPO		:= aItMel[nFor][3]
	MEL->MEL_ECESTR		:= aItMel[nFor][4]

	MEL->( MsUnLock() )

Next nFor

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJARRMDY
Rotina para montagem do array para gravacao da tabela MDY	

@param cECSEQ      Sequencia de execucao
@param cECNVL      Nivel 
@param cWS   	   	WebService
@param cMetod 	   	Metodo
@param cAlias      Alias
@param cIndx       Indice
@param cFuncExc    Funcao para execauto

@author  Totvs Varejo
@since   30/07/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJARRMDY(cECSEQ,cECNVL,cWS,cMetod,cAlias,cIndx,cFuncExc,cECESTR,lDePara)

Local aMDY			:= {}

DEFAULT	lDePara		:= .T.

aADD(aMDY,{"MDY_ECFLAG"	  , "I"			 	})		// Flag E-Commerce
aADD(aMDY,{"MDY_ECTARF"   , "A"         	})		// Tarefa
aADD(aMDY,{"MDY_ECSEQ"    , cECSEQ      	})		// Sequencia de execucao
aADD(aMDY,{"MDY_ECNVL"    , cECNVL      	})		// Nivel 
aADD(aMDY,{"MDY_ECWS"     , cWS   	   		})		// WebService
aADD(aMDY,{"MDY_ECMETO"   , cMetod 	   		})		// Metodo
aADD(aMDY,{"MDY_ECALIA"   , cAlias       	})		// Alias
aADD(aMDY,{"MDY_ECIND"    , cIndx        	})		// Indice
aADD(aMDY,{"MDY_ECLOJA"   , "0"          	})		// Loja
aADD(aMDY,{"MDY_ECEXEC"   , cFuncExc     	})		// Funcao para execauto
aADD(aMDY,{"MDY_STFLAG"   , "A"      	   	})		// Flag Synthesis
aADD(aMDY,{"MDY_ECESTR"   , cECESTR    	   	})		// Flag Synthesis
aADD(aMDY,{"MDY_DEPARA"	  , lDePara			})      // Flag Synthesis - Valida se faz De Para no campo (entre a tabela MEL) - Padrão .T.

Return aMDY

//--------------------------------------------------------
/*/{Protheus.doc} LJARRMEL
Rotina para montagem do array para gravacao da tabela MEL

@param cWS   	   	WebService
@param cMetod 	   	Metodo
@param cAlias      	Alias
@param aItMEL    	Array com os campos do server

@author  Totvs Varejo
@since   30/07/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJARRMEL(cWS,cMetod,cAlias,aItMEL)

Local aMEL			:= {}

aADD(aMEL, {"MEL_ECWS"		, cWS	   			} )		// Nome do WS
aADD(aMEL, {"MEL_ECMETO"	, cMetod   			} )		// Metodo
aADD(aMEL, {"MEL_ECALIA"	, cAlias       	 	} )		// Alias
aADD(aMEL, {"MEL_ECFLAG"	, "I"          		} )		// Falg E-Commerce
aADD(aMEL, {"MEL_ECOBRI"	, "2"          		} )		// Obrigadotrio
aADD(aMEL, {"MEL_STFLAG"	, "A"              	} )		// Flag Synthesis
aADD(aMEL, {"CAMPOS"		, aClone(aItMEL)   	} )		// Array com os campos do server

Return aMEL 

//--------------------------------------------------------
/*/{Protheus.doc} LJCONSUMER
Realiza a carga dos Clientes - WSCONSUMER

@author  Totvs Varejo
@since   30/07/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJCONSUMER()

Local aMDY		 := {}		// Array com os campos da MDY
Local aMEL		 := {} 		// Array com os campos da MDY
Local aItMEL	 := {}		// Array com os campos do server
Local cECSEQ  	 := ""		// Sequencia
Local cECNVL	 := ""		// Nivel
Local cWS		 := ""		// Webservice
Local cMetod	 := ""		// Metodo
Local cAlias	 := ""		// Alias
Local cIndx		 := ""		// Indice do alias
Local cFuncExc	 := ""		// Funcao para ExecAuto
Local cECESTR	 := ""		// Estrutura array
Local cPosicione := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Metodo SENDCUSTOMER³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Variaveis especificas de cada WS+Metodo
cECSEQ  	:= "0030" 						// Sequencial - Ultimo metodo + 1 + 0
cECNVL		:= "03"							// Sequencial - Ultimo metodo + 1
cWS			:= "WSCONSUMER"					// Nome do WS
cMetod		:= "SENDCUSTOMER"				// Metodo do WS
cAlias		:= "SA1"						// Alias utilizado
cIndx		:= "01"							// Indice do alias
cFuncExc	:= "LOJA752"					// Rotina para ExecAuto
cECESTR		:= "E1|SFH|xx:_CUSTOMER:_TAXES|xx:_TAX"							//Estrutura montagem do array


//Monta array com os campos da MDY
aMDY := LJARRMDY(cECSEQ,cECNVL,cWS,cMetod,cAlias,cIndx,cFuncExc,cECESTR,.T.)

//Relaciona os campos e as TAGs
//			   |Campo Protheus|	Preenchimento										| Tipo	| Estrut.|
aADD(aItMEL, { "A1_COD"		  ,"AllTrim(xx:_CUSTOMER:_ID_CUSTOMER:TEXT)"   		 	, "M"	, ""	 })
aADD(aItMEL, { "A1_FILIAL"	  ,"AllTrim(xx:_CUSTOMER:_ID_BRANCH:TEXT)"   	  		, "M"	, ""	 })
aADD(aItMEL, { "A1_LOJA"	  ,"AllTrim(xx:_CUSTOMER:_ID_RETAIL_STORE:TEXT)"   	 	, "M"	, ""	 })
aADD(aItMEL, { "A1_PESSOA"	  ,"AllTrim(xx:_CUSTOMER:_CUSTOMER_PERSON:TEXT)"   	 	, "M"	, ""	 })
aADD(aItMEL, { "A1_NOME"	  ,"IIf(Empty(xx:_CUSTOMER:_NAME_CUSTOMER:TEXT), AllTrim(xx:_CUSTOMER:_CORPORATE_NAME:TEXT), AllTrim(xx:_CUSTOMER:_NAME_CUSTOMER:TEXT) )"    	 	, "M"	, ""	 })
aADD(aItMEL, { "A1_NREDUZ"    ,"IIf(Empty(xx:_CUSTOMER:_NAME_CUSTOMER:TEXT), AllTrim(xx:_CUSTOMER:_CORPORATE_NAME:TEXT), AllTrim(xx:_CUSTOMER:_NAME_CUSTOMER:TEXT) )"       	, "M"	, ""	 })
aADD(aItMEL, { "A1_END"       ,"AllTrim(xx:_CUSTOMER:_ADDRESS_CUSTOMER:TEXT)"    	, "M"	, ""	 })
aADD(aItMEL, { "A1_COMPLEM"   ,"AllTrim(xx:_CUSTOMER:_COMPLEMENTE_ADDRESS:TEXT)" 	, "M"	, ""	 })
aADD(aItMEL, { "A1_TIPO"      ,"AllTrim(xx:_CUSTOMER:_TYPE_CUSTOMER:TEXT)"       	, "M"	, ""	 })
aADD(aItMEL, { "A1_EST"       ,"AllTrim(xx:_CUSTOMER:_STATE_CUSTOMER:TEXT)"      	, "M"	, ""	 })
aADD(aItMEL, { "A1_COD_MUN"   ,"AllTrim(xx:_CUSTOMER:_CITY_CUSTOMER:TEXT)"       	, "M"	, ""	 })

cPosicione := 'Posicione("CC2",1,FWXFilial("CC2")+AllTrim(xx:_CUSTOMER:_STATE_CUSTOMER:TEXT)+AllTrim(xx:_CUSTOMER:_CITY_CUSTOMER:TEXT),"CC2_MUN")'
aADD(aItMEL, { "A1_MUN"       , cPosicione									       	, "M"	, ""	 })
aADD(aItMEL, { "A1_BAIRRO"    ,"AllTrim(xx:_CUSTOMER:_DISTRICT_CUSTOMER:TEXT)"   	, "M"	, ""	 })
aADD(aItMEL, { "A1_CEP"       ,"AllTrim(xx:_CUSTOMER:_ZIP_CODE:TEXT)"            	, "M"	, ""	 })
aADD(aItMEL, { "A1_DDI"       ,"AllTrim(xx:_CUSTOMER:_DDI_PHONE:TEXT)"           	, "M"	, ""	 })
aADD(aItMEL, { "A1_DDD"       ,"AllTrim(xx:_CUSTOMER:_DDD_PHONE:TEXT)"           	, "M"	, ""	 })
aADD(aItMEL, { "A1_TEL"       ,"AllTrim(xx:_CUSTOMER:_PHONE_CUSTOMER:TEXT)"      	, "M"	, ""	 })
aADD(aItMEL, { "A1_FAX"       ,"AllTrim(xx:_CUSTOMER:_FAX_CUSTOMER:TEXT)"        	, "M"	, ""	 })
aADD(aItMEL, { "A1_PAIS"      ,"AllTrim(xx:_CUSTOMER:_COUNTRY_CUSTOMER:TEXT)"    	, "M"	, ""	 })
aADD(aItMEL, { "A1_CGC"       ,"AllTrim(xx:_CUSTOMER:_CGC_CUSTOMER:TEXT)"        	, "M"	, ""	 })
aADD(aItMEL, { "A1_CONTATO"   ,"AllTrim(xx:_CUSTOMER:_CUSTOMER_CONTACT:TEXT)"    	, "M"	, ""	 })
aADD(aItMEL, { "A1_RG"        ,"AllTrim(xx:_CUSTOMER:_FOREIGN_ID:TEXT)"          	, "M"	, ""	 })
aADD(aItMEL, { "A1_DTNASC"    ,"CtoD(xx:_CUSTOMER:_BIRTH_DATE:TEXT)"          	 	, "M"	, ""	 })
aADD(aItMEL, { "A1_TPESSOA"   ,"AllTrim(xx:_CUSTOMER:_TP_PERSON:TEXT)"           	, "M"	, ""	 })
aADD(aItMEL, { "A1_PERCIVA"   ,"AllTrim(xx:_CUSTOMER:_IVA:TEXT)"                 	, "M"	, ""	 })
aADD(aItMEL, { "A1_EMAIL"     ,"AllTrim(xx:_CUSTOMER:_EMAIL_CUSTOMER:TEXT)"      	, "M"	, ""	 })
aADD(aItMEL, { "A1_HPAGE"     ,"AllTrim(xx:_CUSTOMER:_HOMEPAGE_CUSTOMER:TEXT)"   	, "M"	, ""	 })
aADD(aItMEL, { "A1_TS"        ,"AllTrim(xx:_CUSTOMER:_TES:TEXT)"                 	, "M"	, ""	 })
aADD(aItMEL, { "A1_AGENPER"   ,"AllTrim(xx:_CUSTOMER:_IB:TEXT)"                  	, "M"	, ""	 })
aADD(aItMEL, { "A1_AGENTE"    ,"AllTrim(xx:_CUSTOMER:_AGENTE_IVA:TEXT)"          	, "M"	, ""	 })
aADD(aItMEL, { "A1_TIPOCLI"   ,"AllTrim(xx:_CUSTOMER:_CUSTOMER_TYPE:TEXT)"       	, "M"	, ""	 })
aADD(aItMEL, { "A1_RG1415"    ,"AllTrim(xx:_CUSTOMER:_RG_1415:TEXT)"             	, "M"	, ""	 })
aADD(aItMEL, { "A1_CTARE"     ,"AllTrim(xx:_CUSTOMER:_TARE:TEXT)"                	, "M"	, ""	 })
aADD(aItMEL, { "A1_AGREGAN"   ,"AllTrim(xx:_CUSTOMER:_RET_IG:TEXT)"              	, "M"	, ""	 })
aADD(aItMEL, { "A1_DTFCALG"   ,"CtoD(xx:_CUSTOMER:_FINLATTCHMDT:TEXT)"        		, "M"	, ""	 })
aADD(aItMEL, { "A1_DTIREDG"   ,"CtoD(xx:_CUSTOMER:_INITATTCHMDT:TEXT)"        		, "M"	, ""	 })
aADD(aItMEL, { "A1_DTFREDG"   ,"CtoD(xx:_CUSTOMER:_FINLDED:TEXT)"             		, "M"	, ""	 })
aADD(aItMEL, { "A1_DTICALG"   ,"CtoD(xx:_CUSTOMER:_INITDED:TEXT)"             		, "M"	, ""	 })
aADD(aItMEL, { "A1_PORGAN"    ,"Val(xx:_CUSTOMER:_PECENT_TAX_RET:TEXT)"      		, "M"	, ""	 })
aADD(aItMEL, { "A1_INSCGAN"   ,"AllTrim(xx:_CUSTOMER:_INS_TAX:TEXT)"             	, "M"	, ""	 })
aADD(aItMEL, { "A1_NIGB"      ,"AllTrim(xx:_CUSTOMER:_N_BRUTOS:TEXT)"            	, "M"	, ""	 })
aADD(aItMEL, { "A1_NROIB"     ,"AllTrim(xx:_CUSTOMER:_ENTRANCE_NUMBER:TEXT)"     	, "M"	, ""	 })
aADD(aItMEL, { "A1_INSCR"     ,"AllTrim(xx:_CUSTOMER:_TAXCERTIFICATE:TEXT)"      	, "M"	, ""	 })
aADD(aItMEL, { "A1_INSCR"     ,"AllTrim(xx:_CUSTOMER:_TAXCERTIFICATE:TEXT)"      	, "M"	, ""	 })
aADD(aItMEL, { "A1_POSDTEX"   ,"dDataBase"									      	, "M"	, ""	 })
aADD(aItMEL, { "A1_AFIP"	  ,'IIf(!Empty(xx:_CUSTOMER:_CGC_CUSTOMER:TEXT), "1", "4" )', "M"	, ""	 })

//Gravação da Tabela SFH para associar Imposto x Cliente
aADD(aItMEL, { "FH_DECRETO"	 ,"AllTrim(yy:_registrationNumber)"						, "M"	, "E1"	})
aADD(aItMEL, { "FH_IMPOSTO"  ,"AllTrim(yy:_taxTypeCode:TEXT)"						, "M"	, "E1"	})
aADD(aItMEL, { "FH_CODTAX"	 ,"AllTrim(yy:_taxRateClassCode:TEXT)" 					, "M"	, "E1"	})
aADD(aItMEL, { "FH_PERCENT"  ,"Val(yy:_percentCertificate:TEXT)"					, "M"	, "E1"	})
aADD(aItMEL, { "FH_ALIQ"  	 ,"Val(yy:_unifiedFactor:TEXT)"			 				, "M"	, "E1"	}) 
aADD(aItMEL, { "FH_DTINI"  	 ,"Ctod(yy:_certificateIssueDate:TEXT)"		 			, "M"	, "E1"	})
aADD(aItMEL, { "FH_DTFIM"    ,"Ctod(yy:_certificateExpirationDate:TEXT)"	 		, "M"	, "E1"	})
aADD(aItMEL, { "FH_INIVIGE"  ,"Ctod(yy:_effectiveDate:TEXT)"		 				, "M"	, "E1"	}) 
aADD(aItMEL, { "FH_FIMVIGE"  ,"Ctod(yy:_expirationDate:TEXT)"				 		, "M"	, "E1"	}) 
aADD(aItMEL, { "FH_ZONFIS"   ,"AllTrim(yy:_jurisdictionCode:TEXT)" 					, "M"	, "E1"	})
aADD(aItMEL, { "FH_CLIENTE"  ,"AllTrim(xx:_CUSTOMER:_ID_CUSTOMER:TEXT)" 			, "M"	, "E1"	}) 
aADD(aItMEL, { "FH_LOJA"     ,"AllTrim(xx:_CUSTOMER:_ID_RETAIL_STORE:TEXT)"			, "M"	, "E1"	})
aADD(aItMEL, { "FH_CATCLI"	 ,"AllTrim(yy:_categoryCode:TEXT)"						, "M"	, "E1"	})

//Monta campos MEL
aMEL := LJARRMEL(cWS,cMetod,cAlias,aItMEL)

//Realiza a Carga da Integracao
LJGrvCrg(aMDY,aMEL)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³CONSUMER - UPDCUSTOMER  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aMDY	:= {}
aMEL	:= {} 

//Variaveis especificas de cada WS+Metodo
cECSEQ  	:= "0040" 						// Sequencial - Ultimo metodo + 1 + 0
cECNVL		:= "04"							// Sequencial - Ultimo metodo + 1
cWS			:= "WSCONSUMER"					// Nome do WS
cMetod		:= "UPDCUSTOMER"				// Metodo do WS
cAlias		:= "SA1"						// Alias utilizado
cIndx		:= "01"							// Indice do alias
cFuncExc	:= "LOJA752"					// Rotina para ExecAuto
cECESTR		:= "E1|SFH|xx:_CUSTOMER:_TAXES|xx:_TAX"							// Estrutura montagem do array

//Monta array com os campos da MDY
aMDY := LJARRMDY(cECSEQ,cECNVL,cWS,cMetod,cAlias,cIndx,cFuncExc,cECESTR,.T.)

//Monta campos MEL
aMEL := LJARRMEL(cWS,cMetod,cAlias,aItMEL)

//Realiza a Carga da Integracao
LJGrvCrg(aMDY,aMEL)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJSALES
Realiza a carga de Venda - WSSALES

@author  Totvs Varejo
@since   30/07/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJSALES()

Local aMDY		:= {}		// Array com os campos da MDY
Local aMEL		:= {} 		// Array com os campos da MDY
Local aItMEL	:= {}		// Array com os campos do server
Local cECSEQ  	:= ""		// Sequencia
Local cECNVL	:= ""		// Nivel
Local cWS		:= ""		// Webservice
Local cMetod	:= ""		// Metodo
Local cAlias	:= ""		// Alias
Local cIndx		:= ""		// Indice do alias
Local cFuncExc	:= ""		// Funcao para ExecAuto
Local cECESTR	:= ""		// Estrutura array

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conferencia de caixa ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Variaveis especificas de cada WS+Metodo
cECSEQ  	:= "0050" 						// Sequencial - Ultimo metodo + 1 + 0
cECNVL		:= "05"							// Sequencial - Ultimo metodo + 1
cWS			:= "WSSALES"					// Nome do WS
cMetod		:= "NEWSALE"			   		// Metodo do WS
cAlias		:= "SL1"						// Alias utilizado
cIndx		:= "01"							// Indice do alias
cFuncExc	:= "LOJA751"					// Rotina para ExecAuto

cECESTR		:= "E1|SL2|xx:_Sale:_Items|xx:_TAX_PRODUCT|xx:_PROMO "  + CRLF		// Estrutura montagem do array
cECESTR		+= "E2|SL4|xx:_Sale:_Payments "					   		+ CRLF		// Estrutura montagem do array
cECESTR		+= "E3|MDJ|xx:_Sale:_NCC"						   		+ CRLF		// Estrutura montagem do array
cECESTR		+= "E4|IMP|xx:_Sale:_TAX"							   				// Estrutura montagem do array

//Monta array com os campos da MDY
aMDY := LJARRMDY(cECSEQ,cECNVL,cWS,cMetod,cAlias,cIndx,cFuncExc,cECESTR,.T.)

//Relaciona os campos e as TAGs
//			   |Campo Protheus	| Preenchimento																											| Tipo	| Estrut.	|
aADD(aItMEL, { "LQ_FILIAL"		, "xx:_SALE:_HEADER:_ID_BRANCH:TEXT"																					, "M"	, ""		})			
aADD(aItMEL, { "LQ_CLIENTE"		, "xx:_SALE:_HEADER:_ID_CUSTOMER:TEXT"																					, "M"	, ""		})	
aADD(aItMEL, { "LQ_LOJA"		, "xx:_SALE:_HEADER:_RETAIL_STORE_CUSTOMER:TEXT"																		, "M"	, ""		})	
aADD(aItMEL, { "LOJAVENDA"		, "xx:_SALE:_HEADER:_ID_RETAIL_STORE:TEXT"																				, "X"	, ""		})	
aADD(aItMEL, { "LQ_TIPOCLI"		, "xx:_SALE:_HEADER:_TYPE_CUSTOMER:TEXT"																				, "M"	, ""		})	
aADD(aItMEL, { "LQ_CREDITO"		, "Val(xx:_SALE:_HEADER:_CREDIT_VALUE:TEXT)"																			, "M"	, ""		})	
aADD(aItMEL, { "LQ_VLRTOT"		, "Val(xx:_SALE:_HEADER:_TOTAL_VALUE:TEXT)"																				, "M"	, ""		})	
aADD(aItMEL, { "LQ_DESCONT"		, "Val(xx:_SALE:_HEADER:_TOTAL_DISCOUNTS:TEXT)"																			, "M"	, ""		})	
aADD(aItMEL, { "LQ_VLRLIQ"		, "Val(xx:_SALE:_HEADER:_NET_VALUE:TEXT)"																				, "M"	, ""		})	
aADD(aItMEL, { "LQ_DTLIM"		, 'IIf(Empty(xx:_SALE:_HEADER:_DATE_VALID:TEXT), Date() + SuperGetMV("MV_LJECOM2",,5), CtoD(xx:_SALE:_HEADER:_DATE_VALID:TEXT))', "M"	, ""		})	
aADD(aItMEL, { "LQ_PDV"			, "xx:_SALE:_HEADER:_PDV_NUMBER:TEXT"																					, "M"	, ""		})	
aADD(aItMEL, { "LQ_EMISNF"		, "IIf(Empty(xx:_SALE:_HEADER:_DT_EMIS_NF:TEXT), Date(), CtoD(xx:_SALE:_HEADER:_DT_EMIS_NF:TEXT))"						, "M"	, ""		})	
aADD(aItMEL, { "LQ_VALBRUT"		, "Val(xx:_SALE:_HEADER:_VL_GROSS:TEXT)"																				, "M"	, ""		})	
aADD(aItMEL, { "LQ_VALMERC"		, "Val(xx:_SALE:_HEADER:_VL_MERC:TEXT)"																					, "M"	, ""		})	
aADD(aItMEL, { "LQ_OPERADO"		, "xx:_SALE:_HEADER:_ID_OPERATOR:TEXT"																					, "M"	, ""		})	
aADD(aItMEL, { "LQ_TXDESC"		, "Val(xx:_SALE:_HEADER:_PERC_DISCOUNT:TEXT)"																			, "M"	, ""		})	
aADD(aItMEL, { "LQ_EMISSAO"		, "IIf(Empty(xx:_SALE:_HEADER:_DT_SALE:TEXT), Date(), CtoD(xx:_SALE:_HEADER:_DT_SALE:TEXT))"							, "M"	, ""		})	
aADD(aItMEL, { "LQ_ADMFIN"		, "xx:_SALE:_HEADER:_ADM_FIN:TEXT"																						, "M"	, ""		})	
aADD(aItMEL, { "LQ_HORA"		, "IIf(Empty(xx:_SALE:_HEADER:_TIME_SALE:TEXT), Time(), xx:_SALE:_HEADER:_TIME_SALE:TEXT)"								, "M"	, ""		})	
aADD(aItMEL, { "LQ_TXMOEDA"		, "Val(xx:_SALE:_HEADER:_RATE_CURRENCY:TEXT)"																			, "M"	, ""		})	
aADD(aItMEL, { "LQ_MOEDA"		, "Val(xx:_SALE:_HEADER:_CURRENCY:TEXT)"																				, "M"	, ""		})	
aADD(aItMEL, { "LQ_RESERVA"		, "xx:_SALE:_HEADER:_RESERVE:TEXT"																						, "M"	, ""		})	
aADD(aItMEL, { "IDRESERVA"		, "xx:_SALE:_HEADER:_ID_RESERVE:TEXT"																					, "X"	, ""		})	
aADD(aItMEL, { "LQ_TROCO1"		, "Val(xx:_SALE:_HEADER:_CHANGE_CURRENCY_1:TEXT)"																		, "M"	, ""		})	
aADD(aItMEL, { "LQ_TROCO2"		, "Val(xx:_SALE:_HEADER:_CHANGE_CURRENCY_2:TEXT)"																		, "M"	, ""		})	
aADD(aItMEL, { "LQ_TROCO3"		, "Val(xx:_SALE:_HEADER:_CHANGE_CURRENCY_3:TEXT)"																		, "M"	, ""		})	
aADD(aItMEL, { "LQ_TROCO4"		, "Val(xx:_SALE:_HEADER:_CHANGE_CURRENCY_4:TEXT)"																		, "M"	, ""		})	
aADD(aItMEL, { "LQ_TROCO5"		, "Val(xx:_SALE:_HEADER:_CHANGE_CURRENCY_5:TEXT)"																		, "M"	, ""		})	
aADD(aItMEL, { "LQ_ESTACAO"		, "xx:_SALE:_HEADER:_ID_WORKSTATION:TEXT"																				, "M"	, ""		})	
aADD(aItMEL, { "LQ_NUMMOV"		, "xx:_SALE:_HEADER:_ID_SHIFT:TEXT"																						, "M"	, ""		})	
aADD(aItMEL, { "LQ_VEND"		, 'IIf(Empty(xx:_SALE:_HEADER:_ID_SELLER:TEXT ), GetMV("MV_VENDPAD",,"000001"), xx:_SALE:_HEADER:_ID_SELLER:TEXT)'		, "M"	, ""		})	
aADD(aItMEL, { "IDSUPERVIS"		, "xx:_SALE:_HEADER:_ID_SUPERVISOR:TEXT"																				, "X"	, ""		})	
aADD(aItMEL, { "LQ_DESCFIN"		, "Val(xx:_SALE:_HEADER:_DESC_FIN:TEXT)"																				, "M"	, ""		})	
aADD(aItMEL, { "LQ_ORCPOS"		, "xx:_SALE:_HEADER:_ID_SALE_POS:TEXT"																					, "M"	, ""		})	
aADD(aItMEL, { "TYPESALE"		, "xx:_SALE:_HEADER:_TYPE_SALE:TEXT"																					, "M"	, ""		})	
aADD(aItMEL, { "LQ_PARCELA"		, "1"																													, "M"	, ""		})	
aADD(aItMEL, { "LQ_IMPRIME"		, ""																													, "M"	, ""		})	
aADD(aItMEL, { "LQ_CONDPG"		, 'SuperGetMV("MV_LJECOM6",,"010")'																						, "M"	, ""		})	
aADD(aItMEL, { "LQ_VLQDEBI"		, "0"																													, "M"	, ""		})	
aADD(aItMEL, { "LR_ITEM"		, "StrZero(Val(yy:_SEQUENCE:TEXT),2)"																					, "M"	, "E1"		})	
aADD(aItMEL, { "LR_PRODUTO"		, "yy:_ID_PRODUCT:TEXT"																									, "M"	, "E1"		})	
aADD(aItMEL, { "LR_QUANT"		, "Val(yy:_QUANTITY:TEXT)"																								, "M"	, "E1"		})	
aADD(aItMEL, { "LR_VRUNIT"		, "Val(yy:_VALUE_UNIT:TEXT)"																							, "M"	, "E1"		})	
aADD(aItMEL, { "LR_VLRITEM"		, "Val(yy:_VALUE_ITEM:TEXT)"																							, "M"	, "E1"		})	
aADD(aItMEL, { "LR_LOCAL"		, "yy:_LOCAL:TEXT"																										, "M"	, "E1"		})	
aADD(aItMEL, { "LR_UM"			, "yy:_UNIT_OF_MEASURE:TEXT"																							, "M"	, "E1"		})			
aADD(aItMEL, { "LR_DESC"		, "Val(yy:_TX_DISCOUNT:TEXT)"																							, "M"	, "E1"		})			
aADD(aItMEL, { "LR_VALDESC"		, "Val(yy:_VL_DISCOUNT:TEXT)"																							, "M"	, "E1"		})			
aADD(aItMEL, { "LR_DOC"			, "yy:_OFFICIAL_BILL:TEXT"																								, "M"	, "E1"		})			
aADD(aItMEL, { "LR_SERIE"		, "yy:_SERIE_OFFICIAL_BILL:TEXT"																						, "M"	, "E1"		})			
aADD(aItMEL, { "LR_PDV"			, "yy:_PDV_NUMBER:TEXT"																									, "M"	, "E1"		})			
aADD(aItMEL, { "LR_TABELA"		, "yy:_ID_TABLE_PRICE:TEXT"																								, "M"	, "E1"		})			
aADD(aItMEL, { "LR_EMISSAO"		, "CtoD(yy:_DT_EMIS_OFFICIAL_BILL:TEXT)"																				, "M"	, "E1"		})			
aADD(aItMEL, { "LR_PRCTAB"		, "Val(yy:_VALUE_UNIT:TEXT)"																							, "M"	, "E1"		})			
aADD(aItMEL, { "LR_VEND"		, 'IIf(Empty(yy:_ID_SELLER:TEXT), GetMV("MV_VENDPAD",,"000001"), yy:_ID_SELLER:TEXT)'									, "M"	, "E1"		})			
aADD(aItMEL, { "LR_NSERIE"		, "yy:_SERIE_NUMBER:TEXT"																								, "M"	, "E1"		})			
aADD(aItMEL, { "LR_CODBAR"		, "yy:_CODBAR:TEXT"																										, "M"	, "E1"		})			
aADD(aItMEL, { "LR_RESERVA"		, "yy:_ID_RESERVATION:TEXT"																								, "M"	, "E1"		})			
aADD(aItMEL, { "LR_LOJARES"		, "yy:_ID_RESERVATION_STORE:TEXT"																						, "M"	, "E1"		})			
aADD(aItMEL, { "LR_EMPRES"		, "yy:_RESERVE_COMPANY:TEXT"																							, "M"	, "E1"		})			
aADD(aItMEL, { "LR_FILRES"		, "yy:_RESERVE_BRANCH:TEXT"																								, "M"	, "E1"		})			
aADD(aItMEL, { "LR_ENTREGA"		, ""																													, "M"	, "E1"		})			
aADD(aItMEL, { "LR_SEGUM"		, "yy:_UNIT2_OF_MEASURE:TEXT"																							, "M"	, "E1"		})			
aADD(aItMEL, { "LR_VALACRS"		, "Val(yy:_VALUE_ACCRETION_FIN:TEXT)"																					, "M"	, "E1"		})			
aADD(aItMEL, { "LR_LOTECTL"		, ""																													, "M"	, "E1"		})			
aADD(aItMEL, { "LR_NLOTE"		, ""																													, "M"	, "E1"		})			
aADD(aItMEL, { "LR_LOCALIZ"		, ""																													, "M"	, "E1"		})			
aADD(aItMEL, { "LR_DOC"	  		, "xx:_SALE:_HEADER:_OFFICIAL_BILL:TEXT"																				, "M"	, "E1"		})			
aADD(aItMEL, { "LR_SERIE"		, "xx:_SALE:_HEADER:_SERIE_OFFICIAL_BILL:TEXT"																			, "M"	, "E1"		})			
aADD(aItMEL, { "TYPESALE"		, "yy:_TYPE_SALE:TEXT"																									, "M"	, "E1"		})			
aADD(aItMEL, { "TXSEQUENCE"		, "zz:_SEQUENCE:TEXT"																									, "M"	, "A1"		})			
aADD(aItMEL, { "TAXTYPECOD"		, "zz:_TAX_TYPE_CODE:TEXT"																								, "M"	, "A1"		})			
aADD(aItMEL, { "TAXTYPE"		, "zz:_TAX_TYPE:TEXT"																									, "M"	, "A1"		})			
aADD(aItMEL, { "TAXAUTHORI"		, "zz:_TAX_AUTHORITY:TEXT"																								, "M"	, "A1"		})			
aADD(aItMEL, { "TAXABLEAMO"		, "Val(zz:_TAX_ABLE_AMOUNT:TEXT)"																						, "M"	, "A1"		})			
aADD(aItMEL, { "TAXAMOUNT"		, "Val(zz:_TAX_AMOUNT:TEXT)"																							, "M"	, "A1"		})			
aADD(aItMEL, { "TAXPERCENT"		, "Val(zz:_TAX_PERCENTAGE:TEXT)"																						, "M"	, "A1"		})			
aADD(aItMEL, { "LR_IDPROMO"		, "zz:_ID_PROMO:TEXT"																									, "M"	, "B1"		})			
aADD(aItMEL, { "L4_ITEM"		, 'IIf(Empty(yy:_METHOD_PAYMENT:TEXT ),"", yy:_SEQUENCE:TEXT)'															, "M"	, "E2"		})			
aADD(aItMEL, { "L4_VALOR"		, "Val(yy:_VALUE:TEXT)"																									, "M"	, "E2"		})			
aADD(aItMEL, { "L4_FORMA"		, "yy:_METHOD_PAYMENT:TEXT"																								, "M"	, "E2"		})			
aADD(aItMEL, { "L4_PARCTEF"		, "yy:_CONDITION_PAYMENT:TEXT"																							, "M"	, "E2"		})			
aADD(aItMEL, { "L4_ADMINIS"		, "yy:_ADMIN_FINAN:TEXT"																								, "M"	, "E2"		})			
aADD(aItMEL, { "L4_NUMCART"		, "yy:_NUMBER_CARD:TEXT"																								, "M"	, "E2"		})			
aADD(aItMEL, { "L4_OBS"			, "yy:_NOTES:TEXT"																										, "M"	, "E2"		})			
aADD(aItMEL, { "L4_TIPCART"		, "yy:_TYPE_CARD:TEXT"																									, "M"	, "E2"		})			
aADD(aItMEL, { "L4_MOEDA"		, "Val(yy:_CURRENCY:TEXT)"																								, "M"	, "E2"		})			
aADD(aItMEL, { "L4_CGC"			, "yy:_CUIT:TEXT"																										, "M"	, "E2"		})			
aADD(aItMEL, { "L4_NOMECLI"		, "yy:_NAME_CUSTOMER:TEXT"																								, "M"	, "E2"		})			
aADD(aItMEL, { "L4_TROCO"		, "Val(yy:_CHANGE:TEXT)"																								, "M"	, "E2"		})			
aADD(aItMEL, { "L4_DESPRC"		, "Val(yy:_DISCOUNT:TEXT)"																								, "M"	, "E2"		})			
aADD(aItMEL, { "L4_VLMOED1"		, "Val(yy:_VALUE_CURRENCY_1:TEXT)"																						, "M"	, "E2"		})			
aADD(aItMEL, { "L4_DATA"		, 'IIf(Empty(yy:_METHOD_PAYMENT:TEXT ),"", CtoD(xx:_SALE:_HEADER:_DT_SALE:TEXT))'										, "M"	, "E2"		})			
aADD(aItMEL, { "L4_FORMAID"		, ""																													, "M"	, "E2"		})			
aADD(aItMEL, { "SEQUENCE"		, "yy:_SEQUENCE:TEXT"																									, "M"	, "E4"		})	
aADD(aItMEL, { "TAXTYPECOD"		, "yy:_TAX_TYPE_CODE:TEXT"																								, "M"	, "E4"		})	
aADD(aItMEL, { "TAXTYPE"		, "yy:_TAX_TYPE:TEXT"																									, "M"	, "E4"		})	
aADD(aItMEL, { "TAXAUTHORI"		, "yy:_TAX_AUTHORITY:TEXT"																								, "M"	, "E4"		})	
aADD(aItMEL, { "TAXABLEAMO"		, "Val(yy:_TAX_ABLE_AMOUNT:TEXT)"																						, "M"	, "E4"		})	
aADD(aItMEL, { "TAXAMOUNT"		, "Val(yy:_TAX_AMOUNT:TEXT)"																							, "M"	, "E4"		})	
aADD(aItMEL, { "TAXPERCENT"		, "Val(yy:_TAX_PERCENTAGE:TEXT)"																						, "M"	, "E4"		})	
aADD(aItMEL, { "MDJ_FILIAL"		, "yy:_ID_BRANCH:TEXT"																									, "M"	, "E3"		})	
aADD(aItMEL, { "MDJ_DOC"		, "yy:_NCC_NUMBER:TEXT"																									, "M"	, "E3"		})	
aADD(aItMEL, { "MDJ_SERIE"		, "yy:_NCC_SERIE:TEXT"																									, "M"	, "E3"		})	
aADD(aItMEL, { "MDJ_CREDIT"		, "Val(yy:_VALUE_TOTAL:TEXT)"																							, "M"	, "E3"		})	
aADD(aItMEL, { "MDJ_CLIENT"		, "yy:_ID_CUSTOMER:TEXT"																								, "M"	, "E3"		})	
aADD(aItMEL, { "MDJ_LOJA"		, "yy:_RETAIL_STORE_CUSTOMER:TEXT"																						, "M"	, "E3"		})	
aADD(aItMEL, { "MDJ_DTVAL"		, "CtoD(yy:_DT_VALID_NCC:TEXT)"																							, "M"	, "E3"		})	
aADD(aItMEL, { "MDJ_NCCUSA"		, "yy:_NCC_NUMBER:TEXT"																									, "M"	, "E3"		})	
aADD(aItMEL, { "MDJ_NUMORC"		, ""																													, "M"	, "E3"		})	
aADD(aItMEL, { "MDJ_OPER"		, ""																													, "M"	, "E3"		})	
aADD(aItMEL, { "L4_CHEQID"		, ""																													, "M"	, "E2"		})	
aADD(aItMEL, { "LQ_DOC"			, "xx:_SALE:_HEADER:_OFFICIAL_BILL:TEXT"																				, "M"	, ""		})	
aADD(aItMEL, { "LQ_SERIE"		, "xx:_SALE:_HEADER:_SERIE_OFFICIAL_BILL:TEXT"																			, "M"	, ""		})	

//Monta campos MEL
aMEL := LJARRMEL(cWS,cMetod,cAlias,aItMEL)

//Realiza a Carga da Integracao
LJGrvCrg(aMDY,aMEL)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJTENDER
Realiza a carga da entrada de troco e sangria - WSTENDER	

@author  Totvs Varejo
@since   30/07/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJTENDER()

Local aMDY		:= {}		// Array com os campos da MDY
Local aMEL		:= {} 		// Array com os campos da MDY
Local aItMEL	:= {}		// Array com os campos do server
Local cECSEQ  	:= ""		// Sequencia
Local cECNVL	:= ""		// Nivel
Local cWS		:= ""		// Webservice
Local cMetod	:= ""		// Metodo
Local cAlias	:= ""		// Alias
Local cIndx		:= ""		// Indice do alias
Local cFuncExc	:= ""		// Funcao para ExecAuto
Local cECESTR	:= ""		// Estrutura array

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TENDER - Sangria ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Variaveis especificas de cada WS+Metodo
cECSEQ  	:= "0070" 						// Sequencial - Ultimo metodo + 1 + 0
cECNVL		:= "07"							// Sequencial - Ultimo metodo + 1
cWS			:= "WSTENDER"					// Nome do WS
cMetod		:= "TENDERPICKUP"				// Metodo do WS
cAlias		:= "SE5"						// Alias utilizado
cIndx		:= "01"							// Indice do alias
cFuncExc	:= "LOJA753"					// Rotina para ExecAuto
cECESTR		:= ""							// Estrutura montagem do array

//Monta array com os campos da MDY
aMDY := LJARRMDY(cECSEQ,cECNVL,cWS,cMetod,cAlias,cIndx,cFuncExc,cECESTR,.T.)

//Relaciona os campos e as TAGs
//			   |Campo Protheus|	Preenchimento										| Tipo	| Estrut.|
aADD(aItMEL, { "cCodOrigem"	   , "AllTrim(xx:_PICKUP:_CASH_ORIGIN:TEXT)" 			, "M"	, ""	} )
aADD(aItMEL, { "cCodDestin"    , "AllTrim(xx:_PICKUP:_CASH_WHITHER:TEXT)"  			, "M"	, ""	} )
aADD(aItMEL, { "nDinheir"      , "Val(xx:_PICKUP:_VL_CASH:TEXT)"      	 			, "M"	, ""	} )
aADD(aItMEL, { "nCheques"      , "Val(xx:_PICKUP:_VL_CHECKS:TEXT)"    				, "M"	, ""	} )
aADD(aItMEL, { "nCartao"       , "Val(xx:_PICKUP:_VL_CARD:TEXT)"     	 			, "M"	, ""	} )
aADD(aItMEL, { "nVlrDebi"      , "Val(xx:_PICKUP:_VL_DEBIT:TEXT)"     				, "M"	, ""	} )
aADD(aItMEL, { "nFinanc"       , "Val(xx:_PICKUP:_VL_FINANCED:TEXT)"  				, "M"	, ""	} )
aADD(aItMEL, { "nConveni"      , "Val(xx:_PICKUP:_VL_CONVENTIO:TEXT)" 				, "M"	, ""	} )
aADD(aItMEL, { "nVales"        , "Val(xx:_PICKUP:_VL_VOUCHERS:TEXT)"  				, "M"	, ""	} )
aADD(aItMEL, { "nOutros"       , "Val(xx:_PICKUP:_VL_OTHER:TEXT)"    				, "M"	, ""	} )

//Monta campos MEL
aMEL := LJARRMEL(cWS,cMetod,cAlias,aItMEL)

//Realiza a Carga da Integracao
LJGrvCrg(aMDY,aMEL)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TENDER - Entrada de Troco ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aMDY	:= {}
aMEL	:= {}
aItMEL	:= {}

//Variaveis especificas de cada WS+Metodo
cECSEQ  	:= "0080" 						// Sequencial - Ultimo metodo + 1 + 0
cECNVL		:= "08"							// Sequencial - Ultimo metodo + 1
cWS			:= "WSTENDER"					// Nome do WS
cMetod		:= "TENDERLOAN"					// Metodo do WS
cAlias		:= "SE5"						// Alias utilizado
cIndx		:= "01"							// Indice do alias
cFuncExc	:= "LOJA753"					// Rotina para ExecAuto
cECESTR		:= ""							// Estrutura montagem do array

//Monta array com os campos da MDY
aMDY := LJARRMDY(cECSEQ,cECNVL,cWS,cMetod,cAlias,cIndx,cFuncExc,cECESTR,.T.)

//Relaciona os campos e as TAGs
//			   |Campo Protheus|	Preenchimento										| Tipo	| Estrut.|
aADD(aItMEL, { "cCodOrigem"	   , "AllTrim(xx:_LOAN:_CASH_WHITHER:TEXT)" 			, "M"	, ""	} )
aADD(aItMEL, { "cCodDestin"    , "AllTrim(xx:_LOAN:_CASH_ORIGIN:TEXT)"  			, "M"	, ""	} )
aADD(aItMEL, { "nDinheir"      , "Val(xx:_LOAN:_VL_CASH:TEXT)"      	 			, "M"	, ""	} )
aADD(aItMEL, { "nCheques"      , "Val(xx:_LOAN:_VL_CHECKS:TEXT)"    				, "M"	, ""	} )
aADD(aItMEL, { "nCartao"       , "Val(xx:_LOAN:_VL_CARD:TEXT)"  	   	 			, "M"	, ""	} )
aADD(aItMEL, { "nVlrDebi"      , "Val(xx:_LOAN:_VL_DEBIT:TEXT)"     				, "M"	, ""	} )
aADD(aItMEL, { "nFinanc"       , "Val(xx:_LOAN:_VL_FINANCED:TEXT)"  				, "M"	, ""	} )
aADD(aItMEL, { "nConveni"      , "Val(xx:_LOAN:_VL_CONVENTIO:TEXT)" 				, "M"	, ""	} )
aADD(aItMEL, { "nVales"        , "Val(xx:_LOAN:_VL_VOUCHERS:TEXT)"  				, "M"	, ""	} )
aADD(aItMEL, { "nOutros"       , "Val(xx:_LOAN:_VL_OTHER:TEXT)"	    				, "M"	, ""	} )

//Monta campos MEL
aMEL := LJARRMEL(cWS,cMetod,cAlias,aItMEL)

//Realiza a Carga da Integracao
LJGrvCrg(aMDY,aMEL)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJPROMO
Realiza a carga do cabec. Promo (WSPROMO) 

@author  Totvs Varejo
@since   30/07/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJPROMO()

Local aMDY		:= {}		// Array com os campos da MDY
Local aMEL		:= {} 		// Array com os campos da MDY
Local aItMEL	:= {}		// Array com os campos do server
Local cECSEQ  	:= ""		// Sequencia
Local cECNVL	:= ""		// Nivel
Local cWS		:= ""		// Webservice
Local cMetod	:= ""		// Metodo
Local cAlias	:= ""		// Alias
Local cIndx		:= ""		// Indice do alias
Local cFuncExc	:= ""		// Funcao para ExecAuto
Local cECESTR	:= ""		// Estrutura array

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PROMO - NewPromo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Variaveis especificas de cada WS+Metodo
cECSEQ  	:= "0090" 						// Sequencial - Ultimo metodo + 1 + 0
cECNVL		:= "09"							// Sequencial - Ultimo metodo + 1
cWS			:= "WSPROMO"					// Nome do WS
cMetod		:= "NEWPROMO"					// Metodo do WS
cAlias		:= "MEI"						// Alias utilizado
cIndx		:= "01"							// Indice do alias
cFuncExc	:= "LOJA754"					// Rotina para ExecAuto
cECESTR		:= ""							// Estrutura montagem do array

//Monta array com os campos da MDY
aMDY := LJARRMDY(cECSEQ,cECNVL,cWS,cMetod,cAlias,cIndx,cFuncExc,cECESTR,.T.)

//Relaciona os campos e as TAGs
//			   |Campo Protheus|	Preenchimento										| Tipo	| Estrut.|
aADD(aItMEL, { "MEI_FILIAL"		, "AllTrim(xx:_PROMO:_ID_BRANCH:TEXT)"				, "M"	, ""	})
aADD(aItMEL, { "MEI_CODREG"	 	, "AllTrim(xx:_PROMO:_ID_PROMO:TEXT)"      			, "M"	, ""	})
aADD(aItMEL, { "MEI_DESCRI"	 	, "AllTrim(xx:_PROMO:_DESC_PROMO:TEXT)"    			, "M"	, ""	})
aADD(aItMEL, { "MEI_LOJA"  		, "AllTrim(xx:_PROMO:_RETAIL_STORE:TEXT)"  			, "M"	, ""	})
aADD(aItMEL, { "MEI_DATDE" 		, "CtoD(xx:_PROMO:_DT_INITIAL:TEXT)"  				, "M"	, ""	})
aADD(aItMEL, { "MEI_DATATE" 	, "CtoD(xx:_PROMO:_DT_FINAL:TEXT)"  				, "M"	, ""	})
aADD(aItMEL, { "MEI_PROMO"  	, "1"  												, "M"	, ""	})

//Monta campos MEL
aMEL := LJARRMEL(cWS,cMetod,cAlias,aItMEL)

//Realiza a Carga da Integracao
LJGrvCrg(aMDY,aMEL)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJREDUCZ
Realiza a carga da reducao Z (WSINFORMATIONZ)

@author  Totvs Varejo
@since   30/07/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJREDUCZ()

Local aMDY		:= {}		// Array com os campos da MDY
Local aMEL		:= {} 		// Array com os campos da MDY
Local aItMEL	:= {}		// Array com os campos do server
Local cECSEQ  	:= ""		// Sequencia
Local cECNVL	:= ""		// Nivel
Local cWS		:= ""		// Webservice
Local cMetod	:= ""		// Metodo
Local cAlias	:= ""		// Alias
Local cIndx		:= ""		// Indice do alias
Local cFuncExc	:= ""		// Funcao para ExecAuto
Local cECESTR	:= ""		// Estrutura array

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³WSINFORMATIONZ - NEWINFORMATION ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Variaveis especificas de cada WS+Metodo
cECSEQ  	:= "0100" 						// Sequencial - Ultimo metodo + 1 + "0"
cECNVL		:= "10"							// Sequencial - Ultimo metodo + 1
cWS			:= "WSINFORMATIONZ"				// Nome do WS
cMetod		:= "NEWINFORMATION"			  	// Metodo do WS
cAlias		:= "SFI"						// Alias utilizado
cIndx		:= "01"							// Indice do alias
cFuncExc	:= "LOJA755"					// Rotina para ExecAuto
cECESTR		:= ""							// Estrutura montagem do array


//Monta array com os campos da MDY
aMDY := LJARRMDY(cECSEQ,cECNVL,cWS,cMetod,cAlias,cIndx,cFuncExc,cECESTR,.T.)

//Relaciona os campos e as TAGs
//			   |Campo Protheus|	Preenchimento											| Tipo	| Estrut.|
aADD(aItMEL , { "FI_PDV" 	  	, "AllTrim(xx:_INFORMATIONZ:_PDV_NUMBER:TEXT)"		 	, "M"	, ""	} )
aADD(aItMEL , { "FI_SERPDV" 	, "AllTrim(xx:_INFORMATIONZ:_PDV_SERIES:TEXT)"       	, "M"	, ""	} )
aADD(aItMEL , { "FI_NUMREDZ"	, "AllTrim(xx:_INFORMATIONZ:_NUM_INFORMATIONZ:TEXT)" 	, "M"	, ""	} )
aADD(aItMEL , { "FI_GTFINAL" 	, "AllTrim(xx:_INFORMATIONZ:_INITIAL_TOT:TEXT)"      	, "M"	, ""	} )
aADD(aItMEL , { "FI_NUMFIM" 	, "AllTrim(xx:_INFORMATIONZ:_FINAL_NUM_FISCAL:TEXT)" 	, "M"	, ""	} )
aADD(aItMEL , { "FI_CANCEL" 	, "AllTrim(xx:_INFORMATIONZ:_CANC_VL:TEXT)"          	, "M"	, ""	} )
aADD(aItMEL , { "FI_VALCON" 	, "AllTrim(xx:_INFORMATIONZ:_ACCNT_VL:TEXT)"         	, "M"	, ""	} )
aADD(aItMEL , { "FI_DESC" 		, "AllTrim(xx:_INFORMATIONZ:_DISCOUNTS:TEXT)"        	, "M"	, ""	} )
aADD(aItMEL , { "FI_SUBTRIB" 	, "AllTrim(xx:_INFORMATIONZ:_TAX_SUBST:TEXT)"        	, "M"	, ""	} )
aADD(aItMEL , { "FI_ISENTO" 	, "AllTrim(xx:_INFORMATIONZ:_EXEMPT:TEXT)"           	, "M"	, ""	} )
aADD(aItMEL , { "FI_NTRIB" 		, "AllTrim(xx:_INFORMATIONZ:_NOT_TAXED:TEXT)"        	, "M"	, ""	} )
aADD(aItMEL , { "FI_PERCFIS" 	, "AllTrim(xx:_INFORMATIONZ:_VALUE_PERC:TEXT)"       	, "M"	, ""	} )
aADD(aItMEL , { "FI_COO" 		, "AllTrim(xx:_INFORMATIONZ:_OPER_ORDER_COUNT:TEXT)" 	, "M"	, ""	} )
aADD(aItMEL , { "FI_OUTROSR" 	, "AllTrim(xx:_INFORMATIONZ:_OTHER_REC:TEXT)"        	, "M"	, ""	} )
aADD(aItMEL , { "FI_ISS" 		, "AllTrim(xx:_INFORMATIONZ:_ISS_BASE:TEXT)"         	, "M"	, ""	} )
aADD(aItMEL , { "FI_CRO" 		, "AllTrim(xx:_INFORMATIONZ:_RESTART_TRANSAC:TEXT)"  	, "M"	, ""	} )
aADD(aItMEL , { "FI_DTMOVTO" 	, "CtoD(xx:_INFORMATIONZ:_DT_MOVEMENT:TEXT)"     	 	, "M"	, ""	} )
aADD(aItMEL , { "FI_CRO" 		, "AllTrim(xx:_INFORMATIONZ:_INIT_NUM_FISCAL:TEXT)"  	, "M"	, ""	} )
aADD(aItMEL , { "FI_GTINI"		, "Val(xx:_INFORMATIONZ:_INITIAL_TOT:TEXT)"      	 	, "M"	, ""	} )
aADD(aItMEL , { "FI_MD5TRIB" 	, "LjxPAFMD5('SFI')" 								 	, "M"	, ""	} )
aADD(aItMEL , { "FI_DTREDZ" 	, "CtoD(xx:_INFORMATIONZ:_DT_INFORMATIONZ:TEXT)"  	 	, "M"	, ""	} )
aADD(aItMEL , { "FI_NUMINI" 	, "AllTrim(xx:_INFORMATIONZ:_INIT_NUM_FISCAL:TEXT)"  	, "M"	, ""	} )
aADD(aItMEL , { "FI_IVANCC" 	, "AllTrim(xx:_INFORMATIONZ:_IVA_NCC:TEXT)"  		 	, "M"	, ""	} )
aADD(aItMEL , { "FI_NCREDA" 	, "AllTrim(xx:_INFORMATIONZ:_NCC_A:TEXT)"  	    	 	, "M"	, ""	} )
aADD(aItMEL , { "FI_NCRED" 		, "AllTrim(xx:_INFORMATIONZ:_NCC_VALUE:TEXT)"    	 	, "M"	, ""	} )
aADD(aItMEL , { "FI_IINTNCC" 	, "AllTrim(xx:_INFORMATIONZ:_IINT_NCC:TEXT)"    	 	, "M"	, ""	} )
aADD(aItMEL , { "FI_PERCNCC" 	, "AllTrim(xx:_INFORMATIONZ:_PERC_NCC:TEXT)"    	 	, "M"	, ""	} )
aADD(aItMEL , { "FI_FILIAL" 	, "AllTrim(xx:_INFORMATIONZ:_ID_BRANCH:TEXT)"    	 	, "M"	, ""	} )	

//Monta campos MEL
aMEL := LJARRMEL(cWS,cMetod,cAlias,aItMEL)

//Realiza a Carga da Integracao
LJGrvCrg(aMDY,aMEL)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJCASHMOV
Realiza a carga dos Movimentos de Caixa - WSCASHMOVEMENT

@author  Totvs Varejo
@since   30/07/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJCASHMOV()

Local aMDY		:= {}		// Array com os campos da MDY
Local aMEL		:= {} 		// Array com os campos da MDY
Local aItMEL	:= {}		// Array com os campos do server
Local cECSEQ  	:= ""		// Sequencia
Local cECNVL	:= ""		// Nivel
Local cWS		:= ""		// Webservice
Local cMetod	:= ""		// Metodo
Local cAlias	:= ""		// Alias
Local cIndx		:= ""		// Indice do alias
Local cFuncExc	:= ""		// Funcao para ExecAuto
Local cECESTR	:= ""		// Estrutura array

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Movimentos de Caixa - Abertura³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Variaveis especificas de cada WS+Metodo
cECSEQ  	:= "0110" 						// Sequencial - Ultimo metodo + 1 + 0
cECNVL		:= "11"							// Sequencial - Ultimo metodo + 1
cWS			:= "WSCASHMOVEMENT"				// Nome do WS
cMetod		:= "OPENCASH"			  		// Metodo do WS
cAlias		:= "SLW"				 		// Alias utilizado
cIndx		:= "02"							// Indice do alias
cFuncExc	:= "LOJA756"					// Rotina para ExecAuto
cECESTR		:= ""							// Estrutura montagem do array

//Monta array com os campos da MDY
aMDY := LJARRMDY(cECSEQ,cECNVL,cWS,cMetod,cAlias,cIndx,cFuncExc,cECESTR,.T.)

//Relaciona os campos e as TAGs
//			   |Campo Protheus|	Preenchimento											| Tipo	| Estrut.|
aADD(aItMEL, { "LW_FILIAL" 		, "AllTrim(xx:_OPENCASH:_ID_BRANCH:TEXT)"		  		, "M"	, ""	} )
aADD(aItMEL, { "LW_PDV"	  		, "AllTrim(xx:_OPENCASH:_PDV_NUMBER:TEXT)"  			, "M"	, ""	} )
aADD(aItMEL, { "LW_OPERADO"	 	, "AllTrim(xx:_OPENCASH:_ID_OPERATOR:TEXT)"	 			, "M"	, ""	} )
aADD(aItMEL, { "LW_DTABERT"		, "CtoD(xx:_OPENCASH:_DT_OPEN:TEXT)"					, "M"	, ""	} )
aADD(aItMEL, { "LW_HRABERT"  	, "AllTrim(xx:_OPENCASH:_TIME_OPEN:TEXT)"				, "M"	, ""	} )
aADD(aItMEL, { "LW_SERIE"    	, "AllTrim(xx:_OPENCASH:_SERIES:TEXT)"					, "M"	, ""	} )
aADD(aItMEL, { "LW_NUMINI"   	, "AllTrim(xx:_OPENCASH:_INITIAL_NUMBER:TEXT)"			, "M"	, ""	} )
aADD(aItMEL, { "LW_ESTACAO"  	, "AllTrim(xx:_OPENCASH:_ID_STATION:TEXT)"				, "M"	, ""	} )

//Monta campos MEL
aMEL := LJARRMEL(cWS,cMetod,cAlias,aItMEL)

//Realiza a Carga da Integracao
LJGrvCrg(aMDY,aMEL)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Movimentos de Caixa - Fechamento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aMDY	:= {}
aMEL	:= {} 
aItMEL	:= {}

//Variaveis especificas de cada WS+Metodo
cECSEQ  	:= "0120" 						// Sequencial - Ultimo metodo + 1 + 0
cECNVL		:= "12"							// Sequencial - Ultimo metodo + 1
cWS			:= "WSCASHMOVEMENT"				// Nome do WS
cMetod		:= "CLOSECASH"			  		// Metodo do WS
cAlias		:= "SLW"				 		// Alias utilizado
cIndx		:= "02"							// Indice do alias
cFuncExc	:= "LOJA756"					// Rotina para ExecAuto
cECESTR		:= ""							// Estrutura montagem do array

//Monta array com os campos da MDY
aMDY := LJARRMDY(cECSEQ,cECNVL,cWS,cMetod,cAlias,cIndx,cFuncExc,cECESTR,.T.)

//Relaciona os campos e as TAGs
//			   |Campo Protheus|	Preenchimento											| Tipo	| Estrut.|
aADD(aItMEL, { "LW_FILIAL"		, "AllTrim(xx:_CLOSECASH:_ID_BRANCH:TEXT)" 				, "M"	, ""	} )
aADD(aItMEL, { "LW_PDV"     	, "AllTrim(xx:_CLOSECASH:_PDV_NUMBER:TEXT)"				, "M"	, ""	} )
aADD(aItMEL, { "LW_OPERADO"  	, "AllTrim(xx:_CLOSECASH:_ID_OPERATOR:TEXT)"			, "M"	, ""	} )
aADD(aItMEL, { "LW_DTABERT" 	, "CtoD(xx:_CLOSECASH:_DT_OPEN:TEXT)"					, "M"	, ""	} )
aADD(aItMEL, { "LW_DTFECHA"  	, "CtoD(xx:_CLOSECASH:_DT_CLOSE:TEXT)"					, "M"	, ""	} )
aADD(aItMEL, { "LW_HRFECHA"  	, "AllTrim(xx:_CLOSECASH:_TIME_CLOSE:TEXT)"				, "M"	, ""	} )
aADD(aItMEL, { "LW_NUMFIM"   	, "AllTrim(xx:_CLOSECASH:_FINAL_NUMBER:TEXT)"			, "M"	, ""	} )
aADD(aItMEL, { "LW_ESTACAO"  	, "AllTrim(xx:_CLOSECASH:_ID_STATION:TEXT)"				, "M"	, ""	} )

//Monta campos MEL
aMEL := LJARRMEL(cWS,cMetod,cAlias,aItMEL)

//Realiza a Carga da Integracao
LJGrvCrg(aMDY,aMEL)

Return 

//--------------------------------------------------------
/*/{Protheus.doc} LJCONFCXA
Realiza a carga da Conferencia de Caixa - WSCASHAUDIT

@author  Totvs Varejo
@since   30/07/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJCONFCXA()

Local aMDY		:= {}		// Array com os campos da MDY
Local aMEL		:= {} 		// Array com os campos da MDY
Local aItMEL	:= {}		// Array com os campos do server
Local cECSEQ  	:= ""		// Sequencia
Local cECNVL	:= ""		// Nivel
Local cWS		:= ""		// Webservice
Local cMetod	:= ""		// Metodo
Local cAlias	:= ""		// Alias
Local cIndx		:= ""		// Indice do alias
Local cFuncExc	:= ""		// Funcao para ExecAuto
Local cECESTR	:= ""		// Estrutura array

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conferencia de caixa ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Variaveis especificas de cada WS+Metodo
cECSEQ  	:= "0130" 						// Sequencial - Ultimo metodo + 1 + 0
cECNVL		:= "13"							// Sequencial - Ultimo metodo + 1
cWS			:= "WSCASHAUDIT"				// Nome do WS
cMetod		:= "NEWAUDIT"			  		// Metodo do WS
cAlias		:= "SLT"				 		// Alias utilizado
cIndx		:= "01"							// Indice do alias
cFuncExc	:= "LOJA757"					// Rotina para ExecAuto
cECESTR		:= "E1|SLT|xx:_AUDIT:_METHODS_PAYS|xx:_PAY"	// Estrutura montagem do array

//Monta array com os campos da MDY
aMDY := LJARRMDY(cECSEQ,cECNVL,cWS,cMetod,cAlias,cIndx,cFuncExc,cECESTR,.T.)

//Relaciona os campos e as TAGs
//			   |Campo Protheus|	Preenchimento											| Tipo	| Estrut.|
aADD(aItMEL, { "LT_FILIAL"		, "AllTrim(xx:_AUDIT:_ID_BRANCH:TEXT)"		 			, "M"	, ""	} )
aADD(aItMEL, { "LT_OPERADO"		, "AllTrim(xx:_AUDIT:_ID_CASHIER:TEXT)"    			  	, "M"	, ""	} )
aADD(aItMEL, { "LT_DTFECHA"		, "CtoD(xx:_AUDIT:_DT_CLOSE:TEXT)"      			 	, "M"	, ""	} )
aADD(aItMEL, { "LT_DTMOV"		, "CtoD(xx:_AUDIT:_DT_MOVEMENT:TEXT)"   	  			, "M"	, ""	} )
aADD(aItMEL, { "LT_ESTACAO"		, "AllTrim(xx:_AUDIT:_ID_STATION:TEXT)"    	  			, "M"	, ""	} )
aADD(aItMEL, { "LT_PDV"			, "AllTrim(xx:_AUDIT:_ECF_CODE:TEXT)"      	  			, "M"	, ""	} )

aADD(aItMEL, { "LT_FORMPG"		, "AllTrim(yy:_METHOD_PAYMENT:TEXT)"	  				, "M"	, "E1"	} )
aADD(aItMEL, { "LT_VLRDIG"		, "Val(yy:_VALUE:TEXT)"          			 			, "M"	, "E1"	} )
aADD(aItMEL, { "LT_SANPAR"		, "Val(yy:_VALUE_EXHAUST:TEXT)"  			 			, "M"	, "E1"	} )
aADD(aItMEL, { "LT_AGENCIA"		, "AllTrim(yy:_BANK_BRANCH:TEXT)"   	  				, "M"	, "E1"	} )
aADD(aItMEL, { "LT_MOEDA"		, "Val(yy:_CURRENCY:TEXT)"       			 			, "M"	, "E1"	} )
aADD(aItMEL, { "LT_VLRAPU"		, "Val(yy:_VALUE_CALC:TEXT)"     			 			, "M"	, "E1"	} )
aADD(aItMEL, { "LT_ADMIFIN"		, "AllTrim(yy:_ADMIN_FINAN:TEXT)"   			  		, "M"	, "E1"	} )
aADD(aItMEL, { "LT_QTDE"		, "Val(yy:_SALES_AMOUNT:TEXT)"    		 				, "M"	, "E1"	} )

//Monta campos MEL
aMEL := LJARRMEL(cWS,cMetod,cAlias,aItMEL)

//Realiza a Carga da Integracao
LJGrvCrg(aMDY,aMEL)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJRETSALES
Realiza a carga de Venda - WSSALES

@author  Varejo
@since   30/07/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJRETSALES()

Local aMDY		:= {}		// Array com os campos da MDY
Local aMEL		:= {} 		// Array com os campos da MEL
Local cECSEQ  	:= ""		// Sequencia
Local cECNVL	:= ""		// Nivel
Local cWS		:= ""		// Webservice
Local cMetod	:= ""		// Metodo
Local cAlias	:= ""		// Alias
Local cIndx		:= ""		// Indice do alias
Local cFuncExc	:= ""		// Funcao para ExecAuto
Local cECESTR	:= ""		// Estrutura array

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conferencia de caixa ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Variaveis especificas de cada WS+Metodo
cECSEQ  	:= "0140" 						// Sequencial - Ultimo metodo + 1 + 0
cECNVL		:= "14"							// Sequencial - Ultimo metodo + 1
cWS			:= "WSSALES"					// Nome do WS
cMetod		:= "RETURNSALE"			   		// Metodo do WS
cAlias		:= "SE1"						// Alias utilizado
cIndx		:= "01"							// Indice do alias
cFuncExc	:= "LOJA775"					// Rotina para ExecAuto
cECESTR		:= ""

//Monta array com os campos da MDY - Nessa tabela cria somente o cabeçalho 
aMDY := LJARRMDY(cECSEQ,cECNVL,cWS,cMetod,cAlias,cIndx,cFuncExc,cECESTR,.F.)

//Realiza a Carga da Integracao
LJGrvCrg(aMDY,aMEL)

Return

//--------------------------------------------------------------------
/*/{Protheus.doc} LJEscEmpresa
Função genérica para escolha de Empresa, montada pelo SM0

@return aRet Vetor contendo as seleções feitas.
             Se não for marcada nenhuma o vetor volta vazio

/*/
//--------------------------------------------------------------------
Static Function LJEscEmpresa()

//---------------------------------------------
// Parâmetro  nTipo
// 1 - Monta com Todas Empresas/Filiais
// 2 - Monta só com Empresas
// 3 - Monta só com Filiais de uma Empresa
//
// Parâmetro  aMarcadas
// Vetor com Empresas/Filiais pré marcadas
//
// Parâmetro  cEmpSel
// Empresa que será usada para montar seleção
//---------------------------------------------
Local   aRet      := {}
Local   aSalvAmb  := GetArea()
Local   aSalvSM0  := {}
Local   aVetor    := {}
Local   cMascEmp  := "??"
Local   cVar      := ""
Local   lChk      := .F.
Local   lOk       := .F.
Local   lTeveMarc := .F.
Local   oNo       := LoadBitmap( GetResources(), "LBNO" )
Local   oOk       := LoadBitmap( GetResources(), "LBOK" )
Local   oDlg, oChkMar, oLbx, oMascEmp, oSay
Local   oButDMar, oButInv, oButMarc, oButOk, oButCanc

Local   aMarcadas := {}


If !LJMyOpenSM0(.F.)
	Return aRet
EndIf


dbSelectArea( "SM0" )
aSalvSM0 := SM0->( GetArea() )
dbSetOrder( 1 )
dbGoTop()

While !SM0->( EOF() )

	If aScan( aVetor, {|x| x[2] == SM0->M0_CODIGO} ) == 0
		aAdd(  aVetor, { aScan( aMarcadas, {|x| x[1] == SM0->M0_CODIGO .and. x[2] == SM0->M0_CODFIL} ) > 0, SM0->M0_CODIGO, SM0->M0_CODFIL, SM0->M0_NOME, SM0->M0_FILIAL } )
	EndIf

	dbSkip()
End

RestArea( aSalvSM0 )

Define MSDialog  oDlg Title "" From 0, 0 To 280, 395 Pixel

oDlg:cToolTip := STR0043 //"Pantalla para Múltiplas Seleções de Sucursales/Filiais" 

oDlg:cTitle   := STR0044 //"Selecione a(s) Empresa(s) para Actualização" 

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", STR0045 Size 178, 095 Of oDlg Pixel //"Empresa" 
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], LJVerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0046 Message STR0047+ CRLF + STR0046 Size 40, 007 Pixel Of oDlg; //"Todos"###"Marca / Desmarca"+ CRLF + "Todos" 
on Click LJMarcaTodos( lChk, @aVetor, oLbx )

// Marca/Desmarca por mascara
@ 113, 51 Say   oSay Prompt STR0045 Size  40, 08 Of oDlg Pixel //"Empresa" 
@ 112, 80 MSGet oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message STR0048  Of oDlg //"Máscara Empresa ( ?? )" 
oSay:cToolTip := oMascEmp:cToolTip

@ 128, 10 Button oButInv    Prompt STR0049  Size 32, 12 Pixel Action ( LJInvSelecao( @aVetor, oLbx, @lChk, oChkMar ), LJVerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Inverter" 
Message STR0050 Of oDlg //"Inverter Seleção" 
oButInv:SetCss( CSSBOTAO )
@ 128, 50 Button oButMarc   Prompt STR0051    Size 32, 12 Pixel Action ( LJMarcaMas( oLbx, aVetor, cMascEmp, .T. ), LJVerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Marcar" 
Message STR0052 + CRLF + STR0053    Of oDlg //"Marcar usando" + CRLF + "máscara ( ?? )" 
oButMarc:SetCss( CSSBOTAO )
@ 128, 80 Button oButDMar   Prompt STR0054 Size 32, 12 Pixel Action ( LJMarcaMas( oLbx, aVetor, cMascEmp, .F. ), LJVerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Desmarcar" 
Message STR0055 + CRLF + STR0053 Of oDlg //"Desmarcar usando" + CRLF + "máscara ( ?? )" 
oButDMar:SetCss( CSSBOTAO )
@ 112, 157  Button oButOk   Prompt STR0056  Size 32, 12 Pixel Action (  LJRetSelecao( @aRet, aVetor ), oDlg:End()  ) ; //"Processar" 
Message STR0057 + CRLF + STR0058 Of oDlg //"Confirma a seleção e efetua" + CRLF + "o processamento" 
oButOk:SetCss( CSSBOTAO )
@ 128, 157  Button oButCanc Prompt STR0059   Size 32, 12 Pixel Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) ; //"Cancelar" 
Message STR0060 + CRLF + STR0061 Of oDlg //"Cancela o processamento" + CRLF + "e abandona a aplicação" 
oButCanc:SetCss( CSSBOTAO )

Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( "SM0" )
dbCloseArea()

Return  aRet

//--------------------------------------------------------------------
/*/{Protheus.doc} LJMarcaTodos
Função auxiliar para marcar/desmarcar todos os ítens do ListBox ativo

@param lMarca  Contéudo para marca .T./.F.
@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox
/*/
//--------------------------------------------------------------------
Static Function LJMarcaTodos( lMarca, aVetor, oLbx )          

Local  nI := 0

Default lMarca := .T.
Default aVetor := {}

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := lMarca
Next nI

oLbx:Refresh()

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} LJInvSelecao
Função auxiliar para inverter a seleção do ListBox ativo

@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox
/*/
//--------------------------------------------------------------------
Static Function LJInvSelecao( aVetor, oLbx )

Local  nI := 0

Default aVetor := {}

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := !aVetor[nI][1]
Next nI

oLbx:Refresh()

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} LJRetSelecao
Função auxiliar que monta o retorno com as seleções

@param aRet    Array que terá o retorno das seleções (é alterado internamente)
@param aVetor  Vetor do ListBox

/*/
//--------------------------------------------------------------------
Static Function LJRetSelecao( aRet, aVetor )

Local  nI    := 0

Default aRet   := {}
Default aVetor := {}

aRet := {}
For nI := 1 To Len( aVetor )
	If aVetor[nI][1]
		aAdd( aRet, { aVetor[nI][2] , aVetor[nI][3], aVetor[nI][2] +  aVetor[nI][3] } )
	EndIf
Next nI

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} LJMarcaMas
Função para marcar/desmarcar usando máscaras

@param oLbx     Objeto do ListBox
@param aVetor   Vetor do ListBox
@param cMascEmp Campo com a máscara (???)
@param lMarDes  Marca a ser atribuída .T./.F.
/*/
//--------------------------------------------------------------------
Static Function LJMarcaMas( oLbx, aVetor, cMascEmp, lMarDes )   

Local cPos1 := SubStr( cMascEmp, 1, 1 )
Local cPos2 := SubStr( cMascEmp, 2, 1 )
Local nPos  := oLbx:nAt
Local nZ    := 0  

Default aVetor 	 := {}
Default cMascEmp := ""
Default lMarDes  := .T.

For nZ := 1 To Len( aVetor )
	If cPos1 == "?" .or. SubStr( aVetor[nZ][2], 1, 1 ) == cPos1
		If cPos2 == "?" .or. SubStr( aVetor[nZ][2], 2, 1 ) == cPos2
			aVetor[nZ][1] := lMarDes
		EndIf
	EndIf
Next

oLbx:nAt := nPos
oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} LJVerTodos
Função auxiliar para verificar se estão todos marcados ou não

@param aVetor   Vetor do ListBox
@param lChk     Marca do CheckBox do marca todos (referncia)
@param oChkMar  Objeto de CheckBox do marca todos
/*/
//--------------------------------------------------------------------
Static Function LJVerTodos( aVetor, lChk, oChkMar )
Local lTTrue := .T.
Local nI     := 0             

Default aVetor  := {}
Default lChk	:= .T.


For nI := 1 To Len( aVetor )
	lTTrue := IIf( !aVetor[nI][1], .F., lTTrue )
Next nI

lChk := IIf( lTTrue, .T., .F. )
oChkMar:Refresh()

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} LJMyOpenSM0
Função de processamento abertura do SM0 modo exclusivo
Integracion Protheus x Synthesis
@author TOTVS Varejo
@since  19/09/2014
/*/
//--------------------------------------------------------------------
Static Function LJMyOpenSM0(lShared)

Local lOpen := .F.
Local nLoop := 0 
Default lShared := .T.

For nLoop := 1 To 20
	dbUseArea( .T., , "SIGAMAT.EMP", "SM0", lShared, .F. )

	If !Empty( Select( "SM0" ) )
		lOpen := .T.
		dbSetIndex( "SIGAMAT.IND" )
		Exit
	EndIf

	Sleep( 500 )

Next nLoop

If !lOpen
	MsgStop( STR0062 + ; //"Não foi possível a abertura da tabela " 
	IIf( lShared, STR0063, STR0064 ), STR0065 ) //"de empresas (SM0)."###"de empresas (SM0) de forma exclusiva."###"ATENÇÃO" 
EndIf

Return lOpen

//--------------------------------------------------------------------
/*/{Protheus.doc} LJLeLog
Função de leitura do LOG gerado com limitacao de string
Integracion Protheus x Synthesis
@author TOTVS Varejo
@since  19/09/2014
/*/
//--------------------------------------------------------------------
Static Function LJLeLog()

Local cRet  := ""
Local cFile := NomeAutoLog()
Local cAux  := ""

FT_FUSE( cFile )
FT_FGOTOP()

While !FT_FEOF()

	cAux := FT_FREADLN()

	If Len( cRet ) + Len( cAux ) < 1048000
		cRet += cAux + CRLF
	Else
		cRet += CRLF
		cRet += Replicate( "=" , 128 ) + CRLF
		cRet += STR0066 + CRLF //"Tamanho de exibição maxima do LOG alcançado."
		cRet += STR0067 + cFile + CRLF //"LOG Completo no arquivo "
		cRet += Replicate( "=" , 128 ) + CRLF
		Exit
	EndIf

	FT_FSKIP()
End

FT_FUSE()

Return cRet

