#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFINTEGRAESOCIAL.CH"

#DEFINE TAMMAXXML 400000  //Tamanho da String de erro

Static aTAFCodErr := TAFCodErr()
//-------------------------------------------------------------------
/*/{Protheus.doc} TafPrepInt

API de integração do xml do eSocial para o TOTVS Automação Fiscal

@Param          
	cEmpEnv 	- Empresa do registro no ERP
	cFilEnv 	- Filial do registro no ERP
	cXml		- String contendo o XML no formato do Layout do eSocial
	cKey		- Chave do registro
	cTpInteg	- Tipo da integração ( "1" = Online ; "2" = Banco-a-banco ; "3" - Chamada TAFAINTEG; 4 - Chamada dentro de funções do TAF )
	cEvento		- Código do Evento que está sendo enviado ( Exemplo: S1010, S1020, S1030, etc.. )
	cXERPAlias	- Alias da tabela TAFXERP ( log de integração do TAF )
	cTicket		- Código do Ticket ( lote ) que o registro está sendo integrado
	cStatQueue	- Indica se o registro será considerado na fila de integração. Informe 'F' para que seja
				  considerado. Enviar como parâmetro para que seja retornado o status de Fila. Se mantiver
				  'F' é porque o registro foi processado com sucesso ou permanece na fila, se retornar
				  'R' é porque o erro de integração foi impeditivo para manter o registro na fila.
	aStsInteg	- Array para o retorno das mensagens/status de Integração (passagem por referência)
				  [1] - logico - determina se a mensagem é de uma integração bem sucedida
				  [2] - caracter - status do registro (codigo utilizado na TAFXERP)
				   	 	1 - Incluido
				   	 	2 - Alterado
				   	 	3 - Excluido
				   	 	4 - Aguardando na Fila
				   	 	8 - Filhos Duplicado
				   	 	9 - Erro
				  [3] - Codigo do Erro
				  [4] - Descrição da Mensagem de Integração
	Obs: A utilização deste parâmetro (por referência) substitui a necessidade de avaliar o retorno da função.
	Foi criado esse parâmetro ao inves de alterar o retorno da função por causa do legado.
	lExcluiObjs - Determina se deve ser executado a função DelClassIntf para a limpeza das variaveis de interface.
@Return	
	aErros	- Array contendo os erros encontrados durante a integração que impediram
			  a importação do registro. Se estiver vazio o registro foi integrado com sucesso.
			  
@author Rodrigo Aguilar
@since 05/2015
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Function TafPrepInt( cEmpEnv, cFilEnv, cXml, cKey, cTpInteg, cEvento, cXERPAlias, cTicket, cStatQueue, aStsInteg, lExcluiObjs, cOwner, cFilTran, cPredeces )

local cFilOri   		as char
local cLayout	  		as char
local cTagEvt   		as char
local cAliasReg		as char
local cEvCad	  		as char
local cEvMen	  		as char
local cEvEve	  		as char
local cBancoDB 		as char
local cErroXERP		as char 
local cCodErroXERP	as char
local cStatusXERP		as char
local cAmbEsocial  	as char
local cTagMain		as char
local cFilBKP			as char
local cEmpBKP			as char
local cOper			as char
Local cQry				as char
Local cAliasQry		as char
Local cStatsPrd 		as char
Local cCodErrPr		as char
Local cErroPrd		as char
Local cTafAlias		as char

local nOper        	as numeric
local nOrderChvNeg 	as numeric
local nOrderChvUnc	as numeric
local nOpc         	as numeric
local nRecnoXERP   	as numeric
local nErr		   		as numeric
local nTamEmp			as numeric
local nTamFil			as numeric
Local nTafRecno		as numeric

local aLayout 		as array
local aErros  		as array
local aModels 		as array
local aRet    		as array
local aEvtTafRt	   	as array
local aSM0				as array
local aStsInteg		as array
local aAreaXERP		as array

local lIntOnline		as logical
local lErroXErp 		as logical

local oXml    		as object
local oModel   		as object

Private oHMControl	as object

Default cEmpEnv		:= ""
Default cFilEnv		:= ""
Default cXml			:= ""
Default cKey			:= ""
Default cTpInteg		:= ""
Default cEvento		:= ""
Default cXERPAlias	:= ""
Default cTicket		:= ""
Default cStatQueue	:= ""
Default aStsInteg		:= {}
Default lExcluiObjs 	:= .T.
Default cOwner		:= ""
Default cFilTran		:= ""
Default cPredeces		:= ""                                               

cFilOri   		:= ''
cLayout		:= ''
cTagEvt   		:= ''
cAliasReg 		:= ''
cEvCad			:=	"1000|1005|1010|1020|1030|1035|1040|1050|1060|1070|1080"																//Layouts Cadastrais
cEvMen			:=	"1100|1200|1202|1207|1210|1220|1250|1260|1270|1280|1299|1300|1310|1320|1330|1340|1360|1370|1400|1800|1298|"		//Layouts Mensais
cEvEve			:=	"2190|2200|2206|2205|2210|2220|2230|2240|2241|2250|2280|2298|2299|2300|2306|2320|2325|2330|2340|2345|" +;		//Layouts Eventuais
					"2360|2365|2400|2405|2420|2440|2600|2620|2399|2800|2820|3000|4000|5001|5002|5011|5012|1295|2260"					//Layouts Eventuais
cBancoDB 		:= Upper(AllTrim(TcGetDB()))
cErroXERP		:= ""
cCodErroXERP	:= ""
cStatusXERP	:= ""
cAmbEsocial   :=  GetNewPar( "MV_TAFAMBE", "" )
cTagMain		:= ""
cFilBKP		:= cFilAnt
cEmpBKP		:= cEmpAnt
cOper			:= ""
cQry			:= ""
cAliasQry		:= GetNextAlias()
cStatsPrd		:= ""
cCodErrPr		:= ""
cErroPrd		:= ""
cTafAlias		:= ""
					
nOper        	:= 0
nOrderChvNeg 	:= 0
nOrderChvUnc 	:= 0
nOpc         	:= 3
nRecnoXERP   	:= 0
nTafRecno		:= 0

aLayout 		:= {}
aErros  		:= {} 
aModels 		:= {}
aRet    		:= {}
aEvtTafRt     := {}
aSM0			:=	SM0->(GetArea())
aStsInteg		:= Array(4)
aAreaXERP 		:= {}

lIntOnline 	:= ( cTpInteg == '1' .Or. cTpInteg == "4" )
lErroXErp		:= .F.

oXml    		:= Nil
oModel  		:= Nil

//Valores Default do array de status/mensagens
aStsInteg[1] := .T.
aStsInteg[2] := '0'
aStsInteg[3] := '000000'
aStsInteg[4] := ''

//Integração Banco a Banco
if !lIntOnline 
	
	//Chamada da TAFAINTEG, ou seja, a informação deve ser integrada
	if cTpInteg $ '2|3'
			
		//Alimento cLayout com o registro da tabela TAFST2
		cLayout	:=	right( alltrim( cEvento ), 4 )				
	
		//Busco o código da Empresa+Filial Gravada na TAFST2
		cFilOri := alltrim( cFilEnv )
		
		cKey    := alltrim( cKey )
		
		cTicket := alltrim( cTicket )
	
		if cTpInteg == '2'
			eSocExtST1( cLayout , cXml , cEmpEnv + cFilOri , cKey , cTicket )
		endif
	endif
//Integração Nativa
else

	//Alimento cLayout com o registro informado pela origem da integração online ( Parâmetro )
	cLayout	:=	right( alltrim( cEvento ), 4 )
	
	if cTpInteg == "4"
		cFilOri := alltrim( cFilEnv )
		cFilTaf := FTafGetFil(AllTrim(cFilEnv))
	else
		//Alimento cLayout com o registro informado pela origem da integração online ( Parâmetro )
		//cLayout	:=	right( alltrim( cEvento ), 4 )
		
		//Busco o código da Empresa+Filial informada nos parametros da função
		cFilOri := alltrim( cEmpEnv ) + alltrim( cFilEnv )
		cFilTaf := FTafGetFil(AllTrim(cEmpEnv)+AllTrim(cFilEnv))
	endif
	
	//Posiciono na Empresa + Filial Correta
	nTamEmp := Len(SM0->M0_CODIGO)
	nTamFil := Len(SM0->M0_CODFIL)
	If SM0->(MsSeek(PADR(cEmpEnv,nTamEmp) + PADR(cFilTaf,nTamFil)))
		cEmpAnt := SM0->M0_CODIGO
		cFilAnt := SM0->M0_CODFIL
	Else
		cFilOri := ""
	Endif
	
endif

//Tiro os espaços em branco no inicio e final do XML e armazeno na variável
cXml := EncodeUtf8(alltrim( cXml ))

if !Empty( cFilOri ) .and. cTpInteg <> '2'
	
	// -----------------------------------------------------------------------------------------------------------------------------------------------------
	//Busco o Nome da função que será utilizada na integração
	aEvtTafRt	:=  TAFRotinas("S-"+cLayout,4,.F.,2)
	// -----------------------------------------------------------------------------------------------------------------------------------------------------
	// --> Migrar a atribuição de cFunction para o retorno do TAFRotinas; eliminar a função xTafFunLay().
	//	Isso já havia sido feito na entrega do requisito de validação <tpAmb>, porém não foi mergeado corretamente e esse ajuste foi realizado durante TS.
	//	Para não correr o risco de parar a integração, se manteve a função xTafFunLay().
	// **********************************
	cTagMain   :=  "/" + aEvtTafRt[9]
	// cFunction :=	aEvtTafRt[7]
	// **********************************
	cFunction	:=	xTAFFunLay( cLayout,, @cTagEvt )
	// -----------------------------------------------------------------------------------------------------------------------------------------------------
			
	//Verifica se a função existe no RPO
	if findfunction( cFunction )
	
		//Instancia objeto em oXML
		oXML := tXmlManager():New()
	
		If cBancoDB == "ORACLE"
			cXml := StrTran(cXml,Chr(13),"")
			cXml := StrTran(cXml,Chr(10),"")
		
			//Tratamento para integração Oracle onde o XML vem com o último caracter faltando
			if substr( alltrim( cXml ), len( cXml ), 1 ) <> ">"
				cXml += ">"
			endIf
		EndIf
		
		//Caso seja possível Parsear o XML faço a integração dos dados
		if !Empty( cXml ) .and. oXML:Parse( FTrocaPath(cXml,"eSocial") )
			if !lIntOnline
				oXml:bDecodeUtf8	
			endIf
			
			//Para os Layouts Iniciais temos a quebra do XML de acordo com a operação, conforme abaixo:
			if cLayout $ cEvCad
			
				//Tomar cuidado, pois é case sensitive.
				if oXml:xPathHasNode( "/" + oXML:cPath + cTAGEvt + "/inclusao" )
					nOpc := 3 //Operação de Inclusão
					
				elseIf oXml:xPathHasNode( "/" + oXML:cPath + cTAGEvt + "/alteracao" )
					nOpc := 4 //Operação de Alteração
					
				elseIf oXml:xPathHasNode( "/" + oXML:cPath + cTAGEvt + "/exclusao" )
					nOpc := 5 //Operação de Exclusão
					
				endIf
	
			elseIf ( cLayout $ cEvMen ) .or. ( cLayout $ cEvEve )

				//Tratamento para que quando se trate de eventos mensais/periodicos seja encontrado o caminho correto da TAG
				//de retificação
				cLayEven := 'S-'+cLayout
				cTAGEvt := '/' + TAFRotinas(cLayEven,4,.F.,2)[9]
								
				//Para os eventos mensais e eventuais, o que indica que é uma alteração ou inclusão
				//é a tag indRetificacao, então faço as devidas verificações para atribuir valor ao nOpc.
				//Importante: Para esses eventos, a exclusão é feita através do evento S-3000.
				cTagRetif := "/" + oXML:cPath + cTAGEvt + "/ideEvento/indRetif"
	
				If oXml:xPathHasNode( cTagRetif )
					If oXml:xPathGetNodeValue( cTagRetif ) == "1"
						nOpc := 3
					ElseIf oXml:xPathGetNodeValue( cTagRetif ) == "2"
						nOpc := 4
					EndIf
				EndIf
			endIf
	
			//Verificação se o ambiente esta configurado certo
			If oXml:xPathHasNode( "/" + oXML:cPath + cTagMain + "/ideEvento/tpAmb" ) .and. !empty( cAmbEsocial ) .and. oXml:xPathGetNodeValue( "/" + oXML:cPath + cTagMain + "/ideEvento/tpAmb" ) <> cAmbEsocial
				aErros := { "Erro de Ambiente do eSocial - O tipo de Ambiente enviado na tag <tpAmb> difere-se do Ambiente configurado no TAF." }
			ElseIf !Empty(cPredeces)		
				
				//Query para buscar informações do registro predecessor
				cQry += "SELECT TAFRECNO, TAFSTATUS, TAFCODERR, R_E_C_N_O_" 
				cQry += " FROM TAFXERP TAFXERP"
				cQry += " WHERE TAFXERP.TAFKEY = '" + cPredeces + "'"
				cQry += " AND TAFXERP.D_E_L_E_T_ = ''"
				cQry += " ORDER BY TAFXERP.R_E_C_N_O_ DESC" 
				
				cQry := ChangeQuery(cQry)
				
				DbUseArea(.T., "TOPCONN", TcGenQry(,, cQry), cAliasQry, .F., .T.)
								
				DbSelectArea(cAliasQry)
				(cAliasQry)->(dbGoTop())
				
				nTafRecno	:= (cAliasQry)->TAFRECNO
				cStatsPrd	:= (cAliasQry)->TAFSTATUS 
				cCodErrPr	:= (cAliasQry)->TAFCODERR 
				lErroXErp := !Empty(cCodErrPr) 
				
				//Posiciono o registro para pegar a descrição do erro no campo memo 
				aAreaXERP := (cXERPAlias)->( GetArea() )
				
				( cXERPAlias )->( DBGoTo( (cAliasQry)->R_E_C_N_O_ ) )
				cErroPrd 	:= ( cXERPAlias )->TAFERR		
				
				RestArea( aAreaXERP )
				
				//Verifico se o registro predecessor se encontra na TAFXERP
				If (cAliasQry)->(EOF())
					cCodErroXERP	:= "000030" //Registro não integrado devido erro de Predecessão. Duplo clique para mais informações! 
					aErros 		:= { "Erro de Predecessão. Não foi possível encontrar o registro predecessor '" + Alltrim(cPredeces) + "' na tabela TAFXERP." }
					cErroXERP 		:= aErros[1]
				//Verifico se o registro predecessor se encontra integrado com sucesso
				ElseIf !cStatsPrd $ "1|2|3|" .OR. lErroXErp	
					//Monto a mensagem de erro de predecessão
					cErroPrd := Alltrim(cCodErrPr) + ": " + Alltrim(cErroPrd)
					
					cCodErroXERP	:= "000030" //Registro não integrado devido erro de Predecessão. Duplo clique para mais informações! 
					aErros 		:= { "Erro de Predecessão. O registro predecessor '" + Alltrim(cPredeces) + "' não foi integrado devido ao seguinte erro: '" + cErroPrd + "'" }
					cErroXERP 		:= aErros[1]
				Else	
				
					TafHMControl(@oHMControl, 'S-' + cLayout )
					aRet	   := &(cFunction + "( cLayout, @nOpc, cFilOri, oXml, cOwner, cFilTran, cPredeces, nTafRecno)") 
					aErros	   := aRet[02]
		
				Endif
				
				(cAliasQry)->(DbCloseArea())
			
			Else	
				
				TafHMControl(@oHMControl, 'S-' + cLayout )								
				aRet	   := &(cFunction + "( cLayout, @nOpc, cFilOri, oXml, cOwner, cFilTran, cPredeces, nTafRecno)")
				aErros	   := aRet[02]

			EndIf
			
			//Monta a mensagem que será gravada na TAFXERP ou retornada ao SIGAGPE ( quando integração online ) e o status que será registrado na TAFXERP
			If len( aErros ) > 0
			
				//Tratamento de erro para o evento de afastamento (S-2230)
				If !Empty(cPredeces) .AND. Empty(cCodErroXERP) .AND. Alltrim(cEvento) == "S-2230" .AND. cStatQueue == "F"
					cCodErroXERP := "000031"
					cErroXERP := aErros[1]
				EndIf
				
				//Ignoro a busca do código, se o erro estiver relacionado a predecesão ou regras do afastamento
				If !cCodErroXERP $ "000030|000031|"
					cCodErroXERP := eSoc2ErrInt( upper(aErros[ 1 ] ), @cErroXERP )
				EndIf
				
				If Empty( cCodErroXERP )
				
					If upper( substr( aErros[ 1 ] , 1 , 3 ) ) == 'DIC' // Verificação para validação de ambiente desatualizado

						cCodErroXERP := "000006" //"Ambiente Desatualizado, o cadastro referente ao evento não existe no repositório de dados do ambiente."
					
					Else
						cCodErroXERP := "000009"// "Registro não integrado. Duplo clique para mais informações!"
						cErroXERP := aErros[1]
					EndIf
				EndIf
				
				getQueueProc( @cStatusXERP , @cStatQueue , cCodErroXERP )
				
				If !lIntOnline 
					TafGrvTick( cXERPAlias , "1" , cKey , cTicket , , , cStatusXERP , cCodErroXERP  , cErroXERP )
				EndIf
				
				aStsInteg[1] := .F.
			Else
			
				//|Funcao para verificar o status atual do registro a ser manutenido,  |
				//|retornando o codigo da operacao que sera realizada na sequencia   	 |
				//|Opcoes de retorno do nOpc:												 |
				//|3 - Inclusão																 |
				//|4 - Alterar, registro nao transmitido									 |
				//|5 - Excluir, registro nao transmitido	     							 |
				//|6 - Alterar, registro ja transmitido  							 		 |
				//|7 - Excluir, registro ja transmitido								 	 |	
				//|9 - Nenhuma Operação Realizada                          				 |			
				
				//Operação de Alteração
				if nOpc == 4 .Or. nOpc == 6
					cOper := '2'
				
				//Operação de Inclusão
				elseif nOpc == 3
					cOper := '1'
				
				//Operação de Exclusão
				elseif nOpc == 5 .Or. nOpc == 7
					cOper := '3'
				
				//Filhos Duplicados
				elseif nOpc == 8 
					cOper := '8'
				
				//Nenhuma Operação Realizada					
				else	
					cOper := '9'						
				
				endif
				
				// -----------------------------------------------------------------------------------------------------------------------------------------------------
				// --> Migrar a atribuição de cAliasReg para o retorno do TAFRotinas; eliminar a função xTafFunLay().
				//	Isso já havia sido feito na entrega do requisito de validação <tpAmb>, porém não foi mergeado corretamente e esse ajuste foi realizado durante TS.
				//	Para não correr o risco de parar a integração, se manteve a função xTafFunLay().
				// **********************************
				// //cAliasReg  := aEvtTafRt[3]
				// **********************************
				cAliasReg  := xTAFFunLay( cLayout, 4 )
				// -----------------------------------------------------------------------------------------------------------------------------------------------------
				
				nRecnoXERP := (cAliasReg)->( Recno() )

				if cOper <> '8' .and. cOper <> '9' 
					if !lIntOnline
						TafGrvTick( cXERPAlias, "1", cKey, cTicket, cAliasReg, nRecnoXERP, cOper )
						cStatQueue := ''
					endif

					aStsInteg[1] := .T.
					cStatusXERP := cOper
					cCodErroXERP := ""
					cErroXERP := ""
				else
					
					//Operação Incorreta
					if cOper == '9'
						cCodErroXERP := "000007"
						cErroXERP := 'XML Solicita uma operação incorreta na base de dados do TAF, verifique o cadastro.'
					else
						cCodErroXERP := "000008"
						cErroXERP := 'A informação que esta sendo integrada já se encontra no TAF. Existem TAG´s do XML com chave duplicada que são impeditivos para a integração.'
					endif
						
					if !lIntOnline
					
						getQueueProc( @cStatusXERP , @cStatQueue , cCodErroXERP )
						TafGrvTick( cXERPAlias, "1", cKey, cTicket,,, cStatusXERP , cCodErroXERP )
					else

						aAdd( aErros, 'ERRO[' + cCodErroXERP + ']: ' + cErroXERP )
					endif
					
					aStsInteg[1] := .F.		
				endif									

			Endif
		Else

			cCodErroXERP := "000001"
			getQueueProc( @cStatusXERP , @cStatQueue , cCodErroXERP )
			cErroXERP := oXML:Error()

			if !lIntOnline
				TafGrvTick( cXERPAlias, "1", cKey, cTicket,,, cStatusXERP , cCodErroXERP )
			else
				//Alimento o Array de Erro quando o Parser não é realizado por erro no XML
				aAdd( aErros, 'ERRO[' + cCodErroXERP +']: ' + cErroXERP )
			endif
			
			aStsInteg[1] := .F.
		Endif
	
	//Tratamento para caso não exista a função de integração do cadastro compilada no RPO	
	else
	
		cCodErroXERP := "000006"
		cErroXERP := "Função " + cFunction + " não encontrada no Repositório de dados do ambiente."
		getQueueProc( @cStatusXERP , @cStatQueue , cCodErroXERP )
		
		if !lIntOnline
			TafGrvTick( cXERPAlias, "1", cKey, cTicket,,, cStatusXERP , cCodErroXERP )
		else
			aAdd( aErros, "ERRO[" + cCodErroXERP +"]: " + cErroXERP)
		endif
		
		aStsInteg[1] := .F.
	endIf
	
elseif cTpInteg <> '2' 
		
	if !lIntOnline
	cCodErroXERP := "000002"
	getQueueProc( @cStatusXERP , @cStatQueue , cCodErroXERP )		
		TafGrvTick( cXERPAlias, "1", cKey, cTicket,,, cStatusXERP , cCodErroXERP )
	else
		aAdd( aErros, 'ERRO[' + cCodErroXERP + ']: ' + cErroXERP )
	endif
	aStsInteg[1] := .F.

endif

aStsInteg[2] := cStatusXERP
If cCodErroXERP != Nil
	aStsInteg[3] := cCodErroXERP
EndIf
If cErroXERP != Nil
	aStsInteg[4] := cErroXERP
EndIf

If ValType(oXml) == "O"
	FreeObj( oXml )
Endif

oXml := Nil

If lExcluiObjs
	delClassIntF()
EndIf

//Quando a Tabela é compartilhada está desposicionando o cEmpAnt e cFilAnt
RestArea(aSM0)
cFilAnt	:=	cFilBKP
cEmpAnt	:=	cEmpBKP
	
return ( aErros )


//--------------------------------------------------------------------
/*/{Protheus.doc} TAFGeraS3000
Funcao de geração do evento do e-Social S-3000(Exclusão de Eventos)

