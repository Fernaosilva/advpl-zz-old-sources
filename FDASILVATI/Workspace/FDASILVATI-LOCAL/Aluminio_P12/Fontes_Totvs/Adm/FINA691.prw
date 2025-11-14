#INCLUDE "PROTHEUS.CH"
#include "APWIZARD.CH"
#INCLUDE "FINA691.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} FINA691
Wizard de Configurações de parâmetros da solução de Viagens 
Protheus/Reserve

@author Pedro Alencar	
@since 01/11/2013	
@version 11.90
/*/
//-------------------------------------------------------------------
Function FINA691()
	WizCfgParam()
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} WizCfgParam
Função que monta as etapas doWizard de Configurações  

@author Pedro Alencar	
@since 01/11/2013	
@version 11.90
/*/
//-------------------------------------------------------------------
Static Function WizCfgParam()
	Local oWizard
	Local aCposGRL[7]  
	Local aCposFAT[4]
	Local aCposPREST[12]
	Local aCposADT[11]
	Local aCposCTT[4]
	Local aCposCONF[5]
	
	//Carrega os vetores com os valores dos parâmetros
	LoadGRL(@aCposGRL)
	LoadFAT(@aCposFAT)
	LoadPREST(@aCposPREST)
	LoadADT(@aCposADT)
	LoadCTT(@aCposCTT)
	LoadCONF(@aCposCONF)
	
	//Painel 1 - Tela inicial do Wizard
	/*STRs: "Solução de Viagens Protheus/Reserve", "Configuração de parâmetros", "Wizard de Configuração Protheus/Reserve",  
	        "Esta rotina irá configurar os parâmetros da solução de viagens Protheus/Reserve. Todos os valores aqui 
	         definidos serão salvos na tabela de parâmetros (SX6)" */
	oWizard := APWizard():New(OemToAnsi(STR0001),OemToAnsi(STR0002),OemToAnsi(STR0003),OemToAnsi(STR0003),{||.T.},{||.T.},.F.)
	//Painel 2 - Parâmetros Gerais
	/*STRs: "Gerais", "Configuração de parâmetros gerais da solução Protheus/Reserve" */
	oWizard:NewPanel(OemToAnsi(STR0005),OemToAnsi(STR0006),{||.T.},{||.T.},{||.T.},.T.,{||MontaGRL(oWizard,aCposGRL)})
	//Painel 3 - Parâmetros de Faturamento
	/*STRs: "Faturamento", "Configuração de parâmetros de Faturamento da solução Protheus/Reserve" */
	oWizard:NewPanel(OemToAnsi(STR0007),OemToAnsi(STR0008),{||.T.},{||.T.},{||.T.},.T.,{||MontaFAT(oWizard,aCposFAT)})
	//Painel 4 - Parâmetros de Prestação de Contas
	/*STRs: "Prestação de Contas", "Configuração de parâmetros de Prestação de Contas da solução Protheus/Reserve" */
	oWizard:NewPanel(OemToAnsi(STR0009),OemToAnsi(STR0010),{||.T.},{||.T.},{||.T.},.T.,{||MontaPREST(oWizard,aCposPREST)})
	//Painel 5 - Adiantamento
	/*STRs: "Adiantamento", "Configuração de parâmetros de Adiantamento da solução Protheus/Reserve" */
	oWizard:NewPanel(OemToAnsi(STR0011),OemToAnsi(STR0012),{||.T.},{||.T.},{||.T.},.T.,{||MontaADT(oWizard,aCposADT)})
	//Painel 6 - Cadastros Gerais
	/*STRs: "Cadastros Gerais", "Configuração de parâmetros de Cadastros Gerais da solução Protheus/Reserve" */
	oWizard:NewPanel(OemToAnsi(STR0013),OemToAnsi(STR0014),{||.T.},{||.T.},{||.T.},.T.,{||MontaCTT(oWizard,aCposCTT)})
	//Painel 7 - Conferência de Serviços
	/*STRs: "Conferência de Serviços", "Configuração de parâmetros de Conferência de Serviços da solução Protheus/Reserve" */
	oWizard:NewPanel(OemToAnsi(STR0015),OemToAnsi(STR0016),{||.T.},{||.T.},;
	                    {||FN691Grava(aCposGRL,aCposFAT,aCposPREST,aCposADT,aCposCTT,aCposCONF)},.T.,;
	                    {||MontaCONF(oWizard,aCposCONF)})
	
	oWizard:Activate( .T.,{||.T.},{||.T.},{||.T.})	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadGRL
Função que carrega os valores dos Parâmetros Gerais, em um vetor   

@author Pedro Alencar	
@since 01/11/2013	
@version 11.90
@param aCposGRL, Vetor passado por referência
/*/
//-------------------------------------------------------------------
Static Function LoadGRL(aCposGRL)
	aCposGRL[1] := SuperGetMV("MV_RESAVIS",,Space(250)) //Aviso por e-mail
	aCposGRL[2] := SuperGetMV("MV_RESGRAC",,Space(250)) //Grupo de Acesso Padrão
	aCposGRL[3] := cValToChar(SuperGetMV("MV_RESDIAS",,Space(250))) //Dias Retrocedência
	aCposGRL[4] := SuperGetMV("MV_RESCAD",,Space(250)) //Exportação protheus/reserve
	aCposGRL[5] := SuperGetMV("MV_RESGVIA",,Space(250)) //Usuário do Depto. de Viagens
	aCposGRL[6] := SuperGetMV("MV_RESAPRO",,Space(250)) //Aprovador Padrão	
	aCposGRL[7] := SuperGetMV("MV_RESAPRT",,Space(250)) //Permite que participante seja aprovador dele mesmo.
	
Return Nil 

//--------------------------------------------------------------------
/*/{Protheus.doc} MontaGRL
Função que monta, no Wizard, os campos dos parâmetros Gerais

