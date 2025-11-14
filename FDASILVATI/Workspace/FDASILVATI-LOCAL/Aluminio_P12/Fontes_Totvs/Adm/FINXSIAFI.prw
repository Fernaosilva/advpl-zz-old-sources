#Include "Protheus.ch"
#Include "FINXSIAFI.ch"

#Define TIPO_CHAR "1"
#Define TIPO_NUM "2"
#Define TIPO_BOOL	"3"
#DEFINE TIPO_DATA	"4"

/*/{Protheus.doc} LoadSIAFI
Função para popular as tabelas referentes às 
situações do documento hábil (SIAFI)

@author Pedro Alencar
@since 03/11/2014	
@version P11.80
/*/
Function LoadSIAFI()
	//Popula a tabela de Situações
	If ChkFile("FVJ")
		//Verifica se já há valor na FVJ
		FVJ->( dbSetOrder( 1 ) ) 
		If FVJ->( !MsSeek( FWxFilial("FVJ") ) )
			LoadFVJ()
		Endif
	EndIf
	
	//Popula a tabela de Tipo de Documento X Seção
	If ChkFile("FVH")
		//Verifica se já há valor na FVH
		FVH->( dbSetOrder( 1 ) ) 
		If FVH->( !MsSeek( FWxFilial("FVH") ) )
			LoadFVH()
		Endif
	EndIf
	
	//Popula a tabela de Seção X Situação
	If ChkFile("FVK")
		//Verifica se já há valor na FVK
		FVK->( dbSetOrder( 1 ) ) 
		If FVK->( !MsSeek( FWxFilial("FVK") ) )
			LoadFVK()
		Endif
	EndIf
	
	//Popula a tabela de cabeçalho da associação Tipo Doc. X Seção X Situação X Campos
	If ChkFile("FV3")
		//Verifica se já há valor na FV3
		FV3->( dbSetOrder( 1 ) ) 
		If FV3->( !MsSeek( FWxFilial("FV3") ) )
			LoadFV3()
		Endif
	EndIf
	
	//Popula a tabela de campos da associação Tipo Doc. X Seção X Situação X Campos
	If ChkFile("FV4")
		//Verifica se já há valor na FV4
		FV4->( dbSetOrder( 1 ) ) 
		If FV4->( !MsSeek( FWxFilial("FV4") ) )
			LoadFV4()
		Endif
	EndIf
Return Nil

