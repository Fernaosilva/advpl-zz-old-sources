#include "PROTHEUS.CH"

#DEFINE _NFISCAL   "NF "
#DEFINE _NOMIMPOST 01
#DEFINE _ALIQUOTA  02
#DEFINE _BASECALC  03
#DEFINE _IMPUESTO  04
#DEFINE _IMPINCID  10
#DEFINE _RATEOFRET 11
#DEFINE _IMPFLETE  12
#DEFINE _RATEODESP 13
#DEFINE _IMPGASTOS 14
#DEFINE _VLRTOTAL  3
#DEFINE _FLETE     4
#DEFINE _GASTOS    5

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	   ³Impgener  ³ Autor ³ Julio Cesar           ³ Data ³ 22/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Obtem dados para o Calculo dos Impostos Genericos          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Impgener()                   		                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*/
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
Parametros

aFiscal    := ExecBlock("IMPGENER",.F.,.F.,{ParamIxb, _cProcName, _lAgente,_cZonClSIGA})

_lCalcular :=  aFiscal[1] // Hay Datos suficientes para calcular el impuesto?
_lEsLegal  :=  aFiscal[2] // Es Legal calcular este impuesto al Sujeto Fiscal?
_nAlicuota :=  aFiscal[3] // Alicuota del Impuesto
_nValorMin :=  aFiscal[4] // Valor Minimo para tributar
_nReducir  :=  aFiscal[5] // Reduccion del Impuesto Pagado/percibido/Retenido


aImposto[01] -> Código do Imposto
[02] -> Alíquota do Imposto
[03] -> Base de Cálculo do Imposto
[04] -> Valor Calculado do Imposto
[05] -> "___" = Pos.: 1-Inclui no Valor da Duplicata   (S/N)
2-Inclui no Total da Nota Fiscal (S/N)
3-Credita se do imposto para cálculo do Custo (SN)
[06] -> Cpo.Gravaçao SD2 (Valor Imposto)
[07] ->                  (Base de Cálculo)
[08] -> Cpo.Gravaçao SF2 (Valor Imposto)
[09] ->                  (Base de Cálculo)
[10] -> Código dos Impostos Incidentes no Cálculo.
[11] -> Valor do Frete e Despesas Rateados.
[12] -> Valor Calculado do Imposto sobre Valor do Frete e Despesas.
[13] -> Valor Calculado do Imposto sobre Despesas.
[14] -> Valor Calculado do Imposto sobre Gastos Totales.
[15] ->
[16] -> Codigo do Produto.
[17] -> Campo do Livro Fiscal.

//+[Tipos de Facturas ]----------------------------------------------+
//| Cuando Vendemos a:                                               |
//| A1_TIPO               Serie de la Factura      Discrimina?       |
//| I => Inscripto                A                     S            |
//| N => No Inscripto             A                     S            |
//| X => Exento-Subjetivo         A                     S            |
//| O => Exento-Objetivo          B (Cons.Final c/CUIT) N            |
//| F => Consumidor Final         B                     N            |
//| M => Monotributista           B                     N            |
//| Z => Sujeto No Categorizado   B                     N            |
//| D => Personas del Exterior    E                     S            |
//+------------------------------------------------------------------+

