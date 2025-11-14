#INCLUDE "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ-ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GH134726  ³ Autor ³ MICROSIGA             ³ Data ³ 25/09/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao Principal                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GH134726()

cArqEmp 					:= "SigaMat.Emp"
__cInterNet 	:= Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd
Private nModulo 	:= 51 // modulo SIGAHSP

Set Dele On

lEmpenho				:= .F.
lAtuMnu					:= .F.

Processa({|| ProcATU()},"Processando [GH134726]","Aguarde , processando preparação dos arquivos")

Return()


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcATU   ³ Autor ³                       ³ Data ³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Baseado na funcao criada por Eduardo Riera em 01/02/2002   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ProcATU()
Local cTexto    	:= ""
Local cFile     	:= ""
Local cMask     	:= "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local aRecnoSM0 	:= {}
Local lOpen     	:= .F.

ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
If (lOpen := IIF(Alias() <> "SM0", MyOpenSm0Ex(), .T. ))

	dbSelectArea("SM0")
	dbGotop()
	While !Eof()
  If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	

	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2)
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
 		nModulo := 51 // modulo SIGAHSP
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)

			ProcRegua(8)

			Begin Transaction

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Arquivos...")
	 	/*	cTexto += GeraSX2() */
		
			cRespGerX2 := HS_GERX2UN(@aArqUpd, { { "G05", "G05_FILIAL+G05_CODIGO" }, ;
                       																		{ "G07", "G07_FILIAL+G07_CODIGO" }, ;
                      																		 { "G08", "G08_FILIAL+G08_CODIGO" }, ;
                      																		 { "G12", "G12_FILIAL+G12_CODIGO" }, ;
                       																		{ "G15", "G15_FILIAL+G15_CODIGO" }, ;
                     																		  { "G16", "G16_FILIAL+G16_CODIGO" }, ;
                      																		 { "G17", "G17_FILIAL+G17_CODIGO" }, ;
                     																		  { "G18", "G18_FILIAL+G18_CODIGO" }, ;
                      																		 { "G20", "G20_FILIAL+G20_CODIGO" }, ;
                       																		{ "G24", "G24_FILIAL+G24_CODIGO" }, ;
                       																		{ "GA0", "GA0_FILIAL+GA0_CODFAR" }, ;
                       																		{ "GA1", "GA1_FILIAL+GA1_CODPCT" }, ;
                       																		{ "GA2", "GA2_FILIAL+GA2_CODPCT+GA2_CODCPC+GA2_ORIPAC" }, ;
                      																		 { "GA3", "GA3_FILIAL+GA3_TABPRO+GA3_CODPAN" }, ;
                      																		 { "GA4", "GA4_FILIAL+GA4_CODPLA+GA4_CDITEM" }, ;
                       																		{ "GA5", "GA5_FILIAL+GA5_CODPLA+GA5_CDITEM" }, ;
                      																		 { "GA6", "GA6_FILIAL+GA6_CODPLA+GA6_CDITEM" }, ;
                      																		 { "GA7", "GA7_FILIAL+GA7_CODPRO" }, ;  
                      																		 { "GA8", "GA8_FILIAL+GA8_CODPRO+GA8_TABPRO+DTOS(GA8_DATVIG)" }, ;
                       																		{ "GAA", "GAA_FILIAL+GAA_CODTXD" }, ;
                     																		  { "GAC", "GAC_FILIAL+GAC_CODPLA+GAC_CDITEM" }, ;
                      																		 { "GAE", "GAE_FILIAL+GAE_CODEMP" }, ;
                      																		 { "GAF", "GAF_FILIAL+GAF_CODKIT" }, ;
                     																		  { "GAG", "GAG_FILIAL+GAG_CODKIT+GAG_ITEMBR" }, ;
                      																		 { "GAI", "GAI_FILIAL+GAI_SOLICI" }, ;
                       																		{ "GAJ", "GAJ_FILIAL+GAJ_SOLICI+GAJ_ITESOL" }, ;
                    																		   { "GAM", "GAM_FILIAL+GAM_CEP" }, ;
                     																		  { "GAN", "GAN_FILIAL+GAN_GRUFAR" }, ;
                       																		{ "GAP", "GAP_FILIAL+GAP_CODBAR" }, ;
                      																		 { "GAQ", "GAQ_FILIAL+GAQ_GRUPRO" }, ;
                     																		  { "GAS", "GAS_FILIAL+GAS_CODIGO" }, ;
                    																		   { "GAT", "GAT_FILIAL+GAT_NUMLOT" }, ;
                       																		{ "GAU", "GAU_FILIAL+GAU_TABPRO+GAU_SEQINC" }, ;
                     																		  { "GAV", "GAV_FILIAL+GAV_CODLOC+GAV_QUARTO+GAV_LEITO" }, ;
                       																		{ "GAW", "GAW_FILIAL+GAW_CODGDE" }, ;
                     																		  { "GAY", "GAY_FILIAL+GAY_CODSEQ" }, ;
                      																		 { "GAZ", "GAZ_FILIAL+GAZ_CODPRE" }, ;
                     																		  { "GB1", "GB1_FILIAL+GB1_REGATE+GB1_CODLOC+GB1_QUARTO+GB1_LEITO+DTOS(GB1_DATAE)+GB1_HORAE" }, ;
                      																		 { "GB2", "GB2_FILIAL+GB2_REGATE+GB2_TPNASC" }, ;
                       																		{ "GB3", "GB3_FILIAL+GB3_NRPROT" }, ;
                      																		 { "GB5", "GB5_FILIAL+GB5_REGATE+GB5_CODTXD" }, ;
                 																		      { "GB8", "GB8_FILIAL+GB8_CODKIT" }, ;
                     																		  { "GBD", "GBD_FILIAL+GBD_NUMDEV" }, ;
                       																		{ "GBE", "GBE_FILIAL+GBE_NUMDEV+GBE_ITEDEV" }, ;
                      																		 { "GBI", "GBI_FILIAL+GBI_PRODUT" }, ;
                      																		 { "GBJ", "GBJ_FILIAL+GBJ_CRM" }, ;
                     																		  { "GBX", "GBX_FILIAL+GBX_CODLAU" }, ;
                       																		{ "GBY", "GBY_FILIAL+GBY_SOLICI" }, ;
                      																		 { "GC1", "GC1_FILIAL+GC1_CODPLA+GC1_ITEPLA" }, ;
                      																		 { "GC6", "GC6_FILIAL+GC6_CODPLA+GC6_ITEPLA" }, ;
                     																		  { "GC7", "GC7_FILIAL+GC7_CODETI" }, ;
                     																			 { "GCA", "GCA_FILIAL+GCA_CODTAB" }, ;
                     																		  { "GCB", "GCB_FILIAL+GCB_CODTAB+GCB_PRODUT+DTOS(GCB_DATVIG)" }, ;
                     																		  { "GCG", "GCG_FILIAL+GCG_GRPPER+GCG_ITEM" }, ;
																		                       { "GCH", "GCH_FILIAL+GCH_CODPER" }, ;
                  																		     { "GCI", "GCI_FILIAL+GCI_GRPPRE+GCI_ITEM" }, ;
																		                       { "GCJ", "GCJ_FILIAL+GCJ_GRPPRE" }, ;
                  																		     { "GCK", "GCK_FILIAL+GCK_CODPRE" }, ;
                       																		{ "GCN", "GCN_FILIAL+GCN_TABPRO+GCN_DIASEM+GCN_HINURG+GCN_HFIURG" }, ;
																		                       { "GCO", "GCO_FILIAL+GCO_GRPPER" }, ;
                  																		     { "GCP", "GCP_FILIAL+GCP_SOLICI+GCP_CDQUES+GCP_GRPPER+GCP_CODPER" }, ;
																		                       { "GCQ", "GCQ_FILIAL+GCQ_CODIGO" }, ;
                  																		     { "GCR", "GCR_FILIAL+GCR_CODPLA+GCR_ITEM" }, ;
																		                       { "GCS", "GCS_FILIAL+GCS_CODLOC" }, ;
                  																		     { "GCT", "GCT_FILIAL+GCT_CODUNC" }, ;
																		                       { "GCV", "GCV_FILIAL+GCV_CODTPG+GCV_CODPLA" }, ;
                  																		     { "GCW", "GCW_FILIAL+GCW_CODCLI" }, ;
																		                       { "GCX", "GCX_FILIAL+GCX_CODTPG+GCX_CODPRO" }, ;
                  																		     { "GD0", "GD0_FILIAL+GD0_ORIPAC" }, ;
																		                       { "GD1", "GD1_FILIAL+GD1_CARATE" }, ;
                  																			    { "GD2", "GD2_FILIAL+GD2_CODTAB" }, ;
																		                       { "GD3", "GD3_FILIAL+GD3_CODTAB+GD3_CODTXD+DTOS(GD3_DATVIG)" }, ;
                  																		     { "GD4", "GD4_FILIAL+GD4_REGGER+GD4_CODPLA" }, ;
                    																		   { "GD8", "GD8_FILIAL+GD8_CODPLA+GD8_ITEPLA" }, ;
																		                       { "GD9", "GD9_FILIAL+GD9_CODPLA+GD9_ITEPLA" }, ;
                  																		     { "GDA", "GDA_FILIAL+GDA_CODPLA+GDA_ITEPLA" }, ;
																		                       { "GDB", "GDB_FILIAL+GDB_CHAVE" }, ;
                  																		     { "GDC", "GDC_FILIAL+GDC_CODPLA+GDC_MODELO" }, ;
																		                       { "GDD", "GDD_FILIAL+GDD_CODPLA+GDD_MODELO+GDD_CODTXD" }, ;
                  																		     { "GDF", "GDF_FILIAL+GDF_CODPLA+GDF_ITEPLA" }, ;
																		                       { "GDG", "GDG_FILIAL+GDG_CODPLA+GDG_CDITEM" }, ;
                  																		     { "GDH", "GDH_FILIAL+GDH_CODVIR" }, ;
																		                       { "GDI", "GDI_FILIAL+GDI_CODIGO" }, ;
                  																		     { "GDJ", "GDJ_FILIAL+GDJ_CODSEQ+GDJ_ITEVIG" }, ;
																		                       { "GDK", "GDK_FILIAL+GDK_CODEXA" }, ;
                  																		     { "GDL", "GDL_FILIAL+GDL_CODIGO" }, ;
																		                       { "GDM", "GDM_FILIAL+GDM_CODIGO" }, ;
                  																		     { "GDN", "GDN_FILIAL+GDN_CODLOC+GDN_CODFIC" }, ;
																		                       { "GDQ", "GDQ_FILIAL+GDQ_NUMGAR" }, ;
                  																		     { "GDS", "GDS_FILIAL+GDS_CODLOC+GDS_QUARTO+GDS_LEITO+DTOS(GDS_DATA)+GDS_HORA+GDS_TIPO" }, ;
																		                       { "GDW", "GDW_FILIAL+GDW_CODTER" }, ;
                  																		     { "GDV", "GDV_FILIAL+GDV_TIPCRE+GDV_CODPRE+GDV_PRIORI+GDV_CARATE+GDV_CODATO+GDV_CODPRO+GDV_CODGPA+GDV_CODESP+GDV_CODLOC+GDV_CODCRM+GDV_CODPLA+GDV_CODCON" }, ;
                  																		     { "GDX", "GDX_FILIAL+GDX_NREXTM" }, ;
																		                       { "GDY", "GDY_FILIAL+GDY_REGATE+GDY_CODDIE" }, ;
                  																		     { "GDZ", "GDZ_FILIAL+GDZ_REGATE+GDZ_CODCRM+GDZ_CODATO" }, ;
																			                      { "GE0", "GE0_FILIAL+GE0_NUMEXT" }, ;
                   																		    { "GE2", "GE2_FILIAL+GE2_SEQDES" }, ;
																		                       { "GE3", "GE3_FILIAL+GE3_SEQDES" }, ;
                  																		     { "GE4", "GE4_FILIAL+GE4_CODVIA" }, ;     
																		                       { "GE8", "GE8_FILIAL+GE8_SEQDES" }, ;
                  																		     { "GE9", "GE9_FILIAL+GE9_CODAGE+GE9_ITEM" }, ;
																		                       { "GEA", "GEA_FILIAL+GEA_CODAGE+GEA_ITEM" }, ;
                  																		     { "GEB", "GEB_FILIAL+GEB_CODAGE+GEB_ITEM" }, ;
																		                       { "GEC", "GEC_FILIAL+GEC_TIPO" }, ;
                  																		     { "GED", "GED_FILIAL+GED_CODIGO" }, ;
																				                     { "GEE", "GEE_FILIAL+GEE_CODCON+GEE_ITEM" }, ;
                    																		   { "GEF", "GEF_FILIAL+GEF_CODPRE+GEF_NUMSEQ" }, ;
																		                       { "GEG", "GEG_FILIAL+GEG_CODPRE+GEG_CODLOC+GEG_ANOMES" }, ;
                  																		     { "GEH", "GEH_FILIAL+GEH_SEQGEH" }, ;
																		                       { "GEI", "GEI_FILIAL+GEI_SEQGEI" }, ;
                  																		     { "GEJ", "GEJ_FILIAL+GEJ_SEQGEJ" }, ;
																			                      { "GEK", "GEK_FILIAL+GEK_CODIGO" }, ;
                   																		    { "GEL", "GEL_FILIAL+GEL_CODGEK+GEL_CODIGO" }, ;
																		                       { "GEM", "GEM_FILIAL+GEM_CODIGO" }, ;
                  																		     { "GEN", "GEN_FILIAL+GEN_CODIGO" }, ;
																		                       { "GEO", "GEO_FILIAL+GEO_SEQGEO" }, ;
                  																		     { "GEP", "GEP_FILIAL+GEP_SEQGEP" }, ;
																		                       { "GEQ", "GEQ_FILIAL+GEQ_SEQGEQ" }, ;
                  																		     { "GER", "GER_FILIAL+GER_CODGRP+GER_ITEGRP" }, ;
																			                      { "GES", "GES_FILIAL+GES_CODIGO" }, ;
                   																		    { "GET", "GET_FILIAL+GET_CODAGE+GET_ITEAGE" }, ;
																		                       { "GEU", "GEU_FILIAL+GEU_CODPRE+GEU_NUMSEQ" }, ;
                  																		     { "GEV", "GEV_FILIAL+GEV_CODIGO" }, ;
																		                       { "GEW", "GEW_FILIAL+GEW_CODIGO" }, ;
                  																		     { "GEX", "GEX_FILIAL+GEX_CODPRE+GEX_CODLOC+GEX_DATREF" }, ;
																		                       { "GEY", "GEY_FILIAL+GEY_CODPEN" }, ;
                  																		     { "GEZ", "GEZ_FILIAL+GEZ_NRSEQG+GEZ_CODPEN" }, ;
																		                       { "GF0", "GF0_FILIAL+GF0_NUMREC" }, ;
																		                       { "GF1", "GF1_FILIAL+GF1_SEQFON" }, ;
                  																		     { "GF2", "GF2_FILIAL+GF2_CODENC" }, ;
																		                       { "GF3", "GF3_FILIAL+GF3_CODIGO" }, ;
                  																			    { "GF4", "GF4_FILIAL+GF4_TPALTA" }, ;
																		                       { "GF5", "GF5_FILIAL+GF5_SEQDES" }, ;
                  																		     { "GF6", "GF6_FILIAL+GF6_SEQDES" }, ;
																					                    { "GF7", "GF7_FILIAL+GF7_SEQDES" }, ;
                     																		  { "GF8", "GF8_FILIAL+GF8_CODLOC+GF8_QUARTO+GF8_LEITO+GF8_DATINI+GF8_HORINI+GF8_DATFIN+GF8_HORFIN" }, ;
																		                       { "GF9", "GF9_FILIAL+GF9_CODGRP" }, ;
                  																		     { "GFA", "GFA_FILIAL+GFA_CODPRO+GFA_ITEPRO" }, ;
																		                       { "GFB", "GFB_FILIAL+GFB_CODPRO+GFB_SEQFON" }, ;
                  																		     { "GFC", "GFC_FILIAL+GFC_CODKIT+GFC_CODLOC+GFC_CCOKIT" }, ;
																		                       { "GFD", "GFD_FILIAL+GFD_SEQRES" }, ;
                  																		     { "GFE", "GFE_FILIAL+GFE_CODCRM+GFE_SEQCRM" }, ;
																			                      { "GFF", "GFF_FILIAL+GFF_CODHOS" }, ;
                   																		    { "GFG", "GFG_FILIAL+GFG_SEQEMP" }, ;
																		                       { "GFH", "GFH_FILIAL+GFH_SEQEMP+GFH_ITEEMP" }, ;
                  																			    { "GFI", "GFI_FILIAL+GFI_SEQEMP+GFI_SEQMOV" }, ;
																		                       { "GFJ", "GFJ_FILIAL+GFJ_CODIMP" }, ;
                  																		     { "GFK", "GFK_FILIAL+GFK_CDANAM+GFK_CDQUES+GFK_GRPPER+GFK_CODPER" }, ;
																		                       { "GFL", "GFL_FILIAL+GFL_CODREG" }, ;
                  																		     { "GFM", "GFM_FILIAL+GFM_CODREG+GFM_ITEQUA" }, ;
																		                       { "GFN", "GFN_FILIAL+GFN_CODIGO" }, ;
																		                       { "GFO", "GFO_FILIAL+GFO_CODTIP+GFO_CODLIS" }, ;
                  																		     { "GFP", "GFP_FILIAL+GFP_CODCRM+GFP_ITEESP" }, ;
																		                       { "GFQ", "GFQ_FILIAL+GFQ_CODEMP+GFQ_CODPLA" }, ;
                  																		     { "GFR", "GFR_FILIAL+GFR_CDESPE" }, ;
																		                       { "GFS", "GFS_FILIAL+GFS_CDQUES" }, ;
                  																		     { "GFT", "GFT_FILIAL+GFT_CDQUES+GFT_SQGRQU" }, ;
																		                       { "GFU", "GFU_FILIAL+GFU_CDANAM" }, ;
                  																		     { "GFV", "GFV_FILIAL+GFV_CODPLA+GFV_ITEPLA" }, ;
																		                       { "GFX", "GFX_FILIAL+GFX_CDFORA" }, ;
                  																		     { "GFY", "GFY_FILIAL+GFY_CDMINF" }, ;
																		                       { "GFZ", "GFZ_FILIAL+GFZ_CDFRQA" }, ;
                  																		     { "GG0", "GG0_FILIAL+GG0_CODGRU" }, ;
																		                       { "GG1", "GG1_FILIAL+GG1_CODGRU+GG1_ITEM" }, ;
                  																				   { "GG2", "GG2_FILIAL+GG2_CODPAR" }, ;
																		                       { "GG3", "GG3_FILIAL+GG3_CODPAR+GG3_ITEM" }, ;
                  																		     { "GG4", "GG4_FILIAL+GG4_CODPAR+GG4_ITEM" }, ;
																		                       { "GG8", "GG8_FILIAL+GG8_CODPAR+GG8_ITEM" }, ;
                  																		     { "GG9", "GG9_FILIAL+GG9_CDJGLO" }, ;
																			                      { "GGA", "GGA_FILIAL+GGA_CDMEDI+GGA_CDITEM" }, ;
                   																			   { "GGB", "GGB_FILIAL+GGB_CDMEDI+GGB_CDITEM" }, ;
																		                       { "GGC", "GGC_FILIAL+GGC_CDITMP" }, ;
                  																			    { "GGD", "GGD_FILIAL+GGD_CDMEDI+GGD_CDITEM" }, ;
																		                       { "GGE", "GGE_FILIAL+GGE_CDTIPD" }, ;                            
                  																		     { "GGG", "GGG_FILIAL+GGG_CDTIPA" }, ;
																		                       { "GGH", "GGH_FILIAL+GGH_CODPRO+GGH_CDITEM" }, ;
                  																		     { "GGI", "GGI_FILIAL+GGI_CDITMP" }, ;
																		                       { "GGJ", "GGJ_FILIAL+GGJ_CDMODC" }, ;
                  																		     { "GGK", "GGK_FILIAL+GGK_CODPLA+GGK_ITEMTO" }, ;
																		                       { "GGL", "GGL_FILIAL+GGL_CDMODC+GGL_CDITEM" }, ;
                  																		     { "GGM", "GGM_FILIAL+GGM_CDMODC+GGM_CDITEM" }, ;
																		                       { "GGN", "GGN_FILIAL+GGN_CDINAP" }, ;
                  																		     { "GGO", "GGO_FILIAL+GGO_CDCOLE" }, ;
																		                       { "GGP", "GGP_FILIAL+GGP_CDAMOT" }, ;
                  																		     { "GGQ", "GGQ_FILIAL+GGQ_CDPROT" }, ;
																		                       { "GGR", "GGR_FILIAL+GGR_CODPRO+GGR_CDITEM" }, ;
                  																		     { "GGS", "GGS_FILIAL+GGS_CDMOTI" }, ;
																				                     { "GGT", "GGT_FILIAL+GGT_CDFORE" }, ;
                    																		   { "GGU", "GGU_FILIAL+GGU_CODPRO+GGU_SEQMOD" }, ;
																		                       { "GGV", "GGV_FILIAL+GGV_REGATE+GGV_CDCOLE+GGV_CDITEM" }, ;
                  																		     { "GGX", "GGX_FILIAL+GGX_CDTIPD+GGX_CDITEM" }, ;
																		                       { "GGZ", "GGZ_FILIAL+GGZ_CODLOG" }, ;
                  																		     { "GH1", "GH1_FILIAL+GH1_CDAPRO" }, ;
																		                       { "GH2", "GH2_FILIAL+GH2_CDCBOR" }, ;
                  																		     { "GH3", "GH3_FILIAL+GH3_CDGATE" }, ;
																		                       { "GH4", "GH4_FILIAL+GH4_CDTATE" }, ;
                  																		     { "GH5", "GH5_FILIAL+GH5_CDTHIE" }, ;
																		                       { "GH6", "GH6_FILIAL+GH6_CDTPRE" }, ;
                  																		     { "GH7", "GH7_FILIAL+GH7_CMCPAC" }, ;
																		                       { "GH8", "GH8_FILIAL+GH8_CMCAIH" }, ;
                  																		     { "GH9", "GH9_FILIAL+GH9_CDTAIH" }, ;
																		                       { "GHA", "GHA_FILIAL+GHA_CDFETA" }, ;
                  																		     { "GHB", "GHB_FILIAL+GHB_CDCCNA" }, ;
																		                       { "GHC", "GHC_FILIAL+GHC_CDFETA+GHC_CODPRO" }, ;
                  																		     { "GHD", "GHD_FILIAL+GHD_CODPRO+GHD_CDAPRO" }, ;
																		                       { "GHF", "GHF_FILIAL+GHF_CODPRO+GHF_CDGATE" }, ;
                  																			    { "GHG", "GHG_FILIAL+GHG_CODPRO+GHG_CDTATE" }, ;
																		                       { "GHH", "GHH_FILIAL+GHH_CODPRO+GHH_CODCID" }, ;
                  																			    { "GHI", "GHI_FILIAL+GHI_SEQKIT" }, ;
																		                       { "GHJ", "GHJ_FILIAL+GHJ_SEQKIT+GHJ_CCOKIT+GHJ_ALMORI" }, ;
                  																			    { "GHK", "GHK_FILIAL+GHK_CODINT" }, ;
																		                       { "GHL", "GHL_FILIAL+GHL_REGATE" }, ;
                  																		     { "GHM", "GHM_FILIAL+GHM_CDINTE" }, ;
																		                       { "GHN", "GHN_FILIAL+GHN_CODFUN" }, ;
                  																		     { "GHO", "GHO_FILIAL+GHO_CODFUN+GHO_ITEM" }, ;
																		                       { "GHP", "GHP_FILIAL+GHP_CDQUES+GHP_ITEM" }, ;
                  																		     { "GHS", "GHS_FILIAL+GHS_MOTIVO" }, ;
																		                       { "GHT", "GHT_FILIAL+GHT_SEQPRE" }, ;
                  																		     { "GHU", "GHU_FILIAL+GHU_SEQPRE+GHU_ITEMBR" }, ;
																		                       { "GHV", "GHV_FILIAL+GHV_REGATE+GHV_SEQPRE" }, ;
                  																		     { "GHX", "GHX_FILIAL+GHX_REGATE+GHX_SEQPRE+GHX_ITEMBR" }, ;
																		                       { "GHY", "GHY_FILIAL+GHY_CODSEQ" }, ;
                  																		     { "GHZ", "GHZ_FILIAL+GHZ_CODCON+GHZ_PRIORI+GHZ_CODPLA+GHZ_CODLOC+GHZ_CODTPG" }, ;
																		                       { "GM0", "GM0_FILIAL+GM0_CODLOC+GM0_CODPLA" }, ;
                  																		     { "GM1", "GM1_FILIAL+GM1_CODLOC+GM1_CODUSU" }, ;
																		                       { "GM2", "GM2_FILIAL+GM2_CODLOC+GM2_CODPRO" }, ;
                  																		     { "GM3", "GM3_FILIAL+GM3_CODDIS+GM3_CODPRO" }, ;
																		                       { "GM4", "GM4_FILIAL+GM4_CODDIS+GM4_CODPLA" }, ;
                  																			    { "GM5", "GM5_FILIAL+GM5_CODDIS+GM5_DIASEM" }, ;
																		                       { "GM6", "GM6_FILIAL+GM6_CODDIS" }, ;
                  																		     { "GM7", "GM7_FILIAL+GM7_CODCAN" }, ;
																		                       { "GM8", "GM8_FILIAL+GM8_CODAGE" }, ;
                  																			    { "GM9", "GM9_FILIAL+GM9_SEQREG" }, ;
																		                       { "GMA", "GMA_FILIAL+GMA_SEQREG" }, ;
                  																		     { "GMB", "GMB_FILIAL+GMB_CODLOC+GMB_CODTXD" }, ;
																		                       { "GMC", "GMC_FILIAL+GMC_CODATO" }, ;
                  																		     { "GMD", "GMD_FILIAL+GMD_CODDIS" }, ;
																		                       { "GME", "GME_FILIAL+GME_CODEQP" }, ;
                  																		     { "GMG", "GMG_FILIAL+GMG_CODDIS+GMG_DIASEM" }, ;
																		                       { "GMH", "GMH_FILIAL+GMH_CODDIS+GMH_CODPLA" }, ;
                  																		     { "GMI", "GMI_FILIAL+GMI_CODDIS+GMI_CODPRO" }, ;
																		                       { "GMJ", "GMJ_FILIAL+GMJ_CODAGE" }, ;
                  																		     { "GMK", "GMK_FILIAL+GMK_CODDIS+GMK_DIASEM" }, ;
																		                       { "GML", "GML_FILIAL+GML_SEQREG" }, ;
                  																		     { "GMM", "GMM_FILIAL+GMM_SEQREG" }, ;
																		                       { "GMN", "GMN_FILIAL+GMN_CODLOC+GMN_DIASEM" }, ;
                  																		     { "GMR", "GMR_FILIAL+GMR_CODAGE+GMR_ITEM" }, ;
																		                       { "GMS", "GMS_FILIAL+GMS_CDGSUS" }, ;
                  																		     { "GMT", "GMT_FILIAL+GMT_TABELA+GMT_ORDEM" }, ;
																		                       { "GMV", "GMV_FILIAL+GMV_CODSUS" }, ;
                  																		     { "GMX", "GMX_FILIAL+GMX_CODCON+GMX_CODSEQ" }, ;
																		                       { "GMZ", "GMZ_FILIAL+GMZ_CODCON+GMZ_CODSEQ+GMZ_INTERV" }, ;
                  																				   { "GN0", "GN0_FILIAL+GN0_CODLOG" }, ;
																		                       { "GN1", "GN1_FILIAL+GN1_CODCBO" }, ;
                  																		     { "GN3", "GN3_FILIAL+GN3_NRSEQP" }, ;
																		                       { "GN4", "GN4_FILIAL+GN4_NRSEQP+GN4_NRSEQE" }, ;    
																		                       { "GN6", "GN6_FILIAL+GN6_CODSEQ" }, ;  
																		                       { "GN7", "GN7_FILIAL+GN7_CODSEQ+GN7_ITEVIG"}, ;
																		                       { "GN8", "GN8_FILIAL+GN8_TIPCRE+GN8_CODPRE+GN8_PRIORI+GN8_CARATE+GN8_CODPRO+GN8_CODGPA+GN8_CODLOC+GN8_CODCRM+GN8_CODPLA+GN8_CODCON"}, ;
                           														{ "GN9", "GN9_FILIAL+GN9_CODSEQ"}, ;
                           														{ "GNA", "GNA_FILIAL+GNA_CODSEQ+GNA_ITEVIG"}, ;
                           														{ "GNB", "GNB_FILIAL+GNB_TIPCRE+GNB_CODPRE+GNB_PRIORI+GNB_CARATE+GNB_CODPRO+GNB_CODGPA+GNB_CODLOC+GNB_CODCRM+GNB_CODPLA+GNB_CODCON"}, ;     
                  																		     { "GO0", "GO0_FILIAL+GO0_NUMORC" }, ;
																			                      { "GO1", "GO1_FILIAL+GO1_NUMORC+GO1_ITEM" }, ;
                   																		    { "GO5", "GO5_FILIAL+GO5_NUMORC+GO5_ITEM" }, ;
																		                       { "GO6", "GO6_FILIAL+GO6_NUMORC+GO6_ITEM" }, ;
                  																		     { "GO7", "GO7_FILIAL+GO7_NUMORC+GO7_ITEM" }, ;
																		                       { "GP0", "GP0_FILIAL+GP0_CODPRO+GP0_CODCON" }, ;
                  																		     { "GP1", "GP1_FILIAL+GP1_CODPRO+GP1_CODCON+GP1_SEQPRO" }, ;
             																		          { "GP2", "GP2_FILIAL+GP2_CODPRO+GP2_CODCON+GP2_SEQGPP" }, ;
                    																		   { "GP3", "GP3_FILIAL+GP3_CODPRO+GP3_CODCON+GP3_SEQTXD" }, ;
                      																		 { "GP4", "GP4_FILIAL+GP4_CODPRO+GP4_CODCON+GP4_SEQCTD" }, ;
                    																		   { "GP5", "GP5_FILIAL+GP5_CODPRO+GP5_CODCON+GP5_SEQMED" }, ;
                    																		   { "GP6", "GP6_FILIAL+GP6_CODPRO+GP6_CODCON+GP6_SEQGRP" }, ;
                      																		 { "GP7", "GP7_FILIAL+GP7_CODPRO+GP7_CODCON+GP7_SEQMAT" }, ;
                   																		    { "GP8", "GP8_FILIAL+GP8_CODPRO+GP8_CODCON+GP8_SEQGRP" }, ;
               																		        { "GSA", "GSA_FILIAL+GSA_CODSOL" }, ;
                 																			     { "GSB", "GSB_FILIAL+GSB_REGGER+GSB_CODEND" }, ;
																		                       { "GSC", "GSC_FILIAL+GSC_CODMOT" }, ;
                  																		     { "GSD", "GSD_FILIAL+GSD_CODEND+GSD_TIPEND" }, ;
																		                       { "GSE", "GSE_FILIAL+GSE_CODNAO" }, ;
                  																		     { "GSF", "GSF_FILIAL+GSF_CODIGO" }, ;
																		                       { "GSG", "GSG_FILIAL+GSG_LOTE" }, ;
                 																		      { "GSH", "GSH_FILIAL+GSH_CODIGO" }, ;
                     																		  { "GSI", "GSI_FILIAL+GSI_SEQTRA" } })        	
				
			End Transaction
	
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
				dbSelectArea(aArqUpd[nx])
			Next nX		

			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit
		 EndIf
					
			If !Empty(cRespGerX2)
			 cTexto += cRespGerX2
		  If len(aArqUpd) > nX
		   cTexto += CHR(13)+CHR(10)
		  Endif
		 EndIf
		 
		
		Next nI
		
		If lOpen
			
			cTexto 				:= "Log da atualizacao " + CHR(13) + CHR(10) + cTexto  
		 
						
			__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
			
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH134726] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
				@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
				oMemo:bRClicked := {||AllwaysTrue()}
				oMemo:oFont:=oFont
				DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
				DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
	
		EndIf
		
	EndIf
		
EndIf 	

Return(Nil)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MyOpenSM0Ex()

Local lOpen := .F.
Local nLoop := 0

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. )
	If !Empty( Select( "SM0" ) )
		lOpen := .T.
		dbSetIndex("SIGAMAT.IND")
		Exit	
	EndIf
	Sleep( 500 )
Next nLoop

If !lOpen
	Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 )
EndIf

Return( lOpen )