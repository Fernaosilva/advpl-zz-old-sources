#INCLUDE "PROTHEUS.CH" 
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  ЁSINTTSS   Ё Autor ЁMarcos Kato            Ё Data Ё23.08.2009Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁProcessamento dos documentos fiscais para o Sintegra via TSS ╠╠
╠╠Ё          Ё(Web Service)                                                ╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   ЁNenhum                                                      Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁNenhum                                                      Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё   DATA   Ё Programador   ЁManutencao Efetuada                         Ё╠╠
╠╠цддддддддддедддддддддддддддеддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё          Ё               Ё                                            Ё╠╠
╠╠юддддддддддадддддддддддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function SintTSS(aParTSF)
Local cCdIdEnt :="", cCdIdPart:="", cDtIni   :="", cDtFim   :="", cContato :="", cMsg     :="", cUFIdEnt :=""
Local cQrySpd  :="", cQrySpd2 :="", cQrySpd3 :="", cQrySpd4 :="", cQrySpd5 :="", cQrySpd6 :="", cQrySpd7 :="", cQrySpd8 :=""
Local cDtMinMax:="", cCnpjCPF :="", cIE      :="", cUF      :="", cNFID    :="", cNumero  :="", cNFisc   :="", cSerie   :=""
Local cCFOP    :="", cModelo  :="", cCST     :="", cNumIni  :="", cNumFim  :="", cSituac  :="", cTpFrt   :="", cSubSer  :="", cCodIte  :=""
Local cOriCst  :="", cCodCli  :="", cTipRec  :="", cEmit    :="", cAlqImp  :="", cVarObs  :="", cNumExp  :="", cSerExp  :="" 
Local nQtdIte  := 0, nBase    := 0,	nVlr     := 0, nVlrFrt  := 0, nVlrSeg  := 0, nVlrDsp  := 0,	nVlrDes  := 0, nVlrTot  := 0
Local nNatOper := 0, nGer60ID := 0, nGer60R  := 0, nGer61R  := 0, nGerInv  := 0, nGerNFP  := 0, nTipNot  := 0
Local nVlrIpi  := 0, nOutIpi  := 0,	nIseIpi  := 0, nBSIcms  := 0, nAliqICMS:= 0, nIcmsRet := 0
Local nCountR50:= 0, nCountR51:= 0, nCountR53:= 0, nCountR54:= 0, nCountR55:= 0, nCountR56:= 0, nCountR57:= 0, nCountR60:= 0, nCountR61:= 0
Local nCountI61:= 0, nCountR70:= 0, nCountR71:= 0, nCountR76:= 0, nCountR77:= 0, nCountM60:= 0, nCountD60:= 0, nCountI60:= 0
Local nCountR74:= 0, nCountR75:= 0, nCountA60:= 0, nCountR85:= 0, nCountR86:= 0, nCountR88:= 0, nCount   := 0
Local lR54     := .F., lR75     := .F., lR77     := .F.  
Local lConv76  := .F.//Gera Registro 61I (Convenio 76)
Local lNFProd  := .F.//Gera NF Produtor
Local lGerR70  := .F., lPais    := .F., lTpCarga := .F.

Local aTRBs    :={}, aDtMinMax:={},aComexPais:={},aComexCarg:={}
Private aProdReg :={}, aProdR74 :={}


