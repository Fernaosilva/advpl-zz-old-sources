// …ÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕÕª
// ∫ Versao ∫ 012    ∫
// »ÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕÕº

#include "fileio.ch"
#include "protheus.ch"
#include "OFINJD21.ch"  

/*
<?xml version="1.0" encoding="UTF-8"?> <-- A trailing Line Feed (Hex 0d)is required on this line
<SOAP:Envelope xmlns:SOAP="urn:schemas-xmlsoap-org:soap.v1">
	<SOAP:Body>
		<m:RetrieveEquipment xmlns:m="DBS-INPUT">
			<INPUT> 1 <INPUT> per dealer account 
				<REQUP> 1 <REQUP> per piece of equipment 
					<RDETL> 1 <RDETL> per line item detail for the equipment 
					</RDETL> 
					<RAGGR> 0 or 1 <RAGGR> per piece of aggregated equipment 
					</RAGGR> 
				</REQUP> 
			</INPUT>
			<INPUT> 1 <INPUT> per dealer account 
				<REQUP> 1 <REQUP> per piece of equipment 
					<RDETL> 1 <RDETL> per line item detail for the equipment 
					</RDETL>
					<RAGGR> 0 or 1 <RAGGR> per piece of aggregated equipment 
					</RAGGR> 
				</REQUP> 
			</INPUT>
		</m:RetrieveEquipment>
	</SOAP:Body>
</SOAP:Envelope>


aXMLInput := ;
{ ;
  { "1" } , ;
  { "2" } ;
}
aXMLRequp := ;
{ ;
  { ;
    { "1.1.1","1.1.2","1.1.3","1.1.4","1.1.5","1.1.6","1.1.7","1.1.8","1.1.9","1.1.10","1.1.11","1.1.12","1.1.13","1.1.14","1.1.15","1.1.16","1.1.17","1.1.18","1.1.19","1.1.20","1.1.21","1.1.22","1.1.23","1.1.24","1.1.25","1.1.26","1.1.27","1.1.28","1.1.29","1.1.30","1.1.31","1.1.32","1.1.33","1.1.34","1.1.35","1.1.36","1.1.37"},;
    { "1.2.1","1.2.2","1.2.3","1.2.4","1.2.5","1.2.6","1.2.7","1.2.8","1.2.9","1.2.10","1.2.11","1.2.12","1.2.13","1.2.14","1.2.15","1.2.16","1.2.17","1.2.18","1.2.19","1.2.20","1.2.21","1.2.22","1.2.23","1.2.24","1.2.25","1.2.26","1.2.27","1.2.28","1.2.29","1.2.30","1.2.31","1.2.32","1.2.33","1.2.34","1.2.35","1.2.36","1.2.37"} ; 
  } ,; 
  { ;
    { "2.1.1","2.1.2","2.1.3","2.1.4","2.1.5","2.1.6","2.1.7","2.1.8","2.1.9","2.1.10","2.1.11","2.1.12","2.1.13","2.1.14","2.1.15","2.1.16","2.1.17","2.1.18","2.1.19","2.1.20","2.1.21","2.1.22","2.1.23","2.1.24","2.1.25","2.1.26","2.1.27","2.1.28","2.1.29","2.1.30","2.1.31","2.1.32","2.1.33","2.1.34","2.1.35","2.1.36","2.1.37"},;
    { "2.2.1","2.2.2","2.2.3","2.2.4","2.2.5","2.2.6","2.2.7","2.2.8","2.2.9","2.2.10","2.2.11","2.2.12","2.2.13","2.2.14","2.2.15","2.2.16","2.2.17","2.2.18","2.2.19","2.2.20","2.2.21","2.2.22","2.2.23","2.2.24","2.2.25","2.2.26","2.2.27","2.2.28","2.2.29","2.2.30","2.2.31","2.2.32","2.2.33","2.2.34","2.2.35","2.2.36","2.2.37"} ; 
  } ;
}
aXMLRdetl := ;
{ ;
  { ;
    { ;
      {"1.1.1.1.1","1.1.1.1.2","1.1.1.1.3","1.1.1.1.4","1.1.1.1.5","1.1.1.1.6"}, ;
  	  {"1.1.1.2.1","1.1.1.2.2","1.1.1.2.3","1.1.1.2.4","1.1.1.2.5","1.1.1.2.6"} ;
    }, ;
    {  ;
      {"1.2.1.1.1","1.2.1.1.2","1.2.1.1.3","1.2.1.1.4","1.2.1.1.5","1.2.1.1.6"}, ;
  	  {"1.2.1.2.1","1.2.1.2.2","1.2.1.2.3","1.2.1.2.4","1.2.1.2.5","1.2.1.2.6"} ;
    };
  } ,;
  { ;
    { ;
      {"2.1.1.1.1","2.1.1.1.2","2.1.1.1.3","2.1.1.1.4","2.1.1.1.5","2.1.1.1.6"}, ;
  	  {"2.1.1.2.1","2.1.1.2.2","2.1.1.2.3","2.1.1.2.4","2.1.1.2.5","2.1.1.2.6"} ;
    }, ;
    { ;
      {"2.2.1.1.1","2.2.1.1.2","2.2.1.1.3","2.2.1.1.4","2.2.1.1.5","2.2.1.1.6"}, ;
  	  {"2.2.1.2.1","2.2.1.2.2","2.2.1.2.3","2.2.1.2.4","2.2.1.2.5","2.2.1.2.6"} ;
    } ;
  } ;
}
aXMLRaggr := ;
{ ;
  { ;
    { ;
      {"1.1.1.1.1"}, ;
  	  {"1.1.1.2.1"} ;
    }, ;
    {  ;
      {"1.2.1.1.1"}, ;
  	  {"1.2.1.2.1"} ;
    };
  } ,;
  { ;
    { ;
      {"2.1.1.1.1"}, ;
  	  {"2.1.1.2.1"} ;
    }, ;
    { ;
      {"2.2.1.1.1"}, ;
  	  {"2.2.1.2.1"} ;
    } ;
  } ;
}
*/


