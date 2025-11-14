#Include 'Protheus.ch'

Function SmBankRule(cCod)
Local oRet

If cCod == "B399"  // HSBC 
	oRet := HSBCRule():New()
EndIf

If cCod == "B001"  // Banco do Brasil
	oRet := BBRule():New()
EndIf

If cCod == "B104"  // Caixa Econômica Federal
	oRet := CaixaRule():New()
EndIf

If cCod == "B033"  // Santander
	oRet := SantanderRule():New()
EndIf

If cCod == "B756"  // Sicoob
	oRet := SicoobRule():New()
EndIf

If cCod == "B748"  // Sicredi
	oRet := SicrediRule():New()
EndIf

If cCod == "B004"  // Bco Nordeste
	oRet := NordesteRule():New()
EndIf

If cCod == "B085"  // Cecred
	oRet := CecredRule():New()
EndIf

If cCod == "B041"  // BANCO DO ESTADO DO RIO GRANDE DO SUL - BANRISUL
	oRet := BANRISULRule():New()
EndIf

Return oRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BankRule

Classe genérica com regra dos bancos

@author Rafael Machado
@since 27/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
CLASS BankRule
METHOD New() CONSTRUCTOR
METHOD CodBarras()
METHOD Digitavel()
METHOD GetDate(dData)
METHOD Agencia()
METHOD DataValor(dData, nValor)
METHOD ContaCob()
METHOD Convenio()
METHOD Carteira()
METHOD VariaCart()
METHOD InstrMora()

ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} New

Construtor

@author Rafael Machado
@since 27/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD New() CLASS BankRule
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} GetDate

Função que calcula o vencimento

@author Rafael Machado
@since 27/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD GetDate(dData) CLASS BankRule

//-- Dias decorridos entre a data base (07/10/1997 - Instituída pelo Banco Central) e a data de vencimento. 
Return AllTrim(Str(dData - StoD("19971007")))   

//-------------------------------------------------------------------
/*/{Protheus.doc} Agencia

Função que retorna o nro da agência informada no título.

@author Rafael Machado
@since 27/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD Agencia() CLASS BankRule

Return Alltrim(SE1->E1_AGENCIA)

//-------------------------------------------------------------------
/*/{Protheus.doc} ContaCob

Retorna o nro da conta cobrança informada no título.

@author Rafael Machado
@since 27/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD ContaCob() CLASS BankRule

Return Alltrim(SE1->E1_CONTA)

//-------------------------------------------------------------------
/*/{Protheus.doc} DataValor

Função que retorna o período de vencimento + Valor do título

@author Rafael Machado
@since 27/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD DataValor(dData, nValor) CLASS BankRule

Return self:GetDate(dData)+StrZero(nValor*100,10)


//-------------------------------------------------------------------
/*/{Protheus.doc} Convenio

Função que retorna o número do convenio banco/empresa.

@author Rafael Machado
@since 27/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD Convenio() CLASS BankRule

Return IIF(EMPTY(SE1->E1_CONTRA),Alltrim(SE1->(Posicione("SE4",1,E1_BANCO+E1_AGENCIA+E1_CONTA,"E4_CONTRA"))),Alltrim(SE1->E1_CONTRA))

//-------------------------------------------------------------------
/*/{Protheus.doc} Carteira

Função que retorna a operação de crédito (Carteira)

@author Rafael Machado
@since 02/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD Carteira() CLASS BankRule

Return Alltrim(SE1->(Posicione("SE4",1,E1_BANCO+E1_AGENCIA+E1_CONTA,"E4_CNTCRE")))


//-------------------------------------------------------------------
/*/{Protheus.doc} VariaCart

Função que retorna a Variação da Carteira

@author Rafael Machado
@since 02/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD VariaCart() CLASS BankRule

Return Alltrim(SE1->(Posicione("SE4",1,E1_BANCO+E1_AGENCIA+E1_CONTA,"E4_VARIA")))



//-------------------------------------------------------------------
/*/{Protheus.doc} InstrMora
Monta a instrução de mora

@author Rafael Santos Machado
@since 07/07/2014
/*/
//-------------------------------------------------------------------

METHOD InstrMora() CLASS BankRule
Local cRet       := ""

cRet := 	IIF(	SE1->E1_TXJUROS > 0 .AND. SE1->E1_TPJUROS == "1",;
					"APÓS VENCIMENTO COBRAR MORA DE R$ "+;
					AllTrim(Transform(SE1->E1_SALDO*SE1->E1_TXJUROS/100,PesqPict("SE1","E1_SALDO")))+" AO DIA.",;
					IIF(	SE1->E1_TXJUROS > 0 .AND. SE1->E1_TPJUROS == "2",;
							"APÓS VENCIMENTO COBRAR MORA DE R$ "+;
							AllTrim(Transform(SE1->E1_SALDO*SE1->E1_TXJUROS/100,PesqPict("SE1","E1_SALDO")))+" AO MÊS","";
						);
				)	
				
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} HSBCRule

Classe para representar a regra do banco HSBC

@author Rafael Machado
@since 27/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------

CLASS HSBCRule FROM BankRule

METHOD New() CONSTRUCTOR
METHOD CodBarras()
METHOD Digitavel()
METHOD DAC()

ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} New

Construtor HSBC

@author Rafael Machado
@since 27/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD New() CLASS HSBCRule
_Super:New()

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} CodBarras

Função que retorna o código de barras (banco HSBC)