If Len(aParTSF)>0
	aTrbs	:=	SPEDTrbs(aParTsf[1][11])//Funcao que monta a estrutura das tabelas temporarias
	//===========================================================
	//Parametros
	//===========================================================
	cCdIdEnt:=aParTSF[1][1]       	//IDENT
	cDtIni  :=DTOS(aParTSF[1][2]) 	//DATAINI
	cDtFim  :=DTOS(aParTSF[1][3]) 	//DATAFIM
	nNatOper:=aParTSF[1][7]       	//NATOPER
	nGer60ID:=aParTSF[1][8] 		//GER60ID
	nGer60R :=aParTSF[1][9] 		//GER60R
	nGer61R :=aParTSF[1][10] 		//GER61R
	nGerInv :=aParTSF[1][11] 		//GERINV
	nGerNFP :=aParTSF[1][12] 		//GERNFP
	nTipNot :=aParTSF[1][13]		//TIPNOT
	cContato:=aParTSF[1][14]		//CONTATO
	DbSelectArea("SPED001")
	SPED001->(Dbsetorder(1))
	If DbSeek(cCdIdEnt)
		cUFIdEnt:=SPED001->UF
	Endif
	
	MemoWrite(aParTSF[1][16],"Iniciando GeraГЦo...")//CFILEMSG.MSG
	//Determina nome do arquivo de retorno e do arquivo de LOG do metodo
	cFileLog  := Alltrim(aParTSF[1][15])+"_LOGS.log"
	
	
	
	aParTSF[1][17] += "Geracao do arquivo de retorno iniciada em " + Time() + CHR(13)+CHR(10)//CTXTLOG
	//===========================================================
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁMonta Registro Tipo 50R, 51R, 53R , 54R, R61, I61, R70, R71, R76 e R77                    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	//Tabela SPED001 - Cadastro da Entidade (Chave: ID_ENT)                                      Ё
	//Tabela SPED003 - Cadastro de participantes (Chave: ID_ENT+ID_PART)                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	
	cQrySpd:=" SELECT DISTINCT S001.ID_ENT, S001.CNPJ CNPJENT, S001.CPF CPFENT, S001.IE IEENT, S003.ID_PART, S003.NOME ,S003.CNPJ,S003.CPF,S003.IE,S003.COD_MUN "
	cQrySpd+=" FROM SPED001 S001, SPED003 S003 "
	cQrySpd+=" WHERE S001.ID_ENT = '"+cCdIdEnt+"' "
	cQrySpd+=" AND S001.ID_ENT=S003.ID_ENT "
	cQrySpd+=" AND S003.D_E_L_E_T_='' "
	cQrySpd+=" AND S001.D_E_L_E_T_='' "
	cQrySpd+=" ORDER BY S003.ID_PART "
	cQrySpd:= ChangeQuery(cQrySpd)
	If Select("SPEDSIN")<>0
		SPEDSIN->(dbCloseArea())
	EndIf
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySpd),"SPEDSIN")
	//============================================
	//ParБmetros
	//============================================
	//TIPNOT  - Nota Fiscal            (1-Entrada|2-SaМda|3-Ambas)
	//GER60ID - Gera Reg.60I e Reg.60D (1-Nao|2-Sim)
	//GER60R  - Gera Reg.60R           (1-Nao|2-Sim)
	//GER61R  - Gera Reg 61R           (1-Nao|2-Sim)
	//GERINV  - Gera Inventario        (1-Nao|2-Sim)
	//GERNFP  - Gera NF Produtor-Mod.04(1-Nao|2-Sim)
	//============================================
	lNFProd:=IIf(nGerNfp==2,.T.,.F.)//GERNFP - "Gera NF Produtor - Mod. 4 (Convenio 76)"
	//===================================================================================================
	//CriaГЦo das Tabelas caso nЦo exista no Banco de Dados
	//===================================================================================================
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//SPED004-Identificacao dos documentos fiscais			                                     Ё
	//Chave: ID_ENT+CODITE                                                                       Ё
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	If Select("SPED004")==0
		LoadDicSPED("SPED004")
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Tabela SPED008 - ServiГo de administraГЦo dos documentos fiscais - Cabecalho               Ё
	//Chave: ID_ENT+NFID                                                                         Ё
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	If Select("SPED008")==0
		LoadDicSPED("SPED008")
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Tabela SPED008A - ServiГo de administraГЦo dos documentos fiscais - Itens                  Ё
	
	//Chave: ID_ENT+NFID+NUMITE+CODITE                                                           Ё
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	If Select("SPED008A")==0
		LoadDicSPED("SPED008A")
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//SPED015-Complementos de cargas transportadas dos documentos fiscais                        Ё
	//Chave: ID_ENT+NFID                                                                         Ё
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	If Select("SPED015")==0
		LoadDicSPED("SPED015")
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//SPED015B-Identificacao dos documentos fiscais			                                     Ё
	//Chave: ID_ENT+NFID+SERIE+NUMERO+DTOS(DTEMIS)                                               Ё
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	If Select("SPED015B")==0
		LoadDicSPED("SPED015B")
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Tabela SPED023 - Tributos declarados dos documentos fiscais                                Ё
	//Chave: ID_ENT+NFID+NUMITE+TPTRIB                                                           Ё
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	If Select("SPED023")==0
		LoadDicSPED("SPED023")
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Tabela SPED025 - Informacao complementar e documento de arrecadacao referenciado ao        Ё
	//documento fiscal                                                                           Ё
	//Chave: ID_ENT+NFID+CODIGO                                                                  Ё
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	If Select("SPED025")==0
		LoadDicSPED("SPED025")
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Tabela SPED031 - Informacoes complementares  de itens de documentos fiscais que            Ё
	//identifiquem operacoes com medicamentos                                                    Ё
	//Chave: ID_ENT+NFID+NUMITE                                                                  Ё
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©	
	If Select("SPED031")==0
		LoadDicSPED("SPED031")
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Tabela SPED033 - informacoes complementares de itens de documentos fiscais que identi-     Ё
	//fiquem operacoes com veiculos novos                                                        Ё
	//Chave: ID_ENT+NFID+NUMITE                                                                  Ё
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	If Select("SPED033")==0
		LoadDicSPED("SPED033")
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Tabela SPED039 - Informacoes sobre ECF                                                     Ё
	//Chave: ID_ENT+CAIXA                                                                        Ё
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	If Select("SPED039")==0
		LoadDicSPED("SPED039")
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Tabela SPED039A - Informacoes sobre a reducao Z do ECF                                     Ё
	//Chave: ID_ENT+CAIXA+DToS(DTRED)                                                            Ё
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	If Select("SPED039A")==0
		LoadDicSPED("SPED039A")
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Tabela SPED040 - Informacoes sobre os totalizadores parciais da reducao Z (SUBTOTAIS)      Ё
	//Chave: ID_ENT+CAIXA+DToS(DTRED)+CODTOT+SEQ                                                 Ё
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	If Select("SPED040")==0
		LoadDicSPED("SPED040")
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Tabela SPED040A - Informacoes sobre os totalizadores parciais da reducao Z (ITENS)         Ё
	//Chave: ID_ENT+CXID+DToS(DTRED)+NUMDOC+CODITE+CODTOT                                        Ё
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	If Select("SPED040A")==0
		LoadDicSPED("SPED040A")
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Tabela SPED043 - Inventario                                                                Ё
	//Chave: ID_ENT+DToS(DTINV)+CODITE                                                           Ё
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	If Select("SPED043")==0
		LoadDicSPED("SPED043")
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Tabela SPED080 - Informacoes de Exportacoes                                               Ё
	//Chave: ID_ENT+NRODE+DToS(DTDE)                                                            Ё
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	If Select("SPED080")==0
		LoadDicSPED("SPED080")
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Tabela SPED081 - Documentos Fiscais de Exportacao                                          Ё
	//Chave: ID_ENT+NRODE+DToS(DTDE)+NFID+NUMITE                                                 Ё
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	If Select("SPED081")==0
		LoadDicSPED("SPED081")
	Endif
	//===================================================================================================
	
	If SPEDSIN->(!Eof())
		aParTSF[1][17] += Replicate("=",50)+CHR(13)+CHR(10)
		aParTSF[1][17]+="INCONSISTENCIA"+CHR(13)+CHR(10)
		aParTSF[1][17]+= Replicate("=",50)+CHR(13)+CHR(10)
		Do While SPEDSIN->(!Eof())
			cCdIdPart	:= SPEDSIN->ID_PART
			cCnpjCPF 	:= Iif(Empty(SPEDSIN->CNPJ),SPEDSIN->CPF,SPEDSIN->CNPJ)
			cIEEntid   	:= SPEDSIN->IEENT
			cIE   	    := SPEDSIN->IE
			MemoWrite(aParTSF[1][16],"Processando Id Part: "+cCdIdPart)
			aDtMinMax:={}
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁAdiciona no array a menor e a maior nota fiscal gerado no dia referente a entidade e ao   Ё
			//Ёparticipante                                                                              Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cDtMinMax:=" SELECT S008.DTEMIS,MIN(S008.NUMERO) NUMINI,MAX(S008.NUMERO) NUMFIM "
			cDtMinMax+=" FROM SPED008 S008,SPED008A S008A,SPED023 S023 "
			cDtMinMax+=" WHERE S008.DTEMIS BETWEEN '"+cDtIni+"' AND '"+cDtFim+"' "
			cDtMinMax+=" AND S008.ID_ENT = '"+cCdIdEnt+"' "
			cDtMinMax+=" AND S008.IDPART = '"+cCdIdPart+"' "
			cDtMinMax+=" AND S008.ID_ENT  =S008A.ID_ENT "
			cDtMinMax+=" AND S008.NFID =S008A.NFID "
			If nNatOper==1
				cDtMinMax+="AND (S008A.CFOP LIKE '6%' AND S023.TPTRIB='02' AND S023.VLR>0 OR SUBSTRING(S008A.CFOP,1,1) <= '4' )" "
			ElseIf nNatOper==2
				cDtMinMax+="AND S008A.CFOP LIKE '6%'  OR SUBSTRING(S008A.CFOP,1,1) <= '4' "
			Else
				cDtMinMax+="AND (S008A.CFOP LIKE '5%' OR S008A.CFOP LIKE '6%' OR S008A.CFOP LIKE '7%' OR SUBSTRING(S008A.CFOP,1,1) <= '4') "
			EndIf
			cDtMinMax+=" AND S008A.NFID=S023.NFID "
			cDtMinMax+=" AND S008A.NUMITE=S023.NUMITE "
			cDtMinMax+=" AND S008.D_E_L_E_T_='' "
			cDtMinMax+=" AND S008A.D_E_L_E_T_='' "
			cDtMinMax+=" AND S023.D_E_L_E_T_='' "
			cDtMinMax+=" GROUP BY S008.DTEMIS "
			cDtMinMax:=ChangeQuery(cDtMinMax)
			If Select("DTMINMAX")<>0
				DTMINMAX->(dbCloseArea())
			EndIf
			
			aDtMinMax:={}
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cDtMinMax),"DTMINMAX")
			If DTMINMAX->(!Eof())
				Do While DTMINMAX->(!Eof())
					//Adiciona se nao encontrar a data de emissao no array a menor e a maior NF gerada
					If aScan(aDtMinMax,{|x| AllTrim(x[1])==DTMINMAX->DTEMIS})==0
						Aadd(aDtMinMax,{DTMINMAX->DTEMIS,DTMINMAX->NUMINI,DTMINMAX->NUMFIM})
					Endif
					DTMINMAX->(DbSkip())
				End
			Endif
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁMonta Registro Tipo 50R, 51R, 53R , 54R, R61, I61, R70, R71, R76 e R77                    Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			//Valores TPTRIB - Tabela SPED023                                                            Ё
			//01=ICMS,02=ICMS/ST,03-IPI,04=ISS,05=PIS,06=PIS/ST,07=COFINS,08=COFINS/ST,09=IR,10=PREV     Ё
			//ICMS/ICMS ST     - Valor CST 20/40/41 = ICMS isento                                        Ё
			//                 - Valor CST 90       = Outras                                             Ё
			//IPI              - Valor CST 02/52    = IPI isento                                         Ё
			//PIS/PIS ST       - Valor CST 07       = PIS isento                                         Ё
			//COFINS/COFINS ST - Valor CST 07       = COFINS isento                                      Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cQrySpd2:=" SELECT S008A.ID_ENT,S008.IDPART,S008A.NFID,S008.DTEMIS,S008.TPOPER,S008.NUMERO,S008.SERIE,S008.SUBSER,S008A.NUMITE,S008.MODELO, "
			cQrySpd2+=" S008.UF, S008.DTES, S008.EMIT, S008.SITUAC, S008.CIFFOB, S008.CODCLI,S008.TIPREC,S008.TPFRT,S008.VLRFRT,S008.VLRSEG,S008.VLRDESP, "
			cQrySpd2+=" S008A.QTD, S008A.VLRTOTAL,S008.VLRMERC, S008A.VLRDESC,S008A.CFOP,S008A.CODITE, S008A.CODMUN, "
			cQrySpd2+=" COALESCE(S023.TPTRIB,'00') TPTRIB,COALESCE(S023.CST,'00') CST, "
			cQrySpd2+=" COALESCE(S023.BASE,0) BASE,COALESCE(S023.ALIQ,0) ALIQ, COALESCE(S023.VLR,0) VLR "
			cQrySpd2+=" FROM SPED008 S008,SPED008A S008A,SPED023 S023 "
			cQrySpd2+=" WHERE S008.DTEMIS BETWEEN '"+cDtIni+"' AND '"+cDtFim+"' "
			cQrySpd2+=" AND S008.ID_ENT = '"+cCdIdEnt+"' "
			cQrySpd2+=" AND S008.IDPART = '"+cCdIdPart+"' "
			//TIPNOT-"Tipo da Nota"
			If nTipNot==1 //Entrada
				cQrySpd2+="AND S008.TPOPER='0' "
			ElseIf nTipNot==2 //SaМda
				cQrySpd2+="AND S008.TPOPER='1' "
			Endif
			cQrySpd2+=" AND S008.ID_ENT  =S008A.ID_ENT "
			cQrySpd2+=" AND S008.NFID =S008A.NFID "
			If nNatOper==1
				cQrySpd2+="AND (S008A.CFOP LIKE '6%' AND S023.TPTRIB='02' AND S023.VLR>0  OR SUBSTRING(S008A.CFOP,1,1) <= '4' )"
			ElseIf nNatOper==2
				cQrySpd2+="AND (S008A.CFOP LIKE '6%'  OR SUBSTRING(S008A.CFOP,1,1) <= '4') "
			Else
				cQrySpd2+="AND (S008A.CFOP LIKE '5%' OR S008A.CFOP LIKE '6%' OR S008A.CFOP LIKE '7%' OR SUBSTRING(S008A.CFOP,1,1) <= '4' )"
			EndIf
			cQrySpd2+=" AND S008A.NFID=S023.NFID "
			cQrySpd2+=" AND S008A.NUMITE=S023.NUMITE "
			cQrySpd2+=" AND S008.D_E_L_E_T_='' "
			cQrySpd2+=" AND S008A.D_E_L_E_T_='' "
			cQrySpd2+=" AND S023.D_E_L_E_T_='' "
			cQrySpd2+=" ORDER BY S008A.NFID,S008.DTEMIS,S008.UF,S008.MODELO,S008.SERIE,S008.NUMERO,S008A.CFOP,S023.ALIQ "
			cQrySpd2:=ChangeQuery(cQrySpd2)
			If Select("SPEDSIN2")<>0
				SPEDSIN2->(dbCloseArea())
			EndIf
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySpd2),"SPEDSIN2")
			If SPEDSIN2->(!Eof())
				cNFID:=""
				Do While SPEDSIN2->(!Eof())
					cUF    := SPEDRetEst(Substr(SPEDSIN2->CODMUN,1,2))
					cNFisc :=Iif(Len(ALLTRIM(SPEDSIN2->NUMERO))>6,RIGHT(ALLTRIM(SPEDSIN2->NUMERO),6),ALLTRIM(SPEDSIN2->NUMERO))
					cSerie :=SPEDSIN2->SERIE
					cSubSer:=SPEDSIN2->SUBSER
					cDtEmis:=SPEDSIN2->DTEMIS
					cCFOP  :=SPEDSIN2->CFOP
					cModelo:=Alltrim(SPEDSIN2->MODELO)
					cSituac:=SPEDSIN2->SITUAC
					cTpTrib:=Alltrim(SPEDSIN2->TPTRIB)   
                    cOriCST:=Iif(Len(ALLTRIM(SPEDSIN2->CST))>2,Substr(ALLTRIM(SPEDSIN2->CST),1,1),"0")//"0-Nacional","1-Estrangeira Importacao direta","2-Estrangeira Adquirida no Mercado Interno"
					cCST   :=Iif(Len(ALLTRIM(SPEDSIN2->CST))>2,RIGHT(ALLTRIM(SPEDSIN2->CST),2),ALLTRIM(SPEDSIN2->CST))
					cNumIte:=SPEDSIN2->NUMITE
					cSituac:=Alltrim(SPEDSIN2->SITUAC)
					cTpFrt :=Alltrim(SPEDSIN2->TPFRT)
					cCodIte:=SPEDSIN2->CODITE
					cCodCli:=SPEDSIN2->CODCLI
					cTipRec:=SPEDSIN2->TIPREC
					cEmit  :=SPEDSIN2->EMIT
					nQtdIte:=SPEDSIN2->QTD
					cAlqImp:=STRZERO(SPEDSIN2->ALIQ,5)
					nBase  :=SPEDSIN2->BASE
					nVlr   :=SPEDSIN2->VLR
					nVlrFrt:=SPEDSIN2->VLRFRT
					nVlrSeg:=SPEDSIN2->VLRSEG
					nVlrDsp:=SPEDSIN2->VLRDESP
					nVlrDes:=SPEDSIN2->VLRDESC
					nVlrTot:=SPEDSIN2->VLRTOTAL
					IF cNFID<>SPEDSIN2->NFID
						//здддддддддддддддддддддд©
						//ЁMonta Registro Tipo 55Ё
						//юдддддддддддддддддддддды
						cQrySpd3:=" SELECT ID_ENT, NFID, CODIGO, CODAUT, CODMOD, DTPGTO,UF,NUMDOC,VLR,DTVCTO, DTPGTO, UFST,MAFTGER, NUMCONV, BANCO, AGENCIA "
						cQrySpd3+=" FROM SPED025 "
						cQrySpd3+=" WHERE ID_ENT = '"+cCdIdEnt+"' "
						cQrySpd3+=" AND NFID = '"+SPEDSIN2->NFID+"'"
						cQrySpd3+=" AND CODIGO = '"+cNFisc+"'"
						cQrySpd3+=" AND CODMOD = '1' "//0=DOCUMENTO ESTADUAL DE ARRECADACAO, 1=GNRE
						cQrySpd3+=" AND DTPGTO BETWEEN '"+cDtIni+"' AND '"+cDtFim+"' "
						cQrySpd3+=" AND D_E_L_E_T_='' "
						cQrySpd3+=" ORDER BY ID_ENT, NFID, CODIGO"
						cQrySpd3:=ChangeQuery(cQrySpd3)
						If Select("SPEDSIN3")<>0
							SPEDSIN3->(dbCloseArea())
						EndIf
						dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySpd3),"SPEDSIN3")           
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//ЁGrava Registro Tipo R55 - GNRE                                 Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If Select("R55")>0 .And. SPEDSIN3->(!Eof())
							MemoWrite(aParTSF[1][16],"*****Processando Registro R55*****")
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Indice da tabela temporaria R55                                                            Ё
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//DTOS(A55_DATPAG)                                                                           Ё
							//DTOS(A55_DATPAG)+A55_CNPJ                                                                  Ё
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							Do While SPEDSIN3->(!Eof())
								DbSelectArea("R55")
								R55->(DbSetOrder(2))
								R55->(DbGoTop())
								If !R55->(DbSeek(SPEDSIN3->DTPGTO+cCnpjCpf))//DTOS(A55_DATPAG)+A55_CNPJ
								
									nCountR55++
									RecLock("R55",.T.)
									cCnpjEntid	:= Iif(Empty(SPEDSIN->CNPJENT),SPEDSIN->CPFENT,SPEDSIN->CNPJENT)
									R55->A55_CNPJ	:=	cCnpjEntid
									R55->A55_IE		:=	Iif("ISENT"$cIE,"INEXISTENTE",cIE)
									R55->A55_DATPAG	:=	STOD(SPEDSIN3->DTPGTO)
									R55->A55_UFSUBS	:=	SPEDSIN3->UFST
									R55->A55_UFFAV	:=	SPEDSIN3->UF
									R55->A55_BANCO	:=	SPEDSIN3->BANCO
									R55->A55_AGENC	:=	SPEDSIN3->AGENCIA
									R55->A55_NUMERO	:=	Iif(!Empty(SPEDSIN3->CODAUT),Replicate("0",20-Len(Alltrim(SPEDSIN3->CODAUT)))+Alltrim(SPEDSIN3->CODAUT),Strzero(val(SPEDSIN3->NUMERO),20))
									R55->A55_VALOR	:=	SPEDSIN3->VLR
									R55->A55_VENCTO	:=	STOD(SPEDSIN3->DTVCTO)
									R55->A55_CONVEN	:=	SPEDSIN3->NUMCONV
									R55->A55_MESANO	:=  SPEDSIN3->MAFTGER
									R55->(MsUnlock())
								Endif
								SPEDSIN3->(DbSkip())
							End
						Endif
					Endif
					cNFID:=SPEDSIN2->NFID
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁGrava Registro Tipo R50 - Notas Fiscais Modelo 1/1A - ICMS     Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If Select("R50")>0
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Indice da tabela temporaria R50                                                            Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//DTOS(A50_EMISS)                                                                            Ё
						//A50_CNPJ+A50_IE                                                                            Ё
						//A50_CNPJ+A50_NFISC+A50_SERIE+A50_CFOP+StrZero(A50_ALQICM,5,2)                              Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//======================================================================
						//Modelos
						//======================================================================
						//Modelo 01 - Nota Fiscal
						//Modelo 04 - Nota Fiscal de Produtor
						//Modelo 06 - Nota Fiscal/Conta de Energia ElИtrica
						//Modelo 21 - Nota Fiscal de Servico de Comunicacao
						//Modelo 22 - Nota Fiscal de Servico de Telecomunicacao
						//Modelo 55 - Nota Fiscal Eletronica
						//======================================================================
						//Codigo da Situacao do Documento
						//======================================================================
						//02 - Cancelado
						//03 - Cancelado ExtemporБneo
						//======================================================================
						DbSelectArea("R50")
						R50->(dbSetOrder(3))
						R50->(DbGoTop())
						IF cModelo$"01|06|21|22|55"+Iif(lNFProd,"|04","") .And. Left(cCFOP,1)>="5"
							If !R50->(DbSeek(cCnpjCPF+cNFisc+cSerie+cCFOP+cAlqImp))
								MemoWrite(aParTSF[1][16],"*****Processando Registro R50*****")
								If Left(cCFOP,1)=="5" .And. cUFIdEnt<>cUF
									aParTSF[1][17]+= "Para CFOP iniciados por 5, UF deve ser iguala do informante. Registro R50 - CNPJ: "
									aParTSF[1][17]+= cCnpjCPF+" NЗmero NF: "+cNFisc+" SИrie NF: "+cSerie+" CFOP: "+cCFOP+CHR(13)+CHR(10)
								ElseIf cModelo$"21/22" .aND. Left(cCFOP,1)>="5"
									aParTSF[1][17]+= "Para Modelo: "+cModelo+" a CFOP deverА ser somente de Entrada. Registro R50 - CNPJ: "
									aParTSF[1][17]+= cCnpjCPF+" NЗmero NF: "+cNFisc+"SИrie NF: "+cSerie+" CFOP: "+cCFOP+CHR(13)+CHR(10)
								Endif
								nCountR50++
								RecLock("R50",.T.)
								R50->A50_CNPJ  :=cCnpjCPF
								R50->A50_IE    :=cIE
								R50->A50_EMISS :=STOD(cDtEMis)
								R50->A50_UF    :=cUF
								R50->A50_MODELO:=cModelo
								R50->A50_SERIE :=cSerie
								R50->A50_NFISC :=cNFisc
								R50->A50_CFOP  :=cCFOP
								R50->A50_EMIT  :=IIF(Alltrim(cEmit)=="1","T","P")//0-Proprio|1-Terceiros
								R50->A50_VALTOT+=nVlrTot
								R50->A50_BSICM :=Iif(cTpTrib=="01".And.cCST=="00",nBase,0)
								R50->A50_VALICM:=Iif(cTpTrib=="01".And.cCST=="00",nVlr,0)
								R50->A50_ISENTO:=Iif(cTpTrib=="01".And.cCST$"30/40/41",nBase,0)
								R50->A50_OUTRAS:=Iif(cTpTrib=="01".And.cCST=="90",nBase,0)
								R50->A50_ALQICM:=cAlqImp
								R50->A50_SITUAC:=Iif(cSituac$"02/03","S","N")//S - Documento Cancelado|N - Documento Fiscal Normal
								R50->(MsUnlock())
							Else
								RecLock("R50",.F.)
								R50->A50_VALTOT+=nVlrTot
								R50->A50_BSICM +=Iif(cTpTrib=="01".And.cCST=="00",nBase,0)
								R50->A50_VALICM+=Iif(cTpTrib=="01".And.cCST=="00",nVlr,0)
								R50->A50_ISENTO+=Iif(cTpTrib=="01".And.cCST$"30/40/41",nBase,0)
								R50->A50_OUTRAS+=Iif(cTpTrib=="01".And.cCST=="90",nBase,0)
								R50->(MsUnlock())
							Endif
						Endif
					Endif
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁGrava Registro Tipo R51 - Nota Fiscal - IPI                    Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If Select("R51")>0
						//Soma Valor do Ipi, Outras valores IPI e Isencao do IPI
						nVlrIpi:=Iif(cTpTrib=="03".And.cCST$"00/50"      ,nVlr,0)
						nIseIpi:=Iif(cTpTrib=="03".And.cCST$"02/03/52/53",nBase,0)
						nOutIpi:=Iif(cTpTrib=="03".And.cCST$"49/99"      ,nBase,0)
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Indice da tabela temporaria R51                                                            Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Dtos(A51_EMISS)                                                                            Ё
						//Dtos(A51_EMISS)+A51_CNPJ+A51_NFISC+A51_SERIE+A51_CFOP                                      Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//======================================================================
						//Modelos
						//======================================================================
						//Modelo 01 - Nota Fiscal
						//Modelo 55 - Nota Fiscal Eletronica
						//======================================================================
						//Codigo da Situacao do Documento
						//======================================================================
						//02 - Cancelado
						//03 - Cancelado ExtemporБneo
						//======================================================================
						DbSelectArea("R51")
						R51->(dbSetOrder(2))
						R51->(DbGoTop())
						If (nVlrIpi+nOutIpi+nIseIpi)>0 .And. Alltrim(cModelo)$"01/55"
							If !R51->(DbSeek(cCnpjCPF+cNFisc+cSerie+cCFOP))
								MemoWrite(aParTSF[1][16],"*****Processando Registro R51*****")
								nCountR51++
								RecLock("R51",.T.)
								R51->A51_CNPJ  :=cCnpjCPF
								R51->A51_IE	   :=cIE
								R51->A51_EMISS :=STOD(cDtEMis)
								R51->A51_UF    :=cUF
								R51->A51_SERIE :=cSerie
								R51->A51_NFISC :=cNFisc
								R51->A51_CFOP  :=cCFOP
								R51->A51_VALTOT:=nVlrTot
								R51->A51_VALIPI:=nVlrIpi
								R51->A51_ISENTA:=nIseIpi
								R51->A51_OUTRAS:=nOutIpi
								R51->A51_SITUAC:=Iif(cSituac$"02/03","S","N")//S - Documento Cancelado|N - Documento Fiscal Normal
								R51->(MsUnlock())
							Else
								RecLock("R51",.F.)
								R51->A51_VALTOT+=nVlrTot
								R51->A51_VALIPI+=nVlrIpi
								R51->A51_ISENTA+=nIseIpi
								R51->A51_OUTRAS+=nOutIpi
								R51->(MsUnlock())
							Endif
						Endif
					Endif
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁGrava Registro Tipo R53 - Nota Fiscal Subst. Tributaria        Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If Select("R53")>0
						nBSIcms :=Iif(cTpTrib=="02".And.cCST=="00",nBase,0)
						nIcmsRet:=Iif(cTpTrib=="02".And.cCST=="00",nVlr,0)
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Indice da tabela temporaria R53                                                            Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//A53_CNPJ+A53_NFISC+A53_SERIE+A53_CFOP                                                      Ё
						//DTOS(A53_EMISS)+A53_NFISC+A53_SERIE                                                        Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//======================================================================
						//Modelos  desconsiderados no registro R53
						//======================================================================
						//Modelo 07 - Nota Fiscal de ServiГo de Transporte
						//Modelo 08 - Conhecimento de Transporte Rodoviario de cargas
						//Modelo 09 - Conhecimento de Transporte Aquaviario de cargas
						//Modelo 10 - Conhecimento Aereo
						//Modelo 11 - Conhecimento de Transporte Ferroviario de cargas
						//Modelo 26 - Conhecimento de Transporte Multimodal de Cargas
						//======================================================================
						//Codigo da Situacao do Documento
						//======================================================================
						//02 - Cancelado
						//03 - Cancelado ExtemporБneo
						//======================================================================
						If (nBsIcms+nIcmsRet)>0 .And.!cSituac$"02/03".And.!cModelo$"07|08|09|10|11|26|55"
							DbSelectArea("R53")
							R53->(dbSetOrder(1))
							R53->(DbGoTop())
							If !R53->(DbSeek(cCnpjCPF+cNFisc+cSerie+cCFOP))
								MemoWrite(aParTSF[1][16],"*****Processando Registro R53*****")
								nCountR53++
								RecLock("R53",.T.)
								R53->A53_CNPJ  :=cCnpjCPF
								R53->A53_IE    :=cIE
								R53->A53_EMISS :=STOD(cDtEMis)
								R53->A53_UF    :=cUF
								R53->A53_MODELO:=cModelo
								R53->A53_SERIE :=cSerie
								R53->A53_NFISC :=cNFisc
								R53->A53_CFOP  :=cCFOP
								R53->A53_EMIT  :=IiF(Alltrim(cEmit)=="1","T","P")//0-Proprio|1-Terceiros
								R53->A53_BRICMS:=nBsIcms
								R53->A53_VALRET:=nIcmsRet
								R53->A53_DESPES:=Iif(cTpFrt=="9",0,nVlrFrt)+nVlrSeg+nVlrDsp
								R53->A53_SITUAC:="N"
								R53->(MsUnlock())
							Else
								RecLock("R53",.F.)
								R53->A53_BRICMS+=nBsIcms
								R53->A53_VALRET+=nIcmsRet
								R53->A53_DESPES+=Iif(cTpFrt=="9",0,nVlrFrt)+nVlrSeg+nVlrDsp
								R53->(MsUnlock())
							Endif
						Endif
					Endif
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁGrava Registro Tipo R54 - Itens do documento fiscal            Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If Select("R54")>0
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Indice da tabela temporaria R54                                                            Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//A54_CNPJ+A54_SERIE+A54_NFISC+A54_NUMITE                                                    Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//======================================================================
						//Servico na Nota Fiscal
						//======================================================================
						//001 a 990 - Numero sequencial do produto ou servico
						//991 - Identifica o registro do frete
						//992 - identifica o registro do Seguro
						//993 - PIS/COFINS
						//997 - Complementos de Valor da Nota Fiscal e/ou ICMS
						//998 - Servicos nao tributados
						//999 - Identifica o registro de outras despesas acessorias
						//======================================================================
						lR54:=.F.
						DbSelectArea("R54")
						R54->(dbSetOrder(1))
						R54->(DbGoTop())
						If cModelo$"01|06|21|22|55"+Iif(lNFProd,"|04","") .And. Left(cCFOP,1)>="5"
							If !R54->(DbSeek(cCnpjCPF+cSerie+cNFisc+STRZERO(VAL(cNumIte),3)))
								MemoWrite(aParTSF[1][16],"*****Processando Registro R54*****")
								If aScan(aProdReg,{|x| AllTrim(x[1])==ALLTRIM(cCodIte)})==0
									Aadd(aProdReg,{cCodiTe})
								Endif
								//
								//"NЦo existe um Registro Tipo 50 correspondente"
								//"Pode estar acontecendo uma das situaГУes abaixo:
								//"a) - O registro tipo 50 existe, mas os campos comuns aos dois tipos de registros (CGC/MF, Modelo, SИrie, SubsИrie, "
								//"NЗmero da NF, CFOP e alМquota), nЦo foram informados exatamente da mesma forma no registro tipo 50 e no registro tipo 54."
								//"b) - O Registro tipo 50 realmente nЦo existe. Neste caso deve ser informado o Registro 50 correspondente.
								nCountR54++
								RecLock("R54",.T.)
								R54->A54_CNPJ  :=cCnpjCPF
								R54->A54_MODELO:=cModelo
								R54->A54_SERIE :=cSerie
								R54->A54_NFISC :=cNFisc
								R54->A54_CFOP  :=cCFOP
								R54->A54_CST   :=cOriCST+cCST
								R54->A54_NUMITE:=STRZERO(VAL(cNumIte),3)
								R54->A54_PRODUT:=cCodIte
								R54->A54_QUANT :=nQtdIte
								IF STRZERO(VAL(cNumIte),3)=="991"
									R54->A54_VALPRO:=nVlrFrt
								ElseIF STRZERO(VAL(cNumIte),3)=="992"
									R54->A54_VALPRO:=nVlrSeg
								ElseIF STRZERO(VAL(cNumIte),3)=="999"
									R54->A54_VALPRO:=nVlrDsp
								ElseIF STRZERO(VAL(cNumIte),3)=="993" .And. cTpTrib$"05|07" .And. cCST$"01|02|03|04|05|06"
									R54->A54_VALPRO:=nVlr
								Else
									R54->A54_VALPRO:=nVlrTot
								Endif
								R54->A54_VALDES:=nVlrDes
								R54->A54_BSICM :=Iif(cTpTrib=="01".And.cCST=="00"  ,nBase,0)
								R54->A54_BRICMS:=Iif(cTpTrib=="02".And.cCST=="00"  ,nBase,0)
								R54->A54_VALIPI:=Iif(cTpTrib=="03".And.cCST$"00/50",nVlr,0)
								R54->A54_ALQICM:=cAlqImp
								R54->(MsUnlock())    
								lR54:=.T.
							Endif
						Endif
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//ЁGrava Registro Tipo R56 - Operacoes veiculos automotores novosЁ
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If Select("R56")>0 .And. lR54
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Indice da tabela temporaria R56                                                            Ё
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//A56_CNPJ+A56_NUMERO+A56_SERIE+A56_CFOP+A56_PROD                                            Ё
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							DbSelectArea("R56")
							R56->(DbSetOrder(1))
							R56->(DbGoTop()) 
							If !R56->(DbSeek(cCnpjCPF+cNFisc+cSERIE+cCFOP+cCodIte)) .And. cModelo$"01/55" .And. Left(cCFOP,1)>="5"
								MemoWrite(aParTSF[1][16],"*****Processando Registro R56*****")
								DbSelectArea("SPED033")
								SPED033->(DbSetOrder(1))//ID_ENT+NFID+NUMITE
								If SPED033->(DbSeek(cCdIdEnt+Alltrim(cNFID)+Space(250-Len(Alltrim(cNFID)))+cNumIte))
									nCountR56++
									RecLock("R56",.T.)
									R56->A56_CNPJ   := cCnpjCPF
									R56->A56_MODELO := cMODELO
									R56->A56_NUMERO := Alltrim(cNFisc)
									R56->A56_CFOP   := cCFOP
									R56->A56_CST    := cOriCst+cCST    
									R56->A56_SERIE  := cSerie
									R56->A56_NRIT   := STRZERO(VAL(cNumIte),3)
									R56->A56_OPER   := SPED033->TPOPER
									R56->A56_CNPJC  := Iif(SPED033->TPOPER=="2",SPED033->CNPJCONC,Replicate("0",10))
									R56->A56_CHASSI := SPED033->CHASSI
									R56->A56_PROD   := cCodIte
									DbSelectArea("SPED004")
									SPED004->(DbSetOrder(1))
									SPED004->(DbGoTop())
									If SPED004->(DbSeek(cCdIdEnt+cCodIte))
										R56->A56_ALQIPI := SPED004->ALQIPI
									Endif
									R56->A56_CNORI  := cCnpjCPF
									R56->(MsUnlock())
								Endif
							Endif
						Endif
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//ЁGrava Registro Tipo R57 - NЗmero de Lote de FabricaГЦo de ProdutoЁ
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						IF Select("R57")>0	.And. lR54==.T.//gera registro R57 deve ter um correspondente no R54				
							DbSelectArea("R57")
							R57->(DbSetOrder(1))
							R57->(DbGoTop()) 
							If !R57->(DbSeek(cCnpjCPF+cNFisc+cSERIE+cCFOP+cCodIte)) .And. cModelo$"01|06|21|22|55"//A57_CNPJ+A57_NUMERO+A57_SERIE+A57_CFOP+A57_PROD
								MemoWrite(aParTSF[1][16],"*****Processando Registro R57*****")
								//Informacoes complementares  de itens de documentos fiscais que identifiquem operacoes com medicamentos
								DbSelectArea("SPED031")
								SPED031->(DbSetOrder(1))//ID_ENT+NFID+NUMITE
								If SPED031->(DbSeek(cCdIdEnt+Alltrim(cNFID)+Space(250-Len(Alltrim(cNFID)))+cNumIte))
									nCountR57++
									RecLock("R57",.T.)
									R57->A57_CNPJ   := cCnpjCPF
									R57->A57_IE     := cIE
									R57->A57_MODELO := cMODELO
									R57->A57_SERIE  := cSerie
									R57->A57_NUMERO := Alltrim(cNFisc)
									R57->A57_CFOP   := cCFOP
									R57->A57_CST    := cOriCst+cCST    
									R57->A57_NRIT   := STRZERO(VAL(cNumIte),3)
									R57->A57_PROD   := cCodIte
									R57->A57_NUMLOT := SPED031->NUMLOT
									R57->(MsUnlock())
								Endif
							Endif	
						Endif
					Endif             
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁGrava Registro Tipo R61 - Docs.Fiscais nao emitidos por ECF    Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					IF Select("R61")>0
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Indice da tabela temporaria R61                                                            Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//DTOS(A61_EMISS)+STR(A61_ALQICM,5,2)+A61_CFOP                                               Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//======================================================================
						//Modelos
						//======================================================================
						//Modelo 02 - Nota Fiscal de Venda a Consumidor
						//Modelo 04 - Nota Fiscal de Produtor
						//Modelo 13 - Bilhete de Passagem Rodoviario
						//Modelo 14 - Bilhete de Passagem Aquaviario
						//Modelo 15 - Bilhete de Passagem e Nota de Bagagem
						//Modelo 16 - Bilhete de Passagem Ferroviario
						//======================================================================
						If Val(Substr(cCFOP,1,1))>=5                    
							If cModelo$"02/13/14/15/16"+IIf(lNfProd,"/04","")
								nCount:= 1
								For nCount:=1 To Len(aDtMinMax)
									cNumIni:=cNFisc
									cNumFim:=cNFisc
									If aScan(aDtMinMax,{|x| AllTrim(x[1])==DTMINMAX->DTEMIS})>0
										cNumIni:=DTMINMAX->NUMINI
										cNumFim:=DTMINMAX->NUMFIM
										Exit
									Endif
								Next
								
								DbSelectArea("R61")
								R61->(DbSetOrder(1))
								R61->(DbGoTop())                        

								If !R61->(DbSeek(cDtEMis+cAlqImp+cCFOP))
									MemoWrite(aParTSF[1][16],"*****Processando Registro R61*****")
									nCountR61++
									RecLock("R61",.T.)
									R61->A61_EMISS	:= 	STOD(cDtEMis)
									R61->A61_MODELO	:=	cModelo
									R61->A61_SERIE	:=	cSerie
									R61->A61_SUBSER :=  cSubSer
									R61->A61_NUMINI	:=	cNumIni
									R61->A61_NUMFIM	:=	cNumFim
									R61->A61_CFOP	:=	cCFOP
									R61->A61_ALQICM	:= 	cAlqImp
								Else
									RecLock("R61",.F.)
								EndIf
								R61->A61_VALTOT	+=nVlrTot
								R61->A61_BSICM  +=Iif(cTpTrib=="01".And.cCST=="00",nBase,0)
								R61->A61_VALICM +=Iif(cTpTrib=="01".And.cCST=="00",nVlr,0)
								R61->A61_ISENTA +=Iif(cTpTrib=="01".And.cCST$"30/40/41",nBase,0)
								R61->A61_OUTRAS +=Iif(cTpTrib=="01".And.cCST=="90",nBase,0)
								R61->(MsUnlock())
							Endif
						Endif
					Endif
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁGrava Registro Tipo I61 - Resumo Mensal por Item - Nao emitidos por ECF       Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If nGer61R==2//GER61R - Gera Registro 61R
						IF Select("I61")>0
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Indice da tabela temporaria I61                                                            Ё
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//I61_CODPRO+STR(I61_ALIQ,5,2)                                                               Ё
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//======================================================================
							//Modelos
							//======================================================================
							//Modelo 02 - Nota Fiscal de Venda a Consumidor
							//Modelo 04 - Nota Fiscal de Produtor
							//======================================================================
							//Codigo da Situacao do Documento
							//======================================================================
							//06 - Documento Fiscal Complemento
							//07 - Documento Fiscal Complemento ExtemporБneo
							//======================================================================
							DbSelectArea("I61")
							I61->(DbSetOrder(1))
							I61->(DbGoTop())
							nBsIcms  :=Iif(cTpTrib=="01".And.cCST=="00",nBase,0)
							
							If cMODELO$"02|04" .And. !cSituac$"06|07"
								If I61->(DbSeek(PADR(cCodIte,14)+cAlqImp))
									RecLock("I61",.F.)
								Else
									MemoWrite(aParTSF[1][16],"*****Processando Registro I61*****")
									nCountI61++
									RecLock("I61",.T.)
									I61->I61_MESANO	:= StrZero(Month(STOD(cDtEMis)),2)+StrZero(Year(STOD(cDtEMis)),4)	//Mes e Ano de Emissao "MMAAAA"
									I61->I61_CODPRO	:= cCodIte	//Codigo do Produto do Informante
								Endif
								I61->I61_QUANT		+= nQtdIte         	                    //Qtde. Acum. do Prod. Vendida no Mes
								I61->I61_VLBRUTO	+= nVlrTot-nVlrDes                    	//Vlr. Bruto Acum. na Venda do Prod. no Mes
								I61->I61_ALIQ	    += nAliqIcms	                        //Aliquota do ICMS do Prod.
								I61->I61_BCICMS		+= nBsIcms	                            //Base de Calculo do ICMS do Vlr. Acum. no Mes
							Endif
						Endif
					Endif
					//ддддддддддзддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁGrava Registro Tipo R70 - Documento de Conhecimento de Transporte        Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					IF Select("R70")>0 .And. cTpFrt=="1"//Emitente CIF ou FOB
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Indice da tabela temporaria R70                                                            Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//DTOS(A70_EMISS)                                                                            Ё
						//DTOS(A70_EMISS)+A70_CNPJ+A70_NFISC+A70_SERIE+A70_CFOP                                      Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//=====================================================
						//Modelos
						//=====================================================
						//07 - Nota Fiscal de ServiГo de Transporte
						//08 - Conhecimento de Transporte Rodoviario de cargas
						//09 - Conhecimento de Transporte Aquaviario de cargas
						//10 - Conhecimento Aereo
						//11 - Conhecimento de Transporte Ferroviario de cargas
						//26 - Conhecimento de Transporte Multimodal de Cargas
						//======================================================
						If cModelo$"07/08/09/10/11/26"
							lGerR70:=.F.
							cSerR70:=FisGetSer(cSerie,"70",,cCFOP,.T.)
							DbSelectArea("R70")
							R70->(DbSetOrder(2))
							R70->(DbGoTop())
							If !R70->(DbSeek(cDtEMis+cCnpjCPF+cNFisc+cSerR70+cCFOP))
								MemoWrite(aParTSF[1][16],"*****Processando Registro R70*****")
								nCountR70++
								lGerR70:=.T.
								RecLock("R70",.T.)
								R70->A70_CNPJ		:=	cCnpjCPF
								R70->A70_IE			:=	cIE
								R70->A70_EMISS		:=	STOD(cDtEMis)
								R70->A70_UF			:=	cUF
								R70->A70_MODELO		:=	cModelo
								R70->A70_SERIE		:=	cSerR70
								R70->A70_SUBSER		:=  cSubSer
								R70->A70_NFISC		:=	cNFisc
								R70->A70_CFOP		:=	cCFOP
								R70->A70_CIFFOB		:=  cTpFrt
								R70->A70_SITUAC	    :=	Iif(cSituac$"02/03","S","N")//S - Documento Cancelado|N - Documento Fiscal Normal
							Else
								RecLock("R70",.F.)
							Endif
							R70->A70_VALTOT	+=  nVlrTot
							R70->A70_VALICM +=	Iif(cTpTrib=="01".And.cCST=="00",nVlr,0)
							R70->A70_BSICM	+=	Iif(cTpTrib=="01".And.cCST=="00",nBase,0)
							R70->A70_ISENTA	+=	Iif(cTpTrib=="01".And.cCST$"30/40/41",nBase,0)
							R70->A70_OUTRAS	+=	Iif(cTpTrib=="01".And.cCST=="90",nBase,0)
							R70->(MsUnlock())
						Endif
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//ЁGrava Registro Tipo R71 - Complemento do Conhecimento de Transporte  Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If Select("R71")>0 .And. lGerR70
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Indice da tabela temporaria R71                                                            Ё
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//DTOS(A71_DTCONH)                                                                           Ё
							//DTOS(A71_DTCONH)+A71_CGCTOM+A71_NUMCON+A70_SERCON                                          Ё
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//=====================================================
							//Modelos
							//=====================================================
							//08 - Conhecimento de Transporte Rodoviario de cargas
							//09 - Conhecimento de Transporte Aquaviario de cargas
							//10 - Conhecimento Aereo
							//11 - Conhecimento de Transporte Ferroviario de cargas
							//26 - Conhecimento de Transporte Multimodal de Cargas
							//=====================================================
							If cModelo$"08/09/10/11/26" .And. SUBSTR(cCFOP,1,1)>="5"
								cSerR71:=FisGetSer(cSerie,"70",,,.T.)
								DbSelectArea("R71")
								R71->(DbSetOrder(2))
								R71->(DbGoTop())
								If !R71->(DbSeek(cDtEMis+cCnpjCPF+cNFisc+cSerR71))
									DbSelectArea("SPED015")
									SPED015->(DbSetOrder(1))
									If SPED015->(DbSeek(cCdIdEnt+cNFID))
										MemoWrite(aParTSF[1][16],"*****Processando Registro R71*****")
										nCountR71++
										Reclock("R71",.T.)
										R71->A71_CGCTOM := cCnpjCPF
										R71->A71_IETOM  := cIE
										R71->A71_DTCONH := STOD(cDtEMis)
										R71->A71_UFTOM  := cUF
										R71->A71_MODCON := cModelo
										R71->A71_SERCON := cSerR71
										R71->A71_SUBCON := cSubSer
										R71->A71_NUMCON := cNFisc
										R71->A71_UFREM  := SPEDRetEst(Substr(SPED015->CODMNO,1,2))
										R71->A71_CGCREM := SPED015->CPFCNPJR
										R71->A71_IEREM  := SPED015->IEREM
										DbSelectArea("SPED015B")
										SPED015B->(DbSetOrder(1))//ID_ENT+NFID+SERIE+NUMERO+DTOS(DTEMIS)
										If SPED015B->(DbSeek(cCdIdEnt+cNFID+Space(250-Len(cNFID))+cSerie+cNFisc+Space(9-Len(cNFisc))+cDtEMis))
											R71->A71_DTNOTA := SPED015B->DTEMIS
											R71->A71_MODNOT := "01"
											R71->A71_NUMNOT := SPED015B->NUMERO
											R71->A71_VALNOT := SPED015B->VLRTOTAL
											R71->A71_SERNOT := cSerie
										Else
											aParTSF[1][17]+="NЦo encontrado identificaГЦo dos documentos fiscais referente ao Complementos de cargas transportadas"
											aParTSF[1][17]+="Chave do registro: IdEnt:"+cCdIdEnt+" NFID:"+cNFID+" Serie:"+cSerie+" Nf:"+cNFisc+" Dt.Emissao: "+cDtEMis
											R71->A71_DTNOTA := STOD(cDtEMis)
											R71->A71_MODNOT := "01"
											R71->A71_NUMNOT := ""
											R71->A71_SERNOT := cSerie
											R71->A71_VALNOT := 0
										Endif
										R71->(MsUnlock())
									Endif
								Endif
							Endif
						Endif
						
					Endif
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁGrava Registro Tipo R76 - Nota Fiscal de Comunicacao e Telecomunicacao Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If Select("R76")>0
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Indice da tabela temporaria R76                                                            Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//DTOS(A76_EMISS)                                                                            Ё
						//DTOS(A76_EMISS)+A76_CNPJ+R76_NFIDC+A76_SERIE+A76_CFOP                                      *
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//=====================================================
						//Modelos
						//=====================================================
						//21 - Nota Fiscal de Servico de Comunicacao
						//22 - Nota Fiscal de Servico de Telecomunicacao
						//=====================================================
						If nNatOper==3 .And. !Substr(cCFOP,1,1)$"2|6"
							If cModelo $ "21,22" 
								DbSelectArea("R76")
								R76->(DbSetOrder(2))
								R76->(DbGoTop())
								If !R76->(DbSeek(cDtEMis+cCnpjCPF+cNFisc+cSERIE+cCFOP))
									MemoWrite(aParTSF[1][16],"*****Processando Registro R76*****")
									nCountR76++
									RecLock("R76",.T.)
									R76->A76_CNPJ  	:=	cCnpjCPF
									R76->A76_IE		:=  cIE
									R76->A76_MODELO	:=	cModelo
									R76->A76_SERIE	:=	cSerie
									R76->A76_SUBSER	:=  cSubSer
									R76->A76_NFISC	:=	STRZERO(VAL(cNFisc),10)
									R76->A76_CFOP	:=	cCFOP//CFOP nao permitido para natureza Interestaduais
									R76->A76_TIPREC	:=  SPEDSIN2->TIPREC//Fixo(1-Receita Propria|2-Receita Terceiros)
									R76->A76_EMISS	:=	STOD(cDtEMis)
									R76->A76_UF		:=	cUF
									R76->A76_ALQICM	:=	cAlqImp
									R76->A76_SITUAC	:=	Iif(cSituac$"02/03","S","N")//S - Documento Cancelado|N - Documento Fiscal Normal
								Else
									RecLock("R76",.F.)
								Endif
								R76->A76_VALTOT	+=	nVlrTot
								R76->A76_BRICMS	+=	Iif(cTpTrib=="01".And.cCST=="00",nBase,0)
								R76->A76_VALICM	+=	Iif(cTpTrib=="01".And.cCST=="00",nVlr,0)
								R76->A76_ISENTA	+=	Iif(cTpTrib=="01".And.cCST$"30/40/41",nBase,0)
								R76->A76_OUTRAS	+=	Iif(cTpTrib=="01".And.cCST=="90",nBase,0)
								R76->(MsUnlock())
							Endif	             
							lR77:=.T.//Todo registro 77 tem que ter o registro 76 correspondente							
						Else
							If !Substr(cCFOP,1,1)$"2|6" .And. cModelo $ "21,22" 
								aParTsf[1][17]+= "Registro R76 - CFOP nЦo permitido para natureza Interestaduais "
								aParTsf[1][17]+= "NF: "+cNFisc+"-"+cSERIE+"  CFOP:"+cCFOP+" Numero Item: "+cNumIte+" Codigo Item: "+cCodIte+CHR(13)+CHR(10)		 
							Endif
							lR77:=.F.//Todo registro 77 tem que ter o registro 76 correspondente
						Endif
					Endif	
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁGrava Registro Tipo R77 - Servicos de Comunicacao e Telecomunicacao Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If Select("R77")>0
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Indice da tabela temporaria R77                                                            Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//A77_PRODUT                                                                                Ё
						//A77_CNPJ+A77_NFIDC+A77_SERIE+A77_CFOP+A77_PRODUT                                          Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//=====================================================
						//Modelos
						//=====================================================
						//21 - Nota Fiscal de Servico de Comunicacao
						//22 - Nota Fiscal de Servico de Telecomunicacao
						//=====================================================
						//Codigo da Situacao do Documento
						//=====================================================
						//06 - Documento Fiscal Complemento
						//07 - Documento Fiscal Complemento ExtemporБneo
						//=====================================================
						If cModelo $ "21,22" .And. lR77
							DbSelectArea("R77")
							R77->(DbSetOrder(2))
							R77->(DbGoTop())
							If !R77->(DbSeek(cCnpjCPF+cNFisc+cSerie+cCFOP))
								If aScan(aProdReg,{|x| AllTrim(x[1])==Alltrim(cProd)})==0
									Aadd(aProdReg,{cCodIte})
								Endif

								MemoWrite(aParTSF[1][16],"*****Processando Registro R77*****")
								nCountR77++
								RecLock("R77",.T.)
								R77->A77_CNPJ  	:=	cCnpjCPF
								R77->A77_IE		:=	cIE
								R77->A77_SERIE	:=	cSerie
								R77->A77_SUBSER	:=  cSubSer
								R77->A77_MODELO	:=	cModelo
								R77->A77_NFISC	:=	STRZERO(VAL(cNFisc),10)
								R77->A77_CFOP	:=	cCFOP
								R77->A77_TIPREC	:=  cTIPREC//Fixo(1-Receita Propria|2-Receita Terceiros)
								R77->A77_NUMITE	:=  STRZERO(VAL(cNumIte),3)
								R77->A77_PRODUT	:=  cCodIte
								R77->A77_CODTER	:=  cCODCLI
								R77->A77_CNPJMF	:=  cCnpjCPF
								R77->A77_ALQICM	:=  cAlqImp
							Else
								RecLock("R77",.F.)
							Endif
							R77->A77_QUANT	+= Iif(cSituac$"06|07" .And. nQtdIte == 0 ,1,nQtdIte)
							R77->A77_VALPRO	+= nVlrTot+nVlrDes
							R77->A77_VALDES	+= nVlrDes
							R77->A77_BSICM	+= Iif(cTpTrib=="02".And.cCST=="00"  ,nBase,0)
							R77->(MsUnlock())
						Endif
					Endif
					SPEDSIN2->(DbSkip())
				End
			Endif       
			If Select("R85")>0 .And.  Select("R86")>0
				//зддддддддддддддддддддддддддддд©
				//ЁMonta Registro Tipo 85 e 86  Ё
				//юддддддддддддддддддддддддддддды
				cQrySpd8:="SELECT S081.ID_ENT,S081.IDPART,S081.NFID, S008.NUMERO, S008.SERIE, S008.MODELO, S008.DTEMIS,S008A.VLRMERC, S080.NRODE, "
				cQrySpd8+="S080.DTDE, S080.NATEXP,S080.NRORE,S080.DTRE,S080.CHCEMB,S080.DTCHC,S080.TPCHC, S080.PAIS, S080.DTAVB,  "
				cQrySpd8+="S081.NUMITE, S081.CODITE,S081.UNID,S081.QTD,S081.CODREL, S008A.CODMUN "
				cQrySpd8+="FROM SPED008 S008, SPED008A S008A, SPED080 S080, SPED081 S081 "
				cQrySpd8+="WHERE S008.DTEMIS BETWEEN '"+cDtIni+"' AND '"+cDtFim+"' "
				cQrySpd8+="AND S008.ID_ENT = '"+cCdIdEnt+"' "
				cQrySpd8+="AND S008.ID_ENT = S008A.ID_ENT "
				cQrySpd8+="AND S008.ID_ENT = S080.ID_ENT "
				cQrySpd8+="AND S008.ID_ENT = S081.ID_ENT " 
				cQrySpd8+="AND S080.ID_ENT = S081.ID_ENT "
				cQrySpd8+="AND S008.IDPART = '"+cCdIdPart+"' "
				cQrySpd8+="AND S008.IDPART = S081.IDPART " 
				//TIPNOT-"Tipo da Nota"
				If nTipNot==1     //Entrada
					cQrySpd8+="AND S008.TPOPER='0' "
				ElseIf nTipNot==2 //SaМda
					cQrySpd8+="AND S008.TPOPER='1' "
				Endif
				cQrySpd8+="AND S008.NFID   = S008A.NFID "
				cQrySpd8+="AND S008.NFID   = S081.NFID " 
				If nNatOper==1
					cQrySpd8+="AND (S008A.CFOP LIKE '6%' OR SUBSTRING(S008A.CFOP,1,1) <= '4' )"
				ElseIf nNatOper==2
					cQrySpd8+="AND (S008A.CFOP LIKE '6%'  OR SUBSTRING(S008A.CFOP,1,1) <= '4') "
				Else
					cQrySpd8+="AND (S008A.CFOP LIKE '5%' OR S008A.CFOP LIKE '6%' OR S008A.CFOP LIKE '7%' OR SUBSTRING(S008A.CFOP,1,1) <= '4' )"
				EndIf
				cQrySpd8+="AND S008A.NUMITE = S081.NUMITE "
				cQrySpd8+="AND S080.NRODE = S081.NRODE "
				cQrySpd8+="AND S080.DTDE = S081.DTDE "
				cQrySpd8+="AND S008.D_E_L_E_T_='' "
				cQrySpd8+="AND S008A.D_E_L_E_T_='' "
				cQrySpd8+="AND S080.D_E_L_E_T_='' "
				cQrySpd8+="AND S081.D_E_L_E_T_='' "
				If Select("SPEDSIN8")<>0
					SPEDSIN8->(dbCloseArea())
				EndIf
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySpd8),"SPEDSIN8")
				If SPEDSIN8->(!Eof())
					aComexPais:=TabSisComex("P")//Retorna array com o Codigo do Pais e a Descricao - SISCOMEX
					aComexCarg:=TabSisComex("D")//Retorna array com o Tipo de Documento de Carga e a Descricao - SISCOMEX
					Do While SPEDSIN8->(!Eof())                 
					
						cUFExp  := SPEDRetEst(Substr(SPEDSIN8->CODMUN,1,2))
						cNumExp := Iif(Len(ALLTRIM(SPEDSIN8->NUMERO))>6,RIGHT(ALLTRIM(SPEDSIN8->NUMERO),6),ALLTRIM(SPEDSIN8->NUMERO))
						cSerExp := SPEDSIN8->SERIE
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Indice da tabela temporaria R85                                                            Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//A85_NFEXP+A85_SERIE                                                                        Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						DbSelectArea("R55")
						R85->(DbSetOrder(1))
						R85->(DbGoTop())                   
						If !R85->(DbSeek(cNumExp+cSerExp))  
							If Empty(SPEDSIN8->NRODE) .Or. STRZERO(VAL(SPEDSIN8->NRODE),11)=="00000000000"
								aParTSF[1][17]+= "Nota Fiscal: "+cNumExp+" Serie: "+cSerExp+" Numero da DeclaraГЦo: "+SPEDSIN8->NRODE+" Numero Registro ExportaГЦo: "+SPEDSIN8->NRORE+CHR(13)+CHR(10)
								aParTSF[1][17]+= "Registro R85 - DeclaraГЦo de ExportaГЦo nЦo poderА vir em branco e nem preencher com zeros. "+CHR(13)+CHR(10) 
								aParTSF[1][17]+= Replicate("*",40)+CHR(13)+CHR(10)
							Endif	
							If Empty(SPEDSIN8->NATEXP) .Or. !SUBSTR(ALLTRIM(SPEDSIN8->NATEXP),1,1)$"1/2/3/4"//1-Exportacao direta|2-Exportacao indireta|3-Exportacao Direta-Regime Simplificado|4-Exportacao Indireta-Regime Simplificado
								aParTSF[1][17]+= "Nota Fiscal: "+cNumExp+" Serie: "+cSerExp+" Numero da DeclaraГЦo: "+SPEDSIN8->NRODE+" Numero Registro ExportaГЦo: "+SPEDSIN8->NRORE+CHR(13)+CHR(10)							
								aParTSF[1][17]+= "Registro R85 - Natureza ExportaГЦo Invalida:"+SUBSTR(ALLTRIM(SPEDSIN8->NATEXP),1,1)+CHR(13)+CHR(10) 							
								aParTSF[1][17]+= Replicate("*",40)+CHR(13)+CHR(10)
							Endif                           
							If Empty(SPEDSIN8->DTAVB) 
								aParTSF[1][17]+= "Nota Fiscal: "+cNumExp+" Serie: "+cSerExp+" Numero da DeclaraГЦo: "+SPEDSIN8->NRODE+" Numero Registro ExportaГЦo: "+SPEDSIN8->NRORE+CHR(13)+CHR(10)							
								aParTSF[1][17]+= "Registro R85 - Data da  ExportaГЦo nЦo informada"+CHR(13)+CHR(10) 							
								aParTSF[1][17]+= Replicate("*",40)+CHR(13)+CHR(10)
							Endif                           
							If aScan(aComexPais,{|x| AllTrim(x[1])==Alltrim(SPEDSIN8->PAIS)})==0
								aParTSF[1][17]+= "Nota Fiscal: "+cNumExp+" Serie: "+cSerExp+" Numero da DeclaraГЦo: "+SPEDSIN8->NRODE+" Numero Registro ExportaГЦo: "+SPEDSIN8->NRORE+CHR(13)+CHR(10)							
								aParTSF[1][17]+= "Registro R85 - Codigo do PaМs Invalido: "+ALLTRIM(SPEDSIN8->PAIS)+CHR(13)+CHR(10) 							
								aParTSF[1][17]+= Replicate("*",40)+CHR(13)+CHR(10)							
								lPais:=.T.
							Endif
							If aScan(aComexCarg,{|x| AllTrim(x[1])==Alltrim(SPEDSIN8->TPCHC)})==0
								aParTSF[1][17]+= "Nota Fiscal: "+cNumExp+" Serie: "+cSerExp+" Numero da DeclaraГЦo: "+SPEDSIN8->NRODE+" Numero Registro ExportaГЦo: "+SPEDSIN8->NRORE+CHR(13)+CHR(10)							
								aParTSF[1][17]+= "Registro R85 - Tipo de Documento de Carga Invalido: "+ALLTRIM(SPEDSIN8->TPCHC)+CHR(13)+CHR(10)
								aParTSF[1][17]+= Replicate("*",40)+CHR(13)+CHR(10)							
								lTpCarga:=.T.
							Endif

							//If DateDiffDay(STOD(SPEDSIN8->DTRE),STOD(SPEDSIN8->DTDE))>60	
							//	aParTSF[1][17]+= "Registro R86 - Tempo entre a declaraГЦo e a da do registro maior que 60 dias "
							//	aParTSF[1][17]+= "Nota Fiscal: "+cNumExp+" Serie: "+cSerExp+" Numero da DeclaraГЦo: "+SPEDSIN8->NRODE+" Numero Registro ExportaГЦo: "+SPEDSIN8->NRORE+CHR(13)+CHR(10)								
							//Endif
							MemoWrite(aParTSF[1][16],"*****Processando Registro R85*****")
							nCountR85++							
							RecLock("R85",.T.)
   							R85->A85_DECL  := SPEDSIN8->NRODE
							R85->A85_DTDECL:= STOD(SPEDSIN8->DTDE)
							R85->A85_NATEXP := SUBSTR(ALLTRIM(SPEDSIN8->NATEXP),1,1)
							R85->A85_REGEX := SPEDSIN8->NRORE
							R85->A85_DTREGX:= STOD(SPEDSIN8->DTRE)
							R85->A85_CONHEC:= IIF(EMPTY(SPEDSIN8->CHCEMB),"PROPRIO",SPEDSIN8->CHCEMB)
							R85->A85_DTCONH:= IIF(EMPTY(SPEDSIN8->CHCEMB),"00000000",SPEDSIN8->DTCHC)
							R85->A85_TPCONH:= IIF(EMPTY(SPEDSIN8->CHCEMB),"99",SPEDSIN8->TPCHC)
							R85->A85_PAIS  := SPEDSIN8->PAIS
							R85->A85_COMPRO:= Replicate("0",8)//Reservado
							R85->A85_DTCOMP:= STOD(SPEDSIN8->DTAVB)
							R85->A85_NFEXP := cNumExp
							R85->A85_DTNF  := STOD(SPEDSIN8->DTEMIS)      
							R85->A85_MODEL := SPEDSIN8->MODELO
							R85->A85_SERIE := cSerExp
							R85->(MsUnlock())         
							Do While SPEDSIN8->(!Eof()) .And. cNumExp+cSerExp==Iif(Len(ALLTRIM(SPEDSIN8->NUMERO))>6,RIGHT(ALLTRIM(SPEDSIN8->NUMERO),6),ALLTRIM(SPEDSIN8->NUMERO))+SPEDSIN8->SERIE
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Indice da tabela temporaria R86                                                            Ё
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//A86_REGEXP+A86_PROD+A86_NF+A86_SERIE                                                       Ё
								//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								DbSelectArea("R86")
								R86->(DbSetOrder(1))
								R86->(DbGoTop())
								If !R86->(DbSeek(SPEDSIN8->NRORE+SPEDSIN8->CODITE+cNumExp+cSerExp))
									If !SPEDSIN8->CODREL$"0/1/2"
										aParTSF[1][17]+= "Registro R86 - CСdigo de Relacionamento "+Alltrim(SPEDSIN8->CODREL)+" Invalido. "+CHR(13)+CHR(10)
										aParTSF[1][17]+= "Nota Fiscal: "+cNumExp+" Serie: "+cSerExp+" Numero da DeclaraГЦo: "+SPEDSIN8->NRODE+" Numero Registro ExportaГЦo: "+SPEDSIN8->NRORE+CHR(13)+CHR(10)										
									Endif
									MemoWrite(aParTSF[1][16],"*****Processando Registro R86*****")								
									nCountR86++									
									RecLock("R86",.T.)
		   							R86->A86_REGEXP:= SPEDSIN8->NRORE
									R86->A86_DTREG := STOD(SPEDSIN8->DTRE)
									R86->A86_CNPJ  := cCnpjCPF
									R86->A86_IE    := cIE
									R86->A86_UF    := cUFExp
									R86->A86_NF    := SPEDSIN8->NUMERO
									R86->A86_DATA  := STOD(SPEDSIN8->DTEMIS)
									R86->A86_MODELO:= SPEDSIN8->MODELO
									R86->A86_SERIE := cSerExp
									R86->A86_PROD  := SPEDSIN8->CODITE
									R86->A86_QUANT := SPEDSIN8->QTD
									R86->A86_UNIT  := SPEDSIN8->VLRMERC
									R86->A86_VALPR := SPEDSIN8->QTD*SPEDSIN8->VLRMERC
									R86->A86_RELAC := SPEDSIN8->CODREL
									R86->(MsUnlock())
								Endif	
								SPEDSIN8->(DbSkip())
					        End
					    Else
							SPEDSIN8->(DbSkip())					        
			            Endif
			    	End
			    Endif
			Endif
			SPEDSIN->(DbSkip())
		End
		If nNatOper==3		
			//здддддддддддддддддддддддддддддд©
			//ЁMonta Registro Tipo 60M,60A   Ё
			//юдддддддддддддддддддддддддддддды
			cQrySpd4:=" SELECT S039.ID_ENT,S039.CAIXA,S039.SERFAB,S039.MODELO,S039A.DTRED,S039A.COOINI,S039A.COOFIM,S039A.CRZ,S039A.CRO,S039A.VLRBRUT,"
			cQrySpd4+=" S040.CODTOT, S040.VLRACTOT "
			cQrySpd4+=" FROM SPED039 S039, SPED039A S039A, SPED040 S040 "
			cQrySpd4+=" WHERE S039.ID_ENT = '"+cCdIdEnt+"' "
			cQrySpd4+=" AND S039.ID_ENT=S039A.ID_ENT "
			cQrySpd4+=" AND S039.CAIXA=S039A.CAIXA "
			//		cQrySpd4+=" AND S039.MODELO='2D' "
			cQrySpd4+=" AND S039A.DTRED BETWEEN '"+cDtIni+"' AND '"+cDtFim+"' "
			cQrySpd4+=" AND S039A.ID_ENT=S040.ID_ENT "
			cQrySpd4+=" AND S039A.CAIXA=S040.CAIXA "
			cQrySpd4+=" AND S039A.DTRED=S040.DTRED "
			cQrySpd4+=" AND S039.D_E_L_E_T_='' "
			cQrySpd4+=" AND S039A.D_E_L_E_T_='' "
			cQrySpd4+=" AND S040.D_E_L_E_T_='' "
			cQrySpd4+=" ORDER BY S039A.DTRED, S039.SERFAB "
			cQrySpd4:=ChangeQuery(cQrySpd4)
			If Select("SPEDSIN4")<>0
				SPEDSIN4->(dbCloseArea())
			EndIf
			
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySpd4),"SPEDSIN4")
			
			If SPEDSIN4->(!Eof())
				Do While SPEDSIN4->(!Eof())
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁGrava Registro Tipo M60Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If Select("M60")>0
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Indice da tabela temporaria M60                                                            Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//DTOS(M60_EMISS)+M60_PDV                                                                    Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//=====================================================
						//Modelos
						//=====================================================
						//2D - Cupom Fiscal
						//=====================================================
						If !M60->(DbSeek(SPEDSIN4->DTRED+StrZero(Val(Right(Alltrim(SPEDSIN4->CAIXA),3)),3)))
							RecLock("M60",.T.)
							MemoWrite(aParTSF[1][16],"*****Processando Registro M60*****")
							nCountM60++
							M60->M60_EMISS  := STOD(SPEDSIN4->DTRED)
							M60->M60_NUMFAB := SPEDSIN4->SERFAB
							M60->M60_PDV    := StrZero(Val(Right(Alltrim(SPEDSIN4->CAIXA),3)),3)
							M60->M60_MODELO := SPEDSIN4->MODELO
							M60->M60_NUMINI := StrZero(SPEDSIN4->COOINI,6)
							M60->M60_NUMFIM := StrZero(SPEDSIN4->COOFIM,6)
							M60->M60_REDUCZ := StrZero(SPEDSIN4->CRZ,6)
							M60->M60_CRO	:= Val(PADR(SPEDSIN4->CRO,3))
							M60->M60_VENDA 	:= SPEDSIN4->VLRBRUT
							M60->M60_GERAL  := SPEDSIN4->VLRACTOT
							M60->(MsUnlock())
						ElseIf M60->(DbSeek(SPEDSIN4->DTRED+StrZero(Val(Right(Alltrim(SPEDSIN4->CAIXA),3)),3)))
							RecLock("M60",.F.)
							M60->M60_GERAL  += SPEDSIN4->VLRACTOT
							M60->(MsUnlock())
						Endif
						
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Totaliza cupons fiscais pela Situacao Tributaria             Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//ЁGrava Registro Tipo A60Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If Select("A60")>0
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Indice da tabela temporaria A60                                                            Ё
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//DTOS(A60_EMISS)+A60_NUMFAB+A60_SITTRI                                                      Ё
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							DbselectArea("A60")
							A60->(DbSetOrder(1))
							A60->(DbGoTop())
							MemoWrite(aParTSF[1][16],"*****Processando Registro A60*****")
							nCountA60++
							If UPPER(SUBSTR(ALLTRIM(SPEDSIN4->CODTOT),1,1)) == "F"
								If !A60->(DbSeek(SPEDSIN4->DTRED+SPEDSIN4->SERFAB+"F"))
									RecLock("A60",.T.)
									A60->A60_EMISS	:=	STOD(SPEDSIN4->DTRED)
									A60->A60_NUMFAB	:=	SPEDSIN4->SERFAB
									A60->A60_SITTRI	:=	"F"//Substituicao Tributaria ICMS
									A60->A60_VALOR	:=	SPEDSIN4->VLRACTOT
									A60->(MsUnlock())
								Endif
							ElseIf UPPER(SUBSTR(ALLTRIM(SPEDSIN4->CODTOT),1,1)) == "I"
								If !A60->(DbSeek(SPEDSIN4->DTRED+SPEDSIN4->SERFAB+"I"))
									RecLock("A60",.T.)
									A60->A60_EMISS	:=	STOD(SPEDSIN4->DTRED)
									A60->A60_NUMFAB	:=	SPEDSIN4->SERFAB
									A60->A60_SITTRI	:=	"I"//Neste caso abrange Isento ICMS e ISSQN
									A60->A60_VALOR	:=	SPEDSIN4->VLRACTOT
									A60->(MsUnlock())
								Endif
							ElseIf UPPER(SUBSTR(ALLTRIM(SPEDSIN4->CODTOT),1,4)) == "CANC"
								If !A60->(DbSeek(SPEDSIN4->DTRED+SPEDSIN4->SERFAB+"CANC"))
									RecLock("A60",.T.)
									A60->A60_EMISS	:=	STOD(SPEDSIN4->DTRED)
									A60->A60_NUMFAB	:=	SPEDSIN4->SERFAB
									A60->A60_SITTRI	:=	"CANC"//Neste caso abrange Cancelamento ICMS e ISSQN
									A60->A60_VALOR	:=	SPEDSIN4->VLRACTOT
									A60->(MsUnlock())
								Endif
							ElseIf UPPER(SUBSTR(ALLTRIM(SPEDSIN4->CODTOT),1,1)) == "N"
								If !A60->(DbSeek(SPEDSIN4->DTRED+SPEDSIN4->SERFAB+"N"))
									RecLock("A60",.T.)
									A60->A60_EMISS	:=	STOD(SPEDSIN4->DTRED)
									A60->A60_NUMFAB	:=	SPEDSIN4->SERFAB
									A60->A60_SITTRI	:=	"N"//Neste caso abrange a NЦo Tributada ICMS E ISSQN
									A60->A60_VALOR	:=	SPEDSIN4->VLRACTOT
									A60->(MsUnlock())
								Endif
							ElseIf UPPER(SUBSTR(ALLTRIM(SPEDSIN4->CODTOT),1,1)) == "D"
								If !A60->(DbSeek(SPEDSIN4->DTRED+SPEDSIN4->SERFAB+"DESC"))
									RecLock("A60",.T.)
									A60->A60_EMISS	:=	STOD(SPEDSIN4->DTRED)
									A60->A60_NUMFAB	:=	SPEDSIN4->SERFAB
									A60->A60_SITTRI	:=	"DESC"//Neste caso abrangeria desconto ICMS, ISSQN e Operacoes NЮo Fiscais
									A60->A60_VALOR	:=	SPEDSIN4->VLRACTOT
									A60->(MsUnlock())
								Endif
							ElseIf UPPER(SUBSTR(ALLTRIM(SPEDSIN4->CODTOT),1,2)) == "FS"
								If !A60->(DbSeek(SPEDSIN4->DTRED+SPEDSIN4->SERFAB+"ISS"))
									RecLock("A60",.T.)
									A60->A60_EMISS	:=	STOD(SPEDSIN4->DTRED)
									A60->A60_NUMFAB	:=	SPEDSIN4->SERFAB
									A60->A60_SITTRI	:=	"ISS"//Substituicao Tributaria ISSQN
									A60->A60_VALOR	:=	SPEDSIN4->VLRACTOT
									A60->(MsUnlock())
								Endif
							ElseIf UPPER(SUBSTR(ALLTRIM(SPEDSIN4->CODTOT),1,1)) == "T" .Or. UPPER(SUBSTR(ALLTRIM(SPEDSIN4->CODTOT),3,1)) == "T"
								cSitTrib:=Iif(UPPER(SUBSTR(ALLTRIM(SPEDSIN4->CODTOT),1,1))=="T",SUBSTR(ALLTRIM(SPEDSIN4->CODTOT),2,4),SUBSTR(ALLTRIM(SPEDSIN4->CODTOT),4,4))
								If !A60->(DbSeek(SPEDSIN4->DTRED+SPEDSIN4->SERFAB+cSitTrib))
									RecLock("A60",.T.)
									A60->A60_EMISS	:=	STOD(SPEDSIN4->DTRED)
									A60->A60_NUMFAB	:=	SPEDSIN4->SERFAB
									A60->A60_SITTRI	:=	cSitTrib//Tributado ICMS
									A60->A60_VALOR	:=	SPEDSIN4->VLRACTOT
									A60->(MsUnlock())
								Endif
							ElseIf UPPER(SUBSTR(ALLTRIM(SPEDSIN4->CODTOT),1,1)) == "S" .Or. UPPER(SUBSTR(ALLTRIM(SPEDSIN4->CODTOT),3,1)) == "S"
								cSitTrib:=Iif(UPPER(SUBSTR(ALLTRIM(SPEDSIN4->CODTOT),1,1))=="T",SUBSTR(ALLTRIM(SPEDSIN4->CODTOT),2,4),SUBSTR(ALLTRIM(SPEDSIN4->CODTOT),4,4))
								If !A60->(DbSeek(SPEDSIN4->DTRED+SPEDSIN4->SERFAB+cSitTrib))
									RecLock("A60",.T.)
									A60->A60_EMISS	:=	STOD(SPEDSIN4->DTRED)
									A60->A60_NUMFAB	:=	SPEDSIN4->SERFAB
									A60->A60_SITTRI	:=	cSitTrib//Tributado ISSQN
									A60->A60_VALOR	:=	SPEDSIN4->VLRACTOT
									A60->(MsUnlock())
								Endif
							Else
								If !A60->(DbSeek(SPEDSIN4->DTRED+SPEDSIN4->SERFAB+SPEDSIN4->CODTOT))
									RecLock("A60",.T.)
									A60->A60_EMISS	:=	STOD(SPEDSIN4->DTRED)
									A60->A60_NUMFAB	:=	SPEDSIN4->SERFAB
									A60->A60_SITTRI	:=	SPEDSIN4->CODTOT
									A60->A60_VALOR	:=	SPEDSIN4->VLRACTOT
									A60->(MsUnlock())
								Endif
							EndIf
							
						Endif
					Endif
					SPEDSIN4->(DbSkip())
				End
			Endif
		 Else
			cVarObs+= "Registro 60M e 60A nЦo poderА conter Arquivo de operaГУes interestaduais  "+CHR(13)+CHR(10)		 
		 Endif
		//здддддддддддддддддддддддддддддддддддддддддд©
		//ЁMonta Registros Tipo 60D, 60I, 60R e 88R  Ё
		//юдддддддддддддддддддддддддддддддддддддддддды
		cQrySpd5:=" SELECT S039.ID_ENT,S039.CAIXA,S039.SERFAB,S039.MODELO,S039A.DTRED,S040A.CODTOT,S040A.NUMDOC,S040A.CODITE,S004.DESCR,S004.NCM,S004.UM,S040A.QTD, "
		cQrySpd5+=" S040A.SERIE, S040A.NUMITE,S040A.VLR, S040A.BASEICM, S040A.ALIQICM,S040A.VLRICM, S040A.BASEISS,S040A.VLRISS, S040A.BRICMS, S040A.ICMSRET, "
		cQrySpd5+=" S040A.CFOP , S040A.CSTICM "
		cQrySpd5+=" FROM SPED004 S004, SPED039 S039, SPED039A S039A, SPED040A S040A "
		cQrySpd5+=" WHERE S039.ID_ENT = '"+cCdIdEnt+"' "
		cQrySpd5+=" AND S039.ID_ENT=S039A.ID_ENT
		cQrySpd5+=" AND S039.CAIXA=S039A.CAIXA
		cQrySpd5+=" AND S039A.DTRED BETWEEN '"+cDtIni+"' AND '"+cDtFim+"' "
		cQrySpd5+=" AND S039A.ID_ENT=S040A.ID_ENT "
		cQrySpd5+=" AND S039A.CAIXA=S040A.CXID "
		cQrySpd5+=" AND S039A.DTRED=S040A.DTRED "
		If nNatOper==1
			cQrySpd5+="AND (S040A.CFOP LIKE '6%' AND S040A.ICMSRET>0   OR SUBSTRING(S040A.CFOP,1,1) <= '4')"
		ElseIf nNatOper==2
			cQrySpd5+="AND S040A.CFOP LIKE '6%'  OR SUBSTRING(S040A.CFOP,1,1) <= '4' "
		Else
			cQrySpd5+="AND (S040A.CFOP LIKE '5%' OR S040A.CFOP LIKE '6%' OR S040A.CFOP LIKE '7%' OR SUBSTRING(S040A.CFOP,1,1) <= '4' )"
		EndIf
		cQrySpd5+=" AND S040A.ID_ENT=S004.ID_ENT
		cQrySpd5+=" AND S040A.CODITE=S004.CODITE
		cQrySpd5+=" AND S039.D_E_L_E_T_='' "
		cQrySpd5+=" AND S039A.D_E_L_E_T_='' "
		cQrySpd5+=" AND S040A.D_E_L_E_T_='' "
		cQrySpd5+=" AND S004.D_E_L_E_T_='' "
		cQrySpd5+=" ORDER BY S039A.DTRED, S039.SERFAB "
		cQrySpd5:=ChangeQuery(cQrySpd5)
		If Select("SPEDSIN5")<>0
			SPEDSIN5->(dbCloseArea())
		EndIf
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySpd5),"SPEDSIN5")
		
		If SPEDSIN5->(!Eof())
			Do While SPEDSIN5->(!Eof())
				cNumFab := SPEDSIN5->SERFAB
				cNumDoc := SPEDSIN5->NUMDOC
				cSerDoc := SPEDSIN5->SERIE
				cEspDoc := SPEDSIN5->MODELO
				cProd	:= SPEDSIN5->CODITE
				//=====================================================
				//SituaГЦo Tributaria
				//=====================================================
				//F    - Substituicao Tributaria - ICMS
				//I    - Isento - ICMS
				//CANC - Cancelamentos ICMS/ISSQN
				//N    - Nao Icindencia - ICMS
				//D    - Descontos - ICMS/ISSQN/Nao Operacionais
				//FS   - Substituicao Tributaria - ISSQN
				//T    - Tributado ICMS
				//S    - Tributado ISSQN
				//=====================================================
				If UPPER(SUBSTR(ALLTRIM(SPEDSIN5->CODTOT),1,1)) == "F" .And. UPPER(SUBSTR(ALLTRIM(SPEDSIN5->CODTOT),2,1))$"01234567890"
					cSitTrib:="F"
				ElseIf UPPER(SUBSTR(ALLTRIM(SPEDSIN5->CODTOT),1,1)) == "I"
					cSitTrib:="I"
				ElseIf UPPER(SUBSTR(ALLTRIM(SPEDSIN5->CODTOT),1,3)) == "CAN"
					cSitTrib:="CANC"
				ElseIf UPPER(SUBSTR(ALLTRIM(SPEDSIN5->CODTOT),1,1)) == "N"
					cSitTrib:="N"
				ElseIf UPPER(SUBSTR(ALLTRIM(SPEDSIN5->CODTOT),1,1)) == "D"
					cSitTrib:="D"
				ElseIf UPPER(SUBSTR(ALLTRIM(SPEDSIN5->CODTOT),1,2)) == "FS"
					cSitTrib:="ISS"
				ElseIf UPPER(SUBSTR(ALLTRIM(SPEDSIN5->CODTOT),1,1)) == "T" .Or. UPPER(SUBSTR(ALLTRIM(SPEDSIN5->CODTOT),3,1)) == "T"
					cSitTrib:=Iif(UPPER(SUBSTR(ALLTRIM(SPEDSIN5->CODTOT),1,1))=="T",SUBSTR(ALLTRIM(SPEDSIN5->CODTOT),2,4),SUBSTR(ALLTRIM(SPEDSIN4->CODTOT),4,4))//Tributado ICMS
				ElseIf UPPER(SUBSTR(ALLTRIM(SPEDSIN5->CODTOT),1,1)) == "S" .Or. UPPER(SUBSTR(ALLTRIM(SPEDSIN5->CODTOT),3,1)) == "S"
					cSitTrib:=Iif(UPPER(SUBSTR(ALLTRIM(SPEDSIN5->CODTOT),1,1))=="S",SUBSTR(ALLTRIM(SPEDSIN5->CODTOT),2,4),SUBSTR(ALLTRIM(SPEDSIN4->CODTOT),4,4))//Tributado ISSQN
				Else
					cSitTrib:=SPEDSIN5->CODTOT
				Endif
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁGrava Registro Tipo 60D e Tipo 60IЁ
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If nGer60ID == 2//Gera Registro 60D e 60I(1-Nao|2-Sim)-GER60ID
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁGrava Registro Tipo D60Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If Select("D60")>0
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Indice da tabela temporaria D60                                                            Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//DTOS(D60_EMISS)+D60_CODPRO+D60_NUMFAB                                                      Ё
						//DTOS(D60_EMISS)+D60_NUMFAB                                                                 Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						If D60->(DbSeek(SPEDSIN5->DTRED+cProd+cNumFab))
							RecLock("D60",.F.)
							D60->D60_QUANT  += SPEDSIN5->QTD
							D60->D60_VALOR  += SPEDSIN5->VLR
							D60->D60_BSICM  += SPEDSIN5->BASEICM
							D60->D60_VLICM  += Iif(cSitTrib$"F|N|I",0,SPEDSIN5->VLRICM)
							D60->(MsUnlock())
						Else
							MemoWrite(aParTSF[1][16],"*****Processando Registro D60*****")
							If aScan(aProdReg,{|x| AllTrim(x[1])==Alltrim(cProd)})==0
								Aadd(aProdReg,{cProd})
							Endif
							nCountD60++
							RecLock("D60",.T.)
							D60->D60_EMISS  := STOD(SPEDSIN5->DTRED)
							D60->D60_NUMFAB := cNumFab
							D60->D60_CODPRO := cProd
							D60->D60_QUANT  := SPEDSIN5->QTD
							D60->D60_VALOR  := SPEDSIN5->VLR
							D60->D60_BSICM  := SPEDSIN5->BASEICM
							D60->D60_SITTRI := cSitTrib
							D60->D60_VLICM  := Iif(cSitTrib$"F|N|I",0,SPEDSIN5->VLRICM)
							D60->(MsUnlock())
						Endif
					Endif
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁGrava Registro Tipo I60Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If Select("I60")>0
						If Alltrim(cEspDoc)$"2C|2D"
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Indice da tabela temporaria I60                                                            Ё
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//DTOS(I60_EMISS)+I60_NUMFAB+I60_COO+I60_CODPRO                                              Ё
							//DTOS(I60_EMISS)+I60_NUMFAB                                                                 Ё
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							If !I60->(DbSeek(SPEDSIN5->DTRED+cNumFab+cNumDoc))
								nItem	:=	1
							Else
								nItem++
							Endif
							MemoWrite(aParTSF[1][16],"*****Processando Registro I60*****")
							If aScan(aProdReg,{|x| AllTrim(x[1])==Alltrim(cProd)})==0
								Aadd(aProdReg,{cProd})
							Endif
							nCountI60++
							RecLock("I60",.T.)
							I60->I60_EMISS  := STOD(SPEDSIN5->DTRED)
							I60->I60_NUMFAB := cNumFab
							I60->I60_COO    := cNumDoc
							I60->I60_MODELO := cEspDoc
							I60->I60_ITEM   := StrZero(nItem,3)
							I60->I60_SITTRI := cSitTrib
							I60->I60_CODPRO := cProd
							I60->I60_VLUNI  += SPEDSIN5->VLR
							I60->I60_QUANT  += SPEDSIN5->QTD
							I60->I60_BSICM  += SPEDSIN5->BASEICM
							I60->I60_VLICM  += Iif(cSitTrib$"F|N|I",0,SPEDSIN5->VLRICM)
							I60->(MsUnlock())
						Endif
					Endif
				Endif
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁGrava Registro Tipo R60Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If nGer60R == 2//GER60R-"Gera Registro 60R(1-Nao|2-Sim)"
					If Select("R60")>0
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Indice da tabela temporaria R60                                                            Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//R60_MESANO+R60_CODPRO+R60_SITTRI                                                           Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						cEmiss := ""
						cEmiss := Substr(SPEDSIN5->DTRED,5,2)+Substr(SPEDSIN5->DTRED,1,4)
						DbSelectArea("R60")
						R60->(DbSetOrder(1))
						R60->(DbGoTop())
						If R60->(DbSeek(cEmiss+cProd+cSitTrib))
							RecLock("R60",.F.)
							R60->R60_QUANT	+=	SPEDSIN5->QTD
							R60->R60_VALOR	+=	SPEDSIN5->VLR
							R60->R60_BSICM	+=	SPEDSIN5->BASEICM
							R60->(MsUnlock())
						Else
							MemoWrite(aParTSF[1][16],"*****Processando Registro R60*****")
							If aScan(aProdReg,{|x| AllTrim(x[1])==Alltrim(cProd)})==0
								Aadd(aProdReg,{cProd})
							Endif
							nCountR60++
							RecLock("R60",.T.)
							R60->R60_MESANO	:=	cEmiss
							R60->R60_CODPRO	:=	cProd
							R60->R60_QUANT	:=	SPEDSIN5->QTD
							R60->R60_VALOR	:=	SPEDSIN5->VLR
							R60->R60_BSICM	:=	SPEDSIN5->BASEICM
							R60->R60_SITTRI	:=	cSitTrib
							R60->(MsUnlock())
						Endif
					Endif
				Endif
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁGrava Registro Tipo R75Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If nGer60ID==2 .Or. nGer60R==2 //GER60ID-"Gera Registro 60I e 60D" ou GER60R-"Gera Registro 60R" 
					//зддддддддддддддддддддддддддддддддддддддддддд©
					//Ё% de Reducao do ICMS nas Operacoes InternasЁ
					//юддддддддддддддддддддддддддддддддддддддддддды
					nRedBase := 0
					If SPEDSIN5->BASEICM >=100
						nRedBase :=0
					ElseIf SPEDSIN5->BASEICM > 0
						nRedBase :=	(100-SPEDSIN5->BASEICM)
					Else
						nRedBase := SPEDSIN5->BASEICM
					Endif
					If Select("R75")>0
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Indice da tabela temporaria R75                                                            Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//DTOS(A75_DTAINI)+DTOS(A75_DTAFIM)+A75_PROD+A75_CODNCM+A75_UM                               Ё
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						DbSelectArea("R75")
						R75->(DbSetOrder(1))
						R75->(DbGoTop())
						If !R75->(dbSeek (cDtIni+cDtFim+cProd))
							If aScan(aProdReg,{|x| AllTrim(x[1])==Alltrim(cProd)})>0
								MemoWrite(aParTSF[1][16],"*****Processando Registro R75*****")
								nCountR75++
								RecLock("R75",.T.)
								R75->A75_DTAINI	:= STOD(cDtIni)
								R75->A75_DTAFIM	:= STOD(cDTFim)
								R75->A75_PROD  	:= cProd
								R75->A75_CODNCM	:= SPEDSIN5->NCM
								R75->A75_DESCR	:= SPEDSIN5->DESCR
								R75->A75_UM    	:= SPEDSIN5->UM
								R75->A75_ALQIPI	:= 0
								R75->A75_ALQICM	:= STRZERO(SPEDSIN5->ALIQICM,5)
								R75->A75_REDBSE	:= nRedBase
								R75->A75_BRICMS := SPEDSIN5->BRICMS
								R75->(MsUnlock())
							Endif
						Endif
					Endif
				Endif
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁGrava Registro Tipo 88R                                        Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If Select("R88")>0
					DbselectArea("R88")
					R88->(DbSetOrder(1))
					R88->(DbGoTop())
					If !R88->(DbSeek(cNumDoc+cSerDoc))//A88_NTFISC+A88_SERIE						
						MemoWrite(aParTSF[1][16],"*****Processando Registro R88*****")
						nCountR88++
						RecLock("R88",.T.)										
						R88->A88_CNPJ   := cCnpjCPF
						R88->A88_MODELO := cEspDoc
						R88->A88_SERIE  := cSerDoc
						R88->A88_NTFISC := cNumDoc
						R88->A88_CFOP   := SPEDSIN5->CFOP
						R88->A88_CST    := SPEDSIN5->CSTICM
						R88->A88_NUMITE := SPEDSIN5->NUMITE
						R88->A88_CODITE := cProd
						R88->A88_SERFAB := cNumFab 
						R88->(MsUnlock())
					Endif	
				Endif
				SPEDSIN5->(dbSkip())
			EndDo
		Endif
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁGrava Registro Tipo R74 - Registro de Inventario               Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If Select("R74")>0
			If nNatOper==3
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Indice da tabela temporaria R74                                                            Ё
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//DTOS(A74_DTINVE)                                                                           Ё
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				If nGerInv==2//GERINV-"Gera Inventario"
					cQrySpd6:=" SELECT S043.DTINV,S043.CODITE, S043.UM, S043.QTD, S043.VLRUNIT,S043.VLRTOT,S043.INDPROP "
					cQrySpd6+=" FROM SPED043 S043 "
					cQrySpd6+=" WHERE S043.ID_ENT = '"+cCdIdEnt+"' "
					//				cQrySpd6+=" AND S043.IDPART = '"+cCdIdPart+"' "
					cQrySpd6+=" AND S043.DTINV 	BETWEEN '"+cDtIni+"' AND '"+cDtFim+"' "
					cQrySpd6+=" AND S043.D_E_L_E_T_='' "
					cQrySpd6:=ChangeQuery(cQrySpd6)
					
					If Select("SPEDSIN6")<>0
						SPEDSIN6->(dbCloseArea())
					EndIf
					
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySpd6),"SPEDSIN6")
					
					If SPEDSIN6->(!Eof())
						Do While SPEDSIN6->(!Eof())
							DbSelectArea("R74")
							R74->(DbsetOrder(1))
							R74->(DbGoTop())
							If !R74->(DbSeek(SPEDSIN6->DTINV+SPEDSIN6->CODITE)) 
								If aScan(aProdR74,{|x| AllTrim(x[1])==Alltrim(SPEDSIN6->CODITE)})==0
									Aadd(aProdR74,{Alltrim(SPEDSIN6->CODITE)})
								Endif
								MemoWrite(aParTSF[1][16],"*****Processando Registro R74*****")
								//==================================================================
								//Codigo de Posse
								//==================================================================
								//1	- Mercadorias de propriedade do Informante e em seu poder
								//2	- Mercadorias de propriedade do Informante em poder de terceiros
								//3	- Mercadorias de propriedade de terceiros em poder do Informante
								//==================================================================
								If !SPEDSIN6->INDPROP$"1/2/3"
									aParTSF[1][17]+= "CСdigo de Posse da Mercadoria "+Alltrim(SPEDSIN6->CODITE)+" Inventariada Invalido: "+SPEDSIN6->INDPROP+CHR(13)+CHR(10)
								Endif
								nCountR74++
								RecLock("R74",.T.)
								R74->A74_DTINVE:= STOD(SPEDSIN6->DTINV)
								R74->A74_PRODUT:= SPEDSIN6->CODITE
								R74->A74_QUANT := SPEDSIN6->QTD
								R74->A74_CUSTO := (SPEDSIN6->QTD*SPEDSIN6->VLRUNIT)
								R74->A74_SITUAC:= SPEDSIN6->INDPROP
								R74->A74_CNPJ  := Iif(SPEDSIN6->INDPROP=="1",Replicate("0",14),cCnpjCPF)
								R74->A74_IE    := Iif(SPEDSIN6->INDPROP=="1",Space(14),cIE)
								R74->A74_UF    := cUFIdEnt
								R74->(MsUnlock())
							Endif
							SPEDSIN6->(DbSkip())
						End     
					Else
						aParTSF[1][17]+= "Registro R74 - NЦo hА dados no cadastro do Inventario da Entidade:"+cCdIdEnt+". Verifique se existem informaГУes na tabela SPED043."+CHR(13)+CHR(10)
					Endif
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁGrava Registro 75 de acordo com o registro 74 - Relacao de Produtos e Servicos   Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If Select("R75")>0
						cNcm  		:= ""
						cProd 		:= ""
						cSitTrib	:= ""
						DbSelectArea("R74")
						R74->(dbGoTop())
						Do While R74->(!Eof())
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Indice da tabela temporaria R75                                                            Ё
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//DTOS(A75_DTAINI)+DTOS(A75_DTAFIM)+A75_PROD+A75_CODNCM+A75_UM                               Ё
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							DbSelectArea("SPED004")
							SPED004->(DbSetOrder(1))
							SPED004->(DbGoTop())
							If SPED004->(DbSeek(cCdIdEnt+R74->A74_PRODUT+Space(250-Len(R74->A74_PRODUT))))
								cSeek :=cDtIni+cDtFim+R74->A74_PRODUT
								DbSelectArea("R75")
								R75->(dbGoTop())
								If R75->(!DbSeek(cSeek)) .And. R74->A74_UF <> "EX" .And. nGerInv == 2
									If aScan(aProdR74,{|x| AllTrim(x[1])==Alltrim(SPED004->CODITE)})>0
										MemoWrite(aParTSF[1][16],"*****Processando Registro R75*****")
										nCountR75++
										RecLock("R75",.T.)
										R75->A75_DTAINI	:= STOD(cDtIni)
										R75->A75_DTAFIM	:= STOD(cDtFim)
										R75->A75_PROD  	:= SPED004->CODITE
										R75->A75_PRORI	:= SPED004->CODITE
										R75->A75_CODNCM	:= SPED004->NCM
										R75->A75_DESCR	:= "NCM: "+SPED004->NCM
										R75->A75_UM    	:= "UM"
										R75->A75_ALQIPI	:= SPED004->ALQIPI
										R75->A75_ALQICM	:= STRZERO(SPED004->ALQICM,5)
										R75->A75_BRICMS	:= 0
										R75->A75_SITTRI	:= "000"
										R75->A75_REDBSE	:= 0
										R75->(MsUnlock())
								    Endif
									If R74->A74_UF == "EX"
										RecLock("R74",.F.)
										dbDelete()
										R74->(MsUnlock())
									Endif
								EndIf
							Else	
								aParTSF[1][17]+= "Registro R74 - Produto nЦo encontrado no Cadastro de Inventario. Cod. Produto: "+alltrim(R74->A74_PRODUT)+CHR(13)+CHR(10)
							Endif
							R74->(dbSkip())
						End
					Endif
				Endif
			Endif	