#DEFINE INPUT_EQPOWNER 1

#DEFINE REQUP_STKNUM 1
#DEFINE REQUP_BAIND 2
#DEFINE REQUP_NUIND 3
#DEFINE REQUP_STORDLR 4
#DEFINE REQUP_STORCITY 5
#DEFINE REQUP_STORSTATE 6
#DEFINE REQUP_INVST 7
#DEFINE REQUP_YRMF 8
#DEFINE REQUP_MAKE 9
#DEFINE REQUP_MAKEDESC 10
#DEFINE REQUP_MODEL 11
#DEFINE REQUP_CAT 12
#DEFINE REQUP_CATDESC 13
#DEFINE REQUP_MACHDESC 14
#DEFINE REQUP_PIN 15
#DEFINE REQUP_METER 16
#DEFINE REQUP_METERUOM 17
#DEFINE REQUP_ATTQTY 18
#DEFINE REQUP_TCOST 19
#DEFINE REQUP_LIST 20
#DEFINE REQUP_DLC 21
#DEFINE REQUP_SALEPRC 22
#DEFINE REQUP_SALEDT 23
#DEFINE REQUP_EQPCOND 24
#DEFINE REQUP_SCOST 25
#DEFINE REQUP_EQPNOTE 26
#DEFINE REQUP_OVERALLOWANCE 27
#DEFINE REQUP_NETSALEPRICE 28
#DEFINE REQUP_MDP 29
#DEFINE REQUP_EQUIPCOST 30
#DEFINE REQUP_ADDLCOST 31
#DEFINE REQUP_ORDNUM 32
#DEFINE REQUP_SURCHG 33
#DEFINE REQUP_INVAMT 34
#DEFINE REQUP_SURCHGAMT 35
#DEFINE REQUP_SALESBOOKVAL 36
#DEFINE REQUP_BESTSELLPRICE 37

#DEFINE RDETL_LINECODE 1
#DEFINE RDETL_LINETYPE 2
#DEFINE RDETL_LINEDESC 3
#DEFINE RDETL_LINEQTY 4
#DEFINE RDETL_LINELIST 5
#DEFINE RDETL_LINECOST 6

#DEFINE RAGGR_STKNUM 1

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|FunáÑo    | OFINJD21   | Autor |  Luis Delorme         | Data | 23/07/13 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|DescriáÑo | ExportaÁ„o do arquivo JDQUOTE                                |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function OFINJD21(_nMes, _nAno)

