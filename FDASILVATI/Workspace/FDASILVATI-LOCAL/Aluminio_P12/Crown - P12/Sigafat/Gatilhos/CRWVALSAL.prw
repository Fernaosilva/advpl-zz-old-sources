#include "rwmake.ch"

/*/
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| FUNÇÃO....: CRWVALSAL | AUTOR.: Luis Felipe Geraldo        |DATA.: 24/11/05   ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| DESCRIÇÃO.: Execblock para Validar saldo do produto no endereco digitado, caso||
||             o tes seja diferente de 681/668 (remessa consigado)  			 ||
||             Disparado pelo gatilho no campo C6_LOCALIZ                        ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||                            ÙLTIMAS ALTERAÇÕES                                 ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||  DATA  ||ALTERADO POR||                MOTIVO/DESCRIÇÃO                       ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| Marion    17/07/07      Projeto CEMA      									 ||
|| Marion    27/10/08      Projeto Aruma      									 ||
|| Alberto   06/12/10      Projeto Ponta Grossa								     ||
|| Cristiane 13/06/11      Tratar a filial de Manaus                   	         ||
|| Felipe    10/10/13      Projeto Teresina - CHAMADO: 284710				     ||
||Ricardo Lima 10/10/13    CHAMADO: 350681, Inclusao de novas filiais Cema Estancia e Teresina	||
||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
/*/

User Function CRWVALSAL()

Local _aReaSC6 := GetArea()

nPosLocal   := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C6_LOCAL"})
_cLocal     :=  aCols[n,nPosLocal]
nPosLocaliz := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C6_LOCALIZ"})
_cLocaliz   := aCols[n,nPosLocaliz]
nPosQtdVen  := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C6_QTDVEN"})
_cQtdVen    := aCols[n,nPosQtdVen]
nPosProduto := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C6_PRODUTO"})
_cProd      := aCols[n,nPosProduto]
nPosTes     := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C6_TES"})
_cTes       := aCols[n,nPosTes]

// Alterado por Marion em  17/07/07 - Projeto CEMA
// Marion 27/10/08 - Projeto Aruma
// Alberto 06/12/10- Projeto Ponta Grossa
// Cristiane 13/06/11 - Tratar a filial manaus
If SM0->M0_CODIGO+SM0->M0_CODFIL $ '0102/0301/0104/0101/0303/0105/0106' // Ricardo Lima - 07/07/16 //Felipe - 10/10/13 - Projeto Teresina

	If !(_cTes) $ "681/668" .OR. ALLTRIM(_cLocaliz) != "0001"
		
		DbSelectArea("SB1")
		DbSetOrder(1)
		If DbSeek(xFilial("SB1")+_cProd)
		
			If SB1->B1_LOCALIZ = 'S'
		
    			DbSelectArea("SBF")
				DbSetOrder(1)
				If DbSeek(xFilial("SBF")+_cLocal+_cLocaliz+_cProd)
					If SBF->BF_QUANT >= _cQtdVen
						RestArea(_aReaSC6)
						Return(_cLocaliz)
					Else
						cCRWtxt := "O saldo na localizacao nao e suficiente para atender esse pedido !!"
						Alert(cCRWtxt)
						_cLocaliz := SPACE(15)
						RestArea(_aReaSC6)
						Return(_cLocaliz)
					Endif
				Else
					cCRWtxt := "Esse produto nao existe na localizacao digitada !!"
					Alert(cCRWtxt)
					_cLocaliz := SPACE(15)
					RestArea(_aReaSC6)
					Return(_cLocaliz)
				EndIf
			
			Else
				cCRWtxt := "O produto digitado nao controla localizacao, por isso esse campo nao deve ser preenchido !!"
				Alert(cCRWtxt)
				_cLocaliz := SPACE(15)
				RestArea(_aReaSC6)
				Return(_cLocaliz)
			Endif
		Else
			_cLocaliz := SPACE(15)
			RestArea(_aReaSC6)
			Return(_cLocaliz)
		Endif
	Else
		RestArea(_aReaSC6)
		Return(_cLocaliz)
	EndIf
Endif

_cLocaliz := SPACE(15)
RestArea(_aReaSC6)

Return(_cLocaliz)