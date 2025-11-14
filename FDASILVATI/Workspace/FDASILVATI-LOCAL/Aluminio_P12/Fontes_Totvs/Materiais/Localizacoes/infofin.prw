#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RETPGTOS  ºAutor  ³Marcello            ºFecha ³ 31/10/2008  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o valor efetivamente pago das notas fiscais com baseº±±
±±º          ³nas parcelas pagas                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±     
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Laura Medina³11/05/11³SCOEU7³Modificacion para que considere el IVA Exen-³±± 
±±³            ³        ³SCVKRH³y la tasa cero.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Laura Medina³16/05/11³SDKSD6³Se hizo un cambio para que calcule correcta-³±±
±±³            ³        ³      ³mente la Base e IVA retenido cuando se utili³±±
±±³            ³        ³      ³documentos NDP (si en el mismo pago se inclu³±±
±±³            ³        ³      ³ye este documento).                         ³±±  
±±³Laura Medina³17/05/11³SDKTAD³Cambio para que considere los descuentos en ³±±
±±³            ³        ³      ³productos para la base del DIOT.            ³±±
±±³Laura Medina³15/06/11³SDPXVZ³Cambio para que tome correctamente la base  ³±±
±±³            ³        ³      ³cuando se genera la OP en dll y se paga en  ³±±  
±±³            ³        ³      ³banco en moneda1.                           ³±±  
±±³Laura Medina³27/06/11³SDKF67³Cambio para que imprima el IVA exento en la ³±±
±±³            ³        ³      ³columna del resumen.                        ³±±
±±³Laura Medina³04/07/11³SDSQS9³Correcion de un detalle que salio como conse³±±
±±³            ³        ³      ³cuencia de la correcion del llamado SDPXVZ. ³±± 
±±³Laura Medina³07/07/11³SDSLHQ³Cambio para omitir del proceso los casos de ³±±
±±³            ³        ³      ³IVA NO AFECTO (dependiendo de un campo -SFB)³±± 
±±³            ³07/07/11³SDSLHQ³Se modifico el programa para que agrupe co- ³±±
±±³            ³        ³      ³rrectamente las bases e IVA 0 y Exento.     ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Laura Medina³04/08/11³TDL482³ Cambio para que t.ome en cuenta la TC de   ³±±
±±³            ³        ³      ³ la orden de pago cuando se pacta una TC    ³±±  
±±³            ³        ³      ³ y se debita en el momento.                 ³±±  
±±³A. Rodriguez³19/08/11³TDL482³-Si la tabla SA6 tiene el campo A6_NUMCH    ³±±
±±³            ³        ³      ³ SE5 y SEK graba no.cheque en vez de no.OP  ³±±  
±±³A. Rodriguez³22/08/11³TDNCNR³-EF/TF: Si monedas diferentes y pago en MN;	³±±
±±³            ³        ³      ³ aplica con tc pactada.						³±±  
±±³A. Rodriguez³05/09/11³TDPAJR³-Debitación cheque posterior en proveedores	³±±
±±³            ³        ³      ³ con doctos de mismo número.				³±± 
±±³Laura Medina³13/10/11³TDNCNU³ Cambio para que t.ome en cuenta el IVA RET ³±±
±±³            ³        ³      ³ en una NCP (como negativo).                ³±±    
±±³Laura Medina³18/10/11³TDVCCY³ Se agrego validacion para que considere la ³±±
±±³            ³        ³      ³ TC cuando se genera OP con transferencia.  ³±±  
±±³A. Rodriguez³25/10/11³TDNCNR³-Error: Variable does not exist EK_TXMOE01	³±±
±±³            ³        ³      ³ EK_MOEDA -> cMoeda, E5_MOEDA -> EK_TXMOE## ³±±
±±³Laura Medina³28/10/11³TDWSTY³ Cambio para que tome correcta la base cuan-³±±
±±³            ³        ³      ³ do en un documento existe mas de producto  ³±±  
±±³            ³        ³      ³ con IVA 0%.                                ³±±  
±±³Laura Medina³31/10/11³TDWTM9³ Modificación para que calcule correctamente³±±
±±³            ³        ³      ³ la base del DIOT cuando se hace una compen-³±±  
±±³            ³        ³      ³ sación y se aplica la reversión.           ³±±
±±³Laura Medina³11/11/11³TDWS17³ Cambio para que cuando exista un NF con IVA³±±
±±³            ³        ³      ³ NO AFECTO y cuando se salde de la NF y se  ³±±  
±±³            ³        ³      ³ hagan 2 pagos, calculo correctamente la ba-³±±
±±³            ³        ³      ³ se excluyendo el IVA NO AFECTO.            ³±±   
±±³Laura Medina³14/11/11³TDWYKK³ Cambio para procesar mov fuera del periodo ³±±
±±³            ³        ³      ³ pero que fueron debitados dentro, y se im- ³±±  
±±³            ³        ³      ³ priman dichos mov con fecha del débito.    ³±±  
±±³            ³22/11/11³      ³ Modificacion para que considere en las com-³±±
±±³            ³        ³      ³ pensaciones la TC del débito y no la de la ³±±  
±±³            ³        ³      ³ compensacion.                              ³±± 
±±³Laura Medina³09/02/12³TEMRY3³ Modificacion para que se tome la TC pactada³±±
±±³            ³        ³      ³ al momento de hacer una compensacion y no  ³±±  
±±³            ³        ³      ³ la del día de la compensacion.             ³±± 
±±³A. Rodriguez³10/04/12³TERH02³-P11: Manejo de filiales					³±±
±±³            ³        ³      ³-Paridad en Facturas USD y ordenes de pago  ³±± 
±±³            ³        ³      ³ misma fecha con cualquier forma de pago    ³±± 
±±³Laura Medina³17/04/12³TEUWMT³ Modificacion para que no convierta a moneda³±±
±±³            ³        ³      ³ 02 cuando es una compensacion porque el va-³±±  
±±³            ³        ³      ³ lor ya viene en moneda 1.                  ³±± 
±±³Laura Medina³18/04/12³TEVNVV³ Modificacion para que convierta con la tasa³±±
±±³            ³        ³      ³ de cambio pactada, en caso de que exista.  ³±±  
±±³Laura Medina³27/11/12³TGDBV6³ Filtrar empresa.                           ³±±
±±³Laura Medina³30/01/13³TGOC72³ Agregar PE en Pagos, si no se encuentra el ³±± 
±±³            ³        ³P10   ³ movimiento en la tabla SF1, validara si    ³±±  
±±³            ³        ³      ³ existe el PE y se ejecutara.               ³±± 
±±³Laura Medina³17/04/13³THAKVY³ Agrupar los registros deproveedores Globa- ³±±
±±³            ³        ³      ³ les por tipo de Operacion y mostrar solo 1 ³±±
±±³            ³        ³      ³ registro de cada uno.                      ³±±
±±³Laura Medina³07/05/13³THAKXZ³ Se modifico para que cuando sea TF o EF no ³±±
±±³            ³        ³      ³ tome fecha de la TC pactada.               ³±±  
±±³Laura Medina³29/08/13³THTDDW³ Se modifico para que tome la TC pactada cu-³±±
±±³            ³12/08/13³      ³ ando la TES sea execta o 0.                ³±±   
±±³Laura Medina|20/09/13|THVKUH| Cambio para que consolide el reporte por   ³±± 
±±³            |        |      | grupo de sucursales (por razon social).    ³±±  
±±³Laura Medina|17/03/15|TRTZQD| Se inicializo la variable "cConsol" para   ³±± 
±±³            |        |      | que se ejecute la rutina correctamente des-³±± 
±±³            |        |      | de otros Ini's que no son consolidados.    ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±    
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
 
Function RETPGTOS(cForn1,cLoja1,cForn2,cLoja2,dDtIni,dDtFin,cFilIni,cFilFin,cPEFilUsr,cConsol) 
Local nG		:= 0
Local nFilIni	:= 0
Local nFilFin	:= 0
Local cBkpFil	:= ""
Local aSM0		:= FWLoadSM0()

Private aDetPag	:= {}

Default cPEFilUsr := "" 
Default cConsol   := "0"

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³aDetPag                                   ³
³1 - Fornecedor                            ³
³2 - Loja                                  ³
³3 - RFC                                   ³
³4 - CURP                                  ³
³5 - Notas                                 ³
³	5.01 - nota                            ³
³	5.02 - Serie                           ³
³	5.03 - valbrut (moeda 1)               ³
³	5.04 - valmerc (moeda 1)               ³
³	5.05 - moeda                           ³
³	5.06 - taxa moeda                      ³
³	5.07 - tipo pagamento (SF4->F4_CLAVPG) ³
³	5.08 - emissao                         ³
³	5.09 - especie                         ³
³	5.10 - valor pago (moeda 1)            ³
³	5.11 - copensacao (moeda 1)            ³
³	5.12 - impostos                        ³
³		5.12.1 - codigo do imposto         ³
³		5.12.2 - aliquota                  ³
³		5.12.3 - base (moeda 1)            ³
³		5.12.4 - valor (moeda 1)           ³
³6 - Filial                                ³
³7 - NCP                                   ³
³	7.1 - notas                            ³
³	7.2 - serie                            ³
³	7.3 - emissao                          ³
³	7.4 - iva                              ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
Default cForn1	:= ""
Default cForn2	:= "zzzzzz"
Default cLoja1	:= ""
Default cLoja2	:= "zz"
Default dDtIni	:= Ctod("01/01/" + StrZero(Year(dDataBase),4),"DDMMYYYY")
Default dDtFin	:= Ctod("31/12/" + StrZero(Year(dDataBase),4),"DDMMYYYY")
Default cFilIni	:= FWCodFil() // "01"
Default cFilFin	:= FWCodFil() // "01"

cBkpFil := cFilAnt
nFilIni := Val(cFilIni)
nFilIni := Max(nFilIni,1)
nFilFin := Val(cFilFin)
nFilFin := Max(nFilFin,1)
aDetPag := {}       


// ARL 10/04/12 - Manejo de filial P11
For nG := 1 to Len(aCpyFilsC)//Len(aSM0)  
	If  aCpyFilsC[nG,1]  //Procesa las filiales marcadas
		If  (Iif(cConsol=="0",aCpyFilsC[nG,2] >= cFilIni .And. aCpyFilsC[nG,2] <= cFilFin,.T.))
		//If  aSM0[nG,1] == SM0->M0_CODIGO .AND. (Iif(cConsol=="0",aSM0[nG,2] >= cFilIni .And. aSM0[nG,2] <= cFilFin,.T.))  //lemp(27/11/12):Filtrar empresa
			cFilAnt := aCpyFilsC[nG,2]  //aSM0[nG,2] // StrZero(nG,2)
			RetPagFil(cForn1,cLoja1,cForn2,cLoja2,dDtIni,dDtFin,cPEFilUsr)
			RetNCPs(cForn1,cLoja1,cForn2,cLoja2,dDtIni,dDtFin,cPEFilUsr)
		Endif 
	Endif 