/*/{Protheus.doc} LoadFVJ
Função para popular a tabela de Situações, 
referente as situações do documento hábil (SIAFI)

@author Pedro Alencar
@since 03/11/2014	
@version P11.80
/*/
Static Function LoadFVJ()
	Local cChave := ""
	Local nI := 0
	Local aAreaTab := {}
	Local aValores := {}
	Local cFilTab := ""
	Local cAliastab := "FVJ"
	Local nTamSit := TamSX3("FVJ_ID")[1]
	
	//Estrutura:    {  Código , Descrição }
	AAdd( aValores, { "DDF001", OemToAnsi(STR0001) } ) //"RETENÇÃO DE IMPOSTOS SOBRE CONTRIBUIÇÕES DIVERSAS- IN 1234 SRF, DE 11/1/12"
	AAdd( aValores, { "DDF002", OemToAnsi(STR0002) } ) //"IMPOSTO DE RENDA RETIDO NA FONTE - IRRF"
	AAdd( aValores, { "DDR001", OemToAnsi(STR0003) } ) //"RETENÇÕES DE IMPOSTOS RECOLHÍVEIS POR DAR"
	AAdd( aValores, { "DFL001", OemToAnsi(STR0004) } ) //"DESPESA COM PESSOAL"
	AAdd( aValores, { "DFL003", OemToAnsi(STR0005) } ) //"DESPESA COM PESSOAL - ADIANTAMENTOS DE 1/3 DE FERIAS"
	AAdd( aValores, { "DFL004", OemToAnsi(STR0006) } ) //"DESPESA COM PESSOAL - ADIANTAMENTOS DE SALÁRIO"	
	AAdd( aValores, { "DOB001", OemToAnsi(STR0007) } ) //"RETENCAO DE ISS SOBRE SERVICOS DE TERCEIROS (EXCETO SUPRIMENTO DE FUNDOS)"
	AAdd( aValores, { "DOB005", OemToAnsi(STR0008) } ) //"OUTROS CONSIGNATARIOS - OB RESERVA"
	AAdd( aValores, { "DOB007", OemToAnsi(STR0009) } ) //"DESCONTO DA PENSAO ALIMENTICIA"
	AAdd( aValores, { "DGP001", OemToAnsi(STR0010) } ) //"RETENÇÃO DE INSS"	
	AAdd( aValores, { "DSP001", OemToAnsi(STR0011) } ) //"DESPESAS CORRENTES DE SERVIÇOS"
	AAdd( aValores, { "DSP011", OemToAnsi(STR0012) } ) //"DESPESAS COM BOLSAS DE ESTUDO"
	AAdd( aValores, { "DSP100", OemToAnsi(STR0013) } ) //"DESPESAS COM MERCADORIAS PARA DOAÇÃO"
	AAdd( aValores, { "DSP101", OemToAnsi(STR0014) } ) //"DESPESAS COM MATERIAIS PARA ESTOQUE"
	AAdd( aValores, { "DSP201", OemToAnsi(STR0015) } ) //"DESPESAS COM AQUISIÇÃO DE EQUIPAMENTOS E MATERIAIS PERMANENTES"
	AAdd( aValores, { "DSP206", OemToAnsi(STR0016) } ) //"DESPESAS COM A REALIZAÇÃO DE OBRAS E INSTALAÇÕES"
	AAdd( aValores, { "DSP215", OemToAnsi(STR0017) } ) //"DESPESAS COM AQUISIÇÃO DE BENS INTANGIVEIS FAVORECIDO DA NE"
	AAdd( aValores, { "DSP900", OemToAnsi(STR0018) } ) //"DESPESAS COM INDENIZAÇÕES E RESTITUIÇÕES"
	AAdd( aValores, { "DSP901", OemToAnsi(STR0019) } ) //"DESPESAS CORRENTES COM INDENIZAÇÕES E RESTITUIÇÕES COM AUXÍLIO MORADIA"
	
	cFilTab := FWxFilial( cAliasTab )
	aAreaTab := &(cAliasTab)->( GetArea() )
	&(cAliasTab)->( dbSetOrder( 1 ) )
	For nI := 1 To Len( aValores )
		cChave := cFilTab + PadR( aValores[nI][1], nTamSit ) 
		If &(cAliasTab)->( !MsSeek( cChave ) )
			RecLock( cAliasTab, .T. )
			&(cAliasTab)->(FVJ_FILIAL) := cFilTab
			&(cAliasTab)->(FVJ_ID) := aValores[nI][1]
			&(cAliasTab)->(FVJ_DESCRI) := aValores[nI][2]
			&(cAliasTab)->( MsUnLock() )
		EndIf
	Next nI	
	&(cAliasTab)->( RestArea( aAreaTab ) )
Return Nil