@author Pedro Alencar	
@since 01/11/2013	
@version 11.90
@param oWizard, Objeto Wizard
@param aCposGRL, Vetor com os parâmetros
/*/
//--------------------------------------------------------------------
Static Function MontaGRL(oWizard,aCposGRL)
	Local oPanel	:= oWizard:oMPanel[oWizard:nPanel]   
	Local oGet1, oGet2, oGet3, oGet4, oGet5
	Local oCombo
	
	//STR0017: "Avisos por E-mail", STR0018: "Sim", STR0019: "Não"
	TSay():New(010,028,{||OemToAnsi(STR0017)},oPanel,,,,,,.T.)
	oCombo := TComboBox():New(008,075,{|u|If(PCount()>0,aCposGRL[1]:=u,aCposGRL[1])},;
	                  {"1="+OemToAnsi(STR0018),"2="+OemToAnsi(STR0019)},,,oPanel,,,,,,.T.)
	oCombo:bHelp := {||Help(,,"MV_RESAVIS",,FIN691Help("MV_RESAVIS"), 1, 0 )}
	
	//STR0020: "Grupo de Acesso padrão"
	TSay():New(010,145,{||OemToAnsi(STR0020)},oPanel,,,,,,.T.)
	oGet1 := TGet():New(008,210,{|u|If(PCount()>0,aCposGRL[2]:=u,aCposGRL[2]+Space(250-Len(aCposGRL[2])))},oPanel,50,;
	                       ,,,,,,,,.T.,,,,,,,,.F.,,"aCposGRL[2]")
	oGet1:bHelp := {||Help(,,"MV_RESGRAC",,FIN691Help("MV_RESGRAC"), 1, 0 )}
	
	//STR0021: "Dias Retrocedência"
	TSay():New(030,028,{||OemToAnsi(STR0021)},oPanel,,,,,,.T.)
	oGet2 := TGet():New(028,80,{|u|If(PCount()>0,aCposGRL[3]:=u,aCposGRL[3]+Space(250-Len(aCposGRL[3])))},oPanel,30,;
	                      ,"999999",,,,,,,.T.,,,,,,,,.F.,,"aCposGRL[3]")
	oGet2:bHelp := {||Help(,,"MV_RESDIAS",,FIN691Help("MV_RESDIAS"), 1, 0 )}
	
	//STR0022: "Exportações Protheus/Reserve"
	TSay():New(030,145,{||OemToAnsi(STR0022)},oPanel,,,,,,.T.)
	oGet3 := TGet():New(028,230,{|u|If(PCount()>0,aCposGRL[4]:=u,aCposGRL[4]+Space(250-Len(aCposGRL[4])))},oPanel,30,;
	                       ,,,,,,,,.T.,,,,,,,,.F.,,"aCposGRL[4]")
	oGet3:bHelp := {||Help(,,"MV_RESCAD",,FIN691Help("MV_RESCAD"), 1, 0 )}
	
	//STR0063: "Aprovador Padrão"
	TSay():New(050,028,{||OemToAnsi(STR0063)},oPanel,,,,,,.T.)
	oGet4 := TGet():New(048,080,{|u|If(PCount()>0,aCposGRL[6]:=u,aCposGRL[6]+Space(250-Len(aCposGRL[6])))},oPanel,50,;
	             ,,{||Vazio(aCposGRL[6]) .OR. ExistCPO("RD0",AllTrim(aCposGRL[6]))},,,,,,.T.,,,,,,,,.F.,;
	             "RD0","aCposGRL[6]",,,,.T.,.F.)
	oGet4:bHelp := {||Help(,,"MV_RESAPRO",,FIN691Help("MV_RESAPRO"), 1, 0 )}
	
	//Permite que participante seja aprovador dele mesmo.
	TSay():New(050,145,{||OemToAnsi('Participante como aprovador')},oPanel,,,,,,.T.)
	oCombo1 := TComboBox():New(050,225,{|u|If(PCount()>0,aCposGRL[7]:=u,aCposGRL[7])},;
	                  {"1=Sim","2=Não"},40,,oPanel,,,,,,.T.)
	oCombo1:bHelp := {||Help(,,"MV_RESAPRT",,FIN691Help("MV_RESAPRT"), 1, 0 )}
	
	
	/*STR0023: "Códigos dos usuários do Depto. de Viagem com acesso as informações de todas as viagens,"
	  STR0024: "separados por ; (ID do usuário Protheus)" */
	TSay():New(070,028,{||OemToAnsi(STR0023)+CRLF+OemToAnsi(STR0024)},oPanel,,,,,,.T.,,,,50)
	oGet5 := TGet():New(090,028,{|u|If(PCount()>0,aCposGRL[5]:=u,aCposGRL[5]+Space(250-Len(aCposGRL[5])))},oPanel,230,;	
	                       ,,,,,,,,.T.,,,,,,,,.F.,,"aCposGRL[5]")
    oGet5:bHelp := {||Help(,,"MV_RESGVIA",,FIN691Help("MV_RESGVIA"), 1, 0 )}
Return Nil

//--------------------------------------------------------------------
/*/{Protheus.doc} LoadFAT
Função que carrega os valores dos Parâmetros de Faturamento, em um vetor   

@author Pedro Alencar	
@since 01/11/2013	
@version 11.90
@param aCposFAT, Vetor passado por referência
/*/
//--------------------------------------------------------------------
Static Function LoadFAT(aCposFAT)
	aCposFAT[1] := SuperGetMV("MV_RESPROD",,Space(250)) //Código do Produto
	aCposFAT[2] := SuperGetMV("MV_RESCPGT",,Space(250)) //Condição de pagamento
	aCposFAT[3] := SuperGetMV("MV_RESTES1",,Space(250)) //TES 1
	aCposFAT[4] := SuperGetMV("MV_RESTES2",,Space(250)) //TES 2
Return Nil 