@author Rafael Machado
@since 27/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD CodBarras() CLASS HSBCRule
Local cConvenio  := self:Convenio()
Local cBancMoed  := SE1->E1_BANCO + "9"
Local cDataVal   := self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO)
Local cDigCont   := POSICIONE("SA6",1,SE1->(E1_BANCO + E1_AGENCIA + E1_CONTA),"A6_DVCTA")
Local cAgeCont   := self:Agencia() + self:ContaCob() + cDigCont
Local cNossoNum  := RIGHT(Alltrim(SE1->E1_NUMBCO),5)
Local cCarteira  := self:Carteira() + "1"
Local cDac       := "" 
Local cRet       := ""
Local cMod11     := modulo11(cConvenio + cNossoNum,2,7)


cDac := cBancMoed + cDataVal + cConvenio + ;
			cNossoNum + cMod11 + cAgeCont +;
			cCarteira
			
cDac := modulo11(cDac)
cDac := IIF(cDac $ "0|1|10", "1", cDac)	
						   
cRet := cBancMoed + cDac + cDataVal + ;
		 cConvenio + cNossoNum + cMod11 + ;
		 cAgeCont + cCarteira 

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Digitavel

Função que retorna a linha digitável (banco HSBC)

@author Rafael Machado
@since 27/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD Digitavel() CLASS HSBCRule

Local cConvenio  := self:Convenio()
Local cAgencia   := self:Agencia()
Local cAgeCob    := self:Agencia()+ self:ContaCob() + self:Carteira()+ "1"
Local cNroBco    := RIGHT(AllTrim(SE1->E1_NUMBCO), 5)
Local cMod11     := modulo11(cConvenio+cNroBco,2,7)
Local cRet       := ""
Local cDvta	   := POSICIONE("SA6",1,SE1->(E1_BANCO + E1_AGENCIA + E1_CONTA),"A6_DVCTA")
Local cContcompl := SUBSTR(cAgeCob, 5,5) + cDvta
Local cBanco	   := SE1->E1_BANCO + "9"
   
// Banco + Modeda	    5 primeiros numeros do range com "." (EX. 1.1111)			    DV da linha
cRet := cBanco + Alltrim(LEFT(cConvenio,1) + "." + SUBSTR(cConvenio,2,20)) + Modulo10(cBanco+cConvenio) + " "
//	Número sequencial com DV (modulo 11)		+	Agencia bancaria		
cRet += cNroBco + "." + cMod11 + cAgencia	
// DV da linha anterior
cRet += modulo10(cNroBco+ cMod11 + cAgencia) + " "
// Conta corrente "." Digito da conta		+	Código da carteira + "1"
cRet += SUBSTR(cContcompl, 1, 5	) + "." + cDvta + SUBSTR(cAgeCob, 10, 3)
// DV da linha anterior
cRet += modulo10(cContcompl + SUBSTR(cAgeCob, 10, 3)) + " "
// DAC de todo o boleto (sem "." e " ")
cRet += self:DAC(cConvenio, cAgencia, cNroBco, cAgeCob) + " "
// Fator de vencimento (4 digitos) + Valor doc (10 digitos)
cRet += self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} DAC

Função que retorna o DAC (banco HSBC)

@author Rafael Machado
@since 27/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD DAC(cConvenio, cAgencia, cNroBco, cAgeCob) CLASS HSBCRule
Local cRet        := ""
Local cDvta	    := POSICIONE("SA6",1,SE1->(E1_BANCO + E1_AGENCIA + E1_CONTA),"A6_DVCTA")
Default cConvenio := self:Convenio()
Default cAgencia  := self:Agencia()
Default cNroBco   := RIGHT(AllTrim(SE1->E1_NUMBCO), 5)

cRet := SE1->E1_BANCO+"9"
cRet += self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO) + cConvenio + cNroBco
cRet += modulo11(cConvenio+cNroBco,2,7)
cRet += SUBSTR(cAgeCob,1 ,4) + SUBSTR(cAgeCob, 5, 5) + cDvta + SUBSTR(cAgeCob, 10, 3)
cRet := modulo11(cRet) 
cRet := IIF(cRet $ "0|1|10", "1", cRet)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BBRule

Classe para representar a regra do Banco do Brasil.

@author Rafael Machado
@since 31/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------

CLASS BBRule FROM BankRule

METHOD New() CONSTRUCTOR
METHOD CodBarras()
METHOD Digitavel()

ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} New

Construtor BB

@author Rafael Machado
@since 31/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD New() CLASS BBRule
_Super:New()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CodBarras

Função que retorna o código de barras (Banco do Brasil)

@author Rafael Machado
@since 31/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD CodBarras() CLASS BBRule
Local cMod11     := ""
Local cRet       := ""
Local cPartCod   := ""
Local cConvenio  := self:Convenio()

//Trecho final do código utilizado para o cálculo do módulo 11
cPartCod := self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO)+"000000"+cConvenio+;
					SUBSTR(SE1->E1_NUMBCO,6,10)+self:Carteira()
					
//Dígito verificador geral do código de barras
cMod11 := modulo11(+"0019"+cPartCod)

cRet := SE1->E1_BANCO+"9"
cRet += IIF(cMod11 $ "0|10","1",cMod11)
cRet += cPartCod

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} Digitavel

Função que retorna a linha digitável (Banco do Brasil)

@author Rafael Machado
@since 02/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD Digitavel() CLASS BBRule      
Local cCodBar    := self:CodBarras()
Local cRet       := ""

