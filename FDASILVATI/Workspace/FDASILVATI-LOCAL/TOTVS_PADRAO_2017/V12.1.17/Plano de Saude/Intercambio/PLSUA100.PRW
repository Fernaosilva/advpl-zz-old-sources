#include "PROTHEUS.CH"
#include "PLSMGER.CH"
#include "COLORS.CH"
#include "TCBROWSE.CH"
#include "JPEG.CH"

#DEFINE CRLF chr( 13 ) + chr( 10 )

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSUA100
Exportação do PTU A100

@author  Lucas Nonato
@version P12
@since   20/04/2018
/*/
//-------------------------------------------------------------------
function PLSUA100
local cPerg    := "PLSU01"
local cEmpIni := ""
local cEmpFin := ""
local cDirNov := ""
local cCodLay := ""
local dDatGer := date()
local aTipEnv := {"A","M","P"}

private cTipEnv := ""
private cUniOri	:= plsintpad()
private cUniDes	:= ""
private dDatIni := date()  
private dDatFin := date()

if Pergunte(cPerg,.T.)
    cEmpIni := substr(StrTran(StrTran(mv_par01,"'",),'"',),5,4)
    cEmpFin := substr(StrTran(StrTran(mv_par02,"'",),'"',),5,4)
    dDatIni := mv_par03
    dDatFin := mv_par04
    cTipEnv := aTipEnv[mv_par05]    
    dDatGer := dDataBase       
    cDirNov := mv_par06  
    cCodLay := mv_par07
    cOpeDe 	:= mv_par08
    cOpeAte := mv_par09
    cTipo 	:= cvaltochar(mv_par10)

	Processa({||ProcA100(cEmpIni,cEmpFin,dDatIni,dDatFin,cTipEnv,dDatGer,cDirNov,cCodLay,cOpeDe,cOpeAte,cTipo)},"Geração do arquivo do PTU A100","Processando",.T.)
		
endif

return 

//-------------------------------------------------------------------
/*/{Protheus.doc} ProcA100
Processamento do PTU A100

