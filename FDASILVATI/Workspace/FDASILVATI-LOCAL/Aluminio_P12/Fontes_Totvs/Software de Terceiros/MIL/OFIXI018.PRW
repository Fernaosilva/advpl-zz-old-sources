// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 6      º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#include "protheus.ch"
#include "topconn.ch"
#include "fileio.ch"
#include "OFIXI018.CH"

/*
================================================================================
################################################################################
##+----------+------------+-------+-----------------------+------+-----------+##
##|Função    | OFIXI018   | Autor | Thiago                | Data | 02/01/13  |##
##+----------+------------+-------+-----------------------+------+-----------+##
##|Descrição | Exportação das ordem de serviço MitSubishi					 |##
##+----------+---------------------------------------------------------------+##
##|Uso       |                                                               |##
##+----------+---------------------------------------------------------------+##
################################################################################
================================================================================
*/
Function OFIXI018()
//
Local cDesc1  := STR0001
Local cDesc2  := STR0002
Local cDesc3  := STR0003
Local aSay := {}
Local aButton := {}

Private cTitulo := STR0004
Private cPerg := "OXI018" 	
Private lErro := .f.  	    // Se houve erro, não move arquivo gerado
Private cArquivo			// Nome do Arquivo a ser importado
Private oNo      := LoadBitmap( GetResources(), "LBNO" )
Private oTik     := LoadBitmap( GetResources(), "LBTIK" )

//
CriaSX1()
//
aAdd( aSay, cDesc1 ) // Um para cada cDescN
aAdd( aSay, cDesc2 ) // Um para cada cDescN
aAdd( aSay, cDesc3 ) // Um para cada cDescN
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
Endif
//
Pergunte(cPerg,.f.)

//
RptStatus( {|lEnd| ExportArq(@lEnd)},"",STR0005)
//
//	RptStatus({|lEnd| ImprimeRel(@lEnd) },"Aguarde...", "Imprimindo relatório.", .T. )
	//


return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | ExportArq  | Autor | Thiago                | Data | 11/12/12 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Exporta arquivo.										        |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function ExportArq()
//Local cQryAlVO4 := "SQLVO4"    
//Local cQryVO4   := "SQLVO4"    
Local cQryVO1   := "SQLVO1"    
//Local i := 0                                   
//Local aVetNome := {}
//Local aVetTam := {}
//Local aVetData := {}
//Local aVetHora := {}  
Local nCont := 0 
//Local cPrefOFI := GetNewPar("MV_PREFOFI","OFI")
Local aSM0     := {}
Local aCalSer := {}
aSM0 := FWArrFilAtu(cEmpAnt,cFilAnt) // Filial Origem (Filial logada)

cQuery := "SELECT VO1.VO1_NUMOSV,VO1.VO1_STATUS,VO1.VO1_FILIAL,VO1.VO1_DATABE,VO1.VO1_DATENT,VO1.VO1_PROVEI,VO1.VO1_LOJPRO,VO1.VO1_CHAINT,VO1.VO1_OBSMEM,VO1.VO1_FUNABE,VO1.VO1_KILOME "
cQuery += "FROM " + RetSQLName("VO1" ) + " VO1 "  
//cQuery += "INNER JOIN "+RetSqlName("VO4")+" VO4 ON ( VO4.VO4_FILIAL = '"+xFilial("VO4")+"' AND VO4.VO4_NUMOSV = VO1.VO1_NUMOSV AND VO4.D_E_L_E_T_=' ' ) "
cQuery += "WHERE VO1.VO1_FILIAL = '" + xFilial("VO1") + "' AND VO1.VO1_DATABE >= '"+dtos(MV_PAR01)+"' AND VO1.VO1_DATABE <= '"+dtos(MV_PAR02)+"' AND VO1.VO1_STATUS <> 'F' AND "
if !Empty(MV_PAR06)
	cQuery += "VO1.VO1_CODMAR = '"+MV_PAR06+"' AND "
Endif	
If Empty(Mv_Par07) 
	cQuery += " NOT EXISTS (SELECT VDU_NUMSEQ FROM "+RetSQLName("VDU")+" VDU WHERE VDU.VDU_FILIAL='"+xFilial("VDU")+"' AND VDU.VDU_NUMDOC = VO1.VO1_NUMOSV AND VDU.D_E_L_E_T_=' ') AND "