//--------------------------------------------------------------------
/*/{Protheus.doc} MontaFAT
Função que monta, no Wizard, os campos dos parâmetros de Faturamento

@author Pedro Alencar	
@since 01/11/2013	
@version 11.90
@param oWizard, Objeto Wizard
@param aCposFAT, Vetor com os parâmetros
/*/
//--------------------------------------------------------------------
Static Function MontaFAT(oWizard,aCposFAT)
	Local oPanel := oWizard:oMPanel[oWizard:nPanel]   
	Local oGet1, oGet2, oGet3, oGet4
	
	//STR0025: "Código do Produto"
	TSay():New(010,028,{||OemToAnsi(STR0025)},oPanel,,,,,,.T.)
	oGet1 := TGet():New(008,095,{|u|If(PCount()>0,aCposFAT[1]:=u,aCposFAT[1]+Space(250-Len(aCposFAT[1])))},oPanel,50,;
	             ,,{||Vazio(aCposFAT[1]) .OR. ExistCPO("SB1",AllTrim(aCposFAT[1]))},,,,,,.T.,,,,,,,,.F.,;
	             "SB1","aCposFAT[1]",,,,.T.,.F.)
	oGet1:bHelp := {||Help(,,"MV_RESPROD",,FIN691Help("MV_RESPROD"), 1, 0 )}
	
	//STR0026: "Condição de Pagamento"
	TSay():New(030,028,{||OemToAnsi(STR0026)},oPanel,,,,,,.T.,)
	oGet2 := TGet():New(028,095,{|u|If(PCount()>0,aCposFAT[2]:=u,aCposFAT[2]+Space(250-Len(aCposFAT[2])))},oPanel,50,;
	             ,,{||Vazio(aCposFAT[2]) .OR. ExistCPO("SE4",AllTrim(aCposFAT[2]))},,,,,,.T.,,,,,,,,.F.,;
	             "SE4","aCposFAT[2]",,,,.T.,.F.)
	oGet2:bHelp := {||Help(,,"MV_RESCPGT",,FIN691Help("MV_RESCPGT"), 1, 0 )}
	
	//STR0027: "Tipo de Entrada e Saída"
	TSay():New(050,028,{||OemToAnsi(STR0027)+" 1"},oPanel,,,,,,.T.)
	oGet3 := TGet():New(048,095,{|u|If(PCount()>0,aCposFAT[3]:=u,aCposFAT[3]+Space(250-Len(aCposFAT[3])))},oPanel,50,;
	             ,,{||Vazio(aCposFAT[3]) .OR. ExistCPO("SF4",AllTrim(aCposFAT[3]))},,,,,,.T.,,,,,,,,.F.,;
	             "SF4","aCposFAT[3]",,,,.T.,.F.)
	oGet3:bHelp := {||Help(,,"MV_RESTES1",,FIN691Help("MV_RESTES1"), 1, 0 )}
	
	TSay():New(070,028,{||OemToAnsi(STR0027)+" 2"},oPanel,,,,,,.T.)
	oGet4 := TGet():New(068,095,{|u|If(PCount()>0,aCposFAT[4]:=u,aCposFAT[4]+Space(250-Len(aCposFAT[4])))},oPanel,50,;
	             ,,{||Vazio(aCposFAT[4]) .OR. ExistCPO("SF4",AllTrim(aCposFAT[4]))},,,,,,.T.,,,,,,,,.F.,;
	             "SF4","aCposFAT[4]",,,,.T.,.F.)
	oGet4:bHelp := {||Help(,,"MV_RESTES2",,FIN691Help("MV_RESTES2"), 1, 0 )}
Return

//--------------------------------------------------------------------
/*/{Protheus.doc} LoadPREST
Função que carrega os valores dos Parâmetros de Prestação de Contas, 
em um vetor   

@author Pedro Alencar	
@since 01/11/2013	
@version 11.90
@param aCposPREST, Vetor passado por referência
/*/
//--------------------------------------------------------------------
Static Function LoadPREST(aCposPREST)
	Local aAuxCli := {}
	Local cAuxCli := ""
	
	aCposPREST[1] := SuperGetMV("MV_RESPFCR",,Space(250)) //Prefixo Titulos a Recebr 
	aCposPREST[2] := SuperGetMV("MV_RESPFCP",,Space(250)) //Prefixo Titulos a Pagar
	aCposPREST[3] := SuperGetMV("MV_RESTPPR",,Space(250)) //Tipo Titulos a Receber 
	aCposPREST[4] := SuperGetMV("MV_RESTPPC",,Space(250)) //Tipo Titulos a Pagar	
	aCposPREST[5] := SuperGetMV("MV_RESNTCR",,Space(250)) //Natureza Titulos a Receber
	aCposPREST[6] := SuperGetMV("MV_RESNTCP",,Space(250)) //Natureza Titulos a Pagar	
	aCposPREST[7] := SuperGetMV("MV_RESNABR",,Space(250)) //Natureza Abono a Receber
	aCposPREST[8] := SuperGetMV("MV_RESNABP",,Space(250)) //Natureza Abono a Pagar
	aCposPREST[9] := SuperGetMV("MV_RESPABN",,Space(250)) //Prefixo Titulos de Abono
	aCposPREST[10] := cValToChar(SuperGetMV("MV_RESDATR",,Space(250))) //Dias de Atraso
	
	//Divide o parâmetro de Cliente|Loja padrão em duas posições do vetor, para dividir em duas Gets
	cAuxCli := SuperGetMV("MV_RESCLIP",,Space(250))	
	aAuxCli := StrToKArr(cAuxCli,"|")
	aCposPREST[11] := aAuxCli[1]
	If Len(aAuxCli) > 1
		aCposPREST[12] := aAuxCli[2]
	Else
		aCposPREST[12] := Space(250)
	EndIf	
Return Nil 