Next
cFilAnt := cBkpFil
Return(aDetPag)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RETPAGFIL ºAutor  ³Marcello            ºFecha ³ 31/10/2008  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o valor efetivamente pago das notas fiscais com baseº±±
±±º          ³nas parcelas pagas, para a filial corrente                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RetPagFil(cForn1,cLoja1,cForn2,cLoja2,dDtIni,dDtFin,cPEFilUsr)
Local cQuery	:= ""
Local cQryAux	:= ""
Local cAlias	:= ""
Local cIetuGrp	:= ""
Local cFilSEK	:= ""
Local cFilSE5	:= ""
Local cChave	:= ""
Local cCpoIVC	:= ""
Local cCpoIEP	:= ""
Local cCpoImp	:= ""
Local cArqTrab	:= ""
Local cFilUsr	:= ""
Local cIEPS		:= SubStr(GetNewPar("MV_IEPS ",""),1,3)
Local nValTit	:= 0
Local nI		:= 0
Local nX		:= 0
Local nTit		:= 0
Local nPos		:= 0
Local nPorc		:= 0
Local nTotFat	:= 0
Local nTotMer	:= 0
Local nPorcTit	:= 0
Local nTtlOrd	:= 0
Local nTtlTits	:= 0
Local nVlrBase	:= 0
Local nBaseFat	:= 0
Local nVlrPago	:= 0
Local nVltTit	:= 0
Local nBaseTit	:= 0
Local nMoedaBco	:= 0
Local aTitulos	:= {}
Local aEstrSE5	:= {}
Local aImpD1	:= {}
Local aImpostos	:= {}
Local lF4clavpg := .F. 
Local dFechCHDeb:= ctod("//")   //LEMP(04/05/11)    
Local cTipMoeSEK:= ""           //LEMP(15/06/11)
Local nVlrMoeSEK:= 0            //LEMP(15/06/11)
Local lMoedaPac := .F.          //LEMP(01/07/11) 
Local nTaxaSEK  := 0            //LEMP(04/08/11) 
Local lChkDebPost := .F.		//ARL 19/08/11 
Local nEntBase  := 0            //LEMP(28/10/11) 
Local nEntVal   := 0            //LEMP(28/10/11)  
Local lLoop     := .F.          //LEMP(14/11/11): No procesar mov que fueron dados de baja fuera del periodo
Local cFilSE2   := xFilial("SE2")//LEMP(14/11/11)        
Local cMoeExcep := ""            //LEMP(17/04/12): Excepcion por el tipo de moneda que se graba en SE5
Local lDIOTSF1P := ExistBlock("DIOTSF1P")	//LEMP(TGOC72-30/01/13):Agregar PE    
Local aDetPagPE	:= {}			//LEMP(TGOC72-30/01/13)  
Local lEsTipTer := .F.          //LEMP(THAKVY)
Local nImp      := 0            //LEMP(THAKVY)   
Local nPag      := 0			//LEMP(THAKVY)   

Local nloop     := 0
Local lEsImport := EsImporta()   //LEMP(20/03/12): Importaciones
Local cPedimento:= ""            //LEMP(20/03/12): Importaciones
Local nVaImpto  := 0             //LEMP(20/03/12): Importaciones
Local nVaIncre  := 0             //LEMP(20/03/12): Importaciones
Local cTESFacI  := ""            //LEMP(20/03/12): Importaciones
Local nPosIM    := 0             //LEMP(20/03/12): Importaciones
Local cPorcImpto:= ""            //LEMP(20/03/12): Importaciones
Local lExcImport:= .F.           //LEMP(20/03/12): Importaciones
Local lEsExtPedim:= .F.          //LEMP(20/03/12): Importaciones
Local dFechaMV  := ctod("//")    //LEMP(24/04/12): Importaciones
Local cTESSF1   := ""            //LEMP(03/05/12): Importaciones
Local cTESIMP   := ""            //LEMP(03/05/12): Importaciones
Local lBaseIVA  := .F.			 //ARL 22/01/13 
Local lCompRec := .F.
Local cSucSD1 := ""
Local cQuerySuc := ""
Local cAliasSuc := ""


/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Estrutura do array aTitulos:                ³
³1) Tipo - 1 compensacao; 0 normal           ³
³2) Ordem de pago                            ³
³3) Numero do documento (fatura)             ³
³4) Serie do documento                       ³
³5) Fornecedor                               ³
³6) Filial do fornecedor                     ³
³7) Valor                                    ³
³8) Especie (CH,EF,TF,NCP,NDI etc)           ³
³9) Documento (no caso de compensacao, possui³
³   o documento original da compensacao)     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
SE2->(DbSetOrder(1))
SA6->(DbSetOrder(1))
SF1->(DbSetOrder(1))
SF2->(DbSetOrder(1))
SD1->(DbSetOrder(1))
SD2->(DbSetOrder(3))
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
lF4clavpg := (SF4->(FieldPos("F4_CLAVPG")) > 0)
//
#IFDEF TOP
	cQuery := "select E5_FILIAL,E5_DATA,E5_TIPO,E5_TIPODOC,E5_VALOR,E5_MOEDA,E5_VLMOED2,E5_ORDREC,E5_MOTBX,E5_DTDISPO,E5_NUMERO,E5_PREFIXO,E5_PARCELA,E5_FORNECE,E5_CLIENTE,E5_LOJA,E5_CLIFOR,E5_BANCO,E5_AGENCIA,E5_CONTA,E5_TXMOEDA, E5_DOCUMEN, SE5.R_E_C_N_O_ from " + RetSqlName("SE5")+" SE5 "
	cQuery += " where"
	cQuery += " D_E_L_E_T_=''"
	cQuery += " and E5_FILIAL = '" + cFilSE5 + "'"
	cQuery += " and ("
	cQryAux := "(E5_CLIFOR >= '" + cForn1 + "'"
	cQryAux += " and E5_LOJA >= '" + cLoja1 + "'"
	cQryAux += " and E5_CLIFOR <= '" + cForn2 + "'"
	cQryAux += " and E5_LOJA <= '" + cLoja2 + "'"
	cQryAux += " and E5_DATA >= '" + Dtos(dDtIni) + "'"
	cQryAux += " and E5_DATA <= '" + Dtos(dDtFin) + "'"
	cQryAux += " and (E5_MOTBX = 'NOR' OR E5_MOTBX = 'CMP' )"	//LEMP(17/11/11):Solo procesa Compensacion (PA/NCP) y bajas automaticas (OP)
	cQryAux += " and  E5_SITUACA <> 'C'" 
	cQryAux += " and ("
	cQryAux += " ((E5_TIPODOC in ('VL','BA','CP')) and E5_RECPAG = 'P')"
	cQryAux += " or"
	cQryAux += " (E5_TIPODOC='ES' and E5_RECPAG='R')"
	cQryAux += "))"
	/*
	Ponto de entrada para alteracao do filtro*/
	If !Empty(cPEFilUsr)
		If ExistBlock(cPEFilUsr)
			cFilUsr	:=	ExecBlock(cPeFilUsr,.F.,.F.,{cQryAux,"NOR"})
			If !Empty(cFilUsr)
				cQryAux := cFilUsr
			Endif
		Endif
	Endif
	cQuery += cQryAux + ")"  
	
	/*LEMP(14/11/11):Procesar mov fuera del periodo pero que fueron debitados dentro,
					 La fecha de debito del cheque debe estar dentro del periodo de seleccion (dDtIni y dDtFin)*/
	cQuery += " UNION "  
	cQuery += " select E5_FILIAL,E5_DATA,E5_TIPO,E5_TIPODOC,E5_VALOR,E5_MOEDA,E5_VLMOED2,E5_ORDREC,E5_MOTBX,E5_DTDISPO,E5_NUMERO,E5_PREFIXO,E5_PARCELA,E5_FORNECE,E5_CLIENTE,E5_LOJA,E5_CLIFOR,E5_BANCO,E5_AGENCIA,E5_CONTA,E5_TXMOEDA, E5_DOCUMEN, SE5.R_E_C_N_O_ "
	cQuery += " from " + RetSqlName("SE5") +" SE5, "+ RetSqlName("SE2") +" SE2,"+ RetSqlName("SEK") + " SEK"
	cQuery += " where"
	cQuery += "     SE5.D_E_L_E_T_=''" 
	cQuery += " and SEK.D_E_L_E_T_=''"
	cQuery += " and SE2.D_E_L_E_T_=''"
	cQuery += " and E5_FILIAL = '"+cFilSE5+"' and EK_FILIAL = '"+cFilSEK+"' and E2_FILIAL = '"+cFilSE2+"' "
	cQuery += " and ("
	cQryAux := "(E5_CLIFOR >= '" + cForn1 + "'"
	cQryAux += " and E5_LOJA >= '" + cLoja1 + "'"
	cQryAux += " and E5_CLIFOR <= '" + cForn2 + "'"
	cQryAux += " and E5_LOJA <= '" + cLoja2 + "'"  
	cQryAux += " and (E5_MOTBX = 'NOR' OR E5_MOTBX = 'CMP' )"	//LEMP(17/11/11):Solo procesa Compensacion (PA/NCP) y bajas automaticas (OP)  
	cQryAux += " and E5_ORDREC  = EK_ORDPAGO"       	
	cQryAux += " and EK_PREFIXO = E2_PREFIXO" 
	cQryAux += " and EK_NUM     = E2_NUM" 
	cQryAux += " and EK_PARCELA = E2_PARCELA" 
	cQryAux += " and EK_TIPO    = E2_TIPO" 
	cQryAux += " and EK_FORNECE = E2_FORNECE" 
	cQryAux += " and EK_LOJA    = E2_LOJA" 	
	cQryAux += " and E2_BAIXA >= '" + Dtos(dDtIni) + "'"
	cQryAux += " and E2_BAIXA <= '" + Dtos(dDtFin) + "'"
	cQryAux += " and E5_DATA >= '" + Dtos(dDtIni) + "'"
	cQryAux += " and E5_DATA <= '" + Dtos(dDtFin) + "'"
	cQryAux += " and  E5_SITUACA <> 'C'" 
	cQryAux += " and ("
	cQryAux += " ((E5_TIPODOC in ('VL','BA','CP')) and E5_RECPAG = 'P')"
	cQryAux += " or"
	cQryAux += " (E5_TIPODOC='ES' and E5_RECPAG='R') )"
	cQryAux += ")"         
	cQuery += cQryAux + ")" 
	//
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
 	cQuery := " E5_FILIAL = '" + cFilSE5 + "'"
 	cQuery += " .and. ("
	cQryAux := "( E5_CLIFOR >= '" + cForn1 + "'"
	cQryAux += " .and. E5_LOJA >= '" + cLoja1 + "'"
	cQryAux += " .and. E5_CLIFOR <= '" + cForn2 + "'"
	cQryAux += " .and. E5_LOJA <= '" + cLoja2 + "'"
	cQryAux += " .and. ( " 
	cQryAux += " (     Dtos(E5_DATA) >= '" + Dtos(dDtIni) + "'"
	cQryAux += " .and. Dtos(E5_DATA) <= '" + Dtos(dDtFin) + "' ) .Or. "     
	cQryAux += " .and. Dtos(E5_DATA) <= '" + Dtos(dDtFin) + "' )     ) "
	cQryAux += " .and. E5_SITUACA <> 'C'"
	cQryAux += " .and. ("
	cQryAux += " ((E5_TIPODOC $ 'VL|BA|CP') .and. E5_RECPAG = 'P')"
	cQryAux += " .or."
	cQryAux += " (E5_TIPODOC='ES' .and. E5_RECPAG='R')"
	cQryAux += "))"
	/*
	Ponto de entrada para alteracao do filtro*/
	If !Empty(cPEFilUsr)
		If ExistBlock(cPEFilUsr)
			cFilUsr	:=	ExecBlock(cPeFilUsr,.F.,.F.,{cQryAux,"NOR"})
			If !Empty(cFilUsr)
				cQryAux := cFilUsr
			Endif
		Endif
	Endif
	cQuery += cQryAux + ")"
	//
	SE5->(DbSetFilter({|| &cQuery},cQuery))
 	SE5->(DbGoTop())
 	While !(SE5->(Eof()))
 		(cAlias)->(DbAppend())
 		For nI := 1 To Len(aEstrSE5)
			cCpo := aEstrSE5[nI,1]
			(cAlias)->(&cCpo) := SE5->&cCpo
 		Next
 		SE5->(DbSkip())
 	Enddo
 	SE5->(DbClearFilter())
