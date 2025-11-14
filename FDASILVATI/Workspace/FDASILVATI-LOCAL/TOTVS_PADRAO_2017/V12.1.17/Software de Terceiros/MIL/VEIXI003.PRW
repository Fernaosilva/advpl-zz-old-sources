// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 13     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#include "protheus.ch"
#include "topconn.ch"
#include "fileio.ch"
#include "VEIXI003.CH"

/*
================================================================================
################################################################################
##+----------+------------+-------+-----------------------+------+-----------+##
##|Função    | VEIXI003   | Autor | Thiago                | Data | 12/03/13  |##
##+----------+------------+-------+-----------------------+------+-----------+##
##|Descrição | A exportação das NOTAS FISCAIS DE VEÍCULOS MitSubishi         |##
##+----------+---------------------------------------------------------------+##
##|Uso       |                                                               |##
##+----------+---------------------------------------------------------------+##
################################################################################
================================================================================
*/
Function VEIXI003(lPainel,nFilSIR)
//
Local cDesc1  := STR0001
Local cDesc2  := STR0002
Local cDesc3  := STR0003
Local aSay := {}
Local aButton := {}

Private cTitulo := STR0004
Private cPerg := "VXI003" 	
Private lErro := .f.  	    // Se houve erro, não move arquivo gerado
Private cArquivo			// Nome do Arquivo a ser importado
Private oNo      := LoadBitmap( GetResources(), "LBNO" )
Private oTik     := LoadBitmap( GetResources(), "LBTIK" )
Private nFilS    := 0
Default lPainel  := .f.
Default nFilSIR  := 0
             
if nFilSIR <> 0 
	nFilS := nFilSIR
Endif
//                                           
CriaSX1()
//
aAdd( aSay, cDesc1 ) // Um para cada cDescN
aAdd( aSay, cDesc2 ) // Um para cada cDescN
aAdd( aSay, cDesc3 ) // Um para cada cDescN
//
if !FM_PILHA("OFIXI000") .or. !lPainel // Painel do SIR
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
Endif

If !Empty(Mv_Par07) 
	If Mv_Par09 == 1
		MsgStop(STR0021,STR0007)
		return
	Endif
Endif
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
Local cPrefVEI := GetNewPar("MV_PREFVEI","VEI")
Local lRetorn  := .f.
Private cQrySF2   := "SQLSF2"    
Private aSM0     := {}
aSM0 := FWArrFilAtu(cEmpAnt,cFilAnt) // Filial Origem (Filial logada)


cQuery := "SELECT DISTINCT SF2.F2_DOC , SF2.F2_SERIE, SF2.F2_FILIAL , SF2.F2_EMISSAO , SF2.F2_CLIENTE , SF2.F2_LOJA , SX5.X5_DESCRI , VV1.VV1_KILVEI , VV1.VV1_PLAVEI , VV1.VV1_CHAINT , VV1.VV1_CHASSI , VV1.VV1_PROATU , VV1.VV1_LJPATU , SF2.F2_VEND1 , SD2.D2_CF , SD2.D2_TOTAL ,SF2.D_E_L_E_T_ AS SF2DEL "
cQuery += "FROM " + RetSQLName("SF2" ) + " SF2 "  
cQuery += "INNER JOIN "+RetSqlName("SD2")+" SD2 ON (SD2.D2_FILIAL = '"+xFilial("SD2")+"' AND SD2.D2_DOC = SF2.F2_DOC AND SD2.D2_SERIE = SF2.F2_SERIE AND SD2.D2_CLIENTE = SF2.F2_CLIENTE AND SD2.D2_LOJA = SF2.F2_LOJA) "
cQuery += "INNER JOIN "+RetSqlName("SF4")+" SF4 ON (SF4.F4_FILIAL = '"+xFilial("SF4")+"' AND SF4.F4_CODIGO = SD2.D2_TES AND SF4.F4_OPEMOV = '05' AND SF4.D_E_L_E_T_=' ') "
cQuery += "INNER JOIN "+RetSqlName("SB1")+" SB1 ON (SB1.B1_FILIAL = '"+xFilial("SB1")+"' AND SB1.B1_COD = SD2.D2_COD AND SB1.D_E_L_E_T_=' ') "
if mv_par09 <> 4
	cQuery += "INNER JOIN "+RetSqlName("VV0")+" VV0 ON (VV0.VV0_FILIAL = '"+xFilial("VV0")+"' AND VV0.VV0_NUMNFI = SF2.F2_DOC AND VV0.VV0_SERNFI = SF2.F2_SERIE AND VV0.VV0_TIPFAT <> '1') "