cRet := LEFT(cCodBar, 4) + SUBSTR(cCodBar, 20, 1) + "." + SUBSTR(cCodBar, 21, 4) + MODULO10(LEFT(cCodBar, 4) + SUBSTR(cCodBar, 20, 5)) + " "
cRet += SUBSTR(cCodBar, 25, 5) + "." + SUBSTR(cCodBar, 30, 5) + MODULO10(SUBSTR(cCodBar, 25, 10)) + " "
cRet += SUBSTR(cCodBar, 35, 5) + "." + SUBSTR(cCodBar, 40, 5) + MODULO10(SUBSTR(cCodBar, 35, 10)) + " "
cRet += SUBSTR(cCodBar, 5, 1) + " "
cRet += SUBSTR(cCodBar, 6, 4) + SUBSTR(cCodBar, 10, 10)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CaixaRule

Classe para representar a regra do Banco Caixa Econômica Federal

@author Rafael Machado
@since 03/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------

CLASS CaixaRule FROM BankRule

METHOD New() CONSTRUCTOR
METHOD CodBarras()
METHOD Digitavel()

ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} New

Construtor Caixa

@author Rafael Machado
@since 03/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD New() CLASS CaixaRule
_Super:New()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CodBarras

Função que retorna o código de barras (Caixa Econômica Federal)

@author Rafael Machado
@since 31/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD CodBarras() CLASS CaixaRule
Local cNossNum   := Alltrim(SE1->E1_CART) + "4" + SE1->E1_NUMBCO
Local cNossNum11 := SubStr(cNossNum,1,1)
Local cNossNum21 := SubStr(cNossNum,2,1)  
Local cNossNum33 := SubStr(cNossNum,3,3)  
Local cNossNum63 := SubStr(cNossNum,6,3)       
Local cNossNum99 := SubStr(cNossNum,9,9) 
Local cBcoMoeda  := SE1->E1_BANCO+"9"   
Local cConvenio  := RIGHT(self:Convenio(),6)        
Local cDvConta   := "" 
Local nDvCpLiv   := "" 
Local cMod11     := ""
Local cRet       := ""

//Calculo do dígito verificador da conta                        
cDVConta := MODULO11(cConvenio)

//Calculo do dígito verificador do campo livre
nDvCpLiv := MODULO11(cConvenio+cDvConta+cNossNum33+cNossNum11+cNossNum63+cNossNum21+cNossNum99)

cMod11 := MODULO11(cBcoMoeda+self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO)+ cConvenio + cDVConta +;
			cNossNum33 + cNossNum11 + cNossNum63 + cNossNum21 + cNossNum99 + nDvCpLiv) 


cRet := cBcoMoeda + (IIF(cMod11 $ "0|1|10","1",cMod11))
cRet += self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO) + cConvenio + cDVConta
cRet += cNossNum33 + cNossNum11 + cNossNum63 + cNossNum21 + cNossNum99 + nDvCpLiv 

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Digitavel

Função que retorna a linha digitável (Caixa Econômica Federal)

@author Rafael Machado
@since 06/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD Digitavel() CLASS CaixaRule
Local cCodBar    := self:CodBarras()
Local cRet       := ""

cRet := LEFT(cCodBar, 4) + SUBSTR(cCodBar, 20, 1) + "." + SUBSTR(cCodBar, 21, 4) + MODULO10(LEFT(cCodBar, 4) + SUBSTR(cCodBar, 20, 5)) + " "
cRet += SUBSTR(cCodBar, 25, 5) + "." + SUBSTR(cCodBar, 30, 5) + MODULO10(SUBSTR(cCodBar, 25, 10)) + " "
cRet += SUBSTR(cCodBar, 35, 5) + "." + SUBSTR(cCodBar, 40, 5) + MODULO10(SUBSTR(cCodBar, 35, 10)) + " "
cRet += SUBSTR(cCodBar, 5, 1) + " "
cRet += SUBSTR(cCodBar, 6, 4) + SUBSTR(cCodBar, 10, 10)

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} SantanderRule

Classe para representar a regra do Banco Santander

@author Rafael Machado
@since 06/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------

CLASS SantanderRule FROM BankRule

METHOD New() CONSTRUCTOR
METHOD Digitavel()
METHOD CodBarras()

ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} New

Construtor Santander

@author Rafael Machado
@since 06/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD New() CLASS SantanderRule
_Super:New()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Digitavel

Função que retorna a linha digitável (Banco Santander)

@author Rafael Machado
@since 06/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD Digitavel() CLASS SantanderRule
Local cNossoNum  := RIGHT(Alltrim(SE1->E1_NUMBCO),12)
Local cModNN	   := modulo11(cNossoNum,2,9)
Local cConvenio  := self:Convenio()  
Local cCarteira  := self:Carteira()
Local cBcoMoeda  := SE1->E1_BANCO+"9"
Local cRet       := ""
Local cMod11     := ""
Local cCedente   := POSICIONE("SA6",1,SE1->(E1_BANCO + E1_AGENCIA + E1_CONTA),"A6_CEDENTE")
Local cCedTransf := IIF(EMPTY(Alltrim(cCedente)), cConvenio, cCedente)
Local cDigitoVer := ""

cMod11 := MODULO11(cBcoMoeda+self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO)+"9"+;
			cCedTransf + cNossoNum + cModNN + "0" + cCarteira)
			
cDigitoVer := Modulo11(cBcoMoeda + self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO) + "9" +;
				cCedTransf + cNossoNum + cModNN + "0" + cCarteira ,2,9)

cRet := cBcoMoeda + "9" + "." + Alltrim(LEFT(cCedTransf,4)) 
cRet += Modulo10(cBcoMoeda + "9" + LEFT(cCedTransf,4))+" " 
cRet += SUBSTR(cCedTransf,5)+ LEFT(cNossoNum, 2)+"." + SUBSTR(cNossoNum,3,5)
cRet += Modulo10(SUBSTR(cCedTransf,5) + LEFT(cNossoNum, 2) + SUBSTR(cNossoNum,3,5)) + " " 
cRet += RIGHT(cNossoNum, 5)+ "." + cModNN + "0" + cCarteira
cRet += MODULO10(RIGHT(cNossoNum, 5) + cModNN + "0" + cCarteira) + " "
cRet += IIF(cMod11 $ "0|1|10","1",cMod11) + " "
cRet += self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CodBarras