//			If lR75
				If Select("R75")>0
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Indice da tabela temporaria R75                                                            Ё
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//DTOS(A75_DTAINI)+DTOS(A75_DTAFIM)+A75_PROD+A75_CODNCM+A75_UM                               Ё
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					nCount:=1
					For nCount:=1 To Len(aProdReg)  
						If aScan(aProdR74,{|x| AllTrim(x[1])==Alltrim(aProdReg[nCount][1])})==0
							DbSelectArea("SPED004")
							SPED004->(DbSetOrder(1))
							SPED004->(DbGoTop())
							If SPED004->(DbSeek(cCdIdEnt+aProdReg[nCount][1]+Space(250-Len(aProdReg[nCount][1]))))		
								DbSelectArea("R75")
								R75->(DbSetOrder(1))
								R75->(DbGoTop())
								If !R75->(dbSeek(cDtIni+cDtFim+aProdReg[nCount][1]))
									MemoWrite(aParTSF[1][16],"*****Processando Registro R75*****")
									nCountR75++
									RecLock("R75",.T.)
									R75->A75_DTAINI	:= STOD(cDtIni)
									R75->A75_DTAFIM	:= STOD(cDTFim)
									R75->A75_PROD  	:= SPED004->CODITE
									R75->A75_PRORI	:= SPED004->CODITE
									R75->A75_CODNCM	:= SPED004->NCM
									R75->A75_DESCR	:= "NCM: "+SPED004->NCM
									R75->A75_UM    	:= "UM"
									R75->A75_ALQIPI	:= SPED004->ALQIPI
									R75->A75_ALQICM	:= STRZERO(SPED004->ALQICM,5)
									R75->A75_BRICMS	:= 0
									R75->A75_SITTRI	:= "000"
									R75->A75_REDBSE	:= 0
									R75->(MsUnlock())
								Endif
							Else
								aParTSF[1][17]+= "Registro R75 - Produto nЦo encontrado. Cod. Produto: "+alltrim(aProdReg[nCount][1])+CHR(13)+CHR(10)
							Endif	
						Endif	
					Next	
				Endif	
			//Endif
		Endif
	Else
		MemoWrite(aParTSF[1][16],"NЦo existe registros relacionado a entidade")
	Endif
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁArmazena os registros 60 M/A/D/I                             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	SpedOrd(nGer60ID)//GER60ID-"Gera Registro 60I e 60D"
Endif                                      
aParTSF[1][17]+= Replicate("-",120)+CHR(13)+CHR(10)
aParTSF[1][17]+="OBSERVAгцO: " +CHR(13)+CHR(10)
aParTSF[1][17]+= Replicate("-",120)+CHR(13)+CHR(10)
If nNatOper<>3
	aParTSF[1][17]+= "Arquivo InterEstaduais nЦo deve conter Registro R74."+CHR(13)+CHR(10)				
