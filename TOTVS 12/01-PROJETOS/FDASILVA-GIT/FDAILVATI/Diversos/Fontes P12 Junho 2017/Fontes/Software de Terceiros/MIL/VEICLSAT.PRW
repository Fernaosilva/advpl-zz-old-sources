////////////////
// Versao 005 //
////////////////

#include "protheus.ch"
#include "VEICLSAT.CH"

Function VEICLSAT()
Return()

/*/{Protheus.doc} DMS_Tecnico
	Classe para manipulacao de informacoes da equipe tecnica
	
	@type class
	@author Rubens
	@since 18/11/2015
	@version 1.0
/*/
Class DMS_Tecnico
	Data cCodigo
	Data cNome
	Data oConfig
	Method New() CONSTRUCTOR
	Method SetTecnico()
	Method SetTecByUserID()
	Method GetCodigo()
	Method GetConfig()
	Method Clean()
	
	Method LoadTecnico() // Não deve ser executado manualmente ...
	Method FindTecnico() // Não deve ser executado manualmente ...
	Method LoadConfig()  // Não deve ser executado manualmente ...
EndClass

/*/{Protheus.doc} New
	Metodo construtor de classe
	@type method
	@author Rubens
	@since 18/11/2015
	@version 1.0
	@param _Codigo, character, Codigo do Tecnico
/*/
Method New(_Codigo) Class DMS_Tecnico
	Default _Codigo := ""
	Self:oConfig := DMS_DataContainer():New({})
	If !Empty(_Codigo)
		Self:SetTecnico(_Codigo)
	EndIf
Return Self

/*/{Protheus.doc} SetTecnico
	Carrega informacoes do tecnico pelo codigo do tecnico
	@type method
	@author Rubens
	@since 18/11/2015
	@version 1.0
	@param _Codigo, character, Codigo do Tecnico
/*/
Method SetTecnico(_Codigo) Class DMS_Tecnico
	Self:FindTecnico(_Codigo,1)
Return

/*/{Protheus.doc} SetTecByUserID
	Carrega informacoes do tecnico pelo User ID (Codigo do usuario do Protheus)
	@type method
	@author Rubens
	@since 18/11/2015
	@version 1.0
	@param _Codigo, character, Codigo do Tecnico
/*/
Method SetTecByUserID(cCodUserID) Class DMS_Tecnico
	Self:FindTecnico(cCodUserID,4)
Return

/*/{Protheus.doc} FindTecnico
Procura um tecnico pelo código e indice do protheus passado por parametro
@type method
@author Rubens
@since 25/11/2015
@version 1.0
@param _Codigo, caracter, Codigo utilizado para pesquisa
@param nOrdem, numérico, Numero do indice utilizado para pesquisa
/*/
Method FindTecnico(_Codigo,nOrdem) Class DMS_Tecnico
	Local cAtuAlias := Alias()
	Local aVAIArea := VAI->(GetArea())
	VAI->(dbSetOrder(nOrdem))
	If VAI->(MsSeek(xFilial("VAI") + _Codigo))
		Self:LoadTecnico()
	Else
		Self:Clean()
	EndIf
	RestArea(aVAIArea)
	If !Empty(cAtuAlias)
		dbSelectArea(cAtuAlias)
	EndIf
Return

/*/{Protheus.doc} LoadTecnico
Carrega propriedades do Tecnico a partir do registro do VAI posicionado na base de dados
@type method
@author Rubens
@since 25/11/2015
@version 1.0
/*/
Method LoadTecnico() Class DMS_Tecnico
	self:cCodigo := VAI->VAI_CODTEC
	self:cNome   := VAI->VAI_NOMTEC
	Self:LoadConfig()
Return

/*/{Protheus.doc} Clean
Limpa as propriedades da Classe
@type method
@author Rubens
@since 25/11/2015
@version 1.0
/*/
Method Clean() Class DMS_Tecnico
	self:cCodigo := ""
	self:cNome   := ""
	Self:oConfig:SetValue("VAI_FTESTQ" , "0" )
Return

/*/{Protheus.doc} LoadConfig
Carrega configuracoes do Tecnico
@type method
@author Rubens
@since 25/11/2015
@version 1.0
/*/
Method LoadConfig() Class DMS_Tecnico
	Self:oConfig:SetValue("VAI_FTESTQ" , IIF( VAI->(FieldPos("VAI_FTESTQ")) <> 0 , VAI->VAI_FTESTQ , "0" ) )
Return

/*/{Protheus.doc} GetConfig
Retorna uma determinada configuracao do Tecnico
@type method
@author Rubens
@since 25/11/2015
@version 1.0
@param cParConfig, character, Configuracao a ser retornada
/*/
Method GetConfig(cParConfig) Class DMS_Tecnico
Return Self:oConfig:GetValue(cParConfig)

/*/{Protheus.doc} GetCodigo
	Retorna o codigo do tecnico 
	@type method
	@author Rubens
	@since 18/11/2015
	@version 1.0
/*/
Method GetCodigo() Class DMS_Tecnico
Return self:cCodigo

/*/{Protheus.doc} DMS_Transferencia
	Classe para fazer transferencia de itens para outras filiais
	
	@type class
	@author Vinicius Gati
	@since 22/12/2015
	@version 1.0
/*/
Class DMS_Transferencia
	Data cOrigem
	Data cDestino
	Data aItens
	Data cArmDes

	Method New() CONSTRUCTOR
	Method Efetivar()