@author  Lucas Nonato
@version P12
@since   20/04/2018
/*/
//-------------------------------------------------------------------
static function ProcA100(cEmpIni,cEmpFin,dDatIni,dDatFin,cTipEnv,dDatGer,cDirNov,cCodLay,cOpeDe,cOpeAte,cTipo)

local cNomArq	:= ""
local cDatBlo	:= ""
local cTipRep	:= ""
local cEstCiv  	:= ""
local cGraDep	:= ""
local cSql		:= ""
local cCodInt	:= plsintpad()
local cR102		:= ""
local cR103		:= ""
local cR104		:= ""
local cR105		:= ""
local cR107		:= ""
local cR108		:= ""
local cR109		:= ""
local cOpeAnt	:= ""
local cCodMun	:= ""
local cMatric	:= ""
local cSegPlano	:= "00"
local cDtBloq	:= ""
local cRN412	:= ""
local cMsgArq	:= ""
local cPLCDTGP	:= GetNewPar("MV_PLCDTGP","")
local cCodTit 	:= replicate("0",13)
local cTP_CONTR := ""
local cCdTit 	:= SuperGetMv("MV_PLCDTIT")
local cKeyFamily := ""

local nReg102	:= 0
local nReg103	:= 0
local nReg104	:= 0
local nReg105	:= 0
local nReg107	:= 0
local nReg108	:= 0
local nCont		:= 0

local lPLSUA1MT	:= ExistBlock("PLSUA1MT")
local lAmbos	:= cTipo == '3'

local aVetCarenc:= {}
local aRetCarenc:= {}

local oTempR02 := nil
local oTempR03 := nil
local oTempR04 := nil
local oTempR05 := nil
local oTempR07 := nil
local oTempR08 := nil
local oTempR09 := nil

DE0->(DBSetOrder(1)) //Tabelas PTU
BA0->(DBSetOrder(1)) //Operadora
BA1->(DBSetOrder(2)) //Usuario
BG9->(DBSetOrder(1)) //Empresa
SA1->(DBSetOrder(1)) //Cliente
BRP->(DBSetOrder(1)) //Grau de Parentesco
BF7->(DBSetOrder(1)) //Abrangencia
BID->(dbsetorder(2)) //Municipios
B5F->(dbsetorder(1)) //Habituais

criaTab(@oTempR02,@oTempR03,@oTempR04,@oTempR05,@oTempR07,@oTempR08,@oTempR09,cCodLay)

if cTipo == "1" .or. lAmbos // Repasse ou ambos
	cSql += " SELECT 'P' AS TIPO, BA1_OPEDES OPEDES, A1_MUN, BG9_DESCRI, A1_CGC, A1_CEP, BG9_NREDUZ, BI3_DESCRI, BI3_DATINC, BI3_DATBLO, BI3_NATJCO, BI3_ABRANG, BA0_SUSEP, " 	
	cSql += " BA1_CODEMP, BA1_TIPREG, BA1_MATRIC, BTS_NOMCAR, BA1_DATNAS, BA1_SEXO, BA1_CPFUSR, BA1_ESTCIV, BA1_DATINC, BA1_TIPREG, BI3_MODPAG, BI3_CPFM, BA1_TIPREG, BI3_CLAPLS, " 	
	cSql += " BA1_NOMUSR, BTS_NRCRNA, BA1_MAE, BA1_PISPAS, BA1_CODINT, BA1_ENDERE, BA1_NR_END, BA1_BAIRRO, BA1_CEPUSR, BA1_MUNICI, BA1_ESTADO, BA1_DDD, BA1_TIPUSU, " 
	cSql += " BA1_GRAUPA, BA1_OPEDES, BA1_TELEFO, BA1_DATREP DATREP, BI3_CODIGO, BA1_DIGITO, BI3_CODSEG, BI3_SUSEP, BI3_APOSRG, BI3_CODPTU, BA1_DATINC VIGINI, BA1_DATBLO VIGFIM  "

	cSql += " FROM " + RetSQLName("BA0") + " BA0 " 			// Operadora	
	
	cSql += " INNER JOIN " + RetSQLName("BA1") + " BA1 " 	// Beneficiario
	cSql += " 	ON  BA1_FILIAL = '" + xFilial("BA1") + "'" 
	cSql += "	AND BA1_OPEORI = '" + cCodInt + "'" 
	cSql += "	AND BA1_CODINT = '" + cCodInt + "'" 
	cSql += "	AND BA1_CODEMP BETWEEN '" + cEmpIni + "' AND '" + cEmpFin + "' "  
	cSql += "   AND BA1_OPEDES <> BA1_OPEORI "
	cSql += "   AND BA1.D_E_L_E_T_ = ' ' "

	cSql += " INNER JOIN " + RetSQLName("BG9") + " BG9 " 	// Grupo Empresa
	cSql += " 	ON BG9_FILIAL  = '" + xFilial("BG9") + "'"
	cSql += "	AND BG9_CODINT = BA1_CODINT "
	cSql += "	AND BG9_CODIGO = BA1_CODEMP "
	cSql += "	AND BG9_TIPO   = '2' "
	cSql += "   AND BG9.D_E_L_E_T_ = ' ' "
	
	cSql += " INNER JOIN " + RetSQLName("BA3") + " BA3 " 	// Familia
	cSql += " 	ON  BA3_FILIAL = '" + xFilial("BA3") + "'" 
	cSql += "	AND BA3_CODINT = BA1_CODINT "
	cSql += "	AND BA3_CODEMP = BA1_CODEMP "
	cSql += "	AND BA3_MATRIC = BA1_MATRIC " 
	cSql += "   AND BA3.D_E_L_E_T_ = ' ' "
	
	
	cSql += " INNER JOIN " + RetSQLName("BI3") + " BI3 " 	// Produto
	cSql += " ON BI3_FILIAL  = '" + xFilial("BI3") + "'"
	cSql += "	AND BI3_CODINT = BA1_CODINT "
	cSql += "	AND BI3_CODIGO = BA3_CODPLA "
	cSql += "	AND BI3_VERSAO = BA3_VERSAO "
	cSql += "   AND BI3.D_E_L_E_T_ = ' ' "
	
	
	cSql += " INNER JOIN " + RetSQLName("BT5") + " BT5 " 	// Contrato 
	cSql += " ON BT5_FILIAL  = '" + xFilial("BT5") + "'"
	cSql += "	AND BT5_CODINT = BA1_CODINT "
	cSql += "	AND BT5_CODIGO = BA1_CODEMP "
	cSql += "	AND BT5_NUMCON = BA1_CONEMP "
	cSql += "	AND BT5_VERSAO = BA1_VERCON "
	cSql += "   AND BT5.D_E_L_E_T_ = ' ' "
	
	cSql += " INNER JOIN " + RetSQLName("BQC") + " BQC " 	// Sub-Contrato 
	cSql += " ON BQC_FILIAL  = '" + xFilial("BQC") + "'"			
	cSql += "	AND BQC_CODIGO = BA1_CODINT || BA1_CODEMP "
	cSql += "	AND BQC_NUMCON = BA1_CONEMP "
	cSql += "	AND BQC_VERCON = BA1_VERCON "
	cSql += "	AND BQC_SUBCON = BA1_SUBCON "
	cSql += "	AND BQC_VERSUB = BA1_VERSUB "
	cSql += "   AND BQC.D_E_L_E_T_ = ' '
	
	cSql += " INNER JOIN " + RetSQLName("BTS") + " BTS " 	// Vidas
	cSql += " ON BTS_FILIAL  = '" + xFilial("BTS") + "'"			
	cSql += "	AND BTS_MATVID  = BA1_MATVID " 
	cSql += "   AND BTS.D_E_L_E_T_ = ' '
	
	cSql += " INNER JOIN " + RetSQLName("SA1") + " A1 " 	// Cliente
	cSql += " ON A1_FILIAL  = '" + xFilial("SA1") + "'"			
	cSql += "	AND A1_COD  = BA3_CODCLI " 
	cSql += "	AND A1_LOJA = BA3_LOJA " 
	cSql += "   AND A1.D_E_L_E_T_ = ' '"
	
	cSql += " WHERE BA0_FILIAL = '" + xFilial("BA0") + "' "
	cSql += " 	AND BA0_CODIDE || BA0_CODINT  = '" + cCodInt + "' "
	cSql += " 	AND BA0.D_E_L_E_T_ = ' ' "
	
	if !lAmbos
		cSql += " ORDER BY BA1_OPEDES "
	endIf
	 
endif

if  cTipo == "2" .or. lAmbos // Habitual ou ambos
	if lAmbos
		cSql += " UNION " 
	endIf
	
	cSql += " SELECT 'C' AS TIPO, B5F_OPEHAB OPEDES, A1_MUN, BG9_DESCRI, A1_CGC, A1_CEP, BG9_NREDUZ, BI3_DESCRI, BI3_DATINC, BI3_DATBLO, BI3_NATJCO, BI3_ABRANG, BA0_SUSEP, "
	cSql += " BA1_CODEMP, BA1_TIPREG, BA1_MATRIC, BTS_NOMCAR, BA1_DATNAS, BA1_SEXO, BA1_CPFUSR, BA1_ESTCIV, BA1_DATINC, BA1_TIPREG, BI3_MODPAG, BI3_CPFM, BA1_TIPREG, BI3_CLAPLS, " 
	cSql += " BA1_NOMUSR, BTS_NRCRNA, BA1_MAE, BA1_PISPAS, BA1_CODINT, BA1_ENDERE, BA1_NR_END, BA1_BAIRRO, BA1_CEPUSR, BA1_MUNICI, BA1_ESTADO, BA1_DDD, BA1_TIPUSU, " 
	cSql += " BA1_GRAUPA, BA1_OPEDES, BA1_TELEFO, B5F_VIGINI DATREP, BI3_CODIGO, BA1_DIGITO, BI3_CODSEG, BI3_SUSEP, BI3_APOSRG, BI3_CODPTU, B5F_VIGINI VIGINI, B5F_VIGFIM VIGFIM  "
	cSql += " FROM " + RetSQLName("BA0") + " BA0 " 			// Operadora
	
	cSql += " INNER JOIN " + RetSQLName("B5F") + " B5F " 	// Habituais
	cSql += "   ON B5F_FILIAL  = '" + xFilial("B5F") + "'"
	cSql += "   AND B5F_OPEORI  = '" + cCodInt + "'" 
	cSql += "   AND B5F_OPEHAB BETWEEN '" + cOpeDe + "' AND '" + cOpeAte + "' " 
	cSql += "   AND B5F_CODINT  = '" + cCodInt 	+ "'" 
	cSql += "   AND B5F_CODEMP BETWEEN '" + cEmpIni + "' AND '" + cEmpFin + "' "  
	cSql += "   AND B5F_VIGINI BETWEEN '" + dtos(dDatIni) + "' AND '" + dtos(dDatFin) + "' " 
	if cTipEnv == 'C'
		cSql += "   AND B5F_STATUS = '1' "
	endif
	cSql += "   AND B5F.D_E_L_E_T_ = ' ' "
	
	
	cSql += " INNER JOIN " + RetSQLName("BG9") + " BG9 " 	// Grupo Empresa
	cSql += " 	ON BG9_FILIAL  = '" + xFilial("BG9") + "'"
	cSql += "	AND BG9_CODINT = B5F_CODINT "
	cSql += "	AND BG9_CODIGO = B5F_CODEMP "
	cSql += "	AND BG9_TIPO   = '2' "
	cSql += "   AND BG9.D_E_L_E_T_ = ' ' "
	
	cSql += " INNER JOIN " + RetSQLName("BA3") + " BA3 " 	// Familia
	cSql += " 	ON  BA3_FILIAL = '" + xFilial("BA3") + "'" 
	cSql += "	AND BA3_CODINT = B5F_CODINT "
	cSql += "	AND BA3_CODEMP = B5F_CODEMP "
	cSql += "	AND BA3_MATRIC = B5F_MATRIC " 
	cSql += "   AND BA3.D_E_L_E_T_ = ' ' "
	
	cSql += " INNER JOIN " + RetSQLName("BI3") + " BI3 " 	// Produto
	cSql += " ON BI3_FILIAL  = '" + xFilial("BI3") + "'"
	cSql += "	AND BI3_CODINT = B5F_CODINT "
	cSql += "	AND BI3_CODIGO = BA3_CODPLA "
	cSql += "	AND BI3_VERSAO = BA3_VERSAO "
	cSql += "   AND BI3.D_E_L_E_T_ = ' ' "
	
	cSql += " INNER JOIN " + RetSQLName("BA1") + " BA1 " 	// Beneficiario
	cSql += " 	ON  BA1_FILIAL = '" + xFilial("BA1") + "'" 
	cSql += "	AND BA1_CODINT = B5F_CODINT "
	cSql += "	AND BA1_CODEMP = B5F_CODEMP "
	cSql += "	AND BA1_MATRIC = B5F_MATRIC " 
	cSql += "	AND BA1_TIPREG = B5F_TIPREG " 
	cSql += "	AND BA1_DIGITO = B5F_DIGITO " 
	cSql += "   AND BA1.D_E_L_E_T_ = ' ' "
	
	cSql += " INNER JOIN " + RetSQLName("BT5") + " BT5 " 	// Contrato 
	cSql += " ON BT5_FILIAL  = '" + xFilial("BT5") + "'"
	cSql += "	AND BT5_CODINT = BA1_CODINT "
	cSql += "	AND BT5_CODIGO = BA1_CODEMP "
	cSql += "	AND BT5_NUMCON = BA1_CONEMP "
	cSql += "	AND BT5_VERSAO = BA1_VERCON "
	cSql += "   AND BT5.D_E_L_E_T_ = ' ' "
	
	cSql += " INNER JOIN " + RetSQLName("BQC") + " BQC " 	// Sub-Contrato 
	cSql += " ON BQC_FILIAL  = '" + xFilial("BQC") + "'"			
	cSql += "	AND BQC_CODIGO = BA1_CODINT || BA1_CODEMP "
	cSql += "	AND BQC_NUMCON = BA1_CONEMP "
	cSql += "	AND BQC_VERCON = BA1_VERCON "
	cSql += "	AND BQC_SUBCON = BA1_SUBCON "
	cSql += "	AND BQC_VERSUB = BA1_VERSUB "
	cSql += "   AND BQC.D_E_L_E_T_ = ' '
	
	cSql += " INNER JOIN " + RetSQLName("BTS") + " BTS " 	// Vidas
	cSql += " ON BTS_FILIAL  = '" + xFilial("BTS") + "'"			
	cSql += "	AND BTS_MATVID  = BA1_MATVID " 
	cSql += "   AND BTS.D_E_L_E_T_ = ' '
	
	cSql += " INNER JOIN " + RetSQLName("SA1") + " A1 " 	// Cliente
	cSql += " ON A1_FILIAL  = '" + xFilial("SA1") + "'"			
	cSql += "	AND A1_COD  = BA3_CODCLI " 
	cSql += "	AND A1_LOJA = BA3_LOJA " 
	cSql += "   AND A1.D_E_L_E_T_ = ' '"
	
	cSql += " WHERE BA0_FILIAL = '" + xFilial("BA0") + "' "
	cSql += " 	AND BA0_CODIDE || BA0_CODINT  = '" + cCodInt + "' "
	cSql += " 	AND BA0.D_E_L_E_T_ = ' ' "	
	
	cSql += " ORDER BY OPEDES " 
endif
             
cSql := ChangeQuery(cSql)   
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB",.F.,.T.)

BI6->(DbSetOrder(1))//BI6_FILIAL + BI6_CODSEG 

while !TRB->(eof())
	cOpeAnt := TRB->OPEDES
	cUniDes := TRB->OPEDES
	while TRB->OPEDES == cOpeAnt	
	
		if BID->(MsSeek(xFilial("BID") + TRB->A1_MUN))                                 				
			cCodMun := BID->BID_CODMUN //retCodEst(BID->BID_EST)+BID->BID_CODMUN              
		endif 
		if Empty(cCodMun)
			cCodMun := replicate("0",7)
		endif
		
		//Grava R102 do arquivo temporario	
		cR102 := space(8)																					//01 Sequencial
		cR102 += space(3)																					//02 Tipo de Registro  
		cR102 += space(4)																					//03 Reservado
		cR102 += '000'					  																	//04 Filial da Empresa                          
		cR102 += substr((TRB->BG9_DESCRI),1,40)                               								//05 NOME COMPLETO DA EMPRESA (RAZAO SOCIAL)                                         
		cR102 += space(18)                                                                                  //06 Reservado                                                                       
		cR102 += space(1)                                                                                   //07 Reservado                                                                       
		cR102 += strzero(val(TRB->A1_CGC),15)         														//08 CODIGO do CGC OU CPF, CONFORME O TIPO DA PESSOA CONTRATANTE                     
		cR102 += replicate('0',20)                                                                          //09 CODIGO DA INSCRICAO ESTADUAL                                                    
		cR102 += PLSPTU100E('E')                                                                            //10 Descricao do ENDERECO PRINCIPAL                                                 
		cR102 += space(20)                                                                                  //11 Descricao do ENDERECO COMPLEMENTAR                                              
		cR102 += space(30)                                                                                  //12 Descricao do BAIRRO                                                             
		cR102 += Strzero(Val(TRB->A1_CEP),8)																//13 Numero do CEP                                                                   
		cR102 += space(30)                                                                                  //14 Reservado                                                                       
		cR102 += space(2)                                                                                   //15 Reservado                                                                       
		cR102 += replicate('0',4)                                                                           //16 Numero do DDD do TELEFONE                                                       
		cR102 += space(8)                                                                                   //17 Reservado                                                         
		cR102 += space(8)                                                                                   //18 Reservado                                                         
		cR102 += space(8)                                                                                   //19 Data de Inclusao na Unimed                                                      
		cR102 += space(8)                                                                                   //20 Data de Exclusão na Unimed                                                       
		cR102 += Strzero(Val(TRB->BA1_CODEMP),10)                                                          //21 Código da Empresa na Origem 
		cR102 += cCodMun                                                                                    //22 CODIGO do MUNICIPIO                              
		cR102 += replicate('0',9)                                                                           //23 Numero do telefone                                                              
		cR102 += replicate('0',9)                                                                           //24 Numero do fax                                                           
		cR102 += PLSPTU100E('N')                                                                           	//25 Numero na via publica                                               
		cR102 += substr((TRB->BG9_NREDUZ + space(30)),1,30)													//26 Nome da Empresa Abreviado.                                                                                                                                                                                                                                                                          
		cR102 += '1'                                                                                       	//27 Indicador do tipo de contrato local     
		
		if R02->CODEMP <> TRB->BA1_CODEMP
			R02->(recLock("R02",.T.))
		    	R02->CODEMP := TRB->BA1_CODEMP
				R02->R102  	:= cR102							
			R02->(msUnlock()) 		
			nReg102 ++
		endif
		                            
		Do Case
			Case TRB->BI3_CLAPLS == "1" //Individual
				cTP_CONTR := "2"
			Case TRB->BI3_CLAPLS == "2" //Coletivo Empresarial
				cTP_CONTR := "3"
			Case TRB->BI3_CLAPLS == "3" //Coletivo por Adesao
				cTP_CONTR := "4"
			Otherwise
				cTP_CONTR := "0"
		EndCase	
		    
		//Grava R103 do arquivo temporario	
		cR103 := space(8)                                                                                           		//01 Sequencial 
		cR103 += space(3)                                                                                                  	//02 Tipo de Registro para os Arquivos de Troca de Informacoes Batch                 
		cR103 += TRB->BI3_CODIGO+SPACE(2)                                                                                	//03 Codigo do Plano Origem do Beneficiario                                          
		cR103 += substr((TRB->BI3_DESCRI+SPACE(40)),1,40)                                                               	//04 Descricao do Plano da Unimed Origem do Beneficiario                             
		cR103 += space(2)                                                                                                 	//05 Reservado para o Futuro                                                         				          
		cR103 += TRB->BI3_DATINC                                                                                  			//06 Data de Inclusao da Unimed                                                                            
		cR103 += TRB->BI3_DATBLO                                                                                  			//07 Data de Exclusao Unimed                                                                               
		cR103 += cTP_CONTR                                                      	 										//08 Tipo de contratação                                              
		cR103 += A100Abrange(TRB->BI3_ABRANG)                                                                           	//09 Abrangencia do Plano (vide Tabela)                                                                    
		cR103 += replicate('0',5)                                                                                         	//10 Indice de Reembolso para Sistema de Livre Escolha                                                     
		cR103 += strzero(Val(TRB->BA0_SUSEP),10)                                                                       	//11 Codigo da Operadora de Origem a Ans                                                                   
		cR103 += padr(TRB->BI3_SUSEP,20)                                                                                	//12 Codigo do Produto na Ans da Unidmed Origem                                                            
		cR103 += iif(TRB->BI3_APOSRG == '0','1',iif(TRB->BI3_APOSRG == '1','3',iif(TRB->BI3_APOSRG == '2','2','0'))) 	//13 Identificador do Plano                                                          
		cR103 += TRB->BI3_CODPTU																							//14 Codigo do Plano de Intercambio do Usuario 	
		
		if R03->CODEMP <> TRB->BA1_CODEMP .or. R03->CODPLA <> TRB->BI3_CODIGO
			R03->(recLock("R03",.T.))
				R03->CODEMP 	:= TRB->BA1_CODEMP
		    	R03->CODPLA 	:= TRB->BI3_CODIGO
				R03->R103  		:= cR103							
			R03->(msUnlock()) 		
			nReg103 ++
		endif
		
		If lPLSUA1MT
   			cMatric := ExecBlock("PLSUA1MT",.F.,.F.,{TRB})
		Else
    		cMatric := TRB->(BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)
		EndIf 
		
		If TRB->BA1_TIPUSU == cCdTit
			cCodTit := TRB->(BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)
		Else
			BA1->(DbSetOrder(1))//BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPUSU+BA1_TIPREG+BA1_DIGITO
			If BA1->(MsSeek(xFilial("BA1")+TRB->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)))
				cKeyFamily := BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)
				While xFilial("BA1")+cKeyFamily == BA1->(BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC) .And. !BA1->(Eof()) 
					If BA1->BA1_TIPUSU == cCdTit
						cCodTit := BA1->(BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)
						Exit	
					EndIf
					BA1->(DbSkip())
				EndDo
			EndIf
		Endif		
		
		cSegPlano := "00"
		 
		If BI6->(DbSeek(xFilial("BI6")+TRB->BI3_CODSEG)) .And. !Empty(BI6->BI6_CODEDI)
			cSegPlano := BI6->BI6_CODEDI	
		EndIf
		
		cDtBloq	:= getBlock(TRB->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC),TRB->BA1_TIPREG,dDatFin,@cRN412)

		//Grava R104 do arquivo temporario	
		cR104 := space(8)                                                                             		//01 Sequencial                                                                                                                                                                    
		cR104 += space(3)                                                                                   //02 Tipo de Registro para os Arquivos de Troca de Informacoes Batch                                                                                                                                                                             
		cR104 += TRB->BA1_CODINT                                                                         	//03 Codigo da Unimed                                                                                                                                                                                                                            
		cR104 += space(3)                                                                                   //04 Campo Reservado para o Futuro                                                                                                                                                                                                               
		cR104 += cMatric                                                                               		//05 Codigo de Identificacao do Beneficiario, Incluindo o Digito Verificador, Sendo o                                                                                                                                                            
		cR104 += TRB->BA1_MATRIC                                                                         	//06 Codigo da Familia do Beneficiario                                                                                                                                                                                                           
		cR104 += substr((TRB->BTS_NOMCAR + space(25)),1,25)                                              	//07 Nome do Beneficiario                                                                                                                                                                                                                        
		cR104 += space(2)                                                                                   //08 Reservado para o Futuro                                                                                                                                                                                                                     
		cR104 += TRB->BA1_DATNAS                                                                   			//09 Data de Nascimento do Beneficiario                                                                                                                                                                                                          
		cR104 += iif( TRB->BA1_SEXO == "1","M","F" )                                                     	//10 Sexo do Beneficiario                                                                                                                                                                                                                        
		cR104 += Strzero(Val(TRB->BA1_CPFUSR),15)                                                                   //11 Cgc ou Cpf - Conforme a Pessoa Contratante Tp_pessoa_con                                                                                                                                                                                    
		cR104 += space(15)                                                                                  //12 Codigo do Rg                                                                                                                                                                                                                                
		cR104 += space(2)                                                                                   //13 Codigo da Unidade Federativa do R.g.                                                                                                                                                                                                        
		cR104 += A100ESTCIV(TRB->BA1_ESTCIV)                                                             	//14 Codigo do Estado Civil                                                                                                                                                                                                                      
		cR104 += TRB->BA1_DATINC                                                                   			//15 Data da Inclusao na Unimed                                                                                                                                                                                                                  
		cR104 += padr(cDtBloq,8)           																	//16 Data da Exclusao na Unimed                                                                                                                                                                                                                  
		cR104 += TRB->TIPO                                       											//17 Tipo de Repasse Financeiro na Transferencia de Beneficiario                                                                                                                                                                                    
		cR104 += A100CodDep(TRB->BA1_TIPREG,TRB->BA1_GRAUPA)                                          		//18 Codigo da Dependencia do Beneficiario                                                                                                                                                                                                       
		cR104 += space(1)                                                                                   //19 Identificador do Recem-nato                                                                                                                                                                                                                 
		cR104 += padr(TRB->(BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),20)                             	//20 Numero da Matricula/funcional na Empresa                                                                                                                                                                                                    
		cR104 += space(8)                                                                                   //21 Data de Fim da Validade da Carteira                                                                                                                                                                                                         
		cR104 += TRB->BA1_OPEDES                                                                         	//22 Codigo do local de Atendimento para Beneficiario Repassado                                                                                                                                                                                   
		cR104 += space(8)                                                                                   //23 Codigo da Lotacao do Beneficiario                                                                                                                                                                                                           
		cR104 += space(30)                                                                                  //24 Descricao da Lotacao                                                                                                                                                                                                                        
		cR104 += space(64)                                                                                  //25 Reservado para o Futuro                                                                                                                                                                                                                     
		cR104 += padr(TRB->DATREP,8)	                                                           			//26 Data de Repasse do Beneficiario a Um Lcat ou Produto (pea,seguro,etc)                                                                                                                                                                       
		cR104 += padr( iif(TRB->TIPO == 'C',TRB->VIGFIM,cDtBloq),8)   										//27 Data de Fim de Repasse                                                                                                                                                                                                                      
		cR104 += padr(TRB->DATREP,8)	                                 									//28 Data de Inclusao no Plano Destino (intercambio)                                                                                                                                                                                                					                                                                                                                                                                                                                              
		cR104 += space(2)                                                                                   //29 Reservado para o Futuro                                                                                                                                                                                                                                               
		cR104 += TRB->BI3_CODIGO+space(2)                                                                	//30 Codigo do Plano do Beneficiario Origem                                                                                                                                                                                                      
		cR104 += REPLICATE('0',4)                                                                           //31 Inicio da Vigencia da Tabela de Precos na Origem                                                                                                                                                                                            
		cR104 += cCodTit                                                                                    //32 Identificacao do Titular na Origem                                                                                                                                                                                                                                                                                                                                                                                                                                                             
		cR104 += substr((TRB->BA1_NOMUSR+space(120)),1,120)                                              	//33 Nome Completo do Beneficiario                                                                                                                                                                                                              
        cR104 += substr((TRB->BTS_NRCRNA+space(15)),1,15)                                                	//34 Numero do Cartao Nacional de Saude do Beneficiario                                                                                                                                                                                          
        cR104 += padr(TRB->BA1_MAE,70)                                                                   	//35 Nome da Mae                                                                                                                                                                                                                                 
        cR104 += strzero(Val(TRB->BA1_PISPAS),11)                                                        	//36 Numero do Pis/pasep                                                                                                                                                                                                                         
        cR104 += padr(TRB->BI3_CODPTU,3)                                                                 	//37 Codigo do Plano de Intercambio do Beneficiario                                                                                                                                                                                              
        cR104 += cSegPlano                                                                                  //38 Segmentacao do Plano                                                                                                                                                                                                                        
        cR104 += iif(TRB->TIPO == 'C',TRB->VIGINI,space(8))                                                 //39 Indicador de Ini­cio do Compartilhamento de Risco                                                                                                                                                                                           
        cR104 += cRN412                                                                              		//40 Indicador de Exclusã£o Proveniente da Rn412                                                                                                                                                                                                 
        
        if R04->CODEMP <> TRB->BA1_CODEMP .or. R04->CODPLA <> TRB->BI3_CODIGO .or. R04->MATRIC <> cMatric
			R04->(recLock("R04",.T.))			
				R04->CODEMP 	:= TRB->BA1_CODEMP
		    	R04->CODPLA 	:= TRB->BI3_CODIGO
		    	R04->MATRIC 	:= cMatric
				R04->R104  		:= cR104							
			R04->(msUnlock()) 		
			nReg104 ++
			if TRB->TIPO == 'C'
				flgB5F("TRB")
			endif
		endif        
         
        //Variaveis relacionadas ao registro R105 - Carencias Beneficiarios           
		aVetCarenc := {}
		aRetCarenc := PLSCLACAR(TRB->BA1_CODINT,TRB->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),/*dDataBase*/)
		
		if Len(aRetCarenc) > 0 .And. aRetCarenc[1]
			for nCont := 1 to len(aRetCarenc[2])
				if Len(aRetCarenc[2][nCont]) > 7 .And. !aRetCarenc[2][nCont][5] 
					if !Empty(aRetCarenc[2][nCont][8])
						nPosCar := ascan(aVetCarenc,{|x| alltrim(x[1]) == aRetCarenc[2][nCont][8]}) 
						if nPosCar > 0 
							if dtos(aRetCarenc[2][nCont][3]) > aVetCarenc[nPosCar][2] 
								aVetCarenc[nPosCar][2] := dtos(aRetCarenc[2][nCont][3])
							Endif
						else
							aadd(aVetCarenc,{aRetCarenc[2][nCont][8],dtos(aRetCarenc[2][nCont][3])})
						endif
					endif	
				endif	
			next    
		endif 
                                                                                                                                                                                
        //Grava R105 do arquivo temporario						                 
		if len(aVetCarenc) > 0
			For nCont := 1 to len(aVetCarenc)	
				cR105 := space(5)						  													// 01 Sequencial
				cR105 += space(3)						  													// 02 Tipo de Registro
				cR105 += aVetCarenc[nCont][1]             													// 03 Tipo da Cobertura
				cR105 += aVetCarenc[nCont][2]             													// 04 Data final da carência para a cobertura
				
				R05->(Reclock("R05",.T.))
		    	R05->CODEMP 	:= TRB->BA1_CODEMP
		    	R05->CODPLA 	:= TRB->BI3_CODIGO
		    	R05->MATRIC 	:= cMatric
				R05->R105  		:= cR105
				R05->(MsUnlock())    
				
			Next
		
        
        	if R05->CODEMP <> TRB->BA1_CODEMP .or. R05->CODPLA <> TRB->BI3_CODIGO .or. R05->MATRIC <> cMatric
				R05->(recLock("R05",.T.))			
					R05->CODEMP 	:= TRB->BA1_CODEMP
		    		R05->CODPLA 	:= TRB->BI3_CODIGO
		    		R05->MATRIC 	:= cMatric
					R05->R105  		:= cR105							
				R05->(msUnlock()) 		
				nReg105 ++
			endif 
     	Endif
		 
     	//Grava R107 do arquivo temporario	
       	cR107 := space(8)                                                                      				//01 Sequencial                                                                        
       	cR107 += space(3)                                                                              		//02 Tipo de Registro para os Arquivos de Troca de Informacoes Batch                   
       	cR107 += Padr(TRB->BA1_ENDERE+' '+TRB->BA1_NR_END,40)                                         		//03 Descrição do endereço principal
       	cR107 += Padr(TRB->BA1_BAIRRO,30)	                                                         		//04 Descrição do bairro
       	cR107 += Strzero(Val(TRB->BA1_CEPUSR),8)                                                      		//05 Número do CEP
       	cR107 += Padr(TRB->BA1_MUNICI,30)                                                              		//06 Descrição da Cidade
       	cR107 += Padr(TRB->BA1_ESTADO,2)                                                               		//07 Código da Unidade Federativa                                                       
       	cR107 += Strzero(Val(TRB->BA1_DDD),4)                                                         		//08 Número do DDD                                                        
       	cR107 += space(8)                                                                           		//09 Reservado para o futuro
       	cR107 += Replicate("0",4)                                                                          	//10 Número do ramal
       	cR107 += Strzero(Val(TRB->BA1_TELEFO),9)                                                      		//11 Número do telefone
       	cR107 += IIF(!Empty(TRB->BA1_NR_END),padr(TRB->BA1_NR_END,6),padr('S/N',6))                 		//12 Número na via pública
        
        if R07->CODEMP <> TRB->BA1_CODEMP .or. R03->CODPLA <> TRB->BI3_CODIGO .or. R07->MATRIC <> cMatric
			R07->(recLock("R07",.T.))			
				R07->CODEMP 	:= TRB->BA1_CODEMP
		    	R07->CODPLA 	:= TRB->BI3_CODIGO
		    	R07->MATRIC 	:= cMatric
				R07->R107  		:= cR107							
			R07->(msUnlock()) 		
			nReg107 ++
		endif                     
        
        
        //Grava R108 do arquivo temporario   
        cSql := " SELECT BF3_CODDOE, BF3_MESAGR, BF3_UNAGR, BF3_DATCPT  "  
	    cSql += " FROM " + RetSqlName("BF3") 
	    cSql +=  " WHERE "
	    cSql += " BF3_FILIAL = '"+xFilial("BF3")+"' AND "
	    cSql += " BF3_CODINT = '"+TRB->BA1_CODINT+"' AND "
	    cSql += " BF3_CODEMP = '"+TRB->BA1_CODEMP+"' AND "
	    cSql += " BF3_MATRIC = '"+TRB->BA1_MATRIC+"' AND "
	    cSql += " BF3_TIPREG = '"+TRB->BA1_TIPREG+"' AND "
	    cSql += " D_E_L_E_T_ = '' "
	     
	    cSql := ChangeQuery(cSql)   
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB108",.F.,.T.)

		if R08->CODEMP <> TRB->BA1_CODEMP .or. R08->CODPLA <> TRB->BI3_CODIGO .or. R08->MATRIC <> cMatric
			while !TRB108->(eof())    
				
				cR108 := space(8)						  														// 01 Sequencial
				cR108 += space(3)						  														// 02 Tipo de Registro
				cR108 += padl(TRB108->BF3_CODDOE,4)       														// 03 Codigo da preexistencia 
				cR108 += TRB108->BF3_DATCPT         															// 04 Data final da carência para a cobertura    
				                                      
		    	R08->(recLock("R08",.T.))			
					R08->CODEMP 	:= TRB->BA1_CODEMP
					R08->CODPLA 	:= TRB->BI3_CODIGO
					R08->MATRIC 	:= cMatric
					R08->R108  		:= cR108							
				R08->(msUnlock())
				nReg108++
		         
				TRB108->(dbskip())	     
		      
			enddo
			TRB108->(dbclosearea()) 
		endif
	    	    
		TRB->(dbSkip())
	enddo
	cR109 := space(8)                                                                             		//01 Numero Sequencial                                                                
	cR109 += space(3)                                                                                  	//02 Tipo de Registro                                                                 
	cR109 += strzero(nReg102,4)                                                                         //03 Total de Registro R102                                                           
	cR109 += strzero(nReg103,4)                                                                         //04 Total de Registro R103                                                           
	cR109 += strzero(nReg104,7)                                                                         //05 Total de Registro R104                                                           
	cR109 += '0000000'                                                                                  //06 Total de Inclusoes de Beneficiarios                                              
	cR109 += '0000000'                                                                                  //07 Total de Exclusoes de Beneficiarios                                              
	cR109 += '0000000'                                                                                  //08 Total de Alteracoes de Beneficiarios                                             
	cR109 += '0000000'                                                                                  //09 Total de Transferencias de Planos                                                
	cR109 += strzero(nReg105,7)                                                                         //10 Total de Registro R105                                                           
	cR109 += '0000000'                                                                                  //11 Total de Registro R106                                                           
	cR109 += strzero(nReg107,7)                                                                         //12 Total de Registro R107                                                          
	cR109 += strzero(nReg108,7)                                                                         //13 Total de Registro R108
	
	R09->(recLock("R09",.T.))
	R09->R109  	:= cR109							
	R09->(msUnlock()) 		
	
	cMsgArq	+= "[" + cOpeAnt + "] " + P100Gera(cOpeAnt,cDirNov,cCodLay) + CRLF	
	fechaTab(@oTempR02,@oTempR03,@oTempR04,@oTempR05,@oTempR07,@oTempR08,@oTempR09)
	criaTab(@oTempR02,@oTempR03,@oTempR04,@oTempR05,@oTempR07,@oTempR08,@oTempR09,cCodLay)
	