#ENDIF
dbSelectArea(cAlias)
(cAlias)->(DbGotop())
While !((cAlias)->(Eof()))
	aTitulos   := {}
	nTtlOrd    := 0
	nTtlTits   := 0         
	dFechCHDeb := ctod("//")   //LEMP(04/05/11)
	lMoedaPac  := .F.          //LEMP(01/07/11)
	nTaxaSEK   := 0            //LEMP(04/08/11)
	lChkDebPost:= .F.			//ARL 19/08/11
	cTipMoeSEK := ""			//ARL 06/09/11
	nVlrMoeSEK := 0				//ARL 06/09/11 
	lLoop      := .F.          //LEMP(14/11/11):No procesar mov que fueron dados de baja fuera del periodo
	cMoeExcep  := (cAlias)->E5_MOEDA  //LEMP(17/04/12): Excepcion por el tipo de moneda que se graba en SE5
	//conversao do valor pago para a moeda 1
	SA6->(DbSeek(xFilial("SA6") + (cAlias)->E5_BANCO + (cAlias)->E5_AGENCIA + (cAlias)->E5_CONTA))
	nMoedaBco := If(SA6->A6_MOEDAP>0,SA6->A6_MOEDAP,SA6->A6_MOEDA)
	//LEMP(17/04/12): Excepcion por el tipo de moneda de la tabla SE5
	If   Alltrim((cAlias)->E5_TIPODOC)=='CP' .And. (cAlias)->E5_MOEDA == '02'  
		cMoeExcep :="  " 
	Endif
	If  nMoedaBco == 0 .And. !Empty(cMoeExcep)	// ARL 10/04/12
		nMoedaBco := Val(cMoeExcep)
	Endif     
	//LEMP(18/04/12): Tome la TC pactada (E5_TXMOEDA) y haga el cambio a moneda 1
	If  cMoeExcep != '01' .And. ((cAlias)->E5_TXMOEDA !=1 .And. (cAlias)->E5_TXMOEDA !=0) 
		nValTit := xMoeda((cAlias)->E5_VALOR,nMoedaBco,1,(cAlias)->E5_DATA,MsDecimais(1),(cAlias)->E5_TXMOEDA)
	Else
		nValTit := xMoeda((cAlias)->E5_VALOR,nMoedaBco,1,(cAlias)->E5_DATA,MsDecimais(1))
	Endif
	Do Case                                                                                               
		Case (cAlias)->E5_MOTBX == "CMP"      
			//Porcentagem do valor pago em relacao ao valor total do pagamento
			nPorcTit := 1
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando uma compensacao e cancelada, e criado um registro de estorno. Este estorno³
			//³e guardado para ser subtraido do valor pago.                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !(AllTrim((cAlias)->E5_TIPO) $ "NCP|NDI|PA")
				If AllTrim((cAlias)->E5_TIPODOC) == "ES"
					// <ARL 15/02/11>
				   	nPos := Ascan(aTitulos,{|aTit| aTit[3]+aTit[4]+aTit[5]+aTit[6] == (cAlias)->E5_NUMERO+(cAlias)->E5_PREFIXO+(cAlias)->E5_FORNECE+(cAlias)->E5_LOJA .And. aTit[7] > 0})
					If nPos > 0
						nDtDigit := aTitulos[nPos,11]
					Else
						For nI := 1 to Len(aDetPag)
							nPos := Ascan(aDetPag[nI,5],{|aPag| aPag[1]+aPag[2]+aDetPag[nI,1]+aDetPag[nI,2] == (cAlias)->E5_NUMERO+(cAlias)->E5_PREFIXO+(cAlias)->E5_FORNECE+(cAlias)->E5_LOJA .And. aPag[4] > 0})
							If nPos > 0
								Exit
							Endif
						Next
						nDtDigit := If(nPos == 0, (cAlias)->E5_DATA, aDetPag[nI,5,nPos,13])
					Endif
					Aadd(aTitulos,{0,"",(cAlias)->E5_NUMERO,(cAlias)->E5_PREFIXO,(cAlias)->E5_FORNECE,(cAlias)->E5_LOJA,-nValTit,1,(cAlias)->E5_TIPO,"",nDtDigit,"",(cAlias)->E5_FILIAL})
					// <\ARL>
				Else    // E5_TIPODOC == "CP" Compensacion
					Aadd(aTitulos,{0,"",(cAlias)->E5_NUMERO,(cAlias)->E5_PREFIXO,(cAlias)->E5_FORNECE,(cAlias)->E5_LOJA, nValTit,1,(cAlias)->E5_TIPO,"",(cAlias)->E5_DATA,"",(cAlias)->E5_FILIAL})
				Endif
				//LEMP(22/11/11):Tome en cuenta la TC del día del debito.
				If !Empty((cAlias)->E5_TXMOEDA) .And. (cAlias)->E5_TXMOEDA != 1
					// Baja/Estorno: Tasa pactada
					nTaxaSEK := (cAlias)->E5_TXMOEDA
				Endif     
			Endif
		Case (cAlias)->E5_MOTBX == "NOR"
			If !Empty((cAlias)->E5_ORDREC)
				If !(AllTrim((cAlias)->E5_TIPO) $ "NCP|NDI|PA")
					cOrdPago := AllTrim((cAlias)->E5_ORDREC)
					SEK->(DbSeek(cFilSEK + cOrdPago))
					While !(SEK->(Eof())) .And. SEK->EK_FILIAL == cFilSEK .And. SEK->EK_ORDPAGO == cOrdPago
						If  Alltrim(SEK->EK_TIPO) == "CH"   
							nTaxaSEK:=0
							If SE2->(DbSeek(xFilial("SE2") + SEK->EK_PREFIXO + SEK->EK_NUM + SEK->EK_PARCELA + SEK->EK_TIPO + SEK->EK_FORNECE + SEK->EK_LOJA))
								If  !(dDtIni<=SE2->E2_BAIXA .And. dDtFin>=SE2->E2_BAIXA)
									SEK->(DbSkip())
									lLoop := .T.
									Loop
								Endif 
								If  SE2->E2_SALDO == 0
									If  SEK->EK_MOEDA <> '1'             //LEMP(14/06/11):Tome la fecha solo cuando se pague con moneda diferente de pesos.
										dFechCHDeb:= SE2->E2_BAIXA       //LEMP(04/05/11):Obtener fecha en que se debito el cheque 
									Else      //LEMP(15/06/11): Significa que la OP se genero en moneda1(Falta verificar que la NF sea en dolar)
										cTipMoeSEK:= SEK->EK_MOEDA    //Por default 1           
										nVlrMoeSEK:= SEK->EK_TXMOE02  //TC con la que se debito el cheque
									Endif 
									nTtlOrd += SEK->EK_VLMOED1 
									cMoeda:= IIf(Len(Alltrim(SEK->EK_MOEDA))==1,"0"+SEK->EK_MOEDA,SEK->EK_MOEDA) 
									If (SEK->(FieldPos("EK_TXMOE"+cMoeda)) > 0 ) 
										If  ObtMovVL((cAlias)->E5_ORDREC,(cAlias)->E5_CLIFOR,(cAlias)->E5_LOJA,SEK->EK_NUM,SEK->EK_TIPO) //Significa que hay moneda pactada <--???
											// ARL 19/08/2011 - Debito posterior
											nTaxaSEK := 0
											lChkDebPost := .T.
										Else
											// Indica que hay moneda en el movimiento del cheque - Debito inmediato
											nTaxaSEK := SEK->&("EK_TXMOE"+cMoeda)
										Endif
									EndIf 
									If  SE2->E2_BAIXA<>(cAlias)->E5_DATA  
										lMoedaPac := .T.
									Endif
									If cMoeExcep <> cMoeda .And. cMoeda == "01"
										// ARL 19/08/2011 Monedas diferentes y pago en MN; aplicar con tc pactada
										nTaxaSEK := SEK->&("EK_TXMOE"+cMoeExcep)
									Endif
								Endif
							Endif
						ElseIf Alltrim(SEK->EK_TIPO) $ "EF|TF|PA"
							nTtlOrd += SEK->EK_VLMOED1     
							nTaxaSEK:=0
							If  Alltrim(SEK->EK_TIPO) $ "EF|TF"                                               
								//LEMP(15/06/11): Significa que la OP se genero en moneda1(Falta verificar que la NF sea en dolar)
								If  SEK->EK_MOEDA == '1'             
								 	cTipMoeSEK:= SEK->EK_MOEDA    //Por default 1           
									nVlrMoeSEK:= SEK->EK_TXMOE02  //TC con la que se debito el cheque
								Else /*  
									If SE2->(DbSeek(xFilial("SE2") + SEK->EK_PREFIXO + SEK->EK_NUM + SEK->EK_PARCELA + SEK->EK_TIPO + SEK->EK_FORNECE + SEK->EK_LOJA))
							        	dFechCHDeb:= SE2->E2_BAIXA    //LEMP(18/10/11):Tome la fecha solo cuando se pague con moneda diferente de pesos.
							  		Endif  */ 
							  		//THAKXZ
								Endif 
								/***** If  SE2->E2_BAIXA<>(cAlias)->E5_DATA
									lMoedaPac := .T.
								Endif *****/
								// ARL 22/08/2011 Verificar si monedas diferentes y pago en MN; aplicar con tc pactada
								// ARL 25/10/2011 cMoeda de SEK, EK_TXMOE## de SE5
								cMoeda := IIf(Len(Alltrim(SEK->EK_MOEDA))==1,"0","") + Trim(SEK->EK_MOEDA)
								If (SEK->(FieldPos("EK_TXMOE"+cMoeExcep)) > 0 )
									If cMoeExcep <> cMoeda .And. cMoeda == "01"
										nTaxaSEK := SEK->&("EK_TXMOE"+cMoeExcep)
									Endif
									If  ObtMovVL((cAlias)->E5_ORDREC,(cAlias)->E5_CLIFOR,(cAlias)->E5_LOJA,SEK->EK_NUM,SEK->EK_TIPO) //LEMP(18/10/11):Significa que hay moneda pactada
										nTaxaSEK := 0
									Else
										// Indica que hay moneda en el movimiento del cheque - Debito inmediato
										nTaxaSEK := SEK->&("EK_TXMOE"+cMoeExcep)
									Endif
								Endif
							Endif    
							 /*	If (SEK->(FieldPos("EK_TXMOE"+cMoeda)) > 0 ) 
										
								EndIf   */
						ElseIf Alltrim(SEK->EK_TIPO) $ "NCP|NDI|"
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³A compensacao automatica gera um unico registro para toda  a ³
							//³ordem de pago. Quando o valor pago e maior que a soma dos    ³
							//³titulos e gerado um PA. Neste caso, o valor e armazenado mas ³
							//³nao integrara a soma dos pagamentos. Noutro caso, o valor e  ³
							//³guardado para depois ser rateado entre os titulos da ordem de³ 
							//³pago.                                                        ³
						    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If SEK->EK_TIPODOC == "PA"       
								nTtlOrd += SEK->EK_VLMOED1
							Endif
						Else
							If  AllTrim(SEK->EK_TIPO) $ "NF"
								nTtlTits += SEK->EK_VLMOED1								
							Elseif AllTrim(SEK->EK_TIPO) $ "NDP" //LEMP(16/05/11):La orden de pago puede contener una Nota de Cargo
								nTtlTits += SEK->EK_VLMOED1
							Endif
						Endif
						SEK->(DbSkip())
					Enddo    
					If  lLoop    
						(cAlias)->(DbSkip())
						Loop
					Endif
					//Porcentagem do valor pago em relacao ao valor total do pagamento
					nPorcTit := nTtlOrd / nTtlTits
					If  nTtlOrd > 0
						Aadd(aTitulos,{0,Iif((!Empty(dFechCHDeb) .And. dFechCHDeb<>(cAlias)->E5_DATA) .Or. lChkDebPost,"1",""),(cAlias)->E5_NUMERO,(cAlias)->E5_PREFIXO,(cAlias)->E5_CLIFOR,(cAlias)->E5_LOJA,nValTit,1,(cAlias)->E5_TIPO,"",Iif(!Empty(dFechCHDeb),dFechCHDeb,(cAlias)->E5_DATA),"",(cAlias)->E5_FILIAL})  //LEMP(04/05/11)
					Endif
				Endif
			Else    //COMPENSACIONES (PA,DEBITO Y COMPENSACION)
				nPorcTit := 1
 				Aadd(aTitulos,{0,"",(cAlias)->E5_NUMERO,(cAlias)->E5_PREFIXO,(cAlias)->E5_FORNECE,(cAlias)->E5_LOJA,nValTit,1,(cAlias)->E5_TIPO,"",(cAlias)->E5_DATA,"",(cAlias)->E5_FILIAL})
			Endif
	EndCase

	For nI := 1 To Len(aTitulos)
		aTitulos[nI,7] := aTitulos[nI,7] * nPorcTit
		aTitulos[nI,8] := nPorcTit
	Next
	
	If  lEsImport //LEMP(15/03/12) Importaciones: Validar si se utiliza el modulo de importación
		For nloop:= 1 to len(aTitulos)
		//1. Generar el DIOT en base a la FACTURA DE IMPUESTOS DE CADA PEDIMENTO
			cPedimento:= ""
			cTESFacI  := ""       //Valida que contenta No. de Pedimento
			cTESIMP   := ""
			//Validar si es una factura de IMPUESTOS DE IMPORTACION
			If  FactImpuest(aTitulos[nloop,3],aTitulos[nloop,4],aTitulos[nloop,5],aTitulos[nloop,6],@cPedimento,@cTESFacI,@cPorcImpto,2,@lEsExtPedim,@cTESIMP)
				If  lEsExtPedim
					AgregaEFact(@aTitulos,cPedimento,@dFechaMV) //Agregar las facturas de importacion (cuando es Extraccion por pedimento)
				Else
					AgregaFact(@aTitulos,cPedimento) //Agregar las facturas de importacion
				Endif
			//2. Evitara que se genere DIOT de los pagos que sean de facturas de impuestos
				 //Facturas que contengan informacion de pedimento (D1_NUMPED) y si que sean de tipo Mercancia o Gtos extranjeros
			Elseif  (FactImpuest(aTitulos[nloop,3],aTitulos[nloop,4],aTitulos[nloop,5],aTitulos[nloop,6],@cPedimento,@cTESFacI,@cPorcImpto,1,lEsExtPedim,@cTESIMP) .And. NoGenFact(aTitulos,cPedimento)) .Or. ;
				   	ExistZI5(aTitulos[nloop,3],aTitulos[nloop,4],aTitulos[nloop,5],aTitulos[nloop,6])
					aTitulos := {}  //Se elimina el registro del pago de facturas de impuestos
			Else
				AgrupaPagos(aTitulos,nLoop)
			Endif
		Next nloop
	Endif
	
	For nTit := 1 To Len(aTitulos)
		nTtlFat := 0
		cTipoPag := ""
		aImpostos := {}
		
		lCompRec = .F.
		If  SF1->(DbSeek(xFilial("SF1") + aTitulos[nTit,3] + aTitulos[nTit,4] + aTitulos[nTit,5] + aTitulos[nTit,6]))
			lCompRec = .T.
			cSucSD1 = xFilial("SD1")
		Else 
			cQuerySuc := "Select F1_FILIAL from " + RetSqlName("SF1") + " SF1 Where F1_DOC = '" + aTitulos[nTit,3] + "' AND F1_SERIE = '" + aTitulos[nTit,4] + "' AND F1_FORNECE = '" + aTitulos[nTit,5] + "' AND F1_LOJA = '" + aTitulos[nTit,6] + "' AND F1_ESPECIE = '" + aTitulos[nTit,9] + "'"
			cAliasSuc := CriaTrab(nil, .f.)
			cQuerySuc 	:= 	ChangeQuery(cQuerySuc)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuerySuc),cAliasSuc,.F.,.T.)
			cSucSD1 := (cAliasSuc)->F1_FILIAL
			(cAliasSuc)->(dbCloseArea())
			If SF1->(DbSeek(cSucSD1 + aTitulos[nTit,3] + aTitulos[nTit,4] + aTitulos[nTit,5] + aTitulos[nTit,6])) 
				lCompRec = .T.
			Else 
				lCompRec = .F.
			EndIf
		Endif
		
		If   lCompRec
			nMoeda		:= SF1->F1_MOEDA
			nDtDigit	:= SF1->F1_DTDIGIT
			nTxMoeda	:= SF1->F1_TXMOEDA
			dDtEmis		:= SF1->F1_EMISSAO
			cEspNF		:= SF1->F1_ESPECIE
			cFilSE		:= xFilial("SD1")                                                                          
			nTtlFat := xMoeda(SF1->F1_VALBRUT,nMoeda,1,aTitulos[nTit,11],MsDecimais(1)) 
			nVlrBase := 0
			nBaseFat := 0
			nBaseTit := 0
			nVlrTit  := 0   
			nEntBase := 0  //LEMP(28/10/11)
			nEntVal  := 0  //LEMP(28/10/11)
			cTESSF1   := "" //LEMP(03/05/12)
			
			//LEMP(22/03/12) Importaciones: Validar si se utiliza el modulo de importación
			If  aTitulos[nTit,12]=='1' .And. lEsImport //Es importacion
				cTipMoeSEK := "1"
				nVlrMoeSEK := POSICIONE("ZI2",1,XFILIAL("ZI2")+cPedimento,"ZI2_TC") //nTxMoeda  Debe ser la moneda del pedimento
				nTaxaSEK   := nVlrMoeSEK // POSICIONE("ZI2",1,XFILIAL("ZI2")+cPedimento,"ZI2_TC") //nTxMoeda  Debe ser la moneda del pedimento //ARL(07/11/12) !!!
				lMoedaPac  := .T.
				lExcImport := IIF(aTitulos[nTit,14]!=0,.T.,.F.)   //Para validar si es una factura de extraccion y se considere la base de ZI5
				
				If  lExcImport 
					nTtlFat    := xMoeda(aTitulos[nTit,14],nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK)
				Else          
					nTtlFat    := xMoeda(SF1->F1_VALBRUT,nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK)
				Endif 
			Endif
			
			SD1->(DbSeek(cSucSD1 + aTitulos[nTit,3] + aTitulos[nTit,4] + aTitulos[nTit,5] + aTitulos[nTit,6]))
			While !(SD1->(Eof())) .And. SD1->D1_FILIAL == cSucSD1 .And. SD1->D1_DOC == aTitulos[nTit,3] .And. AllTrim(SD1->D1_SERIE) == AllTrim(aTitulos[nTit,4]) .And. SD1->D1_FORNECE == aTitulos[nTit,5] .And. Alltrim(SD1->D1_LOJA) == Alltrim(aTitulos[nTit,6])
				If  aTitulos[nTit,12]=='1' .And. lEsImport //Es importacion: Utilizar TES de Factura de impuestos
					cTESSF1 :=cTESIMP
				Else
					cTESSF1 :=SD1->D1_TES
				Endif
				If  SFC->(DbSeek(xFilial("SFC") + cTESSF1))  
					If	SFB->(DbSeek(xFilial("SFB") + SFC->FC_IMPOSTO))     
						If  SFB->FB_IVAAFEC == '2'
							nBaseTit += SD1->D1_TOTAL  //LEMP(11/11/11): Considere ITEMS de IVA NO AFECTO para el promedio pero no para la base DIOT
							SD1->(DbSkip())
							Loop
						Endif
					Endif
				Endif
			
				nVlrBase := SD1->D1_TOTAL
				nVlrTit  := SD1->D1_TOTAL    
				If !Empty(SD1->D1_VALDESC)   //LEMP(17/05/11):Existe un descuento a nivel item y no se consideraba
					nVlrBase-= SD1->D1_VALDESC
					nVlrTit -= SD1->D1_VALDESC
				Endif
				If !Empty(SD1->D1_DESPESA)   //ARL(09/10/12):Gastos
					nVlrBase+= SD1->D1_DESPESA
					nVlrTit += SD1->D1_DESPESA
				Endif
				If !Empty(SD1->D1_VALFRE)   //ARL(09/10/12):Flete
					nVlrBase+= SD1->D1_VALFRE
					nVlrTit += SD1->D1_VALFRE
				Endif
				If !Empty(SD1->D1_SEGURO)   //ARL(09/10/12):Seguro
					nVlrBase+= SD1->D1_SEGURO
					nVlrTit += SD1->D1_SEGURO
				Endif
				If lF4clavpg
					SF4->(DbSeek(xFilial("SF4") + cTESSF1))
					cTipoPag := SF4->F4_CLAVPG
				Else
					cTipoPag := ""
				Endif
				
				lBaseIVA := .F.				// ARL 22/01/13
				aImpD1 := DefImposto(cTESSF1)
				
				For nX := 1 To Len(aImpD1)
					If Substr(aImpD1[nX,1],1,2) == "IV"
						lBaseIVA := .T.		// ARL 22/01/13
					Endif
					cCampoBase:="SD1->D1_"+ aImpD1[nX][7]
					cCampoAliq:="SD1->D1_"+ aImpD1[nX][8]
					cCampoVal :="SD1->D1_"+ aImpD1[nX][2]
					nPos := Ascan(aImpostos,{|aimp| aimp[1] == aImpD1[nX,1] .And. aimp[2] == &cCampoAliq})
					If nPos == 0
						Aadd(aImpostos,{aImpD1[nX,1],&cCampoAliq,0,0})
						nPos := Len(aImpostos)
					Endif   
					If  dDtEmis ==  aTitulos[nTit,11]   //LEMP(11/08/11):Considerar la moneda pactada
						lMoedaPac := .T.             
					Endif                         
					If  (cTipMoeSEK =="1" .And. nMoeda !=1) .And. (lMoedaPac)   //LEMP(15/06/11): Significa que el pago es en $ y la NF en dolar
						If  aTitulos[nTit,12]=='1' .And. lEsImport .and. lExcImport    
							aImpostos[nPos,3] += xMoeda(aTitulos[nTit,14],nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK)
							nEntBase := xMoeda(aTitulos[nTit,14],nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK) //LEMP(28/10/11)
							nEntVal  := xMoeda(aTitulos[nTit,14],nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK)  //LEMP(28/10/11)
						Else
							aImpostos[nPos,3] += xMoeda(&cCampoBase,nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK)
							aImpostos[nPos,4] += xMoeda(&cCampoVal,nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK)
							nEntBase := xMoeda(&cCampoBase,nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK) //LEMP(28/10/11)
							nEntVal  := xMoeda(&cCampoVal,nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK)  //LEMP(28/10/11)
						EndIf
					Else                                                                         
						aImpostos[nPos,3] += xMoeda(&cCampoBase,nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK)   //LEMP(04/08/11) 
						aImpostos[nPos,4] += xMoeda(&cCampoVal,nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK)    //LEMP(04/08/11) 		
						nEntBase := xMoeda(&cCampoBase,nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK)  //LEMP(28/10/11)
						nEntVal  := xMoeda(&cCampoVal,nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK)  //LEMP(28/10/11)
					Endif
				Next
				SFC->(DbSeek(xFilial("SFC") +  cTESSF1))
				While !(SFC->(Eof())) .And. SFC->FC_TES == cTESSF1
					Do Case
						Case SFC->FC_IMPOSTO == "IVC"
							nVlrBase := nVlrBase -&cCpoIVC
						Case SFC->FC_IMPOSTO == cIEPS
							nVlrBase := nVlrBase- &cCpoIEP
						OtherWise
							IF SFC->FC_INCDUPL=="2"
								SFB->(DbSeek(xFilial("SFB") + SFC->FC_IMPOSTO))
								cCpoImp := "SD1->D1_VALIMP" + AllTrim(SFB->FB_CPOLVRO)
								nVlrTit -= &cCpoImp
							ElseIf SFC->FC_INCDUPL=="1"
								SFB->(DbSeek(xFilial("SFB") + SFC->FC_IMPOSTO))
								cCpoImp := "SD1->D1_VALIMP" + AllTrim(SFB->FB_CPOLVRO)
								nVlrTit += &cCpoImp
							EndIf
					EndCase     
					SFC->(DbSkip())
				Enddo

				nBaseFat += nVlrBase
				nBaseTit += nVlrTit
				
				If Len(aImpD1) == 0 .Or. !lBaseIVA    //Cuando el IVA es EXENTO o EXENTO IMP  (Esto se genera por producto o TES)	// ARL 22/01/13
					Aadd(aImpostos,{"IVA",0,0,0})
					//LEMP(09/05/11): **Considerar IVA Excento y cero**       
					//aImpostos[len(aImpostos),4] += xMoeda(nVlrBase,nMoeda,1,aTitulos[nTit,11],MsDecimais(1))	                              
					If  aTitulos[nTit,12]=='1' .And. lEsImport //Es importacion                                     
						If  lExcImport
							aImpostos[len(aImpostos),3] += xMoeda(aTitulos[nTit,14],nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK)                                                                       
						Else
							aImpostos[len(aImpostos),3] += xMoeda(nVlrBase,nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK)
						Endif
					Else
						If  (cTipMoeSEK =="1" .And. nMoeda !=1) .And. (lMoedaPac)      
							aImpostos[len(aImpostos),4] += xMoeda(nVlrBase,nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK)   //THTDDW
						Else                                                                         
							//aImpostos[nPos,4] += xMoeda(&cCampoVal,nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK)    		
							aImpostos[len(aImpostos),4] += xMoeda(nVlrBase,nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK) //THTDDW
						Endif			
					EndIf
				Elseif  nBaseFat <>0 .AND. nBaseTit <>0
					//If  aImpostos[nPos,2]==0 //IVA CERO     //LEMP(28/10/11):Se estaba considerando como posicion a comparar, el tamaño total del arreglo 
					//	If  (nEntBase==0 .And. nEntVal==0)  //LEMP(28/10/11):Se valida la base y valor que se esta procesando en este Item, y no todo lo acumulado 
					nPos := Ascan(aImpostos,{|aimp| aimp[2] == 0})		//ARL(07/11/12)
					If nPos > 0 .And. nEntBase == 0 .And. nEntVal == 0	//ARL(07/11/12)
							If  aTitulos[nTit,12]=='1' .And. lEsImport //Es importacion  
								aImpostos[nPos,3] += xMoeda(nVlrBase,nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK)
							Else
								/*aImpostos[nPos,3] += xMoeda(nVlrBase,nMoeda,1,aTitulos[nTit,11],MsDecimais(1))
								aImpostos[nPos,4] += xMoeda(nVlrTit,nMoeda,1,aTitulos[nTit,11],MsDecimais(1)) */
								If  (cTipMoeSEK =="1" .And. nMoeda !=1) .And. (lMoedaPac)     //THTDDW
									aImpostos[nPos,3] += xMoeda(nVlrBase,nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK)
									aImpostos[nPos,4] += xMoeda(nVlrTit,nMoeda,1,ctod("//"),MsDecimais(1),nVlrMoeSEK)
								Else                                                                         		
									aImpostos[nPos,3] += xMoeda(nVlrBase,nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK)
									aImpostos[nPos,4] += xMoeda(nVlrTit,nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK)
								Endif
							EndIf
						//Endif
					Endif
					//LEMP(09/05/11): **Considerar IVA Excento y cero**	
				EndIF   
				
				If  lExcImport  //LEMP(07/05/11): Cuando sea extraccion de facturas (EF) no deberá pasar por el mismo ciclo de SD1  
				    Exit
				Endif
				SD1->(DbSkip())
	        Enddo
	       	// MC  
			
			If  aTitulos[nTit,12]=='1' .And. lEsImport .and. lExcImport   
				nBaseFat := xMoeda(aTitulos[nTit,14],nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK)  //LEMP(04/08/11) 
				nBaseTit := xMoeda(aTitulos[nTit,14],nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK)  //LEMP(04/08/11) 
			Else
				nBaseFat := xMoeda(nBaseFat,nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK)  //LEMP(04/08/11) 
				nBaseTit := xMoeda(nBaseTit,nMoeda,1,aTitulos[nTit,11],MsDecimais(1),nTaxaSEK)  //LEMP(04/08/11) 
			Endif
	    
			nPorc := aTitulos[nTit,7] / nBaseTit
			nPorc := Iif(AllTrim((cAlias)->E5_TIPODOC) == "ES",-1*Min(1,abs(nPorc)),Iif(AllTrim((cAlias)->E5_TIPODOC) == "CP",nPorc,Min(1,abs(nPorc))) )   //LEMP(31/10/11):Tome correcto el valor minimo de porcentaje (valor absoluto en cant negativas)
			
			If  !Empty(aTitulos[nTit,2]) //LEMP(11/05/11):No sacar porcentaje   //LEMP(09/02/12):Tome la TC pactada y no la de la fecha de la compensacion (línea arriba)
			   	nPorc:=1
			Endif
			
			nVlrPago := nBaseFat * nPorc  
			nPos := Ascan(aDetPag,{|fat| fat[1] == aTitulos[nTit,5] .And. fat[2] == aTitulos[nTit,6] .And. fat[6] == cFilAnt})
			                                      
			lEsTipTer := .F.//LEMP(THAKVY) 
			SA2->(DbSeek(xFilial("SA2") + aTitulos[nTit,5] + aTitulos[nTit,6]))			
			IF  SA2->A2_TIPOTER == "15"   //LEMP(THAKVY)                                        
				//Ya no se valida el proveedor y loja, solo el Tipo tercero y Tipo de Operacion 
				nPos := Ascan(aDetPag,{|fat| fat[8] == SA2->A2_TIPOTER  .And. fat[9] == SA2->A2_TPOPER .And. fat[6] == cFilAnt})
				If  nPos != 0
					lEsTipTer := .T.
				Endif
			Else
				nPos := Ascan(aDetPag,{|fat| fat[1] == aTitulos[nTit,5] .And. fat[2] == aTitulos[nTit,6] .And. fat[6] == cFilAnt})
			Endif
				If  nPos == 0
					SA2->(DbSeek(xFilial("SA2") + aTitulos[nTit,5] + aTitulos[nTit,6]))
					Aadd(aDetPag,{aTitulos[nTit,5],aTitulos[nTit,6],SA2->A2_CGC,SA2->A2_CURP,{},cFilAnt,{},SA2->A2_TIPOTER,SA2->A2_TPOPER}) 
					nPos := Len(aDetPag)
				Endif
		  		If  !Empty(dDtEmis)  //LEMP(10/05/11):Que solo se lleve registros con fecha
				   	Aadd(aDetPag[nPos,5],{aTitulos[nTit,3],aTitulos[nTit,4],nTtlFat,nBaseFat,nMoeda,nTxMoeda,cTipoPag,dDtEmis,cEspNF,0,0,aImpostos,aTitulos[nTit,11]})
				   	nPosNF := Len(aDetPag[nPos,5])
				   	nPosIM := Len(aDetPag[nPos][5][nPosNF][12])
			        	//	Endif  
					If aTitulos[nTit,1] == 1	//compensacao
						aDetPag[nPos,5,nPosNF,10] -= nVlrPago
						aDetPag[nPos,5,nPosNF,11] -= nVlrPago
					Else
						aDetPag[nPos,5,nPosNF,10] += nVlrPago
					EndIf  
					
					/************ SOLO APLICA PARA IMPORTACIONES ************/
				
			 		//Excepcion para Extraccion por pedimento - Importaciones
					If  lEsImport .And. lEsExtPedim .And. aTitulos[nTit,12]=='1'     
						//Obtener Impuestos de importacion para sumarselos a la base    
						aDetPag[nPos,5,nPosNF,13] := dFechaMV           //NO APLICA
						aDetPag[nPos,5,nPosNF,8]  := aTitulos[nTit,11]  //NO APLICA
						nVaImpto := ObtImpImp(aTitulos[nTit,3],aTitulos[nTit,4],aTitulos[nTit,5],aTitulos[nTit,6],cPedimento)  //NO APLICA      
						aDetPag[nPos,5,nPosNF, 3] := aTitulos[nTit,7]+ nVaImpto           //NO APLICA
						aDetPag[nPos,5,nPosNF,12,nPosIM,3] :=  aDetPag[nPos,5,nPosNF, 3]  //NO APLICA 
						If  aTitulos[nTit,13]!=0  
							aDetPag[nPos,5,nPosNF,12,nPosIM,3] +=  aTitulos[nTit,13]   //Sumarle la factura GASTO EXTRANJERO
						Endif                
						aDetPag[nPos,5,nPosNF, 4] := aDetPag[nPos,5,nPosNF,12,nPosIM,3]
						aDetPag[nPos,5,nPosNF,10] := Iif(AllTrim((cAlias)->E5_TIPODOC) == "ES" .And. aDetPag[nPos,5,nPosNF,10]<0,aDetPag[nPos,5,nPosNF,12,nPosIM,3]*(-1),aDetPag[nPos,5,nPosNF,12,nPosIM,3]) 
						aDetPag[nPos,5,nPosNF,12,nPosIM,4] :=  aDetPag[nPos,5,nPosNF,12,nPosIM,3] * (cPorcImpto/100)     //% DE IVA			    
						aDetPag[nPos,5,nPosNF,12,nPosIM,1] :=  cTESFacI       //TES PARA COLOCAR EN LA COLUMNA CORRECTA DE BASE DE IVA
						aDetPag[nPos,5,nPosNF,12,nPosIM,2] :=  cPorcImpto     //TES PARA COLOCAR EN LA COLUMNA CORRECTA DE BASE DE IVA
					//Flujo normal con Importaciones
			  		Else				
						//LEMP(22/03/12) Importaciones: Sumarle los impuestos
						If  aTitulos[nTit,12]=='1' .And. lEsImport //Es importacion     
					   		nVaImpto := ObtImpImp(aTitulos[nTit,3],aTitulos[nTit,4],aTitulos[nTit,5],aTitulos[nTit,6],cPedimento)   //ZI8- 317.13
					   		nVaIncre := ObtIncrem(aTitulos[nTit,3],aTitulos[nTit,4],aTitulos[nTit,5],aTitulos[nTit,6],cPedimento)   //ZI9- 0 (INCREMENTABLES)
					   		nVaImpto += nVaIncre    //Sumar incrementables
							aDetPag[nPos,5,nPosNF, 4] += nVaImpto
							aDetPag[nPos,5,nPosNF,10] += Iif(AllTrim((cAlias)->E5_TIPODOC) == "ES" .And. aDetPag[nPos,5,nPosNF,10]<0,nVaImpto*(-1),nVaImpto)  
							aDetPag[nPos,5,nPosNF,12,nPosIM,3] +=  nVaImpto   
							If  aTitulos[nTit,13]!=0  
								aDetPag[nPos,5,nPosNF,12,nPosIM,3] +=  aTitulos[nTit,13]   //Sumarle la factura GASTO EXTRANJERO
								aDetPag[nPos,5,nPosNF,10] += Iif(AllTrim((cAlias)->E5_TIPODOC) == "ES" .And. aDetPag[nPos,5,nPosNF,10]<0,aTitulos[nTit,13]*(-1),aTitulos[nTit,13]) 
								aDetPag[nPos,5,nPosNF, 4] += aTitulos[nTit,13]
							Endif                                                       				
							aDetPag[nPos,5,nPosNF,12,nPosIM,4] +=  aDetPag[nPos,5,nPosNF,12,nPosIM,3] * (cPorcImpto/100)     //% DE IVA			    
							aDetPag[nPos,5,nPosNF,12,nPosIM,1] :=  cTESFacI       //TES PARA COLOCAR EN LA COLUMNA CORRECTA DE BASE DE IVA
							aDetPag[nPos,5,nPosNF,12,nPosIM,2] :=  cPorcImpto     //TES PARA COLOCAR EN LA COLUMNA CORRECTA DE BASE DE IVA 
						Endif 
					Endif
				Endif
		ElseIF  lDIOTSF1P //LEMP(TGOC72-30/01/13):Agregar PE 
			// No existe NF entrada, se ejecuta PE
			aDetPagPE := ExecBlock("DIOTSF1P",.F.,.F.,{(cAlias)->R_E_C_N_O_,aTitulos[nTit], aDetPag})
			If ValType(aDetPagPE) == 'A' .And. Len(aDetPagPE) > 0
				aDetPag := aClone( aDetPagPE )
			Endif
		Endif
	Next
	
	(cAlias)->(DbSkip())