Local	cCat_Tip 	:= ""
Local	cDes_Cat_Tip:= ""

Private aINPUT 
Private aREQUP 
Private aRAGGR 
Private aRDETL 
Private cInvStatus := "I"
Private cPerg := "ONJD21"
Private aSay := {}
Private aButton := {}
Private cTitulo := "OFINJD21"

aINPUT := array(1)
aREQUP := array(37)
aRAGGR := array(1)
aRDETL := array(6)

aINPUT[INPUT_EQPOWNER] := "EQPOWNER" 

aREQUP[REQUP_STKNUM] := "STKNUM"
aREQUP[REQUP_BAIND] := "BAIND"
aREQUP[REQUP_NUIND] := "NUIND"
aREQUP[REQUP_STORDLR] := "STORDLR"
aREQUP[REQUP_STORCITY] := "STORCITY"
aREQUP[REQUP_STORSTATE] := "STORSTATE"
aREQUP[REQUP_INVST] := "INVST"
aREQUP[REQUP_YRMF] := "YRMF"
aREQUP[REQUP_MAKE] := "MAKE"
aREQUP[REQUP_MAKEDESC] := "MAKEDESC"
aREQUP[REQUP_MODEL] := "MODEL"
aREQUP[REQUP_CAT] := "CAT"
aREQUP[REQUP_CATDESC] := "CATDESC"
aREQUP[REQUP_MACHDESC] := "MACHDESC"
aREQUP[REQUP_PIN] := "PIN"
aREQUP[REQUP_METER] := "METER"
aREQUP[REQUP_METERUOM] := "METERUOM"
aREQUP[REQUP_ATTQTY] := "ATTQTY"
aREQUP[REQUP_TCOST] := "TCOST"
aREQUP[REQUP_LIST] := "LIST"
aREQUP[REQUP_DLC] := "DLC"
aREQUP[REQUP_SALEPRC] := "SALEPRC"
aREQUP[REQUP_SALEDT] := "SALEDT"
aREQUP[REQUP_EQPCOND] := "EQPCOND"
aREQUP[REQUP_SCOST] := "SCOST"
aREQUP[REQUP_EQPNOTE] := "EQPNOTE"
aREQUP[REQUP_OVERALLOWANCE] := "OVERALLOWANCE"
aREQUP[REQUP_NETSALEPRICE] := "NETSALEPRICE"
aREQUP[REQUP_MDP] := "MDP"
aREQUP[REQUP_EQUIPCOST] := "EQUIPCOST"
aREQUP[REQUP_ADDLCOST] := "ADDLCOST"
aREQUP[REQUP_ORDNUM] := "ORDNUM"
aREQUP[REQUP_SURCHG] := "SURCHG"
aREQUP[REQUP_INVAMT] := "INVAMT"
aREQUP[REQUP_SURCHGAMT] := "SURCHGAMT"
aREQUP[REQUP_SALESBOOKVAL] := "SALESBOOKVAL"
aREQUP[REQUP_BESTSELLPRICE] := "BESTSELLPRICE"

aRDETL[RDETL_LINECODE] := "LINECODE"
aRDETL[RDETL_LINETYPE] := "LINETYPE"
aRDETL[RDETL_LINEDESC] := "LINEDESC"
aRDETL[RDETL_LINEQTY] := "LINEQTY"
aRDETL[RDETL_LINELIST] := "LINELIST"
aRDETL[RDETL_LINECOST] := "LINECOST"

aRAGGR[RAGGR_STKNUM] := "STKNUM"

CriaSX1()

aAdd( aSay, STR0001 )
aAdd( aSay, STR0002 )
aAdd( aSay, STR0003 )
//
nOpc := 0
aAdd( aButton, { 5, .T., {|| Pergunte(cPerg,.T. )    }} )
aAdd( aButton, { 1, .T., {|| nOpc := 1, FechaBatch() }} )
aAdd( aButton, { 2, .T., {|| FechaBatch()            }} )
//
FormBatch( cTitulo, aSay, aButton )
//
If nOpc <> 1
	Return