enddo

TRB->(dbclosearea())

aviso( "Resumo","Arquivo(s) gerado(s): " + CRLF + cMsgArq  ,{ "Ok" }, 2 )

fechaTab(@oTempR02,@oTempR03,@oTempR04,@oTempR05,@oTempR07,@oTempR08,@oTempR09)

return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} A100EstCiv
Retorna o estado civil no padrão do Manual do Intercambio

@author  Lucas Nonato
@version P12
@since   20/04/2018
/*/
//-------------------------------------------------------------------
function A100EstCiv(cEstCiv)
local cRetorno
	
    do Case
       	Case cEstCiv == "C"
       		cRetorno := "M"
       	Case cEstCiv == "D"
       		cRetorno := "D"
       	Case cEstCiv == "M"
       		cRetorno := "M"
       	Case cEstCiv == "Q"
       		cRetorno := "D"
       	Case cEstCiv == "S"
       		cRetorno := "S"
       	Case cEstCiv == "V"
       		cRetorno := "W"
       	Otherwise
       		cRetorno := "S"
    EndCase	

return cRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} getBlock
Retorna a data de bloqueio do beneficiario

@author  Lucas Nonato
@version P12
@since   20/04/2018
/*/
//-------------------------------------------------------------------
static function getBlock(cMatricula,cTipoReg,dFim,cRN412)
local cQryBloq	:= ""
local cDatBlo	:= ""

