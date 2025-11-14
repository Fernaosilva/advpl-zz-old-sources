#include "protheus.ch"
#include "pms.ch"

#define PMS_NULL 0

/* ----------------------------------------------------------------------------

CctNode

A classe Node representa um elemento da árvore da estrutura do projeto,
armazenando informações para o funcionamento da mesma.
	
Ela serve de classe base para a classe Task, a qual armazena os detalhes
da tarefa.

---------------------------------------------------------------------------- */
Class CctNode
	Data Id As Integer
	Data Dirty As Boolean

	Data ParentNode As CctNode
	
	Data Children As CctNode

	Data PreviousSibling As CctNode
	Data NextSibling As CctNode
	
	Data Text As String
	
	Method New() Constructor
	
	Method AppendChild()
	Method RemoveChild()
	
	Method GetLevel()
EndClass

/* ----------------------------------------------------------------------------

CctNode:New()
  
Método construtor

---------------------------------------------------------------------------- */
Method New() Class CctNode
	::Id    := PMS_NULL
	::Dirty := .F.
	
	::Text := ""

	::ParentNode := Nil
	
	::Children := Nil
	
	::PreviousSibling := Nil
	::NextSibling := Nil
Return Nil

/* ----------------------------------------------------------------------------

CctNode:AppendChild()

---------------------------------------------------------------------------- */
Method AppendChild(Node) Class CctNode
	Local AuxNode  := ::Children
	Local Appended := .F.
	
	Node:ParentNode := Self	
	Node:NextSibling := Nil

	If AuxNode == Nil
		Node:PreviousSibling := Nil
		::Children := Node		
	Else
		While AuxNode:NextSibling # Nil
			AuxNode := AuxNode:NextSibling
		End

		Node:PreviousSibling := AuxNode
		AuxNode:NextSibling := Node
	EndIf
	
	Appended := .T.
Return Appended

/* ----------------------------------------------------------------------------

Node:RemoveChild()

---------------------------------------------------------------------------- */
Method RemoveChild(Node) Class CctNode
	Local AuxNode := ::Children
	Local Removed := .F.

	If AuxNode == Nil
		Return Removed
	EndIf

	While AuxNode:NextSibling # Nil
		If AuxNode == Node

			// ...
							
		EndIf
		
		AuxNode := AuxNode:NextSibling
	End
	
	Removed := .T.
Return Removed

/* ----------------------------------------------------------------------------

Node:GetLevel()

---------------------------------------------------------------------------- */
Method GetLevel() Class CctNode
	Local Level := 0
	Local AuxNode := Nil
	
	AuxNode := Self

	While AuxNode # Nil
		Level++	
		AuxNode := AuxNode:ParentNode
	End

Return Level

/* ----------------------------------------------------------------------------

CctTask

---------------------------------------------------------------------------- */
Class CctTask Inherit CctNode

	// metadados
	Data IsWbs As Boolean	
	Data Revision As String
  
	// códigos para uso no Protheus
	// serão inutilizados no futuro	
	// com o mais uso de OOP 
	Data TaskCode As String
	Data ProjectCode As String
	Data CalendarCode As String
	
	// custo
	Data Cost As Float
	Data Cost2 As Float
	Data Cost3 As Float
	Data Cost4 As Float
	Data Cost5 As Float
	Data TotalCost As Float
	Data UnitCost As Float

	// markup
	Data Markup As Float 
	Data MarkupValue As Float
	Data MarkupPercent As Float
	
	Data UnitBdi As Float
	Data DefaultBdi As Float
	Data ConsiderBdi As Boolean
	
	// data de início prevista
	Data ExpectedStartDate As Date
	Data ExpectedStartTime As String
	
	// data início executada
	Data ExecutedStartDate As Date
	Data ExecutedStartTime As String

	// data de fim prevista
	Data ExpectedFinishDate As Date
	Data ExpectedFinishTime As String
	
	// data de fim executada
	Data ExecutedFinishDate As Date
	Data ExecutedFinishTime As String
	
	// duração
	Data Duration As Float
	Data ActualDuration As Float	

	// quantity	
	Data Quantity As Float
	
	// método de medição
	Data MeasurementMethod As String

	//
	// TODO: tratar estes campos do template, pois
	// não existem no PMS
			
	// produção de equipes (CCT)
	Data TeamProduction As Float
	Data TeamProductionType As String
	Data CompositionType As Float

	//
	// TODO: "normalizar" as moedas abaixo,
	// criando um objeto
	//
	
	// taxa de moedas (CCT)
	Data CurrencyRate1 As Float
	Data CurrencyRate2 As Float
	Data CurrencyRate3 As Float
	Data CurrencyRate4 As Float
	Data CurrencyRate5 As Float	
	
	Data CurrencyRates As Float
	
	Method New() Constructor
	
	Method GetCurrencyRate()
	Method SetCurrencyRate()