//--------------------------------------------------------------------
/*/{Protheus.doc} MontaPREST
Função que monta, no Wizard, os campos dos parâmetros de 
Prestação de Contas    

@author Pedro Alencar	
@since 01/11/2013	
@version 11.90
@param oWizard, Objeto Wizard
@param aCposPREST, Vetor com os parâmetros
/*/
//--------------------------------------------------------------------
Static Function MontaPREST(oWizard,aCposPREST)
	Local oPanel := oWizard:oMPanel[oWizard:nPanel]   
	Local oGet1, oGet2, oGet3, oGet4, oGet5, oGet6, oGet7 
	
	//STR0028: "Prefixo de Títulos a Receber"
	TSay():New(010,018,{||OemToAnsi(STR0028)},oPanel,,,,,,.T.)
	oGet1 := TGet():New(008,100,{|u|If(PCount()>0,aCposPREST[1]:=u,aCposPREST[1]+Space(250-Len(aCposPREST[1])))},oPanel,50,;
	             ,,,,,,,,.T.,,,,,,,,.F.,,"aCposPREST[1]")
    oGet1:bHelp := {||Help(,,"MV_RESPFCR",,Fin691Help("MV_RESPFCR"), 1, 0 )}
	
	//STR0029: "Prefixo de Títulos a Pagar"
	TSay():New(010,155,{||OemToAnsi(STR0029)},oPanel,,,,,,.T.)
	oGet2 := TGet():New(008,230,{|u|If(PCount()>0,aCposPREST[2]:=u,aCposPREST[2]+Space(250-Len(aCposPREST[2])))},oPanel,50,;
	             ,,,,,,,,.T.,,,,,,,,.F.,,"aCposPREST[2]")
	oGet2:bHelp := {||Help(,,"MV_RESPFCP",,FIN691Help("MV_RESPFCP"), 1, 0 )}
	
	//STR0033: "Tipo de Títulos a Receber"
	TSay():New(030,018,{||OemToAnsi(STR0033)},oPanel,,,,,,.T.)
	oGet3 := TGet():New(028,100,{|u|If(PCount()>0,aCposPREST[3]:=u,aCposPREST[3]+Space(250-Len(aCposPREST[3])))},oPanel,50,;
	             ,,{||Vazio(aCposPREST[3]) .OR. ExistCPO("SX5","05"+AllTrim(aCposPREST[3]))},,,,,,.T.,,,,,,,,.F.,;
	             "05","aCposPREST[3]",,,,.T.,.F.)
	oGet3:bHelp := {||Help(,,"MV_RESTPPR",,FIN691Help("MV_RESTPPR"), 1, 0 )}
	
	//STR0059: "Tipo de Títulos a Pagar"
	TSay():New(030,155,{||OemToAnsi(STR0059)},oPanel,,,,,,.T.)
	oGet4 := TGet():New(028,230,{|u|If(PCount()>0,aCposPREST[4]:=u,aCposPREST[4]+Space(250-Len(aCposPREST[4])))},oPanel,50,;
	             ,,{||Vazio(aCposPREST[4]) .OR. ExistCPO("SX5","05"+AllTrim(aCposPREST[4]))},,,,,,.T.,,,,,,,,.F.,;
	             "05","aCposPREST[4]",,,199812,.T.,.F.)
	oGet4:bHelp := {||Help(,,"MV_RESTPPC",,FIN691Help("MV_RESTPPC"), 1, 0 )}
	
	//STR0030: "Natureza de Títulos a Receber"
	TSay():New(050,018,{||OemToAnsi(STR0030)},oPanel,,,,,,.T.)
	oGet5 := TGet():New(048,100,{|u|If(PCount()>0,aCposPREST[5]:=u,aCposPREST[5]+Space(250-Len(aCposPREST[5])))},oPanel,50,;
	             ,,{||Vazio(aCposPREST[5]) .OR. ExistCPO("SED",AllTrim(aCposPREST[5]))},,,,,,.T.,,,,,,,,.F.,;
	             "SED","aCposPREST[5]",,,,.T.,.F.)
	oGet5:bHelp := {||Help(,,"MV_RESNTCR",,FIN691Help("MV_RESNTCR"), 1, 0 )}
	
	//STR0031: "Natureza de Títulos a Pagar"
	TSay():New(050,155,{||OemToAnsi(STR0031)},oPanel,,,,,,.T.)
	oGet6 := TGet():New(048,230,{|u|If(PCount()>0,aCposPREST[6]:=u,aCposPREST[6]+Space(250-Len(aCposPREST[6])))},oPanel,50,;
	             ,,{||Vazio(aCposPREST[6]) .OR. ExistCPO("SED",AllTrim(aCposPREST[6]))},,,,,,.T.,,,,,,,,.F.,;
	             "SED","aCposPREST[6]",,,,.T.,.F.)
	oGet6:bHelp := {||Help(,,"MV_RESNTCP",,FIN691Help("MV_RESNTCP"), 1, 0 )}
	
	//STR0060: "Natureza de Abonos a Receber"
	TSay():New(070,018,{||OemToAnsi(STR0060)},oPanel,,,,,,.T.)
	oGet7 := TGet():New(068,100,{|u|If(PCount()>0,aCposPREST[7]:=u,aCposPREST[7]+Space(250-Len(aCposPREST[7])))},oPanel,50,;
	             ,,{||Vazio(aCposPREST[7]) .OR. ExistCPO("SED",AllTrim(aCposPREST[7]))},,,,,,.T.,,,,,,,,.F.,;
	             "SED","aCposPREST[7]",,,,.T.,.F.)
	oGet7:bHelp := {||Help(,,"MV_RESNABR",,FIN691Help("MV_RESNABR"), 1, 0 )}
	
	//STR0061: "Natureza de Abonos a Pagar"
	TSay():New(070,155,{||OemToAnsi(STR0061)},oPanel,,,,,,.T.)
	oGet8 := TGet():New(068,230,{|u|If(PCount()>0,aCposPREST[8]:=u,aCposPREST[8]+Space(250-Len(aCposPREST[8])))},oPanel,50,;
	             ,,{||Vazio(aCposPREST[8]) .OR. ExistCPO("SED",AllTrim(aCposPREST[8]))},,,,,,.T.,,,,,,,,.F.,;
	             "SED","aCposPREST[8]",,,,.T.,.F.)
	oGet8:bHelp := {||Help(,,"MV_RESNABP",,FIN691Help("MV_RESNABP"), 1, 0 )}
	
	//STR0062: "Prefixo de Títulos de Abono"
	TSay():New(090,018,{||OemToAnsi(STR0062)},oPanel,,,,,,.T.)
	oGet9 := TGet():New(088,100,{|u|If(PCount()>0,aCposPREST[9]:=u,aCposPREST[9]+Space(250-Len(aCposPREST[9])))},oPanel,50,;
	             ,,,,,,,,.T.,,,,,,,,.F.,,"aCposPREST[9]")
	oGet9:bHelp := {||Help(,,"MV_RESPABN",,FIN691Help("MV_RESPABN"), 1, 0 )}
	
	//STR0034: "Dias de Atraso" 
	TSay():New(090,155,{||OemToAnsi(STR0034)},oPanel,,,,,,.T.)
	oGet10 := TGet():New(088,230,{|u|If(PCount()>0,aCposPREST[10]:=u,aCposPREST[10]+Space(250-Len(aCposPREST[10])))},oPanel,50,;
	             ,"999999",,,,,,,.T.,,,,,,,,.F.,,"aCposPREST[10]")
	oGet10:bHelp := {||Help(,,"MV_RESDATR",,FIN691Help("MV_RESDATR"), 1, 0 )}
	
	//STR0032: "Cliente Padrão"
	TSay():New(110,018,{||OemToAnsi(STR0032)},oPanel,,,,,,.T.)
	oGet11 := TGet():New(108,100,{|u|If(PCount()>0,aCposPREST[11]:=u,aCposPREST[11]+Space(250-Len(aCposPREST[11])))},oPanel,50,;
	             ,,{||Vazio(aCposPREST[11]) .OR. ExistCPO("SA1",AllTrim(aCposPREST[11]))},,,,,,.T.,,,,,,,,.F.,;
	             "SA1","aCposPREST[11]",,,,.T.,.F.)
	oGet11:bHelp := {||Help(,,"MV_RESCLIP",,FIN691Help("MV_RESCLIP"), 1, 0 )}
	
	//STR0058: "Loja"
	TSay():New(110,155,{||OemToAnsi(STR0058)},oPanel,,,,,,.T.)
	oGet12 := TGet():New(108,230,{|u|If(PCount()>0,aCposPREST[12]:=u,aCposPREST[12]+Space(250-Len(aCposPREST[12])))},oPanel,50,;
	             ,,,,,,,,.T.,,,,,,,,.F.,,"aCposPREST[12]")
	oGet12:bHelp := {||Help(,,"MV_RESCLIP",,FIN691Help("MV_RESCLIP"), 1, 0 )}             	                  
