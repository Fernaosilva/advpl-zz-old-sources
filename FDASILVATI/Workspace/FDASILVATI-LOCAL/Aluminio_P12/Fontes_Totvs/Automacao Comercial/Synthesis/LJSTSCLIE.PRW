#INCLUDE "PROTHEUS.CH"     
#INCLUDE "LJSTSCLIE.CH"

#DEFINE CRLF Chr(13)+Chr(10)
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

#DEFINE CSSBOTAO	"QPushButton { color: #024670; "+;
"    border-image: url(rpo:fwstd_btn_nml.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"+;
"QPushButton:pressed {	color: #FFFFFF; "+;
"    border-image: url(rpo:fwstd_btn_prd.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"

//--------------------------------------------------------
/*/{Protheus.doc} LjStsClie
Rotina para realizar a carga  nas tabelas do motor para 
integracao com Synthesis

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------

User Function LjStsClie()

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

cDesc1    := STR0035 //"Esta faz a atualização das tabelas do motor de integração Protheus x Synthesis"
cDesc2    := STR0036 //"Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
cDesc3    := STR0037 //"usuários  ou  jobs utilizando  o sistema.  É EXTREMAMENTE recomendavél  que  se  faça um"
cDesc4    := STR0038 //"BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso "
cDesc5    := STR0039 //"ocorram eventuais falhas, esse backup possa ser restaurado."

// Mensagens de Tela Inicial
aAdd( aSay, cDesc1 )
aAdd( aSay, cDesc2 )
aAdd( aSay, cDesc3 )
aAdd( aSay, cDesc4 )
aAdd( aSay, cDesc5 )

// Botoes Tela Inicial
aAdd(  aButton, {  1, .T., { || lOk := .T., FechaBatch() } } )
aAdd(  aButton, {  2, .T., { || lOk := .F., FechaBatch() } } )
                       
cTitulo   := STR0040 //"ATUALIZACION LAS TABLAS MOTOR CLIENT INTEGRACION SYNTHESIS"

FormBatch(  cTitulo,  aSay,  aButton )

If lOk

	aMarcadas := LJEscEmpresa()

	If !Empty( aMarcadas )
		If MsgNoYes(STR0041, cTitulo ) //"Confirma a atualização dos dicionários ?" 
			oProcess := MsNewProcess():New( { | lEnd | lOk := LJSTSCLI( @lEnd, aMarcadas) }, STR0042, STR0043, .F. ) //"Atualizando"###"Aguarde, atualizando ..."
			oProcess:Activate()

			If lOk
				Final(STR0044) //"Atualização Concluída."
			Else
				Final(STR0045) //"Atualização não Realizada."
			EndIf
		Else
			MsgStop(STR0045, "LJSTSCLIE") //"Atualização não Realizada."
		EndIf

	Else
		MsgStop(STR0045, "LJSTSCLIE" ) //"Atualização não Realizada." 
	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} LJSTSCLI
Rotina para realizar a carga  nas tabelas do motor para 
integracao com Synthesis
@author TOTVS Varejo
@since  19/09/2014
/*/
//--------------------------------------------------------------------
Static Function LJSTSCLI( lEnd, aMarcadas)