@Param  aCampos -> Campos a serem gravado na CMJ
		cEvento -> Nome do evento de exclusão

@Return .T.

@Author Vitor Henrique Ferreira
@Since 30/10/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Function TAFGeraS3000(aCampos, cEvento)

Local nI   as numeric
Local cMsg as char

nI   := 0
cMsg := STR0002 + cEvento + STR0003

Default aCampos	:= {}
Default cEvento	:= ""

If !Aviso( STR0001, cMsg, { STR0004, STR0005 }, 1 ) == 2 //"Ao exclui-lo sera gerado um evento de exclusão(S-3000), para o "cEvento". Deseja realmente realizar a exclusão do item ?" ##"Excluir" ##"Manter"	
	DbselectArea('CMJ')											
	If RecLock( 'CMJ', .T. )
		For nI := 1 to Len(aCampos)
			CMJ->&(aCampos[nI][1]) := aCampos[nI][2]	
		Next
		CMJ->( MsUnlock() )
	EndIf
		
	CMJ->(dbCloseArea())
EndIf						
							

Return Nil

//--------------------------------------------------------------------
/*/{Protheus.doc} xTafVExc
Cria uma interface para a exclusão do registro S-3000 e realiza
as validações e manutenções necessárias no envento gerador.

@Param  cAlias	- Alias do Browse
		 nReg 	- Registro posicionado no Browse
		 nOpc	- Operação de Manutenção 

@Return Nil 

@Author Evandro dos Santos Oliveira
@Since 12/11/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Function xTafVExc(cAlias,nReg,nOpc)

Local cTitulo 	as char
Local cNmFun  	as char
Local cEvento 	as char
Local cTpEvt   	as char
Local cTrab		as char
Local cCpf	    	as char
Local cNis			as char
Local cIdEv   	as char
Local cDescEv  	as char
Local cNrCPF		as char
Local cNumRec		as char
Local cMens		as char
Local cVersao		as char
Local cVerAnt   	as char
Local cDesTrab  	as char
Local cChave		as char
Local cCpf			as char
Local cNis			as char
Local cProtUl  	as char
Local cCmpExcl	as char
Local cCM6Id		as char
Local cCodAso   	as char
Local cIdTrab		as char

Local nOper		as numeric
Local nIndIDVer	as numeric
Local nX			as numeric
Local nValor		as numeric
Local nRegOrig	as numeric
Local nOpcSelec	as numeric
Local nRet			as numeric

Local aCampos		as array
Local aTafRotn	as array
Local aArea   	as array
Local aAreaC9V 	as array
Local aAreaT62	as array
Local aOpcoes		as array

Local lView		as logical
Local lOk 			as logical
Local lRegras		as logical
Local lExclus		as logical
Local lTransf		as logical

local oModel		as object
Local oModelT1U	as object
Local oModelT1V	as object
Local oModelT0F	as object
Local oModelCMJ 	as object

Private nRecno	as numeric

Default cAlias	:= ""
Default nReg		:= 0
Default nOpc		:= 1

cTitulo 	:= 'Exclusão de Evento'
cNmFun  	:= FunName()
cEvento 	:= ""
cTpEvt   	:= ""
cTrab		:= ""
cCpf	   	:= ""
cNis		:= ""
cIdEv   	:= ""
cDescEv  	:= ""
cNrCPF		:= C9V->C9V_CPF
cNumRec	:= ""
cVersao	:= ""
cVerAnt   	:= ""
cDesTrab  	:= ""
cChave		:= ""
cCpf		:= ""
cNis		:= ""
cProtUl  	:= ""
cCmpExcl	:= ""
cCM6Id		:= ""
cCodAso   	:= ""
cIdTrab	:= C9V->C9V_ID
cMens		:= STR0028

nOper		:= 3
nIndIDVer	:= 1 
nX			:= 0
nValor		:= 1
nRegOrig	:= nReg
nRecno		:= nReg
nOpcSelec 	:= 0
nRet		:= 0

aCampos	:= {}
aTafRotn	:= TAFRotinas( cNmFun,1,.F.,2)
aArea   	:= GetArea()
aAreaC9V 	:= Nil
aAreaT62 	:= Nil
aOpcoes	:= {}

lRegras	:= .T.
lOk 		:= .F.
lExclus	:= .T.
lView		:= .F.
lTransf		:= .F.

oModel		:= Nil
oModelCMJ	:= Nil 
oModelT1U	:= Nil
oModelT1V	:= Nil
oModelT0F	:= Nil

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

If cNmFun == "TAFA421" //Cadastro do Trabalhador

	cEvento := Substr(C9V->C9V_NOMEVE,1,1) + "-" + Substr(C9V->C9V_NOMEVE,2)
		
	If cEvento == "S-2200"

		If TAFColumnPos( "C9V_IDTRAN" ) .And. C9V->C9V_ATIVO == "2" .And. C9V->C9V_IDTRAN <> ''
			lTransf := .T. 
		Else
			If !lGoExtemp
				cAlias	:= "C9V"
				
				aAdd(aOpcoes, STR0029) //Verifica se tem o S2200
			
				DbSelectArea("T1U")	
				T1U->( DbSetOrder( 2 ) )	
				If T1U->( MsSeek( xFilial( "C9V" ) + C9V->C9V_ID + "1" ) ) //Verifica se tem o S-2205
					aAdd(aOpcoes, STR0030)
				EndIf
				
				DbSelectArea("T1V")	
				T1V->( DbSetOrder( 2 ) )
				If T1V->( MsSeek( xFilial( "C9V" ) + C9V->C9V_ID + "1" ) ) //Verifica se tem o S-2206
					aAdd(aOpcoes, STR0031)
				EndIf
			Else
				If cAlias == "T1U"
					aAdd(aOpcoes, STR0030) 
				ElseIf cAlias == "T1V"
					aAdd(aOpcoes, STR0031)
				EndIf
			EndIf
			
			nOpcSelec := SelecOpc(aOpcoes,,"2",cTitulo,cMens )
			
			If nOpcSelec == 2 //S2200
				cNmFun := "TAFA278"
			ElseIf nOpcSelec == 4 //S-2205
				cNmFun  := "TAFA275"
				cAlias  := "T1U"
				cEvento := "S-2205"
			ElseIf nOpcSelec == 5 //S-2206
				cNmFun := "TAFA276"	
				cAlias := "T1V"
				cEvento := "S-2206"
			EndIf	
		EndIf	
	ElseIf cEvento == "S-2300"
	
		If TAFColumnPos( "C9V_IDTRAN" ) .And. C9V->C9V_ATIVO == "2" .And. C9V->C9V_IDTRAN <> ''
			lTransf := .T. 
		Else
			If !lGoExtemp
			
				aAdd(aOpcoes, STR0032) // S-2300
				
				DbSelectArea("T0F")	
				T0F->( DbSetOrder( 2 ) )
				If T0F->( MsSeek( xFilial( "C9V" ) + C9V->C9V_ID + "1" ) ) //Verifica se tem o S-2306
					aAdd(aOpcoes, STR0033)
				EndIf
			Else
				If cAlias == "T0F"
					aAdd(aOpcoes, STR0033)
				EndIf
			EndIf
			
			nOpcSelec := SelecOpc(aOpcoes,,"2",cTitulo,cMens )
			
			If nOpcSelec == 3 //S-2300
				cNmFun := "TAFA279"
			ElseIf nOpcSelec == 6 //S-2306
				cNmFun := "TAFA277"
				cAlias := "T0F"
				cEvento := "S-2306"
			EndIf
		EndIf
	EndIf	
	
	If !Empty(cNmFun) .AND. cNmFun <> "TAFA421"
		 
		cCpf	:= &(cAlias+"->"+cAlias+"_CPF") 
		cNis	:= C9V->C9V_NIS
		nReg 	:= (cAlias)->(Recno())

		if nOpc == 1
			cProtUl := PADR(AllTrim(&(cAlias+"->"+cAlias+"_PROTUL")),GetSx3Cache("C9V_PROTUL","X3_TAMANHO"))
		Elseif nOpc == 2 .or. nOpc == 3
			cProtUl := PADR(AllTrim(&(cAlias+"->"+cAlias+"_PROTPN")),GetSx3Cache("C9V_PROTPN","X3_TAMANHO"))
		Endif	
		cTrab	 := cAlias + "_ID"
		nRecno	 := nReg
	
	Else
		lRegras := .F.
	EndIf
Else
	cEvento := aTafRotn[4]
	cTrab   := aTafRotn[3]+"->"+aTafRotn[11]
	If cEvento $ "S-2400"
		cCpf	:= AllTrim(Posicione("T5T",2,xFilial("T5T")+&cTrab + '1',"T5T_CPF"))
	ElseIf cEvento $ "S-1207"
		aAreaT62	:= T62->(GetArea())
		cCpf	:= AllTrim(Posicione("T62",5,xFilial("T62")+&cTrab + '1',"T62_CPF"))
		RestArea(aAreaT62)
	ElseIf !(cEvento $ "S-1280|S-2190|S-1220|S-1270|S-1210|S-1250|TAUTO|S-1300|")
		If cEvento $ "S-2300|S-2399"
			cCpf	:= AllTrim(Posicione("C9V",16,xFilial("C9V")+&cTrab + StrTran(cEvento,"-","") + '1',"C9V_CPF"))
		Else
			cCpf	:= AllTrim(Posicione("C9V",2,xFilial("C9V")+&cTrab + '1',"C9V_CPF"))
		EndIf	 
		cNis	:= C9V->C9V_NIS
	Endif
	IF nOpc == 1
		cProtUl := PADR(AllTrim(&(cAlias+"->"+cAlias+"_PROTUL")),GetSx3Cache(cAlias+"_PROTUL","X3_TAMANHO"))
	ElseIF nOpc == 2 .or. nOpc == 3
		cProtUl := PADR(AllTrim(&(cAlias+"->"+cAlias+"_PROTPN")),GetSx3Cache(cAlias+"_PROTPN","X3_TAMANHO"))
	Endif
Endif

If !lTransf

	cTpEvt	 := aTafRotn[12]
	dbSelectArea("C8E")
	C8E->(dbSetorder(2))
	If msSeek( xFilial("C8E") + cEvento )
		cDescEv := C8E->C8E_DESCRI	
		cIdEv 	:= C8E->C8E_ID	
	Endif
	C8E->( DbCloseArea() )

	//Se selecionado opção 1 no menu(Excluir)
	If nOpc == 1
		If &(cAlias+"->"+cAlias+"_STATUS") $ '4' .AND. &(cAlias+"->"+cAlias+"_EVENTO") <> "E"
			If cEvento == "S-2190" 
			/*	+-------------------------------------------------------------------------+
				| **Regra Evento 2190									         		  |
				| Não é possível a exclusão de evento de admissão preliminar se já houver |
				| evento de admissão S-2200 referenciando esta mesma admissão. Neste caso |
				| é necessário excluir, primeiramente, o evento de admissão "definitivo"  |
				| (S-2200), para, em seguida, excluir o evento de admissão "preliminar".  |
				+-------------------------------------------------------------------------+ */
				dbSelectArea("C9V")
				dbSetOrder(3)
				If MsSeek(xFilial("T3A")+T3A->T3A_CPF+"1")
					If C9V->C9V_STATUS $ '246'
						Aviso( STR0008, STR0011 + CRLF + STR0012 , { STR0010 } , 2 ) 	//"Exclusão de eventos não cadastrais" 
																						//# "Não é possível excluir o evento de admissão preliminar por que existe um 
																						//registro de admissão vinculado a esse funcionario " 
																						//# "Ação: Excluir primeiramente o evento de Admissão (2200)"    
						lRegras := .F.
					EndIf
				EndIf
			EndIf
			
			If cEvento == "S-2300" 
			/*	+-------------------------------------------------------------------------+
				| **Regra Evento 2300									         		    	|
				| A exclusão do evento s2300 não pode ser feita caso já houver		  		| 
				| outro evento trabalhista posterior para o mesmo CPF/Vínculo.				|
				+-------------------------------------------------------------------------+*/
				aAreaC9V	:= C9V->(GetArea())
				
				
				DBSelectArea("T92")
				T92->(DBSetOrder(3))
				// Verifica se existe existe evento de termino para o trabalhador S-2399
				If T92->(DBSeek(xFilial("T92")+ C9V->C9V_ID + "1"))
					If !(T92->T92_STATUS $ "7")
						Aviso( STR0008, STR0020 + CRLF + STR0021 , { STR0010 } , 2 ) 	//"Exclusão de eventos não cadastrais" 
																						//# "Não é permitido realizar a exclusão do registro do 
																						//trabalhador sem vínculo (s2300), pois existem outros 
																						//eventos trabalhistas vinculados para o mesmo CPF."                                                                                                                                                                                                                                                                                                                                                                    
																						//# "Ação: Excluir primeiramente o evento Alteração 
																						//Contratual (2306) ou Término (2399)."    

						lRegras := .F.
					EndIf
				EndIf

				RestArea(aAreaC9V)
			EndIf
			
			dbSelectArea(cAlias)
			dbGoto(nReg)
			
			If lRegras
				If MsgYesNo(STR0006 + CRLF + STR0007) //"Ao Confirmar essa ação será exibido uma interface para inclusão de um registro S-3000 (Exclusão) para este evento." # "Confirma a Ação ?"                        
					
					//Carrego no modelo as informações do evento de exclusão para o trabalhador
					If GerEventEx(cEvento, cIdEv, cAlias, cDescEv, cCpf, cNis, nReg, nOper, cTpEvt, cProtUl, .T.)
						If cEvento == "S-2200"
						
							//Pesquisa o Evento Ativo
							dbSelectArea("T1U")
							dbSetOrder(2) //FILIAL + ID + ATIVO 
							If T1U->( msSeek( xFilial("T1U") + cIdTrab + '1' ) ) 
								While T1U->(!Eof()) .And. (cIdTrab + '1') == T1U->( T1U_ID + T1U_ATIVO ) 
								
									//Caso o registro ja tenha sido transmitido eu gero o evento de exclusão S-3000 para S-2205
									If T1U->T1U_STATUS == '4'
										cEvento := "S-2205"
										cProtUl := PADR(AllTrim(T1U->T1U_PROTUL),GetSx3Cache("T1U_PROTUL","X3_TAMANHO"))
										nReg	:= T1U->( Recno() )
										
										dbSelectArea("C8E")
										dbSetorder(2)
										If msSeek( xFilial("C8E") + cEvento ) 	
											cIdEv  := C8E->C8E_ID
											cDescEv:= C8E->C8E_DESCRI
										Endif									
										
										//Gero o evento de exclusão para o evento S-2205
										GerEventEx(cEvento, cIdEv, 'T1U', cDescEv, cCpf, cNis, nReg, nOper, cTpEvt, cProtUl, .F.)
										
									Else
										//Se não apaga o registro ativo da base
										oModelT1U:= FWLoadModel("TAFA275")
										oModelT1U:DeActivate()
										oModelT1U:Activate()
																		
										oModelT1U:LoadValue( "MODEL_T1U","T1U_FILIAL", T1U->T1U_FILIAL )	
										oModelT1U:LoadValue( "MODEL_T1U","T1U_ID"    , T1U->T1U_ID )
										oModelT1U:LoadValue( "MODEL_T1U","T1U_VERSAO", T1U->T1U_VERSAO )
										
										FwFormCommit( oModelT1U )
										
										fwFormCancel( oModelT1U )
										FreeObj( oModelT1U )								
									Endif 
									
									T1U->( dbSkip() )
								Enddo	 
							Endif
							
							//Pesquisa o Evento Ativo
							dbSelectArea("T1V")
							T1V->(dbSetOrder(2)) //FILIAL + ID + ATIVO 
							If T1V->( msSeek( xFilial("T1V") + cIdTrab + '1' ) ) 
								While T1V->(!Eof()) .And. (cIdTrab + '1') == T1V->( T1V_ID + T1V_ATIVO ) 					
									
									//Caso o registro ja tenha sido transmitido eu gero o evento de exclusão S-3000 para S-2206
									If T1V->T1V_STATUS == '4'
										cEvento := "S-2206"
										cProtUl := PADR(AllTrim(T1V->T1V_PROTUL),GetSx3Cache("T1V_PROTUL","X3_TAMANHO"))
										nReg	:= T1V->( Recno() )
										
										dbSelectArea("C8E")
										dbSetorder(2)
										If msSeek( xFilial("C8E") + cEvento ) 	
											cIdEv  := C8E->C8E_ID
											cDescEv:= C8E->C8E_DESCRI
										Endif									
										
										//Gero o evento de exclusão para o evento S-2206
										GerEventEx(cEvento, cIdEv,'T1V', cDescEv, cCpf, cNis, nReg, nOper, cTpEvt, cProtUl, .F.)
																			
									Else
									
										//Se não apaga o registro ativo da base
										oModelT1V:= FWLoadModel("TAFA276")
										oModelT1V:DeActivate()
										oModelT1V:Activate()
																		
										oModelT1V:LoadValue( "MODEL_T1V","T1V_FILIAL", T1V->T1V_FILIAL )	
										oModelT1V:LoadValue( "MODEL_T1V","T1V_ID"    , T1V->T1V_ID )
										oModelT1V:LoadValue( "MODEL_T1V","T1V_VERSAO", T1V->T1V_VERSAO )
										
										FwFormCommit( oModelT1V )
										
										fwFormCancel( oModelT1V )
										FreeObj( oModelT1V )
									Endif 
									
									T1V->( dbSkip() )
								Enddo	 
							Endif
							
						ElseIF cEvento == "S-2300"
							
							//Pesquisa o Evento Ativo
							dbSelectArea("T0F")
							T0F->(dbSetOrder(2)) //FILIAL + ID + ATIVO 
							If T0F->( msSeek( xFilial("T0F") + cIdTrab + '1' ) ) 
								While T0F->(!Eof()) .And. (cIdTrab + '1') == T0F->( T0F_ID + T0F_ATIVO ) 
									
									//Caso o registro ja tenha sido transmitido eu gero o evento de exclusão S-3000 para S-2306
									If T0F->T0F_STATUS == '4'
										cEvento := "S-2306"
										cProtUl := PADR(AllTrim(T0F->T0F_PROTUL),GetSx3Cache("T1V_PROTUL","X3_TAMANHO"))
										nReg	:= T0F->( Recno() )
										
										dbSelectArea("C8E")
										dbSetorder(2)
										If msSeek( xFilial("C8E") + cEvento ) 	
											cIdEv  := C8E->C8E_ID
											cDescEv:= C8E->C8E_DESCRI
										Endif									
										
										//Gero o evento de exclusão para o evento S-2306
										GerEventEx(cEvento, cIdEv, 'T0F', cDescEv, cCpf, cNis, nReg, nOper, cTpEvt, cProtUl, .F.)
																			
									Else
									
										//Se não apaga o registro ativo da base
										oModelT0F:= FWLoadModel("TAFA277")
										oModelT0F:DeActivate()
										oModelT0F:Activate()
																		
										oModelT0F:LoadValue( "MODEL_T0F","T0F_FILIAL", T0F->T0F_FILIAL )	
										oModelT0F:LoadValue( "MODEL_T0F","T0F_ID"    , T0F->T0F_ID )
										oModelT0F:LoadValue( "MODEL_T0F","T0F_VERSAO", T0F->T0F_VERSAO )
										
										FwFormCommit( oModelT0F )
										
										fwFormCancel( oModelT0F )
										FreeObj( oModelT0F )
									Endif
									
									T0F->( dbSkip() )
								Enddo	 
							Endif
						Endif
					Endif	
				EndIf
			EndIf
		ElseIf &(cAlias+"->"+cAlias+"_STATUS") $ '2|6'
				Aviso( STR0008, STR0019, {STR0010}, 1 )	//"Exclusão de eventos não cadastrais" 
														//# "Não é possivel realizar a exclusão 
														//de um evento que esta aguardando o retorno do fisco." 
		ElseIf &(cAlias+"->"+cAlias+"_STATUS") == '7'
				Aviso( STR0008, STR0027, {STR0010}, 1 )	//"Exclusão de eventos não cadastrais" 
														//# "Não é possível realizar a exclusão de um evento 
														//que já foi excluído e validado pelo RET."                                                                                                                                                                                                                                                                                                                                                                     
		Else
			If cEvento == "S-2200"
				aArea := C8B->(GetArea())
				DBSelectArea( "C8B" )
				C8B->(dbSetorder(3))	
				
				lExstASO := C8B->(MsSeek(xFilial("C8B") + CUP->CUP_CODASO + "1" ) )
								
				If lExstASO								
					If MsgYesNo(STR0024 + CRLF + STR0025 + CRLF + STR0026) //"Foi encontrado um Atestado de Saúde Ocupacional (ASO) vinculado a esse registro de Admissão de Trabalhador (S-2200)."			     														  //"Ao excluir o trabalhador, o registro da ASO também será excluído!" / "Confirma a Exclusão?" 
						If RecLock("C8B",.F.)
							C8B->(DbDelete())
							C8B->(MsUnlock())
						EndIf	
						lExclus := .T.
					Else
						lExclus := .F.	
					EndIf							
				EndIf
				RestArea(aArea)
			EndIf
			
			If lExclus	.AND. !cNmFun == "TAFA421"
					
				oModel:= FWLoadModel(cNmFun)
				oModel:SetOperation( 5 )
				oModel:Activate()
				nValor:=FWExecView(cTitulo,cNmFun,5,,{||.T.},,,,,,,oModel ) 
				
				IF nValor == 0
					If (cNmFun == "TAFA256" .OR. cNmFun == "TAFA278" .OR. cNmFun == "TAFA279") .AND. Empty(&(cAlias+"->"+cAlias+"_VERANT"))
						
						//Caso seja um dos eventos do trabalhador deleto também o registro ORIGI.
						oModel:DeActivate()
						dbSelectArea(cAlias)
						dbGoTo(nRegOrig)
						oModel:= FWLoadModel(cNmFun)
						oModel:SetOperation( 5 )
						oModel:Activate()
						
						FwFormCommit( oModel )
					Endif	
					cChave := &(cAlias+"->"+cAlias+"_ID") + &(cAlias+"->"+cAlias+"_VERANT")
					FwFormCommit( oModel )
					TAFRastro(cAlias,1,cChave, .T., .T. )  
				Endif
			EndIf
		
		EndIf

	//Se selecionado opção 2(Desfazer exclusão) ou 3(Visualizar Exclusão) no menu	
	ElseIf nOpc == 2 .Or.  nOpc == 3

		nOper := IIf (nOpc == 2,MODEL_OPERATION_DELETE,1)

		If lRegras
			dbSelectArea("CMJ")
			dbSetOrder(2)
			If CMJ->(MsSeek(xFilial("CMJ")+cIdEv+cProtUl+"1"))
				If CMJ->CMJ_EVENTO == "E" 
					Aviso( STR0008, STR0013, { STR0010 }, 2 ) //"Evento já Excluido anteriormente" 
				ElseIf CMJ->CMJ_STATUS $ '246'
					Aviso( STR0008, STR0014, { STR0010 }, 2 ) //"Não foi possivel desfazer a exclusão por que o evento já foi transmitido"
				Else
					// Para a exclusão exibo a mensagem de confirmação
					If nOpc == 2
						//"Ao confirmar essa ação será exibida uma interface para a exclusão do evento S-3000 vinculado a esse registro." 
						//# "Confirma essa ação ? "
						If MsgYesNo(STR0015 + CRLF + STR0016)	
							lView := .T. 
						Else
							lView := .F. 
						EndIf
					Else
						lView := .T. 
					EndIf
				EndIf
			Else
				Aviso( STR0008, STR0017 , { STR0010 } , 2 ) //"Não há registro de exclusão relacionado a este registro" 
			EndIf
			If lView == .T. 
				nRet := FWExecView(cTitulo,"TAFA269", nOper,,{||.T.}, ,,,,,,oModelCMJ ) 
				If nRet == 0 .And. nOper == 5
		
					dbSelectArea(cAlias)
					dbGoTo(nReg)	
			
					cChave := &(cAlias+"->"+cAlias+"_ID") + &(cAlias+"->"+cAlias+"_VERANT")
					oModel := FWLoadModel(cNmFun)
					oModel:SetOperation(5)
					oModel:Activate()
					FwFormCommit( oModel )
					TAFRastro(cAlias,1,cChave, .T.,.T. )
				EndIf
			Endif
		EndIf					
	EndIf