Return Nil

//--------------------------------------------------------------------
/*/{Protheus.doc} LoadADT
Função que carrega os valores dos Parâmetros de Adiantamento, 
em um vetor   

@author Pedro Alencar	
@since 01/11/2013	
@version 11.90
@param aCposADT, Vetor passado por referência
/*/
//--------------------------------------------------------------------
Static Function LoadADT(aCposADT)
	aCposADT[1] := cValToChar(SuperGetMV("MV_RESPCAT",,Space(250)))	//Dias (max.)
	aCposADT[2] := cValToChar(SuperGetMV("MV_RESQTPC",,Space(250)))	//Quantidade (max.)
	aCposADT[3] := SuperGetMV("MV_RESADSP",,0)							//Adiantamento sem pernoite
	aCposADT[4] := SuperGetMV("MV_RESADFX",,0)							//Valor fixo
	aCposADT[5] := SuperGetMV("MV_RESADDI",,0)							//Valor Diário
	aCposADT[6] := SuperGetMV("MV_RESNTAD",,Space(250))				//Natureza
	aCposADT[7] := cValToChar(SuperGetMV("MV_RESADDU",,Space(250)))	//Dias uteis
	aCposADT[8] := SuperGetMV("MV_RESPERA",,Space(250))				//Tipo de Viagem
	aCposADT[9] := SuperGetMV("MV_RESTPAD",,Space(250))				//Tipo de Título
	aCposADT[10] := SuperGetMV("MV_RESPREF",,Space(250))				//Prefixo titulos a pagar (Reserve)
	aCposADT[11] := SuperGetMV("MV_RESPRFP",,Space(250))				//Prefixo titulos a pagar (Protheus)
Return Nil 

//--------------------------------------------------------------------
/*/{Protheus.doc} MontaADT
Função que monta, no Wizard, os campos dos parâmetros de Adiantamento

@author Pedro Alencar	
@since 01/11/2013	
@version 11.90
@param oWizard, Objeto Wizard
@param aCposADT, Vetor com os parâmetros
/*/
//--------------------------------------------------------------------
Static Function MontaADT(oWizard,aCposADT)
	Local oPanel := oWizard:oMPanel[oWizard:nPanel]   
	Local oGet1, oGet2, oGet3, oGet4, oGet5, oGet6, oGet7, oGet8, oGet9, oGet10
	Local oCombo1
	
	//STR0035: "Dias (max.)"
	TSay():New(010,018,{||OemToAnsi(STR0035)},oPanel,,,,,,.T.)
	oGet1 := TGet():New(008,095,{|u|If(PCount()>0,aCposADT[1]:=u,aCposADT[1]+Space(250-Len(aCposADT[1])))},oPanel,50,;
	             ,"999999",,,,,,,.T.,,,,,,,,.F.,,"aCposADT[1]")
	oGet1:bHelp := {||Help(,,"MV_RESPCAT",,FIN691Help("MV_RESPCAT"), 1, 0 )}
	
	//STR0036: "Quantidade (max.)"
	TSay():New(010,155,{||OemToAnsi(STR0036)},oPanel,,,,,,.T.)
	oGet2 := TGet():New(008,225,{|u|If(PCount()>0,aCposADT[2]:=u,aCposADT[2]+Space(250-Len(aCposADT[2])))},oPanel,50,;
	             ,"999999",,,,,,,.T.,,,,,,,,.F.,,"aCposADT[2]")
	oGet2:bHelp := {||Help(,,"MV_RESQTPC",,FIN691Help("MV_RESQTPC"), 1, 0 )}
	
	//STR0037: "Adiantamento sem Pernoite"
	TSay():New(030,018,{||OemToAnsi(STR0037)},oPanel,,,,,,.T.)
	oGet3 := TGet():New(028,095,{|u|If(PCount()>0,aCposADT[3]:=u,aCposADT[3])},oPanel,50,;
	             ,"@E 999,999,999.99",,,,,,,.T.,,,,,,,,.F.,,"aCposADT[3]")
	oGet3:bHelp := {||Help(,,"MV_RESADSP",,FIN691Help("MV_RESADSP"), 1, 0 )}
	
	//STR0038: "Valor Fixo"
	TSay():New(030,155,{||OemToAnsi(STR0038)},oPanel,,,,,,.T.)
	oGet4 := TGet():New(028,225,{|u|If(PCount()>0,aCposADT[4]:=u,aCposADT[4])},oPanel,50,;
	             ,"@E 999,999,999.99",,,,,,,.T.,,,,,,,,.F.,,"aCposADT[4]")
	oGet4:bHelp := {||Help(,,"MV_RESADFX",,FIN691Help("MV_RESADFX"), 1, 0 )}
	
	//STR0039: "Valor Diário"
	TSay():New(050,018,{||OemToAnsi(STR0039)},oPanel,,,,,,.T.)
	oGet5 := TGet():New(048,095,{|u|If(PCount()>0,aCposADT[5]:=u,aCposADT[5])},oPanel,50,;
	             ,"@E 999,999,999.99",,,,,,,.T.,,,,,,,,.F.,,"aCposADT[5]")
	oGet5:bHelp := {||Help(,,"MV_RESADDI",,FIN691Help("MV_RESADDI"), 1, 0 )}
	
	//STR0040: "Natureza"
	TSay():New(050,155,{||OemToAnsi(STR0040)},oPanel,,,,,,.T.)
	oGet6 := TGet():New(048,225,{|u|If(PCount()>0,aCposADT[6]:=u,aCposADT[6]+Space(250-Len(aCposADT[6])))},oPanel,50,;
	             ,,{||Vazio(aCposADT[6]) .OR. ExistCPO("SED",AllTrim(aCposADT[6]))},,,,,,.T.,,,,,,,,.F.,;
	             "SED","aCposADT[6]",,,,.T.,.F.)
	oGet6:bHelp := {||Help(,,"MV_RESNTAD",,FIN691Help("MV_RESNTAD"), 1, 0 )}
	
	//STR0041: "Dias úteis para previsão"
	TSay():New(070,018,{||OemToAnsi(STR0041)},oPanel,,,,,,.T.)
	oGet7 := TGet():New(068,095,{|u|If(PCount()>0,aCposADT[7]:=u,aCposADT[7]+Space(250-Len(aCposADT[7])))},oPanel,50,;
	             ,"999999",,,,,,,.T.,,,,,,,,.F.,,"aCposADT[7]")
	oGet7:bHelp := {||Help(,,"MV_RESADDU",,FIN691Help("MV_RESADDU"), 1, 0 )}
	
	//STR0042: "Tipo de Viagem", STR0043: "Nacional", STR0044: "Internacional", STR0045: "Todas"
	TSay():New(070,155,{||OemToAnsi(STR0042)},oPanel,,,,,,.T.)
	oCombo1 := TComboBox():New(068,225,{|u|If(PCount()>0,aCposADT[8]:=u,aCposADT[8])},;
	                  {"1="+OemToAnsi(STR0045),"2="+OemToAnsi(STR0043),"3="+OemToAnsi(STR0044)},50,,oPanel,,,,,,.T.)
	oCombo1:bHelp := {||Help(,,"MV_RESPERA",,FIN691Help("MV_RESPERA"), 1, 0 )}
	
	//STR0046: "Tipo dos Títulos"
	TSay():New(090,018,{||OemToAnsi(STR0046)},oPanel,,,,,,.T.)
	oGet8 := TGet():New(088,095,{|u|If(PCount()>0,aCposADT[9]:=u,aCposADT[9]+Space(250-Len(aCposADT[9])))},oPanel,50,;
	                       ,,{||Vazio(aCposADT[9]) .OR. ExistCPO("SX5","05"+AllTrim(aCposADT[9]))},,,,,,.T.,,,,,,,,.F.,;
	                       "05","aCposADT[9]",,,,.T.,.F.)
	oGet8:bHelp := {||Help(,,"MV_RESTPAD",,FIN691Help("MV_RESTPAD"), 1, 0 )}
	
	//STR0047: "Prefixo Títulos a Pagar"
	TSay():New(110,018,{||OemToAnsi(STR0047)+" (Reserve)"},oPanel,,,,,,.T.)
	oGet9 := TGet():New(108,110,{|u|If(PCount()>0,aCposADT[10]:=u,aCposADT[10]+Space(250-Len(aCposADT[10])))},oPanel,50,;
	                       ,,,,,,,,.T.,,,,,,,,.F.,,"aCposADT[10]")
	oGet9:bHelp := {||Help(,,"MV_RESPREF",,FIN691Help("MV_RESPREF"), 1, 0 )}
	
	TSay():New(130,018,{||OemToAnsi(STR0047)+" (Protheus)"},oPanel,,,,,,.T.)
	oGet10 := TGet():New(128,110,{|u|If(PCount()>0,aCposADT[11]:=u,aCposADT[11]+Space(250-Len(aCposADT[11])))},oPanel,50,;
	                       ,,,,,,,,.T.,,,,,,,,.F.,,"aCposADT[11]")
   	oGet10:bHelp := {||Help(,,"MV_RESPRFP",,FIN691Help("MV_RESPRFP"), 1, 0 )}