Local   aInfo     := {}
Local   aRecnoSM0 := {}
Local   cAux      := ""
Local   cFile     := ""
Local   cFileLog  := ""
Local   cMask     := STR0046 + "(*.TXT)|*.txt|" //"Arquivos Texto"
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
				MsgStop( STR0047 + aRecnoSM0[nI][2] + STR0048 ) //"Atualização da empresa "###" não efetuada." 
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( Replicate( " ", 128 ) )
			AutoGrLog( STR0049 ) //"LOG DA ATUALIZAÇÃO DAS TABELAS" 
			AutoGrLog( Replicate( " ", 128 ) )
			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " " )
			AutoGrLog(STR0050) //" Dados Ambiente" 
			AutoGrLog( " --------------------" )
			AutoGrLog( STR0051 + cEmpAnt + "/" + cFilAnt ) //" Empresa / Sucursal...: " 
			AutoGrLog( STR0052 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) ) //" Nome Empresa.......: " 
			AutoGrLog( STR0053 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) ) //" Nome Filial........: " 
			AutoGrLog( STR0054 + DtoC( dDataBase ) ) //" DataBase...........: " 
			AutoGrLog( STR0055 + DtoC( Date() )  + " / " + Time() ) //" Data / Hora Ínicio.: " 
			AutoGrLog( STR0056 + GetEnvServer()  ) //" Environment........: " 
			AutoGrLog( STR0057 + GetSrvProfString( "StartPath", "" ) ) //" StartPath..........: " 
			AutoGrLog( STR0058 + GetSrvProfString( "RootPath" , "" ) ) //" RootPath...........: " 
			AutoGrLog( STR0059 + GetVersao(.T.) ) //" Versão.............: " 
			AutoGrLog( STR0060 + __cUserId + " " +  cUserName ) //" Usuário TOTVS .....: " 
			AutoGrLog( STR0061 + GetComputerName() ) //" Computer Name......: " 

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				AutoGrLog( " " )
				AutoGrLog( STR0062 ) //" Dados Thread" 
				AutoGrLog( " --------------------" )
				AutoGrLog( STR0063 + aInfo[nPos][1] ) //" Usuário da Rede....: " 
				AutoGrLog( STR0064 + aInfo[nPos][2] ) //" Estação............: " 
				AutoGrLog( STR0065 + aInfo[nPos][5] ) //" Programa Inicial...: " 
				AutoGrLog( STR0056 + aInfo[nPos][6] ) //" Environment........: " 
				AutoGrLog( STR0066 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) ) ) //" Conexão............: " 
			EndIf
			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " " )

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( STR0067 + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF ) //"Empresa : " 

			oProcess:SetRegua1( 8 )

			//------------------------------------
			// Atualiza as tabelas motor
			//------------------------------------
			oProcess:IncRegua1( STR0068 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Tablas Motor Client"        
			
			LjAtuClie()

			oProcess:IncRegua1( STR0068 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Tablas Motor Client" 
			oProcess:IncRegua2( STR0069 ) //"Actualizando las tablas" 

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( STR0070 + DtoC( Date() ) + " / " + Time() ) //" Fecha / Hora Final.: " 
			AutoGrLog( Replicate( "-", 128 ) )

			RpcClearEnv()

		Next nI

		cTexto := LJLeLog()

		Define Font oFont Name "Mono AS" Size 5, 12

		Define MsDialog oDlg Title STR0071 From 3, 0 to 340, 417 Pixel //"Atualização concluida." 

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
/*/{Protheus.doc} LjAtuClie
Função de processamento da gravacao das tabelas do motor client
@author Varejo
@since  24/09/2014
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function LjAtuClie()

Local aArea		:= GetArea()	// Armazena ultima area utilizada
Local cQryDel 	:= ""
Local cMsgDel 	:= ""
Local lRet		:= .T.

#IFNDEF TOP
	MsgAlert(STR0004) //"Ambiente não aceita esta implementação"
	lRet := .F.
#ELSE
	cMsgDel	:=	STR0001 + Chr(13)+Chr(10) //"Atencao: Todos os registros das tabelas Cabeçalho WS Server(MF1) e Campos WS Server(MF2) serao APAGADOS."
    cMsgDel	+=	STR0002 + Chr(13)+Chr(10) //"Recomendamos que faça copia das tabelas Cabeçalho WS Server(MF1) e Campos WS Server(MF2) antes de confirmar este aviso."
    cMsgDel	+=	STR0003 //"Tem certeza de que deseja prosseguir ?"
#ENDIF

If lRet .And. Msgyesno(cMsgDel)

	//Limpa MF1
   	dbSelectArea("MF1")

   	cQryDel := " DELETE FROM"
   	cQryDel += " " + RetSqlName("MF1") + " "

   	TCSqlExec(cQryDel)

   	TCRefresh(RetFileName("MF1"))

	//Limpa MF2
   	dbSelectArea("MF2")

   	cQryDel := " DELETE FROM"
   	cQryDel += " " + RetSqlName("MF2") + " "

   	TCSqlExec(cQryDel)

   	TCRefresh(RetFileName("MF2"))

	// Realiza a chamada das rotinas para carga de cada integracao
	
	//Cliente
	LJCLIENTE()
	
	//Fornecedor
	LJFORNEC()
	
	//Unidade de Medida
	LJUNMED()
	
	//Armazem
	LJARMAZ()
	
	//Cod.Barras
	LJCODBARR()
	
	//Estacao
	LJESTACAO()
	
	//Grd. Produtos - Cor
	LJGRDCOR()            
	
	//Grd. Produtos - Tamanho
	LJGRDTAM()
	
	//Categoria de produtos
	LJCATPRD()
	
	//Cadastro de Loja
	LJCADLOJA()
	
	//Produtos Complementares
	LJPRDCOMPL()
	
	//Produtos Similares
	LJPRDCSIML() 
	
	//Usuarios
	LJUSUARIO()
	
	//Param. por loja
	LJPARAMLJ()
	
	//Lista de Preco
	LJLISTAPRC()
	
	//Planos de pagamento x estacao
	LJPLPGEST()
	
	//Planos de pagamento x parcelas
	LJPLCTEST()
	        
	//Marcas
	LJMARCAS()
	
	//Prefixos Cartoes
	LJPREFIX()
	
	//Estoque
	LJESTOQ()
	
	//Impostos de Produto
	LJIMPPRD()
	
	// Jurisdicao Impositivas
	//LJJURIMP()
	
	// Impostos Internos
	LJIMPINT()
	
	// Impostos Variaveis
	LJIMPVAR()	
	
	// Tabelas Auxiliares
	LJTABAUX()
	
	//Forma Pagto. - TAB 24 SX5 <> CC OU CD
	LJFPAGTO()
	
	//Forma Pagto. - SAE = CC OU CD
	LJFPGSAE()
	
	// Impostos IVA(VAT)
	LJIMPVAT()
	
	//Parametros por estacao x forma de pagamento
	LJPAREST()
	
	//Categ. de Terminal
	LJCATTERM()
	
	//Produto
	LJPRODUTO()

	//Carga na tabela S1-Municipios SX5
	U_LJSTSCIUD()

	RestArea(aArea)

EndIf

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJGrvCrgCli
Rotina para gravacao das tabelas MF1 e MF2

@param aMF1		Array com os dados da MF1 
@param aMF2		Array com os dados da MF2 

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJGrvCrgCli(aMF1,aMF2)

Local aItMF2	:= {}			  		// Campos da tabela MEL
Local nFor 		:= 0	  				// Contador do For
Local cLastNum	:= 0	  	   			// Ultimo numero da MF2
Local cQry		:= ""					// Query para buscar o ultimo numero da MF2
Local cAls		:= GetNextAlias()		// Alias da query


//Busca o ultimo numero da sequencia da MF2
cQry := " Select Max(MF2_ECSEQ) SEQ "
cQry += " FROM " + RetSQLName("MF2") + " MF2 "
cQry += " WHERE "
cQry += " 		MF2.MF2_FILIAL = '" + FWXFilial("MF2") + "' "
cQry += " 	AND MF2.MF2_ECWS = '" + aMF1[aScan(aMF1,{ |x| x[1] == "MF1_ECWS"   } )][2] + "' "
cQry += "	AND MF2.MF2_ECMETO = '" + aMF1[aScan(aMF1,{ |x| x[1] == "MF1_ECMET1" } )][2] + "' "
cQry += " 	AND MF2.D_E_L_E_T_ = '' "

dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQry ), cAls, .F., .T. )

cLastNum :=(cAls)->SEQ

If Empty(cLastNum)
	cLastNum := STRZERO(0,4)
EndIf

(cAls)->( dbCloseArea() )

//Inclui Cabecalho da integracao - MF1
//Estrutura do array - { Campo,Valor }
dbSelectArea("MF1")
MF1->( dbSetOrder(1) )
RecLock("MF1",.T.)

	MF1->MF1_FILIAL		:= FWXFilial("MF1")
	MF1->MF1_ECFLAG		:= aMF1[aScan(aMF1,{ |x| x[1] == "MF1_ECFLAG" } )][2]
	MF1->MF1_ECTARF 	:= aMF1[aScan(aMF1,{ |x| x[1] == "MF1_ECTARF" } )][2]
	MF1->MF1_ECSEQ		:= aMF1[aScan(aMF1,{ |x| x[1] == "MF1_ECSEQ"  } )][2]
	MF1->MF1_ECWS  		:= aMF1[aScan(aMF1,{ |x| x[1] == "MF1_ECWS"   } )][2]
	MF1->MF1_ECORD 	 	:= aMF1[aScan(aMF1,{ |x| x[1] == "MF1_ECORD"  } )][2]
	MF1->MF1_ECMET1	 	:= aMF1[aScan(aMF1,{ |x| x[1] == "MF1_ECMET1" } )][2]
	MF1->MF1_ECCND1	 	:= aMF1[aScan(aMF1,{ |x| x[1] == "MF1_ECCND1" } )][2]
	MF1->MF1_ECRET1	 	:= aMF1[aScan(aMF1,{ |x| x[1] == "MF1_ECRET1" } )][2]
	MF1->MF1_ECDESC	 	:= aMF1[aScan(aMF1,{ |x| x[1] == "MF1_ECDESC" } )][2]
	MF1->MF1_ECFUNC	 	:= aMF1[aScan(aMF1,{ |x| x[1] == "MF1_ECFUNC" } )][2]
	MF1->MF1_ECQRY 	 	:= aMF1[aScan(aMF1,{ |x| x[1] == "MF1_ECQRY"  } )][2]
	MF1->MF1_ECPARM	 	:= aMF1[aScan(aMF1,{ |x| x[1] == "MF1_ECPARM" } )][2]
	MF1->MF1_ECALIA	 	:= aMF1[aScan(aMF1,{ |x| x[1] == "MF1_ECALIA" } )][2]
	MF1->MF1_ECIND 	 	:= aMF1[aScan(aMF1,{ |x| x[1] == "MF1_ECIND"  } )][2]
	MF1->MF1_ECINTR	 	:= aMF1[aScan(aMF1,{ |x| x[1] == "MF1_ECINTR" } )][2]
	MF1->MF1_STFLAG	 	:= aMF1[aScan(aMF1,{ |x| x[1] == "MF1_STFLAG" } )][2]
	MF1->MF1_MVPAR 	 	:= aMF1[aScan(aMF1,{ |x| x[1] == "MF1_MVPAR"  } )][2]
	MF1->MF1_ECDTEX	 	:= aMF1[aScan(aMF1,{ |x| x[1] == "MF1_ECDTEX" } )][2]
	
MF1->( MsUnLock() )


//Inclui itens da integracao - MEL
//Estrutura do Array - {Campo,Valor}
//Ultima posicao - Array com os itens da MF2
dbSelectArea("MF2")
MF2->( dbSetOrder(1) )

aItMF2 := aMF2[aScan(aMF2,{ |x| x[1] == "CAMPOS"})][2] 

// Faz looping pela quantidade de itens
For nFor := 1 to Len(aItMF2)

	cLastNum := Soma1(cLastNum)

	RecLock("MF2",.T.)
	
		MF2->MF2_FILIAL		:= FWXFilial("MF2")
		MF2->MF2_ECSEQ     	:= cLastNum
		MF2->MF2_ECWS      	:= aMF2[aScan(aMF2,{|x| x[1] = "MF2_ECWS" 	 } )][2]
		MF2->MF2_ECMETO    	:= aMF2[aScan(aMF2,{|x| x[1] = "MF2_ECMETO" } )][2]
		MF2->MF2_ECFLAG    	:= aMF2[aScan(aMF2,{|x| x[1] = "MF2_ECFLAG" } )][2]
		MF2->MF2_ECCOND    	:= aMF2[aScan(aMF2,{|x| x[1] = "MF2_ECCOND" } )][2]
		MF2->MF2_STFLAG    	:= aMF2[aScan(aMF2,{|x| x[1] = "MF2_STFLAG" } )][2]
		MF2->MF2_ECORD     	:= aMF2[aScan(aMF2,{|x| x[1] = "MF2_ECORD"  } )][2]
		MF2->MF2_ECTAG     	:= aItMF2[nFor][1]
		MF2->MF2_ECOBS     	:= aItMF2[nFor][2]
		MF2->MF2_ECVAL     	:= aItMF2[nFor][3]
		MF2->MF2_STRXML    	:= aItMF2[nFor][4]
		MF2->MF2_TPSTR     	:= aItMF2[nFor][5]
		MF2->MF2_LPMF3     	:= aItMF2[nFor][6]
		
	MF2->( MsUnLock() )

Next nFor

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJARRMF1
Rotina para montagem do array para gravacao da tabela MF1	

@param cSeqMt		Sequencia do metodo
@param cECOrd		Ordem de execucao
@param cDescr		Descricao do metodo
@param cQuery		Query para buscar os dados
@param cParam		Parametros de filtro
@param cAlsMt		Alias do metodo
@param cIndx		Indice utilizado no alias principal
@param cParX6		Parametros SX6
@param cDtEX		Campo de flag para atualizacao do registro

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

Local aMF1			:= {}

aADD(aMF1, { "MF1_ECFLAG"	 , "I" 									} )		// Status E-Commerce
aADD(aMF1, { "MF1_ECTARF"    , "A"                      		   	} )		// Tarefa
aADD(aMF1, { "MF1_ECSEQ"     , cSeqMt                   		   	} )		// Sequencia
aADD(aMF1, { "MF1_ECWS"      , "WSBRIDGE" 	            		   	} )		// Nome do WS
aADD(aMF1, { "MF1_ECORD"     , cECOrd                   		   	} )		// Ordem de execucao
aADD(aMF1, { "MF1_ECMET1"    , "EXECUTE"                		   	} )		// Metodo
aADD(aMF1, { "MF1_ECRET1"    , 'oWS:cReturn'    					} )		// Objeto de retorno
aADD(aMF1, { "MF1_ECDESC"    , cDescr				     		  	} )		// Descricao do WS
aADD(aMF1, { "MF1_ECFUNC"    , ""                       		  	} )		// Funcao de validacao
aADD(aMF1, { "MF1_ECQRY"     , cQuery                   		   	} )		// Query para buscar os dados
aADD(aMF1, { "MF1_ECPARM"    , cParam                   		   	} )		// Parametros de filtro
aADD(aMF1, { "MF1_ECALIA"    , cAlsMt		            		  	} )		// Alias utilizados
aADD(aMF1, { "MF1_ECIND"     , cIndx                  		     	} )		// Indice do alias principal
aADD(aMF1, { "MF1_ECINTR"    , ""                       		  	} )		// Utiliza intermediaria
aADD(aMF1, { "MF1_STFLAG"    , "A"                      		  	} )		// Status Synthesis
aADD(aMF1, { "MF1_MVPAR"     , cParX6                      		 	} )		// Parametros SX6
aADD(aMF1, { "MF1_ECDTEX"     , cDtEX		              			} )		// Campo para atualizacao de Flag
aADD(aMF1, { "MF1_ECCND1"     , "Lj742BrdVl(oWs:cReturn,@cMsgProc)"	} )		// Condicao de processamento

Return aMF1

//--------------------------------------------------------
/*/{Protheus.doc} LJARRMF2
Rotina para montagem do array para gravacao da tabela MF2	

@param cOrd			Ordem de execucao
@param aItMF2		Array com os itens da MF2

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJARRMF2(cOrd,aItMF2)

Local aMF2			:= {}

aADD(aMF2, { "MF2_ECWS"		, "WSBRIDGE"			  								} )		// Nome do WS
aADD(aMF2, { "MF2_ECMETO"   , "EXECUTE"                            					} )		// Metodo
aADD(aMF2, { "MF2_ECFLAG"   , "I"                                					} )		// Status E-Commerce
aADD(aMF2, { "MF2_ECCOND"   , "AllTrim(MF1->MF1_ECORD) == AllTrim(MF2->MF2_ECORD)"	} )		// Condicao para processamento
aADD(aMF2, { "MF2_STFLAG"   , "A"                                   				} )		// Status Synthesis
aADD(aMF2, { "MF2_ECORD"   ,  cOrd                                   				} )		// Ordem de execucao
aADD(aMF2, { "CAMPOS"		, aClone(aItMF2)                        				} )		// Campos

Return aMF2

//--------------------------------------------------------
/*/{Protheus.doc} LJFORNEC
Realiza a carga da integracao de fornecedor

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJFORNEC()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cPosicione	:= ""		// Variavel auxiliar para montagem de posicione
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0150"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "01"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0005						// "Integracao Fornecedor" - Descricao do metodo
cAlsMt 	:= "SA2"						// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= "A2_ECDTEX"					// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT SA2.R_E_C_N_O_ as SA2RECNO		"
cQuery += " FROM __SA2 SA2                          "
cQuery += " WHERE SA2.A2_FILIAL  = __FILIALSA2      "
cQuery += " AND   SA2.A2_POSFLAG  = '1'             "
cQuery += " AND	  SA2.A2_ECDTEX= ''   	            "
cQuery += " AND   SA2.D_E_L_E_T_ = ''               "
cQuery += " AND   SA2.A2_COD >= __PARAM01        "
cQuery += " AND   SA2.A2_COD <= __PARAM02        "

//Parametros de Filtro
cParam := '"             ","ZZZZZZZZZZZZZ"'

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{ "cService"					, ""			, '"supplier"'					, "2"		, ""			, .F.		} )			
aADD(aItMF2,{ "cRequest"					, "" 			, "@cStrXML"					, "2"		, ""			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"			, ""			, ""							, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         			, ""   			, "'createOrUpdate'"   			, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            			, ""   			, ""	   	        			, "1"		, "3"			, .F.	   	} )

aADD(aItMF2,{ "suppliers"					, "type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{ "supplier" 					, "type='bean'"	, ""	   	        			, "1"		, "5"			, .T.		} )

aADD(aItMF2,{"code"							,""				, 'AllTrim(SA2->A2_COD)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"name"                         ,""				, 'AllTrim(SA2->A2_NOME)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"fantasyName"                  ,""				, 'AllTrim(SA2->A2_NREDUZ)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"address"                      ,""				, 'LJ742ENDR("SA2")'			, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"phone"                        ,""				, 'AllTrim(SA2->A2_TEL)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"email"                        ,""				, 'AllTrim(SA2->A2_EMAIL)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"fiscalId"                     ,""				, 'AllTrim(SA2->A2_CGC)'		, "1"		, "1"			, .F.		} )

cPosicione := 'Iif(SA2->A2_MSBLQL == "1","false","true")' 
aADD(aItMF2,{"activeFlag"                   ,""				, cPosicione					, "1"		, "1"			, .F.		} )

// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJUNMED
Realiza a carga da integracao de unidades de medida

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJUNMED()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro
Local cPosicione 	:= ""       // Variavel posicione

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0160"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "02"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0006						// Descricao do metodo - "Integracao Unid Medida"
cAlsMt 	:= "SAH"						// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= "AH_POSDTEX"					// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT SAH.R_E_C_N_O_ as SAHRECNO		"
cQuery += " FROM __SAH SAH                          "
cQuery += " WHERE SAH.AH_FILIAL  = __FILIALSAH      "
cQuery += " AND   SAH.AH_POSFLAG  = '1'             "
cQuery += " AND	  SAH.AH_POSDTEX = ''               "
cQuery += " AND   SAH.D_E_L_E_T_ = ''               "
cQuery += " AND   SAH.AH_UNIMED >= __PARAM01        "
cQuery += " AND   SAH.AH_UNIMED <= __PARAM02        "

//Parametros de Filtro
cParam := '"  ","ZZ"'

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{ "cService"					, ""			, '"uom"'				 		, "2"		, ""			, .F.		} )			
aADD(aItMF2,{ "cRequest"					, "" 			, "@cStrXML"					, "2"		, ""			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"			, ""			, ""							, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         			, ""   			, "'createOrUpdate'"   			, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            			, ""   			, ""	   	        			, "1"		, "3"			, .F.	   	} )

aADD(aItMF2,{ "uoms"						, "type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{ "uom" 			   			, "type='bean'"	, ""	   	        			, "1"		, "5" 			, .T.		} )

aADD(aItMF2,{"code"							,""				,'AllTrim(SAH->AH_UNIMED)'		, "1"		, "1"  			, .F.		} )
aADD(aItMF2,{"name"                         ,""				,'AllTrim(SAH->AH_UMRES)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"decQty"                       ,""				,'SAH->AH_QTDDEC'				, "1"		, "1"			, .F.		} )
cPosicione := 'Iif(SAH->AH_MSBLQL == "1","true","false")'
aADD(aItMF2,{"disabled"                     ,""				,cPosicione						, "1"		, "1" 			, .F.		} )
                                                                                                   	
// Monta array da MF2
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJARMAZ
Realiza a carga da integracao de armazem

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJARMAZ()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0170"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "03"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0007						// Descricao do metodo - "Integração Armazem"
cAlsMt 	:= "NNR"						// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= "NNR_POSDTE"					// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT NNR.R_E_C_N_O_ as NNRRECNO		"
cQuery += " FROM __NNR NNR                          "
cQuery += " WHERE NNR.NNR_FILIAL  = __FILIALNNR      "
cQuery += " AND   NNR.NNR_POSFLG  = '1'             "
cQuery += " AND	  NNR.NNR_POSDTE = ''   	            "
cQuery += " AND   NNR.D_E_L_E_T_ = ''               "
cQuery += " AND   NNR.NNR_CODIGO >= __PARAM01        "
cQuery += " AND   NNR.NNR_CODIGO <= __PARAM02        "

//Parametros de Filtro
cParam := '"  ","ZZ"'

aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |aADD(aItMF2,{ "cService"					, ""			, '"location"'					 					, "2"	, ""	,	.F.		} )			
aADD(aItMF2,{ "cService"					, ""			, '"location"'			 		, "2"		, ""			, .F.		} )			
aADD(aItMF2,{ "cRequest"					, "" 			, "@cStrXML"					, "2" 		, "" 			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"			, ""			, ""							, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         			, ""   			, "'createOrUpdate'"   			, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            			, ""   			, ""	   	        			, "1"		, "3"			, .F.	   	} )
aADD(aItMF2,{ "inventoryLocations"			, "type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{ "inventoryLocation"  			, "type='bean'"	, ""	   	        			, "1"		, "5"			, .T.		} )

aADD(aItMF2,{"code"							,""				,'AllTrim(NNR->NNR_CODIGO)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"name"                         ,""				,'AllTrim(NNR->NNR_DESCRI)'		, "1"		, "1"			, .F.		} )

// Monta array da MF2
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return 

//--------------------------------------------------------
/*/{Protheus.doc} LJPRODUTO
Realiza a carga da integracao de produtos

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJPRODUTO()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cPosicione	:= ""		// Variavel auxiliar para montagem de posicione
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro
Local nFor			:= 0		// Contador do For

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0180"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "04"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0008						// Descricao do metodo - "Integracao Produtos"
cAlsMt 	:= "SB1|SB0"					// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= "B0_ECDTEX"					// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT SB1.R_E_C_N_O_ as SB1RECNO, SB0.R_E_C_N_O_ as SB0RECNO	"
cQuery += " FROM __SB1 SB1                                                  "
cQuery += " INNER JOIN __SB0 SB0 ON                                         "
cQuery += " (	SB0.B0_FILIAL = __FILIALSB0                                 "
cQuery += "  AND SB0.B0_COD = SB1.B1_COD )                                  "
cQuery += "                                                                 "
cQuery += " WHERE SB1.B1_FILIAL  = __FILIALSB1                              "
cQuery += " AND   SB0.B0_POSFLAG  = '1'                                     "
cQuery += " AND	  SB0.B0_ECDTEX	 = ''                                       "
cQuery += " AND   SB0.D_E_L_E_T_ = ''                                       "
cQuery += " AND   SB1.D_E_L_E_T_ = ''                                       "
cQuery += " AND   SB1.B1_COD >= __PARAM01									"
cQuery += " AND   SB1.B1_COD <= __PARAM02									"

//Parametros de Filtro
cParam := '"               ","ZZZZZZZZZZZZZZZ"'                                                                 


//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |

aADD(aItMF2,{ "cService"		   	  		, ""			, "'item'"						, "2"		, ""			, .F. 		} )
aADD(aItMF2,{ "cRequest"		   	  		, "" 			, "@cStrXML"					, "2"  		, ""   	   		, .F. 		} )			
aADD(aItMF2,{ "bridgeCoreRequest"  			, ""			, ""							, "1"  		, "2"  	   		, .F. 		} )			
aADD(aItMF2,{ "operation"          			, ""   			, "'createOrUpdate'" 			, "1"  		, "1"  	  		, .F. 		} )
aADD(aItMF2,{ "params"             			, ""   			, ""	   	        			, "1"  		, "3"  	 		, .F. 		} )
aADD(aItMF2,{ "items" 			   			, "type='list'"	, ""	   	        			, "1"  		, "4"  	 		, .F. 		} )
aADD(aItMF2,{ "item"  			   			, "type='bean'"	, ""	   	        			, "1"  		, "5"			, .T. 		} )
              
aADD(aItMF2,{ "itemCode"			  		,""				, "AllTrim(SB1->B1_COD)"		, "1"		, "1" 			, .F.		} )
aADD(aItMF2,{ "description"		  	 		,""				, "Substr(AllTrim(SB1->B1_DESC),1,50)"	 	, "1"  		, "1"  			, .F.		} )
aADD(aItMF2,{ "hierarchyGroupCode"  		,""				, 'Lj742PrdCt(SB1->B1_COD)'		, "1"		, "1" 			, .F.		} )
aADD(aItMF2,{ "price"				   		,""				, "CValToChar(SB1->B1_PRV1)"	, "1"  		, "1" 			, .F.	  	} )
aADD(aItMF2,{ "unitCostPrice"		   		,""				, "CValToChar(SB1->B1_CUSTD)"	, "1"  		, "1"  			, .F.	  	} )
aADD(aItMF2,{ "saleUnitSpecialPrice"		,""				, ""							, "1"  		, "1"  			, .F.	 	} )

cPosicione := 'IIf(AllTrim(Posicione("SB0",1,FWxFilial("SB0")+SB1->B1_COD,"B0_TPIVA")) == "","IVQ",Posicione("SB0",1,FWxFilial("SB0")+SB1->B1_COD,"B0_TPIVA"))'
aADD(aItMF2,{ "vatCode"			   			,""				, cPosicione 					, "1"		, "1" 			, .F.		} )

cPosicione := 'Iif( Posicione("SB0",1,FWXFilial("SB0")+SB1->B1_COD,"B0_VENDA") == "1","false","true")'                              
aADD(aItMF2,{"notForSaleFlag"	   			,""				, cPosicione       				, "1"		, "1" 			, .F.		} )

aADD(aItMF2,{"notForDiscountsFlag" 			,""				, ""                            , "1"		, "1" 			, .F.		} )

cPosicione := 'Iif( Posicione("SB0",1,FWXFilial("SB0")+SB1->B1_COD,"B0_OBRGPRC") == "1","true","false")'                            
aADD(aItMF2,{"priceRequiredFlag"	   		,""				, cPosicione	              	, "1"		, "1" 			, .F.		} )

cPosicione := 'Iif( Posicione("SB0",1,FWXFilial("SB0")+SB1->B1_COD,"B0_QTDFRAC") == "1","true","false")'                            
aADD(aItMF2,{"weightRequiredFlag"   		,""				, cPosicione				   , "1"		, "1" 			, .F.		} )

cPosicione := 'Iif( Posicione("SB0",1,FWXFilial("SB0")+SB1->B1_COD,"B0_OBRGQTD") == "1","true","false")'                            
aADD(aItMF2,{"quantityRequiredFlag" 		,""				, cPosicione			        , "1"		, "1" 			, .F.		} )

cPosicione := 'Iif( Posicione("SB0",1,FWXFilial("SB0")+SB1->B1_COD,"B0_DIGQTD") == "1","true","false")'                             
aADD(aItMF2,{"quantityAllowedFlag"  		,""				, cPosicione					, "1"		, "1" 			, .F.	  	} )

cPosicione := 'Iif( Posicione("SB0",1,FWXFilial("SB0")+SB1->B1_COD,"B0_RESTHR") == "1","true","false")'                             
aADD(aItMF2,{"restrictedSaleFlag"   		,""				, cPosicione					, "1"		, "1" 			, .F.		} )

aADD(aItMF2,{"logExceptionFlag"	   			,""				, ""                            , "1"		, "1" 			, .F.		} )

cPosicione := 'Iif( Posicione("SB0",1,FWXFilial("SB0")+SB1->B1_COD,"B0_AUTSUPR") == "1","true","false")'                            
aADD(aItMF2,{"authorizationRequiredFlag"	,""		   		, cPosicione				   	, "1"		, "1" 			, .F.		} )

aADD(aItMF2,{"foodStampFlag"		   		,""				, "" 							, "1"		, "1" 			, .F.		} )

cPosicione := 'Iif( Posicione("SB0",1,FWXFilial("SB0")+SB1->B1_COD,"B0_OBRGNSR") == "1","true","false")'                            
aADD(aItMF2,{"serialNumberRequiredFlag"		,""				, cPosicione				  	, "1"		, "1" 			, .F.		} )

cPosicione := 'Iif( Posicione("SB0",1,FWXFilial("SB0")+SB1->B1_COD,"B0_OBRVEN") == "1","true","false")'                            
aADD(aItMF2,{"sellerRequiredFlag"			,""				, cPosicione				  	, "1"		, "1" 			, .F.		} )

cPosicione:= 'Iif( Posicione("SB0",1,FWXFilial("SB0")+SB1->B1_COD,"B0_DEVOLV") == "1","false","true")'                              
aADD(aItMF2,{"returnNotAllowedFlag"			,""				, cPosicione					, "1"		, "1"  			, .F.		} )

aADD(aItMF2,{"supplierCode"					,""				, "AllTrim(SB1->B1_PROC)"      	 , "1" 		, "1"  			, .F.	   	} )
aADD(aItMF2,{"brandCode"					,""				, 'AllTrim(SB0->B0_CODMAR)'		 , "1" 		, "1" 			, .F.	   	} )

cPosicione := 'LJ742DePr("ITEMTYPE",SB1->B1_TIPO,"")'                                                                               
aADD(aItMF2,{"itemType"						,""				, cPosicione					 , "1"		, "1"  			, .F.		} )

cPosicione := 'CValtoChar(Posicione("SB0",1,FWXFilial("SB0")+SB1->B1_COD,"B0_PRV1"))'                                               
aADD(aItMF2,{"promotionalPrice"				,""				, cPosicione                     , "1"		, "1"  			, .F.	   	} )

aADD(aItMF2,{"promotionalPriceDateFrom"		,""				, ""					          , "1"		, "1" 			, .F.		} )

cPosicione := 'Posicione("SB0",1,FWXFilial("SB0")+SB1->B1_COD,"B0_DATA1")'                                                          
aADD(aItMF2,{"promotionalPriceDateTo"		,""				, cPosicione					, "1"		, "1" 			, .F.		} )

aADD(aItMF2,{"uomCode"						,""				, "AllTrim(SB1->B1_UM)"			, "1"		, "1"  			, .F.	  	} )
aADD(aItMF2,{"imageCode"					,""				, ""                            , "1"		, "1" 			, .F.	  	} )
aADD(aItMF2,{"lastUpdateSaleUnitPrice"		,""				, ""                            , "1"		, "1"  			, .F.	  	} )

cPosicione := 'Iif(SB1->B1_TIPO $ "CG|SV", "true","false")'                                                                           
aADD(aItMF2,{"genericItemFlag"				,""				, cPosicione	                 , "1"		, "1"  			, .F.	  	} )

cPosicione := 'Iif( !Empty(Posicione("SUG",2,FWXFilial("SUG")+SB1->B1_COD,"UG_CODACE")),"true","false")'                            
aADD(aItMF2,{"kitComponentFlag"				,""				, cPosicione		            , "1"		, "1" 			, .F.		} )

aADD(aItMF2,{"inventoryLocationCode"		,""				, "AllTrim(SB1->B1_LOCPAD)"		, "1"		, "1"  	 		, .F.		} )
aADD(aItMF2,{"commissionPercent"			,""				, "CValtoChar(SB1->B1_COMIS)"	, "1"		, "1"  			, .F.		} )

cPosicione := "Iif(SB1->B1_MSBLQL == '1', 'true','false')"                                                                           
aADD(aItMF2,{"disabled"						,""				, cPosicione   					, "1"  		, "1"  			, .F.	   	} )

cPosicione := 'IIf(AllTrim(Posicione("SB0",1,FWxFilial("SB0")+SB1->B1_COD,"B0_CATIVA")) == "","G",Posicione("SB0",1,FWxFilial("SB0")+SB1->B1_COD,"B0_CATIVA"))'
aADD(aItMF2,{"itemVATCategory"		  		,""				, cPosicione  			      	, "1"		, "1" 			, .F.		} )

aADD(aItMF2,{"uom2Code"						,""				, "SB1->B1_SEGUM"				, "1"  		, "1" 			, .F.		} )

aADD(aItMF2,{"uom2Units"					,""				, "SB1->B1_CONV"				, "1"  		, "1" 			, .F.		} )

aADD(aItMF2,{"uom2Operation"				,""				, "SB1->B1_TIPCONV"				, "1"  		, "1" 			, .F.		} )


// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJFPAGTO
Realiza a carga da integracao de formas de pagamento

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJFPAGTO()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cPosicione	:= ""		// Variavel auxiliar para montagem de posicione
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro
Local nFor			:= 0		// Contador do For

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0190"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "05"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0009						// Descricao do metodo - "Integracao Forma Pagto."
cAlsMt 	:= "SX5|MF3"					// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= ""							// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT SX5.R_E_C_N_O_ AS SX5RECNO												"
cQuery += " FROM __SX5 SX5                                                                  "
cQuery += " WHERE SX5.R_E_C_N_O_ NOT IN (                                                   "
cQuery += " 	                                                                            "
cQuery += " 	SELECT SX5.R_E_C_N_O_                                                       "
cQuery += " 	FROM __SX5 SX5                                                              "
cQuery += "                                                                                 "
cQuery += " 	INNER JOIN __MF3 MF3 ON                                                     "
cQuery += " 	(		MF3.MF3_FILIAL = __FILIALMF3	                                    "
cQuery += " 		AND MF3.MF3_ECALIA = 'SX5'	                                            "
cQuery += " 		AND MF3.MF3_ECVCHV = (SX5.X5_FILIAL+SX5.X5_TABELA+SX5.X5_CHAVE) )       "
cQuery += " 	                                                                            "
cQuery += " 	WHERE SX5.X5_FILIAL = __FILIALSX5                                           "
cQuery += " 	AND SX5.X5_TABELA = '24'                                                    "
cQuery += " 	AND (SX5.X5_CHAVE <> 'CC' OR SX5.X5_CHAVE <> 'CD')                          "
cQuery += " 	AND SX5.D_E_L_E_T_ = ''                                                     "
cQuery += " 	AND MF3.D_E_L_E_T_ = '' )                                                   "
cQuery += " 	                                                                            "
cQuery += " AND SX5.X5_FILIAL = __FILIALSX5                                                 "
cQuery += " AND SX5.X5_TABELA = '24'                                                        "
cQuery += " AND (SX5.X5_CHAVE <> 'CC' OR SX5.X5_CHAVE <> 'CD')                              "
cQuery += " AND SX5.X5_CHAVE >= __PARAM01                                                   "
cQuery += " AND SX5.X5_CHAVE <= __PARAM02                                                   "
cQuery += " AND SX5.D_E_L_E_T_ = ''                                                         "

//Parametros de Filtro
cParam := '"   ","ZZZ"'

//Monta array da MF1 
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |

aADD(aItMF2,{ "cService"					, ""			, "'tender'"					, "2"  		, "" 			, .F.		} )			
aADD(aItMF2,{ "cRequest"					, "" 			, "@cStrXML"					, "2"		, ""			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"			, ""			, ""							, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         			, ""   			, "'createOrUpdate'"   			, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            			, ""   			, ""	   	        			, "1"		, "3"			, .F.	 	} )
aADD(aItMF2,{ "tenders"						, "type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{ "tender" 						, "type='bean'"	, ""	   	        			, "1"		, "5" 			, .T.		} )

aADD(aItMF2,{"tenderCode"					,""				, "AllTrim(SX5->X5_CHAVE)"		, "1"		, "1" 			, .F.		} )
aADD(aItMF2,{"descriptor"					,""				, "AllTrim(SX5->X5_DESCSPA)"    , "1" 		, "1" 			, .F.		} )

cPosicione := 'LJ742DePr("FPAGTO",AllTrim(SX5->X5_CHAVE))' 
aADD(aItMF2,{"type"							,""				, cPosicione			       	, "1" 		, "1" 			, .F.		} )

aADD(aItMF2,{"disabled"						,""				, '"false"'      				, "1"		, "1" 			, .F.		} )

// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJFPGSAE
Realiza a carga da integracao de formas de pagamento SAE
somente CC ou CD

@author  Carlos.Gorgulho
@since   15/08/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJFPGSAE()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro
Local cPosicione 	:= ""       

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0430"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "29"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0010						// Descricao do metodo - "Integracao Forma Pagto SAE"
cAlsMt 	:= "SAE"						// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= "AE_POSDTE"					// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT SAE.R_E_C_N_O_ AS SAERECNO "
cQuery += " FROM __SAE SAE "
cQuery += " WHERE SAE.AE_FILIAL  = __FILIALSAE "
cQuery += " AND  (SAE.AE_TIPO  = 'CC' OR SAE.AE_TIPO  = 'CD') "
cQuery += " AND   SAE.AE_POSFLG  = '1' "
cQuery += " AND	  SAE.AE_POSDTE = '' "
cQuery += " AND   SAE.D_E_L_E_T_ = '' "
cQuery += " ORDER BY SAE.R_E_C_N_O_ "

//Parametros de Filtro
cParam := '"   ","ZZZ"'

//Monta array da MF1 
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |

aADD(aItMF2,{ "cService"					, ""			, "'tender'"					, "2"  		, "" 			, .F.		} )			
aADD(aItMF2,{ "cRequest"					, "" 			, "@cStrXML"					, "2"		, ""			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"			, ""			, ""							, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         			, ""   			, "'createOrUpdate'"   			, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            			, ""   			, ""	   	        			, "1"		, "3"			, .F.	 	} )
aADD(aItMF2,{ "tenders"						, "type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{ "tender" 						, "type='bean'"	, ""	   	        			, "1"		, "5" 			, .T.		} )

aADD(aItMF2,{"tenderCode"					,""				, "AllTrim(SAE->AE_COD)"		, "1"		, "1" 			, .F.		} )
aADD(aItMF2,{"descriptor"					,""				, "AllTrim(SAE->AE_DESC)"       , "1" 		, "1" 			, .F.		} )

cPosicione := 'LJ742DePr("FPAGTO",AllTrim(SAE->AE_TIPO))' 
aADD(aItMF2,{"type"							,""				, cPosicione			       	, "1" 		, "1" 			, .F.		} )

cPosicione := 'Iif(SAE->AE_MSBLQL == "1","true","false")'
aADD(aItMF2,{"disabled"						,""				, cPosicione      				, "1"		, "1" 			, .F.		} )

// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJCODBARR
Realiza a carga da integracao de cod. de barras

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJCODBARR()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0200"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "06"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0011						// Descricao do metodo - "Integracao Cod. Barras"
cAlsMt 	:= "SLK"						// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= "LK_POSDTEX"					// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT SLK.R_E_C_N_O_ as SLKRECNO   "
cQuery += " FROM __SLK SLK                      "
cQuery += " WHERE SLK.LK_FILIAL  = __FILIALSLK  "
cQuery += " AND   SLK.LK_POSFLAG  = '1'         "
cQuery += " AND	  SLK.LK_POSDTEX = ''           "
cQuery += " AND   SLK.D_E_L_E_T_ = ''           "
cQuery += " AND   SLK.LK_CODIGO >= __PARAM01    "
cQuery += " AND   SLK.LK_CODIGO <= __PARAM02	"

//Parametros de Filtro
cParam := '"               ","ZZZZZZZZZZZZZZZ"'

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)


//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{ "cService"					, ""			, '"alias"'						, "2"		, ""			, .F.		} )			
aADD(aItMF2,{ "cRequest"					, "" 			, "@cStrXML"					, "2"		, ""			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"			, ""			, ""							, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         			, ""   			, "'createOrUpdate'"   			, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            			, ""   			, ""	   	        			, "1"		, "3"			, .F.		} )
aADD(aItMF2,{ "aliases"		  				, "type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{ "alias"  		  				, "type='bean'"	, ""	   	        			, "1"		, "5"			, .T.		} )

aADD(aItMF2,{"itemCode"						,""				,'AllTrim(SLK->LK_CODIGO)'		,"1"		, "1" 			, .F.		} )
aADD(aItMF2,{"barcode"                      ,""				,'AllTrim(SLK->LK_CODBAR)'		,"1"		, "1"			, .F.		} )
aADD(aItMF2,{"description"                  ,""				,''								,"1"		, "1"			, .F.		} )
aADD(aItMF2,{"units"                        ,""				,'CValtoChar(SLK->LK_QUANT)'	,"1"		, "1"			, .F.		} )
aADD(aItMF2,{"storeCode"                    ,""				,'AllTrim(SLK->LK_FILIAL )'		,"1"		, "1"			, .F.		} )

// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJESTACAO
Realiza a carga da integracao de estacao (terminal)

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJESTACAO()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0210"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "07"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0012						// Descricao do metodo - "Integracao Estacao"
cAlsMt 	:= "SLG"						// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= "LG_POSDTEX"					// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT SLG.R_E_C_N_O_ as SLGRECNO	"
cQuery += " FROM __SLG SLG                      "
cQuery += " WHERE SLG.LG_FILIAL  = __FILIALSLG  "
cQuery += " AND   SLG.LG_POSFLAG  = '1'         "
cQuery += " AND	  SLG.LG_POSDTEX = ''           "
cQuery += " AND   SLG.D_E_L_E_T_ = ''           "
cQuery += " AND   SLG.LG_CODIGO >= __PARAM01    "
cQuery += " AND   SLG.LG_CODIGO <= __PARAM02    "

//Parametros de Filtro
cParam := '"   ","ZZZ"'

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{ "cService"					, ""			, '"terminal"'				 	, "2"		, ""			, .F.		} )			
aADD(aItMF2,{ "cRequest"					, "" 			, "@cStrXML"					, "2" 		, "" 			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"			, ""			, ""							, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         			, ""   			, "'createOrUpdate'"   			, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            			, ""   			, ""	   	        			, "1"		, "3"			, .F.		} )
aADD(aItMF2,{ "terminals"	  				, "type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{ "terminal"	  				, "type='bean'"	, ""	   	        			, "1"		, "5"			, .T.		} )

aADD(aItMF2,{"code"							,""				, 'AllTrim(SLG->LG_CODIGO)'		,"1"		, "1"			, .F.		} )
aADD(aItMF2,{"name"                         ,""				, 'AllTrim(SLG->LG_NOME)'		,"1"		, "1"			, .F.		} )
aADD(aItMF2,{"manufacturerName"             ,""				, ""							,"1"		, "1"			, .F.		} )
aADD(aItMF2,{"posModel"                     ,""				, ""							,"1"		, "1"			, .F.		} )
aADD(aItMF2,{"storeCode"                    ,""				, 'AllTrim(SLG->LG_FILIAL)'		,"1"		, "1"			, .F.		} )
aADD(aItMF2,{"terminalCategoryCode"         ,""				, ""							,"1"		, "1"			, .F.		} )
                                                                                                                          
// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJGRDCOR
Realiza a carga da integracao de cor (grade de produtos)

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJGRDCOR()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0220"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "08"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0013						// Descricao do metodo - "Integracao Cor"
cAlsMt 	:= "SBV"						// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= "BV_POSDTEX"					// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT SBV.R_E_C_N_O_ as SBVRECNO	"
cQuery += " FROM __SBV SBV                      "
cQuery += " WHERE SBV.BV_FILIAL  = __FILIALSBV  "
cQuery += " AND   SBV.BV_POSFLAG  = '1'         "
cQuery += " AND	  SBV.BV_POSDTEX = ''           "
cQuery += " AND   SBV.D_E_L_E_T_ = ''           "
cQuery += " AND   SBV.BV_TABELA = __MV01    	"

//Paramentros SX6
cParX6 := '"MV_LJGRCOR"'

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{ "cService"					, ""			, '"color"'				  		, "2" 		, ""			, .F.		 } )			
aADD(aItMF2,{ "cRequest"					, "" 			, "@cStrXML"					, "2"		, ""			, .F.		 } )			
aADD(aItMF2,{ "bridgeCoreRequest"			, ""			, ""							, "1"		, "2"			, .F.		 } )			
aADD(aItMF2,{ "operation"         			, ""   			, "'createOrUpdate'"  			, "1"		, "1"			, .F.		 } )
aADD(aItMF2,{ "params"            			, ""   			, ""	   	        			, "1"		, "3"			, .F.		 } )
aADD(aItMF2,{ "colors"		  				, "type='list'"	, ""	   	        			, "1"		, "4"			, .F. 		 } )
aADD(aItMF2,{ "color"		  				, "type='bean'"	, ""	   	        			, "1"		, "5"			, .T.		 } )

aADD(aItMF2,{"code"							,""				, 'AllTrim(SBV->BV_CHAVE)'		,"1" 		,"1"	  		, .F.		} )
aADD(aItMF2,{"name"                         ,""				, 'AllTrim(SBV->BV_DESCRI)'		,"1"		,"1"			, .F. 		} )
aADD(aItMF2,{"description"                  ,""				, 'AllTrim(SBV->BV_DESCRI)'		,"1"		,"1"			, .F. 		} )
                                                                                                                          
// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJGRDTAM
Realiza a carga da integracao de tamanho (grade de produtos)

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJGRDTAM()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0230"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "09"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0014						// Descricao do metodo - "Integracao Tamanho"
cAlsMt 	:= "SBV"						// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cDtEX 	:= "BV_POSDTEX"					// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT SBV.R_E_C_N_O_ as SBVRECNO	"
cQuery += " FROM __SBV SBV                      "
cQuery += " WHERE SBV.BV_FILIAL  = __FILIALSBV  "
cQuery += " AND   SBV.BV_POSFLAG  = '1'         "
cQuery += " AND	  SBV.BV_POSDTEX = ''           "
cQuery += " AND   SBV.D_E_L_E_T_ = ''           "
cQuery += " AND   SBV.BV_TABELA = __MV01    	"

// Parametros SX6
cParX6 := '"MV_LJGRTAM"'

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{ "cService"					, ""			, '"size"'				  		, "2" 		, ""			, .F.		} )			
aADD(aItMF2,{ "cRequest"					, "" 			, "@cStrXML"					, "2"		, ""			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"			, ""			, ""							, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         			, ""   			, "'createOrUpdate'"   			, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            			, ""   			, ""	   	        			, "1"		, "3"			, .F.	   	} )
aADD(aItMF2,{ "sizes"		  				, "type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{ "size"		  				, "type='bean'"	, ""	   	        			, "1"		, "5"	   		, .T.		} )

aADD(aItMF2,{"code"							,""				,'AllTrim(SBV->BV_CHAVE)'		,"1"		,"1"  			, .F.		} )
aADD(aItMF2,{"tableCode"                    ,""				,''								,"1"		,"1" 			, .F.		} )
aADD(aItMF2,{"name"                         ,""				,'AllTrim(SBV->BV_DESCRI)'		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"description"                  ,""				,''								,"1"		,"1"			, .F.		} )

// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJCATPRD
Realiza a carga de categoria de produtos

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJCATPRD()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cPosicione	:= ""		// Variavel auxiliar para montagem de posicione
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0240"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "10"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0015						// Descricao do metodo - "Integracao Categ. Produto"
cAlsMt 	:= "ACU|ACV"					// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= "ACU_ECDTEX"					// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT ACU.R_E_C_N_O_ as ACURECNO "
cQuery += " FROM __ACU ACU "
cQuery += " WHERE ACU.ACU_FILIAL  = __FILIALACU "
cQuery += " AND   ACU.ACU_POSFLG  = '1' "
cQuery += " AND	  ACU.ACU_ECDTEX = '' "
cQuery += " AND   ACU.D_E_L_E_T_ = '' "
cQuery += " AND	  ACU.R_E_C_N_O_ NOT IN "
cQuery += " ( SELECT ACU2.R_E_C_N_O_ "
cQuery += " FROM __ACU ACU2 "
cQuery += " INNER JOIN __ACV ACV2 ON "
cQuery += " (	ACV2.ACV_FILIAL = __FILIALACV "
cQuery += " AND ACV2.ACV_CATEGO = ACU2.ACU_COD )"
cQuery += " WHERE ACU2.ACU_FILIAL  = __FILIALACU "
cQuery += " AND   ACV2.ACV_SUVEND <> '' "
cQuery += " AND   ACU2.D_E_L_E_T_ = '' "
cQuery += " AND   ACU.ACU_COD >= __PARAM01 "
cQuery += " AND   ACU.ACU_COD <= __PARAM02 ) "
cQuery += " AND   ACU.ACU_COD >= __PARAM01    "
cQuery += " AND   ACU.ACU_COD <= __PARAM02    "

//Parametros de Filtro
cParam := '"      ","ZZZZZZ"'
  
//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{ "cService"					, ""			, '"merchandiseHierarchy"'		, "2" 		, ""   			, .F.		} )			
aADD(aItMF2,{ "cRequest"					, "" 			, "@cStrXML"					, "2"		, ""			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"			, ""			, ""							, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         			, ""   			, "'createOrUpdate'"   			, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            			, ""   			, ""	   	        			, "1"		, "3"			, .F.	   	} )

aADD(aItMF2,{ "merchHierarchyLevels"		, "type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{ "hierarchyLevel"				, "type='bean'"	, ""	   	        			, "1"		, "5"			, .T.		} )
                                                                                                                               	
aADD(aItMF2,{"code"							,""				,'AllTrim(ACU->ACU_NIVEL)'		, "1"		, "1"  			, .F. 		} )

cPosicione := 'AllTrim(Posicione("MGD",1,FWXFilial("MGD")+ACU->ACU_NIVEL,"MGD_DESCR"))'
aADD(aItMF2,{"description"                  ,""				,cPosicione						,"1"		, "1"			, .F.		} )

aADD(aItMF2,{"level"                      ,""				,"LJ742Nvl(ACU->ACU_COD,1)"		,"1"		, "1"			, .F.		} )

cPosicione := 'Iif(ACU->ACU_MSBLQL == "2","true","false")'
aADD(aItMF2,{"active"                       ,""				,cPosicione						,"1"		, "1"			, .F.		} )

aADD(aItMF2,{ "merchHierarchyGroups"		, "type='list'"	, ""							, "1"		, "4"			, .F.		} )
aADD(aItMF2,{ "hierarchyGroup"				, "type='bean'"	, ""							, "1"		, "5"			, .T.		} )

aADD(aItMF2,{"code"							,""				,'AllTrim(ACU->ACU_COD)'		,"1" 		, "1"			, .F.		} )
aADD(aItMF2,{"description"                  ,""				,'AllTrim(ACU->ACU_DESC)'		,"1"		, "1"			, .F.		} )
aADD(aItMF2,{"level"                        ,""				,'AllTrim(ACU->ACU_NIVEL)'		,"1"		, "1"			, .F.		} )
aADD(aItMF2,{"parentGroup"                  ,""				,'AllTrim(ACU->ACU_CODPAI)'		,"1"		, "1"			, .F.		} )
aADD(aItMF2,{"departamentalItemCode"        ,""				,''								,"1"		, "1"			, .F.		} )

cPosicione := 'Iif(ACU->ACU_MSBLQL == "1","true","false")'
aADD(aItMF2,{"disabled"                     ,""				,cPosicione						,"1"		,"1"			, .F.		} )

// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJCADLOJA
Realiza a carga da integracao de cadastro de loja

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJCADLOJA()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cPosicione	:= ""		// Variavel auxiliar para montagem de posicione
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0250"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "11"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0016						// Descricao do metodo - "Integracao Cadastro Loja"
cAlsMt 	:= "SLJ"						// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= "LJ_POSDTEX"					// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT SLJ.R_E_C_N_O_ as SLJRECNO	"
cQuery += " FROM __SLJ SLJ                      "
cQuery += " WHERE SLJ.LJ_FILIAL  = __FILIALSLJ  "
cQuery += " AND   SLJ.LJ_POSFLAG  = '1'         "
cQuery += " AND	  SLJ.LJ_POSDTEX = ''           "
cQuery += " AND   SLJ.D_E_L_E_T_ = ''           "
cQuery += " AND   SLJ.LJ_CODIGO >= __PARAM01    "
cQuery += " AND   SLJ.LJ_CODIGO <= __PARAM02    "

//Parametros de Filtro
cParam := '"      ","ZZZZZZ"'

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{ "cService"					, ""			, '"store"'						, "2"		, ""   			, .F.		} )			
aADD(aItMF2,{ "cRequest"					, "" 			, "@cStrXML"					, "2"		, ""   			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"			, ""			, ""							, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         			, ""   			, "'createOrUpdate'"   	    	, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            			, ""   			, ""	   	        			, "1"		, "3"  			, .F.		} )
aADD(aItMF2,{ "stores"	   					, "type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{ "store"		   				, "type='bean'"	, ""	   	        			, "1"		, "5"			, .T. 		} )

aADD(aItMF2,{"code"							,""				,"AllTrim(SLJ->LJ_CODIGO)"		,"1" 		,"1"			, .F.		} )
aADD(aItMF2,{"description"                  ,""				,"AllTrim(SLJ->LJ_NOME)"		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"address"                      ,""				,'LJ742ENDR("SLJ")'				,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"email"                        ,""				,""								,"1"		,"1"			, .F.		} )

cPosicione := 'AllTrim(Posicione("SM0",1,SLJ->LJ_RPCEMP+SLJ->LJ_RPCFIL,"M0_TEL"))'
aADD(aItMF2,{"telephone"                    ,""				,cPosicione						,"1"		,"1"			, .F.		} )

aADD(aItMF2,{"timeZone"                     ,""				,""						 		,"1"		,"1"	   		, .F.		} )

cPosicione := 'AllTrim(Posicione("SM0",1,SLJ->LJ_RPCEMP+SLJ->LJ_RPCFIL,"M0_CEPCOB"))'
aADD(aItMF2,{"zipCode"                      ,""				,cPosicione						,"1"		,"1"	   		, .F.		} )

aADD(aItMF2,{"cityCode"                     ,""				,""								,"1"  		,"1"  			, .F.		} )
aADD(aItMF2,{"storeTaxCode"                 ,""				,""								,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"collectionAgent"              ,""				,""								,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"taxCategoryCode"              ,""				,'AllTrim(SLJ->LJ_IMPCAT)'		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"safeCode"		                ,""				,'AllTrim(SLJ->LJ_CODSAFE)'		,"1"		,"1"			, .F.		} )

// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJPRDCOMPL
Realiza a carga da integracao de produto complementar

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJPRDCOMPL()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0260"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "12"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0017						// Descricao do metodo - "Integracao Produto Compl."
cAlsMt 	:= "ACV|ACU"					// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= "ACV_ECDTEX"					// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT ACV.R_E_C_N_O_ as ACVRECNO								"
cQuery += " FROM __ACV ACV                                                  "
cQuery += " INNER JOIN __ACU ACU ON                                         "
cQuery += " (	ACU.ACU_FILIAL = __FILIALACU                                "
cQuery += "  AND ACV.ACV_CATEGO = ACU.ACU_COD )                             "

cQuery += " WHERE ACV.ACV_FILIAL  = __FILIALACV                             "
cQuery += " AND   ACV.ACV_POSFLG  = '1'                                     "
cQuery += " AND	  ACV.ACV_ECDTEX = ''                             	  	    "
cQuery += " AND	  ACU.ACU_CODPAI <> ''                          	        "
cQuery += " AND	  ACV.ACV_SUVEND = '1'                            	        "
cQuery += " AND	  ACV.ACV_SEQPRD = ''                            	        "
cQuery += " AND   ACV.D_E_L_E_T_ = ''                                       "
cQuery += " AND   ACU.D_E_L_E_T_ = ''                                       "
cQuery += " AND   ACV.ACV_CODPRO >= __PARAM01								"
cQuery += " AND   ACV.ACV_CODPRO <= __PARAM02								"

//Parametros de Filtro
cParam := '"               ","ZZZZZZZZZZZZZZZ"'                                                                 

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{ "cService"					, ""			, '"relatedItem"'				, "2"  			, ""   		, .F.		} )			
aADD(aItMF2,{ "cRequest"					, "" 			, "@cStrXML"					, "2"			, ""   		, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"			, ""			, ""							, "1"			, "2"		, .F.		} )			
aADD(aItMF2,{ "operation"         			, ""   			, "'createOrUpdate'"   	    	, "1"			, "1"		, .F.		} )
aADD(aItMF2,{ "params"            			, ""   			, ""							, "1"			, "3"		, .F.	   	} )
aADD(aItMF2,{ "relatedItems"				, "type='list'"	, ""	   	        			, "1"			, "4"		, .F.		} )
aADD(aItMF2,{ "relatedItem "   				, "type='bean'"	, ""	   	        			, "1"			, "5"		, .T.		} )

aADD(aItMF2,{"itemCode"						,""				,"AllTrim(ACV->ACV_CODPRO)"		,"1"   			, "1"		, .F.		} )
aADD(aItMF2,{"relatedItemCode"              ,""				,'Lj742CtPai(ACV->ACV_CATEGO)'	,"1"  			, "1"		, .F.		} )
aADD(aItMF2,{"relationType"                 ,""				,'"CI"'							,"1"  			, "1"		, .F.		} )
aADD(aItMF2,{"relationName"                 ,""				,""								,"1"			, "1"		, .F.		} )

// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJPRDCSIML
Realiza a carga da integracao de produto similar

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJPRDCSIML()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0270"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "13"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0018						// Descricao do metodo - "Integracao Prod. Similar"
cAlsMt 	:= "ACV|ACU"					// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= "ACV_ECDTEX"					// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT ACV.R_E_C_N_O_ as ACVRECNO								"
cQuery += " FROM __ACV ACV                                                  "
cQuery += " INNER JOIN __ACU ACU ON                                         "
cQuery += " (	ACU.ACU_FILIAL = __FILIALACU                                "
cQuery += "  AND ACV.ACV_CATEGO = ACU.ACU_COD )                             "

cQuery += " WHERE ACV.ACV_FILIAL  = __FILIALACV                             "
cQuery += "	AND   ACV.ACV_POSFLG  = '1' 									"        
cQuery += "	AND	  ACV.ACV_ECDTEX = ''           							"
cQuery += "	AND	  ACV.ACV_SUVEND = '1'          		  					"
cQuery += "	AND	  ACV.ACV_SEQPRD <> ''         								"
cQuery += " AND   ACV.D_E_L_E_T_ = ''                                       "
cQuery += " AND   ACU.D_E_L_E_T_ = ''                                       "
cQuery += " AND   ACV.ACV_CODPRO >= __PARAM01								"
cQuery += " AND   ACV.ACV_CODPRO <= __PARAM02								"

//Parametros de Filtro
cParam := '"               ","ZZZZZZZZZZZZZZZ"'                                                                 

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{ "cService"					, ""			, '"relateditem"'				, "2"		, ""   			, .F.		} )			
aADD(aItMF2,{ "cRequest"					, "" 			, "@cStrXML"					, "2"		, ""   			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"			, ""			, ""							, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         			, ""   			, "'createOrUpdate'"   	    	, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            			, ""   			, ""	   	        			, "1"		, "3"			, .F.	   	} )
aADD(aItMF2,{ "relatedItems"				, "type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{ "relatedItem "   				, "type='bean'"	, ""	   	        			, "1"		, "5"			, .T.		} )

aADD(aItMF2,{"itemCode"						,""				,"AllTrim(ACV->ACV_CODPRO)"		,"1"		, "1"			, .F.		} )
aADD(aItMF2,{"relatedItemCode"              ,""				,'Lj742CtPai(ACV->ACV_CATEGO)'	,"1"		, "1"			, .F.		} )
aADD(aItMF2,{"relationType"                 ,""				,'"SI"'							,"1"		, "1"			, .F.		} )
aADD(aItMF2,{"relationName"                 ,""				,""								,"1"		, "1"			, .F.		} )

// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJUSUARIO
Realiza a carga da integracao de usuario

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJUSUARIO()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cPosicione	:= ""		// Variavel auxiliar para montagem de posicione
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0280"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "14"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0019						// Descricao do metodo - "Integracao de Usuario"
cAlsMt 	:= ""							// Alias utilizados em sequencia na query
cIndx	:= ""							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= ""							// Campo utilizado para atualizacao de flag do registro

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{ "cService"					, ""			, '"user"'		  				, "2"		, ""   			, .F.		} )			
aADD(aItMF2,{ "cRequest"					, "" 			, "@cStrXML"					, "2"		, ""   			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"			, ""			, ""							, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         			, ""   			, "'createOrUpdate'"   	    	, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            			, ""   			, ""	   	        			, "1"		, "3" 			, .F.	  	} )
aADD(aItMF2,{ "users"						, "type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{ "user"		   				, "type='bean'"	, ""	   	        			, "1"		, "5"			, .T.		} )

aADD(aITmf2,{"name"							,""				,"aUsers[1][2]"		 			,"1"  		, "1"			, .F.		} )
aADD(aITmf2,{"userName"                     ,""				,"aUsers[1][4]"					,"1"		, "1"			, .F.		} )

cPosicione := 'Upper(PswMD5GetPass(aUsers[1][1]))' 
aADD(aITmf2,{"password"                     ,""				,cPosicione						,"1"		, "1"			, .F.		} )
aADD(aITmf2,{"passwordSalt"                 ,""				,""								,"1"		, "1"			, .F.		} )
aADD(aITmf2,{"codeStore"                    ,""				,""								,"1"		, "1"			, .F.		} )
aADD(aITmf2,{"lastPasswordChange"           ,""				,"aUsers[1][16]"				,"1"		, "1"			, .F.		} )
aADD(aITmf2,{"lastUserLogin"                ,""				,"dDataBase"					,"1"		, "1"			, .F.		} )
aADD(aITmf2,{"retriesCounter"               ,""				,""								,"1"		, "1"			, .F.		} )

cPosicione := 'LJ742DePr("PERFIL",AllTrim(aUsers[1][2]))' 
aADD(aITmf2,{"idLevel"                      ,""				,cPosicione						,"1"		, "1"			, .F.		} )

aADD(aITmf2,{"template"                     ,""				,""								,"1"		, "1"			, .F.		} )

cPosicione := 'Iif(aUsers[1][17],"false","true")'
aADD(aITmf2,{"enabled"                      ,""				,cPosicione						,"1"	,"1"				, .F.		} )

aADD(aITmf2,{"deleted"                      ,""				,'"false"'						,"1"	,"1"	 			, .F.		} )
aADD(aITmf2,{"passwordExpire"               ,""				,"aUsers[1][6]"					,"1"	,"1"	 			, .F.		} )
aADD(aITmf2,{"blocksOnUserNoActivity"       ,""				,""								,"1"	,"1"	   			, .F.		} )

cPosicione := 'Iif(aUsers[1][9],"true","false")'	
aADD(aITmf2,{"mustChangePassword"           ,""				,cPosicione						,"1"	,"1"	   			, .F.		} )

cPosicione := 'LJ742RetCx(AllTrim(aUsers[1][2]))' 
aADD(aITmf2,{"tillCode"                     ,""				,cPosicione						,"1"		, "1"			, .F.		} )


// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJPARAMLJ
Realiza a carga da integracao de parametros por loja

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJPARAMLJ()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0290"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "15"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0020						// Descricao do metodo - "Integracao param. Loja"
cAlsMt 	:= "MGE"						// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= "MGE_POSDTE"					// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT MGE.R_E_C_N_O_ AS MGERECNO	"
cQuery += " FROM __MGE MGE                      "
cQuery += " WHERE MGE.MGE_FILIAL  = __FILIALMGE  "
cQuery += " AND   MGE.MGE_POSFLG  = '1'         "
cQuery += " AND	  MGE.MGE_POSDTE = ''           "
cQuery += " AND   MGE.D_E_L_E_T_ = ''           "
cQuery += " AND   MGE.MGE_FPGTO >= __PARAM01    "
cQuery += " AND   MGE.MGE_FPGTO <= __PARAM02    "

//Parametros de Filtro
cParam := '"   ","ZZZ"'

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG				  			| MF2_ECOBS		| MF2_ECVAL				   							|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{ "cService"						, ""			, '"storeTender"'  									, "2"		, ""   			, .F.		} )			
aADD(aItMF2,{ "cRequest"			  			, "" 			, "@cStrXML"										, "2"		, ""   			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"				, ""			, ""												, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         				, ""   			, "'createOrUpdate'"   					    		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            				, ""   			, ""	   	        								, "1"		, "3"			, .F.	   	} )
aADD(aItMF2,{ "storetenders"					, "type='list'"	, ""	   	        								, "1"		, "4"			, .F.		} )
aADD(aItMF2,{ "storetender"	   					, "type='bean'"	, ""	   	        								, "1"		, "5"			, .T.		} )

aADD(aItMF2,{"tenderTypeCode"					,""				,"AllTrim(MGE->MGE_FPGTO)"							,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"supervisorAuthorizationRequired"  ,""				,'Iif(MGE->MGE_SUPRV == "1" , "true", "false")'		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"maxChangeAmount"                  ,""				,'CValtoChar(MGE->MGE_MAXTC)'						,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"currencySymbol"                   ,""				,'AllTrim(MGE->MGE_MOEDA)'							,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"foreignCurrency"                  ,""				,'Iif(MGE->MGE_EXTG == "1" , "true", "false")'		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"foreignCurrencyQuoteFactor"       ,""				,'CValToChar(MGE->MGE_COTAC)'						,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"bankRequired"                     ,""				,'Iif(MGE->MGE_BANCO == "1" , "true", "false")'		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"issueDateRequired"                ,""				,'Iif(MGE->MGE_EMISS == "1" , "true", "false")'		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"serialNumberRequired"             ,""				,'Iif(MGE->MGE_NSER == "1" , "true", "false")'		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"printerBandReadingEnabled"        ,""				,'Iif(MGE->MGE_LTBDA == "1" , "true", "false")'		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"amountRequired"                   ,""				,'Iif(MGE->MGE_VLTOT == "1" , "true", "false")'		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"verificationAlgorithm"            ,""				,'CValToChar(MGE->MGE_VERIF)'						,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"numberLength"                     ,""				,'CValToChar(MGE->MGE_TBAND)'						,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"prefixLength"                     ,""				,'CValToChar(MGE->MGE_TPREF)'						,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"minOnlineAmount"                  ,""				,'CValToChar(MGE->MGE_VLTMN)'						,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"maxOnlineAmount"                  ,""				,'CValToChar(MGE->MGE_VLTMX)'						,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"offlineAllowed"                   ,""				,'Iif(MGE->MGE_OFFLN == "1" , "true", "false")'		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"maxOfflineAmount"                 ,""				,''													,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"manualInputAllowed"               ,""				,'Iif(MGE->MGE_DGMAN == "1" , "true", "false")'		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"mustControlDueDate"               ,""				,'Iif(MGE->MGE_CTVNC == "1" , "true", "false")'		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"mustControlVerificatorDigit"      ,""				,'Iif(MGE->MGE_CTDIG == "1" , "true", "false")'		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"cvcRequired"                      ,""				,'Iif(MGE->MGE_CVC == "1" , "true", "false")'		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"cvcLength"                        ,""				,'CValToChar(MGE->MGE_TMCVC)'						,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"effectiveDateRequired"            ,""				,'Iif(MGE->MGE_DTEFT == "1" , "true", "false")'		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"lastDigitsInputRequired"          ,""				,'Iif(MGE->MGE_ULTDG == "1" , "true", "false")'		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"pinRequired"                      ,""				,'Iif(MGE->MGE_PIN == "1" , "true", "false")'		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"accountNumberRequired"            ,""				,'Iif(MGE->MGE_REQCON == "1" , "true", "false")'	,"1"		,"1"			, .F.		} )

// Monta array da MF2		                        
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJCLIENTE
Realiza a carga da integracao de clientes

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJCLIENTE()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro
Local cPosicione	:= ""

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0300"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "16"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0021						// Descricao do metodo - "Integracao Clientes"
cAlsMt 	:= "SA1"						// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= "A1_POSDTEX"					// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT SA1.R_E_C_N_O_ as SA1RECNO	"
cQuery += " FROM __SA1 SA1                     "
cQuery += " WHERE SA1.A1_FILIAL  = __FILIALSA1 "
cQuery += " AND   SA1.A1_POSFLAG  = '1'         "
cQuery += " AND	  SA1.A1_POSDTEX = ''           "
cQuery += " AND   SA1.D_E_L_E_T_ = ''           "
cQuery += " AND   SA1.A1_COD >= __PARAM01    "
cQuery += " AND   SA1.A1_COD <= __PARAM02    "

//Parametros de Filtro
cParam := '"             ","ZZZZZZZZZZZZZ"'

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Relaciona os campos e as TAGs³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*			 | Parametro/TAG				| OBS			| Conteudo						|StrXML	|Tp STR		| Loop MF3	*/
aADD(aItMF2,{ "cService"						, ""			, '"customer"'  								  		, "2"	, ""   		,	.F.		} )			
aADD(aItMF2,{ "cRequest"						, "" 			, "@cStrXML"									 		, "2"	, ""   		,	.F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"				, ""			, ""											 		, "1"	, "2"		,	.F.		} )			
aADD(aItMF2,{ "operation"         				, ""   			, "'createOrUpdate'"   	    							, "1"	, "1"		,	.F.		} )
aADD(aItMF2,{ "params"            		   		, ""   			, ""	   	        							   		, "1"	, "3"		, 	.F.	   } )
aADD(aItMF2,{ "customers"						, "type='list'"	, ""	   	        									, "1"	, "4"		,	.F.		} )

aADD(aItMF2,{ "customer"	   					, "type='bean'"		, ""	   	        								, "1"	, "5"		,	.T.		} )
aADD(aItMF2,{ "code"							, ""				,'AllTrim(SA1->A1_COD)+AllTrim(SA1->A1_LOJA)'		, "1"	, "1"		,	.F.		})
aADD(aItMF2,{ "storeCode"						, ""				,'AllTrim(SA1->A1_LOJA)'							, "1"	, "1"		,	.F.		})
aADD(aItMF2,{ "itemSellingPriceNumber"			,""				    ,'AllTrim(SA1->A1_TABELA)'							, "1"	, "1"		,   .F.		})
aADD(aItMF2,{ "partyType"                       , ""				,'Iif(SA1->A1_PESSOA == "F", "PRS","OGN")'			, "1"	, "1"		,	.F.		})
aADD(aItMF2,{ "description"                     , ""				,''													, "1"	, "1"		,	.F.		})
aADD(aItMF2,{ "highestEducationLevelName"       , ""				,''													, "1"	, "1"		,	.F.		})
aADD(aItMF2,{ "lifeCycleType"                   , ""				,''													, "1"	, "1"		,	.F.		})
aADD(aItMF2,{ "annualIncomeAmount"              , ""				,''													, "1"	, "1"		,	.F.		})
aADD(aItMF2,{ "maritalStatusCode"               , ""				,''													, "1"	, "1"		,	.F.		})
aADD(aItMF2,{ "religiousAffiliationName"        , ""				,''													, "1"	, "1"		,	.F.		})
cPosicione := 'Iif(SA1->A1_MSBLQL == "1","true","false")'
aADD(aItMF2,{ "disabled"     				    , ""				,cPosicione											, "1"	, "1"		,	.F.		})

aADD(aItMF2,{ "accounts"						, "type='list'"		,""	   	        						  			,"1"	,"6"		,	.F.		} )
aADD(aItMF2,{ "account"		   					, "type='bean'"		,""	   	        						  			,"1"	,"7"		,	.F.		} )
aADD(aItMF2,{ "code"							, ""				,''													,"1"	,"1"		,	.F.		} )		
aADD(aItMF2,{ "type"                            , ""				,''													,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "name"                            , ""				,''													,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "customerIdentityRequired"        , ""				,''													,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "loyaltyProgramId"                , ""				,''													,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "loyaltyProgram"                  , ""				,''													,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "loyaltyCumulativeNetSalesAmount" , ""				,''													,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "typeCode"                        , ""				,''													,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "customerIdentityTypeCode"        , ""				,''													,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "frequentShopperPoints"           , ""				,''													,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "effectiveDate"                   , ""				,''													,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "expirationDate"                  , ""				,''													,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "discountAmount"                  , ""				,''													,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "discountPercent"                 , ""				,''													,"1"	,"1"		,	.F.		} )

aADD(aItMF2,{ "cards"                           , "type='list'"		,''													,"1"	,"8"		,	.F.		} )
aADD(aItMF2,{ "card"	                       	, "type='bean'"		,''													,"1"	,"9"		,	.F.		} )
aADD(aItMF2,{ "id"                           	, ""				,''													,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "statusCode"                     	, ""				,''													,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "effectiveDate"                  	, ""				,''													,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "expirationDate"                 	, ""				,''							   						,"1"	,"1"		,	.F.		} )

aADD(aItMF2,{ "card"	                       	, "type='bean'"		,''													,"1"	,"10"		,	.F.		} )
aADD(aItMF2,{ "id"	                       		, ""				,''													,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "number"                     		, ""				,''							   						,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "expirationDate"             		, ""				,''							   						,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "primaryAccountNumber"            , ""				,''							   						,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "issueSequenceNumber"            	, ""				,''													,"1"	,"1"		,	.F.		} )

//Quando Pessoa Fisica deve preencher os campos firstName e lastName, quando pessoa Juridica preenche o campo name
aADD(aItMF2,{ "partyData"	   					, "type='bean'"		, ""   	        						  	   				,"1"	,"6"		,	.F.		} )
aADD(aItMF2,{ "name"			   				, ""				, 'Iif(SA1->A1_PESSOA == "F" , "",AllTrim(SA1->A1_NOME))'	,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "firstName"		   				, ""				, 'Iif(SA1->A1_PESSOA == "F" , AllTrim(SA1->A1_NOME), "")'	,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "lastName"                        , ""				, 'Iif(SA1->A1_PESSOA == "F" , AllTrim(SA1->A1_NREDUZ), "")',"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "genderType"                      , ""				, '"M"'										   				,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "type"                            , ""				, 'Iif(SA1->A1_PESSOA == "F", "PRS","OGN")'			  		,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "birthDayNumber"                  , ""				, 'IIf(!Empty(SA1->A1_DTNASC),DAY(SA1->A1_DTNASC),"")'		,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "birthMonthNumber"             	, ""				, 'IIf(!Empty(SA1->A1_DTNASC),MONTH(SA1->A1_DTNASC),"")'	,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "birthYearNumber"	              	, ""				, 'IIf(!Empty(SA1->A1_DTNASC),YEAR(SA1->A1_DTNASC),"")'		,"1"	,"1"		,	.F.		} )

aADD(aItMF2,{ "roleAssignments"					, "type='list'"		, ""   	        						  		 			,"1"	,"7"		,	.F.		} )
aADD(aItMF2,{ "roleAssignment"		   			, "type='bean'"		, ""   	        						  					,"1"	,"8"		,	.F.		} )
aADD(aItMF2,{ "idPartyRole"						,""					, '"1"'														,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "sequencyNumber"                  ,""					, '"1"'														,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "effectiveDate"                   ,""					, 'CtoD("01/01/2014")'										,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "expirationDate"                  ,""					, 'CtoD("31/12/2099")'										,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "statusCode"                      ,""					, ''														,"1"	,"1"		,	.F.		} )

aADD(aItMF2,{ "contactMethods"					, "type='list'"		, ""   	        						  		 			,"1"	,"9"		,	.F.		} )
aADD(aItMF2,{ "contactMethod"		   			, "type='bean'"		, ""   	        						  					,"1"	,"10"		,	.F.		} )
aADD(aItMF2,{ "id"								,""					,''															,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "idPurposeType"                   ,""					,'"1"'														,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "idMethodType"                    ,""					,'"1"'														,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "effectiveDate"                   ,""					,'CtoD("01/01/2014")'										,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "expirationDate"                  ,""					,'CtoD("31/12/2099")'										,"1"	,"1"		,	.F.		} )

aADD(aItMF2,{ "address"		 		  			, "type='bean'"		, ""   	        						  					,"1"	,"11"		,	.F.		} )
aADD(aItMF2,{ "id"								,""					, ''														,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "city"							,""					, 'AllTrim(SA1->A1_COD_MUN)'								,"1"	,"1"		,	.F.		} )	
cPosicione := 'LJ742DePr("PAIS",AllTrim(SA1->A1_PAIS),"")'                                                                               
aADD(aItMF2,{ "country"							,""					, cPosicione												,"1"	,"1"		,	.F.		} )	
//cPosicione := 'AllTrim(Posicione("SX5",1,FWxFilial("SX5")+"12"+AllTrim(SA1->A1_EST),"X5_DESCSPA"))'
aADD(aItMF2,{ "state"							,""					, 'AllTrim(SA1->A1_EST)'									,"1"	,"1"		,	.F.		} )	
aADD(aItMF2,{ "firstLine"						,""					, 'AllTrim(SA1->A1_END)'									,"1"	,"1"		,	.F.		} )		
aADD(aItMF2,{ "secondLine"						,""					, 'AllTrim(SA1->A1_COMPLEM)'								,"1"	,"1"		,	.F.		} )		
aADD(aItMF2,{ "thirdLine"						,""					, ''														,"1"	,"1"		,	.F.		} )		
aADD(aItMF2,{ "fourthLine"						,""					, ''														,"1"	,"1"		,	.F.		} )		
aADD(aItMF2,{ "postalCode"						,""					, 'AllTrim(SA1->A1_CEP)'									,"1"	,"1"		,	.F.		} )		
aADD(aItMF2,{ "postalCodeEx"					,""					, ''														,"1"	,"1"		,	.F.		} )		

aADD(aItMF2,{ "emailAddress" 		  			, "type='bean'"		, ""   	        						  					,"1"	,"11"		,	.F.		} )
aADD(aItMF2,{ "id"								,""					, ''														,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "email"                           ,""					, 'AllTrim(SA1->A1_EMAIL)'									,"1"	,"1"		,	.F.		} )

//Não pode enviar nenhum conteúdo se não estiver completo os dados
aADD(aItMF2,{ "telephone"		 		  		, "type='bean'"		, ""   	        						  					,"1"	,"11"		,	.F.		} )

cPosicione := 'IIf( !Empty(AllTrim(SA1->A1_DDD)) .AND. !Empty(AllTrim(SA1->A1_TEL)) .AND. !Empty(AllTrim(SA1->A1_DDI)),"1","")'
aADD(aItMF2,{ "id"								,""					,cPosicione													,"1"	,"1"		,	.F.		} )

cPosicione := 'IIf( !Empty(AllTrim(SA1->A1_DDD)) .AND. !Empty(AllTrim(SA1->A1_TEL)) .AND. !Empty(AllTrim(SA1->A1_DDI)),AllTrim(SA1->A1_DDD),"")'
aADD(aItMF2,{ "areaCode"                        ,""					,cPosicione													,"1"	,"1"		,	.F.		} )

cPosicione := 'IIf( !Empty(AllTrim(SA1->A1_DDD)) .AND. !Empty(AllTrim(SA1->A1_TEL)) .AND. !Empty(AllTrim(SA1->A1_DDI)),AllTrim(SA1->A1_TEL),"")'
aADD(aItMF2,{ "number"                          ,""					,cPosicione													,"1"	,"1"		,	.F.		} )

cPosicione := 'IIf( !Empty(AllTrim(SA1->A1_DDD)) .AND. !Empty(AllTrim(SA1->A1_TEL)) .AND. !Empty(AllTrim(SA1->A1_DDI)),AllTrim(SA1->A1_DDI),"")'
aADD(aItMF2,{ "countryCode"                     ,""					,cPosicione													,"1"	,"1"		,	.F.		} )

aADD(aItMF2,{ "extensionNumber"                 ,""					,''															,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "completeNumber"                  ,""					,''															,"1"	,"1"		,	.F.		} )

aADD(aItMF2,{ "identifications"					, "type='list'"		, ""	 			  	        						   	 			,"1"	,"7"		,	.F.		} )
aADD(aItMF2,{ "identification" 					, "type='bean'"		, ""	   	        								   	  				,"1"	,"8"		,	.F.		} )
aADD(aItMF2,{ "type"							,""					,''																		,"1"	,"1"		,	.F.		} )							
aADD(aItMF2,{ "typeId"                          ,""					,'Iif(!Empty(SA1->A1_CGC), "3","1")'									,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "identifier"                      ,""					,'Iif(!Empty(SA1->A1_CGC), AllTrim(SA1->A1_CGC), AllTrim(SA1->A1_RG))'	,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "issueDate"                       ,""					,'CtoD(DtoC(Date()))'																		,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "expirationDate"                  ,""					,'CtoD("31/12/2099")'																		,"1"	,"1"		,	.F.		} )

//Segundo a Synthesis essas listas (taxesRegistration,taxTypes e certificates) podem estar vazias e com isso não serão validadas

//-- taxesRegistration
aADD(aItMF2,{ "taxesRegistration"				, "type='list'"		, ""	 			  	        					   	,"1"	,"7"		,	.F.		} )
aADD(aItMF2,{ "taxRegistration"					, "type='bean'"		, ""	   	        							   	  	,"1"	,"8"		,	.T.		} )
aADD(aItMF2,{ "id"								,""					,""														,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "registrationNumber"              ,""					,""														,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "registrationName"                ,""					,""														,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "taxId"                           ,""					,""														,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "taxTypeCode"                     ,""					,""														,"1"	,"1"		,	.F.		} )

//--taxTypes
aADD(aItMF2,{ "taxTypes"						, "type='list'"		,""	 			  	        						   	,"1"	,"9"		,	.F.		} )
aADD(aItMF2,{ "taxType"							, "type='bean'"		,""	   	        								   	  	,"1"	,"10"		,	.T.		} )
aADD(aItMF2,{ "id"								,""					,""														,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "jurisdictionCode"                ,""					,""														,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "inscEffectiveDate"               ,""					,""														,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "inscExpirationDate"              ,""					,""														,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "unifiedFactor"                   ,""					,""														,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "categoryCode"                    ,""					,""														,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "aliqEffectiveDate"               ,""					,""														,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "aliqExpirationDate"              ,""					,""														,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "aliquot"    		                ,""					,""														,"1"	,"1"		,	.F.		} )

//certificates
aADD(aItMF2,{ "certificates"					, "type='list'"		, ""	 			  	        						,"1"	,"11"		,	.F.		} )
aADD(aItMF2,{ "certificate"						, "type='bean'"		, ""	   	        								   	,"1"	,"12"		,	.T.		} )
aADD(aItMF2,{ "id"								,""					, ""													,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "sequenceNumber"                  ,""					, ""													,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "certificateIssueDate"            ,""					, ""													,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "certificateExpirationDate"       ,""					, ""					 								,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "percentage"                      ,""					, ""						  							,"1"	,"1"		,	.F.		} )
aADD(aItMF2,{ "taxRateClassCode"                ,""					, "" 													,"1"	,"1"		,	.F.		} )

// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJLISTAPRC
Realiza a carga da integracao de lista de preco

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------

Static Function LJLISTAPRC()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0310"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "17"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0022						// Descricao do metodo - "Integracao Lista Preco"
cAlsMt 	:= "DA1|DA0"					// Alias utilizados em sequencia na query
cIndx	:= "03"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= "DA1_POSDTE"					// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT DA1.R_E_C_N_O_ AS DA1RECNO, "
cQuery += " 	DA0.R_E_C_N_O_ AS DA0RECNO "

cQuery += " FROM __DA1 DA1 "

cQuery += " INNER JOIN __DA0 DA0 ON "
cQuery += " ( 		DA0.DA0_FILIAL = __FILIALDA0 "
cQuery += " 	AND DA0.DA0_CODTAB = DA1.DA1_CODTAB ) "

cQuery += " WHERE DA1.DA1_FILIAL  = __FILIALDA1 "
cQuery += " AND   DA0.DA0_POSFLG  = '1' "
cQuery += " AND	  DA1.DA1_POSDTE = '' "
cQuery += " AND   DA1.D_E_L_E_T_ = '' "
cQuery += " AND   DA0.D_E_L_E_T_ = '' "

cQuery += " ORDER BY DA1.R_E_C_N_O_ "

//Parametros de Filtro
cParam := '"   ","ZZZ"'

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG					   							| MF2_ECOBS		| MF2_ECVAL				   	  											|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{ "cService"											, ""			, '"itemSellingPrices"'													, "2"		, ""   			, .F.		} )			
aADD(aItMF2,{ "cRequest"											, "" 			, "@cStrXML"															, "2"		, ""   			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"									, ""			, ""																	, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         									, ""   			, "'createOrUpdate'"   	    											, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            		   							, ""   			, ""	   	        							  						, "1"		, "3"			, .F.	   	} )

aADD(aItMF2,{"itemSellingPriceNumber"								,""				,'AllTrim(DA1->DA1_CODTAB)'												,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"effectiveDateTime"                					,""				,'Posicione("DA0",1,FWXFilial("DA0")+DA1->DA1_CODTAB,"DA0_DATDE")'		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"storeCode"                        					,""				,''																		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"expirationDateTime"               					,""				,'Posicione("DA0",1,FWXFilial("DA0")+DA1->DA1_CODTAB,"DA0_DATATE")'		,"1"		,"1"			, .F.		} )

aADD(aItMF2,{ "items"						 						,"type='list'"	, ""	   	        													,"1"		, "4"			, .F.		} )
aADD(aItMF2,{ "itemSellingPrice"			   						,"type='bean'"	, ""	   	        													,"1"		, "5"			, .T.		} )
aADD(aItMF2,{"currentSaleUnitRetailPriceAmount"						,""				,'DA1->DA1_PRCVEN'														,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"permanentSaleUnitRetailPriceAmount"                   ,""				,'Posicione("SB1",1,FWxFilial("SB1")+DA1->DA1_CODPRO,"B1_PRV1")'		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"currentSaleUnitRetailPriceTypeCode"                   ,""				,''																		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"manufacturerSaleUnitRecommendedRetailPriceAmount"     ,""				,''																		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"itemCode"                                             ,""				,'AllTrim(DA1->DA1_CODPRO)'												,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"storeCode"                                            ,""				,'AllTrim(DA1->DA1_FILIAL)'												,"1"		,"1"			, .F.		} )
                                                                                                                                                                	                	
// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJCATTERM
Realiza a carga da integracao de categoria de terminal

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJCATTERM()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0320"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "18"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0023						// Descricao do metodo - "Integracao Cat. Term."
cAlsMt 	:= "MGA|MF3"					// Alias utilizados em sequencia na query
cIndx	:= "02"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= ""							// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT MGA.R_E_C_N_O_ AS MGARECNO												"
cQuery += " FROM __MGA MGA                                                                  "
cQuery += " WHERE MGA.R_E_C_N_O_ NOT IN (                                                   "
cQuery += " 	                                                                            "
cQuery += " 	SELECT MGA.R_E_C_N_O_                                                       "
cQuery += " 	FROM __MGA MGA                                                              "
cQuery += "                                                                                 "
cQuery += " 	INNER JOIN __MF3 MF3 ON                                                     "
cQuery += " 	(		MF3.MF3_FILIAL = __FILIALMF3	                                    "
cQuery += " 		AND MF3.MF3_ECALIA = 'MGA'	                                            "
cQuery += " 		AND MF3.MF3_ECVCHV = (MGA.MGA_FILIAL+MGA.MGA_TIPO+MGA.MGA_PROTHE) )    "
cQuery += " 	                                                                            "
cQuery += " 	WHERE MGA.MGA_FILIAL = __FILIALMGA                                          "
cQuery += " 	AND MGA.MGA_TIPO = 'CTGTRM' 		 			                            "
cQuery += " 	AND MGA.D_E_L_E_T_ = ''                                                     "
cQuery += " 	AND MF3.D_E_L_E_T_ = '' )                                                   "
cQuery += " 	                                                                            "
cQuery += " AND MGA.MGA_FILIAL = __FILIALMGA                                                "
cQuery += " AND MGA.MGA_TIPO = 'CTGTRM'							                            "
cQuery += " AND MGA.MGA_PROTHE >= __PARAM01                                                 "
cQuery += " AND MGA.MGA_PROTHE <= __PARAM02                                                 "
cQuery += " AND MGA.D_E_L_E_T_ = ''                                                         "

//Parametros de Filtro
cParam := '"   ","ZZZ"'

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG					 	| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |	
aADD(aItMF2,{ "cService"					, ""			, '"terminalCategory"'			, "2" 		, ""   			, .F.		} )			
aADD(aItMF2,{ "cRequest"					, "" 			, "@cStrXML"					, "2" 		, ""   			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"			, ""			, ""							, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         			, ""   			, "'createOrUpdate'"   	    	, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            		   	, ""   			, ""	   	        			, "1"		, "3"			, .F.	   	} )
                                                                                                   	
aADD(aItMF2,{ "terminalCategories"			,"type='list'"	, ""	   	        			,"1"		, "4"	  		, .F.		} )
aADD(aItMF2,{ "terminalCategory"			,"type='bean'"	, ""	   	        			,"1"		, "5"			, .T.		} )
                                                                                                   	            	
aADD(aItMF2,{"code"			   				,""				,'AllTrim(MGA->MGA_PROTHE)'		,"1"		,"1"			, .F.		} )
aADD(aItMF2,{"name"               			,""				,'AllTrim(MGA->MGA_ORIGEM)'		,"1"		,"1"			, .F.		} )

// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJPAREST
Realiza a carga da integracao de parametros por estacao

@author  Carlos.Gorgulho
@since   02/07/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJPAREST()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0330"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "19"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0024						// Descricao do metodo - "Integ.Param. Estacao"
cAlsMt 	:= "MGF"						// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= "MGF_POSDTE"					// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT MGF.R_E_C_N_O_ AS MGFRECNO "
cQuery += " FROM __MGF MGF "
cQuery += " WHERE MGF.MGF_FILIAL  = __FILIALMGF "
cQuery += " AND   MGF.MGF_POSFLG  = '1' "
cQuery += " AND	  MGF.MGF_POSDTE = '' "
cQuery += " AND   MGF.D_E_L_E_T_ = '' "
cQuery += " ORDER BY MGF.R_E_C_N_O_ "

//Parametros de Filtro
cParam := '"   ","ZZZ"'

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{ "cService"					, ""			, '"terminalTender"'			, "2"  		, "" 	  		, .F.		} )			
aADD(aItMF2,{ "cRequest"					, "" 			, "@cStrXML"					, "2"  		, ""   			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"			, ""			, ""					  		, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         			, ""   			, "'createOrUpdate'"   	   		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            		   	, ""   			, ""	   	        			, "1"		, "3"			, .F.	   	} )
aADD(aItMF2,{ "terminaltenders"				,"type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{ "terminaltender"				,"type='bean'"	, ""	   	        			, "1"		, "5"			, .T.		} )
aADD(aItMF2,{"terminalTenderTypeCode"		,""				,'AllTrim(MGF->MGF_CDPEST)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"type"                   		,""				,'AllTrim(MGF->MGF_FORMPG)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"terminalsGroup"				,""				,'AllTrim(MGF->MGF_GRPEST)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"optionNumber"     			,""				,""								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"showable"		     			,""				,""								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"descriptor"               	,""				,'AllTrim(MGF->MGF_DESCPG)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"accepted"                    	,""				,'IIf(AllTrim(MGF->MGF_ACEITO) == "1" , "true", "false")'	, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"maxAuthorizedPaymentAmount"	,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"maxAuthorizedChangeAmount"   	,""				,'AllTrim(MGF->MGF_MAXTRC)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"paymentVerificationMethod"   	,""				,'AllTrim(MGF->MGF_METPAG)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"paymentVerificationLimit"		,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"maxPayments"					,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"cashdrawerOpeningRequired"   	,""				,'Iif(AllTrim(MGF->MGF_ABRGAV) == "1","true","false")'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"endorsementRequired"			,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"frankingRequired"				,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"documentRequired"				,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"frankingFormatId"				,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"minPaymentAmount"				,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"maxPaymentAmount"				,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"changeAllowed"			    ,""				,'Iif(AllTrim(MGF->MGF_TROCO) == "1","true","false")'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"acceptedIfChangeNotAllowed"	,""				,'Iif(AllTrim(MGF->MGF_TROCO) == "1","true","false")'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"allowedInSales"			    ,""				,'Iif(AllTrim(MGF->MGF_VENDAS)== "1","true","false")'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"allowedInRefunds"			    ,""				,'Iif(AllTrim(MGF->MGF_DEVOLU)== "1","true","false")'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"automaticTenderLoan"			,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"surchargeType"				,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"surchargeAmount"				,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"surchargeItemCode"			,""				,''								, "1"		, "1"			, .F.		} )

// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJPLPGEST
Realiza a carga da integracao de planos para medios de pago

@author  Carlos.Gorgulho
@since   02/07/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJPLPGEST()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0340"				   	   			// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "20"									// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0025								// Descricao do metodo - "Integ. Plan medios Pg x Estacao"
cAlsMt 	:= "MGG"					 			// Alias utilizados em sequencia na query
cIndx	:= "01"						 			// Indice para posicionamento do alias principal
cParX6	:= ""					   				// Parametros do SX6
cDtEX 	:= "MGG_POSDTE"							// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT MGG.R_E_C_N_O_ AS MGGRECNO "
cQuery += " FROM __MGG MGG "
cQuery += " WHERE MGG.MGG_FILIAL  = __FILIALMGG "
cQuery += " AND   MGG.MGG_POSFLG  = '1' "
cQuery += " AND	  MGG.MGG_POSDTE = '' "
cQuery += " AND   MGG.D_E_L_E_T_ = '' "
cQuery += " ORDER BY MGG.R_E_C_N_O_ "

//Parametros de Filtro
cParam := '"   ","ZZZ"'

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{ "cService"					, ""			, '"paymentPlan"'		  		, "2"		, ""   			, .F.		} )			
aADD(aItMF2,{ "cRequest"					, "" 			, "@cStrXML"					, "2"		, ""   			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"			, ""			, ""							, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         			, ""   			, "'createOrUpdate'"   	   		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            		   	, ""   			, ""	   	        			, "1"		, "3"			, .F.	   	} )
aADD(aItMF2,{ "paymentplans"				,"type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{ "paymentplan"					,"type='bean'"	, ""	   	        			, "1"		, "5"			, .T.		} )
aADD(aItMF2,{"paymentPlanCode"				,""				,'AllTrim(MGG->MGG_CDPLPG)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"terminalTenderTypeCode"       ,""				,'AllTrim(MGG->MGG_CDPEST)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"planId"						,""				,'AllTrim(MGG->MGG_IDPLPG)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"description"	     			,""				,'AllTrim(MGG->MGG_DESPLA)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"vtolCode"		     			,""				,'AllTrim(MGG->MGG_CDVTOL)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"currency"		                ,""				,''								, "1"		, "1"			, .F.		} )
                                                                                                             	
// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJPLCTEST
Realiza a carga da integracao de planos cotas para medios de pago por estacao

@author  Carlos.Gorgulho
@since   03/07/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJPLCTEST()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0350"				   	  				// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "21"						   				// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0026									// Descricao do metodo - "Integracao M.Pago x Cotas x Estacao"
cAlsMt 	:= "MGH"									// Alias utilizados em sequencia na query
cIndx	:= "01"										// Indice para posicionamento do alias principal
cParX6	:= ""										// Parametros do SX6
cDtEX 	:= "MGH_POSDTE"								// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT MGH.R_E_C_N_O_ AS MGHRECNO "
cQuery += " FROM __MGH MGH "
cQuery += " WHERE MGH.MGH_FILIAL  = __FILIALMGH "
cQuery += " AND   MGH.MGH_POSFLG  = '1' "
cQuery += " AND	  MGH.MGH_POSDTE = '' "
cQuery += " AND   MGH.D_E_L_E_T_ = '' "
cQuery += " ORDER BY MGH.R_E_C_N_O_ "

//Parametros de Filtro
cParam := '"   ","ZZZ"'

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{ "cService"					, ""			, '"paymentPlanInstallment"'	, "2"		, ""   	   		, .F.		} )			
aADD(aItMF2,{ "cRequest"					, "" 			, "@cStrXML"					, "2"		, ""   			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"			, ""			, ""							, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         			, ""   			, "'createOrUpdate'"   	    	, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            		   	, ""   			, ""	   	        			, "1"		, "3"			, .F.	   	} )
aADD(aItMF2,{ "installments"				,"type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{ "installment"					,"type='bean'"	, ""	   	        			, "1"		, "5"			, .T.		} )
aADD(aItMF2,{ "paymentPlanCode"				,""				,'AllTrim(MGH->MGH_CDPLPG)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "paymentPlanInstallmentCode" 	,""				,'AllTrim(MGH->MGH_CDPLCT)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "installments"				,""				,'MGH->MGH_QTDPAR'				, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "surchage"		     		,""				,'MGH->MGH_TAXA'				, "1"		, "1"			, .F.		} )

// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJMARCAS
Realiza a carga da integracao de marcas

@author  Carlos.Gorgulho
@since   04/07/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJMARCAS()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0360"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "22"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0027						// Descricao do metodo - "Integracao Marcas"
cAlsMt 	:= "SX5|MF3"					// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= ""							// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT SX5.R_E_C_N_O_ AS SX5RECNO												"
cQuery += " FROM __SX5 SX5                                                                  "
cQuery += " WHERE SX5.R_E_C_N_O_ NOT IN (                                                   "
cQuery += " 	                                                                            "
cQuery += " 	SELECT SX5.R_E_C_N_O_                                                       "
cQuery += " 	FROM __SX5 SX5                                                              "
cQuery += "                                                                                 "
cQuery += " 	INNER JOIN __MF3 MF3 ON                                                     "
cQuery += " 	(		MF3.MF3_FILIAL = __FILIALMF3	                                    "
cQuery += " 		AND MF3.MF3_ECALIA = 'SX5'	                                            "
cQuery += " 		AND MF3.MF3_ECVCHV = (SX5.X5_FILIAL+SX5.X5_TABELA+SX5.X5_CHAVE) )       "
cQuery += " 	                                                                            "
cQuery += " 	WHERE SX5.X5_FILIAL = __FILIALSX5                                           "
cQuery += " 	AND SX5.X5_TABELA = 'OG'                                                    "
cQuery += " 	AND SX5.D_E_L_E_T_ = ''                                                     "
cQuery += " 	AND MF3.D_E_L_E_T_ = '' )                                                   "
cQuery += " 	                                                                            "
cQuery += " AND SX5.X5_FILIAL = __FILIALSX5                                                 "
cQuery += " AND SX5.X5_TABELA = 'OG'                                                        "
cQuery += " AND SX5.X5_CHAVE >= __PARAM01                                                   "
cQuery += " AND SX5.X5_CHAVE <= __PARAM02                                                   "
cQuery += " AND SX5.D_E_L_E_T_ = ''                                                         "

//Parametros de Filtro
cParam := '"   ","ZZZ"'

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)


//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{"cservice"						, ""			, "'brand'"						, "2"		, "" 			, .F.		} )			
aADD(aItMF2,{"crequest"						, "" 			, "@cStrXML"					, "2"		, ""			, .F.		} )			
aADD(aItMF2,{"bridgeCoreRequest"			, ""			, ""							, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{"operation"         			, ""   			, "'createOrUpdate'"   			, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"params"            			, ""   			, ""	   	        			, "1"		, "3"			, .F.	  	} )
aADD(aItMF2,{"brands"						, "type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{"brand" 						, "type='bean'"	, ""	   	        			, "1"		, "5"			, .T.		} )
aADD(aItMF2,{"name"		 					, ""			, "AllTrim(SX5->X5_CHAVE)"		, "1"		, "1" 			, .F.		} )
aADD(aItMF2,{"description"					, ""			, "AllTrim(SX5->X5_DESCSPA)"    , "1"		, "1" 			, .F.		} )
aADD(aItMF2,{"activeFlag"					, ""			, '"true"'						, "1"		, "1" 			, .F.		} )
                                                                                                   	
// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJPREFIX
Realiza a carga da integracao de prefixo de cartoes

@author  Carlos.Gorgulho
@since   04/07/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJPREFIX()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro
Local cPosicione	:= ""

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0370"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "23"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0028						// Descricao do metodo - "Integracao Pref. Cartoes"
cAlsMt 	:= "MGI"						// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= "MGI_POSDTE"					// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT MGI.R_E_C_N_O_ AS MGIRECNO "
cQuery += " FROM __MGI MGI "
cQuery += " WHERE MGI.MGI_FILIAL  = __FILIALMGI "
cQuery += " AND   MGI.MGI_POSFLG  = '1' "
cQuery += " AND	  MGI.MGI_POSDTE = '' "
cQuery += " AND   MGI.D_E_L_E_T_ = '' "
cQuery += " ORDER BY MGI.R_E_C_N_O_ "

//Parametros de Filtro
cParam := '"   ","ZZZ"'

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{ "cservice"					, ""			, '"cardPrefix"'				, "2"		, ""   			, .F.		} )			
aADD(aItMF2,{ "crequest"					, "" 			, "@cStrXML"					, "2"		, ""   			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"			, ""			, ""							, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         			, ""   			, "'createOrUpdate'"   	    	, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            		   	, ""   			, ""	   	        			, "1"		, "3"			, .F.	    } )
aADD(aItMF2,{ "prefixes"					,"type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{ "prefix"						,"type='bean'"	, ""	   	        			, "1"		, "5"			, .T.		} )
aADD(aItMF2,{ "storeTenderCode"				,""				,'AllTrim(MGI->MGI_FORMPG)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "prefixIdentifier"			,""				,'AllTrim(MGI->MGI_CDPRFX)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "rangeFrom"					,""				,'AllTrim(MGI->MGI_PREDE)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "rangeTo"						,""				,'AllTrim(MGI->MGI_PREATE)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "prefixLength"				,""				,'MGI->MGI_TAMPRE'				, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "cardLength"					,""				,'MGI->MGI_TAMBIN'				, "1"		, "1"			, .F.		} )

cPosicione := 'Iif(AllTrim(MGI->MGI_ENABLE) == "1","true","false")'
aADD(aItMF2,{ "enabled"						,""				,cPosicione						, "1"		, "1"			, .F.		} )

cPosicione := 'Iif(AllTrim(MGI->MGI_TIPO) == "C",1,2)'
aADD(aItMF2,{ "type"			     		,""				,cPosicione						, "1"		, "1"			, .F.		} )

// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJESTOQ
Realiza a carga da integracao de estoque

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJESTOQ()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0380"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "24"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0029						// Descricao do metodo - "Integracao Estoque"
cAlsMt 	:= "SB2"						// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= ""							// Campo utilizado para atualizacao de flag do registro

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG										| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{ "cservice"									, ""			, '"inventoryItem"'				, "2"  		, ""			, .F.		} )			
aADD(aItMF2,{ "crequest"									, "" 			, "@cStrXML"					, "2"		, ""			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"							, ""			, ""							, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         							, ""   			, "'createOrUpdate'"   			, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            							, ""   			, ""	   	        			, "1"		, "3"			, .F.	   	} )
aADD(aItMF2,{ "inventoryItems"								, "type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{ "inventoryItem"								, "type='bean'"	, ""	   	        			, "1"		, "5"			, .T.		} )
                                                                                                                               	
aADD(aItMF2,{"itemCode"										,""				,'AllTrim(SB2->B2_COD)'			, "1"		, "1"			, .F.		} )								
aADD(aItMF2,{"storeCode"                                    ,""				,'AllTrim(SB2->B2_FILIAL)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"locationCode"                                 ,""				,'AllTrim(SB2->B2_LOCAL)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"revenueCenterCode"                            ,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"itemInventoryStateCode"                       ,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"beginningUnitCount"                           ,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"grossSalesUnitCount"     		                ,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"returnUnitCount"                              ,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"receivedUnitCount"  	                        ,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"returnToVendorUnitCount"		                ,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"transferInUnitCount"  				        ,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"transferOutUnitCount" 			            ,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"adjustmentInUnitCount"     	                ,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"adjustmentOutUnitCount"  					    ,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"currentUnitCount" 	                        ,""				,'LJ773GtSl(SB2->B2_COD,SB2->B2_FILIAL,SB2->B2_LOCAL)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"reservedUnitCount"                            ,""				,''								, "1"		, "1"			, .F.		} )

// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJJURIMP
Realiza a carga da integracao de Jurisdicoes Impositivas

@author  Carlos.Gorgulho
@since   30/07/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJJURIMP()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro
Local cPosicione	:= ""		

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0390"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "25"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0030						// Descricao do metodo - "Integ Jurisd. Impositivas"
cAlsMt 	:= "SX5|MF3"					// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= ""							// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT SX5.R_E_C_N_O_ AS SX5RECNO												"
cQuery += " FROM __SX5 SX5                                                                  "
cQuery += " WHERE SX5.R_E_C_N_O_ NOT IN (                                                   "
cQuery += " 	                                                                            "
cQuery += " 	SELECT SX5.R_E_C_N_O_                                                       "
cQuery += " 	FROM __SX5 SX5                                                              "
cQuery += "                                                                                 "
cQuery += " 	INNER JOIN __MF3 MF3 ON                                                     "
cQuery += " 	(		MF3.MF3_FILIAL = __FILIALMF3	                                    "
cQuery += " 		AND MF3.MF3_ECALIA = 'SX5'	                                            "
cQuery += " 		AND MF3.MF3_ECVCHV = (SX5.X5_FILIAL+SX5.X5_TABELA+SX5.X5_CHAVE) )       "
cQuery += " 	                                                                            "
cQuery += " 	WHERE SX5.X5_FILIAL = __FILIALSX5                                           "
cQuery += " 	AND (SX5.X5_TABELA = '12' OR SX5.X5_TABELA = 'S1')                          "
cQuery += " 	AND SX5.D_E_L_E_T_ = ''                                                     "
cQuery += " 	AND MF3.D_E_L_E_T_ = '' )                                                   "
cQuery += " 	                                                                            "
cQuery += " AND SX5.X5_FILIAL = __FILIALSX5                                                 "
cQuery += " AND (SX5.X5_TABELA = '12' OR SX5.X5_TABELA = 'S1')                              "
cQuery += " AND SX5.X5_CHAVE >= __PARAM01                                                   "
cQuery += " AND SX5.X5_CHAVE <= __PARAM02                                                   "
cQuery += " AND SX5.D_E_L_E_T_ = ''                                                         "

//Parametros de Filtro
cParam := '"   ","ZZZ"'

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{ "cservice"					, ""			, "'taxJurisdiction'"			, "2"  		, ""			, .F.		} )			
aADD(aItMF2,{ "crequest"					, "" 			, "@cStrXML"					, "2"  		, ""			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"			, ""			, ""							, "1" 		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         			, ""   			, "'createOrUpdate'"   			, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            			, ""   			, ""	   	        			, "1"		, "3"			, .F.	    } )
aADD(aItMF2,{ "taxJurisdictions"			, "type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{ "taxJurisdiction"				, "type='bean'"	, ""	   	        			, "1"		, "5"			, .T.		} )

aADD(aItMF2,{"code"		 					,""				, "AllTrim(SX5->X5_CHAVE)"										 , "1"	, "1" 	, .F.		} )
cPosicione := 'Iif(AllTrim(SX5->X5_TABELA) == "12","2","1")'
aADD(aItMF2,{"taxJurisdictionTypeCode"		,""				, cPosicione												     , "1"	, "1" 	, .F.		} )
aADD(aItMF2,{"taxAutorithyCode"				,""				, "1"										       				 , "1"	, "1" 	, .F.		} )
aADD(aItMF2,{"jurisdictionName"				,""				, "AllTrim(SX5->X5_DESCSPA)"				        			 , "1"	, "1" 	, .F.		} )

// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJIMPVAR
Realiza a carga da integracao de impostos variaveis

@author  Carlos.Gorgulho
@since   30/07/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJIMPVAR()	

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro
Local cPosicione 	:= "" 

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0400"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "26"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0031						// Descricao do metodo - "Integracao Imp. Variaveis"
cAlsMt 	:= "SFB"						// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= "FB_POSDTE"					// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT SFB.R_E_C_N_O_ AS SFBRECNO "
cQuery += " FROM __SFB SFB "
cQuery += " WHERE SFB.FB_FILIAL  = __FILIALSFB "
cQuery += " AND   (SFB.FB_CLASSIF  = '1' OR SFB.FB_CLASSIF  = '3') "
cQuery += " AND   SFB.FB_CLASSE  = 'P' "
cQuery += " AND   SFB.FB_POSFLG  = '1' "
cQuery += " AND	  SFB.FB_POSDTE = '' "
cQuery += " AND   SFB.D_E_L_E_T_ = '' "
cQuery += " ORDER BY SFB.R_E_C_N_O_ "

//Parametros de Filtro
cParam := '"   ","ZZZ"'

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{"cService"						, ""			, '"taxGroupRule"'				, "2"  		, ""   			, .F.		} )			
aADD(aItMF2,{"cRequest"						, "" 			, "@cStrXML"					, "2"  		, ""   			, .F.		} )			
aADD(aItMF2,{"bridgeCoreRequest"			, ""			, ""							, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{"operation"         			, ""   			, "'createOrUpdate'"   	    	, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"params"            		   	, ""   			, ""	   	        			, "1"		, "3"			, .F.	    } )

aADD(aItMF2,{"taxGroupRules"				,"type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{"taxGroupRule"					,"type='bean'"	, ""	   	        			, "1"		, "5"			, .T.		} )

aADD(aItMF2,{"code"							,""				,'AllTrim(SFB->FB_CODIGO)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"taxJurisdictionCode"			,""				,'AllTrim(SFB->FB_ESTADO)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"taxTypeCode"					,""				,'AllTrim(SFB->FB_IMPTIPO)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"taxCategoryTypeCode"			,""				,'AllTrim(SFB->FB_IMPCAT)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"sequenceId"					,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"taxGroupRuleFromDate"			,""				,'CtoD("01/01/2014")'			, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"intentedUsageItemCode"		,""				,'AllTrim(SFB->FB_USOITEM)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"financialAccount"				,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"taxGroupRuleName"				,""				,'AllTrim(SFB->FB_CODIGO)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"taxGroupRuleDescription"		,""				,'AllTrim(SFB->FB_DESCR)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"sequenceOrderNumber"			,""				,''								, "1"		, "1"			, .F.		} )
cPosicione := 'Iif(SFB->FB_VALBRUT == "1","true","false")' 
aADD(aItMF2,{"grossAmountFlag"				,""				,cPosicione						, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"percent"						,""				,'SFB->FB_ALIQ'					, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"calculationMethod"			,""				,'AllTrim(SFB->FB_FRMCALC)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"taxRuleUsageCode"				,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"itemTaxCategoryCode"			,""				,'AllTrim(SFB->FB_ITEMCAT)'		, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"storeTaxCategoryCode"			,""				,''								, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"taxRateRuleCode"    			,""				,'AllTrim(SFB->FB_CDREGRA)'		, "1"		, "1"			, .F.		} )

// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJIMPINT
Realiza a carga da integracao de impostos interno(produtos)

@author  Carlos.Gorgulho
@since   14/08/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJIMPINT()	

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0420"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "28"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0032						// Descricao do metodo - "Integracao Imp. Internos"
cAlsMt 	:= "SFB"						// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= "FB_POSDTE"					// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT SFB.R_E_C_N_O_ AS SFBRECNO "
cQuery += " FROM __SFB SFB "
cQuery += " WHERE SFB.FB_FILIAL  = __FILIALSFB "
cQuery += " AND   SFB.FB_CLASSIF  = '2' "
cQuery += " AND   SFB.FB_CLASSE  = 'I' "
cQuery += " AND   SFB.FB_POSFLG  = '1' "
cQuery += " AND	  SFB.FB_POSDTE = '' "
cQuery += " AND   SFB.D_E_L_E_T_ = '' "
cQuery += " ORDER BY SFB.R_E_C_N_O_ "

//Parametros de Filtro
cParam := '"   ","ZZZ"'

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{"cService"						, ""			, '"internalTax"'				, "2"  		, ""   			, .F.		} )			
aADD(aItMF2,{"cRequest"						, "" 			, "@cStrXML"					, "2"  		, ""   			, .F.		} )			
aADD(aItMF2,{"bridgeCoreRequest"			, ""			, ""							, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{"operation"         			, ""   			, "'createOrUpdate'"   	    	, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"params"            		   	, ""   			, ""	   	        			, "1"		, "3"			, .F.	    } )

aADD(aItMF2,{"internalTaxes"				,"type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{"internalTax"					,"type='bean'"	, ""	   	        			, "1"		, "5"			, .T.		} )

aADD(aItMF2,{"code"							,""				,'SFB->FB_CODIGO'				, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"description"					,""				,'SFB->FB_DESCR'				, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"taxOnValueFlag"				,""				,'IIF(SFB->FB_TIPCALC == "1","true","false")', "1"		, "1"			, .F.		} )
aADD(aItMF2,{"taxOnNetAmountFlag"			,""				,'IIF(SFB->FB_TIPCALC == "2","true","false")', "1"		, "1"			, .F.		} )
aADD(aItMF2,{"taxOnTotalAmountFlag"			,""				,'IIF(SFB->FB_TIPCALC == "3","true","false")', "1"		, "1"			, .F.		} )
aADD(aItMF2,{"taxOnCost"					,""				,'IIF(SFB->FB_TIPCALC == "4","true","false")', "1"		, "1"			, .F.		} )
aADD(aItMF2,{"amount"						,""				,'SFB->FB_ALIQ'					, "1"		, "1"			, .F.		} )
cPosicione := 'Iif(SFB->FB_MSBLQL == "1","false","true")'
aADD(aItMF2,{"activeFlag"					,""				,cPosicione						, "1"		, "1"			, .F.		} )

// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return
      
//--------------------------------------------------------
/*/{Protheus.doc} LJIMPVAT
Realiza a carga da integracao de impostos IVA(VAT)

@author  Carlos.Gorgulho
@since   04/09/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJIMPVAT()	

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0440"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "30"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0033						// Descricao do metodo - "Integracao Imp. IVA(VAT)"
cAlsMt 	:= "SFB"						// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= "FB_POSDTE"					// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT SFB.R_E_C_N_O_ AS SFBRECNO "
cQuery += " FROM __SFB SFB "
cQuery += " WHERE SFB.FB_FILIAL  = __FILIALSFB "
cQuery += " AND   SFB.FB_CLASSIF  = '3' "
cQuery += " AND   SFB.FB_CLASSE  = 'I' "
cQuery += " AND   SFB.FB_POSFLG  = '1' "
cQuery += " AND	  SFB.FB_POSDTE = '' "
cQuery += " AND   SFB.D_E_L_E_T_ = '' "
cQuery += " ORDER BY SFB.R_E_C_N_O_ "

//Parametros de Filtro
cParam := '"   ","ZZZ"'

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{"cService"						, ""			, '"vat"'			  			, "2"  		, ""   			, .F.		} )			
aADD(aItMF2,{"cRequest"						, "" 			, "@cStrXML"					, "2"  		, ""   			, .F.		} )			
aADD(aItMF2,{"bridgeCoreRequest"			, ""			, ""							, "1"		, "2"			, .F.		} )			
aADD(aItMF2,{"operation"         			, ""   			, "'createOrUpdate'"   	    	, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"params"            		   	, ""   			, ""	   	        			, "1"		, "3"			, .F.	    } )

aADD(aItMF2,{"vats"							,"type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{"vat"		  					,"type='bean'"	, ""	   	        			, "1"		, "5"			, .T.		} )

aADD(aItMF2,{"code"							,""				,'SFB->FB_CODIGO'				, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"description"					,""				,'SFB->FB_DESCR'				, "1"		, "1"			, .F.		} )
aADD(aItMF2,{"percentage"					,""				,'SFB->FB_ALIQ'					, "1"		, "1"			, .F.		} )
cPosicione := 'Iif(SFB->FB_MSBLQL == "1","false","true")'
aADD(aItMF2,{"activeFlag"					,""				,cPosicione						, "1"		, "1"			, .F.		} )

// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJIMPPRD
Realiza a carga da integracao de impostos por produto

@author  Totvs Varejo
@since   21/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJIMPPRD()

Local aMF1			:= {}		// Array com os dados da MF1
Local aMF2			:= {} 		// Array com os dados da MF2 
Local aItMF2		:= {}		// Array com os dados dos itens da MF2
Local cQuery		:= ""		// Query para buscar os dados
Local cParam		:= ""		// Parametros para filto
Local cSeqMt		:= ""		// Sequencia do metodo
Local cECOrd		:= ""		// Sequencia de execucao
Local cDescr		:= ""		// Descricao do metodo
Local cAlsMt		:= ""		// Alias utilizados
Local cIndx			:= ""		// Indice utilizado no alias principal
Local cParX6  		:= ""		// Parametros SX6
Local cDtEX			:= ""		// Campo para atualizacao de flag do registro

//Preenche variaveis especifica de cada metodo
cSeqMt 	:= "0410"				   		// Sequencial - 0 + (Ultimo metodo+1) + 0
cECOrd 	:= "27"							// Sequencial - (Ultimo metodo+1)
cDescr 	:= STR0034						// Descricao do metodo - "Integracao Impost. Prod."
cAlsMt 	:= "SB1|SB0|MF3"				// Alias utilizados em sequencia na query
cIndx	:= "01"							// Indice para posicionamento do alias principal
cParX6	:= ""							// Parametros do SX6
cDtEX 	:= ""							// Campo utilizado para atualizacao de flag do registro

//Query para buscar os dados da integracao
cQuery += " SELECT SB1.R_E_C_N_O_ AS SB1RECNO		   					"
cQuery += " FROM __SB1 SB1                              				"                      
cQuery += " INNER JOIN __SB0 SB0 ON                    				    "
cQuery += " (	SB0.B0_FILIAL = __FILIALSB0             				"
cQuery += "  AND SB0.B0_COD = SB1.B1_COD )         				        "
cQuery += " WHERE SB1.R_E_C_N_O_ NOT IN (               				"                      
cQuery += " 	SELECT SB1A.R_E_C_N_O_                  				"                       
cQuery += " 	FROM __SB1 SB1A                         				"
cQuery += " 	INNER JOIN __MF3 MF3 ON                 				"                      
cQuery += "					MF3.MF3_FILIAL = __FILIALMF3    			"
cQuery += " 		AND MF3.MF3_ECALIA = 'SB1'	        				"                      
cQuery += "    		AND (MF3.MF3_ECVCHV = SB1A.B1_FILIAL+SB1A.B1_COD)	"
cQuery += " 		AND MF3.MF3_ECORD = '27'            				" 
cQuery += "			AND MF3.D_E_L_E_T_ = ''    )						"
cQuery += " AND SB1.B1_FILIAL = __FILIALSB1             				"
cQuery += " AND SB0.B0_POSFLAG  = '1'                   				"
cQuery += " AND SB1.B1_TS <> ''                         				"
cQuery += " AND SB1.B1_COD >= __PARAM01		           				    "
cQuery += " AND SB1.B1_COD <= __PARAM02		            				"
cQuery += " AND SB1.D_E_L_E_T_ = ''                     				"
cQuery += " AND SB0.D_E_L_E_T_ = ''                     				"

//Parametros de Filtro
cParam := '"               ","ZZZZZZZZZZZZZZZ"'

//Monta array da MF1
aMF1 := LJARRMF1(cSeqMt,cECOrd,cDescr,cQuery,cParam,cAlsMt,cIndx,cParX6,cDtEX)

//Relaciona os campos e as TAGs
//			| MF2_ECTAG						| MF2_ECOBS		| MF2_ECVAL				   		|MF2_STRXML	| MF2_STRXML	| MF2_LPMF3 |
aADD(aItMF2,{ "cService"					, ""			, "'itemInternalTax'"			, "2"  		, ""			, .F.		} )			
aADD(aItMF2,{ "cRequest"					, "" 			, "@cStrXML"					, "2"  		, ""			, .F.		} )			
aADD(aItMF2,{ "bridgeCoreRequest"			, ""			, ""							, "1" 		, "2"			, .F.		} )			
aADD(aItMF2,{ "operation"         			, ""   			, "'createOrUpdate'"   			, "1"		, "1"			, .F.		} )
aADD(aItMF2,{ "params"            			, ""   			, ""	   	        			, "1"		, "3"			, .F.	    } )

aADD(aItMF2,{ "itemInternalTaxes"			, "type='list'"	, ""	   	        			, "1"		, "4"			, .F.		} )
aADD(aItMF2,{ "itemInternalTax"				, "type='bean'"	, ""	   	        			, "1"		, "5"			, .T.		} )

aADD(aItMF2,{"itemCode"		 				,""				, "AllTrim(SB1->B1_COD)"		, "1"		, "1" 			, .F.		} )
aADD(aItMF2,{"internalTaxCode"				,""				, 'Lj742ImpTS("COD_IMP")'		, "1"		, "1" 			, .F.		} )
aADD(aItMF2,{"amount"			   			,""				, 'Lj742ImpTS("ALIQ_IMP")'		, "1"		, "1"			, .F.		} )

// Monta array da MF2		
aMF2 := LJARRMF2(cECOrd,aItMF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Carga da Integracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJGrvCrgCli(aMF1,aMF2)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJTABAUX
Realiza a carga das tabelas auxiliares

@author  Carlos.Gorgulho
@since   28/07/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJTABAUX()

Local aSX5			:= {}
Local aMGA			:= {}       // Array com os dados depara             
Local aTpPrd		:= {}		// Array com os tipos de produto
Local aSYA			:= {}       // Array com os dados tabela pais             
Local aSFB 			:= {}		// Array com os dados tabela de impostos             
Local aSAE 			:= {}		// Array com os dados adm fin(forma pagto)            
Local nFor			:= 0
Local cQryUpd		:= ""
                        
dbSelectArea("SX5")
SX5->(dbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega MARCAS - SX5			   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSX5 := {}
aADD(aSX5,{ "NINTE" 	,"NINTENDO"			} )
aADD(aSX5,{ "ELECT"  	,"ELECTRONIC ARTS"	} )
aADD(aSX5,{ "ACTIV"    	,"ACTIVISION INC."	} )
aADD(aSX5,{ "SONY"   	,"SONY"				} )
aADD(aSX5,{ "BUBBL"   	,"BUBBLES INC."		} )
aADD(aSX5,{ "COCAC"   	,"COCA COLA"		} )
aADD(aSX5,{ "CAROL"   	,"CAROLINA HERRERA"	} )
aADD(aSX5,{ "CALVI"   	,"CALVIN KLEIN"		} )
aADD(aSX5,{ "POLO"   	,"POLO"				} )
aADD(aSX5,{ "JACKD"   	,"JACK DANIELS"		} )
aADD(aSX5,{ "BUDWE"   	,"BUDWEISER"		} )
aADD(aSX5,{ "SUGUS"   	,"SUGUS"			} )
aADD(aSX5,{ "NIKE"   	,"NIKE"				} )

For nFor := 1 to Len(aSX5)
	If !SX5->( dbSeek( FWXFilial("SX5") + "OG" + aSX5[nFor][1] ) )
		RecLock("SX5",.T.)		
		SX5->X5_FILIAL		:= FWXFilial("SX5")
		SX5->X5_TABELA      := "OG"
		SX5->X5_CHAVE       := aSX5[nFor][1]
		SX5->X5_DESCRI      := aSX5[nFor][2]
		SX5->X5_DESCSPA     := aSX5[nFor][2]
		SX5->X5_DESCENG     := aSX5[nFor][2]	 		
		SX5->( MsUnLock() )
	EndIf	
Next nFor 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega 9.29.1 Categorias del cliente ante los impuestos  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSX5 := {}
aADD(aSX5,{ "CF" 		,"Consumidor Final"							} )
aADD(aSX5,{ "EX"   		,"IVA Exento" 			  					} )
aADD(aSX5,{ "RI"    	,"IVA Responsable Inscripto"				} )
aADD(aSX5,{ "MT"	   	,"Responsable Monotributo"					} )
aADD(aSX5,{ "SNC"   	,"Sujeto No Categorizado"					} )
aADD(aSX5,{ "EXEG"   	,"Entidades Gubernamentales(Iva exento)"	} )
aADD(aSX5,{ "IBBEX"   	,"Exento"									} )
aADD(aSX5,{ "IBBLCL"   	,"Local"									} )
aADD(aSX5,{ "IBBCM"   	,"Conv. Multilateral"						} )
aADD(aSX5,{ "IBBNA"   	,"No Acredita"								} )
aADD(aSX5,{ "IBBAR"   	,"Alto Riesgo"								} )
aADD(aSX5,{ "IBLS30"   	,"Local -Fac anual May30M"					} )
aADD(aSX5,{ "IBLI30"   	,"Local -Fac anual Men30M"					} )
aADD(aSX5,{ "IBBMT"   	,"Monotributo"								} )
aADD(aSX5,{ "IBBRS"   	,"Regimen Simplificado"						} )
aADD(aSX5,{ "IBBRSP"   	,"RS - Padron"								} )
aADD(aSX5,{ "IBB144"   	,"RS - FactSup144"							} )
aADD(aSX5,{ "IBMS30"   	,"CM -Fac anual May30M"						} )
aADD(aSX5,{ "IBMI30"   	,"CM -Fac anual Men30M"						} )
aADD(aSX5,{ "CC"	   	,"Contribuyente Capital"					} )
aADD(aSX5,{ "CR"	   	,"Convenio La Rioja"						} )
aADD(aSX5,{ "RR"	   	,"Contribuyente La Rioja"					} )
aADD(aSX5,{ "CT"	   	,"Convenio Bs As/Tucuman"					} )
aADD(aSX5,{ "BC"	   	,"Convenio Tuc/Cba/Bs As"					} )
aADD(aSX5,{ "BF"	   	,"Convenio NC/CBA/Tuc"						} )
aADD(aSX5,{ "E2"	   	,"Convenio NC/SNL"							} )
 
nFor := 0
For nFor := 1 to Len(aSX5)
	If !SX5->( dbSeek( FWXFilial("SX5") + "OH" + aSX5[nFor][1] ) )
		RecLock("SX5",.T.)		
		SX5->X5_FILIAL		:= FWXFilial("SX5")
		SX5->X5_TABELA      := "OH"
		SX5->X5_CHAVE       := aSX5[nFor][1]
		SX5->X5_DESCRI      := aSX5[nFor][2]
		SX5->X5_DESCSPA     := aSX5[nFor][2]
		SX5->X5_DESCENG     := aSX5[nFor][2]	 		
		SX5->( MsUnLock() )
	EndIf	
Next nFor 
          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega 9.29.3 Tipos de Impuesto por Jurisdiccion   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSX5 := {}
aADD(aSX5,{ "IB" 		,"IIBB"										} )
aADD(aSX5,{ "IVA"   	,"VAT"		 			  					} )
aADD(aSX5,{ "MNC"    	,"TASA"										} )

nFor := 0
For nFor := 1 to Len(aSX5)
	If !SX5->( dbSeek( FWXFilial("SX5") + "OI" + aSX5[nFor][1] ) )
		RecLock("SX5",.T.)		
		SX5->X5_FILIAL		:= FWXFilial("SX5")
		SX5->X5_TABELA      := "OI"
		SX5->X5_CHAVE       := aSX5[nFor][1]
		SX5->X5_DESCRI      := aSX5[nFor][2]
		SX5->X5_DESCSPA     := aSX5[nFor][2]
		SX5->X5_DESCENG     := aSX5[nFor][2]	 		
		SX5->( MsUnLock() )
	EndIf	
Next nFor 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega 9.29.5 Categorias de items para los impuestos  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSX5 := {}
aADD(aSX5,{ "C" 	,"Exento a Consumidor Final"				} )
aADD(aSX5,{ "E"   	,"Exento"	 			  					} )
aADD(aSX5,{ "F"    	,"Fresco"									} )
aADD(aSX5,{ "G"	   	,"General"									} )
aADD(aSX5,{ "BN"   	,"Bebidas Analcoholicas"					} )
aADD(aSX5,{ "BA"   	,"Bebidas Alcoholicas"						} )
aADD(aSX5,{ "CM"   	,"Comunicaciones"							} )
aADD(aSX5,{ "N"   	,"Normal"									} )
aADD(aSX5,{ "FR"   	,"Agro"										} )

nFor := 0
For nFor := 1 to Len(aSX5)
	If !SX5->( dbSeek( FWXFilial("SX5") + "OJ" + aSX5[nFor][1] ) )
		RecLock("SX5",.T.)		
		SX5->X5_FILIAL		:= FWXFilial("SX5")
		SX5->X5_TABELA      := "OJ"
		SX5->X5_CHAVE       := aSX5[nFor][1]
		SX5->X5_DESCRI      := aSX5[nFor][2]
		SX5->X5_DESCSPA     := aSX5[nFor][2]
		SX5->X5_DESCENG     := aSX5[nFor][2]	 		
		SX5->( MsUnLock() )
	EndIf	
Next nFor 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega 9.29.6 Uso del item  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSX5 := {}
aADD(aSX5,{ "CONS" 	,"Consumo"									} )
aADD(aSX5,{ "USO"  	,"Bien de uso" 			  					} )

nFor := 0
For nFor := 1 to Len(aSX5)
	If !SX5->( dbSeek( FWXFilial("SX5") + "OL" + aSX5[nFor][1] ) )
		RecLock("SX5",.T.)		
		SX5->X5_FILIAL		:= FWXFilial("SX5")
		SX5->X5_TABELA      := "OL"
		SX5->X5_CHAVE       := aSX5[nFor][1]
		SX5->X5_DESCRI      := aSX5[nFor][2]
		SX5->X5_DESCSPA     := aSX5[nFor][2]
		SX5->X5_DESCENG     := aSX5[nFor][2]	 		
		SX5->( MsUnLock() )
	EndIf	
Next nFor 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega 9.29.8 Clase de Impuesto		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSX5 := {}
aADD(aSX5,{ "PERIVA"	,"Percepcion de IVA"						} )
aADD(aSX5,{ "IVA"  		,"IVA"		 			  					} )
aADD(aSX5,{ "IBCAP"  	,"Ingresoss Brutos Capital"					} )
aADD(aSX5,{ "IBBUE"    	,"Ingresos Brutos Buenos Aires"				} )
aADD(aSX5,{ "IBCAT"	   	,"Ingresos Brutos Catamarca"				} )
aADD(aSX5,{ "IBCHA"   	,"Ingresos Brutos Chaco"					} )
aADD(aSX5,{ "IBCHU"   	,"Ingresos Brutos Chubut"					} )
aADD(aSX5,{ "IBCBA"   	,"Ingresos Brutos Cordoba"					} )
aADD(aSX5,{ "IBCRR"   	,"Ingresos Brutos Corrientes"				} )
aADD(aSX5,{ "IBERS"   	,"Ingresos Brutos Entre Rios"				} )
aADD(aSX5,{ "IBFOR"   	,"Ingresos Brutos Formosa"					} )
aADD(aSX5,{ "IBJUJ"   	,"Ingresos Brutos Jujuy"					} )
aADD(aSX5,{ "IBLPA"   	,"Ingresos Brutos La Pampa"					} )
aADD(aSX5,{ "IBLAR"   	,"Ingresos Brutos La Rioja"					} )
aADD(aSX5,{ "IBMZA"   	,"Ingresos Brutos Mendoza"					} )
aADD(aSX5,{ "IBMIS"   	,"Ingresos Brutos Misiones"					} )
aADD(aSX5,{ "IBNEU"   	,"Ingresos Brutos Neuquen"					} )
aADD(aSX5,{ "IBRNG"   	,"Ingresos Brutos Rio Negro"				} )
aADD(aSX5,{ "IBSAL"   	,"Ingresos Brutos Salta"					} )
aADD(aSX5,{ "IBJUA"   	,"Ingresos Brutos San Juan"					} )
aADD(aSX5,{ "IBSLU"   	,"Ingresos Brutos San Luis"					} )
aADD(aSX5,{ "IBSCZ"   	,"Ingresos Brutos Santa Cruz"				} )
aADD(aSX5,{ "IBSFE"   	,"Ingresos Brutos Santa Fe"					} )
aADD(aSX5,{ "IBSDE"   	,"Ingresos Brutos Santiago del Estero"		} )
aADD(aSX5,{ "IBTDF"   	,"Ingresos Brutos Tierra del Fuego"			} )
aADD(aSX5,{ "IBTUC"   	,"Ingresos Brutos Tucuman"					} )

nFor := 0
For nFor := 1 to Len(aSX5)
	If !SX5->( dbSeek( FWXFilial("SX5") + "OM" + aSX5[nFor][1] ) )
		RecLock("SX5",.T.)		
		SX5->X5_FILIAL		:= FWXFilial("SX5")
		SX5->X5_TABELA      := "OM"
		SX5->X5_CHAVE       := aSX5[nFor][1]
		SX5->X5_DESCRI      := aSX5[nFor][2]
		SX5->X5_DESCSPA     := aSX5[nFor][2]
		SX5->X5_DESCENG     := aSX5[nFor][2]	 		
		SX5->( MsUnLock() )
	EndIf	
Next nFor 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega 9.29.9 Reglas de Impuestos  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSX5 := {}
aADD(aSX5,{ "1"	,"Percepcion IVA / Artículos General / IVA 10,5%"			} )
aADD(aSX5,{ "2"	,"Percepcion IVA / Articulos Agro / IVA 10,5%"				} )
aADD(aSX5,{ "3"	,"Percepcion IVA / Articulos General / IVA 21%"				} )
aADD(aSX5,{ "4"	,"Percepcion IVA / Articulos Agro / IVA 21%"				} )
aADD(aSX5,{ "5"	,"Percepcion IVA No categorizado / Articulos General"		} )
aADD(aSX5,{ "6"	,"Percepcion IVA No categorizado / Articulos Agro"			} )
aADD(aSX5,{ "7"	,"Ing Brutos capital / Articulos General" 					} )
aADD(aSX5,{ "8"	,"Ing Brutos capital / Articulos Exentos" 					} )
aADD(aSX5,{ "9"	,"Ing Brutos capital / Articulos Frescos" 					} )
aADD(aSX5,{ "10","Ing Brutos capital / Articulos Exentos a CF"				} )
aADD(aSX5,{ "11","Ing Brutos Tucuman / Local / Articulos General"			} )
aADD(aSX5,{ "12","Ing Brutos Tucuman / Local / Articulos Exentos"			} )
aADD(aSX5,{ "13","Ing Brutos Tucuman / Local / Articulos Frescos"			} )
aADD(aSX5,{ "14","Ing Brutos Tucuman / Local / Articulos Exentos a CF"		} )
aADD(aSX5,{ "15","Ing Brutos Tucuman / Conv. Mult. / Articulos General"		} )
aADD(aSX5,{ "16","Ing Brutos Tucuman / Conv. Mult. / Articulos Extentos"	} )
aADD(aSX5,{ "17","Ing Brutos Tucuman / Conv. Mult. / Articulos Frescos"		} )
aADD(aSX5,{ "18","Ing Brutos Tucuman / Conv. Mult. / Articulos Ex a CF"		} )
aADD(aSX5,{ "19","Ing Brutos San Luis / Conv. Mult. / Articulos General"	} )
aADD(aSX5,{ "20","Ing Brutos San Luis / Conv. Mult. / Articulos Exentos"	} )
aADD(aSX5,{ "21","Ing Brutos San Luis / Conv. Mult. / Articulos Frescos"	} )
aADD(aSX5,{ "22","Ing Brutos San Luis / Conv. Mult. / Articulos Ex a CF"	} )
aADD(aSX5,{ "23","Ing Brutos San Juan / Local / Articulos General"			} )
aADD(aSX5,{ "24","Ing Brutos San Juan / Conv. Mult. / Articulos General"	} )
aADD(aSX5,{ "25","Ing Brutos Chaco / Local / Articulos General"				} )
aADD(aSX5,{ "26","Ing Brutos Chaco / Monotributo / Articulos General"		} )
aADD(aSX5,{ "27","Ing Brutos Chaco / Conv. Mult. / Articulos General"		} )
aADD(aSX5,{ "28","Ing Brutos Cordoba / Conv. Mult. / Articulos General"		} )
aADD(aSX5,{ "29","Ing Brutos Cordoba / Monotributo / Articulos General"		} )
aADD(aSX5,{ "30","Ing Brutos Santa Fe / Conv. Mult. / Articulos General"	} )
aADD(aSX5,{ "31","Ing Brutos Santa Fe / Local / Articulos General"			} )
aADD(aSX5,{ "32","Ing Brutos Santa Fe / Monotributo / Articulos General"	} )
aADD(aSX5,{ "33","Ing Brutos Catamarca / Conv. Mult. / Articulos General"	} )
aADD(aSX5,{ "34","Ing Brutos San Luis / Conv. Mult. / Articulos General"	} )
aADD(aSX5,{ "35","Ing Brutos Mendoza / Local  / Articulos General"			} )
aADD(aSX5,{ "36","Ing Brutos Mendoza / Conv. Mult. / Articulos General"		} )
aADD(aSX5,{ "37","Ing Brutos La Pampa / Local  / Articulos General"			} )
aADD(aSX5,{ "38","Ing Brutos La Pampa / Conv. Mult. / Articulos General"	} )
aADD(aSX5,{ "39","Ing Brutos Salta / Local / Articulos General"				} )
aADD(aSX5,{ "40","Ing Brutos Salta / Conv. Mult. / Articulos General"		} )
aADD(aSX5,{ "41","Ing Brutos Salta / Resp. Monot. / Articulos General"		} )
aADD(aSX5,{ "42","Ing Brutos Bs As / Conv. Mult. / Articulos General"		} )
aADD(aSX5,{ "43","Ing Brutos Bs As / Resp. Monot. / Articulos General"		} )
aADD(aSX5,{ "44","Ing Brutos Bs As / Local / Articulos General"				} )

nFor := 0
For nFor := 1 to Len(aSX5)
	If !SX5->( dbSeek( FWXFilial("SX5") + "ON" + aSX5[nFor][1] ) )
		RecLock("SX5",.T.)		
		SX5->X5_FILIAL		:= FWXFilial("SX5")
		SX5->X5_TABELA      := "ON"
		SX5->X5_CHAVE       := aSX5[nFor][1]
		SX5->X5_DESCRI      := aSX5[nFor][2]
		SX5->X5_DESCSPA     := aSX5[nFor][2]
		SX5->X5_DESCENG     := aSX5[nFor][2]	 		
		SX5->( MsUnLock() )
	EndIf	
Next nFor 

//Carga na tabela de paises para seguir o padrao ISO 3166-1 alfa-3
aSYA := {}
aADD(aSYA,{ "ARG" , "ARGENTINA"		} )
aADD(aSYA,{ "BRA" , "BRASIL"		} )
aADD(aSYA,{ "BOL" , "BOLIVIA"		} )
aADD(aSYA,{ "CHL" , "CHILE"			} )
aADD(aSYA,{ "COL" , "COLOMBIA"		} )
aADD(aSYA,{ "MEX" , "MEXICO"		} )
aADD(aSYA,{ "PRY" , "PARAGUAY"		} )
aADD(aSYA,{ "URY" , "URUGUAY"		} )
aADD(aSYA,{ "VEN" , "VENEZUELA"		} )
aADD(aSYA,{ "PER" , "PERU"			} )
aADD(aSYA,{ "EX"  , "EXTRANJERO"	} )
	
dbSelectArea("SYA")
SYA->(dbSetOrder(1))

nFor := 0
For nFor := 1 to Len(aSYA)
	If !SYA->(dbSeek(FWXFilial("SYA") + aSYA[nFor][1] ) )
		RecLock("SYA",.T.)
		SYA->YA_FILIAL		:= FWXFilial("SYA")
		SYA->YA_CODGI		:= aSYA[nFor][1]
		SYA->YA_DESCR		:= aSYA[nFor][2]
		SYA->YA_NALADI		:= "2"							
		SYA->( MsUnLock() ) 
	EndIf
Next nFor

//Complementa tabela tipo de produtos 02-SX5
aTpPrd := {}
aADD(aTpPrd,{ "SV" 		,"SERVICIOS"		} )
aADD(aTpPrd,{ "CT" 		,"ENVASE"  			} )
aADD(aTpPrd,{ "MS" 		,"MISCELANEOS"		} )
aADD(aTpPrd,{ "CG" 		,"RECARGOS"			} )
aADD(aTpPrd,{ "NM" 		,"NORMAL"			} )
aADD(aTpPrd,{ "GR" 		,"GENERICO"			} )
aADD(aTpPrd,{ "DT" 		,"DEPARTAMENTAL"	} )

nFor := 0
For nFor := 1 to Len(aTpPrd)
	If !SX5->( dbSeek( FWXFilial("SX5") + "02" + aTpPrd[nFor][1] ) )
		RecLock("SX5",.T.)		
		SX5->X5_FILIAL		:= FWXFilial("SX5")
		SX5->X5_TABELA      := "02"
		SX5->X5_CHAVE       := aTpPrd[nFor][1]
		SX5->X5_DESCRI      := aTpPrd[nFor][2]
		SX5->X5_DESCSPA     := aTpPrd[nFor][2]
		SX5->X5_DESCENG     := aTpPrd[nFor][2]	 		
		SX5->( MsUnLock() )
	EndIf	
Next nFor 
    
    
                                                                                                                                    
//Carrega provincia para Extranjero                                                                                                         
aSX5 := {}
aADD(aSX5,{ "EX" 	,"Extranjero"								} ) 

nFor := 0
For nFor := 1 to Len(aSX5)
	If !SX5->( dbSeek( FWXFilial("SX5") + "12" + aSX5[nFor][1] ) )
		RecLock("SX5",.T.)		
		SX5->X5_FILIAL		:= FWXFilial("SX5")
		SX5->X5_TABELA      := "12"
		SX5->X5_CHAVE       := aSX5[nFor][1]
		SX5->X5_DESCRI      := aSX5[nFor][2]
		SX5->X5_DESCSPA     := aSX5[nFor][2]
		SX5->X5_DESCENG     := aSX5[nFor][2]	 		
		SX5->( MsUnLock() )
	EndIf	
Next nFor 



//Carga nos tipos de produtos
aMGA := {}
aADD(aMGA,{ "SV" , "SERV"	} )
aADD(aMGA,{ "CT" , "CONT"	} )
aADD(aMGA,{ "MS" , "MISC"	} )
aADD(aMGA,{ "CG" , "CHRG"	} )
aADD(aMGA,{ "NM" , "NORM"	} )
aADD(aMGA,{ "GR" , "GRAL"	} )
aADD(aMGA,{ "DT" , "DEPT"	} )
aADD(aMGA,{ "GE" , "WRTY"	} )
aADD(aMGA,{ "AI" , "GRAL"	} )
aADD(aMGA,{ "BN" , "GRAL"	} )
aADD(aMGA,{ "EM" , "GRAL"	} )
aADD(aMGA,{ "GG" , "GRAL"	} )
aADD(aMGA,{ "KT" , "GRAL"	} )
aADD(aMGA,{ "MC" , "GRAL"	} )
aADD(aMGA,{ "ME" , "GRAL"	} )
aADD(aMGA,{ "MO" , "GRAL"	} )
aADD(aMGA,{ "MP" , "GRAL"	} )
aADD(aMGA,{ "OI" , "GRAL"	} )
aADD(aMGA,{ "PA" , "GRAL"	} )
aADD(aMGA,{ "PI" , "GRAL"	} )
aADD(aMGA,{ "PP" , "GRAL"	} )
aADD(aMGA,{ "PV" , "GRAL"	} )
aADD(aMGA,{ "SL" , "GRAL"	} )
aADD(aMGA,{ "SP" , "GRAL"	} )

dbSelectArea("MGA")
MGA->( dbSetOrder(2) )

nFor := 0
For nFor := 1 to Len(aMGA)
	If !MGA->( dbSeek( FWXFilial("MGA") + Padr("ITEMTYPE",TamSx3("MGA_TIPO")[1]) + aMGA[nFor][1] ) )
		RecLock("MGA",.T.)		
		MGA->MGA_FILIAL		:= FWXFilial("MGA")
		MGA->MGA_TIPO		:= "ITEMTYPE"
		MGA->MGA_PROTHE		:= aMGA[nFor][1]
		MGA->MGA_ORIGEM		:= aMGA[nFor][2]		
		MGA->( MsUnLock() ) 
	EndIf
Next nFor
          
//Carga no depara de formas de pagamento
aMGA := {}
aADD(aMGA,{ "$|EF|U$S|EUR" 		,"1"	} )
aADD(aMGA,{ "CH|BOL"			,"2"	} )
aADD(aMGA,{ "VA|CO|FID|VP"   	,"3"	} )
aADD(aMGA,{ "CC|CD|DC" 			,"4"	} )
aADD(aMGA,{ "COD"    			,"5"	} )
aADD(aMGA,{ "NCC"		   		,"6"	} )
aADD(aMGA,{ "CR|FI"		   		,"7"	} )

dbSelectArea("MGA")
MGA->( dbSetOrder(2) )

nFor := 0
For nFor := 1 to Len(aMGA)
	If !MGA->( dbSeek( FWXFilial("MGA") + Padr("FPAGTO",TamSx3("MGA_TIPO")[1]) + aMGA[nFor][1] ) )
		RecLock("MGA",.T.)		
		MGA->MGA_FILIAL		:= FWXFilial("MGA")
		MGA->MGA_TIPO		:= "FPAGTO"
		MGA->MGA_PROTHE		:= aMGA[nFor][1]
		MGA->MGA_ORIGEM		:= aMGA[nFor][2]	
		MGA->( MsUnLock() )	
	EndIf
Next nFor

//Carga nas categorias de terminal
aMGA := {}
aADD(aMGA,{ "C1" 		,"Caja rapida Max 10 U"	} )
aADD(aMGA,{ "C2"  		,"Caja rapida Max 20 U"	} )
aADD(aMGA,{ "C3"		,"Solo efectivo"		} )
aADD(aMGA,{ "C4"		,"Solo dolares"			} )

dbSelectArea("MGA")
MGA->( dbSetOrder(2) )

nFor := 0
For nFor := 1 to Len(aMGA)
	If !MGA->( dbSeek( FWXFilial("MGA") + Padr("CTGTRM",TamSx3("MGA_TIPO")[1]) + aMGA[nFor][1] ) )
		RecLock("MGA",.T.)		
		MGA->MGA_FILIAL		:= FWXFilial("MGA")
		MGA->MGA_TIPO		:= "CTGTRM"
		MGA->MGA_PROTHE		:= aMGA[nFor][1]
		MGA->MGA_ORIGEM		:= aMGA[nFor][2]		
		MGA->( MsUnLock() )
	EndIf
Next nFor

//Carga depara moedas
aMGA := {}
aADD(aMGA,{ "0" 		,"$"	} )
aADD(aMGA,{ "1"  		,"U$S"	} )

dbSelectArea("MGA")
MGA->( dbSetOrder(2) )

nFor := 0
For nFor := 1 to Len(aMGA)
	If !MGA->( dbSeek( FWXFilial("MGA") + Padr("MOEDA",TamSx3("MGA_TIPO")[1]) + aMGA[nFor][1] ) )
		RecLock("MGA",.T.)		
		MGA->MGA_FILIAL		:= FWXFilial("MGA")
		MGA->MGA_TIPO		:= "MOEDA"
		MGA->MGA_PROTHE		:= aMGA[nFor][1]
		MGA->MGA_ORIGEM		:= aMGA[nFor][2]		
		MGA->( MsUnLock() )	
	EndIf
Next nFor

//Carga no depara de Pais
aMGA := {}
aADD(aMGA,{ "063" 		,"ARG"	} )
aADD(aMGA,{ "250"  		,"ARG"	} )
aADD(aMGA,{ "ARG"		,"ARG"	} )
aADD(aMGA,{ "097"		,"BOL"	} )
aADD(aMGA,{ "BOL"		,"BOL"	} )
aADD(aMGA,{ "105"		,"BRA"	} )
aADD(aMGA,{ "BRA"		,"BRA"	} )
aADD(aMGA,{ "158"		,"CHL"	} )
aADD(aMGA,{ "CHL"		,"CHL"	} )
aADD(aMGA,{ "169"		,"COL"	} )
aADD(aMGA,{ "COL"		,"COL"	} )
aADD(aMGA,{ "493"		,"MEX"	} )
aADD(aMGA,{ "MEX"		,"MEX"	} )
aADD(aMGA,{ "589"		,"PER"	} )
aADD(aMGA,{ "PER"		,"PER"	} )
aADD(aMGA,{ "586"		,"PRY"	} )
aADD(aMGA,{ "PRY"		,"PRY"	} )
aADD(aMGA,{ "845"		,"URY"	} )
aADD(aMGA,{ "URY"		,"URY"	} )
aADD(aMGA,{ "850"		,"VEN"	} )
aADD(aMGA,{ "VEN"		,"VEN"	} )
aADD(aMGA,{ "EX"		,"EX"	} )

dbSelectArea("MGA")
MGA->( dbSetOrder(2) )

nFor := 0
For nFor := 1 to Len(aMGA)
	If !MGA->( dbSeek( FWXFilial("MGA") + Padr("PAIS",TamSx3("MGA_TIPO")[1]) + aMGA[nFor][1] ) )
		RecLock("MGA",.T.)		
		MGA->MGA_FILIAL		:= FWXFilial("MGA")
		MGA->MGA_TIPO		:= "PAIS"
		MGA->MGA_PROTHE		:= aMGA[nFor][1]
		MGA->MGA_ORIGEM		:= aMGA[nFor][2]		
		MGA->( MsUnLock() )
	EndIf
Next nFor

//Carga dos impostos pré-definidos SFB - Impostos IVA Produtos
aSFB := {}
aADD(aSFB,{ "IVV" 		,"IVA 0%"							,0.00 ,"2","N","1","N","3","N","I","1","M100IVAI","M460IVAI"} )//IVA dos Produtos         
aADD(aSFB,{ "IVX" 		,"IVA 10.5%"						,10.50,"4","N","1","N","3","N","I","1","M100IVAI","M460IVAI"} )//IVA dos Produtos
aADD(aSFB,{ "IVY" 		,"IVA 21%"							,21.00,"1","N","1","N","3","N","I","1","M100IVAI","M460IVAI"} )//IVA dos Produtos
aADD(aSFB,{ "IVZ" 		,"IVA 27%"							,27.00,"3","N","1","N","3","N","I","1","M100IVAI","M460IVAI"} )//IVA dos Produtos
aADD(aSFB,{ "IIA" 		,"IMP. INT. LEY 111"				,0.25 ,"5","N","1","N","2","N","I","1","",""} )//Impostos Internos
aADD(aSFB,{ "IIB" 		,"IMP. INT. GASEOSAS"				,2.00 ,"5","N","1","N","2","N","I","1","",""} )//Impostos Internos
aADD(aSFB,{ "IIC" 		,"IMP. INT. CIGARRILLOS"			,0.30 ,"5","N","1","N","2","N","I","1","",""} )//Impostos Internos
aADD(aSFB,{ "IID" 		,"IMP. INT. LEY 1234"				,5.78 ,"5","N","1","N","2","N","I","1","",""} )//Impostos Internos
aADD(aSFB,{ "IIE" 		,"IMP. INT. SOBRE COSTO LEY 23.0"	,0.66 ,"5","N","1","N","2","N","I","1","","" } )//Impostos Internos

dbSelectArea("SFB")
SFB->(dbSetOrder(1))

nFor := 0
For nFor := 1 to Len(aSFB)           
	If !SFB->( dbSeek( FWXFilial("SFB") + aSFB[nFor][1] ) )
		RecLock("SFB",.T.)		
		SFB->FB_FILIAL		:= FWXFilial("SFB")
		SFB->FB_CODIGO		:= aSFB[nFor][1]
		SFB->FB_DESCR		:= aSFB[nFor][2]
		SFB->FB_ALIQ		:= aSFB[nFor][3]
		SFB->FB_CPOLVRO		:= aSFB[nFor][4]
		SFB->FB_DUPLO		:= aSFB[nFor][5]			
		SFB->FB_RELACIO		:= aSFB[nFor][6]
		SFB->FB_TABELA		:= aSFB[nFor][7]
		SFB->FB_CLASSIF		:= aSFB[nFor][8]
		SFB->FB_INTEIC		:= aSFB[nFor][9]
		SFB->FB_CLASSE		:= aSFB[nFor][10]						
		SFB->FB_POSFLG		:= aSFB[nFor][11]
		SFB->FB_FORMENT		:= aSFB[nFor][12]										
		SFB->FB_FORMSAI		:= aSFB[nFor][13]												
		SFB->( MsUnLock() )	
	EndIf	
Next nFor

// Limpa as formas de pagamento que nao sao tratadas pela Synthesis
aSX5 := {}
aADD(aSX5,{ "$"		} )
aADD(aSX5,{ "U$S"	} )

nFor := 0
For nFor := 1 to Len(aSX5)
	If SX5->(dbSeek(FWXFilial("SX5") + "24" + aSX5[nFor][1]))
		RecLock("SX5",.F.)		
		dbDelete()			   				
		SX5->( MsUnLock() )
	EndIf	
Next nFor 


//Inclui formas de pagamento utilizadas na integracao Synthesis
aSX5 := {}
aADD(aSX5,{ "$"  	,"CASH(PESOS)"			  					} )
aADD(aSX5,{ "U$S"  	,"CASH(DOLAR)" 			  					} )
aADD(aSX5,{ "EUR"  	,"CASH(EURO)" 			  					} )
aADD(aSX5,{ "COD"  	,"CASH ON DELIVERY"		  					} )
aADD(aSX5,{ "NCC" 	,"NOTA DE CREDITO"							} )

nFor := 0
For nFor := 1 to Len(aSX5)
	If !SX5->( dbSeek( FWXFilial("SX5") + "24" + aSX5[nFor][1] ) )
		RecLock("SX5",.T.)		
		SX5->X5_FILIAL		:= FWXFilial("SX5")
		SX5->X5_TABELA      := "24"
		SX5->X5_CHAVE       := aSX5[nFor][1]
		SX5->X5_DESCRI      := aSX5[nFor][2]
		SX5->X5_DESCSPA     := aSX5[nFor][2]
		SX5->X5_DESCENG     := aSX5[nFor][2]	 		
		SX5->( MsUnLock() )
	EndIf	
Next nFor 

// Carga SAE - Administradoras cartao serao utilizadas como forma de pagamento na integracao
aSAE := {} 
aADD(aSAE,{ "VIS" 		,"VISA"					,30,0.00,0,"CC",0,"N","VIS","2",2,"2",0,0,"1","1"} )
aADD(aSAE,{ "AMX" 		,"AMERICAN EXPRESS"		,30,0.00,0,"CC",0,"N","AMX","2",2,"2",0,0,"1","1"} )
aADD(aSAE,{ "MST" 		,"MASTERCARD"			,30,0.00,0,"CC",0,"N","MST","2",2,"2",0,0,"1","1"} )
aADD(aSAE,{ "NRJ" 		,"NARANJA"				,30,0.00,0,"CC",0,"N","NRJ","2",2,"2",0,0,"1","1"} )
aADD(aSAE,{ "ELC" 		,"VISA ELECTRON"		,30,0.00,0,"CD",0,"N","ELC","2",2,"2",0,0,"1","1"} )
aADD(aSAE,{ "MAE" 		,"MAESTRO"				,30,0.00,0,"CD",0,"N","MAE","2",2,"2",0,0,"1","1"} )
aADD(aSAE,{ "NTV" 		,"NATIVA"				,30,0.00,0,"CC",0,"N","NTV","2",2,"2",0,0,"1","1"} )
aADD(aSAE,{ "AGE" 		,"ARGENCARD"			,30,0.00,0,"CC",0,"N","AGE","2",2,"2",0,0,"1","1"} )
aADD(aSAE,{ "DNE" 		,"DINERS"				,30,0.00,0,"CC",0,"N","DNE","2",2,"2",0,0,"1","1"} )
aADD(aSAE,{ "MDB" 		,"MASTERCARD DEBITO"	,30,0.00,0,"CD",0,"N","MDB","2",2,"2",0,0,"1","1"} )

dbSelectArea("SAE")
SAE->(dbSetOrder(1))

nFor := 0
For nFor := 1 to Len(aSAE)           
	If !SAE->(dbSeek(FWXFilial("SAE") + aSAE[nFor][1]))
		RecLock("SAE",.T.)		
		SAE->AE_FILIAL		:= FWXFilial("SAE")
		SAE->AE_COD			:= aSAE[nFor][1]
		SAE->AE_DESC		:= aSAE[nFor][2]
		SAE->AE_DIAS		:= aSAE[nFor][3]
		SAE->AE_TAXA		:= aSAE[nFor][4]
		SAE->AE_VENCTO		:= aSAE[nFor][5]
		SAE->AE_TIPO		:= aSAE[nFor][6]
		SAE->AE_VENCFIN		:= aSAE[nFor][7]
		SAE->AE_FINPRO		:= aSAE[nFor][8]
		SAE->AE_CODCLI		:= aSAE[nFor][9]
		SAE->AE_PLABEL		:= aSAE[nFor][10]
		SAE->AE_AGLPARC		:= aSAE[nFor][11]
		SAE->AE_SEGURAD		:= aSAE[nFor][12]
		SAE->AE_PARCDE		:= aSAE[nFor][13] 																						
		SAE->AE_PARCATE		:= aSAE[nFor][14]
		SAE->AE_DIAUTIL		:= aSAE[nFor][15]		
		SAE->AE_POSFLG		:= aSAE[nFor][16]		
		SAE->( MsUnLock() )	
	EndIf	
Next nFor


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta o A1_COD_MUN para utilizar tabela CC2 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dbSetOrder(2))
If SX3->(dbSeek("A1_COD_MUN"))
	RecLock("SX3",.F.)
	SX3->X3_F3 		:= "CC2SA1"
	SX3->X3_FOLDER  := "1"
	SX3->X3_TRIGGER := "S"		
	SX3->X3_VALID	:= 'Vazio() .Or. ExistCpo("CC2",M->A1_EST+M->A1_COD_MUN)'			
	dbCommit()
	SX3->(MsUnLock())
Endif           


/*
//Ativa o envio de todas as unidades de medidas

dbSelectArea("SAH")

cQryUpd := " UPDATE " + RetSqlName("SAH") + "  SET AH_POSFLAG = '1' "

TCSqlExec(cQryUpd)

TCRefresh(RetFileName("SAH"))
*/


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

oDlg:cToolTip := STR0072 //"Pantalla para Múltiplas Seleções de Sucursales/Filiais" 

oDlg:cTitle   := STR0073 //"Selecione a(s) Empresa(s) para Actualização" 

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", STR0074 Size 178, 095 Of oDlg Pixel //"Empresa" 
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], LJVerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0075 Message STR0076+ CRLF + STR0075 Size 40, 007 Pixel Of oDlg; //"Todos"###"Marca / Desmarca"+ CRLF + "Todos" 
on Click LJMarcaTodos( lChk, @aVetor, oLbx )

// Marca/Desmarca por mascara
@ 113, 51 Say   oSay Prompt STR0074 Size  40, 08 Of oDlg Pixel //"Empresa" 
@ 112, 80 MSGet oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message STR0077  Of oDlg //"Máscara Empresa ( ?? )" 
oSay:cToolTip := oMascEmp:cToolTip

@ 128, 10 Button oButInv    Prompt STR0078  Size 32, 12 Pixel Action ( LJInvSelecao( @aVetor, oLbx, @lChk, oChkMar ), LJVerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Inverter" 
Message STR0079 Of oDlg //"Inverter Seleção" 
oButInv:SetCss( CSSBOTAO )
@ 128, 50 Button oButMarc   Prompt STR0080    Size 32, 12 Pixel Action ( LJMarcaMas( oLbx, aVetor, cMascEmp, .T. ), LJVerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Marcar" 
Message STR0081 + CRLF + STR0082    Of oDlg //"Marcar usando" + CRLF + "máscara ( ?? )" 
oButMarc:SetCss( CSSBOTAO )
@ 128, 80 Button oButDMar   Prompt STR0083 Size 32, 12 Pixel Action ( LJMarcaMas( oLbx, aVetor, cMascEmp, .F. ), LJVerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Desmarcar" 
Message STR0084 + CRLF + STR0082 Of oDlg //"Desmarcar usando" + CRLF + "máscara ( ?? )" 
oButDMar:SetCss( CSSBOTAO )
@ 112, 157  Button oButOk   Prompt STR0085  Size 32, 12 Pixel Action (  LJRetSelecao( @aRet, aVetor ), oDlg:End()  ) ; //"Processar" 
Message STR0086 + CRLF + STR0087 Of oDlg //"Confirma a seleção e efetua" + CRLF + "o processamento" 
oButOk:SetCss( CSSBOTAO )
@ 128, 157  Button oButCanc Prompt STR0088   Size 32, 12 Pixel Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) ; //"Cancelar" 
Message STR0089 + CRLF + STR0090 Of oDlg //"Cancela o processamento" + CRLF + "e abandona a aplicação" 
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

Default aRet	:= {}
Default aVetor  := {}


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

Default aVetor		:= {}
Default cMascEmp    := ""
Default lMarDes     := .T.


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

Default aVetor := {}
Default lChk   := .T.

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
	MsgStop( STR0091 + ; //"Não foi possível a abertura da tabela " 
	IIf( lShared, STR0092, "de empresas (SM0) de forma exclusiva." ), "ATENÇÃO" ) //"de empresas (SM0)."###"de empresas (SM0) de forma exclusiva."###"ATENÇÃO" 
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
		cRet += "." + CRLF
		cRet += "." + cFile + CRLF
		cRet += Replicate( "=" , 128 ) + CRLF
		Exit
	EndIf

	FT_FSKIP()
End

FT_FUSE()

Return cRet