/*/{Protheus.doc} LoadFVH
Função para popular a tabela de Tipo de Documento X Seção, 
referente as situações do documento hábil (SIAFI)

@author Pedro Alencar
@since 03/11/2014	
@version P11.80
/*/
Static Function LoadFVH()
	Local cChave := ""
	Local nI := 0
	Local aAreaTab := {}
	Local aValores := {}
	Local cFilTab := ""
	Local cAliastab := "FVH"
	Local nTamTpDc := TamSX3("FVH_TIPODC")[1]
	Local nTamSec := TamSX3("FVH_SECAO")[1]
	
	//Estrutura: {Tp. Doc., Seção}
	AAdd( aValores, { "DT", "000001" } )
	AAdd( aValores, { "DT", "000002" } )
	AAdd( aValores, { "DT", "000003" } )
	AAdd( aValores, { "DT", "000004" } )
	AAdd( aValores, { "DT", "000005" } )
	AAdd( aValores, { "DT", "000006" } )
	AAdd( aValores, { "DT", "000007" } )
	AAdd( aValores, { "DT", "000009" } )
	AAdd( aValores, { "DT", "000010" } )
	AAdd( aValores, { "FL", "000001" } )
	AAdd( aValores, { "FL", "000002" } )
	AAdd( aValores, { "FL", "000003" } )
	AAdd( aValores, { "FL", "000004" } )
	AAdd( aValores, { "FL", "000005" } )
	AAdd( aValores, { "FL", "000006" } )
	AAdd( aValores, { "FL", "000007" } )
	AAdd( aValores, { "FL", "000009" } )
	AAdd( aValores, { "FL", "000010" } )
	AAdd( aValores, { "NP", "000001" } )
	AAdd( aValores, { "NP", "000002" } )
	AAdd( aValores, { "NP", "000003" } )
	AAdd( aValores, { "NP", "000005" } )
	AAdd( aValores, { "NP", "000006" } )
	AAdd( aValores, { "NP", "000007" } )
	AAdd( aValores, { "NP", "000008" } )
	AAdd( aValores, { "NP", "000010" } )
	AAdd( aValores, { "PC", "000001" } )
	AAdd( aValores, { "PC", "000002" } )
	AAdd( aValores, { "PC", "000003" } )
	AAdd( aValores, { "PC", "000005" } )
	AAdd( aValores, { "PC", "000006" } )
	AAdd( aValores, { "PC", "000007" } )
	AAdd( aValores, { "PC", "000010" } )
	AAdd( aValores, { "RB", "000001" } )
	AAdd( aValores, { "RB", "000002" } )
	AAdd( aValores, { "RB", "000003" } )
	AAdd( aValores, { "RB", "000005" } )
	AAdd( aValores, { "RB", "000006" } )
	AAdd( aValores, { "RB", "000007" } )
	AAdd( aValores, { "RB", "000010" } )
	AAdd( aValores, { "RP", "000001" } )
	AAdd( aValores, { "RP", "000002" } )
	AAdd( aValores, { "RP", "000003" } )
	AAdd( aValores, { "RP", "000005" } )
	AAdd( aValores, { "RP", "000006" } )
	AAdd( aValores, { "RP", "000007" } )
	AAdd( aValores, { "RP", "000008" } )
	AAdd( aValores, { "RP", "000010" } )
	AAdd( aValores, { "SF", "000001" } )
	AAdd( aValores, { "SF", "000002" } )
	AAdd( aValores, { "SF", "000005" } )
	AAdd( aValores, { "SF", "000006" } )
	AAdd( aValores, { "SF", "000007" } )
	AAdd( aValores, { "SF", "000008" } )
	AAdd( aValores, { "SF", "000010" } )
	AAdd( aValores, { "TF", "000001" } )
	AAdd( aValores, { "TF", "000002" } )
	AAdd( aValores, { "TF", "000003" } )
	AAdd( aValores, { "TF", "000005" } )
	AAdd( aValores, { "TF", "000006" } )
	AAdd( aValores, { "TF", "000007" } )	
	AAdd( aValores, { "TF", "000010" } )
	
	cFilTab := FWxFilial( cAliasTab )
	aAreaTab := &(cAliasTab)->( GetArea() )
	&(cAliasTab)->( dbSetOrder( 1 ) )
	For nI := 1 To Len( aValores )
		cChave := cFilTab + PadR( aValores[nI][1], nTamTpDc ) + PadR( aValores[nI][2], nTamSec )
		If &(cAliasTab)->( !MsSeek( cChave ) )
			RecLock( cAliasTab, .T. )
			&(cAliasTab)->(FVH_FILIAL) := cFilTab
			&(cAliasTab)->(FVH_TIPODC) := aValores[nI][1]
			&(cAliasTab)->(FVH_SECAO)  := aValores[nI][2]
			&(cAliasTab)->( MsUnLock() )
		EndIf
	Next nI	
	&(cAliasTab)->( RestArea( aAreaTab ) )
Return Nil

