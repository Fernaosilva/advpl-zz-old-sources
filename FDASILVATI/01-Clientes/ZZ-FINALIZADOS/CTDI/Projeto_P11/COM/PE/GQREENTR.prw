#include "protheus.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GQREENTR ºAutor  ³Cassiano G.  Ribeiroº Data ³  03/2011    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada no final da geracao da NF Entrada,        º±±
±±º          ³ utilizado para gravacao de dados adicionais.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Compras                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function GQREENTR()
/*    Desativado em 13/06/2013 pois esta dando erro na rotina - SigaSIS | Wesley A. Justiniano

Local oTMsg  := FswTemplMsg():TemplMsg("E",SF1->F1_DOC,SF1->F1_SERIE,SF1->F1_FORNECE,SF1->F1_LOJA)

// inicio template mensagens da NF
If SF1->F1_FORMUL == "S"
	
	aAdd(oTMsg:aCampos,{"F1_VOLUME1",IIF(!Empty(SF1->F1_VOLUME1),SF1->F1_VOLUME1,CriaVar("F1_VOLUME1"))})
	aAdd(oTMsg:aCampos,{"F1_ESPECI1",IIF(!Empty(SF1->F1_ESPECI1),SF1->F1_ESPECI1,CriaVar("F1_ESPECI1"))})
	aAdd(oTMsg:aCampos,{"F1_PBRUTO" ,IIF(!Empty(SF1->F1_PBRUTO) ,SF1->F1_PBRUTO ,CriaVar("F1_PBRUTO"))})
	aAdd(oTMsg:aCampos,{"F1_PLIQUI" ,IIF(!Empty(SF1->F1_PLIQUI) ,SF1->F1_PLIQUI ,CriaVar("F1_PLIQUI"))})
	aAdd(oTMsg:aCampos,{"F1_TRANSP" ,IIF(!Empty(SF1->F1_TRANSP) ,SF1->F1_TRANSP ,CriaVar("F1_TRANSP"))})
	aAdd(oTMsg:aCampos,{"F1_PLACA"  ,IIF(!Empty(SF1->F1_PLACA)  ,SF1->F1_PLACA  ,CriaVar("F1_PLACA"))})
		
	oTMsg:Processa()
EndIf
// fim template mensagens da NF
*/
Return