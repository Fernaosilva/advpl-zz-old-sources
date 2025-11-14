#INCLUDE "Protheus.ch"
#INCLUDE "MATA134.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMATA134   บAutor  ณMarcelo Custodio	 บ Data ณ  15/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gera os arquivos para carga inicial na Webb da integracao. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Compras X ACC.                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function MATA134()
Local cQuery   := ""
Local cAlias   := GetNextAlias()
Local cFile    := ""
Local nHdl     := 0
Local nHdl2	   := 0	
Local cHedCTT  := "AวรO;LOGIN;CENTRO DE CUSTO;ENDEREวO DE ENTREGA"
Local aFldCTT  := {"'I'","cUsrMaster","CTT_CUSTO","SM0->M0_CODIGO+SM0->M0_CODFIL+'E'"}
Local cHedSAH  := "UOMREFITEM;UOMNAME;UOMSYMBOL"
Local aFldSAH  := {"AH_UNIMED","AH_UMRES"}
Local cHedSE4  := "COD_CONDICAO_PAGAMENTO;DESCRICAO"
Local aFldSE4  := {"E4_CODIGO","E4_DESCRI"}
Local cHedENT  := "CTYPE;CSTREET;CSTREET2;CITY;CSTATE;CZIP;COUNTRY;ADDRESSID"
Local aFldENT  := {"M0_CODIGO+M0_CODFIL+'E'","M0_ENDENT","M0_COMPENT","M0_CIDENT","M0_ESTENT","M0_CEPENT","cPaisLoc","M0_CODIGO+M0_CODFIL+'E'"}
Local cHedCOB  := "CTYPE;CSTREET;CSTREET2;CITY;CSTATE;CZIP;COUNTRY;CNAME;CTELEPHONE;CFAX;CEMAIL;CMAILSTATION"
Local aFldCOB  := {"M0_CODIGO+M0_CODFIL+'F'","M0_ENDCOB","M0_COMPCOB","M0_CIDCOB","M0_ESTCOB","M0_CEPCOB","cPaisLoc","M0_CODIGO+M0_CODFIL+'F'","M0_TEL","M0_FAX"}
Local cHedUsr  := "SYS_OPERACAO;P_ACEITAEMAIL;P_FABRICANTE;P_DISTRIBUIDOR;P_CATEGORIA;P_SEGMENTO;P_WEBSITE;P_FK_RAMOATIV_ID;P_PEDIDOMIN;P_CNPJ;P_INSCMUNICIPAL;P_INSCESTADUAL;P_RAZAOSOCIAL;P_NOMEFANTASIA;P_ISENTOINSCMUN;P_ISENTOINSCEST;P_TP_ID;P_ORG_ID;U_NOME;U_SOBRENOME;U_SEXO;U_EMAIL;U_USUARIO;U_SENHA;U_LEMBRETESENHA;U_DATCADASTRO;U_SUPERIOR_LOGIN;U_FK_CARGO_ID;U_FK_DEPARTAMENTO_ID;U_FK_PRODUTO_ID;U_FK_PERFIL_ID;U_MASTER;E_NOME;E_TIPOLOGRADOURO (Fixo);E_LOGRADOURO;E_NUMERO;E_COMPLEMENTO;E_BAIRRO;E_MUNICIPIO;E_PAIS;E_CEP;E_ENDFATURAMENTO;E_ENDENTREGA;E_NOMECONTATO;E_SOBRENOMECONTATO;E_CODAREATEL;E_TELEFONE;E_RAMAL;E_CODAREACEL;E_CELULAR;E_CODAREAFAX;E_FAX;E_EMAIL;E_FK_UF_ID;T1_TIPO;T1_CODAREA;T1_NUMERO;T1_RAMAL;T2_TIPO;T2_CODAREA;T2_NUMERO;T2_RAMAL;T3_TIPO;T3_CODAREA;T3_NUMERO;T3_RAMAL;U_CODIGOEXTERNO (C๓digo Fornecedor no ERP)"
Local nx       := 0
Local aAreaAnt := GetArea()
Local aAreaSM0 := SM0->(GetArea())
Local aUsr     := {}
Local cUsrSup  := ""
Local lProcCom := .F.
Local cNome    := ""
Local cSobreNome := ""