Else
	Aviso( STR0008, "Este Funcionário encontra-se transferido, portanto não poderá ser excluído nessa Filial." , { STR0010 } , 2 ) //"Não há registro de exclusão relacionado a este registro" 
EndIf	
    
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFGetStat

Retorna status do registro no TAF

@Param          
	cEvento	- Evento do eSocial a que se refere o registro
	cChave	- Chave de busca do registro
	cEmpEnv - Empresa do registro no ERP
	cFilEnv - Filial do registro no ERP

@Return	

	cStatus	- Status do registro:
			"-1": Registro não encontrado na base do TAF
			" ": Registro encontrado no TAF - não submetido ao processo de validação
			"0": Registro encontrado no TAF - válido
			"1": Registro encontrado no TAF - inválido
			"2": Registro encontrado no TAF - transmitido e aguardando retorno do Governo
			"3": Registro encontrado no TAF - transmitido e não autorizado ( retornado com erro )
			"4": Registro encontrado no TAF - transmitido e autorizado
			"6": Registro encontrado no TAF - pendente de exclusão no Governo ( S-3000 )
			"7": Registro encontrado no TAF - exclusão validada pelo Governo ( S-3000 )

@author Anderson Costa
@since 05/11/2015
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Function TAFGetStat( cEvento , cChave , cEmpEnv , cFilEnv )