Endif
cQuery += "INNER JOIN "+RetSqlName("VV1")+" VV1 ON (VV1.VV1_FILIAL = '"+xFilial("VV1")+"' AND VV1.VV1_CHAINT = SB1.B1_CODITE AND "
if !Empty(MV_PAR06)
	cQuery += "VV1.VV1_CODMAR = '"+MV_PAR06+"' AND "
Endif	
cQuery += "VV1.D_E_L_E_T_=' ') "
cQuery += "LEFT JOIN "+RetSqlName("SX5")+" SX5 ON (SX5.X5_FILIAL = '"+xFilial("SX5")+"' AND SX5.X5_TABELA = '13' AND SX5.X5_CHAVE = SD2.D2_CF AND SX5.D_E_L_E_T_=' ') "
cQuery += " WHERE  SF2.F2_FILIAL = '" + xFilial("SF2") + "' AND SF2.F2_EMISSAO >= '"+dtos(MV_PAR01)+"' AND SF2.F2_EMISSAO <= '"+dtos(MV_PAR02)+"' AND SF2.F2_PREFORI = '"+cPrefVEI+"'"

If Empty(Mv_Par07)   
	if mv_par09 == 1
		cQuery += " AND NOT EXISTS (SELECT VDU_NUMSEQ FROM "+RetSQLName("VDU")+" VDU WHERE VDU.VDU_FILIAL='"+xFilial("VDU")+"' AND SF2.F2_FILIAL = VDU.VDU_FILDOC AND VDU.VDU_NUMDOC = SF2.F2_DOC AND VDU.VDU_SERDOC = SF2.F2_SERIE AND VDU.D_E_L_E_T_=' ') "
	Endif		
Else
	cQuery += " AND SF2.F2_DOC = '" + Mv_Par07 +"' AND SF2.F2_SERIE LIKE '" + Mv_Par08 + "%' "
Endif       
if mv_par09 == 4 // Cancelamento
	cQuery += " AND SF2.D_E_L_E_T_<>' ' "  
Else
	cQuery += " AND SF2.D_E_L_E_T_=' ' AND SD2.D_E_L_E_T_=' ' AND VV0.D_E_L_E_T_=' '	"
Endif

	
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQrySF2, .F., .T. )
nTotReg := Contar(cQrySF2, "!Eof()")

SetRegua(nTotReg)
		                                                  
(cQrySF2)->(DBGoTop())
		
cTIPCli := "P"	
While  !(cQrySF2)->(Eof())

	lRetorn := .t. 
	FS_IMPRESSAO()

    dbSelectArea(cQrySF2)
    (cQrySF2)->(dbSkip())
    
Enddo    
(cQrySF2)->(dbCloseArea())

