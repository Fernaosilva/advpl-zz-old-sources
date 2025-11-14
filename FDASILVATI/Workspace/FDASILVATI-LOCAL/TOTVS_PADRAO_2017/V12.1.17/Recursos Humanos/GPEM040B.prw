#include 'protheus.ch'
#include 'parmtype.ch'
#Include 'FWMVCDef.ch'
#Include 'GPEM040B.ch'

/*/{Protheus.doc} GPEM040B
Cria um browse que permite a seleção dos funcionários para o cálculo da rescisão coletiva 
@author cicero.pereira
@since 12/09/2017
@version 1.0
@see 
/*/
Function GPEM040B()
	
	Local aArea			:= GetArea()
	Local cValidFil		:= ""
	Private oBrowse
	Private _MarcReg	:= {}
	Static _Marcados	:= {}
	Private cModFol		:= SuperGetMv( "MV_MODFOL", .F., "1" )
	
	Private cResComp
	Private aLogErros	:= {} // Array com os logs de erros de processamento
	Private lRescRRA	:= .F.
	Private lAtuSimul	:= .F.
	Private lSabDom		:= If(GetMv("MV_SABDOM")=="S", .T., .F.) //Se pagara o sab e domingo qdo demissao na sexta
	Private lModDataDem	:= .F.
	Private lProjav		:= .F. //Projeção do aviso prévio por tipo de rescisão
	Private lProj		:= .T. //Projeção do aviso prévio por sindicato 
	Private lColetiva	:= .F.
	Private lTCFA040	:= IsInCallStack("TCFA040")
	Private nRegSrg		:= 0
	Private cAtualSit   := SuperGetMv( "MV_SITRES", .F., "2" )
	Private cModFol 	:= SuperGetMv( "MV_MODFOL", .F., "1" )
	Private cArqDbf		:= ""
	Private cArqNtx		:= ""
	Private cFilOld		:= ""      
	Private dDataAvi	:= CtoD ("//")
	Private nSalaMed 	:= 0
	Private nSMesMed  	:= 0
	Private nSDiaMed  	:= 0
	Private nSHorMed 	:= 0
	Private lIndAv		:= Iif(cPaisLoc == 'BRA' .And. SRG->(ColumnPos( "RG_INDAV")) > 0, .T., .F.) 

	cEFDAviso  			:= If(cPaisLoc == 'BRA' .AND. Findfunction("fEFDAviso"), fEFDAviso(), "0")			//Se nao encontrar este parametro apenas emitira alertas
	lAvMsg				:= .F.

	SetMnemonicos(NIL,NIL,.T.)

	//Inicializa variaveis que no modelo 1 sao mnemonicos
	If cModFol == "2"
		aIncRes			:= {}
		lUltSemana 		:= .F.
		lRescDis		:= .F.
		lRecRes			:= .F.
		nPosSem			:= 0
		Salario			:= 0
		SalHora			:= 0
		SalDia			:= 0
		SalMes			:= 0
		NORMAL			:= 0
		DESCANSO		:= 0
		nDferven 		:= 0
		nFaltasv		:= 0
		nDferave		:= 0
		nFaltasp		:= 0
		nDferInd		:= 0
		cProcesso		:= ""
		cPeriodo		:= ""
		cNumPag			:= ""
		cRot			:= ""
		cCompl			:= ""
		dDataDem		:= CtoD("")
		dDataAvis		:= CtoD("")
	EndIf
	
	// Filtro das filiais que o usuário tem acesso
	If Len(fValidFil()) <= 2000
		cValidFil := "(AllTrim(SRA->RA_FILIAL) $ '" + fValidFil() + "')"
	Else
		cValidFil := "(! AllTrim(SRA->RA_FILIAL) $ '" + fValidFil(, .T.) + "')"
	EndIf

	DbSelectArea("SRA")
	DbSetOrder(1)

	oBrowse := FWMarkBrowse():New()
	oBrowse:SetAlias('SRA')
	oBrowse:SetFieldMark("RA_OKTRANS")
	GpLegend(@oBrowse,.T.)
	oBrowse:SetMenuDef('GPEM630') 			// Utiliza o menu da rotina de rescisão coletiva
	oBrowse:SetDescription(OemToAnsi(STR0001)) // Funcionários
	oBrowse:SetFilterDefault(cValidFil)
	oBrowse:SetAfterMark({|| Marca() })
	oBrowse:SetAllMark({|| MarkAll() })
	
	oBrowse:Activate()
	
	RestArea(aArea)
	
Return

/*/{Protheus.doc} Marca
Realiza a marcação de um registro no browse
@author cicero.pereira
@since 12/09/2017
@version 1.0
/*/
Static Function Marca()

	Local cKey := SRA->( RA_FILIAL + RA_MAT )
	Local nPos := aScan( _MarcReg, { |x| ( x == cKey )})
	
	If oBrowse:IsMark()
		Aadd( _MarcReg, SRA->RA_FILIAL + SRA->RA_MAT)
		Aadd(_Marcados, oBrowse:At())
	Else
		If ( nPos > 0 )
			nLastSize := Len( _MarcReg )
			aDel( _MarcReg, nPos )
			aDel(_Marcados, nPos)
			aSize( _MarcReg, ( nLastSize - 1 ))
			aSize(_Marcados, ( nLastSize - 1 ))
		EndIF
	EndIf

Return

/*/{Protheus.doc} MarkAll
Faz a marcação de todos os registros do browse
@author cicero.pereira
@since 12/09/2017
@version 1.0
/*/
Static Function MarkAll()
	
	Local nUltimo
	
	oBrowse:GoBottom(.F.)
	nUltimo := oBrowse:At()
	oBrowse:GoTop()
	
	While .T.
		oBrowse:MarkRec()
		If nUltimo == oBrowse:At()
			oBrowse:GoTop()
			Exit
		EndIf
		oBrowse:GoDown()
	EndDo

Return

/*/{Protheus.doc} ]
Limpa as marcações do browse 
@author cicero.pereira
@since 12/09/2017
@version 1.0
/*/
Function Clear()

	While Len(_Marcados) >= 1
		oBrowse:GoTo(_Marcados[1])
		oBrowse:MarkRec()
	EndDo
	
	oBrowse:Refresh(.T.)
	
Return


