Enddo
(cAlias)->(DbCloseArea())

#IFNDEF TOP
	If File(cArqTrab + GetDBExtension())
	   Ferase(cArqTrab + GetDBExtension())
	EndIf
#ENDIF
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RETNCPS   ºAutor  ³Marcello            ºFecha ³ 03/11/2008  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o valor das ncps efetivamente compensadas           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RetNCPs(cForn1,cLoja1,cForn2,cLoja2,dDtIni,dDtFin,cPEFilUsr)
Local cQuery	:= ""
Local cQryAux	:= ""
Local cAlias	:= ""
Local cIetuGrp	:= ""
Local cFilSEK	:= ""
Local cFilSE5	:= ""
Local cCpoImp	:= ""
Local cArqTrab	:= ""
Local cFilUsr	:= ""
Local nX		:= 0
Local nPos		:= 0
Local nPosNF	:= 0
Local nValTit	:= 0
Local nPorcTit	:= 0
Local nValFat	:= 0
Local aEstrSE5	:= {}
Local aImpD1	:= {}
Local aImpostos	:= {}  
Local nVlrBase  := 0   //LEMP(13/10/11):Considerar IVA Retenido en NCP
Local cEspNF	:= ""  //LEMP(13/10/11):Considerar IVA Retenido en NCP

