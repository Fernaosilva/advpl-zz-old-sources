#INCLUDE "MATA927A.ch"
#include "protheus.ch"
#DEFINE dDT_IETU Ctod("01/01/2008","DDMMYYYY")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออหออออออออออหอออออออหออออออออออออออออออออหออออออหอออออออออออออปฑฑ
ฑฑบPrograma  บMATA927A  บAutor  ณMarcello            บFecha บ 19/09/2008  บฑฑ
ฑฑฬออออออออออบออออออออออสอออออออสออออออออออออออออออออสออออออสอออออออออออออนฑฑ
ฑฑบDesc.     บCalculo da base para pagamento do IETU, baseando-se nos     บฑฑ
ฑฑบ          บpagamentos e recebimentos realizados em um periodo.         บฑฑ
ฑฑฬออออออออออบออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       บ IETU - Mexico                                              บฑฑ
ฑฑฬออออออออออออหออออออออหออออออหออออออออออออออออออออออออออออออออออออออออออบฑฑ
ฑฑบProgramador บ Data   บ BOPS บ  Motivo da Alteracao                     บฑฑ
ฑฑฬออออออออออออบออออออออบออออออบออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบARodriguez  บ24/02/11บ	   บ Version especial para incluir PA y RA    บฑฑ
ฑฑฬออออออออออออบออออออออบออออออบออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบLaura Medinaบ19/04/11บ      บ Version especial para incluir PE para    บฑฑ
ฑฑบ            บ        บ      บ considerar movimientos bancarios.        บฑฑ
ฑฑฬออออออออออออบออออออออบออออออบออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบLaura Medinaบ27/05/11บSDNOJTบ Version especial para que la separacion  บฑฑ
ฑฑบ            บ        บ      บ de grupos IETU sea correcta cuando existnบฑฑ
ฑฑบ            บ        บ      บ varios en un documento.                  บฑฑ
ฑฑฬออออออออออออบออออออออบออออออบออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบLaura Medinaบ02/06/11บSDNOJTบ Cambio para que tome correctamente la TC บฑฑ
ฑฑบ            บ        บ      บ pactada el cliente al momento de hacer laบฑฑ
ฑฑบ            บ        บ      บ Orden de Pago.                           บฑฑ
ฑฑฬออออออออออออบออออออออบออออออบออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบLaura Medinaบ10/06/11บSDO716บ Cambio para que tome en cuenta la TC de  บฑฑ
ฑฑบ            บ        บ      บ la orden de pago cuando la TC es diferen-บฑฑ
ฑฑบ            บ        บ      บ te a la de la debitacion del CH.         บฑฑ
ฑฑฬออออออออออออบออออออออบออออออบออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบLaura Medinaบ28/06/11บSDO716บ Considerar la moneda del banco con la    บฑฑ
ฑฑบ            บ        บ      บ cual se hace la orden de pago (que puede บฑฑ
ฑฑบ            บ        บ      บ ser diferente a la moneda con la que se  บฑฑ
ฑฑบ            บ        บ      บ hace la orden de pago).                  บฑฑ
ฑฑฬออออออออออออบออออออออบออออออบออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบLaura Medinaบ30/06/11บSDQCPXบ Cambios para considerar los descuentos   บฑฑ
ฑฑบ            บ        บ      บ al momento de hacer la factura y que se  บฑฑ
ฑฑบ            บ        บ      บ tome en cuenta para el Cierre del IETU.  บฑฑ
ฑฑฬออออออออออออบออออออออบออออออบออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบLaura Medinaบ28/07/11บSDO716บ Cambio para que t.ome en cuenta la TC de บฑฑ
ฑฑบ            บ        บ      บ la orden de pago cuando se pacta una TC  บฑฑ
ฑฑบ            บ        บ      บ diferente a la del dํa.                  บฑฑ
ฑฑฬออออออออออออบออออออออบออออออบออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบARodriguez  บ13/09/11บTDLFLJบ-CMP (compensaciones): si por PE graban   บฑฑ
ฑฑบ            บ        บ      บ moneda, dejar calculo de % con moneda y  บฑฑ
ฑฑบ            บ        บ      บ tasa de la factura para que sea correcto บฑฑ
ฑฑฬออออออออออออบออออออออบออออออบออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบARodriguez  บ21/10/11บTDVBZTบ-Debitacion posterior en moneda 3         บฑฑ
ฑฑบ            บ        บTDVCCWบ-Pago en parcialidad, debitaci๓n autom.   บฑฑ
ฑฑบ            บ        บ      บ TC pactada, moneda 3                     บฑฑ
ฑฑฬออออออออออออบออออออออบออออออบออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบARodriguez  บ26/10/11บTDVPJFบ-Mostrar ingresos, cualquier moneda       บฑฑ
ฑฑฬออออออออออออบออออออออบออออออบออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบLaura Medinaบ08/11/11บTDVSX8บ Cambio para que t.ome en cuenta la TC delบฑฑ
ฑฑบ            บ        บ      บ cobro realizado (recibo)                 บฑฑ
ฑฑฬออออออออออออบออออออออบออออออบออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบARodriguez  บ15/11/11บTDYKN8บ-Compensaciones otra moneda, tasa pactada บฑฑ
ฑฑบ            บ        บTDYKNGบ-Compensaciones todas las monedas vs PA   บฑฑ
ฑฑฬออออออออออออบออออออออบออออออบออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบARodriguez  บ29/11/11บ      บ-Restaurar correcci๓n del llamado TDVPJF  บฑฑ
ฑฑบ            บ        บ      บ perdida en revisi๓n 08/11/11 TDVSX8      บฑฑ
ฑฑบARodriguez  บ30/11/11บ      บ-Restaurar correcci๓n del llamado TDVPJF  บฑฑ
ฑฑบ            บ        บ      บ eliminar filtro de E5_MOTBX en ingresos  บฑฑ
ฑฑฬออออออออออออบออออออออบออออออบออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบARodriguez  บ07/02/12บTELAPQบ-Fecha 1: PA en MN con CH debito inmediatoบฑฑ
ฑฑบ            บ        บ      บ Fecha 2: NF en otra moneda               บฑฑ
ฑฑบ            บ        บ      บ Fecha 3: Compensacion ==> paridad del diaบฑฑ
ฑฑฬออออออออออออบออออออออบออออออบออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบARodriguez  บ10/02/12บTEMRY1บ-PA en MN con CH debito inmediato         บฑฑ
ฑฑบ            บ        บ      บ NF en otra moneda                        บฑฑ
ฑฑบ            บ        บ      บ Compensacion cambiando paridad; OK       บฑฑ
ฑฑบ            บ14/02/12บ      บ-Considerar que hay PE en ordenes de pago บฑฑ
ฑฑบ            บ        บ      บ que aseguran campo de moneda en movtos   บฑฑ
ฑฑบ            บ        บ      บ bancarios (SE5)                          บฑฑ 
ฑฑบLaura Medinaบ06/03/12บTEPOAYบ Modificaci๓n para que se valide la serie บฑฑ
ฑฑบ            บ        บ      บ del recibo y no se dupliquen movimientos.บฑฑ 
ฑฑบLaura Medinaบ08/03/12บTEPRANบ Validar si los PA/RA estan compensados,  บฑฑ
ฑฑบ            บ        บ      บ para que no se muentren de nuevo, aunque บฑฑ
ฑฑบ            บ        บ      บ el parametro MV_IETUANT sea 1 (1=Si;2=No)บฑฑ
ฑฑบLaura Medinaบ16/04/12บTESUCQบ Se realizo un cambio para que tome la TC บฑฑ
ฑฑบ            บ        บP11   บ del dํa del debito (en la SE5 para P11 seบฑฑ
ฑฑบ            บ        บ      บ graba de diferente forma la informaci๓n).บฑฑ
ฑฑบLaura Medinaบ08/05/12บTEWWSKบ Modificaci๓n para considerar los movimi- บฑฑ
ฑฑบ            บ        บP11   บ entos que vienen del modulo de SIGALOJA. บฑฑ
ฑฑบLaura Medinaบ25/05/12บTFBBX2บ En caso de que un pago se haga con TF, noบฑฑ
ฑฑบ            บ        บP11   บ existe TC (deb posterior), por lo que no บฑฑ
ฑฑบ            บ        บ      บ se debe validar.                         บฑฑ  
ฑฑบLaura Medinaบ10/07/12บTFDMC6บ No considerar RA/PA compensados si el RA/บฑฑ
ฑฑบ            บ        บP11   บ PA es de un mes distinto (anterior) al   บฑฑ
ฑฑบ            บ        บ      บ mes de la compensaci๓n.                  บฑฑ 
ฑฑบLaura Medinaบ24/01/13บTGKSXTบ Considere PA con tipo CH (sin compensar).บฑฑ
ฑฑบ            บ        บP11   บ                                          บฑฑ       
ฑฑบLaura Medinaบ25/01/13บTGKSXXบ Se muestren PA compensados parcialmente, บฑฑ
ฑฑบ            บ        บP11   บ solo muestra el docto compensado pero el บฑฑ
ฑฑบ            บ        บ      บ resto del PA no lo muestra.              บฑฑ  
ฑฑบLaura Medinaบ13/02/13บTGQNP7บ Se estan replicando los llamados de P10: บฑฑ
ฑฑบ            บ        บ      บ TGCEI5,TFYOUO y TFYYBA.                  บฑฑ 
ฑฑบ            บ        บTGCEI5บ-Considerar reversi๓n compensaci๓n de PA  บฑฑ
ฑฑบ            บ        บ      บ en el mismo periodo. NF:prov1, PA:prov2  บฑฑ 
ฑฑบ            บ        บTFYOU0บ-Seleccionar registros solo Pagos/Cobros  บฑฑ
ฑฑบ            บ        บ      บ de acuerdo al proceso                    บฑฑ     
ฑฑบ            บ        บTFYYBAบ-Generacion de los PE IETUSD1P y IETUSF1P บฑฑ  
ฑฑบLaura Medinaบ14/02/13บTGQNPJบ Crear PE al momento de identificar los RAบฑฑ
ฑฑบ            บ        บ      บ y solo cuando se encuentre activado el   บฑฑ 
ฑฑบ            บ        บ      บ parametro MV_IETUANT = 1.                บฑฑ 
ฑฑบLaura Medinaบ20/02/13บTGRZE7บ Incluir 2 opciones al parametr MV_IETUANTบฑฑ
ฑฑบ            บ        บ      บ 1= Considerar PA/RA (NO compensadas)     บฑฑ 
ฑฑบ            บ        บ      บ 2= No Considerar PA/RA (NO compensadas)  บฑฑ 
ฑฑบ            บ        บ      บ 3= Solo considerar PA (NO compensados)   บฑฑ 
ฑฑบ            บ        บ      บ 4= Solo considerar RA (NO compensados)   บฑฑ  
ฑฑบLaura Medinaบ21/02/13บTGSAZ0บ Actualizar TC cuando se tiene reversion  บฑฑ
ฑฑบ            บ        บ      บ de compensacion de PA.                   บฑฑ 
ฑฑบ            บ        บ      บ Actualizar fecha de compensacion cuando  บฑฑ 
ฑฑบ            บ        บ      บ existen varias reversiones sobre la mismaบฑฑ 
ฑฑบ            บ        บ      บ compensaci๓n.                            บฑฑ 
ฑฑบARodriguez  บ27/02/13บTGSMZSบ-PA/RA: Manejo de E5_DOCUMENT de acuerdo aบฑฑ
ฑฑบ            บ        บ      บ long. campos E?_PREFIXO y E?_NUM de SX3  บฑฑ
ฑฑบ            บ        บ      บ-Corr en el manejo de RA segun parametros บฑฑ 
ฑฑบLaura Medinaบ01/04/13บTGWJAJบ-Mostrar de manera correcta los registros บฑฑ
ฑฑบ            บ        บ      บ compensados entre RA vs. NF.             บฑฑ 
ฑฑบ            บ11/04/13บ      บ-Modificacion en la validacion de la com- บฑฑ
ฑฑบ            บ        บ      บ pensacion, para que use el cliente del RAบฑฑ
ฑฑบ            บ        บ      บ y no el del NF.                          บฑฑ   
ฑฑบLaura Medinaบ09/05/13บTHDYV3บ-Cambio para que se utilice la fecha de   บฑฑ
ฑฑบ            บ        บ      บ baja del recibo(para la TC) y no la fechaบฑฑ 
ฑฑบ            บ        บ      บ de emisi๓n del documento (NF).           บฑฑ    
ฑฑบLaura Medinaบ05/06/13บTHJIDBบ-Cambio para que no muestre los registros บฑฑ
ฑฑบ            บ        บ      บ de descuento en un recibo de cobro.      บฑฑ 
ฑฑบ            บ18/06/13บ      บ-Se agrego la validaci๓n para los descuen-บฑฑ
ฑฑบ            บ        บ      บ tos desde el query.                      บฑฑ 
ฑฑบLaura Medinaบ18/06/13บTHJLXXบ-Cambio para que no muestre los registros บฑฑ
ฑฑบ            บ        บP11   บ de descuento en un recibo de cobro.      บฑฑ 
ฑฑบLaura Medinaบ12/08/13บTHTJAOบ-Cambio para que tome correctamente los   บฑฑ
ฑฑบ            บ        บP11   บ descuentos en las OP.                    บฑฑ 
ฑฑบLaura Medinaบ14/08/13บ      บ-Que en las CMP coloque la palabra "CMP"  บฑฑ
ฑฑบ            บ        บ      บ en el lugar de la OP (ya que se queda en บฑฑ
ฑฑบ            บ        บ      บ blanco este campo.                       บฑฑ
ฑฑบLaura Medinaบ30/12/13บTIAJ00บ-Cuando una factura tenga aplicada una    บฑฑ 
ฑฑบ            บ        บ      บ multa no se debe prorratear con el resto บฑฑ 
ฑฑบ            บ        บ      บ de las facturas (mofificacion realizada  บฑฑ
ฑฑบ            บ        บ      บ por LSamaniego)                          บฑฑ  
ฑฑศออออออออออออสออออออออสออออออสออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

Function MATA927A()
Local aArea		:= GetArea() 
Local cMesAno	:= "      "
Local nOpc		:= 0
Local lOk		:= .F.
Local oDlg
Local oMesAno
Local oFtArial8b

Private lReversao := .F.
Private cIETUANT  := Alltrim(GetNewPar("MV_IETUANT","2")) //LEMP(27/05/11):Parametro para considerar pagos anticipados (1=Si, 2/vacio=No)

IetuPerg()
While !lOk            
	lReversao := .F.
	If Pergunte("IETUCL",.T.)                                                               
		cMesAno := StrZero(MV_PAR01,2) + StrZero(MV_PAR02,4)
		lOk := M927AVal(cMesAno)
	Else
		cMesAno := ""
		lOk := .T.
	Endif
Enddo
If !Empty(cMesAno)
	oFtArial8b := TFont():New("Arial",,,,.T.,,,8,.F.,,,,,,,)
	oDlg:=TDialog():New(0,0,250,500,STR0001,,,,,,,,,.T.,,,,,) //"Cแlculo da base para IETU"
		oPnlCentro := TPanel():New(01,01,,oDlg,oFtArial8B,,,,RGB(221,221,221),5,15,.F.,.F.)
			oPnlCentro:Align := CONTROL_ALIGN_ALLCLIENT
		oPnlTopo := TPanel():New(01,01,,oDlg,,,,,RGB(221,221,221),5,30,.F.,.F.)
			oPnlTopo:Align := CONTROL_ALIGN_TOP
			oPnlTopo:nHeight := 50
			@05,000 Say " " + STR0012 + " " + STR0013 + " (mm/aaaa):" Size 180,10 Pixel Font oFtArial8b Color CLR_BLUE Of oPnlTopo //"Mes / Ano"###"fechamento"
			@04,115 MsGet oMesAno Var cMesAno Size 30,08 Picture "@R 99 / 9999" Pixel Font oFtArial8b Of oPnlTopo When .F.
		oDlg:bInit := {||M927ACalc(Substr(cMesAno,1,2),Substr(cMesAno,3),oPnlCentro,.T.),oDlg:End()}
		oDlg:lCentered := .T.
	oDlg:Activate()
Endif
RestArea(aArea)
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM927AVal  บAutor  ณMarcello            บFecha ณ 19/09/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidar os dados informados pelo usuario                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IETU - Mexico                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function M927AVal(cVal)
Local lRet		:= .T.
Local cMes		:= ""
Local cAno		:= ""
Local cAnoMes	:= ""

cMes := StrZero(Val(Substr(cVal,1,2)),2)
cAno := StrZero(Val(Substr(cVal,3)),4)
lRet := (cMes >= "01" .And. cMes <= "12")
If !lRet
	MsgStop(STR0012 + " " + STR0014 + ". " + STR0015 + ".",STR0004) //"Mes / Ano"###"invแlido"###"Informe-os corretamente"###"Aten็ใo"
Else
	If Val(cAno) < Year(dDT_IETU)
		lRet := .F.
		MsgStop(STR0027 + ". " + STR0028 + " " + Dtoc(dDT_IETU))		//"O perํodo informado nใo ้ vแlido para o cแlculo da base de IETU"###"Informe um perํodo a partir de"
	Else
		cAnoMes := cAno + cMes
		DbSelectArea("CDJ")
		DbSetOrder(1)
		CDJ->(DbGoBottom())
		If !(CDJ->(Eof()))
			cUltMes := CDJ->CDJ_FECHA
			If cAnoMes == cUltMes
				cMsg := cMes + "/" + cAno + " " + STR0016 + ". " + STR0005 + "." //"ษ necessแrio executar a reversใo para continuar esta opera็ใo" //"jแ foi encerrado"
				cMsg += " " + STR0006 + " " + cMes + "/" + cAno + " ?" //"Deseja executar a reversใo para"
				lRet := MsgYesNo(cMsg)
			Else
				If cAnoMes < cUltMes
					cMsg := cMes + "/" + cAno + " " + STR0017 + ". " + STR0007 + "." //"Para executar seu fechamento ้ necessแrio reverter o fechamento dos meses anteriores" //"้ inferior ao ๚ltimo m๊s encerrado"
					MsgAlert(cMsg)
					lRet := .F.
				Endif
			Endif
		Endif
	Endif
Endif
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM927ACalc บAutor  ณMarcello            บFecha ณ 19/09/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalcula a base de IETU e atualiza os arquivos CDJ e CDK.    บฑฑ
ฑฑบ          ณBaseado no rdmake enviado                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IETU - Mexico                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function M927ACalc(cMes,cAno,oPnl,lReverter)
Local cAnoMes	:= ""
Local cUltMes	:= ""
Local lCalcula	:= .T.
Local dFecha1	:= Ctod("01/" + cMes + "/" + cAno,"DDMMYYYY")
Local dFecha2	:= Ctod(StrZero(Last_day(dFecha1),2) + "/" + cMes + "/" + cAno,"DDMMYYYY")

Private aDetCob	:= {}  		// Array de Detalle de totales, contiene la fecha del pago o cobro, el grupo Ietu, el total de cobro o pago,Documento, Serie, Orden de Pago o Recibo.
Private aDetPag	:= {}  
Private aGrpIETU	:= {}

Default lReverter := .T.

cAnoMes := cAno + cMes
DbSelectArea("CDJ")
DbSetOrder(1)
CDJ->(DbGoBottom())
If !(CDJ->(Eof()))
	cUltMes := CDJ->CDJ_FECHA
	If cAnoMes >= cUltMes
		If cAnoMes == cUltMes
			If  lReverter
				M929ARever(cMes,cAno,oPnl)
				lCalcula := .T.
			Endif
		Else
			lCalcula := .T.
		Endif
	Endif
Endif
If lCalcula
	M927APag(cMes,cAno,oPnl)
	M927ARec(cMes,cAno,oPnl)
 	If Len(aDetPag) > 0 .Or. Len(aDetCob) > 0
		M927AFec(cMes,cAno,oPnl)
		If MsgYesNo(STR0008 + ". " + STR0009 + " ?","IETU") //"Processo encerrado"###"Deseja emitir o relat๓rio"
			M977ARelat("",dFecha1,dFecha2,1)
		Endif
	Else
		MsgAlert(cMes + "/" +  cAno +  " - " + STR0010 + ".","IETU") //"Nใo se encontrou dados para o fechamento"
	Endif
Endif
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM927APag  บAutor  ณMarcello            บFecha ณ 24/09/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessa as saidas (egresos) para base do IETU              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IETU - Mexico                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function M927APag(cMes,cAno,oPnl)
Local cQuery	:= ""
Local cQryAux	:= ""
Local cFilUsr	:= ""
Local cAlias	:= ""
Local cIetuGrp	:= ""
Local cFilSEK	:= ""
Local cFilSE5	:= ""
Local cFilSE	:= ""
Local cChave	:= ""
Local cCpoIVC	:= ""
Local cCpoIEP	:= ""
Local cCpoImp	:= ""
Local cArqTrab	:= ""
Local cIEPS		:= SubStr(GetNewPar("MV_IEPS ",""),1,3)
Local nValTit	:= 0
Local nI		:= 0
Local nTit		:= 0
Local nPos		:= 0
Local nPorc		:= 0
Local nPorcTit	:= 0
Local nTtlOrd	:= 0
Local nTtlTits	:= 0
Local nVlrBase	:= 0
Local nReg		:= 0
Local dFecha1	:= Ctod("01/" + cMes + "/" + cAno,"DDMMYYYY")
Local dFecha2	:= Ctod(StrZero(Last_day(dFecha1),2) + "/" + cMes + "/" + cAno,"DDMMYYYY")
//Local aGrpIETU	:= {}
Local aTitulos	:= {}
Local aCompens	:= {}
Local aEstrSE5	:= {}
Local lRet		:= .T.
Local oMsg
Local oSepar
Local oMeter
Local cIETUPA	:= GetNewPar("MV_IETUPA","0000")
Local aCpiaPag  := {}
Local dFechOrdPg:= ctod("//")   //LEMP(10/06/11)
Local cTipMoeSEK:= ""           //LEMP(16/06/11)
Local cMonedaBco:= ""           //LEMP(28/06/11)
Local cDocumen  := ""			//ARL(13/09/11)
Local nLenDoc   := TamSX3("E2_NUM")[1]	//ARL(13/09/11)
Local dFechaDeb := CtoD("")		//ARL(20/10/11)
Local lDebitoPost := .F.		//ARL(20/10/11)
Local nTtlPags	:= 0			//ARL(16/11/11)
Local lCmpRev := .F.			//ARL(17/11/11)
Local lIETUSD1P := ExistBlock("IETUSD1P")	  //LEMP(13/02/13)-TGQNP7
Local lIETUSF1P := ExistBlock("IETUSF1P")     //LEMP(13/02/13)-TGQNP7
Local lContinua	:= .F.		    //LEMP(13/02/13)-TGQNP7
Local aDetPagPE	:= {}			//LEMP(13/02/13)-TGQNP7
Local cFornece	:= ""			//ARL(16/11/12)
Local cLojaFor	:= ""			//ARL(16/11/12) 
Local nPrefijo  := TamSX3("E2_PREFIXO")[1]    //LEMP(TFDMC6-10/07/12):Validar si se imprimen RA/PA no compensadas  
Local nNumero   := TamSX3("E2_NUM")[1]        //LEMP(TFDMC6-10/07/12):Validar si se imprimen RA/PA no compensadas
Local nTipo     := TamSX3("E2_TIPO")[1]   
Local nValSE2   := 0                          //LEMP(TGKSXX-24/01/13):Validar que se impriman PA compensadas parcialmente


/*
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณEstrutura do array aTitulos:                ณ
ณ1) Tipo - 1 compensacao; 0 normal           ณ
ณ2) Ordem de pago                            ณ
ณ3) Numero do documento (fatura)             ณ
ณ4) Serie do documento                       ณ
ณ5) Fornecedor                               ณ
ณ6) Filial do fornecedor                     ณ
ณ7) Valor                                    ณ
ณ8) Especie (CH,EF,TF,NCP,NDI etc)           ณ
ณ9) Documento (no caso de compensacao, possuiณ
ณ   o documento original da compensacao)     ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณEstrutura do array aDetPag                   ณ
ณ01) Data                                     ณ
ณ02) Grupo de IETU                            ณ
ณ03) Valor                                    ณ
ณ04) Documento (fatura)                       ณ
ณ05) Serie do documento                       ณ
ณ06) Ordem de pago                            ณ
ณ07) Fornecedor                               ณ
ณ08) Filial do fornecedor                     ณ
ณ09) Tipo pagamento ("P")                     ณ
ณ10) Especie (CH,EF,TF,NCP,NDI etc)           ณ
ณ11) Documento (no caso de compensacao, possuiณ
ณ    o documento original da compensacao)     ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
*/
@01,01 Say oMsg Var " " + STR0011 Size 180,10 Pixel Of oPnl //"Preparando as informa็๕es sobre pagamentos"
oMsg:Align := CONTROL_ALIGN_TOP
oMsg:nHeight := 15
oSepar := TPanel():New(01,01,,oPnl,,,,,RGB(221,221,221),5,15,.F.,.F.)
	oSepar:Align := CONTROL_ALIGN_TOP
	oSepar:nHeight := 25
oPnl:Refresh()
ProcessMessages()
//
SB1->(DbSetOrder(1))
SD1->(DbSetOrder(1))
SF1->(DbSetORder(1))
SF2->(DbSetORder(1))
cFilSEK := xFilial("SEK")
SEK->(DbSetOrder(1))
cFilSE5 := xFilial("SE5")
SE5->(DbSetORder(7))
//
DbSelectArea("SFB")
DbSetOrder(1)
SFB->(DbSeek(xFilial("SFB")+"IVC"))
cCpoIVC := "SD1->D1_VALIMP" + AllTrim(SFB->FB_CPOLVRO)
SFB->(DbSeek(xFilial("SFB")+cIEPS))
cCpoIEP := "SD1->D1_VALIMP" + AllTrim(SFB->FB_CPOLVRO)
//
aDetPag := {}
#IFDEF TOP
	cQuery := "select count(*) as TTLREG from " + RetSqlName("SE5")
	cQuery += " where"
	cQuery += " D_E_L_E_T_=''"
	cQuery += " and E5_FILIAL = '" + cFilSE5 + "'"
	cQuery += " and ("
	cQryAux := "(E5_DATA >= '" + Dtos(dFecha1) + "'"
	cQryAux += " and E5_DATA <= '" + Dtos(dFecha2) + "'"
	cQryAux += " and ("
	cQryAux += "(E5_RECPAG = 'P' and E5_SITUACA <> 'C' and E5_TIPODOC <> 'ES' and E5_TIPODOC <> 'BA' and E5_TIPODOC <> 'DC' )"
	cQryAux += " or "
	cQryAux += "(E5_MOTBX='CMP' and E5_RECPAG = 'R' and E5_SITUACA <> 'C' and E5_TIPODOC = 'ES')"
	cQryAux += " or "
	cQryAux += "(E5_MOTBX='NOR' and E5_RECPAG = 'P' and E5_SITUACA <> 'C' and E5_TIPODOC = 'VL')"  //Baixa Automatica ... IN ('P','R')  //LEMP(13/02/13)-TGQNP7
	cQryAux += "))"
	/*
	Ponto de entrada para alteracao do filtro*/
	If ExistBlock("IETUFILP")
		cFilUsr	:=	ExecBlock("IETUFILP",.F.,.F.,{cQryAux})
		If !Empty(cFilUsr)
			cQryAux := cFilUsr
		Endif
	Endif
	cQuery += cQryAux + ")"
	//
	cAlias := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	nReg := (cAlias)->TTLREG
	(cAlias)->(DbCloseArea())
	//
	cQuery := "select E5_DATA,E5_TIPO,E5_TIPODOC,E5_VALOR,E5_MOEDA,E5_VLMOED2,E5_ORDREC,E5_MOTBX,E5_DTDISPO,E5_NUMERO,E5_PREFIXO,E5_PARCELA,E5_FORNECE,E5_CLIENTE,E5_LOJA,E5_DOCUMEN,E5_CLIFOR,E5_TXMOEDA,E5_MOEDA,E5_RECPAG,R_E_C_N_O_ from " + RetSqlName("SE5")
	cQuery += " where"
	cQuery += " D_E_L_E_T_=''"
	cQuery += " and E5_FILIAL = '" + cFilSE5 + "'"
	cQuery += " and ("
	cQuery += cQryAux + ")"
	cAlias := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	TCSetField(cAlias,"E5_DATA","D",8,0)
#ELSE
	cAlias:= GetNextAlias()
	aEstrSE5 := SE5->(DbStruct())
	cArqTrab := CriaTrab(Nil,.F.)
	DbCreate(cArqTrab,aEstrSE5)
 	dbUseArea(.T.,,cArqTrab,cAlias,.F.,.F.)
 	cFilSE5 := xFilial("SE5")
	cQuery += "SE5->E5_FILIAL == '" + cFilSE5 + "'"
	cQuery += " .and. ("
	cQryAux := "(Dtos(SE5->E5_DATA) >= '" + Dtos(dFecha1) + "'"
	cQryAux += " .and. Dtos(SE5->E5_DATA) <= '" + Dtos(dFecha2) + "'"
	cQryAux += " .and. ("
	cQryAux += "(SE5->E5_RECPAG == 'P' .and. SE5->E5_SITUACA <> 'C' .and. SE5->E5_TIPODOC <> 'ES' .and. SE5->E5_TIPODOC <> 'BA' and E5_TIPODOC <> 'DC' )"
	cQryAux += " .or. "
	cQryAux += "(SE5->E5_MOTBX == 'CMP' .and. SE5->E5_RECPAG == 'R' .and. SE5->E5_SITUACA <> 'C' .and. SE5->E5_TIPODOC == 'ES')"
	cQryAux += " .or. "
	cQryAux += "(SE5->E5_MOTBX == 'NOR' .and. SE5->E5_RECPAG $ 'P|R' .and. SE5->E5_SITUACA <> 'C' .and. SE5->E5_TIPODOC == 'VL')"  //Baixa Automatica
	cQryAux += "))"
	/*
	Ponto de entrada para alteracao do filtro*/
	If ExistBlock("IETUFILP")
		cFilUsr	:=	ExecBlock("IETUFILP",.F.,.F.,{cQryAux})
		If !Empty(cFilUsr)
			cQryAux := cFilUsr
		Endif
	Endif
	cQuery += cQryAux + ")"
	DbSelectArea("SE5")
 	SE5->(DbSetOrder(1))
 	SE5->(DbSeek(cFilSE5,.T.))
 	While !(SE5->(Eof())) .And. SE5->E5_FILIAL == cFilSE5
		If &(cQuery)
	 		(cAlias)->(DbAppend())
	 		For nI := 1 To Len(aEstrSE5)
	 			cCpo := aEstrSE5[nI,1]
 				(cAlias)->(&cCpo) := SE5->&cCpo
	 		Next
	 	Endif
 		SE5->(DbSkip())
 	Enddo
 	nReg := (cAlias)->(RecCount())
#ENDIF
dbSelectArea(cAlias)
(cAlias)->(DbGotop())
oMsg:cCaption := " " + STR0019 + ". " + STR0020 + "..."		//"Executando o cแlculo dos pagamentos efetuados"###"Aguarde"
oPnl:Refresh()
ProcessMessages()
oMeter := TMeter():New(08,08,,nReg+1,oSepar,oPnl:nClientWidth-16,8,,.T.,,,.F.,,,,,)
oMeter:Align := CONTROL_ALIGN_TOP
oMeter:nHeight := 15
nReg := 0

While !((cAlias)->(Eof()))
	aTitulos := {}
	aCompens := {}
	nTtlOrd  := 0
	nTtlTits := 0
	nTaxaSEK := 0				//LEMP(28/07/11)
	dFechOrdPg := ctod("//")	//LEMP(10/06/11)
	cMonedaBco := ""			//LEMP(28/06/11)
	cTipMoeSEK := ""			//LEMP(28/06/11)
	dFechaDeb := CtoD("")		//ARL(20/10/11)
	lDebitoPost := .F.			//ARL(20/10/11)  LEMP(16/04/12):Se va a utilizar
	nTtlPags := 0				//ARL(16/11/11)
	lCmpRev := .F.				//ARL(17/11/11)  
	nValSE2   := 0             //LEMP(24/01/13)  
	
	//LEMP(TFDMC6-10/07/12):Validar si se imprimen RA/PA no compensadas (Solo cuando se consideren RA/PA sin compensar)
	If  cIETUANT $ '1|3'   //LEMP(TGRZE7-20/01/13):Agregar la opcion de 'solo considerar PA'
		//Validar si el PA fue generado en mes diferente a la compensacion
		If  SUBSTR((cAlias)->E5_DOCUMENT,nPrefijo+nNumero+2,nTipo)==PADR("PA",nTipo) //ARL (26/02/2013)
			If  VldPAComp((cAlias)->E5_CLIFOR,(cAlias)->E5_LOJA,SUBSTR((cAlias)->E5_DOCUMENT,nPrefijo+1,nNumero),SUBSTR((cAlias)->E5_DOCUMENT,1,nPrefijo),;
				(cAlias)->E5_PARCELA,PADR("PA",nTipo),Month((cAlias)->E5_DATA))      
				(cAlias)->(DbSkip())
				Loop
			Endif
		Endif
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณUma compensacao pode ser  feita de duas maneiras:          ณ
	//ณ1 - Manualmente, associando um titulo de compensacao       ณ
	//ณ     (ncp por exemplo) a um titulo a pagar.                ณ
	//ณ2 - "Automaticamente", incluindo um titulo de compensacao  ณ
	//ณ     na ordem de pago. Neste caso o valor da compensacao e ณ
	//ณ     subtraido do valor total da ordem de pago.            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If (cAlias)->E5_MOTBX == "CMP"
		// <ARL> (12/09/11) Usar TC pactada
		If Empty((cAlias)->E5_MOEDA)
			nValTit := xMoeda((cAlias)->E5_VALOR,Val((cAlias)->E5_MOEDA),1,(cAlias)->E5_DATA,MsDecimais(1))
		Else
			nValTit := xMoeda((cAlias)->E5_VLMOED2,Val((cAlias)->E5_MOEDA),1,(cAlias)->E5_DATA,MsDecimais(1),(cAlias)->E5_TXMOEDA)
		Endif
		cDocumen := Substr((cAlias)->E5_DOCUMEN ,1 , 3 + nLenDoc + 1 + 3)
		// <\ARL>
		aAreaQRy:=GetArea()
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณQuando uma compensacao e cancelada, e criado um registro de estorno. Este estornoณ
		//ณe guardado para ser subtraido do valor pago.                                     ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If (cAlias)->E5_TIPODOC == "ES" // .And. !((cAlias)->E5_TIPO $ MVPAGANT)	// ARL (16/11/2012) Reversi๓n compensaci๓n PA en el mismo periodo
			DbSelectArea("SE2")
			SE2->(dbSetOrder(1))
			If (cAlias)->E5_TIPO == "NF "
				DbSeek(xFilial("SE2") +	  (cAlias)->E5_PREFIXO+	(cAlias)->E5_NUMERO+(cAlias)->E5_PARCELA+(cAlias)->E5_TIPO+(cAlias)->E5_CLIFOR+(cAlias)->E5_LOJA  ,.f.)
				// 14/02/2012; PE's en ordenes de pago forzan valor en SE5->E5_MOEDA
				If Empty((cAlias)->E5_MOEDA) .Or. (!(cAlias)->E5_VALOR==(cAlias)->E5_VLMOED2 .And. !(cAlias)->E5_VLMOED2==0)
					//nValTit := xMoeda((cAlias)->E5_VLMOED2,SE2->E2_MOEDA,1,(cAlias)->E5_DATA,MsDecimais(1),SE2->E2_TXMOEDA) //LEMP(TGSAZ0-21/02/13):Considerar la TC
					nTaxaSEK := Round( (cAlias)->E5_VALOR / (cAlias)->E5_VLMOED2 , MsDecimais(1) )   
					nValTit := xMoeda((cAlias)->E5_VLMOED2,SE2->E2_MOEDA,1,(cAlias)->E5_DATA,MsDecimais(1),nTaxaSEK)
				Else
					nValTit := xMoeda((cAlias)->E5_VLMOED2,SE2->E2_MOEDA,1,(cAlias)->E5_DATA,MsDecimais(1),SE2->E2_TXMOEDA)
				Endif
				
			Else
				//If(DbSeek(xFilial("SE2") +	(cAlias)->E5_DOCUMEN ,.f.))   	// ARL (13/09/11)
				If(DbSeek(xFilial("SE2") +	cDocumen ,.f.))
					// 14/02/2012; PE's en ordenes de pago forzan valor en SE5->E5_MOEDA
				 	//If(Empty((cAlias)->E5_MOEDA))
					If Empty((cAlias)->E5_MOEDA) .Or. (!(cAlias)->E5_VALOR==(cAlias)->E5_VLMOED2 .And. !(cAlias)->E5_VLMOED2==0)
				 		nValTit := xMoeda((cAlias)->E5_VLMOED2,SE2->E2_MOEDA,1,(cAlias)->E5_DATA,MsDecimais(1),SE2->E2_TXMOEDA)
					EndIf
				EndIf
			EndIf
			Aadd(aTitulos,{0,"",(cAlias)->E5_NUMERO,(cAlias)->E5_PREFIXO,(cAlias)->E5_FORNECE,(cAlias)->E5_LOJA,-nValTit,1,(cAlias)->E5_TIPO,"",(cAlias)->E5_TXMOEDA,SE2->E2_FORNECE,SE2->E2_LOJA})
			lCmpRev := .T.	// ARL (17/11/11) Identificar reversi๓n de compensaci๓n para acumulaci๓n en detalle de pagos
		Else
			If (cAlias)->E5_TIPO == "NF "
				DbSelectArea("SE2")
				SE2->(dbSetOrder(1))
				DbSeek(xFilial("SE2") + (cAlias)->E5_PREFIXO + (cAlias)->E5_NUMERO + (cAlias)->E5_PARCELA + (cAlias)->E5_TIPO + (cAlias)->E5_CLIFOR + (cAlias)->E5_LOJA , .f.)
				//If(Empty((cAlias)->E5_MOEDA) )	// ARL (13/09/11) Se utiliza para calcular porcentaje vs valor total de la factura
				// 14/02/2012; PE's en ordenes de pago forzan valor en SE5->E5_MOEDA
				//If Empty((cAlias)->E5_MOEDA) .And. !(cAlias)->E5_VALOR==(cAlias)->E5_VLMOED2
				If !(cAlias)->E5_VALOR==(cAlias)->E5_VLMOED2 .And. !(cAlias)->E5_VLMOED2==0
					// 07/02/2012; PA=MN, NF=M? ==> tomar la paridad de la fecha de compensacion
					//nTaxaSEK := RecMoeda((cAlias)->E5_DATA, SE2->E2_MOEDA)
					// 10/02/2012; PA=MN, NF=M? ==> tomar la paridad de compensacion; segun la fecha o pactada
					nTaxaSEK := Round( (cAlias)->E5_VALOR / (cAlias)->E5_VLMOED2 , MsDecimais(1) )
					nValTit := xMoeda((cAlias)->E5_VLMOED2,SE2->E2_MOEDA,1,(cAlias)->E5_DATA,MsDecimais(1),nTaxaSEK)
				Else
					nValTit := xMoeda((cAlias)->E5_VLMOED2,SE2->E2_MOEDA,1,(cAlias)->E5_DATA,MsDecimais(1),SE2->E2_TXMOEDA)
				Endif
			Else
				DbSelectArea("SE2")
				SE2->(dbSetOrder(1))
				//If(DbSeek(xFilial("SE2") +	(cAlias)->E5_DOCUMEN ,.f.))   // ARL (13/09/11)
				If(DbSeek(xFilial("SE2") +	cDocumen ,.f.))
				 	//If(Empty((cAlias)->E5_MOEDA))	// ARL (13/09/11) Se utiliza para calcular porcentaje vs valor total de la factura
				 		nValTit := xMoeda((cAlias)->E5_VLMOED2,SE2->E2_MOEDA,1,(cAlias)->E5_DATA,MsDecimais(1),SE2->E2_TXMOEDA)
					//EndIf
				EndIf
			EndIf
			Aadd(aTitulos,{0,Iif(Alltrim((cAlias)->E5_TIPODOC)="CP","CMP",""),(cAlias)->E5_NUMERO,(cAlias)->E5_PREFIXO,(cAlias)->E5_FORNECE,(cAlias)->E5_LOJA,nValTit,1,(cAlias)->E5_TIPO,"",(cAlias)->E5_TXMOEDA})
		Endif
		RestArea(aAreaQRy)
		// <ARL 16/11/11>
		nTtlPags += (cAlias)->E5_VLMOED2
		If !Empty((cAlias)->E5_TXMOEDA) .And. (cAlias)->E5_TXMOEDA != 1
			// Baja/Estorno: Tasa pactada
			nTaxaSEK := (cAlias)->E5_TXMOEDA
		Endif
		// <\ARL>		
	Else
		If (cAlias)->E5_TIPO == "CH "
		    aArea:=GetArea()
			cOrdPago := Alltrim((cAlias)->E5_NUMERO)
			DbSelectArea("SE2")
			SE2->(dbSetOrder(1))
			DbSeek(xFilial("SE2") +	(cAlias)->E5_PREFIXO+(cAlias)->E5_NUMERO+(cAlias)->E5_PARCELA+(cAlias)->E5_TIPO+(cAlias)->E5_CLIFOR+(cAlias)->E5_LOJA  ,.f.)
			cOrdPago := SE2->E2_ORDPAGO
			dFechaDeb := SE2->E2_BAIXA
			RestArea(aArea)
		Else
			cOrdPago := AllTrim((cAlias)->E5_ORDREC)
		Endif

		SEK->(DbSeek(cFilSEK + cOrdPago))
		While !(SEK->(Eof())) .And. SEK->EK_FILIAL == cFilSEK .And. SEK->EK_ORDPAGO == cOrdPago
			If SEK->EK_TIPO $ "CH |EF |TF |NCP|NDI|"
				If SEK->EK_TIPO $ "NCP|NDI|"
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณA compensacao automatica gera um unico registro para toda  a ณ
					//ณordem de pago. Quando o valor pago e maior que a soma dos    ณ
					//ณtitulos e gerado um PA. Neste caso, o valor e armazenado mas ณ
					//ณnao integrara a soma dos pagamentos. Noutro caso, o valor e  ณ
					//ณguardado para depois ser rateado entre os titulos da ordem deณ
					//ณpago.                                                        ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					If SEK->EK_TIPODOC == "PA"
						nTtlOrd += SEK->EK_VLMOED1
					Else
						nTtlOrd -= SEK->EK_VLMOED1
						Aadd(aCompens,{1,SEK->EK_ORDPAGO,SEK->EK_NUM,SEK->EK_PREFIXO,SEK->EK_FORNECE,SEK->EK_LOJA,SEK->EK_VLMOED1,1,SEK->EK_TIPO,""})
					Endif
				Else
					cMonedaBco := SEK->EK_MOEDA  //Moneda del banco-pago (al cual se cargo la OP)
					// <ARL> (19/10/11)
					cMoeda := IIf(Len(Alltrim(SEK->EK_MOEDA))==1 , "0" + Trim(SEK->EK_MOEDA) , Trim(SEK->EK_MOEDA) )
					If SEK->EK_TIPO == "CH "
						If  ObtMovVL((cAlias)->E5_ORDREC, (cAlias)->E5_CLIFOR, (cAlias)->E5_LOJA, SEK->EK_NUM, SEK->EK_TIPO) .Or. dFechaDeb > (cAlias)->E5_DATA
							// Debito posterior
							lDebitoPost := .T.
						Else
							// Indica que hay moneda en el movimiento del cheque ==> Debito inmediato
							If ( SEK->(FieldPos("EK_TXMOE"+cMoeda)) > 0 )
								nTaxaSEK := SEK->&("EK_TXMOE"+cMoeda)
							Endif
						Endif
					Endif
					// <\ARL>
				Endif
			Else        
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณPara pagamentos "normais" os dados sao guardados para ณ
			//ณdepois entrarem no calculo da base de IETU            ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If  SEK->EK_TIPO == "NF " .Or. (Iif(cIETUANT $ '1|3',(SEK->EK_TIPODOC == "PA" .And. (cAlias)->E5_RECPAG== "P"),.T.))  //LEMP(TGRZE7-20/01/13):Agregar la opcion de 'solo considerar PA'
					nTtlTits += SEK->EK_VLMOED1
					nTtlOrd += SEK->EK_VLMOED1
					nTaxaSEK:=0
					dFechOrdPg := SEK->EK_EMISSAO
					cTipMoeSEK := SEK->EK_MOEDA   //Moneda de la OP
					cMoeda := IIf(Len(Alltrim(SEK->EK_MOEDA))==1,"0"+SEK->EK_MOEDA,SEK->EK_MOEDA)
					If ( SEK->(FieldPos("EK_TXMOE"+cMoeda)) > 0 )
						nTaxaSEK:=SEK->&("EK_TXMOE"+cMoeda)
					EndIf
					Aadd(aTitulos,{0,SEK->EK_ORDPAGO,SEK->EK_NUM,SEK->EK_PREFIXO,SEK->EK_FORNECE,SEK->EK_LOJA,SEK->EK_VLMOED1,1,If(SEK->EK_TIPO == "NF ",(cAlias)->E5_TIPO,IIF(cIETUANT $ '1|3',SEK->EK_TIPODOC,(cAlias)->E5_TIPO) ),"",nTaxaSEK})//LEMP(TGRZE7-20/01/13):Agregar la opcion de 'solo considerar PA'
				Endif  
						
			Endif
			SEK->(DbSkip())
		Enddo

		If  Empty(dFechOrdPg) //LEMP(10/06/11)
			dFechOrdPg:=(cAlias)->E5_DATA
		Endif                   
		//LEMP(11/03/13):Validar si viene de P10 o P11 por la diferencia en los registros de SE5 
		If  "11" $ oApp:cVersion                 
			//LEMP(16/04/12): Validar si la fecha de debitacion es dif a la fecha de la OP
			If  !Empty(dFechaDeb) //LEMP(25/05/12): Solo si contiene fecha de debito (TF: no contiene)
				If	dFechOrdPg <> dFechaDeb
					dFechOrdPg := dFechaDeb    
					lDebitoPost := .T.
				Endif         
			Endif
			//conversao do valor pago para a moeda 1 
			//LEMP(16/04/12): TC del dํa del debito
			If  lDebitoPost  
				nValTit := xMoeda((cAlias)->E5_VALOR,Iif(Empty((cAlias)->E5_MOEDA) .And. (cAlias)->E5_TIPODOC =='VL' .And. cMonedaBco!='1',val(cMoeda),Val((cAlias)->E5_MOEDA)),1,dFechaDeb,MsDecimais(1))   //LEMP(28/07/11): Que tome la moneda de la OP y no la de la fecha de la OP
			Else
		   		nValTit := xMoeda((cAlias)->E5_VALOR,Iif(Empty((cAlias)->E5_MOEDA) .And. (cAlias)->E5_TIPODOC =='VL' .And. cMonedaBco!='1',val(cMoeda),Val((cAlias)->E5_MOEDA)),1,dFechOrdPg,MsDecimais(1),nTaxaSEK)   //LEMP(28/07/11): Que tome la moneda de la OP y no la de la fecha de la OP
		 	Endif   
		 Else
		 	nValTit := xMoeda((cAlias)->E5_VALOR,Iif(Empty((cAlias)->E5_MOEDA) .And. (cAlias)->E5_TIPODOC =='VL' .And. cMonedaBco!='1',val(cMoeda),Val((cAlias)->E5_MOEDA)),1,dFechOrdPg,MsDecimais(1),nTaxaSEK)   //LEMP(28/07/11): Que tome la moneda de la OP y no la de la fecha de la OP
		 Endif    
	             
	 
	 
	 
		//Porcentagem do valor pago em relacao ao valor total do pagamento
		nPorcTit := nValTit / nTtlOrd
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//|Tratamento para Baixa Automatica|
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If (cAlias)->E5_TIPO == "NF " .And. (cAlias)->E5_TIPODOC == "VL"
			nPorcTit := 1
			Aadd(aTitulos,{0,"",(cAlias)->E5_NUMERO,(cAlias)->E5_PREFIXO,(cAlias)->E5_FORNECE,(cAlias)->E5_LOJA,nValTit,(cAlias)->E5_TIPODOC,"",(cAlias)->E5_TXMOEDA}) // ARL(21/10/11) Solo 10 elementos!! falta el 8vo
		EndIf
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณOs valores dos titulos sao recalculados para serem proporcionaisณ
		//ณao pagamento efetuado                                           ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		For nI := 1 To Len(aCompens)
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณQuando ha compensacoes, ratea-se o valor entre os titulos da ณ
			//ณordem de pago, criando-se um items para cada titulo com o    ณ
			//ณvalor da compensacao.                                        ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			For nTit := 1 To Len(aTitulos)
				nPorc := aTitulos[nTit,7] / nTtlTits
				Aadd(aTitulos,{1,aTitulos[nTit,2],aTitulos[nTit,3],aTitulos[nTit,4],aTitulos[nTit,5],aTitulos[nTit,6],aCompens[nI,7]*nPorc,1,aCompens[nI,9],aCompens[nI,4] + aCompens[nI,3] + Space(TamSX3("E2_PARCELA")[1]) + aCompens[nI,9],IiF(aTitulos[nTit]>10,aTitulos[nTit,11],0)})
			Next
		Next
		For nI := 1 To Len(aTitulos)
			aTitulos[nI,7] := aTitulos[nI,7] * nPorcTit
			aTitulos[nI,8] := nPorcTit
		Next
	Endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณBusca-se os itens dos documentos originais (faturas) para        ณ
	//ณobter-se os seus valores e distribui-los entre os grupos de IETU.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	For nTit := 1 To Len(aTitulos)
		If (Iif(cIETUANT $ '1|3',!(aTitulos[nTit,9] == "PA"),.T.) )  //LEMP(TGRZE7-20/01/13):Agregar la opcion de 'solo considerar PA' 
			aGrpIETU := {}
			nTtlFat := 0
			
			If Len(aTitulos[nTit]) < 12
				cFornece := aTitulos[nTit,5]
				cLojaFor := aTitulos[nTit,6]
			Else
				cFornece := aTitulos[nTit,12]
				cLojaFor := aTitulos[nTit,13]
			Endif
			
			If SF1->(DbSeek(xFilial("SF1") + aTitulos[nTit,3] + aTitulos[nTit,4] + cFornece + cLojaFor))
				If SF1->F1_EMISSAO >= dDT_IETU
					nMoeda		:= SF1->F1_MOEDA
					nDtDigit	:= SF1->F1_DTDIGIT
					nTxMoeda	:= SF1->F1_TXMOEDA
					cFilSE		:= xFilial("SD1")
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณDistribui os valores entre os grupos de IETU (considera somente ณ
					//ณos itens que estejam com o grupo cadastrado). O valor utilizado ณ
					//ณe sem impostos.                                                 ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					// <ARL 20/10/11>
					//If lDebitoPost
					//	nTtlFat := xMoeda(SF1->F1_VALBRUT,nMoeda,1,dFechaDeb,MsDecimais(1)) // Tomar paridad de la fecha de debitacion de CH
					If !(nTaxaSEK == 0)
						nTtlFat := xMoeda(SF1->F1_VALBRUT,nMoeda,1,nDtDigit,MsDecimais(1),nTaxaSEK) // Tasa pactada
					Else
					// <\ARL>
						nTtlFat := xMoeda(SF1->F1_VALBRUT,nMoeda,1,nDtDigit,MsDecimais(1),nTxMoeda)
					Endif
					nPorce:= aTitulos[nTit,7] / nTtlFat   //Bandera p que tome otra fecha
					nPorce:= Min(1,nPorce)
		
					SD1->(DbSeek(cFilSE + aTitulos[nTit,3] + aTitulos[nTit,4] + cFornece + cLojaFor))
					While !(SD1->(Eof())) .And. SD1->D1_FILIAL == cFilSE .And. SD1->D1_DOC == aTitulos[nTit,3] .And. AllTrim(SD1->D1_SERIE) == AllTrim(aTitulos[nTit,4]) .And. SD1->D1_FORNECE == cFornece .And. Alltrim(SD1->D1_LOJA) == Alltrim(cLojaFor)
						If lIETUSD1P   //LEMP(13/02/13)-TGQNP7
							lContinua := ExecBlock("IETUSD1P",.F.,.F.,{aTitulos[nTit]})
							If !lContinua
								SD1->(DbSkip())
								Loop
							Endif
						Endif
	
						If SB1->(MsSeek(xFilial("SB1") + SD1->D1_COD)) 
							If !Empty(SB1->B1_GPIETU)
								nVlrBase := SD1->D1_TOTAL
								If !Empty(SD1->D1_VALDESC)   //LEMP(30/06/11):Existe un descuente a nivel item y no se consideraba
									nVlrBase-= SD1->D1_VALDESC
									//nVlrTit -= SD1->D1_VALDESC
								Endif
		
								nPos := Ascan(aGrpIETU,{|grp| grp[1] == SB1->B1_GPIETU})
								If nPos == 0
									Aadd(aGrpIETU,{SB1->B1_GPIETU,0})
									nPos := Len(aGrpIETU)
								Endif
								SFC->(DbSeek(xFilial("SFC") + SD1->D1_TES))
								While !(SFC->(Eof())) .And. SFC->FC_TES == SD1->D1_TES
									Do Case
										Case SFC->FC_IMPOSTO == "IVC"
											nVlrBase := nVlrBase -&cCpoIVC
										Case SFC->FC_IMPOSTO == cIEPS
											nVlrBase := nVlrBase- &cCpoIEP
										OtherWise
											If !(SFC->FC_INCDUPL == SFC->FC_INCNOTA)
												IF SFC->FC_INCDUPL=="2"  .And. SFC->FC_INCNOTA =="3"
													SFB->(DbSeek(xFilial("SFB") + SFC->FC_IMPOSTO))
													cCpoImp := "SD1->D1_VALIMP" + AllTrim(SFB->FB_CPOLVRO)
		//											aTitulos[nTit,7] +=( (&cCpoImp * aTitulos[nTit,8]) * nPorce)
													aTitulos[nTit,7] +=( (&cCpoImp * aTitulos[nTit,8]) * 1)
											   ElseIf SFC->FC_INCDUPL=="2"  .And. SFC->FC_INCNOTA =="1"
										            SFB->(DbSeek(xFilial("SFB") + SFC->FC_IMPOSTO))
													cCpoImp := "SD1->D1_VALIMP" + AllTrim(SFB->FB_CPOLVRO)
													aTitulos[nTit,7] +=(( (&cCpoImp * aTitulos[nTit,8]) * nPorce)*2)
												ElseIf SFC->FC_INCDUPL=="1"  .And. SFC->FC_INCNOTA =="3"
													SFB->(DbSeek(xFilial("SFB") + SFC->FC_IMPOSTO))
													cCpoImp := "SD1->D1_VALIMP" + AllTrim(SFB->FB_CPOLVRO)
													aTitulos[nTit,7] -=( (&cCpoImp * aTitulos[nTit,8]) * nPorce)
												ElseIf SFC->FC_INCDUPL=="1"  .And. SFC->FC_INCNOTA =="2"
													SFB->(DbSeek(xFilial("SFB") + SFC->FC_IMPOSTO))
													cCpoImp := "SD1->D1_VALIMP" + AllTrim(SFB->FB_CPOLVRO)
													aTitulos[nTit,7] -=(( (&cCpoImp * aTitulos[nTit,8]) * nPorce)*2)
												Endif
											EndIf
									EndCase
									SFC->(DbSkip())
								Enddo
								If aTitulos[nTit,1] == 0 .And. !lCmpRev
									aGrpIETU[nPos,2] += nVlrBase
								Else
									aGrpIETU[nPos,2] -= nVlrBase
								Endif
							Endif
						Endif
						SD1->(DbSkip())
					Enddo
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณO valor total da nota e convertido para a moeda 1 e calcula-seณ
					//ณa proporcao entre o valor pago do titulo e o total da nota e  ณ
					//ณaplica-se a mesma proporcao aos valores dos grupos de IETU,   ณ
					//ณobtendo-se ao final os detalhes dos pagamentos (aDetPag).     ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					// <ARL 20/10/11>
					//If lDebitoPost
					//	nTtlFat := xMoeda(SF1->F1_VALBRUT,nMoeda,1,dFechaDeb,MsDecimais(1)) // Tomar paridad de la fecha de debitacion de CH
					If !(nTaxaSEK == 0)
						nTtlFat := xMoeda(SF1->F1_VALBRUT,nMoeda,1,nDtDigit,MsDecimais(1),nTaxaSEK) // Tasa pactada
					Else
					// <\ARL>
						nTtlFat := xMoeda(SF1->F1_VALBRUT,nMoeda,1,nDtDigit,MsDecimais(1),nTxMoeda)
					Endif
		
					nPorc   := aTitulos[nTit,7] / nTtlFat
					//If !(cTipMoeSEK=='2')    //LEMP(16/06/11): Para que cuando sea moneda2 tome en cuenta % mayores a 1
					If cTipMoeSEK=='1'    		// ARL(17/10/11) solo forza para moneda 1
						nPorc := Min(1,nPorc)
					Endif
		
					// <ARL 16/11/11> Forzar porcentaje a 1 si compensaci๓n igual a valor factura
					If nTtlPags == SF1->F1_VALBRUT
						nPorc := 1
					Endif
					// <\ARL>    
					
					//LEMP(13/02/13)-TGQNP7
					If aTitulos[nTit,7] < 0 .And. nPorc < 0 					
						nPorc := Abs(nPorc)//Invertir signo de % para que no duplique... neg / neg ==> pos
					Endif
					
					If Len(aTitulos[nTit]) > 10 .And. aTitulos[nTit,11]<>0
						//If !(cTipMoeSEK=='2')  //LEMP(16/06/11)
						If cTipMoeSEK=='1'    	// ARL(17/10/11) solo forza para moneda 1
							nTxMoeda:= aTitulos[nTit,11]
						Endif
					EndIf
		
					For nI := 1 To Len(aGrpIETU)
						// <ARL 20/10/11>
						//If lDebitoPost
						//	aGrpIETU[nI,2] := xMoeda(aGrpIETU[nI,2],nMoeda,1,dFechaDeb,MsDecimais(1))
						If !(nTaxaSEK == 0)
							aGrpIETU[nI,2] := xMoeda(aGrpIETU[nI,2],nMoeda,1,nDtDigit,MsDecimais(1),nTaxaSEK)
						Else
						// <\ARL>
							aGrpIETU[nI,2] := xMoeda(aGrpIETU[nI,2],nMoeda,1,nDtDigit,MsDecimais(1),nTxMoeda)
						Endif
		 				nPos := Ascan(aDetPag,{|det| det[10] == aTitulos[nTit,9] .And. det[6] == aTitulos[nTit,2] .And. det[4] == aTitulos[nTit,3] .And. det[5] == aTitulos[nTit,4] .And. det[7] == aTitulos[nTit,5] .And. det[8] == aTitulos[nTit,6] .And. det[2] == aGrpIETU[nI,1]})  //LEMP(27/05/11): Se agrego la condici๓n para validar los grupos.
						If nPos == 0
							If aTitulos[nTit,1] == 1	//compensacao
								Aadd(aDetPag,{(cAlias)->(E5_DATA),aGrpIETU[nI,1],aGrpIETU[nI,2] * nPorc,aTitulos[nTit,3],aTitulos[nTit,4],aTitulos[nTit,2],aTitulos[nTit,5],aTitulos[nTit,6],"P",aTitulos[nTit,9],aTitulos[nTit,10]})
							Else
								Aadd(aDetPag,{(cAlias)->(E5_DATA),aGrpIETU[nI,1],aGrpIETU[nI,2] * nPorc,aTitulos[nTit,3],aTitulos[nTit,4],aTitulos[nTit,2],aTitulos[nTit,5],aTitulos[nTit,6],"P",(cAlias)->E5_TIPO,(cAlias)->E5_DOCUMEN})
							Endif
						Else
							aDetPag[nPos,3] += aGrpIETU[nI,2] * nPorc 
							If  aDetPag[nPos,3]==0    //LEMP(TGSAZ0-21/02/13):Considerar la TC
								aDel(aDetPag,nPos)    
								aSize(aDetPag,len(aDetPag)-1)
							Endif
						Endif
					Next	  		
		  		Endif  
		  		
			ElseIf lIETUSF1P
				// No existe factura de entrada... ejecutar PE para determinar montos de pago e impuestos //LEMP(13/02/13)-TGQNP7
				aDetPagPE := ExecBlock("IETUSF1P",.F.,.F.,{aTitulos[nTit], aDetPag})
				If ValType(aDetPagPE) == 'A' .And. Len(aDetPagPE) > 0
					aDetPag := aClone( aDetPagPE )
				Endif
			Endif

		Else    
			//Validar si el documento esta compensando TOTALMENTE (si no esta compensado, se agrega el PA)
			If  VldSE2Comp(cOrdPago,(cAlias)->E5_CLIFOR,(cAlias)->E5_LOJA,Month((cAlias)->E5_DATA),1,@nValSE2)  //LEMP(07/03/12):Validar PA compensados 
				Aadd(aDetPag,{(cAlias)->(E5_DATA),cIETUPA,aTitulos[nTit,7],aTitulos[nTit,3],aTitulos[nTit,4],aTitulos[nTit,2],aTitulos[nTit,5],aTitulos[nTit,6],"P",aTitulos[nTit,9],(cAlias)->E5_DOCUMEN})
				//Validar si esta compensado PARCIALMENTE (se agrega PA parcial)
			Elseif VldSE2Comp(cOrdPago,(cAlias)->E5_CLIFOR,(cAlias)->E5_LOJA,Month((cAlias)->E5_DATA),2,@nValSE2)  //LEMP(25/01/13):Validar PA compensados parcialmente 
				Aadd(aDetPag,{(cAlias)->(E5_DATA),cIETUPA,nValSE2,aTitulos[nTit,3],aTitulos[nTit,4],aTitulos[nTit,2],aTitulos[nTit,5],aTitulos[nTit,6],"P",aTitulos[nTit,9],(cAlias)->E5_DOCUMEN}) 
			Endif
	  	Endif
	Next


	/*
	Punto de entrada para agregar movimientos Bancarios*/
	If  Empty(aTitulos) .And. Empty(aCompens)
		If  ExistBlock("IETUMOVP")
			SE5->(DBGOTO((cAlias)->R_E_C_N_O_))
			aCpiaPag  := ExecBlock("IETUMOVP",.F.,.F.,{aDetPag})
			If Valtype(aCpiaPag)=='A'
				aDetPag := aClone(aCpiaPag)
			Endif
		Endif
	Endif


	(cAlias)->(DbSkip())
	nReg++
	oMeter:Set(nReg)
Enddo
(cAlias)->(DbCloseArea())
nReg++
oMeter:Set(nReg)
#IFNDEF TOP
	If File(cArqTrab + GetDBExtension())
	   Ferase(cArqTrab + GetDBExtension())
	EndIf
#ENDIF
oMsg:cCaption := " " + STR0021		//"Cแlculo dos pagamentos efetuados encerrado"
oPnl:Refresh()
oMeter:Free()
ProcessMessages()
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM927ARec  บAutor  ณMarcello            บFecha ณ 24/09/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessa as entradas (ingresos) para base do IETU           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IETU - Mexico                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function M927ARec(cMes,cAno,oPnl)
Local cQuery	:= ""
Local cQryAux	:= ""
Local cFilUsr	:= ""
Local cAlias	:= ""
Local cIetuGrp	:= ""  		// Grupo IETU en uso
Local cFilSEL	:= ""
Local cFilSE5	:= ""
Local cChave	:= ""

Local cCpoIVC	:= ""
Local cCpoIEP	:= ""
Local cArqTrab	:= ""
Local cIEPS		:= SubStr(GetNewPar("MV_IEPS ",""),1,3)
Local nValTit	:= 0
Local nI		:= 0
Local nTit		:= 0
Local nPos		:= 0
Local nPorc		:= 0
Local nPorcTit	:= 0
Local nTtlRec	:= 0
Local nTtlTits	:= 0
Local nVlrBase	:= 0
Local nReg		:= 0
Local dFecha1	:= Ctod("01/" + cMes + "/" + cAno,"DDMMYYYY")   
Local dFecha2	:= Ctod(StrZero(Last_day(dFecha1),2) + "/" + cMes + "/" + cAno,"DDMMYYYY")
Local aGrpIETU	:= {}
Local aTitulos	:= {}
Local aCompens	:= {}
Local aEstrSE5	:= {}
Local lRet		:= .T.
Local dData		:= Ctod("//")
Local oMsg
Local oSepar
Local oMeter
Local cIETURA	:= GetNewPar("MV_IETURA","0000")
Local aCpiaCob  := {}   
Local cSerREC   := ""  //LEMP(06/03/12):Validar el numero de serie del recibo 
Local nPrefijo  := TamSX3("E1_PREFIXO")[1]    //LEMP(TFDMC6-10/07/12):Validar si se imprimen RA/PA no compensadas  
Local nNumero   := TamSX3("E1_NUM")[1]        //LEMP(TFDMC6-10/07/12):Validar si se imprimen RA/PA no compensadas
Local nValSE1   := 0  //LEMP(TGKSXX-25/01/13):Validar las RA compensados de forma parcial
Local lIETUANTR := ExistBlock("IETUANTR")	//LEMP(TGQNPJ-14/02/13):Agregar PE
Local aDetCobPE	:= {}			//LEMP(TGQNPJ-14/02/13):Agregar PE
Local nTtlDed := 0
Local nTtlFac := 0
/*
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณEstrutura do array aTitulos:                ณ
ณ1) Tipo - 1 compensacao; 0 normal           ณ
ณ2) Recibo                                   ณ
ณ3) Numero do documento (fatura)             ณ
ณ4) Serie do documento                       ณ
ณ5) Cliente                                  ณ
ณ6) Filial do clientec                       ณ
ณ7) Valor                                    ณ
ณ8) Especie (CH,EF,TF,NCC,etc)               ณ
ณ9) Documento (no caso de compensacao, possuiณ
ณ   o documento original da compensacao)     ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณEstrutura do array aDetPag                   ณ
ณ01) Data                                     ณ
ณ02) Grupo de IETU                            ณ
ณ03) Valor                                    ณ
ณ04) Documento (fatura)                       ณ
ณ05) Serie do documento                       ณ
ณ06) Recibo                                   ณ
ณ07) Cliente                                  ณ
ณ08) Filial do clieente                       ณ
ณ09) Tipo recebimento ("R")                   ณ
ณ10) Especie (CH,EF,TF,NCC etc)               ณ
ณ11) Documento (no caso de compensacao, possuiณ
ณ    o documento original da compensacao)     ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
*/
@01,01 Say oMsg Var " " + STR0018 Size 180,10 Pixel Of oPnl		//"Preparando as informa็๕es sobre recebimentos"
oMsg:Align := CONTROL_ALIGN_TOP
oMsg:nHeight := 15
oSepar := TPanel():New(01,01,,oPnl,,,,,RGB(221,221,221),5,15,.F.,.F.)
	oSepar:Align := CONTROL_ALIGN_TOP
	oSepar:nHeight := 25
oPnl:Refresh()
ProcessMessages()
//
SB1->(DbSetOrder(1))
SD2->(DbSetOrder(3))
SF2->(DbSetORder(1))
cFilSEL := xFilial("SEL")
SEL->(DbSetOrder(Retordem("SEL","EL_FILIAL+EL_SERIE+EL_RECIBO+EL_TIPODOC+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO")))
cFilSE5 := xFilial("SE5")
SE5->(DbSetORder(7))
//
DbSelectArea("SFB")
DbSetOrder(1)
SFB->(DbSeek(xFilial("SFB")+"IVC"))
cCpoIVC := "SD2->D2_VALIMP" + AllTrim(SFB->FB_CPOLVRO)
SFB->(DbSeek(xFilial("SFB")+cIEPS))
cCpoIEP := "SD2->D2_VALIMP" + AllTrim(SFB->FB_CPOLVRO)
//
aDetCob := {}
#IFDEF TOP
	cQuery := "select count(*) as TTLREG from " + RetSqlName("SE5")
	cQuery += " where"
	cQuery += " D_E_L_E_T_=''"
	cQuery += " and E5_FILIAL = '" + cFilSE5 + "'"
	cQuery += " and ("
	cQryAux := "(E5_DATA >= '" + Dtos(dFecha1) + "'"
	cQryAux += " and E5_DATA <= '" + Dtos(dFecha2) + "'"
	cQryAux += " and ("
	cQryAux += "(E5_RECPAG = 'R' and E5_SITUACA <> 'C' and E5_TIPODOC <> 'ES' and E5_TIPODOC <> 'BA' and E5_TIPODOC <> 'DC' )"
	cQryAux += " or "
	cQryAux += "(E5_MOTBX='CMP' and E5_RECPAG = 'P' and E5_SITUACA <> 'C' and E5_TIPODOC = 'ES')"
	cQryAux += " or "   
	cQryAux += "(E5_MOTBX='NOR' and E5_RECPAG = 'R' and E5_SITUACA <> 'C' and E5_TIPODOC = 'VL')"  //Baixa Automatica ... IN ('P','R') //LEMP(13/02/13)-TGQNP7
	cQryAux += " or "
	cQryAux += "(E5_MOTBX='LIQ' and E5_RECPAG = 'R' and E5_SITUACA <> 'C' and E5_TIPODOC = 'BA')"	
	cQryAux += "))"
	/*        
	Ponto de entrada para alteracao do filtro*/
	If ExistBlock("IETUFILR")
		cFilUsr	:=	ExecBlock("IETUFILR",.F.,.F. ,{cQryAux})
		If !Empty(cFilUsr)
			cQryAux := cFilUsr
		Endif
	Endif
	cQuery += cQryAux + ")"
	//
	cAlias := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	nReg := (cAlias)->TTLREG
	(cAlias)->(DbCloseArea())
	//
	//LEMP(08/11/11): Obtener la TC del movimiento de pago 
	//LEMP(08/05/12): Se debe obtener el E5_CLIFOR para el caso que sa registro liquidacion (pago con CH en SIGALOJA)
	cQuery := "select E5_DATA,E5_TIPO,E5_TIPODOC,E5_VALOR,E5_MOEDA,E5_VLMOED2,E5_ORDREC,E5_SERREC,E5_MOTBX,E5_DTDISPO,E5_NUMERO,E5_PREFIXO,E5_PARCELA,E5_CLIENTE,E5_LOJA,E5_DOCUMEN,E5_RECPAG, E5_TXMOEDA, E5_CLIFOR, E5_FORNADT, E5_LOJAADT, R_E_C_N_O_ FROM " + RetSqlName("SE5")
	cQuery += " where"
	cQuery += " D_E_L_E_T_=''"
	cQuery += " and E5_FILIAL = '" + cFilSE5 + "'"
	cQuery += " and ("
	cQuery += cQryAux + ")"
	cAlias := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	TCSetField(cAlias,"E5_DATA","D",8,0)
#ELSE
	cAlias:= GetNextAlias()
	aEstrSE5 := SE5->(DbStruct())
	cArqTrab := CriaTrab(Nil,.F.)
	DbCreate(cArqTrab,aEstrSE5)
 	dbUseArea(.T.,,cArqTrab,cAlias,.F.,.F.)
 	cFilSE5 := xFilial("SE5")
	cQuery += "SE5->E5_FILIAL = '" + cFilSE5 + "'"
	cQuery += " .and. ("
	cQryAux := "(Dtos(SE5->E5_DATA) >= '" + Dtos(dFecha1) + "'"
	cQryAux += " .and. Dtos(SE5->E5_DATA) <= '" + Dtos(dFecha2) + "'"
	cQryAux += " .and. ("
	cQryAux += "(SE5->E5_RECPAG == 'R' .and. SE5->E5_SITUACA <> 'C' .and. SE5->E5_TIPODOC <> 'ES' .and. SE5->E5_TIPODOC <> 'BA')"
	cQryAux += " .or. "
	cQryAux += "(SE5->E5_MOTBX == 'CMP' .and. SE5->E5_RECPAG == 'P' .and. SE5->E5_SITUACA <> 'C' .and. SE5->E5_TIPODOC == 'ES')"
	cQryAux += " .or. "
	cQryAux += "(SE5->E5_MOTBX == 'NOR' .and. SE5->E5_RECPAG $ 'P|R' .and. SE5->E5_SITUACA <> 'C' .and. SE5->E5_TIPODOC == 'VL')"  //Baixa Automatica 
	cQryAux += "))"
	/*
	Ponto de entrada para alteracao do filtro*/
	If ExistBlock("IETUFILR")
		cFilUsr	:=	ExecBlock("IETUFILR",.F.,.F.,{cQryAux})
		If !Empty(cFilUsr)
			cQryAux := cFilUsr
		Endif
    Endif
	cQuery += cQryAux + ")"
 	DbSelectArea("SE5")
 	SE5->(DbSetOrder(1))
 	SE5->(DbSeek(cFilSE5 + Dtos(dFecha1),.T.))
 	While !(SE5->(Eof())) .And. SE5->E5_FILIAL == cFilSE5
 		If &(cQuery)
 			(cAlias)->(DbAppend())
	 		For nI := 1 To Len(aEstrSE5)
 				cCpo := aEstrSE5[nI,1]
				(cAlias)->(&cCpo) := SE5->&cCpo
	 		Next
 		Endif
 		SE5->(DbSkip())
 	Enddo
 	nReg := (cAlias)->(RecCount())
#ENDIF
dbSelectArea(cAlias)
(cAlias)->(DbGotop())
oMsg:cCaption := " " + STR0022 + ". " + STR0020 + "..."		//"Executando o cแlculo dos recebimentos"###"Aguarde"
oPnl:Refresh()
ProcessMessages()
oMeter := TMeter():New(08,08,,nReg+1,oSepar,oPnl:nClientWidth-16,8,,.T.,,,.F.,,,,,)
oMeter:Align := CONTROL_ALIGN_TOP
oMeter:nHeight := 15
nReg := 0

While !((cAlias)->(Eof()))
	aTitulos:= {}
	aCompens:= {}
	nValTit := 0
	nTtlRec := 0
	nTtlTits:= 0 
	nValSE1 := 0  //LEMP(TGKSXX-25/01/13):Validar las RA compensados de forma parcial
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณUma compensacao pode ser  feita de duas maneiras:          ณ
	//ณ1 - Manualmente, associando um titulo de compensacao       ณ
	//ณ     (ncc por exemplo) a um titulo a receber.              ณ
	//ณ2 - "Automaticamente", incluindo um titulo de compensacao  ณ
	//ณ     no recibo. Neste caso o valor da compensacao e        ณ
	//ณ     subtraido do valor total do recibo.                   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู    
	
	//LEMP(TFDMC6-10/07/12):Validar si se imprimen RA/PA no compensadas (Solo cuando se consideren RA/PA sin compensar)
	If  cIETUANT $ '1|4'   //LEMP(TGRZE7-20/01/13):Agregar la opcion de 'solo considerar RA' 
		//Validar si el RA fue generado en mes diferente a la compensacion
		//LEMP(11/04/13)-TGWJAJ:Se modifico el cliente que se utiliza por el caso de RA con un cliente y NF con otro cliente
		If  SUBSTR((cAlias)->E5_DOCUMENT,nPrefijo+nNumero+2,2)=='RA' //ARL (26/02/2013)
			If  VldRAComp((cAlias)->E5_FORNADT,(cAlias)->E5_LOJAADT,SUBSTR((cAlias)->E5_DOCUMENT,nPrefijo+1,nNumero),SUBSTR((cAlias)->E5_DOCUMENT,1,nPrefijo),;
				(cAlias)->E5_PARCELA,SUBSTR((cAlias)->E5_DOCUMENT,nPrefijo+nNumero+2,2), strzero(year((cAlias)->E5_DATA),4)+strzero(Month((cAlias)->E5_DATA),2) )      
				(cAlias)->(DbSkip())
				Loop
			Endif
		Endif
	Endif
	
	If (cAlias)->E5_MOTBX == "CMP"
		nValTit :=(cAlias)->E5_VALOR
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณQuando uma compensacao e cancelada, e criado um registro de estorno. Este estornoณ
		//ณe guardado para ser subtraido do valor recebido.                                 ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If (cAlias)->E5_TIPODOC == "ES" .And. (cAlias)->E5_TIPO == "NF "
			Aadd(aTitulos,{0,"",(cAlias)->E5_NUMERO,(cAlias)->E5_PREFIXO,(cAlias)->E5_CLIENTE,(cAlias)->E5_LOJA,-nValTit,1,(cAlias)->E5_TIPO,"", 0})
		Else
			Aadd(aTitulos,{0,Iif(Alltrim((cAlias)->E5_TIPODOC)="CP","CMP",""),(cAlias)->E5_NUMERO,(cAlias)->E5_PREFIXO,(cAlias)->E5_CLIENTE,(cAlias)->E5_LOJA,nValTit,1,(cAlias)->E5_TIPO,"", 0})  //****
		Endif 
	Elseif ((cAlias)->E5_MOTBX == "NOR" .And. (cAlias)->E5_TIPODOC == "LJ") .OR. ((cAlias)->E5_MOTBX == "LIQ" .And. (cAlias)->E5_TIPODOC == "BA")
		nValTit :=(cAlias)->E5_VALOR
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ 
		//ณLEMP(08/05/12):Cambios para considerar movimientos de LOJA                       ณ
		//ณCuando se realiza una venta desde sigaloja y el movimiento es dado de baja auto- ณ
		//ณmaticamente o cuando se paga con CH y se hace una liquidaci๓n del mismo.         ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

		Aadd(aTitulos,{0,"",(cAlias)->E5_NUMERO,(cAlias)->E5_PREFIXO,Iif(((cAlias)->E5_MOTBX == "LIQ" .And. (cAlias)->E5_TIPODOC == "BA"),(cAlias)->E5_CLIFOR,(cAlias)->E5_CLIENTE),(cAlias)->E5_LOJA,nValTit,1,(cAlias)->E5_TIPO,"", 0})
	Else
		//If !Empty((cAlias)->E5_MOTBX) // <ARL 26/10/11 \> <ARL 30/11/11 \>
			cRecibo := (cAlias)->E5_ORDREC  
			cSerREC := (cAlias)->E5_SERREC //LEMP(06/03/12):Validar la serie del recibo
			SEL->(DbSeek(cFilSEL + cSerREC + cRecibo))  //LEMP(06/03/12):Validar la serie del recibo
			While !(SEL->(Eof())) .And. SEL->EL_FILIAL == cFilSEL .And. SEL->EL_RECIBO == cRecibo .And. SEL->EL_SERIE == cSerREC //LEMP(06/03/12):Validar la serie del recibo
				If SEL->EL_TIPO $ "CH |EF |TF |NCC|NCI"
					If SEL->EL_TIPO $ "NCC|NCI|"
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณA compensacao automatica gera um unico registro para todo o  ณ
						//ณrecibo. Quando o valor pago e maior que a soma dos titulos   ณ
						//ณe gerado um RA. Neste caso, o valor e armazenado mas nao     ณ
						//ณintegrara a soma dos pagamentos. Noutro caso, o valor e      ณ
						//ณguardado para depois ser rateado entre os titulos do recibo. ณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						If SEL->EL_TIPODOC == "RA"
							nTtlRec += xMoeda(SEL->EL_VALOR,Val(SEL->EL_MOEDA),1,SEL->EL_EMISSAO,MsDecimais(1))
						Else
							nTtlRec -= xMoeda(SEL->EL_VALOR,Val(SEL->EL_MOEDA),1,SEL->EL_EMISSAO,MsDecimais(1))
							Aadd(aCompens,{1,SEL->EL_RECIBO,SEL->EL_NUMERO,SEL->EL_PREFIXO,SEL->EL_CLIENTE,SEL->EL_LOJA,SEL->EL_VALOR,1,SEL->EL_TIPO,""})
						Endif
					Endif
				Else
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณPara recebimentos "normais" os dados sao guardados para ณ
				//ณdepois entrarem no calculo da base de IETU              ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					If  (((SEL->EL_TIPO == "NF " .And. (cAlias)->E5_TIPODOC !='DC')  .Or. (Iif(cIETUANT $ '1|4',(SEL->EL_TIPODOC == "RA" .And. (cAlias)->E5_RECPAG== "R"),.T.))) .And. (cAlias)->E5_TIPODOC !='MT') //LEMP(TGRZE7-20/01/13):Agregar la opcion de 'solo considerar RA'
						//E5_TIPODOC <> 'DC': Los descuentos en RA no aplican
						//nValTit := xMoeda(SEL->EL_VALOR,Val(SEL->EL_MOEDA),1,SEL->EL_EMISSAO,MsDecimais(1))  //THDYV3}
						nTtlDed := xMoeda(SEL->EL_MULTA,Val(SEL->EL_MOEDA),1,SEL->EL_DTDIGIT,MsDecimais(1))
						nValTit := xMoeda(SEL->EL_VALOR,Val(SEL->EL_MOEDA),1,SEL->EL_DTDIGIT,MsDecimais(1))
						nTtlTits += nValTit
						nTtlRec += nValTit
						Aadd(aTitulos,{0,SEL->EL_RECIBO,SEL->EL_NUMERO,SEL->EL_PREFIXO,SEL->EL_CLIENTE,SEL->EL_LOJA,nValTit,1,If(SEL->EL_TIPO == "NF ",(cAlias)->E5_TIPO,IIF(cIETUANT $ '1|4',SEL->EL_TIPODOC,(cAlias)->E5_TIPO)),"",nTtlDed})
					Endif
				Endif
				SEL->(DbSkip())
			Enddo
		//EndIf
		//conversao do valor pago para a moeda 1
		nValTit := xMoeda((cAlias)->E5_VALOR,Val((cAlias)->E5_MOEDA),1,(cAlias)->E5_DATA,MsDecimais(1),(cAlias)->E5_TXMOEDA) //LEMP(08/11/11):Convertir a moneda 1 con la TC del movimiento
		//Porcentagem do valor recebido em relacao ao valor total do recebimento
		nPorcTit := nValTit / nTtlRec      //Porcentaje del valor recibido en relaci๓n con el valor total de la recepci๓n
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//|Tratamento para Baixa Automatica| **Caso 3**
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If (cAlias)->E5_TIPO == "NF " .And. (cAlias)->E5_TIPODOC == "VL"
			nPorcTit := 1
			Aadd(aTitulos,{0,"",(cAlias)->E5_NUMERO,(cAlias)->E5_PREFIXO,(cAlias)->E5_CLIENTE,(cAlias)->E5_LOJA, (cAlias)->E5_VALOR, (cAlias)->E5_TIPODOC,"", "", 0})
		EndIf
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณOs valores dos titulos sao recalculados para serem proporcionaisณ
		//ณao recebimento efetuado                                         ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		For nI := 1 To Len(aCompens)
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณQuando ha compensacoes, ratea-se o valor entre os titulos do ณ
			//ณrecibo, criando-se um items para cada titulo com o valor da  ณ
			//ณcompensacao.                                                 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			For nTit := 1 To Len(aTitulos)
				nPorc := aTitulos[nTit,7] / nTtlTits
				Aadd(aTitulos,{1,aTitulos[nTit,2],aTitulos[nTit,3],aTitulos[nTit,4],aTitulos[nTit,5],aTitulos[nTit,6],aCompens[nI,7]*nPorc,1,aCompens[nI,9],aCompens[nI,4] + aCompens[nI,3] + Space(TamSX3("E2_PARCELA")[1]) + aCompens[nI,9]}, 0)
			Next
		Next
		For nI := 1 To Len(aTitulos)
			aTitulos[nI,7] := aTitulos[nI,7] * nPorcTit
			aTitulos[nI,8] := nPorcTit
		Next
	Endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณBusca-se os itens dos documentos originais (faturas) para        ณ
	//ณobter-se os seus valores e distribui-los entre os grupos de IETU.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	For nTit := 1 To Len(aTitulos)
		If (Iif(cIETUANT $'1|4',!(aTitulos[nTit,9] == "RA"),.T.))   //LEMP(TGRZE7-20/01/13):Agregar la opcion de 'solo considerar RA'
			aGrpIETU := {}
			nTtlFat := 0
			SF2->(DbSeek(xFilial("SF2") + aTitulos[nTit,3] + aTitulos[nTit,4] + aTitulos[nTit,5] + aTitulos[nTit,6]))
			nMoeda		:= SF2->F2_MOEDA
			nDtDigit	:= SF2->F2_DTDIGIT
			nTxMoeda	:= SF2->F2_TXMOEDA
			cFilSE		:= xFilial("SD2")
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณDistribui os valores entre os grupos de IETU (considera somente ณ
			//ณos itens que estejam com o grupo cadastrado). O valor utilizado ณ
			//ณe sem impostos.                                                 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			SD2->(DbSeek(cFilSE + aTitulos[nTit,3] + aTitulos[nTit,4] + aTitulos[nTit,5] + aTitulos[nTit,6]))
			While !(SD2->(Eof())) .And. SD2->D2_FILIAL == cFilSE .And. SD2->D2_DOC == aTitulos[nTit,3] .And. AllTrim(SD2->D2_SERIE) == AllTrim(aTitulos[nTit,4]) .And. SD2->D2_CLIENTE == aTitulos[nTit,5] .And. SD2->D2_LOJA == aTitulos[nTit,6]
				If SB1->(MsSeek(xFilial("SB1") + SD2->D2_COD))
					If !Empty(SB1->B1_GPIETU)
						nPos := Ascan(aGrpIETU,{|grp| grp[1] == SB1->B1_GPIETU})
						If nPos == 0
							Aadd(aGrpIETU,{SB1->B1_GPIETU,0})
							nPos := Len(aGrpIETU)
						Endif
	
						SFC->(DbSeek(xFilial("SFC") + SD2->D2_TES))
						While !(SFC->(Eof())) .And. SFC->FC_TES == SD2->D2_TES
							Do Case
								Case SFC->FC_IMPOSTO == "IVC"
									nPorc :=  &cCpoIVC
								Case SFC->FC_IMPOSTO == cIEPS
									nPorc :=  &cCpoIEP
								OtherWise
									nPorc := 0
							EndCase
							If  aTitulos[nTit,1] == 0
								aGrpIETU[nPos,2] += (SD2->D2_TOTAL - nPorc)
							Else
								aGrpIETU[nPos,2] -= (SD2->D2_TOTAL - nPorc)
							Endif
							SFC->(DbSkip())
						EndDo
					Endif
				EndIf
				SD2->(DbSkip())
			Enddo
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณO valor total da nota e convertido para a moeda 1 e calcula-seณ
				//ณa proporcao entre o valor recebido do titulo e o total da notaณ
				//ณe aplica-se a mesma proporcao aos valores dos grupos de IETU, ณ
				//ณobtendo-se ao final os detalhes dos recebimentos (aDetCob).   ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nTtlFat := xMoeda(SF2->F2_VALBRUT,nMoeda,1,nDtDigit,MsDecimais(1),nTxMoeda)
			//Se resta el valor de la multa a la factura
			If aTitulos[nTit,11] != 0                         
				nTtlFac = aTitulos[nTit,7] - aTitulos[nTit,11]
				nPorc := nTtlFac / nTtlFat
			else
				nPorc := aTitulos[nTit,7] / nTtlFat
			endif
			For nI := 1 To Len(aGrpIETU)
				// Si la factura tiene una multa, se suma al total.
				If aTitulos[nTit,11] != 0                         
					aGrpIETU[nI,2] = aGrpIETU[nI,2] + aTitulos[nTit,11]
				EndIf
				aGrpIETU[nI,2] := xMoeda(aGrpIETU[nI,2],nMoeda,1,nDtDigit,MsDecimais(1),nTxMoeda)
				nPos := Ascan(aDetCob,{|det| det[10] == aTitulos[nTit,9] .And. det[6] == aTitulos[nTit,2] .And. det[4] == aTitulos[nTit,3] .And. det[5] == aTitulos[nTit,4] .And. det[7] == aTitulos[nTit,5] .And. det[8] == aTitulos[nTit,6]})
				If nPos == 0
					If aTitulos[nTit,1] == 1	//compensacao
						Aadd(aDetCob,{(cAlias)->(E5_DATA),aGrpIETU[nI,1],aGrpIETU[nI,2] * nPorc,aTitulos[nTit,3],aTitulos[nTit,4],aTitulos[nTit,2],aTitulos[nTit,5],aTitulos[nTit,6],"R",(cAlias)->E5_TIPO,aTitulos[nTit,10]})
					Else
						Aadd(aDetCob,{(cAlias)->(E5_DATA),aGrpIETU[nI,1],aGrpIETU[nI,2] * nPorc,aTitulos[nTit,3],aTitulos[nTit,4],aTitulos[nTit,2],aTitulos[nTit,5],aTitulos[nTit,6],"R",(cAlias)->E5_TIPO,(cAlias)->E5_DOCUMENT})
					Endif
				Else
					aDetCob[nPos,3] += aGrpIETU[nI,2] * nPorc
				Endif
			Next
		Else                     
		   	If  VldSE1Comp((cAlias)->E5_ORDREC,(cAlias)->E5_SERREC,Month((cAlias)->E5_DATA),1,@nValSE1) //LEMP(08/03/12):Validar RA compensados (entra si el RA NO ESTA COMPENSADO)
		   		If  lIETUANTR //LEMP(14/02/13)-TGQNPJ:Agregar PE 
					aDetCobPE := ExecBlock("IETUANTR",.F.,.F.,{(cAlias)->R_E_C_N_O_,aTitulos[nTit], aDetCob})
					If ValType(aDetCobPE) == 'A' .And. Len(aDetCobPE) > 0
						aDetCob := aClone( aDetCobPE )
					Endif
				Else
					Aadd(aDetCob,{(cAlias)->(E5_DATA),cIETURA,aTitulos[nTit,7],aTitulos[nTit,3],aTitulos[nTit,4],aTitulos[nTit,2],aTitulos[nTit,5],aTitulos[nTit,6],"R",aTitulos[nTit,9],(cAlias)->E5_DOCUMEN})
				Endif
			Elseif VldSE1Comp((cAlias)->E5_ORDREC,(cAlias)->E5_SERREC,Month((cAlias)->E5_DATA),2,@nValSE1) //LEMP(25/01/13):Validar si la RA fueron compensados de forma PARCIAL
				If  lIETUANTR //LEMP(14/02/13)-TGQNPJ:Agregar PE 
					aDetCobPE := ExecBlock("IETUANTR",.F.,.F.,{(cAlias)->R_E_C_N_O_,aTitulos[nTit], aDetCob})
					If ValType(aDetCobPE) == 'A' .And. Len(aDetCobPE) > 0
						aDetCob := aClone( aDetCobPE )
					Endif
				Else
					Aadd(aDetCob,{(cAlias)->(E5_DATA),cIETURA,nValSE1,aTitulos[nTit,3],aTitulos[nTit,4],aTitulos[nTit,2],aTitulos[nTit,5],aTitulos[nTit,6],"R",aTitulos[nTit,9],(cAlias)->E5_DOCUMEN})
				Endif
		   	Endif
	  	Endif
	Next

	/*Punto de entrada para agregar movimientos Bancarios*/
	If  Empty(aTitulos) .And. Empty(aCompens)
		If  ExistBlock("IETUMOVC")
			SE5->(DBGOTO((cAlias)->R_E_C_N_O_))
			aCpiaCob  := ExecBlock("IETUMOVC",.F.,.F.,{aDetCob})
			If Valtype(aCpiaCob)=='A'
				aDetCob := aClone(aCpiaCob)
			Endif
		Endif
	Endif

	(cAlias)->(DbSkip())
	nReg++
	oMeter:Set(nReg)
Enddo
(cAlias)->(DbCloseArea())
nReg++
oMeter:Set(nReg)
#IFNDEF TOP
	If File(cArqTrab + GetDBExtension())
	   Ferase(cArqTrab + GetDBExtension())
	EndIf
#ENDIF
oMsg:cCaption := " " + STR0023		//"Cแlculo dos recebimentos encerrado"
oPnl:Refresh()
oMeter:Free()
ProcessMessages()
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM927AFec  บAutor  ณMarcello            บFecha ณ 24/09/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a atualizacao dos arquivos com os dados do processa- บฑฑ
ฑฑบ          ณmento das entradas e saidas.                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IETU - Mexico                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function M927AFec(cMes,cAno,oPnl)
Local cFilCD	:= ""
Local cFecha	:= ""
Local cDoc		:= ""
Local cTipo		:= ""
Local cSer		:= ""
Local nX		:= 0
Local nPos		:= 0
Local nReg		:= 0
Local aGrpIETU	:= {}
Local aArea		:= {}
Local lRet		:= .T.
Local oMsg
Local oMeter
Local oSepar  
Local cTotEGR

@01,01 Say oMsg Var " " + STR0024 + ". " + STR0020 + "..." Size 180,10 Pixel Of oPnl		//"Executando o fechamento"###"Aguarde"
oMsg:Align := CONTROL_ALIGN_TOP
oMsg:nHeight := 15                                                                                       

oSepar := TPanel():New(01,01,,oPnl,,,,,RGB(221,221,221),5,15,.F.,.F.)
	oSepar:Align := CONTROL_ALIGN_TOP
	oSepar:nHeight := 25
oPnl:Refresh()
ProcessMessages()
CDJ->(DbSetOrder(1))
CDK->(DbSetOrder(1))
nReg := Len(aDetCob) + Len(aDetPag)
oMeter := TMeter():New(08,08,,nReg,oSepar,oPnl:nClientWidth-16,8,,.T.,,,.F.,,,,,)
	oMeter:Align := CONTROL_ALIGN_TOP
	oMeter:nHeight := 15
nReg := 0
For nX := 1 To Len(aDetCob)
	If !Empty(aDetCob[nX,2])
		nPos := Ascan(aGrpIETU,{|grp| grp[1] == aDetCob[nX,2]})
		If nPos == 0
			Aadd(aGrpIETU,{aDetCob[nX,2],0,0})
			nPos := Len(aGrpIETU)
		Endif
		If aDetCob[nX,9] == "R"
			If aDetCob[nX,10] $ "NCC|NCI"
				aGrpIETU[nPos,2] -= aDetCob[nX,3]
			Else
				aGrpIETU[nPos,2] += aDetCob[nX,3]
			Endif
		Else
			aGrpIETU[nPos,3] += aDetCob[nX,3]
		Endif
	Endif
	nReg++
	oMeter:Set(nReg)
Next
For nX := 1 To Len(aDetPag)
	If !Empty(aDetPag[nX,2])
		nPos := Ascan(aGrpIETU,{|grp| grp[1] == aDetPag[nX,2]})
		If nPos == 0
			Aadd(aGrpIETU,{aDetPag[nX,2],0,0})
			nPos := Len(aGrpIETU)
		Endif
		If aDetPag[nX,9] == "P"
			If aDetPag[nX,10] $ "NCP|NDI"
				aGrpIETU[nPos,3] -= aDetPag[nX,3]
			Else
				aGrpIETU[nPos,3] += aDetPag[nX,3]
			Endif
		Else
			aGrpIETU[nPos,2] += aDetPag[nX,3]
		Endif
	Endif
	nReg++
	oMeter:Set(nReg)
Next
//Atualzando os arquivos
oMsg:cCaption := " " + STR0025		//"Atualizando a base de dados"
oMeter:Set(0)
oMeter:nTotal := Len(aGrpIETU) + Len(aDetCob) + Len(aDetPag) + 1
nReg := 0
oPnl:Refresh()
aArea := GetArea()
cFilCD:= xFilial("CDJ")
cFecha:= cAno + cMes
DbSelectArea("CDJ")
Begin Transaction
	For nX := 1 To Len(aGrpIETU)
		RecLock("CDJ",.T.)
		Replace CDJ->CDJ_FILIAL	With cFilCD
		Replace CDJ->CDJ_FECHA	With cFecha
		Replace CDJ->CDJ_GPIETU	With aGrpIETU[nX,1]
		Replace CDJ->CDJ_TOTEGR	With aGrpIETU[nX,3]
		Replace CDJ->CDJ_TOTING	With aGrpIETU[nX,2]
		CDJ->(MsUnLock())
		nReg++
		oMeter:Set(nReg)
	Next
	DbSelectArea("CDK")
	cFilCD := xFilial("CDK")
	nPos := TamSX3("F1_DOC")[1]
	For nX := 1 To Len(aDetCob)
		If aDetCob[nX,3] <> 0
			If !Empty(aDetCob[nX,11])
				cSer := Substr(aDetCob[nX,11],1,3)
				cDoc := Substr(aDetCob[nX,11],4,nPos)
				cTipo:= Substr(aDetCob[nX,11],3+nPos+2,3)
			Else
				cSer := ""
				cDoc := ""
				cTipo:= aDetCob[nX,10]
			Endif
			RecLock("CDK",.T.)
			Replace CDK->CDK_FILIAL	With cFilCD
			Replace CDK->CDK_FECHA	With cFecha
			Replace CDK->CDK_GPIETU	With aDetCob[nX,2]
			Replace CDK->CDK_DTCOPG	With aDetCob[nX,1]
			Replace CDK->CDK_RECPAG	With aDetCob[nX,6]
			Replace CDK->CDK_SERECP	With cSer
			Replace CDK->CDK_DOC	With aDetCob[nX,4]
			Replace CDK->CDK_SERIE	With aDetCob[nX,5]
			Replace CDK->CDK_CLIFOR	With aDetCob[nX,7]
			Replace CDK->CDK_LOJA	With aDetCob[nX,8]
			Replace CDK->CDK_BASE	With aDetCob[nX,3]
			Replace CDK->CDK_RP		With aDetCob[nX,9]
			Replace CDK->CDK_TIPO	With cTipo
			Replace CDK->CDK_DOCBX	With cDoc
			CDK->(MsUnLock())
		Endif
		nReg++
		oMeter:Set(nReg)
	Next
	For nX := 1 To Len(aDetPag)
		If aDetPag[nX,3] <> 0
			If !Empty(aDetPAg[nX,11])
				cSer := Substr(aDetPag[nX,11],1,3)
				cDoc := Substr(aDetPag[nX,11],4,nPos)
				cTipo:= Substr(aDetPag[nX,11],3+nPos+2,3)
			Else
				cSer := ""
				cDoc := ""
				cTipo:= aDetPag[nX,10]
			Endif
			RecLock("CDK",.T.)
			Replace CDK->CDK_FILIAL	With cFilCD
			Replace CDK->CDK_FECHA	With cFecha
			Replace CDK->CDK_GPIETU	With aDetPag[nX,2]
			Replace CDK->CDK_DTCOPG	With aDetPag[nX,1]
			Replace CDK->CDK_RECPAG	With aDetPag[nX,6]
			Replace CDK->CDK_SERECP	With cSer
			Replace CDK->CDK_DOC	With aDetPag[nX,4]
			Replace CDK->CDK_SERIE	With aDetPag[nX,5]
			Replace CDK->CDK_CLIFOR	With aDetPag[nX,7]
			Replace CDK->CDK_LOJA	With aDetPag[nX,8]
			Replace CDK->CDK_BASE	With aDetPag[nX,3]
			Replace CDK->CDK_RP		With aDetPag[nX,9]
			Replace CDK->CDK_TIPO	With cTipo
			Replace CDK->CDK_DOCBX	With cDoc
		Endif
		nReg++
		oMeter:Set(nReg)
	Next
End Transaction
RestArea(aArea)
nReg++
oMeter:Set(nReg)
oMsg:cCaption := " " + STR0026		//"Fechamento encerrado"
oPnl:Refresh()
oMeter:Free()
ProcessMessages()
Return(lRet)

//------------------------------------------------------------------------------------------------------------------------------
Static Function IetuPerg() // PutSx1 inserta las preguntas a la SX1
dbSelectArea("SX1")
dbSetOrder(1)
If (!dbSeek("IETUCL    01"))
	PutSx1("IETUCL"	,"01"	, "ฟMes ?"		,"ฟMes ?"		,"ฟMes ?"		,"mv_ch1"	, "N"	, 2			,0			,0		,"G"	," (MV_PAR01 > 0) .AND. (MV_PAR01 < 13) "	,""	,""			,""		,"MV_PAR01"	,""		,""			,""			,""     ,""		,""			,""			,""		,""			,""			,""		,""			,""			,""		,""			,"")
	PutSx1("IETUCL"	,"02"	, "ฟA๑o ?"		,"ฟA๑o ?"		,"ฟA๑o ?"		,"mv_ch2"	, "N"	, 4			,0			,0		,"G"	," (MV_PAR02 > 2007) "						,""	,""			,""		,"MV_PAR02"	,""		,""			,""			,""     ,""		,""			,""			,""		,""			,""			,""		,""			,""			,""		,""			,"")
  // 	PutSx1("IETUCL"	,"03"	, "ฟDe Filial?"	,"ฟDe Filial?"	,"ฟDe Filial?"	,"mv_ch3"	, "C"	, 2			,0			,0		,"G"	," "										,""	,""			,""		,"MV_PAR02"	,""		,""			,""			,""     ,""		,""			,""			,""		,""			,""			,""		,""			,""			,""		,""			,"")
	//PutSx1("IETUCL"	,"04"	, "ฟA Filial?"	,"ฟA Filial?"	,"ฟA Filial?"	,"mv_ch4"	, "C"	, 2			,0			,0		,"G"	," "										,""	,""			,""		,"MV_PAR02"	,""		,""			,""			,""     ,""		,""			,""			,""		,""			,""			,""		,""			,""			,""		,""			,"")
   //PutSx1(cGrupo	,cOrdem	,cPergunt		,cPerSpa		,cPerEng		,cVar		,cTipo 	,nTamanho	,nDecimal	,nPresel,cGSC	,cValid								,cF3, cGrpSxg	,cPyme	,cVar01		,cDef01	,cDefSpa1	,cDefEng1	,cCnt01	,cDef02	,cDefSpa2	,cDefEng2	,cDef03	,cDefSpa3	,cDefEng3	,cDef04	,cDefSpa4	,cDefEng4	,cDef05	,cDefSpa5	,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)
Endif
Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณObtMovVL  บAutor  ณARodriguez          บFecha ณ 20/10/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณIdentifica si el pago con cheque fue debitado en la OP o    บฑฑ
ฑฑบ          ณposteriormente. (rutina igual que en DIOT)                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IETU - Mexico                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ObtMovVL(cOrdPago,cCliente,cLoja,cCheque,cTipo)
Local aAreaSE5  := SE5->( GetArea() )
Local nIndSE5   := Retordem("SE5","E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ")
Local nTamPref  := TamSX3("E5_PREFIXO")[1]
Local nTamNum   := TamSX3("E5_NUMERO")[1]
Local nTamParc  := TamSX3("E5_PARCELA")[1]
Local cNumero   := ""
Local lEsDebDif := .F.

Static lA6NumCh := (SA6->(FieldPos("A6_NUMCH")) > 0)

cNumero := PadR( Trim(If(lA6NumCh,cCheque,cOrdPago)) , nTamNum )
SE5->(DBSETORDER(nIndSE5))
IF  SE5->(DBSEEK( XFILIAL("SE5") + SPACE(nTamPref) + cNumero + SPACE(nTamParc) + cTipo + cCliente + cLoja ))
	If  Empty(SE5->E5_MOEDA)
		lEsDebDif:= .T.
	Endif
Endif

SE5->( RestArea(aAreaSE5) )

Return lEsDebDif


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ VldSE2CompบAutor  ณ Laura Medina      บFecha ณ 07/03/2012  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validar si el PA ya esta compensado para no incluirlo.     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IETU - Mexico                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VldSE2Comp(cOrden,cCliFor,cLoja,nMes,nOpcComp,nValSE2) 
Local aAreaSE2  := SE2->( GetArea())
Local aAreaSEK  := SEK->( GetArea())
Local lCompensa := .F.    
Local nTipDoc   := TamSX3("EK_TIPODOC")[1] 
Local nTipo     := TamSX3("EK_TIPO")[1]     
Local nNumero   := TamSX3("E2_NUM")[1]   


DbSelectArea("SE2")
SE2->(dbSetOrder(1))
DbSelectArea("SEK")
SEK->(dbSetOrder(1))

If  SEK->(DBSEEK(XFILIAL("SEK")+cOrden))
	While !(SEK->(Eof())) .And. SEK->EK_FILIAL == XFILIAL("SEK") .And. SEK->EK_ORDPAGO == cOrden
		If SEK->EK_TIPO==padr("PA",nTipo) .AND. SEK->EK_TIPODOC == padr("PA",nTipDoc)
			If  SE2->(DbSeek(xFilial("SE2")+SEK->EK_PREFIXO+PADR(cOrden,nNumero)+SEK->EK_PARCELA+SEK->EK_TIPO+cCliFor+cLoja))
				If  nOpcComp==1 
					If  EMPTY(SE2->E2_BAIXA) .AND. SE2->E2_SALDO!=0   .Or. (Month(SE2->E2_BAIXA)!=nMes)  //En caso que generen IETU de meses atras
						lCompensa:= .T.       //Compensado totalmente
					Endif  
				Elseif nOpcComp==2            //LEMP(25/01/13):Validar PA compensados parcialmente 
					If  !EMPTY(SE2->E2_BAIXA) .AND. SE2->E2_SALDO!=0
						lCompensa:= .T.       //Compensado parcialmente
						nValSE2  := SE2->E2_SALDO
					Endif 
				Endif
			Endif 
		Endif
		SEK->(DbSkip())
	Enddo
Endif
		
SE2->(RestArea(aAreaSE2))
SEK->(RestArea(aAreaSEK))

Return lCompensa  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ VldSE1CompบAutor  ณ Laura Medina      บFecha ณ 07/03/2012  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validar si el RA ya esta compensado para no incluirlo.     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IETU - Mexico                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VldSE1Comp(cRecibo,cSerie,nMes,nOpcComp,nValSE1) 
Local aAreaSE1  := SE1->( GetArea())
Local aAreaSEL  := SEL->( GetArea())
Local lCompensa := .F.    
Local nTipDoc   := TamSX3("EL_TIPODOC")[1] 
Local nTipo     := TamSX3("EL_TIPO")[1]     
Local nNumero   := TamSX3("E1_NUM")[1]   


DbSelectArea("SE1")
SE1->(dbSetOrder(1))
DbSelectArea("SEL")
SEL->(DbSetOrder(Retordem("SEL","EL_FILIAL+EL_SERIE+EL_RECIBO+EL_TIPODOC+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO")))


If  SEL->(DbSeek(XFILIAL("SEL")+ cSerie + cRecibo)) 
	While !(SEL->(Eof())) .And. SEL->EL_FILIAL == XFILIAL("SEL") .And. SEL->EL_RECIBO == cRecibo .And. SEL->EL_SERIE == cSerie 	
		If SEL->EL_TIPO==padr("RA",nTipo) .AND. SEL->EL_TIPODOC == padr("RA",nTipDoc)
			If  SE1->(DbSeek(xFilial("SE1")+SEL->EL_PREFIXO+PADR(cRecibo,nNumero)+SEL->EL_PARCELA+SEL->EL_TIPO))
				If  nOpcComp==1 
					If  EMPTY(SE1->E1_BAIXA) .AND. SE1->E1_SALDO!=0  .Or. (Month(SE1->E1_BAIXA)!=nMes)  //En caso que generen IETU de meses atras
						lCompensa:= .T.       //Compensado totalmente
					Endif    
				Elseif nOpcComp==2            //LEMP(25/01/13):Validar RA compensados parcialmente 
					If  !EMPTY(SE1->E1_BAIXA) .AND. SE1->E1_SALDO!=0
						lCompensa:= .T.       //Compensado Parcialmente
						nValSE1  := SE1->E1_SALDO
					Endif 
				Endif
			Endif 
		Endif
		SEL->(DbSkip())
	Enddo
Endif
		
SE1->(RestArea(aAreaSE1))
SEL->(RestArea(aAreaSEL))

Return lCompensa      



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ VldRAComp บAutor  ณ Laura Medina      บFecha ณ 16/07/2012  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validar si existe un RA en meses anteriores, si es asํ, ya บฑฑ
ฑฑบ          ณ no se debe mostrar el registro compensado.                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IETU - Mexico                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Static Function VldRAComp(cCliente,cLoja,cNumero,cPrefijo,cParcela,cTipo,nMes)  
Local aAreaSE1  := SE1->( GetArea())
Local lCompensa := .F.      

DbSelectArea("SE1")   
SE1->(DbSetOrder(Retordem("SE1","E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO")))

If  SE1->(DbSeek(XFILIAL("SE1")+cCliente+cLoja+cPrefijo+cNumero+cParcela+cTipo)) 
	If  strzero(year(SE1->E1_EMISSAO),4)+strzero(Month(SE1->E1_EMISSAO),2) <nMes
		lCompensa:= .T.  //El RA fue generado en IETU de meses anteriores (no debe mostrarse en la compensacion)
	Endif
Endif
		
SE1->(RestArea(aAreaSE1))

Return lCompensa         



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ VldPAComp บAutor  ณ Laura Medina      บFecha ณ 16/07/2012  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validar si existe un PA en meses anteriores, si es asi, ya บฑฑ
ฑฑบ          ณ no se debe mostrar el registro compensado.                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IETU - Mexico                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Static Function VldPAComp(cProveed,cLoja,cNumero,cPrefijo,cParcela,cTipo,nMes)  
Local aAreaSE2  := SE2->( GetArea())
Local aAreaSEK  := SEK->( GetArea())
Local lCompensa := .F.      

DbSelectArea("SE2")   
SE2->(DbSetOrder(Retordem("SE2","E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA")))

If  SE2->(DbSeek(XFILIAL("SE2")+cPrefijo+cNumero ))
	While !(SE2->(Eof())) .And. XFILIAL("SE2")+cPrefijo+cNumero== SE2->E2_FILIAL+SE2->E2_PREFIXO+SE2->E2_NUM
		If  cTipo+cProveed+cLoja == SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA
			If  Month(SE2->E2_EMISSAO)<nMes
				lCompensa:= .T.  //El PA fue  generado en IETU de mes anterior (no debe mostrarse en la compensacion)
			Endif 
		Endif
	SE2->(DbSkip())
	Enddo
Endif  

		
SE2->(RestArea(aAreaSE2))
SEK->(RestArea(aAreaSEK))

Return lCompensa         