Função que retorna o código de barras (Banco Santander)

@author Rafael Machado
@since 06/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD CodBarras() CLASS SantanderRule
Local cNumBco412 := RIGHT(Alltrim(SE1->E1_NUMBCO),12)
Local cConvenio  := self:Convenio() 
Local cCarteira  := self:Carteira()
Local cBcoMoeda  := SE1->E1_BANCO+"9"
Local cRet       := ""
Local cMod11     := ""
Local cCedente   := POSICIONE("SA6",1,SE1->(E1_BANCO + E1_AGENCIA + E1_CONTA),"A6_CEDENTE")

cMod11 := MODULO11(cBcoMoeda+self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO)+"9"+;
			IIF(EMPTY(cCedente),cConvenio,cCedente) + RIGHT(Alltrim(SE1->E1_NUMBCO),12)+;
			MODULO11(cNumBco412) + "0"+cCarteira)

cRet := cBcoMoeda+IIF(cMod11 $ "0|1|10","1",cMod11)
cRet += self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO)+"9"+ IIF(EMPTY(cCedente),cConvenio,cCedente)
cRet += cNumBco412+MODULO11(cNumBco412)+"0"+cCarteira

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} SicoobRule

Classe para representar a regra do Sicoob

@author Rafael Machado
@since 25/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------

CLASS SicoobRule FROM BankRule

METHOD New() CONSTRUCTOR
METHOD Digitavel()
METHOD CodBarras()

ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} New

Construtor Sicoob

@author Rafael Machado
@since 25/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD New() CLASS SicoobRule
_Super:New()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CodBarras

Função que retorna o código de barras (Sicoob)

@author Rafael Machado
@since 25/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD CodBarras() CLASS SicoobRule
Local cCart      := IIF(EMPTY(Alltrim(SE1->E1_SITUACA)),"1",;
						Alltrim(SE1->E1_SITUACA))                     // Tipo de carteira
Local cAgenc     := self:Agencia()                                 // Sequencial de 5 dígitos do E1_NUMBCO
Local cModcob    := "0" + Alltrim(SE1->E1_CART)                    // Modalidade de cobrança
Local cConvenio  := self:Convenio()                                // Convenio
Local cNossNum   := Padl(Alltrim(RIGHT(SE1->E1_NUMBCO, 7)),7, "0") // Sequencial de 5 dígitos do E1_NUMBCO
Local cParcela   := ""
Local cPartCod   := ""
Local cMod11     := ""
Local cRet       := ""

cNossNum += SmDVNN756(cAgenc,cConvenio,cNossNum)

//Se o título tiver parcela única é definido o valor 001
If EMPTY(SE1->E1_PARCELA) .OR. Alltrim(SE1->E1_PARCELA) == "0" 
	cParcela := "001"
Else
	cParcela := "0" + Alltrim(SE1->E1_PARCELA)
	If LEN(cParcela) < 3
		cParcela := "0" + cParcela 
	EndIf
EndIf

//Trecho final do código utilizado para o cálculo do módulo 11
cPartCod := self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO) + cCart + cAgenc + cModcob +;
				cConvenio + cNossNum + cParcela

//Dígito verificador geral do código de barras				
cMod11 := modulo11(SE1->E1_BANCO+"9"+cPartCod)

cRet := SE1->E1_BANCO+"9"
cRet += IIF(cMod11 $ "0|10","1",cMod11)
cRet += cPartCod

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} Digitavel

Função que retorna a linha digitável (Sicoob)

@author Rafael Machado
@since 25/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD Digitavel() CLASS SicoobRule
Local cConvenio  := self:Convenio()                                // Convênio
Local cAgenc     := self:Agencia()                                 // Agência
Local cCart      := IIF(EMPTY(Alltrim(SE1->E1_SITUACA)),"1",;
						Alltrim(SE1->E1_SITUACA))                     // Tipo de carteira  
Local cModcob    := "0" + Alltrim(SE1->E1_CART)                    // Modalidade de cobrança
Local cNossNum   := Padl(Alltrim(RIGHT(SE1->E1_NUMBCO, 7)),7, "0") // Sequencial de 8 dígitos do E1_NUMBCO
Local cParcela   := ""
Local cMod11     := ""
Local cRet       := ""

cNossNum += SmDVNN756(cAgenc,cConvenio,cNossNum)

//Se o título tiver parcela única é definido o valor 001
If EMPTY(SE1->E1_PARCELA) .OR. Alltrim(SE1->E1_PARCELA) == "0" 
	cParcela := "001"
Else
	cParcela := "0" + Alltrim(SE1->E1_PARCELA)
	If LEN(cParcela) < 3
		cParcela := "0" + cParcela 
	EndIf
EndIf

//Dígito verificador do código de barras
cMod11 := Modulo11(SE1->E1_BANCO + "9" + self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO) + cCart + cAgenc+;
			cModcob + cConvenio + cNossNum + cParcela)

cRet := SE1->E1_BANCO + "9" + cCart + "." + cAgenc + Modulo10(SE1->E1_BANCO+"9"+cCart+cAgenc)+" "
cRet += cModcob + LEFT(cConvenio,3)+ "." + SUBSTR(cConvenio,4) + LEFT(cNossNum,1) + Modulo10(cModcob + cConvenio + LEFT(cNossNum,1))+" " 
cRet += SUBSTR(cNossNum,2,5) + "." + SUBSTR(cNossNum,7) + cParcela + Modulo10(SUBSTR(cNossNum,2) + cParcela)+" "
cRet += IIF(cMod11 $ "0|1|10","1", cMod11)+" "
cRet += self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO)


Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} SicrediRule