SA6->(DbSetORder(1))
SF2->(DbSetOrder(1))
SD2->(DbSetOrder(3))
cFilSE := xFilial("SD2")
cFilSE5 := xFilial("SE5")
//
#IFDEF TOP
	cQuery := "select E5_TIPODOC,E5_VALOR,E5_MOEDA,E5_DATA,E5_VLMOED2,E5_NUMERO,E5_PREFIXO,E5_PARCELA,E5_LOJA,E5_CLIFOR,E5_BANCO,E5_AGENCIA,E5_CONTA from " + RetSqlName("SE5")
	cQuery += " where"
	cQuery += " D_E_L_E_T_=''"
	cQuery += " and E5_FILIAL = '" + cFilSE5 + "'"
	cQuery += " and ("
	cQryAux := "(E5_CLIFOR >= '" + cForn1 + "'"
	cQryAux += " and E5_LOJA >= '" + cLoja1 + "'"
	cQryAux += " and E5_CLIFOR <= '" + cForn2 + "'"
	cQryAux += " and E5_LOJA <= '" + cLoja2 + "'"
	cQryAux += " and E5_DATA >= '" + Dtos(dDtIni) + "'"
	cQryAux += " and E5_DATA <= '" + Dtos(dDtFin) + "'"
	cQryAux += " and E5_TIPO = 'NCP')"
	/*
	Ponto de entrada para alteracao do filtro*/
	If !Empty(cPEFilUsr)
		If ExistBlock(cPEFilUsr)
			cFilUsr	:=	ExecBlock(cPeFilUsr,.F.,.F.,{cQryAux,"NCP"})
			If !Empty(cFilUsr)
				cQryAux := cFilUsr
			Endif
		Endif
	Endif
	cQuery += cQryAux + ")"
	//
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
 	cQuery := " E5_FILIAL = '" + cFilSE5 + "'"
	cQuery += " .and. ("
	cQryAux := "(E5_CLIFOR >= '" + cForn1 + "'"
	cQryAux += " .and. E5_LOJA >= '" + cLoja1 + "'"
	cQryAux += " .and. E5_CLIFOR <= '" + cForn2 + "'"
	cQryAux += " .and. E5_LOJA <= '" + cLoja2 + "'"
	cQryAux += " .and. Dtos(E5_DATA) >= '" + Dtos(dDtIni) + "'"
	cQryAux += " .and. Dtos(E5_DATA) <= '" + Dtos(dDtFin) + "'"
	cQryAux += " .and. E5_TIPO == 'NCP')"
	/*
	Ponto de entrada para alteracao do filtro*/
	If !Empty(cPEFilUsr)
		If ExistBlock(cPEFilUsr)
			cFilUsr	:=	ExecBlock(cPeFilUsr,.F.,.F.,{cQryAux,"NCP"})
			If !Empty(cFilUsr)
				cQryAux := cFilUsr
			Endif
		Endif
	Endif
	cQuery += cQryAux + ")"
	//
	SE5->(DbSetFilter({|| &cQuery},cQuery))
 	SE5->(DbGoTop())
 	While !(SE5->(Eof()))
 		(cAlias)->(DbAppend())
 		For nX := 1 To Len(aEstrSE5)
			cCpo := aEstrSE5[nX,1]
			(cAlias)->(&cCpo) := SE5->&cCpo
 		Next
 		SE5->(DbSkip())
 	Enddo
 	SE5->(DbClearFilter())