Local cStatus		as char

Local cAlias		as char


Local cFldsIndex	as char
Local cCampo		as char

Local cChaveAux		as char
Local cIdTrab		as char
Local nTam			as numeric
Local nPosChave		as numeric
Local nIndice		as numeric
Local nI			as numeric
Local aChave		as array
Local aFldsIndex	as array
Local aRotina		as array
 
Default	cEmpEnv	:=	cEmpAnt
Default	cFilEnv	:=	cFilAnt

cStatus		:= "-1" //Registro não existe na base
aRotina		:= {}
cAlias		:= ""
nIndice		:= 0
cFldsIndex	:= ""
aFldsIndex	:= {}
nI			:= 0
cCampo		:= ""
aChave		:= {}
cChaveAux	:= ""
cIdTrab		:= ""
nTam		:= 0
nPosChave	:= 0

// Obtem dados do evento
aRotina := TAFRotinas(cEvento,4,.F.,2)
cEvento := StrTran(cEvento,"-","")

If Len(aRotina) > 0
	aChave := Str2Arr(cChave,";")

	// Verifica a integridade da chave recebida
	If Len( aChave ) > 0

		cAlias := aRotina[3]
		nIndice := aRotina[10]		
		
		If TafIndexInDic(cAlias, nIndice, .T.)		

			DbSelectArea(cAlias)
			(cAlias)->(DbSetOrder(nIndice))
		
			cFldsIndex := (cAlias)->(IndexKey())
			
			cFldsIndex := StrTran(cFldsIndex , "DTOS(" , "")
			cFldsIndex := StrTran(cFldsIndex , "STR("  , "")
			cFldsIndex := StrTran(cFldsIndex , ")"     , "")
			aFldsIndex := Str2Arr(cFldsIndex , "+")
	
			//nPosChave contra o Indexador do array aChave
			nPosChave := 1			
	
			For nI:= 1 To Len(aFldsIndex)
				
				// Tratamento para retirar possiveis "virgulas" deixadas pela Função STR 
				aFldsIndex[nI] := IIf((nPosAux := AT(",",aFldsIndex[nI])) > 0,Substr(aFldsIndex[nI],1,nPosAux-1),aFldsIndex[nI])
				cCampo := AllTrim(aFldsIndex[nI])
				
				// Monta a chave de busca levando em consideração o tamanho dos campos 
				If cCampo == cAlias + "_FILIAL"
					cChaveAux += FTafGetFil( AllTrim( cEmpEnv ) + AllTrim( cFilEnv ) , , cAlias ) //PadR(xFilial(cAlias), TamSX3(cAlias + "_FILIAL")[1])
				ElseIf cCampo == cAlias + "_NOMEVE"
					cChaveAux += cEvento
					nPosChave++
				ElseIf cCampo == cAlias + "_IDTRAB" .OR. cCampo == cAlias + "_TRABAL" .OR. cCampo == cAlias + "_FUNC" .OR. cCampo == cAlias + "_IDFUNC" 
					If	Len(aChave) >= 2
						cChvTrab  := aChave[nPosChave] + aChave[nPosChave+1]
						nTam  	   := TamSX3("C9V_CPF")[1] + TamSX3("C9V_MATRIC")[1]
						cChaveAux += Posicione("C9V",12,FTafGetFil(AllTrim(cEmpEnv)+AllTrim(cFilEnv),,"C9V")+ PadR(cChvTrab,nTam) + "1","C9V_ID")
						//Quando a chave possui CPF+MATRIC eu incremeto mais um na posição do campo, pois a Chave CPF+MATRIC pertence á um único campo no TAF _IDTRAB 
						//nX := nI + 2
						nPosChave++
					EndIf
				ElseIf cCampo == cAlias + "_ATIVO"
					cChaveAux += "1"
					nPosChave++
				ElseIf cCampo == "C9V_CATCI" //Busca o Id TAF referente ao código oficial da categoria
					cChaveAux += Posicione("C87",2,FTafGetFil(AllTrim(cEmpEnv)+AllTrim(cFilEnv),,"C87")+PadR(aChave[nPosChave], TamSX3(cCampo)[1]) ,"C87_ID")
					nPosChave++
				ElseIf cCampo == "C8R_IDTBRU" //Busca o Id TAF referente ao estabelecimento pertencente a rubrica
					cChaveAux += Padr(Posicione("T3M",2,FTafGetFil(AllTrim(cEmpEnv)+AllTrim(cFilEnv),,"T3M")+PadR(aChave[nPosChave], TamSX3(cCampo)[1]) ,"T3M_ID"),TamSX3(cCampo)[1])
					nPosChave++					
				Else			
					If nPosChave <= Len(aChave)
						cChaveAux += PadR(aChave[nPosChave], TamSX3(cCampo)[1])
						nPosChave++
					EndIf	
				EndIf
				
			Next nI
	
			If (cAlias)->(MsSeek(cChaveAux))
				cStatus := ( cAlias )->&( cAlias + "_STATUS")
			EndIf
		Endif
	EndIf