Classe para representar a regra do Sicredi

@author Rafael Machado
@since 28/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------

CLASS SicrediRule FROM BankRule

METHOD New() CONSTRUCTOR
METHOD NossoNum()
METHOD Digitavel()
METHOD CodBarras()

ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} New

Construtor Sicredi

@author Rafael Machado
@since 28/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD New() CLASS SicrediRule
_Super:New()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} NossoNum

Função que retorna o nosso número do Sicredi

@author Rafael Machado
@since 28/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD NossoNum() CLASS SicrediRule
Local cAno       := RIGHT(DtoC(Date()), 2)                          // Ano
Local cSequenc   := Padl(Alltrim(RIGHT(SE1->E1_NUMBCO, 5)),5, "0")  // Sequencial de 5 dígitos do E1_NUMBCO
Local cAgenc     := self:Agencia()                                  // Agencia do beneficiário
Local cConta     := self:ContaCob()                                 // Conta do beneficiário
Local cIndGerNN  := "2"                                             // Indicador de geração do nosso número
Local cPostBen   := "13"                                            // Posto do beneficiário
Local cRet       := ""

cRet:= cAno + "/" + cIndGerNN + cSequenc + "-" +;
		 MODULO11(cAgenc + cPostBen + cConta + cAno + cIndGerNN + cSequenc )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CodBarras

Função que retorna o código de barras (Sicredi)

@author Rafael Machado
@since 28/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD CodBarras() CLASS SicrediRule
Local cAgenc     := self:Agencia()                    // Agência
Local cContaCob  := self:ContaCob()                   // Conta do Beneficiário
Local cNossNum   := self:NossoNum()                   // Nosso número
Local cCart      := Alltrim(SE1->E1_CART)             // Tipo de carteira
Local cVlrDOc    := IIF(SE1->E1_SALDO > 0, "1", "0")  // Se o saldo não for zero, atribui-se o valor 1
Local cDVCampL   := ""
Local cPartCod   := ""
Local cMod11     := ""
Local cRet       := ""

//Calculo do dígito verificador do campo livre
cDVCampL := MODULO11(cCart + "1" + SmJustDig(cNossNum) + cAgenc + "13" + cContaCob + cVlrDOc + "0" )

//Trecho final do código utilizado para o cálculo do módulo 11
cPartCod := self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO) + cCart + "1" + SmJustDig(cNossNum) + ;
				cAgenc + "13" + cContaCob + cVlrDOc + "0" + cDVCampL

//Dígito verificador geral do código de barras					
cMod11 := modulo11(SE1->E1_BANCO+"9"+cPartCod)

cRet := SE1->E1_BANCO+"9"
cRet += IIF(cMod11 $ "0|10","1",cMod11)
cRet += cPartCod

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} Digitavel

Função que retorna a linha digitável (Sicredi)

@author Rafael Machado
@since 28/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD Digitavel() CLASS SicrediRule
Local cAgenc     := self:Agencia()                                 // Agência
Local cContaCob  := self:ContaCob()                                // Conta do beneficiário 
Local cNossNum   := self:NossoNum()                                // Nosso número
Local cCart      := Alltrim(SE1->E1_CART)                          // Tipo de carteira
Local cVlrDOc    := IIF(SE1->E1_SALDO > 0, "1", "0")               // Se o saldo não for zero, atribui-se o valor 1
Local cFatVenSld := self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO) // Fator de vencimento e Valor do Documento
Local cCampoL    := ""
Local cDVCampL   := ""
Local cMod11     := ""
Local cRet       := ""

//Campo livre do código de barras
cCampoL := cCart + "1" + SmJustDig(cNossNum) + cAgenc + "13" + cContaCob + cVlrDOc + "0"

//Calculo do dígito verificador do campo livre
cDVCampL := MODULO11(cCampoL)

//Dígito verificador geral do código de barras
cMod11 := modulo11(SE1->E1_BANCO + "9" + cFatVenSld + cCampoL + cDVCampL )

cRet := SE1->E1_BANCO + "9" + LEFT(cCampoL, 1) + "." + SUBSTR(cCampoL, 2, 4) + MODULO10(SE1->E1_BANCO + "9" + LEFT(cCampoL, 5)) + " "
cRet += SUBSTR(cCampoL, 6, 5) + "." + SUBSTR(cCampoL, 11, 5) + MODULO10(SUBSTR(cCampoL, 6, 10)) + " "
cRet += SUBSTR(cCampoL, 16, 5) + "." + SUBSTR(cCampoL, 21, 5) + MODULO10(SUBSTR(cCampoL, 16, 10)) + " "
cRet += IIF(cMod11 $ "0|1|10","1", cMod11)+ " "
cRet += cFatVenSld


Return cRet

/*/{Protheus.doc} SmGetConv

Função que retorna a linha digitável (Sicredi)

@param cTabela, character, nome da tabela de títulos (SE1 ou SE2)
@param nIndice, numeric, índice a utilizar na busca (padrão 1)
@param cChave, character, valor de chave a buscar na tabela

@return character, Código do convênio atrelado àquele título

@author Thiago Santos
@since 30/10/2014
@version 1.0
/*/
Function SmGetConv(cTabela, nIndice, cChave, cCampo)
Local aAreas := GetAreas({cTabela})
Local oTH    := TableHash():New(cTabela)
Local cRet   := ""
Default nIndice := 1