Return Nil

//--------------------------------------------------------------------
/*/{Protheus.doc} LoadCTT
Função que carrega os valores dos Parâmetros de Cadastros Gerais, 
em um vetor   

@author Pedro Alencar	
@since 01/11/2013	
@version 11.90
@param aCposCTT, Vetor passado por referência
/*/
//--------------------------------------------------------------------
Static Function LoadCTT(aCposCTT)
	aCposCTT[1] := SuperGetMV("MV_RESMAIL",,Space(250)) //E-mail Destinatário
	aCposCTT[2] := SuperGetMV("MV_RESCTT",,Space(250)) //C.C. Rateio
	aCposCTT[3] := SuperGetMV("MV_RESAMB",,Space(250)) //Ambiente
	aCposCTT[4] := SuperGetMV("MV_RESEXP",,Space(250)) //Integração Reserve				
Return Nil 

//----------------------------------------------------------------------
/*/{Protheus.doc} MontaCTT
Função que monta, no Wizard, os campos dos parâmetros de Cadastros Gerais

@author Pedro Alencar	
@since 01/11/2013	
@version 11.90
@param oWizard, Objeto Wizard
@param aCposCTT, Vetor com os parâmetros
/*/
//----------------------------------------------------------------------
Static Function MontaCTT(oWizard,aCposCTT)
	Local oPanel := oWizard:oMPanel[oWizard:nPanel]   
	Local oGet1, oGet2, oGet3
	Local oCombo1
	
	//STR0048: "E-Mail(s) Destinatário(s)"
	TSay():New(010,028,{||OemToAnsi(STR0048)},oPanel,,,,,,.T.)
	oGet1 := TGet():New(008,095,{|u|If(PCount()>0,aCposCTT[1]:=u,aCposCTT[1]+Space(250-Len(aCposCTT[1])))},oPanel,150,;
	                       ,,,,,,,,.T.,,,,,,,,.F.,,"aCposCTT[1]")
	oGet1:bHelp := {||Help(,,"MV_RESMAIL",,FIN691Help("MV_RESMAIL"), 1, 0 )}
	
	//STR0049: "C.C. Rateio"
	TSay():New(030,028,{||OemToAnsi(STR0049)},oPanel,,,,,,.T.,)
	oGet2 := TGet():New(028,095,{|u|If(PCount()>0,aCposCTT[2]:=u,aCposCTT[2]+Space(250-Len(aCposCTT[2])))},oPanel,50,;
	                       ,,,,,,,,.T.,,,,,,,,.F.,,"aCposCTT[2]")
	oGet2:bHelp := {||Help(,,"MV_RESCTT",,FIN691Help("MV_RESCTT"), 1, 0 )}
	
	//STR0050: "Ambiente"
	TSay():New(050,028,{||OemToAnsi(STR0050)},oPanel,,,,,,.T.)
	oGet3 := TGet():New(048,095,{|u|If(PCount()>0,aCposCTT[3]:=u,aCposCTT[3]+Space(250-Len(aCposCTT[3])))},oPanel,150,;
	            	       ,,,,,,,,.T.,,,,,,,,.F.,,"aCposCTT[3]")
	oGet3:bHelp := {||Help(,,"MV_RESAMB",,FIN691Help("MV_RESAMB"), 1, 0 )}
	
	//STR0051: "Integração Reserve", STR0052: "Desativado" 
	TSay():New(070,028,{||OemToAnsi(STR0051)},oPanel,,,,,,.T.)
	oCombo1 := TComboBox():New(068,095,{|u|If(PCount()>0,aCposCTT[4]:=u,aCposCTT[4])},;
	                  {"0="+OemToAnsi(STR0052),"1=Online","2=Schedule","3=Online & Schedule"},100,,oPanel,,,,,,.T.)
	oCombo1:bHelp := {||Help(,,"MV_RESEXP",,FIN691Help("MV_RESEXP"), 1, 0 )}