Endif
If lPais        
	If Len(aComexPais)>0
		aParTSF[1][17]+= Replicate("=",50)+CHR(13)+CHR(10)
		aParTSF[1][17]+= "SISCOMEX-TABELA PAISES"+CHR(13)+CHR(10)
		aParTSF[1][17]+= Replicate("=",50)+CHR(13)+CHR(10)
		For nCount:=1 To Len(aComexPais)
			aParTSF[1][17]+= aComexPais[nCount][1]+"-"+aComexPais[nCount][2]+CHR(13)+CHR(10)
		Next
	Endif
Endif
If lTpCarga             
	If Len(aComexCarg)>0
		aParTSF[1][17]+= Replicate("=",50) +CHR(13)+CHR(10)
		aParTSF[1][17]+= "SISCOMEX-TABELA TIPO DOCUMENTO DE CARGA"+CHR(13)+CHR(10)
		aParTSF[1][17]+= Replicate("=",50) +CHR(13)+CHR(10)
		For nCount:=1 To Len(aComexCarg)
			aParTSF[1][17]+= aComexCarg[nCount][1]+"-"+aComexCarg[nCount][2]+CHR(13)+CHR(10)
		Next
	Endif
Endif
If (nCountR50+nCountR51+nCountR53+nCountR54+nCountR55+nCountR56+nCountR57+nCountM60+nCountA60+nCountD60+nCountI60+nCountR60+nCountR61+nCountR70+nCountR71+nCountR74+nCountR75+nCountR76+nCountR77+nCountR85+nCountR86+nCountR88) == 0
	aParTSF[1][17]+="NЦo foram processados nenhum registros relacionado a entidade de acordo com a parametrizaГЦo" +CHR(13)+CHR(10)
Endif
aParTSF[1][17]+=cVarObs                              
aParTSF[1][17]+= Replicate("=",120)+CHR(13)+CHR(10)
aParTSF[1][17]+="SPED - Quantidade de Registros processados por Tipo: " +CHR(13)+CHR(10)
aParTSF[1][17]+= Replicate("-",120)+CHR(13)+CHR(10)                
aParTSF[1][17]+="R10-QTD:"+Iif(Empty(cCdIdEnt),"0","1")+ CHR(13)+CHR(10)
aParTSF[1][17]+="R11-QTD:"+Iif(Empty(cCdIdEnt),"0","1")+ CHR(13)+CHR(10)
aParTSF[1][17]+="R50-QTD:"+ALLTRIM(STR(nCountR50))+ CHR(13)+CHR(10)
aParTSF[1][17]+="R51-QTD:"+ALLTRIM(STR(nCountR51))+ CHR(13)+CHR(10)
aParTSF[1][17]+="R53-QTD:"+ALLTRIM(STR(nCountR53))+ CHR(13)+CHR(10)
aParTSF[1][17]+="R54-QTD:"+ALLTRIM(STR(nCountR54))+ CHR(13)+CHR(10)
aParTSF[1][17]+="R55-QTD:"+ALLTRIM(STR(nCountR55))+ CHR(13)+CHR(10)
aParTSF[1][17]+="R56-QTD:"+ALLTRIM(STR(nCountR56))+ CHR(13)+CHR(10)
aParTSF[1][17]+="R57-QTD:"+ALLTRIM(STR(nCountR57))+ CHR(13)+CHR(10)
aParTSF[1][17]+="M60-QTD:"+ALLTRIM(STR(nCountM60))+ CHR(13)+CHR(10)
aParTSF[1][17]+="A60-QTD:"+ALLTRIM(STR(nCountA60))+ CHR(13)+CHR(10)
aParTSF[1][17]+="D60-QTD:"+ALLTRIM(STR(nCountD60))+ CHR(13)+CHR(10)
aParTSF[1][17]+="I60-QTD:"+ALLTRIM(STR(nCountI60))+ CHR(13)+CHR(10)
aParTSF[1][17]+="R60-QTD:"+ALLTRIM(STR(nCountR60))+ CHR(13)+CHR(10)
aParTSF[1][17]+="R61-QTD:"+ALLTRIM(STR(nCountR61+nCountI61))+ CHR(13)+CHR(10)
aParTSF[1][17]+="R70-QTD:"+ALLTRIM(STR(nCountR70))+ CHR(13)+CHR(10)
aParTSF[1][17]+="R71-QTD:"+ALLTRIM(STR(nCountR71))+ CHR(13)+CHR(10)
aParTSF[1][17]+="R74-QTD:"+ALLTRIM(STR(nCountR74))+ CHR(13)+CHR(10)
aParTSF[1][17]+="R75-QTD:"+ALLTRIM(STR(nCountR75))+ CHR(13)+CHR(10)
aParTSF[1][17]+="R76-QTD:"+ALLTRIM(STR(nCountR76))+ CHR(13)+CHR(10)
aParTSF[1][17]+="R77-QTD:"+ALLTRIM(STR(nCountR77))+ CHR(13)+CHR(10)
aParTSF[1][17]+="R85-QTD:"+ALLTRIM(STR(nCountR85))+ CHR(13)+CHR(10)
aParTSF[1][17]+="R86-QTD:"+ALLTRIM(STR(nCountR86))+ CHR(13)+CHR(10)
aParTSF[1][17]+="R88-QTD:"+ALLTRIM(STR(nCountR88))+ CHR(13)+CHR(10)
aParTSF[1][17]+= Replicate("=",120)+CHR(13)+CHR(10)
aParTSF[1][17]+= "Geracao do arquivo de retorno concluida em " + Time() + CHR(13)+CHR(10)
//Grava arquivo de Log    
nHdlLog	:=	MsFCreate ("/FTP/LOGS/"+cFileLog)
If (nHdlLog>=0)
	FWrite (nHdlLog, aParTSF[1][17])
	FClose (nHdlLog)
EndIf

If File("/FTP/LOGS/"+cFileLog)
	cMsg:="Log do processamento: <log>"+Alltrim(cFileLog)+"<log>"+CHR(13)+CHR(10)
EndIf
MemoWrite(aParTSF[1][16],"GeraГЦo Concluida." + cMsg)
Return(aTrbs)
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠имммммммямммммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Funcao ЁSintSpedNFE  ╨Autor  Ё Marcos Kato        ╨ Data Ё  18/11/09   ╨╠╠
╠╠лмммммммьмммммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.  ЁProcessamento das informacoes da Nota Fiscal Eletronica a ser  ╨╠╠
╠╠╨       Ёutilizada para o Sintegra                                      ╨╠╠
╠╠лмммммммьммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨RetornoЁ                                                               ╨╠╠
╠╠лмммммммьммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso    Ё Funcao: SintTSS                                               ╨╠╠
╠╠хмммммммоммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Function SintSpedNFE(cIdEnt,dDataIni,dDataFim,cFileMsg,cTxtLog)
Local cQrySpdNfe:=""
Local cFileLog  :=""
Local cCdIdEnt  :="", cDtIni   :="", cDtFim   :="", cXmlNFE  :="", cXmlCanc :="", cErro    :="", cAviso   :="", cUFIdEnt :="", cCnpjEnt :="", cInscEnt :=""
Local cNumNFE   :="", cSerNFE  :="", cUFNFE   :="",	cEmitNFE :="", cFretNFE :="", cCnpjPart:="", cInscPart:="",	cUFIdPart:="", cCMunPart:="", cSitDoc  :=""
Local cNomePart :="", cItemNFE :="", cCodPrd  :="", cDescPrd :="", cUMPrd   :="", cCfopPrd :="", cNCMPrd  :="", cCSTIcms :="", cCSTIpi  :=""
Local cCSTCof   :="", cCstPis  :="", cEmissao :="", cEmisNFE :="", cNfeChv  :="" 
Local nQtdPrd   :=0 , nVlrPrd  :=0 , nBsIcms  :=0 , nAlqIcms :=0 , nVlrIcms :=0 , nBsIpi   :=0 , nAlqIpi  :=0 , nVlrIpi  :=0 , nCont	  :=0, nQtdNfe := 0
Local lErro     := .F.
Private oObjSped, oObjCanc

InitSped()

If Select("SPED003")==0
	LoadDicSPED("SPED003")
Endif        
If Select("SPED004")==0
	LoadDicSPED("SPED004")
Endif
If Select("SPED008")==0
	LoadDicSPED("SPED008")
Endif
If Select("SPED008A")==0
	LoadDicSPED("SPED008A")
Endif
If Select("SPED023")==0
	LoadDicSPED("SPED023")
Endif

cCdIdEnt:=cIdEnt       	    //IDENT
cDtIni  :=DTOS(dDataIni) 	//DATAINI
cDtFim  :=DTOS(dDataFim) 	//DATAFIM
cFileLog  := Alltrim(cIdEnt)+"NFE_LOGS.log"
//INFORMCACAO DA ENTIDADE
DbSelectArea("SPED001")
SPED001->(Dbsetorder(1))
If DbSeek(cCdIdEnt)
	cUFIdEnt:=SPED001->UF
	cCnpjEnt:=SPED001->CNPJ
	cInscEnt:=SPED001->IE
Endif


cQrySpdNfe:="SELECT S050.ID_ENT, S050.NFE_ID, S054.NFE_CHV "
cQrySpdNfe+="FROM SPED050 S050, SPED054 S054 "
cQrySpdNfe+="WHERE S050.ID_ENT = '"+cCdIdEnt+"' "
cQrySpdNfe+="AND S050.MODELO = '55' "
cQrySpdNfe+="AND S050.NFE_ID=S054.NFE_ID "
cQrySpdNfe+="AND S050.DATE_NFE BETWEEN '"+cDtIni+"' AND '"+cDtFim+"' "
cQrySpdNfe+="AND S050.ID_ENT = S054.ID_ENT "
cQrySpdNfe+="AND S050.D_E_L_E_T_='' "
cQrySpdNfe+="AND S054.D_E_L_E_T_='' "
cQrySpdNfe+="ORDER BY S050.ID_ENT, S050.NFE_ID	"

cQrySpdNfe:=ChangeQuery(cQrySpdNfe)
If Select("SPEDNFE")<>0
	SPEDNFE->(dbCloseArea())
EndIf