//Configuracao parametro
Private cUsrMaster := "ADMTOTVS"
Private cAmbProd   := "586"
Private cAmbPerfil := ""
Private cFilNome := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Carrega as perguntas selecionadas			ณ
//ณ												ณ
//ณ mv_par01  C.Custo De     					ณ
//ณ mv_par02  C.Custo Ate						ณ
//ณ mv_par03  Un. medida De 					ณ
//ณ mv_par04  Un. medida Ate					ณ
//ณ mv_par05  Un. medida De 					ณ
//ณ mv_par06  Un. medida Ate					ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If (Pergunte("MTA134",.T.))
	//Monta a query para importacao dos dados do Centro de Custo
	cFile  := "xmlacc/csv/"+cEmpAnt+cFilAnt+"_"+Dtos(MsDate())+StrTran(Substr(Time(),1,8),":","")+"CTT.CSV"
	nHdl   := FCREATE(cFile)
	
	cQuery := "SELECT CTT.R_E_C_N_O_ AS RECNO FROM " +RetSQLName("CTT") + " CTT WHERE "
	cQuery += "CTT.CTT_FILIAL = '" + xFilial("CTT") + "' AND "                
	cQuery += "CTT.CTT_CUSTO >='" +MV_PAR01+"' AND "                
	cQuery += "CTT.CTT_CUSTO <='" +MV_PAR02+"' AND "                
	cQuery += "CTT.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery( cQuery ) 
	dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAlias, .F., .T. )
	Fwrite(nHdl,cHedCTT+Chr(13)+Chr(10))
	
	While !(cAlias)->(Eof())
		CTT->(dbGoto((cAlias)->RECNO))
		cFilNome := ""		
		If !Empty(CTT->CTT_FILIAL)
			If SM0->(dbSeek(cEmpAnt+CTT->CTT_FILIAL))
				cFilNome := SM0->M0_FILIAL
			EndIf
		Else
			If SM0->(dbSeek(cEmpAnt))
				cFilNome := SM0->M0_FILIAL
			EndIf	
		Endif	
		For nx:=1 to len(aFldCTT)
			If nx<len(aFldCTT)
				Fwrite(nHdl,CTT->&(aFldCTT[nx])+";")
			Else
				Fwrite(nHdl,CTT->&(aFldCTT[nx]))
			EndIf
		Next
		Fwrite(nHdl,Chr(13)+Chr(10))
		(cAlias)->(dbSkip())
	EndDo	
	FCLOSE(nHdl)	
	(cAlias)->(dbCloseArea())
	
	//Monta a query para importacao dos dados da unidade de medida
	cFile  := "xmlacc/csv/"+cEmpAnt+cFilAnt+"_"+Dtos(MsDate())+StrTran(Substr(Time(),1,8),":","")+"SAH.CSV"
	nHdl   := FCREATE(cFile)
	
	cQuery := "SELECT SAH.R_E_C_N_O_ AS RECNO FROM " +RetSQLName("SAH") + " SAH WHERE "
	cQuery += "SAH.AH_FILIAL = '" + xFilial("SAH") + "' AND "
	cQuery += "SAH.AH_UNIMED >= '" + MV_PAR03 + "' AND "
	cQuery += "SAH.AH_UNIMED <= '" + MV_PAR04 + "' AND "
	cQuery += "SAH.D_E_L_E_T_ = ' '"	
	cQuery := ChangeQuery( cQuery ) 	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAlias, .F., .T. )	
	Fwrite(nHdl,cHedSAH+Chr(13)+Chr(10))
	
	While !(cAlias)->(Eof())
		SAH->(dbGoto((cAlias)->RECNO))	
		For nx:=1 to len(aFldSAH)
			If nx<len(aFldSAH)
				Fwrite(nHdl,SAH->&(aFldSAH[nx])+";")
			Else
				Fwrite(nHdl,SAH->&(aFldSAH[nx]))		
			EndIf
		Next
		Fwrite(nHdl,Chr(13)+Chr(10))
		(cAlias)->(dbSkip())
	EndDo	
	FCLOSE(nHdl)	
	(cAlias)->(dbCloseArea())
	
	//Monta a query para importacao dos dados da condicao de pagto
	cFile  := "xmlacc/csv/"+cEmpAnt+cFilAnt+"_"+Dtos(MsDate())+StrTran(Substr(Time(),1,8),":","")+"SE4.CSV"
	nHdl   := FCREATE(cFile)	
	cQuery := "SELECT SE4.R_E_C_N_O_ AS RECNO FROM " +RetSQLName("SE4") + " SE4 WHERE "
	cQuery += "SE4.E4_FILIAL = '" + xFilial("SE4") + "' AND "
	cQuery += "SE4.E4_CODIGO >= '" +MV_PAR05+"' AND "
	cQuery += "SE4.E4_CODIGO <= '" +MV_PAR06+"' AND "
	cQuery += "SE4.D_E_L_E_T_ = ' '"	
	cQuery := ChangeQuery( cQuery ) 
	dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAlias, .F., .T. )	
	Fwrite(nHdl,cHedSE4+Chr(13)+Chr(10))
	
	While !(cAlias)->(Eof())
		SE4->(dbGoto((cAlias)->RECNO))	
		For nx:=1 to len(aFldSE4)
			If nx<len(aFldSE4)
				Fwrite(nHdl,SE4->&(aFldSE4[nx])+";")
			Else
				Fwrite(nHdl,SE4->&(aFldSE4[nx]))		
			EndIf
		Next
		Fwrite(nHdl,Chr(13)+Chr(10))
		(cAlias)->(dbSkip())
	EndDo	
	FCLOSE(nHdl)	
	(cAlias)->(dbCloseArea())
	
	//--------- Monta o arquivo de Endereco de entrega/cobranca do SM0
	cFile  := "xmlacc/csv/"+cEmpAnt+cFilAnt+"_"+Dtos(MsDate())+StrTran(Substr(Time(),1,8),":","")+"ENT.CSV"
	nHdl   := FCREATE(cFile)
	cFile2 := "xmlacc/csv/"+cEmpAnt+cFilAnt+"_"+Dtos(MsDate())+StrTran(Substr(Time(),1,8),":","")+"FAT.CSV"
	nHdl2  := FCREATE(cFile2)
	
	Fwrite(nHdl,cHedENT+Chr(13)+Chr(10))
	Fwrite(nHdl2,cHedCOB+Chr(13)+Chr(10))
	
	SM0->(dbSetOrder(1))
	SM0->(dbSeek(cEmpAnt))
	While SM0->(!Eof()) .And. SM0->M0_CODIGO==cEmpAnt
		If !Empty(SM0->M0_ENDENT)
			For nx:=1 to len(aFldENT)
				If nx<len(aFldENT)
					Fwrite(nHdl,SM0->&(aFldENT[nx])+";")
				Else
					Fwrite(nHdl,SM0->&(aFldENT[nx]))		
				EndIf
			Next
			Fwrite(nHdl,Chr(13)+Chr(10))
		EndIf
		If !Empty(SM0->M0_ENDCOB)
			For nx:=1 to len(aFldCOB)
				If nx<len(aFldCOB)
					Fwrite(nHdl2,SM0->&(aFldCOB[nx])+";")
				Else
					Fwrite(nHdl2,SM0->&(aFldCOB[nx]))		
				EndIf
			Next
			Fwrite(nHdl2,Chr(13)+Chr(10))
		EndIf
		SM0->(dbSkip())
	EndDo
EndIf	
FCLOSE(nHdl)
FCLOSE(nHdl2)
RestArea(aAreaSM0)
RestArea(aAreaAnt)

Aviso(STR0001,STR0002,{STR0003}) //"Acc"#"Arquivos gerados com sucesso no diret๓rio XMLACC/CSV."#"Ok"
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCampoVazioบAutor  ณMarcelo Custodio	 บ Data ณ  12/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Se valor vazio, preenche com N/A.                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Compras X CAAS.								  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CampoVazio(cValor)
Return If(Empty(cValor),"N/A",cValor)