Return Nil

//--------------------------------------------------------------------
/*/{Protheus.doc} LoadCONF
Função que carrega os valores dos Parâmetros de Conferência de Serviço, 
em um vetor   

@author Pedro Alencar	
@since 01/11/2013	
@version 11.90
@param aCposCONF, Vetor passado por referência
/*/
//--------------------------------------------------------------------
Static Function LoadCONF(aCposCONF)
	aCposCONF[1] := SuperGetMV("MV_RESPRCF",,Space(250)) //Prefixo Contas a Pagar
	aCposCONF[2] := SuperGetMV("MV_RESTPCF",,Space(250)) //Tipo de Título
	aCposCONF[3] := SuperGetMV("MV_RESNTCF",,Space(250)) //Natureza
	aCposCONF[4] := SuperGetMV("MV_RESCAGE",,Space(250)) //Codigo Fornecedor
	aCposCONF[5] := SuperGetMV("MV_RESLAGE",,Space(250)) //Loja Fornecedor
Return Nil 

//--------------------------------------------------------------------
/*/{Protheus.doc} MontaCONF
Função que monta, no Wizard, os campos dos parâmetros de Conferência
de Serviços

@author Pedro Alencar	
@since 01/11/2013	
@version 11.90
@param oWizard, Objeto Wizard
@param aCposCONF, Vetor com os parâmetros
/*/
//--------------------------------------------------------------------
Static Function MontaCONF(oWizard,aCposCONF)
	Local oPanel := oWizard:oMPanel[oWizard:nPanel]   
	Local oGet1, oGet2, oGet3, oGet4, oGet5
	
	//STR0053: "Prefixo Contas a Pagar"
	TSay():New(010,018,{||OemToAnsi(STR0053)},oPanel,,,,,,.T.)
	oGet1 := TGet():New(008,095,{|u|If(PCount()>0,aCposCONF[1]:=u,aCposCONF[1]+Space(250-Len(aCposCONF[1])))},oPanel,50,;
	             ,,,,,,,,.T.,,,,,,,,.F.,,"aCposCONF[1]")
	oGet1:bHelp := {||Help(,,"MV_RESPRCF",,FIN691Help("MV_RESPRCF"), 1, 0 )}
	
	//STR0054: "Tipo de Título"
	TSay():New(010,155,{||OemToAnsi(STR0054)},oPanel,,,,,,.T.)
	oGet2 := TGet():New(008,225,{|u|If(PCount()>0,aCposCONF[2]:=u,aCposCONF[2]+Space(250-Len(aCposCONF[2])))},oPanel,50,;
	             ,,{||Vazio(aCposCONF[2]) .OR. ExistCPO("SX5","05"+AllTrim(aCposCONF[2]))},,,,,,.T.,,,,,,,,.F.,;
	             "05","aCposCONF[2]",,,,.T.,.F.)
	oGet2:bHelp := {||Help(,,"MV_RESTPCF",,FIN691Help("MV_RESTPCF"), 1, 0 )}
	
	//STR0040: "Natureza"
	TSay():New(030,018,{||OemToAnsi(STR0040)},oPanel,,,,,,.T.)
	oGet3 := TGet():New(028,095,{|u|If(PCount()>0,aCposCONF[3]:=u,aCposCONF[3]+Space(250-Len(aCposCONF[3])))},oPanel,50,;
	             ,,{||Vazio(aCposCONF[3]) .OR. ExistCPO("SED",AllTrim(aCposCONF[3]))},,,,,,.T.,,,,,,,,.F.,;
	             "SED","aCposCONF[3]",,,,.T.,.F.)
	oGet3:bHelp := {||Help(,,"MV_RESNTCF",,FIN691Help("MV_RESNTCF"), 1, 0 )}
	
	//STR0055: "Código do Fornecedor"
	TSay():New(030,155,{||OemToAnsi(STR0055)},oPanel,,,,,,.T.)
	oGet4 := TGet():New(028,225,{|u|If(PCount()>0,aCposCONF[4]:=u,aCposCONF[4]+Space(250-Len(aCposCONF[4])))},oPanel,50,;
	             ,,{||Vazio(aCposCONF[4]) .OR. ExistCPO("SA2",AllTrim(aCposCONF[4]))},,,,,,.T.,,,,,,,,.F.,;
	             "SA2A","aCposCONF[4]",,,,.T.,.F.)
	oGet4:bHelp := {||Help(,,"MV_RESCAGE",,FIN691Help("MV_RESCAGE"), 1, 0 )}
	
	//STR0056: "Loja do Fornecedor"
	TSay():New(050,018,{||OemToAnsi(STR0056)},oPanel,,,,,,.T.)
	oGet5 := TGet():New(048,095,{|u|If(PCount()>0,aCposCONF[5]:=u,aCposCONF[5]+Space(250-Len(aCposCONF[5])))},oPanel,50,;
	                       ,,,,,,,,.T.,,,,,,,,.F.,,"aCposCONF[5]")
	oGet5:bHelp := {||Help(,,"MV_RESLAGE",,FIN691Help("MV_RESLAGE"), 1, 0 )}                       
Return Nil

//--------------------------------------------------------------------
/*/{Protheus.doc} FN691Grava
Função que abre uma msgRun para gravação dos parâmetros no final do 
Wizard

@author Pedro Alencar	
@since 01/11/2013	
@version 11.90
@param aCposGRL, Vetor de parâmetros Gerais
@param aCposFAT, Vetor de parâmetros de Faturamento
@param aCposPREST, Vetor de parâmetros de Prestação de Contas
@param aCposADT, Vetor de parâmetros de Adiantamento
@param aCposCTT, Vetor de parâmetros de Cadastros Gerais
@param aCposCONF, Vetor de parâmetros de Conferência de Serviços
/*/
//--------------------------------------------------------------------
Static Function FN691Grava(aCposGRL,aCposFAT,aCposPREST,aCposADT,aCposCTT,aCposCONF)
	//STR0057: "Gravando Parâmetros..."
	MsgRun (OemToAnsi(STR0057),"FN691Grava",{||FN691SalvaParam(aCposGRL,aCposFAT,aCposPREST,aCposADT,aCposCTT,aCposCONF)})