endif
//
Pergunte(cPerg,.f.) 
//
RptStatus( {|lEnd| ExportArq()}, STR0004,STR0005)
//
return

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|FunÁ„o    | ExportArq  | Autor | Luis Delorme          | Data | 17/07/14 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|DescriÁ„o | Exporta arquivo                                              |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function ExportArq()

Local nCntFor1, nCntFor2, nCntFor3, nCntTag
Local cQryAlCus := "SQLSB1"
Local lVV1_DESVEI := ( VV1->(FieldPos("VV1_DESVEI")) > 0 )
Local lVV1_OBSVEI := ( VV1->(FieldPos("VV1_OBSVEI")) > 0 ) // Campo MEMO

Private cGruVei := PadR(AllTrim(GetMv("MV_GRUVEI")),TamSx3("B1_GRUPO")[1]," ") // Grupo do Veiculo


aFilis := {}
VE4->(DBSetOrder(1))
DBSelectArea("SX6")
DBSetOrder(1)
DBGoTop()
while !eof()
	if Alltrim(SX6->X6_VAR) == "MV_MIL0005"
		VE4->(DBSeek(SX6->X6_FIL))
		aAdd(aFilis,{SX6->X6_FIL, SX6->X6_CONTEUD,VE4->VE4_AGESIS})
	endif
	DBSkip()
enddo

aSort(aFilis,,,{|x,y| x[2] < y[2] } )

aXMLInput := {}
aXMLRequp := {}
aXMLRdetl := {}
aXMLRaggr := {}

for nCntFor1 := 1 to Len(aFilis)
	aAdd(aXMLInput, {Alltrim(aFilis[nCntFor1,2])})
	aAdd(aXMLRequp, {})
	aAdd(aXMLRdetl, {})
	aAdd(aXMLRaggr, {})
next

// LEVANTAMENTO DAS INFORMA«’ES
cQryAl001 := GetNextAlias()
cQuery := "SELECT VV1.R_E_C_N_O_ VV1RECNO, VV1_CHAINT, VV1_CODMAR, VV1_MODVEI, VV1_SEGMOD, VV1_CORVEI, VV1_FILENT, VV1_CHASSI, VV1.VV1_LOCPAD,"
If lVV1_DESVEI
	cQuery += " VV1_DESVEI,"
EndIf
cQuery += " VV1_SITVEI, VV1_ESTVEI, VV1_FABMOD, VV2_MODFAB, VE1_MAREDI, VV2_MODEDI, VE1_DESMAR, VV2_DESMOD, VVB_CATVEI, VVB_DESCRI,"
cQuery += " VV8_TIPVEI, VV8_DESCRI, VV2_CATVEI, VV2_TIPVEI, VQ0_NUMPED"
cQuery += " FROM " + RetSqlName("VV1") + " VV1 "
cQuery += " JOIN " + RetSqlName("VV2")+" VV2 ON (VV2.VV2_FILIAL='"+xFilial("VV2")+"' AND VV2.VV2_CODMAR=VV1.VV1_CODMAR AND VV2.VV2_MODVEI=VV1.VV1_MODVEI AND VV2.D_E_L_E_T_=' ' ) "
cQuery += " JOIN " + RetSqlName("VVB")+" VVB ON (VVB.VVB_FILIAL='"+xFilial("VVB")+"' AND VV2.VV2_CATVEI=VVB.VVB_CATVEI AND VVB.D_E_L_E_T_=' ') "
cQuery += " JOIN " + RetSqlName("VV8")+" VV8 ON (VV8.VV8_FILIAL='"+xFilial("VV8")+"' AND VV2.VV2_TIPVEI=VV8.VV8_TIPVEI AND VV8.D_E_L_E_T_=' ') "
cQuery += " JOIN " + RetSqlName("VE1")+" VE1 ON (VE1.VE1_FILIAL='"+xFilial("VE1")+"' AND VV2.VV2_CODMAR=VE1.VE1_CODMAR AND VE1.D_E_L_E_T_=' ') "
cQuery += " LEFT JOIN " + RetSqlName("VQ0")+" VQ0 ON (VQ0.VQ0_FILIAL='"+xFilial("VQ0")+"' AND VQ0.VQ0_CHAINT=VV1.VV1_CHAINT AND VQ0.D_E_L_E_T_=' ') "
cQuery += " WHERE VV1.VV1_FILIAL ='" + xFilial("VV1") + "' AND " 
if VV1->(FieldPos("VV1_TRANSM")) > 0 
	cQuery += " VV1.VV1_TRANSM <> '1'  AND "