Nota:
Debe registrarse al Cliente/Proveedor en la Tabla SFH en
caso que sea Agente de Percepcion o este Exento en una ZF.
Se utiliza el parametro MV_AGENTE
Significado de las posiciones de MV_AGENTE
SUBSTR(MV_AGENTE,1,1) = Agente Retencion Ganancias? (1=Sim/2=Nao)
SUBSTR(MV_AGENTE,2,1) = Agente Retencion IVA?       (1=Sim/2=Nao)
SUBSTR(MV_AGENTE,3,1) = Agente Retencion IB?        (1=Sim/2=Nao)
SUBSTR(MV_AGENTE,4,1) = Agente Percepcion IVA?      (1=Sim/2=Nao)
SUBSTR(MV_AGENTE,5,1) = Agente Percepcion IB?       (1=Sim/2=Nao)
----------------------------------------------------------
Nota:
Deberia utilizarse el parametro MV_EXENTO
Significado de las posiciones de MV_EXENTO
SUBSTR(MV_EXENTO,1,1) = Exento Retencion Ganancias? (S/N)
SUBSTR(MV_EXENTO,2,1) = Exento Retencion IVA?       (S/N)
SUBSTR(MV_EXENTO,3,1) = Exento Retencion IB?        (S/N)
SUBSTR(MV_EXENTO,4,1) = Exento Percepcion IVA?      (S/N)
SUBSTR(MV_EXENTO,5,1) = Exento Percepcion IB?       (S/N)
//-----------------------------------------------------
/*/

Function Impgener()

Local aArea      := GetArea()
Local _lEsLegal  := .T.

Private _cImpBASE  := ""
Private _cTipoMov  := ""
Private _cCodigo   := ""
Private _cTES      := ""
Private _cEspecie  := ""
Private _cImpuesto := ""
Private _cZonClSIGA:= ""
Private _cChave    := ""
Private _cChaveBase:= "'
Private _lAgente   := .F.
Private _lCalcular := .F.
Private _lSFAgente := .F.
Private _lSFExento := .F.
Private _lIncidente:= .F.
Private _nAlicuota := 0  
Private _nValorMin := 0  
Private _nSFPorcen := 0
Private _nAlicINCID
Private _nSFG
Private _nAlicBASE  
Private aParam1    := {}
Private aM100      := {}
Private _cZFiscal  := ""
Private _cCFO      := ""
 
aParam1    := ParamIxb[1]   
_cImpuesto := aParam1[3][1]
_lAgente   := ParamIxb[3]   
_cZonClSIGA:= ParamIxb[4]   
_cEspecie  := IIF(Type("cEspecie")=="C",cEspecie,_NFISCAL)
_cTES      := MaFisRet(aParam1[2],"IT_TES")
_cTipoMov  := IIF(VAL(LEFT(_cTES,1))<5 ,"E","S")
_cCodigo   := MaFisRet(,"NF_CODCLIFOR")
SA1->(DbSetOrder(1))
If SA1->(DbSeek(xFilial("SA1")+_cCodigo))
   _cZFiscal  := SA1->A1_EST           
EndIf   
SF4->(DbSetOrder(1))
If SF4->(DbSeek(xFilial("SF4")+_cTES))
   _cCFO      := SF4->F4_CF
EndIf   
_cEspecie  := PAD(_cEspecie,3)
_lCalcular := .F.
_lSFAgente := .F.
_lSFExento := .F.
_nAlicuota := 0.00  
_nValorMin := 0.00  
_nSFPorcen := 1.00

PosSFH()
Do Case
   Case SA1->A1_IDENT == "1"
	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³A partir del 01/11/2003 se podra percibir para buenos aires   ,³
	  //³entre agentes de percepción (Levantado en HW)                  ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
      If _cImpuesto == "IB2" .And. Dtos(dDataBase) < "20031101"
         _lCalcular := !(_lSFAgente .Or. _lSFExento) .And. _lAgente
	  Else
         _lCalcular := _lAgente .And. !_lSFExento
      Endif
   Case SA1->A1_IDENT == "2"
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³A partir del 01/11/2003 se podra percibir para buenos aires   ,³
	  //³entre agentes de percepción (Levantado en HW)                  ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
      If _cImpuesto == "IB2" .And. Dtos(dDataBase) < "20031101"
	     _lCalcular := _lSFAgente .And. !_lAgente
	  Else
	     _lCalcular := _lSFAgente .And. !(_cImpuesto=="IVP" .And. _lAgente)
      EndIf
EndCase

If SA1->A1_TIPO <> "2" .and. (_cImpuesto == "IV2" .or. _cImpuesto == "IV3")
	_lCalcular := .F.
	_lEsLegal  := .F.
EndIf

ImpIncid()
aM100 := {}
AADD(aM100, _lCalcular)
AADD(aM100, _lEsLegal)
AADD(aM100, _nAlicuota)
AADD(aM100, _nValorMin)
AADD(aM100, _nSFPorcen)

RestArea(aArea)

Return( aM100 )


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³PosSFH    ³ Autor ³ Julio Cesar            ³ Data ³ 22/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Revisa si Proveedor/Cliente es Agente/Exento en Zona Fiscal  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ PosSFH()                     		                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PosSFH()

Local aPosSFH    := {}

_nSFPorcen := 1.0

DBSelectArea("SFH")
aPosSFH := GetArea()
DbSetOrder(1)
_cChave := _cCodigo

If !(DbSeek(xFilial("SFH")+_cChave+_cImpuesto+_cZonClSIGA,.F.))
	If !(DbSeek(xFilial("SFH")+_cChave+_cImpuesto+"**",.F.))
		If !(DbSeek(xFilial("SFH")+_cChave+"***"+"**",.F.))
        	RestArea(aPosSFH)
			Return
		Endif
	Endif
EndIf

_lSFAgente := (SFH->FH_AGENTE=="1")  // El Sujeto Fiscal es Agente del impuesto?
_lSFExento := (SFH->FH_ISENTO=="1")  // El Sujeto Fiscal esta exento del Impuesto?
_nSFPorcen := ROUND((100 - SFH->FH_PERCENT) /100,2) // % de Exencion del Impuesto

RestArea(aPosSFH)

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ImpIncid  ³ Autor ³ Julio Cesar            ³ Data ³ 22/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calcula la Alicuota de los Impuestos Incidentes              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ImpIncid()                     		                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpIncid()

Local _cRelBase  := ""
Local _lTabela   := .F.
Local _lDuplo    := .F.
Local aPosSFC    := {}
Local aPosSFF    := {}
Local aPosSFB    := {}     
Local aAreaIni   := GetArea()

_cImpBASE   := CriaVar("SFB","FB_CODIGO")   
_nAlicINCID := CriaVar("SFC","FC_BASE")     
_lIncidente := .F.                    
_nAlicuota  := CriaVar("SFB","FB_ALIQ")     
_nValorMin  := CriaVar("SFG","FG_IMPORTE")  

DBSelectArea("SFC")     
aPosSFC := GetArea()
DBSelectArea("SFG")    
aPosSFF := GetArea()
DBSelectArea("SFB")    
aPosSFB := GetArea()
DBSetOrder(1)
DBSeek(xFilial("SFB")+_cImpuesto)

_nAlicuota  := SFB->FB_ALIQ            
_lTabela    := (SFB->FB_TABELA == "1") // Tiene Tabla de Alicuotas?
_lDuplo     := (SFB->FB_DUPLO  == "1") // Incide sobre otro Impuesto?
_cRelBase   := SFB->FB_RELACIO         // Relacion ValorMinimo con B.Calculo

DBSelectArea("SFC")
DBSetOrder(2)                         
DBSeek(xFilial("SFC")+_cTES+_cImpuesto,.F.)

_lIncidente := !Empty(SFC->FC_INCIMP)
_cImpBASE   := SFC->FC_INCIMP         
_nAlicINCID := SFC->FC_BASE/100       

DBSelectArea("SFB")
If _lIncidente
	DBSeek(xFilial("SFB")+_cImpBASE)
	_nAlicuota := (SFB->FB_ALIQ * _nAlicINCID)      
	_cImpuesto := _cImpBASE
EndIf

If _lDuplo
	DbSeek(xFilial("SFB")+_cImpBASE)
	_nAlicuota := (SFB->FB_ALIQ * (1+_nAlicINCID))  // Alicuota del Impuesto.
	_cImpuesto := _cImpBASE
EndIf

RestArea(aPosSFB)

RestArea(aPosSFC)

If _lTabela
	_nSFG := IIF(_cTipoMov=="E",4,5)
	DBSelectArea("SFG")
	DbSetOrder(_nSFG)
	_cChaveBase := _cImpuesto
	
	IF !(DBSeek(xFilial("SFG")+_cChaveBase+_cCFO+_cZFiscal,.F.))
		IF !(DBSeek(xFilial("SFG")+_cChaveBase+_cCFO+"**",.F.))
			IF !(DBSeek(xFilial("SFG")+_cChaveBase+"***"+"**",.F.))
				RestArea(aPosSFF)
				RestArea(aAreaIni)
				Return({_nAlicuota, _nValorMin, _cRelBase })
			EndIf
		EndIf
	EndIf
	_nAlicuota := SFG->FG_ALIQ
	_nValorMin := SFG->FG_IMPORTE
	If _lIncidente .Or. _lDuplo
		If SFG->FG_IMPOSTO == _cImpBASE
			_nAlicBASE := SFG->FG_ALIQ
		EndIf
		If _lIncidente
			_nAlicuota := (_nAlicBASE * _nAlicINCID)
		EndIf
		If _lDuplo
			_nAlicuota := (_nAlicBASE * (1+_nAlicINCID))
		EndIf
		RestArea(aAreaSFF)
	EndIf
EndIf

RestArea(aAreaIni)

Return({_nAlicuota, _nValorMin, _cRelBase})