#ENDIF
dbSelectArea(cAlias)
(cAlias)->(DbGotop())
While !((cAlias)->(Eof()))
	//conversao do valor pago para a moeda 1
	SA6->(DbSeek(xFilial("SA6") + (cAlias)->E5_BANCO + (cAlias)->E5_AGENCIA + (cAlias)->E5_CONTA))
	nMoedaBco := If(SA6->A6_MOEDAP>0,SA6->A6_MOEDAP,SA6->A6_MOEDA)
	nValTit := xMoeda((cAlias)->E5_VALOR,nMoedaBco,1,(cAlias)->E5_DATA,MsDecimais(1))
	//
	SF2->(DbSeek(xFilial("SF2") + (cAlias)->E5_NUMERO + (cAlias)->E5_PREFIXO + (cAlias)->E5_CLIFOR + (cAlias)->E5_LOJA))
	nMoeda		:= SF2->F2_MOEDA
	nDtDigit	:= SF2->F2_EMISSAO 
	nNCPDigit	:= (cAlias)->E5_DATA
	nTxMoeda	:= SF2->F2_TXMOEDA
	//nValFat		:= xMoeda(SF2->F2_VALBRUT,nMoeda,1,nDtDigit,MsDecimais(1),nTxMoeda)
	nValFat		:= xMoeda(SF2->F2_VALBRUT,nMoeda,1,nDtDigit,MsDecimais(1))
	//Porcentagem do valor pago em relacao ao valor total do pagamento
	nPorcTit  := nValTit / nValFat
	nPorcTit  := Min(1,nPorcTit)
	nVlrBase  := 0  //LEMP(13/10/11):Considerar IVA Retenido en NCP
	cEspNF	  := SF2->F2_ESPECIE   //LEMP(13/10/11):Considerar IVA Retenido en NCP
	aImpostos := {}
	SD2->(DbSeek(cFilSE + (cAlias)->E5_NUMERO + (cAlias)->E5_PREFIXO + (cAlias)->E5_CLIFOR + (cAlias)->E5_LOJA))
	While !(SD2->(Eof())) .And. SD2->D2_FILIAL == cFilSE .And. SD2->D2_DOC == (cAlias)->E5_NUMERO .And. AllTrim(SD2->D2_SERIE) == AllTrim((cAlias)->E5_PREFIXO) .And. SD2->D2_CLIENTE == (cAlias)->E5_CLIFOR .And. SD2->D2_LOJA == (cAlias)->E5_LOJA
		SF4->(DbSeek(xFilial("SF4") + SD2->D2_TES))
		SFC->(DbSeek(xFilial("SFC") + SD2->D2_TES))
		aImpD1 := DefImposto(SD2->D2_TES)
		For nX := 1 To Len(aImpD1)
			If  Substr(aImpD1[nX,1],1,2) == "IV" .OR. Substr(aImpD1[nX,1],1,3) == "REF" .OR. Substr(aImpD1[nX,1],1,2) == "RI"   //LEMP(13/10/11):Considerar IVA Retenido en NCP
				cCampoBase:="SD2->D2_"+ aImpD1[nX][7]
				cCampoAliq:="SD2->D2_"+ aImpD1[nX][8]
				cCampoVal :="SD2->D2_"+ aImpD1[nX][2]
				nPos := Ascan(aImpostos,{|aimp| aimp[1] == aImpD1[nX,1] .And. aimp[2] == &cCampoAliq})    				
				If nPos == 0
					Aadd(aImpostos,{aImpD1[nX,1],&cCampoAliq,0,0})
					nPos := Len(aImpostos)
				Endif
				//aImpostos[nPos,2] += xMoeda(&cCampoVal,nMoeda,1,nDtDigit,MsDecimais(1),nTxMoeda)
				aImpostos[nPos,3] += xMoeda(&cCampoBase,nMoeda,1,nDtDigit,MsDecimais(1))//LEMP(13/10/11):Considerar IVA Retenido en NCP
				aImpostos[nPos,4] += xMoeda(&cCampoVal,nMoeda,1,nDtDigit,MsDecimais(1))
			Endif
		Next  
		nVlrBase += SD2->D2_TOTAL    //LEMP(13/10/11):Considerar IVA Retenido en NCP
		SD2->(DbSkip())
	Enddo
	nPos := Ascan(aDetPag,{|fat| fat[1] == (cAlias)->E5_CLIFOR .And. fat[2] == (cAlias)->E5_LOJA .And. fat[6] == cFilAnt})
	If nPos == 0
		SA2->(DbSeek(xFilial("SA2") + (cAlias)->E5_CLIFOR + (cAlias)->E5_LOJA))
		Aadd(aDetPag,{(cAlias)->E5_CLIFOR,(cAlias)->E5_LOJA,SA2->A2_CGC,SA2->A2_CURP,{},cFilAnt,{},SA2->A2_TIPOTER,SA2->A2_TPOPER}) //LEMP(THAKVY)
		nPos := Len(aDetPag)
	Endif
	/*nPosNF := Ascan(aDetPag[nPos,7],{|imp| imp[1] == (cAlias)->E5_NUMERO .And. imp[2] == (cAlias)->E5_PREFIXO})
	If nPosNF == 0
	  */
	  	Aadd(aDetPag[nPos,7],{(cAlias)->E5_NUMERO,(cAlias)->E5_PREFIXO,nDtDigit,0})  
		nPosNF := Len(aDetPag[nPos,7])
	//Endif
	For nX := 1 To Len(aImpostos)
		If  Substr(aImpostos[nX,1],1,3) != "REF" .AND. Substr(aImpostos[nX,1],1,2) != "RI"  //LEMP(13/10/11):Considerar IVA Retenido en NCP
			If (cAlias)->E5_TIPODOC == "ES"
				aDetPag[nPos,7,nPosNF,4] -= (aImpostos[nX,4] * nPorcTit) //LEMP(13/10/11):Considerar IVA Retenido en NCP  (aImpostos[nX,2] * nPorcTit)
			Else
				aDetPag[nPos,7,nPosNF,4] += (aImpostos[nX,4] * nPorcTit) //LEMP(13/10/11):Considerar IVA Retenido en NCP
			Endif 
		Else 	
			Aadd(aDetPag[nPos,5],{(cAlias)->E5_NUMERO,(cAlias)->E5_PREFIXO,nValTit,aImpostos[nX,3] * nPorcTit,nMoeda,nTxMoeda,"",nDtDigit,cEspNF,0,0,{aImpostos[nX]},nDtDigit})  
			nPosNF := Len(aDetPag[nPos,5])
		    aDetPag[nPos,5,nPosNF,10] -= aImpostos[nX,3] * nPorcTit
			aDetPag[nPos,5,nPosNF,11] -= aImpostos[nX,3] * nPorcTit                          
		Endif
	Next
	(cAlias)->(DbSkip())
Enddo
(cAlias)->(DbCloseArea())
#IFNDEF TOP
	If File(cArqTrab + GetDBExtension())
	   Ferase(cArqTrab + GetDBExtension())
	EndIf
#ENDIF 
Return()    



Static Function ObtMovVL(cOrdPago,cCliente,cLoja,cCheque,cTipo)
Local lEsDebDif := .F.         

Local nIndSE5 := Retordem("SE5","E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ") 
Local nTamPref:= TamSX3("E5_PREFIXO")[1]   
Local nTamNum := TamSX3("E5_NUMERO")[1]
Local nTamParc:= TamSX3("E5_PARCELA")[1]
Local cNumero := ""
//Local nTipoCH := PADR('CH',TamSX3("E5_TIPO")[1])
Local aAreaSE5   := SE5->( GetArea() )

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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ EsImporta³ Autor ³ Laura Medina          ³ Data ³ 15/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcion que valida si esta instalado el modulo de importa- ³±±  
±±³          ³ ciones y si la tabla ZI2-Pedimentos de registro existe.    ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ EsImporta()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ EsImporta                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Static Function EsImporta() 	
lImporta := .F.