endif
cQuery += " VV1.D_E_L_E_T_=' '"
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQryAl001, .F., .T. )

aVV1RecNo := {}

while !((cQryAl001)->(eof()))

	If Mv_Par06 == 1	// Utiliza Categoria do Veiculos
		if !( (cQryAl001)->(VV2_CATVEI) $ MV_PAR04 .or. (cQryAl001)->(VV2_CATVEI) $ MV_PAR05 ) .or. Empty((cQryAl001)->(VV2_CATVEI))
			(cQryAl001)->(dbSkip())
			loop
		endif
	Else// Utiliza Tipo de Veiculo
		if !( (cQryAl001)->(VV2_TIPVEI) $ MV_PAR04 .or. (cQryAl001)->(VV2_TIPVEI) $ MV_PAR05 ) .or. Empty((cQryAl001)->(VV2_TIPVEI))
			(cQryAl001)->(dbSkip())
			loop
		endif
	Endif 
 	if !(cQryAl001)->(VV1_CODMAR) $ MV_PAR03
		(cQryAl001)->(dbSkip())
		loop
	endif

	nPosFilis := aScan(aFilis,{|x| Alltrim(x[1]) == Alltrim( (cQryAl001)->(VV1_FILENT) ) } )
	if nPosFilis > 0
	
		aInfoMov := {}
		If !Empty((cQryAl001)->(VV1_CHASSI))
			aInfoMov := FM_VEIUMOV((cQryAl001)->(VV1_CHASSI))
		EndIf
		
		If ( cQryAl001 )->( VV1_SITVEI ) <> "8" // Pedido
			if Len(aInfoMov) == 0 .or. Empty((cQryAl001)->(VV1_CHASSI))
				( cQryAl001 )->( DBSkip())
				loop
			endif
		EndIf

		aAdd(aVV1RecNo, (cQryAl001)->(VV1RECNO))
        VV1->(DbGoTo((cQryAl001)->(VV1RECNO))) // Posicionar no VV1 devido ao campo MEMO
        
		nValVda := 0
		cInvStatus := "I"
		if ( cQryAl001 )->( VV1_SITVEI ) == "0"
			cInvStatus := "I"
		elseif ( cQryAl001 )->( VV1_SITVEI ) == "1"
			cInvStatus := "V"
			//
			DBSelectArea("VVA")
			DBSetOrder(1)
			if DBSeek(aInfoMov[2]+aInfoMov[3]+(cQryAl001)->(VV1_CHASSI))
				nValVda := VVA->VVA_VALMOV
			endif
		elseif ( cQryAl001 )->( VV1_SITVEI ) == "2" .or. ( cQryAl001 )->( VV1_SITVEI ) == "5" .or. ( cQryAl001 )->( VV1_SITVEI ) == "7" .or. ( cQryAl001 )->( VV1_SITVEI ) == "8"
			cInvStatus := "H"
		elseif ( cQryAl001 )->( VV1_SITVEI ) == "3" .or. ( cQryAl001 )->( VV1_SITVEI ) == "4" 
			cInvStatus := "L"
		elseif ( cQryAl001 )->( VV1_SITVEI ) == "6"
			cInvStatus := "O"		
		endif

		nValorVda := FGX_VLRSUGV( (cQryAl001)->(VV1_CHAINT) , (cQryAl001)->(VV1_CODMAR) , (cQryAl001)->(VV1_MODVEI) , (cQryAl001)->(VV1_SEGMOD) , (cQryAl001)->(VV1_CORVEI) , .t. )			

		nValorCus := 0
		If len(aInfoMov) > 0
			cQuery := "SELECT SB2.B2_CM1 "
			cQuery += "FROM "+RetSqlName("SB1")+" SB1 INNER JOIN "+RetSqlName("SB2")+" SB2 ON ( SB2.B2_FILIAL= '"+ aInfoMov[2] +"' AND SB2.B2_COD=SB1.B1_COD AND SB2.B2_LOCAL = '"+(cQryAl001)->(VV1_LOCPAD)+"' ) "
			cQuery += "WHERE SB1.B1_FILIAL = '"+xFilial("SB1")+"' AND SB1.B1_GRUPO='"+cGruVei+"' AND SB1.B1_CODITE = '"+(cQryAl001)->(VV1_CHAINT)+"' "
			cQuery += "AND SB1.D_E_L_E_T_=' ' AND SB2.D_E_L_E_T_=' '" 
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQryAlCus , .F., .T. )
			if !((cQryAlCus)->(eof()))
				nValorCus :=(cQryAlCus)->(B2_CM1)
			endif
        	(cQryAlCus)->(DBCloseArea())
		EndIf