EndIf	
 
Return cStatus

//-------------------------------------------------------------------
/*/{Protheus.doc} FTrocaPath
Troca a Startpath do XML
Essa função foi criada para permitir que os Erp's possam mandar
a StartPath com namespace, por questões de performace não foi utilizado
as funções XPathGetRootNsList e XPathRegisterNsList para identificar os
namespaces e registra-los.
@author evandro.oliveira
@since 03/02/2016
@version 1.0
@param cXml, character, (Xml a ser avaliado)
@param cPath, character, (StartPath (Tag Inicial) que deve substituir a atual)
@return ${cXmlRet}, ${Xml com a StartPath alterada }
@example
(examples)
@see (links_or_references)
/*/
//-------------------------------------------------------------------
Function FTrocaPath(cXml,cPath)

	Local nStart 	as numeric
	Local cXmlRet as char

	nStart  := 0
	cXmlRet := ""

	nStart := AT(">",cXml) 
	cXmlRet := "<" + cPath + Substr(cXml,nStart,Len(cXml)-(nStart-1))
	
Return cXmlRet
//-------------------------------------------------------------------
/*/{Protheus.doc} GerEventEx

Função utilizada para gerar as informações de exclusão no modelo
@Param:

@author Paulo Santana
@since 23/02/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function GerEventEx(cEvento, cIdEv, cAlias, cDescEv, cCpf, cNis, nReg, nOper, cTpEvt, cProtUl, lExecView)

Local oModelCMJ  as object
Local lReturn    as logical
Local nRet       as numeric
Local cTitulo    as char

Default cEvento	:= ""
Default cIdEv		:= ""
Default cAlias	:= ""
Default cDescEv	:= ""
Default cCpf		:= ""
Default cNis		:= ""
Default nReg		:= 0
Default nOper		:= 0
Default cTpEvt	:= ""
Default cProtUl	:= ""
Default lExecView	:= .F.

oModelCMJ  := Nil
lReturn    := .F.
nRet       := 0
cTitulo    := "Exclusão de Evento"


dbSelectArea("CMJ")
CMJ->(dbSetOrder(2))
If MsSeek(xFilial("CMJ")+cIdEv+PADR(AllTrim(&(cAlias+"->"+cAlias+"_PROTUL")),GetSx3Cache(cAlias+"_PROTUL","X3_TAMANHO"))+"1")
	Aviso( STR0008 , STR0009, { STR0010} , 2 ) //"Exclusão de eventos não cadastrais" # "Já existe um regitro de exclusão vinculado a este registro" # "Fechar
Else
					
	dbSelectArea(cAlias)
	dbGoto(nReg)				
					
	oModelCMJ := FWLoadModel("TAFA269")
	oModelCMJ:SetOperation( 3 )
	oModelCMJ:Activate()
					    
	oModelCMJ:LoadValue("MODEL_CMJ","CMJ_FILIAL"	 ,xFilial("CMJ") )
	oModelCMJ:LoadValue("MODEL_CMJ","CMJ_VERSAO"	 ,xFunGetVer())
	oModelCMJ:LoadValue("MODEL_CMJ","CMJ_ID"		 ,GetSx8Num( "CMJ", "CMJ_ID" ))
	oModelCMJ:LoadValue("MODEL_CMJ","CMJ_TPEVEN"	 ,cIdEv)    
	oModelCMJ:LoadValue("MODEL_CMJ","CMJ_DTPEVE"	 ,cDescEv)
	If cEvento <> "S-2190"   
		oModelCMJ:LoadValue("MODEL_CMJ","CMJ_CPF" ,cCpf)  
		oModelCMJ:LoadValue("MODEL_CMJ","CMJ_NIS" ,cNis)
	Else
		oModelCMJ:LoadValue("MODEL_CMJ","CMJ_CPF"	 ,&(cAlias+"->"+cAlias+"_CPF"))  
	EndIf
						
	If AllTrim(cTpEvt) == "M"
		oModelCMJ:LoadValue("MODEL_CMJ","CMJ_INDAPU"	,&(cAlias+"->"+cAlias+"_INDAPU"))
		oModelCMJ:LoadValue("MODEL_CMJ","CMJ_PERAPU"	,&(cAlias+"->"+cAlias+"_PERAPU"))
	EndIf
	oModelCMJ:LoadValue("MODEL_CMJ","CMJ_REGREF"	,nReg)
	oModelCMJ:LoadValue("MODEL_CMJ","CMJ_NRRECI"	,cProtUl)
	oModelCMJ:LoadValue("MODEL_CMJ","CMJ_EVENTO"	,'I')
	If lExecView
		nRet := FWExecView(cTitulo,"TAFA269", nOper,,{||.T.}, ,,,,,,oModelCMJ )
		lReturn := Iif( nRet == 0,.T.,.F. )  
	Else
		FwFormCommit( oModelCMJ )
		
		GerarExclusao(cEvento, cProtUl, .T.)
		
		lReturn := .T.
	Endif
	
EndIf

Return( lReturn )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFMsgIncons

Tratativa de mensagem de inconsistência para exibição no Monitor de Integração.

Mensagens de integração inconsistentes:
- Campos chave e obrigatórios em branco
- Campos com consulta padrão que não são encontrados na base de dados

@Param	cInconMsg	- Mensagem com inconsistência
		nSeqErrGrv	- Número sequencial que indica a quantidade de erros
		nLinha		- Linha da inconsistência
		aMessage	- Array com estrutura de informações da ocorrência:
						[n][01] Coluna da inconsistência
						[n][02] Nome do campo que ocorreu a inconsistência
						[n][03] Valor do campo que ocorreu a inconsistência
		lGetIdInt	- Indica se a Function foi chamada pelo FGetIdInt do eSocial ou pela integração comum
		cNmTag		- Nome da Tag que ocorreu a inconsistência
		cValorTag	- Valor da tag que ocorreu a inconsistência

@Author	Vitor Siqueira
@Since		19/04/2016
@Version	1.0
/*/
//-------------------------------------------------------------------
Function TAFMsgIncons( cInconMsg, nSeqErrGrv, nLinha, aMessage, lGetIdInt, cNmTag, cValorTag , cMsgType , cRegStatus,cNmTag2, cValorTag2 )