cTxtLog+= Replicate("=",120)+CHR(13)+CHR(10)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySpdNfe),"SPEDNFE")
If SPEDNFE->(!Eof())
	Do While SPEDNFE->(!Eof())
		DbSelectArea("SPED050")
		SPED050->(DbSetOrder(1))
		If SPED050->(Dbseek(SPEDNFE->ID_ENT+SPEDNFE->NFE_ID))
			cNfeChv := SPEDNFE->NFE_CHV
			MemoWrite(cFileMsg,"Processando ID:"+SPEDNFE->ID_ENT+" Nfe ID: "+Alltrim(SPEDNFE->NFE_ID))
			If !Empty(SPED050->XML_ERP)
				cXmlNFE := SPED050->XML_ERP
				oObjSped:=XmlParser(cXmlNFE,"_",@cErro,@cAviso)
				//Verifica a situacao da Nota Fiscal
				cSitDoc := "00"
				If SPED050->STATUSCANC==2 .And. !Empty(SPED050->XML_SIGCAN)//1-NFe Recebida|2-NFe Cancelada|3-NFe com falha de cancelamento/inutilizacao
					cErro:=""
					cAviso:=""
					cXmlCanc:=SPED050->XML_SIGCAN
					oObjCanc:=XmlParser(cXmlCanc,"_",@cErro,@cAviso)
					If Type("oObjCanc:_CANCNFE:_INFCANC")=="O"
						cSitDoc :="02"//Codigo 02 ou 03 Documento Cancelado
					Endif
				Endif
				If ValType(oObjSped)=="O"
					If Type("oObjSped:_NFE:_INFNFE:_EMIT:_CNPJ")=="O" .And. Type("oObjSped:_NFE:_INFNFE:_IDE:_MOD")=="O"
						cCnpjCpf:=Alltrim(oObjSped:_NFE:_INFNFE:_EMIT:_CNPJ:TEXT)
						If Len(cCnpjCpf)>=14
							nIndPart:=3//ID_ENT+CNPJ
						Else
							nIndPart:=4//ID_ENT+CPF
						Endif
						If Alltrim(oObjSped:_NFE:_INFNFE:_IDE:_MOD:TEXT)=="55"//MODELO DA NOTA
							DbSelectArea("SPED003")
							SPED003->(DbSetOrder(nIndPart))
							SPED003->(DbGoTop())
							If SPED003->(DbSeek(cCdIdEnt+cCnpjCpf))
								cIdPart:=SPED003->ID_PART
								
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Indice da tabela temporaria SPED008                                                        Ё
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//ID_ENT, NFID                                                                               Ё
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								If Type("oObjSped:_NFE:_INFNFE:_IDE:_NNF")=="O"
									cNFID	 := oObjSped:_NFE:_INFNFE:_IDE:_NNF:TEXT
									cNumNFE  :=StrZero(Val(Iif(Len(oObjSped:_NFE:_INFNFE:_IDE:_NNF:TEXT)>6,Right(oObjSped:_NFE:_INFNFE:_IDE:_NNF:TEXT,6),oObjSped:_NFE:_INFNFE:_IDE:_NNF:TEXT)),6)//CODIGO DA NF
								Else
									cNFID	 := SPED050->NFE_ID
									cNumNFE  :=StrZero(Val(Iif(Len(Alltrim(SPED050->NFE_ID))>6,Right(SPED050->NFE_ID,6),Alltrim(SPED050->NFE_ID))),6)                                 //CODIGO DA NF
								Endif
								
								cEmissao:=Iif(Type("oObjSped:_NFE:_INFNFE:_IDE:_DEMI")=="O",Alltrim(oObjSped:_NFE:_INFNFE:_IDE:_DEMI:TEXT),DTOS(SPED050->DATE_NFE)) //DATA EMISSAO DA NOTA
								cEmisNfe:=""
								For nCont:=1 To Len(cEmissao)
									If !SubStr(cEmissao,nCont,1)$"-/|*.\"
										cEmisNfe+=SubStr(cEmissao,nCont,1)
									Endif
								Next
								
								cSerNfe :=Iif(Type("oObjSped:_NFE:_INFNFE:_IDE:_SERIE")=="O",oObjSped:_NFE:_INFNFE:_IDE:_SERIE:TEXT,"")     //SERIE
								cSerNFe :=Alltrim(cSerNfe)+Space(3-Len(Alltrim(cSerNfe)))
								
								cUFNfe  :=Iif(Type("oObjSped:_NFE:_INFNFE:_IDE:_CUF")=="O"   ,SPEDRetEst(Substr(oObjSped:_NFE:_INFNFE:_IDE:_CUF:TEXT,1,2)),"")//CODIGO DA UF
								cEmitNfe:=IiF(Type("oObjSped:_NFE:_INFNFE:_IDE:_EMIT")=="O"  ,oObjSped:_NFE:_INFNFE:_IDE:_EMIT,"0")//EMITENTE (0-Proprio|1-Terceiros) ????
								cTipRec :=IiF(Type("oObjSped:_NFE:_INFNFE:_IDE:_INDPAG")=="O",oObjSped:_NFE:_INFNFE:_IDE:_INDPAG:TEXT,"0")
								cNatOpe :=IiF(Type("oObjSped:_NFE:_INFNFE:_IDE:_NATOP")=="O" ,oObjSped:_NFE:_INFNFE:_IDE:_NATOP:TEXT,"0")
								cTipNfe :=IiF(Type("oObjSped:_NFE:_INFNFE:_IDE:_TPNF")=="O"  ,oObjSped:_NFE:_INFNFE:_IDE:_TPNF:TEXT,"0")
								cFretNfe:=Iif(Type("oObjSped:_NFE:_INFNFE:_TRANSP:_MODFRETE")=="O" ,oObjSped:_NFE:_INFNFE:_TRANSP:_MODFRETE:TEXT,"")         //MODELO FRETE
								cCompl  := Iif(Type("oObjSped:_NFE:_INFNFE:_EMIT:_ENDEREMIT:_XCPL:TEXT")=="O" ,oObjSped:_NFE:_INFNFE:_EMIT:_ENDEREMIT:_XCPL:TEXT,"")//COMPLEMENTO
								
								
								//DESTINATARIO
								If Type("OOBJSPED:_NFE:_INFNFE:_DEST:_CNPJ")=="O"
									cCnpjPart := AllTrim(oObjSped:_NFE:_INFNFE:_DEST:_CNPJ:TEXT)
								ElseIF Type("oObjSped:_NFE:_INFNFE:_DEST:_CPF")=="O"
									cCnpjPart := AllTrim(oObjSped:_NFE:_INFNFE:_DEST:_CPF:TEXT)
								Else
									cCnpjPart := SPED050->CNPJDEST
								Endif
								cInscPart:=Iif(Type("oObjSped:_NFE:_INFNFE:_DEST:_IE")=="O",oObjSped:_NFE:_INFNFE:_DEST:_IE:TEXT,"")                           //INSCRICAO ESTADUAL
								cUFIdPart:=Iif(Type("oObjSped:_NFE:_INFNFE:_DEST:_ENDERDEST:_UF")=="O",oObjSped:_NFE:_INFNFE:_DEST:_ENDERDEST:_UF:TEXT,"")     //UF
								cCMunPart:=Iif(Type("oObjSped:_NFE:_INFNFE:_DEST:_ENDERDEST:_CMUN")=="O",oObjSped:_NFE:_INFNFE:_DEST:_ENDERDEST:_CMUN:TEXT,"") //CODIGO MUNICIPAL
								cNomePart:=Iif(Type("oObjSped:_NFE:_INFNFE:_DEST:_XNOME:")=="O",oObjSped:_NFE:_INFNFE:_DEST:_XNOME:TEXT,"")                     //NOME DO CLIENTE
								
								//VALORES TOTALIZADORES
								nVlrNfe :=Iif(Type("oObjSped:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VNF")=="O",;
								Val(oObjSped:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VNF:TEXT),0)                                //VALOR NOTA FISCAL
								nVlrMerc:=Iif(Type("oObjSped:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VPROD")=="O",;
								Val(oObjSped:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VPROD:TEXT),0)                              //VALOR MERCADORIA
								nVlrFrt :=Iif(Type("oObjSped:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VFRETE")=="O",;
								Val(oObjSped:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VFRETE:TEXT),0)                             //VALOR FRETE
								nVlrSeg :=Iif(Type("oObjSped:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VSEG")=="O",;
								Val(oObjSped:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VSEG:TEXT),0)                               //VALOR SEGURO
								nVlrDesc:=Iif(Type("oObjSped:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VDESC")=="O",;
								Val(oObjSped:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VDESC:TEXT),0)                              //VALOR DESCONTO
								nVlrDesp:=Iif(Type("oObjSped:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VOUTRO")=="O",;
								Val(oObjSped:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VOUTRO:TEXT),0)                             //VALOR DESPESA
								nVlrST:=Iif(Type("oObjSped:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VST")=="O",;
								Val(oObjSped:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VST:TEXT),0)                                //VALOR ST
								
								//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Grava registro na Tabela SPED008
								//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								If Select("SPED008")>0
									//========================================================================================
									//Inserindo o Cabecalho da NFE caso nЦo exista no Cadastro de Cabecalho Documentos Fiscais
									//========================================================================================
									DbSelectArea("SPED008")
									SPED008->(dbSetOrder(1))
									//									SPED008->(DbGoTop())
									If !(DbSeek(cCdIdEnt+cNFID+Space(250-Len(cNFID))))
										MemoWrite(cFileMsg,"Gravando dados na Tabela Cabecalho Documentos Fiscais")
										nQtdNfe++
										RecLock("SPED008",.T.)
										SPED008->ID_ENT  :=cCdIdEnt
										SPED008->NFID    :=cNFID
										SPED008->IDPART  :=cIdPart
									Else
										MemoWrite(cFileMsg,"Atualizando dados na Tabela Cabecalho Documentos Fiscais")
										nQtdNfe++
										RecLock("SPED008",.F.)
									Endif
									SPED008->CHVNFE  :=cNfeChv
									SPED008->ORIGEM  :="XMLTSS"
									SPED008->DTEMIS  :=STOD(cEmisNfe)
									SPED008->DTES    :=STOD(cEmisNfe)
									SPED008->MODELO  :="55"
									SPED008->NUMERO  :=cNumNfe
									SPED008->SERIE   :=cSerNfe
									SPED008->UF      :=cUfNfe
									SPED008->EMIT    :=cEmitNfe
									SPED008->VLRTOTAL:=nVlrNfe
									SPED008->VLRMERC :=nVlrMerc
									SPED008->TPFRT   :=cFretNfe
									SPED008->TPFRT   :=Iif(cFretNfe=="9","0","1")
									SPED008->VLRDESC :=nVlrDesc
									SPED008->VLRDESP :=nVlrDesp
									SPED008->VLRFRT  :=nVlrFrt
									SPED008->VLRSEG  :=nVlrSeg
									SPED008->SITUAC  :=cSitDoc
									SPED008->TPOPER  :=cNatOpe
									SPED008->CODCPL  :=cCompl
									SPED008->CODCLI  :=""
									SPED008->TIPREC  :=cTipRec
									MsUnlock()
									//========================================================================================
									//DETALHE DA NOTA FISCAL ELETRONICA
									//========================================================================================
									aDadNfe:={}
									If Type("oObjSped:_NFE:_INFNFE:_DET")=="A"
										For nCont:=1 To Len(oObjSped:_NFE:_INFNFE:_DET)
											//NUMERO DO ITEM
											cItemNFE:=Iif(Type("oObjSped:_NFE:_INFNFE:_DET["+Alltrim(Str(nCont))+"]:_NITEM")=="O",oObjSped:_NFE:_INFNFE:_DET[nCont]:_NITEM:TEXT,"001")
											cItemNFE:=STRZERO(VAL(cItemNFE),3)
											//INFORMACAO DO PRODUTO
											cCodPrd :=Iif(Type("oObjSped:_NFE:_INFNFE:_DET["+Alltrim(Str(nCont))+"]:_PROD:_CPROD")=="O",oObjSped:_NFE:_INFNFE:_DET[nCont]:_PROD:_CPROD:TEXT,"")    //COD.PROD.
											cDescPrd:=Iif(Type("oObjSped:_NFE:_INFNFE:_DET["+Alltrim(Str(nCont))+"]:_PROD:_XPROD")=="O",oObjSped:_NFE:_INFNFE:_DET[nCont]:_PROD:_XPROD:TEXT,"")    //DESCR.PROD.
											cGenPrd :=Iif(Type("oObjSped:_NFE:_INFNFE:_DET["+Alltrim(Str(nCont))+"]:_PROD:_GENERO")=="O",oObjSped:_NFE:_INFNFE:_DET[nCont]:_PROD:_GENERO:TEXT,"")  //GENERO
											cUMPrd  :=Iif(Type("oObjSped:_NFE:_INFNFE:_DET["+Alltrim(Str(nCont))+"]:_PROD:_UTRIB")=="O",oObjSped:_NFE:_INFNFE:_DET[nCont]:_PROD:_UTRIB:TEXT,"")    //UNIDADE MEDIDA
											cCfopPrd:=Iif(Type("oObjSped:_NFE:_INFNFE:_DET["+Alltrim(Str(nCont))+"]:_PROD:_CFOP")=="O" ,oObjSped:_NFE:_INFNFE:_DET[nCont]:_PROD:_CFOP:TEXT,"")	   //CFOP
											cNCMPrd :=Iif(Type("oObjSped:_NFE:_INFNFE:_DET["+Alltrim(Str(nCont))+"]:_PROD:_NCM")=="O"  ,oObjSped:_NFE:_INFNFE:_DET[nCont]:_PROD:_NCM:TEXT,"")      //NCM
											nQtdPrd :=Iif(Type("oObjSped:_NFE:_INFNFE:_DET["+Alltrim(Str(nCont))+"]:_PROD:_QCOM")=="O" ,Val(oObjSped:_NFE:_INFNFE:_DET[nCont]:_PROD:_QCOM:TEXT),0) //QUANTIDADE COMPRADA
											nVlrPrd :=Iif(Type("oObjSped:_NFE:_INFNFE:_DET["+Alltrim(Str(nCont))+"]:_PROD:_VPROD")=="O",Val(oObjSped:_NFE:_INFNFE:_DET[nCont]:_PROD:_VPROD:TEXT),0)//VALOR PRODUTO
											//VALORES ICMS
											If Type("oObjSped:_NFE:_INFNFE:_DET["+Alltrim(Str(nCont))+"]:_IMPOSTO:_ICMS:_ICMS00:_CST")=="O"
												cCSTIcms:=Iif(Len(oObjSped:_NFE:_INFNFE:_DET[nCont]:_IMPOSTO:_ICMS:_ICMS00:_CST:TEXT)==2,;
												oObjSped:_NFE:_INFNFE:_DET[nCont]:_IMPOSTO:_ICMS:_ICMS00:_CST:TEXT,;
												Substr(oObjSped:_NFE:_INFNFE:_DET[nCont]:_IMPOSTO:_ICMS:_ICMS00:_CST:TEXT,2,2))    //CST ICMS
												If Len(cCSTIcms)==2
													cCSTIcms:="0"+cCSTIcms
												Endif
											Endif
											nBsIcms :=IIf(Type("oObjSped:_NFE:_INFNFE:_DET["+Alltrim(Str(nCont))+"]:_IMPOSTO:_ICMS:_ICMS00:_VBC")=="O",;
											Val(oObjSped:_NFE:_INFNFE:_DET[nCont]:_IMPOSTO:_ICMS:_ICMS00:_VBC:TEXT),0)             //Base ICMS
											nAlqIcms:=IIf(Type("oObjSped:_NFE:_INFNFE:_DET["+Alltrim(Str(nCont))+"]:_IMPOSTO:_ICMS:_ICMS00:_PICMS")=="O",;
											Val(oObjSped:_NFE:_INFNFE:_DET[nCont]:_IMPOSTO:_ICMS:_ICMS00:_PICMS:TEXT),0)           //Aliquota ICMS
											nVlrIcms:=IIf(Type("oObjSped:_NFE:_INFNFE:_DET["+Alltrim(Str(nCont))+"]:_IMPOSTO:_ICMS:_ICMS00:_VICMS")=="O",;
											Val(oObjSped:_NFE:_INFNFE:_DET[nCOnt]:_IMPOSTO:_ICMS:_ICMS00:_VICMS:TEXT),0)           //Valor ICMS
											//VALORES IPI
											If Type("oObjSped:_NFE:_INFNFE:_DET["+Alltrim(Str(nCont))+"]:_IMPOSTO:_IPI:_IPITRIB:_CST:")=="O"
												cCSTIpi :=Iif(Len(oObjSped:_NFE:_INFNFE:_DET[nCont]:_IMPOSTO:_IPI:_IPITRIB:_CST:TEXT)==2,;
												oObjSped:_NFE:_INFNFE:_DET[nCont]:_IMPOSTO:_IPI:_IPITRIB:_CST:TEXT,;
												Substr(oObjSped:_NFE:_INFNFE:_DET[nCont]:_IMPOSTO:_IPI:_IPITRIB:_CST:TEXT,2,2))    //CST IPI
												If Len(cCSTIpi)==2
													cCSTIpi:="0"+cCSTIpi
												Endif
											Endif
											nBsIpi  :=IIf(Type("oObjSped:_NFE:_INFNFE:_DET["+Alltrim(Str(nCont))+"]:_IMPOSTO:_IPI:_IPITRIB:_VBC")=="O",;
											Val(oObjSped:_NFE:_INFNFE:_DET[nCont]:_IMPOSTO:_IPI:_IPITRIB:_VBC:TEXT),0)             //Base IPI
											nAlqIpi :=IIf(Type("oObjSped:_NFE:_INFNFE:_DET["+Alltrim(Str(nCont))+"]:_IMPOSTO:_IPI:_IPITRIB:_PIPI")=="O",;
											Val(oObjSped:_NFE:_INFNFE:_DET[nCont]:_IMPOSTO:_IPI:_IPITRIB:_PIPI:TEXT),0)            //Aliquota IPI
											nVlrIpi :=IIf(Type("oObjSped:_NFE:_INFNFE:_DET["+Alltrim(Str(nCont))+"]:_IMPOSTO:_IPI:_IPITRIB:_VIPI")=="O",;
											Val(oObjSped:_NFE:_INFNFE:_DET[nCOnt]:_IMPOSTO:_IPI:_IPITRIB:_VIPI:TEXT),0)            //Valor IPI
											//VALORES COFINS
											If Type("oObjSped:_NFE:_INFNFE:_DET["+Alltrim(Str(nCont))+"]:_IMPOSTO:_COFINS:_COFINSNT:_CST")=="O"
												cCSTCof :=Iif(Len(oObjSped:_NFE:_INFNFE:_DET[nCont]:_IMPOSTO:_COFINS:_COFINSNT:_CST:TEXT)==2,;
												oObjSped:_NFE:_INFNFE:_DET[nCont]:_IMPOSTO:_COFINS:_COFINSNT:_CST:TEXT,;
												Substr(oObjSped:_NFE:_INFNFE:_DET[nCont]:_IMPOSTO:_COFINS:_COFINSNT:_CST:TEXT,2,2))//CST COFINS
												If Len(cCSTCof)==2
													cCSTCof:="0"+cCSTCof
												Endif
											Endif
											//VALORES PIS
											If Type("oObjSped:_NFE:_INFNFE:_DET["+Alltrim(Str(nCont))+"]:_IMPOSTO:_PIS:_PISNT:_CST")=="O"
												cCSTPis :=Iif(Len(oObjSped:_NFE:_INFNFE:_DET[nCont]:_IMPOSTO:_PIS:_PISNT:_CST:TEXT)==2,;
												oObjSped:_NFE:_INFNFE:_DET[nCont]:_IMPOSTO:_PIS:_PISNT:_CST:TEXT,;
												Substr(oObjSped:_NFE:_INFNFE:_DET[nCont]:_IMPOSTO:_PIS:_PISNT:_CST:TEXT,2,2))      //CST PIS
												If Len(cCSTPis)==2
													cCSTPis:="0"+cCSTPis
												Endif
											Endif
											Aadd(aDadNfe,{cItemNfe,cCodPrd,cDescprd,cGenPrd,cUmPrd,cNcmPrd,nQtdPrd,nVlrPrd,cCfopPrd,cCstIcms,nBsIcms,nAlqIcms,nVlrIcms,;
											cCstIpi,nBsIpi,nAlqIpi,nVlrIpi,cCstCof,cCstPis})
										Next
									Else
										//NUMERO DO ITEM
										cItemNFE:=Iif(Type("oObjSped:_NFE:_INFNFE:_DET:_NITEM")=="O",oObjSped:_NFE:_INFNFE:_DET:_NITEM:TEXT,"001")
										cItemNFE:=STRZERO(VAL(cItemNFE),3)
										//INFORMACAO DO PRODUTO
										cCodPrd :=Iif(Type("oObjSped:_NFE:_INFNFE:_DET:_PROD:_CPROD")=="O",oObjSped:_NFE:_INFNFE:_DET:_PROD:_CPROD:TEXT,"")    //COD.PROD.
										cDescPrd:=Iif(Type("oObjSped:_NFE:_INFNFE:_DET:_PROD:_XPROD")=="O",oObjSped:_NFE:_INFNFE:_DET:_PROD:_XPROD:TEXT,"")    //DESCR.PROD.
										cGenPrd :=Iif(Type("oObjSped:_NFE:_INFNFE:_DET:_PROD:_GENERO")=="O",oObjSped:_NFE:_INFNFE:_DET:_PROD:_GENERO:TEXT,"")  //GENERO
										cUMPrd  :=Iif(Type("oObjSped:_NFE:_INFNFE:_DET:_PROD:_UTRIB")=="O",oObjSped:_NFE:_INFNFE:_DET:_PROD:_UTRIB:TEXT,"")    //UNIDADE MEDIDA
										cCfopPrd:=Iif(Type("oObjSped:_NFE:_INFNFE:_DET:_PROD:_CFOP")=="O" ,oObjSped:_NFE:_INFNFE:_DET:_PROD:_CFOP:TEXT,"")	   //CFOP
										cNCMPrd :=Iif(Type("oObjSped:_NFE:_INFNFE:_DET:_PROD:_NCM")=="O"  ,oObjSped:_NFE:_INFNFE:_DET:_PROD:_NCM:TEXT,"")      //NCM
										nQtdPrd :=Iif(Type("oObjSped:_NFE:_INFNFE:_DET:_PROD:_QCOM")=="O" ,Val(oObjSped:_NFE:_INFNFE:_DET:_PROD:_QCOM:TEXT),0) //QUANTIDADE COMPRADA
										nVlrPrd :=Iif(Type("oObjSped:_NFE:_INFNFE:_DET:_PROD:_VPROD")=="O",Val(oObjSped:_NFE:_INFNFE:_DET:_PROD:_VPROD:TEXT),0)//VALOR PRODUTO
										//VALORES ICMS
										If Type("oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_ICMS:_ICMS00:_CST")=="O"
											cCSTIcms:=Iif(Len(oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_ICMS:_ICMS00:_CST:TEXT)==2,;
											oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_ICMS:_ICMS00:_CST:TEXT,;
											Substr(oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_ICMS:_ICMS00:_CST:TEXT,2,2))    //CST ICMS
											If Len(cCSTIcms)==2
												cCSTIcms:="0"+cCSTIcms
											Endif
										Endif
										nBsIcms :=IIf(Type("oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_ICMS:_ICMS00:_VBC")=="O",;
										Val(oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_ICMS:_ICMS00:_VBC:TEXT),0)             //Base ICMS
										nAlqIcms:=IIf(Type("oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_ICMS:_ICMS00:_PICMS")=="O",;
										Val(oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_ICMS:_ICMS00:_PICMS:TEXT),0)           //Aliquota ICMS
										nVlrIcms:=IIf(Type("oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_ICMS:_ICMS00:_VICMS")=="O",;
										Val(oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_ICMS:_ICMS00:_VICMS:TEXT),0)           //Valor ICMS
										//VALORES IPI
										If Type("oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_IPI:_IPITRIB:_CST:")=="O"
											cCSTIpi :=Iif(Len(oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_IPI:_IPITRIB:_CST:TEXT)==2,;
											oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_IPI:_IPITRIB:_CST:TEXT,;
											Substr(oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_IPI:_IPITRIB:_CST:TEXT,2,2))    //CST IPI
											If Len(cCSTIpi)==2
												cCSTIpi:="0"+cCSTIpi
											Endif
										Endif
										nBsIpi  :=IIf(Type("oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_IPI:_IPITRIB:_VBC")=="O",;
										Val(oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_IPI:_IPITRIB:_VBC:TEXT),0)             //Base IPI
										nAlqIpi :=IIf(Type("oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_IPI:_IPITRIB:_PIPI")=="O",;
										Val(oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_IPI:_IPITRIB:_PIPI:TEXT),0)            //Aliquota IPI
										nVlrIpi :=IIf(Type("oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_IPI:_IPITRIB:_VIPI")=="O",;
										Val(oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_IPI:_IPITRIB:_VIPI:TEXT),0)            //Valor IPI
										//VALORES COFINS
										If Type("oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_COFINS:_COFINSNT:_CST")=="O"
											cCSTCof :=Iif(Len(oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_COFINS:_COFINSNT:_CST:TEXT)==2,;
											oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_COFINS:_COFINSNT:_CST:TEXT,;
											Substr(oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_COFINS:_COFINSNT:_CST:TEXT,2,2))//CST COFINS
											If Len(cCSTCof)==2
												cCSTCof:="0"+cCSTCof
											Endif
										Endif
										//VALORES PIS
										If Type("oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_PIS:_PISNT:_CST")=="O"
											cCSTPis :=Iif(Len(oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_PIS:_PISNT:_CST:TEXT)==2,;
											oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_PIS:_PISNT:_CST:TEXT,;
											Substr(oObjSped:_NFE:_INFNFE:_DET:_IMPOSTO:_PIS:_PISNT:_CST:TEXT,2,2))      //CST PIS
											If Len(cCSTPis)==2
												cCSTPis:="0"+cCSTPis
											Endif
										Endif
										Aadd(aDadNfe,{cItemNfe,cCodPrd,cDescprd,cGenPrd,cUmPrd,cNcmPrd,nQtdPrd,nVlrPrd,cCfopPrd,cCstIcms,nBsIcms,nAlqIcms,nVlrIcms,;
										cCstIpi,nBsIpi,nAlqIpi,nVlrIpi,cCstCof,cCstPis})
									Endif
									
									
									For nCont=1 To Len(aDadNfe)  
										If Select("SPED004")>0
											//========================================================================================
											//Inserindo o produto da NFE caso o produto nЦo exista no Cadastro de Produto do TSF
											//========================================================================================
											DbSelectArea("SPED004")
											SPED004->(DbSetOrder(1))
											SPED004->(DbGoTop())
											If SPED004->(!DbSeek(cCdIdEnt+aDadNfe[nCont][2]+Space(250-Len(aDadNfe[nCont][2]))))
												MemoWrite(cFileMsg,"Gravando produto "+Alltrim(aDadNfe[nCont][2])+" na Tabela Produtos")
												RecLock("SPED004",.T.)												
												SPED004->ID_ENT:=cCdIdEnt
												SPED004->DTINI :=STOD(cEmisNfe)
												SPED004->TIPO  :="00"
												SPED004->CODITE:=aDadNfe[nCont][2]//Codigo do Produto
												SPED004->DESCR :=aDadNfe[nCont][3]//Descricao do Produto
												SPED004->CODGEN:=aDadNfe[nCont][4]//Genero do Produto
												SPED004->UM    :=aDadNfe[nCont][5]//Unidade Medida Produto
												SPED004->NCM   :=aDadNfe[nCont][6]//NCM Produto
												SPED004->ALQICM:=aDadNfe[nCont][12]//Aliquota ICMS
												SPED004->ALQIPI:=aDadNfe[nCont][16]//Aliquota Ipi
												SPED004->(MsUnlock())
											Endif
										Endif
										//========================================================================================
										//Inserindo os Itens da NFE caso nЦo exista no Cadastro de Itens Documentos Fiscais
										//========================================================================================
										If Select("SPED008A")>0
											DbSelectArea("SPED008A")
											SPED008A->(dbSetOrder(1))
											SPED008A->(DbGoTop())
											If !(DbSeek(cCdIdEnt+cNFID+Space(250-len(cNFID))+aDadNfe[nCont][1]+Space(6-Len(aDadNfe[nCont][1]))+aDadNfe[nCont][2]))//ID_ENT+NFID+NUMITE+CODITE
												MemoWrite(cFileMsg,"Gravando dados na Tabela itens Documentos Fiscais")
												Reclock("SPED008A",.T.)
												SPED008A->ID_ENT  :=cCdIdEnt
												SPED008A->NFID    :=cNFID
												SPED008A->NUMITE  :=aDadnfe[nCont][1]//Numero Item
												SPED008A->CODITE  :=aDadnfe[nCont][2]//Cod. Produto
											Else
												MemoWrite(cFileMsg,"Atualizando dados na Tabela itens Documentos Fiscais")
												Reclock("SPED008A",.F.)
											Endif
											SPED008A->CODMUN  :=cCMunPart
											SPED008A->DESCRC  :=aDadnfe[nCont][3]//Descr. Produto
											SPED008A->UM      :=aDadnfe[nCont][5]//Unidade Medida
											SPED008A->QTD     :=aDadnfe[nCont][7]//Quantidade
											SPED008A->VLRTOTAL:=aDadnfe[nCont][7]*aDadnfe[nCont][8]//Quantidade*Valor Produto
											SPED008A->VLRMERC :=aDadnfe[nCont][8]//Valor Produto
											SPED008A->CFOP    :=aDadnfe[nCont][9]//CFOP
											SPED008A->CODNAT  :=""
											SPED008A->CTACONT :=""
											SPED008A->MOVFIS  :="0"
											SPED008A->ALCOFVLR:=0
											SPED008A->ALPISVLR:=0
											SPED008A->OUTVLR  :=0
											SPED008A->QTDCANC :=0
											SPED008A->QTDBSPIS:=0
											SPED008A->QTDBSCOF:=0
											SPED008A->VLRDESC :=0
											SPED008A->VLRCANC :=0
											SPED008A->VLRACR  :=0
											SPED008A->REDBICM :=0
											SPED008A->(MsUnlock())
										Endif
										//========================================================================================
										//Inserindo os Impostos da NFE caso nЦo exista no Cadastro de Impostos
										//========================================================================================
										//Valores TPTRIB - Tabela SPED023                                                            Ё
										//01=ICMS,02=ICMS/ST,03-IPI,04=ISS,05=PIS,06=PIS/ST,07=COFINS,08=COFINS/ST,09=IR,10=PREV     Ё
										//========================================================================================
										If Select("SPED023")>0
											DbSelectArea("SPED023")
											SPED023->(dbSetOrder(1))
											SPED023->(DbGoTop())
											If aDadNfe[nCont][13]>0//Valor do ICMS maior que 0
											
												If !(DbSeek(cCdIdEnt+cNFID+Space(250-Len(cNFID))+aDadNfe[nCont][1]+Space(6-Len(aDadNfe[nCont][1]))+Iif(nVlrSt>0,"02","01")))//ID_ENT+NFID+NUMITE+TPTRIB
													MemoWrite(cFileMsg,"Gravando Impostos ICMS na Tabela de Impostos")
													Reclock("SPED023",.T.)
													SPED023->ID_ENT:=cCdIdEnt
													SPED023->NFID  :=cNFID
													SPED023->NUMITE:=aDadNfe[nCont][1]//Item da NF
												Else            
													MemoWrite(cFileMsg,"Atualizando Impostos ICMS na Tabela de Impostos")
													Reclock("SPED023",.F.)
												Endif                                         
												SPED023->CST   :=aDadNfe[nCont][10]//CST ICMS
												SPED023->BASE  :=aDadNfe[nCont][11]//base Icms
												SPED023->ALIQ  :=aDadNfe[nCont][12]//Aliquota Icms
												SPED023->VLR   :=aDadNfe[nCont][13]//Valor Icms
												SPED023->TPTRIB:=Iif(nVlrSt>0,"02","01")
												SPED023->(MsUnlock())
											Endif
											If aDadNfe[nCont][17]>0//Valor do IPI maior que 0
												If !(DbSeek(cCdIdEnt+cNFID+Space(250-Len(cNFID))+aDadNfe[nCont][1]+"03"))//ID_ENT+NFID+NUMITE+TPTRIB
													MemoWrite(cFileMsg,"Gravando Impostos IPI na Tabela de Impostos")												
													Reclock("SPED023",.T.)
													SPED023->ID_ENT:=cCdIdEnt
													SPED023->NFID  :=cNFID
													SPED023->NUMITE:=aDadNfe[nCont][1]//Item da NF
												Else
													MemoWrite(cFileMsg,"Atualizando Impostos IPI na Tabela de Impostos")												
													Reclock("SPED023",.F.)
												Endif
												SPED023->CST   :=aDadNfe[nCont][14]//CST Ipi
												SPED023->BASE  :=aDadNfe[nCont][15]//Base IPI
												SPED023->ALIQ  :=aDadNfe[nCont][16]//Aliquota Ipi
												SPED023->VLR   :=aDadNfe[nCont][17]//Valor Ipi
												SPED023->TPTRIB:="03"
												SPED023->(MsUnlock())
											Endif
										Endif
									Next
								Endif
								
							Else
								cTxtLog+="CNPJ INFORMADO NA NOTA NAO EXISTE NO CADASTRO DE PARTICIPANTE - "
								cTxtLog+="Id Ent: "+Alltrim(SPEDNFE->ID_ENT)+" Cnpj/Cpf: "+cCnpjCpf+" Nota Fiscal Eletronica: "+Alltrim(SPEDNFE->NFE_ID)+CHR(13)+CHR(10)
							Endif
						Endif
					Endif
				Else
					lErro:=.T.
				EndIf
			Endif
		Endif
		If lErro
	 		If  !Empty(cErro)
				cTxtLog+="Id Ent: "+Alltrim(SPEDNFE->ID_ENT)+" Nota Fiscal Eletronica: "+Alltrim(SPEDNFE->NFE_ID)
				cTxtLog+=" Nao foi possivel gerar informaГУes referente a Nota. Verificar a estrutura do XML campo XML_ERP da tabela Sped050"+CHR(13)+CHR(10)
	//		Else
	//			cTxtLog+=" Erro na consulta - "+AllTrim(cErro)+AllTrim(cAviso)+CHR(13)+CHR(10)				
			Endif
		Endif
		SPEDNFE->(DbSkip())
	End
Endif
If Select("SPED050")>0
	DbSelectArea("SPED050")
	SPED050->(DbCloseArea())
Endif
cTxtLog+= Replicate("=",50)+CHR(13)+CHR(10)
cTxtLog+="NFE - Quantidade de Registros processados por Tipo: " +CHR(13)+CHR(10)
cTxtLog+= "------------------------------------------------------------------------------------------------------" +CHR(13)+CHR(10)
cTxtLog+="Quantidade de NF:"+ALLTRIM(STR(nQtdNfe))+ CHR(13)+CHR(10)
cTxtLog+= Replicate("=",50)+CHR(13)+CHR(10)
//Grava arquivo de Log
nHdlLog	:=	MsFCreate ("/FTP/LOGS/"+cFileLog)
If (nHdlLog>=0)
	FWrite (nHdlLog, cTxtLog)
	FClose (nHdlLog)
EndIf

If File("/FTP/LOGS/"+cFileLog)
	cMsg:="Log do processamento: <log>"+Alltrim(cFileLog)+"<log>"+CHR(13)+CHR(10)
EndIf
MemoWrite(cFileMsg,"GeraГЦo Concluida." + cMsg)