cCampo := Upper(cCampo)
oTH:SetOrder(nIndice)
If oTH:Seek(xFilial(cTabela) + cChave)
	If Empty(cRet := oTH:Get("CONTRA"))
		cRet := POSICIONE("SE4",1, oTH:Get("BANCO + AGENCIA + CONTA"), cCampo)
	ElseIf cCampo != "E4_CONTRA"
		cRet := POSICIONE("SE4",1, oTH:Get("BANCO + AGENCIA + CONTA + CONTRA"), cCampo)
	EndIf
	
EndIf

FreeObj(oTH)

RestAreas(aAreas)

Return cRet

/*/{Protheus.doc} SmDVNN756

Função que retorna o DV do Nosso Número para o banco BANCOOB (756)

@author Mateus Boiani
@since 07/05/2015
@version 1.0
/*/

Function SmDVNN756(cAgencia,cContra,cNossoNumero)

Local cRet := ""
Local cLine := ""
Local nX
Local nCount := 1 
Local nTotal := 0

DEFAULT cAgencia := SE1->E1_AGENCIA
DEFAULT cContra := IIF(EMPTY(SE1->E1_CONTRA),;
						Alltrim(SE1->(Posicione("SE4",1,E1_BANCO+E1_AGENCIA+E1_CONTA,"E4_CONTRA"))),;
							Alltrim(SE1->E1_CONTRA))
DEFAULT cNossoNumero := SE1->E1_NUMBCO

cAgencia := STRZERO(VAL(Alltrim(cAgencia)),4)
cContra := STRZERO(VAL(Alltrim(cContra)),10)
cNossoNumero := STRZERO(VAL(Alltrim(cNossoNumero)),7)

cLine := cAgencia + cContra + cNossoNumero

For nX := 1 to Len(cLine) + 1
	If SUBSTR(cLine,nX,1) != "0"
		If nCount == 1
			nTotal += VAL(SUBSTR(cLine,nX,1)) * 3
		ElseIf nCount == 2
			nTotal += VAL(SUBSTR(cLine,nX,1))
		ElseIf nCount == 3
			nTotal += VAL(SUBSTR(cLine,nX,1)) * 9
		ElseIf nCount == 4
			nTotal += VAL(SUBSTR(cLine,nX,1)) * 7
		EndIf
	EndIf
	nCount := IIF(nCount == 4, 1, nCount + 1)
Next nX 

IIF(11 - (nTotal % 11) >= 10, cRet := "0",;
	 cRet:=  Alltrim(STR(11 - (nTotal % 11))))

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} NordesteRule

Classe para representar a regra do Banco Nordeste