Local cEnter		as character
Local nI			as numeric

cEnter		:=	Chr( 13 ) + Chr( 10 )
nI			:=	0

Default cInconMsg	:=	""
Default nSeqErrGrv	:=	0
Default nLinha		:=	0
Default aMessage	:=	{}
Default lGetIdInt	:=	.F.
Default cValorTag	:=	""
Default cNmTag		:=	""
Default cMsgType	:=	''
Default cRegStatus	:=	''

If Len( cInconMsg ) <= TAMMAXXML
	
	If !Empty( cInconMsg )
		cInconMsg += cEnter + cEnter
	EndIf

	nSeqErrGrv += 1

	//Verifica se a Function foi chamada pelo eSocial ou pela integração comum
	If lGetIdInt
		
		//Monta a mensagem de acordo coma regra da fila de integração. É utilizado quando, apesar do registro de chave estrangeira já existir no TAF, seu STATUS não é de registro transmitido = '4', o que impede que os eventos
		//relacionados sejam integrados.
		if cMsgType == 'queue'
		
			cRegStatus := getTafDStatus( cRegStatus )

			cInconMsg +=	"Erro " + AllTrim( Str( nSeqErrGrv ) ) + cEnter
			cInconMsg +=	"Fila de Integração: O valor '" + AllTrim( cValorTag ) + "'"
			cInconMsg +=	" informado na tag " + AllTrim( cNmTag )
			cInconMsg +=	" existe na base de dados, mas está atualmente com status " + cRegStatus	
		elseif cMsgType == 'chvComposta'
			cInconMsg +=	"Erro " + AllTrim( Str( nSeqErrGrv ) ) + cEnter
			cInconMsg +=	"O valor '" + AllTrim( cValorTag ) + "'"
			cInconMsg +=	" informado na tag " + AllTrim( cNmTag ) 
			cInconMsg +=	" somado ao valor '" + AllTrim( cValorTag2 ) + "'"
			cInconMsg +=	" informado na tag " + AllTrim( cNmTag2 ) 
			cInconMsg +=	" é uma chave composta e a sua combinação não corresponde "
			cInconMsg +=	" a nenhum registro do cadastro na base de dados. "
		else
			cInconMsg +=	"Erro " + AllTrim( Str( nSeqErrGrv ) ) + cEnter
			cInconMsg +=	"O valor '" + AllTrim( cValorTag ) + "'"
			cInconMsg +=	" informado na tag " + AllTrim( cNmTag )
			cInconMsg +=	" não existe na base de dados."
		endif
	Else

		cInconMsg += "Erro " + AllTrim( Str( nSeqErrGrv ) ) + " - Linha: " + AllTrim( Str( nLinha ) ) + cEnter

		For nI := 1 to Len( aMessage )
			If nI == 1
				cInconMsg += "O valor '" + AllTrim( aMessage[nI,3] ) + "'"
			Else
				cInconMsg += " somado ao valor '" + AllTrim( aMessage[nI,3] ) + "'"
			EndIf

			cInconMsg += " informado na coluna " + AllTrim( aMessage[nI,1] )
			cInconMsg += " para o campo " + AllTrim( Eval( { || SX3->( MsSeek( AllTrim( aMessage[nI,2] ) ) ), X3Descric() } ) ) + " ( " + AllTrim( aMessage[nI,2] ) + " )"
		Next nI

		cInconMsg += " não existe na base de dados."

	EndIf