// DEVOLUCAO
if mv_par09 == 4

	cQuery := "SELECT DISTINCT SF2.F2_DOC , SF2.F2_SERIE, SF2.F2_FILIAL , SF2.F2_EMISSAO , SF2.F2_CLIENTE , SF2.F2_LOJA , SX5.X5_DESCRI , VV1.VV1_KILVEI , VV1.VV1_PLAVEI , VV1.VV1_CHAINT , VV1.VV1_CHASSI , VV1.VV1_PROATU , VV1.VV1_LJPATU , SF2.F2_VEND1 , SD2.D2_CF , SD2.D2_TOTAL " 
	cQuery += "FROM "+RetSqlName("SF1")+ " SF1 "
	cQuery += "JOIN "+RetSqlName("SD1")+ " SD1 ON SF1.F1_DOC=SD1.D1_DOC AND SD1.D1_FILIAL='"+xFilial("SD1")+"' "
	cQuery += "JOIN "+RetSqlName("SF2")+ " SF2 ON SD1.D1_NFORI=SF2.F2_DOC AND SF2.F2_FILIAL='"+xFilial("SF2")+"' "
	cQuery += "INNER JOIN "+RetSqlName("SD2")+" SD2 ON (SD2.D2_FILIAL = '"+xFilial("SD2")+"' AND SD2.D2_DOC = SF2.F2_DOC AND SD2.D2_SERIE = SF2.F2_SERIE AND SD2.D2_CLIENTE = SF2.F2_CLIENTE AND SD2.D2_LOJA = SF2.F2_LOJA) "
	cQuery += "INNER JOIN "+RetSqlName("SB1")+" SB1 ON (SB1.B1_FILIAL = '"+xFilial("SB1")+"' AND SB1.B1_COD = SD2.D2_COD AND SB1.D_E_L_E_T_=' ') "
	cQuery += "LEFT JOIN "+RetSqlName("SX5")+" SX5 ON (SX5.X5_FILIAL = '"+xFilial("SX5")+"' AND SX5.X5_TABELA = '13' AND SX5.X5_CHAVE = SD2.D2_CF AND SX5.D_E_L_E_T_=' ') "
	cQuery += "INNER JOIN "+RetSqlName("VV1")+" VV1 ON (VV1.VV1_FILIAL = '"+xFilial("VV1")+"' AND VV1.VV1_CHAINT = SB1.B1_CODITE AND "
	if !Empty(MV_PAR06)
		cQuery += "VV1.VV1_CODMAR = '"+MV_PAR06+"' AND "
	Endif	
	cQuery += "VV1.D_E_L_E_T_=' ') "
	cQuery += "WHERE SF1.F1_FILIAL='"+xFilial("SF1")+"' AND SD1.D1_TIPO='D' AND "
	cQuery += "SF1.F1_DTDIGIT>='"+dtos(MV_PAR01)+"' AND SF1.F1_DTDIGIT<='"+dtos(MV_PAR02)+"' "
	If !Empty(Mv_Par07)
		cQuery += " AND SF2.F2_DOC = '" + Mv_Par07 +"' AND SF2."+ FGX_MILSNF("SF2", 3, "F2_SERIE") +" LIKE '" + Mv_Par08 + "%' "
	Endif
	cQuery += " AND (SF2.F2_PREFORI = '"+cPrefVEI+"') AND "
	cQuery += "SF1.D_E_L_E_T_  = ' ' AND SD1.D_E_L_E_T_  = ' ' AND SF2.D_E_L_E_T_  = ' ' "
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQrySF2, .F., .T. )

	While  !(cQrySF2)->(Eof())

		lRetorn := .t. 
		FS_IMPRESSAO()

		dbSelectArea(cQrySF2)
		(cQrySF2)->(dbSkip())
	
	Enddo
	(cQrySF2)->(dbCloseArea())
Endif
If !lRetorn
	MsgStop(STR0022+chr(13) + chr(10)+chr(13) + chr(10)+STR0029+cFilAnt+" - "+aSM0[7],STR0007)
	return
Endif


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