Return .T. 

//--------------------------------------------------------------------
/*/{Protheus.doc} FN691SalvaParam
Função que salva todos os parâmetros na X6

@author Pedro Alencar	
@since 01/11/2013	
@version 11.90
@param aCposGRL, Vetor de parâmetros Gerais
@param aCposFAT, Vetor de parâmetros de Faturamento
@param aCposPREST, Vetor de parâmetros de Prestação de Contas
@param aCposADT, Vetor de parâmetros de Adiantamento
@param aCposCTT, Vetor de parâmetros de Cadastros Gerais 
@param aCposCONF, Vetor de parâmetros de Conferência de Serviços
/*/
//--------------------------------------------------------------------
Static Function FN691SalvaParam(aCposGRL,aCposFAT,aCposPREST,aCposADT,aCposCTT,aCposCONF)
	//Salva os Parâmetros GERAIS
	PutMV("MV_RESAVIS",AllTrim(aCposGRL[1]))
	PutMV("MV_RESGRAC",AllTrim(aCposGRL[2]))
	PutMV("MV_RESDIAS",Val(aCposGRL[3]))
	PutMV("MV_RESCAD",AllTrim(aCposGRL[4]))
	PutMV("MV_RESGVIA",AllTrim(aCposGRL[5]))
	PutMV("MV_RESAPRO",AllTrim(aCposGRL[6]))
	PutMV("MV_RESAPRT",AllTrim(aCposGRL[7]))
	
	//Salva os Parâmetros de FATURAMENTO
	PutMV("MV_RESPROD",AllTrim(aCposFAT[1]))
	PutMV("MV_RESCPGT",AllTrim(aCposFAT[2]))
	PutMV("MV_RESTES1",AllTrim(aCposFAT[3]))
	PutMV("MV_RESTES2",AllTrim(aCposFAT[4]))
	
	//Salva os Parâmetros de PRESTAÇÂO DE CONTAS
	PutMV("MV_RESPFCR",AllTrim(aCposPREST[1]))
	PutMV("MV_RESPFCP",AllTrim(aCposPREST[2]))
	PutMV("MV_RESTPPR",AllTrim(aCposPREST[3]))
	PutMV("MV_RESTPPC",AllTrim(aCposPREST[4]))
	PutMV("MV_RESNTCR",AllTrim(aCposPREST[5]))
	PutMV("MV_RESNTCP",AllTrim(aCposPREST[6]))
	PutMV("MV_RESNABR",AllTrim(aCposPREST[7]))
	PutMV("MV_RESNABP",AllTrim(aCposPREST[8]))
	PutMV("MV_RESPABN",AllTrim(aCposPREST[9]))	
	PutMV("MV_RESDATR",Val(aCposPREST[10]))
	If !Vazio(AllTrim(aCposPREST[11])) .AND. !Vazio(AllTrim(aCposPREST[12])) 
		PutMV("MV_RESCLIP",AllTrim(aCposPREST[11])+"|"+AllTrim(aCposPREST[12]))
	Else
		PutMV("MV_RESCLIP",AllTrim(""))
	Endif
	
	//Salva os Parâmetros de ADIANTAMENTO
	PutMV("MV_RESPCAT",Val(aCposADT[1]))
	PutMV("MV_RESQTPC",Val(aCposADT[2]))
	PutMV("MV_RESADSP",aCposADT[3])
	PutMV("MV_RESADFX",aCposADT[4])
	PutMV("MV_RESADDI",aCposADT[5])
	PutMV("MV_RESNTAD",AllTrim(aCposADT[6]))
	PutMV("MV_RESADDU",Val(aCposADT[7]))
	PutMV("MV_RESPERA",AllTrim(aCposADT[8]))
	PutMV("MV_RESTPAD",AllTrim(aCposADT[9]))
	PutMV("MV_RESPREF",AllTrim(aCposADT[10]))
	PutMV("MV_RESPRFP",AllTrim(aCposADT[11]))
	
	//Salva os Parâmetros de CADASTROS GERAIS
	PutMV("MV_RESMAIL",AllTrim(aCposCTT[1]))
	PutMV("MV_RESCTT",AllTrim(aCposCTT[2]))
	PutMV("MV_RESAMB",AllTrim(aCposCTT[3]))
	PutMV("MV_RESEXP",AllTrim(aCposCTT[4]))
		
	//Salva os Parâmetros de CONFERÊNCIA DE SERVIÇOS
	PutMV("MV_RESPRCF",AllTrim(aCposCONF[1]))
	PutMV("MV_RESTPCF",AllTrim(aCposCONF[2]))
	PutMV("MV_RESNTCF",AllTrim(aCposCONF[3]))
	PutMV("MV_RESCAGE",AllTrim(aCposCONF[4]))
	PutMV("MV_RESLAGE",AllTrim(aCposCONF[5]))
Return Nil

//--------------------------------------------------------------------
/*/{Protheus.doc} FN691SalvaParam
Função que retorna a descrição do parâmetro (MV) informado

@author Pedro Alencar	
@since 08/11/2013	
@version 11.90
@param cParam, Nome do parâmetro para pegar sua descrição 
@Return cMessage, Descrição do parâmetro
/*/
//--------------------------------------------------------------------
Function Fin691Help(cParam)
	Local cIdioma := ""
	Local cMessage := ""
	Local aAreaSX6    := {}
	
	DEFAULT cParam := ""

	//Valida a linguagem do RPO
	cIdioma := Iif(__Language == "PORTUGUESE", "1",iif(__Language == "SPANISH", "2", "3"))

	dbSelectArea("SX6")
	aAreaSX6 := SX6->(GetArea())
	SX6->(dbSetOrder(1))

	If SX6->(dbSeek(xFilial("SX6")+cParam))
    	Do Case
   			Case cIdioma == "1" //PORTUGUES
            	cMessage := AllTrim(SX6->X6_DESCRIC) + " " + AllTrim(SX6->X6_DESC1) + " " + AllTrim(SX6->X6_DESC2)
           	Case cIdioma == "2" //ESPANHOL
               	cMessage := SX6->X6_DSCSPA + SX6->X6_DSCSPA1 + SX6->X6_DSCSPA2                          
   			Case cIdioma == "3" //INGLES
               	cMessage := SX6->X6_DSCENG + SX6->X6_DSCENG1 + SX6->X6_DSCENG2
        EndCase
	EndIf

	SX6->(RestArea(aAreaSX6))
Return cMessage