EndClass

/* ----------------------------------------------------------------------------

CctTask:New()

---------------------------------------------------------------------------- */
Method New() Class CctTask
  
	// Node
	::Dirty := .F.
	::Id := PMS_NULL
	::ParentNode := Nil

	// metadados  
	::IsWbs := .F.
	::Revision := ""

	// códigos	
	::CalendarCode := ""
	::TaskCode := ""
	::ProjectCode := ""

	// custo	  
	::Cost := 0.0
	::Cost2 := 0.0
	::Cost3 := 0.0
	::Cost4 := 0.0
	::Cost5 := 0.0
	::TotalCost := 0.0
	::UnitCost := 0.0

	// markup
	::Markup := 0.0
	::MarkupValue  := 0.0
	::MarkupPercent := 0.0
	
	::UnitBdi := 0.0
	::DefaultBdi := 0.0
	
	::ConsiderBdi := .T.

	// data início prevista
	::ExpectedStartDate := dDataBase
	::ExpectedStartTime := "00:00"
	
	// data início executada
	::ExecutedStartDate := dDataBase
	::ExecutedStartTime := "00:00"

	// data de fim prevista
	::ExpectedFinishDate := dDataBase
	::ExpectedFinishTime := "00:00"
	
	// data de fim executada
	::ExecutedFinishDate := dDataBase
	::ExecutedFinishTime := "00:00"

	// duração
	::Duration := 0.0
	::ActualDuration := 0.0

	// quantidade		
	::Quantity := 0.0

	// método de medição
	::MeasurementMethod := "1"

	// produção de equipes (CCT)
	::TeamProduction := 0.0
	::TeamProductionType := ""
	::CompositionType := "1"

	// taxa de moedas (em desuso)
	::CurrencyRate1 := 1.0
	::CurrencyRate2 := 0.0
	::CurrencyRate3 := 0.0
	::CurrencyRate4 := 0.0
	::CurrencyRate5 := 0.0

	::CurrencyRates := {1, 0, 0, 0, 0}

	// descrição	
	::Text := ""
Return Self

/* ----------------------------------------------------------------------------

Task:GetCurrencyRate()

---------------------------------------------------------------------------- */
Method GetCurrencyRate(Index) Class CctTask
	Default Index := 1
	
	If Index <= Len(::CurrencyRates)
		Return ::CurrencyRates[Index]
	EndIf
Return 0.0

/* ----------------------------------------------------------------------------

Task:SetCurrencyRate()

---------------------------------------------------------------------------- */
Method SetCurrencyRate(Index, Value) Class CctTask
  Default	Index := 1
  Default Value := 0.0

	If Index <= Len(::CurrencyRates)
		::CurrencyRates[Index] := Value
	EndIf
Return .T.

/* ----------------------------------------------------------------------------

_sxd937x()

Função dummy para permitir a geração de patch deste arquivo fonte.

---------------------------------------------------------------------------- */
Function _sxdSFS7x()
Return Nil