EndIf

Return()


//-------------------------------------------------------------------
/*/{Protheus.doc} eSoc2ErrInt

Função criada para fazer o de/para dos erros criados nas funções GRV() do eSocial com os erros utilizados no gerenciador de integração.
Durante o desenvolvimento da fila de integração foi iniciado um trabalho de padronização desses códigos, visto que a relação sendo 1x1 não existe
a necessidade deste de/para, ou seja, os erros do TAFTICKET (função TafCodErr) podem ser utilizados dentro da GRV().
Após todas funções Grv() terem sido padronizadas, ou seja, o de/para possuicódigos idênticos, essa função se faz desnecessária e pode ser removida do fluxo de integração do eSocial.

// **************************************************************************************************************
// 			NÃO CRIAR NOVOS CÓDIGOS NESTA FUNÇÃO. UTILIZE OS CÓDIGOS DE FORMA PADRONIZADA.
// ************************************************************************************************************** 

@Param	cErro	- Erro do eSocial a ser convertido para o erro de integraçãdo - TAFCodErr()

@Author	Luccas Curcio
@Since	19/05/2017
@Version 1.0
/*/
//-------------------------------------------------------------------
static function eSoc2ErrInt( cErro, cErroXERP )

local	cErroDePara	as	char
local	aErros		as	array
local	nPosErr		as	numeric

cErroDePara	:=	''
nPosErr		:=	0

// **************************************************************************************************************
// NÃO CRIAR NOVOS CÓDIGOS NESTA FUNÇÃO. LEIA O CABEÇALHO DESTA FUNÇÃO E UTILIZE OS CÓDIGOS DE FORMA PADRONIZADA.
// **************************************************************************************************************