cRN412	:= Space(1)	

// Verifica se o usuario esta bloqueado.
cQryBloq  := " SELECT BCA_TIPO, BCA_DATA, BCA_MOTBLO, BCA_NIVBLQ, BCA_SOL412 FROM " + RetSQLName("BCA") + " BCA "
cQryBloq  += " WHERE BCA_FILIAL = '" + xFilial("BCA") + "' AND BCA_MATRIC = '" + cMatricula + "' AND"
cQryBloq  += " BCA_TIPREG = '" + cTipoReg + "' AND"
cQryBloq  += " BCA_DATA <= '" + dtos(dFim) + "' AND "	
cQryBloq  += " BCA.D_E_L_E_T_ <> '*' "
cQryBloq  += " ORDER BY R_E_C_N_O_, BCA_DATA"

cQryBloq := ChangeQuery(cQryBloq)   
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQryBloq),"BCAQRY",.F.,.T.)

while !BCAQRY->(eof())
	if BCAQRY->BCA_TIPO == "0" //Bloqueio
    	cDatBlo := BCAQRY->BCA_DATA
		cRN412	:= iif(BCAQRY->BCA_SOL412 == '1','S','N') 	
 	endif 
 	BCAQRY->(DbSkip())
enddo

BCAQRY->(dbclosearea())