@author Mateus Boiani
@since 07/08/2015
@version 1.0
/*/
//-------------------------------------------------------------------

CLASS NordesteRule FROM BankRule

METHOD New() CONSTRUCTOR
METHOD Digitavel()
METHOD CodBarras()

ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} New

Construtor Banco Nordeste

@author Mateus Boiani
@since 07/08/2015
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD New() CLASS NordesteRule
_Super:New()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CodBarras

Função que retorna o código de barras (Banco Nordeste)

@author Mateus Boiani
@since 07/08/2015
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD CodBarras() CLASS NordesteRule
Local cAgenc     := RIGHT(self:Agencia(),4)
Local cNossNum   := Padl(Alltrim(RIGHT(SE1->E1_NUMBCO, 7)),7, "0")
Local cDVNossNum := modulo11(cNossNum,2)
Local cDataValor := self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO)
Local cMod11     := ""
Local cCodBanco  := Alltrim(SE1->E1_BANCO)
Local cRet       := ""
Local cContaCob  := RIGHT(self:ContaCob(),7)
Local cDigCont   := ALLTRIM(POSICIONE("SA6",1,SE1->(E1_BANCO + E1_AGENCIA + E1_CONTA),"A6_DVCTA"))
Local cCarteira  := RIGHT(self:Carteira(),2)

If cDVNossNum $ "11|10"
	cDVNossNum := "0"
EndIf

cMod11 := modulo11(cCodBanco + "9" + cDataValor + cAgenc +;
			cContaCob + cDigCont	+ cNossNum + cDVNossNum + ;
			cCarteira + "000" ,2,9)

If cMod11 $ "0|10"
	cMod := "1"
EndIf

cRet := cCodBanco + "9" + cMod11
cRet += cDataValor + cAgenc + cContaCob
cRet += cDigCont + cNossNum + cDVNossNum
cRet += cCarteira + "000"

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} Digitavel

Função que retorna a linha digitável (Banco Nordeste)

@author Mateus Boiani
@since 07/08/2015
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD Digitavel() CLASS NordesteRule
Local cAgenc     := RIGHT(self:Agencia(),4)
Local cNossNum   := Padl(Alltrim(RIGHT(SE1->E1_NUMBCO, 7)),7, "0")
Local cDVNossNum := modulo11(cNossNum,2)
Local cDataValor := self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO)
Local cMod11     := ""
Local cCodBanco  := Alltrim(SE1->E1_BANCO)
Local cRet       := ""
Local cContaCob  := RIGHT(self:ContaCob(),7)
Local cDigCont   := ALLTRIM(POSICIONE("SA6",1,SE1->(E1_BANCO + E1_AGENCIA + E1_CONTA),"A6_DVCTA"))
Local cCarteira  := RIGHT(self:Carteira(),2)
Local cDvCampo1  := ""
Local cDvCampo2  := ""
Local cDvCampo3  := ""

If cDVNossNum $ "11|10"
	cDVNossNum := "0"
EndIf

cMod11 := modulo11(cCodBanco + "9" + cDataValor + cAgenc +;
			cContaCob + cDigCont	+ cNossNum + cDVNossNum + ;
			cCarteira + "000" ,2,9)

If cMod11 $ "0|10"
	cMod11 := "1"
EndIf

cDvCampo1  := modulo10(cCodBanco + "9" + cAgenc + LEFT(cContaCob, 1),2,1)
cDvCampo2  := modulo10(SUBSTR(cContaCob,2,5) + RIGHT(cContaCob,1) + cDigCont + LEFT(cNossNum, 3),2,1)
cDvCampo3  := modulo10(RIGHT(cNossNum, 4) + cDVNossNum + cCarteira + "000",2,1)

cRet := cCodBanco + "9" + LEFT(cAgenc,1) + "."
cRet += RIGHT(cAgenc, 3) + LEFT(cContaCob, 1) + cDvCampo1
cRet += " " + SUBSTR(cContaCob,2,5) + "."
cRet += RIGHT(cContaCob,1) + cDigCont + LEFT(cNossNum, 3)
cRet += cDvCampo2 + " " + RIGHT(cNossNum, 4)
cRet += cDVNossNum + "." + cCarteira
cRet += "000" + cDvCampo3 + " " + cMod11 + cDataValor

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} CecredRule

Classe para representar a regra do Banco Cecred

@author Mateus Boiani
@since 17/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------

CLASS CecredRule FROM BankRule

METHOD New() CONSTRUCTOR
METHOD Digitavel()
METHOD CodBarras()

ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} New

Construtor Banco Cecred

@author Mateus Boiani
@since 17/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD New() CLASS CecredRule
_Super:New()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CodBarras

Função que retorna o código de barras (Banco Cecred)

@author Mateus Boiani
@since 17/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD CodBarras() CLASS CecredRule
Local cConvenio  := PADL(Alltrim(self:Convenio()), 6, "0")
Local cNossNum   := PADL(RIGHT(SE1->E1_NUMBCO, 9), 9, "0")
Local cDataValor := self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO)
Local cCodBanco  := Alltrim(SE1->E1_BANCO)
Local cRet       := ""
Local cConta	   := self:ContaCob()
Local cDigCont   := ALLTRIM(POSICIONE("SA6",1,SE1->(E1_BANCO + E1_AGENCIA + E1_CONTA),"A6_DVCTA"))
Local cCarteira  := PADL(RIGHT(self:Carteira(),2), 2, "0")
Local cDAC

cDAC :=  modulo11(cCodBanco + "9" + ;
		 cDataValor + cConvenio + cConta +;
		 cDigCont + cNossNum + cCarteira)
        
If cDAC $ "0|10"
	cDAC := "1"
EndIf        
        
cRet := cCodBanco + "9" + cDAC + cDataValor + cConvenio +;
        cConta + cDigCont + cNossNum + cCarteira

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} Digitavel

Função que retorna a linha digitável (Banco Cecred)

@author Mateus Boiani
@since 17/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD Digitavel() CLASS CecredRule
Local cConvenio  := PADL(Alltrim(self:Convenio()), 6, "0")
Local cNossNum   := PADL(RIGHT(SE1->E1_NUMBCO, 9), 9, "0")
Local cDataValor := self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO)
Local cCodBanco  := Alltrim(SE1->E1_BANCO)
Local cRet       := ""
Local cConta	   := self:ContaCob()
Local cDigCont   := ALLTRIM(POSICIONE("SA6",1,SE1->(E1_BANCO + E1_AGENCIA + E1_CONTA),"A6_DVCTA"))
Local cCarteira  := PADL(RIGHT(self:Carteira(),2), 2, "0")
Local cDAC

cDAC := cCodBanco + "9" + cDataValor + cConvenio +;
        cConta + cDigCont + cNossNum + cCarteira
        
cDAC := modulo11(cDAC)

If cDAC $ "0|10"
	cDAC := "1"
EndIf  

cRet := cCodBanco + "9" + LEFT(cConvenio,1) + "." + SUBSTR(cConvenio,2,4)
cRet += modulo10(cCodBanco + "9" + LEFT(cConvenio,1) + SUBSTR(cConvenio,2,4),2,1) + " "
cRet += RIGHT(cConvenio,1) + LEFT(cConta, 4) + "." + RIGHT(cConta, 3) + cDigCont + LEFT(cNossNum,1)
cRet += modulo10(RIGHT(cConvenio,1) + LEFT(cConta, 4) + RIGHT(cConta, 3) + cDigCont + LEFT(cNossNum,1),2,1) + " "
cRet += SUBSTR(cNossNum,2,5) + "." + RIGHT(cNossNum,3) + cCarteira 
cRet += modulo10(SUBSTR(cNossNum,2,5) + RIGHT(cNossNum,3) + cCarteira,2,1) + " "
cRet += cDAC + " " + cDataValor

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BANRISULRule

Classe para representar a regra do Banco BANRISUL

@author Mateus Boiani
@since 19/04/2017
@version 1.0
/*/
//-------------------------------------------------------------------

CLASS BANRISULRule FROM BankRule

METHOD New() CONSTRUCTOR
METHOD Digitavel()
METHOD CodBarras()

ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} New

Construtor Banco BANRISUL

@author Mateus Boiani
@since 19/04/2017
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD New() CLASS BANRISULRule
_Super:New()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CodBarras

Função que retorna o código de barras banco BANRISUL