Return

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠имммммммямммммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Funcao ЁCriaTrbs     ╨Autor  Ё Gustavo G. Rueda   ╨ Data Ё  30/03/04   ╨╠╠
╠╠лмммммммьмммммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.  ЁMontagem dos arquivos de trabalho.                             ╨╠╠
╠╠лмммммммьммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨RetornoЁExpA -> aTrbs - Array contendo alias abertos pela funcao       ╨╠╠
╠╠лмммммммьммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso    Ё Funcao: SintTSS                                               ╨╠╠
╠╠хмммммммоммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function SPEDTrbs(nGerInv)
Local cArq050		:= ""
Local cArq051		:= ""
Local cArq052		:= ""
Local cArq053   	:= ""
Local cArq054   	:= ""
Local cArq055   	:= ""
Local cArq056   	:= ""
Local cArq057   	:= ""
Local cArq060M  	:= ""
Local cArq060A  	:= ""
Local cArq060D  	:= ""
Local cArq60D2  	:= ""
Local cArq060I  	:= ""
Local cArq60I2  	:= ""
Local cArq060R  	:= ""
Local cArq061   	:= ""
Local cArq061I  	:= ""	//Resumo Mensal por Item
Local cArq070   	:= ""
Local cArq071   	:= ""
Local cArq074   	:= ""
Local cArq075   	:= ""
Local cArq076   	:= ""
Local cArq077   	:= ""
Local cArq085   	:= ""
Local cArq086   	:= ""
Local cArq088   	:= ""
Local cArq090   	:= ""
Local cArq053I		:= ""
Local aStru050  	:= {}
Local aStru051  	:= {}
Local aStru052  	:= {}
Local aStru053  	:= {}
Local aStru054  	:= {}
Local aStru055  	:= {}
Local aStru056  	:= {}
Local aStru057  	:= {}
Local aStru060M 	:= {}
Local aStru060A 	:= {}
Local aStru060D 	:= {}
Local aStru060I 	:= {}
Local aStru060R 	:= {}
Local aStru061  	:= {}
Local aStru061I 	:= {}	//Resumo Mensal por Item
Local aStru070  	:= {}
Local aStru071  	:= {}
Local aStru074  	:= {}
Local aStru075  	:= {}
Local aStru076  	:= {}
Local aStru077  	:= {}
Local aStru085  	:= {}
Local aStru086  	:= {}
Local aStru088  	:= {}
Local aStru090  	:= {}
Local aTrbs			:= {}
Local lR74			:= .F.
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCriacao os arquivos de trabalho                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRegistro 050 - Notas Fiscais Modelo 1/1A (ICMS)                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru050,{"A50_CNPJ"	,"C",014,0})
AADD(aStru050,{"A50_IE"		,"C",014,0})
AADD(aStru050,{"A50_EMISS"	,"D",008,0})
AADD(aStru050,{"A50_UF"		,"C",002,0})
AADD(aStru050,{"A50_MODELO"	,"C",002,0})
AADD(aStru050,{"A50_SERIE"	,"C",003,0})
AADD(aStru050,{"A50_NFISC"	,"C",006,0})
AADD(aStru050,{"A50_CFOP"	,"C",004,0})
AADD(aStru050,{"A50_EMIT"	,"C",001,0})
AADD(aStru050,{"A50_VALTOT"	,"N",013,2})
AADD(aStru050,{"A50_BSICM"	,"N",013,2})
AADD(aStru050,{"A50_VALICM"	,"N",013,2})
AADD(aStru050,{"A50_ISENTO"	,"N",013,2})
AADD(aStru050,{"A50_OUTRAS"	,"N",013,2})
AADD(aStru050,{"A50_ALQICM"	,"C",005,0})
AADD(aStru050,{"A50_ALQINT"	,"C",005,0})
AADD(aStru050,{"A50_SITUAC"	,"C",001,0})
AADD(aStru050,{"A50_DESPES"	,"N",014,2})
AADD(aStru050,{"A50_CLIENT" ,"C",006,0})
AADD(aStru050,{"A50_LOJA"	,"C",002,0})
AADD(aStru050,{"A50_CNORI"	,"C",014,0})	// CNPJ/CPF original, sem formatacao do meio magnetico
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCampos referentes a SEF-PE                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru050,{"A50_CODIGO"	,"C",006,0})	//Codigo Cliente e/ou Fornecedor
AADD(aStru050,{"A50_NOME"	,"C",035,0})	//Nome/Denominacao/Razao Social
AADD(aStru050,{"A50_DTOPER"	,"D",008,0})	//Data da Operacao
AADD(aStru050,{"A50_TOTNF"	,"N",014,2})	//Vlr. Total da NF
AADD(aStru050,{"A50_TBSICM"	,"N",014,2})	//Base de Calc. do ICMS Total
AADD(aStru050,{"A50_TVALIC"	,"N",014,2})	//Montante Total do Imposto
AADD(aStru050,{"A50_TISENT"	,"N",014,2})	//Oper./Prest. Isentas ou Nao Trib. - Total
AADD(aStru050,{"A50_TOUTRA"	,"N",014,2})	//Valor Total que nao confira deb. ou cred. do ICMS
AADD(aStru050,{"A50_OBSERV"	,"C",070,0})	//Observacao
AADD(aStru050,{"A50_OBS"	,"N",005,0})	//Sequencial
//зддддддддддддддддддддддддд©
//ЁCampos para o layout SAPIЁ
//юддддддддддддддддддддддддды
AADD(aStru050,{"A50_CLIFOR"	,"C",006,0})	//CLIENTE OU FORNECEDOR
AADD(aStru050,{"A50_LOJCF"	,"C",002,0})
AADD(aStru050,{"A50_TIPO"	,"C",001,0})	//TIPO
//зддддддддддддддддддддддддддддддддддддддддд©
//ЁCampo para geracao dos Regs 88SME e 88SMSЁ
//юддддддддддддддддддддддддддддддддддддддддды
AADD(aStru050,{"A50_CFOMOV","C",004,0})	//CFOP
//
cArq050	:=	CriaTrab(aStru050)
dbUseArea(.T.,__LocalDriver,cArq050,"R50")
IndRegua("R50",cArq050,"DTOS(A50_EMISS)")
dbClearIndex()

cArq050B := CriaTrab(Nil,.F.)
IndRegua("R50",cArq050B,"A50_CNPJ+A50_IE")
dbClearIndex()

cArq050C := CriaTrab(Nil,.F.)
IndRegua("R50",cArq050C,"A50_CNPJ+A50_NFISC+A50_SERIE+A50_CFOP+A50_ALQICM")
dbClearIndex()

dbSelectArea("R50")
dbSetIndex(cArq050+OrdBagExt())
dbSetIndex(cArq050B+OrdBagExt())
dbSetIndex(cArq050C+OrdBagExt())
dbSetOrder(1)
//
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRegistro 051 - Nota Fiscal ( IPI )                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru051,{"A51_CNPJ"	,"C",014,0})
AADD(aStru051,{"A51_IE"		,"C",014,0})
AADD(aStru051,{"A51_EMISS"	,"D",008,0})
AADD(aStru051,{"A51_UF"		,"C",002,0})
AADD(aStru051,{"A51_SERIE"	,"C",003,0})
AADD(aStru051,{"A51_NFISC"	,"C",006,0})
AADD(aStru051,{"A51_CFOP"	,"C",004,0})
AADD(aStru051,{"A51_VALTOT"	,"N",014,2})
AADD(aStru051,{"A51_VALIPI"	,"N",014,2})
AADD(aStru051,{"A51_ISENTA"	,"N",014,2})
AADD(aStru051,{"A51_OUTRAS"	,"N",014,2})
AADD(aStru051,{"A51_SITUAC"	,"C",001,0})
AADD(aStru051,{"A51_CNORI"	,"C",014,0})	// CNPJ/CPF original, sem formatacao do meio magnetico
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCampos referentes a SEF-PE                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru051,{"A51_BASIPI","N",014,2})	//Base de Calc. do IPI
//
cArq051	:=	CriaTrab(aStru051)
dbUseArea(.T.,__LocalDriver,cArq051,"R51")
IndRegua("R51",cArq051,"Dtos(A51_EMISS)")
dbClearIndex()

cArq051B := CriaTrab(Nil,.F.)
IndRegua("R51",cArq051B,"Dtos(A51_EMISS)+A51_CNPJ+A51_NFISC+A51_SERIE+A51_CFOP")
dbClearIndex()

dbSelectArea("R51")
dbSetIndex(cArq051+OrdBagExt())
dbSetIndex(cArq051B+OrdBagExt())
dbSetOrder(1)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRegistro 052 - Devolucao total ou parcial de notas fiscais de saidas.   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aAdd (aStru052, {"A52_CNPJ",	"C",	014,	0})
aAdd (aStru052, {"A52_IE",		"C",	014,	0})
aAdd (aStru052, {"A52_EMISS",	"D",	008,	0})
aAdd (aStru052, {"A52_UF",		"C",	002,	0})
aAdd (aStru052, {"A52_MODELO",	"C",	002,	0})
aAdd (aStru052, {"A52_SERIE",	"C",	003,	0})
aAdd (aStru052, {"A52_NFISC",	"C",	006,    0})
aAdd (aStru052, {"A52_CFOP",	"C",	004,	0})
aAdd (aStru052, {"A52_ALQ",		"N",	005,	2})
aAdd (aStru052, {"A52_VLRTOT",	"N",	013,	2})
aAdd (aStru052, {"A52_BSCALC",	"N",	013,	2})
aAdd (aStru052, {"A52_VLRICM",	"N",	013,	2})
aAdd (aStru052, {"A52_MODDEV",	"C",	002,	0})
aAdd (aStru052, {"A52_SERDEV",	"C",	003,	0})
aAdd (aStru052, {"A52_NFIDEV",	"C",	006,    0})
aAdd (aStru052, {"A52_CFODEV",	"C",	004,	0})
aAdd (aStru052, {"A52_ALQDEV",	"N",	005,	2})
aAdd (aStru052, {"A52_CNORI",	"C",	014,	0})	// CNPJ/CPF original, sem formatacao do meio magnetico
//
cArq052	:=	CriaTrab (aStru052)
dbUseArea (.T., __LocalDriver, cArq052, "R52")
IndRegua ("R52", cArq052, "A52_CNPJ+A52_NFISC+A52_SERIE+A52_CFOP+StrZero (A52_ALQ, 5, 2)")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRegistro 053 - Nota Fiscal Subst. Tributaria                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru053,{"A53_CNPJ"	,"C",014,0})
AADD(aStru053,{"A53_IE"		,"C",014,0})
AADD(aStru053,{"A53_EMISS"	,"D",008,0})
AADD(aStru053,{"A53_UF"		,"C",002,0})
AADD(aStru053,{"A53_MODELO"	,"C",002,0})
AADD(aStru053,{"A53_SERIE"	,"C",003,0})
AADD(aStru053,{"A53_NFISC"	,"C",006,0})
AADD(aStru053,{"A53_CFOP"	,"C",004,0})
AADD(aStru053,{"A53_EMIT"	,"C",001,0})
AADD(aStru053,{"A53_BRICMS"	,"N",014,2})
AADD(aStru053,{"A53_VALRET"	,"N",014,2})
AADD(aStru053,{"A53_DESPES"	,"N",014,2})
AADD(aStru053,{"A53_SITUAC"	,"C",001,0})
AADD(aStru053,{"A53_CNORI"	,"C",014,0})	// CNPJ/CPF original, sem formatacao do meio magnetico
//
cArq053		:=	CriaTrab(aStru053)
cArq053I	:=	CriaTrab(aStru053)
dbUseArea(.T.,__LocalDriver,cArq053,"R53")
IndRegua("R53",cArq053,"A53_CNPJ+A53_NFISC+A53_SERIE+A53_CFOP")
IndRegua("R53",cArq053I,"DTOS(A53_EMISS)+A53_NFISC+A53_SERIE")

dbClearIndex()
dbSelectArea("R53")
dbSetIndex(cArq053+OrdBagExt())
dbSetIndex(cArq053I+OrdBagExt())
dbSetOrder(1)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRegistro 054 - Itens do documento fiscal                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru054,{"A54_CNPJ"	,"C",014,0})
AADD(aStru054,{"A54_MODELO"	,"C",002,0})
AADD(aStru054,{"A54_SERIE"	,"C",003,0})
AADD(aStru054,{"A54_NFISC"	,"C",006,0})
AADD(aStru054,{"A54_CFOP"	,"C",004,0})
AADD(aStru054,{"A54_CST"	,"C",003,0})
AADD(aStru054,{"A54_NUMITE"	,"C",003,0})
AADD(aStru054,{"A54_PRODUT"	,"C",014,0})
AADD(aStru054,{"A54_QUANT"	,"N",014,3})
AADD(aStru054,{"A54_VALPRO"	,"N",014,2})
AADD(aStru054,{"A54_VALDES"	,"N",014,2})
AADD(aStru054,{"A54_BSICM"	,"N",014,2})
AADD(aStru054,{"A54_BRICMS"	,"N",014,2})
AADD(aStru054,{"A54_VALIPI"	,"N",014,2})
AADD(aStru054,{"A54_ALQICM"	,"C",005,0})
AADD(aStru054,{"A54_CNORI"	,"C",014,0})	// CNPJ/CPF original, sem formatacao do meio magnetico
AADD(aStru054,{"A54_ALQIPI"	,"N",005,2})	// Aliquota de IPI - Implementacao NFE-BA
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCampos referentes a SEF-PE                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru054,{"A54_IE"		,"C",014,0})
AADD(aStru054,{"A54_EMISS"	,"D",008,0})	//Dt. Emissao ou Recebimento
AADD(aStru054,{"A54_UF"		,"C",002,0})
AADD(aStru054,{"A54_APUR"	,"N",002,0})	//Cod. Apuracao PRODEPE/FUNCRESCE
AADD(aStru054,{"A54_INDESP"	,"N",002,0})	//Indicador Especial
AADD(aStru054,{"A54_VALICM"	,"N",014,2})
AADD(aStru054,{"A54_ICMRET"	,"N",014,2})
AADD(aStru054,{"A54_PRORI"	,"C",15,0})	//Codigo do produto original sem conversao para o NCM igual ocorre no campo A54_PRODUT
//зддддддддддддддддддддддддддддд©
//ЁCampos referente ao FUNCEP/PBЁ
//юддддддддддддддддддддддддддддды
AADD(aStru054,{"A54_FUNCEP"	,"C",1,0})
AADD(aStru054,{"A54_ICMDIF"	,"N",014,2})
//зддддддддддддддддддддддддддддд©
//ЁCampos para o Sintegra-MG    Ё
//юддддддддддддддддддддддддддддды
AADD(aStru054,{"A54_DTEMI"	,"D",008,0})	//Data da Emissao
AADD(aStru054,{"A54_DTSAI"	,"D",008,0})	//Data da Saida ou Entrada
AADD(aStru054,{"A54_ALIQST"	,"N",005,2})	//Aliquota do ICMS ST
//зддддддддддддддддддддддддд©
//ЁFLAG DE CONTRIBUINTE TAREЁ
//юддддддддддддддддддддддддды
AADD(aStru054,{"A54_CTARE"	,"C",001,0})	//Aliquota do ICMS ST
AADD(aStru054,{"A54_INCFIS"	,"C",001,0})	//Aliquota do ICMS ST
//
cArq054	:=	CriaTrab(aStru054)
dbUseArea(.T.,__LocalDriver,cArq054,"R54")
IndRegua("R54",cArq054,"A54_CNPJ+A54_SERIE+A54_NFISC+A54_NUMITE")

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁArquivo do Registro tipo 55 - Guia Nacional de Recolhimento de Tributos EstaduaisЁ
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru055,{"A55_CNPJ"	,"C",014,0})
AADD(aStru055,{"A55_IE"		,"C",014,0})
AADD(aStru055,{"A55_DATPAG"	,"D",008,0})
AADD(aStru055,{"A55_UFSUBS"	,"C",002,0})
AADD(aStru055,{"A55_UFFAV"	,"C",002,0})
AADD(aStru055,{"A55_BANCO"	,"C",003,0})
AADD(aStru055,{"A55_AGENC"	,"C",004,0})
AADD(aStru055,{"A55_NUMERO"	,"C",020,0})
AADD(aStru055,{"A55_VALOR"	,"N",014,2})
AADD(aStru055,{"A55_VENCTO"	,"D",008,0})
AADD(aStru055,{"A55_MESANO"	,"C",006,0})
AADD(aStru055,{"A55_CONVEN"	,"C",030,0})
AADD(aStru055,{"A55_CNORI"	,"C",014,0})	// CNPJ/CPF original, sem formatacao do meio magnetico
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCampos referentes a SEF-PE                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru055,{"X78_VLRDAE"	,"N",014,2})
AADD(aStru055,{"X78_RECDAE"	,"C",004,0})
AADD(aStru055,{"X78_PERFIS"	,"C",006,0})
AADD(aStru055,{"X78_DTVECT"	,"D",008,0})
//
cArq055	:=	CriaTrab(aStru055)
dbUseArea(.T.,__LocalDriver,cArq055,"R55")
IndRegua("R55",cArq055,"DTOS(A55_DATPAG)")

cArq055B := CriaTrab(Nil,.F.)
IndRegua("R55",cArq055B,"DTOS(A55_DATPAG)+A55_CNPJ")
dbClearIndex()

dbSelectArea("R55")
dbSetIndex(cArq055+OrdBagExt())
dbSetIndex(cArq055B+OrdBagExt())
dbSetOrder(1)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRegistro 56 - Operacoes com veiculos automotores novos                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aAdd (aStru056, {"A56_CNPJ",	"C",	014,	0})
aAdd (aStru056, {"A56_MODELO",	"C",	002,	0})
aAdd (aStru056, {"A56_SERIE",	"C",	003,	0})
aAdd (aStru056, {"A56_NUMERO",	"C",	006,    0})
aAdd (aStru056, {"A56_CFOP",	"C",	004,	0})
aAdd (aStru056, {"A56_CST",		"C",	003,	0})
aAdd (aStru056, {"A56_NRIT",	"C",	003,	0})
aAdd (aStru056, {"A56_PROD",	"C",	014,	0})
aAdd (aStru056, {"A56_OPER",	"C",	001,	0})
aAdd (aStru056, {"A56_CNPJC",	"C",	014,	0})
aAdd (aStru056, {"A56_ALQIPI",	"N",	005,	2})
aAdd (aStru056, {"A56_CHASSI",	"C",	017,	0})
aAdd (aStru056, {"A56_CNORI",	"C",	014,	0})	// CNPJ/CPF original, sem formatacao do meio magnetico
//
cArq056	:=	CriaTrab (aStru056)
dbUseArea (.T.,__LocalDriver, cArq056, "R56")
IndRegua ("R56", cArq056, "A56_CNPJ+A56_NUMERO+A56_SERIE+A56_CFOP+A56_PROD")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRegistro 057 - Registro complementar para indicaГЦo do nЗmero de lote de fabricaГЦo Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aAdd (aStru057, {"A57_CNPJ" ,	"C",	014,	0})
aAdd (aStru057, {"A57_IE"   ,	"C",	014,	0})
aAdd (aStru057, {"A57_MODELO",	"C",	002,	0})
aAdd (aStru057, {"A57_SERIE",	"C",	003,	0})
aAdd (aStru057, {"A57_NUMERO",	"C",	006,    0})
aAdd (aStru057, {"A57_CFOP",	"C",	004,	0})
aAdd (aStru057, {"A57_CST",		"C",	003,	0})
aAdd (aStru057, {"A57_NRIT",	"C",	003,	0})
aAdd (aStru057, {"A57_PROD",	"C",	014,	0})
aAdd (aStru057, {"A57_NUMLOT",	"C",	020,	0})
//
cArq057	:=	CriaTrab (aStru057)
dbUseArea (.T.,__LocalDriver, cArq057, "R57")
IndRegua ("R57", cArq057, "A57_CNPJ+A57_NUMERO+A57_SERIE+A57_CFOP+A57_PROD")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRegistro 060 - ECF(Mestre do equipamento)                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru060M,{"M60_EMISS"	,"D",008,0})
AADD(aStru060M,{"M60_NUMFAB","C",020,0})
AADD(aStru060M,{"M60_PDV"	,"C",003,0})
AADD(aStru060M,{"M60_MODELO","C",002,0})
AADD(aStru060M,{"M60_NUMINI","C",006,0})
AADD(aStru060M,{"M60_NUMFIM","C",006,0})
AADD(aStru060M,{"M60_REDUCZ","C",006,0})
AADD(aStru060M,{"M60_CRO"	,"N",003,0})
AADD(aStru060M,{"M60_VENDA"	,"N",016,2})
AADD(aStru060M,{"M60_GERAL"	,"N",016,2})
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCampos referentes a SEF-PE                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru060M,{"M60_GTINI"	,"N",014,2})	//Grande Total Inicial
AADD(aStru060M,{"M60_VLIQ"	,"N",014,2})	//Venda Liquida
AADD(aStru060M,{"M60_ICMSD"	,"N",014,2})	//ICMS Debitado
AADD(aStru060M,{"M60_OBS"	,"N",005,0})	//Observacao-Sequencial
//
cArq060M :=	CriaTrab(aStru060M)
dbUseArea(.T.,__LocalDriver,cArq060M,"M60")
IndRegua("M60",cArq060M,"DTOS(M60_EMISS)+M60_PDV")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRegistro 060A - ECF(Analitico)                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru060A,{"A60_EMISS"	,"D",008,0})
AADD(aStru060A,{"A60_NUMFAB","C",020,0})
AADD(aStru060A,{"A60_SITTRI","C",004,0})
AADD(aStru060A,{"A60_VALOR"	,"N",014,2})
//
cArq060A	:=	CriaTrab(aStru060A)
dbUseArea(.T.,__LocalDriver,cArq060A,"A60")
IndRegua("A60",cArq060A,"DTOS(A60_EMISS)+A60_NUMFAB+A60_SITTRI")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRegistro 060D - ECF ( Resumo Diario )                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru060D,{"D60_EMISS"	,"D",008,0})
AADD(aStru060D,{"D60_NUMFAB","C",020,0})
AADD(aStru060D,{"D60_CODPRO","C",014,0})
AADD(aStru060D,{"D60_QUANT" ,"N",013,3})
AADD(aStru060D,{"D60_VALOR" ,"N",016,2})
AADD(aStru060D,{"D60_BSICM" ,"N",016,2})
AADD(aStru060D,{"D60_SITTRI","C",004,0})
AADD(aStru060D,{"D60_VLICM" ,"N",013,2})
//
cArq060D	:=	CriaTrab(aStru060D)
dbUseArea(.T.,__LocalDriver,cArq060D,"D60")
IndRegua("D60",cArq060D,"DTOS(D60_EMISS)+D60_CODPRO+D60_NUMFAB")

cArq60D2  :=CriaTrab(NIL,.F.)
IndRegua("D60",cArq60D2,"DTOS(D60_EMISS)+D60_NUMFAB")

DbClearIndex()
DbSetIndex(cArq060D+OrdBagExt())
DbSetIndex(cArq60D2+OrdBagExt())
DbSetOrder(1)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRegistro 060I - ECF ( Itens do documento )                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru060I,{"I60_EMISS" ,"D",008,0})
AADD(aStru060I,{"I60_NUMFAB","C",020,0})
AADD(aStru060I,{"I60_MODELO","C",002,0})
AADD(aStru060I,{"I60_COO"   ,"C",006,0})
AADD(aStru060I,{"I60_ITEM"  ,"C",003,0})
AADD(aStru060I,{"I60_CODPRO","C",014,0})
AADD(aStru060I,{"I60_QUANT" ,"N",013,3})
AADD(aStru060I,{"I60_VLUNI" ,"N",013,2})
AADD(aStru060I,{"I60_VALOR" ,"N",013,2})
AADD(aStru060I,{"I60_BSICM" ,"N",012,2})
AADD(aStru060I,{"I60_SITTRI","C",004,0})
AADD(aStru060I,{"I60_VLICM" ,"N",012,2})
//здддддддддддддддддддддддддд©
//ЁImplementaГЦo do FUNCEP/PBЁ
//юдддддддддддддддддддддддддды
AADD(aStru060I,{"I60_FUNCEP","C",001,0})
AADD(aStru060I,{"I60_BSST","N",012,2})
AADD(aStru060I,{"I60_CFOP"	,"C",004,2})
//
cArq060I	:=	CriaTrab(aStru060I)
dbUseArea(.T.,__LocalDriver,cArq060I,"I60")
IndRegua("I60",cArq060I,"DTOS(I60_EMISS)+I60_NUMFAB+I60_COO+I60_CODPRO")

cArq60I2  :=CriaTrab(NIL,.F.)
IndRegua("I60",cArq60I2,"DTOS(I60_EMISS)+I60_NUMFAB")

DbClearIndex()
DbSetIndex(cArq060I+OrdBagExt())
DbSetIndex(cArq60I2+OrdBagExt())
DbSetOrder(1)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRegistro 060R - ECF ( Resumo Mensal )                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru060R,{"R60_MESANO","C",006,0})
AADD(aStru060R,{"R60_CODPRO","C",014,0})
AADD(aStru060R,{"R60_QUANT" ,"N",013,3})
AADD(aStru060R,{"R60_VALOR" ,"N",016,2})
AADD(aStru060R,{"R60_BSICM" ,"N",016,2})
AADD(aStru060R,{"R60_SITTRI","C",004,0})
//
cArq060R	:=	CriaTrab(aStru060R)
dbUseArea(.T.,__LocalDriver,cArq060R,"R60")
IndRegua("R60",cArq060R,"R60_MESANO+R60_CODPRO+R60_SITTRI")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁArquivo do Registro tipo 61 - Docs.Fiscais nao emitidos por ECF Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru061,{"A61_EMISS"	,"D",008,0})
AADD(aStru061,{"A61_MODELO"	,"C",002,0})
AADD(aStru061,{"A61_SERIE"	,"C",003,0})
AADD(aStru061,{"A61_SUBSER"	,"C",002,0})
AADD(aStru061,{"A61_NUMINI"	,"C",006,0})
AADD(aStru061,{"A61_NUMFIM"	,"C",006,0})
AADD(aStru061,{"A61_VALTOT"	,"N",014,2})
AADD(aStru061,{"A61_BSICM"	,"N",014,2})
AADD(aStru061,{"A61_VALICM"	,"N",014,2})
AADD(aStru061,{"A61_ISENTA"	,"N",014,2})
AADD(aStru061,{"A61_OUTRAS"	,"N",014,2})
AADD(aStru061,{"A61_ALQICM"	,"C",005,2})
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCampos referentes a SEF-PE                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru061,{"A61_LANCCO"	,"C",012,0})	//Numero de Lanc. Contabil
AADD(aStru061,{"A61_CFOP"	,"C",004,0})
AADD(aStru061,{"A61_OBS"	,"N",005,0})	//Observacao-Sequencial
//
cArq061	:=	CriaTrab(aStru061)
dbUseArea(.T.,__LocalDriver,cArq061,"R61")
IndRegua("R61",cArq061,"DTOS(A61_EMISS)+A61_ALQICM+A61_CFOP")
//з Convenio 76/2003 ддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁArquivo do Registro Tipo 61 Subtipo "R" - Resumo Mensal por Item de NF's Ё
//Ёnao emitidos por ECF                                                     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru061I,{"I61_MESANO"	,"C",006,0})	//Mes e Ano de Emissao "MMAAAA"
AADD(aStru061I,{"I61_CODPRO"	,"C",014,0})	//Codigo do Produto do Informante
AADD(aStru061I,{"I61_QUANT"		,"N",013,3})	//Qtde. Acum. do Prod. Vendida no Mes
AADD(aStru061I,{"I61_VLBRUT"	,"N",016,2})	///Vlr. Bruto Acum. na Venda do Prod. no Mes
AADD(aStru061I,{"I61_BCICMS"	,"N",016,2})	//Base de Calculo do ICMS do Vlr. Acum. no Mes
AADD(aStru061I,{"I61_ALIQ"		,"N",005,2})	//Aliquota do ICMS do Prod.
//
cArq061I := CriaTrab(aStru061I)
dbUseArea(.T.,__LocalDriver,cArq061I,"I61")
IndRegua("I61",cArq061I,"I61_CODPRO+STR(I61_ALIQ,5,2)")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRegistro 070 - Documento de Conhecimento de Transporte                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru070,{"A70_CNPJ"	,"C",014,0})
AADD(aStru070,{"A70_IE"		,"C",014,0})
AADD(aStru070,{"A70_EMISS"	,"D",008,0})
AADD(aStru070,{"A70_UF"		,"C",002,0})
AADD(aStru070,{"A70_MODELO"	,"C",002,0})
AADD(aStru070,{"A70_SERIE"	,"C",001,0})
AADD(aStru070,{"A70_SUBSER"	,"C",002,0})
AADD(aStru070,{"A70_NFISC"	,"C",006,0})
AADD(aStru070,{"A70_CFOP"	,"C",004,0})
AADD(aStru070,{"A70_VALTOT"	,"N",015,2})
AADD(aStru070,{"A70_BSICM"	,"N",015,2})
AADD(aStru070,{"A70_VALICM"	,"N",015,2})                       
AADD(aStru070,{"A70_ISENTA"	,"N",015,2})
AADD(aStru070,{"A70_OUTRAS"	,"N",015,2})
AADD(aStru070,{"A70_CIfFOB"	,"C",001,0})
AADD(aStru070,{"A70_SITUAC"	,"C",001,0})
AADD(aStru070,{"A70_CNORI"	,"C",014,0})	// CNPJ/CPF original, sem formatacao do meio magnetico
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCampos referentes a SEF-PE                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru070,{"A70_NOME"	,"C",035,0})	//Nome/Denominacao/Razao Social
AADD(aStru070,{"A70_DTOP"	,"D",008,0})	//Dt. Operacao
AADD(aStru070,{"A70_LANCC"	,"C",012,0})	//Numero de Lanc. Contabil
AADD(aStru070,{"A70_ALQICM"	,"C",005,2})	//Aliquota de ICMS
AADD(aStru070,{"A70_OBS"	,"N",005,0})	//Observacao-Sequencial
//зддддддддддддддддддддддддд©
//ЁCampos para o layout SAPIЁ
//юддддддддддддддддддддддддды
AADD(aStru070,{"A70_CLIFOR"	,"C",006,0})	//CLIENTE OU FORNECEDOR
AADD(aStru070,{"A70_LOJCF"	,"C",002,0})//LOJA
AADD(aStru070,{"A70_TIPO"	,"C",001,0})	//TIPO
//зддддддддддддддддддддддддддддддддддддддддд©
//ЁCampo para geracao dos Regs 88SME e 88SMSЁ
//юддддддддддддддддддддддддддддддддддддддддды
AADD(aStru070,{"A70_CFOMOV","C",004,0})	//CFOP
//
cArq070	:=	CriaTrab(aStru070)
dbUseArea(.T.,__LocalDriver,cArq070,"R70")
IndRegua("R70",cArq070,"DTOS(A70_EMISS)")
//
cArq070B := CriaTrab(Nil,.F.)
IndRegua("R70",cArq070B,"DTOS(A70_EMISS)+A70_CNPJ+A70_NFISC+A70_SERIE+A70_CFOP")

