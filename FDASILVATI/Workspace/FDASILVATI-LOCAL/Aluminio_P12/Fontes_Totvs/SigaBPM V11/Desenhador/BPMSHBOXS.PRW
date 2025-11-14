#include "protheus.ch"
#include "BPMSHBOXS.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BPMSHBOXS ºAutor  ³Marcello            ºFecha ³ 19/03/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Metodos e propriedades da "shapebox" padrao.                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BPM  - Desenhador                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Class BPMShPad From TDGiShapeBox
	Method New(oControl) CONSTRUCTOR
Endclass

Method New(oControl) Class BPMShPad
:New(oControl)

	Local cFilIP6   := ""
	Local cQuery    := ""
	Local cAliasIP6 := ""
	Local aArea     := {}
	
	::cCaption := STR0001 //"Padrão"
	cFilIP6 := xFilial("IP6")
	cQuery := "select IP6_SHAPE,IP6_NOME,IP6_IMAGEM,IP6_SHAPE from " + RetSqlName("IP6")
	cQuery += " where IP6_FILIAL = '" + cFilIP6 + "'"
	cQuery += " and D_E_L_E_T_ = ''"
	If IP6->(FieldPos("IP6_TIPO")) > 0
		cQuery += " order by IP6_TIPO"
	Endif
	aArea := GetArea()
	cQuery := ChangeQuery(cQuery)
	cAliasIP6 := GetNextAlias()
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIP6,.F.,.T.)
	While !((cAliasIP6)->(Eof()))
	    Do Case
			Case (cAliasIP6)->IP6_SHAPE == "001"
				BPMIcTarefa():New(Self,(cAliasIP6)->IP6_NOME,(cAliasIP6)->IP6_IMAGEM,(cAliasIP6)->IP6_SHAPE)
			Case (cAliasIP6)->IP6_SHAPE == "002"
				BPMIcSubProc():New(Self,(cAliasIP6)->IP6_NOME,(cAliasIP6)->IP6_IMAGEM,(cAliasIP6)->IP6_SHAPE)
			Case (cAliasIP6)->IP6_SHAPE == "003"
				BPMIcLooping():New(Self,(cAliasIP6)->IP6_NOME,(cAliasIP6)->IP6_IMAGEM,(cAliasIP6)->IP6_SHAPE)
			Case (cAliasIP6)->IP6_SHAPE == "005"
				BPMIcTimeOut():New(Self,(cAliasIP6)->IP6_NOME,(cAliasIP6)->IP6_IMAGEM,(cAliasIP6)->IP6_SHAPE)
			Case (cAliasIP6)->IP6_SHAPE == "006"
				BPMIcTempor():New(Self,(cAliasIP6)->IP6_NOME,(cAliasIP6)->IP6_IMAGEM,(cAliasIP6)->IP6_SHAPE)
			Case (cAliasIP6)->IP6_SHAPE == "007"
				BPMIcMensagem():New(Self,(cAliasIP6)->IP6_NOME,(cAliasIP6)->IP6_IMAGEM,(cAliasIP6)->IP6_SHAPE)
			Case (cAliasIP6)->IP6_SHAPE == "008"
				BPMIcXOR():New(Self,(cAliasIP6)->IP6_NOME,(cAliasIP6)->IP6_IMAGEM,(cAliasIP6)->IP6_SHAPE)
			Case (cAliasIP6)->IP6_SHAPE == "009"
				BPMIcAND():New(Self,(cAliasIP6)->IP6_NOME,(cAliasIP6)->IP6_IMAGEM,(cAliasIP6)->IP6_SHAPE)
			Case (cAliasIP6)->IP6_SHAPE == "010"
				BPMIcInicio():New(Self,(cAliasIP6)->IP6_NOME,(cAliasIP6)->IP6_IMAGEM,(cAliasIP6)->IP6_SHAPE)
			Case (cAliasIP6)->IP6_SHAPE == "011"
				BPMIcFim():New(Self,(cAliasIP6)->IP6_NOME,(cAliasIP6)->IP6_IMAGEM,(cAliasIP6)->IP6_SHAPE)
			Case (cAliasIP6)->IP6_SHAPE == "012"
				BPMIcAnotacao():New(Self,(cAliasIP6)->IP6_NOME,(cAliasIP6)->IP6_IMAGEM,(cAliasIP6)->IP6_SHAPE)
			Case (cAliasIP6)->IP6_SHAPE == "013"
				BPMIcDado():New(Self,(cAliasIP6)->IP6_NOME,(cAliasIP6)->IP6_IMAGEM,(cAliasIP6)->IP6_SHAPE)
			Case (cAliasIP6)->IP6_SHAPE == "014"
				BPMIcRisco():New(Self,(cAliasIP6)->IP6_NOME,(cAliasIP6)->IP6_IMAGEM,(cAliasIP6)->IP6_SHAPE)
			Case (cAliasIP6)->IP6_SHAPE == "015"
				BPMIcMelhoria():New(Self,(cAliasIP6)->IP6_NOME,(cAliasIP6)->IP6_IMAGEM,(cAliasIP6)->IP6_SHAPE)
			Case (cAliasIP6)->IP6_SHAPE == "016"
				BPMIcTexto():New(Self,(cAliasIP6)->IP6_NOME,(cAliasIP6)->IP6_IMAGEM,(cAliasIP6)->IP6_SHAPE)
/*			OtherWise
				BPMIcone():New(Self,(cAliasIP6)->IP6_NOME,(cAliasIP6)->IP6_IMAGEM,(cAliasIP6)->IP6_SHAPE)*/
		EndCase
		(cAliasIP6)->(DbSkip())
	Enddo
	DbSelectArea(cAliasIP6)
	DbCloseArea()
	RestArea(aArea)
Return
/* Padrao -------------------------------------------*/