Else
	cQuery += " VO1.VO1_NUMOSV = '" + Alltrim(Mv_Par07) + "' AND "
Endif       

cQuery += " EXISTS( SELECT VO4_NUMOSV FROM "+RetSQLName("VO4")+" VO4 WHERE VO4_FILIAL = '" + xFilial("VO4") + "' AND VO4.VO4_NUMOSV = VO1.VO1_NUMOSV AND VO4.D_E_L_E_T_ = ' '"
cQuery +=               " AND VO4_DATFEC = '        ') AND " // Nao considera servicos fechados 
cQuery += "VO1.D_E_L_E_T_ = ' '"
		
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQryVO1, .F., .T. )
nTotReg := Contar(cQryVO1, "!Eof()")

SetRegua(nTotReg)
																											
(cQryVO1)->(DBGoTop())

If (cQryVO1)->(Eof())
	MsgStop(STR0022,STR0007)
	(cQryVO1)->(dbCloseArea())
	return
Endif
		
cTIPCli := "P"	
While  !(cQryVO1)->(Eof())

	//
	//#############################################################################
	//# Tenta abrir o arquivo texto                                               #
	//#############################################################################
	cArquivo := "OFIXI018_"+(cQryVO1)->VO1_NUMOSV+".XML"
	//
//	if aDir( Alltrim(MV_PAR01)+cArquivo ,aVetNome,aVetTam,aVetData,aVetHora) > 0
//		if !MsgYesNo(STR0006,STR0007)
//		lErro := .t.
//			return
//		endif
//	endif
	//
	nHnd := FCREATE(Alltrim(MV_PAR03)+Alltrim(cArquivo),0)
	
	cLinha := "<?xml version='1.0' encoding='ISO-8859-1' ?>"+CHR(13)+CHR(10)
	cLinha += "<notafiscal>"+CHR(13)+CHR(10)
	
	aCalSer := FMX_CALSER( (cQryVO1)->VO1_NUMOSV,;
							/* cTipTem */ ,;
							/* cGruSer */ ,;
							/* cCodSer */ ,;
							.f. /* lApont */,;
							.f. /* lNegoc */,;
							.t. /* lRetAbe */,;
							.t. /* lRetLib */,;
							.f. /* lRetFec */,;
							.f. /* lRetCan */,;
							/* cLibVOO */,;
							/* cFiltroSQL */ )






		
	cLinha += "<header>"+CHR(13)+CHR(10)      
	if MV_PAR05 == 1
		 cTipoArq := "T"
	Else
		 cTipoArq := "P"
	Endif   
	cLinha += "<tipoArquivo>"+cTipoArq+"</tipoArquivo>"+CHR(13)+CHR(10)
	if !Empty(mv_par07)
		cTpNota := "OSCE"
		Else
		if (cQryVO1)->VO1_STATUS == "C"
			 cTpNota := "OSC "
		Else
			 cTpNota := "OSN "
		Endif
	Endif
	cLinha += "<tipoNota>"+cTpNota+"</tipoNota>"+CHR(13)+CHR(10)
	cLinha += "<codigoConcessionaria>"+Alltrim(PADR(str(mv_par04),6))+"</codigoConcessionaria>"+CHR(13)+CHR(10)
	cLinha += "<cnpjConcessionaria>"+Alltrim(PADR(aSM0[18],18))+"</cnpjConcessionaria>"+CHR(13)+CHR(10)
	cLinha += "<numeroOS>"+Alltrim(PADR((cQryVO1)->VO1_NUMOSV,18))+"</numeroOS>"+CHR(13)+CHR(10)
	cLinha += "<dataOS>"+dtoc(stod((cQryVO1)->VO1_DATABE))+"</dataOS>"+CHR(13)+CHR(10)
	cLinha += "<dataPrevisao>"+dtoc(stod((cQryVO1)->VO1_DATENT))+"</dataPrevisao>"+CHR(13)+CHR(10)
	cLinha += "<faturado>"+CHR(13)+CHR(10)            
		
		nValSer := 0
		for nCont:=1 to Len(aCalSer)
			nValSer += aCalSer[nCont,7]
			cCliente := aCalSer[nCont,20]
			cLoja    := aCalSer[nCont,21]
		Next
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek(xFilial("SA1")+cCliente+cLoja)
	cLinha += "<tipoPessoa>"+SA1->A1_PESSOA+"</tipoPessoa>"+CHR(13)+CHR(10)
	cLinha += "<nome>"+Alltrim(PADR(SA1->A1_NOME,70))+"</nome>"+CHR(13)+CHR(10)
	cLinha += "<cpf>"+Alltrim(PADR(SA1->A1_CGC,18))+"</cpf>"+CHR(13)+CHR(10)
	cLinha += "<rg>"+SA1->A1_PFISICA+"</rg>"+CHR(13)+CHR(10)
	cLinha += "<endereco>"+CHR(13)+CHR(10) 
		if SA1->(FieldPos("A1_TPLOGR")) > 0
		cLinha += "<tipoLogr>"+SA1->A1_TPLOGR+"</tipoLogr>"+CHR(13)+CHR(10)
	Endif
	cEnd    := SA1->A1_END
	cLinha += "<logradouro>"+cEnd+"</logradouro>"+CHR(13)+CHR(10)
		if SA1->(FieldPos("A1_NUMERO")) > 0
		cLinha += "<numero>"+SA1->A1_NUMERO+"</numero>"+CHR(13)+CHR(10)
	Endif
	cLinha += "<complemento>"+Alltrim(PADR(SA1->A1_COMPLEM,50))+"</complemento>"+CHR(13)+CHR(10)
	cLinha += "<bairro>"+Alltrim(PADR(SA1->A1_BAIRRO,30))+"</bairro>"+CHR(13)+CHR(10)
	cLinha += "<cidade>"+Alltrim(PADR(SA1->A1_MUN,30))+"</cidade>"+CHR(13)+CHR(10)
	cLinha += "<estado>"+SA1->A1_EST+"</estado>"+CHR(13)+CHR(10)
	cLinha += "<CEP>"+Alltrim(PADR(SA1->A1_CEP,8))+"</CEP>"+CHR(13)+CHR(10)
	dbSelectArea("SYA")
	dbSetOrder(1)
	dbSeek(xFilial("SYA")+SA1->A1_PAIS)
	cLinha += "<pais>"+Alltrim(PADR(SYA->YA_DESCR,30))+"</pais>"+CHR(13)+CHR(10)
	cLinha += "</endereco>"+CHR(13)+CHR(10)
	cLinha += "<telefone>"+CHR(13)+CHR(10)
	cLinha += "<ddi>"+Alltrim(PADR(SA1->A1_DDI,3))+"</ddi>"+CHR(13)+CHR(10)
	cLinha += "<ddd>"+Alltrim(PADR(SA1->A1_DDD,3))+"</ddd>"+CHR(13)+CHR(10)
	cLinha += "<numero>"+Alltrim(PADR(SA1->A1_TEL,12))+"</numero>"+CHR(13)+CHR(10)
	cLinha += "<ramal>    </ramal>"+CHR(13)+CHR(10)
	cLinha += "</telefone>"+CHR(13)+CHR(10)
	cLinha += "<email>"+Alltrim(PADR(SA1->A1_EMAIL,50))+"</email>"+CHR(13)+CHR(10)
	cLinha += "<data_nasc>"+dtoc(SA1->A1_DTNASC)+"</data_nasc>"+CHR(13)+CHR(10)
	cLinha += "</faturado>"+CHR(13)+CHR(10) 
	

	cLinha += "</header>"+CHR(13)+CHR(10) 
	cLinha += "<servicos>"+CHR(13)+CHR(10) 

																								 
	cLinha += "<valorServico>"+Alltrim(Str(nValSer))+"</valorServico>"+CHR(13)+CHR(10) 
	cLinha += "</servicos>"+CHR(13)+CHR(10) 

	nSeq := 1 
	cLinha += "<itensOS>"+CHR(13)+CHR(10) 

		for nCont:=1 to Len(aCalSer)
		cLinha += "<detalhesServicos>"+CHR(13)+CHR(10) 
		cLinha += "<seqservico>"+Alltrim(str(nSeq))+"</seqservico>"+CHR(13)+CHR(10) 
		cLinha += "<codigoServico>"+Alltrim(PADR(aCalSer[nCont,2],10))+"</codigoServico>"+CHR(13)+CHR(10) 
		dbSelectArea("VO6")
		dbSetOrder(4)
		dbSeek(xFilial("VO6")+aCalSer[nCont,2])
		cLinha += "<descricaoServico>"+Alltrim(PADR(VO6->VO6_DESSER,100))+"</descricaoServico>"+CHR(13)+CHR(10) 
		cLinha += "<precoUnitServico>"+Alltrim(str(aCalSer[nCont,7]))+"</precoUnitServico>"+CHR(13)+CHR(10) 
		cLinha += "<quantidadeServico>"+Alltrim(str(1))+"</quantidadeServico>"+CHR(13)+CHR(10)      
		
		dbSelectArea("VZ1")
		dbSetOrder(4)
		if dbSeek(xFilial("VZ1")+(cQryVO1)->VO1_NUMOSV+aCalSer[nCont,4]+"S"+aCalSer[nCont,1]+aCalSer[nCont,2]+aCalSer[nCont,5])
			cLinha += "<descontoUnitServico>"+Alltrim(str(VZ1->VZ1_VALDES))+"</descontoUnitServico>"+CHR(13)+CHR(10) 
			Else 
			cLinha += "<descontoUnitServico>"+Alltrim(str(aCalSer[nCont,8]))+"</descontoUnitServico>"+CHR(13)+CHR(10) 
			Endif
		cLinha += "<respostaReparo>"+Alltrim(PADR(VO6->VO6_DESSER,250))+"</respostaReparo>"+CHR(13)+CHR(10) 
		cLinha += "</detalhesServicos>"+CHR(13)+CHR(10) 
		dbSelectArea("VOI")
		dbSetOrder(1)
		dbSeek(xFilial("VOI")+aCalSer[nCont,4]+"S") 
		if VOI->VOI_SITTPO == "3"
			 cTipOs := "I"
		Elseif VOI->VOI_SITTPO == "2"
			 cTipOs := "G"
		Else            
			 cTipOs := "C"
		Endif
		If ( ExistBlock("OXITIPOS") ) 
			cTipOs := ExecBlock("OXITIPOS",.f.,.f.,{aCalSer[nCont,4]})
		EndIf   	
		
			nSeq += 1
	 
	Next
	cLinha += "</itensOS>"+CHR(13)+CHR(10) 
	cLinha += "<ordemServico>"+CHR(13)+CHR(10)               
	if cTIPCli == "U"
		cLinha += "<tipoCliente>"+"U"+"</tipoCliente>"+CHR(13)+CHR(10) 
	Else
		cLinha += "<tipoCliente>"+"P"+"</tipoCliente>"+CHR(13)+CHR(10) 
	Endif       
	cLinha += "<tipoOS>"+cTipOs+"</tipoOS>"+CHR(13)+CHR(10) 
	cLinha += "<formaPagamento>"+"PP"+"</formaPagamento>"+CHR(13)+CHR(10) 
	
	 DbSelectArea("SYP")
	 DbSeek(xFilial("SYP")+(cQryVO1)->VO1_OBSMEM )

	cObs := ""
		Do While !Eof() .And. SYP->YP_CHAVE == (cQryVO1)->VO1_OBSMEM .And. SYP->YP_FILIAL == xFilial("SYP")

				cObs := RTrim(Stuff(SYP->YP_TEXTO, If( (nPos:=At("\13\10",SYP->YP_TEXTO))<=0 ,80,nPos) ,6,Space(6)))

				dbSelectArea("SYP")
				DbSkip()

		EndDo
	cLinha += "<obs>"+Alltrim(PADR(cObs,250))+"</obs>"+CHR(13)+CHR(10) 
	cLinha += "</ordemServico>"+CHR(13)+CHR(10) 
	cLinha += "<atendente>"+CHR(13)+CHR(10)   
	dbSelectArea("VAI")
	dbSetOrder(1)
	dbSeek(xFilial("VAI")+(cQryVO1)->VO1_FUNABE)
	cLinha += "<nome>"+Alltrim(PADR(VAI->VAI_NOMTEC,70))+"</nome>"+CHR(13)+CHR(10) 
	cLinha += "<cpf>"+Alltrim(PADR(VAI->VAI_CPF,11))+"</cpf>"+CHR(13)+CHR(10) 
	cLinha += "</atendente>"+CHR(13)+CHR(10) 

	dbSelectArea("SA1")
	dbSetOrder(3)
	dbSeek(xFilial("SA1")+aSM0[18])
	cLinha += "<emailOut>"+Alltrim(PADR(SA1->A1_EMAIL,50))+"</emailOut>"+CHR(13)+CHR(10) 
	cLinha += "</notafiscal>"+CHR(13)+CHR(10) 
	
	fwrite(nHnd,cLinha)
		
	fClose(nHnd)

		dbSelectArea("VDU")
		RecLock("VDU",.t.)
		VDU->VDU_FILIAL := xFilial("VDU")
		VDU->VDU_FILDOC := (cQryVO1)->VO1_FILIAL
		VDU->VDU_NUMDOC := (cQryVO1)->VO1_NUMOSV
		VDU->VDU_SERDOC := ""
		if FieldPos("VDU_SDOC") > 0
			VDU->VDU_SDOC := ""
		EndIf
		VDU->VDU_TIPDOC := "O"
		VDU->VDU_NUMSEQ := GetSXENum("VDU","VDU_NUMSEQ")
		VDU->VDU_DATENV := dDataBase
		ConfirmSX8()
		MsUnlock()
	

		dbSelectArea(cQryVO1)
		(cQryVO1)->(dbSkip())
		