return cDatBlo

//-------------------------------------------------------------------
/*/{Protheus.doc} A100CodDep
Retorna o código do dependente no padrão do Manual do Intercambio

@author  Lucas Nonato
@version P12
@since   20/04/2018
/*/
//-------------------------------------------------------------------
function A100CodDep(cTipReg, cGrauPa)
local cGraDep
	
//Alimenta codigo de dependecia PTU	
If cTipReg == "00"
	cGraDep := "00" //Titular
Else                   
   If Empty(cGrauPa)
       cGrauPa :=  cTipReg
    EndIf
	
    If BRP->(MsSeek(xFilial("BRP")+cGrauPa))
    	cGraDep := BRP->BRP_CODPTU
    Else                          
    	cGraDep := "60" //Outros dependentes
    Endif
Endif

return cGraDep

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSPTU100E
Retorna os dados referente ao endereço no padrão do Manual do Intercambio

@author  PLS TEAM
@version P12
@since   10/06/2014
/*/
//-------------------------------------------------------------------
function PLSPTU100E(cTipo)
local nFor
local cRet   := ""  
local cAux   := ""
local lAjust := .F.
BG9->(DbSetOrder(1))
If BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
	
    //Retorna o Numero	
	If cTipo == "N"    
		If BG9->BG9_TIPO == "1"   
		    
	 	    //Verifica se os ultimos caracteres sao numericos	   		
			For nFor := 1 to len(Alltrim(SA1->A1_END))
				If substr(Alltrim(SA1->A1_END),len(Alltrim(SA1->A1_END))-nFor+1,1) $ "0123456789"
					cAux += substr(Alltrim(SA1->A1_END),len(Alltrim(SA1->A1_END))-nFor+1,1)  
				Else
					Exit
				EndIf			
			Next  
			If !Empty(cAux)	
				For nFor := 1 to len(cAux)  
					cRet += substr(cAux,len(cAux)-nFor+1,1)	
				Next
			EndIf
	  	    cRet := padr(cRet,6)
	  	    
	  	ElseIf BG9->BG9_TIPO == "2" .And. !Empty(BA0->BA0_NUMEND)
	    	cRet := padr(BA0->BA0_NUMEND,6)
		Endif 
		
    	//padrao para o campo sem Numero e S/N   			
		If Empty(cRet)
			cRet := padr("S/N",6)
		EndIf	
	
    //Retorna o endereco	
	ElseIf cTipo == "E"    
		If BG9->BG9_TIPO == "1" 
			For nFor := 1 to len(Alltrim(SA1->A1_END))  
				If !substr(Alltrim(SA1->A1_END),len(Alltrim(SA1->A1_END))-nFor+1,1) $ "0123456789"   
					If nFor <> 1 
						lAjust := .T.
					EndIf
					Exit
				EndIf
		    Next  
		    If lAjust
		    	cRet := Alltrim(substr(Alltrim(SA1->A1_END),1,len(Alltrim(SA1->A1_END))-nFor)) 
		    	
			    //Remove virgula                                       					
					
				If substr(Alltrim(cRet),len(Alltrim(cRet)),1) == "," 
					cRet := substr(cRet,1,len(cRet)-1)
				EndIf  
				cRet := padr(cRet,40)
		    EndIf   
		   	
		    //Se nao ajustou utiliza todo conteudo do campo         					
				
		    If Empty(cRet) 
		    	cRet := substr((SA1->A1_END+space(40)),1,40)
		    EndIf    
		    
		ElseIf BG9->BG9_TIPO == "2"  
			cRet := substr((BA0->BA0_END+space(40)),1,40)
		Endif   

	EndIf
EndIf   
		
return(cRet)  

//-------------------------------------------------------------------
/*/{Protheus.doc} retCodEst
Retorna o código IBGE do estado no padrão do Manual do Intercambio

