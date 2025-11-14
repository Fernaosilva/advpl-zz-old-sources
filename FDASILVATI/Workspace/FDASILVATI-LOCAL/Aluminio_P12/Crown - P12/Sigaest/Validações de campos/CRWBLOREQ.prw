#include "rwmake.ch"

/*/
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| FUNÇÃO....: CRWBLOREQ | AUTOR.: Luis Felipe Geraldo        |DATA.: 03/11/05   ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| DESCRIÇÃO.: Execblock para Validar saldo do produto no momento da requisição. ||
||                                                                               ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||                            ÙLTIMAS ALTERAÇÕES                                 ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||  DATA  ||ALTERADO POR||                MOTIVO/DESCRIÇÃO                       ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| Alteração para considerar local, quantidade menor ou igual a quantidade em    ||
|| estoque, filial e nome da funcao - 07/11/2005-Katia (JMJ)                     ||
||  DATA  ||ALTERADO POR||                MOTIVO/DESCRIÇÃO                       ||
||17/07/07||Marion      ||Projeto CEMA                                           ||
||27/10/08||Marion      ||Projeto Aruma                                          ||
||06/12/10||Alberto     ||Projeto Ponta Grossa. Passou a utilizar o parametro    ||
||        ||            ||CE_FILLATA que controla as filiais que produzem latas  ||
||15/01/14||Cristiane   ||Chamado 286490 - Tratar memoraia e nao acols           ||
||31/03/15||RICARDO LIMA||Chamado: 318778 - nao valida estoque de produto tipo MO||
||15/05/15||ALEX BORGES ||Chamado: 322125 - Correção ErrorLog.                   ||
||25/08/15||ALEX BORGES ||Chamado: 329258 - Validação do almoxarifado            ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
/*/
User Function CRWBLOREQ()

//Alberto-06/12/10- Projeto Ponta Grossa
//Parametro para individualizar filiais que produzem latas
Local _cFilLata := GetMv("CE_FILLATA")  //Alberto-06/12/10- Projeto Ponta Grossa

Local _aReaSD3 := GetArea() // katia - (JMJ) 07/11/2005
Local cValor := 0.00
Local _cTpProd := ""  // RICARDO LIMA - 31/03/15

If Funname() $ 'MATA240' // katia - (JMJ) 07/11/2005
	
	//25/08/15 - Alex Borges  - Chamado 329258
	//Valida o almoxarifado
	If !ExistCpo("SX5","Z1"+M->D3_LOCAL) 
		RestArea( _aReaSD3 )
		Return(.f.)	
	EndIf
	
	*-------------------------------------------*
	* Alterado por Marion em 17/07/07 - Projeto CEMA *
	*-------------------------------------------*
	//If SM0->M0_CODIGO+SM0->M0_CODFIL = '0201' // katia - (JMJ) 07/11/2005
	//--------------------------------
	// Marion 27/10/08 - Projeto Aruma
	//--------------------------------
	//--------------------------------
	// Alberto 06/12/10 - Projeto Ponta Grossa,criado parametro para individualizar filiais que produzem latas
	//--------------------------------
	//   If SM0->M0_CODIGO+SM0->M0_CODFIL $ '0102/0301'
	If SM0->M0_CODIGO+SM0->M0_CODFIL $ _cFilLata
		//--------------------------------
		*-------------------------------------------*
		DbSelectArea("SB2")   //katia - (JMJ) 07/11/2005
		DbSetOrder(1)
		If DbSeek(xFilial("SB2")+M->D3_COD+M->D3_LOCAL)
			
		  // RICARDO LIMA - 31/03/15
		  DbSelectArea("SB1")
		  DbSetOrder(1)
		  If DbSeek(xFilial("SB1") + M->D3_COD )
		   _cTpProd := SB1->B1_TIPO
		  ENDIF
			
			If SF5->F5_TIPO = 'R' .AND. _cTpProd <> "MO"  // RICARDO LIMA - 31/03/15
				
				If M->D3_QUANT <= sb2->b2_qatu // CRISTIANE 15/01/2014
					RestArea( _aReaSD3 )
					Return(.t.)
				else
					cCRWtxt := "Quantidade a requisitar maior que o saldo disponivel no estoque !!"
					Alert(cCRWtxt)
					RestArea( _aReaSD3 )
					Return(.f.)
				Endif
				
			Endif
			
		Endif
	Else
		RestArea( _aReaSD3 )
		Return(.t.)
		
	Endif
	
ElseIf Funname() $ 'MATA241' // katia - (JMJ) 07/11/2005
	
	*-------------------------------------------*
	* Alterado por Marion em 17/07/07 - Projeto CEMA *
	*-------------------------------------------*
	//If SM0->M0_CODIGO+SM0->M0_CODFIL = '0201' // katia - (JMJ) 07/11/2005
	//--------------------------------
	// Marion 27/10/08 - Projeto Aruma
	//--------------------------------
	//--------------------------------
	// Alberto 06/12/10 - Projeto Ponta Grossa,criado parametro para individualizar filiais que produzem latas 
	//--------------------------------
//	If SM0->M0_CODIGO+SM0->M0_CODFIL $ '0102/0301'
	If SM0->M0_CODIGO+SM0->M0_CODFIL $ _cFilLata
		//--------------------------------
		*-------------------------------------------*
		_aCod   := aScan(aHeader,{|x| Alltrim(x[2])=="D3_COD"})
		_aLocal := aScan(aHeader,{|x| Alltrim(x[2])=="D3_LOCAL"})
		_aQuant := aScan(aHeader,{|x| Alltrim(x[2])=="D3_QUANT"})

        //25/08/15 - Alex Borges  - Chamado 329258
		//Valida o almoxarifado
		If ALLTRIM(readvar()) = 'M->D3_LOCAL'
			If !ExistCpo("SX5","Z1"+M->D3_LOCAL) 
		   		RestArea( _aReaSD3 )
				Return(.f.)
			EndIf
		Else
			If !ExistCpo("SX5","Z1"+Acols[n,_aLocal]) 
				RestArea( _aReaSD3 )
				Return(.f.)
			EndIf
		EndIf
				        	
		DbSelectArea("SB2")   //katia - (JMJ) 07/11/2005
		DbSetOrder(1)
		If DbSeek(xFilial("SB2")+Acols[n,_aCod]+Acols[n,_aLocal])
			
			// RICARDO LIMA - 31/03/15
		    DbSelectArea("SB1")
		    DbSetOrder(1)
		    If DbSeek(xFilial("SB1") + Acols[n,_aCod] )
		     _cTpProd := SB1->B1_TIPO
		    ENDIF
			
			If SF5->F5_TIPO = 'R' .AND. _cTpProd <> "MO"  // RICARDO LIMA - 31/03/15
				
				//If M->D3_QUANT <= sb2->b2_qatu // ALEX BORGES - Chamado 322125 - 15/05/15
				If ALLTRIM(readvar()) = 'M->D3_QUANT'
					nQuant := M->D3_QUANT
				Else
					nQuant := Acols[n,_aQuant]	
				EndIf 
				
				If nQuant <= sb2->b2_qatu
					RestArea( _aReaSD3 )
					Return(.t.)
				else
					cCRWtxt := "Quantidade a requisitar maior que o saldo disponivel no estoque !!"
					Alert(cCRWtxt)
					RestArea( _aReaSD3 )
					Return(.f.)
				Endif
				
			Endif
			
		Endif
	Else
		RestArea( _aReaSD3 )
		Return(.t.)
	Endif
	
Endif

Return(.t.)