ChkFile("ZI2")
If  FindFunction("Mexa001") .And. Select("ZI2")<>0 //Verificar si existe la funcion de Importacion en el RPO y la tabla ZI2
	lImporta := .T.
Endif

Return lImporta
                         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FactImpuest³ Autor ³ Laura Medina        ³ Data ³ 20/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcion para validar que sea una factura de impuestos:     ³±±  
±±³          ³ * Verificar que la factura contenga no. de pedimento       ³±±  
±±³          ³ * Verificar si ese no. de pedimento existe y si contiene el³±± 
±±³          ³   No. de factura y serie.                                  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FactImpuest()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FactImpuest                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Static Function FactImpuest(cFactura,cSerie,cProve,cLoja,cPedimento,cTESFacI,cPorcImpto,nPedimento,lEsExtPedim,cTESIMP)
Local aAreaSF1   := SE1->(GetArea())                                  
Local lEsFacImpto:= .F.          
Local cIM_PEDEXT := GETMV("IM_PEDEXT",,"")

Local aImpD1     := {}      
Local cCampoAliq := "" 
/*
nPedimento
1 = Solo verificar si contiene pedimento SD1
2 = Verificar si es una factura de impuestos de importacion (verificar que contenga pedimento SD1 y 
*/

SF1->(DbSetOrder(1)) 
SD1->(DbSetOrder(1))
ZI2->(DbSetOrder(1))

If  SF1->(DbSeek(xFilial("SF1")+cFactura+cSerie+cProve+cLoja))
	If  SD1->(DbSeek(xFilial("SD1")+cFactura+cSerie+cProve+cLoja))
		While !(SD1->(Eof())) .And. SD1->D1_FILIAL == xFilial("SD1") .And. SD1->D1_DOC == cFactura .And. AllTrim(SD1->D1_SERIE) == AllTrim(cSerie) .And. ;
								SD1->D1_FORNECE == cProve .And. Alltrim(SD1->D1_LOJA) == Alltrim(cLoja) 
			If  !Empty(SD1->D1_NUMPED) 
				cPedimento := SD1->D1_NUMPED  		
				If  nPedimento==1 .And. !Empty(cPedimento)   //La factura contiene pedimento
					lEsFacImpto := .T.
					Exit
				Endif
					
				If  ZI2->(DbSeek(xFilial("ZI2")+cPedimento))
					While !(ZI2->(Eof())) .And. ZI2->ZI2_FILIAL == xFilial("ZI2") .And. ZI2->ZI2_NUMPED == cPedimento
						If  ZI2->ZI2_FACIMP == cFactura .And. ZI2->ZI2_SERIMP == cSerie
							lEsFacImpto := .T.   
							//Validar solo si existe alguna clave de pedimento en el parametro IM_PEDEXT
							If  !Empty(cIM_PEDEXT)
								lEsExtPedim := Iif(Alltrim(ZI2->ZI2_CVEPED) $ cIM_PEDEXT,.T.,.F.)   
							Endif
							Exit
						Endif  
						ZI2->(DbSkip())	
				    Enddo
				    If  lEsFacImpto
				    	aImpD1     := DefImposto(SD1->D1_TES)  
				    	cTESIMP    := SD1->D1_TES
				    	If !Empty(aImpD1)
							cTESFacI   := aImpD1[1,1]     //TES PARA COLOCAR EN LA COLUMNA CORRECTA DE BASE DE IVA  
							cCampoAliq := "SD1->D1_"+ aImpD1[1][8] 
							cPorcImpto := &cCampoAliq  
						Endif
				    Endif   
				Endif			     
				Exit //Con el primer registro que contenga pedimento
			Endif  
		SD1->(DbSkip())	
        Enddo   
	Endif
Endif
SF1->(RestArea(aAreaSF1))
        
Return lEsFacImpto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ AgregaFact ³ Autor ³ Laura Medina        ³ Data ³ 21/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcion para agregar las facturas de importacion de las    ³±±  
±±³          ³ cuales se debe generar el DIOT.                            ³±±  
±±³          ³ Se debe eliminar la factura de impuestos.                  ³±± 
±±³          ³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AgregaFact()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FactImpuest                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Static Function AgregaFact(aTitulos,cPedimento)
Local nValTit  := 0
Local cAliasTmp:= CriaTrab(Nil,.F.)	 
Local cZI5Name := InitSqlName("ZI5")   
Local cQuery   := ""   
Local cValor   := 0     
Local nloop    := 0
 
cQuery := " Select ZI5_VALBRU,ZI5_MONED,ZI5_TASA,ZI5_FACT,ZI5_SERIE,ZI5_PROV,ZI5_TDA,ZI5_EMISIO,ZI5_NUMPED,ZI5_TIPO, ZI5_EXTFAC "
cQuery += " From "  + cZI5Name + " ZI5 "
cQuery += " WHERE "
cQuery += " ZI5_FILIAL = '" + xFilial("ZI5") + "' "
cQuery += " AND ZI5_NUMPED = '" + cPedimento + "'"    
cQuery += " AND ZI5_TIPO IN ('1','3') "                     
cQuery += " AND ZI5.D_E_L_E_T_=' '"   
cQuery += " ORDER BY ZI5_NUMPED, ZI5_TIPO"   
cQuery := ChangeQuery(cQuery)      
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T.)  
Count to nReg     

If nReg>0
	If  !Empty(aTitulos)
		aTitulos:={}
	Endif
Endif                     

(cAliastmp)->( dbGoTop() )
While (cAliasTmp)->(!EOF()) 
	lAgrupo := .F.
	If  (cAliasTmp)->ZI5_TIPO=='3'  //Es Gasto extranjero y se debe verificar si se agrupa en 1 sola factura    
		For nloop:=1 to len(aTitulos)
			If  Alltrim(aTitulos[nloop,3])==substr((cAliasTmp)->ZI5_FACT,1,len(Alltrim(aTitulos[nloop,3]))) //Acumular en 1 factura 
				nValTit := xMoeda((cAliasTmp)->ZI5_VALBRU,(cAliasTmp)->ZI5_MONED,1,ctod("//"),MsDecimais(1),POSICIONE("ZI2",1,XFILIAL("ZI2")+cPedimento,"ZI2_TC") ) // xMoeda((cAliasTmp)->ZI5_VALBRU,(cAliasTmp)->ZI5_MONED,1,ctod("//"),MsDecimais(1),(cAliasTmp)->ZI5_TASA)
				aTitulos[nloop,13] += nValTit
				lAgrupo := .T.
				Exit
			Endif
		Next nloop   
	Endif            
	If  !lAgrupo
		nValTit := xMoeda((cAliasTmp)->ZI5_VALBRU,(cAliasTmp)->ZI5_MONED,1,ctod("//"),MsDecimais(1),POSICIONE("ZI2",1,XFILIAL("ZI2")+cPedimento,"ZI2_TC"))
		aAdd(aTitulos,{0,"",(cAliasTmp)->ZI5_FACT,(cAliasTmp)->ZI5_SERIE,(cAliasTmp)->ZI5_PROV,(cAliasTmp)->ZI5_TDA,nValTit,1,"","",stod((cAliasTmp)->ZI5_EMISIO),"1",0,Iif(Alltrim((cAliasTmp)->ZI5_EXTFAC)=="EF",(cAliasTmp)->ZI5_VALBRU,0)})	
	Endif

	(cAliasTmp)->(dbSkip())
Enddo  

(cAliasTmp)->(dbCloseArea())

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ObtImpImp  ³ Autor ³ Laura Medina        ³ Data ³ 22/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcion para obtener y sumar los impuestos por producto de ³±±  
±±³          ³ la factura correspondiente.                                ³±±  
±±³          ³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ObtImpImp()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ObtImpImp                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Static Function ObtImpImp(cFactura,cSerie,cProve,cLoja,cPedimento)
Local cAliasTmp := CriaTrab(Nil,.F.)	 
Local cZI8Name  := InitSqlName("ZI8")   
Local cQuery    := ""   
Local cValor    := 0  
 
cQuery := " Select SUM(ZI8_IMPPAG) IMPVALOR" 
cQuery += " From "  + cZI8Name + " ZI8 "
cQuery += " WHERE "
cQuery += " ZI8_FILIAL = '" + xFilial("ZI8") + "' "
cQuery += " AND ZI8_NUMPED = '" + cPedimento + "'"     
cQuery += " AND ZI8_FACT = '" + cFactura + "'"     
cQuery += " AND ZI8_SERIE = '" + cSerie + "'"     
cQuery += " AND ZI8_PROV = '" + cProve + "'"            
cQuery += " AND ZI8_TDA = '" + cLoja + "'"                       
cQuery += " AND ZI8.D_E_L_E_T_=' '"   
cQuery += " GROUP BY ZI8_FILIAL, ZI8_NUMPED, ZI8_FACT, ZI8_SERIE, ZI8_PROV, ZI8_TDA " 
cQuery += " ORDER BY ZI8_FILIAL, ZI8_NUMPED, ZI8_FACT, ZI8_SERIE, ZI8_PROV, ZI8_TDA "   
cQuery := ChangeQuery(cQuery)      
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T.)  
Count to nReg     
	
(cAliasTmp)->(dbgotop())
ProcRegua(nReg)        

	If  (cAliasTmp)->(!EOF())
		cValor := (cAliasTmp)->IMPVALOR
	Endif
	(cAliasTmp)->( dbCloseArea()) 	 
	
Return cValor     
      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ObtIncrem  ³ Autor ³ Laura Medina        ³ Data ³ 22/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcion para obtener los incrementables de la factura co-  ³±±  
±±³          ³ rrespondiente (ZI9 - Costo de Prod x pedimento).           ³±±  
±±³          ³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ObtIncrem()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ObtIncrem                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Static Function ObtIncrem(cFactura,cSerie,cProve,cLoja,cPedimento)
Local cAliasTmp := CriaTrab(Nil,.F.)	 
Local cZI9Name  := InitSqlName("ZI9")   
Local cQuery    := ""   
Local cValor    := 0  
 

cQuery := " Select SUM(ZI9_INCREM) IMPVALOR" 
cQuery += " From "  + cZI9Name + " ZI9 "
cQuery += " WHERE "
cQuery += " ZI9_FILIAL = '" + xFilial("ZI9") + "' "
cQuery += " AND ZI9_NUMPED = '" + cPedimento + "'"     
cQuery += " AND ZI9_FACT = '" + cFactura + "'"     
cQuery += " AND ZI9_SERIE = '" + cSerie + "'"     
cQuery += " AND ZI9_PROV = '" + cProve + "'"            
cQuery += " AND ZI9_TDA = '" + cLoja + "'"                       
cQuery += " AND ZI9.D_E_L_E_T_=' '"   
cQuery += " GROUP BY ZI9_FILIAL, ZI9_NUMPED, ZI9_FACT, ZI9_SERIE, ZI9_PROV, ZI9_TDA " 
cQuery += " ORDER BY ZI9_FILIAL, ZI9_NUMPED, ZI9_FACT, ZI9_SERIE, ZI9_PROV, ZI9_TDA "   
cQuery := ChangeQuery(cQuery)      
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T.)  
Count to nReg     
	
(cAliasTmp)->(dbgotop())
ProcRegua(nReg)        

	If  (cAliasTmp)->(!EOF())
		cValor := (cAliasTmp)->IMPVALOR
	Endif
	(cAliasTmp)->( dbCloseArea()) 	 
	
Return cValor     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ NoGenFact  ³ Autor ³ Laura Medina        ³ Data ³ 26/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcion para validar si los pagos son de facturas de impor-³±±  
±±³          ³ tación, y si es así se deben eliminar para no ser conside- ³±±  
±±³          ³ radas en el calculo del DIOT.                              ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ NoGenFact()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ NoGenFact                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Static Function NoGenFact(aTitulos,cPedimento)
Local lNoGenFact := .F.

