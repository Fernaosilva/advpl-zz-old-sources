#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

#DEFINE CSSBOTAO	"QPushButton { color: #024670; "+;
"    border-image: url(rpo:fwstd_btn_nml.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"+;
"QPushButton:pressed {	color: #FFFFFF; "+;
"    border-image: url(rpo:fwstd_btn_prd.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"

//--------------------------------------------------------------------
/*/{Protheus.doc} UPDRHCH2
Função de update de dicionários para compatibilização
Função de processamento da gravação do SX3 - Campos
@author TOTVS Protheus
@since  16/12/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function UPDRHCH2( CTEXTO )

Local aEstrut   := {}
Local aSX3      := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cSeqAtu   := ""
Local cX3Campo  := ""
Local cX3Dado   := ""
Local nI        := 0
Local nJ        := 0
Local nPosArq   := 0
Local nPosCpo   := 0
Local nPosOrd   := 0
Local nPosSXG   := 0
Local nPosTam   := 0
Local nPosVld   := 0
Local nSeqAtu   := 0
Local lTodosSim := .F.
Local lTodosNao := .F.
Local nTamSeek  := Len( SX3->X3_CAMPO )
Local nBan		:= 0 // bandera que indica si el campo tuvo cambios
Local aCampos		:= {}	// contenedor de valores de tipos Numerico o Caracter obtenidos de la SX3
cTexto += "Ínicio da Atualização" + " SX3" + CRLF 

aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, { "X3_TITULO" , 0 }, ;
             { "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, ;
             { "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, ;
             { "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, ;
             { "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, ;
             { "X3_CONDSQL", 0 }, { "X3_CHKSQL" , 0 }, { "X3_IDXSRV" , 0 }, { "X3_ORTOGRA", 0 }, { "X3_TELA"   , 0 }, { "X3_POSLGT" , 0 }, { "X3_IDXFLD" , 0 }, ;
             { "X3_AGRUP"  , 0 }, { "X3_PYME"   , 0 } }

aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )

//
// --- ATENÇÃO ---
// Coloque .F. na 2a. posição de cada elemento do array, para os dados do SX3
// que não serão atualizados quando o campo já existir.
//


UPDRHCH3(@ASX3)
UPDRHCH4(@ASX3)
UPDRHCH5(@ASX3)
//
// Atualizando dicionário
//
nPosArq := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_GRPSXG"  } )
nPosVld := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_VALID"   } )

aSort( aSX3,,, { |x,y| x[nPosArq][1]+x[nPosOrd][1]+x[nPosCpo][1] < y[nPosArq][1]+y[nPosOrd][1]+y[nPosCpo][1] } )

oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 ) // 2 = orden X3_CAMPO
cAliasAtu := ""


// campos con cambios en diciconario 
aCampos := {'CC2_EST','CC2_DESCE','CC2_CODMUN','CC2_MUN',;
			'RC2_ORIGEM','RC2_DESC','RC2_DESOBS','RC2_RETURN','RC2_CODOBS','RC2_RECOMP','RC2_DESC2','RC2_DESC3',;
			'RC3_CODIGO','RC3_SEQFOR','RC3_FORM01','RC3_OPERA1','RC3_FORM02','RC3_RESULT','RC3_ORIGEM','RC3_DESCR','RC3_SEQPAI','RC3_TIPO',;
			'RC3_TPRESU','RC3_RESM','RC3_TPFM01','RC3_FOR01M','RC3_OPERA2','RC3_TPFM02','RC3_FOR02M','RC3_OPERA3',;
			'RCA_ALIAS','RCA_CAMPO','RCA_MNEMON','RCA_DESC','RCA_TIPO','RCA_ACUMUL','RCA_CONTEU',;
			'RCB_TAMAN','RCB_PADRAO','RCB_VERSAO','RCB_PESQ','RCB_VALID',;
			'RCC_CHAVE','RCE_PROVIN','RCE_CODIGO','RCE_DESCRI','RCE_ENDER','RCE_NUMER','RCE_COMPLE','RCE_UF','RCE_BAIRRO','RCE_CEP','RCE_MUNIC','RCE_DDD',;
			'RCE_FONE','RCE_FAX','RCE_EMAIL','RCE_HSATIV','RCE_GCOMIS','RCE_MESDIS','RCE_MESANT','RCE_MED01','RCE_MED02','RCE_MED03','RCE_MED04','RCE_NROSEM',;
			'RCE_DSR','RCE_INI1SM','RCE_FIM1SM','RCE_INI2SM','RCE_FIM2SM','RCE_CGC','RCE_ENTSIN','RCE_RHEXP','RCH_MES','RCH_ANO','RCH_DTFECH','RCH_DTCONT',;
			'RCH_PERREL','RCH_DOMYFE','RCH_DIAPER','RCH_PERMES','RCH_COND2',;
			'RCH_PERSEL','RCH_STATUS','RCH_DIAUTI','RCH_CRITER','RCH_SEQUE','RCH_MODULO','RCH_DTPGAD','RCH_PDPERI','RCH_DTPG13','RCH_DTCORT','RCH_COND1',;
			'RCJ_CODIGO','RCJ_DESCRI','RCJ_TPSAL','RCJ_ORIGEM','RCJ_TIVCV','RCJ_DIAPRO','RCJ_VIGVAC','RCJ_TOPEGR','RCJ_PORCGR','RCJ_TIPOGR','RCJ_SEPVAC','RCJ_TPEAFP','RCJ_TRGANT','RCJ_TISAPR','RCJ_TPEAPV','RCJ_TPESIS',;
			'RCJ_SUBIEG','RCJ_CCAF','RCJ_DESCAF','RCJ_MUTUAL','RCJ_DESMUT','RCJ_TPINDE','RCJ_TPSERV','RCJ_PORAUM','RCJ_NETO','RCJ_PORDED','RCJ_SOBNOA',;
			'RCK_PER','RCK_REFERE','RCK_NUMPAG','RCK_CALCUL','RCK_USUARI','RCK_DTALTE','RCK_SEQUEN','RCK_NUMID','RCK_PDJURO','RCK_PROCES',;
			'RCM_FERIAS','RCM_DECIMO','RCM_PROVFE','RCM_PROV13','RCM_TPIMSS','RCO_CODIGO','RCO_NREPAT','RCO_NOME','RCO_BAIRRO','RCO_CEP','RCO_FATRSC',;
			'RCO_UF','RCO_TPRSC','RCO_FRACAO','RCO_MUNIC','RCO_NUMGAV','RCO_ATIVID','RCV_MAT','RCV_RFC','RCV_CURP','RCV_ANO','RCV_MESINI','RCV_MESFIN','RCV_PRINOM','RCV_FILFON','RCV_FOLIO','RCV_EMAIL','RCV_LICFON','RCV_DIRF',;
			'RCV_SEGNOM','RCV_PRISOB','RCV_SEGSOB','RCV_RFCFON','RCV_NOMFON','RCV_CVEZON','RCV_EMCALA','RCV_SINDIC','RCV_KEYLOC','RCV_NOMREP','RCV_RFCREP','RCV_CURPRE',;
			'RCV_NUMDIA','RCV_NUMANO','RCV_PROAPL','RCV_CLASIM','RCV_RFCOT1','RCV_RFCOT2','RCV_RFCOT3','RCV_RFCOT4','RCV_RFCOT5','RCV_RFCOT6','RCV_RFCOT7','RCV_RFCOT8',;
			'RCV_RFCOT9','RCV_RFCOTA','RCV_STATUS','RCW_RFC','RCW_ANO','RCW_TIPORE','RCW_STATUS',;
			'RG1_TPCALC','RG1_PD','RG1_REFER','RG1_VALOR','RG1_PROP','RG1_DINIPG','RG1_DFIMPG','RG1_CC','RG1_CONTRA','RG1_FORPAG','RG1_NUMID','RG1_ENTIDA','RG1_VNAOAP',;
			'RG1_ITEM','RG1_CLVL','RG1_LIBPAG','RG1_CODTAB','RG1_DESTAB','RG1_TPBLEG','RG1_LINHA','RG1_DESCBL','RG1_COLUNA','RG1_TPDATO','RG1_DESCAT','RG1_DTBLEG','RG1_NRBLEG',;
			'RG1_CMEMO','RG1_COMPL','RGA_PDPERI','R8_MAT','R8_TIPOAFA','R8_DESCTP','R8_PD','R8_DATAINI','R8_DURACAO','R8_DATAFIM','R8_PER','R8_NUMPAGO','R8_SDPAGAR','R8_CODMEMO',;
			'RG8_FILIAL','RG8_MODORI','RG8_PERORI','RG8_NPGORI','RG8_PRCORI','RG8_ROTORI','RG8_MESORI','RG8_ANOORI','RG8_MODCOR','RG8_PERCOR','RG8_NPGCOR',;
			'RG8_PROCOR','RG8_ROTCOR','RG8_MESCOR','RG8_ANOCOR','RG8_QTREGS','RG8_QTFUNC','RG8_TOTLIQ','RG8_TOTPRO','RG8_TOTDES','RG8_BSPROV','RG8_BSDESC','R8_INSTPAG','R8_DPAGOS','R8_STATUS','R8_PROCES',;
			'R8_MEMO','R8_DPAGAR','R8_CONTINU','R8_NUMID','R8_DIASEMP','R8_DATA','R8_SEQ','R8_CODRPAT','R8_TIPO','R8_AFARAIS','R8_DTBLEG','R8_CONTAFA','R8_CID','R8_SDODIAS','R8_RHEXP',;
			'RGB_VALOR','RGB_DTREF','RGB_CC','RGB_PARCEL','RGB_TIPO2','RGB_SEQ','RGB_NUMID','RGB_CODFUN','RGB_POSTO','RGB_DEPTO','RGB_DUM','RGB_DDOIS',;
			'RGB_DTRES','RGB_DQUATR','RGB_DCINCO','RGB_DSEIS','RGB_DSETE','RGB_ITEM','RGB_CLVL','RGB_ENTIDA',;
			'RGC_FILIAL','RGC_KEYLOC','RGC_DESLOC','RGC_ENDER','RGC_ESTADO','RGC_BAIRRO','RGC_MUNIC','RGC_PROVIN','RGC_CODPOS','RGC_CDAREA','RGC_FONE',;
			'RGC_EXTREM','RGC_PORCEN','RGC_CIDADE','RGC_CVAZON','RGC_IMPSNO',;
			'RA_PRINOME','RA_PRISOBR','RA_SECSOBR','RA_ENDEREC','RA_COMPLEM','RA_BAIRRO','RA_ESTADO','RA_MUNICIP','RA_CEP','RA_TELEFON','RA_NATURAL','RA_NACIONA','RA_ESTCIVI','RA_SEXO','RA_TDEPOC',;
			'RA_NASC','RA_SITFOLH','RA_ADMISSA','RA_TIPOADM','RA_DEMISSA','RA_HRSEMAN','RA_PROCES','RA_CC','RA_DESCCC','RA_ITEM','RA_CLVL','RA_CARGO','RA_DCARGO','RA_CODFUNC','RA_DESCFUN',;
			'RA_SINDICA','RA_DESCSIN','RA_POSTO','RA_DEPTO','RA_DDEPTO','RA_DATAALT','RA_TIPOALT','RA_BCDEPSA','RA_CTDEPSA','RA_CIC','RA_RG','RA_HABILIT','RA_ALTCBO','RA_TNOTRAB','RA_DESCTUR',;
			'RA_SEQTURN','RA_REGRA','RA_CRACHA','RA_CHAPA','RA_BITMAP','RA_NOMECMP','RA_RECMAIL','RA_EMAIL','RA_TPMAIL','RA_DEFIFIS','RA_TPDEFFI','RA_CATFUNC','RA_SALARIO','RA_ANTEAUM','RA_TIPOPGT',;
			'RA_TRAMFAM','RA_DEPSF','RA_TABELA','RA_TABNIVE','RA_TABFAIX','RA_REGIME','RA_AFP','RA_OBRASOC','RA_ISATIPO','RA_ISAVAL','RA_SEGCESA','RA_TIPOCON','RA_VCTOEXP','RA_VCTEXP2','RA_EXAMEDI',;
			'RA_ACUMBH','RA_ADICISA','RA_ADTPOSE','RA_AFASFGT','RA_AFPCTV','RA_AFPVOL','RA_ALTADM','RA_ALTCP','RA_ALTEND','RA_ALTNASC','RA_ALTNOME','RA_ALTOPC','RA_ALTPIS','RA_ANOCHEG','RA_ANTICI',;
			'RA_ANTLIQ','RA_APELIDO','RA_ASMEDIC','RA_BASEINS','RA_BCDPFGT','RA_BHFOL','RA_BRPDH','RA_CALINDM','RA_CATEG','RA_CBO','RA_CESTAB','RA_CHIDENT','RA_CLASSEC','RA_CODCBO','RA_CODIGO','RA_MOVILI','RA_REGION','RA_DTCONIN','RA_CODRPAT',;
			'RA_CODRET','RA_CODTIT','RA_CODUNIC','RA_CTDPFGT','RA_DEPIR','RA_DESCGIN','RA_DISTSN','RA_DPASSME','RA_DTVTEST','RA_FICHA','RA_FWIDM','RA_GRATIFI','RA_GRINRAI','RA_HRSMES','RA_INCPROV','RA_PROVINC',;
			'RA_INSMAX','RA_INSMED','RA_INSMIN','RA_INSSOUT','RA_INSSSC','RA_MAE','RA_MEDIASE','RA_MESESAN','RA_MESTRAB','RA_MOLEST','RA_MSBLQL','RA_NIVEL','RA_NUMINSC','RA_OCORREN','RA_OKTRANS','RA_OPCAO','RA_EMPRESA',;
			'RA_ORGEMRG','RA_PAI','RA_PENSALI','RA_PERCADT','RA_PERCSAT','RA_PERFGTS','RA_PERICUL','RA_PGCTSIN','RA_PIS','RA_PRIMSEG','RA_RACACOR','RA_RECPFNC','RA_REGISTR','RA_RESCRAI','RA_RESERVI','RA_RGEXP',;
			'RA_RGORG','RA_RGUF','RA_RHEXP','RA_SALINDE','RA_SEGUROV','RA_SENHA','RA_SERCP','RA_SERVICO','RA_SISPENS','RA_TCFMSG','RA_TIPOAFP','RA_TIPOCTV','RA_TITULOE','RA_TPCONTR','RA_TPRCBT','RA_UBICTV','RA_UFCP',;
			'RA_VALEREF','RA_VIEMRAI','RA_ZONASEC','RA_MEMOTCF','RA_NUMCP','RA_FECVAC','RA_PERADM','RA_TIPOFIN','RA_BCOEMPL','RA_TPCTADE','RA_MDCTADE','RA_KEYLOC','RA_PAIS','RA_PAGADM','RA_TIPOADM','RA_BSESIS','RA_TPOTRAB','RA_DESCOBR','RA_PLAN',;
			'RA_PRCFCH','RA_PERFCH','RA_ROTFCH','RA_NUPFCH','RA_TIPOAFA','RA_FECAUM','RA_PERAUM','RA_PAGAUM','RA_SEMCOR','RA_CRICOLA','RA_COLACI','RA_CRIMOVI','RA_PERORD','RA_PAGORD','RA_DESAFP','RA_ISAUF','RA_FECCONT','RA_NUMFUN','RA_GRALEG',;
			'RB_DTNASC','RB_SEXO','RB_LOCNASC','RB_GRAUPAR','RB_DTBAIXA','RB_TIPIR','RB_TIPSF','RB_CARTORI','RB_NREGCAR','RB_NUMLIVR','RB_NUMFOLH','RB_DTENTRA','RB_CIC','RB_TPOCAR','RB_FECINI','RB_FECVEN','RB_FECFIN',;
			'RC_MAT','RC_PD','RC_TIPO1','RC_HORAS','RC_VALOR','RC_VNAOAPL','RC_DTREF','RC_SEMANA','RC_PROCES','RC_PERIODO','RC_POSTO','RC_NUMID','RC_ROTEIR','RC_DEPTO','RC_NODIA','RC_DIACTB','RC_PLNUCO','RC_CODB1T','RC_ENTIDAD',;
			'RD_PD','RC_ENTIDAD','RC_FUNCAO','RD_HORAS','RD_VNAOAPL','RD_DATARQ','RD_CC','RD_PROCES','RD_PERIODO','RD_SEMANA','RD_ROTEIR','RD_DTREF','RD_POSTO','RD_NUMID','RD_DEPTO','RD_NODIA','RD_DIACTB','RD_PLNUCO','RD_CODB1T','RD_ITEM','RD_CLVL','RD_CRITER','RD_SEQUE',;
			'RF_PD','RD_ENTIDAD','RD_FUNCAO','RF_ADMISSA','RF_DATABAS','RF_DFERAAT','RF_DFERVAT','RF_DFERANT','RF_FERCOLE','RF_VPROVAT','RF_VIAPVAT','RF_VFGTVAT','RF_VPROAAT','RF_VIAPAAT','RF_VFGTAAT','RF_VPRDTAT','RF_VINDTAT','RF_VFGDTAT','RF_DESCPD','RF_DATAFIM','RF_DIASDIR','RF_DIASANT','RF_STATUS',;
			'RF_VADPVAT','RF_VADPAAT','RF_PERC13S','RF_PAR13AT','RF_TADDTAT','RF_TEMABPE','RF_DATAINI','RF_DFEPRO1','RF_DABPRO1','RF_DATINI2','RF_DFEPRO2','RF_DABPRO2','RF_DATINI3','RF_DFEPRO3','RF_DVENPEN','RF_IVENPEN',;
			'RF_FVENPEN','RF_DFALVAT','RF_DFALAAT','RF_DATAATU','RF_DATAA13','RF_ABOPEC',;
			'RG_TIPOAFA','RG_DTPAGO','RG_APLROT','RG_APLPER','RG_APLNPG','RG_DFERPRG','RG_RESCOMP','RG_MAT','RG_EFETIVA','RG_TIPORES','RG_DESCTPR','RG_DATADEM','RG_DATAHOM','RG_DTGERAR','RG_DTAVISO','RG_DAVISO','RG_DFERVEN','RG_DFERPRO',;
			'RG_ROTEIR','RG_PERIODO','RG_SEMANA','RG_PROCES','RG_NORMAL','RG_DESCANS','RG_SALMES','RG_SALDIA','RG_SALHORA','RG_RHEXP','RG_MEDATU',;
			'RK_PD','RK_PARCELA','RK_JUROANO','RK_VALORPA','RK_PARCPAG','RK_DTVENC','RK_DTMOVI',;
			'RK_DOCUMEN','RK_CC','RK_PERINI','RK_NUMPAGO','RK_STATUS','RK_VLSALDO','RK_NUMID','RK_QUITAR','RK_PROCES','RK_POSTO','RK_ITEM','RK_CLVL','RK_VALPARE','RK_QTDEDES','RK_QTDESDO','RK_PDJUROS','RK_VLJUROS','RK_PCJUROS','RK_PGJUROS','RK_QTDE','RK_ENTIDAD','RK_VNAOAPL','RM_CALCULO','RM_PROCES','RM_SEQ','RM_VERBA','RM_CODFOR','RM_GERAACU',;
			'RM_CHAVE','RM_SUBSEQ','RM_DESCRIC','RM_IF','RM_FORMULA','RM_FALSE','RM_HABILIT','RM_MEMO','RM_DESCPD','RM_DESCFOR','RM_LEEINC','RM_LEEPRE','RM_LEEACU','RM_LEEAUS','RM_LEEBEN','RM_LEEFIX','RM_CODCRI',;
			'RQ_NOME','RQ_CIC','RQ_PERCENT','RQ_VERBAS','RQ_VALFIXO','RQ_NRSLMIN','RQ_VERBFOL','RQ_DTINI','RQ_DTFIM','RQ_BCDEPBE','RQ_CTDEPBE','RQ_TPOVALR','RQ_BCODEPO','RQ_TPCTADE','RQ_MDCTADE',;
			'RQ_VERBADT','RQ_IMPCTRE','RQ_VERBFER','RQ_VERB131','RQ_VERB132','RQ_VERBPLR','RQ_CALSLIQ','RQ_VERBDFE',;
			'RV_COD','RV_DESC','RV_DESCDET','RV_TIPOCOD','RV_IMPRIPD','RV_PERC','RV_CODFOL','RV_TIPO','RV_OBRIGAT','RV_QTDLANC',;
			'RV_LCTODIA','RV_CODCORR','RV_CODMSEG','RV_DESMSEG','RV_CUSTEMP','RV_VLIMDE','RV_VLIMATE','RV_RLIMDE','RV_RLIMATE','RV_PENSAO','RV_POSLBRE','RV_IMPLBRE','RV_IR','RV_INSS','RV_HE','RV_FGTS','RV_REF13','RV_PIS',;
			'RV_MEDFER','RV_COMPL_','RV_CODCOM_','RV_INDEN','RV_INCORP','RV_REFFER','RV_ADIANTA','RV_PERICUL','RV_INSALUB','RV_DSRHE','RV_ADICTS','RV_SINDICA','RV_SALFAMI','RV_SEGVIDA','RV_DEDINSS','RV_TAREFA','RV_ENCARCC',;
			'RV_CUSTO','RV_LCTOP','RV_MED13','RV_MEDAVI','RV_GRAMED','RV_CONVCOL','RV_VALDISS','RV_MEDREAJ','RV_RAIS','RV_DIRF','RV_DSRPROF','RV_HRSATIV','RV_COD13','RV_CODFER','RV_LANCPCO','RV_RELIQ',;
			'RV_FECCOMP','RV_CODCRI','RV_LEEINC','RV_LEEFIX','RV_LEEPRE','RV_LEEAUS','RV_LEEBEN','RV_LEEACU','RV_CODFOR','RV_BSECES','RV_BSESIS',;
			'RV_GRALEG','RV_SEMCOR','RV_PROPOR','RV_TPOVAR','RV_TPOVAC','RV_TPOFIN','RV_TPOINS','RV_OPEINS','RV_CVEINE','RV_TRIBUT','RV_BSESDO',;
			'RV_REFPAG','RV_ORIGEM',;
			'RY_ALIAS','RY_RECOMP','RY_PERGUNT','RY_TPOPAGO',;
			'RY_ORIGEM','RY_DESOBS','RY_ORDINAR','RY_TIPO','RE_PROCESD','RE_PROCESP','RJ_CVEINE'}


For nI := 1 To Len( aSX3 )
	//
	// Verifica se o campo faz parte de um grupo e ajsuta tamanho
	//
	If !Empty( aSX3[nI][nPosSXG][1] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG][1] ) )
			If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
				aSX3[nI][nPosTam][1] := SXG->XG_SIZE
				cTexto += "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em ["
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF
			EndIf
		EndIf
	EndIf

	SX3->( dbSetOrder( 2 ) )

	If !( aSX3[nI][nPosArq][1] $ cAlias )
		cAlias += aSX3[nI][nPosArq][1] + "/"
		aAdd( aArqUpd, aSX3[nI][nPosArq][1] )
	EndIf
	If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo][1], nTamSeek ) ) )
		//
		// Busca ultima ocorrencia do alias
		//
		If ( aSX3[nI][nPosArq][1] <> cAliasAtu )
			cSeqAtu   := "00"
			cAliasAtu := aSX3[nI][nPosArq][1]

			dbSetOrder( 1 )
			SX3->( dbSeek( cAliasAtu + "ZZ", .T. ) )
			dbSkip( -1 )

			If ( SX3->X3_ARQUIVO == cAliasAtu )
				cSeqAtu := SX3->X3_ORDEM
			EndIf

			nSeqAtu := Val( RetAsc( cSeqAtu, 3, .F. ) )
		EndIf

		nSeqAtu++
		cSeqAtu := RetAsc( Str( nSeqAtu ), 2, .T. )

		RecLock( "SX3", .T. )
		For nJ := 1 To Len( aSX3[nI] )
			If aEstrut[nJ][2] > 0
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ][1] ) )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		cTexto += "Criado o campo " + aSX3[nI][nPosCpo][1] + CRLF

	Else

	 // X3_CAMPO
		If Ascan(aCampos,{|x| x = aSX3[nI][3][1]}) > 0
			nBan++
			// Verifica se o campo faz parte de um grupo e ajsuta tamanho

			If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG][1]
				SXG->( dbSetOrder( 1 ) )
				If SXG->( MSSeek( SX3->X3_GRPSXG ) )
					If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
						aSX3[nI][nPosTam][1] := SXG->XG_SIZE
						cTexto +=  "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em ["
						cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF
						cTexto +=  "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF
					EndIf
				EndIf
			EndIf
	
			// Verifica todos os campos
			RecLock( "SX3", .F. ) 
			For nJ := 1 To Len( aSX3[nI] )
				//
				// Se o campo estiver diferente da estrutura
				//
				If aSX3[nI][nJ][2]   
					If  aEstrut[nJ][2] > 0  
	
						cMsg := "O campo " + aSX3[nI][nPosCpo][1] + " está com o " + SX3->( FieldName( aEstrut[nJ][2] ) ) + ;
						" com o conteúdo" + CRLF + ;
						"[" + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) )   + "]" + CRLF + ;
						"que será substituído pelo NOVO conteúdo" + CRLF + ;
						"[" + RTrim( AllToChar( aSX3[nI][nJ][1] ) )           + "]" + CRLF + ;
						"Deseja substituir ? "
	
						If      lTodosSim
							nOpcA := 1
						ElseIf  lTodosNao
							nOpcA := 2
						Else
							nOpcA := Aviso( "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS", cMsg, { "Sim", "Não", "Sim p/Todos", "Não p/Todos" }, 3, "Diferença de conteúdo - SX3" )
							lTodosSim := ( nOpcA == 3 )
							lTodosNao := ( nOpcA == 4 )
	
							If lTodosSim
								nOpcA := 1
								lTodosSim := MsgNoYes( "Foi selecionada a opção de REALIZAR TODAS alterações no SX3 e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma a ação [Sim p/Todos] ?" )
							EndIf
	
							If lTodosNao
								nOpcA := 2
								lTodosNao := MsgNoYes( "Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SX3 que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma esta ação [Não p/Todos]?" )
							EndIf
	
						EndIf
	
						If nOpcA == 1
						
						    If nj>1
						       
								//RecLock( "SX3", .F. )    
								
								FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ][1] )				
								dbCommit()
				
							else
							
								cTexto += "Alterado o campo " + aSX3[nI][nPosCpo][1] + CRLF
								
							endif
						EndIf
	
					EndIf
	
				EndIf 
			Next
		   MsUnLock()
		EndIf
	EndIf

	oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." )

Next nI

cTexto += CRLF + "Final da Atualização" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF 
Return NIL