@author  PLS TEAM
@version P12
@since   21/09/2015
/*/
//-------------------------------------------------------------------                
static function retCodEst(cEst)
local cRet := "00"

Do Case
	Case cEst == "RO"
		cRet := "11"
	Case cEst == "AC"
		cRet := "12"
	Case cEst == "AM"
		cRet := "13"
	Case cEst == "RR"
		cRet := "14"
	Case cEst == "PA"
		cRet := "15"
	Case cEst == "AP"
		cRet := "16"
	Case cEst == "TO"
		cRet := "17"
	Case cEst == "MA"
		cRet := "21"
	Case cEst == "PI"
		cRet := "22"
	Case cEst == "CE"
		cRet := "23"
	Case cEst == "RN"
		cRet := "24"
	Case cEst == "PB"
		cRet := "25"
	Case cEst == "PE"
		cRet := "26"
	Case cEst == "AL"
		cRet := "27"   
	Case cEst == "SE"
		cRet := "28"
	Case cEst == "BA"
		cRet := "29"	
	Case cEst == "MG"
		cRet := "31"
	Case cEst == "ES"
		cRet := "32"
	Case cEst == "RJ"
		cRet := "33"
	Case cEst == "SP"
		cRet := "35"
	Case cEst == "PR"
		cRet := "41"
	Case cEst == "SC"
		cRet := "42"
	Case cEst == "RS"
		cRet := "43"
	Case cEst == "MS"
		cRet := "50"
	Case cEst == "MT"
		cRet := "51"
	Case cEst == "GO"
		cRet := "52"
	Case cEst == "DF"
		cRet := "53"
EndCase                              

return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} P100Gera
Gera o arquivo batch

@author  Lucas Nonato
@version P12
@since   20/04/2018
/*/
//-------------------------------------------------------------------
static function P100Gera(cUniEnv,cDirNov,cCodLay)
local cSeq 		:= ""
local cProxSeq	:= ""
local cNomArq	:= ""
local cUniOri	:= plsintpad()