/*/{Protheus.doc} LoadFVK
Função para popular a tabela de Seção X Situação, 
referente as situações do documento hábil (SIAFI)

@author Pedro Alencar
@since 03/11/2014	
@version P11.80
/*/
Static Function LoadFVK()
	Local cChave := ""
	Local nI := 0
	Local aAreaTab := {}
	Local aValores := {}
	Local cFilTab := ""
	Local cAliastab := "FVK"
	Local nTamSec := TamSX3("FVK_SECAO")[1]
	Local nTamSit := TamSX3("FVK_SITUAC")[1]
	
	//Estrutura:    { Seção   , Situação }
	AAdd( aValores, { "000002", "DSP001" } )
	AAdd( aValores, { "000002", "DSP011" } )
	AAdd( aValores, { "000002", "DSP101" } )
	AAdd( aValores, { "000002", "DSP201" } )
	AAdd( aValores, { "000002", "DSP206" } )
	AAdd( aValores, { "000002", "DSP100" } )
	AAdd( aValores, { "000002", "DSP900" } )
	AAdd( aValores, { "000002", "DSP215" } )
	AAdd( aValores, { "000006", "DDF002" } )
	AAdd( aValores, { "000006", "DDR001" } )
	AAdd( aValores, { "000006", "DOB001" } )
	AAdd( aValores, { "000006", "DGP001" } )
	AAdd( aValores, { "000006", "DDF001" } )
	
	cFilTab := FWxFilial( cAliasTab )
	aAreaTab := &(cAliasTab)->( GetArea() )
	&(cAliasTab)->( dbSetOrder( 1 ) )
	For nI := 1 To Len( aValores )
		cChave := cFilTab + PadR( aValores[nI][1], nTamSec ) + PadR( aValores[nI][2], nTamSit ) 
		If &(cAliasTab)->( !MsSeek( cChave ) )
			RecLock( cAliasTab, .T. )
			&(cAliasTab)->(FVK_FILIAL) := cFilTab
			&(cAliasTab)->(FVK_SECAO)  := aValores[nI][1]
			&(cAliasTab)->(FVK_SITUAC) := aValores[nI][2]
			&(cAliasTab)->( MsUnLock() )
		EndIf
	Next nI	
	&(cAliasTab)->( RestArea( aAreaTab ) )
Return Nil