Enddo    
(cQryVO1)->(dbCloseArea())

MsgInfo(STR0010,STR0007)

return

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | CriaSX1	  | Autor | Thiago                | Data | 18/02/13 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Criacao das perguntes.								        |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/     
Static Function CriaSX1()
Local aSX1    := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0
Local lSX1	  := .F.
//Local cTexto  := ''
Local nOpcGetFil := GETF_LOCALHARD + GETF_NETWORKDRIVE + GETF_RETDIRECTORY

aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO" ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL"	,;
"X1_GSC"    ,"X1_VALID","X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02"  ,"X1_DEF02"  ,"X1_DEFSPA2"	,;
"X1_DEFENG2","X1_CNT02","X1_VAR03"  ,"X1_DEF03" ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04"  ,"X1_DEF04"  ,"X1_DEFSPA4"	,;
"X1_DEFENG4","X1_CNT04","X1_VAR05"  ,"X1_DEF05" ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3"     ,"X1_GRPSXG" ,"X1_PYME","X1_GRPSXG" ,"X1_HELP","X1_PICTURE"}


aAdd(aSX1,{cPerg,"01",STR0012,"","","MV_CH1","D", 8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""	,"S"})
aAdd(aSX1,{cPerg,"02",STR0013,"","","MV_CH2","D", 8,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""	,"S"})
aAdd(aSX1,{cPerg,"03",STR0014,"","","MV_CH3","C",99,0,0,"G","!Vazio().or.(Mv_Par03:=cGetFile('Arquivos |*.*','',,,,"+AllTrim(Str(nOpcGetFil))+"))","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""	,"S"})
aAdd(aSX1,{cPerg,"04",STR0015,"","","MV_CH4","N", 6,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""	,"S","","","999999"})
aAdd(aSX1,{cPerg,"05",STR0016,"","","MV_CH5","N", 1,0,0,"C","","mv_par05",STR0017,"","","","",STR0018,"","","","","","","","","","","","","","","","","","","",""	,"S","","","9"})
aAdd(aSX1,{cPerg,"06",STR0020,"","","MV_CH6","C", 3,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","VE1",""	,"S","","",""})
aAdd(aSX1,{cPerg,"07",STR0023,"","","MV_CH7","C", 9,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","VO1",""	,"S","","",""})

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
			IncProc(STR0019)
		EndIf
	EndIf
Next i

return
