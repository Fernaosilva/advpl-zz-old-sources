#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GFEA1181   º Autor ³ Luis Alberto                             º Data ³  26/09/14  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de entrada na importacao do xml do cte no modulo GFE.                      º±±
±±º          ³ Utilizado para gravar informacao do tomador do frete.                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÑÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºANALISTA     ³DATA    ³CHAMADO³ DESCRICAO                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRICARDO LIMA ³30/05/16³346153 ³ CALCULA SUBSTITUICAO DE IMPOSTO DE MANAUS                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRICARDO LIMA ³02/06/16³346153 ³ ALTERADO A FORMA DE CALCULO SUBSTITUICAO DE IMPOSTO DE MANAUSº±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRICARDO LIMA ³14/02/17³360433 ³ Deixa a serie do ct-e com padrao de 3 digitos                º±±              
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAMANDA SILVA ³27/04/17 ³363389 ³ art. 7º do Decreto 35.661/17´de Manaus                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAMANDA SILVA  ³22/09/17 ³369639 ³ Alteração layout 3.0 a tag é TOMA3                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function GFEA1181()
Local oCTe := PARAMIXB[1]
Local _cEmp  := SM0->M0_CODIGO
Local _cFil  := SM0->M0_CODFIL
Local _cEmi
Local IcmsTRet := 0
Local Cred     := 0
	

// Ricardo Lima - 14/02/17
    RecLock("GXG",.F.)
	 GXG->GXG_SERDF := StrZero( val(GXG->GXG_SERDF) , 3)
	GXG->(MsUnlock())

	
IF GXG->GXG_TPDF='5'
	RecLock("GXG",.F.)
	GXG->GXG_TPDF := '7'
	GXG->(MsUnlock())
Endif

//Grava o codigo do tomador. Esse campo serah utilizado no ponto de entrada GFEA065 para determinar se o frete eh inbound ou outbond

//cte" versao="2.00"
If type("octe:_infcte:_ide:_toma03:_toma") <> "U"
    //Tomador:  0- Remetente; 1=Expedidor ; 2=Recebedor ; 3=Destinatario 
    _cTomador:=octe:_infcte:_ide:_toma03:_toma:text
	RecLock("GXG",.F.)
	GXG->GXG_A_TOMA := _cTomador
	GXG->(MsUnlock())
Endif 

//cte" versao="3.00"
If type("octe:_infcte:_ide:_toma3:_toma") <> "U"
    //Tomador:  0- Remetente; 1=Expedidor ; 2=Recebedor ; 3=Destinatario 
    _cTomador:=octe:_infcte:_ide:_toma3:_toma:text
	RecLock("GXG",.F.)
	GXG->GXG_A_TOMA := _cTomador
	GXG->(MsUnlock())
Endif

// RICARDO LIMA - 30/05/2016 
//AMANDA SILVA CHAMADO 363389 DATA 27/04/2017
//NOVA LEGISLAÇÃO art. 7º do Decreto 35.661/17´de Manaus
/*
If _cEmp = '01' .and. _cFil = '01' //Se for filial Manaus corrige o valor do imposto retido

	_cEmi := oCte:_infcte:_emit:_cnpj:text 

	dbSelectArea("GU3")
	dbSetOrder(11)
	If dbSeek(XFILIAL("GU3") + _cEmi)
		If GU3->GU3_APUICM == "4"		 
			RecLock("GXG",.F.)
			 GXG->GXG_IMPRET := GXG->GXG_VLIMP * 0.80  // Ricardo Lima - 02/08/16
			GXG->(MsUnlock())		 
		EndIf
	EndIf
Endif
*/

Return