EndClass

/*/{Protheus.doc} New
	Simples construtor

	@author       Vinicius Gati
	@since        26/11/15

/*/
Method New(cOrigem, cDestino, cArmDes, aItens) CLASS DMS_Transferencia
	::cOrigem := cOrigem
	::cDestino := cDestino
	::aItens := aItens
	::cArmDes := cArmDes
Return SELF

/*/{Protheus.doc} Efetivar
	Criar orçamentos de transferencia e efetiva
	@type method
	@author Rubens
	@since 22/12/2015
	@version 1.0
/*/
Method Efetivar() Class DMS_Transferencia
	Local nIdx  := 1
	Local nIdxC := 1
	Local oFilHlp := DMS_FilialHelper():New()
	Local cFilBck := cFilAnt
	Local lAny := .F.              
	Local oLogger := DMS_Logger():New()
	cFilAnt := self:cOrigem

	SA1->(DbGoTo( oFilHlp:GetCliente(self:cDestino) ))

	BEGIN TRANSACTION

		reclock("VS1", .T.)
		VS1->VS1_FILIAL := xFilial('VS1')
		VS1->VS1_TIPORC := "3"
		VS1->VS1_STATUS := "4" // aguardando conferencia
		VS1->VS1_NUMORC := GetSXENum("VS1","VS1_NUMORC")
		confirmsx8()
		VS1->VS1_DATORC := dDatabase
		VS1->VS1_CLIFAT := SA1->A1_COD
		VS1->VS1_LOJA   := SA1->A1_LOJA
		VS1->VS1_FILDES := self:cDestino
		VS1->VS1_ARMDES := self:cArmDes
		//
		// Campos customizáveis entram aqui
		//
		aCust := IIF(ExistBlock('VCLSAT1'), ExecBlock("VCLSAT1",.f.,.f.),  {})
		for nIdxC := 1 to LEN(aCust)
			VS1->&(aCust[nIdxC][1]) := aCust[nIdxC][2]
		next
		//
		oLogger:LogToTable({;
			{'VQL_AGROUP', "DPMXFER"       },;
			{'VQL_TIPO'  , "ORC"           },;
			{'VQL_DADOS' , VS1->VS1_NUMORC } ;
		})
		//
		VS1->(msUnlock())

		For nIdx := 1 To Len(self:aItens)
			oIten := self:aItens[nIdx]
			//
			SB1->(dbSetOrder(1))
			SB1->(dbSeek( xFilial('SB1') + oIten:GetValue('B1_COD') ))
			//
			SB5->(dbSetOrder(1))
			SB5->(dbSeek( xFilial('SB5') + oIten:GetValue('B1_COD') ))
			//
			SBZ->(dbSetOrder(1))
			SBZ->(dbSeek( xFilial('SBZ') + oIten:GetValue('B1_COD') ))
			//
			SB2->(dbSetOrder(1))
			SB2->(dbSeek(xFilial("SB2") + SB1->B1_COD + oIten:GetValue('ARMAZEM_ORIGEM') ))
			nSaldo := SaldoSb2()
			If nSaldo > 0
				lAny := .T. //  se tem algum item em estoque
				reclock("VS3", .T.)
				VS3->VS3_FILIAL := xFilial('VS3')
				VS3->VS3_NUMORC := VS1->VS1_NUMORC
				VS3->VS3_GRUITE := SB1->B1_GRUPO
				VS3->VS3_CODITE := SB1->B1_CODITE
				VS3->VS3_SEQUEN := STRZERO(nIdx, tamsx3("VS3_SEQUEN")[1])
				If nSaldo < VAL( oIten:GetValue('QUANTIDADE') )
					VS3->VS3_QTDITE := nSaldo
				Else
					VS3->VS3_QTDITE := VAL( oIten:GetValue('QUANTIDADE') )
				EndIf
				VS3->VS3_QTDINI := VS3->VS3_QTDITE
				VS3->VS3_ARMORI := oIten:GetValue('ARMAZEM_ORIGEM')
				//
				// Campos customizáveis entram aqui
				//
				aCust := IIF(ExistBlock('VCLSAT2'), ExecBlock("VCLSAT2",.f.,.f.),  {})
				for nIdxC := 1 to LEN(aCust)
					If aCust[nIdxC][1] == "VS3_FORMUL"
						VS3->VS3_VALPEC := FG_FORMULA( aCust[nIdxC][2] )
						VS3->VS3_VALTOT := VS3->VS3_VALPEC * VS3->VS3_QTDITE
					EndIf
					
					VS3->&(aCust[nIdxC][1]) := aCust[nIdxC][2]
				next
				VS3->(msUnlock())
			EndIf
		Next
		
		if ! lAny
			disarmTransaction()
			oLogger:LogToTable({;
				{'VQL_AGROUP', 'DPMXFER'},;
				{'VQL_TIPO'  , 'ERROR'  },;
				{'VQL_DADOS' , STR0001 /* 'Nenhum item do DPMXFER com saldo para transferência'*/ } ;
			})
			return .T. // não pode retornar erro, pois não ter itens não significa erro, somente falta de estoque
		Endif
	END TRANSACTION

	cFilAnt := cFilBck
Return .T.