/*/{Protheus.doc} LoadFV3
Função para popular a tabela de cabeçalho da associação 
Tipo Doc. X Seção X Situação X Campos, referente as 
situações do documento hábil (SIAFI)

@author Pedro Alencar
@since 03/11/2014	
@version P11.80
/*/
Static Function LoadFV3()
	Local cChave := ""
	Local nI := 0
	Local aAreaTab := {}
	Local aValores := {}
	Local cFilTab := ""
	Local cAliastab := "FV3"
	Local nTamDoc := TamSX3("FV3_TIPODC")[1]
	Local nTamSec := TamSX3("FV3_SECAO")[1]
	Local nTamSit := TamSX3("FV3_SITUAC")[1]
	
	//Estrutura: {Tp. Doc., Seção   , Situação }
	AAdd( aValores, { "NP", "000002", "DSP201" } )
	AAdd( aValores, { "NP", "000002", "DSP101" } )
	AAdd( aValores, { "NP", "000002", "DSP206" } )
	AAdd( aValores, { "NP", "000002", "DSP100" } )
	AAdd( aValores, { "NP", "000002", "DSP900" } )
	AAdd( aValores, { "NP", "000002", "DSP215" } )
	AAdd( aValores, { "NP", "000002", "DSP011" } )
	AAdd( aValores, { "NP", "000006", "DDR001" } )
	AAdd( aValores, { "NP", "000006", "DDF002" } )
	AAdd( aValores, { "NP", "000006", "DOB001" } )	
	AAdd( aValores, { "PC", "000002", "DSP001" } )
	AAdd( aValores, { "PC", "000002", "DSP900" } )
	AAdd( aValores, { "PC", "000006", "DDF002" } )
	AAdd( aValores, { "PC", "000006", "DOB001" } )
	AAdd( aValores, { "PC", "000006", "DGP001" } )
	AAdd( aValores, { "PC", "000006", "DDF001" } )	
	AAdd( aValores, { "RB", "000002", "DSP001" } )
	AAdd( aValores, { "RB", "000002", "DSP900" } )	
	AAdd( aValores, { "RP", "000002", "DSP101" } )
	AAdd( aValores, { "RP", "000002", "DSP206" } )
	AAdd( aValores, { "RP", "000002", "DSP201" } )
	AAdd( aValores, { "RP", "000002", "DSP100" } )
	AAdd( aValores, { "RP", "000002", "DSP900" } )
	AAdd( aValores, { "RP", "000002", "DSP011" } )
	AAdd( aValores, { "RP", "000002", "DSP215" } )	
	AAdd( aValores, { "RP", "000006", "DDF001" } )
	AAdd( aValores, { "RP", "000006", "DDF002" } )
	AAdd( aValores, { "RP", "000006", "DGP001" } )
	AAdd( aValores, { "RP", "000006", "DOB001" } )
	AAdd( aValores, { "RP", "000006", "DDR001" } )
	
	cFilTab := FWxFilial( cAliasTab )
	aAreaTab := &(cAliasTab)->( GetArea() )
	&(cAliasTab)->( dbSetOrder( 1 ) )
	For nI := 1 To Len( aValores )
		cChave := cFilTab + PadR( aValores[nI][1], nTamDoc ) + PadR( aValores[nI][2], nTamSec ) + PadR( aValores[nI][3], nTamSit ) 
		If &(cAliasTab)->( !MsSeek( cChave ) )
			RecLock( cAliasTab, .T. )
			&(cAliasTab)->(FV3_FILIAL) := cFilTab
			&(cAliasTab)->(FV3_TIPODC) := aValores[nI][1]
			&(cAliasTab)->(FV3_SECAO)  := aValores[nI][2]
			&(cAliasTab)->(FV3_SITUAC) := aValores[nI][3]
			&(cAliasTab)->( MsUnLock() )
		EndIf
	Next nI	
	&(cAliasTab)->( RestArea( aAreaTab ) )
Return Nil