dbClearIndex()
dbSelectArea("R70")
dbSetIndex(cArq070+OrdBagExt())
dbSetIndex(cArq070B+OrdBagExt())
dbSetOrder(1)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRegistro 071 - Complemento do Conhecimento de Transporte                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru071,{"A71_CGCTOM"	,"C",014,0})
AADD(aStru071,{"A71_IETOM"	,"C",014,0})
AADD(aStru071,{"A71_DTCONH"	,"D",008,0})
AADD(aStru071,{"A71_UFTOM"	,"C",002,0})
AADD(aStru071,{"A71_MODCON"	,"C",002,0})
AADD(aStru071,{"A71_SERCON"	,"C",001,0})
AADD(aStru071,{"A71_SUBCON"	,"C",002,0})
AADD(aStru071,{"A71_NUMCON"	,"C",006,0})
AADD(aStru071,{"A71_UFREM"	,"C",002,0})
AADD(aStru071,{"A71_CGCREM"	,"C",014,0})
AADD(aStru071,{"A71_IEREM"	,"C",014,0})
AADD(aStru071,{"A71_DTNOTA"	,"D",008,0})
AADD(aStru071,{"A71_MODNOT"	,"C",002,0})
AADD(aStru071,{"A71_SERNOT"	,"C",003,0})
AADD(aStru071,{"A71_NUMNOT"	,"C",006,0})
AADD(aStru071,{"A71_VALNOT"	,"N",014,2})
//
cArq071	:=	CriaTrab(aStru071)
dbUseArea(.T.,__LocalDriver,cArq071,"R71")
IndRegua("R71",cArq071,"DTOS(A71_DTCONH)")
dbClearIndex()

cArq071B	:=	CriaTrab(Nil,.F.)
IndRegua("R71",cArq071B,"DTOS(A71_DTCONH)+A71_CGCTOM+A71_NUMCON+A71_SERCON")
dbClearIndex()

dbSelectArea("R71")
dbSetIndex(cArq071+OrdBagExt())
dbSetIndex(cArq071B+OrdBagExt())
dbSetOrder(1)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRegistro 074 - Registro de Inventario                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
lR74:=(nGerInv==2)
AADD(aStru074,{"A74_DTINVE"	,"D",008,0})
AADD(aStru074,{"A74_PRODUT"	,"C",014,0})
AADD(aStru074,{"A74_QUANT"	,"N",013,3})
AADD(aStru074,{"A74_CUSTO"	,"N",013,2})
AADD(aStru074,{"A74_SITUAC"	,"C",001,0})
AADD(aStru074,{"A74_CNPJ"	,"C",014,0})
AADD(aStru074,{"A74_IE"  	,"C",014,0})
AADD(aStru074,{"A74_UF"  	,"C",002,0})
AADD(aStru074,{"A74_CNORI"	,"C",014,0})	// CNPJ/CPF original, sem formatacao do meio magnetico
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCampos referentes a SEF-PE                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru074,{"A74_OBS"	,"N",005,0})
//
cArq074  :=	CriaTrab(aStru074)
dbUseArea(.T.,__LocalDriver,cArq074,"R74")
IndRegua("R74",cArq074,"DTOS(A74_DTINVE)+A74_PRODUT")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRegistro 075 - Relacao de Produtos e Servicos                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru075,{"A75_DTAINI"	,"D",008,0})
AADD(aStru075,{"A75_DTAFIM"	,"D",008,0})
AADD(aStru075,{"A75_PROD"	,"C",014,0})
AADD(aStru075,{"A75_CODNCM"	,"C",008,0})
AADD(aStru075,{"A75_DESCR"	,"C",053,0})
AADD(aStru075,{"A75_UM"		,"C",006,0})
AADD(aStru075,{"A75_SITTRI"	,"C",003,0})
AADD(aStru075,{"A75_ALQIPI"	,"N",005,2})
AADD(aStru075,{"A75_ALQICM"	,"C",005,2})
AADD(aStru075,{"A75_REDBSE"	,"N",006,2})
AADD(aStru075,{"A75_BRICMS"	,"N",014,2})
AADD(aStru075,{"A75_PRORI"	,"C",015,0})
//зддддддддддддддддддддддддд©
//ЁFLAG DE CONTRIBUINTE TAREЁ
//юддддддддддддддддддддддддды
AADD(aStru075,{"A75_CTARE"	,"C",001,0})	//Aliquota do ICMS ST
//
cArq075	  :=	CriaTrab(aStru075)
dbUseArea(.T.,__LocalDriver,cArq075,"R75")
IndRegua("R75",cArq075,"DTOS(A75_DTAINI)+DTOS(A75_DTAFIM)+A75_PROD+A75_CODNCM+A75_UM")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRegistro 076 - Nota Fiscal Servico de Comunicacao/Telecomunicacao (mod.21/mod.22) Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru076,{"A76_CNPJ"	,"C",014,0})
AADD(aStru076,{"A76_IE"		,"C",014,0})
AADD(aStru076,{"A76_MODELO"	,"C",002,0})
AADD(aStru076,{"A76_SERIE"	,"C",002,0})
AADD(aStru076,{"A76_SUBSER"	,"C",002,0})
AADD(aStru076,{"A76_NFISC"	,"C",010,0})
AADD(aStru076,{"A76_CFOP"	,"C",004,0})
AADD(aStru076,{"A76_TIPREC"	,"C",001,0})
AADD(aStru076,{"A76_EMISS"	,"D",008,0})
AADD(aStru076,{"A76_UF"		,"C",002,0})
AADD(aStru076,{"A76_VALTOT"	,"N",013,2})
AADD(aStru076,{"A76_BRICMS"	,"N",013,2})
AADD(aStru076,{"A76_VALICM"	,"N",012,2})
AADD(aStru076,{"A76_ISENTA"	,"N",012,2})
AADD(aStru076,{"A76_OUTRAS"	,"N",012,2})
AADD(aStru076,{"A76_ALQICM"	,"C",005,2})
AADD(aStru076,{"A76_SITUAC"	,"C",001,0})
AADD(aStru076,{"A76_CNORI"	,"C",014,0})	// CNPJ/CPF original, sem formatacao do meio magnetico
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCampos referentes a SEF-PE                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru076,{"A76_CODIGO"	,"C",006,0})		//Codigo Cliente e/ou Fornecedor
AADD(aStru076,{"A76_LOJA"	,"C",002,0})    //Loja
AADD(aStru076,{"A76_TVLTOT"	,"N",013,2})	//Valor Total
AADD(aStru076,{"A76_TBICMS"	,"N",013,2})	//Base de Calculo do ICMS Total
AADD(aStru076,{"A76_TOTICM"	,"N",012,2})	//Valor do ICMS Total
AADD(aStru076,{"A76_TISENT"	,"N",012,2})	//Prest. Isentas ou Nao Trib. - Total
AADD(aStru076,{"A76_TOUTRA"	,"N",012,2})	//Outras - Total
AADD(aStru076,{"A76_OBS"	,"N",005,0})	//Observacao-Sequencia
AADD(aStru076,{"A76_CFOMOV","C",004,0})	    //CFOP
//
cArq076	:=	CriaTrab(aStru076)
dbUseArea(.T.,__LocalDriver,cArq076,"R76")
IndRegua("R76",cArq076,"DTOS(A76_EMISS)")
dbClearIndex()

cArq076B	:=	CriaTrab(Nil,.F.)
IndRegua("R76",cArq076B,"DTOS(A76_EMISS)+A76_CNPJ+A76_NFISC+A76_SERIE+A76_CFOP")
dbClearIndex()

dbSelectArea("R76")
dbSetIndex(cArq076+OrdBagExt())
dbSetIndex(cArq076B+OrdBagExt())
dbSetOrder(1)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRegistro 077 - Servicos de Comunicacao de Telecomunicacao                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru077,{"A77_CNPJ"	,"C",014,0})
AADD(aStru077,{"A77_MODELO"	,"C",002,0})
AADD(aStru077,{"A77_SERIE"	,"C",002,0})
AADD(aStru077,{"A77_SUBSER"	,"C",002,0})
AADD(aStru077,{"A77_NFISC"	,"C",010,0})
AADD(aStru077,{"A77_CFOP"	,"C",004,0})
AADD(aStru077,{"A77_TIPREC"	,"C",001,0})
AADD(aStru077,{"A77_NUMITE"	,"C",003,0})
AADD(aStru077,{"A77_PRODUT"	,"C",011,0})
AADD(aStru077,{"A77_QUANT"	,"N",013,3})
AADD(aStru077,{"A77_VALPRO"	,"N",012,2})
AADD(aStru077,{"A77_VALDES"	,"N",012,2})
AADD(aStru077,{"A77_BSICM"	,"N",012,2})
AADD(aStru077,{"A77_ALQICM"	,"C",005,2})
AADD(aStru077,{"A77_CNPJMF"	,"C",014,0})
AADD(aStru077,{"A77_CODTER"	,"C",010,0})
AADD(aStru077,{"A77_CNORI"	,"C",014,0})	// CNPJ/CPF original, sem formatacao do meio magnetico
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCampos referentes a SEF-PE                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru077,{"A77_IE"		,"C",014,0})
AADD(aStru077,{"A77_DTEMIS"	,"D",008,0})	//Dt. Emissao ou Recebimento
AADD(aStru077,{"A77_UF"		,"C",002,0})
//зддддддддддддддддддддддддддддддддддддддддд©
//ЁCampo para geracao dos Regs 88SME e 88SMSЁ
//юддддддддддддддддддддддддддддддддддддддддды
AADD(aStru077,{"A77_CFOMOV","C",004,0})	//CFOP
//
cArq077	:=	CriaTrab(aStru077)
dbUseArea(.T.,__LocalDriver,cArq077,"R77")
IndRegua("R77",cArq077,"A77_PRODUT")
dbClearIndex()

cArq077B	:=	CriaTrab(Nil,.F.)
IndRegua("R77",cArq077B,"A77_CNPJ+A77_NFISC+A77_SERIE+A77_CFOP+A77_PRODUT")
dbClearIndex()

dbSelectArea("R77")
dbSetIndex(cArq077+OrdBagExt())
dbSetIndex(cArq077B+OrdBagExt())
dbSetOrder(1)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRegistro 085 - Informacoes de Exportacoes                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru085,{"A85_DECL"	,"C",020,0})
AADD(aStru085,{"A85_DTDECL"	,"D",008,0})
AADD(aStru085,{"A85_NATEXP"	,"C",001,0})
AADD(aStru085,{"A85_REGEX"	,"C",012,0})
AADD(aStru085,{"A85_DTREGX"	,"D",008,0})
AADD(aStru085,{"A85_CONHEC"	,"C",020,0})
AADD(aStru085,{"A85_DTCONH"	,"C",008,0})
AADD(aStru085,{"A85_TPCONH"	,"C",002,0})
AADD(aStru085,{"A85_PAIS"	,"C",004,0})
AADD(aStru085,{"A85_COMPRO"	,"C",012,0})
AADD(aStru085,{"A85_DTCOMP"	,"D",008,0})
AADD(aStru085,{"A85_NFEXP"	,"C",006,0})
AADD(aStru085,{"A85_DTNF"	,"D",008,0}) 
AADD(aStru085,{"A85_MODEL"	,"C",002,0})
AADD(aStru085,{"A85_SERIE"	,"C",003,0})

cArq085	:=	CriaTrab(aStru085)
dbUseArea(.T.,__LocalDriver,cArq085,"R85")
IndRegua("R85",cArq085,"A85_NFEXP+A85_SERIE")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRegistro 086 - Informacoes Complementares de Exportacoes                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru086,{"A86_REGEXP"	,"C",012,0})
AADD(aStru086,{"A86_DTREG"	,"D",008,0})
AADD(aStru086,{"A86_CNPJ"	,"C",014,0})
AADD(aStru086,{"A86_IE"		,"C",014,0})
AADD(aStru086,{"A86_UF"		,"C",002,0})
AADD(aStru086,{"A86_NF"		,"C",006,0})
AADD(aStru086,{"A86_DATA"	,"D",008,0})
AADD(aStru086,{"A86_MODELO"	,"C",002,0})
AADD(aStru086,{"A86_SERIE"	,"C",003,0})
AADD(aStru086,{"A86_PROD"	,"C",014,0})
AADD(aStru086,{"A86_QUANT"	,"N",011,3})
AADD(aStru086,{"A86_UNIT"	,"N",012,2})
AADD(aStru086,{"A86_VALPR"	,"N",012,2})
AADD(aStru086,{"A86_RELAC"	,"C",001,0})
AADD(aStru086,{"A86_PRORI"	,"C",015,0})

cArq086	:=	CriaTrab(aStru086)
dbUseArea(.T.,__LocalDriver,cArq086,"R86")
IndRegua("R86",cArq086,"A86_REGEXP+A86_PROD+A86_NF+A86_SERIE")

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRegistro 088 - Detalhe GT (Polo Gas Quimico e Termogeracao de Energia Eletrica a Gas)Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru088,{"A88_TIPO"	,"N",002,0})
AADD(aStru088,{"A88_SUBTIP" ,"C",002,0})
AADD(aStru088,{"A88_TIPINF"	,"C",001,0})
AADD(aStru088,{"A88_INSEST"	,"C",014,0})
AADD(aStru088,{"A88_DTEMIS"	,"D",008,0})
AADD(aStru088,{"A88_UF"	    ,"C",002,0})
AADD(aStru088,{"A88_MODELO"	,"C",002,0})
AADD(aStru088,{"A88_NTFISC"	,"C",006,0})
AADD(aStru088,{"A88_VALPRO"	,"N",013,2})
AADD(aStru088,{"A88_VALICM"	,"N",013,2})
AADD(aStru088,{"A88_DECLIM"	,"N",010,0})
AADD(aStru088,{"A88_DTDI"	,"D",008,0})
AADD(aStru088,{"A88_DESCPR"	,"C",043,0})
AADD(aStru088,{"A88_CNPJ"   ,"C",014,0})
AADD(aStru088,{"A88_SERIE"  ,"C",003,0})
AADD(aStru088,{"A88_CFOP"   ,"C",004,0})
AADD(aStru088,{"A88_CST"    ,"C",003,0})
AADD(aStru088,{"A88_NUMITE" ,"C",003,0})
AADD(aStru088,{"A88_CODITE" ,"C",014,0})
AADD(aStru088,{"A88_SERFAB" ,"C",020,0})
//
cArq088	:=	CriaTrab(aStru088)
dbUseArea(.T.,__LocalDriver,cArq088,"R88")
IndRegua("R88",cArq088,"A88_NTFISC+A88_SERIE")

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁArquivo do Registro tipo 90 - Totalizador do Arquivo                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aStru090,{"A90_REGS"	,"C",126,0})
//
cArq090	:=	CriaTrab(aStru090)
dbUseArea(.T.,__LocalDriver,cArq090,"R90")
IndRegua("R90",cArq090,"LEFT(A90_REGS,10)")
//
aTrbs	:=	{{cArq050,"R50"},{cArq051,"R51"},{cArq053,"R53"},{cArq054,"R54"},{cArq055,"R55"},;
{cArq056,"R56"},{cArq057,"R57"},{cArq060M,"M60"},{cArq060A,"A60"},{cArq060D,"D60"},{cArq060I,"I60"},{cArq060R,"R60"},;
{cArq061,"R61"},{cArq061I,"I61"},{cArq070,"R70"},{cArq071,"R71"},Iif(lR74,{cArq074,"R74"},{"",""}),;
{cArq075,"R75"},{cArq076,"R76"},{cArq077,"R77"},{cArq085,"R85"},{cArq056,"R86"},{cArq052,"R88"},{cArq090,"R90"}}

Return (aTrbs)
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠имммммммямммммммммммммкмммммяммммммммммммммммммммммммкммммммяммммммммммм╩╠╠
╠╠╨Funcao Ё SpedOrd()  ╨AutorЁ Microsiga               ╨ Data Ё 17/10/09  ╨╠╠
╠╠лмммммммьмммммммммммммймммммоммммммммммммммммммммммммйммммммоммммммммммм╧╠╠
╠╠╨Desc.  ЁGera um arquivo temporario com os dados do registro 60 M/A/D/I ╨╠╠
╠╠╨       Ёcolocados na ordem pedida pelo Convenio 142/02                 ╨╠╠
╠╠лмммммммьммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso    Ё Funcao: Sinttss                                               ╨╠╠
╠╠хмммммммоммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function SpedOrd(nGer60ID)

Local aReg60   := {}
Local cArq60   := ""
Local dDtEmM   := ""
Local cNumFabM := ""
Local dDtEmA   := ""
Local cNumFabA := ""
Local dDtEmD   := ""
Local cNumFabD := ""
Local dDtEmI   := ""
Local cNumFabI := ""
Local lGer60ID := .F.

lGer60ID:=(nGer60ID==2)

AADD(aReg60,{"T60_TIPO"	    ,"C",002,0})
AADD(aReg60,{"T60_SUBTP"    ,"C",001,0})
AADD(aReg60,{"T60_EMISS"	,"D",008,0})
AADD(aReg60,{"T60_NUMFAB"   ,"C",020,0})
AADD(aReg60,{"T60_OUTROS"   ,"C",095,0})
AADD(aReg60,{"T60_SITTRI"	,"C",004,0})
AADD(aReg60,{"T60_VALOR"	,"N",014,2})
AADD(aReg60,{"T60_FUNCEP"	,"C",001,0})
AADD(aReg60,{"T60_CFOP"		,"C",004,2})
AADD(aReg60,{"T60_BSICM"	,"N",012,2})
AADD(aReg60,{"T60_BSST"		,"N",012,2})
cArq60 :=	CriaTrab(aReg60)
dbUseArea(.T.,__LocalDriver,cArq60,"T60")
DbSelectArea("M60")
M60->(DbGoTop())
While M60->(!Eof())
	dDtEmM   := M60->M60_EMISS
	cNumFabM := M60->M60_NUMFAB
	RecLock("T60",.T.)
	T60->T60_TIPO    := "60"
	T60->T60_SUBTP   := "M"
	T60->T60_EMISS   := dDtEmM
	T60->T60_NUMFAB  := AFISFILL(M60->M60_NUMFAB,20)
	T60->T60_OUTROS  := AFISFILL(M60->M60_PDV,03)+M60->M60_MODELO+M60->M60_NUMINI+M60->M60_NUMFIM+AFISFill(StrZero(Val(M60->M60_REDUCZ),6),6)+STRZERO(M60->M60_CRO,3)+StrTran(STRZERO(M60->M60_VENDA,17,2),".","")+StrTran(STRZERO(M60->M60_GERAL,17,2),".","")+SPACE(37)
	MsUnlock()
	DbSelectArea("A60")
	A60->(MsSeek(DTOS(dDtEmM)+cNumFabM))
	dDtEmA   := A60->A60_EMISS
	cNumFabA := A60->A60_NUMFAB
	While dDtEmM==A60->A60_EMISS .AND. cNumFabM==A60->A60_NUMFAB
		RecLock("T60",.T.)
		T60->T60_TIPO    := "60"
		T60->T60_SUBTP   := "A"
		T60->T60_EMISS   := A60->A60_EMISS
		T60->T60_NUMFAB  := AFISFILL(A60->A60_NUMFAB,20)
		T60->T60_OUTROS  := AFISFILL(A60->A60_SITTRI,04)+StrTran(STRZERO(A60->A60_VALOR,13,2),".","")+SPACE(79)
		T60->T60_SITTRI	:= A60->A60_SITTRI
		T60->T60_VALOR	:= A60->A60_VALOR
		MsUnlock()
		DbSelectArea("A60")
		A60->(DbSkip())
	EndDo
	If lGer60ID
		DbSelectArea("D60")
		D60->(DbSetOrder(2))
		D60->(MsSeek(DTOS(dDtEmA)+cNumFabA))
		dDtEmD   := D60->D60_EMISS
		cNumFabD := D60->D60_NUMFAB
		While dDtEmA==D60->D60_EMISS .AND. cNumFabA==D60->D60_NUMFAB	 .AND. dDtEmM==dDtEmA .AND. cNumFabM==cNumFabA
			RecLock("T60",.T.)
			T60->T60_TIPO    := "60"
			T60->T60_SUBTP   := "D"
			T60->T60_EMISS   := D60->D60_EMISS
			T60->T60_NUMFAB  := AFISFILL(D60->D60_NUMFAB,20)
			T60->T60_OUTROS  := AFISFILL(D60->D60_CODPRO,14)+StrTran(STRZERO(D60->D60_QUANT,14,3),".","")+StrTran(STRZERO(D60->D60_VALOR,17,2),".","")+StrTran(STRZERO(D60->D60_BSICM,17,2),".","")+AFISFILL(D60->D60_SITTRI,04)+StrTran(STRZERO(D60->D60_VLICM,14,2),".","")+SPACE(19)
			MsUnlock()
			DbSelectArea("D60")
			D60->(DbSkip())
		EndDo
		DbSelectArea("I60")
		I60->(DbSetOrder(2))
		I60->(MsSeek(DTOS(dDtEmD)+cNumFabD))
		dDtEmI   := I60->I60_EMISS
		cNumFabI := I60->I60_NUMFAB
		While dDtEmI==I60->I60_EMISS .AND. cNumFabI==I60->I60_NUMFAB .AND. dDtEmA==dDtEmD .AND. cNumFabA==cNumFabD .AND. dDtEmM==dDtEmA .AND. cNumFabM==cNumFabA
			RecLock("T60",.T.)
			T60->T60_TIPO    := "60"
			T60->T60_SUBTP   := "I"
			T60->T60_EMISS   := I60->I60_EMISS
			T60->T60_NUMFAB  := AFISFILL(I60->I60_NUMFAB,20)
			T60->T60_OUTROS  := AFISFILL(I60->I60_MODELO,02)+RetNf(I60->I60_COO,6,"N")+AFISFILL(I60->I60_ITEM,03)+AFISFILL(I60->I60_CODPRO,14)+StrTran(STRZERO(I60->I60_QUANT,14,3),".","")+StrTran(STRZERO(I60->I60_VLUNI,14,2),".","")+StrTran(STRZERO(I60->I60_BSICM,13,2),".","")+AFISFILL(I60->I60_SITTRI,04)+StrTran(STRZERO(I60->I60_VLICM,13,2),".","")+SPACE(16)
			T60->T60_FUNCEP  := I60->I60_FUNCEP
			T60->T60_CFOP    := I60->I60_CFOP
			T60->T60_BSICM   := I60->I60_BSICM
			T60->T60_BSST    := I60->I60_BSST
			MsUnlock()
			DbSelectArea("I60")
			I60->(DbSkip())
		EndDo
	EndIf
	DbSelectArea("M60")
	M60->(DbSkip())
EndDo

Return()


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠имммммммямммммммммммммкмммммяммммммммммммммммммммммммкммммммяммммммммммм╩╠╠
╠╠╨Funcao Ё SpedREG90() ╨AutorЁ Microsiga              ╨ Data Ё 17/10/09  ╨╠╠
╠╠лмммммммьмммммммммммммймммммоммммммммммммммммммммммммйммммммоммммммммммм╧╠╠
╠╠╨Desc.  ЁMonta o Registro 90 informando a totalizacao dos registros     ╨╠╠
╠╠лмммммммьммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso    Ё Funcao: Sinttss                                               ╨╠╠
╠╠хмммммммоммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Function SPEDREG90(lGeraR74)

Local 	cRegistro   :=	""
Local   nCont       := 0
Local   aGrvR90     := {}
Private lGravou		:=	.F.

// Total do inventario de Subst. Tributaria
Default lGeraR74 	:= .T.

nReg50	:=	IIF(Ascan(_aTotal[98],"R50")>0,R50->(LastRec()),0)
nReg51	:=	IIF(Ascan(_aTotal[98],"R51")>0,R51->(LastRec()),0)
nReg53	:=	IIF(Ascan(_aTotal[98],"R53")>0,R53->(LastRec()),0)
nReg54	:=	IIF(Ascan(_aTotal[98],"R54")>0,R54->(LastRec()),0)
nReg55	:=	IIF(Ascan(_aTotal[98],"R55")>0,R55->(LastRec()),0)
nReg56	:=	IIF(Ascan(_aTotal[98],"R56")>0,R56->(LastRec()),0)
nReg57	:=	IIF(Ascan(_aTotal[98],"R57")>0,R57->(LastRec()),0)
nReg60	:=	IIF(Ascan(_aTotal[98],"M60")>0,M60->(LastRec()),0)
nReg60	+=	IIF(Ascan(_aTotal[98],"A60")>0,A60->(LastRec()),0)
nReg60	+=	IIF(Ascan(_aTotal[98],"D60")>0,D60->(LastRec()),0)
nReg60	+=	IIF(Ascan(_aTotal[98],"I60")>0,I60->(LastRec()),0)
nReg60	+=	IIF(Ascan(_aTotal[98],"R60")>0,R60->(LastRec()),0)
nReg61	:=	IIF(Ascan(_aTotal[98],"R61")>0,R61->(LastRec()),0)
nReg61	+=	IIF(Ascan(_aTotal[98],"I61")>0,I61->(LastRec()),0)
nReg70	:=	IIF(Ascan(_aTotal[98],"R70")>0,R70->(LastRec()),0)
nReg71	:=	IIF(Ascan(_aTotal[98],"R71")>0,R71->(LastRec()),0)
nReg74	:=	IIF(lGeraR74,IiF(Ascan(_aTotal[98],"R74")>0,R74->(LastRec()),0),0)
nReg75	:=	IIF(Ascan(_aTotal[98],"R75")>0,R75->(LastRec()),0)
nReg76	:=	IIF(Ascan(_aTotal[98],"R76")>0,R76->(LastRec()),0)
nReg77	:=	IIF(Ascan(_aTotal[98],"R77")>0,R77->(LastRec()),0)
nReg85	:=	IIF(Ascan(_aTotal[98],"R85")>0,R85->(LastRec()),0)
nReg86	:=	IIF(Ascan(_aTotal[98],"R86")>0,R86->(LastRec()),0)
nReg88	:=	IIF(Ascan(_aTotal[98],"R88")>0,R88->(LastRec()),0)
nReg90	:=	0

cRegistro	:=	"90"	   	                                     //01.Tipo
cRegistro	+=	aFISFill(Num2Chr(Val(SPED001->CNPJ),14,0),14)    //02.CGC
cRegistro	+=	aFISFill(ARETDIG(SPED001->IE,.T.,SPED001->UF),14)//03.Inscr. Estadual

If nReg50>0
	cRegistro	+=	"50"
	cRegistro	+=	aFISFill(StrZero(nReg50,8),8)	// Total de Registros "50"
EndIf

If nReg51>0
	cRegistro	+=	"51"
	cRegistro	+=	aFISFill(StrZero(nReg51,8),8)	// Total de Registros "51"
EndIf

If nReg53>0
	cRegistro	+=	"53"
	cRegistro	+=	aFISFill(StrZero(nReg53,8),8)	// Total de Registros "53"
EndIf

If nReg54>0
	cRegistro	+=	"54"
	cRegistro	+=	aFISFill(StrZero(nReg54,8),8)	// Total de Registros "54"
EndIf

If nReg55>0
	cRegistro	+=	"55"
	cRegistro	+=	aFISFill(StrZero(nReg55,8),8)	// Total de Registros "55"
EndIf

If nReg56>0
	cRegistro	+=	"56"
	cRegistro	+=	aFISFill(StrZero(nReg56,8),8)	// Total de Registros "56"
EndIf                                                                         

If nReg57>0
	cRegistro	+=	"57"
	cRegistro	+=	aFISFill(StrZero(nReg57,8),8)	// Total de Registros "57"
EndIf

// Imprime Reg. Tipo 90
If Len(cRegistro)>=110
	SPEDIncReg90(@cRegistro,@nReg90,(nReg60+nReg61+nReg70+nReg71+nReg74+nReg75+nReg76+nReg77+nReg85+nReg86+nReg88),@aGrvR90)
	cRegistro	:=	"90"	   	                                     //01.Tipo
	cRegistro	+=	aFISFill(Num2Chr(Val(SPED001->CNPJ),14,0),14)    //02.CGC
	cRegistro	+=	aFISFill(ARETDIG(SPED001->IE,.T.,SPED001->UF),14)//03.Inscr. Estadual
EndIf

If nReg60>0
	cRegistro	+=	"60"
	cRegistro	+=	aFISFill(StrZero(nReg60,8),8)	// Total de Registros "60"
EndIf

// Imprime Reg. Tipo 90
If Len(cRegistro)>=110
	SPEDIncReg90(@cRegistro,@nReg90,(nReg61+nReg70+nReg71+nReg74+nReg75+nReg76+nReg77+nReg85+nReg86+nReg88),@aGrvR90)
	cRegistro	:=	"90"	   	                                     //01.Tipo
	cRegistro	+=	aFISFill(Num2Chr(Val(SPED001->CNPJ),14,0),14)    //02.CGC
	cRegistro	+=	aFISFill(ARETDIG(SPED001->IE,.T.,SPED001->UF),14)//03.Inscr. Estadual
EndIf

If nReg61>0
	cRegistro	+=	"61"
	cRegistro	+=	aFISFill(StrZero(nReg61,8),8)	// Total de Registros "61"
EndIf