/*		
		Case (cQryAl001)->( VV1_SITVEI) == "0" // Estoque
		Case ( cQryAl001 )->( VV1_SITVEI ) == "2" // Transito
		Case ( cQryAl001 )->( VV1_SITVEI ) == "3" // Remessa
		Case ( cQryAl001 )->( VV1_SITVEI ) == "4" // Consignado
		Case ( cQryAl001 )->( VV1_SITVEI ) == "8" // Pedido
*/      

		nPosFilEnt := aScan(aFilis,{|x| Alltrim(x[1]) == Alltrim( (cQryAl001)->(VV1_FILENT) ) } )

		If Mv_Par06 == 1	// Utiliza Categoria do Veiculos
			cCat_Tip := Alltrim((cQryAl001)->(VVB_CATVEI))
			cDes_Cat_Tip := Alltrim((cQryAl001)->(VVB_DESCRI))
		Else
			cCat_Tip := Alltrim((cQryAl001)->(VV8_TIPVEI))
			cDes_Cat_Tip := Alltrim((cQryAl001)->(VV8_DESCRI))
		Endif

		aAdd(aXMLRequp[nPosFilis], {(cQryAl001)->(VV1_CHAINT),; //STKNUM
		IIF((cQryAl001)->(VE1_MAREDI) $ MV_PAR04,"B","A"),; //BAIND
		IIF((cQryAl001)->(VV1_ESTVEI) == "0","N","U"),; // NUIND
		aFilis[nPosFilEnt,2],; // STORDLR
		"",; // STORCITY
		"",; // STORSTATE
		cInvStatus,; // INVST
		Left((cQryAl001)->(VV1_FABMOD),4),; // YRMF
		Alltrim((cQryAl001)->(VE1_MAREDI)),; // MAKE
		Alltrim((cQryAl001)->(VE1_DESMAR)),; // MAKEDESC
		Left( (cQryAl001)->(VV2_MODFAB) , 10) ,; // MODEL
		cCat_Tip,; // CAT ou TIP
		cDes_Cat_Tip,; // CATDESC ou TIPDESC
		Alltrim(IIf(lVV1_DESVEI.and.!Empty((cQryAl001)->(VV1_DESVEI)),(cQryAl001)->(VV1_DESVEI),(cQryAl001)->(VV2_DESMOD))),; // MACHDESC
		Alltrim((cQryAl001)->(VV1_CHASSI)),; // PIN
		"",; // METER
		"",; // METERUOM
		"",; // ATTQTY
		Alltrim(STR(nValorCus)),; // TCOST
		Alltrim(STR(nValorVda)),; // LIST
		IIf(len(aInfoMov)>0,dtos(aInfoMov[5]),""),; // DLC
		IIF(cInvStatus == "V", Alltrim(STR(nValVda)), ""),; // SALEPRC
		IIF(cInvStatus == "V", dtos(aInfoMov[5]),""),; //SALEDT
		"",; // EQPCOND
		"",; // SCOST
		IIf(lVV1_OBSVEI,VV1->VV1_OBSVEI,""),; // EQPNOTE
		"",; // OverAllowance
		"",; // NetSalePrice
		"",; // MDP
		"",; // EquipCost
		"",; // AddlCost
		(cQryAl001)->(VQ0_NUMPED),; // ORDNUM
		"",; // SURCHG
		"",; // INVAMT
		"",; // SURCHGAMT
		"",; // SALESBOOKVAL
		"" } ) // BESTSELLPRICE
		//
		aAdd(aXMLRdetl[nPosFilis], {})
		aAdd(aXMLRaggr[nPosFilis], {})
		//
	ENDIF
	(cQryAl001)->(dbSkip())