/*/{Protheus.doc} LoadFV4
Função para popular a tabela de campos da associação 
Tipo Doc. X Seção X Situação X Campos, referente as 
situações do documento hábil (SIAFI)

@author Pedro Alencar
@since 03/11/2014	
@version P11.80
/*/
Static Function LoadFV4()
	Local cChave := ""
	Local nI := 0
	Local aAreaTab := {}
	Local aValores := {}
	Local cFilTab := ""
	Local cAliastab := "FV4"
	Local nTamDoc := TamSX3("FV4_TIPODC")[1]
	Local nTamSec := TamSX3("FV4_SECAO")[1]
	Local nTamSit := TamSX3("FV4_SITUAC")[1]
	Local nTamID := TamSX3("FV4_IDCAMP")[1]
	
	//Estrutura: {Tp. Doc., Seção   , Situação, Código Campo, Descrição do Campo, Tam., Tp. Campo, Picture    , Obrigat.  , TagXML      , Ativo? }
	AAdd( aValores, { "NP", "000002", "DSP201", "0000000001", OemToAnsi(STR0020), 14  , TIPO_CHAR, ""         , "1"       , "txtInscrA" ,  "1" } ) //"Inscrição Genérica ou 999"
	AAdd( aValores, { "NP", "000002", "DSP201", "0000000002", OemToAnsi(STR0021), 6   , TIPO_CHAR, "99999-9"  , "1"       , "txtInscrB" ,  "1" } ) //"Código de Recolhimento GRU"	
	AAdd( aValores, { "NP", "000002", "DSP101", "0000000001", OemToAnsi(STR0021), 6   , TIPO_CHAR, "99999-9"  , "1"       , "txtInscrA" ,  "1" } ) //"Código de Recolhimento GRU"
	AAdd( aValores, { "NP", "000002", "DSP101", "0000000002", OemToAnsi(STR0022), 9   , TIPO_CHAR, "9.9.9.9.9.99.99", "1" , "txtInscrB" ,  "1" } ) //"Estoque"
	AAdd( aValores, { "NP", "000002", "DSP206", "0000000001", OemToAnsi(STR0020), 14  , TIPO_CHAR, ""         , "1"       , "txtInscrA" ,  "1" } ) //"Inscrição Genérica ou 999"
	AAdd( aValores, { "NP", "000002", "DSP206", "0000000002", OemToAnsi(STR0021), 6   , TIPO_CHAR, "99999-9"  , "1"       , "txtInscrB" ,  "1" } ) //"Código de Recolhimento GRU"
	AAdd( aValores, { "NP", "000002", "DSP206", "0000000003", OemToAnsi(STR0023), 9   , TIPO_CHAR, "9.9.9.9.9.99.99", "1" , "txtInscrC" ,  "1" } ) //"Bens Imóveis"
	AAdd( aValores, { "NP", "000002", "DSP100", "0000000001", OemToAnsi(STR0021), 6   , TIPO_CHAR, "99999-9"  , "1"       , "txtInscrA" ,  "1" } ) //"Código de Recolhimento GRU"
	AAdd( aValores, { "NP", "000002", "DSP900", "0000000001", OemToAnsi(STR0021), 6   , TIPO_CHAR, "99999-9"  , "1"       , "txtInscrA" ,  "1" } ) //"Código de Recolhimento GRU"
	AAdd( aValores, { "NP", "000002", "DSP215", "0000000001", OemToAnsi(STR0021), 6   , TIPO_CHAR, "99999-9"  , "1"       , "txtInscrA" ,  "1" } ) //"Código de Recolhimento GRU"
	AAdd( aValores, { "NP", "000002", "DSP215", "0000000002", OemToAnsi(STR0024), 9   , TIPO_CHAR, "9.9.9.9.9.99.99", "1" , "txtInscrB" ,  "1" } ) //"Bem Intangível"	
	AAdd( aValores, { "NP", "000002", "DSP011", "0000000001", OemToAnsi(STR0021), 6   , TIPO_CHAR, "99999-9"  , "1"       , "txtInscrA" ,  "1" } ) //"Código de Recolhimento GRU"	
	AAdd( aValores, { "NP", "000006", "DDR001", "0000000001", OemToAnsi(STR0025), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrA" ,  "1" } ) //"Código do Município"
	AAdd( aValores, { "NP", "000006", "DDR001", "0000000002", OemToAnsi(STR0026), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrB" ,  "1" } ) //"Código da Receita"
	AAdd( aValores, { "NP", "000006", "DDF002", "0000000001", OemToAnsi(STR0027), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrA" ,  "1" } ) //"Código da DARF"
	AAdd( aValores, { "NP", "000006", "DOB001", "0000000001", OemToAnsi(STR0028), 14  , TIPO_CHAR, "99999999999999", "1"  , "txtInscrA" ,  "1" } ) //"Fonte de Recurso"
	AAdd( aValores, { "NP", "000006", "DGP001", "0000000001", OemToAnsi(STR0029), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrA" ,  "1" } ) //"Código de Pagamento GPS"
	AAdd( aValores, { "NP", "000006", "DDF001", "0000000001", OemToAnsi(STR0027), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrA" ,  "1" } ) //"Código da DARF"	
	AAdd( aValores, { "PC", "000002", "DSP001", "0000000001", OemToAnsi(STR0021), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrA" ,  "1" } ) //"Código de Recolhimento GRU"
	AAdd( aValores, { "PC", "000002", "DSP900", "0000000001", OemToAnsi(STR0021), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrA" ,  "1" } ) //"Código de Recolhimento GRU"
	AAdd( aValores, { "PC", "000006", "DDF002", "0000000001", OemToAnsi(STR0027), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrA" ,  "1" } ) //"Código da DARF"
	AAdd( aValores, { "PC", "000006", "DDR001", "0000000001", OemToAnsi(STR0025), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrA" ,  "1" } ) //"Código do Município"
	AAdd( aValores, { "PC", "000006", "DDR001", "0000000002", OemToAnsi(STR0026), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrB" ,  "1" } ) //"Código da Receita"
	AAdd( aValores, { "PC", "000006", "DOB001", "0000000001", OemToAnsi(STR0028), 14  , TIPO_CHAR, "99999999999999", "1"  , "txtInscrA" ,  "1" } ) //"Fonte de Recurso"
	AAdd( aValores, { "PC", "000006", "DGP001", "0000000001", OemToAnsi(STR0029), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrA" ,  "1" } ) //"Código de Pagamento GPS"
	AAdd( aValores, { "PC", "000006", "DDF001", "0000000001", OemToAnsi(STR0027), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrA" ,  "1" } ) //"Código da DARF"
	AAdd( aValores, { "RB", "000002", "DSP001", "0000000001", OemToAnsi(STR0021), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrA" ,  "1" } ) //"Código de Recolhimento GRU"
	AAdd( aValores, { "RB", "000002", "DSP900", "0000000001", OemToAnsi(STR0021), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrA" ,  "1" } ) //"Código de Recolhimento GRU"	
	AAdd( aValores, { "RP", "000002", "DSP101", "0000000001", OemToAnsi(STR0021), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrA" ,  "1" } ) //"Código de Recolhimento GRU"
	AAdd( aValores, { "RP", "000002", "DSP101", "0000000002", OemToAnsi(STR0022), 9   , TIPO_CHAR, "9.9.9.9.9.99.99", "1" , "txtInscrB" ,  "1" } ) //"Estoque"
	AAdd( aValores, { "RP", "000002", "DSP206", "0000000001", OemToAnsi(STR0020), 14  , TIPO_CHAR, ""         , "1"       , "txtInscrA" ,  "1" } ) //"Inscrição Genérica ou 999"
	AAdd( aValores, { "RP", "000002", "DSP206", "0000000002", OemToAnsi(STR0021), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrB" ,  "1" } ) //"Código de Recolhimento GRU"
	AAdd( aValores, { "RP", "000002", "DSP206", "0000000003", OemToAnsi(STR0023), 9   , TIPO_CHAR, "9.9.9.9.9.99.99", "1" , "txtInscrC" ,  "1" } ) //"Bens Imóveis"	
	AAdd( aValores, { "RP", "000002", "DSP201", "0000000001", OemToAnsi(STR0020), 14  , TIPO_CHAR, ""         , "1"       , "txtInscrA" ,  "1" } ) //"Inscrição Genérica ou 999"
	AAdd( aValores, { "RP", "000002", "DSP201", "0000000002", OemToAnsi(STR0021), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrB" ,  "1" } ) //"Código de Recolhimento GRU"	
	AAdd( aValores, { "RP", "000002", "DSP100", "0000000001", OemToAnsi(STR0021), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrA" ,  "1" } ) //"Código de Recolhimento GRU"
	AAdd( aValores, { "RP", "000002", "DSP900", "0000000001", OemToAnsi(STR0021), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrA" ,  "1" } ) //"Código de Recolhimento GRU"
	AAdd( aValores, { "RP", "000002", "DSP011", "0000000001", OemToAnsi(STR0021), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrA" ,  "1" } ) //"Código de Recolhimento GRU"
	AAdd( aValores, { "RP", "000002", "DSP215", "0000000001", OemToAnsi(STR0021), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrA" ,  "1" } ) //"Código de Recolhimento GRU"	
	AAdd( aValores, { "RP", "000002", "DSP215", "0000000002", OemToAnsi(STR0024), 9   , TIPO_CHAR, "9.9.9.9.9.99.99", "1" , "txtInscrB" ,  "1" } ) //"Bem Intangível"
	AAdd( aValores, { "RP", "000006", "DDF001", "0000000001", OemToAnsi(STR0027), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrA" ,  "1" } ) //"Código da DARF"
	AAdd( aValores, { "RP", "000006", "DDF002", "0000000001", OemToAnsi(STR0027), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrA" ,  "1" } ) //"Código da DARF"
	AAdd( aValores, { "RP", "000006", "DGP001", "0000000001", OemToAnsi(STR0029), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrA" ,  "1" } ) //"Código de Pagamento GPS"	
	AAdd( aValores, { "RP", "000006", "DOB001", "0000000001", OemToAnsi(STR0028), 14  , TIPO_CHAR, "99999999999999", "1"  , "txtInscrA" ,  "1" } ) //"Fonte de Recurso"
	AAdd( aValores, { "RP", "000006", "DDR001", "0000000001", OemToAnsi(STR0025), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrA" ,  "1" } ) //"Código do Município"
	AAdd( aValores, { "RP", "000006", "DDR001", "0000000002", OemToAnsi(STR0026), 4   , TIPO_CHAR, "9999"     , "1"       , "txtInscrB" ,  "1" } ) //"Código da Receita"
	
	cFilTab := FWxFilial( cAliasTab )
	aAreaTab := &(cAliasTab)->( GetArea() )
	&(cAliasTab)->( dbSetOrder( 1 ) )
	For nI := 1 To Len( aValores )
		cChave := cFilTab + PadR( aValores[nI][1], nTamDoc ) + PadR( aValores[nI][2], nTamSec ) + PadR( aValores[nI][3], nTamSit ) + PadR( aValores[nI][4], nTamID )
		If &(cAliasTab)->( !MsSeek( cChave ) )
			RecLock( cAliasTab, .T. )
			&(cAliasTab)->(FV4_FILIAL) := cFilTab
			&(cAliasTab)->(FV4_TIPODC) := aValores[nI][1]
			&(cAliasTab)->(FV4_SECAO)  := aValores[nI][2]
			&(cAliasTab)->(FV4_SITUAC) := aValores[nI][3]
			&(cAliasTab)->(FV4_IDCAMP) := aValores[nI][4]
			&(cAliasTab)->(FV4_DSCAMP) := aValores[nI][5]
			&(cAliasTab)->(FV4_TAMCAM) := aValores[nI][6]
			&(cAliasTab)->(FV4_TPCAMP) := aValores[nI][7]
			&(cAliasTab)->(FV4_PICCAM) := aValores[nI][8]
			&(cAliasTab)->(FV4_OBGCAM) := aValores[nI][9]
			&(cAliasTab)->(FV4_TAGXML) := aValores[nI][10]
			&(cAliasTab)->(FV4_STATUS) := aValores[nI][11]
			&(cAliasTab)->( MsUnLock() )
		EndIf
	Next nI	
	&(cAliasTab)->( RestArea( aAreaTab ) )
Return Nil

/*/{Protheus.doc} FiltraFVJ
Função para montar o filtro da consulta padrão de situação 

@return cRet, String com a expressão que será considerada no filtro    

@author Pedro Alencar	
@since 03/11/2014	
@version P11.80
/*/
Function FiltraFVJ()
	Local aAreaFVK := FVK->( GetArea() )		
	Local lFV3 := ValType(M->FV3_SECAO) <> "U"
	Local cSec := ""
	Local cFilFVK := FWxFilial("FVK")
	Local cRet := ""
	
	//Se for a consulta padrão de situações do cadastro de campos x situações 
	If lFV3		 
		cSec := M->FV3_SECAO				
	Else
		//Limpa a variável estática para não filtrar nada
		__cSituac := ""
	Endif
	
	If !Empty( cSec )
		//Se for a mesma seção utilizada na última consulta, filtra com base nas situações que já estão no vetor estático 
		If cSec <> __cSecAnt  						
			//Se for uma seção diferente, lê a tabela novamente para pegar as situações a serem filtradas
			__cSituac := ""
			FVK->( dbSetOrder( 1 ) ) //Filial + Seção + Situação
			If FVK->( msSeek( cFilFVK + cSec ) )
				While FVK->( !EOF() ) .AND. FVK->FVK_FILIAL == cFilFVK .AND. FVK->FVK_SECAO == cSec
					__cSituac += Iif( Empty(__cSituac), FVK->FVK_SITUAC, "|" + FVK->FVK_SITUAC )
					FVK->( dbSkip() )
				EndDo
			Endif
			FVK->( RestArea( aAreaFVK ) )
			__cSecAnt := cSec		
		Endif
	Endif
	
	cRet:= Iif( Empty(__cSituac), "", "FVJ->FVJ_ID $ '" + __cSituac + "'" )
Return cRet