If BA0->(MsSeek(xFilial("BA0")+cUniEnv))

	cSeq := BA0->BA0_A100

    If val(cSeq) < 9999
    	cProxSeq := strzero(val(cSeq)+1,4)
    	cSeq     := cProxSeq
    Else
    	cProxSeq := "0000"
    	cSeq     := "9999"
    Endif
	
	BA0->(Reclock("BA0",.F.))
	BA0->BA0_A100 := cProxSeq
	BA0->(MsUnlock())
	
	cNomArq := "U" + substr(cUniOri,2,3) + cSeq + "." + substr(cUniEnv,2,3)
	R02->(dbgotop())
	R03->(dbgotop())
	R04->(dbgotop())
	R05->(dbgotop())
	R07->(dbgotop())
	R08->(dbgotop())
	R09->(dbgotop())	

	PlsPTU(cCodLay,cNomArq,cDirNov,.f.)
	
endif

return alltrim(cDirNov) + cNomArq

//-------------------------------------------------------------------
/*/{Protheus.doc} criaTab
Cria as tabelas temporarias

@author  Lucas Nonato
@version P12
@since   20/04/2018
/*/
//-------------------------------------------------------------------
static function criaTab(oTempR02,oTempR03,oTempR04,oTempR05,oTempR07,oTempR08,oTempR09,cCodLay)

