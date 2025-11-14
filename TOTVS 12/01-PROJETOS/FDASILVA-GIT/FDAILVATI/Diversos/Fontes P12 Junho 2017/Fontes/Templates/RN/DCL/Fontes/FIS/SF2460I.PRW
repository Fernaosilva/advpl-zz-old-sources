/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Ponto Entr³ SF2460I  ³ Irina Sanches Pires           ³ Data ³ 14/08/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto de entrada da preparacao da nota fiscal para gravar  ³±±
±±³          ³ o valor do ICMS Proprio na Tabela SF2                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Total Distribuidora                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

#include "rwmake.ch"

Template Function SF2460I()

//Devera usar a funcao HasTemplate ao inves de se usar o ChkTemplate. 
//Como esse programa eh um ponto de entrada do pedido de venda padrao, 
//ele sera executado mesmo se o cliente nao possui licença de uso.
//Ex.: Cliente possui 2 empresas, porem compra apenas 1 licenca de template.
//Nesse caso, a empresa que nao possui licenca nao conseguirar executar um pedido
//de venda caso utilize o mesmo RPO da empresa que possui a licenca.
If HasTemplate("DCLFIS") 
	SetPrvt("CMSDALIAS,NMSDINDEX,NMSDRECNO,_BASEICM,_VALICM,_VALPIS")
	SetPrvt("_VALCOF,_CCOD,_INDEXE1,_RECE1,_PLACA1,_PLACA2")
	
	cMsdAlias := Alias()
	nMsdIndex := IndexOrd()
	nMsdRecno := Recno()
	
	_baseicm  := 0
	_valicm   := 0
	lFirst    := .T.
	
	DbSelectArea("SD2")
	DbSetOrder(3)
	DbSeek(xFilial("SF2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)
	While  !eof()  .and.  SF2->F2_FILIAL==SD2->D2_FILIAL .and. SF2->F2_DOC==SD2->D2_DOC .and. SF2->F2_CLIENTE==SD2->D2_CLIENTE .and. SF2->F2_LOJA==SD2->D2_LOJA
		_baseicm  := _baseicm + SD2->D2_BASEICM
		_valicm   := _valicm  + SD2->D2_VALICM
		
		DbSelectArea("SD2")
		DbSkip()
	Enddo
	
	DBSelectArea("SF2")
	SF2->F2_BASEICM:= _baseicm
	SF2->F2_VALICM := _valicm
	MsUnlock()
	
	DbSelectArea(cMsdAlias)
	DbSetOrder(nMsdIndex)
	DbGoTo(nMsdRecno)
EndIf	
Return