enddo
//
(cQryAl001)->(dbCloseArea())
// ==========================================================================
// GERACAO DO ARQUIVO
// ==========================================================================
cMes := "JAN"
cMes := IIF(Month(ddatabase)==2,"FEB",cMes)
cMes := IIF(Month(ddatabase)==3,"MAR",cMes)
cMes := IIF(Month(ddatabase)==4,"APR",cMes)
cMes := IIF(Month(ddatabase)==5,"MAY",cMes)
cMes := IIF(Month(ddatabase)==6,"JUN",cMes)
cMes := IIF(Month(ddatabase)==7,"JUL",cMes)
cMes := IIF(Month(ddatabase)==8,"AUG",cMes)
cMes := IIF(Month(ddatabase)==9,"SEP",cMes)
cMes := IIF(Month(ddatabase)==10,"OCT",cMes)
cMes := IIF(Month(ddatabase)==11,"NOV",cMes)
cMes := IIF(Month(ddatabase)==12,"DEC",cMes)
//
cArquivo := "DLR2JD_" + ;
strzero(DAY(ddatabase),2) + ;
cMes + ;
STR(Year(ddatabase),4) + "_" + ;
SUBS(time(),1,2) + SUBS(time(),4,2) + SUBS(time(),7,2) + "_" + ;
Left(ALLTRIM(MV_PAR02) + SPACE(6),6) +  ".JDQuote"

nHnd := FCREATE(Alltrim(MV_PAR01)+Alltrim(cArquivo),0)

fwrite(nHnd,NoAcento(( '<?xml version="1.0" encoding="UTF-8"?> ' + CRLF)))
fwrite(nHnd,NoAcento(( '<SOAP:Envelope xmlns:SOAP="urn:schemas-xmlsoap-org:soap.v1"> ' + CRLF)))
fwrite(nHnd,NoAcento(( '  <SOAP:Body> ' + CRLF)))
fwrite(nHnd,NoAcento(( '    <m:RetrieveEquipment xmlns:m="DBS-INPUT"> ' + CRLF)))
//
for nCntFor1 := 1 to Len(aXMLInput)
	//
	fwrite(nHnd,NoAcento(('     <INPUT> ' + CRLF)))
	fwrite(nHnd,NoAcento(('       <' + aINPUT[INPUT_EQPOWNER]+ '>' + Alltrim(aXMLInput[nCntFor1,INPUT_EQPOWNER]) +'</' + aINPUT[INPUT_EQPOWNER]+ '> ' + CRLF)))
	//
	for nCntFor2 := 1 to Len(aXMLRequp[nCntFor1])
		fwrite(nHnd,NoAcento(('       <REQUP> ' + CRLF)))
		for nCntTag := 1 to Len(aREQUP)
			fwrite(nHnd,NoAcento(('         <' + aREQUP[nCntTag]+ '>' + Alltrim(aXMLRequp[nCntFor1,nCntFor2,nCntTag]) +'</' + aREQUP[nCntTag]+ '> ' + CRLF)))
		next
		for nCntFor3 := 1 to Len(aXMLRdetl[nCntFor1,nCntFor2])
			fwrite(nHnd,NoAcento(('         <RDETL> ' + CRLF)))
			for nCntTag := 1 to Len(aRDETL)
				fwrite(nHnd,NoAcento(('           <' + aRDETL[nCntTag]+ '>' + Alltrim(aXMLRdetl[nCntFor1,nCntFor2,nCntFor3,nCntTag]) +'</' + aRDETL[nCntTag]+ '> ' + CRLF)))
			next
			fwrite(nHnd,NoAcento(('         </RDETL> ' + CRLF)))
		next
		for nCntFor3 := 1 to Len(aXMLRaggr[nCntFor1,nCntFor2])
			fwrite(nHnd,NoAcento(('         <RAGGR> ' + CRLF)))
			for nCntTag := 1 to Len(aRAGGR)
				fwrite(nHnd,NoAcento(('           <' + aRAGGR[nCntTag]+ '>' + Alltrim(aXMLRAggr[nCntFor1,nCntFor2,nCntFor3,nCntTag]) +'</' + aRAGGR[nCntTag]+ '> ' + CRLF))) 
			next
			fwrite(nHnd,NoAcento(('         </RAGGR> ' + CRLF)))
		next
		fwrite(nHnd,NoAcento(('       </REQUP> ' + CRLF)))
	next
	//
	fwrite(nHnd,NoAcento(('     </INPUT> ' + CRLF)))