aAdd(aSX1,{cPerg,"01",STR0012,"","","MV_CH1","D", 8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""	,"S","","",""})
aAdd(aSX1,{cPerg,"02",STR0013,"","","MV_CH2","D", 8,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""	,"S","","",""})
aAdd(aSX1,{cPerg,"03",STR0014,"","","MV_CH3","C",99,0,0,"G","!Vazio().or.(Mv_Par03:=cGetFile('Arquivos |*.*','',,,,"+AllTrim(Str(nOpcGetFil))+"))","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""	,"S","","",""})
aAdd(aSX1,{cPerg,"04",STR0015,"","","MV_CH4","N", 6,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""	,"S","","","999999"})
aAdd(aSX1,{cPerg,"05",STR0016,"","","MV_CH5","N", 1,0,0,"C","","mv_par05",STR0017,"","","","",STR0018,"","","","","","","","","","","","","","","","","","","",""	,"S","","","9"})
aAdd(aSX1,{cPerg,"06",STR0020,"","","MV_CH6","C", 3,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","VE1",""	,"S","","",""})
aAdd(aSX1,{cPerg,"07",STR0023,"","","MV_CH7","C", 9,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SF2",""	,"S","","",""})
aAdd(aSX1,{cPerg,"08",STR0024,"","","MV_CH8","C", TamSx3(FGX_MILSNF("SF2", 3, "F2_SERIE"))[1],0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""	,"S","","",""})
aAdd(aSX1,{cPerg,"09",STR0025,"","","MV_CH9","C", 1,0,0,"C","","mv_par09",STR0026,"","","","",STR0027,"","","","",STR0028,"","","","",STR0030,"","","","","","","","","",""	,"S","","",""})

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

Static Function FS_IMPRESSAO()    
Local aVetNome := {}
Local aVetTam := {}
Local aVetData := {}
Local aVetHora := {}   
Local cTpNota  := ""    
      
//
//#############################################################################
//# Tenta abrir o arquivo texto                                               #
//#############################################################################
if mv_par09 == 4
	cArquivo := "VEIXI003_"+(cQrySF2)->F2_DOC+"_"+cFilAnt+"C.XML"
Else
	cArquivo := "VEIXI003_"+(cQrySF2)->F2_DOC+"_"+cFilAnt+".XML"
Endif	
//
aDir( Alltrim(MV_PAR01)+cArquivo ,aVetNome,aVetTam,aVetData,aVetHora) 
//
nHnd := FCREATE(Alltrim(MV_PAR03)+Alltrim(cArquivo),0)
	
cLinha := "<?xml version='1.0' encoding='ISO-8859-1' ?>"+CHR(13)+CHR(10)
cLinha += "<notafiscal>"+CHR(13)+CHR(10)
    
cTpNota := "N"
if mv_par09 == 1
	cTpNota := "N"
Elseif mv_par09 == 2
	cTpNota := "CE"
Elseif mv_par09 == 3
	cTpNota := "CC"
Elseif mv_par09 == 4
	cTpNota := "C"
Endif

cLinha += "<header>"+CHR(13)+CHR(10)      
if MV_PAR05 == 1
   cTipoArq := "T"
Else
   cTipoArq := "P"
Endif   
if nFilS == 0
	nFilS := mv_par04
Endif
cLinha += "<tipoArquivo>"+Alltrim(cTipoArq)+"</tipoArquivo>"+CHR(13)+CHR(10)
cLinha += "<tipoNota>"+Alltrim(cTpNota)+"</tipoNota>"+CHR(13)+CHR(10)   
cLinha += "<codigoConcessionaria>"+Alltrim(PADR(Alltrim(str(nFilS)),6))+"</codigoConcessionaria>"+CHR(13)+CHR(10)
cLinha += "<cnpjConcessionaria>"+Alltrim(PADR(aSM0[18],18))+"</cnpjConcessionaria>"+CHR(13)+CHR(10)
cLinha += "<natOper>"+Alltrim(substr((cQrySF2)->X5_DESCRI,1,50))+"</natOper>"+CHR(13)+CHR(10)
cLinha += "<cfop>"+Alltrim(PADR((cQrySF2)->D2_CF,4))+"</cfop>"+CHR(13)+CHR(10)
cNumNota := Alltrim((cQrySF2)->F2_DOC)+"/"+Alltrim( FGX_UFSNF((cQrySF2)->(F2_SERIE)) )+"/"+"1"
cLinha += "<numeroNF>"+Alltrim(cNumNota)+"</numeroNF>"+CHR(13)+CHR(10) 
cLinha += "<dataEmissao>"+Alltrim(dtoc(stod((cQrySF2)->F2_EMISSAO)))+"</dataEmissao>"+CHR(13)+CHR(10)     

cLinha += "<faturado>"+CHR(13)+CHR(10)    
dbSelectArea("SA1")
dbSetOrder(1)
dbSeek(xFilial("SA1")+(cQrySF2)->F2_CLIENTE+(cQrySF2)->F2_LOJA)
	
cLinha += "<tipoPessoa>"+Alltrim(SA1->A1_PESSOA)+"</tipoPessoa>"+CHR(13)+CHR(10) 
cLinha += "<nome>"+Alltrim(PADR(SA1->A1_NOME,70))+"</nome>"+CHR(13)+CHR(10) 
cLinha += "<cpf>"+Alltrim(PADR(SA1->A1_CGC,18))+"</cpf>"+CHR(13)+CHR(10) 
cLinha += "<rg>"+Alltrim(SA1->A1_PFISICA)+"</rg>"+CHR(13)+CHR(10) 
cLinha += "<endereco>"+CHR(13)+CHR(10) 
if SA1->(FieldPos("A1_TPLOGR")) > 0
	cLinha += "<tipoLogr>"+Alltrim(SA1->A1_TPLOGR)+"</tipoLogr>"+CHR(13)+CHR(10)
Endif
cEnd    := SA1->A1_END
cLinha += "<logradouro>"+Alltrim(cEnd)+"</logradouro>"+CHR(13)+CHR(10)
if SA1->(FieldPos("A1_NUMERO")) > 0
	cLinha += "<numero>"+Alltrim(SA1->A1_NUMERO)+"</numero>"+CHR(13)+CHR(10)
Endif
cLinha += "<complemento>"+Alltrim(PADR(SA1->A1_COMPLEM,50))+"</complemento>"+CHR(13)+CHR(10)
cLinha += "<bairro>"+Alltrim(PADR(SA1->A1_BAIRRO,30))+"</bairro>"+CHR(13)+CHR(10)
cLinha += "<cidade>"+Alltrim(PADR(SA1->A1_MUN,30))+"</cidade>"+CHR(13)+CHR(10)
cLinha += "<estado>"+Alltrim(SA1->A1_EST)+"</estado>"+CHR(13)+CHR(10)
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
cLinha += "<ramal></ramal>"+CHR(13)+CHR(10)
cLinha += "</telefone>"+CHR(13)+CHR(10)
cLinha += "<email>"+Alltrim(PADR(SA1->A1_EMAIL,50))+"</email>"+CHR(13)+CHR(10)
cLinha += "<data_nasc>"+Alltrim(dtoc(SA1->A1_DTNASC))+"</data_nasc>"+CHR(13)+CHR(10)
cLinha += "</faturado>"+CHR(13)+CHR(10) 
	
if SA1->A1_COD+SA1->A1_LOJA <> (cQrySF2)->VV1_PROATU+(cQrySF2)->VV1_LJPATU
	cLinha += "<proprietarioVeiculo>"+CHR(13)+CHR(10) 
	dbSelectArea("SA1")
	dbSetOrder(1)
	If !Empty((cQrySF2)->VV1_PROATU)
		dbSeek(xFilial("SA1")+(cQrySF2)->VV1_PROATU+(cQrySF2)->VV1_LJPATU)
	Else
		dbSeek(xFilial("SA1")+SA1->A1_COD+SA1->A1_LOJA)
	Endif
	cLinha += "<tipoPessoa>"+Alltrim(SA1->A1_PESSOA)+"</tipoPessoa>"+CHR(13)+CHR(10) 
	cLinha += "<nome>"+Alltrim(PADR(SA1->A1_NOME,70))+"</nome>"+CHR(13)+CHR(10) 
	cLinha += "<cpf>"+Alltrim(PADR(SA1->A1_CGC,18))+"</cpf>"+CHR(13)+CHR(10) 
	cLinha += "<rg>"+Alltrim(SA1->A1_PFISICA)+"</rg>"+CHR(13)+CHR(10) 
	cLinha += "<endereco>"+CHR(13)+CHR(10) 
    if SA1->(FieldPos("A1_TPLOGR")) > 0
		cLinha += "<tipoLogr>"+Alltrim(SA1->A1_TPLOGR)+"</tipoLogr>"+CHR(13)+CHR(10)
	Endif
	cEnd    := SA1->A1_END
	cLinha += "<logradouro>"+Alltrim(cEnd)+"</logradouro>"+CHR(13)+CHR(10)
    if SA1->(FieldPos("A1_NUMERO")) > 0
		cLinha += "<numero>"+Alltrim(SA1->A1_NUMERO)+"</numero>"+CHR(13)+CHR(10)
	Endif
	cLinha += "<complemento>"+Alltrim(PADR(SA1->A1_COMPLEM,50))+"</complemento>"+CHR(13)+CHR(10)
	cLinha += "<bairro>"+Alltrim(PADR(SA1->A1_BAIRRO,30))+"</bairro>"+CHR(13)+CHR(10)
	cLinha += "<cidade>"+Alltrim(PADR(SA1->A1_MUN,30))+"</cidade>"+CHR(13)+CHR(10)
	cLinha += "<estado>"+Alltrim(SA1->A1_EST)+"</estado>"+CHR(13)+CHR(10)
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
	cLinha += "<ramal></ramal>"+CHR(13)+CHR(10)
	cLinha += "</telefone>"+CHR(13)+CHR(10)
	cLinha += "<email>"+Alltrim(PADR(SA1->A1_EMAIL,50))+"</email>"+CHR(13)+CHR(10)
	cLinha += "<data_nasc>"+Alltrim(dtoc(SA1->A1_DTNASC))+"</data_nasc>"+CHR(13)+CHR(10)
	cLinha += "</proprietarioVeiculo>"+CHR(13)+CHR(10)
Endif
cLinha += "</header>"+CHR(13)+CHR(10)
cLinha += "<veiculo>"+CHR(13)+CHR(10)
cLinha += "<chassi>"+Alltrim(PADR((cQrySF2)->VV1_CHASSI,22))+"</chassi>"+CHR(13)+CHR(10)
//    nVALOR := FGX_VLRSUGV( (cQrySF2)->( VV1_CHAINT ) ,  ,  ,  , , .f. )
nVALOR := (cQrySF2)->D2_TOTAL
cLinha += "<valorVeiculo>"+Alltrim(str(nVALOR)) +"</valorVeiculo>"+CHR(13)+CHR(10)
cLinha += "</veiculo>"+CHR(13)+CHR(10)

cLinha += "<atendente>"+CHR(13)+CHR(10) 
dbSelectArea("SA3")
dbSetOrder(1)
dbSeek(xFilial("SA3")+(cQrySF2)->F2_VEND1)
cLinha += "<nome>"+Alltrim(PADR(SA3->A3_NOME,70))+"</nome>"+CHR(13)+CHR(10) 
cLinha += "<cpf>"+Alltrim(PADR(SA3->A3_CGC,11))+"</cpf>"+CHR(13)+CHR(10) 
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
VDU->VDU_FILDOC := (cQrySF2)->F2_FILIAL
VDU->VDU_NUMDOC := (cQrySF2)->F2_DOC
VDU->VDU_SERDOC := (cQrySF2)->F2_SERIE
If FieldPos("VDU_SDOC") > 0 .and.  (cQrySF2)->(FieldPos("F2_SDOC")) <> 0
	VDU->VDU_SDOC := (cQrySF2)->F2_SDOC
Endif
    
VDU->VDU_TIPDOC := "V"
VDU->VDU_NUMSEQ := GetSXENum("VDU","VDU_NUMSEQ")
VDU->VDU_DATENV := ddatabase
ConfirmSX8()
MsUnlock()

Return