local aStru102   := {}  
local aStru103   := {}  
local aStru104   := {} 
local aStru105   := {} 
local aStru107   := {}
local aStru108   := {}
local aStru109   := {}

//Cria arquivo temporario 102	
DE0->(MsSeek(xFilial("DE0")+cCodLay+'R102'))
aadd(aStru102,{"CODEMP","C",4,0})
aadd(aStru102,{"R102" ,"C",DE0->DE0_TAMREG,0})

oTempR02 := FWTemporaryTable():New( "R02" )
oTempR02:SetFields( aStru102 )
oTempR02:AddIndex( "INDR02",{ "CODEMP" } )

if( select( "R02" ) > 0 )
	R02->( dbCloseArea() )
endIf

oTempR02:Create()
R02->(DbSetorder(1)) 

//Cria arquivo temporario 103	
DE0->(MsSeek(xFilial("DE0")+cCodLay+'R103'))
aadd(aStru103,{"CODEMP","C",4,0})
aadd(aStru103,{"CODPLA","C",4,0})
aadd(aStru103,{"R103" ,"C",DE0->DE0_TAMREG,0})

oTempR03 := FWTemporaryTable():New( "R03" )
oTempR03:SetFields( aStru103 )
oTempR03:AddIndex( "INDR03",{ "CODEMP", "CODPLA" } )

if( select( "R03" ) > 0 )
	R03->( dbCloseArea() )
endIf

oTempR03:Create()
R03->(DbSetorder(1)) 

//Cria arquivo temporario 104	
DE0->(MsSeek(xFilial("DE0")+cCodLay+'R104'))
aadd(aStru104,{"CODEMP","C",4,0})
aadd(aStru104,{"CODPLA","C",4,0})
aadd(aStru104,{"MATRIC","C",17,0})
aadd(aStru104,{"R104" ,"C",DE0->DE0_TAMREG,0})

oTempR04 := FWTemporaryTable():New( "R04" )
oTempR04:SetFields( aStru104 )
oTempR04:AddIndex( "INDR04",{ "CODEMP", "CODPLA", "MATRIC" } )

if( select( "R04" ) > 0 )
	R04->( dbCloseArea() )
endIf

oTempR04:Create()
R04->(DbSetorder(1))

//Cria arquivo temporario 105	
DE0->(MsSeek(xFilial("DE0")+cCodLay+'R105'))
aadd(aStru105,{"CODEMP","C",4,0})
aadd(aStru105,{"CODPLA","C",4,0})
aadd(aStru105,{"MATRIC","C",13,0})
aadd(aStru105,{"R105" ,"C",DE0->DE0_TAMREG,0})


oTempR05 := FWTemporaryTable():New( "R05" )
oTempR05:SetFields( aStru105 )
oTempR05:AddIndex( "INDR05",{ "CODEMP", "CODPLA", "MATRIC" } )

if( select( "R05" ) > 0 )
	R05->( dbCloseArea() )
endIf

oTempR05:Create()
R05->(DbSetorder(1)) 

//Cria arquivo temporario 107	
DE0->(MsSeek(xFilial("DE0")+cCodLay+'R107'))
aadd(aStru107,{"CODEMP","C",4,0})
aadd(aStru107,{"CODPLA","C",4,0})
aadd(aStru107,{"MATRIC","C",17,0})
aadd(aStru107,{"R107" ,"C",DE0->DE0_TAMREG,0})

oTempR07 := FWTemporaryTable():New( "R07" )
oTempR07:SetFields( aStru107 )
oTempR07:AddIndex( "INDR07",{ "CODEMP", "CODPLA", "MATRIC" } )

if( select( "R07" ) > 0 )
	R07->( dbCloseArea() )
endIf

oTempR07:Create()
R07->(DbSetorder(1)) 

//Cria arquivo temporario 108	
DE0->(MsSeek(xFilial("DE0")+cCodLay+'R108'))
aadd(aStru108,{"CODEMP","C",4,0})
aadd(aStru108,{"CODPLA","C",4,0})
aadd(aStru108,{"MATRIC","C",17,0})
aadd(aStru108,{"R108" ,"C",DE0->DE0_TAMREG,0})

oTempR08 := FWTemporaryTable():New( "R08" )
oTempR08:SetFields( aStru108 )
oTempR08:AddIndex( "INDR08",{ "CODEMP", "CODPLA", "MATRIC" } )

if( select( "R08" ) > 0 )
	R08->( dbCloseArea() )
endIf

oTempR08:Create()
R08->(DbSetorder(1)) 

//Cria arquivo temporario 109	
DE0->(MsSeek(xFilial("DE0")+cCodLay+'R109'))
aadd(aStru109,{"R109" ,"C",DE0->DE0_TAMREG,0})

oTempR09 := FWTemporaryTable():New( "R09" )
oTempR09:SetFields( aStru109 )

if( select( "R09" ) > 0 )
	R09->( dbCloseArea() )
endIf

oTempR09:Create()

return

//-------------------------------------------------------------------
/*/{Protheus.doc} criaTab
Fecha as tabelas temporarias

@author  Lucas Nonato
@version P12
@since   20/04/2018
/*/
//-------------------------------------------------------------------
static function fechaTab(oTempR02,oTempR03,oTempR04,oTempR05,oTempR07,oTempR08,oTempR09)

oTempR02:delete() 
oTempR03:delete() 
oTempR04:delete() 
oTempR05:delete() 
oTempR07:delete() 
oTempR08:delete() 
oTempR09:delete() 

return

//-------------------------------------------------------------------
/*/{Protheus.doc} flgB5F
Retorna o código da abrangencia do plano de acordo com o manual do intercambio.

@author  Lucas Nonato
@version P12
@since   20/04/2018
/*/
//-------------------------------------------------------------------
static function A100Abrange(cCodAbra)                                      
local cAbrang := "0"

if BF7->( MsSeek(xFilial("BF7")+cCodAbra) )
	cAbrang := Substring(Alltrim(Str(Val(BF7->BF7_CODEDI))),1,1)
endif
   
return cAbrang

//-------------------------------------------------------------------
/*/{Protheus.doc} flgB5F
Faz o flag na tabela B4F como ja enviado.

@author  Lucas Nonato
@version P12
@since   20/04/2018
/*/
//-------------------------------------------------------------------
static function flgB5F(cAlias)

//B5F_FILIAL, B5F_OPEORI, B5F_OPEHAB, B5F_CODINT, B5F_CODEMP, B5F_MATRIC, B5F_TIPREG, B5F_DIGITO, B5F_VIGINI
if B5F->(msseek(xFilial("B5F") + (cAlias)->( BA1_CODINT + OPEDES + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO + VIGINI) ))
	B5F->(recLock("B5F",.F.))
		B5F->B5F_STATUS = '2'
	B5F->(msUnlock())
endif 

return