// Imprime Reg. Tipo 90
If Len(cRegistro)>=110
	SPEDIncReg90(@cRegistro,@nReg90,(nReg70+nReg71+nReg74+nReg75+nReg76+nReg77+nReg85+nReg86+nReg88),@aGrvR90)
	cRegistro	:=	"90"	   	                                     //01.Tipo
	cRegistro	+=	aFISFill(Num2Chr(Val(SPED001->CNPJ),14,0),14)    //02.CGC
	cRegistro	+=	aFISFill(ARETDIG(SPED001->IE,.T.,SPED001->UF),14)//03.Inscr. Estadual
EndIf

If nReg70>0
	cRegistro	+=	"70"
	cRegistro	+=	aFISFill(StrZero(nReg70,8),8)	// Total de Registros "70"
EndIf

If Len(cRegistro)>=110
	SPEDIncReg90(@cRegistro,@nReg90,(nReg71+nReg74+nReg75+nReg76+nReg77+nReg85+nReg86+nReg88),@aGrvR90)
	cRegistro	:=	"90"	   	                                     //01.Tipo
	cRegistro	+=	aFISFill(Num2Chr(Val(SPED001->CNPJ),14,0),14)    //02.CGC
	cRegistro	+=	aFISFill(ARETDIG(SPED001->IE,.T.,SPED001->UF),14)//03.Inscr. Estadual
EndIf


If nReg71>0
	cRegistro	+=	"71"
	cRegistro	+=	aFISFill(StrZero(nReg71,8),8)	// Total de Registros "71"
EndIf

// Imprime Reg. Tipo 90
If Len(cRegistro)>=110
	SPEDIncReg90(@cRegistro,@nReg90,(nReg74+nReg75+nReg76+nReg77+nReg85+nReg86+nReg88),@aGrvR90)
	cRegistro	:=	"90"	   	                                     //01.Tipo
	cRegistro	+=	aFISFill(Num2Chr(Val(SPED001->CNPJ),14,0),14)    //02.CGC
	cRegistro	+=	aFISFill(ARETDIG(SPED001->IE,.T.,SPED001->UF),14)//03.Inscr. Estadual
EndIf

If nReg74>0
	cRegistro	+=	"74"
	cRegistro	+=	aFISFill(StrZero(nReg74,8),8)	// Total de Registros "74"
EndIf

// Imprime Reg. Tipo 90
If Len(cRegistro)>=110
	SPEDIncReg90(@cRegistro,@nReg90,(nReg75+nReg76+nReg77+nReg85+nReg86+nReg88),@aGrvR90)
	cRegistro	:=	"90"	   	                                     //01.Tipo
	cRegistro	+=	aFISFill(Num2Chr(Val(SPED001->CNPJ),14,0),14)    //02.CGC
	cRegistro	+=	aFISFill(ARETDIG(SPED001->IE,.T.,SPED001->UF),14)//03.Inscr. Estadual
EndIf

If nReg75>0
	cRegistro	+=	"75"
	cRegistro	+=	aFISFill(StrZero(nReg75,8),8)	// Total de Registros "75"
EndIf

// Imprime Reg. Tipo 90
If Len(cRegistro)>=110
	SPEDIncReg90(@cRegistro,@nReg90,(nReg76+nReg77+nReg85+nReg86+nReg88),@aGrvR90)
	cRegistro	:=	"90"	   	                                     //01.Tipo
	cRegistro	+=	aFISFill(Num2Chr(Val(SPED001->CNPJ),14,0),14)    //02.CGC
	cRegistro	+=	aFISFill(ARETDIG(SPED001->IE,.T.,SPED001->UF),14)//03.Inscr. Estadual
EndIf

If nReg76>0
	cRegistro	+=	"76"
	cRegistro	+=	aFISFill(StrZero(nReg76,8),8)	// Total de Registros "76"
EndIf

// Imprime Reg. Tipo 90
If Len(cRegistro)>=110
	SPEDIncReg90(@cRegistro,@nReg90,(nReg77+nReg85+nReg86+nReg88),@aGrvR90)
	cRegistro	:=	"90"	   	                                     //01.Tipo
	cRegistro	+=	aFISFill(Num2Chr(Val(SPED001->CNPJ),14,0),14)    //02.CGC
	cRegistro	+=	aFISFill(ARETDIG(SPED001->IE,.T.,SPED001->UF),14)//03.Inscr. Estadual
EndIf

If nReg77>0
	cRegistro	+=	"77"
	cRegistro	+=	aFISFill(StrZero(nReg77,8),8)	// Total de Registros "77"
EndIf
         
// Imprime Reg. Tipo 90
If Len(cRegistro)>=110
	SPEDIncReg90(@cRegistro,@nReg90,(nReg85+nReg86+nReg88),@aGrvR90)
	cRegistro	:=	"90"	   	                                     //01.Tipo
	cRegistro	+=	aFISFill(Num2Chr(Val(SPED001->CNPJ),14,0),14)    //02.CGC
	cRegistro	+=	aFISFill(ARETDIG(SPED001->IE,.T.,SPED001->UF),14)//03.Inscr. Estadual
EndIf

If nReg85>0
	cRegistro	+=	"85"
	cRegistro	+=	aFISFill(StrZero(nReg85,8),8)	// Total de Registros "85"
EndIf

// Imprime Reg. Tipo 90
If Len(cRegistro)>=110
	SPEDIncReg90(@cRegistro,@nReg90,(nReg86+nReg88),@aGrvR90)
	cRegistro	:=	"90"	   	                                     //01.Tipo
	cRegistro	+=	aFISFill(Num2Chr(Val(SPED001->CNPJ),14,0),14)    //02.CGC
	cRegistro	+=	aFISFill(ARETDIG(SPED001->IE,.T.,SPED001->UF),14)//03.Inscr. Estadual
EndIf

If nReg86>0
	cRegistro	+=	"86"
	cRegistro	+=	aFISFill(StrZero(nReg86,8),8)	// Total de Registros "86"
EndIf

// Imprime Reg. Tipo 90
If Len(cRegistro)>=110
	SPEDIncReg90(@cRegistro,@nReg90,nReg88,@aGrvR90)
	cRegistro	:=	"90"	   	                                     //01.Tipo
	cRegistro	+=	aFISFill(Num2Chr(Val(SPED001->CNPJ),14,0),14)    //02.CGC
	cRegistro	+=	aFISFill(ARETDIG(SPED001->IE,.T.,SPED001->UF),14)//03.Inscr. Estadual
EndIf

If nReg88>0
	cRegistro	+=	"88"
	cRegistro	+=	aFISFill(StrZero(nReg88,8),8)	// Total de Registros "88"
EndIf


// Imprime Reg. Tipo 90
If Len(cRegistro)>=38.And.!lGravou
	SPEDIncReg90(@cRegistro,@nReg90,0,@aGrvR90)
EndIf         
If Len(aGrvR90)>0
	For nCont:=1 To Len(aGrvR90)// Nro registro tipo 90
		RecLock("R90",.T.)
		R90->A90_REGS := aGrvR90[nCont]+Alltrim(Str(Len(aGrvR90)))  			

		MsUnlock()            
	Next	
Endif
Return()

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠имммммммямммммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Funcao ЁA940IncReg90 ╨Autor  Ё Nereu Humberto Jr. ╨ Data Ё  02/01/03   ╨╠╠
╠╠лмммммммьмммммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.  Ё Grava registros tipo 90                                       ╨╠╠
╠╠╨       Ё                                                               ╨╠╠
╠╠лмммммммьммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso    Ё MATA940                                                       ╨╠╠
╠╠хмммммммоммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function SPEDIncReg90(cRegistro,nReg90,nResto,aGrvR90)

If nResto<=0.And.(125-Len(cRegistro))>8
	nReg90++				// Incrementa reg. tipo 90
	// Nao possui mais registros a imprimir
	lGravou	:=	.T.
	cRegistro	+=	"99"
	cRegistro	+=	AFISFill(StrZero(2+nReg90+nReg50+nReg51+nReg53+nReg54+nReg55+nReg56+nReg57+nReg60+nReg61+nReg70+nReg71+nReg74+nReg75+nReg76+nReg77+nReg85+nReg86+nReg88,8),8)
	cRegistro	+=	aFISFill(,(125-Len(cRegistro)))	// Brancos ate registro final
	Aadd(aGrvR90,cRegistro)	
EndIf

If (125-Len(cRegistro))<=16	// VerIfica se imprime mais um registro
	If !lGravou
		nReg90++				// Incrementa reg. tipo 90
		cRegistro	+=	space(125-Len(cRegistro))
		Aadd(aGrvR90,cRegistro)
		If nResto<=0.And.(125-Len(cRegistro))<9
			// Nao possui mais registros a imprimir
			lGravou:=.T.
			cRegistro	:=	"90"	// Reinicializa segundo registro 90
			cRegistro	+=	aFISFill(Num2Chr(Val(SPED001->CNPJ),14,0),14)
			cRegistro	+=	aFISFill(ARETDIG(SPED001->IE,.T.,SPED001->UF),14)
			cRegistro	+=	"99"
			cRegistro	+=	AFISFill(StrZero(2+nReg90+nReg50+nReg51+nReg53+nReg54+nReg55+nReg56+nReg57+nReg60+nReg61+nReg70+nReg71+nReg74+nReg75+nReg76+nReg77+nReg85+nReg86+nReg88,8),8)
			cRegistro	+=	aFISFill(,(125-Len(cRegistro)))	// Brancos ate registro final
			Aadd(aGrvR90,cRegistro)
		Else
			cRegistro	:=	"90"	// Reinicializa segundo registro 90
			cRegistro	+=	aFISFill(Num2Chr(Val(SPED001->CNPJ),14,0),14)
			cRegistro	+=	aFISFill(ARETDIG(SPED001->IE,.T.,SPED001->UF),14)
		EndIf
	EndIf
EndIf
Return
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠имммммммммямммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Funcao   ЁA940DelArq ╨Autor  Ё Nereu Humberto Jr. ╨ Data Ё  02/01/03   ╨╠╠
╠╠лмммммммммьмммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.    Ё Apaga arquivos temporarios criados para gerar o arquivo     ╨╠╠
╠╠╨         Ё Magnetico                                                   ╨╠╠
╠╠лмммммммммьммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso      Ё MATA940                                                     ╨╠╠
╠╠хмммммммммоммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function SPEDDelArq(aDelArqs)
Local aAreaDel := GetArea()
Local nI := 0

For nI:= 1 To Len(aDelArqs)
	If File(aDelArqs[ni,1]+GetDBExtension())
		dbSelectArea(aDelArqs[ni,2])
		dbCloseArea()
		Ferase(aDelArqs[ni,1]+GetDBExtension())
		Ferase(aDelArqs[ni,1]+OrdBagExt())
	Endif
Next

RestArea(aAreaDel)

Return
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠имммммммммямммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Funcao   ЁTabSisComex ╨Autor  Ё Microsiga         ╨ Data Ё  04/12/09   ╨╠╠
╠╠лмммммммммьмммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.    Ё Tabela SISCOMEX                                             ╨╠╠
╠╠╨         Ё InformaГЦo do codigo do paises e Tipo Documento de Carga    ╨╠╠
╠╠лмммммммммьммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Retorno  Ё Array                                                       ╨╠╠
╠╠лмммммммммьммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso      Ё MATA940                                                     ╨╠╠
╠╠хмммммммммоммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/                                                                                           
Function TabSisComex(cTipTab)
Local aSisComex:={}
Default cTipTab:="P"//P-Paises D-Documento de Carga

If cTipTab=="P"
	Aadd(aSisComex,{"0132","AFEGANISTAO"})
	Aadd(aSisComex,{"0175","ALBANIA, REPUBLICA DA"})
	Aadd(aSisComex,{"0230","ALEMANHA"})
	Aadd(aSisComex,{"0310","BURKINA FASO"})
	Aadd(aSisComex,{"0370","ANDORRA"})
	Aadd(aSisComex,{"0400","ANGOLA"})
	Aadd(aSisComex,{"0418","ANGUILLA"})
	Aadd(aSisComex,{"0434","ANTIGUA E BARBUDA"})
	Aadd(aSisComex,{"0477","ANTILHAS HOLANDESAS"})
	Aadd(aSisComex,{"0531","ARABIA SAUDITA"})
	Aadd(aSisComex,{"0590","ARGELIA"})
	Aadd(aSisComex,{"0639","ARGENTINA"})
	Aadd(aSisComex,{"0647","ARMENIA, REPUBLICA DA"})
	Aadd(aSisComex,{"0655","ARUBA"})
	Aadd(aSisComex,{"0698","AUSTRALIA"})
	Aadd(aSisComex,{"0728","AUSTRIA"})
	Aadd(aSisComex,{"0736","AZERBAIJAO, REPUBLICA DO"})
	Aadd(aSisComex,{"0779","BAHAMAS, ILHAS"})
	Aadd(aSisComex,{"0809","BAHREIN, ILHAS"})
	Aadd(aSisComex,{"0817","BANGLADESH"})
	Aadd(aSisComex,{"0833","BARBADOS"})
	Aadd(aSisComex,{"0850","BELARUS, REPUBLICA DA"})
	Aadd(aSisComex,{"0876","BELGICA"})
	Aadd(aSisComex,{"0884","BELIZE"})
	Aadd(aSisComex,{"0906","BERMUDAS"})
	Aadd(aSisComex,{"0930","MIANMAR (BIRMANIA)"})
	Aadd(aSisComex,{"0973","BOLIVIA, ESTADO PLURINACIONAL DA"})
	Aadd(aSisComex,{"0981","BOSNIA-HERZEGOVINA (REPUBLICA DA)"})
	Aadd(aSisComex,{"1015","BOTSUANA"})
	Aadd(aSisComex,{"1058","BRASIL"})
	Aadd(aSisComex,{"1082","BRUNEI"})
	Aadd(aSisComex,{"1112","BULGARIA, REPUBLICA DA"})
	Aadd(aSisComex,{"1155","BURUNDI"})
	Aadd(aSisComex,{"1198","BUTAO"})
	Aadd(aSisComex,{"1279","CABO VERDE, REPUBLICA DE"})
	Aadd(aSisComex,{"1376","CAYMAN, ILHAS"})
	Aadd(aSisComex,{"1414","CAMBOJA"})
	Aadd(aSisComex,{"1457","CAMAROES"})
	Aadd(aSisComex,{"1490","CANADA"})
	Aadd(aSisComex,{"1504","GUERNSEY, ILHA DO CANAL (INCLUI ALDERNEY E SARK)"})
	Aadd(aSisComex,{"1508","JERSEY, ILHA DO CANAL"})
	Aadd(aSisComex,{"1511","CANARIAS, ILHAS"})
	Aadd(aSisComex,{"1538","CAZAQUISTAO, REPUBLICA DO"})
	Aadd(aSisComex,{"1546","CATAR"})
	Aadd(aSisComex,{"1589","CHILE"})
	Aadd(aSisComex,{"1600","CHINA, REPUBLICA POPULAR"})
	Aadd(aSisComex,{"1619","FORMOSA (TAIWAN)"})
	Aadd(aSisComex,{"1635","CHIPRE"})
	Aadd(aSisComex,{"1651","COCOS(KEELING),ILHAS"})
	Aadd(aSisComex,{"1694","COLOMBIA"})
	Aadd(aSisComex,{"1732","COMORES, ILHAS"})
	Aadd(aSisComex,{"1775","CONGO"})
	Aadd(aSisComex,{"1830","COOK, ILHAS"})
	Aadd(aSisComex,{"1872","COREIA (DO NORTE), REP.POP.DEMOCRATICA"})
	Aadd(aSisComex,{"1902","COREIA (DO SUL), REPUBLICA DA"})
	Aadd(aSisComex,{"1937","COSTA DO MARFIM"})
	Aadd(aSisComex,{"1953","CROACIA (REPUBLICA DA)"})
	Aadd(aSisComex,{"1961","COSTA RICA"})
	Aadd(aSisComex,{"1988","COVEITE"})
	Aadd(aSisComex,{"1996","CUBA"})
	Aadd(aSisComex,{"2291","BENIN"})
	Aadd(aSisComex,{"2321","DINAMARCA"})
	Aadd(aSisComex,{"2356","DOMINICA,ILHA"})
	Aadd(aSisComex,{"2399","EQUADOR"})
	Aadd(aSisComex,{"2402","EGITO"})
	Aadd(aSisComex,{"2437","ERITREIA"})
	Aadd(aSisComex,{"2445","EMIRADOS ARABES UNIDOS"})
	Aadd(aSisComex,{"2453","ESPANHA"})
	Aadd(aSisComex,{"2461","ESLOVENIA, REPUBLICA DA"})
	Aadd(aSisComex,{"2470","ESLOVACA, REPUBLICA"})
	Aadd(aSisComex,{"2496","ESTADOS UNIDOS"})
	Aadd(aSisComex,{"2518","ESTONIA, REPUBLICA DA"})
	Aadd(aSisComex,{"2534","ETIOPIA"})
	Aadd(aSisComex,{"2550","FALKLAND (ILHAS MALVINAS)"})
	Aadd(aSisComex,{"2593","FEROE, ILHAS"})
	Aadd(aSisComex,{"2674","FILIPINAS"})
	Aadd(aSisComex,{"2712","FINLANDIA"})
	Aadd(aSisComex,{"2755","FRANCA"})
	Aadd(aSisComex,{"2810","GABAO"})
	Aadd(aSisComex,{"2852","GAMBIA"})
	Aadd(aSisComex,{"2895","GANA"})
	Aadd(aSisComex,{"2917","GEORGIA, REPUBLICA DA"})
	Aadd(aSisComex,{"2933","GIBRALTAR"})
	Aadd(aSisComex,{"2976","GRANADA"})
	Aadd(aSisComex,{"3018","GRECIA"})
	Aadd(aSisComex,{"3050","GROENLANDIA"})
	Aadd(aSisComex,{"3093","GUADALUPE"})
	Aadd(aSisComex,{"3131","GUAM"})
	Aadd(aSisComex,{"3174","GUATEMALA"})
	Aadd(aSisComex,{"3255","GUIANA FRANCESA"})
	Aadd(aSisComex,{"3298","GUINE"})
	Aadd(aSisComex,{"3310","GUINE-EQUATORIAL"})
	Aadd(aSisComex,{"3344","GUINE-BISSAU"})
	Aadd(aSisComex,{"3379","GUIANA"})
	Aadd(aSisComex,{"3417","HAITI"})
	Aadd(aSisComex,{"3450","HONDURAS"})
	Aadd(aSisComex,{"3514","HONG KONG"})
	Aadd(aSisComex,{"3557","HUNGRIA, REPUBLICA DA"})
	Aadd(aSisComex,{"3573","IEMEN"})
	Aadd(aSisComex,{"3595","MAN, ILHA DE"})
	Aadd(aSisComex,{"3611","INDIA"})
	Aadd(aSisComex,{"3654","INDONESIA"})
	Aadd(aSisComex,{"3697","IRAQUE"})
	Aadd(aSisComex,{"3727","IRA, REPUBLICA ISLAMICA DO"})
	Aadd(aSisComex,{"3751","IRLANDA"})
	Aadd(aSisComex,{"3794","ISLANDIA"})
	Aadd(aSisComex,{"3832","ISRAEL"})
	Aadd(aSisComex,{"3867","ITALIA"})
	Aadd(aSisComex,{"3913","JAMAICA"})
	Aadd(aSisComex,{"3964","JOHNSTON, ILHAS"})
	Aadd(aSisComex,{"3999","JAPAO"})
	Aadd(aSisComex,{"4030","JORDANIA"})
	Aadd(aSisComex,{"4111","KIRIBATI"})
	Aadd(aSisComex,{"4200","LAOS, REP.POP.DEMOCR.DO"})
	Aadd(aSisComex,{"4235","LEBUAN,ILHAS"})
	Aadd(aSisComex,{"4260","LESOTO"})
	Aadd(aSisComex,{"4278","LETONIA, REPUBLICA DA"})
	Aadd(aSisComex,{"4316","LIBANO"})
	Aadd(aSisComex,{"4340","LIBERIA"})
	Aadd(aSisComex,{"4383","LIBIA"})
	Aadd(aSisComex,{"4405","LIECHTENSTEIN"})
	Aadd(aSisComex,{"4421","LITUANIA, REPUBLICA DA"})
	Aadd(aSisComex,{"4456","LUXEMBURGO"})
	Aadd(aSisComex,{"4472","MACAU"})
	Aadd(aSisComex,{"4499","MACEDONIA, ANT.REP.IUGOSLAVA "})
	Aadd(aSisComex,{"4502","MADAGASCAR"})
	Aadd(aSisComex,{"4525","MADEIRA, ILHA DA"})
	Aadd(aSisComex,{"4553","MALASIA"})
	Aadd(aSisComex,{"4588","MALAVI"})
	Aadd(aSisComex,{"4618","MALDIVAS"})
	Aadd(aSisComex,{"4642","MALI"})
	Aadd(aSisComex,{"4677","MALTA"})
	Aadd(aSisComex,{"4723","MARIANAS DO NORTE"})
	Aadd(aSisComex,{"4740","MARROCOS"})
	Aadd(aSisComex,{"4766","MARSHALL,ILHAS"})
	Aadd(aSisComex,{"4774","MARTINICA"})
	Aadd(aSisComex,{"4855","MAURICIO"})
	Aadd(aSisComex,{"4880","MAURITANIA"})
	Aadd(aSisComex,{"4885","MAYOTTE (ILHAS FRANCESAS)"})
	Aadd(aSisComex,{"4901","MIDWAY, ILHAS"})
	Aadd(aSisComex,{"4936","MEXICO"})
	Aadd(aSisComex,{"4944","MOLDAVIA, REPUBLICA DA"})
	Aadd(aSisComex,{"4952","MONACO"})
	Aadd(aSisComex,{"4979","MONGOLIA"})
	Aadd(aSisComex,{"4985","MONTENEGRO"})
	Aadd(aSisComex,{"4995","MICRONESIA"})
	Aadd(aSisComex,{"5010","MONTSERRAT,ILHAS"})
	Aadd(aSisComex,{"5053","MOCAMBIQUE"})
	Aadd(aSisComex,{"5070","NAMIBIA"})
	Aadd(aSisComex,{"5088","NAURU"})
	Aadd(aSisComex,{"5118","CHRISTMAS,ILHA (NAVIDAD)"})
	Aadd(aSisComex,{"5177","NEPAL"})
	Aadd(aSisComex,{"5215","NICARAGUA"})
	Aadd(aSisComex,{"5258","NIGER"})
	Aadd(aSisComex,{"5282","NIGERIA"})
	Aadd(aSisComex,{"5312","NIUE,ILHA"})
	Aadd(aSisComex,{"5355","NORFOLK,ILHA"})
	Aadd(aSisComex,{"5380","NORUEGA"})
	Aadd(aSisComex,{"5428","NOVA CALEDONIA"})
	Aadd(aSisComex,{"5452","PAPUA NOVA GUINE"})
	Aadd(aSisComex,{"5487","NOVA ZELANDIA"})
	Aadd(aSisComex,{"5517","VANUATU"})
	Aadd(aSisComex,{"5568","OMA"})
	Aadd(aSisComex,{"5665","PACIFICO,ILHAS DO (POSSESSAO DOS EUA)"})
	Aadd(aSisComex,{"5738","PAISES BAIXOS (HOLANDA)"})
	Aadd(aSisComex,{"5754","PALAU"})
	Aadd(aSisComex,{"5762","PAQUISTAO"})
	Aadd(aSisComex,{"5800","PANAMA"})
	Aadd(aSisComex,{"5860","PARAGUAI"})
	Aadd(aSisComex,{"5894","PERU"})
	Aadd(aSisComex,{"5932","PITCAIRN,ILHA"})
	Aadd(aSisComex,{"5991","POLINESIA FRANCESA"})
	Aadd(aSisComex,{"6033","POLONIA, REPUBLICA DA"})
	Aadd(aSisComex,{"6076","PORTUGAL"})
	Aadd(aSisComex,{"6114","PORTO RICO"})
	Aadd(aSisComex,{"6238","QUENIA"})
	Aadd(aSisComex,{"6254","QUIRGUIZ, REPUBLICA"})
	Aadd(aSisComex,{"6289","REINO UNIDO"})
	Aadd(aSisComex,{"6408","REPUBLICA CENTRO-AFRICANA"})
	Aadd(aSisComex,{"6475","REPUBLICA DOMINICANA"})
	Aadd(aSisComex,{"6602","REUNIAO, ILHA"})
	Aadd(aSisComex,{"6653","ZIMBABUE"})
	Aadd(aSisComex,{"6700","ROMENIA"})
	Aadd(aSisComex,{"6750","RUANDA"})
	Aadd(aSisComex,{"6769","RUSSIA, FEDERACAO DA"})
	Aadd(aSisComex,{"6777","SALOMAO, ILHAS"})
	Aadd(aSisComex,{"6858","SAARA OCIDENTAL"})
	Aadd(aSisComex,{"6874","EL SALVADOR"})
	Aadd(aSisComex,{"6904","SAMOA"})
	Aadd(aSisComex,{"6912","SAMOA AMERICANA"})
	Aadd(aSisComex,{"6955","SAO CRISTOVAO E NEVES,ILHAS"})
	Aadd(aSisComex,{"6971","SAN MARINO"})
	Aadd(aSisComex,{"7005","SAO PEDRO E MIQUELON"})
	Aadd(aSisComex,{"7056","SAO VICENTE E GRANADINAS"})
	Aadd(aSisComex,{"7102","SANTA HELENA"})
	Aadd(aSisComex,{"7153","SANTA LUCIA"})
	Aadd(aSisComex,{"7200","SAO TOME E PRINCIPE, ILHAS"})
	Aadd(aSisComex,{"7285","SENEGAL"})
	Aadd(aSisComex,{"7315","SEYCHELLES"})
	Aadd(aSisComex,{"7358","SERRA LEOA"})
	Aadd(aSisComex,{"7370","SERVIA"})
	Aadd(aSisComex,{"7412","CINGAPURA"})
	Aadd(aSisComex,{"7447","SIRIA, REPUBLICA ARABE DA"})
	Aadd(aSisComex,{"7480","SOMALIA"})
	Aadd(aSisComex,{"7501","SRI LANKA"})
	Aadd(aSisComex,{"7544","SUAZILANDIA"})
	Aadd(aSisComex,{"7560","AFRICA DO SUL"})
	Aadd(aSisComex,{"7595","SUDAO"})
	Aadd(aSisComex,{"7641","SUECIA"})
	Aadd(aSisComex,{"7676","SUICA"})
	Aadd(aSisComex,{"7706","SURINAME"})
	Aadd(aSisComex,{"7722","TADJIQUISTAO, REPUBLICA DO"})
	Aadd(aSisComex,{"7765","TAILANDIA"})
	Aadd(aSisComex,{"7803","TANZANIA, REP.UNIDA DA"})
	Aadd(aSisComex,{"7820","TERRITORIO BRIT.OC.INDICO"})
	Aadd(aSisComex,{"7838","DJIBUTI"})
	Aadd(aSisComex,{"7889","CHADE"})
	Aadd(aSisComex,{"7919","TCHECA, REPUBLICA"})
	Aadd(aSisComex,{"7951","TIMOR LESTE"})
	Aadd(aSisComex,{"8001","TOGO"})
	Aadd(aSisComex,{"8052","TOQUELAU,ILHAS"})
	Aadd(aSisComex,{"8109","TONGA"})
	Aadd(aSisComex,{"8150","TRINIDAD E TOBAGO"})
	Aadd(aSisComex,{"8206","TUNISIA"})
	Aadd(aSisComex,{"8230","TURCAS E CAICOS,ILHAS"})
	Aadd(aSisComex,{"8249","TURCOMENISTAO, REPUBLICA DO"})
	Aadd(aSisComex,{"8273","TURQUIA"})
	Aadd(aSisComex,{"8281","TUVALU"})
	Aadd(aSisComex,{"8311","UCRANIA"})
	Aadd(aSisComex,{"8338","UGANDA"})
	Aadd(aSisComex,{"8451","URUGUAI"})
	Aadd(aSisComex,{"8478","UZBEQUISTAO, REPUBLICA DO"})
	Aadd(aSisComex,{"8486","VATICANO, EST.DA CIDADE DO"})
	Aadd(aSisComex,{"8508","VENEZUELA"})
	Aadd(aSisComex,{"8583","VIETNA"})
	Aadd(aSisComex,{"8630","VIRGENS,ILHAS (BRITANICAS)"})
	Aadd(aSisComex,{"8664","VIRGENS,ILHAS (E.U.A.)"})
	Aadd(aSisComex,{"8702","FIJI"})
	Aadd(aSisComex,{"8737","WAKE, ILHA"})
	Aadd(aSisComex,{"8885","CONGO, REPUBLICA DEMOCRATICA DO"})
	Aadd(aSisComex,{"8907","ZAMBIA "})
ElseIf cTipTab=="D"
	Aadd(aSisComex,{"01","AWB"})
	Aadd(aSisComex,{"02","MAWB"})
	Aadd(aSisComex,{"03","HAWB"})
	Aadd(aSisComex,{"04","COMAT"})
	Aadd(aSisComex,{"06","R. EXPRESSAS"})
	Aadd(aSisComex,{"07","ETIQ. REXPRESSAS"})
	Aadd(aSisComex,{"08","HR. EXPRESSAS"})
	Aadd(aSisComex,{"09","AV7"})
	Aadd(aSisComex,{"10","BL"})
	Aadd(aSisComex,{"11","MBL"})
	Aadd(aSisComex,{"12","HBL"})
	Aadd(aSisComex,{"13","CRT"})
	Aadd(aSisComex,{"14","DSIC"})
	Aadd(aSisComex,{"16","COMAT BL"})
	Aadd(aSisComex,{"17","RWB"})
	Aadd(aSisComex,{"18","HRWB"})
	Aadd(aSisComex,{"19","TIF/DTA"})
	Aadd(aSisComex,{"20","CP2"})
	Aadd(aSisComex,{"91","NбO IATA"})
	Aadd(aSisComex,{"92","MNAO IATA"})
	Aadd(aSisComex,{"93","HNAO IATA"})
	Aadd(aSisComex,{"99","OUTROS"})
Endif             
Return aSisComex