next
//
fwrite(nHnd,NoAcento(( '    </m:RetrieveEquipment> ' + CRLF)))
fwrite(nHnd,NoAcento(( '  </SOAP:Body> ' + CRLF)))
fwrite(nHnd,NoAcento(( '</SOAP:Envelope> '  + CRLF)))
//
fClose(nHnd)
FRenameEx(Alltrim(MV_PAR01)+Alltrim(cArquivo),UPPER(Alltrim(MV_PAR01)+left(cArquivo,len(Alltrim(cArquivo))-8))+".JDQuote")

if VV1->(FieldPos("VV1_TRANSM")) > 0 
	DBSelectArea("VV1")
	for nCntFor1 := 1 to Len(aVV1RecNo)
		DBGoto(aVV1RecNo[nCntFor1])
		reclock("VV1", .f.)
		VV1->VV1_TRANSM := "1"
		msunlock()
	next
endif

MsgInfo("GeraÁ„o do Arquivo realizada com sucesso!"+chr(13)+chr(10)+"Local do Arquivo: "+Alltrim(MV_PAR01)+Alltrim(cArquivo),UPPER(Alltrim(MV_PAR01)+left(cArquivo,len(Alltrim(cArquivo))-8))+".JDQuote")
	
return


/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|FunÁ„o    | CriaSX1    | Autor |  Luis Delorme         | Data | 30/05/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
###############################################################################
===============================================================================
*/
Static Function CriaSX1()
Local aSX1    := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0
Local lSX1	  := .F.
Local nOpcGetFil := GETF_LOCALHARD + GETF_NETWORKDRIVE + GETF_RETDIRECTORY


aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO" ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL"	,;
"X1_GSC"    ,"X1_VALID","X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02"  ,"X1_DEF02"  ,"X1_DEFSPA2"	,;
"X1_DEFENG2","X1_CNT02","X1_VAR03"  ,"X1_DEF03" ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04"  ,"X1_DEF04"  ,"X1_DEFSPA4"	,;
"X1_DEFENG4","X1_CNT04","X1_VAR05"  ,"X1_DEF05" ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3"     ,"X1_GRPSXG" ,"X1_PYME"}

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ aAdd a Pergunta                                              ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ

aAdd(aSX1,{cPerg,"01",STR0006,"","","MV_CH1","C",99,0,0,"G","Mv_Par01:=cGetFile('Arquivos |*.*','',,,,"+AllTrim(Str(nOpcGetFil))+")","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""	  ,"S"})
aAdd(aSX1,{cPerg,"02",STR0007,"","","MV_CH2","C",6,0,0,"G","",                                                                          "mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","","S"})
aAdd(aSX1,{cPerg,"03",STR0008,"","","MV_CH3","C",99,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","","S"})
aAdd(aSX1,{cPerg,"04",STR0009,"","","MV_CH4","C",99,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","","S"})
aAdd(aSX1,{cPerg,"05",STR0010,"","","MV_CH5","C",99,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","","","S"})
aAdd(aSX1,{cPerg,"06",STR0011,"","","MV_CH6","C",01,0,0,"C","","mv_par06",STR0012,"","","","",STR0013,"","","","","","","","","","","","","","","","","","","","","S"})

ProcRegua(Len(aSX1))

dbSelectArea("SX1")
dbSetOrder(1)
For i:= 1 To Len(aSX1)
	If !Empty(aSX1[i][1])
		If !dbSeek(Left(Alltrim(aSX1[i,1])+SPACE(100),Len(SX1->X1_GRUPO))+aSX1[i,2])
			lSX1 := .T.
			RecLock("SX1",.T.)
			
			For j:=1 To Len(aSX1[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX1[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc()
		EndIf
	EndIf
Next i

return