@author Mateus Boiani
@since 19/04/2017
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD CodBarras() CLASS BANRISULRule
Local cRet := ""
Local cDataValor := self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO)
Local cAgencia   := LEFT(self:Agencia(),4)
Local cCedente	:= PADL(LEFT(self:ContaCob(),7),7,"0") 
Local cNossNum   := PADL(RIGHT(ALLTRIM(SE1->E1_NUMBCO), 8), 8, "0")
Local cLoc			:= IIF(EMPTY(SE1->E1_LOCIMP),"2",SE1->E1_LOCIMP)
Local cDig1		:= ""
Local cDig2		:= ""
Local cDac			:= ""

If !EMPTY(POSICIONE("SA6",1,SE1->(E1_BANCO + E1_AGENCIA + E1_CONTA),"A6_CEDENTE"))
	cCedente   := PADL(LEFT(POSICIONE("SA6",1,SE1->(E1_BANCO + E1_AGENCIA + E1_CONTA),"A6_CEDENTE"),7),7,"0") 
EndIf

cDig1 := modulo10(cLoc+"1" +cAgencia + cCedente + cNossNum + "40")
cDig2 := modulo11(cLoc+"1" +cAgencia + cCedente + cNossNum + "40" + cDig1, 2, 7)
cDac := modulo11("0419" + cDataValor + "21" + cAgencia + cCedente + cNossNum + "40" + cDig1 + cDig2)
cDac := IIF(cDac $ "0|10", "1", cDac)	
cRet := "0419" + cDac + cDataValor + "21" + cAgencia + cCedente + cNossNum + "40" + cDig1 + cDig2

Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} Digitavel

Função que retorna a linha digitável banco BANRISUL

@author Mateus Boiani
@since 19/04/2017
@version 1.0
/*/
//-------------------------------------------------------------------

METHOD Digitavel() CLASS BANRISULRule
Local cRet := ""
Local cDataValor := self:DataValor(SE1->E1_VENCREA, SE1->E1_SALDO)
Local cAgencia   := LEFT(self:Agencia(),4)
Local cCedente	:= PADL(LEFT(self:ContaCob(),7),7,"0") 
Local cNossNum   := PADL(RIGHT(ALLTRIM(SE1->E1_NUMBCO), 8), 8, "0")
Local cLoc			:= IIF(EMPTY(SE1->E1_LOCIMP),"2",SE1->E1_LOCIMP)
Local cDig1		:= ""
Local cDig2		:= ""
Local cDac			:= ""

If !EMPTY(POSICIONE("SA6",1,SE1->(E1_BANCO + E1_AGENCIA + E1_CONTA),"A6_CEDENTE"))
	cCedente   := PADL(LEFT(POSICIONE("SA6",1,SE1->(E1_BANCO + E1_AGENCIA + E1_CONTA),"A6_CEDENTE"),7),7,"0") 
EndIf

cDig1 := modulo10(cLoc+"1" + cAgencia + cCedente + cNossNum + "40")
cDig2 := modulo11(cLoc+"1" + cAgencia + cCedente + cNossNum + "40" + cDig1, 2, 7)
cDac := modulo11("0419" + cDataValor + "21" + cAgencia + cCedente + cNossNum + "40" + cDig1 + cDig2)
cDac := IIF(cDac $ "0|10", "1", cDac)	
cRet := "04192.1"
cRet += LEFT(cAgencia,3)
cRet += modulo10(STRTRAN(cRet,".")) //DV
cRet += " "
cRet += RIGHT(cAgencia,1) + LEFT(cCedente,4) + "." + RIGHT(cCedente,3) + LEFT(cNossNum,2)
cRet += modulo10(RIGHT(cAgencia,1) + LEFT(cCedente,4) + RIGHT(cCedente,3) + LEFT(cNossNum,2)) //DV
cRet += " "
cRet +=  SUBSTR(cNossNum,3,5) + "." + RIGHT(cNossNum,1) + "40" + cDig1 + cDig2
cRet += modulo10(SUBSTR(cNossNum,3,5) + RIGHT(cNossNum,1) + "40" + cDig1 + cDig2) //DV
cRet += " "
cRet += cDac + " "
cRet += cDataValor

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} NCNNBanRS

Função que retorna o NC do Nosso Número para o banco Banrisul

@author Mateus Boiani
@since 30/06/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function NCNNBanRS(cNossoNumero)
Local cRet := ""
Local nX := 0
Local nTot := 0
Local cPreMod11
Local aMult := {4,3,2,7,6,5,4,3,2}
For nX := 1 TO LEN(cNossoNumero)
	IF  nX % 2 == 1
		nTot += VAL(SUBSTR(cNossoNumero, nX, 1))
	Else
		If 2 * (VAL(SUBSTR(cNossoNumero, nX, 1))) > 9
			nTot +=  (2 * (VAL(SUBSTR(cNossoNumero, nX, 1)))) - 9
		Else
			nTot +=  (2 * (VAL(SUBSTR(cNossoNumero, nX, 1))))
		EndIF
	EndIF
Next

nTot := nTot % 10

If nTot != 0
	nTot := 10 - nTot
EndIf

cPreMod11 := cNossoNumero + cValToChar(nTot)

nTot := 0

For nX := 1 TO LEN(cPreMod11)
	nTot += VAL(SUBSTR(cPreMod11, nX, 1)) * aMult[nX]
Next

nTot := nTot % 11

If nTot == 1
	cPreMod11 := cNossoNumero + cValToChar(VAL(RIGHT(cPreMod11,1)) + 1) 
	cRet := cPreMod11 + modulo11(cPreMod11)
ElseIF nTot == 0
	cRet := cPreMod11 + "0"
Else
	cRet := cPreMod11 + cValToChar(11 - nTot)
EndIF

cRet := RIGHT(cRet,2)

Return cRet