aErros 		:= { 	{ 'ERRO01' , "Verificação para validação da integração 2230, Existe um registro com essa mesma chave e com data término em branco'" } ,; 
					{ '000010' , "Verificação para validação da integração 2205/2006, Para a integração dos eventos de alteração S-2205 (Alteração de Dados Cadastrais do Trabalhador) ou S-2206 (Alteração de Contrato de Trabalho), é necessário que exista o evento S-2200 (Cadastramento Inicial do Vínculo) ou S-2200 (Admissão de Trabalhador) correspondente ao evento de alteração do trabalhador." } ,; 
					{ '000011' , "Verificação para validação da integração 2306, Para a integração do evento de alteração S-2305 (Trabalhador Sem Vínculo - Alteração Contratual) ou término S-2399 (Trabalhador Sem Vínculo - Término), é necessário que exista o evento S-2300 (Trabalhador Sem Vínculo - Início) correspondente ao evento de alteração ou término do trabalhador sem vínculo." } ,; 
					{ '000012' , "Verificação para validação da integração 2205/2006, O evento de alteração do trabalhador integrado, S-2205 (Alteração de Dados Cadastrais do Trabalhador) ou S-2206 (Alteração de Contrato de Trabalho), possui um evento pai S-2200 (Cadastramento Inicial do Vínculo) ou S-2200 (Admissão de Trabalhador) com inconsistência ou não validado pelo RET." } ,;
					{ '000013' , "Verificação para validação da integração 2306, O evento de alteração ou término do trabalhador sem vínculo integrado, S-2305 (Trabalhador Sem Vínculo - Alteração Contratual) ou S-2399 (Trabalhador Sem Vínculo - Término), possui o evento pai S-2300 (Trabalhador Sem Vínculo - Início) com inconsistência ou não validado pelo RET." } ,;
					{ 'ERRO15' , "Verificação para validação de Eventos Não Periódicos, Existem campos da chave que não foram enviados na mensagem, não foi possível realizar a integração deste registro" } ,; 
					{ 'ERRO16' , "Verificação para validação de Eventos Não Periódicos, Ocorreu um erro interno do sistema durante a integração deste registro, tente novamente" } ,; 
					{ 'ERRO17' , "Verificação para validação de Eventos Não Periódicos, Não é possível integrar um evento de Alteração quando houver uma Finalização ativa.'" } ,; 
					{ 'ERRO18' , "Verificação para validação de Eventos Não Periódicos, Não é possível integrar este evento, pois existe um 'Cancelamento' ativo para este Afastamento." } ,;
					{ 'ERRO19' , "Verificação de chave duplicada, Erro de chave duplicada, favor verificar as informações que estão sendo integradas." } ,; 
					{ '000023' , "O evento de alteração ou término do trabalhador sem vínculo integrado, S-2305 (Trabalhador Sem Vínculo - Alteração Contratual) ou S-2399 (Trabalhador Sem Vínculo - Término), possui o evento pai S-2300 (Trabalhador Sem Vínculo - Início) aguardando retorno do Governo." } ,;
					{ '000024' , "O evento de alteração do trabalhador integrado, S-2205 (Alteração de Dados Cadastrais do Trabalhador) ou S-2206 (Alteração de Contrato de Trabalho), possui um evento pai S-2100 (Cadastramento Inicial do Vínculo) ou S-2200 (Admissão de Trabalhador) com inconsistência ou não validado pelo RET." } ,;
					{ '000025' , "Não é permitido a integração deste evento, enquanto outro tiver pendente de transmissão." } ,; 
					{ '000026' , "Verificação para validação de integração S-3000, Exclusão direta de Evento - A chave do evento enviado no S-3000 não estava transmitida ao Governo." } ,;   
					{ '000027' , "Não é permitido a integração deste evento, enquanto o outro estiver como não autorizado ( retornado com erro pelo ret )"} }
					
if ( nPosErr := aScan( aErros , {|x| x[ 1 ] == allTrim( cErro ) } ) ) > 0
	If aErros[ nPosErr  , 1 ] == '000026'
		cErroDePara := "000026"
	Else
	cErroDePara := "000009"
	EndIf
	cErroXERP   := aErros[ nPosErr  , 2 ]
endif

If nPosErr == 0
	if ( nPosErr := aScan( aTAFCodErr , {|x|x[1] == AllTrim(cErro) } ) ) > 0
		cErroDePara := aTAFCodErr[nPosErr ,1]
		cErroXERP   := aTAFCodErr[nPosErr ,2]
	endif
endif

return cErroDePara

//-------------------------------------------------------------------
/*/{Protheus.doc} getQueueProc

Retorna o status que será registrado no log da TAFXERP e o status do registro
em relação a fila de integração.
Enviar os parâmetros cStatusXERP e cStatQueue como referência.

@Param	cStatusXERP	- Status que será registrado na tabela TAFXERP
		cStatQueue	- Status que será retornado para a fila de integração
		cCodErroXERP- Código de erro conforme a função TAFCodErr()

@Author	Luccas Curcio
@Since	19/05/2017
@Version 1.0
/*/
//-------------------------------------------------------------------
static function getQueueProc( cStatusXERP , cStatQueue , cCodErroXERP )

Default cStatQueue := ""

cStatusXERP := '9'

//Quando se tratar de fila de integração, define neste momento se o registro permanece na Fila ou é rejeitado
If cStatQueue == 'F'
	If aScan( aTAFCodErr , { |x| x[ 1 ] == cCodErroXERP .and. x[ 3 ] == 'Q' } ) > 0
		cStatusXERP := '4'
	Else
		cStatusXERP	:= '9'
		cStatQueue		:= 'R'
	EndIf
ElseIf cCodErroXERP == '000030'
	cStatusXERP := '7'
Else
	cStatusXERP := '9'
EndIf

//---------------------------------
//	Exceções - STATUS TAFXERP
//---------------------------------
// Código de erro 000002 -> Filial não encontrada: Status '8'
if cCodErroXERP == "000002"
	cStatusXERP := '8'

// Código de erro 000026 -> Exclusão direta de Evento: Status '5'
elseif cCodErroXERP == "000026"
	cStatusXERP := '5'
endif

return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} eSocExtST1

Extrai informações da chamada online - TAFPrepInt - na tabela TAFST1

@param cLayout - Registro do layout sem o prefixo. Ex: 1010, 1020
@param cXml - Mensagem de integração
@param cFilOri - Filial de origem da integração
@param cKey - Chave do registro de integração
@param cTicket - Lote do registro de integração
@param cSeq - código sequencial para integração

@Author	Luccas Curcio
@Since	
@Version 1.0
/*/
//-------------------------------------------------------------------
static function eSocExtST1( cLayout , cXml , cFilOri , cKey , cTicket , cSeq )

local lRet		:= .T.
local lFOpnTab	:= findFunction( "FOpnTabTAf" )
local cAliasST1	:= 'TAFST1'

default cSeq := '001'

//--------------------------------------------------------------
// Cria conexão com a tabela TAFST1
//--------------------------------------------------------------
//Carrega estrutura da tabela
if lFOpnTab
	lRet		:= FOpnTabTAf( cAliasST1 , cAliasST1 )
else
	lRet := .F.
	
	if isBlind()
		Conout( STR0035 ) //'Tabela TAFST1 não localizada ou não existente. Execute o Wizard de Configuração do TAF.'
	else
		Alert( STR0035 ) //'Tabela TAFST1 não localizada ou não existente. Execute o Wizard de Configuração do TAF.'
	endif
	
endIf

if lRet

	if recLock( cAliasST1 , .T. )
		TAFST1->TAFFIL		:= cFilOri
		TAFST1->TAFCODMSG	:= '2'
		TAFST1->TAFSEQ		:= cSeq
		TAFST1->TAFTPREG	:= 'S-' + cLayout
		TAFST1->TAFKEY		:= cKey
		TAFST1->TAFMSG		:= cXml
		TAFST1->TAFSTATUS	:= '1'
		TAFST1->TAFDATA		:= dDataBase
		TAFST1->TAFHORA		:= Time()
		TAFST1->TAFTICKET	:= cTicket
		
		msUnLock()
		
		dbCommit()
	endif
	
endif

return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} xFTelReinf
Função para tratamento do campo de telefone dos layout da Reinf

@author evandro.oliveira
@since 20/02/2017
@version 1.0
@param cValor - Valor do campo telefone (deve conter o DDD)
@param nCampo - determina se o retorno deve ser o DDD ou o Telefone
		1 - DDD
		2 - Telefone
@return cRet - Valor Formatado
@example
01123256699 - o Retorno para o DDD seria 011 e para o telefone 23256699
1123256699 - o Retorno para o DDD seria 11 e para o telefonoe 23256699
/*/
//-------------------------------------------------------------------
Function xFTelReinf(cValor,nCampo)
	
	Local cRet := ""
	Default nCampo := 1
	
	
	//O DDD pode ser 3 posições porem o primeiro digito deve ser 0
	if nCampo == 1
		cRet := iif(SUBSTR(AllTrim(cValor),1,1)=='0',SUBSTR(AllTrim(cValor),1,3),SUBSTR(AllTrim(cValor),1,2))"
	elseif nCampo == 2
		cRet := iif(SUBSTR(AllTrim(xA),1,1)=='0',SUBSTR(AllTrim(xA),4),SUBSTR(AllTrim(xA),3))
	endif
	
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TafHMControl
Função para a criação do hashmap do cotrole de exclusão de TAGS

@author fabio.santana
@since 29/12/2017
@version 1.0
@param 

@return aRet - HashMap
/*/
//-------------------------------------------------------------------
Function TafHMControl(oHMControl,cLayout)

Local lAlsT93 := TAFAlsInDic( 'T93' )
Local cCodEvento  := Posicione("C8E",2,xFilial("C8E")+cLayout,"C8E->C8E_ID")

//HashMap que carrega os dados das tabelas T93 e T94 usadas no controle de exclusão de tags						
oHMControl := Nil

If lAlsT93	
	//Verifico se o evento informado esta na tabela de controle
	If T93->(DbSeek( xFilial( "T93" ) + cCodEvento ))
		
		oHMControl := HMNew()

		//Monta a tabela filho, adiciono somente as informações da tabela Pai - T93
		HMAdd( oHMControl, {AllTrim(T93->T93_EVENTO),;
							T93->T93_EVENTO,;
							"",;
							"",;
							"",;
							T93->T93_ATIVO	,;
							T93->T93_PADRAO},;
							1,3)

		//Monta o HashMap com as informações da tabela de controle - Tabela filho - T94		
		If T94->(DbSeek( xFilial( "T94" ) + cCodEvento ))
			While T94->( !Eof() ) .And. T94->T94_EVENTO == cCodEvento
				HMAdd( oHMControl, {AllTrim(T94->T94_EVENTO)+AllTrim(T94->T94_NODE),;
									T94->T94_EVENTO	,;
									T94->T94_NODE  	,;
									T94->T94_PROPRI	,;
									T94->T94_EXCLUI	,;
									T93->T93_ATIVO	,;
									T93->T93_PADRAO},;
									1,3)
				T94->( DbSkip() )
			EndDo
		EndIf				
	Else
		//Caso não encontre o evento na tabela de controle T93, destroi o objeto.
		oHMControl := Nil
	EndIf
EndIf

Return