DBSELECTAREA("ZI5")
ZI5->(DbSetOrder(Retordem("ZI5","ZI5_FILIAL+ZI5_NUMPED+ZI5_FACT+ZI5_SERIE+ZI5_PROV+ZI5_TDA")))

If  ZI5->(DbSeek(xFilial("ZI5")+cPedimento+aTitulos[1,3]+aTitulos[1,4]+aTitulos[1,5]+aTitulos[1,6])) 
	While !(ZI5->(Eof())) .And. ZI5->ZI5_FILIAL == xFilial("ZI5") .And. ZI5->ZI5_NUMPED == cPedimento .And. ZI5->ZI5_FACT == aTitulos[1,3] .And. ;
			ZI5->ZI5_SERIE == aTitulos[1,4] .And. ZI5->ZI5_PROV == aTitulos[1,5] .And. ZI5->ZI5_TDA == aTitulos[1,6]
		If  ZI5->ZI5_TIPO $ "1|3"   //Solo facturas tipo Mercancia o Gastos extranjeros
			lNoGenFact := .T.
			Exit
		Endif  
	ZI5->(DbSkip())	
    Enddo   
Endif    
        
Return lNoGenFact


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ExistZI5   ³ Autor ³ Laura Medina        ³ Data ³23/05/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcion para validar si estos documento tambien deben ser  ³±±  
±±³          ³ eliminados, si no continen valor de pedimento en D1_NUMPED ³±±  
±±³          ³ y si su proveedor es tipo tercero igual a 05 - Extranjero. ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExistZI5()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ExistZI5                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Static Function ExistZI5(cFactura,cSerie,cProve,cLoja)
Local lExisZI5   := .F. 
Local lExisPedim := .F.    

SF1->(DbSetOrder(1)) 
SD1->(DbSetOrder(1))
ZI5->(DbSetOrder(Retordem("ZI5","ZI5_FILIAL+ZI5_FACT+ZI5_SERIE+ZI5_PROV+ZI5_TDA")))

If  SF1->(DbSeek(xFilial("SF1")+cFactura+cSerie+cProve+cLoja))
	If  SD1->(DbSeek(xFilial("SD1")+cFactura+cSerie+cProve+cLoja))
		While !(SD1->(Eof())) .And. SD1->D1_FILIAL == xFilial("SD1") .And. SD1->D1_DOC == cFactura .And. AllTrim(SD1->D1_SERIE) == AllTrim(cSerie) .And. ;
								SD1->D1_FORNECE == cProve .And. Alltrim(SD1->D1_LOJA) == Alltrim(cLoja) 
			If  !Empty(SD1->D1_NUMPED) 
				lExisPedim := .T.
				Exit //Con el primer registro que contenga pedimento no aplica excepcion
			Endif  
		SD1->(DbSkip())	
        Enddo   
	Endif
Endif

/*
SA2->(DbSetOrder(1))
If  !lExisPedim //Si contiene pedimento, no entra en la excepcion
	SA2->(DbSetOrder(Retordem("SA2","A2_FILIAL+A2_COD+A2_LOJA")))
	If  SA2->(DbSeek(xFilial("SA2")+cProve+cLoja)) 
			If  SA2->A2_TIPOTER $ "05"   //Solo proveedores extranjeros
				lEsTipoTer := .T.
			Endif
	Endif       
Endif */


If  !lExisPedim //Si NO contiene pedimento entra en la excepcion
	If  ZI5->(DbSeek(xFilial("ZI5")+cFactura+cSerie+cProve+cLoja)) 
		While !(ZI5->(Eof())) .And. ZI5->ZI5_FILIAL == xFilial("ZI5") .And. ZI5->ZI5_FACT == cFactura .And. ;
				ZI5->ZI5_SERIE == cSerie .And. ZI5->ZI5_PROV == cProve .And. ZI5->ZI5_TDA == cLoja
				lExisZI5 := .T.
				Exit
		ZI5->(DbSkip())	
	    Enddo   
	Endif  
Endif  

Return lExisZI5      


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ AgregaEFact³ Autor ³ Laura Medina        ³ Data ³ 23/04/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcion para agregar las facturas de importacion de las    ³±±  
±±³          ³ cuales se debe generar el DIOT. Estas facturas se toman de ³±±  
±±³          ³ la tabla ZI9 - Costo de producto x pedimento (solo cuando  ³±± 
±±³          ³ es Extraccion por pedimento).                              ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AgregaEFact()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FactImpuest                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Static Function AgregaEFact(aTitulos,cPedimento,dFechaMV)
Local nValTit  := 0
Local cAliasTmp:= CriaTrab(Nil,.F.)	 
Local cZI9Name := InitSqlName("ZI9")   
Local cQuery   := ""   
Local cValor   := 0     
Local nloop    := 0
Local dFechaNF := ctod("//")    //LEMP(24/04/12): Importaciones 
                     
SF1->(DbSetOrder(1)) 

cQuery := " Select ZI9_FILIAL, ZI9_NUMPED, ZI9_FACT, ZI9_SERIE, ZI9_PROV, ZI9_TDA ,SUM(ZI9_CIF) ZI9_CIF "
cQuery += " From "  + cZI9Name + " ZI9 "
cQuery += " WHERE "
cQuery += " ZI9_FILIAL = '" + xFilial("ZI9") + "' "
cQuery += " AND ZI9_NUMPED = '" + cPedimento + "'"                        
cQuery += " AND ZI9.D_E_L_E_T_=' '"   
cQuery += " GROUP BY ZI9_FILIAL, ZI9_NUMPED, ZI9_FACT, ZI9_SERIE, ZI9_PROV, ZI9_TDA " 
cQuery += " ORDER BY ZI9_FILIAL, ZI9_NUMPED, ZI9_FACT, ZI9_SERIE, ZI9_PROV, ZI9_TDA "    
cQuery := ChangeQuery(cQuery)     
  
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T.)  
Count to nReg     

If nReg>0
	If  !Empty(aTitulos) 
		dFechaMV := aTitulos[1,11]
		aTitulos:={}
	Endif
Endif                     

(cAliastmp)->( dbGoTop() )
While (cAliasTmp)->(!EOF())       
		If  SF1->(DbSeek(xFilial("SF1")+(cAliasTmp)->ZI9_FACT+(cAliasTmp)->ZI9_SERIE+(cAliasTmp)->ZI9_PROV+(cAliasTmp)->ZI9_TDA))
        	dFechaNF:= SF1->F1_EMISSAO
  		Endif
		aAdd(aTitulos,{0,"",(cAliasTmp)->ZI9_FACT,(cAliasTmp)->ZI9_SERIE,(cAliasTmp)->ZI9_PROV,(cAliasTmp)->ZI9_TDA,(cAliasTmp)->ZI9_CIF,1,"","",dFechaNF,"1",0,0})	
(cAliasTmp)->(dbSkip())
Enddo  
(cAliasTmp)->(DBCLOSEAREA())


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ AgrupaPagos³ Autor ³ A. Rodriguez        ³ Data ³ 06/11/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Importaciones: Verifica si es agrupación de pagos para     ³±±
±±³          ³ sumarizar facturas agrupadas. Solo si es tipo nacional.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AgrupaPagos()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ RetPagFil()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AgrupaPagos(aTitulos,nTit)
Local aArea := GetArea()
Local aAreaSE2 := SE2->(GetArea())
Local cFilSE5 := xFilial("SE5")
Local cFilSE2 := xFilial("SE2")
Local cFilZI5 := xFilial("ZI5")
Local cQuery := ""
Local cAlias := ""
Local cPedimento := ""
Local nMoeda := 0
Local nValTit := 0
Local lAgrupa := .F.

SE2->( dbSetOrder( RetOrdem( "SE2" , "E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO" ) ) )
If SE2->(DbSeek( xFilial("SE2")+aTitulos[nTit,5]+aTitulos[nTit,6]+aTitulos[nTit,4]+aTitulos[nTit,3] , .T. ))
	cPedimento := SE2->E2_NUMPED
	If !Empty(cPedimento)
		cQuery := "select E5_DATA,E5_TIPO,E5_TIPODOC,E5_VALOR,E5_MOEDA,E5_VLMOED2,E5_ORDREC,E5_MOTBX,E5_DTDISPO,E5_NUMERO,E5_PREFIXO,E5_PARCELA,E5_FORNECE,E5_CLIENTE,E5_LOJA,E5_CLIFOR,E5_BANCO,E5_AGENCIA,E5_CONTA,E5_TXMOEDA, E5_DOCUMEN, SE5.R_E_C_N_O_  "
		cQuery += " from " + RetSqlName("SE5") + " SE5, " + RetSqlName("SE2") + " SE2," + RetSqlName("ZI5") + " ZI5"
		cQuery += " where"
		cQuery += " SE5.D_E_L_E_T_=''"
		cQuery += " and E5_FILIAL = '" + cFilSE5 + "'"
		cQuery += " and E5_MOTBX = 'FAT'"
		cQuery += " and E5_SITUACA <> 'C'" 
		cQuery += " and (((E5_TIPODOC in ('VL','BA','CP')) and E5_RECPAG = 'P')"
		cQuery += "  or  (E5_TIPODOC='ES' and E5_RECPAG='R'))"
		cQuery += " and SE2.D_E_L_E_T_=''"
		cQuery += " and E2_FILIAL = '" + cFilSE2 + "'"
		cQuery += " and E2_FATPREF = '" + aTitulos[nTit,4] + "'"
		cQuery += " and E2_FATURA = '" + aTitulos[nTit,3] + "'"
		cQuery += " and E2_FATFOR = '" + aTitulos[nTit,5] + "'"
		cQuery += " and E2_FATLOJ = '" + aTitulos[nTit,6] + "'"
		cQuery += " and ZI5.D_E_L_E_T_=''"
		cQuery += " and ZI5_FILIAL = '" + cFilZI5 + "'"
		cQuery += " and ZI5_NUMPED = '" + cPedimento + "'"
		cQuery += " and ZI5_TIPO = '2'"
		cQuery += " and E5_PREFIXO = E2_PREFIXO"
		cQuery += " and E5_NUMERO = E2_NUM"
		cQuery += " and E5_CLIFOR = E2_FORNECE"
		cQuery += " and E5_LOJA = E2_LOJA"
		cQuery += " and E5_PREFIXO = ZI5_SERIE"
		cQuery += " and E5_NUMERO = ZI5_FACT"
		cQuery += " and E5_CLIFOR = ZI5_PROV"
		cQuery += " and E5_LOJA = ZI5_TDA"
		cQuery := ChangeQuery(cQuery)

		cAlias := GetNextAlias()
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
		TCSetField(cAlias,"E5_DATA","D",8,0)
		TCSetField(cAlias,"E5_DTDISPO","D",8,0)

		dbSelectArea(cAlias)
		(cAlias)->(DbGotop())
		While !((cAlias)->(Eof()))
			nMoeda := If( Empty((cAlias)->E5_MOEDA) , 1, Val((cAlias)->E5_MOEDA) )
			nValTit := xMoeda((cAlias)->E5_VALOR,nMoeda,1,(cAlias)->E5_DATA,MsDecimais(1))
			If AllTrim((cAlias)->E5_TIPODOC) == "ES"
				nValTit := -nValTit
			Endif
			aAdd(aTitulos,{0,"",(cAlias)->E5_NUMERO,(cAlias)->E5_PREFIXO,(cAlias)->E5_FORNECE,(cAlias)->E5_LOJA,nValTit,1,(cAlias)->E5_TIPO,"",(cAlias)->E5_DATA,""})
			lAgrupa := .T.
			(cAlias)->(DbSkip())
		Enddo

		(cAlias)->(dbCloseArea())
	Endif
Endif

If lAgrupa
	aDel(aTitulos, nTit)
	aSize(aTitulos, Len(aTitulos)-1)
Endif

SE2->(RestArea( aAreaSE2 ))
RestArea( aArea )

Return lAgrupa
